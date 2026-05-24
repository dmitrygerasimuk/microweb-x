Module: F:\DOS\MICROWEB\dev\lib\mTCP\TCPLIB\arp.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: arp_TEXT PARA USE16 00000778 bytes
0000                          void far Arp::dumpStats( __iobuf far * ):
0000    53                        PUSH        BX 
0001    36 FF 36 02 00            PUSH        word ptr SS:long unsigned far Arp::CacheEvictions+0x2 
0006    36 FF 36 00 00            PUSH        word ptr SS:long unsigned far Arp::CacheEvictions 
000B    36 FF 36 02 00            PUSH        word ptr SS:long unsigned far Arp::CacheModifiedCount+0x2 
0010    36 FF 36 00 00            PUSH        word ptr SS:long unsigned far Arp::CacheModifiedCount 
0015    36 FF 36 02 00            PUSH        word ptr SS:long unsigned far Arp::RepliesReceived+0x2 
001A    36 FF 36 00 00            PUSH        word ptr SS:long unsigned far Arp::RepliesReceived 
001F    36 FF 36 02 00            PUSH        word ptr SS:long unsigned far Arp::RepliesSent+0x2 
0024    36 FF 36 00 00            PUSH        word ptr SS:long unsigned far Arp::RepliesSent 
0029    36 FF 36 02 00            PUSH        word ptr SS:long unsigned far Arp::RequestsReceived+0x2 
002E    36 FF 36 00 00            PUSH        word ptr SS:long unsigned far Arp::RequestsReceived 
0033    36 FF 36 02 00            PUSH        word ptr SS:long unsigned far Arp::RequestsSent+0x2 
0038    36 FF 36 00 00            PUSH        word ptr SS:long unsigned far Arp::RequestsSent 
003D    BB 00 00                  MOV         BX,arp_DATA1 
0040    53                        PUSH        BX 
0041    BB 00 00                  MOV         BX,offset L$44 
0044    53                        PUSH        BX 
0045    52                        PUSH        DX 
0046    50                        PUSH        AX 
0047    9A 00 00 00 00            CALL        fprintf_ 
004C    83 C4 20                  ADD         SP,0x0020 
004F    5B                        POP         BX 
0050    CB                        RETF        
0051    FC                        CLD         

Routine Size: 82 bytes,    Routine Base: arp_TEXT + 0000

