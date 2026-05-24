Module: F:\DOS\MICROWEB\dev\lib\mTCP\TCPLIB\tcp.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: tcp_TEXT PARA USE16 000027A9 bytes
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
0041    BB 00 00                  MOV         BX,offset L$398 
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
008B    B8 58 00                  MOV         AX,offset L$399 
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
00D9    B8 86 00                  MOV         AX,offset L$400 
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
029D    B8 A8 00                  MOV         AX,offset L$401 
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
02EC    B8 BE 00                  MOV         AX,offset L$402 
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
0359    B8 01 01                  MOV         AX,offset L$403 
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
039A    B8 3D 01                  MOV         AX,offset L$404 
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
040A    B8 61 01                  MOV         AX,offset L$405 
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
046D    B8 B2 01                  MOV         AX,offset L$406 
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
0539    B8 EA 01                  MOV         AX,offset L$407 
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
05C0    B8 02 02                  MOV         AX,offset L$408 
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
0614    B8 18 02                  MOV         AX,offset L$409 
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
06C5    B8 59 02                  MOV         AX,offset L$411 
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
06FC    B8 A1 02                  MOV         AX,offset L$412 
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
0720    B8 C3 02                  MOV         AX,offset L$413 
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
0766    B8 32 02                  MOV         AX,offset L$410 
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
0796    B8 E6 02                  MOV         AX,offset L$414 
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
0837    B8 10 03                  MOV         AX,offset L$415 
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
0897    B8 2F 03                  MOV         AX,offset L$416 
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
0920    B8 51 03                  MOV         AX,offset L$417 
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
0AEA    B8 99 03                  MOV         AX,offset L$418 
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
0B43    B8 C6 03                  MOV         AX,offset L$419 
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
0B92    B8 E2 03                  MOV         AX,offset L$420 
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
0BEA    B8 1C 04                  MOV         AX,offset L$421 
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
0C51    B8 55 04                  MOV         AX,offset L$422 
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
0DAE    B8 81 04                  MOV         AX,offset L$423 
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
1009    B8 6A 05                  MOV         AX,offset L$428 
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
114B    B8 B4 04                  MOV         AX,offset L$424 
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
1180    B8 F2 04                  MOV         AX,offset L$425 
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
11E0    B8 06 05                  MOV         AX,offset L$426 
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
126C    B8 27 05                  MOV         AX,offset L$427 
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
13F5    BA 8F 05                  MOV         DX,offset L$429 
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
141C    B8 9F 05                  MOV         AX,offset L$431 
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
1443    BA 95 05                  MOV         DX,offset L$430 
1446    EB B0                     JMP         L$182 
1448                          L$186:
1448    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
144E    57                        PUSH        DI 
144F    56                        PUSH        SI 
1450    B8 00 00                  MOV         AX,tcp_DATA1 
1453    50                        PUSH        AX 
1454    B8 CC 05                  MOV         AX,offset L$432 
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

14A4                          void far Tcp::process( char unsigned far *, IpHeader far * ):
14A4    56                        PUSH        SI 
14A5    57                        PUSH        DI 
14A6    55                        PUSH        BP 
14A7    89 E5                     MOV         BP,SP 
14A9    83 EC 0E                  SUB         SP,0x000e 
14AC    50                        PUSH        AX 
14AD    52                        PUSH        DX 
14AE    53                        PUSH        BX 
14AF    51                        PUSH        CX 
14B0    8E D9                     MOV         DS,CX 
14B2    8A 07                     MOV         AL,byte ptr [BX] 
14B4    24 0F                     AND         AL,0x0f 
14B6    30 E4                     XOR         AH,AH 
14B8    D1 E0                     SHL         AX,0x01 
14BA    D1 E0                     SHL         AX,0x01 
14BC    01 C3                     ADD         BX,AX 
14BE    89 5E F4                  MOV         word ptr -0xc[BP],BX 
14C1    89 4E F6                  MOV         word ptr -0xa[BP],CX 
14C4    8B 07                     MOV         AX,word ptr [BX] 
14C6    86 E0                     XCHG        AL,AH 
14C8    89 46 FE                  MOV         word ptr -0x2[BP],AX 
14CB    8E D9                     MOV         DS,CX 
14CD    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
14D0    86 E0                     XCHG        AL,AH 
14D2    89 46 F2                  MOV         word ptr -0xe[BP],AX 
14D5    8E D9                     MOV         DS,CX 
14D7    8A 47 0C                  MOV         AL,byte ptr 0xc[BX] 
14DA    30 E4                     XOR         AH,AH 
14DC    89 C2                     MOV         DX,AX 
14DE    D1 FA                     SAR         DX,0x01 
14E0    D1 FA                     SAR         DX,0x01 
14E2    30 F6                     XOR         DH,DH 
14E4    8B 76 EC                  MOV         SI,word ptr -0x14[BP] 
14E7    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
14EA    86 E0                     XCHG        AL,AH 
14EC    89 C1                     MOV         CX,AX 
14EE    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
14F1    8A 04                     MOV         AL,byte ptr [SI] 
14F3    24 0F                     AND         AL,0x0f 
14F5    30 E4                     XOR         AH,AH 
14F7    D1 E0                     SHL         AX,0x01 
14F9    D1 E0                     SHL         AX,0x01 
14FB    29 C1                     SUB         CX,AX 
14FD    29 D1                     SUB         CX,DX 
14FF    89 4E F8                  MOV         word ptr -0x8[BP],CX 
1502    01 CA                     ADD         DX,CX 
1504    52                        PUSH        DX 
1505    B8 06 00                  MOV         AX,0x0006 
1508    50                        PUSH        AX 
1509    1E                        PUSH        DS 
150A    53                        PUSH        BX 
150B    16                        PUSH        SS 
150C    B8 00 00                  MOV         AX,offset char unsigned far MyIpAddr[] 
150F    50                        PUSH        AX 
1510    89 F0                     MOV         AX,SI 
1512    05 0C 00                  ADD         AX,0x000c 
1515    1E                        PUSH        DS 
1516    50                        PUSH        AX 
1517    8C D0                     MOV         AX,SS 
1519    8E D8                     MOV         DS,AX 
151B    9A 00 00 00 00            CALL        _ip_p_chksum 
1520    83 C4 10                  ADD         SP,0x0010 
1523    85 C0                     TEST        AX,AX 
1525    74 62                     JE          L$193 
1527    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
152B    A8 20                     TEST        AL,0x20 
152D    74 54                     JE          L$192 
152F                          L$189:
152F    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
1535    FF 76 F8                  PUSH        word ptr -0x8[BP] 
1538    FF 76 F2                  PUSH        word ptr -0xe[BP] 
153B    FF 76 FE                  PUSH        word ptr -0x2[BP] 
153E    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
1541    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
1544    8A 47 0F                  MOV         AL,byte ptr 0xf[BX] 
1547    30 E4                     XOR         AH,AH 
1549    50                        PUSH        AX 
154A    8A 47 0E                  MOV         AL,byte ptr 0xe[BX] 
154D    50                        PUSH        AX 
154E    8A 47 0D                  MOV         AL,byte ptr 0xd[BX] 
1551    50                        PUSH        AX 
1552    8A 47 0C                  MOV         AL,byte ptr 0xc[BX] 
1555    50                        PUSH        AX 
1556    B8 00 00                  MOV         AX,tcp_DATA1 
1559    50                        PUSH        AX 
155A    B8 09 06                  MOV         AX,offset L$433 
155D    50                        PUSH        AX 
155E    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
1563    83 C4 12                  ADD         SP,0x0012 
1566                          L$190:
1566    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Tcp::ChecksumErrors,0x0001 
156C    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Tcp::ChecksumErrors+0x2,0x0000 
1572                          L$191:
1572    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1575    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
1578    9A 00 00 00 00            CALL        void far Buffer_free( char unsigned const far * ) 
157D    89 EC                     MOV         SP,BP 
157F    5D                        POP         BP 
1580    5F                        POP         DI 
1581    5E                        POP         SI 
1582    CB                        RETF        
1583                          L$192:
1583    A8 01                     TEST        AL,0x01 
1585    75 A8                     JNE         L$189 
1587    EB DD                     JMP         L$190 
1589                          L$193:
1589    89 46 FA                  MOV         word ptr -0x6[BP],AX 
158C    89 46 FC                  MOV         word ptr -0x4[BP],AX 
158F    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Tcp::Packets_Received,0x0001 
1595    36 11 06 02 00            ADC         word ptr SS:long unsigned far Tcp::Packets_Received+0x2,AX 
159A    8E 46 EA                  MOV         ES,word ptr -0x16[BP] 
159D    36 8A 26 00 00            MOV         AH,byte ptr SS:char unsigned far TcpSocketMgr::activeSockets 
15A2                          L$194:
15A2    38 E0                     CMP         AL,AH 
15A4    73 4F                     JAE         L$197 
15A6    88 C3                     MOV         BL,AL 
15A8    30 FF                     XOR         BH,BH 
15AA    89 DE                     MOV         SI,BX 
15AC    D1 E6                     SHL         SI,0x01 
15AE    D1 E6                     SHL         SI,0x01 
15B0    36 C5 9C 00 00            LDS         BX,dword ptr SS:TcpSocket far * far TcpSocketMgr::socketTable[][SI] 
15B5    80 7F 20 01               CMP         byte ptr 0x20[BX],0x01 
15B9    75 04                     JNE         L$196 
15BB                          L$195:
15BB    FE C0                     INC         AL 
15BD    EB E3                     JMP         L$194 
15BF                          L$196:
15BF    80 7F 20 0B               CMP         byte ptr 0x20[BX],0x0b 
15C3    74 F6                     JE          L$195 
15C5    8B 76 EC                  MOV         SI,word ptr -0x14[BP] 
15C8    83 C6 0C                  ADD         SI,0x000c 
15CB    89 DF                     MOV         DI,BX 
15CD    83 C7 02                  ADD         DI,0x0002 
15D0    26 8B 0C                  MOV         CX,word ptr ES:[SI] 
15D3    26 8B 54 02               MOV         DX,word ptr ES:0x2[SI] 
15D7    3B 55 02                  CMP         DX,word ptr 0x2[DI] 
15DA    75 DF                     JNE         L$195 
15DC    3B 0D                     CMP         CX,word ptr [DI] 
15DE    75 DB                     JNE         L$195 
15E0    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
15E3    3B 57 06                  CMP         DX,word ptr 0x6[BX] 
15E6    75 D3                     JNE         L$195 
15E8    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
15EB    3B 17                     CMP         DX,word ptr [BX] 
15ED    75 CC                     JNE         L$195 
15EF    89 5E FA                  MOV         word ptr -0x6[BP],BX 
15F2    8C 5E FC                  MOV         word ptr -0x4[BP],DS 
15F5                          L$197:
15F5    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
15F9    75 36                     JNE         L$199 
15FB    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
15FF    75 30                     JNE         L$199 
1601    FF 76 F8                  PUSH        word ptr -0x8[BP] 
1604    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1607    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
160A    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
160D    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
1610    E8 00 00                  CALL        void near TcpSocket::sendResetPacket( IpHeader far *, TcpHeader far *, short unsigned ) 
1613    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
1619    75 03                     JNE         L$198 
161B    E9 54 FF                  JMP         L$191 
161E                          L$198:
161E    B8 00 00                  MOV         AX,tcp_DATA1 
1621    50                        PUSH        AX 
1622    B8 41 06                  MOV         AX,offset L$434 
1625    50                        PUSH        AX 
1626    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
162B    83 C4 04                  ADD         SP,0x0004 
162E    E9 41 FF                  JMP         L$191 
1631                          L$199:
1631    FF 76 FC                  PUSH        word ptr -0x4[BP] 
1634    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1637    FF 76 F6                  PUSH        word ptr -0xa[BP] 
163A    FF 76 F4                  PUSH        word ptr -0xc[BP] 
163D    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
1640    8B 4E EA                  MOV         CX,word ptr -0x16[BP] 
1643    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1646    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
1649    E8 00 00                  CALL        void near Tcp::process2( char unsigned far *, IpHeader far *, TcpHeader far *, TcpSocket far * ) 
164C    89 EC                     MOV         SP,BP 
164E    5D                        POP         BP 
164F    5F                        POP         DI 
1650    5E                        POP         SI 
1651    CB                        RETF        
1652                          L$200:
1652    63 1A                                           DW	offset L$254
1654    EA 1A                                           DW	offset L$260
1656    71 17                                           DW	offset L$207
1658    32 1B                                           DW	offset L$265
165A    39 1B                                           DW	offset L$266
165C    6C 1B                                           DW	offset L$269
165E    84 1B                                           DW	offset L$272
1660    71 17                                           DW	offset L$207
1662    02 1B                                           DW	offset L$263
1664    71 17                                           DW	offset L$207
1666    71 17                                           DW	offset L$207

Routine Size: 452 bytes,    Routine Base: tcp_TEXT + 14A4

