Module: F:\DOS\MICROWEB\dev\lib\mTCP\TCPLIB\tcpsockm.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: tcpsockm_TEXT PARA USE16 00000454 bytes
0000                          char signed far TcpSocketMgr::init( char unsigned ):
0000    53                        PUSH        BX 
0001    51                        PUSH        CX 
0002    52                        PUSH        DX 
0003    56                        PUSH        SI 
0004    57                        PUSH        DI 
0005    55                        PUSH        BP 
0006    89 E5                     MOV         BP,SP 
0008    83 EC 02                  SUB         SP,0x0002 
000B    36 8A 3E 00 00            MOV         BH,byte ptr SS:char unsigned far TcpSocketMgr::allocatedSockets 
0010    88 C3                     MOV         BL,AL 
0012    84 C0                     TEST        AL,AL 
0014    75 3A                     JNE         L$6 
0016                          L$1:
0016    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
001A    A8 20                     TEST        AL,0x20 
001C    74 30                     JE          L$5 
001E                          L$2:
001E    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
0024    88 D8                     MOV         AL,BL 
0026    30 E4                     XOR         AH,AH 
0028    50                        PUSH        AX 
0029    B8 00 00                  MOV         AX,tcpsockm_DATA1 
002C    50                        PUSH        AX 
002D    B8 00 00                  MOV         AX,offset L$53 
0030    50                        PUSH        AX 
0031    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
0036    83 C4 06                  ADD         SP,0x0006 
0039                          L$3:
0039    36 8A 3E 00 00            MOV         BH,byte ptr SS:char unsigned far TcpSocketMgr::allocatedSockets 
003E    B0 FF                     MOV         AL,0xff 
0040                          L$4:
0040    36 88 3E 00 00            MOV         byte ptr SS:char unsigned far TcpSocketMgr::allocatedSockets,BH 
0045    89 EC                     MOV         SP,BP 
0047    5D                        POP         BP 
0048    5F                        POP         DI 
0049    5E                        POP         SI 
004A    5A                        POP         DX 
004B    59                        POP         CX 
004C    5B                        POP         BX 
004D    CB                        RETF        
004E                          L$5:
004E    EB 6B                     JMP         L$9 
0050                          L$6:
0050    3C 02                     CMP         AL,0x02 
0052    77 C2                     JA          L$1 
0054    88 C2                     MOV         DL,AL 
0056    30 F6                     XOR         DH,DH 
0058    B1 03                     MOV         CL,0x03 
005A    89 D0                     MOV         AX,DX 
005C    D3 E0                     SHL         AX,CL 
005E    29 D0                     SUB         AX,DX 
0060    D1 E0                     SHL         AX,0x01 
0062    D1 E0                     SHL         AX,0x01 
0064    29 D0                     SUB         AX,DX 
0066    D1 E0                     SHL         AX,0x01 
0068    D1 E0                     SHL         AX,0x01 
006A    29 D0                     SUB         AX,DX 
006C    D1 E0                     SHL         AX,0x01 
006E    9A 00 00 00 00            CALL        malloc_ 
0073    89 C7                     MOV         DI,AX 
0075    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0078    85 D2                     TEST        DX,DX 
007A    75 04                     JNE         L$7 
007C    85 C0                     TEST        AX,AX 
007E    74 45                     JE          L$11 
0080                          L$7:
0080    88 DF                     MOV         BH,BL 
0082    30 DB                     XOR         BL,BL 
0084    B1 03                     MOV         CL,0x03 
0086                          L$8:
0086    38 FB                     CMP         BL,BH 
0088    73 6A                     JAE         L$14 
008A    88 DA                     MOV         DL,BL 
008C    30 F6                     XOR         DH,DH 
008E    89 D0                     MOV         AX,DX 
0090    D3 E0                     SHL         AX,CL 
0092    29 D0                     SUB         AX,DX 
0094    D1 E0                     SHL         AX,0x01 
0096    D1 E0                     SHL         AX,0x01 
0098    29 D0                     SUB         AX,DX 
009A    D1 E0                     SHL         AX,0x01 
009C    D1 E0                     SHL         AX,0x01 
009E    29 D0                     SUB         AX,DX 
00A0    D1 E0                     SHL         AX,0x01 
00A2    01 F8                     ADD         AX,DI 
00A4    89 D6                     MOV         SI,DX 
00A6    D1 E6                     SHL         SI,0x01 
00A8    D1 E6                     SHL         SI,0x01 
00AA    36 89 84 00 00            MOV         word ptr SS:TcpSocket far * far TcpSocketMgr::availSocketTable[][SI],AX 
00AF    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
00B2    36 89 84 02 00            MOV         word ptr SS:TcpSocket far * far TcpSocketMgr::availSocketTable[]+0x2[SI],AX 
00B7    FE C3                     INC         BL 
00B9    EB CB                     JMP         L$8 
00BB                          L$9:
00BB    A8 01                     TEST        AL,0x01 
00BD    74 03                     JE          L$10 
00BF    E9 5C FF                  JMP         L$2 
00C2                          L$10:
00C2    E9 74 FF                  JMP         L$3 
00C5                          L$11:
00C5    30 FF                     XOR         BH,BH 
00C7    36 88 3E 00 00            MOV         byte ptr SS:char unsigned far TcpSocketMgr::allocatedSockets,BH 
00CC    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
00D0    A8 20                     TEST        AL,0x20 
00D2    74 19                     JE          L$13 
00D4                          L$12:
00D4    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
00DA    B8 00 00                  MOV         AX,tcpsockm_DATA1 
00DD    50                        PUSH        AX 
00DE    B8 25 00                  MOV         AX,offset L$54 
00E1    50                        PUSH        AX 
00E2    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
00E7    83 C4 04                  ADD         SP,0x0004 
00EA    E9 4C FF                  JMP         L$3 
00ED                          L$13:
00ED    A8 01                     TEST        AL,0x01 
00EF    75 E3                     JNE         L$12 
00F1    E9 45 FF                  JMP         L$3 
00F4                          L$14:
00F4    88 FA                     MOV         DL,BH 
00F6    36 88 3E 00 00            MOV         byte ptr SS:char unsigned far TcpSocketMgr::availSockets,BH 
00FB    30 C0                     XOR         AL,AL 
00FD    36 A2 00 00               MOV         byte ptr SS:char unsigned far TcpSocketMgr::activeSockets,AL 
0101    36 A2 00 00               MOV         byte ptr SS:char unsigned far TcpSocketMgr::pendingAccepts,AL 
0105    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far MyMTU 
0109    2D 28 00                  SUB         AX,0x0028 
010C    36 A3 00 00               MOV         word ptr SS:short unsigned far TcpSocketMgr::MSS_to_advertise,AX 
0110    36 88 3E 00 00            MOV         byte ptr SS:char unsigned far TcpSocketMgr::allocatedSockets,BH 
0115    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
011B    74 1B                     JE          L$15 
011D    50                        PUSH        AX 
011E    36 FF 36 00 00            PUSH        word ptr SS:short unsigned far MyMTU 
0123    88 F8                     MOV         AL,BH 
0125    30 E4                     XOR         AH,AH 
0127    50                        PUSH        AX 
0128    B8 00 00                  MOV         AX,tcpsockm_DATA1 
012B    50                        PUSH        AX 
012C    B8 4E 00                  MOV         AX,offset L$55 
012F    50                        PUSH        AX 
0130    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
0135    83 C4 0A                  ADD         SP,0x000a 
0138                          L$15:
0138    36 8A 3E 00 00            MOV         BH,byte ptr SS:char unsigned far TcpSocketMgr::allocatedSockets 
013D    30 C0                     XOR         AL,AL 
013F    E9 FE FE                  JMP         L$4 

