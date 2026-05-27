Module: F:\DOS\MICROWEB\dev\lib\mTCP\TCPLIB\tcp.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: tcp_TEXT PARA USE16 000027CD bytes
0000                          void far Tcp::dumpStats( __iobuf far * ):
0000    53                        PUSH        BX 
0001    36 FF 36 02 00            PUSH        word ptr SS:long unsigned far Tcp::ChecksumErrors+0x2 
0006    36 FF 36 00 00            PUSH        word ptr SS:long unsigned far Tcp::ChecksumErrors 
000B    36 FF 36 02 00            PUSH        word ptr SS:long unsigned far Tcp::Packets_DroppedNoSpace+0x2 
0010    36 FF 36 00 00            PUSH        word ptr SS:long unsigned far Tcp::Packets_DroppedNoSpace 
0015    36 FF 36 02 00            PUSH        word ptr SS:long unsigned far Tcp::Packets_SeqOrAckError+0x2 
001A    36 FF 36 00 00            PUSH        word ptr SS:long unsigned far Tcp::Packets_SeqOrAckError 
001F    36 FF 36 02 00            PUSH        word ptr SS:long unsigned far Tcp::Packets_Retransmitted+0x2 
0024    36 FF 36 00 00            PUSH        word ptr SS:long unsigned far Tcp::Packets_Retransmitted 
0029    36 FF 36 02 00            PUSH        word ptr SS:long unsigned far Tcp::Packets_Received+0x2 
002E    36 FF 36 00 00            PUSH        word ptr SS:long unsigned far Tcp::Packets_Received 
0033    36 FF 36 02 00            PUSH        word ptr SS:long unsigned far Tcp::Packets_Sent+0x2 
0038    36 FF 36 00 00            PUSH        word ptr SS:long unsigned far Tcp::Packets_Sent 
003D    BB 00 00                  MOV         BX,tcp_DATA1 
0040    53                        PUSH        BX 
0041    BB 00 00                  MOV         BX,offset L$399 
0044    53                        PUSH        BX 
0045    52                        PUSH        DX 
0046    50                        PUSH        AX 
0047    9A 00 00 00 00            CALL        fprintf_ 
004C    83 C4 20                  ADD         SP,0x0020 
004F    5B                        POP         BX 
0050    CB                        RETF        
0051    FC                        CLD         

Routine Size: 82 bytes,    Routine Base: tcp_TEXT + 0000

0052                          char signed far TcpBuffer::init( char unsigned ):
0052    53                        PUSH        BX 
0053    51                        PUSH        CX 
0054    52                        PUSH        DX 
0055    56                        PUSH        SI 
0056    57                        PUSH        DI 
0057    55                        PUSH        BP 
0058    89 E5                     MOV         BP,SP 
005A    83 EC 04                  SUB         SP,0x0004 
005D    88 C3                     MOV         BL,AL 
005F    30 C0                     XOR         AL,AL 
0061    36 A2 00 00               MOV         byte ptr SS:char unsigned far TcpBuffer::freeXmitBuffers,AL 
0065    36 A2 00 00               MOV         byte ptr SS:char unsigned far TcpBuffer::allocatedXmitBuffers,AL 
0069    80 FB 0A                  CMP         BL,0x0a 
006C    76 34                     JBE         L$3 
006E    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
0072    A8 20                     TEST        AL,0x20 
0074    75 04                     JNE         L$1 
0076    A8 01                     TEST        AL,0x01 
0078    74 1D                     JE          L$2 
007A                          L$1:
007A    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
0080    B8 0A 00                  MOV         AX,0x000a 
0083    50                        PUSH        AX 
0084    88 D8                     MOV         AL,BL 
0086    50                        PUSH        AX 
0087    B8 00 00                  MOV         AX,tcp_DATA1 
008A    50                        PUSH        AX 
008B    B8 58 00                  MOV         AX,offset L$400 
008E    50                        PUSH        AX 
008F    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
0094    83 C4 08                  ADD         SP,0x0008 
0097                          L$2:
0097    B0 FF                     MOV         AL,0xff 
0099    89 EC                     MOV         SP,BP 
009B    5D                        POP         BP 
009C    5F                        POP         DI 
009D    5E                        POP         SI 
009E    5A                        POP         DX 
009F    59                        POP         CX 
00A0    5B                        POP         BX 
00A1    CB                        RETF        
00A2                          L$3:
00A2    36 8B 3E 00 00            MOV         DI,word ptr SS:short unsigned far TcpSocketMgr::MSS_to_advertise 
00A7    83 C7 4C                  ADD         DI,0x004c 
00AA    88 D8                     MOV         AL,BL 
00AC    30 E4                     XOR         AH,AH 
00AE    F7 E7                     MUL         DI 
00B0    9A 00 00 00 00            CALL        malloc_ 
00B5    89 C6                     MOV         SI,AX 
00B7    89 D0                     MOV         AX,DX 
00B9    89 76 FC                  MOV         word ptr -0x4[BP],SI 
00BC    89 56 FE                  MOV         word ptr -0x2[BP],DX 
00BF    85 D2                     TEST        DX,DX 
00C1    75 3C                     JNE         L$6 
00C3    85 F6                     TEST        SI,SI 
00C5    75 38                     JNE         L$6 
00C7    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
00CB    A8 20                     TEST        AL,0x20 
00CD    74 21                     JE          L$5 
00CF                          L$4:
00CF    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
00D5    B8 00 00                  MOV         AX,tcp_DATA1 
00D8    50                        PUSH        AX 
00D9    B8 86 00                  MOV         AX,offset L$401 
00DC    50                        PUSH        AX 
00DD    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
00E2    83 C4 04                  ADD         SP,0x0004 
00E5    B0 FF                     MOV         AL,0xff 
00E7    89 EC                     MOV         SP,BP 
00E9    5D                        POP         BP 
00EA    5F                        POP         DI 
00EB    5E                        POP         SI 
00EC    5A                        POP         DX 
00ED    59                        POP         CX 
00EE    5B                        POP         BX 
00EF    CB                        RETF        
00F0                          L$5:
00F0    A8 01                     TEST        AL,0x01 
00F2    75 DB                     JNE         L$4 
00F4    B0 FF                     MOV         AL,0xff 
00F6    89 EC                     MOV         SP,BP 
00F8    5D                        POP         BP 
00F9    5F                        POP         DI 
00FA    5E                        POP         SI 
00FB    5A                        POP         DX 
00FC    59                        POP         CX 
00FD    5B                        POP         BX 
00FE    CB                        RETF        
00FF                          L$6:
00FF    36 89 36 00 00            MOV         word ptr SS:void far * far TcpBuffer::xmitBuffersMemPtr,SI 
0104    36 89 16 02 00            MOV         word ptr SS:void far * far TcpBuffer::xmitBuffersMemPtr+0x2,DX 
0109    36 88 1E 00 00            MOV         byte ptr SS:char unsigned far TcpBuffer::allocatedXmitBuffers,BL 
010E    36 88 1E 00 00            MOV         byte ptr SS:char unsigned far TcpBuffer::freeXmitBuffers,BL 
0113    30 ED                     XOR         CH,CH 
0115    B1 04                     MOV         CL,0x04 
0117                          L$7:
0117    36 3A 2E 00 00            CMP         CH,byte ptr SS:char unsigned far TcpBuffer::allocatedXmitBuffers 
011C    73 3A                     JAE         L$8 
011E    88 E8                     MOV         AL,CH 
0120    30 E4                     XOR         AH,AH 
0122    F7 E7                     MUL         DI 
0124    03 46 FC                  ADD         AX,word ptr -0x4[BP] 
0127    89 C3                     MOV         BX,AX 
0129    D3 EB                     SHR         BX,CL 
012B    8B 76 FE                  MOV         SI,word ptr -0x2[BP] 
012E    01 DE                     ADD         SI,BX 
0130    89 C2                     MOV         DX,AX 
0132    30 E6                     XOR         DH,AH 
0134    80 E2 0F                  AND         DL,0x0f 
0137    88 E8                     MOV         AL,CH 
0139    30 E4                     XOR         AH,AH 
013B    89 C3                     MOV         BX,AX 
013D    D1 E3                     SHL         BX,0x01 
013F    D1 E3                     SHL         BX,0x01 
0141    36 89 97 00 00            MOV         word ptr SS:TcpBuffer far * far TcpBuffer::xmitBuffers[][BX],DX 
0146    36 89 B7 02 00            MOV         word ptr SS:TcpBuffer far * far TcpBuffer::xmitBuffers[]+0x2[BX],SI 
014B    36 C5 B7 00 00            LDS         SI,dword ptr SS:TcpBuffer far * far TcpBuffer::xmitBuffers[][BX] 
0150    C6 44 13 01               MOV         byte ptr 0x13[SI],0x01 
0154    FE C5                     INC         CH 
0156    EB BF                     JMP         L$7 
0158                          L$8:
0158    30 C0                     XOR         AL,AL 
015A    89 EC                     MOV         SP,BP 
015C    5D                        POP         BP 
015D    5F                        POP         DI 
015E    5E                        POP         SI 
015F    5A                        POP         DX 
0160    59                        POP         CX 
0161    5B                        POP         BX 
0162    CB                        RETF        
0163    FC                        CLD         

Routine Size: 274 bytes,    Routine Base: tcp_TEXT + 0052

0164                          void far TcpBuffer::stop():
0164    52                        PUSH        DX 
0165    36 A1 00 00               MOV         AX,word ptr SS:void far * far TcpBuffer::xmitBuffersMemPtr 
0169    36 8B 16 02 00            MOV         DX,word ptr SS:void far * far TcpBuffer::xmitBuffersMemPtr+0x2 
016E    85 D2                     TEST        DX,DX 
0170    75 06                     JNE         L$9 
0172    85 C0                     TEST        AX,AX 
0174    75 02                     JNE         L$9 
0176    5A                        POP         DX 
0177    CB                        RETF        
0178                          L$9:
0178    9A 00 00 00 00            CALL        free_ 
017D    5A                        POP         DX 
017E    CB                        RETF        
017F    FC                        CLD         

Routine Size: 28 bytes,    Routine Base: tcp_TEXT + 0164

0180                          far TcpSocket::TcpSocket():
0180    53                        PUSH        BX 
0181    51                        PUSH        CX 
0182    89 C3                     MOV         BX,AX 
0184    89 D1                     MOV         CX,DX 
0186    0E                        PUSH        CS 
0187    E8 00 00                  CALL        void far TcpSocket::reinit() 
018A    89 D8                     MOV         AX,BX 
018C    89 CA                     MOV         DX,CX 
018E    59                        POP         CX 
018F    5B                        POP         BX 
0190    CB                        RETF        
0191    FC                        CLD         

Routine Size: 18 bytes,    Routine Base: tcp_TEXT + 0180

0192                          void far TcpSocket::reinit():
0192    53                        PUSH        BX 
0193    51                        PUSH        CX 
0194    56                        PUSH        SI 
0195    57                        PUSH        DI 
0196    89 C6                     MOV         SI,AX 
0198    89 D7                     MOV         DI,DX 
019A    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
01A0    74 03                     JE          L$10 
01A2    E9 F2 00                  JMP         L$12 
01A5                          L$10:
01A5    B9 D6 00                  MOV         CX,0x00d6 
01A8    31 DB                     XOR         BX,BX 
01AA    89 F0                     MOV         AX,SI 
01AC    89 FA                     MOV         DX,DI 
01AE    9A 00 00 00 00            CALL        memset_ 
01B3    9A 00 00 00 00            CALL        rand_ 
01B8    89 C2                     MOV         DX,AX 
01BA    9A 00 00 00 00            CALL        rand_ 
01BF    8E DF                     MOV         DS,DI 
01C1    89 54 08                  MOV         word ptr 0x8[SI],DX 
01C4    89 44 0A                  MOV         word ptr 0xa[SI],AX 
01C7    8B 54 08                  MOV         DX,word ptr 0x8[SI] 
01CA    89 54 10                  MOV         word ptr 0x10[SI],DX 
01CD    89 44 12                  MOV         word ptr 0x12[SI],AX 
01D0    C7 44 0C 00 00            MOV         word ptr 0xc[SI],0x0000 
01D5    C7 44 0E 00 00            MOV         word ptr 0xe[SI],0x0000 
01DA    C7 44 20 01 00            MOV         word ptr 0x20[SI],0x0001 
01DF    C6 44 22 00               MOV         byte ptr 0x22[SI],0x00 
01E3    36 8B 16 00 00            MOV         DX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
01E8    36 A1 02 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
01EC    89 54 14                  MOV         word ptr 0x14[SI],DX 
01EF    89 44 16                  MOV         word ptr 0x16[SI],AX 
01F2    8B 54 14                  MOV         DX,word ptr 0x14[SI] 
01F5    89 54 18                  MOV         word ptr 0x18[SI],DX 
01F8    89 44 1A                  MOV         word ptr 0x1a[SI],AX 
01FB    C6 44 23 00               MOV         byte ptr 0x23[SI],0x00 
01FF    C7 44 1C 00 00            MOV         word ptr 0x1c[SI],0x0000 
0204    C7 44 1E 00 00            MOV         word ptr 0x1e[SI],0x0000 
0209    89 F3                     MOV         BX,SI 
020B    83 C3 2A                  ADD         BX,0x002a 
020E    C7 47 04 00 00            MOV         word ptr 0x4[BX],0x0000 
0213    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0216    89 47 02                  MOV         word ptr 0x2[BX],AX 
0219    89 07                     MOV         word ptr [BX],AX 
021B    89 F3                     MOV         BX,SI 
021D    83 C3 40                  ADD         BX,0x0040 
0220    C7 47 04 00 00            MOV         word ptr 0x4[BX],0x0000 
0225    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0228    89 47 02                  MOV         word ptr 0x2[BX],AX 
022B    89 07                     MOV         word ptr [BX],AX 
022D    89 F3                     MOV         BX,SI 
022F    83 C3 56                  ADD         BX,0x0056 
0232    C7 47 04 00 00            MOV         word ptr 0x4[BX],0x0000 
0237    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
023A    89 47 02                  MOV         word ptr 0x2[BX],AX 
023D    89 07                     MOV         word ptr [BX],AX 
023F    C7 84 BC 00 00 00         MOV         word ptr 0xbc[SI],0x0000 
0245    C7 84 BE 00 00 00         MOV         word ptr 0xbe[SI],0x0000 
024B    C7 84 C4 00 00 00         MOV         word ptr 0xc4[SI],0x0000 
0251    8B 84 C4 00               MOV         AX,word ptr 0xc4[SI] 
0255    89 84 C2 00               MOV         word ptr 0xc2[SI],AX 
0259    89 84 C0 00               MOV         word ptr 0xc0[SI],AX 
025D    89 84 C6 00               MOV         word ptr 0xc6[SI],AX 
0261    89 F3                     MOV         BX,SI 
0263    81 C3 C8 00               ADD         BX,0x00c8 
0267    36 A1 00 00               MOV         AX,word ptr SS:char unsigned const far Eth::Eth_Broadcast[] 
026B    89 07                     MOV         word ptr [BX],AX 
026D    36 A1 02 00               MOV         AX,word ptr SS:char unsigned const far Eth::Eth_Broadcast[]+0x2 
0271    89 47 02                  MOV         word ptr 0x2[BX],AX 
0274    36 A1 04 00               MOV         AX,word ptr SS:char unsigned const far Eth::Eth_Broadcast[]+0x4 
0278    89 47 04                  MOV         word ptr 0x4[BX],AX 
027B    C7 84 CE 00 B5 00         MOV         word ptr 0xce[SI],0x00b5 
0281    C7 84 D0 00 00 00         MOV         word ptr 0xd0[SI],0x0000 
0287    C7 84 D2 00 00 00         MOV         word ptr 0xd2[SI],0x0000 
028D    C6 84 D4 00 00            MOV         byte ptr 0xd4[SI],0x00 
0292    5F                        POP         DI 
0293    5E                        POP         SI 
0294                          L$11:
0294    59                        POP         CX 
0295    5B                        POP         BX 
0296    CB                        RETF        
0297                          L$12:
0297    52                        PUSH        DX 
0298    50                        PUSH        AX 
0299    B8 00 00                  MOV         AX,tcp_DATA1 
029C    50                        PUSH        AX 
029D    B8 A8 00                  MOV         AX,offset L$402 
02A0    50                        PUSH        AX 
02A1    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
02A6    83 C4 08                  ADD         SP,0x0008 
02A9    E9 F9 FE                  JMP         L$10 

Routine Size: 282 bytes,    Routine Base: tcp_TEXT + 0192

02AC                          char signed far TcpSocket::setRecvBuffer( short unsigned ):
02AC    51                        PUSH        CX 
02AD    56                        PUSH        SI 
02AE    89 C6                     MOV         SI,AX 
02B0    89 D1                     MOV         CX,DX 
02B2    89 D8                     MOV         AX,BX 
02B4    85 DB                     TEST        BX,BX 
02B6    74 42                     JE          L$15 
02B8    81 FB 00 02               CMP         BX,0x0200 
02BC    73 42                     JAE         L$17 
02BE                          L$13:
02BE    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
02C4    74 37                     JE          L$16 
02C6                          L$14:
02C6    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
02CC    50                        PUSH        AX 
02CD    8E D9                     MOV         DS,CX 
02CF    FF 34                     PUSH        word ptr [SI] 
02D1    FF 74 06                  PUSH        word ptr 0x6[SI] 
02D4    8A 44 05                  MOV         AL,byte ptr 0x5[SI] 
02D7    30 E4                     XOR         AH,AH 
02D9    50                        PUSH        AX 
02DA    8A 44 04                  MOV         AL,byte ptr 0x4[SI] 
02DD    50                        PUSH        AX 
02DE    8A 44 03                  MOV         AL,byte ptr 0x3[SI] 
02E1    50                        PUSH        AX 
02E2    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
02E5    50                        PUSH        AX 
02E6    51                        PUSH        CX 
02E7    56                        PUSH        SI 
02E8    B8 00 00                  MOV         AX,tcp_DATA1 
02EB    50                        PUSH        AX 
02EC    B8 BE 00                  MOV         AX,offset L$403 
02EF    50                        PUSH        AX 
02F0    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
02F5    83 C4 16                  ADD         SP,0x0016 
02F8    B0 FF                     MOV         AL,0xff 
02FA                          L$15:
02FA    5E                        POP         SI 
02FB    59                        POP         CX 
02FC    CB                        RETF        
02FD                          L$16:
02FD    E9 72 00                  JMP         L$20 
0300                          L$17:
0300    81 FB 00 40               CMP         BX,0x4000 
0304    77 B8                     JA          L$13 
0306    8E DA                     MOV         DS,DX 
0308    89 9C C6 00               MOV         word ptr 0xc6[SI],BX 
030C    40                        INC         AX 
030D    9A 00 00 00 00            CALL        malloc_ 
0312    8E D9                     MOV         DS,CX 
0314    89 84 BC 00               MOV         word ptr 0xbc[SI],AX 
0318    89 94 BE 00               MOV         word ptr 0xbe[SI],DX 
031C    8B 94 BC 00               MOV         DX,word ptr 0xbc[SI] 
0320    8B 84 BE 00               MOV         AX,word ptr 0xbe[SI] 
0324    85 C0                     TEST        AX,AX 
0326    75 60                     JNE         L$23 
0328    85 D2                     TEST        DX,DX 
032A    75 5C                     JNE         L$23 
032C    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
0330    A8 20                     TEST        AL,0x20 
0332    74 4E                     JE          L$22 
0334                          L$18:
0334    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
033A    8E D9                     MOV         DS,CX 
033C    FF 34                     PUSH        word ptr [SI] 
033E    FF 74 06                  PUSH        word ptr 0x6[SI] 
0341    8A 44 05                  MOV         AL,byte ptr 0x5[SI] 
0344    30 E4                     XOR         AH,AH 
0346    50                        PUSH        AX 
0347    8A 44 04                  MOV         AL,byte ptr 0x4[SI] 
034A    50                        PUSH        AX 
034B    8A 44 03                  MOV         AL,byte ptr 0x3[SI] 
034E    50                        PUSH        AX 
034F    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
0352    50                        PUSH        AX 
0353    51                        PUSH        CX 
0354    56                        PUSH        SI 
0355    B8 00 00                  MOV         AX,tcp_DATA1 
0358    50                        PUSH        AX 
0359    B8 01 01                  MOV         AX,offset L$404 
035C    50                        PUSH        AX 
035D    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
0362    83 C4 14                  ADD         SP,0x0014 
0365                          L$19:
0365    8E D9                     MOV         DS,CX 
0367    C7 84 C6 00 00 00         MOV         word ptr 0xc6[SI],0x0000 
036D    B0 FF                     MOV         AL,0xff 
036F    5E                        POP         SI 
0370    59                        POP         CX 
0371    CB                        RETF        
0372                          L$20:
0372    36 F6 06 00 00 01         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x01 
0378    74 03                     JE          L$21 
037A    E9 49 FF                  JMP         L$14 
037D                          L$21:
037D    B0 FF                     MOV         AL,0xff 
037F    5E                        POP         SI 
0380    59                        POP         CX 
0381    CB                        RETF        
0382                          L$22:
0382    A8 01                     TEST        AL,0x01 
0384    75 AE                     JNE         L$18 
0386    EB DD                     JMP         L$19 
0388                          L$23:
0388    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
038E    74 16                     JE          L$24 
0390    FF B4 C6 00               PUSH        word ptr 0xc6[SI] 
0394    51                        PUSH        CX 
0395    56                        PUSH        SI 
0396    B8 00 00                  MOV         AX,tcp_DATA1 
0399    50                        PUSH        AX 
039A    B8 3D 01                  MOV         AX,offset L$405 
039D    50                        PUSH        AX 
039E    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
03A3    83 C4 0A                  ADD         SP,0x000a 
03A6                          L$24:
03A6    30 C0                     XOR         AL,AL 
03A8    5E                        POP         SI 
03A9    59                        POP         CX 
03AA    CB                        RETF        
03AB    FC                        CLD         

Routine Size: 256 bytes,    Routine Base: tcp_TEXT + 02AC

03AC                          char signed near TcpSocket::connect2( short unsigned, char unsigned far *, short unsigned ):
03AC    51                        PUSH        CX 
03AD    56                        PUSH        SI 
03AE    57                        PUSH        DI 
03AF    55                        PUSH        BP 
03B0    89 E5                     MOV         BP,SP 
03B2    83 EC 02                  SUB         SP,0x0002 
03B5    89 C6                     MOV         SI,AX 
03B7    89 56 FE                  MOV         word ptr -0x2[BP],DX 
03BA    C4 46 0A                  LES         AX,dword ptr 0xa[BP] 
03BD    8E DA                     MOV         DS,DX 
03BF    80 7C 20 01               CMP         byte ptr 0x20[SI],0x01 
03C3    74 5C                     JE          L$27 
03C5    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
03C9    A8 20                     TEST        AL,0x20 
03CB    75 04                     JNE         L$25 
03CD    A8 01                     TEST        AL,0x01 
03CF    74 45                     JE          L$26 
03D1                          L$25:
03D1    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
03D7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
03DA    8A 5C 20                  MOV         BL,byte ptr 0x20[SI] 
03DD    30 FF                     XOR         BH,BH 
03DF    D1 E3                     SHL         BX,0x01 
03E1    D1 E3                     SHL         BX,0x01 
03E3    36 FF B7 02 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[]+0x2[BX] 
03E8    36 FF B7 00 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[][BX] 
03ED    FF 34                     PUSH        word ptr [SI] 
03EF    FF 74 06                  PUSH        word ptr 0x6[SI] 
03F2    8A 5C 05                  MOV         BL,byte ptr 0x5[SI] 
03F5    30 FF                     XOR         BH,BH 
03F7    53                        PUSH        BX 
03F8    8A 5C 04                  MOV         BL,byte ptr 0x4[SI] 
03FB    53                        PUSH        BX 
03FC    8A 5C 03                  MOV         BL,byte ptr 0x3[SI] 
03FF    53                        PUSH        BX 
0400    8A 5C 02                  MOV         BL,byte ptr 0x2[SI] 
0403    53                        PUSH        BX 
0404    1E                        PUSH        DS 
0405    56                        PUSH        SI 
0406    B8 00 00                  MOV         AX,tcp_DATA1 
0409    50                        PUSH        AX 
040A    B8 61 01                  MOV         AX,offset L$406 
040D    50                        PUSH        AX 
040E    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
0413    83 C4 18                  ADD         SP,0x0018 
0416                          L$26:
0416    B0 FF                     MOV         AL,0xff 
0418    89 EC                     MOV         SP,BP 
041A    5D                        POP         BP 
041B    5F                        POP         DI 
041C    5E                        POP         SI 
041D    59                        POP         CX 
041E    C2 06 00                  RET         0x0006 
0421                          L$27:
0421    89 1C                     MOV         word ptr [SI],BX 
0423    89 F3                     MOV         BX,SI 
0425    83 C3 02                  ADD         BX,0x0002 
0428    89 C7                     MOV         DI,AX 
042A    26 8B 15                  MOV         DX,word ptr ES:[DI] 
042D    26 8B 45 02               MOV         AX,word ptr ES:0x2[DI] 
0431    89 17                     MOV         word ptr [BX],DX 
0433    89 47 02                  MOV         word ptr 0x2[BX],AX 
0436    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
0439    89 44 06                  MOV         word ptr 0x6[SI],AX 
043C    89 F0                     MOV         AX,SI 
043E    8C DA                     MOV         DX,DS 
0440    9A 00 00 00 00            CALL        void far TcpSocketMgr::makeActive( TcpSocket far * ) 
0445    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
044B    74 2C                     JE          L$28 
044D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0450    FF 34                     PUSH        word ptr [SI] 
0452    FF 74 06                  PUSH        word ptr 0x6[SI] 
0455    8A 5C 05                  MOV         BL,byte ptr 0x5[SI] 
0458    30 FF                     XOR         BH,BH 
045A    53                        PUSH        BX 
045B    8A 5C 04                  MOV         BL,byte ptr 0x4[SI] 
045E    53                        PUSH        BX 
045F    8A 5C 03                  MOV         BL,byte ptr 0x3[SI] 
0462    53                        PUSH        BX 
0463    8A 5C 02                  MOV         BL,byte ptr 0x2[SI] 
0466    53                        PUSH        BX 
0467    1E                        PUSH        DS 
0468    56                        PUSH        SI 
0469    B8 00 00                  MOV         AX,tcp_DATA1 
046C    50                        PUSH        AX 
046D    B8 B2 01                  MOV         AX,offset L$407 
0470    50                        PUSH        AX 
0471    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
0476    83 C4 14                  ADD         SP,0x0014 
0479                          L$28:
0479    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
047C    C6 44 20 03               MOV         byte ptr 0x20[SI],0x03 
0480    C7 44 70 00 00            MOV         word ptr 0x70[SI],0x0000 
0485    89 F3                     MOV         BX,SI 
0487    83 C3 6C                  ADD         BX,0x006c 
048A    8C D9                     MOV         CX,DS 
048C    89 F0                     MOV         AX,SI 
048E    8C DA                     MOV         DX,DS 
0490    0E                        PUSH        CS 
0491    E8 00 00                  CALL        short far TcpSocket::enqueue( TcpBuffer far * ) 
0494    30 C0                     XOR         AL,AL 
0496    89 EC                     MOV         SP,BP 
0498    5D                        POP         BP 
0499    5F                        POP         DI 
049A    5E                        POP         SI 
049B    59                        POP         CX 
049C    C2 06 00                  RET         0x0006 
049F    FC                        CLD         

Routine Size: 244 bytes,    Routine Base: tcp_TEXT + 03AC

04A0                          char signed far TcpSocket::connect( short unsigned, char unsigned far *, short unsigned, long unsigned ):
04A0    51                        PUSH        CX 
04A1    56                        PUSH        SI 
04A2    57                        PUSH        DI 
04A3    55                        PUSH        BP 
04A4    89 E5                     MOV         BP,SP 
04A6    83 EC 08                  SUB         SP,0x0008 
04A9    50                        PUSH        AX 
04AA    52                        PUSH        DX 
04AB    FF 76 10                  PUSH        word ptr 0x10[BP] 
04AE    FF 76 0E                  PUSH        word ptr 0xe[BP] 
04B1    FF 76 0C                  PUSH        word ptr 0xc[BP] 
04B4    E8 00 00                  CALL        char signed near TcpSocket::connect2( short unsigned, char unsigned far *, short unsigned ) 
04B7    98                        CBW         
04B8    85 C0                     TEST        AX,AX 
04BA    74 03                     JE          L$29 
04BC    E9 88 00                  JMP         L$39 
04BF                          L$29:
04BF    36 8B 3E 00 00            MOV         DI,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
04C4    36 8B 36 02 00            MOV         SI,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
04C9    89 7E FC                  MOV         word ptr -0x4[BP],DI 
04CC    89 76 FE                  MOV         word ptr -0x2[BP],SI 
04CF                          L$30:
04CF    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far Buffer_first 
04D3    36 3A 06 00 00            CMP         AL,byte ptr SS:char unsigned far Buffer_next 
04D8    74 03                     JE          L$31 
04DA    E9 73 00                  JMP         L$40 
04DD                          L$31:
04DD    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far mTCP_sleepCallEnabled,0x00 
04E3    74 0F                     JE          L$32 
04E5    CD 28                     INT         0x28 
04E7    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far mTCP_releaseTimesliceEnabled,0x00 
04ED    74 05                     JE          L$32 
04EF    B8 80 16                  MOV         AX,0x1680 
04F2    CD 2F                     INT         0x2f 
04F4                          L$32:
04F4    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far Ip::fragsInReassembly,0x00 
04FA    74 05                     JE          L$33 
04FC    9A 00 00 00 00            CALL        void far Ip::purgeOverdue() 
0501                          L$33:
0501    36 83 3E 00 00 00         CMP         word ptr SS:short unsigned far Tcp::Pending_Sent,0x0000 
0507    74 4E                     JE          L$41 
0509                          L$34:
0509    0E                        PUSH        CS 
050A    E8 00 00                  CALL        void far Tcp::drivePackets2() 
050D                          L$35:
050D    36 83 3E 00 00 00         CMP         word ptr SS:short unsigned far Arp::pendingEntries,0x0000 
0513    74 05                     JE          L$36 
0515    9A 00 00 00 00            CALL        void far Arp::driveArp2() 
051A                          L$36:
051A    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
051D    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
0520    8A 47 20                  MOV         AL,byte ptr 0x20[BX] 
0523    3C 05                     CMP         AL,0x05 
0525    75 3A                     JNE         L$42 
0527                          L$37:
0527    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
052D    74 16                     JE          L$38 
052F    FF 76 F4                  PUSH        word ptr -0xc[BP] 
0532    FF 76 F6                  PUSH        word ptr -0xa[BP] 
0535    B8 00 00                  MOV         AX,tcp_DATA1 
0538    50                        PUSH        AX 
0539    B8 EA 01                  MOV         AX,offset L$408 
053C    50                        PUSH        AX 
053D    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
0542    83 C4 08                  ADD         SP,0x0008 
0545                          L$38:
0545    30 C0                     XOR         AL,AL 
0547                          L$39:
0547    89 EC                     MOV         SP,BP 
0549    5D                        POP         BP 
054A    5F                        POP         DI 
054B    5E                        POP         SI 
054C    59                        POP         CX 
054D    CA 0A 00                  RETF        0x000a 
0550                          L$40:
0550    9A 00 00 00 00            CALL        void far Packet_process_internal() 
0555    EB 9D                     JMP         L$32 
0557                          L$41:
0557    36 83 3E 00 00 00         CMP         word ptr SS:short unsigned far Tcp::Pending_Outgoing,0x0000 
055D    75 AA                     JNE         L$34 
055F    EB AC                     JMP         L$35 
0561                          L$42:
0561    3C 06                     CMP         AL,0x06 
0563    74 C2                     JE          L$37 
0565    36 A1 00 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
0569    2B 46 FC                  SUB         AX,word ptr -0x4[BP] 
056C    89 46 F8                  MOV         word ptr -0x8[BP],AX 
056F    36 A1 02 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
0573    1B 46 FE                  SBB         AX,word ptr -0x2[BP] 
0576    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0579    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
057C    8B 56 14                  MOV         DX,word ptr 0x14[BP] 
057F    BB 37 00                  MOV         BX,0x0037 
0582    31 C9                     XOR         CX,CX 
0584    9A 00 00 00 00            CALL        __U4D 
0589    3B 56 FA                  CMP         DX,word ptr -0x6[BP] 
058C    72 22                     JB          L$45 
058E    75 05                     JNE         L$43 
0590    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
0593    72 1B                     JB          L$45 
0595                          L$43:
0595    36 3B 36 02 00            CMP         SI,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
059A    75 07                     JNE         L$44 
059C    36 3B 3E 00 00            CMP         DI,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
05A1    74 F2                     JE          L$43 
05A3                          L$44:
05A3    36 8B 3E 00 00            MOV         DI,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
05A8    36 8B 36 02 00            MOV         SI,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
05AD    E9 1F FF                  JMP         L$30 
05B0                          L$45:
05B0    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
05B6    74 14                     JE          L$46 
05B8    1E                        PUSH        DS 
05B9    FF 76 F6                  PUSH        word ptr -0xa[BP] 
05BC    B8 00 00                  MOV         AX,tcp_DATA1 
05BF    50                        PUSH        AX 
05C0    B8 02 02                  MOV         AX,offset L$409 
05C3    50                        PUSH        AX 
05C4    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
05C9    83 C4 08                  ADD         SP,0x0008 
05CC                          L$46:
05CC    B0 FD                     MOV         AL,0xfd 
05CE    89 EC                     MOV         SP,BP 
05D0    5D                        POP         BP 
05D1    5F                        POP         DI 
05D2    5E                        POP         SI 
05D3    59                        POP         CX 
05D4    CA 0A 00                  RETF        0x000a 
05D7    FC                        CLD         