1668                          void near Tcp::process2( char unsigned far *, IpHeader far *, TcpHeader far *, TcpSocket far * ):
1668    56                        PUSH        SI 
1669    57                        PUSH        DI 
166A    55                        PUSH        BP 
166B    89 E5                     MOV         BP,SP 
166D    83 EC 1E                  SUB         SP,0x001e 
1670    50                        PUSH        AX 
1671    52                        PUSH        DX 
1672    53                        PUSH        BX 
1673    51                        PUSH        CX 
1674    8B 7E 08                  MOV         DI,word ptr 0x8[BP] 
1677    8B 76 0C                  MOV         SI,word ptr 0xc[BP] 
167A    36 A1 00 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
167E    36 8B 16 02 00            MOV         DX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
1683    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1686    89 44 14                  MOV         word ptr 0x14[SI],AX 
1689    89 54 16                  MOV         word ptr 0x16[SI],DX 
168C    C6 46 F2 01               MOV         byte ptr -0xe[BP],0x01 
1690    C6 46 F6 00               MOV         byte ptr -0xa[BP],0x00 
1694    8E 5E 0A                  MOV         DS,word ptr 0xa[BP] 
1697    8A 45 0C                  MOV         AL,byte ptr 0xc[DI] 
169A    30 E4                     XOR         AH,AH 
169C    89 C2                     MOV         DX,AX 
169E    D1 FA                     SAR         DX,0x01 
16A0    D1 FA                     SAR         DX,0x01 
16A2    30 F6                     XOR         DH,DH 
16A4    8E D9                     MOV         DS,CX 
16A6    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
16A9    86 E0                     XCHG        AL,AH 
16AB    89 C1                     MOV         CX,AX 
16AD    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
16B0    8A 07                     MOV         AL,byte ptr [BX] 
16B2    24 0F                     AND         AL,0x0f 
16B4    30 E4                     XOR         AH,AH 
16B6    D1 E0                     SHL         AX,0x01 
16B8    D1 E0                     SHL         AX,0x01 
16BA    29 C1                     SUB         CX,AX 
16BC    29 D1                     SUB         CX,DX 
16BE    89 4E EE                  MOV         word ptr -0x12[BP],CX 
16C1    8E 5E 0A                  MOV         DS,word ptr 0xa[BP] 
16C4    8A 45 0D                  MOV         AL,byte ptr 0xd[DI] 
16C7    24 10                     AND         AL,0x10 
16C9    88 46 F8                  MOV         byte ptr -0x8[BP],AL 
16CC    8A 45 0D                  MOV         AL,byte ptr 0xd[DI] 
16CF    24 04                     AND         AL,0x04 
16D1    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
16D4    8A 45 0D                  MOV         AL,byte ptr 0xd[DI] 
16D7    24 02                     AND         AL,0x02 
16D9    88 46 F0                  MOV         byte ptr -0x10[BP],AL 
16DC    8A 45 0D                  MOV         AL,byte ptr 0xd[DI] 
16DF    24 01                     AND         AL,0x01 
16E1    88 46 FA                  MOV         byte ptr -0x6[BP],AL 
16E4    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
16E7    8B 5D 06                  MOV         BX,word ptr 0x6[DI] 
16EA    86 E0                     XCHG        AL,AH 
16EC    86 FB                     XCHG        BL,BH 
16EE    93                        XCHG        AX,BX 
16EF    89 46 EA                  MOV         word ptr -0x16[BP],AX 
16F2    89 5E EC                  MOV         word ptr -0x14[BP],BX 
16F5    8E 5E 0A                  MOV         DS,word ptr 0xa[BP] 
16F8    8B 45 08                  MOV         AX,word ptr 0x8[DI] 
16FB    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
16FE    86 E0                     XCHG        AL,AH 
1700    86 FB                     XCHG        BL,BH 
1702    93                        XCHG        AX,BX 
1703    89 C1                     MOV         CX,AX 
1705    89 DA                     MOV         DX,BX 
1707    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
170B    80 7E F8 00               CMP         byte ptr -0x8[BP],0x00 
170F    74 15                     JE          L$204 
1711    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1714    3B 5C 0A                  CMP         BX,word ptr 0xa[SI] 
1717    74 03                     JE          L$202 
1719                          L$201:
1719    E9 80 00                  JMP         L$210 
171C                          L$202:
171C    3B 44 08                  CMP         AX,word ptr 0x8[SI] 
171F    75 F8                     JNE         L$201 
1721    B0 01                     MOV         AL,0x01 
1723                          L$203:
1723    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
1726                          L$204:
1726    8E 5E 0A                  MOV         DS,word ptr 0xa[BP] 
1729    8B 45 0E                  MOV         AX,word ptr 0xe[DI] 
172C    86 E0                     XCHG        AL,AH 
172E    89 46 E8                  MOV         word ptr -0x18[BP],AX 
1731    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
1734    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1737    80 7C 20 03               CMP         byte ptr 0x20[SI],0x03 
173B    75 63                     JNE         L$211 
173D    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
1741    74 60                     JE          L$212 
1743    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
1749    74 10                     JE          L$205 
174B    B8 00 00                  MOV         AX,tcp_DATA1 
174E    50                        PUSH        AX 
174F    B8 68 06                  MOV         AX,offset L$435 
1752    50                        PUSH        AX 
1753    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
1758    83 C4 04                  ADD         SP,0x0004 
175B                          L$205:
175B    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
175F    74 10                     JE          L$207 
1761                          L$206:
1761    89 F0                     MOV         AX,SI 
1763    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
1766    0E                        PUSH        CS 
1767    E8 00 00                  CALL        void far TcpSocket::destroy() 
176A    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
176D    C6 44 23 01               MOV         byte ptr 0x23[SI],0x01 
1771                          L$207:
1771    80 7E F6 00               CMP         byte ptr -0xa[BP],0x00 
1775    74 17                     JE          L$209 
1777                          L$208:
1777    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
177A    C7 44 70 00 00            MOV         word ptr 0x70[SI],0x0000 
177F    89 F3                     MOV         BX,SI 
1781    83 C3 6C                  ADD         BX,0x006c 
1784    8C D9                     MOV         CX,DS 
1786    89 F0                     MOV         AX,SI 
1788    8C DA                     MOV         DX,DS 
178A    0E                        PUSH        CS 
178B    E8 00 00                  CALL        short far TcpSocket::enqueue( TcpBuffer far * ) 
178E                          L$209:
178E    80 7E F2 00               CMP         byte ptr -0xe[BP],0x00 
1792    75 4C                     JNE         L$214 
1794    89 EC                     MOV         SP,BP 
1796    5D                        POP         BP 
1797    5F                        POP         DI 
1798    5E                        POP         SI 
1799    C2 08 00                  RET         0x0008 
179C                          L$210:
179C    30 C0                     XOR         AL,AL 
179E    EB 83                     JMP         L$203 
17A0                          L$211:
17A0    E9 E5 00                  JMP         L$218 
17A3                          L$212:
17A3    80 7E F0 00               CMP         byte ptr -0x10[BP],0x00 
17A7    74 24                     JE          L$213 
17A9    80 7E F8 00               CMP         byte ptr -0x8[BP],0x00 
17AD    74 70                     JE          L$216 
17AF    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
17B3    75 2E                     JNE         L$215 
17B5    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
17BB    74 10                     JE          L$213 
17BD    B8 00 00                  MOV         AX,tcp_DATA1 
17C0    50                        PUSH        AX 
17C1    B8 8C 06                  MOV         AX,offset L$436 
17C4    50                        PUSH        AX 
17C5    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
17CA    83 C4 04                  ADD         SP,0x0004 
17CD                          L$213:
17CD    FF 76 EE                  PUSH        word ptr -0x12[BP] 
17D0    89 FB                     MOV         BX,DI 
17D2    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
17D5    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
17D8    8B 56 DA                  MOV         DX,word ptr -0x26[BP] 
17DB    E8 00 00                  CALL        void near TcpSocket::sendResetPacket( IpHeader far *, TcpHeader far *, short unsigned ) 
17DE    EB 91                     JMP         L$207 
17E0                          L$214:
17E0    E9 ED 02                  JMP         L$258 
17E3                          L$215:
17E3    89 CB                     MOV         BX,CX 
17E5    89 D1                     MOV         CX,DX 
17E7    89 F0                     MOV         AX,SI 
17E9    8C DA                     MOV         DX,DS 
17EB    E8 00 00                  CALL        void near TcpSocket::removeSentPackets( long unsigned ) 
17EE    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
17F1    C6 44 20 05               MOV         byte ptr 0x20[SI],0x05 
17F5    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
17F8    05 01 00                  ADD         AX,0x0001 
17FB    89 44 0C                  MOV         word ptr 0xc[SI],AX 
17FE    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1801    15 00 00                  ADC         AX,0x0000 
1804    89 44 0E                  MOV         word ptr 0xe[SI],AX 
1807    89 FB                     MOV         BX,DI 
1809    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
180C    89 F0                     MOV         AX,SI 
180E    8C DA                     MOV         DX,DS 
1810    E8 00 00                  CALL        void near TcpSocket::setMaxEnqueueSize( TcpHeader far * ) 
1813    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1816    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1819    89 44 28                  MOV         word ptr 0x28[SI],AX 
181C    E9 58 FF                  JMP         L$208 
181F                          L$216:
181F    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
1825    74 10                     JE          L$217 
1827    B8 00 00                  MOV         AX,tcp_DATA1 
182A    50                        PUSH        AX 
182B    B8 BD 06                  MOV         AX,offset L$437 
182E    50                        PUSH        AX 
182F    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
1834    83 C4 04                  ADD         SP,0x0004 
1837                          L$217:
1837    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
183A    C6 44 20 04               MOV         byte ptr 0x20[SI],0x04 
183E    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
1841    05 01 00                  ADD         AX,0x0001 
1844    89 44 0C                  MOV         word ptr 0xc[SI],AX 
1847    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
184A    15 00 00                  ADC         AX,0x0000 
184D    89 44 0E                  MOV         word ptr 0xe[SI],AX 
1850    89 FB                     MOV         BX,DI 
1852    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
1855    89 F0                     MOV         AX,SI 
1857    8C DA                     MOV         DX,DS 
1859    E8 00 00                  CALL        void near TcpSocket::setMaxEnqueueSize( TcpHeader far * ) 
185C    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
185F    83 44 08 FF               ADD         word ptr 0x8[SI],0xffff 
1863    83 54 0A FF               ADC         word ptr 0xa[SI],0xffff 
1867    89 F0                     MOV         AX,SI 
1869    8C DA                     MOV         DX,DS 
186B    E8 00 00                  CALL        void near TcpSocket::clearQueues() 
186E    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1871    C7 44 70 00 00            MOV         word ptr 0x70[SI],0x0000 
1876    89 F3                     MOV         BX,SI 
1878    83 C3 6C                  ADD         BX,0x006c 
187B    8C D9                     MOV         CX,DS 
187D    89 F0                     MOV         AX,SI 
187F    8C DA                     MOV         DX,DS 
1881    0E                        PUSH        CS 
1882    E8 00 00                  CALL        short far TcpSocket::enqueue( TcpBuffer far * ) 
1885    E9 E9 FE                  JMP         L$207 
1888                          L$218:
1888    30 DB                     XOR         BL,BL 
188A    80 7E F8 00               CMP         byte ptr -0x8[BP],0x00 
188E    74 5A                     JE          L$225 
1890    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
1896    74 16                     JE          L$219 
1898    FF 74 12                  PUSH        word ptr 0x12[SI] 
189B    FF 74 10                  PUSH        word ptr 0x10[SI] 
189E    B8 00 00                  MOV         AX,tcp_DATA1 
18A1    50                        PUSH        AX 
18A2    B8 F2 06                  MOV         AX,offset L$438 
18A5    50                        PUSH        AX 
18A6    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
18AB    83 C4 08                  ADD         SP,0x0008 
18AE                          L$219:
18AE    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
18B1    8B 44 10                  MOV         AX,word ptr 0x10[SI] 
18B4    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
18B7    8B 44 12                  MOV         AX,word ptr 0x12[SI] 
18BA    3B 44 0A                  CMP         AX,word ptr 0xa[SI] 
18BD    72 0D                     JB          L$222 
18BF    74 03                     JE          L$221 
18C1                          L$220:
18C1    E9 C8 00                  JMP         L$235 
18C4                          L$221:
18C4    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
18C7    3B 44 08                  CMP         AX,word ptr 0x8[SI] 
18CA    73 F5                     JAE         L$220 
18CC                          L$222:
18CC    8B 44 12                  MOV         AX,word ptr 0x12[SI] 
18CF    39 C2                     CMP         DX,AX 
18D1    77 07                     JA          L$223 
18D3    75 15                     JNE         L$225 
18D5    3B 4C 10                  CMP         CX,word ptr 0x10[SI] 
18D8    72 10                     JB          L$225 
18DA                          L$223:
18DA    8B 44 0A                  MOV         AX,word ptr 0xa[SI] 
18DD    39 C2                     CMP         DX,AX 
18DF    72 07                     JB          L$224 
18E1    75 07                     JNE         L$225 
18E3    3B 4C 08                  CMP         CX,word ptr 0x8[SI] 
18E6    77 02                     JA          L$225 
18E8                          L$224:
18E8    B3 01                     MOV         BL,0x01 
18EA                          L$225:
18EA    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
18ED    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
18F0    3B 44 0E                  CMP         AX,word ptr 0xe[SI] 
18F3    74 03                     JE          L$227 
18F5                          L$226:
18F5    E9 B9 00                  JMP         L$240 
18F8                          L$227:
18F8    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
18FB    3B 44 0C                  CMP         AX,word ptr 0xc[SI] 
18FE    75 F5                     JNE         L$226 
1900    B0 01                     MOV         AL,0x01 
1902                          L$228:
1902    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
1905    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1908    80 7C 20 04               CMP         byte ptr 0x20[SI],0x04 
190C    75 14                     JNE         L$230 
190E    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1911    3B 44 0E                  CMP         AX,word ptr 0xe[SI] 
1914    75 72                     JNE         L$233 
1916    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
1919    3B 44 0C                  CMP         AX,word ptr 0xc[SI] 
191C    75 6A                     JNE         L$233 
191E                          L$229:
191E    C6 46 F4 01               MOV         byte ptr -0xc[BP],0x01 
1922                          L$230:
1922    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
1926    74 62                     JE          L$234 
1928    80 7E F4 00               CMP         byte ptr -0xc[BP],0x00 
192C    75 03                     JNE         L$231 
192E    E9 40 FE                  JMP         L$207 
1931                          L$231:
1931    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
1935    A8 20                     TEST        AL,0x20 
1937    75 07                     JNE         L$232 
1939    A8 01                     TEST        AL,0x01 
193B    75 03                     JNE         L$232 
193D    E9 21 FE                  JMP         L$206 
1940                          L$232:
1940    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
1946    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1949    8A 5C 20                  MOV         BL,byte ptr 0x20[SI] 
194C    30 FF                     XOR         BH,BH 
194E    D1 E3                     SHL         BX,0x01 
1950    D1 E3                     SHL         BX,0x01 
1952    36 FF B7 02 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[]+0x2[BX] 
1957    36 FF B7 00 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[][BX] 
195C    FF 34                     PUSH        word ptr [SI] 
195E    FF 74 06                  PUSH        word ptr 0x6[SI] 
1961    8A 44 05                  MOV         AL,byte ptr 0x5[SI] 
1964    30 E4                     XOR         AH,AH 
1966    50                        PUSH        AX 
1967    8A 44 04                  MOV         AL,byte ptr 0x4[SI] 
196A    50                        PUSH        AX 
196B    8A 44 03                  MOV         AL,byte ptr 0x3[SI] 
196E    50                        PUSH        AX 
196F    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
1972    50                        PUSH        AX 
1973    1E                        PUSH        DS 
1974    56                        PUSH        SI 
1975    B8 00 00                  MOV         AX,tcp_DATA1 
1978    50                        PUSH        AX 
1979    B8 11 07                  MOV         AX,offset L$439 
197C    50                        PUSH        AX 
197D    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
1982    83 C4 18                  ADD         SP,0x0018 
1985    E9 D9 FD                  JMP         L$206 
1988                          L$233:
1988    EB 2C                     JMP         L$241 
198A                          L$234:
198A    EB 55                     JMP         L$244 
198C                          L$235:
198C    8B 44 12                  MOV         AX,word ptr 0x12[SI] 
198F    39 C2                     CMP         DX,AX 
1991    76 03                     JBE         L$237 
1993                          L$236:
1993    E9 52 FF                  JMP         L$224 
1996                          L$237:
1996    75 05                     JNE         L$238 
1998    3B 4C 10                  CMP         CX,word ptr 0x10[SI] 
199B    73 F6                     JAE         L$236 
199D                          L$238:
199D    8B 44 0A                  MOV         AX,word ptr 0xa[SI] 
19A0    39 C2                     CMP         DX,AX 
19A2    72 EF                     JB          L$236 
19A4    74 03                     JE          L$239 
19A6    E9 41 FF                  JMP         L$225 
19A9                          L$239:
19A9    3B 4C 08                  CMP         CX,word ptr 0x8[SI] 
19AC    76 E5                     JBE         L$236 
19AE    E9 39 FF                  JMP         L$225 
19B1                          L$240:
19B1    30 C0                     XOR         AL,AL 
19B3    E9 4C FF                  JMP         L$228 
19B6                          L$241:
19B6    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
19B9    05 FF FF                  ADD         AX,0xffff 
19BC    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
19BF    8B 44 0E                  MOV         AX,word ptr 0xe[SI] 
19C2    15 FF FF                  ADC         AX,0xffff 
19C5    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
19C8    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
19CB    3B 46 E4                  CMP         AX,word ptr -0x1c[BP] 
19CE    74 03                     JE          L$242 
19D0    E9 4F FF                  JMP         L$230 
19D3                          L$242:
19D3    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
19D6    3B 46 E2                  CMP         AX,word ptr -0x1e[BP] 
19D9    75 03                     JNE         L$243 
19DB    E9 40 FF                  JMP         L$229 
19DE                          L$243:
19DE    E9 41 FF                  JMP         L$230 
19E1                          L$244:
19E1    84 DB                     TEST        BL,BL 
19E3    75 03                     JNE         L$246 
19E5                          L$245:
19E5    E9 A9 01                  JMP         L$273 
19E8                          L$246:
19E8    80 7E F4 00               CMP         byte ptr -0xc[BP],0x00 
19EC    74 F7                     JE          L$245 
19EE    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
19F1    80 BC D2 00 FF            CMP         byte ptr 0xd2[SI],0xff 
19F6    73 04                     JAE         L$247 
19F8    FE 84 D2 00               INC         byte ptr 0xd2[SI] 
19FC                          L$247:
19FC    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
19FF    C6 84 D3 00 00            MOV         byte ptr 0xd3[SI],0x00 
1A04    80 BC D2 00 32            CMP         byte ptr 0xd2[SI],0x32 
1A09    76 05                     JBE         L$248 
1A0B    C6 84 D4 00 00            MOV         byte ptr 0xd4[SI],0x00 
1A10                          L$248:
1A10    36 A1 00 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
1A14    36 8B 1E 02 00            MOV         BX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
1A19    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1A1C    89 44 18                  MOV         word ptr 0x18[SI],AX 
1A1F    89 5C 1A                  MOV         word ptr 0x1a[SI],BX 
1A22    83 7C 44 00               CMP         word ptr 0x44[SI],0x0000 
1A26    74 0B                     JE          L$249 
1A28    89 CB                     MOV         BX,CX 
1A2A    89 D1                     MOV         CX,DX 
1A2C    89 F0                     MOV         AX,SI 
1A2E    8C DA                     MOV         DX,DS 
1A30    E8 00 00                  CALL        void near TcpSocket::removeSentPackets( long unsigned ) 
1A33                          L$249:
1A33    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1A36    83 7C 44 00               CMP         word ptr 0x44[SI],0x0000 
1A3A    75 06                     JNE         L$250 
1A3C    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1A3F    89 44 28                  MOV         word ptr 0x28[SI],AX 
1A42                          L$250:
1A42    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1A45    85 C0                     TEST        AX,AX 
1A47    75 4E                     JNE         L$256 
1A49                          L$251:
1A49    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1A4C    8A 44 20                  MOV         AL,byte ptr 0x20[SI] 
1A4F    2C 04                     SUB         AL,0x04 
1A51    3C 0A                     CMP         AL,0x0a 
1A53    76 03                     JBE         L$253 
1A55                          L$252:
1A55    E9 19 FD                  JMP         L$207 
1A58                          L$253:
1A58    30 E4                     XOR         AH,AH 
1A5A    89 C3                     MOV         BX,AX 
1A5C    D1 E3                     SHL         BX,0x01 
1A5E    2E FF A7 52 16            JMP         word ptr CS:L$200[BX] 
1A63                          L$254:
1A63    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
1A67    74 65                     JE          L$257 
1A69    C6 44 20 05               MOV         byte ptr 0x20[SI],0x05 
1A6D    80 7C 22 00               CMP         byte ptr 0x22[SI],0x00 
1A71    75 70                     JNE         L$259 
1A73                          L$255:
1A73    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1A76    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1A79    89 44 28                  MOV         word ptr 0x28[SI],AX 
1A7C    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
1A82    74 D1                     JE          L$252 
1A84    B8 00 00                  MOV         AX,tcp_DATA1 
1A87    50                        PUSH        AX 
1A88    B8 56 07                  MOV         AX,offset L$440 
1A8B    50                        PUSH        AX 
1A8C    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
1A91    83 C4 04                  ADD         SP,0x0004 
1A94    E9 DA FC                  JMP         L$207 
1A97                          L$256:
1A97    FF 76 0A                  PUSH        word ptr 0xa[BP] 
1A9A    57                        PUSH        DI 
1A9B    FF 76 DA                  PUSH        word ptr -0x26[BP] 
1A9E    FF 76 DC                  PUSH        word ptr -0x24[BP] 
1AA1    FF 76 DE                  PUSH        word ptr -0x22[BP] 
1AA4    FF 76 E0                  PUSH        word ptr -0x20[BP] 
1AA7    89 C3                     MOV         BX,AX 
1AA9    89 F0                     MOV         AX,SI 
1AAB    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
1AAE    0E                        PUSH        CS 
1AAF    E8 00 00                  CALL        int far Tcp::processPacketData( TcpSocket far *, short unsigned, char unsigned far *, IpHeader far *, TcpHeader far * ) 
1AB2    89 C2                     MOV         DX,AX 
1AB4    80 E2 01                  AND         DL,0x01 
1AB7    88 56 F2                  MOV         byte ptr -0xe[BP],DL 
1ABA    A8 02                     TEST        AL,0x02 
1ABC    75 12                     JNE         L$258 
1ABE    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1AC1    83 7C 2E 00               CMP         word ptr 0x2e[SI],0x0000 
1AC5    75 82                     JNE         L$251 
1AC7    C6 46 F6 01               MOV         byte ptr -0xa[BP],0x01 
1ACB    E9 7B FF                  JMP         L$251 
1ACE                          L$257:
1ACE    EB 47                     JMP         L$264 
1AD0                          L$258:
1AD0    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
1AD3    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
1AD6    9A 00 00 00 00            CALL        void far Buffer_free( char unsigned const far * ) 
1ADB    89 EC                     MOV         SP,BP 
1ADD    5D                        POP         BP 
1ADE    5F                        POP         DI 
1ADF    5E                        POP         SI 
1AE0    C2 08 00                  RET         0x0008 
1AE3                          L$259:
1AE3    36 FE 06 00 00            INC         byte ptr SS:char unsigned far TcpSocketMgr::pendingAccepts 
1AE8    EB 89                     JMP         L$255 
1AEA                          L$260:
1AEA    80 7E FA 00               CMP         byte ptr -0x6[BP],0x00 
1AEE    75 03                     JNE         L$262 
1AF0                          L$261:
1AF0    E9 7E FC                  JMP         L$207 
1AF3                          L$262:
1AF3    C6 44 20 06               MOV         byte ptr 0x20[SI],0x06 
1AF7    83 44 0C 01               ADD         word ptr 0xc[SI],0x0001 
1AFB    83 54 0E 00               ADC         word ptr 0xe[SI],0x0000 
1AFF    E9 75 FC                  JMP         L$208 
1B02                          L$263:
1B02    80 7E FA 00               CMP         byte ptr -0x6[BP],0x00 
1B06    74 E8                     JE          L$261 
1B08    C6 44 20 0D               MOV         byte ptr 0x20[SI],0x0d 
1B0C    83 44 0C 01               ADD         word ptr 0xc[SI],0x0001 
1B10    83 54 0E 00               ADC         word ptr 0xe[SI],0x0000 
1B14    E9 5A FC                  JMP         L$207 
1B17                          L$264:
1B17    89 F0                     MOV         AX,SI 
1B19    8C DA                     MOV         DX,DS 
1B1B    E8 00 00                  CALL        void near TcpSocket::clearQueues() 
1B1E    FF 76 EE                  PUSH        word ptr -0x12[BP] 
1B21    89 FB                     MOV         BX,DI 
1B23    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
1B26    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
1B29    8B 56 DA                  MOV         DX,word ptr -0x26[BP] 
1B2C    E8 00 00                  CALL        void near TcpSocket::sendResetPacket( IpHeader far *, TcpHeader far *, short unsigned ) 
1B2F    E9 3F FC                  JMP         L$207 
1B32                          L$265:
1B32    C6 44 20 01               MOV         byte ptr 0x20[SI],0x01 
1B36    E9 38 FC                  JMP         L$207 
1B39                          L$266:
1B39    80 7E FA 00               CMP         byte ptr -0x6[BP],0x00 
1B3D    75 0D                     JNE         L$267 
1B3F    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
1B43    74 AB                     JE          L$261 
1B45    C6 44 20 09               MOV         byte ptr 0x20[SI],0x09 
1B49    E9 25 FC                  JMP         L$207 
1B4C                          L$267:
1B4C    C6 46 F6 01               MOV         byte ptr -0xa[BP],0x01 
1B50    83 44 0C 01               ADD         word ptr 0xc[SI],0x0001 
1B54    83 54 0E 00               ADC         word ptr 0xe[SI],0x0000 
1B58    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
1B5C    74 07                     JE          L$268 
1B5E    C6 44 20 0B               MOV         byte ptr 0x20[SI],0x0b 
1B62    E9 0C FC                  JMP         L$207 
1B65                          L$268:
1B65    C6 44 20 0A               MOV         byte ptr 0x20[SI],0x0a 
1B69    E9 05 FC                  JMP         L$207 
1B6C                          L$269:
1B6C    80 7E FA 00               CMP         byte ptr -0x6[BP],0x00 
1B70    75 03                     JNE         L$271 
1B72                          L$270:
1B72    E9 FC FB                  JMP         L$207 
1B75                          L$271:
1B75    C6 44 20 0B               MOV         byte ptr 0x20[SI],0x0b 
1B79    83 44 0C 01               ADD         word ptr 0xc[SI],0x0001 
1B7D    83 54 0E 00               ADC         word ptr 0xe[SI],0x0000 
1B81    E9 F3 FB                  JMP         L$208 
1B84                          L$272:
1B84    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
1B88    74 E8                     JE          L$270 
1B8A    C6 44 20 0B               MOV         byte ptr 0x20[SI],0x0b 
1B8E    E9 E0 FB                  JMP         L$207 
1B91                          L$273:
1B91    31 DB                     XOR         BX,BX 
1B93    89 F0                     MOV         AX,SI 
1B95    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
1B98    E8 00 00                  CALL        void near TcpSocket::sendPureAck( bool ) 
1B9B    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1B9E    C6 84 D2 00 00            MOV         byte ptr 0xd2[SI],0x00 
1BA3    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Tcp::Packets_SeqOrAckError,0x0001 
1BA9    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Tcp::Packets_SeqOrAckError+0x2,0x0000 
1BAF    80 BC D3 00 FF            CMP         byte ptr 0xd3[SI],0xff 
1BB4    73 04                     JAE         L$274 
1BB6    FE 84 D3 00               INC         byte ptr 0xd3[SI] 
1BBA                          L$274:
1BBA    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1BBD    80 BC D3 00 04            CMP         byte ptr 0xd3[SI],0x04 
1BC2    76 AE                     JBE         L$270 
1BC4    C6 84 D4 00 01            MOV         byte ptr 0xd4[SI],0x01 
1BC9    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
1BCD    A8 20                     TEST        AL,0x20 
1BCF    75 04                     JNE         L$275 
1BD1    A8 01                     TEST        AL,0x01 
1BD3    74 9D                     JE          L$270 
1BD5                          L$275:
1BD5    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
1BDB    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
1BDE    FF 34                     PUSH        word ptr [SI] 
1BE0    FF 74 06                  PUSH        word ptr 0x6[SI] 
1BE3    8A 44 05                  MOV         AL,byte ptr 0x5[SI] 
1BE6    30 E4                     XOR         AH,AH 
1BE8    50                        PUSH        AX 
1BE9    8A 44 04                  MOV         AL,byte ptr 0x4[SI] 
1BEC    50                        PUSH        AX 
1BED    8A 44 03                  MOV         AL,byte ptr 0x3[SI] 
1BF0    50                        PUSH        AX 
1BF1    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
1BF4    50                        PUSH        AX 
1BF5    1E                        PUSH        DS 
1BF6    56                        PUSH        SI 
1BF7    B8 00 00                  MOV         AX,tcp_DATA1 
1BFA    50                        PUSH        AX 
1BFB    B8 82 07                  MOV         AX,offset L$441 
1BFE    50                        PUSH        AX 
1BFF    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
1C04    83 C4 14                  ADD         SP,0x0014 
1C07    E9 67 FB                  JMP         L$207 