Routine Size: 322 bytes,    Routine Base: tcpsockm_TEXT + 0000

0142                          void far TcpSocketMgr::stop():
0142    52                        PUSH        DX 
0143    36 A1 00 00               MOV         AX,word ptr SS:TcpSocket far * far TcpSocketMgr::socketsMemPtr 
0147    36 8B 16 02 00            MOV         DX,word ptr SS:TcpSocket far * far TcpSocketMgr::socketsMemPtr+0x2 
014C    85 D2                     TEST        DX,DX 
014E    75 06                     JNE         L$16 
0150    85 C0                     TEST        AX,AX 
0152    75 02                     JNE         L$16 
0154    5A                        POP         DX 
0155    CB                        RETF        
0156                          L$16:
0156    9A 00 00 00 00            CALL        free_ 
015B    5A                        POP         DX 
015C    CB                        RETF        
015D    FC                        CLD         

Routine Size: 28 bytes,    Routine Base: tcpsockm_TEXT + 0142

015E                          TcpSocket far * far TcpSocketMgr::getSocket():
015E    53                        PUSH        BX 
015F    51                        PUSH        CX 
0160    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far TcpSocketMgr::availSockets,0x00 
0166    75 29                     JNE         L$19 
0168    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
016C    A8 20                     TEST        AL,0x20 
016E    75 04                     JNE         L$17 
0170    A8 01                     TEST        AL,0x01 
0172    74 16                     JE          L$18 
0174                          L$17:
0174    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
017A    B8 00 00                  MOV         AX,tcpsockm_DATA1 
017D    50                        PUSH        AX 
017E    B8 82 00                  MOV         AX,offset L$56 
0181    50                        PUSH        AX 
0182    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
0187    83 C4 04                  ADD         SP,0x0004 
018A                          L$18:
018A    31 C0                     XOR         AX,AX 
018C    31 D2                     XOR         DX,DX 
018E    59                        POP         CX 
018F    5B                        POP         BX 
0190    CB                        RETF        
0191                          L$19:
0191    36 FE 0E 00 00            DEC         byte ptr SS:char unsigned far TcpSocketMgr::availSockets 
0196    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far TcpSocketMgr::availSockets 
019A    30 E4                     XOR         AH,AH 
019C    89 C3                     MOV         BX,AX 
019E    D1 E3                     SHL         BX,0x01 
01A0    D1 E3                     SHL         BX,0x01 
01A2    36 8B 8F 00 00            MOV         CX,word ptr SS:TcpSocket far * far TcpSocketMgr::availSocketTable[][BX] 
01A7    36 8B 9F 02 00            MOV         BX,word ptr SS:TcpSocket far * far TcpSocketMgr::availSocketTable[]+0x2[BX] 
01AC    89 C8                     MOV         AX,CX 
01AE    89 DA                     MOV         DX,BX 
01B0    9A 00 00 00 00            CALL        void far TcpSocket::reinit() 
01B5    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
01BB    74 12                     JE          L$20 
01BD    53                        PUSH        BX 
01BE    51                        PUSH        CX 
01BF    B8 00 00                  MOV         AX,tcpsockm_DATA1 
01C2    50                        PUSH        AX 
01C3    B8 98 00                  MOV         AX,offset L$57 
01C6    50                        PUSH        AX 
01C7    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
01CC    83 C4 08                  ADD         SP,0x0008 
01CF                          L$20:
01CF    89 C8                     MOV         AX,CX 
01D1    89 DA                     MOV         DX,BX 
01D3    59                        POP         CX 
01D4    5B                        POP         BX 
01D5    CB                        RETF        