Routine Size: 312 bytes,    Routine Base: tcp_TEXT + 04A0

05D8                          char signed far TcpSocket::connectNonBlocking( short unsigned, char unsigned far *, short unsigned ):
05D8    55                        PUSH        BP 
05D9    89 E5                     MOV         BP,SP 
05DB    FF 76 0A                  PUSH        word ptr 0xa[BP] 
05DE    FF 76 08                  PUSH        word ptr 0x8[BP] 
05E1    FF 76 06                  PUSH        word ptr 0x6[BP] 
05E4    E8 00 00                  CALL        char signed near TcpSocket::connect2( short unsigned, char unsigned far *, short unsigned ) 
05E7    5D                        POP         BP 
05E8    CA 06 00                  RETF        0x0006 
05EB    FC                        CLD         

Routine Size: 20 bytes,    Routine Base: tcp_TEXT + 05D8

05EC                          char signed far TcpSocket::shutdown( char unsigned ):
05EC    56                        PUSH        SI 
05ED    89 C6                     MOV         SI,AX 
05EF    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
05F5    75 12                     JNE         L$49 
05F7                          L$47:
05F7    80 FB 02                  CMP         BL,0x02 
05FA    74 35                     JE          L$52 
05FC    80 FB 01                  CMP         BL,0x01 
05FF    74 29                     JE          L$51 
0601    84 DB                     TEST        BL,BL 
0603    74 1D                     JE          L$50 
0605                          L$48:
0605    30 C0                     XOR         AL,AL 
0607    5E                        POP         SI 
0608    CB                        RETF        
0609                          L$49:
0609    88 D8                     MOV         AL,BL 
060B    30 E4                     XOR         AH,AH 
060D    50                        PUSH        AX 
060E    52                        PUSH        DX 
060F    56                        PUSH        SI 
0610    B8 00 00                  MOV         AX,tcp_DATA1 
0613    50                        PUSH        AX 
0614    B8 18 02                  MOV         AX,offset L$410 
0617    50                        PUSH        AX 
0618    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
061D    83 C4 0A                  ADD         SP,0x000a 
0620    EB D5                     JMP         L$47 
0622                          L$50:
0622    8E DA                     MOV         DS,DX 
0624    C6 44 21 01               MOV         byte ptr 0x21[SI],0x01 
0628    EB DB                     JMP         L$48 
062A                          L$51:
062A    89 F0                     MOV         AX,SI 
062C    E8 00 00                  CALL        char signed near TcpSocket::closeLocal() 
062F    EB D4                     JMP         L$48 
0631                          L$52:
0631    8E DA                     MOV         DS,DX 
0633    C6 44 21 01               MOV         byte ptr 0x21[SI],0x01 
0637    89 F0                     MOV         AX,SI 
0639    E8 00 00                  CALL        char signed near TcpSocket::closeLocal() 
063C    30 C0                     XOR         AL,AL 
063E    5E                        POP         SI 
063F    CB                        RETF        
0640                          L$53:
0640    D3 06                                           DW	offset L$58
0642    D3 06                                           DW	offset L$58
0644    D3 06                                           DW	offset L$58
0646    75 07                                           DW	offset L$64
0648    7E 07                                           DW	offset L$65
064A    A9 07                                           DW	offset L$67
064C    81 06                                           DW	offset L$56
064E    81 06                                           DW	offset L$56
0650    81 06                                           DW	offset L$56
0652    81 06                                           DW	offset L$56
0654    D3 06                                           DW	offset L$58

Routine Size: 106 bytes,    Routine Base: tcp_TEXT + 05EC

0656                          char signed near TcpSocket::closeLocal():
0656    53                        PUSH        BX 
0657    51                        PUSH        CX 
0658    56                        PUSH        SI 
0659    57                        PUSH        DI 
065A    89 C6                     MOV         SI,AX 
065C    89 D7                     MOV         DI,DX 
065E    30 D2                     XOR         DL,DL 
0660    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
0666    75 16                     JNE         L$55 
0668                          L$54:
0668    8E DF                     MOV         DS,DI 
066A    8A 44 20                  MOV         AL,byte ptr 0x20[SI] 
066D    FE C8                     DEC         AL 
066F    3C 0A                     CMP         AL,0x0a 
0671    77 0E                     JA          L$56 
0673    30 E4                     XOR         AH,AH 
0675    89 C3                     MOV         BX,AX 
0677    D1 E3                     SHL         BX,0x01 
0679    2E FF A7 40 06            JMP         word ptr CS:L$53[BX] 
067E                          L$55:
067E    E9 C8 00                  JMP         L$63 
0681                          L$56:
0681    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
0685    A8 20                     TEST        AL,0x20 
0687    75 04                     JNE         L$57 
0689    A8 01                     TEST        AL,0x01 
068B    74 4C                     JE          L$59 
068D                          L$57:
068D    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
0693    8E DF                     MOV         DS,DI 
0695    8A 44 20                  MOV         AL,byte ptr 0x20[SI] 
0698    30 E4                     XOR         AH,AH 
069A    89 C3                     MOV         BX,AX 
069C    D1 E3                     SHL         BX,0x01 
069E    D1 E3                     SHL         BX,0x01 
06A0    36 FF B7 02 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[]+0x2[BX] 
06A5    36 FF B7 00 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[][BX] 
06AA    FF 34                     PUSH        word ptr [SI] 
06AC    FF 74 06                  PUSH        word ptr 0x6[SI] 
06AF    8A 44 05                  MOV         AL,byte ptr 0x5[SI] 
06B2    50                        PUSH        AX 
06B3    8A 44 04                  MOV         AL,byte ptr 0x4[SI] 
06B6    50                        PUSH        AX 
06B7    8A 44 03                  MOV         AL,byte ptr 0x3[SI] 
06BA    50                        PUSH        AX 
06BB    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
06BE    50                        PUSH        AX 
06BF    57                        PUSH        DI 
06C0    56                        PUSH        SI 
06C1    B8 00 00                  MOV         AX,tcp_DATA1 
06C4    50                        PUSH        AX 
06C5    B8 59 02                  MOV         AX,offset L$412 
06C8    50                        PUSH        AX 
06C9    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
06CE    83 C4 18                  ADD         SP,0x0018 
06D1    EB 06                     JMP         L$59 
06D3                          L$58:
06D3    8E DF                     MOV         DS,DI 
06D5    C6 44 20 01               MOV         byte ptr 0x20[SI],0x01 
06D9                          L$59:
06D9    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
06DF    74 27                     JE          L$60 
06E1    8E DF                     MOV         DS,DI 
06E3    8A 44 20                  MOV         AL,byte ptr 0x20[SI] 
06E6    30 E4                     XOR         AH,AH 
06E8    89 C3                     MOV         BX,AX 
06EA    D1 E3                     SHL         BX,0x01 
06EC    D1 E3                     SHL         BX,0x01 
06EE    36 FF B7 02 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[]+0x2[BX] 
06F3    36 FF B7 00 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[][BX] 
06F8    B8 00 00                  MOV         AX,tcp_DATA1 
06FB    50                        PUSH        AX 
06FC    B8 A1 02                  MOV         AX,offset L$413 
06FF    50                        PUSH        AX 
0700    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
0705    83 C4 08                  ADD         SP,0x0008 
0708                          L$60:
0708    84 D2                     TEST        DL,DL 
070A    74 36                     JE          L$62 
070C    8E DF                     MOV         DS,DI 
070E    83 7C 2E 00               CMP         word ptr 0x2e[SI],0x0000 
0712    75 73                     JNE         L$66 
0714    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
071A    74 10                     JE          L$61 
071C    B8 00 00                  MOV         AX,tcp_DATA1 
071F    50                        PUSH        AX 
0720    B8 C3 02                  MOV         AX,offset L$414 
0723    50                        PUSH        AX 
0724    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
0729    83 C4 04                  ADD         SP,0x0004 
072C                          L$61:
072C    8E DF                     MOV         DS,DI 
072E    C7 44 70 00 00            MOV         word ptr 0x70[SI],0x0000 
0733    89 F3                     MOV         BX,SI 
0735    83 C3 6C                  ADD         BX,0x006c 
0738    89 F9                     MOV         CX,DI 
073A    89 F0                     MOV         AX,SI 
073C    89 FA                     MOV         DX,DI 
073E    0E                        PUSH        CS 
073F    E8 00 00                  CALL        short far TcpSocket::enqueue( TcpBuffer far * ) 
0742                          L$62:
0742    30 C0                     XOR         AL,AL 
0744    5F                        POP         DI 
0745    5E                        POP         SI 
0746    59                        POP         CX 
0747    5B                        POP         BX 
0748    C3                        RET         
0749                          L$63:
0749    8E DF                     MOV         DS,DI 
074B    8A 44 20                  MOV         AL,byte ptr 0x20[SI] 
074E    30 E4                     XOR         AH,AH 
0750    89 C3                     MOV         BX,AX 
0752    D1 E3                     SHL         BX,0x01 
0754    D1 E3                     SHL         BX,0x01 
0756    36 FF B7 02 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[]+0x2[BX] 
075B    36 FF B7 00 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[][BX] 
0760    57                        PUSH        DI 
0761    56                        PUSH        SI 
0762    B8 00 00                  MOV         AX,tcp_DATA1 
0765    50                        PUSH        AX 
0766    B8 32 02                  MOV         AX,offset L$411 
0769    50                        PUSH        AX 
076A    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
076F    83 C4 0C                  ADD         SP,0x000c 
0772    E9 F3 FE                  JMP         L$54 
0775                          L$64:
0775    C6 44 20 0E               MOV         byte ptr 0x20[SI],0x0e 
0779    B2 01                     MOV         DL,0x01 
077B    E9 5B FF                  JMP         L$59 
077E                          L$65:
077E    C6 44 20 0C               MOV         byte ptr 0x20[SI],0x0c 
0782    B2 01                     MOV         DL,0x01 
0784    E9 52 FF                  JMP         L$59 
0787                          L$66:
0787    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
078D    74 B3                     JE          L$62 
078F    FF 74 2E                  PUSH        word ptr 0x2e[SI] 
0792    B8 00 00                  MOV         AX,tcp_DATA1 
0795    50                        PUSH        AX 
0796    B8 E6 02                  MOV         AX,offset L$415 
0799    50                        PUSH        AX 
079A    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
079F    83 C4 06                  ADD         SP,0x0006 
07A2    30 C0                     XOR         AL,AL 
07A4    5F                        POP         DI 
07A5    5E                        POP         SI 
07A6    59                        POP         CX 
07A7    5B                        POP         BX 
07A8    C3                        RET         
07A9                          L$67:
07A9    C6 44 20 0D               MOV         byte ptr 0x20[SI],0x0d 
07AD    B2 01                     MOV         DL,0x01 
07AF    E9 27 FF                  JMP         L$59 

Routine Size: 348 bytes,    Routine Base: tcp_TEXT + 0656

07B2                          void far TcpSocket::close():
07B2    53                        PUSH        BX 
07B3    51                        PUSH        CX 
07B4    89 C3                     MOV         BX,AX 
07B6    89 D1                     MOV         CX,DX 
07B8    8E DA                     MOV         DS,DX 
07BA    8B 47 1E                  MOV         AX,word ptr 0x1e[BX] 
07BD    0B 47 1C                  OR          AX,word ptr 0x1c[BX] 
07C0    74 5E                     JE          L$76 
07C2                          L$68:
07C2    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
07C8    75 67                     JNE         L$77 
07CA                          L$69:
07CA    89 D8                     MOV         AX,BX 
07CC    89 CA                     MOV         DX,CX 
07CE    E8 00 00                  CALL        char signed near TcpSocket::closeLocal() 
07D1                          L$70:
07D1    89 D8                     MOV         AX,BX 
07D3    89 CA                     MOV         DX,CX 
07D5    0E                        PUSH        CS 
07D6    E8 00 00                  CALL        char signed far TcpSocket::isCloseDone() 
07D9    84 C0                     TEST        AL,AL 
07DB    74 03                     JE          L$71 
07DD    E9 B4 FA                  JMP         L$11 
07E0                          L$71:
07E0    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far Buffer_first 
07E4    36 3A 06 00 00            CMP         AL,byte ptr SS:char unsigned far Buffer_next 
07E9    74 5A                     JE          L$78 
07EB    9A 00 00 00 00            CALL        void far Packet_process_internal() 
07F0                          L$72:
07F0    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far Ip::fragsInReassembly,0x00 
07F6    74 05                     JE          L$73 
07F8    9A 00 00 00 00            CALL        void far Ip::purgeOverdue() 
07FD                          L$73:
07FD    36 83 3E 00 00 00         CMP         word ptr SS:short unsigned far Arp::pendingEntries,0x0000 
0803    74 05                     JE          L$74 
0805    9A 00 00 00 00            CALL        void far Arp::driveArp2() 
080A                          L$74:
080A    36 83 3E 00 00 00         CMP         word ptr SS:short unsigned far Tcp::Pending_Sent,0x0000 
0810    75 08                     JNE         L$75 
0812    36 83 3E 00 00 00         CMP         word ptr SS:short unsigned far Tcp::Pending_Outgoing,0x0000 
0818    74 B7                     JE          L$70 
081A                          L$75:
081A    0E                        PUSH        CS 
081B    E8 00 00                  CALL        void far Tcp::drivePackets2() 
081E    EB B1                     JMP         L$70 
0820                          L$76:
0820    36 A1 00 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
0824    36 8B 16 02 00            MOV         DX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
0829    89 47 1C                  MOV         word ptr 0x1c[BX],AX 
082C    89 57 1E                  MOV         word ptr 0x1e[BX],DX 
082F    EB 91                     JMP         L$68 
0831                          L$77:
0831    51                        PUSH        CX 
0832    53                        PUSH        BX 
0833    B8 00 00                  MOV         AX,tcp_DATA1 
0836    50                        PUSH        AX 
0837    B8 10 03                  MOV         AX,offset L$416 
083A    50                        PUSH        AX 
083B    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
0840    83 C4 08                  ADD         SP,0x0008 
0843    EB 85                     JMP         L$69 
0845                          L$78:
0845    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far mTCP_sleepCallEnabled,0x00 
084B    74 A3                     JE          L$72 
084D    CD 28                     INT         0x28 
084F    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far mTCP_releaseTimesliceEnabled,0x00 
0855    74 99                     JE          L$72 
0857    B8 80 16                  MOV         AX,0x1680 
085A    CD 2F                     INT         0x2f 
085C    EB 92                     JMP         L$72 

Routine Size: 172 bytes,    Routine Base: tcp_TEXT + 07B2

085E                          void far TcpSocket::closeNonblocking():
085E    53                        PUSH        BX 
085F    51                        PUSH        CX 
0860    89 C3                     MOV         BX,AX 
0862    89 D1                     MOV         CX,DX 
0864    8E DA                     MOV         DS,DX 
0866    8B 47 1E                  MOV         AX,word ptr 0x1e[BX] 
0869    0B 47 1C                  OR          AX,word ptr 0x1c[BX] 
086C    74 12                     JE          L$80 
086E                          L$79:
086E    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
0874    75 1B                     JNE         L$81 
0876    89 D8                     MOV         AX,BX 
0878    89 CA                     MOV         DX,CX 
087A    E8 00 00                  CALL        char signed near TcpSocket::closeLocal() 
087D    59                        POP         CX 
087E    5B                        POP         BX 
087F    CB                        RETF        
0880                          L$80:
0880    36 A1 00 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
0884    36 8B 16 02 00            MOV         DX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
0889    89 47 1C                  MOV         word ptr 0x1c[BX],AX 
088C    89 57 1E                  MOV         word ptr 0x1e[BX],DX 
088F    EB DD                     JMP         L$79 
0891                          L$81:
0891    51                        PUSH        CX 
0892    53                        PUSH        BX 
0893    B8 00 00                  MOV         AX,tcp_DATA1 
0896    50                        PUSH        AX 
0897    B8 2F 03                  MOV         AX,offset L$417 
089A    50                        PUSH        AX 
089B    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
08A0    83 C4 08                  ADD         SP,0x0008 
08A3    89 D8                     MOV         AX,BX 
08A5    89 CA                     MOV         DX,CX 
08A7    E8 00 00                  CALL        char signed near TcpSocket::closeLocal() 
08AA    59                        POP         CX 
08AB    5B                        POP         BX 
08AC    CB                        RETF        
08AD    FC                        CLD         

Routine Size: 80 bytes,    Routine Base: tcp_TEXT + 085E

08AE                          char signed far TcpSocket::isCloseDone():
08AE    53                        PUSH        BX 
08AF    51                        PUSH        CX 
08B0    56                        PUSH        SI 
08B1    89 C3                     MOV         BX,AX 
08B3    89 D1                     MOV         CX,DX 
08B5    8E DA                     MOV         DS,DX 
08B7    8A 47 20                  MOV         AL,byte ptr 0x20[BX] 
08BA    3C 0B                     CMP         AL,0x0b 
08BC    75 03                     JNE         L$83 
08BE                          L$82:
08BE    E9 7F 00                  JMP         L$88 
08C1                          L$83:
08C1    3C 01                     CMP         AL,0x01 
08C3    74 F9                     JE          L$82 
08C5    36 8B 16 00 00            MOV         DX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
08CA    36 A1 02 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
08CE    2B 57 1C                  SUB         DX,word ptr 0x1c[BX] 
08D1    1B 47 1E                  SBB         AX,word ptr 0x1e[BX] 
08D4    75 06                     JNE         L$84 
08D6    81 FA 10 01               CMP         DX,0x0110 
08DA    72 74                     JB          L$89 
08DC                          L$84:
08DC    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
08E0    A8 20                     TEST        AL,0x20 
08E2    75 04                     JNE         L$85 
08E4    A8 01                     TEST        AL,0x01 
08E6    74 44                     JE          L$86 
08E8                          L$85:
08E8    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
08EE    8E D9                     MOV         DS,CX 
08F0    8A 47 20                  MOV         AL,byte ptr 0x20[BX] 
08F3    30 E4                     XOR         AH,AH 
08F5    89 C6                     MOV         SI,AX 
08F7    D1 E6                     SHL         SI,0x01 
08F9    D1 E6                     SHL         SI,0x01 
08FB    36 FF B4 02 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[]+0x2[SI] 
0900    36 FF B4 00 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[][SI] 
0905    FF 37                     PUSH        word ptr [BX] 
0907    FF 77 06                  PUSH        word ptr 0x6[BX] 
090A    8A 47 05                  MOV         AL,byte ptr 0x5[BX] 
090D    50                        PUSH        AX 
090E    8A 47 04                  MOV         AL,byte ptr 0x4[BX] 
0911    50                        PUSH        AX 
0912    8A 47 03                  MOV         AL,byte ptr 0x3[BX] 
0915    50                        PUSH        AX 
0916    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0919    50                        PUSH        AX 
091A    51                        PUSH        CX 
091B    53                        PUSH        BX 
091C    B8 00 00                  MOV         AX,tcp_DATA1 
091F    50                        PUSH        AX 
0920    B8 51 03                  MOV         AX,offset L$418 
0923    50                        PUSH        AX 
0924    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
0929    83 C4 18                  ADD         SP,0x0018 
092C                          L$86:
092C    89 D8                     MOV         AX,BX 
092E    89 CA                     MOV         DX,CX 
0930    0E                        PUSH        CS 
0931    E8 00 00                  CALL        void far TcpSocket::destroy() 
0934    8E D9                     MOV         DS,CX 
0936    C6 47 23 02               MOV         byte ptr 0x23[BX],0x02 
093A                          L$87:
093A    B0 01                     MOV         AL,0x01 
093C    5E                        POP         SI 
093D    59                        POP         CX 
093E    5B                        POP         BX 
093F    CB                        RETF        
0940                          L$88:
0940    89 D8                     MOV         AX,BX 
0942    89 CA                     MOV         DX,CX 
0944    0E                        PUSH        CS 
0945    E8 00 00                  CALL        void far TcpSocket::destroy() 
0948    8E D9                     MOV         DS,CX 
094A    C6 47 23 00               MOV         byte ptr 0x23[BX],0x00 
094E    EB EA                     JMP         L$87 
0950                          L$89:
0950    30 C0                     XOR         AL,AL 
0952    5E                        POP         SI 
0953    59                        POP         CX 
0954    5B                        POP         BX 
0955    CB                        RETF        

Routine Size: 168 bytes,    Routine Base: tcp_TEXT + 08AE

0956                          void near TcpSocket::clearQueues():
0956    53                        PUSH        BX 
0957    51                        PUSH        CX 
0958    56                        PUSH        SI 
0959    57                        PUSH        DI 
095A    55                        PUSH        BP 
095B    89 E5                     MOV         BP,SP 
095D    83 EC 02                  SUB         SP,0x0002 
0960    36 8A 0E 00 00            MOV         CL,byte ptr SS:char unsigned far TcpBuffer::freeXmitBuffers 
0965    89 C6                     MOV         SI,AX 
0967    89 56 FE                  MOV         word ptr -0x2[BP],DX 
096A    8E DA                     MOV         DS,DX 
096C    8B 54 2E                  MOV         DX,word ptr 0x2e[SI] 
096F                          L$90:
096F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0972    83 7C 2E 00               CMP         word ptr 0x2e[SI],0x0000 
0976    75 3E                     JNE         L$93 
0978    36 29 16 00 00            SUB         word ptr SS:short unsigned far Tcp::Pending_Outgoing,DX 
097D    8B 54 44                  MOV         DX,word ptr 0x44[SI] 
0980                          L$91:
0980    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0983    83 7C 44 00               CMP         word ptr 0x44[SI],0x0000 
0987    75 5B                     JNE         L$95 
0989    36 29 16 00 00            SUB         word ptr SS:short unsigned far Tcp::Pending_Sent,DX 
098E    36 88 0E 00 00            MOV         byte ptr SS:char unsigned far TcpBuffer::freeXmitBuffers,CL 
0993                          L$92:
0993    36 8A 0E 00 00            MOV         CL,byte ptr SS:char unsigned far TcpBuffer::freeXmitBuffers 
0998    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
099B    83 7C 5A 00               CMP         word ptr 0x5a[SI],0x0000 
099F    74 63                     JE          L$97 
09A1    89 F3                     MOV         BX,SI 
09A3    83 C3 56                  ADD         BX,0x0056 
09A6    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
09A9    85 C0                     TEST        AX,AX 
09AB    75 59                     JNE         L$98 
09AD    31 D2                     XOR         DX,DX 
09AF    9A 00 00 00 00            CALL        void far Buffer_free( char unsigned const far * ) 
09B4    EB DD                     JMP         L$92 
09B6                          L$93:
09B6    89 F3                     MOV         BX,SI 
09B8    83 C3 2A                  ADD         BX,0x002a 
09BB    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
09BE    85 C0                     TEST        AX,AX 
09C0    75 24                     JNE         L$96 
09C2    31 DB                     XOR         BX,BX 
09C4    8E D8                     MOV         DS,AX 
09C6                          L$94:
09C6    80 7F 13 00               CMP         byte ptr 0x13[BX],0x00 
09CA    74 A3                     JE          L$90 
09CC    88 C8                     MOV         AL,CL 
09CE    30 E4                     XOR         AH,AH 
09D0    89 C7                     MOV         DI,AX 
09D2    D1 E7                     SHL         DI,0x01 
09D4    D1 E7                     SHL         DI,0x01 
09D6    36 89 9D 00 00            MOV         word ptr SS:TcpBuffer far * far TcpBuffer::xmitBuffers[][DI],BX 
09DB    36 8C 9D 02 00            MOV         word ptr SS:TcpBuffer far * far TcpBuffer::xmitBuffers[]+0x2[DI],DS 
09E0    FE C1                     INC         CL 
09E2    EB 8B                     JMP         L$90 
09E4                          L$95:
09E4    EB 22                     JMP         L$99 
09E6                          L$96:
09E6    8B 07                     MOV         AX,word ptr [BX] 
09E8    89 C7                     MOV         DI,AX 
09EA    47                        INC         DI 
09EB    89 3F                     MOV         word ptr [BX],DI 
09ED    C6 47 01 00               MOV         byte ptr 0x1[BX],0x00 
09F1    80 27 03                  AND         byte ptr [BX],0x03 
09F4    D1 E0                     SHL         AX,0x01 
09F6    D1 E0                     SHL         AX,0x01 
09F8    FF 4F 04                  DEC         word ptr 0x4[BX] 
09FB    89 DF                     MOV         DI,BX 
09FD    01 C7                     ADD         DI,AX 
09FF    C5 5D 06                  LDS         BX,dword ptr 0x6[DI] 
0A02    EB C2                     JMP         L$94 
0A04                          L$97:
0A04    EB 77                     JMP         L$104 
0A06                          L$98:
0A06    EB 50                     JMP         L$103 
0A08                          L$99:
0A08    89 F3                     MOV         BX,SI 
0A0A    83 C3 40                  ADD         BX,0x0040 
0A0D    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0A10    85 C0                     TEST        AX,AX 
0A12    75 26                     JNE         L$102 
0A14    31 DB                     XOR         BX,BX 
0A16    8E D8                     MOV         DS,AX 
0A18                          L$100:
0A18    80 7F 13 00               CMP         byte ptr 0x13[BX],0x00 
0A1C    75 03                     JNE         L$101 
0A1E    E9 5F FF                  JMP         L$91 
0A21                          L$101:
0A21    88 C8                     MOV         AL,CL 
0A23    30 E4                     XOR         AH,AH 
0A25    89 C7                     MOV         DI,AX 
0A27    D1 E7                     SHL         DI,0x01 
0A29    D1 E7                     SHL         DI,0x01 
0A2B    36 89 9D 00 00            MOV         word ptr SS:TcpBuffer far * far TcpBuffer::xmitBuffers[][DI],BX 
0A30    36 8C 9D 02 00            MOV         word ptr SS:TcpBuffer far * far TcpBuffer::xmitBuffers[]+0x2[DI],DS 
0A35    FE C1                     INC         CL 
0A37    E9 46 FF                  JMP         L$91 
0A3A                          L$102:
0A3A    8B 07                     MOV         AX,word ptr [BX] 
0A3C    89 C7                     MOV         DI,AX 
0A3E    47                        INC         DI 
0A3F    89 3F                     MOV         word ptr [BX],DI 
0A41    C6 47 01 00               MOV         byte ptr 0x1[BX],0x00 
0A45    80 27 03                  AND         byte ptr [BX],0x03 
0A48    D1 E0                     SHL         AX,0x01 
0A4A    D1 E0                     SHL         AX,0x01 
0A4C    FF 4F 04                  DEC         word ptr 0x4[BX] 
0A4F    89 DF                     MOV         DI,BX 
0A51    01 C7                     ADD         DI,AX 
0A53    C5 5D 06                  LDS         BX,dword ptr 0x6[DI] 
0A56    EB C0                     JMP         L$100 
0A58                          L$103:
0A58    8B 07                     MOV         AX,word ptr [BX] 
0A5A    89 C2                     MOV         DX,AX 
0A5C    42                        INC         DX 
0A5D    89 17                     MOV         word ptr [BX],DX 
0A5F    C6 47 01 00               MOV         byte ptr 0x1[BX],0x00 
0A63    80 27 03                  AND         byte ptr [BX],0x03 
0A66    D1 E0                     SHL         AX,0x01 
0A68    D1 E0                     SHL         AX,0x01 
0A6A    FF 4F 04                  DEC         word ptr 0x4[BX] 
0A6D    01 C3                     ADD         BX,AX 
0A6F    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0A72    8B 57 08                  MOV         DX,word ptr 0x8[BX] 
0A75    9A 00 00 00 00            CALL        void far Buffer_free( char unsigned const far * ) 
0A7A    E9 16 FF                  JMP         L$92 
0A7D                          L$104:
0A7D    89 EC                     MOV         SP,BP 
0A7F    5D                        POP         BP 
0A80                          L$105:
0A80    5F                        POP         DI 
0A81    5E                        POP         SI 
0A82    59                        POP         CX 
0A83    5B                        POP         BX 
0A84    C3                        RET         
0A85    FC                        CLD         

Routine Size: 304 bytes,    Routine Base: tcp_TEXT + 0956

0A86                          void far TcpSocket::destroy():
0A86    53                        PUSH        BX 
0A87    51                        PUSH        CX 
0A88    89 C3                     MOV         BX,AX 
0A8A    89 D1                     MOV         CX,DX 
0A8C    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
0A92    75 46                     JNE         L$109 
0A94                          L$106:
0A94    89 D8                     MOV         AX,BX 
0A96    89 CA                     MOV         DX,CX 
0A98    E8 00 00                  CALL        void near TcpSocket::clearQueues() 
0A9B    8E D9                     MOV         DS,CX 
0A9D    C6 47 20 01               MOV         byte ptr 0x20[BX],0x01 
0AA1    89 D8                     MOV         AX,BX 
0AA3    89 CA                     MOV         DX,CX 
0AA5    9A 00 00 00 00            CALL        void far TcpSocketMgr::makeInactive( TcpSocket far * ) 
0AAA    8E D9                     MOV         DS,CX 
0AAC    8B 87 BC 00               MOV         AX,word ptr 0xbc[BX] 
0AB0    8B 97 BE 00               MOV         DX,word ptr 0xbe[BX] 
0AB4    85 D2                     TEST        DX,DX 
0AB6    75 04                     JNE         L$107 
0AB8    85 C0                     TEST        AX,AX 
0ABA    74 13                     JE          L$108 
0ABC                          L$107:
0ABC    9A 00 00 00 00            CALL        free_ 
0AC1    8E D9                     MOV         DS,CX 
0AC3    C7 87 BC 00 00 00         MOV         word ptr 0xbc[BX],0x0000 
0AC9    C7 87 BE 00 00 00         MOV         word ptr 0xbe[BX],0x0000 
0ACF                          L$108:
0ACF    8E D9                     MOV         DS,CX 
0AD1    80 7F 22 00               CMP         byte ptr 0x22[BX],0x00 
0AD5    75 21                     JNE         L$110 
0AD7    59                        POP         CX 
0AD8    5B                        POP         BX 
0AD9    CB                        RETF        
0ADA                          L$109:
0ADA    8E DA                     MOV         DS,DX 
0ADC    FF B7 D0 00               PUSH        word ptr 0xd0[BX] 
0AE0    FF B7 CE 00               PUSH        word ptr 0xce[BX] 
0AE4    52                        PUSH        DX 
0AE5    50                        PUSH        AX 
0AE6    B8 00 00                  MOV         AX,tcp_DATA1 
0AE9    50                        PUSH        AX 
0AEA    B8 99 03                  MOV         AX,offset L$419 
0AED    50                        PUSH        AX 
0AEE    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
0AF3    83 C4 0C                  ADD         SP,0x000c 
0AF6    EB 9C                     JMP         L$106 
0AF8                          L$110:
0AF8    89 D8                     MOV         AX,BX 
0AFA    89 CA                     MOV         DX,CX 
0AFC    9A 00 00 00 00            CALL        char signed far TcpSocketMgr::freeSocket( TcpSocket far * ) 
0B01    8E D9                     MOV         DS,CX 
0B03    C6 47 22 00               MOV         byte ptr 0x22[BX],0x00 
0B07    59                        POP         CX 
0B08    5B                        POP         BX 
0B09    CB                        RETF        

