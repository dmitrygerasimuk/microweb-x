Module: F:\DOS\MICROWEB\dev\lib\mTCP\TCPLIB\udp.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: udp_TEXT PARA USE16 0000036F bytes
0000                          void far Udp::dumpStats( __iobuf far * ):
0000    53                        PUSH        BX 
0001    36 FF 36 02 00            PUSH        word ptr SS:long unsigned far Udp::Fragments_Sent+0x2 
0006    36 FF 36 00 00            PUSH        word ptr SS:long unsigned far Udp::Fragments_Sent 
000B    36 FF 36 02 00            PUSH        word ptr SS:long unsigned far Udp::ChecksumErrors+0x2 
0010    36 FF 36 00 00            PUSH        word ptr SS:long unsigned far Udp::ChecksumErrors 
0015    36 FF 36 02 00            PUSH        word ptr SS:long unsigned far Udp::NoHandler+0x2 
001A    36 FF 36 00 00            PUSH        word ptr SS:long unsigned far Udp::NoHandler 
001F    36 FF 36 02 00            PUSH        word ptr SS:long unsigned far Udp::Packets_Received+0x2 
0024    36 FF 36 00 00            PUSH        word ptr SS:long unsigned far Udp::Packets_Received 
0029    36 FF 36 02 00            PUSH        word ptr SS:long unsigned far Udp::Packets_Sent+0x2 
002E    36 FF 36 00 00            PUSH        word ptr SS:long unsigned far Udp::Packets_Sent 
0033    BB 00 00                  MOV         BX,udp_DATA1 
0036    53                        PUSH        BX 
0037    BB 00 00                  MOV         BX,offset L$27 
003A    53                        PUSH        BX 
003B    52                        PUSH        DX 
003C    50                        PUSH        AX 
003D    9A 00 00 00 00            CALL        fprintf_ 
0042    83 C4 1C                  ADD         SP,0x001c 
0045    5B                        POP         BX 
0046    CB                        RETF        
0047    FC                        CLD         

Routine Size: 72 bytes,    Routine Base: udp_TEXT + 0000

0048                          short unsigned far Udp::getUnusedCallbackPort():
0048    53                        PUSH        BX 
0049    51                        PUSH        CX 
004A    52                        PUSH        DX 
004B                          L$1:
004B    BB 6C 00                  MOV         BX,0x006c 
004E    B8 40 00                  MOV         AX,0x0040 
0051    8E D8                     MOV         DS,AX 
0053    8B 0F                     MOV         CX,word ptr [BX] 
0055    81 F9 00 04               CMP         CX,0x0400 
0059    72 1E                     JB          L$4 
005B                          L$2:
005B    30 E4                     XOR         AH,AH 
005D    30 C0                     XOR         AL,AL 
005F                          L$3:
005F    36 3A 06 00 00            CMP         AL,byte ptr SS:char unsigned far Udp::callbackPorts 
0064    73 18                     JAE         L$5 
0066    88 C2                     MOV         DL,AL 
0068    30 F6                     XOR         DH,DH 
006A    89 D3                     MOV         BX,DX 
006C    D1 E3                     SHL         BX,0x01 
006E    36 3B 8F 00 00            CMP         CX,word ptr SS:short unsigned far Udp::callbackList[][BX] 
0073    74 D6                     JE          L$1 
0075    FE C0                     INC         AL 
0077    EB E6                     JMP         L$3 
0079                          L$4:
0079    80 C5 04                  ADD         CH,0x04 
007C    EB DD                     JMP         L$2 
007E                          L$5:
007E    84 E4                     TEST        AH,AH 
0080    75 C9                     JNE         L$1 
0082    89 C8                     MOV         AX,CX 
0084    5A                        POP         DX 
0085    59                        POP         CX 
0086    5B                        POP         BX 
0087    CB                        RETF        

Routine Size: 64 bytes,    Routine Base: udp_TEXT + 0048