0052                          void far Arp::init():
0052    53                        PUSH        BX 
0053    51                        PUSH        CX 
0054    52                        PUSH        DX 
0055    56                        PUSH        SI 
0056    0E                        PUSH        CS 
0057    E8 00 00                  CALL        void far Arp::clearPendingTable() 
005A    B8 6D 00                  MOV         AX,offset L$45 
005D    BA 00 00                  MOV         DX,arp_DATA1 
0060    9A 00 00 00 00            CALL        getenv_ 
0065    85 D2                     TEST        DX,DX 
0067    74 03                     JE          L$2 
0069                          L$1:
0069    E9 2E 01                  JMP         L$4 
006C                          L$2:
006C    85 C0                     TEST        AX,AX 
006E    75 F9                     JNE         L$1 
0070                          L$3:
0070    36 A1 00 00               MOV         AX,word ptr SS:char unsigned far MyEthAddr[] 
0074    36 A3 06 00               MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltResponse+0x6,AX 
0078    36 A1 02 00               MOV         AX,word ptr SS:char unsigned far MyEthAddr[]+0x2 
007C    36 A3 08 00               MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltResponse+0x8,AX 
0080    36 A1 04 00               MOV         AX,word ptr SS:char unsigned far MyEthAddr[]+0x4 
0084    36 A3 0A 00               MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltResponse+0xa,AX 
0088    B8 06 08                  MOV         AX,0x0806 
008B    86 E0                     XCHG        AL,AH 
008D    36 A3 0C 00               MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltResponse+0xc,AX 
0091    B8 01 00                  MOV         AX,0x0001 
0094    86 E0                     XCHG        AL,AH 
0096    36 A3 0E 00               MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltResponse+0xe,AX 
009A    B8 00 08                  MOV         AX,0x0800 
009D    86 E0                     XCHG        AL,AH 
009F    36 A3 10 00               MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltResponse+0x10,AX 
00A3    36 C7 06 12 00 06 04      MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltResponse+0x12,0x0406 
00AA    B8 02 00                  MOV         AX,0x0002 
00AD    86 E0                     XCHG        AL,AH 
00AF    36 A3 14 00               MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltResponse+0x14,AX 
00B3    36 A1 00 00               MOV         AX,word ptr SS:char unsigned far MyEthAddr[] 
00B7    36 A3 16 00               MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltResponse+0x16,AX 
00BB    36 A1 02 00               MOV         AX,word ptr SS:char unsigned far MyEthAddr[]+0x2 
00BF    36 A3 18 00               MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltResponse+0x18,AX 
00C3    36 A1 04 00               MOV         AX,word ptr SS:char unsigned far MyEthAddr[]+0x4 
00C7    36 A3 1A 00               MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltResponse+0x1a,AX 
00CB    36 8B 16 00 00            MOV         DX,word ptr SS:char unsigned far MyIpAddr[] 
00D0    36 A1 02 00               MOV         AX,word ptr SS:char unsigned far MyIpAddr[]+0x2 
00D4    36 89 16 1C 00            MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltResponse+0x1c,DX 
00D9    36 A3 1E 00               MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltResponse+0x1e,AX 
00DD    BB 00 00                  MOV         BX,offset char far VanityString[] 
00E0    8C D1                     MOV         CX,SS 
00E2    B8 2A 00                  MOV         AX,offset __48kk6eArpPacket_t far Arp_prebuiltResponse+0x2a 
00E5    8C D2                     MOV         DX,SS 
00E7    9A 00 00 00 00            CALL        strcpy_ 
00EC    36 8B 0E 00 00            MOV         CX,word ptr SS:char unsigned const far Eth::Eth_Broadcast[] 
00F1    36 89 0E 00 00            MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltRequest,CX 
00F6    36 8B 16 02 00            MOV         DX,word ptr SS:char unsigned const far Eth::Eth_Broadcast[]+0x2 
00FB    36 89 16 02 00            MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltRequest+0x2,DX 
0100    36 8B 1E 04 00            MOV         BX,word ptr SS:char unsigned const far Eth::Eth_Broadcast[]+0x4 
0105    36 89 1E 04 00            MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltRequest+0x4,BX 
010A    36 A1 00 00               MOV         AX,word ptr SS:char unsigned far MyEthAddr[] 
010E    36 A3 06 00               MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltRequest+0x6,AX 
0112    36 A1 02 00               MOV         AX,word ptr SS:char unsigned far MyEthAddr[]+0x2 
0116    36 A3 08 00               MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltRequest+0x8,AX 
011A    36 A1 04 00               MOV         AX,word ptr SS:char unsigned far MyEthAddr[]+0x4 
011E    36 A3 0A 00               MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltRequest+0xa,AX 
0122    B8 06 08                  MOV         AX,0x0806 
0125    86 E0                     XCHG        AL,AH 
0127    36 A3 0C 00               MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltRequest+0xc,AX 
012B    B8 01 00                  MOV         AX,0x0001 
012E    86 E0                     XCHG        AL,AH 
0130    36 A3 0E 00               MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltRequest+0xe,AX 
0134    B8 00 08                  MOV         AX,0x0800 
0137    86 E0                     XCHG        AL,AH 
0139    36 A3 10 00               MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltRequest+0x10,AX 
013D    36 C7 06 12 00 06 04      MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltRequest+0x12,0x0406 
0144    B8 01 00                  MOV         AX,0x0001 
0147    86 E0                     XCHG        AL,AH 
0149    36 A3 14 00               MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltRequest+0x14,AX 
014D    36 A1 00 00               MOV         AX,word ptr SS:char unsigned far MyEthAddr[] 
0151    36 A3 16 00               MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltRequest+0x16,AX 
0155    36 A1 02 00               MOV         AX,word ptr SS:char unsigned far MyEthAddr[]+0x2 
0159    36 A3 18 00               MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltRequest+0x18,AX 
015D    36 A1 04 00               MOV         AX,word ptr SS:char unsigned far MyEthAddr[]+0x4 
0161    36 A3 1A 00               MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltRequest+0x1a,AX 
0165    36 A1 00 00               MOV         AX,word ptr SS:char unsigned far MyIpAddr[] 
0169    36 8B 36 02 00            MOV         SI,word ptr SS:char unsigned far MyIpAddr[]+0x2 
016E    36 A3 1C 00               MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltRequest+0x1c,AX 
0172    36 89 36 1E 00            MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltRequest+0x1e,SI 
0177    36 89 0E 20 00            MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltRequest+0x20,CX 
017C    36 89 16 22 00            MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltRequest+0x22,DX 
0181    36 89 1E 24 00            MOV         word ptr SS:__48kk6eArpPacket_t far Arp_prebuiltRequest+0x24,BX 
0186    BB 00 00                  MOV         BX,offset char far VanityString[] 
0189    8C D1                     MOV         CX,SS 
018B    B8 2A 00                  MOV         AX,offset __48kk6eArpPacket_t far Arp_prebuiltRequest+0x2a 
018E    8C D2                     MOV         DX,SS 
0190    9A 00 00 00 00            CALL        strcpy_ 
0195    5E                        POP         SI 
0196    5A                        POP         DX 
0197    59                        POP         CX 
0198    5B                        POP         BX 
0199    CB                        RETF        
019A                          L$4:
019A    36 A1 00 00               MOV         AX,word ptr SS:char unsigned far Gateway[] 
019E    36 8B 16 02 00            MOV         DX,word ptr SS:char unsigned far Gateway[]+0x2 
01A3    36 A3 06 00               MOV         word ptr SS:Arp::__ja02nRec_t far Arp::arpTable[]+0x6,AX 
01A7    36 89 16 08 00            MOV         word ptr SS:Arp::__ja02nRec_t far Arp::arpTable[]+0x8,DX 
01AC    36 A1 00 00               MOV         AX,word ptr SS:char unsigned const far Eth::Eth_Broadcast[] 
01B0    36 A3 00 00               MOV         word ptr SS:Arp::__ja02nRec_t far Arp::arpTable[],AX 
01B4    36 A1 02 00               MOV         AX,word ptr SS:char unsigned const far Eth::Eth_Broadcast[]+0x2 
01B8    36 A3 02 00               MOV         word ptr SS:Arp::__ja02nRec_t far Arp::arpTable[]+0x2,AX 
01BC    36 A1 04 00               MOV         AX,word ptr SS:char unsigned const far Eth::Eth_Broadcast[]+0x4 
01C0    36 A3 04 00               MOV         word ptr SS:Arp::__ja02nRec_t far Arp::arpTable[]+0x4,AX 
01C4    31 C0                     XOR         AX,AX 
01C6    31 D2                     XOR         DX,DX 
01C8    9A 00 00 00 00            CALL        time_ 
01CD    36 A3 0A 00               MOV         word ptr SS:Arp::__ja02nRec_t far Arp::arpTable[]+0xa,AX 
01D1    36 89 16 0C 00            MOV         word ptr SS:Arp::__ja02nRec_t far Arp::arpTable[]+0xc,DX 
01D6    36 FF 06 00 00            INC         word ptr SS:short unsigned far Arp::entries 
01DB    E9 92 FE                  JMP         L$3 

Routine Size: 396 bytes,    Routine Base: arp_TEXT + 0052

01DE                          void far Arp::clearPendingTable():
01DE    53                        PUSH        BX 
01DF    52                        PUSH        DX 
01E0    31 D2                     XOR         DX,DX 
01E2                          L$5:
01E2    89 D3                     MOV         BX,DX 
01E4    89 D0                     MOV         AX,DX 
01E6    D1 E0                     SHL         AX,0x01 
01E8    D1 E0                     SHL         AX,0x01 
01EA    01 C3                     ADD         BX,AX 
01EC    D1 E3                     SHL         BX,0x01 
01EE    36 C6 87 08 00 FF         MOV         byte ptr SS:Arp::__1d89chPending_t far Arp::pending[]+0x8[BX],0xff 
01F4    42                        INC         DX 
01F5    83 FA 02                  CMP         DX,0x0002 
01F8    72 E8                     JB          L$5 
01FA    31 C0                     XOR         AX,AX 
01FC    36 A3 00 00               MOV         word ptr SS:short unsigned far Arp::pendingEntries,AX 
0200    5A                        POP         DX 
0201    5B                        POP         BX 
0202    CB                        RETF        
0203    FC                        CLD         

Routine Size: 38 bytes,    Routine Base: arp_TEXT + 01DE