Routine Size: 132 bytes,    Routine Base: tcp_TEXT + 0A86

0B0A                          void near TcpSocket::setMaxEnqueueSize( TcpHeader far * ):
0B0A    56                        PUSH        SI 
0B0B    57                        PUSH        DI 
0B0C    89 C6                     MOV         SI,AX 
0B0E    89 D7                     MOV         DI,DX 
0B10    89 D8                     MOV         AX,BX 
0B12    89 CA                     MOV         DX,CX 
0B14    E8 00 00                  CALL        short unsigned near TcpHeader::readMSS( TcpHeader far * ) 
0B17    8E DF                     MOV         DS,DI 
0B19    89 44 24                  MOV         word ptr 0x24[SI],AX 
0B1C    89 44 26                  MOV         word ptr 0x26[SI],AX 
0B1F    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far TcpSocketMgr::MSS_to_advertise 
0B23    3B 44 26                  CMP         AX,word ptr 0x26[SI] 
0B26    72 0B                     JB          L$112 
0B28                          L$111:
0B28    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
0B2E    75 08                     JNE         L$113 
0B30    5F                        POP         DI 
0B31    5E                        POP         SI 
0B32    C3                        RET         
0B33                          L$112:
0B33    89 44 26                  MOV         word ptr 0x26[SI],AX 
0B36    EB F0                     JMP         L$111 
0B38                          L$113:
0B38    8E DF                     MOV         DS,DI 
0B3A    FF 74 24                  PUSH        word ptr 0x24[SI] 
0B3D    57                        PUSH        DI 
0B3E    56                        PUSH        SI 
0B3F    B8 00 00                  MOV         AX,tcp_DATA1 
0B42    50                        PUSH        AX 
0B43    B8 C6 03                  MOV         AX,offset L$420 
0B46    50                        PUSH        AX 
0B47    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
0B4C    83 C4 0A                  ADD         SP,0x000a 
0B4F    5F                        POP         DI 
0B50    5E                        POP         SI 
0B51    C3                        RET         

Routine Size: 72 bytes,    Routine Base: tcp_TEXT + 0B0A

0B52                          short far TcpSocket::enqueue( TcpBuffer far * ):
0B52    56                        PUSH        SI 
0B53    57                        PUSH        DI 
0B54    55                        PUSH        BP 
0B55    89 E5                     MOV         BP,SP 
0B57    83 EC 06                  SUB         SP,0x0006 
0B5A    89 C6                     MOV         SI,AX 
0B5C    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0B5F    8E DA                     MOV         DS,DX 
0B61    8A 44 20                  MOV         AL,byte ptr 0x20[SI] 
0B64    3C 01                     CMP         AL,0x01 
0B66    75 41                     JNE         L$117 
0B68                          L$114:
0B68    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
0B6C    A8 20                     TEST        AL,0x20 
0B6E    74 37                     JE          L$116 
0B70                          L$115:
0B70    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
0B76    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0B79    8A 5C 20                  MOV         BL,byte ptr 0x20[SI] 
0B7C    30 FF                     XOR         BH,BH 
0B7E    D1 E3                     SHL         BX,0x01 
0B80    D1 E3                     SHL         BX,0x01 
0B82    36 FF B7 02 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[]+0x2[BX] 
0B87    36 FF B7 00 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[][BX] 
0B8C    1E                        PUSH        DS 
0B8D    56                        PUSH        SI 
0B8E    B8 00 00                  MOV         AX,tcp_DATA1 
0B91    50                        PUSH        AX 
0B92    B8 E2 03                  MOV         AX,offset L$421 
0B95    50                        PUSH        AX 
0B96    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
0B9B    83 C4 0C                  ADD         SP,0x000c 
0B9E    B8 FF FF                  MOV         AX,0xffff 
0BA1    89 EC                     MOV         SP,BP 
0BA3    5D                        POP         BP 
0BA4    5F                        POP         DI 
0BA5    5E                        POP         SI 
0BA6    CB                        RETF        
0BA7                          L$116:
0BA7    EB 56                     JMP         L$121 
0BA9                          L$117:
0BA9    3C 02                     CMP         AL,0x02 
0BAB    74 BB                     JE          L$114 
0BAD    3C 0A                     CMP         AL,0x0a 
0BAF    74 B7                     JE          L$114 
0BB1    3C 0B                     CMP         AL,0x0b 
0BB3    75 0D                     JNE         L$118 
0BB5    89 F0                     MOV         AX,SI 
0BB7    05 6C 00                  ADD         AX,0x006c 
0BBA    39 D1                     CMP         CX,DX 
0BBC    75 AA                     JNE         L$114 
0BBE    39 C3                     CMP         BX,AX 
0BC0    75 A6                     JNE         L$114 
0BC2                          L$118:
0BC2    8E D9                     MOV         DS,CX 
0BC4    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0BC7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0BCA    3B 44 26                  CMP         AX,word ptr 0x26[SI] 
0BCD    76 46                     JBE         L$124 
0BCF    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
0BD3    A8 20                     TEST        AL,0x20 
0BD5    74 38                     JE          L$123 
0BD7                          L$119:
0BD7    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
0BDD    8E D9                     MOV         DS,CX 
0BDF    FF 77 04                  PUSH        word ptr 0x4[BX] 
0BE2    FF 76 FE                  PUSH        word ptr -0x2[BP] 
0BE5    56                        PUSH        SI 
0BE6    B8 00 00                  MOV         AX,tcp_DATA1 
0BE9    50                        PUSH        AX 
0BEA    B8 1C 04                  MOV         AX,offset L$422 
0BED    50                        PUSH        AX 
0BEE    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
0BF3    83 C4 0A                  ADD         SP,0x000a 
0BF6                          L$120:
0BF6    B8 FB FF                  MOV         AX,0xfffb 
0BF9    89 EC                     MOV         SP,BP 
0BFB    5D                        POP         BP 
0BFC    5F                        POP         DI 
0BFD    5E                        POP         SI 
0BFE    CB                        RETF        
0BFF                          L$121:
0BFF    A8 01                     TEST        AL,0x01 
0C01    74 03                     JE          L$122 
0C03    E9 6A FF                  JMP         L$115 
0C06                          L$122:
0C06    B8 FF FF                  MOV         AX,0xffff 
0C09    89 EC                     MOV         SP,BP 
0C0B    5D                        POP         BP 
0C0C    5F                        POP         DI 
0C0D    5E                        POP         SI 
0C0E    CB                        RETF        
0C0F                          L$123:
0C0F    A8 01                     TEST        AL,0x01 
0C11    75 C4                     JNE         L$119 
0C13    EB E1                     JMP         L$120 
0C15                          L$124:
0C15    83 7C 2E 01               CMP         word ptr 0x2e[SI],0x0001 
0C19    74 03                     JE          L$125 
0C1B    E9 78 00                  JMP         L$130 
0C1E                          L$125:
0C1E    80 7C 20 05               CMP         byte ptr 0x20[SI],0x05 
0C22    75 72                     JNE         L$130 
0C24    89 F7                     MOV         DI,SI 
0C26    83 C7 2A                  ADD         DI,0x002a 
0C29    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
0C2C    85 C0                     TEST        AX,AX 
0C2E    74 03                     JE          L$126 
0C30    E9 B1 00                  JMP         L$133 
0C33                          L$126:
0C33    31 D2                     XOR         DX,DX 
0C35    8E D8                     MOV         DS,AX 
0C37                          L$127:
0C37    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0C3A    8C 5E FC                  MOV         word ptr -0x4[BP],DS 
0C3D    89 D7                     MOV         DI,DX 
0C3F    83 7D 04 00               CMP         word ptr 0x4[DI],0x0000 
0C43    75 51                     JNE         L$130 
0C45    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
0C4B    74 10                     JE          L$128 
0C4D    B8 00 00                  MOV         AX,tcp_DATA1 
0C50    50                        PUSH        AX 
0C51    B8 55 04                  MOV         AX,offset L$423 
0C54    50                        PUSH        AX 
0C55    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
0C5A    83 C4 04                  ADD         SP,0x0004 
0C5D                          L$128:
0C5D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C60    89 F7                     MOV         DI,SI 
0C62    83 C7 2A                  ADD         DI,0x002a 
0C65    83 7D 04 00               CMP         word ptr 0x4[DI],0x0000 
0C69    74 03                     JE          L$129 
0C6B    E9 84 00                  JMP         L$134 
0C6E                          L$129:
0C6E    C5 7E FA                  LDS         DI,dword ptr -0x6[BP] 
0C71    80 7D 13 00               CMP         byte ptr 0x13[DI],0x00 
0C75    74 1F                     JE          L$130 
0C77    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far TcpBuffer::freeXmitBuffers 
0C7B    30 E4                     XOR         AH,AH 
0C7D    89 C7                     MOV         DI,AX 
0C7F    D1 E7                     SHL         DI,0x01 
0C81    D1 E7                     SHL         DI,0x01 
0C83    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0C86    36 89 95 00 00            MOV         word ptr SS:TcpBuffer far * far TcpBuffer::xmitBuffers[][DI],DX 
0C8B    36 8C 9D 02 00            MOV         word ptr SS:TcpBuffer far * far TcpBuffer::xmitBuffers[]+0x2[DI],DS 
0C90    FE C0                     INC         AL 
0C92    36 A2 00 00               MOV         byte ptr SS:char unsigned far TcpBuffer::freeXmitBuffers,AL 
0C96                          L$130:
0C96    36 A1 00 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
0C9A    36 8B 16 02 00            MOV         DX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
0C9F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0CA2    89 44 14                  MOV         word ptr 0x14[SI],AX 
0CA5    89 54 16                  MOV         word ptr 0x16[SI],DX 
0CA8    8E D9                     MOV         DS,CX 
0CAA    C7 47 08 00 00            MOV         word ptr 0x8[BX],0x0000 
0CAF    C7 47 0A 00 00            MOV         word ptr 0xa[BX],0x0000 
0CB4    C7 47 10 00 00            MOV         word ptr 0x10[BX],0x0000 
0CB9    C7 47 14 00 00            MOV         word ptr 0x14[BX],0x0000 
0CBE    C6 47 12 00               MOV         byte ptr 0x12[BX],0x00 
0CC2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0CC5    83 C6 2A                  ADD         SI,0x002a 
0CC8    83 7C 04 04               CMP         word ptr 0x4[SI],0x0004 
0CCC    75 33                     JNE         L$135 
0CCE    B8 FF FF                  MOV         AX,0xffff 
0CD1                          L$131:
0CD1    89 C2                     MOV         DX,AX 
0CD3    85 C0                     TEST        AX,AX 
0CD5    75 05                     JNE         L$132 
0CD7    36 FF 06 00 00            INC         word ptr SS:short unsigned far Tcp::Pending_Outgoing 
0CDC                          L$132:
0CDC    89 D0                     MOV         AX,DX 
0CDE    89 EC                     MOV         SP,BP 
0CE0    5D                        POP         BP 
0CE1    5F                        POP         DI 
0CE2    5E                        POP         SI 
0CE3    CB                        RETF        
0CE4                          L$133:
0CE4    8B 05                     MOV         AX,word ptr [DI] 
0CE6    D1 E0                     SHL         AX,0x01 
0CE8    D1 E0                     SHL         AX,0x01 
0CEA    01 C7                     ADD         DI,AX 
0CEC    C5 55 06                  LDS         DX,dword ptr 0x6[DI] 
0CEF    E9 45 FF                  JMP         L$127 
0CF2                          L$134:
0CF2    FF 05                     INC         word ptr [DI] 
0CF4    C6 45 01 00               MOV         byte ptr 0x1[DI],0x00 
0CF8    80 25 03                  AND         byte ptr [DI],0x03 
0CFB    FF 4D 04                  DEC         word ptr 0x4[DI] 
0CFE    E9 6D FF                  JMP         L$129 
0D01                          L$135:
0D01    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
0D04    D1 E0                     SHL         AX,0x01 
0D06    D1 E0                     SHL         AX,0x01 
0D08    89 F7                     MOV         DI,SI 
0D0A    01 C7                     ADD         DI,AX 
0D0C    89 5D 06                  MOV         word ptr 0x6[DI],BX 
0D0F    89 4D 08                  MOV         word ptr 0x8[DI],CX 
0D12    FF 44 02                  INC         word ptr 0x2[SI] 
0D15    C6 44 03 00               MOV         byte ptr 0x3[SI],0x00 
0D19    80 64 02 03               AND         byte ptr 0x2[SI],0x03 
0D1D    31 C0                     XOR         AX,AX 
0D1F    FF 44 04                  INC         word ptr 0x4[SI] 
0D22    EB AD                     JMP         L$131 

Routine Size: 466 bytes,    Routine Base: tcp_TEXT + 0B52

0D24                          void near TcpSocket::resendPacket( TcpBuffer far * ):
0D24    56                        PUSH        SI 
0D25    57                        PUSH        DI 
0D26    55                        PUSH        BP 
0D27    89 E5                     MOV         BP,SP 
0D29    83 EC 02                  SUB         SP,0x0002 
0D2C    50                        PUSH        AX 
0D2D    89 DE                     MOV         SI,BX 
0D2F    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0D32    89 DF                     MOV         DI,BX 
0D34    83 C7 16                  ADD         DI,0x0016 
0D37    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
0D3D    75 50                     JNE         L$137 
0D3F                          L$136:
0D3F    8E D9                     MOV         DS,CX 
0D41    89 FB                     MOV         BX,DI 
0D43    83 C3 22                  ADD         BX,0x0022 
0D46    8A 47 0C                  MOV         AL,byte ptr 0xc[BX] 
0D49    30 E4                     XOR         AH,AH 
0D4B    D1 F8                     SAR         AX,0x01 
0D4D    D1 F8                     SAR         AX,0x01 
0D4F    30 E4                     XOR         AH,AH 
0D51    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D54    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
0D57    01 C2                     ADD         DX,AX 
0D59    30 C0                     XOR         AL,AL 
0D5B    50                        PUSH        AX 
0D5C    50                        PUSH        AX 
0D5D    52                        PUSH        DX 
0D5E    89 F8                     MOV         AX,DI 
0D60    05 1E 00                  ADD         AX,0x001e 
0D63    51                        PUSH        CX 
0D64    50                        PUSH        AX 
0D65    89 F8                     MOV         AX,DI 
0D67    05 0E 00                  ADD         AX,0x000e 
0D6A    BB 06 00                  MOV         BX,0x0006 
0D6D    89 CA                     MOV         DX,CX 
0D6F    9A 00 00 00 00            CALL        void far IpHeader::set( char unsigned, char unsigned const far *, short unsigned, char unsigned, short unsigned ) 
0D74    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D77    8B 5C 06                  MOV         BX,word ptr 0x6[SI] 
0D7A    89 F8                     MOV         AX,DI 
0D7C    89 CA                     MOV         DX,CX 
0D7E    9A 00 00 00 00            CALL        void far Packet_send_pkt( void far *, short unsigned ) 
0D83    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D86    FE 44 10                  INC         byte ptr 0x10[SI] 
0D89    89 EC                     MOV         SP,BP 
0D8B    5D                        POP         BP 
0D8C    5F                        POP         DI 
0D8D    5E                        POP         SI 
0D8E    C3                        RET         
0D8F                          L$137:
0D8F    8E D9                     MOV         DS,CX 
0D91    8A 44 10                  MOV         AL,byte ptr 0x10[SI] 
0D94    30 E4                     XOR         AH,AH 
0D96    50                        PUSH        AX 
0D97    8B 45 26                  MOV         AX,word ptr 0x26[DI] 
0D9A    8B 5D 28                  MOV         BX,word ptr 0x28[DI] 
0D9D    86 E0                     XCHG        AL,AH 
0D9F    86 FB                     XCHG        BL,BH 
0DA1    93                        XCHG        AX,BX 
0DA2    53                        PUSH        BX 
0DA3    50                        PUSH        AX 
0DA4    51                        PUSH        CX 
0DA5    56                        PUSH        SI 
0DA6    52                        PUSH        DX 
0DA7    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0DAA    B8 00 00                  MOV         AX,tcp_DATA1 
0DAD    50                        PUSH        AX 
0DAE    B8 81 04                  MOV         AX,offset L$424 
0DB1    50                        PUSH        AX 
0DB2    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
0DB7    83 C4 12                  ADD         SP,0x0012 
0DBA    EB 83                     JMP         L$136 
0DBC                          L$138:
0DBC    CA 0E                                           DW	offset L$144
0DBE    CA 0E                                           DW	offset L$144
0DC0    35 0F                                           DW	offset L$148
0DC2    35 0F                                           DW	offset L$148
0DC4    35 0F                                           DW	offset L$148
0DC6    35 0F                                           DW	offset L$148
0DC8    35 0F                                           DW	offset L$148
0DCA    35 0F                                           DW	offset L$148
0DCC    35 0F                                           DW	offset L$148
0DCE    BF 11                                           DW	offset L$164
0DD0    BF 11                                           DW	offset L$164
0DD2    BF 11                                           DW	offset L$164

Routine Size: 176 bytes,    Routine Base: tcp_TEXT + 0D24

0DD4                          char signed near TcpSocket::sendPacket( TcpBuffer far * ):
0DD4    56                        PUSH        SI 
0DD5    57                        PUSH        DI 
0DD6    55                        PUSH        BP 
0DD7    89 E5                     MOV         BP,SP 
0DD9    83 EC 0E                  SUB         SP,0x000e 
0DDC    89 C6                     MOV         SI,AX 
0DDE    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0DE1    89 DF                     MOV         DI,BX 
0DE3    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0DE6    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
0DEC    74 03                     JE          L$139 
0DEE    E9 33 03                  JMP         L$160 
0DF1                          L$139:
0DF1    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0DF4    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0DF7    89 F9                     MOV         CX,DI 
0DF9    83 C1 16                  ADD         CX,0x0016 
0DFC    8E D8                     MOV         DS,AX 
0DFE    80 7D 11 00               CMP         byte ptr 0x11[DI],0x00 
0E02    74 03                     JE          L$140 
0E04    E9 53 03                  JMP         L$161 
0E07                          L$140:
0E07    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Tcp::Packets_Sent,0x0001 
0E0D    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Tcp::Packets_Sent+0x2,0x0000 
0E13    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
0E16    05 36 00                  ADD         AX,0x0036 
0E19    89 45 06                  MOV         word ptr 0x6[DI],AX 
0E1C    89 4E F8                  MOV         word ptr -0x8[BP],CX 
0E1F    8C D8                     MOV         AX,DS 
0E21    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0E24    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E27    8B 04                     MOV         AX,word ptr [SI] 
0E29    86 E0                     XCHG        AL,AH 
0E2B    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0E2E    89 CB                     MOV         BX,CX 
0E30    89 47 22                  MOV         word ptr 0x22[BX],AX 
0E33    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E36    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0E39    86 E0                     XCHG        AL,AH 
0E3B    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0E3E    89 47 24                  MOV         word ptr 0x24[BX],AX 
0E41    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E44    8B 44 08                  MOV         AX,word ptr 0x8[SI] 
0E47    8B 5C 0A                  MOV         BX,word ptr 0xa[SI] 
0E4A    86 E0                     XCHG        AL,AH 
0E4C    86 FB                     XCHG        BL,BH 
0E4E    93                        XCHG        AX,BX 
0E4F    89 C2                     MOV         DX,AX 
0E51    89 D8                     MOV         AX,BX 
0E53    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0E56    89 CB                     MOV         BX,CX 
0E58    89 57 26                  MOV         word ptr 0x26[BX],DX 
0E5B    89 47 28                  MOV         word ptr 0x28[BX],AX 
0E5E    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0E61    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
0E64    31 D2                     XOR         DX,DX 
0E66    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E69    01 44 08                  ADD         word ptr 0x8[SI],AX 
0E6C    11 54 0A                  ADC         word ptr 0xa[SI],DX 
0E6F    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0E72    F6 45 14 40               TEST        byte ptr 0x14[DI],0x40 
0E76    74 21                     JE          L$141 
0E78    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E7B    8B 44 08                  MOV         AX,word ptr 0x8[SI] 
0E7E    05 FF FF                  ADD         AX,0xffff 
0E81    8B 5C 0A                  MOV         BX,word ptr 0xa[SI] 
0E84    83 D3 FF                  ADC         BX,0xffff 
0E87    86 E0                     XCHG        AL,AH 
0E89    86 FB                     XCHG        BL,BH 
0E8B    93                        XCHG        AX,BX 
0E8C    89 DA                     MOV         DX,BX 
0E8E    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0E91    89 CB                     MOV         BX,CX 
0E93    89 47 26                  MOV         word ptr 0x26[BX],AX 
0E96    89 57 28                  MOV         word ptr 0x28[BX],DX 
0E99                          L$141:
0E99    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0E9C    83 C3 22                  ADD         BX,0x0022 
0E9F    C7 47 0C 50 10            MOV         word ptr 0xc[BX],0x1050 
0EA4    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0EA7    26 80 7C 20 05            CMP         byte ptr ES:0x20[SI],0x05 
0EAC    74 17                     JE          L$142 
0EAE    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0EB1    8A 44 20                  MOV         AL,byte ptr 0x20[SI] 
0EB4    2C 03                     SUB         AL,0x03 
0EB6    3C 0B                     CMP         AL,0x0b 
0EB8    77 0E                     JA          L$143 
0EBA    30 E4                     XOR         AH,AH 
0EBC    89 C3                     MOV         BX,AX 
0EBE    D1 E3                     SHL         BX,0x01 
0EC0    2E FF A7 BC 0D            JMP         word ptr CS:L$138[BX] 
0EC5                          L$142:
0EC5    E9 4D 03                  JMP         L$169 
0EC8                          L$143:
0EC8    EB 6B                     JMP         L$148 
0ECA                          L$144:
0ECA    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0ECD    83 C3 22                  ADD         BX,0x0022 
0ED0    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0ED3    26 80 7C 20 03            CMP         byte ptr ES:0x20[SI],0x03 
0ED8    74 03                     JE          L$145 
0EDA    E9 DB 02                  JMP         L$163 
0EDD                          L$145:
0EDD    C6 47 0D 02               MOV         byte ptr 0xd[BX],0x02 
0EE1    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0EE4    C7 47 2A 00 00            MOV         word ptr 0x2a[BX],0x0000 
0EE9    C7 47 2C 00 00            MOV         word ptr 0x2c[BX],0x0000 
0EEE                          L$146:
0EEE    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0EF1    83 44 08 01               ADD         word ptr 0x8[SI],0x0001 
0EF5    83 54 0A 00               ADC         word ptr 0xa[SI],0x0000 
0EF9    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0EFC    83 C3 36                  ADD         BX,0x0036 
0EFF    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far TcpSocketMgr::MSS_to_advertise 
0F03    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0F06    26 83 BC C6 00 00         CMP         word ptr ES:0xc6[SI],0x0000 
0F0C    74 0C                     JE          L$147 
0F0E    26 3B 84 C6 00            CMP         AX,word ptr ES:0xc6[SI] 
0F13    76 05                     JBE         L$147 
0F15    26 8B 84 C6 00            MOV         AX,word ptr ES:0xc6[SI] 
0F1A                          L$147:
0F1A    C7 07 02 04               MOV         word ptr [BX],0x0402 
0F1E    88 67 02                  MOV         byte ptr 0x2[BX],AH 
0F21    88 47 03                  MOV         byte ptr 0x3[BX],AL 
0F24    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0F27    83 C3 22                  ADD         BX,0x0022 
0F2A    C6 47 0C 60               MOV         byte ptr 0xc[BX],0x60 
0F2E    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0F31    83 45 06 04               ADD         word ptr 0x6[DI],0x0004 
0F35                          L$148:
0F35    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0F38    8B 54 08                  MOV         DX,word ptr 0x8[SI] 
0F3B    8B 44 0A                  MOV         AX,word ptr 0xa[SI] 
0F3E    83 C2 FF                  ADD         DX,0xffff 
0F41    15 FF FF                  ADC         AX,0xffff 
0F44    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0F47    89 15                     MOV         word ptr [DI],DX 
0F49    89 45 02                  MOV         word ptr 0x2[DI],AX 
0F4C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0F4F    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
0F52    8B 5C 0E                  MOV         BX,word ptr 0xe[SI] 
0F55    86 E0                     XCHG        AL,AH 
0F57    86 FB                     XCHG        BL,BH 
0F59    93                        XCHG        AX,BX 
0F5A    89 DA                     MOV         DX,BX 
0F5C    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0F5F    89 47 2A                  MOV         word ptr 0x2a[BX],AX 
0F62    89 57 2C                  MOV         word ptr 0x2c[BX],DX 
0F65    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0F68    83 7D 04 00               CMP         word ptr 0x4[DI],0x0000 
0F6C    75 16                     JNE         L$149 
0F6E    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0F71    83 C3 22                  ADD         BX,0x0022 
0F74    8A 47 0D                  MOV         AL,byte ptr 0xd[BX] 
0F77    24 3F                     AND         AL,0x3f 
0F79    3C 10                     CMP         AL,0x10 
0F7B    75 07                     JNE         L$149 
0F7D    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0F80    80 4D 14 01               OR          byte ptr 0x14[DI],0x01 
0F84                          L$149:
0F84    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0F87    8B 84 C6 00               MOV         AX,word ptr 0xc6[SI] 
0F8B    85 C0                     TEST        AX,AX 
0F8D    75 03                     JNE         L$150 
0F8F    E9 94 02                  JMP         L$170 
0F92                          L$150:
0F92    89 C2                     MOV         DX,AX 
0F94    2B 94 C4 00               SUB         DX,word ptr 0xc4[SI] 
0F98                          L$151:
0F98    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0F9B    80 BC D4 00 00            CMP         byte ptr 0xd4[SI],0x00 
0FA0    74 0C                     JE          L$152 
0FA2    D1 EA                     SHR         DX,0x01 
0FA4    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far TcpSocketMgr::MSS_to_advertise 
0FA8    39 C2                     CMP         DX,AX 
0FAA    76 02                     JBE         L$152 
0FAC    89 C2                     MOV         DX,AX 
0FAE                          L$152:
0FAE    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0FB1    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
0FB4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0FB7    3B 44 28                  CMP         AX,word ptr 0x28[SI] 
0FBA    76 03                     JBE         L$153 
0FBC    E9 73 02                  JMP         L$171 
0FBF                          L$153:
0FBF    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0FC2    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
0FC5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0FC8    29 44 28                  SUB         word ptr 0x28[SI],AX 
0FCB                          L$154:
0FCB    89 D0                     MOV         AX,DX 
0FCD    86 E0                     XCHG        AL,AH 
0FCF    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0FD2    89 47 30                  MOV         word ptr 0x30[BX],AX 
0FD5    C7 47 32 00 00            MOV         word ptr 0x32[BX],0x0000 
0FDA    C7 47 34 00 00            MOV         word ptr 0x34[BX],0x0000 
0FDF    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
0FE5    74 2E                     JE          L$155 
0FE7    52                        PUSH        DX 
0FE8    8B 47 2A                  MOV         AX,word ptr 0x2a[BX] 
0FEB    8B 5F 2C                  MOV         BX,word ptr 0x2c[BX] 
0FEE    86 E0                     XCHG        AL,AH 
0FF0    86 FB                     XCHG        BL,BH 
0FF2    93                        XCHG        AX,BX 
0FF3    53                        PUSH        BX 
0FF4    50                        PUSH        AX 
0FF5    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0FF8    8B 47 26                  MOV         AX,word ptr 0x26[BX] 
0FFB    8B 5F 28                  MOV         BX,word ptr 0x28[BX] 
0FFE    86 E0                     XCHG        AL,AH 
1000    86 FB                     XCHG        BL,BH 
1002    93                        XCHG        AX,BX 
1003    53                        PUSH        BX 
1004    50                        PUSH        AX 
1005    B8 00 00                  MOV         AX,tcp_DATA1 
1008    50                        PUSH        AX 
1009    B8 6A 05                  MOV         AX,offset L$429 
100C    50                        PUSH        AX 
100D    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
1012    83 C4 0E                  ADD         SP,0x000e 
1015                          L$155:
1015    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
1018    83 C3 22                  ADD         BX,0x0022 
101B    8A 47 0C                  MOV         AL,byte ptr 0xc[BX] 
101E    30 E4                     XOR         AH,AH 
1020    D1 F8                     SAR         AX,0x01 
1022    D1 F8                     SAR         AX,0x01 
1024    30 E4                     XOR         AH,AH 
1026    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1029    8B 55 04                  MOV         DX,word ptr 0x4[DI] 
102C    01 C2                     ADD         DX,AX 
102E    89 56 F4                  MOV         word ptr -0xc[BP],DX 
1031    52                        PUSH        DX 
1032    B8 06 00                  MOV         AX,0x0006 
1035    50                        PUSH        AX 
1036    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1039    53                        PUSH        BX 
103A    89 F0                     MOV         AX,SI 
103C    05 02 00                  ADD         AX,0x0002 
103F    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1042    FF 76 FE                  PUSH        word ptr -0x2[BP] 
1045    50                        PUSH        AX 
1046    16                        PUSH        SS 
1047    B8 00 00                  MOV         AX,offset char unsigned far MyIpAddr[] 
104A    50                        PUSH        AX 
104B    8C D0                     MOV         AX,SS 
104D    8E D8                     MOV         DS,AX 
104F    9A 00 00 00 00            CALL        _ip_p_chksum 
1054    83 C4 10                  ADD         SP,0x0010 
1057    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
105A    89 47 32                  MOV         word ptr 0x32[BX],AX 
105D    31 C0                     XOR         AX,AX 
105F    50                        PUSH        AX 
1060    50                        PUSH        AX 
1061    FF 76 F4                  PUSH        word ptr -0xc[BP] 
1064    FF 76 FE                  PUSH        word ptr -0x2[BP] 
1067    FF 76 F2                  PUSH        word ptr -0xe[BP] 
106A    89 D8                     MOV         AX,BX 
106C    05 0E 00                  ADD         AX,0x000e 
106F    BB 06 00                  MOV         BX,0x0006 
1072    8C DA                     MOV         DX,DS 
1074    9A 00 00 00 00            CALL        void far IpHeader::set( char unsigned, char unsigned const far *, short unsigned, char unsigned, short unsigned ) 
1079    36 A1 00 00               MOV         AX,word ptr SS:char unsigned far MyEthAddr[] 
107D    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
1080    89 47 06                  MOV         word ptr 0x6[BX],AX 
1083    36 A1 02 00               MOV         AX,word ptr SS:char unsigned far MyEthAddr[]+0x2 
1087    89 47 08                  MOV         word ptr 0x8[BX],AX 
108A    36 A1 04 00               MOV         AX,word ptr SS:char unsigned far MyEthAddr[]+0x4 
108E    89 47 0A                  MOV         word ptr 0xa[BX],AX 
1091    B8 00 08                  MOV         AX,0x0800 
1094    86 E0                     XCHG        AL,AH 
1096    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1099    89 47 0C                  MOV         word ptr 0xc[BX],AX 
109C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
109F    89 F3                     MOV         BX,SI 
10A1    81 C3 C8 00               ADD         BX,0x00c8 
10A5    8B 07                     MOV         AX,word ptr [BX] 
10A7    36 3B 06 00 00            CMP         AX,word ptr SS:char unsigned const far Eth::Eth_Broadcast[] 
10AC    75 52                     JNE         L$159 
10AE    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
10B1    36 3B 06 02 00            CMP         AX,word ptr SS:char unsigned const far Eth::Eth_Broadcast[]+0x2 
10B6    75 48                     JNE         L$159 
10B8    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
10BB    36 3B 06 04 00            CMP         AX,word ptr SS:char unsigned const far Eth::Eth_Broadcast[]+0x4 
10C0    75 3E                     JNE         L$159 
10C2    89 FB                     MOV         BX,DI 
10C4    83 C3 16                  ADD         BX,0x0016 
10C7    89 F8                     MOV         AX,DI 
10C9    05 24 00                  ADD         AX,0x0024 
10CC    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
10CF    89 CA                     MOV         DX,CX 
10D1    9A 00 00 00 00            CALL        char signed far IpHeader::setDestEth( char unsigned far * ) 
10D6    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
10D9    88 45 11                  MOV         byte ptr 0x11[DI],AL 
10DC                          L$156:
10DC    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
10DF    80 7D 11 00               CMP         byte ptr 0x11[DI],0x00 
10E3    75 0F                     JNE         L$158 
10E5    8B 5D 06                  MOV         BX,word ptr 0x6[DI] 
10E8    89 F8                     MOV         AX,DI 
10EA    05 16 00                  ADD         AX,0x0016 
10ED                          L$157:
10ED    8C DA                     MOV         DX,DS 
10EF    9A 00 00 00 00            CALL        void far Packet_send_pkt( void far *, short unsigned ) 
10F4                          L$158:
10F4    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
10F7    8A 45 11                  MOV         AL,byte ptr 0x11[DI] 
10FA    89 EC                     MOV         SP,BP 
10FC    5D                        POP         BP 
10FD    5F                        POP         DI 
10FE    5E                        POP         SI 
10FF    C3                        RET         
1100                          L$159:
1100    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
1103    89 FB                     MOV         BX,DI 
1105    83 C3 16                  ADD         BX,0x0016 
1108    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
110B    81 C6 C8 00               ADD         SI,0x00c8 
110F    8B 04                     MOV         AX,word ptr [SI] 
1111    26 89 07                  MOV         word ptr ES:[BX],AX 
1114    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
1117    26 89 47 02               MOV         word ptr ES:0x2[BX],AX 
111B    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
111E    26 89 47 04               MOV         word ptr ES:0x4[BX],AX 
1122    EB B8                     JMP         L$156 
1124                          L$160:
1124    8E DA                     MOV         DS,DX 
1126    FF 74 28                  PUSH        word ptr 0x28[SI] 
1129    8E D9                     MOV         DS,CX 
112B    FF 75 04                  PUSH        word ptr 0x4[DI] 
112E    51                        PUSH        CX 
112F    53                        PUSH        BX 
1130    8E DA                     MOV         DS,DX 
1132    8A 5C 20                  MOV         BL,byte ptr 0x20[SI] 
1135    30 FF                     XOR         BH,BH 
1137    D1 E3                     SHL         BX,0x01 
1139    D1 E3                     SHL         BX,0x01 
113B    36 FF B7 02 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[]+0x2[BX] 
1140    36 FF B7 00 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[][BX] 
1145    52                        PUSH        DX 
1146    50                        PUSH        AX 
1147    B8 00 00                  MOV         AX,tcp_DATA1 
114A    50                        PUSH        AX 
114B    B8 B4 04                  MOV         AX,offset L$425 
114E    50                        PUSH        AX 
114F    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
1154    83 C4 14                  ADD         SP,0x0014 
1157    E9 97 FC                  JMP         L$139 
115A                          L$161:
115A    89 F8                     MOV         AX,DI 
115C    05 24 00                  ADD         AX,0x0024 
115F    89 CB                     MOV         BX,CX 
1161    8C D9                     MOV         CX,DS 
1163    8C DA                     MOV         DX,DS 
1165    9A 00 00 00 00            CALL        char signed far IpHeader::setDestEth( char unsigned far * ) 
116A    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
116D    88 45 11                  MOV         byte ptr 0x11[DI],AL 
1170    84 C0                     TEST        AL,AL 
1172    75 80                     JNE         L$158 
1174    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
117A    74 10                     JE          L$162 
117C    B8 00 00                  MOV         AX,tcp_DATA1 
117F    50                        PUSH        AX 
1180    B8 F2 04                  MOV         AX,offset L$426 
1183    50                        PUSH        AX 
1184    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
1189    83 C4 04                  ADD         SP,0x0004 
118C                          L$162:
118C    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
118F    89 F3                     MOV         BX,SI 
1191    81 C3 C8 00               ADD         BX,0x00c8 
1195    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1198    89 FE                     MOV         SI,DI 
119A    83 C6 16                  ADD         SI,0x0016 
119D    8B 04                     MOV         AX,word ptr [SI] 
119F    26 89 07                  MOV         word ptr ES:[BX],AX 
11A2    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
11A5    26 89 47 02               MOV         word ptr ES:0x2[BX],AX 
11A9    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
11AC    26 89 47 04               MOV         word ptr ES:0x4[BX],AX 
11B0    8B 5D 06                  MOV         BX,word ptr 0x6[DI] 
11B3    89 F0                     MOV         AX,SI 
11B5    E9 35 FF                  JMP         L$157 
11B8                          L$163:
11B8    C6 47 0D 12               MOV         byte ptr 0xd[BX],0x12 
11BC    E9 2F FD                  JMP         L$146 
11BF                          L$164:
11BF    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
11C2    F6 45 14 80               TEST        byte ptr 0x14[DI],0x80 
11C6    74 03                     JE          L$166 
11C8                          L$165:
11C8    E9 6A FD                  JMP         L$148 
11CB                          L$166:
11CB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
11CE    83 7C 2E 01               CMP         word ptr 0x2e[SI],0x0001 
11D2    75 F4                     JNE         L$165 
11D4    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
11DA    74 10                     JE          L$167 
11DC    B8 00 00                  MOV         AX,tcp_DATA1 
11DF    50                        PUSH        AX 
11E0    B8 06 05                  MOV         AX,offset L$427 
11E3    50                        PUSH        AX 
11E4    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
11E9    83 C4 04                  ADD         SP,0x0004 
11EC                          L$167:
11EC    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
11EF    83 C3 22                  ADD         BX,0x0022 
11F2    80 4F 0D 01               OR          byte ptr 0xd[BX],0x01 
11F6    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
11F9    83 44 08 01               ADD         word ptr 0x8[SI],0x0001 
11FD    83 54 0A 00               ADC         word ptr 0xa[SI],0x0000 
1201    80 7C 20 0D               CMP         byte ptr 0x20[SI],0x0d 
1205    75 07                     JNE         L$168 
1207    C6 44 20 07               MOV         byte ptr 0x20[SI],0x07 
120B    E9 27 FD                  JMP         L$148 
120E                          L$168:
120E    C6 44 20 08               MOV         byte ptr 0x20[SI],0x08 
1212    E9 20 FD                  JMP         L$148 
1215                          L$169:
1215    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
1218    26 83 7D 04 00            CMP         word ptr ES:0x4[DI],0x0000 
121D    74 A9                     JE          L$165 
121F    80 4F 0D 08               OR          byte ptr 0xd[BX],0x08 
1223    E9 0F FD                  JMP         L$148 
1226                          L$170:
1226    36 8B 16 00 00            MOV         DX,word ptr SS:short unsigned far TcpSocketMgr::MSS_to_advertise 
122B    D1 E2                     SHL         DX,0x01 
122D    D1 E2                     SHL         DX,0x01 
122F    E9 66 FD                  JMP         L$151 
1232                          L$171:
1232    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
1236    A8 20                     TEST        AL,0x20 
1238    74 49                     JE          L$173 
123A                          L$172:
123A    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
1240    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1243    FF 74 28                  PUSH        word ptr 0x28[SI] 
1246    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1249    FF 75 04                  PUSH        word ptr 0x4[DI] 
124C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
124F    FF 34                     PUSH        word ptr [SI] 
1251    FF 74 06                  PUSH        word ptr 0x6[SI] 
1254    8A 44 05                  MOV         AL,byte ptr 0x5[SI] 
1257    30 E4                     XOR         AH,AH 
1259    50                        PUSH        AX 
125A    8A 44 04                  MOV         AL,byte ptr 0x4[SI] 
125D    50                        PUSH        AX 
125E    8A 44 03                  MOV         AL,byte ptr 0x3[SI] 
1261    50                        PUSH        AX 
1262    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
1265    50                        PUSH        AX 
1266    1E                        PUSH        DS 
1267    56                        PUSH        SI 
1268    B8 00 00                  MOV         AX,tcp_DATA1 
126B    50                        PUSH        AX 
126C    B8 27 05                  MOV         AX,offset L$428 
126F    50                        PUSH        AX 
1270    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
1275    83 C4 18                  ADD         SP,0x0018 
1278    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
127B    C7 44 28 00 00            MOV         word ptr 0x28[SI],0x0000 
1280    E9 48 FD                  JMP         L$154 
1283                          L$173:
1283    A8 01                     TEST        AL,0x01 
1285    75 B3                     JNE         L$172 
1287    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
128A    C7 44 28 00 00            MOV         word ptr 0x28[SI],0x0000 
128F    E9 39 FD                  JMP         L$154 

