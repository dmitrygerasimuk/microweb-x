Module: F:\DOS\MICROWEB\dev\lib\mTCP\TCPLIB\dns.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: dns_TEXT PARA USE16 00000BB6 bytes
0000                          int far parseIpv4Address( char const far *, short unsigned far * ):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    55                        PUSH        BP 
0003    89 E5                     MOV         BP,SP 
0005    83 EC 06                  SUB         SP,0x0006 
0008    89 C6                     MOV         SI,AX 
000A    89 56 FA                  MOV         word ptr -0x6[BP],DX 
000D    89 5E FC                  MOV         word ptr -0x4[BP],BX 
0010    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0013    30 ED                     XOR         CH,CH 
0015                          L$1:
0015    31 D2                     XOR         DX,DX 
0017    30 C9                     XOR         CL,CL 
0019                          L$2:
0019    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
001C    8A 04                     MOV         AL,byte ptr [SI] 
001E    30 E4                     XOR         AH,AH 
0020    9A 00 00 00 00            CALL        isdigit_ 
0025    89 F7                     MOV         DI,SI 
0027    47                        INC         DI 
0028    85 C0                     TEST        AX,AX 
002A    74 41                     JE          L$8 
002C    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
002F    8A 1C                     MOV         BL,byte ptr [SI] 
0031    30 FF                     XOR         BH,BH 
0033    89 D0                     MOV         AX,DX 
0035    D1 E0                     SHL         AX,0x01 
0037    D1 E0                     SHL         AX,0x01 
0039    01 D0                     ADD         AX,DX 
003B    D1 E0                     SHL         AX,0x01 
003D    89 DA                     MOV         DX,BX 
003F    83 EA 30                  SUB         DX,0x0030 
0042    01 C2                     ADD         DX,AX 
0044    81 FA FF 00               CMP         DX,0x00ff 
0048    77 1F                     JA          L$7 
004A    89 FE                     MOV         SI,DI 
004C    FE C1                     INC         CL 
004E    EB C9                     JMP         L$2 
0050                          L$3:
0050    89 FE                     MOV         SI,DI 
0052    80 FD 04                  CMP         CH,0x04 
0055    72 BE                     JB          L$1 
0057                          L$4:
0057    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
005A    8A 04                     MOV         AL,byte ptr [SI] 
005C    84 C0                     TEST        AL,AL 
005E    75 2F                     JNE         L$9 
0060                          L$5:
0060    B8 01 00                  MOV         AX,0x0001 
0063                          L$6:
0063    89 EC                     MOV         SP,BP 
0065    5D                        POP         BP 
0066    5F                        POP         DI 
0067    5E                        POP         SI 
0068    C3                        RET         
0069                          L$7:
0069    31 C0                     XOR         AX,AX 
006B    EB F6                     JMP         L$6 
006D                          L$8:
006D    84 C9                     TEST        CL,CL 
006F    74 F2                     JE          L$6 
0071    88 E8                     MOV         AL,CH 
0073    D1 E0                     SHL         AX,0x01 
0075    FE C5                     INC         CH 
0077    C5 5E FC                  LDS         BX,dword ptr -0x4[BP] 
007A    01 C3                     ADD         BX,AX 
007C    89 17                     MOV         word ptr [BX],DX 
007E    80 FD 04                  CMP         CH,0x04 
0081    74 D4                     JE          L$4 
0083    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0086    80 3C 2E                  CMP         byte ptr [SI],0x2e 
0089    74 C5                     JE          L$3 
008B    31 C0                     XOR         AX,AX 
008D    EB D4                     JMP         L$6 
008F                          L$9:
008F    30 E4                     XOR         AH,AH 
0091    9A 00 00 00 00            CALL        isspace_ 
0096    85 C0                     TEST        AX,AX 
0098    75 C6                     JNE         L$5 
009A    89 EC                     MOV         SP,BP 
009C    5D                        POP         BP 
009D    5F                        POP         DI 
009E    5E                        POP         SI 
009F    C3                        RET         

Routine Size: 160 bytes,    Routine Base: dns_TEXT + 0000

00A0                          void far Dns::flushCache():
00A0    36 C6 06 00 00 00         MOV         byte ptr SS:char unsigned far Dns::entries,0x00 
00A6    CB                        RETF        
00A7    FC                        CLD         

Routine Size: 8 bytes,    Routine Base: dns_TEXT + 00A0

00A8                          char signed far Dns::find( char const far * ):
00A8    53                        PUSH        BX 
00A9    51                        PUSH        CX 
00AA    56                        PUSH        SI 
00AB    57                        PUSH        DI 
00AC    55                        PUSH        BP 
00AD    89 E5                     MOV         BP,SP 
00AF    83 EC 04                  SUB         SP,0x0004 
00B2    89 C6                     MOV         SI,AX 
00B4    89 D7                     MOV         DI,DX 
00B6    C6 46 FE FF               MOV         byte ptr -0x2[BP],0xff 
00BA    C6 46 FC 00               MOV         byte ptr -0x4[BP],0x00 
00BE                          L$10:
00BE    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
00C1    36 3A 06 00 00            CMP         AL,byte ptr SS:char unsigned far Dns::entries 
00C6    72 10                     JB          L$12 
00C8    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
00CB    89 EC                     MOV         SP,BP 
00CD    5D                        POP         BP 
00CE    5F                        POP         DI 
00CF    5E                        POP         SI 
00D0    59                        POP         CX 
00D1    5B                        POP         BX 
00D2    CB                        RETF        
00D3                          L$11:
00D3    FE 46 FC                  INC         byte ptr -0x4[BP] 
00D6    EB E6                     JMP         L$10 
00D8                          L$12:
00D8    88 C2                     MOV         DL,AL 
00DA    30 F6                     XOR         DH,DH 
00DC    B1 04                     MOV         CL,0x04 
00DE    89 D0                     MOV         AX,DX 
00E0    D3 E0                     SHL         AX,CL 
00E2    01 D0                     ADD         AX,DX 
00E4    B1 03                     MOV         CL,0x03 
00E6    D3 E0                     SHL         AX,CL 
00E8    8C D2                     MOV         DX,SS 
00EA    05 00 00                  ADD         AX,offset Dns::__4rnkjhDNS_Rec_t far Dns::dnsTable[] 
00ED    89 F3                     MOV         BX,SI 
00EF    89 F9                     MOV         CX,DI 
00F1    9A 00 00 00 00            CALL        stricmp_ 
00F6    85 C0                     TEST        AX,AX 
00F8    75 D9                     JNE         L$11 
00FA    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
00FD    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0100    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0103    89 EC                     MOV         SP,BP 
0105    5D                        POP         BP 
0106    5F                        POP         DI 
0107    5E                        POP         SI 
0108    59                        POP         CX 
0109    5B                        POP         BX 
010A    CB                        RETF        
010B    FC                        CLD         

Routine Size: 100 bytes,    Routine Base: dns_TEXT + 00A8