0088                          char signed far Udp::registerCallback( short unsigned, void (far *)()):
0088    52                        PUSH        DX 
0089    56                        PUSH        SI 
008A    57                        PUSH        DI 
008B    89 C2                     MOV         DX,AX 
008D    89 DF                     MOV         DI,BX 
008F    36 80 3E 00 00 01         CMP         byte ptr SS:char unsigned far Udp::callbackPorts,0x01 
0095    74 1A                     JE          L$7 
0097    30 C0                     XOR         AL,AL 
0099                          L$6:
0099    36 3A 06 00 00            CMP         AL,byte ptr SS:char unsigned far Udp::callbackPorts 
009E    73 17                     JAE         L$8 
00A0    88 C3                     MOV         BL,AL 
00A2    30 FF                     XOR         BH,BH 
00A4    D1 E3                     SHL         BX,0x01 
00A6    36 3B 97 00 00            CMP         DX,word ptr SS:short unsigned far Udp::callbackList[][BX] 
00AB    74 04                     JE          L$7 
00AD    FE C0                     INC         AL 
00AF    EB E8                     JMP         L$6 
00B1                          L$7:
00B1    B0 FF                     MOV         AL,0xff 
00B3    5F                        POP         DI 
00B4    5E                        POP         SI 
00B5    5A                        POP         DX 
00B6    CB                        RETF        
00B7                          L$8:
00B7    36 8A 1E 00 00            MOV         BL,byte ptr SS:char unsigned far Udp::callbackPorts 
00BC    30 FF                     XOR         BH,BH 
00BE    89 DE                     MOV         SI,BX 
00C0    D1 E6                     SHL         SI,0x01 
00C2    36 89 94 00 00            MOV         word ptr SS:short unsigned far Udp::callbackList[][SI],DX 
00C7    89 DE                     MOV         SI,BX 
00C9    D1 E6                     SHL         SI,0x01 
00CB    D1 E6                     SHL         SI,0x01 
00CD    36 89 BC 00 00            MOV         word ptr SS:void (far * far Udp::callbackFunctions[])( char unsigned const far *, UdpHeader const far * )[SI],DI 
00D2    36 89 8C 02 00            MOV         word ptr SS:void (far * far Udp::callbackFunctions[])( char unsigned const far *, UdpHeader const far * )+0x2[SI],CX 
00D7    30 C0                     XOR         AL,AL 
00D9    FE C3                     INC         BL 
00DB    36 88 1E 00 00            MOV         byte ptr SS:char unsigned far Udp::callbackPorts,BL 
00E0    5F                        POP         DI 
00E1    5E                        POP         SI 
00E2    5A                        POP         DX 
00E3    CB                        RETF        

Routine Size: 92 bytes,    Routine Base: udp_TEXT + 0088

00E4                          char signed far Udp::unregisterCallback( short unsigned ):
00E4    53                        PUSH        BX 
00E5    51                        PUSH        CX 
00E6    52                        PUSH        DX 
00E7    56                        PUSH        SI 
00E8    89 C1                     MOV         CX,AX 
00EA    30 C0                     XOR         AL,AL 
00EC                          L$9:
00EC    36 3A 06 00 00            CMP         AL,byte ptr SS:char unsigned far Udp::callbackPorts 
00F1    73 53                     JAE         L$11 
00F3    88 C2                     MOV         DL,AL 
00F5    30 F6                     XOR         DH,DH 
00F7    89 D3                     MOV         BX,DX 
00F9    D1 E3                     SHL         BX,0x01 
00FB    36 3B 8F 00 00            CMP         CX,word ptr SS:short unsigned far Udp::callbackList[][BX] 
0100    74 04                     JE          L$10 
0102    FE C0                     INC         AL 
0104    EB E6                     JMP         L$9 
0106                          L$10:
0106    36 FE 0E 00 00            DEC         byte ptr SS:char unsigned far Udp::callbackPorts 
010B    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far Udp::callbackPorts 
010F    30 E4                     XOR         AH,AH 
0111    89 C6                     MOV         SI,AX 
0113    D1 E6                     SHL         SI,0x01 
0115    36 8B 8C 00 00            MOV         CX,word ptr SS:short unsigned far Udp::callbackList[][SI] 
011A    36 89 8F 00 00            MOV         word ptr SS:short unsigned far Udp::callbackList[][BX],CX 
011F    89 C3                     MOV         BX,AX 
0121    D1 E3                     SHL         BX,0x01 
0123    D1 E3                     SHL         BX,0x01 
0125    89 D6                     MOV         SI,DX 
0127    D1 E6                     SHL         SI,0x01 
0129    D1 E6                     SHL         SI,0x01 
012B    36 8B 97 00 00            MOV         DX,word ptr SS:void (far * far Udp::callbackFunctions[])( char unsigned const far *, UdpHeader const far * )[BX] 
0130    36 8B 87 02 00            MOV         AX,word ptr SS:void (far * far Udp::callbackFunctions[])( char unsigned const far *, UdpHeader const far * )+0x2[BX] 
0135    36 89 94 00 00            MOV         word ptr SS:void (far * far Udp::callbackFunctions[])( char unsigned const far *, UdpHeader const far * )[SI],DX 
013A    36 89 84 02 00            MOV         word ptr SS:void (far * far Udp::callbackFunctions[])( char unsigned const far *, UdpHeader const far * )+0x2[SI],AX 
013F    30 C0                     XOR         AL,AL 
0141    5E                        POP         SI 
0142    5A                        POP         DX 
0143    59                        POP         CX 
0144    5B                        POP         BX 
0145    CB                        RETF        
0146                          L$11:
0146    B0 FF                     MOV         AL,0xff 
0148    5E                        POP         SI 
0149    5A                        POP         DX 
014A    59                        POP         CX 
014B    5B                        POP         BX 
014C    CB                        RETF        
014D    FC                        CLD         

