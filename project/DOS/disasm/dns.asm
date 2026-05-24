Module: F:\DOS\MICROWEB\dev\lib\mTCP\TCPLIB\dns.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: dns_TEXT PARA USE16 00000B32 bytes
0000                          void far Dns::flushCache():
0000    36 C6 06 00 00 00         MOV         byte ptr SS:char unsigned far Dns::entries,0x00 
0006    CB                        RETF        
0007    FC                        CLD         

Routine Size: 8 bytes,    Routine Base: dns_TEXT + 0000

0008                          char signed far Dns::find( char const far * ):
0008    53                        PUSH        BX 
0009    51                        PUSH        CX 
000A    56                        PUSH        SI 
000B    57                        PUSH        DI 
000C    55                        PUSH        BP 
000D    89 E5                     MOV         BP,SP 
000F    83 EC 04                  SUB         SP,0x0004 
0012    89 C6                     MOV         SI,AX 
0014    89 D7                     MOV         DI,DX 
0016    C6 46 FE FF               MOV         byte ptr -0x2[BP],0xff 
001A    C6 46 FC 00               MOV         byte ptr -0x4[BP],0x00 
001E                          L$1:
001E    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
0021    36 3A 06 00 00            CMP         AL,byte ptr SS:char unsigned far Dns::entries 
0026    72 10                     JB          L$3 
0028    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
002B    89 EC                     MOV         SP,BP 
002D    5D                        POP         BP 
002E    5F                        POP         DI 
002F    5E                        POP         SI 
0030    59                        POP         CX 
0031    5B                        POP         BX 
0032    CB                        RETF        
0033                          L$2:
0033    FE 46 FC                  INC         byte ptr -0x4[BP] 
0036    EB E6                     JMP         L$1 
0038                          L$3:
0038    88 C2                     MOV         DL,AL 
003A    30 F6                     XOR         DH,DH 
003C    B1 04                     MOV         CL,0x04 
003E    89 D0                     MOV         AX,DX 
0040    D3 E0                     SHL         AX,CL 
0042    01 D0                     ADD         AX,DX 
0044    B1 03                     MOV         CL,0x03 
0046    D3 E0                     SHL         AX,CL 
0048    8C D2                     MOV         DX,SS 
004A    05 00 00                  ADD         AX,offset Dns::__4rnkjhDNS_Rec_t far Dns::dnsTable[] 
004D    89 F3                     MOV         BX,SI 
004F    89 F9                     MOV         CX,DI 
0051    9A 00 00 00 00            CALL        stricmp_ 
0056    85 C0                     TEST        AX,AX 
0058    75 D9                     JNE         L$2 
005A    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
005D    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0060    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0063    89 EC                     MOV         SP,BP 
0065    5D                        POP         BP 
0066    5F                        POP         DI 
0067    5E                        POP         SI 
0068    59                        POP         CX 
0069    5B                        POP         BX 
006A    CB                        RETF        
006B    FC                        CLD         

Routine Size: 100 bytes,    Routine Base: dns_TEXT + 0008

006C                          void far Dns::addOrUpdate( char const far *, char unsigned far * ):
006C    56                        PUSH        SI 
006D    57                        PUSH        DI 
006E    55                        PUSH        BP 
006F    89 E5                     MOV         BP,SP 
0071    83 EC 06                  SUB         SP,0x0006 
0074    50                        PUSH        AX 
0075    52                        PUSH        DX 
0076    89 DF                     MOV         DI,BX 
0078    89 4E FC                  MOV         word ptr -0x4[BP],CX 
007B    0E                        PUSH        CS 
007C    E8 00 00                  CALL        char signed far Dns::find( char const far * ) 
007F    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0082    3C FF                     CMP         AL,0xff 
0084    7F 57                     JG          L$8 
0086    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far Dns::entries 
008A    3C 01                     CMP         AL,0x01 
008C    72 4B                     JB          L$6 
008E    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
0092    B2 01                     MOV         DL,0x01 
0094                          L$4:
0094    36 3A 16 00 00            CMP         DL,byte ptr SS:char unsigned far Dns::entries 
0099    73 40                     JAE         L$7 
009B    88 D3                     MOV         BL,DL 
009D    30 FF                     XOR         BH,BH 
009F    B1 04                     MOV         CL,0x04 
00A1    89 DE                     MOV         SI,BX 
00A3    D3 E6                     SHL         SI,CL 
00A5    01 DE                     ADD         SI,BX 
00A7    B1 03                     MOV         CL,0x03 
00A9    D3 E6                     SHL         SI,CL 
00AB    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
00AE    98                        CBW         
00AF    B1 04                     MOV         CL,0x04 
00B1    89 C3                     MOV         BX,AX 
00B3    D3 E3                     SHL         BX,CL 
00B5    01 C3                     ADD         BX,AX 
00B7    B1 03                     MOV         CL,0x03 
00B9    D3 E3                     SHL         BX,CL 
00BB    36 8B 8C 84 00            MOV         CX,word ptr SS:Dns::__4rnkjhDNS_Rec_t far Dns::dnsTable[]+0x84[SI] 
00C0    36 8B 84 86 00            MOV         AX,word ptr SS:Dns::__4rnkjhDNS_Rec_t far Dns::dnsTable[]+0x86[SI] 
00C5    36 3B 87 86 00            CMP         AX,word ptr SS:Dns::__4rnkjhDNS_Rec_t far Dns::dnsTable[]+0x86[BX] 
00CA    72 65                     JB          L$10 
00CC    75 07                     JNE         L$5 
00CE    36 3B 8F 84 00            CMP         CX,word ptr SS:Dns::__4rnkjhDNS_Rec_t far Dns::dnsTable[]+0x84[BX] 
00D3    72 5C                     JB          L$10 
00D5                          L$5:
00D5    FE C2                     INC         DL 
00D7    EB BB                     JMP         L$4 
00D9                          L$6:
00D9    EB 58                     JMP         L$11 
00DB                          L$7:
00DB    EB 5F                     JMP         L$12 
00DD                          L$8:
00DD    98                        CBW         
00DE    89 C3                     MOV         BX,AX 
00E0    B1 04                     MOV         CL,0x04 
00E2    D3 E0                     SHL         AX,CL 
00E4    01 D8                     ADD         AX,BX 
00E6    B1 03                     MOV         CL,0x03 
00E8    D3 E0                     SHL         AX,CL 
00EA    8C D3                     MOV         BX,SS 
00EC    05 00 00                  ADD         AX,offset Dns::__4rnkjhDNS_Rec_t far Dns::dnsTable[] 
00EF    8E DB                     MOV         DS,BX 
00F1    89 C3                     MOV         BX,AX 
00F3                          L$9:
00F3    81 C3 80 00               ADD         BX,0x0080 
00F7    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
00FA    26 8B 15                  MOV         DX,word ptr ES:[DI] 
00FD    26 8B 45 02               MOV         AX,word ptr ES:0x2[DI] 
0101    89 17                     MOV         word ptr [BX],DX 
0103    89 47 02                  MOV         word ptr 0x2[BX],AX 
0106    31 C0                     XOR         AX,AX 
0108    31 D2                     XOR         DX,DX 
010A    9A 00 00 00 00            CALL        time_ 
010F    89 C6                     MOV         SI,AX 
0111    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0114    98                        CBW         
0115    B1 04                     MOV         CL,0x04 
0117    89 C3                     MOV         BX,AX 
0119    D3 E3                     SHL         BX,CL 
011B    01 C3                     ADD         BX,AX 
011D    B1 03                     MOV         CL,0x03 
011F    D3 E3                     SHL         BX,CL 
0121    36 89 B7 84 00            MOV         word ptr SS:Dns::__4rnkjhDNS_Rec_t far Dns::dnsTable[]+0x84[BX],SI 
0126    36 89 97 86 00            MOV         word ptr SS:Dns::__4rnkjhDNS_Rec_t far Dns::dnsTable[]+0x86[BX],DX 
012B    89 EC                     MOV         SP,BP 
012D    5D                        POP         BP 
012E    5F                        POP         DI 
012F    5E                        POP         SI 
0130    CB                        RETF        
0131                          L$10:
0131    EB 39                     JMP         L$13 
0133                          L$11:
0133    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0136    FE C0                     INC         AL 
0138    36 A2 00 00               MOV         byte ptr SS:char unsigned far Dns::entries,AL 
013C                          L$12:
013C    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
013F    98                        CBW         
0140    89 C3                     MOV         BX,AX 
0142    B1 04                     MOV         CL,0x04 
0144    D3 E0                     SHL         AX,CL 
0146    01 D8                     ADD         AX,BX 
0148    B1 03                     MOV         CL,0x03 
014A    D3 E0                     SHL         AX,CL 
014C    8C D6                     MOV         SI,SS 
014E    BA 00 00                  MOV         DX,offset Dns::__4rnkjhDNS_Rec_t far Dns::dnsTable[] 
0151    01 C2                     ADD         DX,AX 
0153    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0156    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0159    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
015C    89 D0                     MOV         AX,DX 
015E    8C D2                     MOV         DX,SS 
0160    9A 00 00 00 00            CALL        strcpy_ 
0165    8E DE                     MOV         DS,SI 
0167    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
016A    EB 87                     JMP         L$9 
016C                          L$13:
016C    88 56 FE                  MOV         byte ptr -0x2[BP],DL 
016F    FE C2                     INC         DL 
0171    E9 20 FF                  JMP         L$4 