010C                          void far Dns::addOrUpdate( char const far *, char unsigned far * ):
010C    56                        PUSH        SI 
010D    57                        PUSH        DI 
010E    55                        PUSH        BP 
010F    89 E5                     MOV         BP,SP 
0111    83 EC 06                  SUB         SP,0x0006 
0114    50                        PUSH        AX 
0115    52                        PUSH        DX 
0116    89 DF                     MOV         DI,BX 
0118    89 4E FC                  MOV         word ptr -0x4[BP],CX 
011B    0E                        PUSH        CS 
011C    E8 00 00                  CALL        char signed far Dns::find( char const far * ) 
011F    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0122    3C FF                     CMP         AL,0xff 
0124    7F 57                     JG          L$17 
0126    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far Dns::entries 
012A    3C 01                     CMP         AL,0x01 
012C    72 4B                     JB          L$15 
012E    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
0132    B2 01                     MOV         DL,0x01 
0134                          L$13:
0134    36 3A 16 00 00            CMP         DL,byte ptr SS:char unsigned far Dns::entries 
0139    73 40                     JAE         L$16 
013B    88 D3                     MOV         BL,DL 
013D    30 FF                     XOR         BH,BH 
013F    B1 04                     MOV         CL,0x04 
0141    89 DE                     MOV         SI,BX 
0143    D3 E6                     SHL         SI,CL 
0145    01 DE                     ADD         SI,BX 
0147    B1 03                     MOV         CL,0x03 
0149    D3 E6                     SHL         SI,CL 
014B    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
014E    98                        CBW         
014F    B1 04                     MOV         CL,0x04 
0151    89 C3                     MOV         BX,AX 
0153    D3 E3                     SHL         BX,CL 
0155    01 C3                     ADD         BX,AX 
0157    B1 03                     MOV         CL,0x03 
0159    D3 E3                     SHL         BX,CL 
015B    36 8B 8C 84 00            MOV         CX,word ptr SS:Dns::__4rnkjhDNS_Rec_t far Dns::dnsTable[]+0x84[SI] 
0160    36 8B 84 86 00            MOV         AX,word ptr SS:Dns::__4rnkjhDNS_Rec_t far Dns::dnsTable[]+0x86[SI] 
0165    36 3B 87 86 00            CMP         AX,word ptr SS:Dns::__4rnkjhDNS_Rec_t far Dns::dnsTable[]+0x86[BX] 
016A    72 65                     JB          L$19 
016C    75 07                     JNE         L$14 
016E    36 3B 8F 84 00            CMP         CX,word ptr SS:Dns::__4rnkjhDNS_Rec_t far Dns::dnsTable[]+0x84[BX] 
0173    72 5C                     JB          L$19 
0175                          L$14:
0175    FE C2                     INC         DL 
0177    EB BB                     JMP         L$13 
0179                          L$15:
0179    EB 58                     JMP         L$20 
017B                          L$16:
017B    EB 5F                     JMP         L$21 
017D                          L$17:
017D    98                        CBW         
017E    89 C3                     MOV         BX,AX 
0180    B1 04                     MOV         CL,0x04 
0182    D3 E0                     SHL         AX,CL 
0184    01 D8                     ADD         AX,BX 
0186    B1 03                     MOV         CL,0x03 
0188    D3 E0                     SHL         AX,CL 
018A    8C D3                     MOV         BX,SS 
018C    05 00 00                  ADD         AX,offset Dns::__4rnkjhDNS_Rec_t far Dns::dnsTable[] 
018F    8E DB                     MOV         DS,BX 
0191    89 C3                     MOV         BX,AX 
0193                          L$18:
0193    81 C3 80 00               ADD         BX,0x0080 
0197    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
019A    26 8B 15                  MOV         DX,word ptr ES:[DI] 
019D    26 8B 45 02               MOV         AX,word ptr ES:0x2[DI] 
01A1    89 17                     MOV         word ptr [BX],DX 
01A3    89 47 02                  MOV         word ptr 0x2[BX],AX 
01A6    31 C0                     XOR         AX,AX 
01A8    31 D2                     XOR         DX,DX 
01AA    9A 00 00 00 00            CALL        time_ 
01AF    89 C6                     MOV         SI,AX 
01B1    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
01B4    98                        CBW         
01B5    B1 04                     MOV         CL,0x04 
01B7    89 C3                     MOV         BX,AX 
01B9    D3 E3                     SHL         BX,CL 
01BB    01 C3                     ADD         BX,AX 
01BD    B1 03                     MOV         CL,0x03 
01BF    D3 E3                     SHL         BX,CL 
01C1    36 89 B7 84 00            MOV         word ptr SS:Dns::__4rnkjhDNS_Rec_t far Dns::dnsTable[]+0x84[BX],SI 
01C6    36 89 97 86 00            MOV         word ptr SS:Dns::__4rnkjhDNS_Rec_t far Dns::dnsTable[]+0x86[BX],DX 
01CB    89 EC                     MOV         SP,BP 
01CD    5D                        POP         BP 
01CE    5F                        POP         DI 
01CF    5E                        POP         SI 
01D0    CB                        RETF        
01D1                          L$19:
01D1    EB 39                     JMP         L$22 
01D3                          L$20:
01D3    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
01D6    FE C0                     INC         AL 
01D8    36 A2 00 00               MOV         byte ptr SS:char unsigned far Dns::entries,AL 
01DC                          L$21:
01DC    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
01DF    98                        CBW         
01E0    89 C3                     MOV         BX,AX 
01E2    B1 04                     MOV         CL,0x04 
01E4    D3 E0                     SHL         AX,CL 
01E6    01 D8                     ADD         AX,BX 
01E8    B1 03                     MOV         CL,0x03 
01EA    D3 E0                     SHL         AX,CL 
01EC    8C D6                     MOV         SI,SS 
01EE    BA 00 00                  MOV         DX,offset Dns::__4rnkjhDNS_Rec_t far Dns::dnsTable[] 
01F1    01 C2                     ADD         DX,AX 
01F3    89 56 FA                  MOV         word ptr -0x6[BP],DX 
01F6    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
01F9    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
01FC    89 D0                     MOV         AX,DX 
01FE    8C D2                     MOV         DX,SS 
0200    9A 00 00 00 00            CALL        strcpy_ 
0205    8E DE                     MOV         DS,SI 
0207    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
020A    EB 87                     JMP         L$18 
020C                          L$22:
020C    88 56 FE                  MOV         byte ptr -0x2[BP],DL 
020F    FE C2                     INC         DL 
0211    E9 20 FF                  JMP         L$13 

Routine Size: 264 bytes,    Routine Base: dns_TEXT + 010C

0214                          void far Dns::deleteFromCache( char const far * ):
0214    53                        PUSH        BX 
0215    51                        PUSH        CX 
0216    56                        PUSH        SI 
0217    57                        PUSH        DI 
0218    0E                        PUSH        CS 
0219    E8 00 00                  CALL        char signed far Dns::find( char const far * ) 
021C    88 C2                     MOV         DL,AL 
021E    3C FF                     CMP         AL,0xff 
0220    75 05                     JNE         L$23 
0222    5F                        POP         DI 
0223    5E                        POP         SI 
0224    59                        POP         CX 
0225    5B                        POP         BX 
0226    CB                        RETF        
0227                          L$23:
0227    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far Dns::entries 
022B    FE C8                     DEC         AL 
022D    88 C3                     MOV         BL,AL 
022F    30 FF                     XOR         BH,BH 
0231    B1 04                     MOV         CL,0x04 
0233    89 DE                     MOV         SI,BX 
0235    D3 E6                     SHL         SI,CL 
0237    01 DE                     ADD         SI,BX 
0239    B1 03                     MOV         CL,0x03 
023B    D3 E6                     SHL         SI,CL 
023D    88 D0                     MOV         AL,DL 
023F    98                        CBW         
0240    B1 04                     MOV         CL,0x04 
0242    89 C7                     MOV         DI,AX 
0244    D3 E7                     SHL         DI,CL 
0246    01 C7                     ADD         DI,AX 
0248    B1 03                     MOV         CL,0x03 
024A    D3 E7                     SHL         DI,CL 
024C    B9 44 00                  MOV         CX,0x0044 
024F    8C D0                     MOV         AX,SS 
0251    8E C0                     MOV         ES,AX 
0253    36 8D BD 00 00            LEA         DI,Dns::__4rnkjhDNS_Rec_t far Dns::dnsTable[][DI] 
0258    8E D8                     MOV         DS,AX 
025A    36 8D B4 00 00            LEA         SI,Dns::__4rnkjhDNS_Rec_t far Dns::dnsTable[][SI] 
025F    F3 A5                     REP MOVSW   
0261    88 D8                     MOV         AL,BL 
0263    36 A2 00 00               MOV         byte ptr SS:char unsigned far Dns::entries,AL 
0267    5F                        POP         DI 
0268    5E                        POP         SI 
0269    59                        POP         CX 
026A    5B                        POP         BX 
026B    CB                        RETF        

Routine Size: 88 bytes,    Routine Base: dns_TEXT + 0214

026C                          char signed far Dns::init():
026C    53                        PUSH        BX 
026D    51                        PUSH        CX 
026E    BB 00 00                  MOV         BX,offset void far Dns::udpHandler( char unsigned const far *, UdpHeader const far * ) 
0271    B9 00 00                  MOV         CX,seg void far Dns::udpHandler( char unsigned const far *, UdpHeader const far * ) 
0274    B8 21 04                  MOV         AX,0x0421 
0277    9A 00 00 00 00            CALL        char signed far Udp::registerCallback( short unsigned, void (far *)()) 
027C    59                        POP         CX 
027D    5B                        POP         BX 
027E    CB                        RETF        
027F    FC                        CLD         

Routine Size: 20 bytes,    Routine Base: dns_TEXT + 026C

0280                          void far Dns::stop():
0280    B8 21 04                  MOV         AX,0x0421 
0283    EA 00 00 00 00            JMP         char signed far Udp::unregisterCallback( short unsigned ) 

Routine Size: 8 bytes,    Routine Base: dns_TEXT + 0280

0288                          void far Dns::setInitialSendSpin( char unsigned ):
0288    36 A2 00 00               MOV         byte ptr SS:char unsigned far Dns_initialSendSpin,AL 
028C    CB                        RETF        
028D    FC                        CLD         

Routine Size: 6 bytes,    Routine Base: dns_TEXT + 0288