Routine Size: 120 bytes,    Routine Base: tcpsockm_TEXT + 015E

01D6                          char signed far TcpSocketMgr::freeSocket( TcpSocket far * ):
01D6    53                        PUSH        BX 
01D7    51                        PUSH        CX 
01D8    56                        PUSH        SI 
01D9    89 C1                     MOV         CX,AX 
01DB    89 D3                     MOV         BX,DX 
01DD    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far TcpSocketMgr::availSockets 
01E1    36 3A 06 00 00            CMP         AL,byte ptr SS:char unsigned far TcpSocketMgr::allocatedSockets 
01E6    75 2A                     JNE         L$24 
01E8    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
01EC    A8 20                     TEST        AL,0x20 
01EE    74 1C                     JE          L$23 
01F0                          L$21:
01F0    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
01F6    BA 00 00                  MOV         DX,tcpsockm_DATA1 
01F9    52                        PUSH        DX 
01FA    BA BC 00                  MOV         DX,offset L$58 
01FD    52                        PUSH        DX 
01FE    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
0203    83 C4 04                  ADD         SP,0x0004 
0206                          L$22:
0206    B0 FF                     MOV         AL,0xff 
0208    5E                        POP         SI 
0209    59                        POP         CX 
020A    5B                        POP         BX 
020B    CB                        RETF        
020C                          L$23:
020C    A8 01                     TEST        AL,0x01 
020E    75 E0                     JNE         L$21 
0210    EB F4                     JMP         L$22 
0212                          L$24:
0212    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
0218    74 12                     JE          L$25 
021A    52                        PUSH        DX 
021B    51                        PUSH        CX 
021C    BA 00 00                  MOV         DX,tcpsockm_DATA1 
021F    52                        PUSH        DX 
0220    BA F2 00                  MOV         DX,offset L$59 
0223    52                        PUSH        DX 
0224    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
0229    83 C4 08                  ADD         SP,0x0008 
022C                          L$25:
022C    36 8A 16 00 00            MOV         DL,byte ptr SS:char unsigned far TcpSocketMgr::availSockets 
0231    30 F6                     XOR         DH,DH 
0233    89 D6                     MOV         SI,DX 
0235    D1 E6                     SHL         SI,0x01 
0237    D1 E6                     SHL         SI,0x01 
0239    36 89 8C 00 00            MOV         word ptr SS:TcpSocket far * far TcpSocketMgr::availSocketTable[][SI],CX 
023E    36 89 9C 02 00            MOV         word ptr SS:TcpSocket far * far TcpSocketMgr::availSocketTable[]+0x2[SI],BX 
0243    30 C0                     XOR         AL,AL 
0245    FE C2                     INC         DL 
0247    36 88 16 00 00            MOV         byte ptr SS:char unsigned far TcpSocketMgr::availSockets,DL 
024C    5E                        POP         SI 
024D    59                        POP         CX 
024E    5B                        POP         BX 
024F    CB                        RETF        