Routine Size: 1442 bytes,    Routine Base: tcp_TEXT + 1668

1C0A                          int far Tcp::processPacketData( TcpSocket far *, short unsigned, char unsigned far *, IpHeader far *, TcpHeader far * ):
1C0A    51                        PUSH        CX 
1C0B    56                        PUSH        SI 
1C0C    57                        PUSH        DI 
1C0D    55                        PUSH        BP 
1C0E    89 E5                     MOV         BP,SP 
1C10    83 EC 08                  SUB         SP,0x0008 
1C13    89 C6                     MOV         SI,AX 
1C15    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1C18    89 DF                     MOV         DI,BX 
1C1A    8B 4E 10                  MOV         CX,word ptr 0x10[BP] 
1C1D    8B 5E 14                  MOV         BX,word ptr 0x14[BP] 
1C20    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
1C24    C6 46 FC 00               MOV         byte ptr -0x4[BP],0x00 
1C28    8E DA                     MOV         DS,DX 
1C2A    80 7C 21 00               CMP         byte ptr 0x21[SI],0x00 
1C2E    74 03                     JE          L$276 
1C30    E9 99 00                  JMP         L$285 
1C33                          L$276:
1C33    8B 94 BC 00               MOV         DX,word ptr 0xbc[SI] 
1C37    8B 84 BE 00               MOV         AX,word ptr 0xbe[SI] 
1C3B    85 C0                     TEST        AX,AX 
1C3D    74 03                     JE          L$278 
1C3F                          L$277:
1C3F    E9 22 01                  JMP         L$290 
1C42                          L$278:
1C42    85 D2                     TEST        DX,DX 
1C44    75 F9                     JNE         L$277 
1C46    89 F3                     MOV         BX,SI 
1C48    83 C3 56                  ADD         BX,0x0056 
1C4B    83 7F 04 04               CMP         word ptr 0x4[BX],0x0004 
1C4F    72 76                     JB          L$283 
1C51    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
1C55    A8 20                     TEST        AL,0x20 
1C57    74 70                     JE          L$284 
1C59                          L$279:
1C59    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
1C5F    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1C62    8A 5C 20                  MOV         BL,byte ptr 0x20[SI] 
1C65    30 FF                     XOR         BH,BH 
1C67    D1 E3                     SHL         BX,0x01 
1C69    D1 E3                     SHL         BX,0x01 
1C6B    36 FF B7 02 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[]+0x2[BX] 
1C70    36 FF B7 00 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[][BX] 
1C75    FF 34                     PUSH        word ptr [SI] 
1C77    FF 74 06                  PUSH        word ptr 0x6[SI] 
1C7A    8A 44 05                  MOV         AL,byte ptr 0x5[SI] 
1C7D    30 E4                     XOR         AH,AH 
1C7F    50                        PUSH        AX 
1C80    8A 5C 04                  MOV         BL,byte ptr 0x4[SI] 
1C83    30 FF                     XOR         BH,BH 
1C85    53                        PUSH        BX 
1C86    8A 5C 03                  MOV         BL,byte ptr 0x3[SI] 
1C89    53                        PUSH        BX 
1C8A    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
1C8D    50                        PUSH        AX 
1C8E    1E                        PUSH        DS 
1C8F    56                        PUSH        SI 
1C90    B8 00 00                  MOV         AX,tcp_DATA1 
1C93    50                        PUSH        AX 
1C94    B8 12 08                  MOV         AX,offset L$443 
1C97                          L$280:
1C97    50                        PUSH        AX 
1C98    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
1C9D    83 C4 18                  ADD         SP,0x0018 
1CA0                          L$281:
1CA0    C6 46 FC 01               MOV         byte ptr -0x4[BP],0x01 
1CA4    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Tcp::Packets_DroppedNoSpace,0x0001 
1CAA    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Tcp::Packets_DroppedNoSpace+0x2,0x0000 
1CB0                          L$282:
1CB0    8A 5E FC                  MOV         BL,byte ptr -0x4[BP] 
1CB3    30 FF                     XOR         BH,BH 
1CB5    89 D8                     MOV         AX,BX 
1CB7    D1 E0                     SHL         AX,0x01 
1CB9    8A 5E FE                  MOV         BL,byte ptr -0x2[BP] 
1CBC    09 D8                     OR          AX,BX 
1CBE    89 EC                     MOV         SP,BP 
1CC0    5D                        POP         BP 
1CC1    5F                        POP         DI 
1CC2    5E                        POP         SI 
1CC3    59                        POP         CX 
1CC4    CA 0C 00                  RETF        0x000c 
1CC7                          L$283:
1CC7    EB 52                     JMP         L$286 
1CC9                          L$284:
1CC9    E9 8E 00                  JMP         L$288 
1CCC                          L$285:
1CCC    31 C0                     XOR         AX,AX 
1CCE    01 7C 0C                  ADD         word ptr 0xc[SI],DI 
1CD1    11 44 0E                  ADC         word ptr 0xe[SI],AX 
1CD4    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
1CDA    74 D4                     JE          L$282 
1CDC    57                        PUSH        DI 
1CDD    8A 5C 20                  MOV         BL,byte ptr 0x20[SI] 
1CE0    30 FF                     XOR         BH,BH 
1CE2    D1 E3                     SHL         BX,0x01 
1CE4    D1 E3                     SHL         BX,0x01 
1CE6    36 FF B7 02 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[]+0x2[BX] 
1CEB    36 FF B7 00 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[][BX] 
1CF0    FF 34                     PUSH        word ptr [SI] 
1CF2    FF 74 06                  PUSH        word ptr 0x6[SI] 
1CF5    8A 44 05                  MOV         AL,byte ptr 0x5[SI] 
1CF8    50                        PUSH        AX 
1CF9    8A 44 04                  MOV         AL,byte ptr 0x4[SI] 
1CFC    50                        PUSH        AX 
1CFD    8A 44 03                  MOV         AL,byte ptr 0x3[SI] 
1D00    50                        PUSH        AX 
1D01    8A 5C 02                  MOV         BL,byte ptr 0x2[SI] 
1D04    30 FF                     XOR         BH,BH 
1D06    53                        PUSH        BX 
1D07    52                        PUSH        DX 
1D08    56                        PUSH        SI 
1D09    B8 00 00                  MOV         AX,tcp_DATA1 
1D0C    50                        PUSH        AX 
1D0D    B8 BC 07                  MOV         AX,offset L$442 
1D10    50                        PUSH        AX 
1D11    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
1D16    83 C4 1A                  ADD         SP,0x001a 
1D19    EB 95                     JMP         L$282 
1D1B                          L$286:
1D1B    31 C0                     XOR         AX,AX 
1D1D    01 7C 0C                  ADD         word ptr 0xc[SI],DI 
1D20    11 44 0E                  ADC         word ptr 0xe[SI],AX 
1D23    89 F3                     MOV         BX,SI 
1D25    83 C3 56                  ADD         BX,0x0056 
1D28    83 7F 04 04               CMP         word ptr 0x4[BX],0x0004 
1D2C    74 25                     JE          L$287 
1D2E    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1D31    D1 E0                     SHL         AX,0x01 
1D33    D1 E0                     SHL         AX,0x01 
1D35    89 DE                     MOV         SI,BX 
1D37    01 C6                     ADD         SI,AX 
1D39    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
1D3C    89 44 06                  MOV         word ptr 0x6[SI],AX 
1D3F    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
1D42    89 44 08                  MOV         word ptr 0x8[SI],AX 
1D45    FF 47 02                  INC         word ptr 0x2[BX] 
1D48    C6 47 03 00               MOV         byte ptr 0x3[BX],0x00 
1D4C    80 67 02 03               AND         byte ptr 0x2[BX],0x03 
1D50    FF 47 04                  INC         word ptr 0x4[BX] 
1D53                          L$287:
1D53    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
1D57    E9 56 FF                  JMP         L$282 
1D5A                          L$288:
1D5A    A8 01                     TEST        AL,0x01 
1D5C    74 03                     JE          L$289 
1D5E    E9 F8 FE                  JMP         L$279 
1D61                          L$289:
1D61    E9 3C FF                  JMP         L$281 
1D64                          L$290:
1D64    8E 5E 16                  MOV         DS,word ptr 0x16[BP] 
1D67    8A 47 0C                  MOV         AL,byte ptr 0xc[BX] 
1D6A    30 E4                     XOR         AH,AH 
1D6C    89 C2                     MOV         DX,AX 
1D6E    D1 FA                     SAR         DX,0x01 
1D70    D1 FA                     SAR         DX,0x01 
1D72    88 D0                     MOV         AL,DL 
1D74    01 C3                     ADD         BX,AX 
1D76    89 5E F8                  MOV         word ptr -0x8[BP],BX 
1D79    30 F6                     XOR         DH,DH 
1D7B    8E 5E 12                  MOV         DS,word ptr 0x12[BP] 
1D7E    89 CB                     MOV         BX,CX 
1D80    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1D83    86 E0                     XCHG        AL,AH 
1D85    8E 5E 12                  MOV         DS,word ptr 0x12[BP] 
1D88    8A 1F                     MOV         BL,byte ptr [BX] 
1D8A    80 E3 0F                  AND         BL,0x0f 
1D8D    30 EF                     XOR         BH,CH 
1D8F    D1 E3                     SHL         BX,0x01 
1D91    D1 E3                     SHL         BX,0x01 
1D93    29 D8                     SUB         AX,BX 
1D95    29 D0                     SUB         AX,DX 
1D97    50                        PUSH        AX 
1D98    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
1D9B    8B 4E 16                  MOV         CX,word ptr 0x16[BP] 
1D9E    89 F0                     MOV         AX,SI 
1DA0    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
1DA3    E8 00 00                  CALL        char signed near TcpSocket::addToRcvBuf( char unsigned far *, short unsigned ) 
1DA6    84 C0                     TEST        AL,AL 
1DA8    74 49                     JE          L$292 
1DAA    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
1DAE    A8 20                     TEST        AL,0x20 
1DB0    74 4F                     JE          L$293 
1DB2                          L$291:
1DB2    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
1DB8    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1DBB    8A 5C 20                  MOV         BL,byte ptr 0x20[SI] 
1DBE    30 FF                     XOR         BH,BH 
1DC0    D1 E3                     SHL         BX,0x01 
1DC2    D1 E3                     SHL         BX,0x01 
1DC4    36 FF B7 02 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[]+0x2[BX] 
1DC9    36 FF B7 00 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[][BX] 
1DCE    FF 34                     PUSH        word ptr [SI] 
1DD0    FF 74 06                  PUSH        word ptr 0x6[SI] 
1DD3    8A 44 05                  MOV         AL,byte ptr 0x5[SI] 
1DD6    30 E4                     XOR         AH,AH 
1DD8    50                        PUSH        AX 
1DD9    8A 5C 04                  MOV         BL,byte ptr 0x4[SI] 
1DDC    30 FF                     XOR         BH,BH 
1DDE    53                        PUSH        BX 
1DDF    8A 5C 03                  MOV         BL,byte ptr 0x3[SI] 
1DE2    53                        PUSH        BX 
1DE3    8A 5C 02                  MOV         BL,byte ptr 0x2[SI] 
1DE6    53                        PUSH        BX 
1DE7    1E                        PUSH        DS 
1DE8    56                        PUSH        SI 
1DE9    B8 00 00                  MOV         AX,tcp_DATA1 
1DEC    50                        PUSH        AX 
1DED    B8 60 08                  MOV         AX,offset L$444 
1DF0    E9 A4 FE                  JMP         L$280 
1DF3                          L$292:
1DF3    30 E4                     XOR         AH,AH 
1DF5    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1DF8    01 7C 0C                  ADD         word ptr 0xc[SI],DI 
1DFB    11 44 0E                  ADC         word ptr 0xe[SI],AX 
1DFE    E9 AF FE                  JMP         L$282 
1E01                          L$293:
1E01    A8 01                     TEST        AL,0x01 
1E03    75 AD                     JNE         L$291 
1E05    E9 98 FE                  JMP         L$281 