028E                          char signed far Dns::resolve( char const far *, char unsigned far *, char unsigned ):
028E    56                        PUSH        SI 
028F    57                        PUSH        DI 
0290    55                        PUSH        BP 
0291    89 E5                     MOV         BP,SP 
0293    83 EC 12                  SUB         SP,0x0012 
0296    89 C6                     MOV         SI,AX 
0298    89 56 F6                  MOV         word ptr -0xa[BP],DX 
029B    89 DF                     MOV         DI,BX 
029D    89 4E FA                  MOV         word ptr -0x6[BP],CX 
02A0    8E DA                     MOV         DS,DX 
02A2    80 3C 00                  CMP         byte ptr [SI],0x00 
02A5    75 0A                     JNE         L$24 
02A7    B0 FD                     MOV         AL,0xfd 
02A9    89 EC                     MOV         SP,BP 
02AB    5D                        POP         BP 
02AC    5F                        POP         DI 
02AD    5E                        POP         SI 
02AE    CA 02 00                  RETF        0x0002 
02B1                          L$24:
02B1    B1 01                     MOV         CL,0x01 
02B3    9A 00 00 00 00            CALL        strlen_ 
02B8    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
02BB    30 D2                     XOR         DL,DL 
02BD                          L$25:
02BD    3A 56 FE                  CMP         DL,byte ptr -0x2[BP] 
02C0    73 4E                     JAE         L$30 
02C2    88 D3                     MOV         BL,DL 
02C4    30 FF                     XOR         BH,BH 
02C6    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
02C9    89 46 F8                  MOV         word ptr -0x8[BP],AX 
02CC    01 F3                     ADD         BX,SI 
02CE    8E D8                     MOV         DS,AX 
02D0    8A 07                     MOV         AL,byte ptr [BX] 
02D2    30 E4                     XOR         AH,AH 
02D4    9A 00 00 00 00            CALL        isdigit_ 
02D9    85 C0                     TEST        AX,AX 
02DB    74 04                     JE          L$27 
02DD                          L$26:
02DD    FE C2                     INC         DL 
02DF    EB DC                     JMP         L$25 
02E1                          L$27:
02E1    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
02E4    80 3F 2E                  CMP         byte ptr [BX],0x2e 
02E7    74 F4                     JE          L$26 
02E9                          L$28:
02E9    36 A1 00 00               MOV         AX,word ptr SS:char unsigned far Dns::NameServer[] 
02ED    36 8B 1E 02 00            MOV         BX,word ptr SS:char unsigned far Dns::NameServer[]+0x2 
02F2    36 3B 1E 02 00            CMP         BX,word ptr SS:char unsigned const far IpInvalid[]+0x2 
02F7    75 07                     JNE         L$29 
02F9    36 3B 06 00 00            CMP         AX,word ptr SS:char unsigned const far IpInvalid[] 
02FE    74 49                     JE          L$31 
0300                          L$29:
0300    80 7E FE 7F               CMP         byte ptr -0x2[BP],0x7f 
0304    72 4D                     JB          L$32 
0306    B0 FF                     MOV         AL,0xff 
0308    89 EC                     MOV         SP,BP 
030A    5D                        POP         BP 
030B    5F                        POP         DI 
030C    5E                        POP         SI 
030D    CA 02 00                  RETF        0x0002 
0310                          L$30:
0310    84 C9                     TEST        CL,CL 
0312    74 D5                     JE          L$28 
0314    8C D1                     MOV         CX,SS 
0316    8D 5E EE                  LEA         BX,-0x12[BP] 
0319    89 F0                     MOV         AX,SI 
031B    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
031E    E8 00 00                  CALL        int far parseIpv4Address( char const far *, short unsigned far * ) 
0321    85 C0                     TEST        AX,AX 
0323    74 C4                     JE          L$28 
0325    8A 46 EE                  MOV         AL,byte ptr -0x12[BP] 
0328    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
032B    88 05                     MOV         byte ptr [DI],AL 
032D    8A 46 F0                  MOV         AL,byte ptr -0x10[BP] 
0330    88 45 01                  MOV         byte ptr 0x1[DI],AL 
0333    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
0336    88 45 02                  MOV         byte ptr 0x2[DI],AL 
0339    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
033C    88 45 03                  MOV         byte ptr 0x3[DI],AL 
033F    30 C0                     XOR         AL,AL 
0341    89 EC                     MOV         SP,BP 
0343    5D                        POP         BP 
0344    5F                        POP         DI 
0345    5E                        POP         SI 
0346    CA 02 00                  RETF        0x0002 
0349                          L$31:
0349    B0 FE                     MOV         AL,0xfe 
034B    89 EC                     MOV         SP,BP 
034D    5D                        POP         BP 
034E    5F                        POP         DI 
034F    5E                        POP         SI 
0350    CA 02 00                  RETF        0x0002 
0353                          L$32:
0353    89 F0                     MOV         AX,SI 
0355    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
0358    0E                        PUSH        CS 
0359    E8 00 00                  CALL        char signed far Dns::find( char const far * ) 
035C    3C FF                     CMP         AL,0xff 
035E    75 1C                     JNE         L$34 
0360    30 C0                     XOR         AL,AL 
0362    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
0365    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0368                          L$33:
0368    3A 46 FE                  CMP         AL,byte ptr -0x2[BP] 
036B    73 44                     JAE         L$36 
036D    88 C3                     MOV         BL,AL 
036F    30 FF                     XOR         BH,BH 
0371    01 F3                     ADD         BX,SI 
0373    80 3F 2E                  CMP         byte ptr [BX],0x2e 
0376    74 35                     JE          L$35 
0378    FE C0                     INC         AL 
037A    EB EC                     JMP         L$33 
037C                          L$34:
037C    98                        CBW         
037D    89 C3                     MOV         BX,AX 
037F    B1 04                     MOV         CL,0x04 
0381    D3 E0                     SHL         AX,CL 
0383    01 D8                     ADD         AX,BX 
0385    B1 03                     MOV         CL,0x03 
0387    D3 E0                     SHL         AX,CL 
0389    8C D3                     MOV         BX,SS 
038B    05 00 00                  ADD         AX,offset Dns::__4rnkjhDNS_Rec_t far Dns::dnsTable[] 
038E    8E DB                     MOV         DS,BX 
0390    89 C3                     MOV         BX,AX 
0392    81 C3 80 00               ADD         BX,0x0080 
0396    8B 0F                     MOV         CX,word ptr [BX] 
0398    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
039B    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
039E    89 0D                     MOV         word ptr [DI],CX 
03A0    89 45 02                  MOV         word ptr 0x2[DI],AX 
03A3    30 C0                     XOR         AL,AL 
03A5    89 EC                     MOV         SP,BP 
03A7    5D                        POP         BP 
03A8    5F                        POP         DI 
03A9    5E                        POP         SI 
03AA    CA 02 00                  RETF        0x0002 
03AD                          L$35:
03AD    C6 46 FC 01               MOV         byte ptr -0x4[BP],0x01 
03B1                          L$36:
03B1    89 F3                     MOV         BX,SI 
03B3    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
03B6    B8 00 00                  MOV         AX,offset char far fullServerName[] 
03B9    8C D2                     MOV         DX,SS 
03BB    9A 00 00 00 00            CALL        strcpy_ 
03C0    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
03C4    75 34                     JNE         L$37 
03C6    36 80 3E 00 00 00         CMP         byte ptr SS:char far Dns::Domain[],0x00 
03CC    74 2C                     JE          L$37 
03CE    BB 00 00                  MOV         BX,offset L$107 
03D1    B9 00 00                  MOV         CX,dns_DATA1 
03D4    B8 00 00                  MOV         AX,offset char far fullServerName[] 
03D7    8C D2                     MOV         DX,SS 
03D9    9A 00 00 00 00            CALL        strcat_ 
03DE    BB 00 00                  MOV         BX,offset char far Dns::Domain[] 
03E1    8C D1                     MOV         CX,SS 
03E3    B8 00 00                  MOV         AX,offset char far fullServerName[] 
03E6    8C D2                     MOV         DX,SS 
03E8    9A 00 00 00 00            CALL        strcat_ 
03ED    B8 00 00                  MOV         AX,offset char far fullServerName[] 
03F0    8C D2                     MOV         DX,SS 
03F2    0E                        PUSH        CS 
03F3    E8 00 00                  CALL        char signed far Dns::find( char const far * ) 
03F6    3C FF                     CMP         AL,0xff 
03F8    75 32                     JNE         L$38 
03FA                          L$37:
03FA    FF 76 FA                  PUSH        word ptr -0x6[BP] 
03FD    57                        PUSH        DI 
03FE    BB 00 00                  MOV         BX,offset char far fullServerName[] 
0401    8C D1                     MOV         CX,SS 
0403    89 F0                     MOV         AX,SI 
0405    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
0408    0E                        PUSH        CS 
0409    E8 00 00                  CALL        void far Dns::scanHostsFile( char const far *, char const far *, char unsigned far * ) 
040C    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
040F    80 3D 00                  CMP         byte ptr [DI],0x00 
0412    75 4A                     JNE         L$39 
0414    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far Dns::queryPending,0x00 
041A    75 59                     JNE         L$40 
041C    80 7E 0A 00               CMP         byte ptr 0xa[BP],0x00 
0420    75 5D                     JNE         L$41 
0422    B0 03                     MOV         AL,0x03 
0424    89 EC                     MOV         SP,BP 
0426    5D                        POP         BP 
0427    5F                        POP         DI 
0428    5E                        POP         SI 
0429    CA 02 00                  RETF        0x0002 
042C                          L$38:
042C    98                        CBW         
042D    89 C3                     MOV         BX,AX 
042F    B1 04                     MOV         CL,0x04 
0431    D3 E0                     SHL         AX,CL 
0433    01 D8                     ADD         AX,BX 
0435    B1 03                     MOV         CL,0x03 
0437    D3 E0                     SHL         AX,CL 
0439    8C D3                     MOV         BX,SS 
043B    8E DB                     MOV         DS,BX 
043D    89 C3                     MOV         BX,AX 
043F    81 C3 00 00               ADD         BX,offset Dns::__4rnkjhDNS_Rec_t far Dns::dnsTable[] 
0443    81 C3 80 00               ADD         BX,0x0080 
0447    8B 07                     MOV         AX,word ptr [BX] 
0449    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
044C    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
044F    89 05                     MOV         word ptr [DI],AX 
0451    89 5D 02                  MOV         word ptr 0x2[DI],BX 
0454    30 C0                     XOR         AL,AL 
0456    89 EC                     MOV         SP,BP 
0458    5D                        POP         BP 
0459    5F                        POP         DI 
045A    5E                        POP         SI 
045B    CA 02 00                  RETF        0x0002 
045E                          L$39:
045E    89 FB                     MOV         BX,DI 
0460    8C D9                     MOV         CX,DS 
0462    89 F0                     MOV         AX,SI 
0464    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
0467    0E                        PUSH        CS 
0468    E8 00 00                  CALL        void far Dns::addOrUpdate( char const far *, char unsigned far * ) 
046B    30 C0                     XOR         AL,AL 
046D    89 EC                     MOV         SP,BP 
046F    5D                        POP         BP 
0470    5F                        POP         DI 
0471    5E                        POP         SI 
0472    CA 02 00                  RETF        0x0002 
0475                          L$40:
0475    B0 02                     MOV         AL,0x02 
0477    89 EC                     MOV         SP,BP 
0479    5D                        POP         BP 
047A    5F                        POP         DI 
047B    5E                        POP         SI 
047C    CA 02 00                  RETF        0x0002 
047F                          L$41:
047F    36 C6 06 00 00 01         MOV         byte ptr SS:char unsigned far Dns::queryPending,0x01 
0485    31 C0                     XOR         AX,AX 
0487    36 A3 00 00               MOV         word ptr SS:__anonymous_enum far Dns::lastQueryRc,AX 
048B    B9 0E 01                  MOV         CX,0x010e 
048E    31 DB                     XOR         BX,BX 
0490    B8 00 00                  MOV         AX,offset Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery 
0493    8C D2                     MOV         DX,SS 
0495    9A 00 00 00 00            CALL        memset_ 
049A    9A 00 00 00 00            CALL        rand_ 
049F    36 A3 00 00               MOV         word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery,AX 
04A3    36 A1 00 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
04A7    36 8B 1E 02 00            MOV         BX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
04AC    36 A3 02 00               MOV         word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x2,AX 
04B0    36 89 1E 04 00            MOV         word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x4,BX 
04B5    36 A3 06 00               MOV         word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x6,AX 
04B9    36 89 1E 08 00            MOV         word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x8,BX 
04BE    BB 00 00                  MOV         BX,offset char far fullServerName[] 
04C1    8C D1                     MOV         CX,SS 
04C3    B8 0A 00                  MOV         AX,offset Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0xa 
04C6    8C D2                     MOV         DX,SS 
04C8    9A 00 00 00 00            CALL        strcpy_ 
04CD    36 A1 00 00               MOV         AX,word ptr SS:char unsigned far Dns::NameServer[] 
04D1    36 8B 1E 02 00            MOV         BX,word ptr SS:char unsigned far Dns::NameServer[]+0x2 
04D6    36 A3 8A 00               MOV         word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x8a,AX 
04DA    36 89 1E 8C 00            MOV         word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x8c,BX 
04DF    BB 00 00                  MOV         BX,offset char far fullServerName[] 
04E2    8C D1                     MOV         CX,SS 
04E4    B8 8E 00                  MOV         AX,offset Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x8e 
04E7    8C D2                     MOV         DX,SS 
04E9    9A 00 00 00 00            CALL        strcpy_ 
04EE    36 FF 36 00 00            PUSH        word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery 
04F3    BB 00 00                  MOV         BX,offset char far fullServerName[] 
04F6    8C D1                     MOV         CX,SS 
04F8    B8 00 00                  MOV         AX,offset char unsigned far Dns::NameServer[] 
04FB    8C D2                     MOV         DX,SS 
04FD    0E                        PUSH        CS 
04FE    E8 00 00                  CALL        void far Dns::sendRequest( char unsigned far *, char const far *, short unsigned ) 
0501    B0 01                     MOV         AL,0x01 
0503    89 EC                     MOV         SP,BP 
0505    5D                        POP         BP 
0506    5F                        POP         DI 
0507    5E                        POP         SI 
0508    CA 02 00                  RETF        0x0002 
050B    FC                        CLD         