0204                          char signed far Arp::findEth( char unsigned const far *, char unsigned far * ):
0204    56                        PUSH        SI 
0205    57                        PUSH        DI 
0206    55                        PUSH        BP 
0207    89 E5                     MOV         BP,SP 
0209    83 EC 04                  SUB         SP,0x0004 
020C    36 8B 3E 00 00            MOV         DI,word ptr SS:short unsigned far Arp::entries 
0211    89 C6                     MOV         SI,AX 
0213    8E C2                     MOV         ES,DX 
0215    89 5E FC                  MOV         word ptr -0x4[BP],BX 
0218    89 4E FE                  MOV         word ptr -0x2[BP],CX 
021B    31 D2                     XOR         DX,DX 
021D    B1 03                     MOV         CL,0x03 
021F    16                        PUSH        SS 
0220    1F                        POP         DS 
0221                          L$6:
0221    39 FA                     CMP         DX,DI 
0223    73 68                     JAE         L$11 
0225    89 D0                     MOV         AX,DX 
0227    D1 E0                     SHL         AX,0x01 
0229    89 C3                     MOV         BX,AX 
022B    D3 E0                     SHL         AX,CL 
022D    29 D8                     SUB         AX,BX 
022F    89 C3                     MOV         BX,AX 
0231    81 C3 00 00               ADD         BX,offset Arp::__ja02nRec_t far Arp::arpTable[] 
0235    83 C3 06                  ADD         BX,0x0006 
0238    8B 07                     MOV         AX,word ptr [BX] 
023A    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
023D    26 3B 5C 02               CMP         BX,word ptr ES:0x2[SI] 
0241    75 05                     JNE         L$7 
0243    26 3B 04                  CMP         AX,word ptr ES:[SI] 
0246    74 03                     JE          L$8 
0248                          L$7:
0248    42                        INC         DX 
0249    EB D6                     JMP         L$6 
024B                          L$8:
024B    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
024F    75 06                     JNE         L$9 
0251    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
0255    74 29                     JE          L$10 
0257                          L$9:
0257    89 D0                     MOV         AX,DX 
0259    D1 E0                     SHL         AX,0x01 
025B    89 C3                     MOV         BX,AX 
025D    D3 E0                     SHL         AX,CL 
025F    29 D8                     SUB         AX,BX 
0261    BB 00 00                  MOV         BX,offset Arp::__ja02nRec_t far Arp::arpTable[] 
0264    01 C3                     ADD         BX,AX 
0266    8B 07                     MOV         AX,word ptr [BX] 
0268    C4 76 FC                  LES         SI,dword ptr -0x4[BP] 
026B    26 89 04                  MOV         word ptr ES:[SI],AX 
026E    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0271    26 89 44 02               MOV         word ptr ES:0x2[SI],AX 
0275    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0278    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
027B    89 F3                     MOV         BX,SI 
027D    89 47 04                  MOV         word ptr 0x4[BX],AX 
0280                          L$10:
0280    88 D0                     MOV         AL,DL 
0282    36 89 3E 00 00            MOV         word ptr SS:short unsigned far Arp::entries,DI 
0287    89 EC                     MOV         SP,BP 
0289    5D                        POP         BP 
028A    5F                        POP         DI 
028B    5E                        POP         SI 
028C    CB                        RETF        
028D                          L$11:
028D    B0 FF                     MOV         AL,0xff 
028F    36 89 3E 00 00            MOV         word ptr SS:short unsigned far Arp::entries,DI 
0294    89 EC                     MOV         SP,BP 
0296    5D                        POP         BP 
0297    5F                        POP         DI 
0298    5E                        POP         SI 
0299    CB                        RETF        

Routine Size: 150 bytes,    Routine Base: arp_TEXT + 0204