Routine Size: 1214 bytes,    Routine Base: tcp_TEXT + 0DD4

1292                          void near TcpSocket::sendResetPacket( IpHeader far *, TcpHeader far *, short unsigned ):
1292    56                        PUSH        SI 
1293    57                        PUSH        DI 
1294    55                        PUSH        BP 
1295    89 E5                     MOV         BP,SP 
1297    83 EC 3A                  SUB         SP,0x003a 
129A    50                        PUSH        AX 
129B    52                        PUSH        DX 
129C    89 DE                     MOV         SI,BX 
129E    89 4E FE                  MOV         word ptr -0x2[BP],CX 
12A1    8E D9                     MOV         DS,CX 
12A3    8A 44 0D                  MOV         AL,byte ptr 0xd[SI] 
12A6    24 3F                     AND         AL,0x3f 
12A8    A8 04                     TEST        AL,0x04 
12AA    74 03                     JE          L$174 
12AC    E9 F2 00                  JMP         L$178 
12AF                          L$174:
12AF    A8 10                     TEST        AL,0x10 
12B1    74 03                     JE          L$175 
12B3    E9 F3 00                  JMP         L$179 
12B6                          L$175:
12B6    31 FF                     XOR         DI,DI 
12B8    89 7E FC                  MOV         word ptr -0x4[BP],DI 
12BB                          L$176:
12BB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
12BE    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
12C1    8B 5C 06                  MOV         BX,word ptr 0x6[SI] 
12C4    86 E0                     XCHG        AL,AH 
12C6    86 FB                     XCHG        BL,BH 
12C8    93                        XCHG        AX,BX 
12C9    31 C9                     XOR         CX,CX 
12CB    8B 56 08                  MOV         DX,word ptr 0x8[BP] 
12CE    01 C2                     ADD         DX,AX 
12D0    11 D9                     ADC         CX,BX 
12D2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
12D5    8A 44 0D                  MOV         AL,byte ptr 0xd[SI] 
12D8    24 3F                     AND         AL,0x3f 
12DA    A8 02                     TEST        AL,0x02 
12DC    74 06                     JE          L$177 
12DE    83 C2 01                  ADD         DX,0x0001 
12E1    83 D1 00                  ADC         CX,0x0000 
12E4                          L$177:
12E4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
12E7    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
12EA    89 46 E8                  MOV         word ptr -0x18[BP],AX 
12ED    8B 04                     MOV         AX,word ptr [SI] 
12EF    89 46 EA                  MOV         word ptr -0x16[BP],AX 
12F2    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Tcp::Packets_Sent,0x0001 
12F8    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Tcp::Packets_Sent+0x2,0x0000 
12FE    89 F8                     MOV         AX,DI 
1300    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
1303    86 E0                     XCHG        AL,AH 
1305    86 FB                     XCHG        BL,BH 
1307    93                        XCHG        AX,BX 
1308    89 46 EC                  MOV         word ptr -0x14[BP],AX 
130B    89 5E EE                  MOV         word ptr -0x12[BP],BX 
130E    C7 46 F4 50 14            MOV         word ptr -0xc[BP],0x1450 
1313    89 D0                     MOV         AX,DX 
1315    89 CB                     MOV         BX,CX 
1317    86 E0                     XCHG        AL,AH 
1319    86 FB                     XCHG        BL,BH 
131B    93                        XCHG        AX,BX 
131C    89 46 F0                  MOV         word ptr -0x10[BP],AX 
131F    89 5E F2                  MOV         word ptr -0xe[BP],BX 
1322    31 C0                     XOR         AX,AX 
1324    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1327    89 46 F8                  MOV         word ptr -0x8[BP],AX 
132A    89 46 FA                  MOV         word ptr -0x6[BP],AX 
132D    B8 14 00                  MOV         AX,0x0014 
1330    50                        PUSH        AX 
1331    B8 06 00                  MOV         AX,0x0006 
1334    50                        PUSH        AX 
1335    8D 56 E8                  LEA         DX,-0x18[BP] 
1338    16                        PUSH        SS 
1339    52                        PUSH        DX 
133A    8B 76 C4                  MOV         SI,word ptr -0x3c[BP] 
133D    83 C6 0C                  ADD         SI,0x000c 
1340    FF 76 C2                  PUSH        word ptr -0x3e[BP] 
1343    56                        PUSH        SI 
1344    16                        PUSH        SS 
1345    B8 00 00                  MOV         AX,offset char unsigned far MyIpAddr[] 
1348    50                        PUSH        AX 
1349    8C D0                     MOV         AX,SS 
134B    8E D8                     MOV         DS,AX 
134D    9A 00 00 00 00            CALL        _ip_p_chksum 
1352    83 C4 10                  ADD         SP,0x0010 
1355    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1358    31 C0                     XOR         AX,AX 
135A    50                        PUSH        AX 
135B    50                        PUSH        AX 
135C    B8 14 00                  MOV         AX,0x0014 
135F    50                        PUSH        AX 
1360    FF 76 C2                  PUSH        word ptr -0x3e[BP] 
1363    56                        PUSH        SI 
1364    BB 06 00                  MOV         BX,0x0006 
1367    8C D2                     MOV         DX,SS 
1369    8D 46 D4                  LEA         AX,-0x2c[BP] 
136C    9A 00 00 00 00            CALL        void far IpHeader::set( char unsigned, char unsigned const far *, short unsigned, char unsigned, short unsigned ) 
1371    36 A1 00 00               MOV         AX,word ptr SS:char unsigned far MyEthAddr[] 
1375    89 46 CC                  MOV         word ptr -0x34[BP],AX 
1378    36 A1 02 00               MOV         AX,word ptr SS:char unsigned far MyEthAddr[]+0x2 
137C    89 46 CE                  MOV         word ptr -0x32[BP],AX 
137F    36 A1 04 00               MOV         AX,word ptr SS:char unsigned far MyEthAddr[]+0x4 
1383    89 46 D0                  MOV         word ptr -0x30[BP],AX 
1386    B8 00 08                  MOV         AX,0x0800 
1389    86 E0                     XCHG        AL,AH 
138B    89 46 D2                  MOV         word ptr -0x2e[BP],AX 
138E    8C D1                     MOV         CX,SS 
1390    8D 5E C6                  LEA         BX,-0x3a[BP] 
1393    8C D2                     MOV         DX,SS 
1395    8D 46 D4                  LEA         AX,-0x2c[BP] 
1398    9A 00 00 00 00            CALL        char signed far IpHeader::setDestEth( char unsigned far * ) 
139D    84 C0                     TEST        AL,AL 
139F    74 1B                     JE          L$180 
13A1                          L$178:
13A1    89 EC                     MOV         SP,BP 
13A3    5D                        POP         BP 
13A4    5F                        POP         DI 
13A5    5E                        POP         SI 
13A6    C2 02 00                  RET         0x0002 
13A9                          L$179:
13A9    8B 44 08                  MOV         AX,word ptr 0x8[SI] 
13AC    8B 5C 0A                  MOV         BX,word ptr 0xa[SI] 
13AF    86 E0                     XCHG        AL,AH 
13B1    86 FB                     XCHG        BL,BH 
13B3    93                        XCHG        AX,BX 
13B4    89 C7                     MOV         DI,AX 
13B6    89 5E FC                  MOV         word ptr -0x4[BP],BX 
13B9    E9 FF FE                  JMP         L$176 
13BC                          L$180:
13BC    BB 36 00                  MOV         BX,0x0036 
13BF    8C D2                     MOV         DX,SS 
13C1    8D 46 C6                  LEA         AX,-0x3a[BP] 
13C4    9A 00 00 00 00            CALL        void far Packet_send_pkt( void far *, short unsigned ) 
13C9    89 EC                     MOV         SP,BP 
13CB    5D                        POP         BP 
13CC    5F                        POP         DI 
13CD    5E                        POP         SI 
13CE    C2 02 00                  RET         0x0002 
13D1    FC                        CLD         

Routine Size: 320 bytes,    Routine Base: tcp_TEXT + 1292

13D2                          void near TcpSocket::sendPureAck( bool ):
13D2    51                        PUSH        CX 
13D3    56                        PUSH        SI 
13D4    57                        PUSH        DI 
13D5    55                        PUSH        BP 
13D6    89 E5                     MOV         BP,SP 
13D8    83 EC 4C                  SUB         SP,0x004c 
13DB    89 C6                     MOV         SI,AX 
13DD    89 D7                     MOV         DI,DX 
13DF    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
13E3    A8 20                     TEST        AL,0x20 
13E5    75 04                     JNE         L$181 
13E7    A8 01                     TEST        AL,0x01 
13E9    74 3D                     JE          L$183 
13EB                          L$181:
13EB    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
13F1    84 DB                     TEST        BL,BL 
13F3    74 4E                     JE          L$185 
13F5    BA 8F 05                  MOV         DX,offset L$430 
13F8                          L$182:
13F8    B8 00 00                  MOV         AX,tcp_DATA1 
13FB    50                        PUSH        AX 
13FC    52                        PUSH        DX 
13FD    8E DF                     MOV         DS,DI 
13FF    FF 34                     PUSH        word ptr [SI] 
1401    FF 74 06                  PUSH        word ptr 0x6[SI] 
1404    8A 44 05                  MOV         AL,byte ptr 0x5[SI] 
1407    30 E4                     XOR         AH,AH 
1409    50                        PUSH        AX 
140A    8A 44 04                  MOV         AL,byte ptr 0x4[SI] 
140D    50                        PUSH        AX 
140E    8A 44 03                  MOV         AL,byte ptr 0x3[SI] 
1411    50                        PUSH        AX 
1412    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
1415    50                        PUSH        AX 
1416    57                        PUSH        DI 
1417    56                        PUSH        SI 
1418    B8 00 00                  MOV         AX,tcp_DATA1 
141B    50                        PUSH        AX 
141C    B8 9F 05                  MOV         AX,offset L$432 
141F    50                        PUSH        AX 
1420    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
1425    83 C4 18                  ADD         SP,0x0018 
1428                          L$183:
1428    8E DF                     MOV         DS,DI 
142A    80 7C 20 05               CMP         byte ptr 0x20[SI],0x05 
142E    74 32                     JE          L$187 
1430    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
1434    A8 20                     TEST        AL,0x20 
1436    75 10                     JNE         L$186 
1438    A8 01                     TEST        AL,0x01 
143A    75 0C                     JNE         L$186 
143C                          L$184:
143C    89 EC                     MOV         SP,BP 
143E    5D                        POP         BP 
143F    5F                        POP         DI 
1440    5E                        POP         SI 
1441    59                        POP         CX 
1442    C3                        RET         
1443                          L$185:
1443    BA 95 05                  MOV         DX,offset L$431 
1446    EB B0                     JMP         L$182 
1448                          L$186:
1448    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
144E    57                        PUSH        DI 
144F    56                        PUSH        SI 
1450    B8 00 00                  MOV         AX,tcp_DATA1 
1453    50                        PUSH        AX 
1454    B8 CC 05                  MOV         AX,offset L$433 
1457    50                        PUSH        AX 
1458    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
145D    83 C4 08                  ADD         SP,0x0008 
1460    EB DA                     JMP         L$184 
1462                          L$187:
1462    31 C0                     XOR         AX,AX 
1464    89 46 BC                  MOV         word ptr -0x44[BP],AX 
1467    89 46 BE                  MOV         word ptr -0x42[BP],AX 
146A    88 46 C4                  MOV         byte ptr -0x3c[BP],AL 
146D    88 46 C5                  MOV         byte ptr -0x3b[BP],AL 
1470    88 46 C6                  MOV         byte ptr -0x3a[BP],AL 
1473    C7 46 C8 80 00            MOV         word ptr -0x38[BP],0x0080 
1478    84 DB                     TEST        BL,BL 
147A    74 10                     JE          L$188 
147C    C7 46 C8 C0 00            MOV         word ptr -0x38[BP],0x00c0 
1481    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Tcp::SentZeroWindowProbe,0x0001 
1487    36 11 06 02 00            ADC         word ptr SS:long unsigned far Tcp::SentZeroWindowProbe+0x2,AX 
148C                          L$188:
148C    C7 46 B8 00 00            MOV         word ptr -0x48[BP],0x0000 
1491    8C D1                     MOV         CX,SS 
1493    8D 5E B4                  LEA         BX,-0x4c[BP] 
1496    89 F0                     MOV         AX,SI 
1498    89 FA                     MOV         DX,DI 
149A    E8 00 00                  CALL        char signed near TcpSocket::sendPacket( TcpBuffer far * ) 
149D    89 EC                     MOV         SP,BP 
149F    5D                        POP         BP 
14A0    5F                        POP         DI 
14A1    5E                        POP         SI 
14A2    59                        POP         CX 
14A3    C3                        RET         

Routine Size: 210 bytes,    Routine Base: tcp_TEXT + 13D2

14A4                          void far TcpSocket::sendWindowUpdateAck():
14A4    53                        PUSH        BX 
14A5    56                        PUSH        SI 
14A6    89 C6                     MOV         SI,AX 
14A8    8E DA                     MOV         DS,DX 
14AA    80 7C 20 05               CMP         byte ptr 0x20[SI],0x05 
14AE    74 03                     JE          L$189 
14B0    5E                        POP         SI 
14B1    5B                        POP         BX 
14B2    CB                        RETF        
14B3                          L$189:
14B3    31 DB                     XOR         BX,BX 
14B5    E8 00 00                  CALL        void near TcpSocket::sendPureAck( bool ) 
14B8    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Tcp::OurWindowReopened,0x0001 
14BE    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Tcp::OurWindowReopened+0x2,0x0000 
14C4    5E                        POP         SI 
14C5    5B                        POP         BX 
14C6    CB                        RETF        
14C7    FC                        CLD         

Routine Size: 36 bytes,    Routine Base: tcp_TEXT + 14A4

14C8                          void far Tcp::process( char unsigned far *, IpHeader far * ):
14C8    56                        PUSH        SI 
14C9    57                        PUSH        DI 
14CA    55                        PUSH        BP 
14CB    89 E5                     MOV         BP,SP 
14CD    83 EC 0E                  SUB         SP,0x000e 
14D0    50                        PUSH        AX 
14D1    52                        PUSH        DX 
14D2    53                        PUSH        BX 
14D3    51                        PUSH        CX 
14D4    8E D9                     MOV         DS,CX 
14D6    8A 07                     MOV         AL,byte ptr [BX] 
14D8    24 0F                     AND         AL,0x0f 
14DA    30 E4                     XOR         AH,AH 
14DC    D1 E0                     SHL         AX,0x01 
14DE    D1 E0                     SHL         AX,0x01 
14E0    01 C3                     ADD         BX,AX 
14E2    89 5E F4                  MOV         word ptr -0xc[BP],BX 
14E5    89 4E F6                  MOV         word ptr -0xa[BP],CX 
14E8    8B 07                     MOV         AX,word ptr [BX] 
14EA    86 E0                     XCHG        AL,AH 
14EC    89 46 FE                  MOV         word ptr -0x2[BP],AX 
14EF    8E D9                     MOV         DS,CX 
14F1    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
14F4    86 E0                     XCHG        AL,AH 
14F6    89 46 F2                  MOV         word ptr -0xe[BP],AX 
14F9    8E D9                     MOV         DS,CX 
14FB    8A 47 0C                  MOV         AL,byte ptr 0xc[BX] 
14FE    30 E4                     XOR         AH,AH 
1500    89 C2                     MOV         DX,AX 
1502    D1 FA                     SAR         DX,0x01 
1504    D1 FA                     SAR         DX,0x01 
1506    30 F6                     XOR         DH,DH 
1508    8B 76 EC                  MOV         SI,word ptr -0x14[BP] 
150B    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
150E    86 E0                     XCHG        AL,AH 
1510    89 C1                     MOV         CX,AX 
1512    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
1515    8A 04                     MOV         AL,byte ptr [SI] 
1517    24 0F                     AND         AL,0x0f 
1519    30 E4                     XOR         AH,AH 
151B    D1 E0                     SHL         AX,0x01 
151D    D1 E0                     SHL         AX,0x01 
151F    29 C1                     SUB         CX,AX 
1521    29 D1                     SUB         CX,DX 
1523    89 4E F8                  MOV         word ptr -0x8[BP],CX 
1526    01 CA                     ADD         DX,CX 
1528    52                        PUSH        DX 
1529    B8 06 00                  MOV         AX,0x0006 
152C    50                        PUSH        AX 
152D    1E                        PUSH        DS 
152E    53                        PUSH        BX 
152F    16                        PUSH        SS 
1530    B8 00 00                  MOV         AX,offset char unsigned far MyIpAddr[] 
1533    50                        PUSH        AX 
1534    89 F0                     MOV         AX,SI 
1536    05 0C 00                  ADD         AX,0x000c 
1539    1E                        PUSH        DS 
153A    50                        PUSH        AX 
153B    8C D0                     MOV         AX,SS 
153D    8E D8                     MOV         DS,AX 
153F    9A 00 00 00 00            CALL        _ip_p_chksum 
1544    83 C4 10                  ADD         SP,0x0010 
1547    85 C0                     TEST        AX,AX 
1549    74 62                     JE          L$194 
154B    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
154F    A8 20                     TEST        AL,0x20 
1551    74 54                     JE          L$193 
1553                          L$190:
1553    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
1559    FF 76 F8                  PUSH        word ptr -0x8[BP] 
155C    FF 76 F2                  PUSH        word ptr -0xe[BP] 
155F    FF 76 FE                  PUSH        word ptr -0x2[BP] 
1562    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
1565    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
1568    8A 47 0F                  MOV         AL,byte ptr 0xf[BX] 
156B    30 E4                     XOR         AH,AH 
156D    50                        PUSH        AX 
156E    8A 47 0E                  MOV         AL,byte ptr 0xe[BX] 
1571    50                        PUSH        AX 
1572    8A 47 0D                  MOV         AL,byte ptr 0xd[BX] 
1575    50                        PUSH        AX 
1576    8A 47 0C                  MOV         AL,byte ptr 0xc[BX] 
1579    50                        PUSH        AX 
157A    B8 00 00                  MOV         AX,tcp_DATA1 
157D    50                        PUSH        AX 
157E    B8 09 06                  MOV         AX,offset L$434 
1581    50                        PUSH        AX 
1582    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
1587    83 C4 12                  ADD         SP,0x0012 
158A                          L$191:
158A    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Tcp::ChecksumErrors,0x0001 
1590    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Tcp::ChecksumErrors+0x2,0x0000 
1596                          L$192:
1596    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1599    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
159C    9A 00 00 00 00            CALL        void far Buffer_free( char unsigned const far * ) 
15A1    89 EC                     MOV         SP,BP 
15A3    5D                        POP         BP 
15A4    5F                        POP         DI 
15A5    5E                        POP         SI 
15A6    CB                        RETF        
15A7                          L$193:
15A7    A8 01                     TEST        AL,0x01 
15A9    75 A8                     JNE         L$190 
15AB    EB DD                     JMP         L$191 
15AD                          L$194:
15AD    89 46 FA                  MOV         word ptr -0x6[BP],AX 
15B0    89 46 FC                  MOV         word ptr -0x4[BP],AX 
15B3    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Tcp::Packets_Received,0x0001 
15B9    36 11 06 02 00            ADC         word ptr SS:long unsigned far Tcp::Packets_Received+0x2,AX 
15BE    8E 46 EA                  MOV         ES,word ptr -0x16[BP] 
15C1    36 8A 26 00 00            MOV         AH,byte ptr SS:char unsigned far TcpSocketMgr::activeSockets 
15C6                          L$195:
15C6    38 E0                     CMP         AL,AH 
15C8    73 4F                     JAE         L$198 
15CA    88 C3                     MOV         BL,AL 
15CC    30 FF                     XOR         BH,BH 
15CE    89 DE                     MOV         SI,BX 
15D0    D1 E6                     SHL         SI,0x01 
15D2    D1 E6                     SHL         SI,0x01 
15D4    36 C5 9C 00 00            LDS         BX,dword ptr SS:TcpSocket far * far TcpSocketMgr::socketTable[][SI] 
15D9    80 7F 20 01               CMP         byte ptr 0x20[BX],0x01 
15DD    75 04                     JNE         L$197 
15DF                          L$196:
15DF    FE C0                     INC         AL 
15E1    EB E3                     JMP         L$195 
15E3                          L$197:
15E3    80 7F 20 0B               CMP         byte ptr 0x20[BX],0x0b 
15E7    74 F6                     JE          L$196 
15E9    8B 76 EC                  MOV         SI,word ptr -0x14[BP] 
15EC    83 C6 0C                  ADD         SI,0x000c 
15EF    89 DF                     MOV         DI,BX 
15F1    83 C7 02                  ADD         DI,0x0002 
15F4    26 8B 0C                  MOV         CX,word ptr ES:[SI] 
15F7    26 8B 54 02               MOV         DX,word ptr ES:0x2[SI] 
15FB    3B 55 02                  CMP         DX,word ptr 0x2[DI] 
15FE    75 DF                     JNE         L$196 
1600    3B 0D                     CMP         CX,word ptr [DI] 
1602    75 DB                     JNE         L$196 
1604    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1607    3B 57 06                  CMP         DX,word ptr 0x6[BX] 
160A    75 D3                     JNE         L$196 
160C    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
160F    3B 17                     CMP         DX,word ptr [BX] 
1611    75 CC                     JNE         L$196 
1613    89 5E FA                  MOV         word ptr -0x6[BP],BX 
1616    8C 5E FC                  MOV         word ptr -0x4[BP],DS 
1619                          L$198:
1619    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
161D    75 36                     JNE         L$200 
161F    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
1623    75 30                     JNE         L$200 
1625    FF 76 F8                  PUSH        word ptr -0x8[BP] 
1628    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
162B    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
162E    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1631    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
1634    E8 00 00                  CALL        void near TcpSocket::sendResetPacket( IpHeader far *, TcpHeader far *, short unsigned ) 
1637    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
163D    75 03                     JNE         L$199 
163F    E9 54 FF                  JMP         L$192 
1642                          L$199:
1642    B8 00 00                  MOV         AX,tcp_DATA1 
1645    50                        PUSH        AX 
1646    B8 41 06                  MOV         AX,offset L$435 
1649    50                        PUSH        AX 
164A    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
164F    83 C4 04                  ADD         SP,0x0004 
1652    E9 41 FF                  JMP         L$192 
1655                          L$200:
1655    FF 76 FC                  PUSH        word ptr -0x4[BP] 
1658    FF 76 FA                  PUSH        word ptr -0x6[BP] 
165B    FF 76 F6                  PUSH        word ptr -0xa[BP] 
165E    FF 76 F4                  PUSH        word ptr -0xc[BP] 
1661    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
1664    8B 4E EA                  MOV         CX,word ptr -0x16[BP] 
1667    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
166A    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
166D    E8 00 00                  CALL        void near Tcp::process2( char unsigned far *, IpHeader far *, TcpHeader far *, TcpSocket far * ) 
1670    89 EC                     MOV         SP,BP 
1672    5D                        POP         BP 
1673    5F                        POP         DI 
1674    5E                        POP         SI 
1675    CB                        RETF        
1676                          L$201:
1676    87 1A                                           DW	offset L$255
1678    0E 1B                                           DW	offset L$261
167A    95 17                                           DW	offset L$208
167C    56 1B                                           DW	offset L$266
167E    5D 1B                                           DW	offset L$267
1680    90 1B                                           DW	offset L$270
1682    A8 1B                                           DW	offset L$273
1684    95 17                                           DW	offset L$208
1686    26 1B                                           DW	offset L$264
1688    95 17                                           DW	offset L$208
168A    95 17                                           DW	offset L$208