Routine Size: 638 bytes,    Routine Base: dns_TEXT + 028E

050C                          void far Dns::sendRequest( char unsigned far *, char const far *, short unsigned ):
050C    56                        PUSH        SI 
050D    57                        PUSH        DI 
050E    55                        PUSH        BP 
050F    89 E5                     MOV         BP,SP 
0511    81 EC 3E 02               SUB         SP,0x023e 
0515    50                        PUSH        AX 
0516    52                        PUSH        DX 
0517    53                        PUSH        BX 
0518    51                        PUSH        CX 
0519    81 ED 86 02               SUB         BP,0x0286 
051D    8B 86 90 02               MOV         AX,word ptr 0x290[BP] 
0521    86 E0                     XCHG        AL,AH 
0523    89 46 72                  MOV         word ptr 0x72[BP],AX 
0526    80 66 74 00               AND         byte ptr 0x74[BP],0x00 
052A    80 4E 74 01               OR          byte ptr 0x74[BP],0x01 
052E    80 66 75 00               AND         byte ptr 0x75[BP],0x00 
0532    B8 01 00                  MOV         AX,0x0001 
0535    86 E0                     XCHG        AL,AH 
0537    89 46 76                  MOV         word ptr 0x76[BP],AX 
053A    31 C0                     XOR         AX,AX 
053C    89 46 78                  MOV         word ptr 0x78[BP],AX 
053F    89 46 7A                  MOV         word ptr 0x7a[BP],AX 
0542    89 46 7C                  MOV         word ptr 0x7c[BP],AX 
0545    30 DB                     XOR         BL,BL 
0547    8D 46 7E                  LEA         AX,0x7e[BP] 
054A    89 86 80 02               MOV         word ptr 0x280[BP],AX 
054E    8C 96 82 02               MOV         word ptr 0x282[BP],SS 
0552    8D 76 7F                  LEA         SI,0x7f[BP] 
0555    8C 96 7E 02               MOV         word ptr 0x27e[BP],SS 
0559    31 C9                     XOR         CX,CX 
055B    8B 46 42                  MOV         AX,word ptr 0x42[BP] 
055E    8B 56 40                  MOV         DX,word ptr 0x40[BP] 
0561    9A 00 00 00 00            CALL        strlen_ 
0566    89 C2                     MOV         DX,AX 
0568                          L$42:
0568    39 D1                     CMP         CX,DX 
056A    73 34                     JAE         L$46 
056C                          L$43:
056C    39 D1                     CMP         CX,DX 
056E    73 F8                     JAE         L$42 
0570    8E 5E 40                  MOV         DS,word ptr 0x40[BP] 
0573    8B 7E 42                  MOV         DI,word ptr 0x42[BP] 
0576    01 CF                     ADD         DI,CX 
0578    8A 05                     MOV         AL,byte ptr [DI] 
057A    3C 2E                     CMP         AL,0x2e 
057C    75 18                     JNE         L$45 
057E    C5 BE 80 02               LDS         DI,dword ptr 0x280[BP] 
0582    88 1D                     MOV         byte ptr [DI],BL 
0584    89 B6 80 02               MOV         word ptr 0x280[BP],SI 
0588    8B 86 7E 02               MOV         AX,word ptr 0x27e[BP] 
058C    89 86 82 02               MOV         word ptr 0x282[BP],AX 
0590    30 DB                     XOR         BL,BL 
0592                          L$44:
0592    41                        INC         CX 
0593    46                        INC         SI 
0594    EB D6                     JMP         L$43 
0596                          L$45:
0596    8E 9E 7E 02               MOV         DS,word ptr 0x27e[BP] 
059A    88 04                     MOV         byte ptr [SI],AL 
059C    FE C3                     INC         BL 
059E    EB F2                     JMP         L$44 
05A0                          L$46:
05A0    C5 BE 80 02               LDS         DI,dword ptr 0x280[BP] 
05A4    88 1D                     MOV         byte ptr [DI],BL 
05A6    8E 9E 7E 02               MOV         DS,word ptr 0x27e[BP] 
05AA    C6 04 00                  MOV         byte ptr [SI],0x00 
05AD    46                        INC         SI 
05AE    C6 04 00                  MOV         byte ptr [SI],0x00 
05B1    46                        INC         SI 
05B2    C6 04 01                  MOV         byte ptr [SI],0x01 
05B5    46                        INC         SI 
05B6    C6 04 00                  MOV         byte ptr [SI],0x00 
05B9    46                        INC         SI 
05BA    C6 04 01                  MOV         byte ptr [SI],0x01 
05BD    80 C2 12                  ADD         DL,0x12 
05C0    88 96 84 02               MOV         byte ptr 0x284[BP],DL 
05C4    36 8B 36 00 00            MOV         SI,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
05C9    36 8B 3E 02 00            MOV         DI,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
05CE    B8 01 00                  MOV         AX,0x0001 
05D1    50                        PUSH        AX 
05D2    8D 56 48                  LEA         DX,0x48[BP] 
05D5    16                        PUSH        SS 
05D6    52                        PUSH        DX 
05D7    8A 96 84 02               MOV         DL,byte ptr 0x284[BP] 
05DB    30 F6                     XOR         DH,DH 
05DD    52                        PUSH        DX 
05DE    B9 35 00                  MOV         CX,0x0035 
05E1    BB 21 04                  MOV         BX,0x0421 
05E4    8B 46 46                  MOV         AX,word ptr 0x46[BP] 
05E7    8B 56 44                  MOV         DX,word ptr 0x44[BP] 
05EA    9A 00 00 00 00            CALL        char signed far Udp::sendUdp( char unsigned const far *, short unsigned, short unsigned, short unsigned, char unsigned far *, char unsigned ) 
05EF    3C FF                     CMP         AL,0xff 
05F1    75 03                     JNE         L$48 
05F3                          L$47:
05F3    E9 90 00                  JMP         L$55 
05F6                          L$48:
05F6    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far Dns_initialSendSpin,0x00 
05FC    74 F5                     JE          L$47 
05FE                          L$49:
05FE    3C 01                     CMP         AL,0x01 
0600    75 F1                     JNE         L$47 
0602    36 8B 16 00 00            MOV         DX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
0607    29 F2                     SUB         DX,SI 
0609    36 8B 0E 02 00            MOV         CX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
060E    19 F9                     SBB         CX,DI 
0610    75 E1                     JNE         L$47 
0612    83 FA 09                  CMP         DX,0x0009 
0615    77 DC                     JA          L$47 
0617    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far Buffer_first 
061B    36 3A 06 00 00            CMP         AL,byte ptr SS:char unsigned far Buffer_next 
0620    75 6E                     JNE         L$56 
0622    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far mTCP_sleepCallEnabled,0x00 
0628    74 0F                     JE          L$50 
062A    CD 28                     INT         0x28 
062C    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far mTCP_releaseTimesliceEnabled,0x00 
0632    74 05                     JE          L$50 
0634    B8 80 16                  MOV         AX,0x1680 
0637    CD 2F                     INT         0x2f 
0639                          L$50:
0639    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far Ip::fragsInReassembly,0x00 
063F    74 05                     JE          L$51 
0641    9A 00 00 00 00            CALL        void far Ip::purgeOverdue() 
0646                          L$51:
0646    36 83 3E 00 00 00         CMP         word ptr SS:short unsigned far Arp::pendingEntries,0x0000 
064C    74 05                     JE          L$52 
064E    9A 00 00 00 00            CALL        void far Arp::driveArp2() 
0653                          L$52:
0653    36 83 3E 00 00 00         CMP         word ptr SS:short unsigned far Tcp::Pending_Sent,0x0000 
0659    74 3C                     JE          L$57 
065B                          L$53:
065B    9A 00 00 00 00            CALL        void far Tcp::drivePackets2() 
0660                          L$54:
0660    BA 01 00                  MOV         DX,0x0001 
0663    52                        PUSH        DX 
0664    8D 4E 48                  LEA         CX,0x48[BP] 
0667    16                        PUSH        SS 
0668    51                        PUSH        CX 
0669    8A 96 84 02               MOV         DL,byte ptr 0x284[BP] 
066D    52                        PUSH        DX 
066E    B9 35 00                  MOV         CX,0x0035 
0671    BB 21 04                  MOV         BX,0x0421 
0674    8B 46 46                  MOV         AX,word ptr 0x46[BP] 
0677    8B 56 44                  MOV         DX,word ptr 0x44[BP] 
067A    9A 00 00 00 00            CALL        char signed far Udp::sendUdp( char unsigned const far *, short unsigned, short unsigned, short unsigned, char unsigned far *, char unsigned ) 
067F    3C FF                     CMP         AL,0xff 
0681    74 03                     JE          L$55 
0683    E9 78 FF                  JMP         L$49 
0686                          L$55:
0686    8D A6 86 02               LEA         SP,0x286[BP] 
068A    5D                        POP         BP 
068B    5F                        POP         DI 
068C    5E                        POP         SI 
068D    CA 02 00                  RETF        0x0002 
0690                          L$56:
0690    9A 00 00 00 00            CALL        void far Packet_process_internal() 
0695    EB A2                     JMP         L$50 
0697                          L$57:
0697    36 83 3E 00 00 00         CMP         word ptr SS:short unsigned far Tcp::Pending_Outgoing,0x0000 
069D    75 BC                     JNE         L$53 
069F    EB BF                     JMP         L$54 
06A1    FC                        CLD         
06A2                          char far * far decodeName( DNSpacket far *, char far *, char far * ):
06A2    56                        PUSH        SI 
06A3    57                        PUSH        DI 
06A4    55                        PUSH        BP 
06A5    89 E5                     MOV         BP,SP 
06A7    83 EC 0E                  SUB         SP,0x000e 
06AA    50                        PUSH        AX 
06AB    52                        PUSH        DX 
06AC    89 DE                     MOV         SI,BX 
06AE    89 4E F6                  MOV         word ptr -0xa[BP],CX 
06B1    8B 7E 08                  MOV         DI,word ptr 0x8[BP] 
06B4    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
06B8    89 5E F2                  MOV         word ptr -0xe[BP],BX 
06BB    89 C8                     MOV         AX,CX 
06BD    89 4E F4                  MOV         word ptr -0xc[BP],CX 
06C0    30 C8                     XOR         AL,CL 
06C2    88 46 FA                  MOV         byte ptr -0x6[BP],AL 
06C5    8E D9                     MOV         DS,CX 
06C7    8A 04                     MOV         AL,byte ptr [SI] 
06C9    84 C0                     TEST        AL,AL 
06CB    74 3F                     JE          L$60 
06CD                          L$58:
06CD    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
06D0    8A 04                     MOV         AL,byte ptr [SI] 
06D2    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
06D5    84 C0                     TEST        AL,AL 
06D7    74 4D                     JE          L$62 
06D9    46                        INC         SI 
06DA    3C BF                     CMP         AL,0xbf 
06DC    76 4A                     JBE         L$63 
06DE    80 7E FA 00               CMP         byte ptr -0x6[BP],0x00 
06E2    74 3A                     JE          L$61 
06E4                          L$59:
06E4    C6 46 FA 01               MOV         byte ptr -0x6[BP],0x01 
06E8    8A 76 FC                  MOV         DH,byte ptr -0x4[BP] 
06EB    80 E6 3F                  AND         DH,0x3f 
06EE    30 D2                     XOR         DL,DL 
06F0    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
06F3    8A 04                     MOV         AL,byte ptr [SI] 
06F5    30 E4                     XOR         AH,AH 
06F7    2D 0C 00                  SUB         AX,0x000c 
06FA    01 D0                     ADD         AX,DX 
06FC    8B 76 F0                  MOV         SI,word ptr -0x10[BP] 
06FF    83 C6 36                  ADD         SI,0x0036 
0702    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
0705    89 5E F6                  MOV         word ptr -0xa[BP],BX 
0708    01 C6                     ADD         SI,AX 
070A    EB C1                     JMP         L$58 
070C                          L$60:
070C    8E 5E 0A                  MOV         DS,word ptr 0xa[BP] 
070F    88 05                     MOV         byte ptr [DI],AL 
0711    89 D8                     MOV         AX,BX 
0713    40                        INC         AX 
0714    89 CA                     MOV         DX,CX 
0716    89 EC                     MOV         SP,BP 
0718    5D                        POP         BP 
0719    5F                        POP         DI 
071A    5E                        POP         SI 
071B    C2 04 00                  RET         0x0004 
071E                          L$61:
071E    89 76 F2                  MOV         word ptr -0xe[BP],SI 
0721    8C 5E F4                  MOV         word ptr -0xc[BP],DS 
0724    EB BE                     JMP         L$59 
0726                          L$62:
0726    EB 5F                     JMP         L$65 
0728                          L$63:
0728    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
072B    30 E4                     XOR         AH,AH 
072D    8A 56 FC                  MOV         DL,byte ptr -0x4[BP] 
0730    88 56 F8                  MOV         byte ptr -0x8[BP],DL 
0733    88 66 F9                  MOV         byte ptr -0x7[BP],AH 
0736    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0739    01 C2                     ADD         DX,AX 
073B    81 FA 80 00               CMP         DX,0x0080 
073F    7D 32                     JGE         L$64 
0741    8A 56 FC                  MOV         DL,byte ptr -0x4[BP] 
0744    30 F6                     XOR         DH,DH 
0746    52                        PUSH        DX 
0747    01 F8                     ADD         AX,DI 
0749    89 F3                     MOV         BX,SI 
074B    8C D9                     MOV         CX,DS 
074D    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
0750    9A 00 00 00 00            CALL        memcpy_ 
0755    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
0758    00 46 FE                  ADD         byte ptr -0x2[BP],AL 
075B    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
075E    30 E4                     XOR         AH,AH 
0760    8E 5E 0A                  MOV         DS,word ptr 0xa[BP] 
0763    89 FB                     MOV         BX,DI 
0765    01 C3                     ADD         BX,AX 
0767    C6 07 2E                  MOV         byte ptr [BX],0x2e 
076A    FE 46 FE                  INC         byte ptr -0x2[BP] 
076D    03 76 F8                  ADD         SI,word ptr -0x8[BP] 
0770    E9 5A FF                  JMP         L$58 
0773                          L$64:
0773    BB 02 00                  MOV         BX,offset L$108 
0776    B9 00 00                  MOV         CX,dns_DATA1 
0779    89 F8                     MOV         AX,DI 
077B    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
077E    9A 00 00 00 00            CALL        strcpy_ 
0783    C6 46 FE 09               MOV         byte ptr -0x2[BP],0x09 
0787                          L$65:
0787    80 7E FA 00               CMP         byte ptr -0x6[BP],0x00 
078B    74 09                     JE          L$66 
078D    8B 76 F2                  MOV         SI,word ptr -0xe[BP] 
0790    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0793    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0796                          L$66:
0796    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0799    30 E4                     XOR         AH,AH 
079B    46                        INC         SI 
079C    8E 5E 0A                  MOV         DS,word ptr 0xa[BP] 
079F    89 FB                     MOV         BX,DI 
07A1    01 C3                     ADD         BX,AX 
07A3    88 67 FF                  MOV         byte ptr -0x1[BX],AH 
07A6    89 F0                     MOV         AX,SI 
07A8    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
07AB    89 EC                     MOV         SP,BP 
07AD    5D                        POP         BP 
07AE    5F                        POP         DI 
07AF    5E                        POP         SI 
07B0    C2 04 00                  RET         0x0004 
07B3    FC                        CLD         