029A                          void far Arp::processArp( char unsigned far *, short unsigned ):
029A    51                        PUSH        CX 
029B    56                        PUSH        SI 
029C    57                        PUSH        DI 
029D    55                        PUSH        BP 
029E    89 E5                     MOV         BP,SP 
02A0    83 EC 04                  SUB         SP,0x0004 
02A3    50                        PUSH        AX 
02A4    52                        PUSH        DX 
02A5    8E DA                     MOV         DS,DX 
02A7    89 56 FE                  MOV         word ptr -0x2[BP],DX 
02AA    89 C7                     MOV         DI,AX 
02AC    83 C7 0E                  ADD         DI,0x000e 
02AF    8B 45 06                  MOV         AX,word ptr 0x6[DI] 
02B2    86 E0                     XCHG        AL,AH 
02B4    3D 01 00                  CMP         AX,0x0001 
02B7    75 03                     JNE         L$12 
02B9    E9 EE 00                  JMP         L$21 
02BC                          L$12:
02BC    3D 02 00                  CMP         AX,0x0002 
02BF    74 03                     JE          L$13 
02C1    E9 D4 00                  JMP         L$20 
02C4                          L$13:
02C4    30 C9                     XOR         CL,CL 
02C6    31 F6                     XOR         SI,SI 
02C8    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Arp::RepliesReceived,0x0001 
02CE    36 11 36 02 00            ADC         word ptr SS:long unsigned far Arp::RepliesReceived+0x2,SI 
02D3    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
02D6                          L$14:
02D6    89 F3                     MOV         BX,SI 
02D8    D1 E3                     SHL         BX,0x01 
02DA    D1 E3                     SHL         BX,0x01 
02DC    01 F3                     ADD         BX,SI 
02DE    D1 E3                     SHL         BX,0x01 
02E0    36 80 BF 08 00 FF         CMP         byte ptr SS:Arp::__1d89chPending_t far Arp::pending[]+0x8[BX],0xff 
02E6    74 64                     JE          L$17 
02E8    8C D0                     MOV         AX,SS 
02EA    8E D8                     MOV         DS,AX 
02EC    B8 00 00                  MOV         AX,offset Arp::__1d89chPending_t far Arp::pending[] 
02EF    01 D8                     ADD         AX,BX 
02F1    89 46 FC                  MOV         word ptr -0x4[BP],AX 
02F4    89 FB                     MOV         BX,DI 
02F6    83 C3 0E                  ADD         BX,0x000e 
02F9    26 8B 07                  MOV         AX,word ptr ES:[BX] 
02FC    26 8B 57 02               MOV         DX,word ptr ES:0x2[BX] 
0300    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0303    3B 57 02                  CMP         DX,word ptr 0x2[BX] 
0306    75 44                     JNE         L$17 
0308    3B 07                     CMP         AX,word ptr [BX] 
030A    75 40                     JNE         L$17 
030C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
030F    89 FB                     MOV         BX,DI 
0311    83 C3 0E                  ADD         BX,0x000e 
0314    8B 07                     MOV         AX,word ptr [BX] 
0316    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
0319    36 3B 1E 02 00            CMP         BX,word ptr SS:char unsigned far MyIpAddr[]+0x2 
031E    74 03                     JE          L$16 
0320                          L$15:
0320    E9 E1 00                  JMP         L$23 
0323                          L$16:
0323    36 3B 06 00 00            CMP         AX,word ptr SS:char unsigned far MyIpAddr[] 
0328    75 F6                     JNE         L$15 
032A    89 FB                     MOV         BX,DI 
032C    83 C3 08                  ADD         BX,0x0008 
032F    8B 07                     MOV         AX,word ptr [BX] 
0331    36 3B 06 00 00            CMP         AX,word ptr SS:char unsigned far MyEthAddr[] 
0336    75 E8                     JNE         L$15 
0338    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
033B    36 3B 06 02 00            CMP         AX,word ptr SS:char unsigned far MyEthAddr[]+0x2 
0340    75 DE                     JNE         L$15 
0342    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0345    36 3B 06 04 00            CMP         AX,word ptr SS:char unsigned far MyEthAddr[]+0x4 
034A    75 D4                     JNE         L$15 
034C                          L$17:
034C    46                        INC         SI 
034D    83 FE 02                  CMP         SI,0x0002 
0350    72 84                     JB          L$14 
0352    84 C9                     TEST        CL,CL 
0354    74 42                     JE          L$20 
0356                          L$18:
0356    89 F8                     MOV         AX,DI 
0358    05 18 00                  ADD         AX,0x0018 
035B    31 DB                     XOR         BX,BX 
035D    31 C9                     XOR         CX,CX 
035F    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0362    0E                        PUSH        CS 
0363    E8 00 00                  CALL        char signed far Arp::findEth( char unsigned const far *, char unsigned far * ) 
0366    3C FF                     CMP         AL,0xff 
0368    74 0D                     JE          L$19 
036A    89 FB                     MOV         BX,DI 
036C    83 C3 12                  ADD         BX,0x0012 
036F    98                        CBW         
0370    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
0373    0E                        PUSH        CS 
0374    E8 00 00                  CALL        void far Arp::updateEntry( short unsigned, char unsigned const far * ) 
0377                          L$19:
0377    89 F8                     MOV         AX,DI 
0379    05 0E 00                  ADD         AX,0x000e 
037C    31 DB                     XOR         BX,BX 
037E    31 C9                     XOR         CX,CX 
0380    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0383    0E                        PUSH        CS 
0384    E8 00 00                  CALL        char signed far Arp::findEth( char unsigned const far *, char unsigned far * ) 
0387    3C FF                     CMP         AL,0xff 
0389    74 0D                     JE          L$20 
038B    89 FB                     MOV         BX,DI 
038D    83 C3 08                  ADD         BX,0x0008 
0390    98                        CBW         
0391    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
0394    0E                        PUSH        CS 
0395    E8 00 00                  CALL        void far Arp::updateEntry( short unsigned, char unsigned const far * ) 
0398                          L$20:
0398    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
039B    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
039E    9A 00 00 00 00            CALL        void far Buffer_free( char unsigned const far * ) 
03A3    89 EC                     MOV         SP,BP 
03A5    5D                        POP         BP 
03A6    5F                        POP         DI 
03A7    5E                        POP         SI 
03A8    59                        POP         CX 
03A9    CB                        RETF        
03AA                          L$21:
03AA    36 01 06 00 00            ADD         word ptr SS:long unsigned far Arp::RequestsReceived,AX 
03AF    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Arp::RequestsReceived+0x2,0x0000 
03B5    8E DA                     MOV         DS,DX 
03B7    89 FB                     MOV         BX,DI 
03B9    83 C3 18                  ADD         BX,0x0018 
03BC    8B 17                     MOV         DX,word ptr [BX] 
03BE    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
03C1    36 3B 06 02 00            CMP         AX,word ptr SS:char unsigned far MyIpAddr[]+0x2 
03C6    75 D0                     JNE         L$20 
03C8    36 3B 16 00 00            CMP         DX,word ptr SS:char unsigned far MyIpAddr[] 
03CD    75 C9                     JNE         L$20 
03CF    89 FB                     MOV         BX,DI 
03D1    83 C3 0E                  ADD         BX,0x000e 
03D4    8B 07                     MOV         AX,word ptr [BX] 
03D6    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
03D9    36 3B 16 02 00            CMP         DX,word ptr SS:char unsigned far MyIpAddr[]+0x2 
03DE    75 07                     JNE         L$22 
03E0    36 3B 06 00 00            CMP         AX,word ptr SS:char unsigned far MyIpAddr[] 
03E5    74 B1                     JE          L$20 
03E7                          L$22:
03E7    89 FB                     MOV         BX,DI 
03E9    83 C3 0E                  ADD         BX,0x000e 
03EC    89 F8                     MOV         AX,DI 
03EE    05 08 00                  ADD         AX,0x0008 
03F1    8C D9                     MOV         CX,DS 
03F3    89 CA                     MOV         DX,CX 
03F5    0E                        PUSH        CS 
03F6    E8 00 00                  CALL        void far Arp::updateOrAddCache( char unsigned far *, char unsigned far * ) 
03F9    89 F8                     MOV         AX,DI 
03FB    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
03FE    0E                        PUSH        CS 
03FF    E8 00 00                  CALL        void far Arp::sendArpResponse( ArpHeader far * ) 
0402    EB 94                     JMP         L$20 
0404                          L$23:
0404    89 FB                     MOV         BX,DI 
0406    83 C3 0E                  ADD         BX,0x000e 
0409    89 F8                     MOV         AX,DI 
040B    05 08 00                  ADD         AX,0x0008 
040E    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
0411    89 CA                     MOV         DX,CX 
0413    0E                        PUSH        CS 
0414    E8 00 00                  CALL        void far Arp::updateOrAddCache( char unsigned far *, char unsigned far * ) 
0417    89 F3                     MOV         BX,SI 
0419    D1 E3                     SHL         BX,0x01 
041B    D1 E3                     SHL         BX,0x01 
041D    01 F3                     ADD         BX,SI 
041F    D1 E3                     SHL         BX,0x01 
0421    36 C6 87 08 00 FF         MOV         byte ptr SS:Arp::__1d89chPending_t far Arp::pending[]+0x8[BX],0xff 
0427    36 FF 0E 00 00            DEC         word ptr SS:short unsigned far Arp::pendingEntries 
042C    E9 27 FF                  JMP         L$18 
042F    FC                        CLD         

Routine Size: 406 bytes,    Routine Base: arp_TEXT + 029A