Routine Size: 122 bytes,    Routine Base: tcpsockm_TEXT + 01D6

0250                          TcpSocket far * far TcpSocketMgr::accept():
0250    53                        PUSH        BX 
0251    51                        PUSH        CX 
0252    56                        PUSH        SI 
0253    57                        PUSH        DI 
0254    30 C9                     XOR         CL,CL 
0256                          L$26:
0256    36 3A 0E 00 00            CMP         CL,byte ptr SS:char unsigned far TcpSocketMgr::activeSockets 
025B    73 19                     JAE         L$28 
025D    88 C8                     MOV         AL,CL 
025F    30 E4                     XOR         AH,AH 
0261    89 C6                     MOV         SI,AX 
0263    D1 E6                     SHL         SI,0x01 
0265    D1 E6                     SHL         SI,0x01 
0267    36 C5 9C 00 00            LDS         BX,dword ptr SS:TcpSocket far * far TcpSocketMgr::socketTable[][SI] 
026C    80 7F 22 00               CMP         byte ptr 0x22[BX],0x00 
0270    75 06                     JNE         L$29 
0272                          L$27:
0272    FE C1                     INC         CL 
0274    EB E0                     JMP         L$26 
0276                          L$28:
0276    EB 67                     JMP         L$33 
0278                          L$29:
0278    80 7F 20 05               CMP         byte ptr 0x20[BX],0x05 
027C    73 F4                     JAE         L$27 
027E    36 A1 00 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
0282    36 8B 16 02 00            MOV         DX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
0287    2B 47 14                  SUB         AX,word ptr 0x14[BX] 
028A    1B 57 16                  SBB         DX,word ptr 0x16[BX] 
028D    75 05                     JNE         L$30 
028F    3D B5 00                  CMP         AX,0x00b5 
0292    76 DE                     JBE         L$27 
0294                          L$30:
0294    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
0298    A8 20                     TEST        AL,0x20 
029A    74 71                     JE          L$36 
029C                          L$31:
029C    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
02A2    88 C8                     MOV         AL,CL 
02A4    30 E4                     XOR         AH,AH 
02A6    89 C3                     MOV         BX,AX 
02A8    D1 E3                     SHL         BX,0x01 
02AA    D1 E3                     SHL         BX,0x01 
02AC    36 FF B7 02 00            PUSH        word ptr SS:TcpSocket far * far TcpSocketMgr::socketTable[]+0x2[BX] 
02B1    36 FF B7 00 00            PUSH        word ptr SS:TcpSocket far * far TcpSocketMgr::socketTable[][BX] 
02B6    B8 00 00                  MOV         AX,tcpsockm_DATA1 
02B9    50                        PUSH        AX 
02BA    B8 1D 01                  MOV         AX,offset L$60 
02BD    50                        PUSH        AX 
02BE    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
02C3    83 C4 08                  ADD         SP,0x0008 
02C6                          L$32:
02C6    88 C8                     MOV         AL,CL 
02C8    30 E4                     XOR         AH,AH 
02CA    89 C3                     MOV         BX,AX 
02CC    D1 E3                     SHL         BX,0x01 
02CE    D1 E3                     SHL         BX,0x01 
02D0    36 8B 87 00 00            MOV         AX,word ptr SS:TcpSocket far * far TcpSocketMgr::socketTable[][BX] 
02D5    36 8B 97 02 00            MOV         DX,word ptr SS:TcpSocket far * far TcpSocketMgr::socketTable[]+0x2[BX] 
02DA    9A 00 00 00 00            CALL        void far TcpSocket::destroy() 
02DF                          L$33:
02DF    31 FF                     XOR         DI,DI 
02E1    31 C9                     XOR         CX,CX 
02E3    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far TcpSocketMgr::pendingAccepts,0x00 
02E9    74 51                     JE          L$38 
02EB    30 C0                     XOR         AL,AL 
02ED                          L$34:
02ED    36 3A 06 00 00            CMP         AL,byte ptr SS:char unsigned far TcpSocketMgr::activeSockets 
02F2    73 48                     JAE         L$38 
02F4    88 C2                     MOV         DL,AL 
02F6    30 F6                     XOR         DH,DH 
02F8    89 D6                     MOV         SI,DX 
02FA    D1 E6                     SHL         SI,0x01 
02FC    D1 E6                     SHL         SI,0x01 
02FE    36 C5 9C 00 00            LDS         BX,dword ptr SS:TcpSocket far * far TcpSocketMgr::socketTable[][SI] 
0303    80 7F 22 00               CMP         byte ptr 0x22[BX],0x00 
0307    75 0A                     JNE         L$37 
0309                          L$35:
0309    FE C0                     INC         AL 
030B    EB E0                     JMP         L$34 
030D                          L$36:
030D    A8 01                     TEST        AL,0x01 
030F    75 8B                     JNE         L$31 
0311    EB B3                     JMP         L$32 
0313                          L$37:
0313    80 7F 20 05               CMP         byte ptr 0x20[BX],0x05 
0317    72 F0                     JB          L$35 
0319    89 DF                     MOV         DI,BX 
031B    8C D9                     MOV         CX,DS 
031D    88 77 22                  MOV         byte ptr 0x22[BX],DH 
0320    36 FE 0E 00 00            DEC         byte ptr SS:char unsigned far TcpSocketMgr::pendingAccepts 
0325    36 8B 16 00 00            MOV         DX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
032A    36 A1 02 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
032E    89 57 14                  MOV         word ptr 0x14[BX],DX 
0331    89 47 16                  MOV         word ptr 0x16[BX],AX 
0334    36 F6 06 00 00 20         TEST        byte ptr SS:short unsigned far Trace_Debugging,0x20 
033A    75 09                     JNE         L$39 
033C                          L$38:
033C    89 F8                     MOV         AX,DI 
033E    89 CA                     MOV         DX,CX 
0340    5F                        POP         DI 
0341    5E                        POP         SI 
0342    59                        POP         CX 
0343    5B                        POP         BX 
0344    CB                        RETF        
0345                          L$39:
0345    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far TcpSocketMgr::pendingAccepts 
0349    30 E4                     XOR         AH,AH 
034B    50                        PUSH        AX 
034C    1E                        PUSH        DS 
034D    53                        PUSH        BX 
034E    B8 00 00                  MOV         AX,tcpsockm_DATA1 
0351    50                        PUSH        AX 
0352    B8 49 01                  MOV         AX,offset L$61 
0355    50                        PUSH        AX 
0356    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
035B    83 C4 0A                  ADD         SP,0x000a 
035E    89 F8                     MOV         AX,DI 
0360    89 CA                     MOV         DX,CX 
0362    5F                        POP         DI 
0363    5E                        POP         SI 
0364    59                        POP         CX 
0365    5B                        POP         BX 
0366    CB                        RETF        
0367    FC                        CLD         