Routine Size: 452 bytes,    Routine Base: tcp_TEXT + 14C8

168C                          void near Tcp::process2( char unsigned far *, IpHeader far *, TcpHeader far *, TcpSocket far * ):
168C    56                        PUSH        SI 
168D    57                        PUSH        DI 
168E    55                        PUSH        BP 
168F    89 E5                     MOV         BP,SP 
1691    83 EC 1E                  SUB         SP,0x001e 
1694    50                        PUSH        AX 
1695    52                        PUSH        DX 
1696    53                        PUSH        BX 
1697    51                        PUSH        CX 
1698    8B 7E 08                  MOV         DI,word ptr 0x8[BP] 
169B    8B 76 0C                  MOV         SI,word ptr 0xc[BP] 
169E    36 A1 00 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
16A2    36 8B 16 02 00            MOV         DX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
16A7    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
16AA    89 44 14                  MOV         word ptr 0x14[SI],AX 
16AD    89 54 16                  MOV         word ptr 0x16[SI],DX 
16B0    C6 46 F2 01               MOV         byte ptr -0xe[BP],0x01 
16B4    C6 46 F6 00               MOV         byte ptr -0xa[BP],0x00 
16B8    8E 5E 0A                  MOV         DS,word ptr 0xa[BP] 
16BB    8A 45 0C                  MOV         AL,byte ptr 0xc[DI] 
16BE    30 E4                     XOR         AH,AH 
16C0    89 C2                     MOV         DX,AX 
16C2    D1 FA                     SAR         DX,0x01 
16C4    D1 FA                     SAR         DX,0x01 
16C6    30 F6                     XOR         DH,DH 
16C8    8E D9                     MOV         DS,CX 
16CA    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
16CD    86 E0                     XCHG        AL,AH 
16CF    89 C1                     MOV         CX,AX 
16D1    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
16D4    8A 07                     MOV         AL,byte ptr [BX] 
16D6    24 0F                     AND         AL,0x0f 
16D8    30 E4                     XOR         AH,AH 
16DA    D1 E0                     SHL         AX,0x01 
16DC    D1 E0                     SHL         AX,0x01 
16DE    29 C1                     SUB         CX,AX 
16E0    29 D1                     SUB         CX,DX 
16E2    89 4E EE                  MOV         word ptr -0x12[BP],CX 
16E5    8E 5E 0A                  MOV         DS,word ptr 0xa[BP] 
16E8    8A 45 0D                  MOV         AL,byte ptr 0xd[DI] 
16EB    24 10                     AND         AL,0x10 
16ED    88 46 F8                  MOV         byte ptr -0x8[BP],AL 
16F0    8A 45 0D                  MOV         AL,byte ptr 0xd[DI] 
16F3    24 04                     AND         AL,0x04 
16F5    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
16F8    8A 45 0D                  MOV         AL,byte ptr 0xd[DI] 
16FB    24 02                     AND         AL,0x02 
16FD    88 46 F0                  MOV         byte ptr -0x10[BP],AL 
1700    8A 45 0D                  MOV         AL,byte ptr 0xd[DI] 
1703    24 01                     AND         AL,0x01 
1705    88 46 FA                  MOV         byte ptr -0x6[BP],AL 
1708    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
170B    8B 5D 06                  MOV         BX,word ptr 0x6[DI] 
170E    86 E0                     XCHG        AL,AH 
1710    86 FB                     XCHG        BL,BH 
1712    93                        XCHG        AX,BX 
1713    89 46 EA                  MOV         word ptr -0x16[BP],AX 
1716    89 5E EC                  MOV         word ptr -0x14[BP],BX 
1719    8E 5E 0A                  MOV         DS,word ptr 0xa[BP] 
171C    8B 45 08                  MOV         AX,word ptr 0x8[DI] 
171F    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
1722    86 E0                     XCHG        AL,AH 
1724    86 FB                     XCHG        BL,BH 
1726    93                        XCHG        AX,BX 
1727    89 C1                     MOV         CX,AX 
1729    89 DA                     MOV         DX,BX 
172B    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
172F    80 7E F8 00               CMP         byte ptr -0x8[BP],0x00 
1733    74 15                     JE          L$205 
1735    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1738    3B 5C 0A                  CMP         BX,word ptr 0xa[SI] 
173B    74 03                     JE          L$203 
173D                          L$202:
173D    E9 80 00                  JMP         L$211 
1740                          L$203:
1740    3B 44 08                  CMP         AX,word ptr 0x8[SI] 
1743    75 F8                     JNE         L$202 
1745    B0 01                     MOV         AL,0x01 
1747                          L$204:
1747    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
174A                          L$205:
174A    8E 5E 0A                  MOV         DS,word ptr 0xa[BP] 
174D    8B 45 0E                  MOV         AX,word ptr 0xe[DI] 
1750    86 E0                     XCHG        AL,AH 
1752    89 46 E8                  MOV         word ptr -0x18[BP],AX 
1755    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
1758    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
175B    80 7C 20 03               CMP         byte ptr 0x20[SI],0x03 
175F    75 63                     JNE         L$212 
1761    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
1765    74 60                     JE          L$213 
1767    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
176D    74 10                     JE          L$206 
176F    B8 00 00                  MOV         AX,tcp_DATA1 
1772    50                        PUSH        AX 
1773    B8 68 06                  MOV         AX,offset L$436 
1776    50                        PUSH        AX 
1777    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
177C    83 C4 04                  ADD         SP,0x0004 
177F                          L$206:
177F    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
1783    74 10                     JE          L$208 
1785                          L$207:
1785    89 F0                     MOV         AX,SI 
1787    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
178A    0E                        PUSH        CS 
178B    E8 00 00                  CALL        void far TcpSocket::destroy() 
178E    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1791    C6 44 23 01               MOV         byte ptr 0x23[SI],0x01 
1795                          L$208:
1795    80 7E F6 00               CMP         byte ptr -0xa[BP],0x00 
1799    74 17                     JE          L$210 
179B                          L$209:
179B    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
179E    C7 44 70 00 00            MOV         word ptr 0x70[SI],0x0000 
17A3    89 F3                     MOV         BX,SI 
17A5    83 C3 6C                  ADD         BX,0x006c 
17A8    8C D9                     MOV         CX,DS 
17AA    89 F0                     MOV         AX,SI 
17AC    8C DA                     MOV         DX,DS 
17AE    0E                        PUSH        CS 
17AF    E8 00 00                  CALL        short far TcpSocket::enqueue( TcpBuffer far * ) 
17B2                          L$210:
17B2    80 7E F2 00               CMP         byte ptr -0xe[BP],0x00 
17B6    75 4C                     JNE         L$215 
17B8    89 EC                     MOV         SP,BP 
17BA    5D                        POP         BP 
17BB    5F                        POP         DI 
17BC    5E                        POP         SI 
17BD    C2 08 00                  RET         0x0008 
17C0                          L$211:
17C0    30 C0                     XOR         AL,AL 
17C2    EB 83                     JMP         L$204 
17C4                          L$212:
17C4    E9 E5 00                  JMP         L$219 
17C7                          L$213:
17C7    80 7E F0 00               CMP         byte ptr -0x10[BP],0x00 
17CB    74 24                     JE          L$214 
17CD    80 7E F8 00               CMP         byte ptr -0x8[BP],0x00 
17D1    74 70                     JE          L$217 
17D3    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
17D7    75 2E                     JNE         L$216 
17D9    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
17DF    74 10                     JE          L$214 
17E1    B8 00 00                  MOV         AX,tcp_DATA1 
17E4    50                        PUSH        AX 
17E5    B8 8C 06                  MOV         AX,offset L$437 
17E8    50                        PUSH        AX 
17E9    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
17EE    83 C4 04                  ADD         SP,0x0004 
17F1                          L$214:
17F1    FF 76 EE                  PUSH        word ptr -0x12[BP] 
17F4    89 FB                     MOV         BX,DI 
17F6    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
17F9    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
17FC    8B 56 DA                  MOV         DX,word ptr -0x26[BP] 
17FF    E8 00 00                  CALL        void near TcpSocket::sendResetPacket( IpHeader far *, TcpHeader far *, short unsigned ) 
1802    EB 91                     JMP         L$208 
1804                          L$215:
1804    E9 ED 02                  JMP         L$259 
1807                          L$216:
1807    89 CB                     MOV         BX,CX 
1809    89 D1                     MOV         CX,DX 
180B    89 F0                     MOV         AX,SI 
180D    8C DA                     MOV         DX,DS 
180F    E8 00 00                  CALL        void near TcpSocket::removeSentPackets( long unsigned ) 
1812    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1815    C6 44 20 05               MOV         byte ptr 0x20[SI],0x05 
1819    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
181C    05 01 00                  ADD         AX,0x0001 
181F    89 44 0C                  MOV         word ptr 0xc[SI],AX 
1822    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1825    15 00 00                  ADC         AX,0x0000 
1828    89 44 0E                  MOV         word ptr 0xe[SI],AX 
182B    89 FB                     MOV         BX,DI 
182D    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
1830    89 F0                     MOV         AX,SI 
1832    8C DA                     MOV         DX,DS 
1834    E8 00 00                  CALL        void near TcpSocket::setMaxEnqueueSize( TcpHeader far * ) 
1837    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
183A    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
183D    89 44 28                  MOV         word ptr 0x28[SI],AX 
1840    E9 58 FF                  JMP         L$209 
1843                          L$217:
1843    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
1849    74 10                     JE          L$218 
184B    B8 00 00                  MOV         AX,tcp_DATA1 
184E    50                        PUSH        AX 
184F    B8 BD 06                  MOV         AX,offset L$438 
1852    50                        PUSH        AX 
1853    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
1858    83 C4 04                  ADD         SP,0x0004 
185B                          L$218:
185B    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
185E    C6 44 20 04               MOV         byte ptr 0x20[SI],0x04 
1862    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
1865    05 01 00                  ADD         AX,0x0001 
1868    89 44 0C                  MOV         word ptr 0xc[SI],AX 
186B    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
186E    15 00 00                  ADC         AX,0x0000 
1871    89 44 0E                  MOV         word ptr 0xe[SI],AX 
1874    89 FB                     MOV         BX,DI 
1876    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
1879    89 F0                     MOV         AX,SI 
187B    8C DA                     MOV         DX,DS 
187D    E8 00 00                  CALL        void near TcpSocket::setMaxEnqueueSize( TcpHeader far * ) 
1880    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1883    83 44 08 FF               ADD         word ptr 0x8[SI],0xffff 
1887    83 54 0A FF               ADC         word ptr 0xa[SI],0xffff 
188B    89 F0                     MOV         AX,SI 
188D    8C DA                     MOV         DX,DS 
188F    E8 00 00                  CALL        void near TcpSocket::clearQueues() 
1892    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1895    C7 44 70 00 00            MOV         word ptr 0x70[SI],0x0000 
189A    89 F3                     MOV         BX,SI 
189C    83 C3 6C                  ADD         BX,0x006c 
189F    8C D9                     MOV         CX,DS 
18A1    89 F0                     MOV         AX,SI 
18A3    8C DA                     MOV         DX,DS 
18A5    0E                        PUSH        CS 
18A6    E8 00 00                  CALL        short far TcpSocket::enqueue( TcpBuffer far * ) 
18A9    E9 E9 FE                  JMP         L$208 
18AC                          L$219:
18AC    30 DB                     XOR         BL,BL 
18AE    80 7E F8 00               CMP         byte ptr -0x8[BP],0x00 
18B2    74 5A                     JE          L$226 
18B4    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
18BA    74 16                     JE          L$220 
18BC    FF 74 12                  PUSH        word ptr 0x12[SI] 
18BF    FF 74 10                  PUSH        word ptr 0x10[SI] 
18C2    B8 00 00                  MOV         AX,tcp_DATA1 
18C5    50                        PUSH        AX 
18C6    B8 F2 06                  MOV         AX,offset L$439 
18C9    50                        PUSH        AX 
18CA    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
18CF    83 C4 08                  ADD         SP,0x0008 
18D2                          L$220:
18D2    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
18D5    8B 44 10                  MOV         AX,word ptr 0x10[SI] 
18D8    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
18DB    8B 44 12                  MOV         AX,word ptr 0x12[SI] 
18DE    3B 44 0A                  CMP         AX,word ptr 0xa[SI] 
18E1    72 0D                     JB          L$223 
18E3    74 03                     JE          L$222 
18E5                          L$221:
18E5    E9 C8 00                  JMP         L$236 
18E8                          L$222:
18E8    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
18EB    3B 44 08                  CMP         AX,word ptr 0x8[SI] 
18EE    73 F5                     JAE         L$221 
18F0                          L$223:
18F0    8B 44 12                  MOV         AX,word ptr 0x12[SI] 
18F3    39 C2                     CMP         DX,AX 
18F5    77 07                     JA          L$224 
18F7    75 15                     JNE         L$226 
18F9    3B 4C 10                  CMP         CX,word ptr 0x10[SI] 
18FC    72 10                     JB          L$226 
18FE                          L$224:
18FE    8B 44 0A                  MOV         AX,word ptr 0xa[SI] 
1901    39 C2                     CMP         DX,AX 
1903    72 07                     JB          L$225 
1905    75 07                     JNE         L$226 
1907    3B 4C 08                  CMP         CX,word ptr 0x8[SI] 
190A    77 02                     JA          L$226 
190C                          L$225:
190C    B3 01                     MOV         BL,0x01 
190E                          L$226:
190E    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1911    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1914    3B 44 0E                  CMP         AX,word ptr 0xe[SI] 
1917    74 03                     JE          L$228 
1919                          L$227:
1919    E9 B9 00                  JMP         L$241 
191C                          L$228:
191C    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
191F    3B 44 0C                  CMP         AX,word ptr 0xc[SI] 
1922    75 F5                     JNE         L$227 
1924    B0 01                     MOV         AL,0x01 
1926                          L$229:
1926    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
1929    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
192C    80 7C 20 04               CMP         byte ptr 0x20[SI],0x04 
1930    75 14                     JNE         L$231 
1932    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1935    3B 44 0E                  CMP         AX,word ptr 0xe[SI] 
1938    75 72                     JNE         L$234 
193A    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
193D    3B 44 0C                  CMP         AX,word ptr 0xc[SI] 
1940    75 6A                     JNE         L$234 
1942                          L$230:
1942    C6 46 F4 01               MOV         byte ptr -0xc[BP],0x01 
1946                          L$231:
1946    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
194A    74 62                     JE          L$235 
194C    80 7E F4 00               CMP         byte ptr -0xc[BP],0x00 
1950    75 03                     JNE         L$232 
1952    E9 40 FE                  JMP         L$208 
1955                          L$232:
1955    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
1959    A8 20                     TEST        AL,0x20 
195B    75 07                     JNE         L$233 
195D    A8 01                     TEST        AL,0x01 
195F    75 03                     JNE         L$233 
1961    E9 21 FE                  JMP         L$207 
1964                          L$233:
1964    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
196A    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
196D    8A 5C 20                  MOV         BL,byte ptr 0x20[SI] 
1970    30 FF                     XOR         BH,BH 
1972    D1 E3                     SHL         BX,0x01 
1974    D1 E3                     SHL         BX,0x01 
1976    36 FF B7 02 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[]+0x2[BX] 
197B    36 FF B7 00 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[][BX] 
1980    FF 34                     PUSH        word ptr [SI] 
1982    FF 74 06                  PUSH        word ptr 0x6[SI] 
1985    8A 44 05                  MOV         AL,byte ptr 0x5[SI] 
1988    30 E4                     XOR         AH,AH 
198A    50                        PUSH        AX 
198B    8A 44 04                  MOV         AL,byte ptr 0x4[SI] 
198E    50                        PUSH        AX 
198F    8A 44 03                  MOV         AL,byte ptr 0x3[SI] 
1992    50                        PUSH        AX 
1993    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
1996    50                        PUSH        AX 
1997    1E                        PUSH        DS 
1998    56                        PUSH        SI 
1999    B8 00 00                  MOV         AX,tcp_DATA1 
199C    50                        PUSH        AX 
199D    B8 11 07                  MOV         AX,offset L$440 
19A0    50                        PUSH        AX 
19A1    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
19A6    83 C4 18                  ADD         SP,0x0018 
19A9    E9 D9 FD                  JMP         L$207 
19AC                          L$234:
19AC    EB 2C                     JMP         L$242 
19AE                          L$235:
19AE    EB 55                     JMP         L$245 
19B0                          L$236:
19B0    8B 44 12                  MOV         AX,word ptr 0x12[SI] 
19B3    39 C2                     CMP         DX,AX 
19B5    76 03                     JBE         L$238 
19B7                          L$237:
19B7    E9 52 FF                  JMP         L$225 
19BA                          L$238:
19BA    75 05                     JNE         L$239 
19BC    3B 4C 10                  CMP         CX,word ptr 0x10[SI] 
19BF    73 F6                     JAE         L$237 
19C1                          L$239:
19C1    8B 44 0A                  MOV         AX,word ptr 0xa[SI] 
19C4    39 C2                     CMP         DX,AX 
19C6    72 EF                     JB          L$237 
19C8    74 03                     JE          L$240 
19CA    E9 41 FF                  JMP         L$226 
19CD                          L$240:
19CD    3B 4C 08                  CMP         CX,word ptr 0x8[SI] 
19D0    76 E5                     JBE         L$237 
19D2    E9 39 FF                  JMP         L$226 
19D5                          L$241:
19D5    30 C0                     XOR         AL,AL 
19D7    E9 4C FF                  JMP         L$229 
19DA                          L$242:
19DA    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
19DD    05 FF FF                  ADD         AX,0xffff 
19E0    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
19E3    8B 44 0E                  MOV         AX,word ptr 0xe[SI] 
19E6    15 FF FF                  ADC         AX,0xffff 
19E9    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
19EC    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
19EF    3B 46 E4                  CMP         AX,word ptr -0x1c[BP] 
19F2    74 03                     JE          L$243 
19F4    E9 4F FF                  JMP         L$231 
19F7                          L$243:
19F7    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
19FA    3B 46 E2                  CMP         AX,word ptr -0x1e[BP] 
19FD    75 03                     JNE         L$244 
19FF    E9 40 FF                  JMP         L$230 
1A02                          L$244:
1A02    E9 41 FF                  JMP         L$231 
1A05                          L$245:
1A05    84 DB                     TEST        BL,BL 
1A07    75 03                     JNE         L$247 
1A09                          L$246:
1A09    E9 A9 01                  JMP         L$274 
1A0C                          L$247:
1A0C    80 7E F4 00               CMP         byte ptr -0xc[BP],0x00 
1A10    74 F7                     JE          L$246 
1A12    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1A15    80 BC D2 00 FF            CMP         byte ptr 0xd2[SI],0xff 
1A1A    73 04                     JAE         L$248 
1A1C    FE 84 D2 00               INC         byte ptr 0xd2[SI] 
1A20                          L$248:
1A20    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1A23    C6 84 D3 00 00            MOV         byte ptr 0xd3[SI],0x00 
1A28    80 BC D2 00 32            CMP         byte ptr 0xd2[SI],0x32 
1A2D    76 05                     JBE         L$249 
1A2F    C6 84 D4 00 00            MOV         byte ptr 0xd4[SI],0x00 
1A34                          L$249:
1A34    36 A1 00 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
1A38    36 8B 1E 02 00            MOV         BX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
1A3D    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1A40    89 44 18                  MOV         word ptr 0x18[SI],AX 
1A43    89 5C 1A                  MOV         word ptr 0x1a[SI],BX 
1A46    83 7C 44 00               CMP         word ptr 0x44[SI],0x0000 
1A4A    74 0B                     JE          L$250 
1A4C    89 CB                     MOV         BX,CX 
1A4E    89 D1                     MOV         CX,DX 
1A50    89 F0                     MOV         AX,SI 
1A52    8C DA                     MOV         DX,DS 
1A54    E8 00 00                  CALL        void near TcpSocket::removeSentPackets( long unsigned ) 
1A57                          L$250:
1A57    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1A5A    83 7C 44 00               CMP         word ptr 0x44[SI],0x0000 
1A5E    75 06                     JNE         L$251 
1A60    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1A63    89 44 28                  MOV         word ptr 0x28[SI],AX 
1A66                          L$251:
1A66    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1A69    85 C0                     TEST        AX,AX 
1A6B    75 4E                     JNE         L$257 
1A6D                          L$252:
1A6D    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1A70    8A 44 20                  MOV         AL,byte ptr 0x20[SI] 
1A73    2C 04                     SUB         AL,0x04 
1A75    3C 0A                     CMP         AL,0x0a 
1A77    76 03                     JBE         L$254 
1A79                          L$253:
1A79    E9 19 FD                  JMP         L$208 
1A7C                          L$254:
1A7C    30 E4                     XOR         AH,AH 
1A7E    89 C3                     MOV         BX,AX 
1A80    D1 E3                     SHL         BX,0x01 
1A82    2E FF A7 76 16            JMP         word ptr CS:L$201[BX] 
1A87                          L$255:
1A87    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
1A8B    74 65                     JE          L$258 
1A8D    C6 44 20 05               MOV         byte ptr 0x20[SI],0x05 
1A91    80 7C 22 00               CMP         byte ptr 0x22[SI],0x00 
1A95    75 70                     JNE         L$260 
1A97                          L$256:
1A97    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1A9A    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1A9D    89 44 28                  MOV         word ptr 0x28[SI],AX 
1AA0    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
1AA6    74 D1                     JE          L$253 
1AA8    B8 00 00                  MOV         AX,tcp_DATA1 
1AAB    50                        PUSH        AX 
1AAC    B8 56 07                  MOV         AX,offset L$441 
1AAF    50                        PUSH        AX 
1AB0    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
1AB5    83 C4 04                  ADD         SP,0x0004 
1AB8    E9 DA FC                  JMP         L$208 
1ABB                          L$257:
1ABB    FF 76 0A                  PUSH        word ptr 0xa[BP] 
1ABE    57                        PUSH        DI 
1ABF    FF 76 DA                  PUSH        word ptr -0x26[BP] 
1AC2    FF 76 DC                  PUSH        word ptr -0x24[BP] 
1AC5    FF 76 DE                  PUSH        word ptr -0x22[BP] 
1AC8    FF 76 E0                  PUSH        word ptr -0x20[BP] 
1ACB    89 C3                     MOV         BX,AX 
1ACD    89 F0                     MOV         AX,SI 
1ACF    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
1AD2    0E                        PUSH        CS 
1AD3    E8 00 00                  CALL        int far Tcp::processPacketData( TcpSocket far *, short unsigned, char unsigned far *, IpHeader far *, TcpHeader far * ) 
1AD6    89 C2                     MOV         DX,AX 
1AD8    80 E2 01                  AND         DL,0x01 
1ADB    88 56 F2                  MOV         byte ptr -0xe[BP],DL 
1ADE    A8 02                     TEST        AL,0x02 
1AE0    75 12                     JNE         L$259 
1AE2    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1AE5    83 7C 2E 00               CMP         word ptr 0x2e[SI],0x0000 
1AE9    75 82                     JNE         L$252 
1AEB    C6 46 F6 01               MOV         byte ptr -0xa[BP],0x01 
1AEF    E9 7B FF                  JMP         L$252 
1AF2                          L$258:
1AF2    EB 47                     JMP         L$265 
1AF4                          L$259:
1AF4    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
1AF7    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
1AFA    9A 00 00 00 00            CALL        void far Buffer_free( char unsigned const far * ) 
1AFF    89 EC                     MOV         SP,BP 
1B01    5D                        POP         BP 
1B02    5F                        POP         DI 
1B03    5E                        POP         SI 
1B04    C2 08 00                  RET         0x0008 
1B07                          L$260:
1B07    36 FE 06 00 00            INC         byte ptr SS:char unsigned far TcpSocketMgr::pendingAccepts 
1B0C    EB 89                     JMP         L$256 
1B0E                          L$261:
1B0E    80 7E FA 00               CMP         byte ptr -0x6[BP],0x00 
1B12    75 03                     JNE         L$263 
1B14                          L$262:
1B14    E9 7E FC                  JMP         L$208 
1B17                          L$263:
1B17    C6 44 20 06               MOV         byte ptr 0x20[SI],0x06 
1B1B    83 44 0C 01               ADD         word ptr 0xc[SI],0x0001 
1B1F    83 54 0E 00               ADC         word ptr 0xe[SI],0x0000 
1B23    E9 75 FC                  JMP         L$209 
1B26                          L$264:
1B26    80 7E FA 00               CMP         byte ptr -0x6[BP],0x00 
1B2A    74 E8                     JE          L$262 
1B2C    C6 44 20 0D               MOV         byte ptr 0x20[SI],0x0d 
1B30    83 44 0C 01               ADD         word ptr 0xc[SI],0x0001 
1B34    83 54 0E 00               ADC         word ptr 0xe[SI],0x0000 
1B38    E9 5A FC                  JMP         L$208 
1B3B                          L$265:
1B3B    89 F0                     MOV         AX,SI 
1B3D    8C DA                     MOV         DX,DS 
1B3F    E8 00 00                  CALL        void near TcpSocket::clearQueues() 
1B42    FF 76 EE                  PUSH        word ptr -0x12[BP] 
1B45    89 FB                     MOV         BX,DI 
1B47    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
1B4A    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
1B4D    8B 56 DA                  MOV         DX,word ptr -0x26[BP] 
1B50    E8 00 00                  CALL        void near TcpSocket::sendResetPacket( IpHeader far *, TcpHeader far *, short unsigned ) 
1B53    E9 3F FC                  JMP         L$208 
1B56                          L$266:
1B56    C6 44 20 01               MOV         byte ptr 0x20[SI],0x01 
1B5A    E9 38 FC                  JMP         L$208 
1B5D                          L$267:
1B5D    80 7E FA 00               CMP         byte ptr -0x6[BP],0x00 
1B61    75 0D                     JNE         L$268 
1B63    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
1B67    74 AB                     JE          L$262 
1B69    C6 44 20 09               MOV         byte ptr 0x20[SI],0x09 
1B6D    E9 25 FC                  JMP         L$208 
1B70                          L$268:
1B70    C6 46 F6 01               MOV         byte ptr -0xa[BP],0x01 
1B74    83 44 0C 01               ADD         word ptr 0xc[SI],0x0001 
1B78    83 54 0E 00               ADC         word ptr 0xe[SI],0x0000 
1B7C    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
1B80    74 07                     JE          L$269 
1B82    C6 44 20 0B               MOV         byte ptr 0x20[SI],0x0b 
1B86    E9 0C FC                  JMP         L$208 
1B89                          L$269:
1B89    C6 44 20 0A               MOV         byte ptr 0x20[SI],0x0a 
1B8D    E9 05 FC                  JMP         L$208 
1B90                          L$270:
1B90    80 7E FA 00               CMP         byte ptr -0x6[BP],0x00 
1B94    75 03                     JNE         L$272 
1B96                          L$271:
1B96    E9 FC FB                  JMP         L$208 
1B99                          L$272:
1B99    C6 44 20 0B               MOV         byte ptr 0x20[SI],0x0b 
1B9D    83 44 0C 01               ADD         word ptr 0xc[SI],0x0001 
1BA1    83 54 0E 00               ADC         word ptr 0xe[SI],0x0000 
1BA5    E9 F3 FB                  JMP         L$209 
1BA8                          L$273:
1BA8    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
1BAC    74 E8                     JE          L$271 
1BAE    C6 44 20 0B               MOV         byte ptr 0x20[SI],0x0b 
1BB2    E9 E0 FB                  JMP         L$208 
1BB5                          L$274:
1BB5    31 DB                     XOR         BX,BX 
1BB7    89 F0                     MOV         AX,SI 
1BB9    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
1BBC    E8 00 00                  CALL        void near TcpSocket::sendPureAck( bool ) 
1BBF    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1BC2    C6 84 D2 00 00            MOV         byte ptr 0xd2[SI],0x00 
1BC7    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Tcp::Packets_SeqOrAckError,0x0001 
1BCD    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Tcp::Packets_SeqOrAckError+0x2,0x0000 
1BD3    80 BC D3 00 FF            CMP         byte ptr 0xd3[SI],0xff 
1BD8    73 04                     JAE         L$275 
1BDA    FE 84 D3 00               INC         byte ptr 0xd3[SI] 
1BDE                          L$275:
1BDE    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1BE1    80 BC D3 00 04            CMP         byte ptr 0xd3[SI],0x04 
1BE6    76 AE                     JBE         L$271 
1BE8    C6 84 D4 00 01            MOV         byte ptr 0xd4[SI],0x01 
1BED    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
1BF1    A8 20                     TEST        AL,0x20 
1BF3    75 04                     JNE         L$276 
1BF5    A8 01                     TEST        AL,0x01 
1BF7    74 9D                     JE          L$271 
1BF9                          L$276:
1BF9    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
1BFF    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1C02    FF 34                     PUSH        word ptr [SI] 
1C04    FF 74 06                  PUSH        word ptr 0x6[SI] 
1C07    8A 44 05                  MOV         AL,byte ptr 0x5[SI] 
1C0A    30 E4                     XOR         AH,AH 
1C0C    50                        PUSH        AX 
1C0D    8A 44 04                  MOV         AL,byte ptr 0x4[SI] 
1C10    50                        PUSH        AX 
1C11    8A 44 03                  MOV         AL,byte ptr 0x3[SI] 
1C14    50                        PUSH        AX 
1C15    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
1C18    50                        PUSH        AX 
1C19    1E                        PUSH        DS 
1C1A    56                        PUSH        SI 
1C1B    B8 00 00                  MOV         AX,tcp_DATA1 
1C1E    50                        PUSH        AX 
1C1F    B8 82 07                  MOV         AX,offset L$442 
1C22    50                        PUSH        AX 
1C23    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
1C28    83 C4 14                  ADD         SP,0x0014 
1C2B    E9 67 FB                  JMP         L$208 

Routine Size: 1442 bytes,    Routine Base: tcp_TEXT + 168C