0430                          void far Arp::driveArp2():
0430    53                        PUSH        BX 
0431    51                        PUSH        CX 
0432    52                        PUSH        DX 
0433    56                        PUSH        SI 
0434    57                        PUSH        DI 
0435    55                        PUSH        BP 
0436    89 E5                     MOV         BP,SP 
0438    83 EC 02                  SUB         SP,0x0002 
043B    31 C9                     XOR         CX,CX 
043D                          L$24:
043D    89 CB                     MOV         BX,CX 
043F    D1 E3                     SHL         BX,0x01 
0441    D1 E3                     SHL         BX,0x01 
0443    01 CB                     ADD         BX,CX 
0445    D1 E3                     SHL         BX,0x01 
0447    89 DE                     MOV         SI,BX 
0449    36 8A 87 08 00            MOV         AL,byte ptr SS:Arp::__1d89chPending_t far Arp::pending[]+0x8[BX] 
044E    3C FF                     CMP         AL,0xff 
0450    74 0F                     JE          L$25 
0452    3C 03                     CMP         AL,0x03 
0454    75 1A                     JNE         L$26 
0456    36 C6 87 08 00 FF         MOV         byte ptr SS:Arp::__1d89chPending_t far Arp::pending[]+0x8[BX],0xff 
045C    36 FF 0E 00 00            DEC         word ptr SS:short unsigned far Arp::pendingEntries 
0461                          L$25:
0461    41                        INC         CX 
0462    83 F9 02                  CMP         CX,0x0002 
0465    72 D6                     JB          L$24 
0467    89 EC                     MOV         SP,BP 
0469    5D                        POP         BP 
046A    5F                        POP         DI 
046B    5E                        POP         SI 
046C    5A                        POP         DX 
046D    59                        POP         CX 
046E    5B                        POP         BX 
046F    CB                        RETF        
0470                          L$26:
0470    36 8B 16 00 00            MOV         DX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
0475    36 A1 02 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
0479    89 D7                     MOV         DI,DX 
047B    36 2B BF 04 00            SUB         DI,word ptr SS:Arp::__1d89chPending_t far Arp::pending[]+0x4[BX] 
0480    89 7E FE                  MOV         word ptr -0x2[BP],DI 
0483    89 C7                     MOV         DI,AX 
0485    36 1B BF 06 00            SBB         DI,word ptr SS:Arp::__1d89chPending_t far Arp::pending[]+0x6[BX] 
048A    75 06                     JNE         L$27 
048C    83 7E FE 09               CMP         word ptr -0x2[BP],0x0009 
0490    76 CF                     JBE         L$25 
0492                          L$27:
0492    36 89 97 04 00            MOV         word ptr SS:Arp::__1d89chPending_t far Arp::pending[]+0x4[BX],DX 
0497    36 89 87 06 00            MOV         word ptr SS:Arp::__1d89chPending_t far Arp::pending[]+0x6[BX],AX 
049C    36 FE 87 08 00            INC         byte ptr SS:Arp::__1d89chPending_t far Arp::pending[]+0x8[BX] 
04A1    8C D2                     MOV         DX,SS 
04A3    B8 00 00                  MOV         AX,offset Arp::__1d89chPending_t far Arp::pending[] 
04A6    01 D8                     ADD         AX,BX 
04A8    0E                        PUSH        CS 
04A9    E8 00 00                  CALL        void far Arp::sendArpRequest2( char unsigned far * ) 
04AC    EB B3                     JMP         L$25 

Routine Size: 126 bytes,    Routine Base: arp_TEXT + 0430

04AE                          void far Arp::updateEntry( short unsigned, char unsigned const far * ):
04AE    52                        PUSH        DX 
04AF    56                        PUSH        SI 
04B0    57                        PUSH        DI 
04B1    89 DE                     MOV         SI,BX 
04B3    8E C1                     MOV         ES,CX 
04B5    D1 E0                     SHL         AX,0x01 
04B7    89 C3                     MOV         BX,AX 
04B9    B1 03                     MOV         CL,0x03 
04BB    D3 E3                     SHL         BX,CL 
04BD    29 C3                     SUB         BX,AX 
04BF    8C D0                     MOV         AX,SS 
04C1    8E D8                     MOV         DS,AX 
04C3    BF 00 00                  MOV         DI,offset Arp::__ja02nRec_t far Arp::arpTable[] 
04C6    01 DF                     ADD         DI,BX 
04C8    26 8B 04                  MOV         AX,word ptr ES:[SI] 
04CB    89 05                     MOV         word ptr [DI],AX 
04CD    26 8B 44 02               MOV         AX,word ptr ES:0x2[SI] 
04D1    89 45 02                  MOV         word ptr 0x2[DI],AX 
04D4    26 8B 44 04               MOV         AX,word ptr ES:0x4[SI] 
04D8    89 45 04                  MOV         word ptr 0x4[DI],AX 
04DB    31 C0                     XOR         AX,AX 
04DD    31 D2                     XOR         DX,DX 
04DF    9A 00 00 00 00            CALL        time_ 
04E4    36 89 87 0A 00            MOV         word ptr SS:Arp::__ja02nRec_t far Arp::arpTable[]+0xa[BX],AX 
04E9    36 89 97 0C 00            MOV         word ptr SS:Arp::__ja02nRec_t far Arp::arpTable[]+0xc[BX],DX 
04EE    5F                        POP         DI 
04EF    5E                        POP         SI 
04F0    5A                        POP         DX 
04F1    CB                        RETF        

Routine Size: 68 bytes,    Routine Base: arp_TEXT + 04AE