Routine Size: 510 bytes,    Routine Base: tcp_TEXT + 1C0A

1E08                          void near TcpSocket::removeSentPackets( long unsigned ):
1E08    56                        PUSH        SI 
1E09    57                        PUSH        DI 
1E0A    55                        PUSH        BP 
1E0B    89 E5                     MOV         BP,SP 
1E0D    83 EC 0A                  SUB         SP,0x000a 
1E10    89 C6                     MOV         SI,AX 
1E12    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1E15    89 5E F6                  MOV         word ptr -0xa[BP],BX 
1E18    89 4E F8                  MOV         word ptr -0x8[BP],CX 
1E1B    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
1E21    74 03                     JE          L$294 
1E23    E9 38 01                  JMP         L$310 
1E26                          L$294:
1E26    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1E29    89 F3                     MOV         BX,SI 
1E2B    83 C3 40                  ADD         BX,0x0040 
1E2E    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
1E31    85 C0                     TEST        AX,AX 
1E33    74 03                     JE          L$295 
1E35    E9 42 01                  JMP         L$311 
1E38                          L$295:
1E38    31 DB                     XOR         BX,BX 
1E3A                          L$296:
1E3A    89 46 FC                  MOV         word ptr -0x4[BP],AX 
1E3D    89 DF                     MOV         DI,BX 
1E3F    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
1E42    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1E45    85 C0                     TEST        AX,AX 
1E47    75 07                     JNE         L$297 
1E49    85 DB                     TEST        BX,BX 
1E4B    75 03                     JNE         L$297 
1E4D    E9 3D 01                  JMP         L$312 
1E50                          L$297:
1E50    36 8B 16 00 00            MOV         DX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
1E55    36 A1 02 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
1E59    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1E5C    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1E5F    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
1E62    72 0C                     JB          L$300 
1E64    74 03                     JE          L$299 
1E66                          L$298:
1E66    E9 48 01                  JMP         L$314 
1E69                          L$299:
1E69    8B 07                     MOV         AX,word ptr [BX] 
1E6B    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
1E6E    73 F6                     JAE         L$298 
1E70                          L$300:
1E70    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1E73    80 7D 10 01               CMP         byte ptr 0x10[DI],0x01 
1E77    74 03                     JE          L$301 
1E79    E9 81 00                  JMP         L$306 
1E7C                          L$301:
1E7C    89 D3                     MOV         BX,DX 
1E7E    2B 5D 08                  SUB         BX,word ptr 0x8[DI] 
1E81    B1 03                     MOV         CL,0x03 
1E83    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1E86    8B 84 CE 00               MOV         AX,word ptr 0xce[SI] 
1E8A    D3 E0                     SHL         AX,CL 
1E8C    89 C1                     MOV         CX,AX 
1E8E    89 D8                     MOV         AX,BX 
1E90    D1 E0                     SHL         AX,0x01 
1E92    D1 E0                     SHL         AX,0x01 
1E94    01 C8                     ADD         AX,CX 
1E96    31 D2                     XOR         DX,DX 
1E98    B9 0A 00                  MOV         CX,0x000a 
1E9B    F7 F1                     DIV         CX 
1E9D    89 84 CE 00               MOV         word ptr 0xce[SI],AX 
1EA1    39 C3                     CMP         BX,AX 
1EA3    72 03                     JB          L$302 
1EA5    E9 66 01                  JMP         L$320 
1EA8                          L$302:
1EA8    29 D8                     SUB         AX,BX 
1EAA                          L$303:
1EAA    B1 03                     MOV         CL,0x03 
1EAC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1EAF    8B 94 D0 00               MOV         DX,word ptr 0xd0[SI] 
1EB3    D3 E2                     SHL         DX,CL 
1EB5    D1 E0                     SHL         AX,0x01 
1EB7    D1 E0                     SHL         AX,0x01 
1EB9    01 D0                     ADD         AX,DX 
1EBB    31 D2                     XOR         DX,DX 
1EBD    B9 0A 00                  MOV         CX,0x000a 
1EC0    F7 F1                     DIV         CX 
1EC2    89 84 D0 00               MOV         word ptr 0xd0[SI],AX 
1EC6    8B 84 CE 00               MOV         AX,word ptr 0xce[SI] 
1ECA    85 C0                     TEST        AX,AX 
1ECC    74 03                     JE          L$304 
1ECE    E9 46 01                  JMP         L$321 
1ED1                          L$304:
1ED1    C7 84 CE 00 01 00         MOV         word ptr 0xce[SI],0x0001 
1ED7                          L$305:
1ED7    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
1EDD    74 1E                     JE          L$306 
1EDF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1EE2    FF B4 D0 00               PUSH        word ptr 0xd0[SI] 
1EE6    FF B4 CE 00               PUSH        word ptr 0xce[SI] 
1EEA    53                        PUSH        BX 
1EEB    1E                        PUSH        DS 
1EEC    56                        PUSH        SI 
1EED    B8 00 00                  MOV         AX,tcp_DATA1 
1EF0    50                        PUSH        AX 
1EF1    B8 EA 08                  MOV         AX,offset L$446 
1EF4    50                        PUSH        AX 
1EF5    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
1EFA    83 C4 0E                  ADD         SP,0x000e 
1EFD                          L$306:
1EFD    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
1F03    74 1B                     JE          L$307 
1F05    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1F08    FF 75 04                  PUSH        word ptr 0x4[DI] 
1F0B    FF 75 02                  PUSH        word ptr 0x2[DI] 
1F0E    FF 35                     PUSH        word ptr [DI] 
1F10    B8 00 00                  MOV         AX,tcp_DATA1 
1F13    50                        PUSH        AX 
1F14    B8 22 09                  MOV         AX,offset L$447 
1F17    50                        PUSH        AX 
1F18    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
1F1D    83 C4 0A                  ADD         SP,0x000a 
1F20                          L$307:
1F20    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1F23    89 F3                     MOV         BX,SI 
1F25    83 C3 40                  ADD         BX,0x0040 
1F28    83 7F 04 00               CMP         word ptr 0x4[BX],0x0000 
1F2C    75 74                     JNE         L$313 
1F2E                          L$308:
1F2E    36 FF 0E 00 00            DEC         word ptr SS:short unsigned far Tcp::Pending_Sent 
1F33    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1F36    80 7D 13 00               CMP         byte ptr 0x13[DI],0x00 
1F3A    75 03                     JNE         L$309 
1F3C    E9 E7 FE                  JMP         L$294 
1F3F                          L$309:
1F3F    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far TcpBuffer::freeXmitBuffers 
1F43    30 E4                     XOR         AH,AH 
1F45    89 C3                     MOV         BX,AX 
1F47    D1 E3                     SHL         BX,0x01 
1F49    D1 E3                     SHL         BX,0x01 
1F4B    36 89 BF 00 00            MOV         word ptr SS:TcpBuffer far * far TcpBuffer::xmitBuffers[][BX],DI 
1F50    36 8C 9F 02 00            MOV         word ptr SS:TcpBuffer far * far TcpBuffer::xmitBuffers[]+0x2[BX],DS 
1F55    FE C0                     INC         AL 
1F57    36 A2 00 00               MOV         byte ptr SS:char unsigned far TcpBuffer::freeXmitBuffers,AL 
1F5B    E9 C8 FE                  JMP         L$294 
1F5E                          L$310:
1F5E    8E DA                     MOV         DS,DX 
1F60    FF 74 44                  PUSH        word ptr 0x44[SI] 
1F63    51                        PUSH        CX 
1F64    53                        PUSH        BX 
1F65    52                        PUSH        DX 
1F66    50                        PUSH        AX 
1F67    B8 00 00                  MOV         AX,tcp_DATA1 
1F6A    50                        PUSH        AX 
1F6B    B8 A9 08                  MOV         AX,offset L$445 
1F6E    50                        PUSH        AX 
1F6F    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
1F74    83 C4 0E                  ADD         SP,0x000e 
1F77    E9 AC FE                  JMP         L$294 
1F7A                          L$311:
1F7A    8B 07                     MOV         AX,word ptr [BX] 
1F7C    D1 E0                     SHL         AX,0x01 
1F7E    D1 E0                     SHL         AX,0x01 
1F80    89 DF                     MOV         DI,BX 
1F82    01 C7                     ADD         DI,AX 
1F84    8B 5D 06                  MOV         BX,word ptr 0x6[DI] 
1F87    8B 45 08                  MOV         AX,word ptr 0x8[DI] 
1F8A    E9 AD FE                  JMP         L$296 
1F8D                          L$312:
1F8D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1F90    8B 54 08                  MOV         DX,word ptr 0x8[SI] 
1F93    8B 44 0A                  MOV         AX,word ptr 0xa[SI] 
1F96    89 54 10                  MOV         word ptr 0x10[SI],DX 
1F99    89 44 12                  MOV         word ptr 0x12[SI],AX 
1F9C    89 EC                     MOV         SP,BP 
1F9E    5D                        POP         BP 
1F9F    5F                        POP         DI 
1FA0    5E                        POP         SI 
1FA1    C3                        RET         
1FA2                          L$313:
1FA2    FF 07                     INC         word ptr [BX] 
1FA4    C6 47 01 00               MOV         byte ptr 0x1[BX],0x00 
1FA8    80 27 03                  AND         byte ptr [BX],0x03 
1FAB    FF 4F 04                  DEC         word ptr 0x4[BX] 
1FAE    E9 7D FF                  JMP         L$308 
1FB1                          L$314:
1FB1    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1FB4    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
1FB7    77 09                     JA          L$315 
1FB9    75 36                     JNE         L$319 
1FBB    8B 07                     MOV         AX,word ptr [BX] 
1FBD    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
1FC0    76 2F                     JBE         L$319 
1FC2                          L$315:
1FC2    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1FC5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1FC8    3B 44 12                  CMP         AX,word ptr 0x12[SI] 
1FCB    72 0A                     JB          L$316 
1FCD    75 22                     JNE         L$319 
1FCF    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1FD2    3B 44 10                  CMP         AX,word ptr 0x10[SI] 
1FD5    73 1A                     JAE         L$319 
1FD7                          L$316:
1FD7    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1FDA    8B 0F                     MOV         CX,word ptr [BX] 
1FDC    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1FDF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1FE2    3B 44 12                  CMP         AX,word ptr 0x12[SI] 
1FE5    76 03                     JBE         L$318 
1FE7                          L$317:
1FE7    E9 86 FE                  JMP         L$300 
1FEA                          L$318:
1FEA    75 05                     JNE         L$319 
1FEC    3B 4C 10                  CMP         CX,word ptr 0x10[SI] 
1FEF    73 F6                     JAE         L$317 
1FF1                          L$319:
1FF1    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1FF4    8B 45 3C                  MOV         AX,word ptr 0x3c[DI] 
1FF7    8B 5D 3E                  MOV         BX,word ptr 0x3e[DI] 
1FFA    86 E0                     XCHG        AL,AH 
1FFC    86 FB                     XCHG        BL,BH 
1FFE    93                        XCHG        AX,BX 
1FFF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2002    89 44 10                  MOV         word ptr 0x10[SI],AX 
2005    89 5C 12                  MOV         word ptr 0x12[SI],BX 
2008    89 EC                     MOV         SP,BP 
200A    5D                        POP         BP 
200B    5F                        POP         DI 
200C    5E                        POP         SI 
200D    C3                        RET         
200E                          L$320:
200E    89 D8                     MOV         AX,BX 
2010    2B 84 CE 00               SUB         AX,word ptr 0xce[SI] 
2014    E9 93 FE                  JMP         L$303 
2017                          L$321:
2017    3D B5 00                  CMP         AX,0x00b5 
201A    77 03                     JA          L$322 
201C    E9 B8 FE                  JMP         L$305 
201F                          L$322:
201F    C7 84 CE 00 B5 00         MOV         word ptr 0xce[SI],0x00b5 
2025    E9 AF FE                  JMP         L$305 

Routine Size: 544 bytes,    Routine Base: tcp_TEXT + 1E08