Routine Size: 264 bytes,    Routine Base: dns_TEXT + 006C

0174                          void far Dns::deleteFromCache( char const far * ):
0174    53                        PUSH        BX 
0175    51                        PUSH        CX 
0176    56                        PUSH        SI 
0177    57                        PUSH        DI 
0178    0E                        PUSH        CS 
0179    E8 00 00                  CALL        char signed far Dns::find( char const far * ) 
017C    88 C2                     MOV         DL,AL 
017E    3C FF                     CMP         AL,0xff 
0180    75 05                     JNE         L$14 
0182    5F                        POP         DI 
0183    5E                        POP         SI 
0184    59                        POP         CX 
0185    5B                        POP         BX 
0186    CB                        RETF        
0187                          L$14:
0187    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far Dns::entries 
018B    FE C8                     DEC         AL 
018D    88 C3                     MOV         BL,AL 
018F    30 FF                     XOR         BH,BH 
0191    B1 04                     MOV         CL,0x04 
0193    89 DE                     MOV         SI,BX 
0195    D3 E6                     SHL         SI,CL 
0197    01 DE                     ADD         SI,BX 
0199    B1 03                     MOV         CL,0x03 
019B    D3 E6                     SHL         SI,CL 
019D    88 D0                     MOV         AL,DL 
019F    98                        CBW         
01A0    B1 04                     MOV         CL,0x04 
01A2    89 C7                     MOV         DI,AX 
01A4    D3 E7                     SHL         DI,CL 
01A6    01 C7                     ADD         DI,AX 
01A8    B1 03                     MOV         CL,0x03 
01AA    D3 E7                     SHL         DI,CL 
01AC    B9 44 00                  MOV         CX,0x0044 
01AF    8C D0                     MOV         AX,SS 
01B1    8E C0                     MOV         ES,AX 
01B3    36 8D BD 00 00            LEA         DI,Dns::__4rnkjhDNS_Rec_t far Dns::dnsTable[][DI] 
01B8    8E D8                     MOV         DS,AX 
01BA    36 8D B4 00 00            LEA         SI,Dns::__4rnkjhDNS_Rec_t far Dns::dnsTable[][SI] 
01BF    F3 A5                     REP MOVSW   
01C1    88 D8                     MOV         AL,BL 
01C3    36 A2 00 00               MOV         byte ptr SS:char unsigned far Dns::entries,AL 
01C7    5F                        POP         DI 
01C8    5E                        POP         SI 
01C9    59                        POP         CX 
01CA    5B                        POP         BX 
01CB    CB                        RETF        

Routine Size: 88 bytes,    Routine Base: dns_TEXT + 0174

01CC                          char signed far Dns::init():
01CC    53                        PUSH        BX 
01CD    51                        PUSH        CX 
01CE    BB 00 00                  MOV         BX,offset void far Dns::udpHandler( char unsigned const far *, UdpHeader const far * ) 
01D1    B9 00 00                  MOV         CX,seg void far Dns::udpHandler( char unsigned const far *, UdpHeader const far * ) 
01D4    B8 21 04                  MOV         AX,0x0421 
01D7    9A 00 00 00 00            CALL        char signed far Udp::registerCallback( short unsigned, void (far *)()) 
01DC    59                        POP         CX 
01DD    5B                        POP         BX 
01DE    CB                        RETF        
01DF    FC                        CLD         

Routine Size: 20 bytes,    Routine Base: dns_TEXT + 01CC

01E0                          void far Dns::stop():
01E0    B8 21 04                  MOV         AX,0x0421 
01E3    EA 00 00 00 00            JMP         char signed far Udp::unregisterCallback( short unsigned ) 

Routine Size: 8 bytes,    Routine Base: dns_TEXT + 01E0

01E8                          void far Dns::setInitialSendSpin( char unsigned ):
01E8    36 A2 00 00               MOV         byte ptr SS:char unsigned far Dns_initialSendSpin,AL 
01EC    CB                        RETF        
01ED    FC                        CLD         

Routine Size: 6 bytes,    Routine Base: dns_TEXT + 01E8