04F2                          void far Arp::updateOrAddCache( char unsigned far *, char unsigned far * ):
04F2    56                        PUSH        SI 
04F3    57                        PUSH        DI 
04F4    55                        PUSH        BP 
04F5    89 E5                     MOV         BP,SP 
04F7    50                        PUSH        AX 
04F8    52                        PUSH        DX 
04F9    53                        PUSH        BX 
04FA    51                        PUSH        CX 
04FB    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Arp::CacheModifiedCount,0x0001 
0501    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Arp::CacheModifiedCount+0x2,0x0000 
0507    31 DB                     XOR         BX,BX 
0509    31 C9                     XOR         CX,CX 
050B    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
050E    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0511    0E                        PUSH        CS 
0512    E8 00 00                  CALL        char signed far Arp::findEth( char unsigned const far *, char unsigned far * ) 
0515    3C FF                     CMP         AL,0xff 
0517    75 48                     JNE         L$30 
0519    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far Arp::entries 
051D    3D 05 00                  CMP         AX,0x0005 
0520    72 54                     JB          L$34 
0522    31 FF                     XOR         DI,DI 
0524    B8 01 00                  MOV         AX,0x0001 
0527                          L$28:
0527    36 3B 06 00 00            CMP         AX,word ptr SS:short unsigned far Arp::entries 
052C    73 44                     JAE         L$32 
052E    89 C6                     MOV         SI,AX 
0530    D1 E6                     SHL         SI,0x01 
0532    89 F2                     MOV         DX,SI 
0534    B1 03                     MOV         CL,0x03 
0536    D3 E6                     SHL         SI,CL 
0538    29 D6                     SUB         SI,DX 
053A    89 FB                     MOV         BX,DI 
053C    D1 E3                     SHL         BX,0x01 
053E    89 DA                     MOV         DX,BX 
0540    D3 E3                     SHL         BX,CL 
0542    29 D3                     SUB         BX,DX 
0544    36 8B 8C 0A 00            MOV         CX,word ptr SS:Arp::__ja02nRec_t far Arp::arpTable[]+0xa[SI] 
0549    36 8B 94 0C 00            MOV         DX,word ptr SS:Arp::__ja02nRec_t far Arp::arpTable[]+0xc[SI] 
054E    36 3B 97 0C 00            CMP         DX,word ptr SS:Arp::__ja02nRec_t far Arp::arpTable[]+0xc[BX] 
0553    72 1F                     JB          L$33 
0555    75 07                     JNE         L$29 
0557    36 3B 8F 0A 00            CMP         CX,word ptr SS:Arp::__ja02nRec_t far Arp::arpTable[]+0xa[BX] 
055C    72 76                     JB          L$36 
055E                          L$29:
055E    40                        INC         AX 
055F    EB C6                     JMP         L$28 
0561                          L$30:
0561    98                        CBW         
0562    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
0565    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0568    0E                        PUSH        CS 
0569    E8 00 00                  CALL        void far Arp::updateEntry( short unsigned, char unsigned const far * ) 
056C                          L$31:
056C    89 EC                     MOV         SP,BP 
056E    5D                        POP         BP 
056F    5F                        POP         DI 
0570    5E                        POP         SI 
0571    CB                        RETF        
0572                          L$32:
0572    EB 66                     JMP         L$37 
0574                          L$33:
0574    EB 5E                     JMP         L$36 
0576                          L$34:
0576    89 C2                     MOV         DX,AX 
0578    42                        INC         DX 
0579    36 89 16 00 00            MOV         word ptr SS:short unsigned far Arp::entries,DX 
057E                          L$35:
057E    D1 E0                     SHL         AX,0x01 
0580    89 C3                     MOV         BX,AX 
0582    B1 03                     MOV         CL,0x03 
0584    D3 E3                     SHL         BX,CL 
0586    29 C3                     SUB         BX,AX 
0588    8C D0                     MOV         AX,SS 
058A    8E D8                     MOV         DS,AX 
058C    BE 00 00                  MOV         SI,offset Arp::__ja02nRec_t far Arp::arpTable[] 
058F    01 DE                     ADD         SI,BX 
0591    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
0594    8B 7E FE                  MOV         DI,word ptr -0x2[BP] 
0597    26 8B 05                  MOV         AX,word ptr ES:[DI] 
059A    89 04                     MOV         word ptr [SI],AX 
059C    26 8B 45 02               MOV         AX,word ptr ES:0x2[DI] 
05A0    89 44 02                  MOV         word ptr 0x2[SI],AX 
05A3    26 8B 45 04               MOV         AX,word ptr ES:0x4[DI] 
05A7    89 44 04                  MOV         word ptr 0x4[SI],AX 
05AA    83 C6 06                  ADD         SI,0x0006 
05AD    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
05B0    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
05B3    26 8B 05                  MOV         AX,word ptr ES:[DI] 
05B6    26 8B 55 02               MOV         DX,word ptr ES:0x2[DI] 
05BA    89 04                     MOV         word ptr [SI],AX 
05BC    89 54 02                  MOV         word ptr 0x2[SI],DX 
05BF    31 C0                     XOR         AX,AX 
05C1    31 D2                     XOR         DX,DX 
05C3    9A 00 00 00 00            CALL        time_ 
05C8    36 89 87 0A 00            MOV         word ptr SS:Arp::__ja02nRec_t far Arp::arpTable[]+0xa[BX],AX 
05CD    36 89 97 0C 00            MOV         word ptr SS:Arp::__ja02nRec_t far Arp::arpTable[]+0xc[BX],DX 
05D2    EB 98                     JMP         L$31 
05D4                          L$36:
05D4    89 C7                     MOV         DI,AX 
05D6    40                        INC         AX 
05D7    E9 4D FF                  JMP         L$28 
05DA                          L$37:
05DA    89 F8                     MOV         AX,DI 
05DC    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Arp::CacheEvictions,0x0001 
05E2    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Arp::CacheEvictions+0x2,0x0000 
05E8    EB 94                     JMP         L$35 

Routine Size: 248 bytes,    Routine Base: arp_TEXT + 04F2

05EA                          void far Arp::sendArpRequest( char unsigned far * ):
05EA    53                        PUSH        BX 
05EB    51                        PUSH        CX 
05EC    56                        PUSH        SI 
05ED    57                        PUSH        DI 
05EE    89 C6                     MOV         SI,AX 
05F0    8E C2                     MOV         ES,DX 
05F2    31 C0                     XOR         AX,AX 
05F4                          L$38:
05F4    89 C3                     MOV         BX,AX 
05F6    D1 E3                     SHL         BX,0x01 
05F8    D1 E3                     SHL         BX,0x01 
05FA    01 C3                     ADD         BX,AX 
05FC    D1 E3                     SHL         BX,0x01 
05FE    36 80 BF 08 00 FF         CMP         byte ptr SS:Arp::__1d89chPending_t far Arp::pending[]+0x8[BX],0xff 
0604    74 1B                     JE          L$39 
0606    8C D2                     MOV         DX,SS 
0608    8E DA                     MOV         DS,DX 
060A    81 C3 00 00               ADD         BX,offset Arp::__1d89chPending_t far Arp::pending[] 
060E    8B 0F                     MOV         CX,word ptr [BX] 
0610    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0613    26 3B 54 02               CMP         DX,word ptr ES:0x2[SI] 
0617    75 08                     JNE         L$39 
0619    26 3B 0C                  CMP         CX,word ptr ES:[SI] 
061C    75 03                     JNE         L$39 
061E    E9 79 00                  JMP         L$42 
0621                          L$39:
0621    40                        INC         AX 
0622    3D 02 00                  CMP         AX,0x0002 
0625    72 CD                     JB          L$38 
0627    36 83 3E 00 00 02         CMP         word ptr SS:short unsigned far Arp::pendingEntries,0x0002 
062D    74 6B                     JE          L$42 
062F    31 C0                     XOR         AX,AX 
0631                          L$40:
0631    89 C3                     MOV         BX,AX 
0633    D1 E3                     SHL         BX,0x01 
0635    D1 E3                     SHL         BX,0x01 
0637    01 C3                     ADD         BX,AX 
0639    D1 E3                     SHL         BX,0x01 
063B    36 80 BF 08 00 FF         CMP         byte ptr SS:Arp::__1d89chPending_t far Arp::pending[]+0x8[BX],0xff 
0641    74 06                     JE          L$41 
0643    40                        INC         AX 
0644    3D 02 00                  CMP         AX,0x0002 
0647    72 E8                     JB          L$40 
0649                          L$41:
0649    89 C3                     MOV         BX,AX 
064B    D1 E3                     SHL         BX,0x01 
064D    D1 E3                     SHL         BX,0x01 
064F    01 C3                     ADD         BX,AX 
0651    D1 E3                     SHL         BX,0x01 
0653    8C D0                     MOV         AX,SS 
0655    8E D8                     MOV         DS,AX 
0657    BF 00 00                  MOV         DI,offset Arp::__1d89chPending_t far Arp::pending[] 
065A    01 DF                     ADD         DI,BX 
065C    26 8B 04                  MOV         AX,word ptr ES:[SI] 
065F    26 8B 54 02               MOV         DX,word ptr ES:0x2[SI] 
0663    89 05                     MOV         word ptr [DI],AX 
0665    89 55 02                  MOV         word ptr 0x2[DI],DX 
0668    36 A1 00 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
066C    36 8B 16 02 00            MOV         DX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
0671    36 89 87 04 00            MOV         word ptr SS:Arp::__1d89chPending_t far Arp::pending[]+0x4[BX],AX 
0676    36 89 97 06 00            MOV         word ptr SS:Arp::__1d89chPending_t far Arp::pending[]+0x6[BX],DX 
067B    36 C6 87 08 00 00         MOV         byte ptr SS:Arp::__1d89chPending_t far Arp::pending[]+0x8[BX],0x00 
0681    36 FF 06 00 00            INC         word ptr SS:short unsigned far Arp::pendingEntries 
0686    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Arp::RequestsSent,0x0001 
068C    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Arp::RequestsSent+0x2,0x0000 
0692    89 F0                     MOV         AX,SI 
0694    8C C2                     MOV         DX,ES 
0696    0E                        PUSH        CS 
0697    E8 00 00                  CALL        void far Arp::sendArpRequest2( char unsigned far * ) 
069A                          L$42:
069A    5F                        POP         DI 
069B    5E                        POP         SI 
069C    59                        POP         CX 
069D    5B                        POP         BX 
069E    CB                        RETF        
069F    FC                        CLD         