Routine Size: 280 bytes,    Routine Base: tcpsockm_TEXT + 0250

0368                          void far TcpSocketMgr::makeActive( TcpSocket far * ):
0368    53                        PUSH        BX 
0369    51                        PUSH        CX 
036A    56                        PUSH        SI 
036B    89 C1                     MOV         CX,AX 
036D    89 D6                     MOV         SI,DX 
036F    30 E4                     XOR         AH,AH 
0371    30 C0                     XOR         AL,AL 
0373                          L$40:
0373    36 8A 16 00 00            MOV         DL,byte ptr SS:char unsigned far TcpSocketMgr::activeSockets 
0378    38 D0                     CMP         AL,DL 
037A    73 20                     JAE         L$42 
037C    88 C2                     MOV         DL,AL 
037E    30 F6                     XOR         DH,DH 
0380    89 D3                     MOV         BX,DX 
0382    D1 E3                     SHL         BX,0x01 
0384    D1 E3                     SHL         BX,0x01 
0386    36 8B 97 00 00            MOV         DX,word ptr SS:TcpSocket far * far TcpSocketMgr::socketTable[][BX] 
038B    36 8B 9F 02 00            MOV         BX,word ptr SS:TcpSocket far * far TcpSocketMgr::socketTable[]+0x2[BX] 
0390    39 F3                     CMP         BX,SI 
0392    75 04                     JNE         L$41 
0394    39 CA                     CMP         DX,CX 
0396    74 08                     JE          L$43 
0398                          L$41:
0398    FE C0                     INC         AL 
039A    EB D7                     JMP         L$40 
039C                          L$42:
039C    84 E4                     TEST        AH,AH 
039E    74 10                     JE          L$45 
03A0                          L$43:
03A0    36 A0 00 00               MOV         AL,byte ptr SS:short unsigned far Trace_Debugging 
03A4    A8 20                     TEST        AL,0x20 
03A6    75 23                     JNE         L$46 
03A8    A8 01                     TEST        AL,0x01 
03AA    75 1F                     JNE         L$46 
03AC                          L$44:
03AC    5E                        POP         SI 
03AD    59                        POP         CX 
03AE    5B                        POP         BX 
03AF    CB                        RETF        
03B0                          L$45:
03B0    88 D0                     MOV         AL,DL 
03B2    89 C3                     MOV         BX,AX 
03B4    D1 E3                     SHL         BX,0x01 
03B6    D1 E3                     SHL         BX,0x01 
03B8    36 89 8F 00 00            MOV         word ptr SS:TcpSocket far * far TcpSocketMgr::socketTable[][BX],CX 
03BD    36 89 B7 02 00            MOV         word ptr SS:TcpSocket far * far TcpSocketMgr::socketTable[]+0x2[BX],SI 
03C2    FE C2                     INC         DL 
03C4    36 88 16 00 00            MOV         byte ptr SS:char unsigned far TcpSocketMgr::activeSockets,DL 
03C9    EB E1                     JMP         L$44 
03CB                          L$46:
03CB    36 C6 06 00 00 57         MOV         byte ptr SS:char far Trace_Severity,0x57 
03D1    56                        PUSH        SI 
03D2    51                        PUSH        CX 
03D3    B8 00 00                  MOV         AX,tcpsockm_DATA1 
03D6    50                        PUSH        AX 
03D7    B8 7E 01                  MOV         AX,offset L$62 
03DA    50                        PUSH        AX 
03DB    9A 00 00 00 00            CALL        void far Trace_tprintf( char far *, ... ) 
03E0    83 C4 08                  ADD         SP,0x0008 
03E3    5E                        POP         SI 
03E4    59                        POP         CX 
03E5    5B                        POP         BX 
03E6    CB                        RETF        
03E7    FC                        CLD         