01EE                          char signed far Dns::resolve( char const far *, char unsigned far *, char unsigned ):
01EE    56                        PUSH        SI 
01EF    57                        PUSH        DI 
01F0    55                        PUSH        BP 
01F1    89 E5                     MOV         BP,SP 
01F3    83 EC 12                  SUB         SP,0x0012 
01F6    89 C6                     MOV         SI,AX 
01F8    89 56 F6                  MOV         word ptr -0xa[BP],DX 
01FB    89 DF                     MOV         DI,BX 
01FD    89 4E F8                  MOV         word ptr -0x8[BP],CX 
0200    8E DA                     MOV         DS,DX 
0202    80 3C 00                  CMP         byte ptr [SI],0x00 
0205    75 0C                     JNE         L$15 
0207    B3 FD                     MOV         BL,0xfd 
0209    88 D8                     MOV         AL,BL 
020B    89 EC                     MOV         SP,BP 
020D    5D                        POP         BP 
020E    5F                        POP         DI 
020F    5E                        POP         SI 
0210    CA 02 00                  RETF        0x0002 
0213                          L$15:
0213    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
0217    9A 00 00 00 00            CALL        strlen_ 
021C    89 C1                     MOV         CX,AX 
021E    30 D2                     XOR         DL,DL 
0220                          L$16:
0220    38 CA                     CMP         DL,CL 
0222    73 4F                     JAE         L$21 
0224    88 D3                     MOV         BL,DL 
0226    30 FF                     XOR         BH,BH 
0228    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
022B    89 46 FA                  MOV         word ptr -0x6[BP],AX 
022E    01 F3                     ADD         BX,SI 
0230    8E D8                     MOV         DS,AX 
0232    8A 07                     MOV         AL,byte ptr [BX] 
0234    30 E4                     XOR         AH,AH 
0236    9A 00 00 00 00            CALL        isdigit_ 
023B    85 C0                     TEST        AX,AX 
023D    74 04                     JE          L$18 
023F                          L$17:
023F    FE C2                     INC         DL 
0241    EB DD                     JMP         L$16 
0243                          L$18:
0243    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0246    80 3F 2E                  CMP         byte ptr [BX],0x2e 
0249    74 F4                     JE          L$17 
024B                          L$19:
024B    36 A1 00 00               MOV         AX,word ptr SS:char unsigned far Dns::NameServer[] 
024F    36 8B 1E 02 00            MOV         BX,word ptr SS:char unsigned far Dns::NameServer[]+0x2 
0254    36 3B 1E 02 00            CMP         BX,word ptr SS:char unsigned const far IpInvalid[]+0x2 
0259    75 07                     JNE         L$20 
025B    36 3B 06 00 00            CMP         AX,word ptr SS:char unsigned const far IpInvalid[] 
0260    74 6A                     JE          L$22 
0262                          L$20:
0262    80 F9 7F                  CMP         CL,0x7f 
0265    72 71                     JB          L$23 
0267    B3 FF                     MOV         BL,0xff 
0269    88 D8                     MOV         AL,BL 
026B    89 EC                     MOV         SP,BP 
026D    5D                        POP         BP 
026E    5F                        POP         DI 
026F    5E                        POP         SI 
0270    CA 02 00                  RETF        0x0002 
0273                          L$21:
0273    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
0277    74 D2                     JE          L$19 
0279    8D 5E F4                  LEA         BX,-0xc[BP] 
027C    16                        PUSH        SS 
027D    53                        PUSH        BX 
027E    8D 5E F2                  LEA         BX,-0xe[BP] 
0281    16                        PUSH        SS 
0282    53                        PUSH        BX 
0283    8D 5E F0                  LEA         BX,-0x10[BP] 
0286    16                        PUSH        SS 
0287    53                        PUSH        BX 
0288    8D 5E EE                  LEA         BX,-0x12[BP] 
028B    16                        PUSH        SS 
028C    53                        PUSH        BX 
028D    B8 00 00                  MOV         AX,dns_DATA1 
0290    50                        PUSH        AX 
0291    B8 00 00                  MOV         AX,offset L$96 
0294    50                        PUSH        AX 
0295    FF 76 F6                  PUSH        word ptr -0xa[BP] 
0298    56                        PUSH        SI 
0299    9A 00 00 00 00            CALL        sscanf_ 
029E    83 C4 18                  ADD         SP,0x0018 
02A1    3D 04 00                  CMP         AX,0x0004 
02A4    75 A5                     JNE         L$19 
02A6    8A 46 EE                  MOV         AL,byte ptr -0x12[BP] 
02A9    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
02AC    88 05                     MOV         byte ptr [DI],AL 
02AE    8A 46 F0                  MOV         AL,byte ptr -0x10[BP] 
02B1    88 45 01                  MOV         byte ptr 0x1[DI],AL 
02B4    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
02B7    88 45 02                  MOV         byte ptr 0x2[DI],AL 
02BA    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
02BD    88 45 03                  MOV         byte ptr 0x3[DI],AL 
02C0    30 DB                     XOR         BL,BL 
02C2    88 D8                     MOV         AL,BL 
02C4    89 EC                     MOV         SP,BP 
02C6    5D                        POP         BP 
02C7    5F                        POP         DI 
02C8    5E                        POP         SI 
02C9    CA 02 00                  RETF        0x0002 
02CC                          L$22:
02CC    B3 FE                     MOV         BL,0xfe 
02CE    88 D8                     MOV         AL,BL 
02D0    89 EC                     MOV         SP,BP 
02D2    5D                        POP         BP 
02D3    5F                        POP         DI 
02D4    5E                        POP         SI 
02D5    CA 02 00                  RETF        0x0002 
02D8                          L$23:
02D8    89 F0                     MOV         AX,SI 
02DA    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
02DD    0E                        PUSH        CS 
02DE    E8 00 00                  CALL        char signed far Dns::find( char const far * ) 
02E1    3C FF                     CMP         AL,0xff 
02E3    75 1B                     JNE         L$25 
02E5    30 C0                     XOR         AL,AL 
02E7    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
02EA    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
02ED                          L$24:
02ED    38 C8                     CMP         AL,CL 
02EF    73 47                     JAE         L$27 
02F1    88 C3                     MOV         BL,AL 
02F3    30 FF                     XOR         BH,BH 
02F5    01 F3                     ADD         BX,SI 
02F7    80 3F 2E                  CMP         byte ptr [BX],0x2e 
02FA    74 38                     JE          L$26 
02FC    FE C0                     INC         AL 
02FE    EB ED                     JMP         L$24 
0300                          L$25:
0300    98                        CBW         
0301    89 C3                     MOV         BX,AX 
0303    B1 04                     MOV         CL,0x04 
0305    D3 E0                     SHL         AX,CL 
0307    01 D8                     ADD         AX,BX 
0309    B1 03                     MOV         CL,0x03 
030B    D3 E0                     SHL         AX,CL 
030D    8C D3                     MOV         BX,SS 
030F    8E DB                     MOV         DS,BX 
0311    89 C3                     MOV         BX,AX 
0313    81 C3 00 00               ADD         BX,offset Dns::__4rnkjhDNS_Rec_t far Dns::dnsTable[] 
0317    81 C3 80 00               ADD         BX,0x0080 
031B    8B 0F                     MOV         CX,word ptr [BX] 
031D    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0320    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0323    89 0D                     MOV         word ptr [DI],CX 
0325    89 45 02                  MOV         word ptr 0x2[DI],AX 
0328    30 DB                     XOR         BL,BL 
032A    88 D8                     MOV         AL,BL 
032C    89 EC                     MOV         SP,BP 
032E    5D                        POP         BP 
032F    5F                        POP         DI 
0330    5E                        POP         SI 
0331    CA 02 00                  RETF        0x0002 
0334                          L$26:
0334    C6 46 FC 01               MOV         byte ptr -0x4[BP],0x01 
0338                          L$27:
0338    89 F3                     MOV         BX,SI 
033A    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
033D    B8 00 00                  MOV         AX,offset char far fullServerName[] 
0340    8C D2                     MOV         DX,SS 
0342    9A 00 00 00 00            CALL        strcpy_ 
0347    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
034B    75 37                     JNE         L$28 
034D    36 80 3E 00 00 00         CMP         byte ptr SS:char far Dns::Domain[],0x00 
0353    74 2F                     JE          L$28 
0355    BB 0C 00                  MOV         BX,offset L$97 
0358    B9 00 00                  MOV         CX,dns_DATA1 
035B    B8 00 00                  MOV         AX,offset char far fullServerName[] 
035E    8C D2                     MOV         DX,SS 
0360    9A 00 00 00 00            CALL        strcat_ 
0365    BB 00 00                  MOV         BX,offset char far Dns::Domain[] 
0368    8C D1                     MOV         CX,SS 
036A    B8 00 00                  MOV         AX,offset char far fullServerName[] 
036D    8C D2                     MOV         DX,SS 
036F    9A 00 00 00 00            CALL        strcat_ 
0374    B8 00 00                  MOV         AX,offset char far fullServerName[] 
0377    8C D2                     MOV         DX,SS 
0379    0E                        PUSH        CS 
037A    E8 00 00                  CALL        char signed far Dns::find( char const far * ) 
037D    3C FF                     CMP         AL,0xff 
037F    74 03                     JE          L$28 
0381    E9 7C FF                  JMP         L$25 
0384                          L$28:
0384    FF 76 F8                  PUSH        word ptr -0x8[BP] 
0387    57                        PUSH        DI 
0388    BB 00 00                  MOV         BX,offset char far fullServerName[] 
038B    8C D1                     MOV         CX,SS 
038D    89 F0                     MOV         AX,SI 
038F    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
0392    0E                        PUSH        CS 
0393    E8 00 00                  CALL        void far Dns::scanHostsFile( char const far *, char const far *, char unsigned far * ) 
0396    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0399    80 3D 00                  CMP         byte ptr [DI],0x00 
039C    75 1A                     JNE         L$29 
039E    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far Dns::queryPending,0x00 
03A4    75 2B                     JNE         L$30 
03A6    80 7E 0A 00               CMP         byte ptr 0xa[BP],0x00 
03AA    75 31                     JNE         L$31 
03AC    B3 03                     MOV         BL,0x03 
03AE    88 D8                     MOV         AL,BL 
03B0    89 EC                     MOV         SP,BP 
03B2    5D                        POP         BP 
03B3    5F                        POP         DI 
03B4    5E                        POP         SI 
03B5    CA 02 00                  RETF        0x0002 
03B8                          L$29:
03B8    89 FB                     MOV         BX,DI 
03BA    8C D9                     MOV         CX,DS 
03BC    89 F0                     MOV         AX,SI 
03BE    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
03C1    0E                        PUSH        CS 
03C2    E8 00 00                  CALL        void far Dns::addOrUpdate( char const far *, char unsigned far * ) 
03C5    30 DB                     XOR         BL,BL 
03C7    88 D8                     MOV         AL,BL 
03C9    89 EC                     MOV         SP,BP 
03CB    5D                        POP         BP 
03CC    5F                        POP         DI 
03CD    5E                        POP         SI 
03CE    CA 02 00                  RETF        0x0002 
03D1                          L$30:
03D1    B3 02                     MOV         BL,0x02 
03D3    88 D8                     MOV         AL,BL 
03D5    89 EC                     MOV         SP,BP 
03D7    5D                        POP         BP 
03D8    5F                        POP         DI 
03D9    5E                        POP         SI 
03DA    CA 02 00                  RETF        0x0002 
03DD                          L$31:
03DD    36 C6 06 00 00 01         MOV         byte ptr SS:char unsigned far Dns::queryPending,0x01 
03E3    31 C0                     XOR         AX,AX 
03E5    36 A3 00 00               MOV         word ptr SS:__anonymous_enum far Dns::lastQueryRc,AX 
03E9    B9 0E 01                  MOV         CX,0x010e 
03EC    31 DB                     XOR         BX,BX 
03EE    B8 00 00                  MOV         AX,offset Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery 
03F1    8C D2                     MOV         DX,SS 
03F3    9A 00 00 00 00            CALL        memset_ 
03F8    9A 00 00 00 00            CALL        rand_ 
03FD    36 A3 00 00               MOV         word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery,AX 
0401    36 8B 1E 00 00            MOV         BX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
0406    36 A1 02 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
040A    36 89 1E 02 00            MOV         word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x2,BX 
040F    36 A3 04 00               MOV         word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x4,AX 
0413    36 89 1E 06 00            MOV         word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x6,BX 
0418    36 A3 08 00               MOV         word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x8,AX 
041C    BB 00 00                  MOV         BX,offset char far fullServerName[] 
041F    8C D1                     MOV         CX,SS 
0421    B8 0A 00                  MOV         AX,offset Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0xa 
0424    8C D2                     MOV         DX,SS 
0426    9A 00 00 00 00            CALL        strcpy_ 
042B    36 8B 1E 00 00            MOV         BX,word ptr SS:char unsigned far Dns::NameServer[] 
0430    36 A1 02 00               MOV         AX,word ptr SS:char unsigned far Dns::NameServer[]+0x2 
0434    36 89 1E 8A 00            MOV         word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x8a,BX 
0439    36 A3 8C 00               MOV         word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x8c,AX 
043D    BB 00 00                  MOV         BX,offset char far fullServerName[] 
0440    8C D1                     MOV         CX,SS 
0442    B8 8E 00                  MOV         AX,offset Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x8e 
0445    8C D2                     MOV         DX,SS 
0447    9A 00 00 00 00            CALL        strcpy_ 
044C    36 FF 36 00 00            PUSH        word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery 
0451    BB 00 00                  MOV         BX,offset char far fullServerName[] 
0454    8C D1                     MOV         CX,SS 
0456    B8 00 00                  MOV         AX,offset char unsigned far Dns::NameServer[] 
0459    8C D2                     MOV         DX,SS 
045B    0E                        PUSH        CS 
045C    E8 00 00                  CALL        void far Dns::sendRequest( char unsigned far *, char const far *, short unsigned ) 
045F    B3 01                     MOV         BL,0x01 
0461    88 D8                     MOV         AL,BL 
0463    89 EC                     MOV         SP,BP 
0465    5D                        POP         BP 
0466    5F                        POP         DI 
0467    5E                        POP         SI 
0468    CA 02 00                  RETF        0x0002 
046B    FC                        CLD         

Routine Size: 638 bytes,    Routine Base: dns_TEXT + 01EE