Routine Size: 182 bytes,    Routine Base: arp_TEXT + 05EA

06A0                          void far Arp::sendArpRequest2( char unsigned far * ):
06A0    53                        PUSH        BX 
06A1    51                        PUSH        CX 
06A2    56                        PUSH        SI 
06A3    57                        PUSH        DI 
06A4    55                        PUSH        BP 
06A5    89 E5                     MOV         BP,SP 
06A7    83 EC 3C                  SUB         SP,0x003c 
06AA    89 C3                     MOV         BX,AX 
06AC    B9 1E 00                  MOV         CX,0x001e 
06AF    8C D0                     MOV         AX,SS 
06B1    8E C0                     MOV         ES,AX 
06B3    8D 7E C4                  LEA         DI,-0x3c[BP] 
06B6    8E D8                     MOV         DS,AX 
06B8    BE 00 00                  MOV         SI,offset __48kk6eArpPacket_t far Arp_prebuiltRequest 
06BB    F3 A5                     REP MOVSW   
06BD    8E DA                     MOV         DS,DX 
06BF    8B 07                     MOV         AX,word ptr [BX] 
06C1    89 46 EA                  MOV         word ptr -0x16[BP],AX 
06C4    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
06C7    89 46 EC                  MOV         word ptr -0x14[BP],AX 
06CA    BB 3C 00                  MOV         BX,0x003c 
06CD    8C D2                     MOV         DX,SS 
06CF    8D 46 C4                  LEA         AX,-0x3c[BP] 
06D2    9A 00 00 00 00            CALL        void far Packet_send_pkt( void far *, short unsigned ) 
06D7    89 EC                     MOV         SP,BP 
06D9    5D                        POP         BP 
06DA    5F                        POP         DI 
06DB    5E                        POP         SI 
06DC    59                        POP         CX 
06DD    5B                        POP         BX 
06DE    CB                        RETF        
06DF    FC                        CLD         

Routine Size: 64 bytes,    Routine Base: arp_TEXT + 06A0

06E0                          void far Arp::sendArpResponse( ArpHeader far * ):
06E0    53                        PUSH        BX 
06E1    51                        PUSH        CX 
06E2    56                        PUSH        SI 
06E3    57                        PUSH        DI 
06E4    55                        PUSH        BP 
06E5    89 E5                     MOV         BP,SP 
06E7    83 EC 3C                  SUB         SP,0x003c 
06EA    50                        PUSH        AX 
06EB    B9 1E 00                  MOV         CX,0x001e 
06EE    8C D0                     MOV         AX,SS 
06F0    8E C0                     MOV         ES,AX 
06F2    8D 7E C4                  LEA         DI,-0x3c[BP] 
06F5    8E D8                     MOV         DS,AX 
06F7    BE 00 00                  MOV         SI,offset __48kk6eArpPacket_t far Arp_prebuiltResponse 
06FA    F3 A5                     REP MOVSW   
06FC    8E DA                     MOV         DS,DX 
06FE    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0701    83 C3 08                  ADD         BX,0x0008 
0704    8B 07                     MOV         AX,word ptr [BX] 
0706    89 46 C4                  MOV         word ptr -0x3c[BP],AX 
0709    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
070C    89 46 C6                  MOV         word ptr -0x3a[BP],AX 
070F    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0712    89 46 C8                  MOV         word ptr -0x38[BP],AX 
0715    8B 07                     MOV         AX,word ptr [BX] 
0717    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
071A    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
071D    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
0720    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0723    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0726    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0729    83 C3 0E                  ADD         BX,0x000e 
072C    8B 07                     MOV         AX,word ptr [BX] 
072E    89 46 EA                  MOV         word ptr -0x16[BP],AX 
0731    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0734    89 46 EC                  MOV         word ptr -0x14[BP],AX 
0737    BB 3C 00                  MOV         BX,0x003c 
073A    8C D2                     MOV         DX,SS 
073C    8D 46 C4                  LEA         AX,-0x3c[BP] 
073F    9A 00 00 00 00            CALL        void far Packet_send_pkt( void far *, short unsigned ) 
0744    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Arp::RepliesSent,0x0001 
074A    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Arp::RepliesSent+0x2,0x0000 
0750    89 EC                     MOV         SP,BP 
0752    5D                        POP         BP 
0753    5F                        POP         DI 
0754    5E                        POP         SI 
0755    59                        POP         CX 
0756    5B                        POP         BX 
0757    CB                        RETF        

Routine Size: 120 bytes,    Routine Base: arp_TEXT + 06E0

0758                          char signed far Arp::resolve( char unsigned far *, char unsigned far * ):
0758    56                        PUSH        SI 
0759    57                        PUSH        DI 
075A    89 C7                     MOV         DI,AX 
075C    89 D6                     MOV         SI,DX 
075E    0E                        PUSH        CS 
075F    E8 00 00                  CALL        char signed far Arp::findEth( char unsigned const far *, char unsigned far * ) 
0762    3C FF                     CMP         AL,0xff 
0764    74 05                     JE          L$43 
0766    30 C0                     XOR         AL,AL 
0768    5F                        POP         DI 
0769    5E                        POP         SI 
076A    CB                        RETF        
076B                          L$43:
076B    89 F8                     MOV         AX,DI 
076D    89 F2                     MOV         DX,SI 
076F    0E                        PUSH        CS 
0770    E8 00 00                  CALL        void far Arp::sendArpRequest( char unsigned far * ) 
0773    B0 01                     MOV         AL,0x01 
0775    5F                        POP         DI 
0776    5E                        POP         SI 
0777    CB                        RETF        

Routine Size: 32 bytes,    Routine Base: arp_TEXT + 0758

No disassembly errors

List of external references

SYMBOL
-------
__48kk6eArpPacket_t far Arp_prebuiltRequest
			00F4 00FE 0108 0110 0118 0120 0129 0132 013B 0140 014B 0153 015B 0163 0170 0175 017A 017F 0184 018C 06B9 