2028                          char signed near TcpSocket::addToRcvBuf( char unsigned far *, short unsigned ):
2028    56                        PUSH        SI 
2029    57                        PUSH        DI 
202A    55                        PUSH        BP 
202B    89 E5                     MOV         BP,SP 
202D    83 EC 08                  SUB         SP,0x0008 
2030    89 C6                     MOV         SI,AX 
2032    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2035    89 5E FC                  MOV         word ptr -0x4[BP],BX 
2038    89 CF                     MOV         DI,CX 
203A    8E DA                     MOV         DS,DX 
203C    8B 84 C6 00               MOV         AX,word ptr 0xc6[SI] 
2040    2B 84 C4 00               SUB         AX,word ptr 0xc4[SI] 
2044    3B 46 08                  CMP         AX,word ptr 0x8[BP] 
2047    72 49                     JB          L$325 
2049    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
204F    75 45                     JNE         L$326 
2051                          L$323:
2051    8B 46 08                  MOV         AX,word ptr 0x8[BP] 
2054    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2057    01 84 C4 00               ADD         word ptr 0xc4[SI],AX 
205B    03 84 C2 00               ADD         AX,word ptr 0xc2[SI] 
205F    3B 84 C6 00               CMP         AX,word ptr 0xc6[SI] 
2063    73 4C                     JAE         L$327 
2065    8B 84 BC 00               MOV         AX,word ptr 0xbc[SI] 
2069    8B 94 BE 00               MOV         DX,word ptr 0xbe[SI] 
206D    03 84 C2 00               ADD         AX,word ptr 0xc2[SI] 
2071    FF 76 08                  PUSH        word ptr 0x8[BP] 
2074    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
2077    89 F9                     MOV         CX,DI 
2079    9A 00 00 00 00            CALL        memcpy_ 
207E    8B 46 08                  MOV         AX,word ptr 0x8[BP] 
2081    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2084    01 84 C2 00               ADD         word ptr 0xc2[SI],AX 
2088    30 C0                     XOR         AL,AL 
208A                          L$324:
208A    89 EC                     MOV         SP,BP 
208C    5D                        POP         BP 
208D    5F                        POP         DI 
208E    5E                        POP         SI 
208F    C2 02 00                  RET         0x0002 
2092                          L$325:
2092    B0 FF                     MOV         AL,0xff 
2094    EB F4                     JMP         L$324 
2096                          L$326:
2096    FF 76 08                  PUSH        word ptr 0x8[BP] 
2099    FF B4 C4 00               PUSH        word ptr 0xc4[SI] 
209D    52                        PUSH        DX 
209E    56                        PUSH        SI 
209F    B8 00 00                  MOV         AX,tcp_DATA1 
20A2    50                        PUSH        AX 
20A3    B8 56 09                  MOV         AX,offset L$448 
20A6    50                        PUSH        AX 
20A7    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
20AC    83 C4 0C                  ADD         SP,0x000c 
20AF    EB A0                     JMP         L$323 
20B1                          L$327:
20B1    8B 84 C6 00               MOV         AX,word ptr 0xc6[SI] 
20B5    89 46 FA                  MOV         word ptr -0x6[BP],AX 
20B8    8B 84 C2 00               MOV         AX,word ptr 0xc2[SI] 
20BC    29 46 FA                  SUB         word ptr -0x6[BP],AX 
20BF    8B 84 BC 00               MOV         AX,word ptr 0xbc[SI] 
20C3    8B 94 BE 00               MOV         DX,word ptr 0xbe[SI] 
20C7    03 84 C2 00               ADD         AX,word ptr 0xc2[SI] 
20CB    FF 76 FA                  PUSH        word ptr -0x6[BP] 
20CE    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
20D1    89 F9                     MOV         CX,DI 
20D3    9A 00 00 00 00            CALL        memcpy_ 
20D8    8B 46 08                  MOV         AX,word ptr 0x8[BP] 
20DB    2B 46 FA                  SUB         AX,word ptr -0x6[BP] 
20DE    89 46 F8                  MOV         word ptr -0x8[BP],AX 
20E1    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
20E4    03 5E FA                  ADD         BX,word ptr -0x6[BP] 
20E7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
20EA    8B 84 BC 00               MOV         AX,word ptr 0xbc[SI] 
20EE    8B 94 BE 00               MOV         DX,word ptr 0xbe[SI] 
20F2    FF 76 F8                  PUSH        word ptr -0x8[BP] 
20F5    89 F9                     MOV         CX,DI 
20F7    9A 00 00 00 00            CALL        memcpy_ 
20FC    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
20FF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2102    89 84 C2 00               MOV         word ptr 0xc2[SI],AX 
2106    30 C0                     XOR         AL,AL 
2108    89 EC                     MOV         SP,BP 
210A    5D                        POP         BP 
210B    5F                        POP         DI 
210C    5E                        POP         SI 
210D    C2 02 00                  RET         0x0002 

Routine Size: 232 bytes,    Routine Base: tcp_TEXT + 2028

2110                          short far TcpSocket::recv( char unsigned far *, short unsigned ):
2110    56                        PUSH        SI 
2111    57                        PUSH        DI 
2112    55                        PUSH        BP 
2113    89 E5                     MOV         BP,SP 
2115    83 EC 0C                  SUB         SP,0x000c 
2118    89 C6                     MOV         SI,AX 
211A    89 56 FE                  MOV         word ptr -0x2[BP],DX 
211D    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2120    89 4E FC                  MOV         word ptr -0x4[BP],CX 
2123    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
2126    8E DA                     MOV         DS,DX 
2128    8B 84 C6 00               MOV         AX,word ptr 0xc6[SI] 
212C    2B 84 C4 00               SUB         AX,word ptr 0xc4[SI] 
2130    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2133    80 7C 20 05               CMP         byte ptr 0x20[SI],0x05 
2137    73 5E                     JAE         L$331 
2139    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
213D    A8 20                     TEST        AL,0x20 
213F    74 50                     JE          L$330 
2141                          L$328:
2141    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
2147    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
214A    8A 5C 20                  MOV         BL,byte ptr 0x20[SI] 
214D    30 FF                     XOR         BH,BH 
214F    D1 E3                     SHL         BX,0x01 
2151    D1 E3                     SHL         BX,0x01 
2153    36 FF B7 02 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[]+0x2[BX] 
2158    36 FF B7 00 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[][BX] 
215D    FF 34                     PUSH        word ptr [SI] 
215F    FF 74 06                  PUSH        word ptr 0x6[SI] 
2162    8A 44 05                  MOV         AL,byte ptr 0x5[SI] 
2165    30 E4                     XOR         AH,AH 
2167    50                        PUSH        AX 
2168    8A 44 04                  MOV         AL,byte ptr 0x4[SI] 
216B    50                        PUSH        AX 
216C    8A 44 03                  MOV         AL,byte ptr 0x3[SI] 
216F    50                        PUSH        AX 
2170    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
2173    50                        PUSH        AX 
2174    1E                        PUSH        DS 
2175    56                        PUSH        SI 
2176    B8 00 00                  MOV         AX,tcp_DATA1 
2179    50                        PUSH        AX 
217A    B8 85 09                  MOV         AX,offset L$449 
217D    50                        PUSH        AX 
217E    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
2183    83 C4 18                  ADD         SP,0x0018 
2186                          L$329:
2186    B8 FA FF                  MOV         AX,0xfffa 
2189    89 EC                     MOV         SP,BP 
218B    5D                        POP         BP 
218C    5F                        POP         DI 
218D    5E                        POP         SI 
218E    CA 02 00                  RETF        0x0002 
2191                          L$330:
2191    A8 01                     TEST        AL,0x01 
2193    75 AC                     JNE         L$328 
2195    EB EF                     JMP         L$329 
2197                          L$331:
2197    8B 84 C4 00               MOV         AX,word ptr 0xc4[SI] 
219B    85 C0                     TEST        AX,AX 
219D    75 03                     JNE         L$333 
219F                          L$332:
219F    E9 91 00                  JMP         L$339 
21A2                          L$333:
21A2    85 DB                     TEST        BX,BX 
21A4    74 F9                     JE          L$332 
21A6    89 DF                     MOV         DI,BX 
21A8    39 C3                     CMP         BX,AX 
21AA    76 02                     JBE         L$334 
21AC    89 C7                     MOV         DI,AX 
21AE                          L$334:
21AE    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
21B4    74 1A                     JE          L$335 
21B6    57                        PUSH        DI 
21B7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
21BA    FF B4 C4 00               PUSH        word ptr 0xc4[SI] 
21BE    1E                        PUSH        DS 
21BF    56                        PUSH        SI 
21C0    B8 00 00                  MOV         AX,tcp_DATA1 
21C3    50                        PUSH        AX 
21C4    B8 BE 09                  MOV         AX,offset L$450 
21C7    50                        PUSH        AX 
21C8    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
21CD    83 C4 0C                  ADD         SP,0x000c 
21D0                          L$335:
21D0    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
21D3    29 BC C4 00               SUB         word ptr 0xc4[SI],DI 
21D7    8B 84 C0 00               MOV         AX,word ptr 0xc0[SI] 
21DB    01 F8                     ADD         AX,DI 
21DD    3B 84 C6 00               CMP         AX,word ptr 0xc6[SI] 
21E1    73 5C                     JAE         L$341 
21E3    57                        PUSH        DI 
21E4    8B 9C BC 00               MOV         BX,word ptr 0xbc[SI] 
21E8    8B 8C BE 00               MOV         CX,word ptr 0xbe[SI] 
21EC    03 9C C0 00               ADD         BX,word ptr 0xc0[SI] 
21F0    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
21F3    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
21F6    9A 00 00 00 00            CALL        memcpy_ 
21FB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
21FE    01 BC C0 00               ADD         word ptr 0xc0[SI],DI 
2202                          L$336:
2202    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2205    8B 84 C6 00               MOV         AX,word ptr 0xc6[SI] 
2209    2B 84 C4 00               SUB         AX,word ptr 0xc4[SI] 
220D    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
2211    75 2A                     JNE         L$340 
2213                          L$337:
2213    31 DB                     XOR         BX,BX 
2215    89 F0                     MOV         AX,SI 
2217    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
221A    E8 00 00                  CALL        void near TcpSocket::sendPureAck( bool ) 
221D    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Tcp::OurWindowReopened,0x0001 
2223    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Tcp::OurWindowReopened+0x2,0x0000 
2229                          L$338:
2229    89 F8                     MOV         AX,DI 
222B    89 EC                     MOV         SP,BP 
222D    5D                        POP         BP 
222E    5F                        POP         DI 
222F    5E                        POP         SI 
2230    CA 02 00                  RETF        0x0002 
2233                          L$339:
2233    31 C0                     XOR         AX,AX 
2235    89 EC                     MOV         SP,BP 
2237    5D                        POP         BP 
2238    5F                        POP         DI 
2239    5E                        POP         SI 
223A    CA 02 00                  RETF        0x0002 
223D                          L$340:
223D    EB 55                     JMP         L$342 
223F                          L$341:
223F    8B 84 C6 00               MOV         AX,word ptr 0xc6[SI] 
2243    89 46 F6                  MOV         word ptr -0xa[BP],AX 
2246    8B 84 C0 00               MOV         AX,word ptr 0xc0[SI] 
224A    29 46 F6                  SUB         word ptr -0xa[BP],AX 
224D    FF 76 F6                  PUSH        word ptr -0xa[BP] 
2250    8B 9C BC 00               MOV         BX,word ptr 0xbc[SI] 
2254    8B 8C BE 00               MOV         CX,word ptr 0xbe[SI] 
2258    01 C3                     ADD         BX,AX 
225A    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
225D    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
2260    9A 00 00 00 00            CALL        memcpy_ 
2265    89 F8                     MOV         AX,DI 
2267    2B 46 F6                  SUB         AX,word ptr -0xa[BP] 
226A    89 46 F4                  MOV         word ptr -0xc[BP],AX 
226D    50                        PUSH        AX 
226E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2271    8B 9C BC 00               MOV         BX,word ptr 0xbc[SI] 
2275    8B 8C BE 00               MOV         CX,word ptr 0xbe[SI] 
2279    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
227C    03 46 F6                  ADD         AX,word ptr -0xa[BP] 
227F    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
2282    9A 00 00 00 00            CALL        memcpy_ 
2287    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
228A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
228D    89 84 C0 00               MOV         word ptr 0xc0[SI],AX 
2291    E9 6E FF                  JMP         L$336 
2294                          L$342:
2294    8B 9C C6 00               MOV         BX,word ptr 0xc6[SI] 
2298    D1 EB                     SHR         BX,0x01 
229A    3B 5E F8                  CMP         BX,word ptr -0x8[BP] 
229D    76 8A                     JBE         L$338 
229F    39 D8                     CMP         AX,BX 
22A1    72 03                     JB          L$343 
22A3    E9 6D FF                  JMP         L$337 
22A6                          L$343:
22A6    89 F8                     MOV         AX,DI 
22A8    89 EC                     MOV         SP,BP 
22AA    5D                        POP         BP 
22AB    5F                        POP         DI 
22AC    5E                        POP         SI 
22AD    CA 02 00                  RETF        0x0002 

Routine Size: 416 bytes,    Routine Base: tcp_TEXT + 2110

22B0                          short far TcpSocket::send( char unsigned far *, short unsigned ):
22B0    56                        PUSH        SI 
22B1    57                        PUSH        DI 
22B2    55                        PUSH        BP 
22B3    89 E5                     MOV         BP,SP 
22B5    83 EC 0C                  SUB         SP,0x000c 
22B8    89 C6                     MOV         SI,AX 
22BA    89 56 FE                  MOV         word ptr -0x2[BP],DX 
22BD    89 5E F4                  MOV         word ptr -0xc[BP],BX 
22C0    89 4E F6                  MOV         word ptr -0xa[BP],CX 
22C3    8E DA                     MOV         DS,DX 
22C5    80 7C 20 05               CMP         byte ptr 0x20[SI],0x05 
22C9    74 5E                     JE          L$348 
22CB    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
22CF    A8 20                     TEST        AL,0x20 
22D1    74 50                     JE          L$347 
22D3                          L$344:
22D3    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
22D9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
22DC    8A 5C 20                  MOV         BL,byte ptr 0x20[SI] 
22DF    30 FF                     XOR         BH,BH 
22E1    D1 E3                     SHL         BX,0x01 
22E3    D1 E3                     SHL         BX,0x01 
22E5    36 FF B7 02 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[]+0x2[BX] 
22EA    36 FF B7 00 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[][BX] 
22EF    FF 34                     PUSH        word ptr [SI] 
22F1    FF 74 06                  PUSH        word ptr 0x6[SI] 
22F4    8A 44 05                  MOV         AL,byte ptr 0x5[SI] 
22F7    30 E4                     XOR         AH,AH 
22F9    50                        PUSH        AX 
22FA    8A 44 04                  MOV         AL,byte ptr 0x4[SI] 
22FD    50                        PUSH        AX 
22FE    8A 44 03                  MOV         AL,byte ptr 0x3[SI] 
2301    50                        PUSH        AX 
2302    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
2305    50                        PUSH        AX 
2306    1E                        PUSH        DS 
2307    56                        PUSH        SI 
2308    B8 00 00                  MOV         AX,tcp_DATA1 
230B    50                        PUSH        AX 
230C    B8 F0 09                  MOV         AX,offset L$451 
230F    50                        PUSH        AX 
2310    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
2315    83 C4 18                  ADD         SP,0x0018 
2318                          L$345:
2318    B8 FF FF                  MOV         AX,0xffff 
231B                          L$346:
231B    89 EC                     MOV         SP,BP 
231D    5D                        POP         BP 
231E    5F                        POP         DI 
231F    5E                        POP         SI 
2320    CA 02 00                  RETF        0x0002 
2323                          L$347:
2323    A8 01                     TEST        AL,0x01 
2325    75 AC                     JNE         L$344 
2327    EB EF                     JMP         L$345 
2329                          L$348:
2329    8B 44 28                  MOV         AX,word ptr 0x28[SI] 
232C    85 C0                     TEST        AX,AX 
232E    74 EB                     JE          L$346 
2330    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
2335                          L$349:
2335    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
2338    3B 46 0A                  CMP         AX,word ptr 0xa[BP] 
233B    72 03                     JB          L$351 
233D                          L$350:
233D    E9 96 00                  JMP         L$359 
2340                          L$351:
2340    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2343    89 F3                     MOV         BX,SI 
2345    83 C3 2A                  ADD         BX,0x002a 
2348    83 7F 04 04               CMP         word ptr 0x4[BX],0x0004 
234C    73 EF                     JAE         L$350 
234E    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far TcpBuffer::freeXmitBuffers 
2352    84 C0                     TEST        AL,AL 
2354    74 71                     JE          L$356 
2356    36 FE 0E 00 00            DEC         byte ptr SS:char unsigned far TcpBuffer::freeXmitBuffers 
235B    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far TcpBuffer::freeXmitBuffers 
235F    30 E4                     XOR         AH,AH 
2361    89 C7                     MOV         DI,AX 
2363    D1 E7                     SHL         DI,0x01 
2365    D1 E7                     SHL         DI,0x01 
2367    36 8B 9D 00 00            MOV         BX,word ptr SS:TcpBuffer far * far TcpBuffer::xmitBuffers[][DI] 
236C    36 8B 85 02 00            MOV         AX,word ptr SS:TcpBuffer far * far TcpBuffer::xmitBuffers[]+0x2[DI] 
2371                          L$352:
2371    89 5E F8                  MOV         word ptr -0x8[BP],BX 
2374    89 46 FA                  MOV         word ptr -0x6[BP],AX 
2377    85 C0                     TEST        AX,AX 
2379    75 04                     JNE         L$353 
237B    85 DB                     TEST        BX,BX 
237D    74 57                     JE          L$359 
237F                          L$353:
237F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2382    8B 44 26                  MOV         AX,word ptr 0x26[SI] 
2385    3B 44 28                  CMP         AX,word ptr 0x28[SI] 
2388    73 43                     JAE         L$357 
238A    89 C3                     MOV         BX,AX 
238C                          L$354:
238C    89 DF                     MOV         DI,BX 
238E    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
2391    2B 46 FC                  SUB         AX,word ptr -0x4[BP] 
2394    39 D8                     CMP         AX,BX 
2396    72 3A                     JB          L$358 
2398                          L$355:
2398    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
239B    05 4C 00                  ADD         AX,0x004c 
239E    57                        PUSH        DI 
239F    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
23A2    03 5E FC                  ADD         BX,word ptr -0x4[BP] 
23A5    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
23A8    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
23AB    9A 00 00 00 00            CALL        memcpy_ 
23B0    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
23B3    89 7F 04                  MOV         word ptr 0x4[BX],DI 
23B6    8C D9                     MOV         CX,DS 
23B8    89 F0                     MOV         AX,SI 
23BA    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
23BD    0E                        PUSH        CS 
23BE    E8 00 00                  CALL        short far TcpSocket::enqueue( TcpBuffer far * ) 
23C1    01 7E FC                  ADD         word ptr -0x4[BP],DI 
23C4    E9 6E FF                  JMP         L$349 
23C7                          L$356:
23C7    31 DB                     XOR         BX,BX 
23C9    30 E4                     XOR         AH,AH 
23CB    EB A4                     JMP         L$352 
23CD                          L$357:
23CD    8B 5C 28                  MOV         BX,word ptr 0x28[SI] 
23D0    EB BA                     JMP         L$354 
23D2                          L$358:
23D2    89 C7                     MOV         DI,AX 
23D4    EB C2                     JMP         L$355 
23D6                          L$359:
23D6    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
23D9    89 EC                     MOV         SP,BP 
23DB    5D                        POP         BP 
23DC    5F                        POP         DI 
23DD    5E                        POP         SI 
23DE    CA 02 00                  RETF        0x0002 
23E1    FC                        CLD         