046C                          void far Dns::sendRequest( char unsigned far *, char const far *, short unsigned ):
046C    56                        PUSH        SI 
046D    57                        PUSH        DI 
046E    55                        PUSH        BP 
046F    89 E5                     MOV         BP,SP 
0471    81 EC 3E 02               SUB         SP,0x023e 
0475    50                        PUSH        AX 
0476    52                        PUSH        DX 
0477    53                        PUSH        BX 
0478    51                        PUSH        CX 
0479    81 ED 86 02               SUB         BP,0x0286 
047D    8B 86 90 02               MOV         AX,word ptr 0x290[BP] 
0481    86 E0                     XCHG        AL,AH 
0483    89 46 72                  MOV         word ptr 0x72[BP],AX 
0486    80 66 74 00               AND         byte ptr 0x74[BP],0x00 
048A    80 4E 74 01               OR          byte ptr 0x74[BP],0x01 
048E    80 66 75 00               AND         byte ptr 0x75[BP],0x00 
0492    B8 01 00                  MOV         AX,0x0001 
0495    86 E0                     XCHG        AL,AH 
0497    89 46 76                  MOV         word ptr 0x76[BP],AX 
049A    31 C0                     XOR         AX,AX 
049C    89 46 78                  MOV         word ptr 0x78[BP],AX 
049F    89 46 7A                  MOV         word ptr 0x7a[BP],AX 
04A2    89 46 7C                  MOV         word ptr 0x7c[BP],AX 
04A5    30 DB                     XOR         BL,BL 
04A7    8D 46 7E                  LEA         AX,0x7e[BP] 
04AA    89 86 80 02               MOV         word ptr 0x280[BP],AX 
04AE    8C 96 82 02               MOV         word ptr 0x282[BP],SS 
04B2    8D 76 7F                  LEA         SI,0x7f[BP] 
04B5    8C 96 7E 02               MOV         word ptr 0x27e[BP],SS 
04B9    31 C9                     XOR         CX,CX 
04BB    8B 46 42                  MOV         AX,word ptr 0x42[BP] 
04BE    8B 56 40                  MOV         DX,word ptr 0x40[BP] 
04C1    9A 00 00 00 00            CALL        strlen_ 
04C6    89 C2                     MOV         DX,AX 
04C8                          L$32:
04C8    39 D1                     CMP         CX,DX 
04CA    73 34                     JAE         L$36 
04CC                          L$33:
04CC    39 D1                     CMP         CX,DX 
04CE    73 F8                     JAE         L$32 
04D0    8E 5E 40                  MOV         DS,word ptr 0x40[BP] 
04D3    8B 7E 42                  MOV         DI,word ptr 0x42[BP] 
04D6    01 CF                     ADD         DI,CX 
04D8    8A 05                     MOV         AL,byte ptr [DI] 
04DA    3C 2E                     CMP         AL,0x2e 
04DC    75 18                     JNE         L$35 
04DE    C5 BE 80 02               LDS         DI,dword ptr 0x280[BP] 
04E2    88 1D                     MOV         byte ptr [DI],BL 
04E4    89 B6 80 02               MOV         word ptr 0x280[BP],SI 
04E8    8B 86 7E 02               MOV         AX,word ptr 0x27e[BP] 
04EC    89 86 82 02               MOV         word ptr 0x282[BP],AX 
04F0    30 DB                     XOR         BL,BL 
04F2                          L$34:
04F2    41                        INC         CX 
04F3    46                        INC         SI 
04F4    EB D6                     JMP         L$33 
04F6                          L$35:
04F6    8E 9E 7E 02               MOV         DS,word ptr 0x27e[BP] 
04FA    88 04                     MOV         byte ptr [SI],AL 
04FC    FE C3                     INC         BL 
04FE    EB F2                     JMP         L$34 
0500                          L$36:
0500    C5 BE 80 02               LDS         DI,dword ptr 0x280[BP] 
0504    88 1D                     MOV         byte ptr [DI],BL 
0506    8E 9E 7E 02               MOV         DS,word ptr 0x27e[BP] 
050A    C6 04 00                  MOV         byte ptr [SI],0x00 
050D    46                        INC         SI 
050E    C6 04 00                  MOV         byte ptr [SI],0x00 
0511    46                        INC         SI 
0512    C6 04 01                  MOV         byte ptr [SI],0x01 
0515    46                        INC         SI 
0516    C6 04 00                  MOV         byte ptr [SI],0x00 
0519    46                        INC         SI 
051A    C6 04 01                  MOV         byte ptr [SI],0x01 
051D    80 C2 12                  ADD         DL,0x12 
0520    88 96 84 02               MOV         byte ptr 0x284[BP],DL 
0524    36 8B 36 00 00            MOV         SI,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
0529    36 8B 3E 02 00            MOV         DI,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
052E    B8 01 00                  MOV         AX,0x0001 
0531    50                        PUSH        AX 
0532    8D 56 48                  LEA         DX,0x48[BP] 
0535    16                        PUSH        SS 
0536    52                        PUSH        DX 
0537    8A 96 84 02               MOV         DL,byte ptr 0x284[BP] 
053B    30 F6                     XOR         DH,DH 
053D    52                        PUSH        DX 
053E    B9 35 00                  MOV         CX,0x0035 
0541    BB 21 04                  MOV         BX,0x0421 
0544    8B 46 46                  MOV         AX,word ptr 0x46[BP] 
0547    8B 56 44                  MOV         DX,word ptr 0x44[BP] 
054A    9A 00 00 00 00            CALL        char signed far Udp::sendUdp( char unsigned const far *, short unsigned, short unsigned, short unsigned, char unsigned far *, char unsigned ) 
054F    3C FF                     CMP         AL,0xff 
0551    75 03                     JNE         L$38 
0553                          L$37:
0553    E9 90 00                  JMP         L$45 
0556                          L$38:
0556    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far Dns_initialSendSpin,0x00 
055C    74 F5                     JE          L$37 
055E                          L$39:
055E    3C 01                     CMP         AL,0x01 
0560    75 F1                     JNE         L$37 
0562    36 8B 16 00 00            MOV         DX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
0567    29 F2                     SUB         DX,SI 
0569    36 8B 0E 02 00            MOV         CX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
056E    19 F9                     SBB         CX,DI 
0570    75 E1                     JNE         L$37 
0572    83 FA 09                  CMP         DX,0x0009 
0575    77 DC                     JA          L$37 
0577    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far Buffer_first 
057B    36 3A 06 00 00            CMP         AL,byte ptr SS:char unsigned far Buffer_next 
0580    75 6E                     JNE         L$46 
0582    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far mTCP_sleepCallEnabled,0x00 
0588    74 0F                     JE          L$40 
058A    CD 28                     INT         0x28 
058C    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far mTCP_releaseTimesliceEnabled,0x00 
0592    74 05                     JE          L$40 
0594    B8 80 16                  MOV         AX,0x1680 
0597    CD 2F                     INT         0x2f 
0599                          L$40:
0599    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far Ip::fragsInReassembly,0x00 
059F    74 05                     JE          L$41 
05A1    9A 00 00 00 00            CALL        void far Ip::purgeOverdue() 
05A6                          L$41:
05A6    36 83 3E 00 00 00         CMP         word ptr SS:short unsigned far Arp::pendingEntries,0x0000 
05AC    74 05                     JE          L$42 
05AE    9A 00 00 00 00            CALL        void far Arp::driveArp2() 
05B3                          L$42:
05B3    36 83 3E 00 00 00         CMP         word ptr SS:short unsigned far Tcp::Pending_Sent,0x0000 
05B9    74 3C                     JE          L$47 
05BB                          L$43:
05BB    9A 00 00 00 00            CALL        void far Tcp::drivePackets2() 
05C0                          L$44:
05C0    BA 01 00                  MOV         DX,0x0001 
05C3    52                        PUSH        DX 
05C4    8D 4E 48                  LEA         CX,0x48[BP] 
05C7    16                        PUSH        SS 
05C8    51                        PUSH        CX 
05C9    8A 96 84 02               MOV         DL,byte ptr 0x284[BP] 
05CD    52                        PUSH        DX 
05CE    B9 35 00                  MOV         CX,0x0035 
05D1    BB 21 04                  MOV         BX,0x0421 
05D4    8B 46 46                  MOV         AX,word ptr 0x46[BP] 
05D7    8B 56 44                  MOV         DX,word ptr 0x44[BP] 
05DA    9A 00 00 00 00            CALL        char signed far Udp::sendUdp( char unsigned const far *, short unsigned, short unsigned, short unsigned, char unsigned far *, char unsigned ) 
05DF    3C FF                     CMP         AL,0xff 
05E1    74 03                     JE          L$45 
05E3    E9 78 FF                  JMP         L$39 
05E6                          L$45:
05E6    8D A6 86 02               LEA         SP,0x286[BP] 
05EA    5D                        POP         BP 
05EB    5F                        POP         DI 
05EC    5E                        POP         SI 
05ED    CA 02 00                  RETF        0x0002 
05F0                          L$46:
05F0    9A 00 00 00 00            CALL        void far Packet_process_internal() 
05F5    EB A2                     JMP         L$40 
05F7                          L$47:
05F7    36 83 3E 00 00 00         CMP         word ptr SS:short unsigned far Tcp::Pending_Outgoing,0x0000 
05FD    75 BC                     JNE         L$43 
05FF    EB BF                     JMP         L$44 
0601    FC                        CLD         
0602                          char far * far decodeName( DNSpacket far *, char far *, char far * ):
0602    56                        PUSH        SI 
0603    57                        PUSH        DI 
0604    55                        PUSH        BP 
0605    89 E5                     MOV         BP,SP 
0607    83 EC 0E                  SUB         SP,0x000e 
060A    50                        PUSH        AX 
060B    52                        PUSH        DX 
060C    89 DE                     MOV         SI,BX 
060E    89 4E F6                  MOV         word ptr -0xa[BP],CX 
0611    8B 7E 08                  MOV         DI,word ptr 0x8[BP] 
0614    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
0618    89 5E F2                  MOV         word ptr -0xe[BP],BX 
061B    89 C8                     MOV         AX,CX 
061D    89 4E F4                  MOV         word ptr -0xc[BP],CX 
0620    30 C8                     XOR         AL,CL 
0622    88 46 FA                  MOV         byte ptr -0x6[BP],AL 
0625    8E D9                     MOV         DS,CX 
0627    8A 04                     MOV         AL,byte ptr [SI] 
0629    84 C0                     TEST        AL,AL 
062B    74 3F                     JE          L$50 
062D                          L$48:
062D    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0630    8A 04                     MOV         AL,byte ptr [SI] 
0632    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
0635    84 C0                     TEST        AL,AL 
0637    74 4D                     JE          L$52 
0639    46                        INC         SI 
063A    3C BF                     CMP         AL,0xbf 
063C    76 4A                     JBE         L$53 
063E    80 7E FA 00               CMP         byte ptr -0x6[BP],0x00 
0642    74 3A                     JE          L$51 
0644                          L$49:
0644    C6 46 FA 01               MOV         byte ptr -0x6[BP],0x01 
0648    8A 76 FC                  MOV         DH,byte ptr -0x4[BP] 
064B    80 E6 3F                  AND         DH,0x3f 
064E    30 D2                     XOR         DL,DL 
0650    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0653    8A 04                     MOV         AL,byte ptr [SI] 
0655    30 E4                     XOR         AH,AH 
0657    2D 0C 00                  SUB         AX,0x000c 
065A    01 D0                     ADD         AX,DX 
065C    8B 76 F0                  MOV         SI,word ptr -0x10[BP] 
065F    83 C6 36                  ADD         SI,0x0036 
0662    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
0665    89 5E F6                  MOV         word ptr -0xa[BP],BX 
0668    01 C6                     ADD         SI,AX 
066A    EB C1                     JMP         L$48 
066C                          L$50:
066C    8E 5E 0A                  MOV         DS,word ptr 0xa[BP] 
066F    88 05                     MOV         byte ptr [DI],AL 
0671    89 D8                     MOV         AX,BX 
0673    40                        INC         AX 
0674    89 CA                     MOV         DX,CX 
0676    89 EC                     MOV         SP,BP 
0678    5D                        POP         BP 
0679    5F                        POP         DI 
067A    5E                        POP         SI 
067B    C2 04 00                  RET         0x0004 
067E                          L$51:
067E    89 76 F2                  MOV         word ptr -0xe[BP],SI 
0681    8C 5E F4                  MOV         word ptr -0xc[BP],DS 
0684    EB BE                     JMP         L$49 
0686                          L$52:
0686    EB 5F                     JMP         L$55 
0688                          L$53:
0688    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
068B    30 E4                     XOR         AH,AH 
068D    8A 56 FC                  MOV         DL,byte ptr -0x4[BP] 
0690    88 56 F8                  MOV         byte ptr -0x8[BP],DL 
0693    88 66 F9                  MOV         byte ptr -0x7[BP],AH 
0696    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0699    01 C2                     ADD         DX,AX 
069B    81 FA 80 00               CMP         DX,0x0080 
069F    7D 32                     JGE         L$54 
06A1    8A 56 FC                  MOV         DL,byte ptr -0x4[BP] 
06A4    30 F6                     XOR         DH,DH 
06A6    52                        PUSH        DX 
06A7    01 F8                     ADD         AX,DI 
06A9    89 F3                     MOV         BX,SI 
06AB    8C D9                     MOV         CX,DS 
06AD    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
06B0    9A 00 00 00 00            CALL        memcpy_ 
06B5    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
06B8    00 46 FE                  ADD         byte ptr -0x2[BP],AL 
06BB    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
06BE    30 E4                     XOR         AH,AH 
06C0    8E 5E 0A                  MOV         DS,word ptr 0xa[BP] 
06C3    89 FB                     MOV         BX,DI 
06C5    01 C3                     ADD         BX,AX 
06C7    C6 07 2E                  MOV         byte ptr [BX],0x2e 
06CA    FE 46 FE                  INC         byte ptr -0x2[BP] 
06CD    03 76 F8                  ADD         SI,word ptr -0x8[BP] 
06D0    E9 5A FF                  JMP         L$48 
06D3                          L$54:
06D3    BB 0E 00                  MOV         BX,offset L$98 
06D6    B9 00 00                  MOV         CX,dns_DATA1 
06D9    89 F8                     MOV         AX,DI 
06DB    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
06DE    9A 00 00 00 00            CALL        strcpy_ 
06E3    C6 46 FE 09               MOV         byte ptr -0x2[BP],0x09 
06E7                          L$55:
06E7    80 7E FA 00               CMP         byte ptr -0x6[BP],0x00 
06EB    74 09                     JE          L$56 
06ED    8B 76 F2                  MOV         SI,word ptr -0xe[BP] 
06F0    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
06F3    89 46 F6                  MOV         word ptr -0xa[BP],AX 
06F6                          L$56:
06F6    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
06F9    30 E4                     XOR         AH,AH 
06FB    46                        INC         SI 
06FC    8E 5E 0A                  MOV         DS,word ptr 0xa[BP] 
06FF    89 FB                     MOV         BX,DI 
0701    01 C3                     ADD         BX,AX 
0703    88 67 FF                  MOV         byte ptr -0x1[BX],AH 
0706    89 F0                     MOV         AX,SI 
0708    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
070B    89 EC                     MOV         SP,BP 
070D    5D                        POP         BP 
070E    5F                        POP         DI 
070F    5E                        POP         SI 
0710    C2 04 00                  RET         0x0004 
0713    FC                        CLD         