Routine Size: 680 bytes,    Routine Base: dns_TEXT + 050C

07B4                          void far Dns::udpHandler( char unsigned const far *, UdpHeader const far * ):
07B4    56                        PUSH        SI 
07B5    57                        PUSH        DI 
07B6    55                        PUSH        BP 
07B7    89 E5                     MOV         BP,SP 
07B9    81 EC 16 01               SUB         SP,0x0116 
07BD    50                        PUSH        AX 
07BE    52                        PUSH        DX 
07BF    81 ED 80 00               SUB         BP,0x0080 
07C3    89 C7                     MOV         DI,AX 
07C5    8E DA                     MOV         DS,DX 
07C7    89 56 6C                  MOV         word ptr 0x6c[BP],DX 
07CA    89 C3                     MOV         BX,AX 
07CC    8B 47 2A                  MOV         AX,word ptr 0x2a[BX] 
07CF    86 E0                     XCHG        AL,AH 
07D1    89 C2                     MOV         DX,AX 
07D3    8E 9E 66 FF               MOV         DS,word ptr -0x9a[BP] 
07D7    8B 47 2E                  MOV         AX,word ptr 0x2e[BX] 
07DA    86 E0                     XCHG        AL,AH 
07DC    88 46 74                  MOV         byte ptr 0x74[BP],AL 
07DF    8E 9E 66 FF               MOV         DS,word ptr -0x9a[BP] 
07E3    8B 47 30                  MOV         AX,word ptr 0x30[BX] 
07E6    86 E0                     XCHG        AL,AH 
07E8    88 46 76                  MOV         byte ptr 0x76[BP],AL 
07EB    8E 9E 66 FF               MOV         DS,word ptr -0x9a[BP] 
07EF    8B 47 32                  MOV         AX,word ptr 0x32[BX] 
07F2    86 E0                     XCHG        AL,AH 
07F4    88 46 78                  MOV         byte ptr 0x78[BP],AL 
07F7    8E 9E 66 FF               MOV         DS,word ptr -0x9a[BP] 
07FB    8B 47 34                  MOV         AX,word ptr 0x34[BX] 
07FE    86 E0                     XCHG        AL,AH 
0800    88 46 7A                  MOV         byte ptr 0x7a[BP],AL 
0803    36 3B 16 00 00            CMP         DX,word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery 
0808    74 03                     JE          L$67 
080A    E9 CC 00                  JMP         L$76 
080D                          L$67:
080D    8B 86 66 FF               MOV         AX,word ptr -0x9a[BP] 
0811    89 46 72                  MOV         word ptr 0x72[BP],AX 
0814    89 FE                     MOV         SI,DI 
0816    83 C6 36                  ADD         SI,0x0036 
0819    C7 46 6E 00 00            MOV         word ptr 0x6e[BP],0x0000 
081E                          L$68:
081E    8A 46 74                  MOV         AL,byte ptr 0x74[BP] 
0821    30 E4                     XOR         AH,AH 
0823    3B 46 6E                  CMP         AX,word ptr 0x6e[BP] 
0826    7E 03                     JLE         L$69 
0828    E9 E4 00                  JMP         L$79 
082B                          L$69:
082B    C6 46 7E 01               MOV         byte ptr 0x7e[BP],0x01 
082F                          L$70:
082F    8A 46 76                  MOV         AL,byte ptr 0x76[BP] 
0832                          L$71:
0832    88 46 7C                  MOV         byte ptr 0x7c[BP],AL 
0835                          L$72:
0835    C7 46 6E 00 00            MOV         word ptr 0x6e[BP],0x0000 
083A                          L$73:
083A    8A 46 7C                  MOV         AL,byte ptr 0x7c[BP] 
083D    30 E4                     XOR         AH,AH 
083F    3B 46 6E                  CMP         AX,word ptr 0x6e[BP] 
0842    7F 03                     JG          L$74 
0844    E9 F9 00                  JMP         L$80 
0847                          L$74:
0847    8D 96 6A FF               LEA         DX,-0x96[BP] 
084B    16                        PUSH        SS 
084C    52                        PUSH        DX 
084D    89 F3                     MOV         BX,SI 
084F    8B 4E 72                  MOV         CX,word ptr 0x72[BP] 
0852    89 F8                     MOV         AX,DI 
0854    8B 56 6C                  MOV         DX,word ptr 0x6c[BP] 
0857    E8 00 00                  CALL        char far * far decodeName( DNSpacket far *, char far *, char far * ) 
085A    89 C3                     MOV         BX,AX 
085C    89 56 70                  MOV         word ptr 0x70[BP],DX 
085F    8E DA                     MOV         DS,DX 
0861    8B 07                     MOV         AX,word ptr [BX] 
0863    86 E0                     XCHG        AL,AH 
0865    89 C2                     MOV         DX,AX 
0867    8B 46 70                  MOV         AX,word ptr 0x70[BP] 
086A    89 46 72                  MOV         word ptr 0x72[BP],AX 
086D    89 DE                     MOV         SI,BX 
086F    83 C6 02                  ADD         SI,0x0002 
0872    8E D8                     MOV         DS,AX 
0874    8B 04                     MOV         AX,word ptr [SI] 
0876    86 E0                     XCHG        AL,AH 
0878    83 C6 02                  ADD         SI,0x0002 
087B    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
087E    8B 04                     MOV         AX,word ptr [SI] 
0880    8B 5C 02                  MOV         BX,word ptr 0x2[SI] 
0883    86 E0                     XCHG        AL,AH 
0885    86 FB                     XCHG        BL,BH 
0887    93                        XCHG        AX,BX 
0888    83 C6 04                  ADD         SI,0x0004 
088B    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
088E    8B 04                     MOV         AX,word ptr [SI] 
0890    86 E0                     XCHG        AL,AH 
0892    89 46 6A                  MOV         word ptr 0x6a[BP],AX 
0895    83 C6 02                  ADD         SI,0x0002 
0898    83 FA 01                  CMP         DX,0x0001 
089B    75 4F                     JNE         L$78 
089D    3A 56 7E                  CMP         DL,byte ptr 0x7e[BP] 
08A0    75 2E                     JNE         L$75 
08A2    8C D1                     MOV         CX,SS 
08A4    8D 9E 6A FF               LEA         BX,-0x96[BP] 
08A8    B8 8E 00                  MOV         AX,offset Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x8e 
08AB    8C D2                     MOV         DX,SS 
08AD    9A 00 00 00 00            CALL        stricmp_ 
08B2    85 C0                     TEST        AX,AX 
08B4    75 1A                     JNE         L$75 
08B6    89 F3                     MOV         BX,SI 
08B8    8B 4E 70                  MOV         CX,word ptr 0x70[BP] 
08BB    B8 0A 00                  MOV         AX,offset Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0xa 
08BE    8C D2                     MOV         DX,SS 
08C0    0E                        PUSH        CS 
08C1    E8 00 00                  CALL        void far Dns::addOrUpdate( char const far *, char unsigned far * ) 
08C4    30 C0                     XOR         AL,AL 
08C6    36 A2 00 00               MOV         byte ptr SS:char unsigned far Dns::queryPending,AL 
08CA    30 E4                     XOR         AH,AH 
08CC    36 A3 00 00               MOV         word ptr SS:__anonymous_enum far Dns::lastQueryRc,AX 
08D0                          L$75:
08D0    03 76 6A                  ADD         SI,word ptr 0x6a[BP] 
08D3    FF 46 6E                  INC         word ptr 0x6e[BP] 
08D6    E9 61 FF                  JMP         L$73 
08D9                          L$76:
08D9    89 F8                     MOV         AX,DI 
08DB    8B 96 66 FF               MOV         DX,word ptr -0x9a[BP] 
08DF    9A 00 00 00 00            CALL        void far Buffer_free( char unsigned const far * ) 
08E4                          L$77:
08E4    8D A6 80 00               LEA         SP,0x80[BP] 
08E8    5D                        POP         BP 
08E9    5F                        POP         DI 
08EA    5E                        POP         SI 
08EB    CB                        RETF        
08EC                          L$78:
08EC    83 FA 02                  CMP         DX,0x0002 
08EF    75 69                     JNE         L$82 
08F1    8D 96 6A FF               LEA         DX,-0x96[BP] 
08F5    16                        PUSH        SS 
08F6    52                        PUSH        DX 
08F7    89 F3                     MOV         BX,SI 
08F9    8B 4E 70                  MOV         CX,word ptr 0x70[BP] 
08FC    89 F8                     MOV         AX,DI 
08FE    8B 56 6C                  MOV         DX,word ptr 0x6c[BP] 
0901    E8 00 00                  CALL        char far * far decodeName( DNSpacket far *, char far *, char far * ) 
0904    89 C6                     MOV         SI,AX 
0906    89 56 72                  MOV         word ptr 0x72[BP],DX 
0909    FF 46 6E                  INC         word ptr 0x6e[BP] 
090C    E9 2B FF                  JMP         L$73 
090F                          L$79:
090F    8D 56 EA                  LEA         DX,-0x16[BP] 
0912    16                        PUSH        SS 
0913    52                        PUSH        DX 
0914    89 F3                     MOV         BX,SI 
0916    8B 4E 72                  MOV         CX,word ptr 0x72[BP] 
0919    89 F8                     MOV         AX,DI 
091B    8B 56 6C                  MOV         DX,word ptr 0x6c[BP] 
091E    E8 00 00                  CALL        char far * far decodeName( DNSpacket far *, char far *, char far * ) 
0921    89 C3                     MOV         BX,AX 
0923    8E DA                     MOV         DS,DX 
0925    8B 07                     MOV         AX,word ptr [BX] 
0927    86 E0                     XCHG        AL,AH 
0929    89 56 72                  MOV         word ptr 0x72[BP],DX 
092C    89 DE                     MOV         SI,BX 
092E    83 C6 02                  ADD         SI,0x0002 
0931    8E DA                     MOV         DS,DX 
0933    8B 04                     MOV         AX,word ptr [SI] 
0935    86 E0                     XCHG        AL,AH 
0937    83 C6 02                  ADD         SI,0x0002 
093A    FF 46 6E                  INC         word ptr 0x6e[BP] 
093D    E9 DE FE                  JMP         L$68 
0940                          L$80:
0940    FE 46 7E                  INC         byte ptr 0x7e[BP] 
0943    8A 46 7E                  MOV         AL,byte ptr 0x7e[BP] 
0946    3C 04                     CMP         AL,0x04 
0948    73 5B                     JAE         L$87 
094A    3C 03                     CMP         AL,0x03 
094C    75 0E                     JNE         L$83 
094E    8A 46 7A                  MOV         AL,byte ptr 0x7a[BP] 
0951    E9 DE FE                  JMP         L$71 
0954                          L$81:
0954    8A 46 78                  MOV         AL,byte ptr 0x78[BP] 
0957    E9 D8 FE                  JMP         L$71 
095A                          L$82:
095A    EB 0E                     JMP         L$85 
095C                          L$83:
095C    3C 02                     CMP         AL,0x02 
095E    74 F4                     JE          L$81 
0960    3C 01                     CMP         AL,0x01 
0962    75 03                     JNE         L$84 
0964    E9 C8 FE                  JMP         L$70 
0967                          L$84:
0967    E9 CB FE                  JMP         L$72 
096A                          L$85:
096A    83 FA 05                  CMP         DX,0x0005 
096D    75 2E                     JNE         L$86 
096F    8D 96 6A FF               LEA         DX,-0x96[BP] 
0973    16                        PUSH        SS 
0974    52                        PUSH        DX 
0975    89 F3                     MOV         BX,SI 
0977    8B 4E 70                  MOV         CX,word ptr 0x70[BP] 
097A    89 F8                     MOV         AX,DI 
097C    8B 56 6C                  MOV         DX,word ptr 0x6c[BP] 
097F    E8 00 00                  CALL        char far * far decodeName( DNSpacket far *, char far *, char far * ) 
0982    89 C6                     MOV         SI,AX 
0984    89 56 72                  MOV         word ptr 0x72[BP],DX 
0987    8C D1                     MOV         CX,SS 
0989    8D 9E 6A FF               LEA         BX,-0x96[BP] 
098D    B8 8E 00                  MOV         AX,offset Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x8e 
0990    8C D2                     MOV         DX,SS 
0992    9A 00 00 00 00            CALL        strcpy_ 
0997    FF 46 6E                  INC         word ptr 0x6e[BP] 
099A    E9 9D FE                  JMP         L$73 
099D                          L$86:
099D    01 C6                     ADD         SI,AX 
099F    FF 46 6E                  INC         word ptr 0x6e[BP] 
09A2    E9 95 FE                  JMP         L$73 
09A5                          L$87:
09A5    8B 86 68 FF               MOV         AX,word ptr -0x98[BP] 
09A9    8B 96 66 FF               MOV         DX,word ptr -0x9a[BP] 
09AD    9A 00 00 00 00            CALL        void far Buffer_free( char unsigned const far * ) 
09B2    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far Dns::queryPending,0x00 
09B8    75 03                     JNE         L$88 
09BA    E9 27 FF                  JMP         L$77 
09BD                          L$88:
09BD    8E 5E 6C                  MOV         DS,word ptr 0x6c[BP] 
09C0    8A 45 2D                  MOV         AL,byte ptr 0x2d[DI] 
09C3    24 0F                     AND         AL,0x0f 
09C5    74 14                     JE          L$89 
09C7    36 C6 06 00 00 00         MOV         byte ptr SS:char unsigned far Dns::queryPending,0x00 
09CD    30 E4                     XOR         AH,AH 
09CF    36 A3 00 00               MOV         word ptr SS:__anonymous_enum far Dns::lastQueryRc,AX 
09D3    8D A6 80 00               LEA         SP,0x80[BP] 
09D7    5D                        POP         BP 
09D8    5F                        POP         DI 
09D9    5E                        POP         SI 
09DA    CB                        RETF        
09DB                          L$89:
09DB    36 A2 00 00               MOV         byte ptr SS:char unsigned far Dns::queryPending,AL 
09DF    36 C7 06 00 00 FE FF      MOV         word ptr SS:__anonymous_enum far Dns::lastQueryRc,0xfffe 
09E6    8D A6 80 00               LEA         SP,0x80[BP] 
09EA    5D                        POP         BP 
09EB    5F                        POP         DI 
09EC    5E                        POP         SI 
09ED    CB                        RETF        