Routine Size: 106 bytes,    Routine Base: udp_TEXT + 00E4

014E                          char signed far Udp::sendUdp( char unsigned const far *, short unsigned, short unsigned, short unsigned, char unsigned far *, char unsigned ):
014E    56                        PUSH        SI 
014F    57                        PUSH        DI 
0150    55                        PUSH        BP 
0151    89 E5                     MOV         BP,SP 
0153    83 EC 04                  SUB         SP,0x0004 
0156    50                        PUSH        AX 
0157    52                        PUSH        DX 
0158    53                        PUSH        BX 
0159    51                        PUSH        CX 
015A    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
015D    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
0160    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
0163    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far MyMTU 
0167    05 E4 FF                  ADD         AX,0xffe4 
016A    39 C7                     CMP         DI,AX 
016C    76 03                     JBE         L$12 
016E    E9 EC 00                  JMP         L$17 
0171                          L$12:
0171    89 F8                     MOV         AX,DI 
0173    05 2A 00                  ADD         AX,0x002a 
0176    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0179    80 7E 10 00               CMP         byte ptr 0x10[BP],0x00 
017D    75 03                     JNE         L$13 
017F    E9 E5 00                  JMP         L$18 
0182                          L$13:
0182    89 DE                     MOV         SI,BX 
0184    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0187                          L$14:
0187    83 C7 08                  ADD         DI,0x0008 
018A    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
018D    86 E0                     XCHG        AL,AH 
018F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0192    89 44 22                  MOV         word ptr 0x22[SI],AX 
0195    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0198    86 E0                     XCHG        AL,AH 
019A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
019D    89 44 24                  MOV         word ptr 0x24[SI],AX 
01A0    89 F8                     MOV         AX,DI 
01A2    86 E0                     XCHG        AL,AH 
01A4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01A7    89 44 26                  MOV         word ptr 0x26[SI],AX 
01AA    C7 44 28 00 00            MOV         word ptr 0x28[SI],0x0000 
01AF    57                        PUSH        DI 
01B0    B8 11 00                  MOV         AX,0x0011 
01B3    50                        PUSH        AX 
01B4    89 F0                     MOV         AX,SI 
01B6    05 22 00                  ADD         AX,0x0022 
01B9    1E                        PUSH        DS 
01BA    50                        PUSH        AX 
01BB    FF 76 F8                  PUSH        word ptr -0x8[BP] 
01BE    FF 76 FA                  PUSH        word ptr -0x6[BP] 
01C1    16                        PUSH        SS 
01C2    B8 00 00                  MOV         AX,offset char unsigned far MyIpAddr[] 
01C5    50                        PUSH        AX 
01C6    8C D0                     MOV         AX,SS 
01C8    8E D8                     MOV         DS,AX 
01CA    9A 00 00 00 00            CALL        _ip_p_chksum 
01CF    83 C4 10                  ADD         SP,0x0010 
01D2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01D5    89 44 28                  MOV         word ptr 0x28[SI],AX 
01D8    31 C0                     XOR         AX,AX 
01DA    50                        PUSH        AX 
01DB    50                        PUSH        AX 
01DC    57                        PUSH        DI 
01DD    FF 76 F8                  PUSH        word ptr -0x8[BP] 
01E0    FF 76 FA                  PUSH        word ptr -0x6[BP] 
01E3    89 F7                     MOV         DI,SI 
01E5    83 C7 0E                  ADD         DI,0x000e 
01E8    BB 11 00                  MOV         BX,0x0011 
01EB    89 F8                     MOV         AX,DI 
01ED    8C DA                     MOV         DX,DS 
01EF    9A 00 00 00 00            CALL        void far IpHeader::set( char unsigned, char unsigned const far *, short unsigned, char unsigned, short unsigned ) 
01F4    36 A1 00 00               MOV         AX,word ptr SS:char unsigned far MyEthAddr[] 
01F8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01FB    89 44 06                  MOV         word ptr 0x6[SI],AX 
01FE    36 A1 02 00               MOV         AX,word ptr SS:char unsigned far MyEthAddr[]+0x2 
0202    89 44 08                  MOV         word ptr 0x8[SI],AX 
0205    36 A1 04 00               MOV         AX,word ptr SS:char unsigned far MyEthAddr[]+0x4 
0209    89 44 0A                  MOV         word ptr 0xa[SI],AX 
020C    B8 00 08                  MOV         AX,0x0800 
020F    86 E0                     XCHG        AL,AH 
0211    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0214    89 44 0C                  MOV         word ptr 0xc[SI],AX 
0217    89 F3                     MOV         BX,SI 
0219    8C D9                     MOV         CX,DS 
021B    89 F8                     MOV         AX,DI 
021D    8C DA                     MOV         DX,DS 
021F    9A 00 00 00 00            CALL        char signed far IpHeader::setDestEth( char unsigned far * ) 
0224    88 C1                     MOV         CL,AL 
0226    84 C0                     TEST        AL,AL 
0228    75 19                     JNE         L$15 
022A    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
022D    89 F0                     MOV         AX,SI 
022F    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0232    9A 00 00 00 00            CALL        void far Packet_send_pkt( void far *, short unsigned ) 
0237    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Udp::Packets_Sent,0x0001 
023D    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Udp::Packets_Sent+0x2,0x0000 
0243                          L$15:
0243    80 7E 10 00               CMP         byte ptr 0x10[BP],0x00 
0247    75 0A                     JNE         L$16 
0249    89 F0                     MOV         AX,SI 
024B    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
024E    9A 00 00 00 00            CALL        free_ 
0253                          L$16:
0253    88 C8                     MOV         AL,CL 
0255    89 EC                     MOV         SP,BP 
0257    5D                        POP         BP 
0258    5F                        POP         DI 
0259    5E                        POP         SI 
025A    CA 08 00                  RETF        0x0008 
025D                          L$17:
025D    B0 FF                     MOV         AL,0xff 
025F    89 EC                     MOV         SP,BP 
0261    5D                        POP         BP 
0262    5F                        POP         DI 
0263    5E                        POP         SI 
0264    CA 08 00                  RETF        0x0008 
0267                          L$18:
0267    9A 00 00 00 00            CALL        malloc_ 
026C    89 C6                     MOV         SI,AX 
026E    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0271    85 D2                     TEST        DX,DX 
0273    75 0E                     JNE         L$19 
0275    85 C0                     TEST        AX,AX 
0277    75 0A                     JNE         L$19 
0279    B0 FF                     MOV         AL,0xff 
027B    89 EC                     MOV         SP,BP 
027D    5D                        POP         BP 
027E    5F                        POP         DI 
027F    5E                        POP         SI 
0280    CA 08 00                  RETF        0x0008 
0283                          L$19:
0283    57                        PUSH        DI 
0284    05 2A 00                  ADD         AX,0x002a 
0287    9A 00 00 00 00            CALL        memcpy_ 
028C    E9 F8 FE                  JMP         L$14 
028F    FC                        CLD         