Routine Size: 680 bytes,    Routine Base: dns_TEXT + 046C

0714                          void far Dns::udpHandler( char unsigned const far *, UdpHeader const far * ):
0714    56                        PUSH        SI 
0715    57                        PUSH        DI 
0716    55                        PUSH        BP 
0717    89 E5                     MOV         BP,SP 
0719    81 EC 16 01               SUB         SP,0x0116 
071D    50                        PUSH        AX 
071E    52                        PUSH        DX 
071F    81 ED 80 00               SUB         BP,0x0080 
0723    89 C7                     MOV         DI,AX 
0725    8E DA                     MOV         DS,DX 
0727    89 56 6C                  MOV         word ptr 0x6c[BP],DX 
072A    89 C3                     MOV         BX,AX 
072C    8B 47 2A                  MOV         AX,word ptr 0x2a[BX] 
072F    86 E0                     XCHG        AL,AH 
0731    89 C2                     MOV         DX,AX 
0733    8E 9E 66 FF               MOV         DS,word ptr -0x9a[BP] 
0737    8B 47 2E                  MOV         AX,word ptr 0x2e[BX] 
073A    86 E0                     XCHG        AL,AH 
073C    88 46 74                  MOV         byte ptr 0x74[BP],AL 
073F    8E 9E 66 FF               MOV         DS,word ptr -0x9a[BP] 
0743    8B 47 30                  MOV         AX,word ptr 0x30[BX] 
0746    86 E0                     XCHG        AL,AH 
0748    88 46 76                  MOV         byte ptr 0x76[BP],AL 
074B    8E 9E 66 FF               MOV         DS,word ptr -0x9a[BP] 
074F    8B 47 32                  MOV         AX,word ptr 0x32[BX] 
0752    86 E0                     XCHG        AL,AH 
0754    88 46 78                  MOV         byte ptr 0x78[BP],AL 
0757    8E 9E 66 FF               MOV         DS,word ptr -0x9a[BP] 
075B    8B 47 34                  MOV         AX,word ptr 0x34[BX] 
075E    86 E0                     XCHG        AL,AH 
0760    88 46 7A                  MOV         byte ptr 0x7a[BP],AL 
0763    36 3B 16 00 00            CMP         DX,word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery 
0768    74 03                     JE          L$57 
076A    E9 CC 00                  JMP         L$66 
076D                          L$57:
076D    8B 86 66 FF               MOV         AX,word ptr -0x9a[BP] 
0771    89 46 72                  MOV         word ptr 0x72[BP],AX 
0774    89 FE                     MOV         SI,DI 
0776    83 C6 36                  ADD         SI,0x0036 
0779    C7 46 6E 00 00            MOV         word ptr 0x6e[BP],0x0000 
077E                          L$58:
077E    8A 46 74                  MOV         AL,byte ptr 0x74[BP] 
0781    30 E4                     XOR         AH,AH 
0783    3B 46 6E                  CMP         AX,word ptr 0x6e[BP] 
0786    7E 03                     JLE         L$59 
0788    E9 E4 00                  JMP         L$69 
078B                          L$59:
078B    C6 46 7E 01               MOV         byte ptr 0x7e[BP],0x01 
078F                          L$60:
078F    8A 46 76                  MOV         AL,byte ptr 0x76[BP] 
0792                          L$61:
0792    88 46 7C                  MOV         byte ptr 0x7c[BP],AL 
0795                          L$62:
0795    C7 46 6E 00 00            MOV         word ptr 0x6e[BP],0x0000 
079A                          L$63:
079A    8A 46 7C                  MOV         AL,byte ptr 0x7c[BP] 
079D    30 E4                     XOR         AH,AH 
079F    3B 46 6E                  CMP         AX,word ptr 0x6e[BP] 
07A2    7F 03                     JG          L$64 
07A4    E9 F9 00                  JMP         L$70 
07A7                          L$64:
07A7    8D 96 6A FF               LEA         DX,-0x96[BP] 
07AB    16                        PUSH        SS 
07AC    52                        PUSH        DX 
07AD    89 F3                     MOV         BX,SI 
07AF    8B 4E 72                  MOV         CX,word ptr 0x72[BP] 
07B2    89 F8                     MOV         AX,DI 
07B4    8B 56 6C                  MOV         DX,word ptr 0x6c[BP] 
07B7    E8 00 00                  CALL        char far * far decodeName( DNSpacket far *, char far *, char far * ) 
07BA    89 C3                     MOV         BX,AX 
07BC    89 56 70                  MOV         word ptr 0x70[BP],DX 
07BF    8E DA                     MOV         DS,DX 
07C1    8B 07                     MOV         AX,word ptr [BX] 
07C3    86 E0                     XCHG        AL,AH 
07C5    89 C2                     MOV         DX,AX 
07C7    8B 46 70                  MOV         AX,word ptr 0x70[BP] 
07CA    89 46 72                  MOV         word ptr 0x72[BP],AX 
07CD    89 DE                     MOV         SI,BX 
07CF    83 C6 02                  ADD         SI,0x0002 
07D2    8E D8                     MOV         DS,AX 
07D4    8B 04                     MOV         AX,word ptr [SI] 
07D6    86 E0                     XCHG        AL,AH 
07D8    83 C6 02                  ADD         SI,0x0002 
07DB    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
07DE    8B 04                     MOV         AX,word ptr [SI] 
07E0    8B 5C 02                  MOV         BX,word ptr 0x2[SI] 
07E3    86 E0                     XCHG        AL,AH 
07E5    86 FB                     XCHG        BL,BH 
07E7    93                        XCHG        AX,BX 
07E8    83 C6 04                  ADD         SI,0x0004 
07EB    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
07EE    8B 04                     MOV         AX,word ptr [SI] 
07F0    86 E0                     XCHG        AL,AH 
07F2    89 46 6A                  MOV         word ptr 0x6a[BP],AX 
07F5    83 C6 02                  ADD         SI,0x0002 
07F8    83 FA 01                  CMP         DX,0x0001 
07FB    75 4F                     JNE         L$68 
07FD    3A 56 7E                  CMP         DL,byte ptr 0x7e[BP] 
0800    75 2E                     JNE         L$65 
0802    8C D1                     MOV         CX,SS 
0804    8D 9E 6A FF               LEA         BX,-0x96[BP] 
0808    B8 8E 00                  MOV         AX,offset Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x8e 
080B    8C D2                     MOV         DX,SS 
080D    9A 00 00 00 00            CALL        stricmp_ 
0812    85 C0                     TEST        AX,AX 
0814    75 1A                     JNE         L$65 
0816    89 F3                     MOV         BX,SI 
0818    8B 4E 70                  MOV         CX,word ptr 0x70[BP] 
081B    B8 0A 00                  MOV         AX,offset Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0xa 
081E    8C D2                     MOV         DX,SS 
0820    0E                        PUSH        CS 
0821    E8 00 00                  CALL        void far Dns::addOrUpdate( char const far *, char unsigned far * ) 
0824    30 C0                     XOR         AL,AL 
0826    36 A2 00 00               MOV         byte ptr SS:char unsigned far Dns::queryPending,AL 
082A    30 E4                     XOR         AH,AH 
082C    36 A3 00 00               MOV         word ptr SS:__anonymous_enum far Dns::lastQueryRc,AX 
0830                          L$65:
0830    03 76 6A                  ADD         SI,word ptr 0x6a[BP] 
0833    FF 46 6E                  INC         word ptr 0x6e[BP] 
0836    E9 61 FF                  JMP         L$63 
0839                          L$66:
0839    89 F8                     MOV         AX,DI 
083B    8B 96 66 FF               MOV         DX,word ptr -0x9a[BP] 
083F    9A 00 00 00 00            CALL        void far Buffer_free( char unsigned const far * ) 
0844                          L$67:
0844    8D A6 80 00               LEA         SP,0x80[BP] 
0848    5D                        POP         BP 
0849    5F                        POP         DI 
084A    5E                        POP         SI 
084B    CB                        RETF        
084C                          L$68:
084C    83 FA 02                  CMP         DX,0x0002 
084F    75 69                     JNE         L$72 
0851    8D 96 6A FF               LEA         DX,-0x96[BP] 
0855    16                        PUSH        SS 
0856    52                        PUSH        DX 
0857    89 F3                     MOV         BX,SI 
0859    8B 4E 70                  MOV         CX,word ptr 0x70[BP] 
085C    89 F8                     MOV         AX,DI 
085E    8B 56 6C                  MOV         DX,word ptr 0x6c[BP] 
0861    E8 00 00                  CALL        char far * far decodeName( DNSpacket far *, char far *, char far * ) 
0864    89 C6                     MOV         SI,AX 
0866    89 56 72                  MOV         word ptr 0x72[BP],DX 
0869    FF 46 6E                  INC         word ptr 0x6e[BP] 
086C    E9 2B FF                  JMP         L$63 
086F                          L$69:
086F    8D 56 EA                  LEA         DX,-0x16[BP] 
0872    16                        PUSH        SS 
0873    52                        PUSH        DX 
0874    89 F3                     MOV         BX,SI 
0876    8B 4E 72                  MOV         CX,word ptr 0x72[BP] 
0879    89 F8                     MOV         AX,DI 
087B    8B 56 6C                  MOV         DX,word ptr 0x6c[BP] 
087E    E8 00 00                  CALL        char far * far decodeName( DNSpacket far *, char far *, char far * ) 
0881    89 C3                     MOV         BX,AX 
0883    8E DA                     MOV         DS,DX 
0885    8B 07                     MOV         AX,word ptr [BX] 
0887    86 E0                     XCHG        AL,AH 
0889    89 56 72                  MOV         word ptr 0x72[BP],DX 
088C    89 DE                     MOV         SI,BX 
088E    83 C6 02                  ADD         SI,0x0002 
0891    8E DA                     MOV         DS,DX 
0893    8B 04                     MOV         AX,word ptr [SI] 
0895    86 E0                     XCHG        AL,AH 
0897    83 C6 02                  ADD         SI,0x0002 
089A    FF 46 6E                  INC         word ptr 0x6e[BP] 
089D    E9 DE FE                  JMP         L$58 
08A0                          L$70:
08A0    FE 46 7E                  INC         byte ptr 0x7e[BP] 
08A3    8A 46 7E                  MOV         AL,byte ptr 0x7e[BP] 
08A6    3C 04                     CMP         AL,0x04 
08A8    73 5B                     JAE         L$77 
08AA    3C 03                     CMP         AL,0x03 
08AC    75 0E                     JNE         L$73 
08AE    8A 46 7A                  MOV         AL,byte ptr 0x7a[BP] 
08B1    E9 DE FE                  JMP         L$61 
08B4                          L$71:
08B4    8A 46 78                  MOV         AL,byte ptr 0x78[BP] 
08B7    E9 D8 FE                  JMP         L$61 
08BA                          L$72:
08BA    EB 0E                     JMP         L$75 
08BC                          L$73:
08BC    3C 02                     CMP         AL,0x02 
08BE    74 F4                     JE          L$71 
08C0    3C 01                     CMP         AL,0x01 
08C2    75 03                     JNE         L$74 
08C4    E9 C8 FE                  JMP         L$60 
08C7                          L$74:
08C7    E9 CB FE                  JMP         L$62 
08CA                          L$75:
08CA    83 FA 05                  CMP         DX,0x0005 
08CD    75 2E                     JNE         L$76 
08CF    8D 96 6A FF               LEA         DX,-0x96[BP] 
08D3    16                        PUSH        SS 
08D4    52                        PUSH        DX 
08D5    89 F3                     MOV         BX,SI 
08D7    8B 4E 70                  MOV         CX,word ptr 0x70[BP] 
08DA    89 F8                     MOV         AX,DI 
08DC    8B 56 6C                  MOV         DX,word ptr 0x6c[BP] 
08DF    E8 00 00                  CALL        char far * far decodeName( DNSpacket far *, char far *, char far * ) 
08E2    89 C6                     MOV         SI,AX 
08E4    89 56 72                  MOV         word ptr 0x72[BP],DX 
08E7    8C D1                     MOV         CX,SS 
08E9    8D 9E 6A FF               LEA         BX,-0x96[BP] 
08ED    B8 8E 00                  MOV         AX,offset Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x8e 
08F0    8C D2                     MOV         DX,SS 
08F2    9A 00 00 00 00            CALL        strcpy_ 
08F7    FF 46 6E                  INC         word ptr 0x6e[BP] 
08FA    E9 9D FE                  JMP         L$63 
08FD                          L$76:
08FD    01 C6                     ADD         SI,AX 
08FF    FF 46 6E                  INC         word ptr 0x6e[BP] 
0902    E9 95 FE                  JMP         L$63 
0905                          L$77:
0905    8B 86 68 FF               MOV         AX,word ptr -0x98[BP] 
0909    8B 96 66 FF               MOV         DX,word ptr -0x9a[BP] 
090D    9A 00 00 00 00            CALL        void far Buffer_free( char unsigned const far * ) 
0912    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far Dns::queryPending,0x00 
0918    75 03                     JNE         L$78 
091A    E9 27 FF                  JMP         L$67 
091D                          L$78:
091D    8E 5E 6C                  MOV         DS,word ptr 0x6c[BP] 
0920    8A 45 2D                  MOV         AL,byte ptr 0x2d[DI] 
0923    24 0F                     AND         AL,0x0f 
0925    74 14                     JE          L$79 
0927    36 C6 06 00 00 00         MOV         byte ptr SS:char unsigned far Dns::queryPending,0x00 
092D    30 E4                     XOR         AH,AH 
092F    36 A3 00 00               MOV         word ptr SS:__anonymous_enum far Dns::lastQueryRc,AX 
0933    8D A6 80 00               LEA         SP,0x80[BP] 
0937    5D                        POP         BP 
0938    5F                        POP         DI 
0939    5E                        POP         SI 
093A    CB                        RETF        
093B                          L$79:
093B    36 A2 00 00               MOV         byte ptr SS:char unsigned far Dns::queryPending,AL 
093F    36 C7 06 00 00 FE FF      MOV         word ptr SS:__anonymous_enum far Dns::lastQueryRc,0xfffe 
0946    8D A6 80 00               LEA         SP,0x80[BP] 
094A    5D                        POP         BP 
094B    5F                        POP         DI 
094C    5E                        POP         SI 
094D    CB                        RETF        