1C2E                          int far Tcp::processPacketData( TcpSocket far *, short unsigned, char unsigned far *, IpHeader far *, TcpHeader far * ):
1C2E    51                        PUSH        CX 
1C2F    56                        PUSH        SI 
1C30    57                        PUSH        DI 
1C31    55                        PUSH        BP 
1C32    89 E5                     MOV         BP,SP 
1C34    83 EC 08                  SUB         SP,0x0008 
1C37    89 C6                     MOV         SI,AX 
1C39    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1C3C    89 DF                     MOV         DI,BX 
1C3E    8B 4E 10                  MOV         CX,word ptr 0x10[BP] 
1C41    8B 5E 14                  MOV         BX,word ptr 0x14[BP] 
1C44    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
1C48    C6 46 FC 00               MOV         byte ptr -0x4[BP],0x00 
1C4C    8E DA                     MOV         DS,DX 
1C4E    80 7C 21 00               CMP         byte ptr 0x21[SI],0x00 
1C52    74 03                     JE          L$277 
1C54    E9 99 00                  JMP         L$286 
1C57                          L$277:
1C57    8B 94 BC 00               MOV         DX,word ptr 0xbc[SI] 
1C5B    8B 84 BE 00               MOV         AX,word ptr 0xbe[SI] 
1C5F    85 C0                     TEST        AX,AX 
1C61    74 03                     JE          L$279 
1C63                          L$278:
1C63    E9 22 01                  JMP         L$291 
1C66                          L$279:
1C66    85 D2                     TEST        DX,DX 
1C68    75 F9                     JNE         L$278 
1C6A    89 F3                     MOV         BX,SI 
1C6C    83 C3 56                  ADD         BX,0x0056 
1C6F    83 7F 04 04               CMP         word ptr 0x4[BX],0x0004 
1C73    72 76                     JB          L$284 
1C75    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
1C79    A8 20                     TEST        AL,0x20 
1C7B    74 70                     JE          L$285 
1C7D                          L$280:
1C7D    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
1C83    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1C86    8A 5C 20                  MOV         BL,byte ptr 0x20[SI] 
1C89    30 FF                     XOR         BH,BH 
1C8B    D1 E3                     SHL         BX,0x01 
1C8D    D1 E3                     SHL         BX,0x01 
1C8F    36 FF B7 02 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[]+0x2[BX] 
1C94    36 FF B7 00 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[][BX] 
1C99    FF 34                     PUSH        word ptr [SI] 
1C9B    FF 74 06                  PUSH        word ptr 0x6[SI] 
1C9E    8A 44 05                  MOV         AL,byte ptr 0x5[SI] 
1CA1    30 E4                     XOR         AH,AH 
1CA3    50                        PUSH        AX 
1CA4    8A 5C 04                  MOV         BL,byte ptr 0x4[SI] 
1CA7    30 FF                     XOR         BH,BH 
1CA9    53                        PUSH        BX 
1CAA    8A 5C 03                  MOV         BL,byte ptr 0x3[SI] 
1CAD    53                        PUSH        BX 
1CAE    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
1CB1    50                        PUSH        AX 
1CB2    1E                        PUSH        DS 
1CB3    56                        PUSH        SI 
1CB4    B8 00 00                  MOV         AX,tcp_DATA1 
1CB7    50                        PUSH        AX 
1CB8    B8 12 08                  MOV         AX,offset L$444 
1CBB                          L$281:
1CBB    50                        PUSH        AX 
1CBC    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
1CC1    83 C4 18                  ADD         SP,0x0018 
1CC4                          L$282:
1CC4    C6 46 FC 01               MOV         byte ptr -0x4[BP],0x01 
1CC8    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Tcp::Packets_DroppedNoSpace,0x0001 
1CCE    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Tcp::Packets_DroppedNoSpace+0x2,0x0000 
1CD4                          L$283:
1CD4    8A 5E FC                  MOV         BL,byte ptr -0x4[BP] 
1CD7    30 FF                     XOR         BH,BH 
1CD9    89 D8                     MOV         AX,BX 
1CDB    D1 E0                     SHL         AX,0x01 
1CDD    8A 5E FE                  MOV         BL,byte ptr -0x2[BP] 
1CE0    09 D8                     OR          AX,BX 
1CE2    89 EC                     MOV         SP,BP 
1CE4    5D                        POP         BP 
1CE5    5F                        POP         DI 
1CE6    5E                        POP         SI 
1CE7    59                        POP         CX 
1CE8    CA 0C 00                  RETF        0x000c 
1CEB                          L$284:
1CEB    EB 52                     JMP         L$287 
1CED                          L$285:
1CED    E9 8E 00                  JMP         L$289 
1CF0                          L$286:
1CF0    31 C0                     XOR         AX,AX 
1CF2    01 7C 0C                  ADD         word ptr 0xc[SI],DI 
1CF5    11 44 0E                  ADC         word ptr 0xe[SI],AX 
1CF8    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
1CFE    74 D4                     JE          L$283 
1D00    57                        PUSH        DI 
1D01    8A 5C 20                  MOV         BL,byte ptr 0x20[SI] 
1D04    30 FF                     XOR         BH,BH 
1D06    D1 E3                     SHL         BX,0x01 
1D08    D1 E3                     SHL         BX,0x01 
1D0A    36 FF B7 02 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[]+0x2[BX] 
1D0F    36 FF B7 00 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[][BX] 
1D14    FF 34                     PUSH        word ptr [SI] 
1D16    FF 74 06                  PUSH        word ptr 0x6[SI] 
1D19    8A 44 05                  MOV         AL,byte ptr 0x5[SI] 
1D1C    50                        PUSH        AX 
1D1D    8A 44 04                  MOV         AL,byte ptr 0x4[SI] 
1D20    50                        PUSH        AX 
1D21    8A 44 03                  MOV         AL,byte ptr 0x3[SI] 
1D24    50                        PUSH        AX 
1D25    8A 5C 02                  MOV         BL,byte ptr 0x2[SI] 
1D28    30 FF                     XOR         BH,BH 
1D2A    53                        PUSH        BX 
1D2B    52                        PUSH        DX 
1D2C    56                        PUSH        SI 
1D2D    B8 00 00                  MOV         AX,tcp_DATA1 
1D30    50                        PUSH        AX 
1D31    B8 BC 07                  MOV         AX,offset L$443 
1D34    50                        PUSH        AX 
1D35    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
1D3A    83 C4 1A                  ADD         SP,0x001a 
1D3D    EB 95                     JMP         L$283 
1D3F                          L$287:
1D3F    31 C0                     XOR         AX,AX 
1D41    01 7C 0C                  ADD         word ptr 0xc[SI],DI 
1D44    11 44 0E                  ADC         word ptr 0xe[SI],AX 
1D47    89 F3                     MOV         BX,SI 
1D49    83 C3 56                  ADD         BX,0x0056 
1D4C    83 7F 04 04               CMP         word ptr 0x4[BX],0x0004 
1D50    74 25                     JE          L$288 
1D52    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1D55    D1 E0                     SHL         AX,0x01 
1D57    D1 E0                     SHL         AX,0x01 
1D59    89 DE                     MOV         SI,BX 
1D5B    01 C6                     ADD         SI,AX 
1D5D    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
1D60    89 44 06                  MOV         word ptr 0x6[SI],AX 
1D63    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
1D66    89 44 08                  MOV         word ptr 0x8[SI],AX 
1D69    FF 47 02                  INC         word ptr 0x2[BX] 
1D6C    C6 47 03 00               MOV         byte ptr 0x3[BX],0x00 
1D70    80 67 02 03               AND         byte ptr 0x2[BX],0x03 
1D74    FF 47 04                  INC         word ptr 0x4[BX] 
1D77                          L$288:
1D77    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
1D7B    E9 56 FF                  JMP         L$283 
1D7E                          L$289:
1D7E    A8 01                     TEST        AL,0x01 
1D80    74 03                     JE          L$290 
1D82    E9 F8 FE                  JMP         L$280 
1D85                          L$290:
1D85    E9 3C FF                  JMP         L$282 
1D88                          L$291:
1D88    8E 5E 16                  MOV         DS,word ptr 0x16[BP] 
1D8B    8A 47 0C                  MOV         AL,byte ptr 0xc[BX] 
1D8E    30 E4                     XOR         AH,AH 
1D90    89 C2                     MOV         DX,AX 
1D92    D1 FA                     SAR         DX,0x01 
1D94    D1 FA                     SAR         DX,0x01 
1D96    88 D0                     MOV         AL,DL 
1D98    01 C3                     ADD         BX,AX 
1D9A    89 5E F8                  MOV         word ptr -0x8[BP],BX 
1D9D    30 F6                     XOR         DH,DH 
1D9F    8E 5E 12                  MOV         DS,word ptr 0x12[BP] 
1DA2    89 CB                     MOV         BX,CX 
1DA4    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1DA7    86 E0                     XCHG        AL,AH 
1DA9    8E 5E 12                  MOV         DS,word ptr 0x12[BP] 
1DAC    8A 1F                     MOV         BL,byte ptr [BX] 
1DAE    80 E3 0F                  AND         BL,0x0f 
1DB1    30 EF                     XOR         BH,CH 
1DB3    D1 E3                     SHL         BX,0x01 
1DB5    D1 E3                     SHL         BX,0x01 
1DB7    29 D8                     SUB         AX,BX 
1DB9    29 D0                     SUB         AX,DX 
1DBB    50                        PUSH        AX 
1DBC    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
1DBF    8B 4E 16                  MOV         CX,word ptr 0x16[BP] 
1DC2    89 F0                     MOV         AX,SI 
1DC4    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
1DC7    E8 00 00                  CALL        char signed near TcpSocket::addToRcvBuf( char unsigned far *, short unsigned ) 
1DCA    84 C0                     TEST        AL,AL 
1DCC    74 49                     JE          L$293 
1DCE    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
1DD2    A8 20                     TEST        AL,0x20 
1DD4    74 4F                     JE          L$294 
1DD6                          L$292:
1DD6    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
1DDC    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1DDF    8A 5C 20                  MOV         BL,byte ptr 0x20[SI] 
1DE2    30 FF                     XOR         BH,BH 
1DE4    D1 E3                     SHL         BX,0x01 
1DE6    D1 E3                     SHL         BX,0x01 
1DE8    36 FF B7 02 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[]+0x2[BX] 
1DED    36 FF B7 00 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[][BX] 
1DF2    FF 34                     PUSH        word ptr [SI] 
1DF4    FF 74 06                  PUSH        word ptr 0x6[SI] 
1DF7    8A 44 05                  MOV         AL,byte ptr 0x5[SI] 
1DFA    30 E4                     XOR         AH,AH 
1DFC    50                        PUSH        AX 
1DFD    8A 5C 04                  MOV         BL,byte ptr 0x4[SI] 
1E00    30 FF                     XOR         BH,BH 
1E02    53                        PUSH        BX 
1E03    8A 5C 03                  MOV         BL,byte ptr 0x3[SI] 
1E06    53                        PUSH        BX 
1E07    8A 5C 02                  MOV         BL,byte ptr 0x2[SI] 
1E0A    53                        PUSH        BX 
1E0B    1E                        PUSH        DS 
1E0C    56                        PUSH        SI 
1E0D    B8 00 00                  MOV         AX,tcp_DATA1 
1E10    50                        PUSH        AX 
1E11    B8 60 08                  MOV         AX,offset L$445 
1E14    E9 A4 FE                  JMP         L$281 
1E17                          L$293:
1E17    30 E4                     XOR         AH,AH 
1E19    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1E1C    01 7C 0C                  ADD         word ptr 0xc[SI],DI 
1E1F    11 44 0E                  ADC         word ptr 0xe[SI],AX 
1E22    E9 AF FE                  JMP         L$283 
1E25                          L$294:
1E25    A8 01                     TEST        AL,0x01 
1E27    75 AD                     JNE         L$292 
1E29    E9 98 FE                  JMP         L$282 

Routine Size: 510 bytes,    Routine Base: tcp_TEXT + 1C2E

1E2C                          void near TcpSocket::removeSentPackets( long unsigned ):
1E2C    56                        PUSH        SI 
1E2D    57                        PUSH        DI 
1E2E    55                        PUSH        BP 
1E2F    89 E5                     MOV         BP,SP 
1E31    83 EC 0A                  SUB         SP,0x000a 
1E34    89 C6                     MOV         SI,AX 
1E36    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1E39    89 5E F6                  MOV         word ptr -0xa[BP],BX 
1E3C    89 4E F8                  MOV         word ptr -0x8[BP],CX 
1E3F    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
1E45    74 03                     JE          L$295 
1E47    E9 38 01                  JMP         L$311 
1E4A                          L$295:
1E4A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1E4D    89 F3                     MOV         BX,SI 
1E4F    83 C3 40                  ADD         BX,0x0040 
1E52    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
1E55    85 C0                     TEST        AX,AX 
1E57    74 03                     JE          L$296 
1E59    E9 42 01                  JMP         L$312 
1E5C                          L$296:
1E5C    31 DB                     XOR         BX,BX 
1E5E                          L$297:
1E5E    89 46 FC                  MOV         word ptr -0x4[BP],AX 
1E61    89 DF                     MOV         DI,BX 
1E63    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
1E66    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1E69    85 C0                     TEST        AX,AX 
1E6B    75 07                     JNE         L$298 
1E6D    85 DB                     TEST        BX,BX 
1E6F    75 03                     JNE         L$298 
1E71    E9 3D 01                  JMP         L$313 
1E74                          L$298:
1E74    36 8B 16 00 00            MOV         DX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
1E79    36 A1 02 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
1E7D    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1E80    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1E83    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
1E86    72 0C                     JB          L$301 
1E88    74 03                     JE          L$300 
1E8A                          L$299:
1E8A    E9 48 01                  JMP         L$315 
1E8D                          L$300:
1E8D    8B 07                     MOV         AX,word ptr [BX] 
1E8F    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
1E92    73 F6                     JAE         L$299 
1E94                          L$301:
1E94    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1E97    80 7D 10 01               CMP         byte ptr 0x10[DI],0x01 
1E9B    74 03                     JE          L$302 
1E9D    E9 81 00                  JMP         L$307 
1EA0                          L$302:
1EA0    89 D3                     MOV         BX,DX 
1EA2    2B 5D 08                  SUB         BX,word ptr 0x8[DI] 
1EA5    B1 03                     MOV         CL,0x03 
1EA7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1EAA    8B 84 CE 00               MOV         AX,word ptr 0xce[SI] 
1EAE    D3 E0                     SHL         AX,CL 
1EB0    89 C1                     MOV         CX,AX 
1EB2    89 D8                     MOV         AX,BX 
1EB4    D1 E0                     SHL         AX,0x01 
1EB6    D1 E0                     SHL         AX,0x01 
1EB8    01 C8                     ADD         AX,CX 
1EBA    31 D2                     XOR         DX,DX 
1EBC    B9 0A 00                  MOV         CX,0x000a 
1EBF    F7 F1                     DIV         CX 
1EC1    89 84 CE 00               MOV         word ptr 0xce[SI],AX 
1EC5    39 C3                     CMP         BX,AX 
1EC7    72 03                     JB          L$303 
1EC9    E9 66 01                  JMP         L$321 
1ECC                          L$303:
1ECC    29 D8                     SUB         AX,BX 
1ECE                          L$304:
1ECE    B1 03                     MOV         CL,0x03 
1ED0    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1ED3    8B 94 D0 00               MOV         DX,word ptr 0xd0[SI] 
1ED7    D3 E2                     SHL         DX,CL 
1ED9    D1 E0                     SHL         AX,0x01 
1EDB    D1 E0                     SHL         AX,0x01 
1EDD    01 D0                     ADD         AX,DX 
1EDF    31 D2                     XOR         DX,DX 
1EE1    B9 0A 00                  MOV         CX,0x000a 
1EE4    F7 F1                     DIV         CX 
1EE6    89 84 D0 00               MOV         word ptr 0xd0[SI],AX 
1EEA    8B 84 CE 00               MOV         AX,word ptr 0xce[SI] 
1EEE    85 C0                     TEST        AX,AX 
1EF0    74 03                     JE          L$305 
1EF2    E9 46 01                  JMP         L$322 
1EF5                          L$305:
1EF5    C7 84 CE 00 01 00         MOV         word ptr 0xce[SI],0x0001 
1EFB                          L$306:
1EFB    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
1F01    74 1E                     JE          L$307 
1F03    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1F06    FF B4 D0 00               PUSH        word ptr 0xd0[SI] 
1F0A    FF B4 CE 00               PUSH        word ptr 0xce[SI] 
1F0E    53                        PUSH        BX 
1F0F    1E                        PUSH        DS 
1F10    56                        PUSH        SI 
1F11    B8 00 00                  MOV         AX,tcp_DATA1 
1F14    50                        PUSH        AX 
1F15    B8 EA 08                  MOV         AX,offset L$447 
1F18    50                        PUSH        AX 
1F19    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
1F1E    83 C4 0E                  ADD         SP,0x000e 
1F21                          L$307:
1F21    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
1F27    74 1B                     JE          L$308 
1F29    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1F2C    FF 75 04                  PUSH        word ptr 0x4[DI] 
1F2F    FF 75 02                  PUSH        word ptr 0x2[DI] 
1F32    FF 35                     PUSH        word ptr [DI] 
1F34    B8 00 00                  MOV         AX,tcp_DATA1 
1F37    50                        PUSH        AX 
1F38    B8 22 09                  MOV         AX,offset L$448 
1F3B    50                        PUSH        AX 
1F3C    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
1F41    83 C4 0A                  ADD         SP,0x000a 
1F44                          L$308:
1F44    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1F47    89 F3                     MOV         BX,SI 
1F49    83 C3 40                  ADD         BX,0x0040 
1F4C    83 7F 04 00               CMP         word ptr 0x4[BX],0x0000 
1F50    75 74                     JNE         L$314 
1F52                          L$309:
1F52    36 FF 0E 00 00            DEC         word ptr SS:short unsigned far Tcp::Pending_Sent 
1F57    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1F5A    80 7D 13 00               CMP         byte ptr 0x13[DI],0x00 
1F5E    75 03                     JNE         L$310 
1F60    E9 E7 FE                  JMP         L$295 
1F63                          L$310:
1F63    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far TcpBuffer::freeXmitBuffers 
1F67    30 E4                     XOR         AH,AH 
1F69    89 C3                     MOV         BX,AX 
1F6B    D1 E3                     SHL         BX,0x01 
1F6D    D1 E3                     SHL         BX,0x01 
1F6F    36 89 BF 00 00            MOV         word ptr SS:TcpBuffer far * far TcpBuffer::xmitBuffers[][BX],DI 
1F74    36 8C 9F 02 00            MOV         word ptr SS:TcpBuffer far * far TcpBuffer::xmitBuffers[]+0x2[BX],DS 
1F79    FE C0                     INC         AL 
1F7B    36 A2 00 00               MOV         byte ptr SS:char unsigned far TcpBuffer::freeXmitBuffers,AL 
1F7F    E9 C8 FE                  JMP         L$295 
1F82                          L$311:
1F82    8E DA                     MOV         DS,DX 
1F84    FF 74 44                  PUSH        word ptr 0x44[SI] 
1F87    51                        PUSH        CX 
1F88    53                        PUSH        BX 
1F89    52                        PUSH        DX 
1F8A    50                        PUSH        AX 
1F8B    B8 00 00                  MOV         AX,tcp_DATA1 
1F8E    50                        PUSH        AX 
1F8F    B8 A9 08                  MOV         AX,offset L$446 
1F92    50                        PUSH        AX 
1F93    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
1F98    83 C4 0E                  ADD         SP,0x000e 
1F9B    E9 AC FE                  JMP         L$295 
1F9E                          L$312:
1F9E    8B 07                     MOV         AX,word ptr [BX] 
1FA0    D1 E0                     SHL         AX,0x01 
1FA2    D1 E0                     SHL         AX,0x01 
1FA4    89 DF                     MOV         DI,BX 
1FA6    01 C7                     ADD         DI,AX 
1FA8    8B 5D 06                  MOV         BX,word ptr 0x6[DI] 
1FAB    8B 45 08                  MOV         AX,word ptr 0x8[DI] 
1FAE    E9 AD FE                  JMP         L$297 
1FB1                          L$313:
1FB1    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1FB4    8B 54 08                  MOV         DX,word ptr 0x8[SI] 
1FB7    8B 44 0A                  MOV         AX,word ptr 0xa[SI] 
1FBA    89 54 10                  MOV         word ptr 0x10[SI],DX 
1FBD    89 44 12                  MOV         word ptr 0x12[SI],AX 
1FC0    89 EC                     MOV         SP,BP 
1FC2    5D                        POP         BP 
1FC3    5F                        POP         DI 
1FC4    5E                        POP         SI 
1FC5    C3                        RET         
1FC6                          L$314:
1FC6    FF 07                     INC         word ptr [BX] 
1FC8    C6 47 01 00               MOV         byte ptr 0x1[BX],0x00 
1FCC    80 27 03                  AND         byte ptr [BX],0x03 
1FCF    FF 4F 04                  DEC         word ptr 0x4[BX] 
1FD2    E9 7D FF                  JMP         L$309 
1FD5                          L$315:
1FD5    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1FD8    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
1FDB    77 09                     JA          L$316 
1FDD    75 36                     JNE         L$320 
1FDF    8B 07                     MOV         AX,word ptr [BX] 
1FE1    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
1FE4    76 2F                     JBE         L$320 
1FE6                          L$316:
1FE6    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1FE9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1FEC    3B 44 12                  CMP         AX,word ptr 0x12[SI] 
1FEF    72 0A                     JB          L$317 
1FF1    75 22                     JNE         L$320 
1FF3    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1FF6    3B 44 10                  CMP         AX,word ptr 0x10[SI] 
1FF9    73 1A                     JAE         L$320 
1FFB                          L$317:
1FFB    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1FFE    8B 0F                     MOV         CX,word ptr [BX] 
2000    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
2003    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2006    3B 44 12                  CMP         AX,word ptr 0x12[SI] 
2009    76 03                     JBE         L$319 
200B                          L$318:
200B    E9 86 FE                  JMP         L$301 
200E                          L$319:
200E    75 05                     JNE         L$320 
2010    3B 4C 10                  CMP         CX,word ptr 0x10[SI] 
2013    73 F6                     JAE         L$318 
2015                          L$320:
2015    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
2018    8B 45 3C                  MOV         AX,word ptr 0x3c[DI] 
201B    8B 5D 3E                  MOV         BX,word ptr 0x3e[DI] 
201E    86 E0                     XCHG        AL,AH 
2020    86 FB                     XCHG        BL,BH 
2022    93                        XCHG        AX,BX 
2023    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2026    89 44 10                  MOV         word ptr 0x10[SI],AX 
2029    89 5C 12                  MOV         word ptr 0x12[SI],BX 
202C    89 EC                     MOV         SP,BP 
202E    5D                        POP         BP 
202F    5F                        POP         DI 
2030    5E                        POP         SI 
2031    C3                        RET         
2032                          L$321:
2032    89 D8                     MOV         AX,BX 
2034    2B 84 CE 00               SUB         AX,word ptr 0xce[SI] 
2038    E9 93 FE                  JMP         L$304 
203B                          L$322:
203B    3D B5 00                  CMP         AX,0x00b5 
203E    77 03                     JA          L$323 
2040    E9 B8 FE                  JMP         L$306 
2043                          L$323:
2043    C7 84 CE 00 B5 00         MOV         word ptr 0xce[SI],0x00b5 
2049    E9 AF FE                  JMP         L$306 

Routine Size: 544 bytes,    Routine Base: tcp_TEXT + 1E2C

204C                          char signed near TcpSocket::addToRcvBuf( char unsigned far *, short unsigned ):
204C    56                        PUSH        SI 
204D    57                        PUSH        DI 
204E    55                        PUSH        BP 
204F    89 E5                     MOV         BP,SP 
2051    83 EC 08                  SUB         SP,0x0008 
2054    89 C6                     MOV         SI,AX 
2056    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2059    89 5E FC                  MOV         word ptr -0x4[BP],BX 
205C    89 CF                     MOV         DI,CX 
205E    8E DA                     MOV         DS,DX 
2060    8B 84 C6 00               MOV         AX,word ptr 0xc6[SI] 
2064    2B 84 C4 00               SUB         AX,word ptr 0xc4[SI] 
2068    3B 46 08                  CMP         AX,word ptr 0x8[BP] 
206B    72 49                     JB          L$326 
206D    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
2073    75 45                     JNE         L$327 
2075                          L$324:
2075    8B 46 08                  MOV         AX,word ptr 0x8[BP] 
2078    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
207B    01 84 C4 00               ADD         word ptr 0xc4[SI],AX 
207F    03 84 C2 00               ADD         AX,word ptr 0xc2[SI] 
2083    3B 84 C6 00               CMP         AX,word ptr 0xc6[SI] 
2087    73 4C                     JAE         L$328 
2089    8B 84 BC 00               MOV         AX,word ptr 0xbc[SI] 
208D    8B 94 BE 00               MOV         DX,word ptr 0xbe[SI] 
2091    03 84 C2 00               ADD         AX,word ptr 0xc2[SI] 
2095    FF 76 08                  PUSH        word ptr 0x8[BP] 
2098    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
209B    89 F9                     MOV         CX,DI 
209D    9A 00 00 00 00            CALL        memcpy_ 
20A2    8B 46 08                  MOV         AX,word ptr 0x8[BP] 
20A5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
20A8    01 84 C2 00               ADD         word ptr 0xc2[SI],AX 
20AC    30 C0                     XOR         AL,AL 
20AE                          L$325:
20AE    89 EC                     MOV         SP,BP 
20B0    5D                        POP         BP 
20B1    5F                        POP         DI 
20B2    5E                        POP         SI 
20B3    C2 02 00                  RET         0x0002 
20B6                          L$326:
20B6    B0 FF                     MOV         AL,0xff 
20B8    EB F4                     JMP         L$325 
20BA                          L$327:
20BA    FF 76 08                  PUSH        word ptr 0x8[BP] 
20BD    FF B4 C4 00               PUSH        word ptr 0xc4[SI] 
20C1    52                        PUSH        DX 
20C2    56                        PUSH        SI 
20C3    B8 00 00                  MOV         AX,tcp_DATA1 
20C6    50                        PUSH        AX 
20C7    B8 56 09                  MOV         AX,offset L$449 
20CA    50                        PUSH        AX 
20CB    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
20D0    83 C4 0C                  ADD         SP,0x000c 
20D3    EB A0                     JMP         L$324 
20D5                          L$328:
20D5    8B 84 C6 00               MOV         AX,word ptr 0xc6[SI] 
20D9    89 46 FA                  MOV         word ptr -0x6[BP],AX 
20DC    8B 84 C2 00               MOV         AX,word ptr 0xc2[SI] 
20E0    29 46 FA                  SUB         word ptr -0x6[BP],AX 
20E3    8B 84 BC 00               MOV         AX,word ptr 0xbc[SI] 
20E7    8B 94 BE 00               MOV         DX,word ptr 0xbe[SI] 
20EB    03 84 C2 00               ADD         AX,word ptr 0xc2[SI] 
20EF    FF 76 FA                  PUSH        word ptr -0x6[BP] 
20F2    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
20F5    89 F9                     MOV         CX,DI 
20F7    9A 00 00 00 00            CALL        memcpy_ 
20FC    8B 46 08                  MOV         AX,word ptr 0x8[BP] 
20FF    2B 46 FA                  SUB         AX,word ptr -0x6[BP] 
2102    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2105    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
2108    03 5E FA                  ADD         BX,word ptr -0x6[BP] 
210B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
210E    8B 84 BC 00               MOV         AX,word ptr 0xbc[SI] 
2112    8B 94 BE 00               MOV         DX,word ptr 0xbe[SI] 
2116    FF 76 F8                  PUSH        word ptr -0x8[BP] 
2119    89 F9                     MOV         CX,DI 
211B    9A 00 00 00 00            CALL        memcpy_ 
2120    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
2123    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2126    89 84 C2 00               MOV         word ptr 0xc2[SI],AX 
212A    30 C0                     XOR         AL,AL 
212C    89 EC                     MOV         SP,BP 
212E    5D                        POP         BP 
212F    5F                        POP         DI 
2130    5E                        POP         SI 
2131    C2 02 00                  RET         0x0002 

Routine Size: 232 bytes,    Routine Base: tcp_TEXT + 204C

2134                          short far TcpSocket::recv( char unsigned far *, short unsigned ):
2134    56                        PUSH        SI 
2135    57                        PUSH        DI 
2136    55                        PUSH        BP 
2137    89 E5                     MOV         BP,SP 
2139    83 EC 0C                  SUB         SP,0x000c 
213C    89 C6                     MOV         SI,AX 
213E    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2141    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2144    89 4E FC                  MOV         word ptr -0x4[BP],CX 
2147    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
214A    8E DA                     MOV         DS,DX 
214C    8B 84 C6 00               MOV         AX,word ptr 0xc6[SI] 
2150    2B 84 C4 00               SUB         AX,word ptr 0xc4[SI] 
2154    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2157    80 7C 20 05               CMP         byte ptr 0x20[SI],0x05 
215B    73 5E                     JAE         L$332 
215D    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
2161    A8 20                     TEST        AL,0x20 
2163    74 50                     JE          L$331 
2165                          L$329:
2165    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
216B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
216E    8A 5C 20                  MOV         BL,byte ptr 0x20[SI] 
2171    30 FF                     XOR         BH,BH 
2173    D1 E3                     SHL         BX,0x01 
2175    D1 E3                     SHL         BX,0x01 
2177    36 FF B7 02 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[]+0x2[BX] 
217C    36 FF B7 00 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[][BX] 
2181    FF 34                     PUSH        word ptr [SI] 
2183    FF 74 06                  PUSH        word ptr 0x6[SI] 
2186    8A 44 05                  MOV         AL,byte ptr 0x5[SI] 
2189    30 E4                     XOR         AH,AH 
218B    50                        PUSH        AX 
218C    8A 44 04                  MOV         AL,byte ptr 0x4[SI] 
218F    50                        PUSH        AX 
2190    8A 44 03                  MOV         AL,byte ptr 0x3[SI] 
2193    50                        PUSH        AX 
2194    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
2197    50                        PUSH        AX 
2198    1E                        PUSH        DS 
2199    56                        PUSH        SI 
219A    B8 00 00                  MOV         AX,tcp_DATA1 
219D    50                        PUSH        AX 
219E    B8 85 09                  MOV         AX,offset L$450 
21A1    50                        PUSH        AX 
21A2    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
21A7    83 C4 18                  ADD         SP,0x0018 
21AA                          L$330:
21AA    B8 FA FF                  MOV         AX,0xfffa 
21AD    89 EC                     MOV         SP,BP 
21AF    5D                        POP         BP 
21B0    5F                        POP         DI 
21B1    5E                        POP         SI 
21B2    CA 02 00                  RETF        0x0002 
21B5                          L$331:
21B5    A8 01                     TEST        AL,0x01 
21B7    75 AC                     JNE         L$329 
21B9    EB EF                     JMP         L$330 
21BB                          L$332:
21BB    8B 84 C4 00               MOV         AX,word ptr 0xc4[SI] 
21BF    85 C0                     TEST        AX,AX 
21C1    75 03                     JNE         L$334 
21C3                          L$333:
21C3    E9 91 00                  JMP         L$340 
21C6                          L$334:
21C6    85 DB                     TEST        BX,BX 
21C8    74 F9                     JE          L$333 
21CA    89 DF                     MOV         DI,BX 
21CC    39 C3                     CMP         BX,AX 
21CE    76 02                     JBE         L$335 
21D0    89 C7                     MOV         DI,AX 
21D2                          L$335:
21D2    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
21D8    74 1A                     JE          L$336 
21DA    57                        PUSH        DI 
21DB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
21DE    FF B4 C4 00               PUSH        word ptr 0xc4[SI] 
21E2    1E                        PUSH        DS 
21E3    56                        PUSH        SI 
21E4    B8 00 00                  MOV         AX,tcp_DATA1 
21E7    50                        PUSH        AX 
21E8    B8 BE 09                  MOV         AX,offset L$451 
21EB    50                        PUSH        AX 
21EC    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
21F1    83 C4 0C                  ADD         SP,0x000c 
21F4                          L$336:
21F4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
21F7    29 BC C4 00               SUB         word ptr 0xc4[SI],DI 
21FB    8B 84 C0 00               MOV         AX,word ptr 0xc0[SI] 
21FF    01 F8                     ADD         AX,DI 
2201    3B 84 C6 00               CMP         AX,word ptr 0xc6[SI] 
2205    73 5C                     JAE         L$342 
2207    57                        PUSH        DI 
2208    8B 9C BC 00               MOV         BX,word ptr 0xbc[SI] 
220C    8B 8C BE 00               MOV         CX,word ptr 0xbe[SI] 
2210    03 9C C0 00               ADD         BX,word ptr 0xc0[SI] 
2214    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2217    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
221A    9A 00 00 00 00            CALL        memcpy_ 
221F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2222    01 BC C0 00               ADD         word ptr 0xc0[SI],DI 
2226                          L$337:
2226    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2229    8B 84 C6 00               MOV         AX,word ptr 0xc6[SI] 
222D    2B 84 C4 00               SUB         AX,word ptr 0xc4[SI] 
2231    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
2235    75 2A                     JNE         L$341 
2237                          L$338:
2237    31 DB                     XOR         BX,BX 
2239    89 F0                     MOV         AX,SI 
223B    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
223E    E8 00 00                  CALL        void near TcpSocket::sendPureAck( bool ) 
2241    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Tcp::OurWindowReopened,0x0001 
2247    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Tcp::OurWindowReopened+0x2,0x0000 
224D                          L$339:
224D    89 F8                     MOV         AX,DI 
224F    89 EC                     MOV         SP,BP 
2251    5D                        POP         BP 
2252    5F                        POP         DI 
2253    5E                        POP         SI 
2254    CA 02 00                  RETF        0x0002 
2257                          L$340:
2257    31 C0                     XOR         AX,AX 
2259    89 EC                     MOV         SP,BP 
225B    5D                        POP         BP 
225C    5F                        POP         DI 
225D    5E                        POP         SI 
225E    CA 02 00                  RETF        0x0002 
2261                          L$341:
2261    EB 55                     JMP         L$343 
2263                          L$342:
2263    8B 84 C6 00               MOV         AX,word ptr 0xc6[SI] 
2267    89 46 F6                  MOV         word ptr -0xa[BP],AX 
226A    8B 84 C0 00               MOV         AX,word ptr 0xc0[SI] 
226E    29 46 F6                  SUB         word ptr -0xa[BP],AX 
2271    FF 76 F6                  PUSH        word ptr -0xa[BP] 
2274    8B 9C BC 00               MOV         BX,word ptr 0xbc[SI] 
2278    8B 8C BE 00               MOV         CX,word ptr 0xbe[SI] 
227C    01 C3                     ADD         BX,AX 
227E    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2281    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
2284    9A 00 00 00 00            CALL        memcpy_ 
2289    89 F8                     MOV         AX,DI 
228B    2B 46 F6                  SUB         AX,word ptr -0xa[BP] 
228E    89 46 F4                  MOV         word ptr -0xc[BP],AX 
2291    50                        PUSH        AX 
2292    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2295    8B 9C BC 00               MOV         BX,word ptr 0xbc[SI] 
2299    8B 8C BE 00               MOV         CX,word ptr 0xbe[SI] 
229D    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
22A0    03 46 F6                  ADD         AX,word ptr -0xa[BP] 
22A3    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
22A6    9A 00 00 00 00            CALL        memcpy_ 
22AB    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
22AE    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
22B1    89 84 C0 00               MOV         word ptr 0xc0[SI],AX 
22B5    E9 6E FF                  JMP         L$337 
22B8                          L$343:
22B8    8B 9C C6 00               MOV         BX,word ptr 0xc6[SI] 
22BC    D1 EB                     SHR         BX,0x01 
22BE    3B 5E F8                  CMP         BX,word ptr -0x8[BP] 
22C1    76 8A                     JBE         L$339 
22C3    39 D8                     CMP         AX,BX 
22C5    72 03                     JB          L$344 
22C7    E9 6D FF                  JMP         L$338 
22CA                          L$344:
22CA    89 F8                     MOV         AX,DI 
22CC    89 EC                     MOV         SP,BP 
22CE    5D                        POP         BP 
22CF    5F                        POP         DI 
22D0    5E                        POP         SI 
22D1    CA 02 00                  RETF        0x0002 