Routine Size: 322 bytes,    Routine Base: udp_TEXT + 014E

0290                          void far Udp::process( char unsigned const far *, IpHeader far * ):
0290    56                        PUSH        SI 
0291    57                        PUSH        DI 
0292    55                        PUSH        BP 
0293    89 E5                     MOV         BP,SP 
0295    83 EC 0A                  SUB         SP,0x000a 
0298    89 C7                     MOV         DI,AX 
029A    89 56 FC                  MOV         word ptr -0x4[BP],DX 
029D    89 5E F6                  MOV         word ptr -0xa[BP],BX 
02A0    8E D9                     MOV         DS,CX 
02A2    8A 07                     MOV         AL,byte ptr [BX] 
02A4    24 0F                     AND         AL,0x0f 
02A6    30 E4                     XOR         AH,AH 
02A8    D1 E0                     SHL         AX,0x01 
02AA    D1 E0                     SHL         AX,0x01 
02AC    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Udp::Packets_Received,0x0001 
02B2    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Udp::Packets_Received+0x2,0x0000 
02B8    01 C3                     ADD         BX,AX 
02BA    89 5E F8                  MOV         word ptr -0x8[BP],BX 
02BD    89 4E FA                  MOV         word ptr -0x6[BP],CX 
02C0    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
02C3    86 E0                     XCHG        AL,AH 
02C5    89 C2                     MOV         DX,AX 
02C7    8E D9                     MOV         DS,CX 
02C9    8B 07                     MOV         AX,word ptr [BX] 
02CB    86 E0                     XCHG        AL,AH 
02CD    8E D9                     MOV         DS,CX 
02CF    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
02D2    86 E0                     XCHG        AL,AH 
02D4    89 C6                     MOV         SI,AX 
02D6    8E D9                     MOV         DS,CX 
02D8    83 7F 06 00               CMP         word ptr 0x6[BX],0x0000 
02DC    75 20                     JNE         L$22 
02DE                          L$20:
02DE    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
02E2                          L$21:
02E2    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
02E5    36 3A 06 00 00            CMP         AL,byte ptr SS:char unsigned far Udp::callbackPorts 
02EA    73 6B                     JAE         L$26 
02EC    30 E4                     XOR         AH,AH 
02EE    89 C3                     MOV         BX,AX 
02F0    D1 E3                     SHL         BX,0x01 
02F2    36 3B B7 00 00            CMP         SI,word ptr SS:short unsigned far Udp::callbackList[][BX] 
02F7    74 48                     JE          L$25 
02F9    FE 46 FE                  INC         byte ptr -0x2[BP] 
02FC    EB E4                     JMP         L$21 
02FE                          L$22:
02FE    52                        PUSH        DX 
02FF    B8 11 00                  MOV         AX,0x0011 
0302    50                        PUSH        AX 
0303    51                        PUSH        CX 
0304    53                        PUSH        BX 
0305    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0308    05 10 00                  ADD         AX,0x0010 
030B    51                        PUSH        CX 
030C    50                        PUSH        AX 
030D    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0310    05 0C 00                  ADD         AX,0x000c 
0313    51                        PUSH        CX 
0314    50                        PUSH        AX 
0315    8C D0                     MOV         AX,SS 
0317    8E D8                     MOV         DS,AX 
0319    9A 00 00 00 00            CALL        _ip_p_chksum 
031E    83 C4 10                  ADD         SP,0x0010 
0321    85 C0                     TEST        AX,AX 
0323    74 B9                     JE          L$20 
0325    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Udp::ChecksumErrors,0x0001 
032B    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Udp::ChecksumErrors+0x2,0x0000 
0331                          L$23:
0331    89 F8                     MOV         AX,DI 
0333    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0336    9A 00 00 00 00            CALL        void far Buffer_free( char unsigned const far * ) 
033B                          L$24:
033B    89 EC                     MOV         SP,BP 
033D    5D                        POP         BP 
033E    5F                        POP         DI 
033F    5E                        POP         SI 
0340    CB                        RETF        
0341                          L$25:
0341    89 C6                     MOV         SI,AX 
0343    D1 E6                     SHL         SI,0x01 
0345    D1 E6                     SHL         SI,0x01 
0347    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
034A    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
034D    89 F8                     MOV         AX,DI 
034F    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0352    36 FF 9C 00 00            CALL        dword ptr SS:void (far * far Udp::callbackFunctions[])( char unsigned const far *, UdpHeader const far * )[SI] 
0357                          L$26:
0357    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
035A    36 3A 06 00 00            CMP         AL,byte ptr SS:char unsigned far Udp::callbackPorts 
035F    75 DA                     JNE         L$24 
0361    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Udp::NoHandler,0x0001 
0367    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Udp::NoHandler+0x2,0x0000 
036D    EB C2                     JMP         L$23 