__48kk6eArpPacket_t far Arp_prebuiltResponse
			0076 007E 0086 008F 0098 00A1 00A6 00B1 00B9 00C1 00C9 00D7 00DB 00E3 06F8 
Arp::__1d89chPending_t far Arp::pending[]
			01F1 02E3 02ED 0424 044C 0459 047E 0488 0495 049A 049F 04A4 0601 060C 063E 0658 0674 0679 067E 
Arp::__ja02nRec_t far Arp::arpTable[]
			01A5 01AA 01B2 01BA 01C2 01CF 01D4 0233 0262 04C4 04E7 04EC 0547 054C 0551 055A 058D 05CB 05D0 
char far VanityString[]	00DE 0187 
char signed far Arp::findEth( char unsigned const far *, char unsigned far * )
			0364 0385 0513 0760 
char unsigned const far Eth::Eth_Broadcast[]
			00EF 00F9 0103 01AE 01B6 01BE 
char unsigned far Gateway[]
			019C 01A1 
char unsigned far MyEthAddr[]
			0072 007A 0082 00B5 00BD 00C5 010C 0114 011C 014F 0157 015F 0334 033E 0348 
char unsigned far MyIpAddr[]
			00CE 00D2 0167 016C 031C 0326 03C4 03CB 03DC 03E3 
fprintf_		0048 
getenv_			0061 
long unsigned far Arp::CacheEvictions
			0004 0009 05DF 05E5 
long unsigned far Arp::CacheModifiedCount
			000E 0013 04FE 0504 
long unsigned far Arp::RepliesReceived
			0018 001D 02CB 02D1 
long unsigned far Arp::RepliesSent
			0022 0027 0747 074D 
long unsigned far Arp::RequestsReceived
			002C 0031 03AD 03B2 
long unsigned far Arp::RequestsSent
			0036 003B 0689 068F 
long unsigned volatile far Timer_CurrentTicks
			0473 0477 066A 066F 
short unsigned far Arp::entries
			01D9 020F 0285 0292 051B 052A 057C 
short unsigned far Arp::pendingEntries
			01FE 042A 045F 062A 0684 
strcpy_			00E8 0191 
time_			01C9 04E0 05C4 
void far Arp::clearPendingTable()
			0058 
void far Arp::sendArpRequest( char unsigned far * )
			0771 
void far Arp::sendArpRequest2( char unsigned far * )
			04AA 0698 
void far Arp::sendArpResponse( ArpHeader far * )
			0400 
void far Arp::updateEntry( short unsigned, char unsigned const far * )
			0375 0396 056A 
void far Arp::updateOrAddCache( char unsigned far *, char unsigned far * )
			03F7 0415 
void far Buffer_free( char unsigned const far * )
			039F 
void far Packet_send_pkt( void far *, short unsigned )
			06D3 0740 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000012 bytes
0000                          char far VanityString[]:
0000    6D 54 43 50 20 62 79 20 4D 20 42 72 75 74 6D 61 mTCP by M Brutma
0010    6E 00                                           n.

Segment: _BSS PARA USE16 000000F0 bytes
0000                          Arp::__1d89chPending_t far Arp::pending[]:
0014                          short unsigned far Arp::pendingEntries:
0016                          Arp::__ja02nRec_t far Arp::arpTable[]:
005C                          short unsigned far Arp::entries:
0060                          long unsigned far Arp::RequestsReceived:
0064                          long unsigned far Arp::RepliesReceived:
0068                          long unsigned far Arp::RequestsSent:
006C                          long unsigned far Arp::RepliesSent:
0070                          long unsigned far Arp::CacheModifiedCount:
0074                          long unsigned far Arp::CacheEvictions:
0078                          __48kk6eArpPacket_t far Arp_prebuiltResponse:
00B4                          __48kk6eArpPacket_t far Arp_prebuiltRequest:

BSS Size: 240 bytes

Segment: arp_DATA1 BYTE USE16 00000076 bytes
0000                          L$44:
0000    41 72 70 3A 20 52 65 71 20 53 65 6E 74 20 25 6C Arp: Req Sent %l
0010    75 20 52 65 71 20 52 63 76 64 20 25 6C 75 20 52 u Req Rcvd %lu R
0020    65 70 6C 69 65 73 20 53 65 6E 74 20 25 6C 75 20 eplies Sent %lu 
0030    52 65 70 6C 69 65 73 20 52 63 76 64 20 25 6C 75 Replies Rcvd %lu
0040    0A 20 20 20 20 20 43 61 63 68 65 20 75 70 64 61 .     Cache upda
0050    74 65 73 20 25 6C 75 20 43 61 63 68 65 20 65 76 tes %lu Cache ev
0060    69 63 74 69 6F 6E 73 20 25 6C 75 0A 00          ictions %lu..
006D                          L$45:
006D    4D 54 43 50 53 4C 49 50 00                      MTCPSLIP.

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
__48kk6eArpPacket_t far Arp_prebuiltRequest
			_BSS			000000B4
__48kk6eArpPacket_t far Arp_prebuiltResponse
			_BSS			00000078
Arp::__1d89chPending_t far Arp::pending[]
			_BSS			00000000
Arp::__ja02nRec_t far Arp::arpTable[]
			_BSS			00000016
char signed far Arp::findEth( char unsigned const far *, char unsigned far * )
			arp_TEXT		00000204
char signed far Arp::resolve( char unsigned far *, char unsigned far * )
			arp_TEXT		00000758
long unsigned far Arp::CacheEvictions
			_BSS			00000074
long unsigned far Arp::CacheModifiedCount
			_BSS			00000070
long unsigned far Arp::RepliesReceived
			_BSS			00000064
long unsigned far Arp::RepliesSent
			_BSS			0000006C
long unsigned far Arp::RequestsReceived
			_BSS			00000060
long unsigned far Arp::RequestsSent
			_BSS			00000068
short unsigned far Arp::entries
			_BSS			0000005C
short unsigned far Arp::pendingEntries
			_BSS			00000014
void far Arp::clearPendingTable()
			arp_TEXT		000001DE
void far Arp::driveArp2()
			arp_TEXT		00000430
void far Arp::dumpStats( __iobuf far * )
			arp_TEXT		00000000
void far Arp::init()	arp_TEXT		00000052
void far Arp::processArp( char unsigned far *, short unsigned )
			arp_TEXT		0000029A
void far Arp::sendArpRequest( char unsigned far * )
			arp_TEXT		000005EA
void far Arp::sendArpRequest2( char unsigned far * )
			arp_TEXT		000006A0
void far Arp::sendArpResponse( ArpHeader far * )
			arp_TEXT		000006E0
void far Arp::updateEntry( short unsigned, char unsigned const far * )
			arp_TEXT		000004AE
void far Arp::updateOrAddCache( char unsigned far *, char unsigned far * )
			arp_TEXT		000004F2