Routine Size: 416 bytes,    Routine Base: tcp_TEXT + 2134

22D4                          short far TcpSocket::send( char unsigned far *, short unsigned ):
22D4    56                        PUSH        SI 
22D5    57                        PUSH        DI 
22D6    55                        PUSH        BP 
22D7    89 E5                     MOV         BP,SP 
22D9    83 EC 0C                  SUB         SP,0x000c 
22DC    89 C6                     MOV         SI,AX 
22DE    89 56 FE                  MOV         word ptr -0x2[BP],DX 
22E1    89 5E F4                  MOV         word ptr -0xc[BP],BX 
22E4    89 4E F6                  MOV         word ptr -0xa[BP],CX 
22E7    8E DA                     MOV         DS,DX 
22E9    80 7C 20 05               CMP         byte ptr 0x20[SI],0x05 
22ED    74 5E                     JE          L$349 
22EF    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
22F3    A8 20                     TEST        AL,0x20 
22F5    74 50                     JE          L$348 
22F7                          L$345:
22F7    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
22FD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2300    8A 5C 20                  MOV         BL,byte ptr 0x20[SI] 
2303    30 FF                     XOR         BH,BH 
2305    D1 E3                     SHL         BX,0x01 
2307    D1 E3                     SHL         BX,0x01 
2309    36 FF B7 02 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[]+0x2[BX] 
230E    36 FF B7 00 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[][BX] 
2313    FF 34                     PUSH        word ptr [SI] 
2315    FF 74 06                  PUSH        word ptr 0x6[SI] 
2318    8A 44 05                  MOV         AL,byte ptr 0x5[SI] 
231B    30 E4                     XOR         AH,AH 
231D    50                        PUSH        AX 
231E    8A 44 04                  MOV         AL,byte ptr 0x4[SI] 
2321    50                        PUSH        AX 
2322    8A 44 03                  MOV         AL,byte ptr 0x3[SI] 
2325    50                        PUSH        AX 
2326    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
2329    50                        PUSH        AX 
232A    1E                        PUSH        DS 
232B    56                        PUSH        SI 
232C    B8 00 00                  MOV         AX,tcp_DATA1 
232F    50                        PUSH        AX 
2330    B8 F0 09                  MOV         AX,offset L$452 
2333    50                        PUSH        AX 
2334    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
2339    83 C4 18                  ADD         SP,0x0018 
233C                          L$346:
233C    B8 FF FF                  MOV         AX,0xffff 
233F                          L$347:
233F    89 EC                     MOV         SP,BP 
2341    5D                        POP         BP 
2342    5F                        POP         DI 
2343    5E                        POP         SI 
2344    CA 02 00                  RETF        0x0002 
2347                          L$348:
2347    A8 01                     TEST        AL,0x01 
2349    75 AC                     JNE         L$345 
234B    EB EF                     JMP         L$346 
234D                          L$349:
234D    8B 44 28                  MOV         AX,word ptr 0x28[SI] 
2350    85 C0                     TEST        AX,AX 
2352    74 EB                     JE          L$347 
2354    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
2359                          L$350:
2359    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
235C    3B 46 0A                  CMP         AX,word ptr 0xa[BP] 
235F    72 03                     JB          L$352 
2361                          L$351:
2361    E9 96 00                  JMP         L$360 
2364                          L$352:
2364    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2367    89 F3                     MOV         BX,SI 
2369    83 C3 2A                  ADD         BX,0x002a 
236C    83 7F 04 04               CMP         word ptr 0x4[BX],0x0004 
2370    73 EF                     JAE         L$351 
2372    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far TcpBuffer::freeXmitBuffers 
2376    84 C0                     TEST        AL,AL 
2378    74 71                     JE          L$357 
237A    36 FE 0E 00 00            DEC         byte ptr SS:char unsigned far TcpBuffer::freeXmitBuffers 
237F    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far TcpBuffer::freeXmitBuffers 
2383    30 E4                     XOR         AH,AH 
2385    89 C7                     MOV         DI,AX 
2387    D1 E7                     SHL         DI,0x01 
2389    D1 E7                     SHL         DI,0x01 
238B    36 8B 9D 00 00            MOV         BX,word ptr SS:TcpBuffer far * far TcpBuffer::xmitBuffers[][DI] 
2390    36 8B 85 02 00            MOV         AX,word ptr SS:TcpBuffer far * far TcpBuffer::xmitBuffers[]+0x2[DI] 
2395                          L$353:
2395    89 5E F8                  MOV         word ptr -0x8[BP],BX 
2398    89 46 FA                  MOV         word ptr -0x6[BP],AX 
239B    85 C0                     TEST        AX,AX 
239D    75 04                     JNE         L$354 
239F    85 DB                     TEST        BX,BX 
23A1    74 57                     JE          L$360 
23A3                          L$354:
23A3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
23A6    8B 44 26                  MOV         AX,word ptr 0x26[SI] 
23A9    3B 44 28                  CMP         AX,word ptr 0x28[SI] 
23AC    73 43                     JAE         L$358 
23AE    89 C3                     MOV         BX,AX 
23B0                          L$355:
23B0    89 DF                     MOV         DI,BX 
23B2    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
23B5    2B 46 FC                  SUB         AX,word ptr -0x4[BP] 
23B8    39 D8                     CMP         AX,BX 
23BA    72 3A                     JB          L$359 
23BC                          L$356:
23BC    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
23BF    05 4C 00                  ADD         AX,0x004c 
23C2    57                        PUSH        DI 
23C3    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
23C6    03 5E FC                  ADD         BX,word ptr -0x4[BP] 
23C9    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
23CC    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
23CF    9A 00 00 00 00            CALL        memcpy_ 
23D4    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
23D7    89 7F 04                  MOV         word ptr 0x4[BX],DI 
23DA    8C D9                     MOV         CX,DS 
23DC    89 F0                     MOV         AX,SI 
23DE    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
23E1    0E                        PUSH        CS 
23E2    E8 00 00                  CALL        short far TcpSocket::enqueue( TcpBuffer far * ) 
23E5    01 7E FC                  ADD         word ptr -0x4[BP],DI 
23E8    E9 6E FF                  JMP         L$350 
23EB                          L$357:
23EB    31 DB                     XOR         BX,BX 
23ED    30 E4                     XOR         AH,AH 
23EF    EB A4                     JMP         L$353 
23F1                          L$358:
23F1    8B 5C 28                  MOV         BX,word ptr 0x28[SI] 
23F4    EB BA                     JMP         L$355 
23F6                          L$359:
23F6    89 C7                     MOV         DI,AX 
23F8    EB C2                     JMP         L$356 
23FA                          L$360:
23FA    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
23FD    89 EC                     MOV         SP,BP 
23FF    5D                        POP         BP 
2400    5F                        POP         DI 
2401    5E                        POP         SI 
2402    CA 02 00                  RETF        0x0002 
2405    FC                        CLD         

Routine Size: 306 bytes,    Routine Base: tcp_TEXT + 22D4

2406                          void far Tcp::drivePackets2():
2406    53                        PUSH        BX 
2407    51                        PUSH        CX 
2408    52                        PUSH        DX 
2409    56                        PUSH        SI 
240A    57                        PUSH        DI 
240B    55                        PUSH        BP 
240C    89 E5                     MOV         BP,SP 
240E    83 EC 0C                  SUB         SP,0x000c 
2411    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
2415                          L$361:
2415    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far TcpSocketMgr::activeSockets 
2419    3A 46 FE                  CMP         AL,byte ptr -0x2[BP] 
241C    76 2E                     JBE         L$364 
241E    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
2421    30 E4                     XOR         AH,AH 
2423    89 C3                     MOV         BX,AX 
2425    D1 E3                     SHL         BX,0x01 
2427    D1 E3                     SHL         BX,0x01 
2429    36 8B BF 00 00            MOV         DI,word ptr SS:TcpSocket far * far TcpSocketMgr::socketTable[][BX] 
242E    36 8B 87 02 00            MOV         AX,word ptr SS:TcpSocket far * far TcpSocketMgr::socketTable[]+0x2[BX] 
2433    89 46 F4                  MOV         word ptr -0xc[BP],AX 
2436    8E D8                     MOV         DS,AX 
2438    83 7D 44 00               CMP         word ptr 0x44[DI],0x0000 
243C    75 14                     JNE         L$366 
243E                          L$362:
243E    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
2441    83 7D 2E 00               CMP         word ptr 0x2e[DI],0x0000 
2445    75 08                     JNE         L$365 
2447                          L$363:
2447    FE 46 FE                  INC         byte ptr -0x2[BP] 
244A    EB C9                     JMP         L$361 
244C                          L$364:
244C    E9 C0 00                  JMP         L$373 
244F                          L$365:
244F    E9 C5 01                  JMP         L$381 
2452                          L$366:
2452    89 FB                     MOV         BX,DI 
2454    83 C3 40                  ADD         BX,0x0040 
2457    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
245A    85 C0                     TEST        AX,AX 
245C    74 03                     JE          L$367 
245E    E9 B7 00                  JMP         L$374 
2461                          L$367:
2461    31 DB                     XOR         BX,BX 
2463    8E D8                     MOV         DS,AX 
2465                          L$368:
2465    89 DE                     MOV         SI,BX 
2467    8C 5E F6                  MOV         word ptr -0xa[BP],DS 
246A    36 8B 16 00 00            MOV         DX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
246F    36 A1 02 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
2473    3B 47 0E                  CMP         AX,word ptr 0xe[BX] 
2476    77 07                     JA          L$369 
2478    75 C4                     JNE         L$362 
247A    3B 57 0C                  CMP         DX,word ptr 0xc[BX] 
247D    76 BF                     JBE         L$362 
247F                          L$369:
247F    80 7F 10 0A               CMP         byte ptr 0x10[BX],0x0a 
2483    77 03                     JA          L$370 
2485    E9 A7 00                  JMP         L$376 
2488                          L$370:
2488    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
248C    A8 20                     TEST        AL,0x20 
248E    75 03                     JNE         L$371 
2490    E9 95 00                  JMP         L$375 
2493                          L$371:
2493    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
2499    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
249C    8B 44 40                  MOV         AX,word ptr 0x40[SI] 
249F    8B 5C 42                  MOV         BX,word ptr 0x42[SI] 
24A2    86 E0                     XCHG        AL,AH 
24A4    86 FB                     XCHG        BL,BH 
24A6    93                        XCHG        AX,BX 
24A7    53                        PUSH        BX 
24A8    50                        PUSH        AX 
24A9    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
24AC    8B 44 3C                  MOV         AX,word ptr 0x3c[SI] 
24AF    8B 5C 3E                  MOV         BX,word ptr 0x3e[SI] 
24B2    86 E0                     XCHG        AL,AH 
24B4    86 FB                     XCHG        BL,BH 
24B6    93                        XCHG        AX,BX 
24B7    53                        PUSH        BX 
24B8    50                        PUSH        AX 
24B9    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
24BC    8A 44 10                  MOV         AL,byte ptr 0x10[SI] 
24BF    30 E4                     XOR         AH,AH 
24C1    50                        PUSH        AX 
24C2    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
24C5    8A 45 20                  MOV         AL,byte ptr 0x20[DI] 
24C8    89 C3                     MOV         BX,AX 
24CA    D1 E3                     SHL         BX,0x01 
24CC    D1 E3                     SHL         BX,0x01 
24CE    36 FF B7 02 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[]+0x2[BX] 
24D3    36 FF B7 00 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[][BX] 
24D8    FF 35                     PUSH        word ptr [DI] 
24DA    FF 75 06                  PUSH        word ptr 0x6[DI] 
24DD    8A 45 05                  MOV         AL,byte ptr 0x5[DI] 
24E0    50                        PUSH        AX 
24E1    8A 45 04                  MOV         AL,byte ptr 0x4[DI] 
24E4    50                        PUSH        AX 
24E5    8A 45 03                  MOV         AL,byte ptr 0x3[DI] 
24E8    50                        PUSH        AX 
24E9    8A 45 02                  MOV         AL,byte ptr 0x2[DI] 
24EC    50                        PUSH        AX 
24ED    1E                        PUSH        DS 
24EE    57                        PUSH        DI 
24EF    B8 00 00                  MOV         AX,tcp_DATA1 
24F2    50                        PUSH        AX 
24F3    B8 35 0A                  MOV         AX,offset L$453 
24F6    50                        PUSH        AX 
24F7    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
24FC    83 C4 22                  ADD         SP,0x0022 
24FF                          L$372:
24FF    89 F8                     MOV         AX,DI 
2501    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
2504    0E                        PUSH        CS 
2505    E8 00 00                  CALL        void far TcpSocket::destroy() 
2508    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
250B    C6 45 23 04               MOV         byte ptr 0x23[DI],0x04 
250F                          L$373:
250F    89 EC                     MOV         SP,BP 
2511    5D                        POP         BP 
2512    5F                        POP         DI 
2513    5E                        POP         SI 
2514    5A                        POP         DX 
2515    59                        POP         CX 
2516    5B                        POP         BX 
2517    CB                        RETF        
2518                          L$374:
2518    8B 07                     MOV         AX,word ptr [BX] 
251A    D1 E0                     SHL         AX,0x01 
251C    D1 E0                     SHL         AX,0x01 
251E    89 DE                     MOV         SI,BX 
2520    01 C6                     ADD         SI,AX 
2522    C5 5C 06                  LDS         BX,dword ptr 0x6[SI] 
2525    E9 3D FF                  JMP         L$368 
2528                          L$375:
2528    A8 01                     TEST        AL,0x01 
252A    74 D3                     JE          L$372 
252C    E9 64 FF                  JMP         L$371 
252F                          L$376:
252F    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
2532    D1 A5 CE 00               SHL         word ptr 0xce[DI],0x01 
2536    81 BD CE 00 B5 00         CMP         word ptr 0xce[DI],0x00b5 
253C    76 06                     JBE         L$377 
253E    C7 85 CE 00 B5 00         MOV         word ptr 0xce[DI],0x00b5 
2544                          L$377:
2544    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
2547    89 54 08                  MOV         word ptr 0x8[SI],DX 
254A    89 44 0A                  MOV         word ptr 0xa[SI],AX 
254D    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
2550    8B 9D D0 00               MOV         BX,word ptr 0xd0[DI] 
2554    D1 E3                     SHL         BX,0x01 
2556    D1 E3                     SHL         BX,0x01 
2558    03 9D CE 00               ADD         BX,word ptr 0xce[DI] 
255C    31 C9                     XOR         CX,CX 
255E    01 DA                     ADD         DX,BX 
2560    11 C8                     ADC         AX,CX 
2562    83 C2 02                  ADD         DX,0x0002 
2565    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
2568    89 54 0C                  MOV         word ptr 0xc[SI],DX 
256B    11 C8                     ADC         AX,CX 
256D    89 44 0E                  MOV         word ptr 0xe[SI],AX 
2570    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Tcp::Packets_Retransmitted,0x0001 
2576    36 11 0E 02 00            ADC         word ptr SS:long unsigned far Tcp::Packets_Retransmitted+0x2,CX 
257B    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
257F    A8 20                     TEST        AL,0x20 
2581    75 03                     JNE         L$378 
2583    E9 8A 00                  JMP         L$380 
2586                          L$378:
2586    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
258C    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
258F    FF B5 D0 00               PUSH        word ptr 0xd0[DI] 
2593    FF B5 CE 00               PUSH        word ptr 0xce[DI] 
2597    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
259A    8B 44 40                  MOV         AX,word ptr 0x40[SI] 
259D    8B 5C 42                  MOV         BX,word ptr 0x42[SI] 
25A0    86 E0                     XCHG        AL,AH 
25A2    86 FB                     XCHG        BL,BH 
25A4    93                        XCHG        AX,BX 
25A5    53                        PUSH        BX 
25A6    50                        PUSH        AX 
25A7    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
25AA    8B 44 3C                  MOV         AX,word ptr 0x3c[SI] 
25AD    8B 5C 3E                  MOV         BX,word ptr 0x3e[SI] 
25B0    86 E0                     XCHG        AL,AH 
25B2    86 FB                     XCHG        BL,BH 
25B4    93                        XCHG        AX,BX 
25B5    53                        PUSH        BX 
25B6    50                        PUSH        AX 
25B7    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
25BA    8A 44 10                  MOV         AL,byte ptr 0x10[SI] 
25BD    30 E4                     XOR         AH,AH 
25BF    50                        PUSH        AX 
25C0    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
25C3    8A 45 20                  MOV         AL,byte ptr 0x20[DI] 
25C6    89 C3                     MOV         BX,AX 
25C8    D1 E3                     SHL         BX,0x01 
25CA    D1 E3                     SHL         BX,0x01 
25CC    36 FF B7 02 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[]+0x2[BX] 
25D1    36 FF B7 00 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[][BX] 
25D6    FF 35                     PUSH        word ptr [DI] 
25D8    FF 75 06                  PUSH        word ptr 0x6[DI] 
25DB    8A 45 05                  MOV         AL,byte ptr 0x5[DI] 
25DE    50                        PUSH        AX 
25DF    8A 45 04                  MOV         AL,byte ptr 0x4[DI] 
25E2    50                        PUSH        AX 
25E3    8A 45 03                  MOV         AL,byte ptr 0x3[DI] 
25E6    50                        PUSH        AX 
25E7    8A 45 02                  MOV         AL,byte ptr 0x2[DI] 
25EA    50                        PUSH        AX 
25EB    1E                        PUSH        DS 
25EC    57                        PUSH        DI 
25ED    B8 00 00                  MOV         AX,tcp_DATA1 
25F0    50                        PUSH        AX 
25F1    B8 98 0A                  MOV         AX,offset L$454 
25F4    50                        PUSH        AX 
25F5    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
25FA    83 C4 26                  ADD         SP,0x0026 
25FD                          L$379:
25FD    89 F3                     MOV         BX,SI 
25FF    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
2602    89 F8                     MOV         AX,DI 
2604    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
2607    E8 00 00                  CALL        void near TcpSocket::resendPacket( TcpBuffer far * ) 
260A    FE 46 FE                  INC         byte ptr -0x2[BP] 
260D    E9 05 FE                  JMP         L$361 
2610                          L$380:
2610    A8 01                     TEST        AL,0x01 
2612    74 E9                     JE          L$379 
2614    E9 6F FF                  JMP         L$378 
2617                          L$381:
2617    89 FB                     MOV         BX,DI 
2619    83 C3 40                  ADD         BX,0x0040 
261C    83 7F 04 04               CMP         word ptr 0x4[BX],0x0004 
2620    72 03                     JB          L$383 
2622                          L$382:
2622    E9 22 FE                  JMP         L$363 
2625                          L$383:
2625    89 FE                     MOV         SI,DI 
2627    83 C6 2A                  ADD         SI,0x002a 
262A    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
262D    85 C0                     TEST        AX,AX 
262F    75 4B                     JNE         L$386 
2631    31 F6                     XOR         SI,SI 
2633                          L$384:
2633    89 46 FC                  MOV         word ptr -0x4[BP],AX 
2636    89 76 F8                  MOV         word ptr -0x8[BP],SI 
2639    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
263C    89 46 FA                  MOV         word ptr -0x6[BP],AX 
263F    8E D8                     MOV         DS,AX 
2641    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
2644    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
2647    3B 45 28                  CMP         AX,word ptr 0x28[DI] 
264A    76 42                     JBE         L$387 
264C    36 8B 16 00 00            MOV         DX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
2651    36 A1 02 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
2655    89 D1                     MOV         CX,DX 
2657    2B 4D 18                  SUB         CX,word ptr 0x18[DI] 
265A    89 C3                     MOV         BX,AX 
265C    1B 5D 1A                  SBB         BX,word ptr 0x1a[DI] 
265F    75 05                     JNE         L$385 
2661    83 F9 12                  CMP         CX,0x0012 
2664    76 BC                     JBE         L$382 
2666                          L$385:
2666    89 55 18                  MOV         word ptr 0x18[DI],DX 
2669    89 45 1A                  MOV         word ptr 0x1a[DI],AX 
266C    BB 01 00                  MOV         BX,0x0001 
266F    89 F8                     MOV         AX,DI 
2671    8C DA                     MOV         DX,DS 
2673    E8 00 00                  CALL        void near TcpSocket::sendPureAck( bool ) 
2676    FE 46 FE                  INC         byte ptr -0x2[BP] 
2679    E9 99 FD                  JMP         L$361 
267C                          L$386:
267C    8B 04                     MOV         AX,word ptr [SI] 
267E    D1 E0                     SHL         AX,0x01 
2680    D1 E0                     SHL         AX,0x01 
2682    89 F3                     MOV         BX,SI 
2684    01 C3                     ADD         BX,AX 
2686    8B 77 06                  MOV         SI,word ptr 0x6[BX] 
2689    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
268C    EB A5                     JMP         L$384 
268E                          L$387:
268E    89 F3                     MOV         BX,SI 
2690    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
2693    89 F8                     MOV         AX,DI 
2695    8C DA                     MOV         DX,DS 
2697    E8 00 00                  CALL        char signed near TcpSocket::sendPacket( TcpBuffer far * ) 
269A    84 C0                     TEST        AL,AL 
269C    75 84                     JNE         L$382 
269E    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
26A1    FE 44 10                  INC         byte ptr 0x10[SI] 
26A4    36 8B 1E 00 00            MOV         BX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
26A9    36 A1 02 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
26AD    89 5C 08                  MOV         word ptr 0x8[SI],BX 
26B0    89 44 0A                  MOV         word ptr 0xa[SI],AX 
26B3    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
26B6    8B 85 D0 00               MOV         AX,word ptr 0xd0[DI] 
26BA    D1 E0                     SHL         AX,0x01 
26BC    D1 E0                     SHL         AX,0x01 
26BE    03 85 CE 00               ADD         AX,word ptr 0xce[DI] 
26C2    31 DB                     XOR         BX,BX 
26C4    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
26C7    03 44 08                  ADD         AX,word ptr 0x8[SI] 
26CA    13 5C 0A                  ADC         BX,word ptr 0xa[SI] 
26CD    05 02 00                  ADD         AX,0x0002 
26D0    89 44 0C                  MOV         word ptr 0xc[SI],AX 
26D3    83 D3 00                  ADC         BX,0x0000 
26D6    89 5C 0E                  MOV         word ptr 0xe[SI],BX 
26D9    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
26DC    89 FE                     MOV         SI,DI 
26DE    83 C6 2A                  ADD         SI,0x002a 
26E1    83 7C 04 00               CMP         word ptr 0x4[SI],0x0000 
26E5    75 3C                     JNE         L$390 
26E7                          L$388:
26E7    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
26EA    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
26ED    25 01 00                  AND         AX,0x0001 
26F0    36 FF 0E 00 00            DEC         word ptr SS:short unsigned far Tcp::Pending_Outgoing 
26F5    3D 01 00                  CMP         AX,0x0001 
26F8    75 37                     JNE         L$391 
26FA    80 7F 13 00               CMP         byte ptr 0x13[BX],0x00 
26FE    75 03                     JNE         L$389 
2700    E9 3B FD                  JMP         L$362 
2703                          L$389:
2703    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far TcpBuffer::freeXmitBuffers 
2707    89 C3                     MOV         BX,AX 
2709    D1 E3                     SHL         BX,0x01 
270B    D1 E3                     SHL         BX,0x01 
270D    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
2710    36 89 B7 00 00            MOV         word ptr SS:TcpBuffer far * far TcpBuffer::xmitBuffers[][BX],SI 
2715    36 8C 9F 02 00            MOV         word ptr SS:TcpBuffer far * far TcpBuffer::xmitBuffers[]+0x2[BX],DS 
271A    FE C0                     INC         AL 
271C    36 A2 00 00               MOV         byte ptr SS:char unsigned far TcpBuffer::freeXmitBuffers,AL 
2720    E9 1B FD                  JMP         L$362 
2723                          L$390:
2723    FF 04                     INC         word ptr [SI] 
2725    C6 44 01 00               MOV         byte ptr 0x1[SI],0x00 
2729    80 24 03                  AND         byte ptr [SI],0x03 
272C    FF 4C 04                  DEC         word ptr 0x4[SI] 
272F    EB B6                     JMP         L$388 
2731                          L$391:
2731    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
2734    89 FE                     MOV         SI,DI 
2736    83 C6 40                  ADD         SI,0x0040 
2739    83 7C 04 04               CMP         word ptr 0x4[SI],0x0004 
273D    75 08                     JNE         L$392 
273F    36 FF 06 00 00            INC         word ptr SS:short unsigned far Tcp::Pending_Sent 
2744    E9 F7 FC                  JMP         L$362 
2747                          L$392:
2747    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
274A    D1 E0                     SHL         AX,0x01 
274C    D1 E0                     SHL         AX,0x01 
274E    89 F3                     MOV         BX,SI 
2750    01 C3                     ADD         BX,AX 
2752    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
2755    89 47 06                  MOV         word ptr 0x6[BX],AX 
2758    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
275B    89 47 08                  MOV         word ptr 0x8[BX],AX 
275E    FF 44 02                  INC         word ptr 0x2[SI] 
2761    C6 44 03 00               MOV         byte ptr 0x3[SI],0x00 
2765    80 64 02 03               AND         byte ptr 0x2[SI],0x03 
2769    FF 44 04                  INC         word ptr 0x4[SI] 
276C    36 FF 06 00 00            INC         word ptr SS:short unsigned far Tcp::Pending_Sent 
2771    E9 CA FC                  JMP         L$362 

Routine Size: 878 bytes,    Routine Base: tcp_TEXT + 2406

2774                          short unsigned near TcpHeader::readMSS( TcpHeader far * ):
2774    53                        PUSH        BX 
2775    51                        PUSH        CX 
2776    56                        PUSH        SI 
2777    57                        PUSH        DI 
2778    89 C3                     MOV         BX,AX 
277A    8E DA                     MOV         DS,DX 
277C    B8 18 02                  MOV         AX,0x0218 
277F    8A 57 0C                  MOV         DL,byte ptr 0xc[BX] 
2782    30 F6                     XOR         DH,DH 
2784    D1 FA                     SAR         DX,0x01 
2786    D1 FA                     SAR         DX,0x01 
2788    80 FA 14                  CMP         DL,0x14 
278B    75 03                     JNE         L$394 
278D                          L$393:
278D    E9 F0 E2                  JMP         L$105 
2790                          L$394:
2790    30 F6                     XOR         DH,DH 
2792    8C D9                     MOV         CX,DS 
2794    89 DE                     MOV         SI,BX 
2796    01 D6                     ADD         SI,DX 
2798    8C DF                     MOV         DI,DS 
279A    83 C3 14                  ADD         BX,0x0014 
279D    8E DF                     MOV         DS,DI 
279F                          L$395:
279F    39 CF                     CMP         DI,CX 
27A1    75 04                     JNE         L$396 
27A3    39 F3                     CMP         BX,SI 
27A5    74 E6                     JE          L$393 
27A7                          L$396:
27A7    80 3F 00                  CMP         byte ptr [BX],0x00 
27AA    74 E1                     JE          L$393 
27AC    80 3F 01                  CMP         byte ptr [BX],0x01 
27AF    75 03                     JNE         L$397 
27B1    43                        INC         BX 
27B2    EB EB                     JMP         L$395 
27B4                          L$397:
27B4    80 3F 02                  CMP         byte ptr [BX],0x02 
27B7    75 0B                     JNE         L$398 
27B9    8A 67 02                  MOV         AH,byte ptr 0x2[BX] 
27BC    8A 47 03                  MOV         AL,byte ptr 0x3[BX] 
27BF    83 C3 04                  ADD         BX,0x0004 
27C2    EB DB                     JMP         L$395 
27C4                          L$398:
27C4    8A 57 01                  MOV         DL,byte ptr 0x1[BX] 
27C7    30 F6                     XOR         DH,DH 
27C9    01 D3                     ADD         BX,DX 
27CB    EB D2                     JMP         L$395 

Routine Size: 89 bytes,    Routine Base: tcp_TEXT + 2774

No disassembly errors

List of external references

SYMBOL
-------
__U4D			0585 
_ip_p_chksum		1050 134E 1540 
char far * far TcpSocket::StateDesc[]
			03E6 03EB 06A3 06A8 06F1 06F6 0759 075E 08FE 0903 0B85 0B8A 113E 1143 1979 197E 1C92 1C97 1D0D 1D12 1DEB 1DF0 217A 217F 230C 2311 24D1 24D6 25CF 25D4 
char far Trace_Severity	007D 00D2 02C9 0337 03D4 0690 08EB 0B73 0BDA 123D 13EE 144B 1556 1967 1BFC 1C80 1DD9 2168 22FA 2496 2589 
char signed far IpHeader::setDestEth( char unsigned far * )
			10D2 1166 1399 
char signed far TcpSocket::isCloseDone()
			07D7 
char signed far TcpSocketMgr::freeSocket( TcpSocket far * )
			0AFD 
char signed near TcpSocket::addToRcvBuf( char unsigned far *, short unsigned )
			1DC8 
char signed near TcpSocket::closeLocal()
			062D 063A 07CF 087B 08A8 
char signed near TcpSocket::connect2( short unsigned, char unsigned far *, short unsigned )
			04B5 05E5 
char signed near TcpSocket::sendPacket( TcpBuffer far * )
			149B 2698 
char unsigned const far Eth::Eth_Broadcast[]
			0269 026F 0276 10AA 10B4 10BE 
char unsigned far Buffer_first
			04D1 07E2 
char unsigned far Buffer_next
			04D6 07E7 
char unsigned far Ip::fragsInReassembly
			04F7 07F3 
char unsigned far mTCP_releaseTimesliceEnabled
			04EA 0852 
char unsigned far mTCP_sleepCallEnabled
			04E0 0848 
char unsigned far MyEthAddr[]
			107B 1085 108C 1373 137A 1381 
char unsigned far MyIpAddr[]
			1048 1346 1531 
char unsigned far TcpBuffer::allocatedXmitBuffers
			0067 010C 011A 
char unsigned far TcpBuffer::freeXmitBuffers
			0063 0111 0963 0991 0996 0C79 0C94 1F65 1F7D 2374 237D 2381 2705 271E 
char unsigned far TcpSocketMgr::activeSockets
			15C4 2417 