Routine Size: 306 bytes,    Routine Base: tcp_TEXT + 22B0

23E2                          void far Tcp::drivePackets2():
23E2    53                        PUSH        BX 
23E3    51                        PUSH        CX 
23E4    52                        PUSH        DX 
23E5    56                        PUSH        SI 
23E6    57                        PUSH        DI 
23E7    55                        PUSH        BP 
23E8    89 E5                     MOV         BP,SP 
23EA    83 EC 0C                  SUB         SP,0x000c 
23ED    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
23F1                          L$360:
23F1    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far TcpSocketMgr::activeSockets 
23F5    3A 46 FE                  CMP         AL,byte ptr -0x2[BP] 
23F8    76 2E                     JBE         L$363 
23FA    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
23FD    30 E4                     XOR         AH,AH 
23FF    89 C3                     MOV         BX,AX 
2401    D1 E3                     SHL         BX,0x01 
2403    D1 E3                     SHL         BX,0x01 
2405    36 8B BF 00 00            MOV         DI,word ptr SS:TcpSocket far * far TcpSocketMgr::socketTable[][BX] 
240A    36 8B 87 02 00            MOV         AX,word ptr SS:TcpSocket far * far TcpSocketMgr::socketTable[]+0x2[BX] 
240F    89 46 F4                  MOV         word ptr -0xc[BP],AX 
2412    8E D8                     MOV         DS,AX 
2414    83 7D 44 00               CMP         word ptr 0x44[DI],0x0000 
2418    75 14                     JNE         L$365 
241A                          L$361:
241A    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
241D    83 7D 2E 00               CMP         word ptr 0x2e[DI],0x0000 
2421    75 08                     JNE         L$364 
2423                          L$362:
2423    FE 46 FE                  INC         byte ptr -0x2[BP] 
2426    EB C9                     JMP         L$360 
2428                          L$363:
2428    E9 C0 00                  JMP         L$372 
242B                          L$364:
242B    E9 C5 01                  JMP         L$380 
242E                          L$365:
242E    89 FB                     MOV         BX,DI 
2430    83 C3 40                  ADD         BX,0x0040 
2433    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
2436    85 C0                     TEST        AX,AX 
2438    74 03                     JE          L$366 
243A    E9 B7 00                  JMP         L$373 
243D                          L$366:
243D    31 DB                     XOR         BX,BX 
243F    8E D8                     MOV         DS,AX 
2441                          L$367:
2441    89 DE                     MOV         SI,BX 
2443    8C 5E F6                  MOV         word ptr -0xa[BP],DS 
2446    36 8B 16 00 00            MOV         DX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
244B    36 A1 02 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
244F    3B 47 0E                  CMP         AX,word ptr 0xe[BX] 
2452    77 07                     JA          L$368 
2454    75 C4                     JNE         L$361 
2456    3B 57 0C                  CMP         DX,word ptr 0xc[BX] 
2459    76 BF                     JBE         L$361 
245B                          L$368:
245B    80 7F 10 0A               CMP         byte ptr 0x10[BX],0x0a 
245F    77 03                     JA          L$369 
2461    E9 A7 00                  JMP         L$375 
2464                          L$369:
2464    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
2468    A8 20                     TEST        AL,0x20 
246A    75 03                     JNE         L$370 
246C    E9 95 00                  JMP         L$374 
246F                          L$370:
246F    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
2475    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
2478    8B 44 40                  MOV         AX,word ptr 0x40[SI] 
247B    8B 5C 42                  MOV         BX,word ptr 0x42[SI] 
247E    86 E0                     XCHG        AL,AH 
2480    86 FB                     XCHG        BL,BH 
2482    93                        XCHG        AX,BX 
2483    53                        PUSH        BX 
2484    50                        PUSH        AX 
2485    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
2488    8B 44 3C                  MOV         AX,word ptr 0x3c[SI] 
248B    8B 5C 3E                  MOV         BX,word ptr 0x3e[SI] 
248E    86 E0                     XCHG        AL,AH 
2490    86 FB                     XCHG        BL,BH 
2492    93                        XCHG        AX,BX 
2493    53                        PUSH        BX 
2494    50                        PUSH        AX 
2495    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
2498    8A 44 10                  MOV         AL,byte ptr 0x10[SI] 
249B    30 E4                     XOR         AH,AH 
249D    50                        PUSH        AX 
249E    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
24A1    8A 45 20                  MOV         AL,byte ptr 0x20[DI] 
24A4    89 C3                     MOV         BX,AX 
24A6    D1 E3                     SHL         BX,0x01 
24A8    D1 E3                     SHL         BX,0x01 
24AA    36 FF B7 02 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[]+0x2[BX] 
24AF    36 FF B7 00 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[][BX] 
24B4    FF 35                     PUSH        word ptr [DI] 
24B6    FF 75 06                  PUSH        word ptr 0x6[DI] 
24B9    8A 45 05                  MOV         AL,byte ptr 0x5[DI] 
24BC    50                        PUSH        AX 
24BD    8A 45 04                  MOV         AL,byte ptr 0x4[DI] 
24C0    50                        PUSH        AX 
24C1    8A 45 03                  MOV         AL,byte ptr 0x3[DI] 
24C4    50                        PUSH        AX 
24C5    8A 45 02                  MOV         AL,byte ptr 0x2[DI] 
24C8    50                        PUSH        AX 
24C9    1E                        PUSH        DS 
24CA    57                        PUSH        DI 
24CB    B8 00 00                  MOV         AX,tcp_DATA1 
24CE    50                        PUSH        AX 
24CF    B8 35 0A                  MOV         AX,offset L$452 
24D2    50                        PUSH        AX 
24D3    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
24D8    83 C4 22                  ADD         SP,0x0022 
24DB                          L$371:
24DB    89 F8                     MOV         AX,DI 
24DD    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
24E0    0E                        PUSH        CS 
24E1    E8 00 00                  CALL        void far TcpSocket::destroy() 
24E4    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
24E7    C6 45 23 04               MOV         byte ptr 0x23[DI],0x04 
24EB                          L$372:
24EB    89 EC                     MOV         SP,BP 
24ED    5D                        POP         BP 
24EE    5F                        POP         DI 
24EF    5E                        POP         SI 
24F0    5A                        POP         DX 
24F1    59                        POP         CX 
24F2    5B                        POP         BX 
24F3    CB                        RETF        
24F4                          L$373:
24F4    8B 07                     MOV         AX,word ptr [BX] 
24F6    D1 E0                     SHL         AX,0x01 
24F8    D1 E0                     SHL         AX,0x01 
24FA    89 DE                     MOV         SI,BX 
24FC    01 C6                     ADD         SI,AX 
24FE    C5 5C 06                  LDS         BX,dword ptr 0x6[SI] 
2501    E9 3D FF                  JMP         L$367 
2504                          L$374:
2504    A8 01                     TEST        AL,0x01 
2506    74 D3                     JE          L$371 
2508    E9 64 FF                  JMP         L$370 
250B                          L$375:
250B    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
250E    D1 A5 CE 00               SHL         word ptr 0xce[DI],0x01 
2512    81 BD CE 00 B5 00         CMP         word ptr 0xce[DI],0x00b5 
2518    76 06                     JBE         L$376 
251A    C7 85 CE 00 B5 00         MOV         word ptr 0xce[DI],0x00b5 
2520                          L$376:
2520    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
2523    89 54 08                  MOV         word ptr 0x8[SI],DX 
2526    89 44 0A                  MOV         word ptr 0xa[SI],AX 
2529    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
252C    8B 9D D0 00               MOV         BX,word ptr 0xd0[DI] 
2530    D1 E3                     SHL         BX,0x01 
2532    D1 E3                     SHL         BX,0x01 
2534    03 9D CE 00               ADD         BX,word ptr 0xce[DI] 
2538    31 C9                     XOR         CX,CX 
253A    01 DA                     ADD         DX,BX 
253C    11 C8                     ADC         AX,CX 
253E    83 C2 02                  ADD         DX,0x0002 
2541    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
2544    89 54 0C                  MOV         word ptr 0xc[SI],DX 
2547    11 C8                     ADC         AX,CX 
2549    89 44 0E                  MOV         word ptr 0xe[SI],AX 
254C    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Tcp::Packets_Retransmitted,0x0001 
2552    36 11 0E 02 00            ADC         word ptr SS:long unsigned far Tcp::Packets_Retransmitted+0x2,CX 
2557    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
255B    A8 20                     TEST        AL,0x20 
255D    75 03                     JNE         L$377 
255F    E9 8A 00                  JMP         L$379 
2562                          L$377:
2562    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
2568    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
256B    FF B5 D0 00               PUSH        word ptr 0xd0[DI] 
256F    FF B5 CE 00               PUSH        word ptr 0xce[DI] 
2573    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
2576    8B 44 40                  MOV         AX,word ptr 0x40[SI] 
2579    8B 5C 42                  MOV         BX,word ptr 0x42[SI] 
257C    86 E0                     XCHG        AL,AH 
257E    86 FB                     XCHG        BL,BH 
2580    93                        XCHG        AX,BX 
2581    53                        PUSH        BX 
2582    50                        PUSH        AX 
2583    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
2586    8B 44 3C                  MOV         AX,word ptr 0x3c[SI] 
2589    8B 5C 3E                  MOV         BX,word ptr 0x3e[SI] 
258C    86 E0                     XCHG        AL,AH 
258E    86 FB                     XCHG        BL,BH 
2590    93                        XCHG        AX,BX 
2591    53                        PUSH        BX 
2592    50                        PUSH        AX 
2593    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
2596    8A 44 10                  MOV         AL,byte ptr 0x10[SI] 
2599    30 E4                     XOR         AH,AH 
259B    50                        PUSH        AX 
259C    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
259F    8A 45 20                  MOV         AL,byte ptr 0x20[DI] 
25A2    89 C3                     MOV         BX,AX 
25A4    D1 E3                     SHL         BX,0x01 
25A6    D1 E3                     SHL         BX,0x01 
25A8    36 FF B7 02 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[]+0x2[BX] 
25AD    36 FF B7 00 00            PUSH        word ptr SS:char far * far TcpSocket::StateDesc[][BX] 
25B2    FF 35                     PUSH        word ptr [DI] 
25B4    FF 75 06                  PUSH        word ptr 0x6[DI] 
25B7    8A 45 05                  MOV         AL,byte ptr 0x5[DI] 
25BA    50                        PUSH        AX 
25BB    8A 45 04                  MOV         AL,byte ptr 0x4[DI] 
25BE    50                        PUSH        AX 
25BF    8A 45 03                  MOV         AL,byte ptr 0x3[DI] 
25C2    50                        PUSH        AX 
25C3    8A 45 02                  MOV         AL,byte ptr 0x2[DI] 
25C6    50                        PUSH        AX 
25C7    1E                        PUSH        DS 
25C8    57                        PUSH        DI 
25C9    B8 00 00                  MOV         AX,tcp_DATA1 
25CC    50                        PUSH        AX 
25CD    B8 98 0A                  MOV         AX,offset L$453 
25D0    50                        PUSH        AX 
25D1    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
25D6    83 C4 26                  ADD         SP,0x0026 
25D9                          L$378:
25D9    89 F3                     MOV         BX,SI 
25DB    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
25DE    89 F8                     MOV         AX,DI 
25E0    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
25E3    E8 00 00                  CALL        void near TcpSocket::resendPacket( TcpBuffer far * ) 
25E6    FE 46 FE                  INC         byte ptr -0x2[BP] 
25E9    E9 05 FE                  JMP         L$360 
25EC                          L$379:
25EC    A8 01                     TEST        AL,0x01 
25EE    74 E9                     JE          L$378 
25F0    E9 6F FF                  JMP         L$377 
25F3                          L$380:
25F3    89 FB                     MOV         BX,DI 
25F5    83 C3 40                  ADD         BX,0x0040 
25F8    83 7F 04 04               CMP         word ptr 0x4[BX],0x0004 
25FC    72 03                     JB          L$382 
25FE                          L$381:
25FE    E9 22 FE                  JMP         L$362 
2601                          L$382:
2601    89 FE                     MOV         SI,DI 
2603    83 C6 2A                  ADD         SI,0x002a 
2606    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
2609    85 C0                     TEST        AX,AX 
260B    75 4B                     JNE         L$385 
260D    31 F6                     XOR         SI,SI 
260F                          L$383:
260F    89 46 FC                  MOV         word ptr -0x4[BP],AX 
2612    89 76 F8                  MOV         word ptr -0x8[BP],SI 
2615    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
2618    89 46 FA                  MOV         word ptr -0x6[BP],AX 
261B    8E D8                     MOV         DS,AX 
261D    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
2620    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
2623    3B 45 28                  CMP         AX,word ptr 0x28[DI] 
2626    76 42                     JBE         L$386 
2628    36 8B 16 00 00            MOV         DX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
262D    36 A1 02 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
2631    89 D1                     MOV         CX,DX 
2633    2B 4D 18                  SUB         CX,word ptr 0x18[DI] 
2636    89 C3                     MOV         BX,AX 
2638    1B 5D 1A                  SBB         BX,word ptr 0x1a[DI] 
263B    75 05                     JNE         L$384 
263D    83 F9 12                  CMP         CX,0x0012 
2640    76 BC                     JBE         L$381 
2642                          L$384:
2642    89 55 18                  MOV         word ptr 0x18[DI],DX 
2645    89 45 1A                  MOV         word ptr 0x1a[DI],AX 
2648    BB 01 00                  MOV         BX,0x0001 
264B    89 F8                     MOV         AX,DI 
264D    8C DA                     MOV         DX,DS 
264F    E8 00 00                  CALL        void near TcpSocket::sendPureAck( bool ) 
2652    FE 46 FE                  INC         byte ptr -0x2[BP] 
2655    E9 99 FD                  JMP         L$360 
2658                          L$385:
2658    8B 04                     MOV         AX,word ptr [SI] 
265A    D1 E0                     SHL         AX,0x01 
265C    D1 E0                     SHL         AX,0x01 
265E    89 F3                     MOV         BX,SI 
2660    01 C3                     ADD         BX,AX 
2662    8B 77 06                  MOV         SI,word ptr 0x6[BX] 
2665    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
2668    EB A5                     JMP         L$383 
266A                          L$386:
266A    89 F3                     MOV         BX,SI 
266C    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
266F    89 F8                     MOV         AX,DI 
2671    8C DA                     MOV         DX,DS 
2673    E8 00 00                  CALL        char signed near TcpSocket::sendPacket( TcpBuffer far * ) 
2676    84 C0                     TEST        AL,AL 
2678    75 84                     JNE         L$381 
267A    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
267D    FE 44 10                  INC         byte ptr 0x10[SI] 
2680    36 8B 1E 00 00            MOV         BX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
2685    36 A1 02 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
2689    89 5C 08                  MOV         word ptr 0x8[SI],BX 
268C    89 44 0A                  MOV         word ptr 0xa[SI],AX 
268F    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
2692    8B 85 D0 00               MOV         AX,word ptr 0xd0[DI] 
2696    D1 E0                     SHL         AX,0x01 
2698    D1 E0                     SHL         AX,0x01 
269A    03 85 CE 00               ADD         AX,word ptr 0xce[DI] 
269E    31 DB                     XOR         BX,BX 
26A0    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
26A3    03 44 08                  ADD         AX,word ptr 0x8[SI] 
26A6    13 5C 0A                  ADC         BX,word ptr 0xa[SI] 
26A9    05 02 00                  ADD         AX,0x0002 
26AC    89 44 0C                  MOV         word ptr 0xc[SI],AX 
26AF    83 D3 00                  ADC         BX,0x0000 
26B2    89 5C 0E                  MOV         word ptr 0xe[SI],BX 
26B5    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
26B8    89 FE                     MOV         SI,DI 
26BA    83 C6 2A                  ADD         SI,0x002a 
26BD    83 7C 04 00               CMP         word ptr 0x4[SI],0x0000 
26C1    75 3C                     JNE         L$389 
26C3                          L$387:
26C3    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
26C6    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
26C9    25 01 00                  AND         AX,0x0001 
26CC    36 FF 0E 00 00            DEC         word ptr SS:short unsigned far Tcp::Pending_Outgoing 
26D1    3D 01 00                  CMP         AX,0x0001 
26D4    75 37                     JNE         L$390 
26D6    80 7F 13 00               CMP         byte ptr 0x13[BX],0x00 
26DA    75 03                     JNE         L$388 
26DC    E9 3B FD                  JMP         L$361 
26DF                          L$388:
26DF    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far TcpBuffer::freeXmitBuffers 
26E3    89 C3                     MOV         BX,AX 
26E5    D1 E3                     SHL         BX,0x01 
26E7    D1 E3                     SHL         BX,0x01 
26E9    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
26EC    36 89 B7 00 00            MOV         word ptr SS:TcpBuffer far * far TcpBuffer::xmitBuffers[][BX],SI 
26F1    36 8C 9F 02 00            MOV         word ptr SS:TcpBuffer far * far TcpBuffer::xmitBuffers[]+0x2[BX],DS 
26F6    FE C0                     INC         AL 
26F8    36 A2 00 00               MOV         byte ptr SS:char unsigned far TcpBuffer::freeXmitBuffers,AL 
26FC    E9 1B FD                  JMP         L$361 
26FF                          L$389:
26FF    FF 04                     INC         word ptr [SI] 
2701    C6 44 01 00               MOV         byte ptr 0x1[SI],0x00 
2705    80 24 03                  AND         byte ptr [SI],0x03 
2708    FF 4C 04                  DEC         word ptr 0x4[SI] 
270B    EB B6                     JMP         L$387 
270D                          L$390:
270D    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
2710    89 FE                     MOV         SI,DI 
2712    83 C6 40                  ADD         SI,0x0040 
2715    83 7C 04 04               CMP         word ptr 0x4[SI],0x0004 
2719    75 08                     JNE         L$391 
271B    36 FF 06 00 00            INC         word ptr SS:short unsigned far Tcp::Pending_Sent 
2720    E9 F7 FC                  JMP         L$361 
2723                          L$391:
2723    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
2726    D1 E0                     SHL         AX,0x01 
2728    D1 E0                     SHL         AX,0x01 
272A    89 F3                     MOV         BX,SI 
272C    01 C3                     ADD         BX,AX 
272E    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
2731    89 47 06                  MOV         word ptr 0x6[BX],AX 
2734    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2737    89 47 08                  MOV         word ptr 0x8[BX],AX 
273A    FF 44 02                  INC         word ptr 0x2[SI] 
273D    C6 44 03 00               MOV         byte ptr 0x3[SI],0x00 
2741    80 64 02 03               AND         byte ptr 0x2[SI],0x03 
2745    FF 44 04                  INC         word ptr 0x4[SI] 
2748    36 FF 06 00 00            INC         word ptr SS:short unsigned far Tcp::Pending_Sent 
274D    E9 CA FC                  JMP         L$361 