Routine Size: 223 bytes,    Routine Base: udp_TEXT + 0290

No disassembly errors

List of external references

SYMBOL
-------
_ip_p_chksum		01CB 031A 
char signed far IpHeader::setDestEth( char unsigned far * )
			0220 
char unsigned far MyEthAddr[]
			01F6 0200 0207 
char unsigned far MyIpAddr[]
			01C3 
char unsigned far Udp::callbackPorts
			0062 0092 009C 00BA 00DE 00EF 0109 010D 02E8 035D 
fprintf_		003E 
free_			024F 
long unsigned far Udp::ChecksumErrors
			000E 0013 0328 032E 
long unsigned far Udp::Fragments_Sent
			0004 0009 
long unsigned far Udp::NoHandler
			0018 001D 0364 036A 
long unsigned far Udp::Packets_Received
			0022 0027 02AF 02B5 
long unsigned far Udp::Packets_Sent
			002C 0031 023A 0240 
malloc_			0268 
memcpy_			0288 
short unsigned far MyMTU0165 
short unsigned far Udp::callbackList[]
			0071 00A9 00C5 00FE 0118 011D 02F5 
void (far * far Udp::callbackFunctions[])( char unsigned const far *, UdpHeader const far * )
			00D0 00D5 012E 0133 0138 013D 0355 