Routine Size: 128 bytes,    Routine Base: tcpsockm_TEXT + 0368

03E8                          void far TcpSocketMgr::makeInactive( TcpSocket far * ):
03E8    53                        PUSH        BX 
03E9    51                        PUSH        CX 
03EA    56                        PUSH        SI 
03EB    89 C6                     MOV         SI,AX 
03ED    89 D1                     MOV         CX,DX 
03EF    30 E4                     XOR         AH,AH 
03F1    30 C0                     XOR         AL,AL 
03F3                          L$47:
03F3    36 8A 16 00 00            MOV         DL,byte ptr SS:char unsigned far TcpSocketMgr::activeSockets 
03F8    38 D0                     CMP         AL,DL 
03FA    73 50                     JAE         L$51 
03FC    88 C2                     MOV         DL,AL 
03FE    30 F6                     XOR         DH,DH 
0400    89 D3                     MOV         BX,DX 
0402    D1 E3                     SHL         BX,0x01 
0404    D1 E3                     SHL         BX,0x01 
0406    36 8B 97 00 00            MOV         DX,word ptr SS:TcpSocket far * far TcpSocketMgr::socketTable[][BX] 
040B    36 8B 9F 02 00            MOV         BX,word ptr SS:TcpSocket far * far TcpSocketMgr::socketTable[]+0x2[BX] 
0410    39 CB                     CMP         BX,CX 
0412    75 34                     JNE         L$50 
0414    39 F2                     CMP         DX,SI 
0416    75 30                     JNE         L$50 
0418                          L$48:
0418    36 FE 0E 00 00            DEC         byte ptr SS:char unsigned far TcpSocketMgr::activeSockets 
041D                          L$49:
041D    36 8A 16 00 00            MOV         DL,byte ptr SS:char unsigned far TcpSocketMgr::activeSockets 
0422    38 D0                     CMP         AL,DL 
0424    73 2A                     JAE         L$52 
0426    88 C2                     MOV         DL,AL 
0428    30 F6                     XOR         DH,DH 
042A    89 D3                     MOV         BX,DX 
042C    D1 E3                     SHL         BX,0x01 
042E    D1 E3                     SHL         BX,0x01 
0430    36 8B 97 04 00            MOV         DX,word ptr SS:TcpSocket far * far TcpSocketMgr::socketTable[]+0x4[BX] 
0435    36 8B 8F 06 00            MOV         CX,word ptr SS:TcpSocket far * far TcpSocketMgr::socketTable[]+0x6[BX] 
043A    36 89 97 00 00            MOV         word ptr SS:TcpSocket far * far TcpSocketMgr::socketTable[][BX],DX 
043F    36 89 8F 02 00            MOV         word ptr SS:TcpSocket far * far TcpSocketMgr::socketTable[]+0x2[BX],CX 
0444    FE C0                     INC         AL 
0446    EB D5                     JMP         L$49 
0448                          L$50:
0448    FE C0                     INC         AL 
044A    EB A7                     JMP         L$47 
044C                          L$51:
044C    84 E4                     TEST        AH,AH 
044E    75 C8                     JNE         L$48 
0450                          L$52:
0450    5E                        POP         SI 
0451    59                        POP         CX 
0452    5B                        POP         BX 
0453    CB                        RETF        