Routine Size: 878 bytes,    Routine Base: tcp_TEXT + 23E2

2750                          short unsigned near TcpHeader::readMSS( TcpHeader far * ):
2750    53                        PUSH        BX 
2751    51                        PUSH        CX 
2752    56                        PUSH        SI 
2753    57                        PUSH        DI 
2754    89 C3                     MOV         BX,AX 
2756    8E DA                     MOV         DS,DX 
2758    B8 18 02                  MOV         AX,0x0218 
275B    8A 57 0C                  MOV         DL,byte ptr 0xc[BX] 
275E    30 F6                     XOR         DH,DH 
2760    D1 FA                     SAR         DX,0x01 
2762    D1 FA                     SAR         DX,0x01 
2764    80 FA 14                  CMP         DL,0x14 
2767    75 03                     JNE         L$393 
2769                          L$392:
2769    E9 14 E3                  JMP         L$105 
276C                          L$393:
276C    30 F6                     XOR         DH,DH 
276E    8C D9                     MOV         CX,DS 
2770    89 DE                     MOV         SI,BX 
2772    01 D6                     ADD         SI,DX 
2774    8C DF                     MOV         DI,DS 
2776    83 C3 14                  ADD         BX,0x0014 
2779    8E DF                     MOV         DS,DI 
277B                          L$394:
277B    39 CF                     CMP         DI,CX 
277D    75 04                     JNE         L$395 
277F    39 F3                     CMP         BX,SI 
2781    74 E6                     JE          L$392 
2783                          L$395:
2783    80 3F 00                  CMP         byte ptr [BX],0x00 
2786    74 E1                     JE          L$392 
2788    80 3F 01                  CMP         byte ptr [BX],0x01 
278B    75 03                     JNE         L$396 
278D    43                        INC         BX 
278E    EB EB                     JMP         L$394 
2790                          L$396:
2790    80 3F 02                  CMP         byte ptr [BX],0x02 
2793    75 0B                     JNE         L$397 
2795    8A 67 02                  MOV         AH,byte ptr 0x2[BX] 
2798    8A 47 03                  MOV         AL,byte ptr 0x3[BX] 
279B    83 C3 04                  ADD         BX,0x0004 
279E    EB DB                     JMP         L$394 
27A0                          L$397:
27A0    8A 57 01                  MOV         DL,byte ptr 0x1[BX] 
27A3    30 F6                     XOR         DH,DH 
27A5    01 D3                     ADD         BX,DX 
27A7    EB D2                     JMP         L$394 

Routine Size: 89 bytes,    Routine Base: tcp_TEXT + 2750

No disassembly errors

List of external references

SYMBOL
-------
__U4D			0585 
_ip_p_chksum		1050 134E 151C 
char far * far TcpSocket::StateDesc[]
			03E6 03EB 06A3 06A8 06F1 06F6 0759 075E 08FE 0903 0B85 0B8A 113E 1143 1955 195A 1C6E 1C73 1CE9 1CEE 1DC7 1DCC 2156 215B 22E8 22ED 24AD 24B2 25AB 25B0 
char far Trace_Severity	007D 00D2 02C9 0337 03D4 0690 08EB 0B73 0BDA 123D 13EE 144B 1532 1943 1BD8 1C5C 1DB5 2144 22D6 2472 2565 
char signed far IpHeader::setDestEth( char unsigned far * )
			10D2 1166 1399 
char signed far TcpSocket::isCloseDone()
			07D7 
char signed far TcpSocketMgr::freeSocket( TcpSocket far * )
			0AFD 
char signed near TcpSocket::addToRcvBuf( char unsigned far *, short unsigned )
			1DA4 
char signed near TcpSocket::closeLocal()
			062D 063A 07CF 087B 08A8 
char signed near TcpSocket::connect2( short unsigned, char unsigned far *, short unsigned )
			04B5 05E5 
char signed near TcpSocket::sendPacket( TcpBuffer far * )
			149B 2674 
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
			1048 1346 150D 
char unsigned far TcpBuffer::allocatedXmitBuffers
			0067 010C 011A 
char unsigned far TcpBuffer::freeXmitBuffers
			0063 0111 0963 0991 0996 0C79 0C94 1F41 1F59 2350 2359 235D 26E1 26FA 
char unsigned far TcpSocketMgr::activeSockets
			15A0 23F3 
char unsigned far TcpSocketMgr::pendingAccepts
			1AE6 
fprintf_		0048 
free_			0179 0ABD 
int far Tcp::processPacketData( TcpSocket far *, short unsigned, char unsigned far *, IpHeader far *, TcpHeader far * )
			1AB0 
long unsigned far Tcp::ChecksumErrors
			0004 0009 1569 156F 
long unsigned far Tcp::OurWindowReopened
			2220 2226 
long unsigned far Tcp::Packets_DroppedNoSpace
			000E 0013 1CA7 1CAD 
long unsigned far Tcp::Packets_Received
			002C 0031 1592 1598 
long unsigned far Tcp::Packets_Retransmitted
			0022 0027 254F 2555 
long unsigned far Tcp::Packets_Sent
			0036 003B 0E0A 0E10 12F5 12FB 
long unsigned far Tcp::Packets_SeqOrAckError
			0018 001D 1BA6 1BAC 
long unsigned far Tcp::SentZeroWindowProbe
			1484 148A 
long unsigned volatile far Timer_CurrentTicks
			01E6 01EA 04C2 04C7 0567 0571 0598 059F 05A6 05AB 0822 0827 0882 0887 08C8 08CC 0C98 0C9D 167C 1681 1A12 1A17 1E53 1E57 2449 244D 262B 262F 2683 2687 
malloc_			00B1 030E 
memcpy_			207A 20D4 20F8 21F7 2261 2283 23AC 
memset_			01AF 
rand_			01B4 01BB 
short far TcpSocket::enqueue( TcpBuffer far * )
			0492 0740 178C 1883 23BF 
short unsigned far Arp::pendingEntries
			0510 0800 
short unsigned far Tcp::Pending_Outgoing
			055A 0815 097B 0CDA 26CF 
short unsigned far Tcp::Pending_Sent
			0504 080D 098C 1F31 271E 274B 
short unsigned far TcpSocketMgr::MSS_to_advertise
			00A5 0B21 0F01 0FA6 1229 
short unsigned far Trace_Debugging
			0070 00C9 019D 02C1 032E 0375 038B 03C7 0448 052A 05B3 05F2 0663 0683 06DC 0717 078A 07C5 0871 08DE 0A8F 0B2B 0B6A 0BD1 0C48 0D3A 0DE9 0FE2 1177 11D7 1234 13E1 1432 1529 1616 1746 17B8 1822 1893 1933 1A7F 1BCB 1C53 1CD7 1DAC 1E1E 1EDA 1F00 204C 213B 21B1 22CD 2466 2559 
short unsigned near TcpHeader::readMSS( TcpHeader far * )
			0B15 
TcpBuffer far * far TcpBuffer::xmitBuffers[]
			0144 0149 014E 09D9 09DE 0A2E 0A33 0C89 0C8E 1F4E 1F53 236A 236F 26EF 26F4 
TcpSocket far * far TcpSocketMgr::socketTable[]
			15B3 2408 240D 
void far * far TcpBuffer::xmitBuffersMemPtr
			0102 0107 0167 016C 
void far Arp::driveArp2()
			0516 0806 
void far Buffer_free( char unsigned const far * )
			09B0 0A76 1579 1AD7 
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
			0932 0946 1768 24E2 
void far TcpSocket::reinit()
			0188 
void far TcpSocketMgr::makeActive( TcpSocket far * )
			0441 
void far TcpSocketMgr::makeInactive( TcpSocket far * )
			0AA6 
void far Trace_tprintf( char far *, ... )
			0090 00DE 02A2 02F1 035E 039F 040F 0472 053E 05C5 0619 06CA 0701 0725 076B 079B 083C 089C 0925 0AEF 0B48 0B97 0BEF 0C56 0DB3 100E 1150 1185 11E5 1271 1421 1459 155F 1627 1754 17C6 1830 18A7 197E 1A8D 1C00 1C99 1D12 1EF6 1F19 1F70 20A8 217F 21C9 2311 24D4 25D2 
void near Tcp::process2( char unsigned far *, IpHeader far *, TcpHeader far *, TcpSocket far * )
			164A 
void near TcpSocket::clearQueues()
			0A99 186C 1B1C 
void near TcpSocket::removeSentPackets( long unsigned )
			17EC 1A31 
void near TcpSocket::resendPacket( TcpBuffer far * )
			25E4 
void near TcpSocket::sendPureAck( bool )
			1B99 221B 2650 
void near TcpSocket::sendResetPacket( IpHeader far *, TcpHeader far *, short unsigned )
			1611 17DC 1B2D 
void near TcpSocket::setMaxEnqueueSize( TcpHeader far * )
			1811 185A 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA WORD USE16 0000003C bytes