Routine Size: 570 bytes,    Routine Base: dns_TEXT + 07B4

09EE                          void far Dns::drivePendingQuery1():
09EE    52                        PUSH        DX 
09EF    36 8B 16 00 00            MOV         DX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
09F4    36 A1 02 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
09F8    36 2B 16 06 00            SUB         DX,word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x6 
09FD    36 1B 06 08 00            SBB         AX,word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x8 
0A02    75 05                     JNE         L$90 
0A04    83 FA 24                  CMP         DX,0x0024 
0A07    72 28                     JB          L$92 
0A09                          L$90:
0A09    36 8B 16 00 00            MOV         DX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
0A0E    36 A1 02 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
0A12    36 2B 16 02 00            SUB         DX,word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x2 
0A17    36 1B 06 04 00            SBB         AX,word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x4 
0A1C    75 06                     JNE         L$91 
0A1E    81 FA B5 00               CMP         DX,0x00b5 
0A22    76 0F                     JBE         L$93 
0A24                          L$91:
0A24    36 C6 06 00 00 00         MOV         byte ptr SS:char unsigned far Dns::queryPending,0x00 
0A2A    36 C7 06 00 00 FF FF      MOV         word ptr SS:__anonymous_enum far Dns::lastQueryRc,0xffff 
0A31                          L$92:
0A31    5A                        POP         DX 
0A32    CB                        RETF        
0A33                          L$93:
0A33    0E                        PUSH        CS 
0A34    E8 00 00                  CALL        void far Dns::drivePendingQuery2() 
0A37    5A                        POP         DX 
0A38    CB                        RETF        
0A39    FC                        CLD         