Routine Size: 108 bytes,    Routine Base: tcpsockm_TEXT + 03E8

No disassembly errors

List of external references

SYMBOL
-------
char far Trace_Severity	0021 00D7 0177 01F3 029F 03CE 
char unsigned far TcpSocketMgr::activeSockets
			00FF 0259 02F0 0376 03C7 03F6 041B 0420 
char unsigned far TcpSocketMgr::allocatedSockets
			000E 003C 0043 00CA 0113 013B 01E4 
char unsigned far TcpSocketMgr::availSockets
			00F9 0163 0194 0198 01DF 022F 024A 
char unsigned far TcpSocketMgr::pendingAccepts
			0103 02E6 0323 0347 
free_			0157 
long unsigned volatile far Timer_CurrentTicks
			0280 0285 0328 032C 
malloc_			006F 
short unsigned far MyMTU0107 0121 
short unsigned far TcpSocketMgr::MSS_to_advertise
			010E 
short unsigned far Trace_Debugging
			0018 00CE 0118 016A 01B8 01EA 0215 0296 0337 03A2 
TcpSocket far * far TcpSocketMgr::availSocketTable[]
			00AD 00B5 01A5 01AA 023C 0241 
TcpSocket far * far TcpSocketMgr::socketsMemPtr
			0145 014A 
TcpSocket far * far TcpSocketMgr::socketTable[]
			026A 02AF 02B4 02D3 02D8 0301 0389 038E 03BB 03C0 0409 040E 0433 0438 043D 0442 
void far TcpSocket::destroy()
			02DB 
void far TcpSocket::reinit()
			01B1 
void far Trace_tprintf( char far *, ... )
			0032 00E3 0131 0183 01C8 01FF 0225 02BF 0357 03DC 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA BYTE USE16 00000000 bytes

Segment: _BSS WORD USE16 0000001A bytes
0000                          TcpSocket far * far TcpSocketMgr::socketTable[]:
0008                          TcpSocket far * far TcpSocketMgr::availSocketTable[]:
0010                          TcpSocket far * far TcpSocketMgr::socketsMemPtr:
0014                          char unsigned far TcpSocketMgr::activeSockets:
0015                          char unsigned far TcpSocketMgr::availSockets:
0016                          char unsigned far TcpSocketMgr::allocatedSockets:
0017                          char unsigned far TcpSocketMgr::pendingAccepts:
0018                          short unsigned far TcpSocketMgr::MSS_to_advertise:

BSS Size: 26 bytes