Routine Size: 570 bytes,    Routine Base: dns_TEXT + 0714

094E                          void far Dns::drivePendingQuery1():
094E    52                        PUSH        DX 
094F    36 8B 16 00 00            MOV         DX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
0954    36 A1 02 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
0958    36 2B 16 06 00            SUB         DX,word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x6 
095D    36 1B 06 08 00            SBB         AX,word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x8 
0962    75 05                     JNE         L$80 
0964    83 FA 24                  CMP         DX,0x0024 
0967    72 28                     JB          L$82 
0969                          L$80:
0969    36 8B 16 00 00            MOV         DX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
096E    36 A1 02 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
0972    36 2B 16 02 00            SUB         DX,word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x2 
0977    36 1B 06 04 00            SBB         AX,word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x4 
097C    75 06                     JNE         L$81 
097E    81 FA B5 00               CMP         DX,0x00b5 
0982    76 0F                     JBE         L$83 
0984                          L$81:
0984    36 C6 06 00 00 00         MOV         byte ptr SS:char unsigned far Dns::queryPending,0x00 
098A    36 C7 06 00 00 FF FF      MOV         word ptr SS:__anonymous_enum far Dns::lastQueryRc,0xffff 
0991                          L$82:
0991    5A                        POP         DX 
0992    CB                        RETF        
0993                          L$83:
0993    0E                        PUSH        CS 
0994    E8 00 00                  CALL        void far Dns::drivePendingQuery2() 
0997    5A                        POP         DX 
0998    CB                        RETF        
0999    FC                        CLD         