void far Buffer_free( char unsigned const far * )
			0337 
void far IpHeader::set( char unsigned, char unsigned const far *, short unsigned, char unsigned, short unsigned )
			01F0 
void far Packet_send_pkt( void far *, short unsigned )
			0233 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA BYTE USE16 00000000 bytes

Segment: _BSS PARA USE16 0000001C bytes
0000                          char unsigned far Udp::callbackPorts:
0002                          short unsigned far Udp::callbackList[]:
0004                          void (far * far Udp::callbackFunctions[])( char unsigned const far *, UdpHeader const far * ):
0008                          long unsigned far Udp::Packets_Sent:
000C                          long unsigned far Udp::Fragments_Sent:
0010                          long unsigned far Udp::Packets_Received:
0014                          long unsigned far Udp::NoHandler:
0018                          long unsigned far Udp::ChecksumErrors:

BSS Size: 28 bytes

Segment: udp_DATA1 BYTE USE16 0000004B bytes
0000                          L$27:
0000    55 64 70 3A 20 53 65 6E 74 20 25 6C 75 20 52 63 Udp: Sent %lu Rc
0010    76 64 20 25 6C 75 20 4E 6F 48 61 6E 64 6C 65 72 vd %lu NoHandler
0020    20 25 6C 75 20 43 68 65 63 6B 73 75 6D 20 65 72  %lu Checksum er
0030    72 73 20 25 6C 75 20 46 72 61 67 6D 65 6E 74 73 rs %lu Fragments
0040    20 73 65 6E 74 20 25 6C 75 0A 00                 sent %lu..

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
char signed far Udp::registerCallback( short unsigned, void (far *)())
			udp_TEXT		00000088
char signed far Udp::sendUdp( char unsigned const far *, short unsigned, short unsigned, short unsigned, char unsigned far *, char unsigned )
			udp_TEXT		0000014E
char signed far Udp::unregisterCallback( short unsigned )
			udp_TEXT		000000E4
char unsigned far Udp::callbackPorts
			_BSS			00000000
long unsigned far Udp::ChecksumErrors
			_BSS			00000018
long unsigned far Udp::Fragments_Sent
			_BSS			0000000C
long unsigned far Udp::NoHandler
			_BSS			00000014
long unsigned far Udp::Packets_Received
			_BSS			00000010
long unsigned far Udp::Packets_Sent
			_BSS			00000008
short unsigned far Udp::callbackList[]
			_BSS			00000002
short unsigned far Udp::getUnusedCallbackPort()
			udp_TEXT		00000048
void (far * far Udp::callbackFunctions[])( char unsigned const far *, UdpHeader const far * )
			_BSS			00000004
void far Udp::dumpStats( __iobuf far * )
			udp_TEXT		00000000
void far Udp::process( char unsigned const far *, IpHeader far * )
			udp_TEXT		00000290