char unsigned far TcpSocketMgr::pendingAccepts
			1B0A 
fprintf_		0048 
free_			0179 0ABD 
int far Tcp::processPacketData( TcpSocket far *, short unsigned, char unsigned far *, IpHeader far *, TcpHeader far * )
			1AD4 
long unsigned far Tcp::ChecksumErrors
			0004 0009 158D 1593 
long unsigned far Tcp::OurWindowReopened
			14BB 14C1 2244 224A 
long unsigned far Tcp::Packets_DroppedNoSpace
			000E 0013 1CCB 1CD1 
long unsigned far Tcp::Packets_Received
			002C 0031 15B6 15BC 
long unsigned far Tcp::Packets_Retransmitted
			0022 0027 2573 2579 
long unsigned far Tcp::Packets_Sent
			0036 003B 0E0A 0E10 12F5 12FB 
long unsigned far Tcp::Packets_SeqOrAckError
			0018 001D 1BCA 1BD0 
long unsigned far Tcp::SentZeroWindowProbe
			1484 148A 
long unsigned volatile far Timer_CurrentTicks
			01E6 01EA 04C2 04C7 0567 0571 0598 059F 05A6 05AB 0822 0827 0882 0887 08C8 08CC 0C98 0C9D 16A0 16A5 1A36 1A3B 1E77 1E7B 246D 2471 264F 2653 26A7 26AB 
malloc_			00B1 030E 
memcpy_			209E 20F8 211C 221B 2285 22A7 23D0 
memset_			01AF 
rand_			01B4 01BB 
short far TcpSocket::enqueue( TcpBuffer far * )
			0492 0740 17B0 18A7 23E3 
short unsigned far Arp::pendingEntries
			0510 0800 
short unsigned far Tcp::Pending_Outgoing
			055A 0815 097B 0CDA 26F3 
short unsigned far Tcp::Pending_Sent
			0504 080D 098C 1F55 2742 276F 
short unsigned far TcpSocketMgr::MSS_to_advertise
			00A5 0B21 0F01 0FA6 1229 
short unsigned far Trace_Debugging
			0070 00C9 019D 02C1 032E 0375 038B 03C7 0448 052A 05B3 05F2 0663 0683 06DC 0717 078A 07C5 0871 08DE 0A8F 0B2B 0B6A 0BD1 0C48 0D3A 0DE9 0FE2 1177 11D7 1234 13E1 1432 154D 163A 176A 17DC 1846 18B7 1957 1AA3 1BEF 1C77 1CFB 1DD0 1E42 1EFE 1F24 2070 215F 21D5 22F1 248A 257D 
short unsigned near TcpHeader::readMSS( TcpHeader far * )
			0B15 
TcpBuffer far * far TcpBuffer::xmitBuffers[]
			0144 0149 014E 09D9 09DE 0A2E 0A33 0C89 0C8E 1F72 1F77 238E 2393 2713 2718 
TcpSocket far * far TcpSocketMgr::socketTable[]
			15D7 242C 2431 
void far * far TcpBuffer::xmitBuffersMemPtr
			0102 0107 0167 016C 
void far Arp::driveArp2()
			0516 0806 
void far Buffer_free( char unsigned const far * )
			09B0 0A76 159D 1AFB 
void far Ip::purgeOverdue()
			04FD 07F9 
void far IpHeader::set( char unsigned, char unsigned const far *, short unsigned, char unsigned, short unsigned )
			0D70 1075 136D 
void far Packet_process_internal()
			0551 07EC 
void far Packet_send_pkt( void far *, short unsigned )
			0D7F 10F0 13C5 
void far Tcp::drivePackets2()
			050B 081C 
void far TcpSocket::destroy()
			0932 0946 178C 2506 
void far TcpSocket::reinit()
			0188 
void far TcpSocketMgr::makeActive( TcpSocket far * )
			0441 
void far TcpSocketMgr::makeInactive( TcpSocket far * )
			0AA6 
void far Trace_tprintf( char far *, ... )
			0090 00DE 02A2 02F1 035E 039F 040F 0472 053E 05C5 0619 06CA 0701 0725 076B 079B 083C 089C 0925 0AEF 0B48 0B97 0BEF 0C56 0DB3 100E 1150 1185 11E5 1271 1421 1459 1583 164B 1778 17EA 1854 18CB 19A2 1AB1 1C24 1CBD 1D36 1F1A 1F3D 1F94 20CC 21A3 21ED 2335 24F8 25F6 
void near Tcp::process2( char unsigned far *, IpHeader far *, TcpHeader far *, TcpSocket far * )
			166E 
void near TcpSocket::clearQueues()
			0A99 1890 1B40 
void near TcpSocket::removeSentPackets( long unsigned )
			1810 1A55 
void near TcpSocket::resendPacket( TcpBuffer far * )
			2608 
void near TcpSocket::sendPureAck( bool )
			14B6 1BBD 223F 2674 
void near TcpSocket::sendResetPacket( IpHeader far *, TcpHeader far *, short unsigned )
			1635 1800 1B51 
void near TcpSocket::setMaxEnqueueSize( TcpHeader far * )
			1835 187E 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA WORD USE16 0000003C bytes
0000                          char far * far TcpSocket::StateDesc[]:
0000    FC 0A 00 00                                     DD	L$455
0004    FF 0A 00 00                                     DD	L$456
0008    06 0B 00 00                                     DD	L$457
000C    0D 0B 00 00                                     DD	L$458
0010    16 0B 00 00                                     DD	L$459
0014    21 0B 00 00                                     DD	L$460
0018    2D 0B 00 00                                     DD	L$461
001C    38 0B 00 00                                     DD	L$462
0020    41 0B 00 00                                     DD	L$463
0024    4C 0B 00 00                                     DD	L$464
0028    57 0B 00 00                                     DD	L$465
002C    5F 0B 00 00                                     DD	L$466
0030    69 0B 00 00                                     DD	L$467
0034    75 0B 00 00                                     DD	L$468
0038    82 0B 00 00                                     DD	L$469

Segment: _BSS PARA USE16 00000052 bytes
0000                          long unsigned far Tcp::Packets_Sent:
0004                          long unsigned far Tcp::Packets_Received:
0008                          long unsigned far Tcp::Packets_Retransmitted:
000C                          long unsigned far Tcp::Packets_SeqOrAckError:
0010                          long unsigned far Tcp::Packets_DroppedNoSpace:
0014                          long unsigned far Tcp::OurWindowReopened:
0018                          long unsigned far Tcp::SentZeroWindowProbe:
001C                          long unsigned far Tcp::ChecksumErrors:
0020                          short unsigned far Tcp::Pending_Sent:
0022                          short unsigned far Tcp::Pending_Outgoing:
0024                          TcpBuffer far * far TcpBuffer::xmitBuffers[]:
004C                          char unsigned far TcpBuffer::freeXmitBuffers:
004D                          char unsigned far TcpBuffer::allocatedXmitBuffers:
004E                          void far * far TcpBuffer::xmitBuffersMemPtr:

BSS Size: 82 bytes

Segment: tcp_DATA1 BYTE USE16 00000B8E bytes
0000                          L$399:
0000    54 63 70 3A 20 53 65 6E 74 20 25 6C 75 20 52 63 Tcp: Sent %lu Rc
0010    76 64 20 25 6C 75 20 52 65 74 72 61 6E 73 20 25 vd %lu Retrans %
0020    6C 75 20 53 65 71 2F 41 63 6B 20 65 72 72 73 20 lu Seq/Ack errs 
0030    25 6C 75 20 44 72 6F 70 70 65 64 20 25 6C 75 0A %lu Dropped %lu.
0040    20 20 20 20 20 43 68 65 63 6B 73 75 6D 20 65 72      Checksum er
0050    72 73 20 25 6C 75 0A 00                         rs %lu..
0058                          L$400:
0058    54 63 70 3A 20 54 63 70 42 75 66 66 65 72 73 20 Tcp: TcpBuffers 
0068    70 61 72 6D 20 28 25 75 29 20 74 6F 6F 20 62 69 parm (%u) too bi
0078    67 2C 20 6C 69 6D 69 74 3D 25 75 3A 0A 00       g, limit=%u:..
0086                          L$401:
0086    54 63 70 3A 20 4D 65 6D 20 61 6C 6C 6F 63 20 65 Tcp: Mem alloc e
0096    72 72 20 6F 6E 20 54 63 70 42 75 66 66 65 72 73 rr on TcpBuffers
00A6    0A 00                                           ..
00A8                          L$402:
00A8    54 63 70 3A 20 28 25 30 38 6C 78 29 20 52 65 2D Tcp: (%08lx) Re-
00B8    69 6E 69 74 0A 00                               init..
00BE                          L$403:
00BE    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
00CE    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
00DE    20 42 61 64 20 72 65 63 76 42 75 66 66 65 72 53  Bad recvBufferS
00EE    69 7A 65 20 73 70 65 63 69 66 69 65 64 3A 20 25 ize specified: %
00FE    75 0A 00                                        u..
0101                          L$404:
0101    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
0111    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
0121    20 46 61 69 6C 65 64 20 74 6F 20 61 6C 6C 6F 63  Failed to alloc
0131    61 74 65 20 72 63 76 62 75 66 0A 00             ate rcvbuf..
013D                          L$405:
013D    54 63 70 3A 20 28 25 30 38 6C 78 29 20 52 65 63 Tcp: (%08lx) Rec
014D    76 20 62 75 66 66 65 72 20 73 65 74 20 74 6F 20 v buffer set to 
015D    25 75 0A 00                                     %u..
0161                          L$406:
0161    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
0171    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
0181    20 54 72 69 65 64 20 74 6F 20 63 6F 6E 6E 65 63  Tried to connec
0191    74 20 77 69 74 68 20 61 20 6E 6F 6E 20 43 4C 4F t with a non CLO
01A1    53 45 44 20 73 6F 63 6B 65 74 20 28 25 73 29 0A SED socket (%s).
01B1    00                                              .
01B2                          L$407:
01B2    54 63 70 3A 20 28 25 30 38 6C 78 29 20 43 6F 6E Tcp: (%08lx) Con
01C2    6E 65 63 74 69 6E 67 20 74 6F 20 25 64 2E 25 64 necting to %d.%d
01D2    2E 25 64 2E 25 64 3A 25 75 20 66 72 6F 6D 20 70 .%d.%d:%u from p
01E2    6F 72 74 20 25 75 0A 00                         ort %u..
01EA                          L$408:
01EA    54 63 70 3A 20 28 25 30 38 6C 78 29 20 43 6F 6E Tcp: (%08lx) Con
01FA    6E 65 63 74 65 64 0A 00                         nected..
0202                          L$409:
0202    54 63 70 3A 20 28 25 30 38 6C 78 29 20 54 69 6D Tcp: (%08lx) Tim
0212    65 6F 75 74 0A 00                               eout..
0218                          L$410:
0218    54 63 70 3A 20 28 25 30 38 6C 78 29 20 53 68 75 Tcp: (%08lx) Shu
0228    74 64 6F 77 6E 3D 25 64 0A 00                   tdown=%d..
0232                          L$411:
0232    54 63 70 3A 20 28 25 30 38 6C 78 29 20 63 6C 6F Tcp: (%08lx) clo
0242    73 65 4C 6F 63 61 6C 3A 20 53 74 61 74 65 20 77 seLocal: State w
0252    61 73 20 25 73 0A 00                            as %s..
0259                          L$412:
0259    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
0269    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
0279    20 53 68 6F 75 6C 64 20 6E 6F 74 20 63 6C 6F 73  Should not clos
0289    65 20 61 20 73 6F 63 6B 65 74 20 69 6E 20 73 74 e a socket in st
0299    61 74 65 20 25 73 0A 00                         ate %s..
02A1                          L$413:
02A1    20 20 20 20 20 63 6C 6F 73 65 4C 6F 63 61 6C 3A      closeLocal:
02B1    20 53 74 61 74 65 20 69 73 20 6E 6F 77 20 25 73  State is now %s
02C1    0A 00                                           ..
02C3                          L$414:
02C3    20 20 20 20 20 45 6E 71 75 65 75 69 6E 67 20 73      Enqueuing s
02D3    74 61 6E 64 61 6C 6F 6E 65 20 46 49 4E 20 70 6B tandalone FIN pk
02E3    74 0A 00                                        t..
02E6                          L$415:
02E6    20 20 20 20 20 50 69 67 67 79 62 61 63 6B 69 6E      Piggybackin
02F6    67 20 46 49 4E 20 28 25 64 20 6F 75 74 67 6F 69 g FIN (%d outgoi
0306    6E 67 20 70 6B 74 73 29 0A 00                   ng pkts)..
0310                          L$416:
0310    54 63 70 3A 20 28 25 30 38 6C 78 29 20 43 6C 6F Tcp: (%08lx) Clo
0320    73 65 20 28 62 6C 6F 63 6B 69 6E 67 29 0A 00    se (blocking)..
032F                          L$417:
032F    54 63 70 3A 20 28 25 30 38 6C 78 29 20 43 6C 6F Tcp: (%08lx) Clo
033F    73 65 20 28 6E 6F 6E 62 6C 6F 63 6B 69 6E 67 29 se (nonblocking)
034F    0A 00                                           ..
0351                          L$418:
0351    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
0361    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
0371    20 54 69 6D 65 6F 75 74 20 77 61 69 74 69 6E 67  Timeout waiting
0381    20 66 6F 72 20 63 6C 6F 73 65 2C 20 53 74 61 74  for close, Stat
0391    65 20 3D 20 25 73 0A 00                         e = %s..
0399                          L$419:
0399    54 63 70 3A 20 28 25 30 38 6C 78 29 20 44 65 73 Tcp: (%08lx) Des
03A9    74 72 6F 79 20 20 20 46 69 6E 61 6C 20 53 52 54 troy   Final SRT
03B9    54 3A 20 28 25 75 2C 20 25 75 29 0A 00          T: (%u, %u)..
03C6                          L$420:
03C6    54 63 70 3A 20 28 25 30 38 6C 78 29 20 52 65 6D Tcp: (%08lx) Rem
03D6    6F 74 65 20 4D 53 53 3D 25 75 0A 00             ote MSS=%u..
03E2                          L$421:
03E2    54 63 70 3A 20 28 25 30 38 6C 78 29 20 54 72 69 Tcp: (%08lx) Tri
03F2    65 64 20 74 6F 20 65 6E 71 75 65 75 65 20 61 20 ed to enqueue a 
0402    70 61 63 6B 65 74 20 77 68 69 6C 65 20 69 6E 20 packet while in 
0412    73 74 61 74 65 20 25 73 0A 00                   state %s..
041C                          L$422:
041C    54 63 70 3A 20 28 25 30 38 6C 78 29 20 54 72 69 Tcp: (%08lx) Tri
042C    65 64 20 74 6F 20 65 6E 71 75 65 75 65 20 6F 76 ed to enqueue ov
043C    65 72 73 69 7A 65 64 20 73 65 67 6D 65 6E 74 2C ersized segment,
044C    20 6C 65 6E 3D 25 64 0A 00                       len=%d..
0455                          L$423:
0455    54 63 70 3A 20 45 6E 71 75 65 75 65 3A 20 50 69 Tcp: Enqueue: Pi
0465    67 67 79 62 61 63 6B 69 6E 67 20 6F 6E 20 65 78 ggybacking on ex
0475    69 73 74 69 6E 67 20 41 43 4B 0A 00             isting ACK..
0481                          L$424:
0481    54 63 70 3A 20 28 25 30 38 6C 78 29 20 52 65 73 Tcp: (%08lx) Res
0491    65 6E 64 3A 20 42 75 66 3D 25 30 38 6C 78 20 53 end: Buf=%08lx S
04A1    65 71 3D 25 30 38 6C 78 20 54 72 69 65 73 3D 25 eq=%08lx Tries=%
04B1    75 0A 00                                        u..
04B4                          L$425:
04B4    54 63 70 3A 20 28 25 30 38 6C 78 29 20 53 65 6E Tcp: (%08lx) Sen
04C4    64 3A 20 53 74 61 74 65 3D 25 73 20 20 42 75 66 d: State=%s  Buf
04D4    3D 25 30 38 6C 78 20 44 61 74 61 4C 65 6E 3D 25 =%08lx DataLen=%
04E4    75 20 20 52 6D 74 57 69 6E 3D 25 75 0A 00       u  RmtWin=%u..
04F2                          L$426:
04F2    20 20 20 20 20 41 72 70 20 73 61 74 69 73 66 69      Arp satisfi
0502    65 64 0A 00                                     ed..
0506                          L$427:
0506    20 20 20 20 20 53 65 74 20 46 49 4E 20 62 69 74      Set FIN bit
0516    20 6F 6E 20 6C 61 73 74 20 70 61 63 6B 65 74 0A  on last packet.
0526    00                                              .
0527                          L$428:
0527    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
0537    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
0547    20 53 65 6E 74 20 25 75 20 62 79 74 65 73 20 77  Sent %u bytes w
0557    68 65 6E 20 77 69 6E 64 6F 77 20 77 61 73 20 25 hen window was %
0567    75 0A 00                                        u..
056A                          L$429:
056A    20 20 20 20 20 53 65 71 3D 25 30 38 6C 78 20 20      Seq=%08lx  
057A    41 63 6B 3D 25 30 38 6C 78 20 20 4D 79 57 69 6E Ack=%08lx  MyWin
058A    3D 25 75 0A 00                                  =%u..
058F                          L$430:
058F    70 72 6F 62 65 00                               probe.
0595                          L$431:
0595    65 6D 70 74 79 20 61 63 6B 00                   empty ack.
059F                          L$432:
059F    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
05AF    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
05BF    20 53 65 6E 64 69 6E 67 20 25 73 0A 00           Sending %s..
05CC                          L$433:
05CC    54 63 70 3A 20 28 25 30 38 6C 78 29 20 42 61 64 Tcp: (%08lx) Bad
05DC    6E 65 73 73 3A 20 74 72 69 65 64 20 74 6F 20 73 ness: tried to s
05EC    65 6E 64 50 75 72 65 41 63 6B 20 69 6E 20 6E 6F endPureAck in no
05FC    6E 2D 45 53 54 20 73 74 61 74 65 0A 00          n-EST state..
0609                          L$434:
0609    54 63 70 3A 20 42 61 64 20 63 68 6B 73 75 6D 20 Tcp: Bad chksum 
0619    66 72 6F 6D 20 25 64 2E 25 64 2E 25 64 2E 25 64 from %d.%d.%d.%d
0629    3A 25 75 20 74 6F 20 70 6F 72 74 20 25 75 20 6C :%u to port %u l
0639    65 6E 3A 20 25 75 0A 00                         en: %u..
0641                          L$435:
0641    54 63 70 3A 20 4E 6F 20 73 6F 63 6B 65 74 20 66 Tcp: No socket f
0651    6F 72 20 70 61 63 6B 65 74 2C 20 73 65 6E 74 20 or packet, sent 
0661    72 65 73 65 74 0A 00                            reset..
0668                          L$436:
0668    20 20 20 20 20 52 53 54 20 72 65 63 65 69 76 65      RST receive
0678    64 2C 20 67 6F 69 6E 67 20 74 6F 20 43 4C 4F 53 d, going to CLOS
0688    45 44 0A 00                                     ED..
068C                          L$437:
068C    20 20 20 20 20 42 61 64 20 41 43 4B 20 66 6F 72      Bad ACK for
069C    20 73 6F 63 6B 65 74 20 69 6E 20 53 59 4E 5F 53  socket in SYN_S
06AC    45 4E 54 3B 20 73 65 6E 74 20 72 65 73 65 74 0A ENT; sent reset.
06BC    00                                              .
06BD                          L$438:
06BD    20 20 20 20 20 53 69 6D 75 6C 74 61 6E 65 6F 75      Simultaneou
06CD    73 20 61 63 74 69 76 65 20 6F 70 65 6E 73 3B 20 s active opens; 
06DD    67 6F 69 6E 67 20 74 6F 20 53 59 4E 5F 52 45 43 going to SYN_REC
06ED    56 45 44 0A 00                                  VED..
06F2                          L$439:
06F2    20 20 20 20 20 4F 6C 64 65 73 74 20 75 6E 61 63      Oldest unac
0702    6B 65 64 20 73 65 71 3D 25 30 38 6C 78 0A 00    ked seq=%08lx..
0711                          L$440:
0711    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
0721    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
0731    20 53 6F 63 6B 65 74 20 72 65 63 65 69 76 65 64  Socket received
0741    20 72 65 73 65 74 20 69 6E 20 73 74 61 74 65 3A  reset in state:
0751    20 25 73 0A 00                                   %s..
0756                          L$441:
0756    20 20 20 20 20 53 6F 63 6B 65 74 20 6D 6F 76 65      Socket move
0766    64 20 74 6F 20 45 53 54 41 42 20 66 72 6F 6D 20 d to ESTAB from 
0776    53 59 4E 5F 52 45 43 56 45 44 0A 00             SYN_RECVED..
0782                          L$442:
0782    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
0792    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
07A2    20 52 65 73 74 72 69 63 74 69 6E 67 20 77 69 6E  Restricting win
07B2    64 6F 77 20 73 69 7A 65 0A 00                   dow size..
07BC                          L$443:
07BC    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
07CC    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
07DC    20 53 74 61 74 65 3A 20 25 73 20 53 48 55 54 5F  State: %s SHUT_
07EC    52 44 20 73 65 74 2C 20 74 6F 73 73 69 6E 67 20 RD set, tossing 
07FC    69 6E 63 6F 6D 69 6E 67 20 64 61 74 61 20 6C 65 incoming data le
080C    6E 20 25 75 0A 00                               n %u..
0812                          L$444:
0812    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
0822    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
0832    20 53 74 61 74 65 3A 20 25 73 20 44 72 6F 70 70  State: %s Dropp
0842    65 64 20 70 6B 74 3A 20 6E 6F 20 73 70 61 63 65 ed pkt: no space
0852    20 69 6E 20 72 69 6E 67 20 62 75 66 0A 00        in ring buf..
0860                          L$445:
0860    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
0870    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
0880    20 53 74 61 74 65 3A 20 25 73 20 44 72 6F 70 70  State: %s Dropp
0890    65 64 20 70 6B 74 3A 20 72 65 63 76 42 75 66 66 ed pkt: recvBuff
08A0    65 72 20 66 75 6C 6C 0A 00                      er full..
08A9                          L$446:
08A9    54 63 70 3A 20 28 25 30 38 6C 78 29 20 52 65 6D Tcp: (%08lx) Rem
08B9    6F 76 69 6E 67 20 73 65 6E 74 20 70 6B 74 73 20 oving sent pkts 
08C9    77 2F 20 73 65 71 6E 75 6D 20 3C 20 25 30 38 6C w/ seqnum < %08l
08D9    78 20 28 25 64 20 69 6E 20 71 75 65 75 65 29 0A x (%d in queue).
08E9    00                                              .
08EA                          L$447:
08EA    52 54 54 20 53 74 61 74 73 3A 20 28 25 30 38 6C RTT Stats: (%08l
08FA    78 29 20 52 54 54 3A 20 25 35 75 20 20 20 6E 65 x) RTT: %5u   ne
090A    77 53 52 54 54 3A 20 25 35 75 20 20 20 20 44 65 wSRTT: %5u    De
091A    76 3A 20 25 35 75 0A 00                         v: %5u..
0922                          L$448:
0922    20 20 20 20 20 52 65 6D 6F 76 69 6E 67 20 70 6B      Removing pk
0932    74 20 77 69 74 68 20 73 65 71 20 6E 75 6D 20 2B t with seq num +
0942    20 6C 65 6E 20 25 30 38 6C 78 2C 20 6C 65 6E 20  len %08lx, len 
0952    25 75 0A 00                                     %u..
0956                          L$449:
0956    54 63 70 3A 20 28 25 30 38 6C 78 29 20 41 64 64 Tcp: (%08lx) Add
0966    3A 20 52 63 76 42 75 66 45 6E 74 72 69 65 73 3D : RcvBufEntries=
0976    25 75 2C 20 41 64 64 69 6E 67 20 25 75 0A 00    %u, Adding %u..
0985                          L$450:
0985    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
0995    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
09A5    20 54 72 69 65 64 20 72 65 63 76 20 69 6E 20 73  Tried recv in s
09B5    74 61 74 65 20 25 73 0A 00                      tate %s..
09BE                          L$451:
09BE    54 63 70 3A 20 28 25 30 38 6C 78 29 20 52 65 63 Tcp: (%08lx) Rec
09CE    76 3A 20 52 63 76 42 75 66 45 6E 74 72 69 65 73 v: RcvBufEntries
09DE    3D 25 75 2C 20 72 65 6D 6F 76 69 6E 67 20 25 75 =%u, removing %u
09EE    0A 00                                           ..
09F0                          L$452:
09F0    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
0A00    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
0A10    20 54 72 69 65 64 20 74 6F 20 73 65 6E 64 20 61  Tried to send a
0A20    20 70 61 63 6B 65 74 20 77 68 69 6C 65 20 69 6E  packet while in
0A30    20 25 73 0A 00                                   %s..
0A35                          L$453:
0A35    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
0A45    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
0A55    20 53 74 61 74 65 3A 20 25 73 20 54 6F 6F 20 6D  State: %s Too m
0A65    61 6E 79 20 72 65 74 72 69 65 73 20 28 25 75 29 any retries (%u)
0A75    20 6F 6E 20 70 61 63 6B 65 74 20 28 53 45 51 3D  on packet (SEQ=
0A85    25 30 38 6C 78 2C 20 41 43 4B 3D 25 30 38 6C 78 %08lx, ACK=%08lx
0A95    29 0A 00                                        )..
0A98                          L$454:
0A98    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
0AA8    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
0AB8    20 53 74 61 74 65 3A 20 25 73 20 52 65 74 72 61  State: %s Retra
0AC8    6E 73 3A 20 54 72 69 65 73 3A 20 25 75 20 20 53 ns: Tries: %u  S
0AD8    45 51 3D 25 30 38 6C 78 20 20 41 43 4B 3D 25 30 EQ=%08lx  ACK=%0
0AE8    38 6C 78 20 20 53 52 54 54 20 28 25 75 2C 20 25 8lx  SRTT (%u, %
0AF8    75 29 0A 00                                     u)..
0AFC                          L$455:
0AFC    4E 41 00                                        NA.
0AFF                          L$456:
0AFF    43 4C 4F 53 45 44 00                            CLOSED.
0B06                          L$457:
0B06    4C 49 53 54 45 4E 00                            LISTEN.
0B0D                          L$458:
0B0D    53 59 4E 5F 53 45 4E 54 00                      SYN_SENT.
0B16                          L$459:
0B16    53 59 4E 5F 52 45 43 56 45 44 00                SYN_RECVED.
0B21                          L$460:
0B21    45 53 54 41 42 4C 49 53 48 45 44 00             ESTABLISHED.
0B2D                          L$461:
0B2D    43 4C 4F 53 45 5F 57 41 49 54 00                CLOSE_WAIT.
0B38                          L$462:
0B38    4C 41 53 54 5F 41 43 4B 00                      LAST_ACK.
0B41                          L$463:
0B41    46 49 4E 5F 57 41 49 54 5F 31 00                FIN_WAIT_1.
0B4C                          L$464:
0B4C    46 49 4E 5F 57 41 49 54 5F 32 00                FIN_WAIT_2.
0B57                          L$465:
0B57    43 4C 4F 53 49 4E 47 00                         CLOSING.
0B5F                          L$466:
0B5F    54 49 4D 45 5F 57 41 49 54 00                   TIME_WAIT.
0B69                          L$467:
0B69    46 49 4E 5F 57 41 49 54 5F 31 61 00             FIN_WAIT_1a.
0B75                          L$468:
0B75    43 4C 4F 53 45 5F 57 41 49 54 5F 61 00          CLOSE_WAIT_a.
0B82                          L$469:
0B82    46 49 4E 5F 57 41 49 54 5F 31 62 00             FIN_WAIT_1b.

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
char far * far TcpSocket::StateDesc[]
			_DATA			00000000
char signed far TcpBuffer::init( char unsigned )
			tcp_TEXT		00000052
char signed far TcpSocket::connect( short unsigned, char unsigned far *, short unsigned, long unsigned )
			tcp_TEXT		000004A0
char signed far TcpSocket::connectNonBlocking( short unsigned, char unsigned far *, short unsigned )
			tcp_TEXT		000005D8
char signed far TcpSocket::isCloseDone()
			tcp_TEXT		000008AE
char signed far TcpSocket::setRecvBuffer( short unsigned )
			tcp_TEXT		000002AC
char signed far TcpSocket::shutdown( char unsigned )
			tcp_TEXT		000005EC
char signed near TcpSocket::addToRcvBuf( char unsigned far *, short unsigned )
			tcp_TEXT		0000204C
char signed near TcpSocket::closeLocal()
			tcp_TEXT		00000656
char signed near TcpSocket::connect2( short unsigned, char unsigned far *, short unsigned )
			tcp_TEXT		000003AC
char signed near TcpSocket::sendPacket( TcpBuffer far * )
			tcp_TEXT		00000DD4
char unsigned far TcpBuffer::allocatedXmitBuffers
			_BSS			0000004D
char unsigned far TcpBuffer::freeXmitBuffers
			_BSS			0000004C
far TcpSocket::TcpSocket()
			tcp_TEXT		00000180
int far Tcp::processPacketData( TcpSocket far *, short unsigned, char unsigned far *, IpHeader far *, TcpHeader far * )
			tcp_TEXT		00001C2E
long unsigned far Tcp::ChecksumErrors
			_BSS			0000001C
long unsigned far Tcp::OurWindowReopened
			_BSS			00000014
long unsigned far Tcp::Packets_DroppedNoSpace
			_BSS			00000010
long unsigned far Tcp::Packets_Received
			_BSS			00000004
long unsigned far Tcp::Packets_Retransmitted
			_BSS			00000008
long unsigned far Tcp::Packets_Sent
			_BSS			00000000
long unsigned far Tcp::Packets_SeqOrAckError
			_BSS			0000000C
long unsigned far Tcp::SentZeroWindowProbe
			_BSS			00000018
short far TcpSocket::enqueue( TcpBuffer far * )
			tcp_TEXT		00000B52
short far TcpSocket::recv( char unsigned far *, short unsigned )
			tcp_TEXT		00002134
short far TcpSocket::send( char unsigned far *, short unsigned )
			tcp_TEXT		000022D4
short unsigned far Tcp::Pending_Outgoing
			_BSS			00000022
short unsigned far Tcp::Pending_Sent
			_BSS			00000020
short unsigned near TcpHeader::readMSS( TcpHeader far * )
			tcp_TEXT		00002774
TcpBuffer far * far TcpBuffer::xmitBuffers[]
			_BSS			00000024
void far * far TcpBuffer::xmitBuffersMemPtr
			_BSS			0000004E
void far Tcp::drivePackets2()
			tcp_TEXT		00002406
void far Tcp::dumpStats( __iobuf far * )
			tcp_TEXT		00000000
void far Tcp::process( char unsigned far *, IpHeader far * )
			tcp_TEXT		000014C8
void far TcpBuffer::stop()
			tcp_TEXT		00000164
void far TcpSocket::close()
			tcp_TEXT		000007B2
void far TcpSocket::closeNonblocking()
			tcp_TEXT		0000085E
void far TcpSocket::destroy()
			tcp_TEXT		00000A86
void far TcpSocket::reinit()
			tcp_TEXT		00000192
void far TcpSocket::sendWindowUpdateAck()
			tcp_TEXT		000014A4
void near Tcp::process2( char unsigned far *, IpHeader far *, TcpHeader far *, TcpSocket far * )
			tcp_TEXT		0000168C
void near TcpSocket::clearQueues()
			tcp_TEXT		00000956
void near TcpSocket::removeSentPackets( long unsigned )
			tcp_TEXT		00001E2C
void near TcpSocket::resendPacket( TcpBuffer far * )
			tcp_TEXT		00000D24
void near TcpSocket::sendPureAck( bool )
			tcp_TEXT		000013D2
void near TcpSocket::sendResetPacket( IpHeader far *, TcpHeader far *, short unsigned )
			tcp_TEXT		00001292
void near TcpSocket::setMaxEnqueueSize( TcpHeader far * )
			tcp_TEXT		00000B0A