Routine Size: 76 bytes,    Routine Base: dns_TEXT + 094E

099A                          void far Dns::drivePendingQuery2():
099A    53                        PUSH        BX 
099B    51                        PUSH        CX 
099C    52                        PUSH        DX 
099D    36 A1 00 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
09A1    36 8B 16 02 00            MOV         DX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
09A6    36 A3 06 00               MOV         word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x6,AX 
09AA    36 89 16 08 00            MOV         word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x8,DX 
09AF    36 FF 06 00 00            INC         word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery 
09B4    36 FF 36 00 00            PUSH        word ptr SS:Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery 
09B9    BB 8E 00                  MOV         BX,offset Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x8e 
09BC    8C D1                     MOV         CX,SS 
09BE    B8 8A 00                  MOV         AX,offset Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery+0x8a 
09C1    8C D2                     MOV         DX,SS 
09C3    0E                        PUSH        CS 
09C4    E8 00 00                  CALL        void far Dns::sendRequest( char unsigned far *, char const far *, short unsigned ) 
09C7    5A                        POP         DX 
09C8    59                        POP         CX 
09C9    5B                        POP         BX 
09CA    CB                        RETF        
09CB    FC                        CLD         

Routine Size: 50 bytes,    Routine Base: dns_TEXT + 099A

09CC                          void far Dns::scanHostsFile( char const far *, char const far *, char unsigned far * ):
09CC    56                        PUSH        SI 
09CD    57                        PUSH        DI 
09CE    55                        PUSH        BP 
09CF    89 E5                     MOV         BP,SP 
09D1    83 EC 0C                  SUB         SP,0x000c 
09D4    50                        PUSH        AX 
09D5    52                        PUSH        DX 
09D6    53                        PUSH        BX 
09D7    51                        PUSH        CX 
09D8    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
09DB    C6 47 03 00               MOV         byte ptr 0x3[BX],0x00 
09DF    8A 47 03                  MOV         AL,byte ptr 0x3[BX] 
09E2    88 47 02                  MOV         byte ptr 0x2[BX],AL 
09E5    88 47 01                  MOV         byte ptr 0x1[BX],AL 
09E8    88 07                     MOV         byte ptr [BX],AL 
09EA    36 80 3E 00 00 00         CMP         byte ptr SS:char far Dns::HostsFilename[],0x00 
09F0    75 08                     JNE         L$85 
09F2                          L$84:
09F2    89 EC                     MOV         SP,BP 
09F4    5D                        POP         BP 
09F5    5F                        POP         DI 
09F6    5E                        POP         SI 
09F7    CA 04 00                  RETF        0x0004 
09FA                          L$85:
09FA    BB 17 00                  MOV         BX,offset L$99 
09FD    B9 00 00                  MOV         CX,dns_DATA1 
0A00    B8 00 00                  MOV         AX,offset char far Dns::HostsFilename[] 
0A03    8C D2                     MOV         DX,SS 
0A05    9A 00 00 00 00            CALL        fopen_ 
0A0A    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0A0D    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0A10    85 D2                     TEST        DX,DX 
0A12    75 04                     JNE         L$86 
0A14    85 C0                     TEST        AX,AX 
0A16    74 DA                     JE          L$84 
0A18                          L$86:
0A18    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0A1B    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0A1E    9A 00 00 00 00            CALL        feof_ 
0A23    85 C0                     TEST        AX,AX 
0A25    74 03                     JE          L$88 
0A27                          L$87:
0A27    E9 F5 00                  JMP         L$95 
0A2A                          L$88:
0A2A    FF 76 FE                  PUSH        word ptr -0x2[BP] 
0A2D    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0A30    BB 50 00                  MOV         BX,0x0050 
0A33    B8 00 00                  MOV         AX,offset char far lineBuffer[] 
0A36    8C D2                     MOV         DX,SS 
0A38    9A 00 00 00 00            CALL        fgets_ 
0A3D    85 D2                     TEST        DX,DX 
0A3F    75 04                     JNE         L$89 
0A41    85 C0                     TEST        AX,AX 
0A43    74 E2                     JE          L$87 
0A45                          L$89:
0A45    36 80 3E 00 00 23         CMP         byte ptr SS:char far lineBuffer[],0x23 
0A4B    74 CB                     JE          L$86 
0A4D    B8 80 00                  MOV         AX,0x0080 
0A50    50                        PUSH        AX 
0A51    BB 00 00                  MOV         BX,offset char far token[] 
0A54    8C D1                     MOV         CX,SS 
0A56    B8 00 00                  MOV         AX,offset char far lineBuffer[] 
0A59    8C D2                     MOV         DX,SS 
0A5B    9A 00 00 00 00            CALL        char far * far Utils::getNextToken( char far *, char far *, short unsigned ) 
0A60    89 C6                     MOV         SI,AX 
0A62    89 D7                     MOV         DI,DX 
0A64    36 80 3E 00 00 00         CMP         byte ptr SS:char far token[],0x00 
0A6A    74 AC                     JE          L$86 
0A6C    8D 46 F6                  LEA         AX,-0xa[BP] 
0A6F    16                        PUSH        SS 
0A70    50                        PUSH        AX 
0A71    8D 56 FA                  LEA         DX,-0x6[BP] 
0A74    16                        PUSH        SS 
0A75    52                        PUSH        DX 
0A76    8D 56 F4                  LEA         DX,-0xc[BP] 
0A79    16                        PUSH        SS 
0A7A    52                        PUSH        DX 
0A7B    8D 56 F8                  LEA         DX,-0x8[BP] 
0A7E    16                        PUSH        SS 
0A7F    52                        PUSH        DX 
0A80    B8 00 00                  MOV         AX,dns_DATA1 
0A83    50                        PUSH        AX 
0A84    B8 19 00                  MOV         AX,offset L$100 
0A87    50                        PUSH        AX 
0A88    16                        PUSH        SS 
0A89    B8 00 00                  MOV         AX,offset char far token[] 
0A8C    50                        PUSH        AX 
0A8D    9A 00 00 00 00            CALL        sscanf_ 
0A92    83 C4 18                  ADD         SP,0x0018 
0A95    3D 04 00                  CMP         AX,0x0004 
0A98    74 0E                     JE          L$90 
0A9A    B8 25 00                  MOV         AX,offset L$101 
0A9D    BA 00 00                  MOV         DX,dns_DATA1 
0AA0    9A 00 00 00 00            CALL        puts_ 
0AA5    E9 70 FF                  JMP         L$86 
0AA8                          L$90:
0AA8    85 FF                     TEST        DI,DI 
0AAA    75 07                     JNE         L$92 
0AAC    85 F6                     TEST        SI,SI 
0AAE    75 03                     JNE         L$92 
0AB0                          L$91:
0AB0    E9 65 FF                  JMP         L$86 
0AB3                          L$92:
0AB3    B8 80 00                  MOV         AX,0x0080 
0AB6    50                        PUSH        AX 
0AB7    BB 00 00                  MOV         BX,offset char far token[] 
0ABA    8C D1                     MOV         CX,SS 
0ABC    89 F0                     MOV         AX,SI 
0ABE    89 FA                     MOV         DX,DI 
0AC0    9A 00 00 00 00            CALL        char far * far Utils::getNextToken( char far *, char far *, short unsigned ) 
0AC5    89 C6                     MOV         SI,AX 
0AC7    89 D7                     MOV         DI,DX 
0AC9    36 80 3E 00 00 00         CMP         byte ptr SS:char far token[],0x00 
0ACF    74 DF                     JE          L$91 
0AD1    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
0AD4    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
0AD7    B8 00 00                  MOV         AX,offset char far token[] 
0ADA    8C D2                     MOV         DX,SS 
0ADC    9A 00 00 00 00            CALL        stricmp_ 
0AE1    85 C0                     TEST        AX,AX 
0AE3    75 1D                     JNE         L$94 
0AE5                          L$93:
0AE5    8A 46 F8                  MOV         AL,byte ptr -0x8[BP] 
0AE8    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0AEB    88 07                     MOV         byte ptr [BX],AL 
0AED    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
0AF0    88 47 01                  MOV         byte ptr 0x1[BX],AL 
0AF3    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
0AF6    88 47 02                  MOV         byte ptr 0x2[BX],AL 
0AF9    8A 46 F6                  MOV         AL,byte ptr -0xa[BP] 
0AFC    88 47 03                  MOV         byte ptr 0x3[BX],AL 
0AFF    E9 16 FF                  JMP         L$86 
0B02                          L$94:
0B02    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
0B05    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
0B08    80 3F 00                  CMP         byte ptr [BX],0x00 
0B0B    74 9B                     JE          L$90 
0B0D    8C D9                     MOV         CX,DS 
0B0F    B8 00 00                  MOV         AX,offset char far token[] 
0B12    8C D2                     MOV         DX,SS 
0B14    9A 00 00 00 00            CALL        stricmp_ 
0B19    85 C0                     TEST        AX,AX 
0B1B    74 C8                     JE          L$93 
0B1D    EB 89                     JMP         L$90 
0B1F                          L$95:
0B1F    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0B22    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0B25    9A 00 00 00 00            CALL        fclose_ 
0B2A    89 EC                     MOV         SP,BP 
0B2C    5D                        POP         BP 
0B2D    5F                        POP         DI 
0B2E    5E                        POP         SI 
0B2F    CA 04 00                  RETF        0x0004 