0000                          char far * far TcpSocket::StateDesc[]:
0000    FC 0A 00 00                                     DD	L$454
0004    FF 0A 00 00                                     DD	L$455
0008    06 0B 00 00                                     DD	L$456
000C    0D 0B 00 00                                     DD	L$457
0010    16 0B 00 00                                     DD	L$458
0014    21 0B 00 00                                     DD	L$459
0018    2D 0B 00 00                                     DD	L$460
001C    38 0B 00 00                                     DD	L$461
0020    41 0B 00 00                                     DD	L$462
0024    4C 0B 00 00                                     DD	L$463
0028    57 0B 00 00                                     DD	L$464
002C    5F 0B 00 00                                     DD	L$465
0030    69 0B 00 00                                     DD	L$466
0034    75 0B 00 00                                     DD	L$467
0038    82 0B 00 00                                     DD	L$468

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
0000                          L$398:
0000    54 63 70 3A 20 53 65 6E 74 20 25 6C 75 20 52 63 Tcp: Sent %lu Rc
0010    76 64 20 25 6C 75 20 52 65 74 72 61 6E 73 20 25 vd %lu Retrans %
0020    6C 75 20 53 65 71 2F 41 63 6B 20 65 72 72 73 20 lu Seq/Ack errs 
0030    25 6C 75 20 44 72 6F 70 70 65 64 20 25 6C 75 0A %lu Dropped %lu.
0040    20 20 20 20 20 43 68 65 63 6B 73 75 6D 20 65 72      Checksum er
0050    72 73 20 25 6C 75 0A 00                         rs %lu..
0058                          L$399:
0058    54 63 70 3A 20 54 63 70 42 75 66 66 65 72 73 20 Tcp: TcpBuffers 
0068    70 61 72 6D 20 28 25 75 29 20 74 6F 6F 20 62 69 parm (%u) too bi
0078    67 2C 20 6C 69 6D 69 74 3D 25 75 3A 0A 00       g, limit=%u:..
0086                          L$400:
0086    54 63 70 3A 20 4D 65 6D 20 61 6C 6C 6F 63 20 65 Tcp: Mem alloc e
0096    72 72 20 6F 6E 20 54 63 70 42 75 66 66 65 72 73 rr on TcpBuffers
00A6    0A 00                                           ..
00A8                          L$401:
00A8    54 63 70 3A 20 28 25 30 38 6C 78 29 20 52 65 2D Tcp: (%08lx) Re-
00B8    69 6E 69 74 0A 00                               init..
00BE                          L$402:
00BE    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
00CE    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
00DE    20 42 61 64 20 72 65 63 76 42 75 66 66 65 72 53  Bad recvBufferS
00EE    69 7A 65 20 73 70 65 63 69 66 69 65 64 3A 20 25 ize specified: %
00FE    75 0A 00                                        u..
0101                          L$403:
0101    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
0111    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
0121    20 46 61 69 6C 65 64 20 74 6F 20 61 6C 6C 6F 63  Failed to alloc
0131    61 74 65 20 72 63 76 62 75 66 0A 00             ate rcvbuf..
013D                          L$404:
013D    54 63 70 3A 20 28 25 30 38 6C 78 29 20 52 65 63 Tcp: (%08lx) Rec
014D    76 20 62 75 66 66 65 72 20 73 65 74 20 74 6F 20 v buffer set to 
015D    25 75 0A 00                                     %u..
0161                          L$405:
0161    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
0171    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
0181    20 54 72 69 65 64 20 74 6F 20 63 6F 6E 6E 65 63  Tried to connec
0191    74 20 77 69 74 68 20 61 20 6E 6F 6E 20 43 4C 4F t with a non CLO
01A1    53 45 44 20 73 6F 63 6B 65 74 20 28 25 73 29 0A SED socket (%s).
01B1    00                                              .
01B2                          L$406:
01B2    54 63 70 3A 20 28 25 30 38 6C 78 29 20 43 6F 6E Tcp: (%08lx) Con
01C2    6E 65 63 74 69 6E 67 20 74 6F 20 25 64 2E 25 64 necting to %d.%d
01D2    2E 25 64 2E 25 64 3A 25 75 20 66 72 6F 6D 20 70 .%d.%d:%u from p
01E2    6F 72 74 20 25 75 0A 00                         ort %u..
01EA                          L$407:
01EA    54 63 70 3A 20 28 25 30 38 6C 78 29 20 43 6F 6E Tcp: (%08lx) Con
01FA    6E 65 63 74 65 64 0A 00                         nected..
0202                          L$408:
0202    54 63 70 3A 20 28 25 30 38 6C 78 29 20 54 69 6D Tcp: (%08lx) Tim
0212    65 6F 75 74 0A 00                               eout..
0218                          L$409:
0218    54 63 70 3A 20 28 25 30 38 6C 78 29 20 53 68 75 Tcp: (%08lx) Shu
0228    74 64 6F 77 6E 3D 25 64 0A 00                   tdown=%d..
0232                          L$410:
0232    54 63 70 3A 20 28 25 30 38 6C 78 29 20 63 6C 6F Tcp: (%08lx) clo
0242    73 65 4C 6F 63 61 6C 3A 20 53 74 61 74 65 20 77 seLocal: State w
0252    61 73 20 25 73 0A 00                            as %s..
0259                          L$411:
0259    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
0269    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
0279    20 53 68 6F 75 6C 64 20 6E 6F 74 20 63 6C 6F 73  Should not clos
0289    65 20 61 20 73 6F 63 6B 65 74 20 69 6E 20 73 74 e a socket in st
0299    61 74 65 20 25 73 0A 00                         ate %s..
02A1                          L$412:
02A1    20 20 20 20 20 63 6C 6F 73 65 4C 6F 63 61 6C 3A      closeLocal:
02B1    20 53 74 61 74 65 20 69 73 20 6E 6F 77 20 25 73  State is now %s
02C1    0A 00                                           ..
02C3                          L$413:
02C3    20 20 20 20 20 45 6E 71 75 65 75 69 6E 67 20 73      Enqueuing s
02D3    74 61 6E 64 61 6C 6F 6E 65 20 46 49 4E 20 70 6B tandalone FIN pk
02E3    74 0A 00                                        t..
02E6                          L$414:
02E6    20 20 20 20 20 50 69 67 67 79 62 61 63 6B 69 6E      Piggybackin
02F6    67 20 46 49 4E 20 28 25 64 20 6F 75 74 67 6F 69 g FIN (%d outgoi
0306    6E 67 20 70 6B 74 73 29 0A 00                   ng pkts)..
0310                          L$415:
0310    54 63 70 3A 20 28 25 30 38 6C 78 29 20 43 6C 6F Tcp: (%08lx) Clo
0320    73 65 20 28 62 6C 6F 63 6B 69 6E 67 29 0A 00    se (blocking)..
032F                          L$416:
032F    54 63 70 3A 20 28 25 30 38 6C 78 29 20 43 6C 6F Tcp: (%08lx) Clo
033F    73 65 20 28 6E 6F 6E 62 6C 6F 63 6B 69 6E 67 29 se (nonblocking)
034F    0A 00                                           ..
0351                          L$417:
0351    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
0361    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
0371    20 54 69 6D 65 6F 75 74 20 77 61 69 74 69 6E 67  Timeout waiting
0381    20 66 6F 72 20 63 6C 6F 73 65 2C 20 53 74 61 74  for close, Stat
0391    65 20 3D 20 25 73 0A 00                         e = %s..
0399                          L$418:
0399    54 63 70 3A 20 28 25 30 38 6C 78 29 20 44 65 73 Tcp: (%08lx) Des
03A9    74 72 6F 79 20 20 20 46 69 6E 61 6C 20 53 52 54 troy   Final SRT
03B9    54 3A 20 28 25 75 2C 20 25 75 29 0A 00          T: (%u, %u)..
03C6                          L$419:
03C6    54 63 70 3A 20 28 25 30 38 6C 78 29 20 52 65 6D Tcp: (%08lx) Rem
03D6    6F 74 65 20 4D 53 53 3D 25 75 0A 00             ote MSS=%u..
03E2                          L$420:
03E2    54 63 70 3A 20 28 25 30 38 6C 78 29 20 54 72 69 Tcp: (%08lx) Tri
03F2    65 64 20 74 6F 20 65 6E 71 75 65 75 65 20 61 20 ed to enqueue a 
0402    70 61 63 6B 65 74 20 77 68 69 6C 65 20 69 6E 20 packet while in 
0412    73 74 61 74 65 20 25 73 0A 00                   state %s..
041C                          L$421:
041C    54 63 70 3A 20 28 25 30 38 6C 78 29 20 54 72 69 Tcp: (%08lx) Tri
042C    65 64 20 74 6F 20 65 6E 71 75 65 75 65 20 6F 76 ed to enqueue ov
043C    65 72 73 69 7A 65 64 20 73 65 67 6D 65 6E 74 2C ersized segment,
044C    20 6C 65 6E 3D 25 64 0A 00                       len=%d..
0455                          L$422:
0455    54 63 70 3A 20 45 6E 71 75 65 75 65 3A 20 50 69 Tcp: Enqueue: Pi
0465    67 67 79 62 61 63 6B 69 6E 67 20 6F 6E 20 65 78 ggybacking on ex
0475    69 73 74 69 6E 67 20 41 43 4B 0A 00             isting ACK..
0481                          L$423:
0481    54 63 70 3A 20 28 25 30 38 6C 78 29 20 52 65 73 Tcp: (%08lx) Res
0491    65 6E 64 3A 20 42 75 66 3D 25 30 38 6C 78 20 53 end: Buf=%08lx S
04A1    65 71 3D 25 30 38 6C 78 20 54 72 69 65 73 3D 25 eq=%08lx Tries=%
04B1    75 0A 00                                        u..
04B4                          L$424:
04B4    54 63 70 3A 20 28 25 30 38 6C 78 29 20 53 65 6E Tcp: (%08lx) Sen
04C4    64 3A 20 53 74 61 74 65 3D 25 73 20 20 42 75 66 d: State=%s  Buf
04D4    3D 25 30 38 6C 78 20 44 61 74 61 4C 65 6E 3D 25 =%08lx DataLen=%
04E4    75 20 20 52 6D 74 57 69 6E 3D 25 75 0A 00       u  RmtWin=%u..
04F2                          L$425:
04F2    20 20 20 20 20 41 72 70 20 73 61 74 69 73 66 69      Arp satisfi
0502    65 64 0A 00                                     ed..
0506                          L$426:
0506    20 20 20 20 20 53 65 74 20 46 49 4E 20 62 69 74      Set FIN bit
0516    20 6F 6E 20 6C 61 73 74 20 70 61 63 6B 65 74 0A  on last packet.
0526    00                                              .
0527                          L$427:
0527    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
0537    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
0547    20 53 65 6E 74 20 25 75 20 62 79 74 65 73 20 77  Sent %u bytes w
0557    68 65 6E 20 77 69 6E 64 6F 77 20 77 61 73 20 25 hen window was %
0567    75 0A 00                                        u..
056A                          L$428:
056A    20 20 20 20 20 53 65 71 3D 25 30 38 6C 78 20 20      Seq=%08lx  
057A    41 63 6B 3D 25 30 38 6C 78 20 20 4D 79 57 69 6E Ack=%08lx  MyWin
058A    3D 25 75 0A 00                                  =%u..
058F                          L$429:
058F    70 72 6F 62 65 00                               probe.
0595                          L$430:
0595    65 6D 70 74 79 20 61 63 6B 00                   empty ack.
059F                          L$431:
059F    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
05AF    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
05BF    20 53 65 6E 64 69 6E 67 20 25 73 0A 00           Sending %s..
05CC                          L$432:
05CC    54 63 70 3A 20 28 25 30 38 6C 78 29 20 42 61 64 Tcp: (%08lx) Bad
05DC    6E 65 73 73 3A 20 74 72 69 65 64 20 74 6F 20 73 ness: tried to s
05EC    65 6E 64 50 75 72 65 41 63 6B 20 69 6E 20 6E 6F endPureAck in no
05FC    6E 2D 45 53 54 20 73 74 61 74 65 0A 00          n-EST state..
0609                          L$433:
0609    54 63 70 3A 20 42 61 64 20 63 68 6B 73 75 6D 20 Tcp: Bad chksum 
0619    66 72 6F 6D 20 25 64 2E 25 64 2E 25 64 2E 25 64 from %d.%d.%d.%d
0629    3A 25 75 20 74 6F 20 70 6F 72 74 20 25 75 20 6C :%u to port %u l
0639    65 6E 3A 20 25 75 0A 00                         en: %u..
0641                          L$434:
0641    54 63 70 3A 20 4E 6F 20 73 6F 63 6B 65 74 20 66 Tcp: No socket f
0651    6F 72 20 70 61 63 6B 65 74 2C 20 73 65 6E 74 20 or packet, sent 
0661    72 65 73 65 74 0A 00                            reset..
0668                          L$435:
0668    20 20 20 20 20 52 53 54 20 72 65 63 65 69 76 65      RST receive
0678    64 2C 20 67 6F 69 6E 67 20 74 6F 20 43 4C 4F 53 d, going to CLOS
0688    45 44 0A 00                                     ED..
068C                          L$436:
068C    20 20 20 20 20 42 61 64 20 41 43 4B 20 66 6F 72      Bad ACK for
069C    20 73 6F 63 6B 65 74 20 69 6E 20 53 59 4E 5F 53  socket in SYN_S
06AC    45 4E 54 3B 20 73 65 6E 74 20 72 65 73 65 74 0A ENT; sent reset.
06BC    00                                              .
06BD                          L$437:
06BD    20 20 20 20 20 53 69 6D 75 6C 74 61 6E 65 6F 75      Simultaneou
06CD    73 20 61 63 74 69 76 65 20 6F 70 65 6E 73 3B 20 s active opens; 
06DD    67 6F 69 6E 67 20 74 6F 20 53 59 4E 5F 52 45 43 going to SYN_REC
06ED    56 45 44 0A 00                                  VED..
06F2                          L$438:
06F2    20 20 20 20 20 4F 6C 64 65 73 74 20 75 6E 61 63      Oldest unac
0702    6B 65 64 20 73 65 71 3D 25 30 38 6C 78 0A 00    ked seq=%08lx..
0711                          L$439:
0711    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
0721    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
0731    20 53 6F 63 6B 65 74 20 72 65 63 65 69 76 65 64  Socket received
0741    20 72 65 73 65 74 20 69 6E 20 73 74 61 74 65 3A  reset in state:
0751    20 25 73 0A 00                                   %s..
0756                          L$440:
0756    20 20 20 20 20 53 6F 63 6B 65 74 20 6D 6F 76 65      Socket move
0766    64 20 74 6F 20 45 53 54 41 42 20 66 72 6F 6D 20 d to ESTAB from 
0776    53 59 4E 5F 52 45 43 56 45 44 0A 00             SYN_RECVED..
0782                          L$441:
0782    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
0792    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
07A2    20 52 65 73 74 72 69 63 74 69 6E 67 20 77 69 6E  Restricting win
07B2    64 6F 77 20 73 69 7A 65 0A 00                   dow size..
07BC                          L$442:
07BC    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
07CC    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
07DC    20 53 74 61 74 65 3A 20 25 73 20 53 48 55 54 5F  State: %s SHUT_
07EC    52 44 20 73 65 74 2C 20 74 6F 73 73 69 6E 67 20 RD set, tossing 
07FC    69 6E 63 6F 6D 69 6E 67 20 64 61 74 61 20 6C 65 incoming data le
080C    6E 20 25 75 0A 00                               n %u..
0812                          L$443:
0812    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
0822    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
0832    20 53 74 61 74 65 3A 20 25 73 20 44 72 6F 70 70  State: %s Dropp
0842    65 64 20 70 6B 74 3A 20 6E 6F 20 73 70 61 63 65 ed pkt: no space
0852    20 69 6E 20 72 69 6E 67 20 62 75 66 0A 00        in ring buf..
0860                          L$444:
0860    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
0870    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
0880    20 53 74 61 74 65 3A 20 25 73 20 44 72 6F 70 70  State: %s Dropp
0890    65 64 20 70 6B 74 3A 20 72 65 63 76 42 75 66 66 ed pkt: recvBuff
08A0    65 72 20 66 75 6C 6C 0A 00                      er full..
08A9                          L$445:
08A9    54 63 70 3A 20 28 25 30 38 6C 78 29 20 52 65 6D Tcp: (%08lx) Rem
08B9    6F 76 69 6E 67 20 73 65 6E 74 20 70 6B 74 73 20 oving sent pkts 
08C9    77 2F 20 73 65 71 6E 75 6D 20 3C 20 25 30 38 6C w/ seqnum < %08l
08D9    78 20 28 25 64 20 69 6E 20 71 75 65 75 65 29 0A x (%d in queue).
08E9    00                                              .
08EA                          L$446:
08EA    52 54 54 20 53 74 61 74 73 3A 20 28 25 30 38 6C RTT Stats: (%08l
08FA    78 29 20 52 54 54 3A 20 25 35 75 20 20 20 6E 65 x) RTT: %5u   ne
090A    77 53 52 54 54 3A 20 25 35 75 20 20 20 20 44 65 wSRTT: %5u    De
091A    76 3A 20 25 35 75 0A 00                         v: %5u..
0922                          L$447:
0922    20 20 20 20 20 52 65 6D 6F 76 69 6E 67 20 70 6B      Removing pk
0932    74 20 77 69 74 68 20 73 65 71 20 6E 75 6D 20 2B t with seq num +
0942    20 6C 65 6E 20 25 30 38 6C 78 2C 20 6C 65 6E 20  len %08lx, len 
0952    25 75 0A 00                                     %u..
0956                          L$448:
0956    54 63 70 3A 20 28 25 30 38 6C 78 29 20 41 64 64 Tcp: (%08lx) Add
0966    3A 20 52 63 76 42 75 66 45 6E 74 72 69 65 73 3D : RcvBufEntries=
0976    25 75 2C 20 41 64 64 69 6E 67 20 25 75 0A 00    %u, Adding %u..
0985                          L$449:
0985    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
0995    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
09A5    20 54 72 69 65 64 20 72 65 63 76 20 69 6E 20 73  Tried recv in s
09B5    74 61 74 65 20 25 73 0A 00                      tate %s..
09BE                          L$450:
09BE    54 63 70 3A 20 28 25 30 38 6C 78 29 20 52 65 63 Tcp: (%08lx) Rec
09CE    76 3A 20 52 63 76 42 75 66 45 6E 74 72 69 65 73 v: RcvBufEntries
09DE    3D 25 75 2C 20 72 65 6D 6F 76 69 6E 67 20 25 75 =%u, removing %u
09EE    0A 00                                           ..
09F0                          L$451:
09F0    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
0A00    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
0A10    20 54 72 69 65 64 20 74 6F 20 73 65 6E 64 20 61  Tried to send a
0A20    20 70 61 63 6B 65 74 20 77 68 69 6C 65 20 69 6E  packet while in
0A30    20 25 73 0A 00                                   %s..
0A35                          L$452:
0A35    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
0A45    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
0A55    20 53 74 61 74 65 3A 20 25 73 20 54 6F 6F 20 6D  State: %s Too m
0A65    61 6E 79 20 72 65 74 72 69 65 73 20 28 25 75 29 any retries (%u)
0A75    20 6F 6E 20 70 61 63 6B 65 74 20 28 53 45 51 3D  on packet (SEQ=
0A85    25 30 38 6C 78 2C 20 41 43 4B 3D 25 30 38 6C 78 %08lx, ACK=%08lx
0A95    29 0A 00                                        )..
0A98                          L$453:
0A98    54 63 70 3A 20 28 25 30 38 6C 78 29 20 28 25 64 Tcp: (%08lx) (%d
0AA8    2E 25 64 2E 25 64 2E 25 64 3A 25 75 20 25 75 29 .%d.%d.%d:%u %u)
0AB8    20 53 74 61 74 65 3A 20 25 73 20 52 65 74 72 61  State: %s Retra
0AC8    6E 73 3A 20 54 72 69 65 73 3A 20 25 75 20 20 53 ns: Tries: %u  S
0AD8    45 51 3D 25 30 38 6C 78 20 20 41 43 4B 3D 25 30 EQ=%08lx  ACK=%0
0AE8    38 6C 78 20 20 53 52 54 54 20 28 25 75 2C 20 25 8lx  SRTT (%u, %
0AF8    75 29 0A 00                                     u)..
0AFC                          L$454:
0AFC    4E 41 00                                        NA.
0AFF                          L$455:
0AFF    43 4C 4F 53 45 44 00                            CLOSED.
0B06                          L$456:
0B06    4C 49 53 54 45 4E 00                            LISTEN.
0B0D                          L$457:
0B0D    53 59 4E 5F 53 45 4E 54 00                      SYN_SENT.
0B16                          L$458:
0B16    53 59 4E 5F 52 45 43 56 45 44 00                SYN_RECVED.
0B21                          L$459:
0B21    45 53 54 41 42 4C 49 53 48 45 44 00             ESTABLISHED.
0B2D                          L$460:
0B2D    43 4C 4F 53 45 5F 57 41 49 54 00                CLOSE_WAIT.
0B38                          L$461:
0B38    4C 41 53 54 5F 41 43 4B 00                      LAST_ACK.
0B41                          L$462:
0B41    46 49 4E 5F 57 41 49 54 5F 31 00                FIN_WAIT_1.
0B4C                          L$463:
0B4C    46 49 4E 5F 57 41 49 54 5F 32 00                FIN_WAIT_2.
0B57                          L$464:
0B57    43 4C 4F 53 49 4E 47 00                         CLOSING.
0B5F                          L$465:
0B5F    54 49 4D 45 5F 57 41 49 54 00                   TIME_WAIT.
0B69                          L$466:
0B69    46 49 4E 5F 57 41 49 54 5F 31 61 00             FIN_WAIT_1a.
0B75                          L$467:
0B75    43 4C 4F 53 45 5F 57 41 49 54 5F 61 00          CLOSE_WAIT_a.
0B82                          L$468:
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
			tcp_TEXT		00002028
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
			tcp_TEXT		00001C0A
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
			tcp_TEXT		00002110
short far TcpSocket::send( char unsigned far *, short unsigned )
			tcp_TEXT		000022B0
short unsigned far Tcp::Pending_Outgoing
			_BSS			00000022
short unsigned far Tcp::Pending_Sent
			_BSS			00000020
short unsigned near TcpHeader::readMSS( TcpHeader far * )
			tcp_TEXT		00002750
TcpBuffer far * far TcpBuffer::xmitBuffers[]
			_BSS			00000024
void far * far TcpBuffer::xmitBuffersMemPtr
			_BSS			0000004E
void far Tcp::drivePackets2()
			tcp_TEXT		000023E2
void far Tcp::dumpStats( __iobuf far * )
			tcp_TEXT		00000000
void far Tcp::process( char unsigned far *, IpHeader far * )
			tcp_TEXT		000014A4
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
void near Tcp::process2( char unsigned far *, IpHeader far *, TcpHeader far *, TcpSocket far * )
			tcp_TEXT		00001668
void near TcpSocket::clearQueues()
			tcp_TEXT		00000956
void near TcpSocket::removeSentPackets( long unsigned )
			tcp_TEXT		00001E08
void near TcpSocket::resendPacket( TcpBuffer far * )
			tcp_TEXT		00000D24
void near TcpSocket::sendPureAck( bool )
			tcp_TEXT		000013D2
void near TcpSocket::sendResetPacket( IpHeader far *, TcpHeader far *, short unsigned )
			tcp_TEXT		00001292
void near TcpSocket::setMaxEnqueueSize( TcpHeader far * )
			tcp_TEXT		00000B0A