Routine Size: 76 bytes,    Routine Base: dns_TEXT + 09EE

0A3A                          void far Dns::drivePendingQuery2():
0A3A    53                        PUSH        BX 
0A3B    51                        PUSH        CX 
0A3C    52                        PUSH        DX 
0A3D    36 A1 00 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
0A41    36 8B 16 02 00            MOV         DX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
0A46    36 A3 06 00               MOV         word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x6,AX 
0A4A    36 89 16 08 00            MOV         word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x8,DX 
0A4F    36 FF 06 00 00            INC         word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery 
0A54    36 FF 36 00 00            PUSH        word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery 
0A59    BB 8E 00                  MOV         BX,offset Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x8e 
0A5C    8C D1                     MOV         CX,SS 
0A5E    B8 8A 00                  MOV         AX,offset Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x8a 
0A61    8C D2                     MOV         DX,SS 
0A63    0E                        PUSH        CS 
0A64    E8 00 00                  CALL        void far Dns::sendRequest( char unsigned far *, char const far *, short unsigned ) 
0A67    5A                        POP         DX 
0A68    59                        POP         CX 
0A69    5B                        POP         BX 
0A6A    CB                        RETF        
0A6B    FC                        CLD         

Routine Size: 50 bytes,    Routine Base: dns_TEXT + 0A3A

0A6C                          void far Dns::scanHostsFile( char const far *, char const far *, char unsigned far * ):
0A6C    56                        PUSH        SI 
0A6D    57                        PUSH        DI 
0A6E    55                        PUSH        BP 
0A6F    89 E5                     MOV         BP,SP 
0A71    83 EC 0C                  SUB         SP,0x000c 
0A74    50                        PUSH        AX 
0A75    52                        PUSH        DX 
0A76    53                        PUSH        BX 
0A77    51                        PUSH        CX 
0A78    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0A7B    C6 47 03 00               MOV         byte ptr 0x3[BX],0x00 
0A7F    8A 47 03                  MOV         AL,byte ptr 0x3[BX] 
0A82    88 47 02                  MOV         byte ptr 0x2[BX],AL 
0A85    88 47 01                  MOV         byte ptr 0x1[BX],AL 
0A88    88 07                     MOV         byte ptr [BX],AL 
0A8A    36 80 3E 00 00 00         CMP         byte ptr SS:char far Dns::HostsFilename[],0x00 
0A90    75 08                     JNE         L$95 
0A92                          L$94:
0A92    89 EC                     MOV         SP,BP 
0A94    5D                        POP         BP 
0A95    5F                        POP         DI 
0A96    5E                        POP         SI 
0A97    CA 04 00                  RETF        0x0004 
0A9A                          L$95:
0A9A    BB 0B 00                  MOV         BX,offset L$109 
0A9D    B9 00 00                  MOV         CX,dns_DATA1 
0AA0    B8 00 00                  MOV         AX,offset char far Dns::HostsFilename[] 
0AA3    8C D2                     MOV         DX,SS 
0AA5    9A 00 00 00 00            CALL        fopen_ 
0AAA    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0AAD    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0AB0    85 D2                     TEST        DX,DX 
0AB2    75 04                     JNE         L$96 
0AB4    85 C0                     TEST        AX,AX 
0AB6    74 DA                     JE          L$94 
0AB8                          L$96:
0AB8    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0ABB    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0ABE    9A 00 00 00 00            CALL        feof_ 
0AC3    85 C0                     TEST        AX,AX 
0AC5    74 03                     JE          L$98 
0AC7                          L$97:
0AC7    E9 D9 00                  JMP         L$106 
0ACA                          L$98:
0ACA    FF 76 FE                  PUSH        word ptr -0x2[BP] 
0ACD    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0AD0    BB 50 00                  MOV         BX,0x0050 
0AD3    B8 00 00                  MOV         AX,offset char far lineBuffer[] 
0AD6    8C D2                     MOV         DX,SS 
0AD8    9A 00 00 00 00            CALL        fgets_ 
0ADD    85 D2                     TEST        DX,DX 
0ADF    75 04                     JNE         L$99 
0AE1    85 C0                     TEST        AX,AX 
0AE3    74 E2                     JE          L$97 
0AE5                          L$99:
0AE5    36 80 3E 00 00 23         CMP         byte ptr SS:char far lineBuffer[],0x23 
0AEB    74 CB                     JE          L$96 
0AED    B8 80 00                  MOV         AX,0x0080 
0AF0    50                        PUSH        AX 
0AF1    BB 00 00                  MOV         BX,offset char far token[] 
0AF4    8C D1                     MOV         CX,SS 
0AF6    B8 00 00                  MOV         AX,offset char far lineBuffer[] 
0AF9    8C D2                     MOV         DX,SS 
0AFB    9A 00 00 00 00            CALL        char far * far Utils::getNextToken( char far *, char far *, short unsigned ) 
0B00    89 C6                     MOV         SI,AX 
0B02    89 D7                     MOV         DI,DX 
0B04    36 80 3E 00 00 00         CMP         byte ptr SS:char far token[],0x00 
0B0A    74 AC                     JE          L$96 
0B0C    8C D1                     MOV         CX,SS 
0B0E    8D 5E F4                  LEA         BX,-0xc[BP] 
0B11    B8 00 00                  MOV         AX,offset char far token[] 
0B14    8C D2                     MOV         DX,SS 
0B16    E8 00 00                  CALL        int far parseIpv4Address( char const far *, short unsigned far * ) 
0B19    85 C0                     TEST        AX,AX 
0B1B    74 5A                     JE          L$104 
0B1D                          L$100:
0B1D    85 FF                     TEST        DI,DI 
0B1F    75 04                     JNE         L$101 
0B21    85 F6                     TEST        SI,SI 
0B23    74 93                     JE          L$96 
0B25                          L$101:
0B25    B8 80 00                  MOV         AX,0x0080 
0B28    50                        PUSH        AX 
0B29    BB 00 00                  MOV         BX,offset char far token[] 
0B2C    8C D1                     MOV         CX,SS 
0B2E    89 F0                     MOV         AX,SI 
0B30    89 FA                     MOV         DX,DI 
0B32    9A 00 00 00 00            CALL        char far * far Utils::getNextToken( char far *, char far *, short unsigned ) 
0B37    89 C6                     MOV         SI,AX 
0B39    89 D7                     MOV         DI,DX 
0B3B    36 80 3E 00 00 00         CMP         byte ptr SS:char far token[],0x00 
0B41    75 03                     JNE         L$102 
0B43    E9 72 FF                  JMP         L$96 
0B46                          L$102:
0B46    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
0B49    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
0B4C    B8 00 00                  MOV         AX,offset char far token[] 
0B4F    8C D2                     MOV         DX,SS 
0B51    9A 00 00 00 00            CALL        stricmp_ 
0B56    85 C0                     TEST        AX,AX 
0B58    75 2B                     JNE         L$105 
0B5A                          L$103:
0B5A    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
0B5D    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0B60    88 07                     MOV         byte ptr [BX],AL 
0B62    8A 46 F6                  MOV         AL,byte ptr -0xa[BP] 
0B65    88 47 01                  MOV         byte ptr 0x1[BX],AL 
0B68    8A 46 F8                  MOV         AL,byte ptr -0x8[BP] 
0B6B    88 47 02                  MOV         byte ptr 0x2[BX],AL 
0B6E    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
0B71    88 47 03                  MOV         byte ptr 0x3[BX],AL 
0B74    E9 41 FF                  JMP         L$96 
0B77                          L$104:
0B77    B8 0D 00                  MOV         AX,offset L$110 
0B7A    BA 00 00                  MOV         DX,dns_DATA1 
0B7D    9A 00 00 00 00            CALL        puts_ 
0B82    E9 33 FF                  JMP         L$96 
0B85                          L$105:
0B85    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
0B88    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
0B8B    80 3F 00                  CMP         byte ptr [BX],0x00 
0B8E    74 8D                     JE          L$100 
0B90    8C D9                     MOV         CX,DS 
0B92    B8 00 00                  MOV         AX,offset char far token[] 
0B95    8C D2                     MOV         DX,SS 
0B97    9A 00 00 00 00            CALL        stricmp_ 
0B9C    85 C0                     TEST        AX,AX 
0B9E    74 BA                     JE          L$103 
0BA0    E9 7A FF                  JMP         L$100 
0BA3                          L$106:
0BA3    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0BA6    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0BA9    9A 00 00 00 00            CALL        fclose_ 
0BAE    89 EC                     MOV         SP,BP 
0BB0    5D                        POP         BP 
0BB1    5F                        POP         DI 
0BB2    5E                        POP         SI 
0BB3    CA 04 00                  RETF        0x0004 