Routine Size: 358 bytes,    Routine Base: dns_TEXT + 09CC

No disassembly errors

List of external references

SYMBOL
-------
__anonymous_enum far Dns::lastQueryRc
			03E7 082E 0931 0942 098D 
char far * far decodeName( DNSpacket far *, char far *, char far * )
			07B8 0862 087F 08E0 
char far * far Utils::getNextToken( char far *, char far *, short unsigned )
			0A5C 0AC1 
char far Dns::Domain[]	0350 0366 
char far Dns::HostsFilename[]
			09ED 0A01 
char far fullServerName[]
			033E 035C 036B 0375 0389 041D 043E 0452 
char far lineBuffer[]	0A34 0A48 0A57 
char far token[]	0A52 0A67 0A8A 0AB8 0ACC 0AD8 0B10 
char signed far Dns::find( char const far * )
			007D 017A 02DF 037B 
char signed far Udp::registerCallback( short unsigned, void (far *)())
			01D8 
char signed far Udp::sendUdp( char unsigned const far *, short unsigned, short unsigned, short unsigned, char unsigned far *, char unsigned )
			054B 05DB 
char signed far Udp::unregisterCallback( short unsigned )
			01E4 
char unsigned const far IpInvalid[]
			0257 025E 
char unsigned far Buffer_first
			0579 
char unsigned far Buffer_next
			057E 
char unsigned far Dns::entries
			0003 0024 0088 0097 013A 0189 01C5 
char unsigned far Dns::NameServer[]
			024D 0252 042E 0432 0457 
char unsigned far Dns::queryPending
			03A1 03E0 0828 0915 092A 093D 0987 
char unsigned far Dns_initialSendSpin
			01EA 0559 
char unsigned far Ip::fragsInReassembly
			059C 
char unsigned far mTCP_releaseTimesliceEnabled
			058F 
char unsigned far mTCP_sleepCallEnabled
			0585 
Dns::__4rnkjhDNS_Rec_t far Dns::dnsTable[]
			004B 00BE 00C3 00C8 00D1 00ED 0124 0129 014F 01B6 01BD 0315 
Dns::__7baff2DNS_Pending_Rec_t far Dns::pendingQuery
			03EF 03FF 040D 0411 0416 041A 0422 0437 043B 0443 044F 0766 0809 081C 08EE 095B 0960 0975 097A 09A8 09AD 09B2 09B7 09BA 09BF 
fclose_			0B26 
feof_			0A1F 
fgets_			0A39 
fopen_			0A06 
isdigit_		0237 
long unsigned volatile far Timer_CurrentTicks
			0404 0408 0527 052C 0565 056C 0952 0956 096C 0970 099F 09A4 
memcpy_			06B1 
memset_			03F4 
puts_			0AA1 
rand_			03F9 
short unsigned far Arp::pendingEntries
			05A9 
short unsigned far Tcp::Pending_Outgoing
			05FA 
short unsigned far Tcp::Pending_Sent
			05B6 
sscanf_			029A 0A8E 
strcat_			0361 0370 
strcpy_			0161 0343 0427 0448 06DF 08F3 
stricmp_		0052 080E 0ADD 0B15 
strlen_			0218 04C2 
time_			010B 
void far Arp::driveArp2()
			05AF 
void far Buffer_free( char unsigned const far * )
			0840 090E 
void far Dns::addOrUpdate( char const far *, char unsigned far * )
			03C3 0822 
void far Dns::drivePendingQuery2()
			0995 
void far Dns::scanHostsFile( char const far *, char const far *, char unsigned far * )
			0394 
void far Dns::sendRequest( char unsigned far *, char const far *, short unsigned )
			045D 09C5 
void far Dns::udpHandler( char unsigned const far *, UdpHeader const far * )
			01CF 01D2 
void far Ip::purgeOverdue()
			05A2 
void far Packet_process_internal()
			05F1 
void far Tcp::drivePackets2()
			05BC 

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
0088    50 00 00 00                                     DD	L$102
008C    58 00 00 00                                     DD	L$103
0090    5F 00 00 00                                     DD	L$104
0094    69 00 00 00                                     DD	L$105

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

Segment: dns_DATA1 BYTE USE16 00000074 bytes
0000                          L$96:
0000    25 64 2E 25 64 2E 25 64 2E 25 64 00             %d.%d.%d.%d.
000C                          L$97:
000C    2E 00                                           ..
000E                          L$98:
000E    21 54 4F 4F 5F 42 49 47 00                      !TOO_BIG.
0017                          L$99:
0017    72 00                                           r.
0019                          L$100:
0019    25 64 2E 25 64 2E 25 64 2E 25 64 00             %d.%d.%d.%d.
0025                          L$101:
0025    53 6B 69 70 70 69 6E 67 20 69 6E 76 61 6C 69 64 Skipping invalid
0035    20 49 50 20 61 64 64 72 65 73 73 20 69 6E 20 68  IP address in h
0045    6F 73 74 73 20 66 69 6C 65 2E 00                osts file..
0050                          L$102:
0050    55 6E 6B 6E 6F 77 6E 00                         Unknown.
0058                          L$103:
0058    41 6E 73 77 65 72 00                            Answer.
005F                          L$104:
005F    41 75 74 68 6F 72 69 74 79 00                   Authority.
0069                          L$105:
0069    41 64 64 69 74 69 6F 6E 61 6C 00                Additional.

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
__anonymous_enum far Dns::lastQueryRc
			_BSS			00000006
char far Dns::Domain[]	_DATA			00000000
char far Dns::HostsFilename[]
			_DATA			00000038
char signed far Dns::find( char const far * )
			dns_TEXT		00000008
char signed far Dns::init()
			dns_TEXT		000001CC
char signed far Dns::resolve( char const far *, char unsigned far *, char unsigned )
			dns_TEXT		000001EE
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
			dns_TEXT		0000006C
void far Dns::deleteFromCache( char const far * )
			dns_TEXT		00000174
void far Dns::drivePendingQuery1()
			dns_TEXT		0000094E
void far Dns::drivePendingQuery2()
			dns_TEXT		0000099A
void far Dns::flushCache()
			dns_TEXT		00000000
void far Dns::scanHostsFile( char const far *, char const far *, char unsigned far * )
			dns_TEXT		000009CC
void far Dns::sendRequest( char unsigned far *, char const far *, short unsigned )
			dns_TEXT		0000046C
void far Dns::setInitialSendSpin( char unsigned )
			dns_TEXT		000001E8
void far Dns::stop()	dns_TEXT		000001E0
void far Dns::udpHandler( char unsigned const far *, UdpHeader const far * )
			dns_TEXT		00000714