Segment: tcpsockm_DATA1 BYTE USE16 000001B0 bytes
0000                          L$53:
0000    54 63 70 3A 20 42 61 64 20 6D 61 78 53 6F 63 6B Tcp: Bad maxSock
0010    65 74 20 70 61 72 6D 20 6F 6E 20 69 6E 69 74 3A et parm on init:
0020    20 25 75 0A 00                                   %u..
0025                          L$54:
0025    54 63 70 3A 20 4D 65 6D 20 61 6C 6C 6F 63 20 65 Tcp: Mem alloc e
0035    72 72 20 63 72 65 61 74 69 6E 67 20 73 6F 63 6B rr creating sock
0045    65 74 20 70 6F 6F 6C 0A 00                      et pool..
004E                          L$55:
004E    54 63 70 3A 20 41 6C 6C 6F 63 61 74 65 64 20 25 Tcp: Allocated %
005E    75 20 73 6F 63 6B 65 74 73 2C 20 4D 54 55 20 69 u sockets, MTU i
006E    73 20 25 75 2C 20 4D 79 20 4D 53 53 20 69 73 20 s %u, My MSS is 
007E    25 75 0A 00                                     %u..
0082                          L$56:
0082    54 63 70 3A 20 4E 6F 20 66 72 65 65 20 73 6F 63 Tcp: No free soc
0092    6B 65 74 73 0A 00                               kets..
0098                          L$57:
0098    54 63 70 3A 20 28 25 30 38 6C 78 29 20 53 6F 63 Tcp: (%08lx) Soc
00A8    6B 65 74 20 66 72 6F 6D 20 66 72 65 65 20 6C 69 ket from free li
00B8    73 74 0A 00                                     st..
00BC                          L$58:
00BC    54 63 70 3A 20 52 65 61 6C 6C 79 20 62 61 64 20 Tcp: Really bad 
00CC    2D 20 54 6F 6F 20 6D 61 6E 79 20 73 6F 63 6B 65 - Too many socke
00DC    74 73 20 6F 6E 20 74 68 65 20 66 72 65 65 20 6C ts on the free l
00EC    69 73 74 2E 0A 00                               ist...
00F2                          L$59:
00F2    54 63 70 3A 20 28 25 30 38 6C 78 29 20 53 6F 63 Tcp: (%08lx) Soc
0102    6B 65 74 20 72 65 74 75 72 6E 65 64 20 74 6F 20 ket returned to 
0112    66 72 65 65 20 6C 69 73 74 0A 00                free list..
011D                          L$60:
011D    54 63 70 3A 20 28 25 30 38 6C 78 29 20 57 61 73 Tcp: (%08lx) Was
012D    20 70 65 6E 64 69 6E 67 20 61 63 63 65 70 74 2C  pending accept,
013D    20 74 69 6D 65 64 20 6F 75 74 0A 00              timed out..
0149                          L$61:
0149    54 63 70 3A 20 28 25 30 38 6C 78 29 20 41 63 63 Tcp: (%08lx) Acc
0159    65 70 74 65 64 20 6E 65 77 20 73 6F 63 6B 65 74 epted new socket
0169    2C 20 70 65 6E 64 69 6E 67 41 63 63 65 70 74 73 , pendingAccepts
0179    3D 25 75 0A 00                                  =%u..
017E                          L$62:
017E    54 63 70 3A 20 28 25 30 38 6C 78 29 20 54 72 69 Tcp: (%08lx) Tri
018E    65 64 20 74 6F 20 6D 61 6B 65 20 61 20 73 6F 63 ed to make a soc
019E    6B 65 74 20 61 63 74 69 76 65 20 74 77 69 63 65 ket active twice
01AE    0A 00                                           ..

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
char signed far TcpSocketMgr::freeSocket( TcpSocket far * )
			tcpsockm_TEXT		000001D6
char signed far TcpSocketMgr::init( char unsigned )
			tcpsockm_TEXT		00000000
char unsigned far TcpSocketMgr::activeSockets
			_BSS			00000014
char unsigned far TcpSocketMgr::allocatedSockets
			_BSS			00000016
char unsigned far TcpSocketMgr::availSockets
			_BSS			00000015
char unsigned far TcpSocketMgr::pendingAccepts
			_BSS			00000017
short unsigned far TcpSocketMgr::MSS_to_advertise
			_BSS			00000018
TcpSocket far * far TcpSocketMgr::accept()
			tcpsockm_TEXT		00000250
TcpSocket far * far TcpSocketMgr::availSocketTable[]
			_BSS			00000008
TcpSocket far * far TcpSocketMgr::getSocket()
			tcpsockm_TEXT		0000015E
TcpSocket far * far TcpSocketMgr::socketsMemPtr
			_BSS			00000010
TcpSocket far * far TcpSocketMgr::socketTable[]
			_BSS			00000000
void far TcpSocketMgr::makeActive( TcpSocket far * )
			tcpsockm_TEXT		00000368
void far TcpSocketMgr::makeInactive( TcpSocket far * )
			tcpsockm_TEXT		000003E8
void far TcpSocketMgr::stop()
			tcpsockm_TEXT		00000142