Routine Size: 330 bytes,    Routine Base: dns_TEXT + 0A6C

No disassembly errors

List of external references

SYMBOL
-------
__anonymous_enum far Dns::lastQueryRc
			0489 08CE 09D1 09E2 0A2D 
char far * far decodeName( DNSpacket far *, char far *, char far * )
			0858 0902 091F 0980 
char far * far Utils::getNextToken( char far *, char far *, short unsigned )
			0AFC 0B33 
char far Dns::Domain[]	03C9 03DF 
char far Dns::HostsFilename[]
			0A8D 0AA1 
char far fullServerName[]
			03B7 03D5 03E4 03EE 03FF 04BF 04E0 04F4 
char far lineBuffer[]	0AD4 0AE8 0AF7 
char far token[]	0AF2 0B07 0B12 0B2A 0B3E 0B4D 0B93 
char signed far Dns::find( char const far * )
			011D 021A 035A 03F4 
char signed far Udp::registerCallback( short unsigned, void (far *)())
			0278 
char signed far Udp::sendUdp( char unsigned const far *, short unsigned, short unsigned, short unsigned, char unsigned far *, char unsigned )
			05EB 067B 
char signed far Udp::unregisterCallback( short unsigned )
			0284 
char unsigned const far IpInvalid[]
			02F5 02FC 
char unsigned far Buffer_first
			0619 
char unsigned far Buffer_next
			061E 
char unsigned far Dns::entries
			00A3 00C4 0128 0137 01DA 0229 0265 
char unsigned far Dns::NameServer[]
			02EB 02F0 04CF 04D4 04F9 
char unsigned far Dns::queryPending
			0417 0482 08C8 09B5 09CA 09DD 0A27 
char unsigned far Dns_initialSendSpin
			028A 05F9 
char unsigned far Ip::fragsInReassembly
			063C 
char unsigned far mTCP_releaseTimesliceEnabled
			062F 
char unsigned far mTCP_sleepCallEnabled
			0625 
Dns::__4rnkjhDNS_Rec_t far Dns::dnsTable[]
			00EB 015E 0163 0168 0171 018D 01C4 01C9 01EF 0256 025D 038C 0441 
Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery
			0491 04A1 04AE 04B3 04B7 04BC 04C4 04D8 04DD 04E5 04F1 0806 08A9 08BC 098E 09FB 0A00 0A15 0A1A 0A48 0A4D 0A52 0A57 0A5A 0A5F 
fclose_			0BAA 
feof_			0ABF 
fgets_			0AD9 
fopen_			0AA6 
int far parseIpv4Address( char const far *, short unsigned far * )
			031F 0B17 
isdigit_		0021 02D5 
isspace_		0092 
long unsigned volatile far Timer_CurrentTicks
			04A5 04AA 05C7 05CC 0605 060C 09F2 09F6 0A0C 0A10 0A3F 0A44 
memcpy_			0751 
memset_			0496 
puts_			0B7E 
rand_			049B 
short unsigned far Arp::pendingEntries
			0649 
short unsigned far Tcp::Pending_Outgoing
			069A 
short unsigned far Tcp::Pending_Sent
			0656 
strcat_			03DA 03E9 
strcpy_			0201 03BC 04C9 04EA 077F 0993 
stricmp_		00F2 08AE 0B52 0B98 
strlen_			02B4 0562 
time_			01AB 
void far Arp::driveArp2()
			064F 
void far Buffer_free( char unsigned const far * )
			08E0 09AE 
void far Dns::addOrUpdate( char const far *, char unsigned far * )
			0469 08C2 
void far Dns::drivePendingQuery2()
			0A35 
void far Dns::scanHostsFile( char const far *, char const far *, char unsigned far * )
			040A 
void far Dns::sendRequest( char unsigned far *, char const far *, short unsigned )
			04FF 0A65 
void far Dns::udpHandler( char unsigned const far *, UdpHeader const far * )
			026F 0272 
void far Ip::purgeOverdue()
			0642 
void far Packet_process_internal()
			0691 
void far Tcp::drivePackets2()
			065C 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000098 bytes
0000                          char far Dns::Domain[]:
0000    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
0010    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
0020    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
0030    00 00 00 00 00 00 00 00                         ........
0038                          char far Dns::HostsFilename[]:
0038    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
0048    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
0058    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
0068    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
0078    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00    ...............
0087                          char unsigned far Dns_initialSendSpin:
0087    01                                              .
0088                          char far * far SectionNames[]:
0088    38 00 00 00                                     DD	L$111
008C    40 00 00 00                                     DD	L$112
0090    47 00 00 00                                     DD	L$113
0094    51 00 00 00                                     DD	L$114

Segment: _BSS PARA USE16 00000320 bytes
0000                          char unsigned far Dns::NameServer[]:
0004                          char unsigned far Dns::queryPending:
0006                          __anonymous_enum far Dns::lastQueryRc:
0008                          Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery:
0116                          Dns::__4rnkjhDNS_Rec_t far Dns::dnsTable[]:
019E                          char unsigned far Dns::entries:
01A0                          char far fullServerName[]:
0220                          char far lineBuffer[]:
02A0                          char far token[]:

BSS Size: 800 bytes

Segment: dns_DATA1 BYTE USE16 0000005C bytes
0000                          L$107:
0000    2E 00                                           ..
0002                          L$108:
0002    21 54 4F 4F 5F 42 49 47 00                      !TOO_BIG.
000B                          L$109:
000B    72 00                                           r.
000D                          L$110:
000D    53 6B 69 70 70 69 6E 67 20 69 6E 76 61 6C 69 64 Skipping invalid
001D    20 49 50 20 61 64 64 72 65 73 73 20 69 6E 20 68  IP address in h
002D    6F 73 74 73 20 66 69 6C 65 2E 00                osts file..
0038                          L$111:
0038    55 6E 6B 6E 6F 77 6E 00                         Unknown.
0040                          L$112:
0040    41 6E 73 77 65 72 00                            Answer.
0047                          L$113:
0047    41 75 74 68 6F 72 69 74 79 00                   Authority.
0051                          L$114:
0051    41 64 64 69 74 69 6F 6E 61 6C 00                Additional.

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
__anonymous_enum far Dns::lastQueryRc
			_BSS			00000006
char far Dns::Domain[]	_DATA			00000000
char far Dns::HostsFilename[]
			_DATA			00000038
char signed far Dns::find( char const far * )
			dns_TEXT		000000A8
char signed far Dns::init()
			dns_TEXT		0000026C
char signed far Dns::resolve( char const far *, char unsigned far *, char unsigned )
			dns_TEXT		0000028E
char unsigned far Dns::entries
			_BSS			0000019E
char unsigned far Dns::NameServer[]
			_BSS			00000000
char unsigned far Dns::queryPending
			_BSS			00000004
Dns::__4rnkjhDNS_Rec_t far Dns::dnsTable[]
			_BSS			00000116
Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery
			_BSS			00000008
void far Dns::addOrUpdate( char const far *, char unsigned far * )
			dns_TEXT		0000010C
void far Dns::deleteFromCache( char const far * )
			dns_TEXT		00000214
void far Dns::drivePendingQuery1()
			dns_TEXT		000009EE
void far Dns::drivePendingQuery2()
			dns_TEXT		00000A3A
void far Dns::flushCache()
			dns_TEXT		000000A0
void far Dns::scanHostsFile( char const far *, char const far *, char unsigned far * )
			dns_TEXT		00000A6C
void far Dns::sendRequest( char unsigned far *, char const far *, short unsigned )
			dns_TEXT		0000050C
void far Dns::setInitialSendSpin( char unsigned )
			dns_TEXT		00000288
void far Dns::stop()	dns_TEXT		00000280
void far Dns::udpHandler( char unsigned const far *, UdpHeader const far * )
			dns_TEXT		000007B4
