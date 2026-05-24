Module: F:\DOS\MICROWEB\dev\lib\mTCP\TCPLIB\ip.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: ip_TEXT PARA USE16 00000A5D bytes
0000                          void far Ip::dumpStats( __iobuf far * ):
0000    53                        PUSH        BX 
0001    36 FF 36 02 00            PUSH        word ptr SS:long unsigned far Ip::unhandledProtocol+0x2 
0006    36 FF 36 00 00            PUSH        word ptr SS:long unsigned far Ip::unhandledProtocol 
000B    36 FF 36 02 00            PUSH        word ptr SS:long unsigned far Ip::badChecksum+0x2 
0010    36 FF 36 00 00            PUSH        word ptr SS:long unsigned far Ip::badChecksum 
0015    36 FF 36 02 00            PUSH        word ptr SS:long unsigned far Ip::fragsReceived+0x2 
001A    36 FF 36 00 00            PUSH        word ptr SS:long unsigned far Ip::fragsReceived 
001F    36 FF 36 02 00            PUSH        word ptr SS:long unsigned far Ip::icmpRecvPackets+0x2 
0024    36 FF 36 00 00            PUSH        word ptr SS:long unsigned far Ip::icmpRecvPackets 
0029    BB 00 00                  MOV         BX,ip_DATA1 
002C    53                        PUSH        BX 
002D    BB 00 00                  MOV         BX,offset L$76 
0030    53                        PUSH        BX 
0031    52                        PUSH        DX 
0032    50                        PUSH        AX 
0033    9A 00 00 00 00            CALL        fprintf_ 
0038    83 C4 18                  ADD         SP,0x0018 
003B    5B                        POP         BX 
003C    CB                        RETF        
003D    FC                        CLD         
003E                          __49in4qIpFragControl_t far * far findFragControl( char unsigned far *, short unsigned ):
003E    51                        PUSH        CX 
003F    56                        PUSH        SI 
0040    57                        PUSH        DI 
0041    89 C6                     MOV         SI,AX 
0043    8E C2                     MOV         ES,DX 
0045    89 DF                     MOV         DI,BX 
0047    30 D2                     XOR         DL,DL 
0049    16                        PUSH        SS 
004A    1F                        POP         DS 
004B    B1 04                     MOV         CL,0x04 
004D                          L$1:
004D    88 D0                     MOV         AL,DL 
004F    30 E4                     XOR         AH,AH 
0051    89 C3                     MOV         BX,AX 
0053    D1 E3                     SHL         BX,0x01 
0055    D1 E3                     SHL         BX,0x01 
0057    29 C3                     SUB         BX,AX 
0059    D3 E3                     SHL         BX,CL 
005B    29 C3                     SUB         BX,AX 
005D    D1 E3                     SHL         BX,0x01 
005F    36 80 BF 00 00 00         CMP         byte ptr SS:__49in4qIpFragControl_t far fragControl[][BX],0x00 
0065    74 30                     JE          L$2 
0067    81 C3 00 00               ADD         BX,offset __49in4qIpFragControl_t far fragControl[] 
006B    83 C3 04                  ADD         BX,0x0004 
006E    8B 07                     MOV         AX,word ptr [BX] 
0070    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
0073    26 3B 5C 02               CMP         BX,word ptr ES:0x2[SI] 
0077    75 1E                     JNE         L$2 
0079    26 3B 04                  CMP         AX,word ptr ES:[SI] 
007C    75 19                     JNE         L$2 
007E    88 D0                     MOV         AL,DL 
0080    30 E4                     XOR         AH,AH 
0082    89 C3                     MOV         BX,AX 
0084    D1 E3                     SHL         BX,0x01 
0086    D1 E3                     SHL         BX,0x01 
0088    29 C3                     SUB         BX,AX 
008A    D3 E3                     SHL         BX,CL 
008C    29 C3                     SUB         BX,AX 
008E    D1 E3                     SHL         BX,0x01 
0090    36 3B BF 08 00            CMP         DI,word ptr SS:__49in4qIpFragControl_t far fragControl[]+0x8[BX] 
0095    74 0F                     JE          L$3 
0097                          L$2:
0097    FE C2                     INC         DL 
0099    80 FA 04                  CMP         DL,0x04 
009C    72 AF                     JB          L$1 
009E    31 C0                     XOR         AX,AX 
00A0    31 D2                     XOR         DX,DX 
00A2    5F                        POP         DI 
00A3    5E                        POP         SI 
00A4    59                        POP         CX 
00A5    C3                        RET         
00A6                          L$3:
00A6    8C D2                     MOV         DX,SS 
00A8    B8 00 00                  MOV         AX,offset __49in4qIpFragControl_t far fragControl[] 
00AB    01 D8                     ADD         AX,BX 
00AD    5F                        POP         DI 
00AE    5E                        POP         SI 
00AF    59                        POP         CX 
00B0    C3                        RET         
00B1    FC                        CLD         
00B2                          __49in4qIpFragControl_t far * far findOpenFragControl():
00B2    53                        PUSH        BX 
00B3    51                        PUSH        CX 
00B4    30 D2                     XOR         DL,DL 
00B6    B1 04                     MOV         CL,0x04 
00B8                          L$4:
00B8    88 D0                     MOV         AL,DL 
00BA    30 E4                     XOR         AH,AH 
00BC    89 C3                     MOV         BX,AX 
00BE    D1 E3                     SHL         BX,0x01 
00C0    D1 E3                     SHL         BX,0x01 
00C2    29 C3                     SUB         BX,AX 
00C4    D3 E3                     SHL         BX,CL 
00C6    29 C3                     SUB         BX,AX 
00C8    D1 E3                     SHL         BX,0x01 
00CA    36 80 BF 00 00 00         CMP         byte ptr SS:__49in4qIpFragControl_t far fragControl[][BX],0x00 
00D0    74 0D                     JE          L$5 
00D2    FE C2                     INC         DL 
00D4    38 CA                     CMP         DL,CL 
00D6    72 E0                     JB          L$4 
00D8    30 C0                     XOR         AL,AL 
00DA    31 D2                     XOR         DX,DX 
00DC    59                        POP         CX 
00DD    5B                        POP         BX 
00DE    C3                        RET         
00DF                          L$5:
00DF    8C D2                     MOV         DX,SS 
00E1    B8 00 00                  MOV         AX,offset __49in4qIpFragControl_t far fragControl[] 
00E4    01 D8                     ADD         AX,BX 
00E6    59                        POP         CX 
00E7    5B                        POP         BX 
00E8    C3                        RET         
00E9    FC                        CLD         
00EA                          void far killFragmentControl( __49in4qIpFragControl_t far * ):
00EA    53                        PUSH        BX 
00EB    51                        PUSH        CX 
00EC    56                        PUSH        SI 
00ED    57                        PUSH        DI 
00EE    89 C7                     MOV         DI,AX 
00F0    89 D1                     MOV         CX,DX 
00F2    31 DB                     XOR         BX,BX 
00F4                          L$6:
00F4    8E D9                     MOV         DS,CX 
00F6    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
00F9    30 E4                     XOR         AH,AH 
00FB    39 C3                     CMP         BX,AX 
00FD    72 0F                     JB          L$7 
00FF    88 65 01                  MOV         byte ptr 0x1[DI],AH 
0102    88 25                     MOV         byte ptr [DI],AH 
0104    36 FE 0E 00 00            DEC         byte ptr SS:char unsigned far Ip::fragsInReassembly 
0109    5F                        POP         DI 
010A    5E                        POP         SI 
010B    59                        POP         CX 
010C    5B                        POP         BX 
010D    C3                        RET         
010E                          L$7:
010E    89 D8                     MOV         AX,BX 
0110    D1 E0                     SHL         AX,0x01 
0112    D1 E0                     SHL         AX,0x01 
0114    89 FE                     MOV         SI,DI 
0116    01 C6                     ADD         SI,AX 
0118    8B 44 36                  MOV         AX,word ptr 0x36[SI] 
011B    8B 54 38                  MOV         DX,word ptr 0x38[SI] 
011E    9A 00 00 00 00            CALL        void far Buffer_free( char unsigned const far * ) 
0123    43                        INC         BX 
0124    EB CE                     JMP         L$6 

Routine Size: 294 bytes,    Routine Base: ip_TEXT + 0000

0126                          int far Ip::initForReassembly():
0126    53                        PUSH        BX 
0127    51                        PUSH        CX 
0128    52                        PUSH        DX 
0129    56                        PUSH        SI 
012A    B8 88 20                  MOV         AX,0x2088 
012D    9A 00 00 00 00            CALL        malloc_ 
0132    89 C3                     MOV         BX,AX 
0134    89 D0                     MOV         AX,DX 
0136    89 DA                     MOV         DX,BX 
0138    89 C6                     MOV         SI,AX 
013A    85 C0                     TEST        AX,AX 
013C    75 04                     JNE         L$8 
013E    85 DB                     TEST        BX,BX 
0140    74 58                     JE          L$10 
0142                          L$8:
0142    36 89 1E 00 00            MOV         word ptr SS:char unsigned far * far Ip::ipReassemblyMemoryStart,BX 
0147    36 A3 02 00               MOV         word ptr SS:char unsigned far * far Ip::ipReassemblyMemoryStart+0x2,AX 
014B    36 A3 02 00               MOV         word ptr SS:char unsigned far * far Ip::ipReassemblyMemoryEnd+0x2,AX 
014F    81 C3 88 20               ADD         BX,0x2088 
0153    36 89 1E 00 00            MOV         word ptr SS:char unsigned far * far Ip::ipReassemblyMemoryEnd,BX 
0158    31 C0                     XOR         AX,AX 
015A    B1 04                     MOV         CL,0x04 
015C                          L$9:
015C    89 C3                     MOV         BX,AX 
015E    D1 E3                     SHL         BX,0x01 
0160    D1 E3                     SHL         BX,0x01 
0162    29 C3                     SUB         BX,AX 
0164    D3 E3                     SHL         BX,CL 
0166    29 C3                     SUB         BX,AX 
0168    D1 E3                     SHL         BX,0x01 
016A    36 C6 87 00 00 00         MOV         byte ptr SS:__49in4qIpFragControl_t far fragControl[][BX],0x00 
0170    89 C3                     MOV         BX,AX 
0172    D1 E3                     SHL         BX,0x01 
0174    D1 E3                     SHL         BX,0x01 
0176    36 89 97 00 00            MOV         word ptr SS:__3ain8gBigPacket_t far * far BigPacketFreeList[][BX],DX 
017B    36 89 B7 02 00            MOV         word ptr SS:__3ain8gBigPacket_t far * far BigPacketFreeList[]+0x2[BX],SI 
0180    81 C2 22 08               ADD         DX,0x0822 
0184    40                        INC         AX 
0185    3D 04 00                  CMP         AX,0x0004 
0188    72 D2                     JB          L$9 
018A    36 C7 06 00 00 04 00      MOV         word ptr SS:short unsigned far BigPacketFreeIndex,0x0004 
0191    31 DB                     XOR         BX,BX 
0193    89 D8                     MOV         AX,BX 
0195    5E                        POP         SI 
0196    5A                        POP         DX 
0197    59                        POP         CX 
0198    5B                        POP         BX 
0199    CB                        RETF        
019A                          L$10:
019A    BB FF FF                  MOV         BX,0xffff 
019D    89 D8                     MOV         AX,BX 
019F    5E                        POP         SI 
01A0    5A                        POP         DX 
01A1    59                        POP         CX 
01A2    5B                        POP         BX 
01A3    CB                        RETF        

Routine Size: 126 bytes,    Routine Base: ip_TEXT + 0126

01A4                          void far Ip::reassemblyStop():
01A4    53                        PUSH        BX 
01A5    51                        PUSH        CX 
01A6    52                        PUSH        DX 
01A7    56                        PUSH        SI 
01A8    31 F6                     XOR         SI,SI 
01AA    B1 04                     MOV         CL,0x04 
01AC                          L$11:
01AC    89 F3                     MOV         BX,SI 
01AE    D1 E3                     SHL         BX,0x01 
01B0    D1 E3                     SHL         BX,0x01 
01B2    29 F3                     SUB         BX,SI 
01B4    D3 E3                     SHL         BX,CL 
01B6    29 F3                     SUB         BX,SI 
01B8    D1 E3                     SHL         BX,0x01 
01BA    36 80 BF 00 00 00         CMP         byte ptr SS:__49in4qIpFragControl_t far fragControl[][BX],0x00 
01C0    75 19                     JNE         L$13 
01C2                          L$12:
01C2    46                        INC         SI 
01C3    83 FE 04                  CMP         SI,0x0004 
01C6    72 E4                     JB          L$11 
01C8    36 A1 00 00               MOV         AX,word ptr SS:char unsigned far * far Ip::ipReassemblyMemoryStart 
01CC    36 8B 16 02 00            MOV         DX,word ptr SS:char unsigned far * far Ip::ipReassemblyMemoryStart+0x2 
01D1    9A 00 00 00 00            CALL        free_ 
01D6    5E                        POP         SI 
01D7    5A                        POP         DX 
01D8    59                        POP         CX 
01D9    5B                        POP         BX 
01DA    CB                        RETF        
01DB                          L$13:
01DB    8C D2                     MOV         DX,SS 
01DD    B8 00 00                  MOV         AX,offset __49in4qIpFragControl_t far fragControl[] 
01E0    01 D8                     ADD         AX,BX 
01E2    E8 00 00                  CALL        void far killFragmentControl( __49in4qIpFragControl_t far * ) 
01E5    EB DB                     JMP         L$12 
01E7    FC                        CLD         

Routine Size: 68 bytes,    Routine Base: ip_TEXT + 01A4

01E8                          void far Ip::returnBigPacket( char unsigned far * ):
01E8    53                        PUSH        BX 
01E9    36 8B 1E 00 00            MOV         BX,word ptr SS:short unsigned far BigPacketFreeIndex 
01EE    D1 E3                     SHL         BX,0x01 
01F0    D1 E3                     SHL         BX,0x01 
01F2    36 89 87 00 00            MOV         word ptr SS:__3ain8gBigPacket_t far * far BigPacketFreeList[][BX],AX 
01F7    36 89 97 02 00            MOV         word ptr SS:__3ain8gBigPacket_t far * far BigPacketFreeList[]+0x2[BX],DX 
01FC    36 FF 06 00 00            INC         word ptr SS:short unsigned far BigPacketFreeIndex 
0201    5B                        POP         BX 
0202    CB                        RETF        
0203    FC                        CLD         

Routine Size: 28 bytes,    Routine Base: ip_TEXT + 01E8

0204                          void far Ip::purgeOverdue():
0204    53                        PUSH        BX 
0205    51                        PUSH        CX 
0206    52                        PUSH        DX 
0207    56                        PUSH        SI 
0208    57                        PUSH        DI 
0209    31 F6                     XOR         SI,SI 
020B    B1 04                     MOV         CL,0x04 
020D                          L$14:
020D    89 F3                     MOV         BX,SI 
020F    D1 E3                     SHL         BX,0x01 
0211    D1 E3                     SHL         BX,0x01 
0213    29 F3                     SUB         BX,SI 
0215    D3 E3                     SHL         BX,CL 
0217    29 F3                     SUB         BX,SI 
0219    D1 E3                     SHL         BX,0x01 
021B    89 DF                     MOV         DI,BX 
021D    36 80 BF 00 00 00         CMP         byte ptr SS:__49in4qIpFragControl_t far fragControl[][BX],0x00 
0223    74 30                     JE          L$16 
0225    36 A1 00 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
0229    36 8B 16 02 00            MOV         DX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
022E    36 2B 87 0A 00            SUB         AX,word ptr SS:__49in4qIpFragControl_t far fragControl[]+0xa[BX] 
0233    36 1B 97 0C 00            SBB         DX,word ptr SS:__49in4qIpFragControl_t far fragControl[]+0xc[BX] 
0238    75 05                     JNE         L$15 
023A    3D 48 00                  CMP         AX,0x0048 
023D    76 16                     JBE         L$16 
023F                          L$15:
023F    8C D2                     MOV         DX,SS 
0241    B8 00 00                  MOV         AX,offset __49in4qIpFragControl_t far fragControl[] 
0244    01 D8                     ADD         AX,BX 
0246    E8 00 00                  CALL        void far killFragmentControl( __49in4qIpFragControl_t far * ) 
0249    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Ip::timeoutReassemblies,0x0001 
024F    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Ip::timeoutReassemblies+0x2,0x0000 
0255                          L$16:
0255    46                        INC         SI 
0256    83 FE 04                  CMP         SI,0x0004 
0259    72 B2                     JB          L$14 
025B    5F                        POP         DI 
025C    5E                        POP         SI 
025D    5A                        POP         DX 
025E    59                        POP         CX 
025F    5B                        POP         BX 
0260    CB                        RETF        
0261    FC                        CLD         
0262                          char unsigned far * far makeBigPacket( __49in4qIpFragControl_t far * ):
0262    53                        PUSH        BX 
0263    51                        PUSH        CX 
0264    56                        PUSH        SI 
0265    57                        PUSH        DI 
0266    55                        PUSH        BP 
0267    89 E5                     MOV         BP,SP 
0269    83 EC 10                  SUB         SP,0x0010 
026C    89 C7                     MOV         DI,AX 
026E    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0271    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far BigPacketFreeIndex 
0275    85 C0                     TEST        AX,AX 
0277    74 03                     JE          L$17 
0279    E9 0E 01                  JMP         L$22 
027C                          L$17:
027C    89 46 F6                  MOV         word ptr -0xa[BP],AX 
027F    31 F6                     XOR         SI,SI 
0281                          L$18:
0281    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0284    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0287    89 76 FA                  MOV         word ptr -0x6[BP],SI 
028A    85 F6                     TEST        SI,SI 
028C    75 07                     JNE         L$19 
028E    85 C0                     TEST        AX,AX 
0290    75 03                     JNE         L$19 
0292    E9 13 01                  JMP         L$23 
0295                          L$19:
0295    B8 0E 00                  MOV         AX,0x000e 
0298    50                        PUSH        AX 
0299    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
029C    8B 5D 36                  MOV         BX,word ptr 0x36[DI] 
029F    8B 4D 38                  MOV         CX,word ptr 0x38[DI] 
02A2    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
02A5    89 F2                     MOV         DX,SI 
02A7    9A 00 00 00 00            CALL        memcpy_ 
02AC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
02AF    8B 55 36                  MOV         DX,word ptr 0x36[DI] 
02B2    8B 4D 38                  MOV         CX,word ptr 0x38[DI] 
02B5    83 C2 0E                  ADD         DX,0x000e 
02B8    BB 14 00                  MOV         BX,0x0014 
02BB    53                        PUSH        BX 
02BC    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
02BF    83 C3 0E                  ADD         BX,0x000e 
02C2    89 5E F0                  MOV         word ptr -0x10[BP],BX 
02C5    89 D3                     MOV         BX,DX 
02C7    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
02CA    89 F2                     MOV         DX,SI 
02CC    9A 00 00 00 00            CALL        memcpy_ 
02D1    8E DE                     MOV         DS,SI 
02D3    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
02D6    C6 07 45                  MOV         byte ptr [BX],0x45 
02D9    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
02DE    31 F6                     XOR         SI,SI 
02E0                          L$20:
02E0    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
02E3    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
02E6    30 E4                     XOR         AH,AH 
02E8    39 C6                     CMP         SI,AX 
02EA    7D 65                     JGE         L$21 
02EC    89 F0                     MOV         AX,SI 
02EE    D1 E0                     SHL         AX,0x01 
02F0    D1 E0                     SHL         AX,0x01 
02F2    89 FB                     MOV         BX,DI 
02F4    01 C3                     ADD         BX,AX 
02F6    8B 4F 36                  MOV         CX,word ptr 0x36[BX] 
02F9    8B 47 38                  MOV         AX,word ptr 0x38[BX] 
02FC    8E D8                     MOV         DS,AX 
02FE    83 C1 0E                  ADD         CX,0x000e 
0301    89 F2                     MOV         DX,SI 
0303    D1 E2                     SHL         DX,0x01 
0305    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
0308    89 5E F2                  MOV         word ptr -0xe[BP],BX 
030B    89 FB                     MOV         BX,DI 
030D    01 D3                     ADD         BX,DX 
030F    89 5E F0                  MOV         word ptr -0x10[BP],BX 
0312    8E 46 F2                  MOV         ES,word ptr -0xe[BP] 
0315    26 FF 77 22               PUSH        word ptr ES:0x22[BX] 
0319    89 CB                     MOV         BX,CX 
031B    8A 17                     MOV         DL,byte ptr [BX] 
031D    80 E2 0F                  AND         DL,0x0f 
0320    30 F6                     XOR         DH,DH 
0322    D1 E2                     SHL         DX,0x01 
0324    D1 E2                     SHL         DX,0x01 
0326    01 CA                     ADD         DX,CX 
0328    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
032B    83 C3 22                  ADD         BX,0x0022 
032E    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0331    01 D9                     ADD         CX,BX 
0333    89 4E F4                  MOV         word ptr -0xc[BP],CX 
0336    89 D3                     MOV         BX,DX 
0338    89 C1                     MOV         CX,AX 
033A    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
033D    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0340    9A 00 00 00 00            CALL        memcpy_ 
0345    C5 5E F0                  LDS         BX,dword ptr -0x10[BP] 
0348    8B 47 22                  MOV         AX,word ptr 0x22[BX] 
034B    01 46 FC                  ADD         word ptr -0x4[BP],AX 
034E    46                        INC         SI 
034F    EB 8F                     JMP         L$20 
0351                          L$21:
0351    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0354    05 14 00                  ADD         AX,0x0014 
0357    86 E0                     XCHG        AL,AH 
0359    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
035C    89 47 10                  MOV         word ptr 0x10[BX],AX 
035F    C7 47 14 00 00            MOV         word ptr 0x14[BX],0x0000 
0364    C7 47 18 00 00            MOV         word ptr 0x18[BX],0x0000 
0369    89 F8                     MOV         AX,DI 
036B    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
036E    E8 00 00                  CALL        void far killFragmentControl( __49in4qIpFragControl_t far * ) 
0371    89 D8                     MOV         AX,BX 
0373    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0376    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Ip::goodReassemblies,0x0001 
037C    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Ip::goodReassemblies+0x2,0x0000 
0382    89 EC                     MOV         SP,BP 
0384    5D                        POP         BP 
0385    5F                        POP         DI 
0386    5E                        POP         SI 
0387    59                        POP         CX 
0388    5B                        POP         BX 
0389    C3                        RET         
038A                          L$22:
038A    36 FF 0E 00 00            DEC         word ptr SS:short unsigned far BigPacketFreeIndex 
038F    36 8B 36 00 00            MOV         SI,word ptr SS:short unsigned far BigPacketFreeIndex 
0394    D1 E6                     SHL         SI,0x01 
0396    D1 E6                     SHL         SI,0x01 
0398    36 8B 84 00 00            MOV         AX,word ptr SS:__3ain8gBigPacket_t far * far BigPacketFreeList[][SI] 
039D    89 46 F6                  MOV         word ptr -0xa[BP],AX 
03A0    36 8B B4 02 00            MOV         SI,word ptr SS:__3ain8gBigPacket_t far * far BigPacketFreeList[]+0x2[SI] 
03A5    E9 D9 FE                  JMP         L$18 
03A8                          L$23:
03A8    89 F8                     MOV         AX,DI 
03AA    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
03AD    E8 00 00                  CALL        void far killFragmentControl( __49in4qIpFragControl_t far * ) 
03B0    31 C0                     XOR         AX,AX 
03B2    31 D2                     XOR         DX,DX 
03B4    89 EC                     MOV         SP,BP 
03B6    5D                        POP         BP 
03B7    5F                        POP         DI 
03B8    5E                        POP         SI 
03B9    59                        POP         CX 
03BA    5B                        POP         BX 
03BB    C3                        RET         
03BC                          char unsigned far * far processFragment( IpHeader far *, char unsigned far * ):
03BC    56                        PUSH        SI 
03BD    57                        PUSH        DI 
03BE    55                        PUSH        BP 
03BF    89 E5                     MOV         BP,SP 
03C1    83 EC 16                  SUB         SP,0x0016 
03C4    89 C6                     MOV         SI,AX 
03C6    89 56 F8                  MOV         word ptr -0x8[BP],DX 
03C9    89 5E F4                  MOV         word ptr -0xc[BP],BX 
03CC    89 4E F6                  MOV         word ptr -0xa[BP],CX 
03CF    8E DA                     MOV         DS,DX 
03D1    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
03D4    86 E0                     XCHG        AL,AH 
03D6    80 E4 1F                  AND         AH,0x1f 
03D9    B1 03                     MOV         CL,0x03 
03DB    D3 E0                     SHL         AX,CL 
03DD    89 46 FC                  MOV         word ptr -0x4[BP],AX 
03E0    8E DA                     MOV         DS,DX 
03E2    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
03E5    86 E0                     XCHG        AL,AH 
03E7    89 C2                     MOV         DX,AX 
03E9    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
03EC    8A 04                     MOV         AL,byte ptr [SI] 
03EE    24 0F                     AND         AL,0x0f 
03F0    30 E4                     XOR         AH,AH 
03F2    D1 E0                     SHL         AX,0x01 
03F4    D1 E0                     SHL         AX,0x01 
03F6    29 C2                     SUB         DX,AX 
03F8    89 56 F2                  MOV         word ptr -0xe[BP],DX 
03FB    F6 44 06 20               TEST        byte ptr 0x6[SI],0x20 
03FF    75 5D                     JNE         L$28 
0401    B1 01                     MOV         CL,0x01 
0403                          L$24:
0403    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0406    8B 5C 04                  MOV         BX,word ptr 0x4[SI] 
0409    8C 5E EA                  MOV         word ptr -0x16[BP],DS 
040C    89 F0                     MOV         AX,SI 
040E    05 0C 00                  ADD         AX,0x000c 
0411    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0414    8C DA                     MOV         DX,DS 
0416    E8 00 00                  CALL        __49in4qIpFragControl_t far * far findFragControl( char unsigned far *, short unsigned ) 
0419    89 C7                     MOV         DI,AX 
041B    89 56 F0                  MOV         word ptr -0x10[BP],DX 
041E    89 C3                     MOV         BX,AX 
0420    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0423    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0426    03 46 F2                  ADD         AX,word ptr -0xe[BP] 
0429    89 46 EC                  MOV         word ptr -0x14[BP],AX 
042C    85 D2                     TEST        DX,DX 
042E    75 04                     JNE         L$25 
0430    85 FF                     TEST        DI,DI 
0432    74 37                     JE          L$32 
0434                          L$25:
0434    3D 00 08                  CMP         AX,0x0800 
0437    77 29                     JA          L$29 
0439    84 C9                     TEST        CL,CL 
043B    75 28                     JNE         L$30 
043D                          L$26:
043D    31 C0                     XOR         AX,AX 
043F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0442                          L$27:
0442    8A 57 01                  MOV         DL,byte ptr 0x1[BX] 
0445    30 F6                     XOR         DH,DH 
0447    39 D0                     CMP         AX,DX 
0449    7D 1D                     JGE         L$31 
044B    89 C2                     MOV         DX,AX 
044D    D1 E2                     SHL         DX,0x01 
044F    89 DE                     MOV         SI,BX 
0451    01 D6                     ADD         SI,DX 
0453    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0456    3B 54 0E                  CMP         DX,word ptr 0xe[SI] 
0459    76 0D                     JBE         L$31 
045B    40                        INC         AX 
045C    EB E4                     JMP         L$27 
045E                          L$28:
045E    30 C9                     XOR         CL,CL 
0460    EB A1                     JMP         L$24 
0462                          L$29:
0462    E9 C5 00                  JMP         L$39 
0465                          L$30:
0465    E9 EB 00                  JMP         L$40 
0468                          L$31:
0468    E9 F1 00                  JMP         L$41 
046B                          L$32:
046B    E8 00 00                  CALL        __49in4qIpFragControl_t far * far findOpenFragControl() 
046E    89 C3                     MOV         BX,AX 
0470    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0473    85 D2                     TEST        DX,DX 
0475    75 04                     JNE         L$33 
0477    85 C0                     TEST        AX,AX 
0479    74 6D                     JE          L$36 
047B                          L$33:
047B    81 7E EC 00 08            CMP         word ptr -0x14[BP],0x0800 
0480    77 64                     JA          L$35 
0482    8E DA                     MOV         DS,DX 
0484    C7 07 01 01               MOV         word ptr [BX],0x0101 
0488    88 4F 02                  MOV         byte ptr 0x2[BX],CL 
048B    36 FE 06 00 00            INC         byte ptr SS:char unsigned far Ip::fragsInReassembly 
0490    89 C1                     MOV         CX,AX 
0492    83 C1 04                  ADD         CX,0x0004 
0495    8E 46 EA                  MOV         ES,word ptr -0x16[BP] 
0498    8B 7E EE                  MOV         DI,word ptr -0x12[BP] 
049B    26 8B 05                  MOV         AX,word ptr ES:[DI] 
049E    26 8B 55 02               MOV         DX,word ptr ES:0x2[DI] 
04A2    89 CF                     MOV         DI,CX 
04A4    89 05                     MOV         word ptr [DI],AX 
04A6    89 55 02                  MOV         word ptr 0x2[DI],DX 
04A9    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
04AC    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
04AF    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
04B2    89 47 08                  MOV         word ptr 0x8[BX],AX 
04B5    36 A1 00 00               MOV         AX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
04B9    36 8B 16 02 00            MOV         DX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
04BE    89 47 0A                  MOV         word ptr 0xa[BX],AX 
04C1    89 57 0C                  MOV         word ptr 0xc[BX],DX 
04C4    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
04C7    89 47 0E                  MOV         word ptr 0xe[BX],AX 
04CA    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
04CD    89 47 22                  MOV         word ptr 0x22[BX],AX 
04D0    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
04D3    89 47 36                  MOV         word ptr 0x36[BX],AX 
04D6    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
04D9    89 47 38                  MOV         word ptr 0x38[BX],AX 
04DC                          L$34:
04DC    31 C0                     XOR         AX,AX 
04DE    31 D2                     XOR         DX,DX 
04E0    89 EC                     MOV         SP,BP 
04E2    5D                        POP         BP 
04E3    5F                        POP         DI 
04E4    5E                        POP         SI 
04E5    C3                        RET         
04E6                          L$35:
04E6    EB 21                     JMP         L$37 
04E8                          L$36:
04E8    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Ip::tooManyInFlight,0x0001 
04EE    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Ip::tooManyInFlight+0x2,0x0000 
04F4    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
04F7    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
04FA    9A 00 00 00 00            CALL        void far Buffer_free( char unsigned const far * ) 
04FF    31 C0                     XOR         AX,AX 
0501    31 D2                     XOR         DX,DX 
0503    89 EC                     MOV         SP,BP 
0505    5D                        POP         BP 
0506    5F                        POP         DI 
0507    5E                        POP         SI 
0508    C3                        RET         
0509                          L$37:
0509    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Ip::payloadTooBig,0x0001 
050F    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Ip::payloadTooBig+0x2,0x0000 
0515                          L$38:
0515    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0518    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
051B    9A 00 00 00 00            CALL        void far Buffer_free( char unsigned const far * ) 
0520    31 C0                     XOR         AX,AX 
0522    31 D2                     XOR         DX,DX 
0524    89 EC                     MOV         SP,BP 
0526    5D                        POP         BP 
0527    5F                        POP         DI 
0528    5E                        POP         SI 
0529    C3                        RET         
052A                          L$39:
052A    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Ip::payloadTooBig,0x0001 
0530    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Ip::payloadTooBig+0x2,0x0000 
0536    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0539    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
053C    9A 00 00 00 00            CALL        void far Buffer_free( char unsigned const far * ) 
0541    89 F8                     MOV         AX,DI 
0543    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
0546    E8 00 00                  CALL        void far killFragmentControl( __49in4qIpFragControl_t far * ) 
0549    31 C0                     XOR         AX,AX 
054B    31 D2                     XOR         DX,DX 
054D    89 EC                     MOV         SP,BP 
054F    5D                        POP         BP 
0550    5F                        POP         DI 
0551    5E                        POP         SI 
0552    C3                        RET         
0553                          L$40:
0553    8E DA                     MOV         DS,DX 
0555    C6 45 02 01               MOV         byte ptr 0x2[DI],0x01 
0559    E9 E1 FE                  JMP         L$26 
055C                          L$41:
055C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
055F    8A 57 01                  MOV         DL,byte ptr 0x1[BX] 
0562    30 F6                     XOR         DH,DH 
0564    39 D0                     CMP         AX,DX 
0566    7D 67                     JGE         L$44 
0568    89 C2                     MOV         DX,AX 
056A    D1 E2                     SHL         DX,0x01 
056C    89 DE                     MOV         SI,BX 
056E    01 D6                     ADD         SI,DX 
0570    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0573    3B 54 0E                  CMP         DX,word ptr 0xe[SI] 
0576    75 08                     JNE         L$42 
0578    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
057B    3B 54 22                  CMP         DX,word ptr 0x22[SI] 
057E    74 95                     JE          L$38 
0580                          L$42:
0580    89 C2                     MOV         DX,AX 
0582    D1 E2                     SHL         DX,0x01 
0584    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0587    89 DE                     MOV         SI,BX 
0589    01 D6                     ADD         SI,DX 
058B    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
058E    03 56 F2                  ADD         DX,word ptr -0xe[BP] 
0591    3B 54 0E                  CMP         DX,word ptr 0xe[SI] 
0594    77 3B                     JA          L$45 
0596    8A 57 01                  MOV         DL,byte ptr 0x1[BX] 
0599    30 F6                     XOR         DH,DH 
059B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
059E                          L$43:
059E    39 C2                     CMP         DX,AX 
05A0    7E 4C                     JLE         L$46 
05A2    89 D1                     MOV         CX,DX 
05A4    D1 E1                     SHL         CX,0x01 
05A6    89 DE                     MOV         SI,BX 
05A8    01 CE                     ADD         SI,CX 
05AA    8B 4C 0C                  MOV         CX,word ptr 0xc[SI] 
05AD    89 4C 0E                  MOV         word ptr 0xe[SI],CX 
05B0    8B 4C 20                  MOV         CX,word ptr 0x20[SI] 
05B3    89 4C 22                  MOV         word ptr 0x22[SI],CX 
05B6    89 D1                     MOV         CX,DX 
05B8    D1 E1                     SHL         CX,0x01 
05BA    D1 E1                     SHL         CX,0x01 
05BC    89 DE                     MOV         SI,BX 
05BE    01 CE                     ADD         SI,CX 
05C0    8B 7C 32                  MOV         DI,word ptr 0x32[SI] 
05C3    8B 4C 34                  MOV         CX,word ptr 0x34[SI] 
05C6    89 7C 36                  MOV         word ptr 0x36[SI],DI 
05C9    89 4C 38                  MOV         word ptr 0x38[SI],CX 
05CC    4A                        DEC         DX 
05CD    EB CF                     JMP         L$43 
05CF                          L$44:
05CF    EB 1D                     JMP         L$46 
05D1                          L$45:
05D1    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
05D4    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
05D7    9A 00 00 00 00            CALL        void far Buffer_free( char unsigned const far * ) 
05DC    89 D8                     MOV         AX,BX 
05DE    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
05E1    E8 00 00                  CALL        void far killFragmentControl( __49in4qIpFragControl_t far * ) 
05E4    31 C0                     XOR         AX,AX 
05E6    31 D2                     XOR         DX,DX 
05E8    89 EC                     MOV         SP,BP 
05EA    5D                        POP         BP 
05EB    5F                        POP         DI 
05EC    5E                        POP         SI 
05ED    C3                        RET         
05EE                          L$46:
05EE    89 C2                     MOV         DX,AX 
05F0    D1 E2                     SHL         DX,0x01 
05F2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
05F5    89 DE                     MOV         SI,BX 
05F7    01 D6                     ADD         SI,DX 
05F9    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
05FC    89 54 0E                  MOV         word ptr 0xe[SI],DX 
05FF    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
0602    89 54 22                  MOV         word ptr 0x22[SI],DX 
0605    D1 E0                     SHL         AX,0x01 
0607    D1 E0                     SHL         AX,0x01 
0609    89 DE                     MOV         SI,BX 
060B    01 C6                     ADD         SI,AX 
060D    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0610    89 44 36                  MOV         word ptr 0x36[SI],AX 
0613    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0616    89 44 38                  MOV         word ptr 0x38[SI],AX 
0619    FE 47 01                  INC         byte ptr 0x1[BX] 
061C    80 7F 02 00               CMP         byte ptr 0x2[BX],0x00 
0620    74 2A                     JE          L$49 
0622    31 C9                     XOR         CX,CX 
0624    BF 01 00                  MOV         DI,0x0001 
0627    31 C0                     XOR         AX,AX 
0629    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
062C                          L$47:
062C    8A 57 01                  MOV         DL,byte ptr 0x1[BX] 
062F    30 F6                     XOR         DH,DH 
0631    39 D0                     CMP         AX,DX 
0633    73 13                     JAE         L$48 
0635    89 C2                     MOV         DX,AX 
0637    D1 E2                     SHL         DX,0x01 
0639    89 DE                     MOV         SI,BX 
063B    01 D6                     ADD         SI,DX 
063D    3B 4C 0E                  CMP         CX,word ptr 0xe[SI] 
0640    75 0A                     JNE         L$49 
0642    03 4C 22                  ADD         CX,word ptr 0x22[SI] 
0645    40                        INC         AX 
0646    EB E4                     JMP         L$47 
0648                          L$48:
0648    85 FF                     TEST        DI,DI 
064A    75 29                     JNE         L$51 
064C                          L$49:
064C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
064F    80 7F 01 0A               CMP         byte ptr 0x1[BX],0x0a 
0653    74 03                     JE          L$50 
0655    E9 84 FE                  JMP         L$34 
0658                          L$50:
0658    89 D8                     MOV         AX,BX 
065A    8C DA                     MOV         DX,DS 
065C    E8 00 00                  CALL        void far killFragmentControl( __49in4qIpFragControl_t far * ) 
065F    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Ip::notEnoughSlots,0x0001 
0665    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Ip::notEnoughSlots+0x2,0x0000 
066B    31 C0                     XOR         AX,AX 
066D    31 D2                     XOR         DX,DX 
066F    89 EC                     MOV         SP,BP 
0671    5D                        POP         BP 
0672    5F                        POP         DI 
0673    5E                        POP         SI 
0674    C3                        RET         
0675                          L$51:
0675    89 D8                     MOV         AX,BX 
0677    8C DA                     MOV         DX,DS 
0679    E8 00 00                  CALL        char unsigned far * far makeBigPacket( __49in4qIpFragControl_t far * ) 
067C    89 EC                     MOV         SP,BP 
067E    5D                        POP         BP 
067F    5F                        POP         DI 
0680    5E                        POP         SI 
0681    C3                        RET         

Routine Size: 1150 bytes,    Routine Base: ip_TEXT + 0204

0682                          void far Ip::process( char unsigned far *, short unsigned ):
0682    51                        PUSH        CX 
0683    56                        PUSH        SI 
0684    57                        PUSH        DI 
0685    55                        PUSH        BP 
0686    89 E5                     MOV         BP,SP 
0688    83 EC 02                  SUB         SP,0x0002 
068B    50                        PUSH        AX 
068C    89 D6                     MOV         SI,DX 
068E    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0691    89 C7                     MOV         DI,AX 
0693    83 C7 0E                  ADD         DI,0x000e 
0696    8E DA                     MOV         DS,DX 
0698    8A 05                     MOV         AL,byte ptr [DI] 
069A    24 0F                     AND         AL,0x0f 
069C    30 E4                     XOR         AH,AH 
069E    D1 E0                     SHL         AX,0x01 
06A0    D1 E0                     SHL         AX,0x01 
06A2    50                        PUSH        AX 
06A3    52                        PUSH        DX 
06A4    57                        PUSH        DI 
06A5    8C D0                     MOV         AX,SS 
06A7    8E D8                     MOV         DS,AX 
06A9    9A 00 00 00 00            CALL        _ipchksum 
06AE    83 C4 06                  ADD         SP,0x0006 
06B1    85 C0                     TEST        AX,AX 
06B3    75 3A                     JNE         L$54 
06B5    8E DE                     MOV         DS,SI 
06B7    F7 45 06 3F FF            TEST        word ptr 0x6[DI],0xff3f 
06BC    75 49                     JNE         L$56 
06BE                          L$52:
06BE    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
06C1    8A 45 09                  MOV         AL,byte ptr 0x9[DI] 
06C4    3C 06                     CMP         AL,0x06 
06C6    74 6F                     JE          L$59 
06C8    3C 11                     CMP         AL,0x11 
06CA    74 69                     JE          L$58 
06CC    3C 01                     CMP         AL,0x01 
06CE    75 2B                     JNE         L$55 
06D0    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Ip::icmpRecvPackets,0x0001 
06D6    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Ip::icmpRecvPackets+0x2,0x0000 
06DC    89 FB                     MOV         BX,DI 
06DE    8C D9                     MOV         CX,DS 
06E0    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
06E3    89 F2                     MOV         DX,SI 
06E5    E8 00 00                  CALL        void near Icmp::process( char unsigned far *, IpHeader far * ) 
06E8                          L$53:
06E8    89 EC                     MOV         SP,BP 
06EA    5D                        POP         BP 
06EB    5F                        POP         DI 
06EC    5E                        POP         SI 
06ED    59                        POP         CX 
06EE    CB                        RETF        
06EF                          L$54:
06EF    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Ip::badChecksum,0x0001 
06F5    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Ip::badChecksum+0x2,0x0000 
06FB                          L$55:
06FB    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
06FE    89 F2                     MOV         DX,SI 
0700    9A 00 00 00 00            CALL        void far Buffer_free( char unsigned const far * ) 
0705    EB E1                     JMP         L$53 
0707                          L$56:
0707    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Ip::fragsReceived,0x0001 
070D    36 11 06 02 00            ADC         word ptr SS:long unsigned far Ip::fragsReceived+0x2,AX 
0712    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0715    89 F1                     MOV         CX,SI 
0717    89 F8                     MOV         AX,DI 
0719    89 F2                     MOV         DX,SI 
071B    E8 00 00                  CALL        char unsigned far * far processFragment( IpHeader far *, char unsigned far * ) 
071E    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0721    89 D6                     MOV         SI,DX 
0723    85 D2                     TEST        DX,DX 
0725    75 04                     JNE         L$57 
0727    85 C0                     TEST        AX,AX 
0729    74 BD                     JE          L$53 
072B                          L$57:
072B    89 56 FE                  MOV         word ptr -0x2[BP],DX 
072E    89 C7                     MOV         DI,AX 
0730    83 C7 0E                  ADD         DI,0x000e 
0733    EB 89                     JMP         L$52 
0735                          L$58:
0735    EB 15                     JMP         L$60 
0737                          L$59:
0737    89 FB                     MOV         BX,DI 
0739    8C D9                     MOV         CX,DS 
073B    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
073E    89 F2                     MOV         DX,SI 
0740    9A 00 00 00 00            CALL        void far Tcp::process( char unsigned far *, IpHeader far * ) 
0745    89 EC                     MOV         SP,BP 
0747    5D                        POP         BP 
0748    5F                        POP         DI 
0749    5E                        POP         SI 
074A    59                        POP         CX 
074B    CB                        RETF        
074C                          L$60:
074C    89 FB                     MOV         BX,DI 
074E    8C D9                     MOV         CX,DS 
0750    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0753    89 F2                     MOV         DX,SI 
0755    9A 00 00 00 00            CALL        void far Udp::process( char unsigned const far *, IpHeader far * ) 
075A    89 EC                     MOV         SP,BP 
075C    5D                        POP         BP 
075D    5F                        POP         DI 
075E    5E                        POP         SI 
075F    59                        POP         CX 
0760    CB                        RETF        
0761    FC                        CLD         

Routine Size: 224 bytes,    Routine Base: ip_TEXT + 0682

0762                          void far IpHeader::set( char unsigned, char unsigned const far *, short unsigned, char unsigned, short unsigned ):
0762    51                        PUSH        CX 
0763    56                        PUSH        SI 
0764    57                        PUSH        DI 
0765    55                        PUSH        BP 
0766    89 E5                     MOV         BP,SP 
0768    83 EC 02                  SUB         SP,0x0002 
076B    89 C6                     MOV         SI,AX 
076D    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0770    8A 56 12                  MOV         DL,byte ptr 0x12[BP] 
0773    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0776    C7 04 45 00               MOV         word ptr [SI],0x0045 
077A    84 D2                     TEST        DL,DL 
077C    75 03                     JNE         L$61 
077E    E9 B6 00                  JMP         L$62 
0781                          L$61:
0781    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0784    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0787    86 E0                     XCHG        AL,AH 
0789    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
078C    89 44 06                  MOV         word ptr 0x6[SI],AX 
078F    88 D0                     MOV         AL,DL 
0791    24 07                     AND         AL,0x07 
0793    30 E4                     XOR         AH,AH 
0795    B1 0D                     MOV         CL,0x0d 
0797    89 C2                     MOV         DX,AX 
0799    D3 E2                     SHL         DX,CL 
079B    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
079E    80 E4 1F                  AND         AH,0x1f 
07A1    09 C2                     OR          DX,AX 
07A3    89 54 06                  MOV         word ptr 0x6[SI],DX 
07A6    89 D0                     MOV         AX,DX 
07A8    86 E0                     XCHG        AL,AH 
07AA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
07AD    89 44 06                  MOV         word ptr 0x6[SI],AX 
07B0    86 E0                     XCHG        AL,AH 
07B2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
07B5    89 C2                     MOV         DX,AX 
07B7    30 C2                     XOR         DL,AL 
07B9    80 E6 E0                  AND         DH,0xe0 
07BC    B1 03                     MOV         CL,0x03 
07BE    8B 46 14                  MOV         AX,word ptr 0x14[BP] 
07C1    D3 E8                     SHR         AX,CL 
07C3    80 E4 1F                  AND         AH,0x1f 
07C6    09 C2                     OR          DX,AX 
07C8    89 54 06                  MOV         word ptr 0x6[SI],DX 
07CB    89 D0                     MOV         AX,DX 
07CD    86 E0                     XCHG        AL,AH 
07CF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
07D2    89 44 06                  MOV         word ptr 0x6[SI],AX 
07D5    C6 44 08 FF               MOV         byte ptr 0x8[SI],0xff 
07D9    88 5C 09                  MOV         byte ptr 0x9[SI],BL 
07DC    89 F3                     MOV         BX,SI 
07DE    83 C3 0C                  ADD         BX,0x000c 
07E1    36 A1 00 00               MOV         AX,word ptr SS:char unsigned far MyIpAddr[] 
07E5    36 8B 16 02 00            MOV         DX,word ptr SS:char unsigned far MyIpAddr[]+0x2 
07EA    89 07                     MOV         word ptr [BX],AX 
07EC    89 57 02                  MOV         word ptr 0x2[BX],DX 
07EF    89 F3                     MOV         BX,SI 
07F1    83 C3 10                  ADD         BX,0x0010 
07F4    C4 7E 0C                  LES         DI,dword ptr 0xc[BP] 
07F7    26 8B 05                  MOV         AX,word ptr ES:[DI] 
07FA    26 8B 55 02               MOV         DX,word ptr ES:0x2[DI] 
07FE    89 07                     MOV         word ptr [BX],AX 
0800    89 57 02                  MOV         word ptr 0x2[BX],DX 
0803    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0806    05 14 00                  ADD         AX,0x0014 
0809    86 E0                     XCHG        AL,AH 
080B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
080E    89 44 02                  MOV         word ptr 0x2[SI],AX 
0811    C7 44 0A 00 00            MOV         word ptr 0xa[SI],0x0000 
0816    B8 14 00                  MOV         AX,0x0014 
0819    50                        PUSH        AX 
081A    1E                        PUSH        DS 
081B    56                        PUSH        SI 
081C    8C D0                     MOV         AX,SS 
081E    8E D8                     MOV         DS,AX 
0820    9A 00 00 00 00            CALL        _ipchksum 
0825    83 C4 06                  ADD         SP,0x0006 
0828    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
082B    89 44 0A                  MOV         word ptr 0xa[SI],AX 
082E    89 EC                     MOV         SP,BP 
0830    5D                        POP         BP 
0831    5F                        POP         DI 
0832    5E                        POP         SI 
0833    59                        POP         CX 
0834    CA 0A 00                  RETF        0x000a 
0837                          L$62:
0837    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far IpHeader::IpIdent 
083B    89 C1                     MOV         CX,AX 
083D    41                        INC         CX 
083E    36 89 0E 00 00            MOV         word ptr SS:short unsigned far IpHeader::IpIdent,CX 
0843    86 E0                     XCHG        AL,AH 
0845    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0848    89 44 04                  MOV         word ptr 0x4[SI],AX 
084B    E9 33 FF                  JMP         L$61 

Routine Size: 236 bytes,    Routine Base: ip_TEXT + 0762

084E                          char signed far IpHeader::setDestEth( char unsigned far * ):
084E    56                        PUSH        SI 
084F    57                        PUSH        DI 
0850    55                        PUSH        BP 
0851    89 E5                     MOV         BP,SP 
0853    83 EC 06                  SUB         SP,0x0006 
0856    89 C6                     MOV         SI,AX 
0858    8E D9                     MOV         DS,CX 
085A    8E C2                     MOV         ES,DX 
085C    89 C7                     MOV         DI,AX 
085E    83 C7 10                  ADD         DI,0x0010 
0861    26 8B 15                  MOV         DX,word ptr ES:[DI] 
0864    26 8B 45 02               MOV         AX,word ptr ES:0x2[DI] 
0868    36 3B 06 02 00            CMP         AX,word ptr SS:char unsigned const far IpBroadcastNonRoutable[]+0x2 
086D    75 0A                     JNE         L$63 
086F    36 3B 16 00 00            CMP         DX,word ptr SS:char unsigned const far IpBroadcastNonRoutable[] 
0874    75 03                     JNE         L$63 
0876    E9 74 00                  JMP         L$67 
0879                          L$63:
0879    26 8B 4C 10               MOV         CX,word ptr ES:0x10[SI] 
087D    26 8B 44 12               MOV         AX,word ptr ES:0x12[SI] 
0881    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0884    36 8B 16 00 00            MOV         DX,word ptr SS:long unsigned far MyIpAddr_u 
0889    36 A1 02 00               MOV         AX,word ptr SS:long unsigned far MyIpAddr_u+0x2 
088D    36 23 16 00 00            AND         DX,word ptr SS:long unsigned far Netmask_u 
0892    36 23 06 02 00            AND         AX,word ptr SS:long unsigned far Netmask_u+0x2 
0897    36 8B 3E 00 00            MOV         DI,word ptr SS:long unsigned far Netmask_u 
089C    21 CF                     AND         DI,CX 
089E    89 7E FA                  MOV         word ptr -0x6[BP],DI 
08A1    8B 7E FE                  MOV         DI,word ptr -0x2[BP] 
08A4    36 23 3E 02 00            AND         DI,word ptr SS:long unsigned far Netmask_u+0x2 
08A9    39 F8                     CMP         AX,DI 
08AB    75 58                     JNE         L$68 
08AD    3B 56 FA                  CMP         DX,word ptr -0x6[BP] 
08B0    75 53                     JNE         L$68 
08B2    36 8B 16 00 00            MOV         DX,word ptr SS:long unsigned far Netmask_u 
08B7    F7 D2                     NOT         DX 
08B9    36 A1 02 00               MOV         AX,word ptr SS:long unsigned far Netmask_u+0x2 
08BD    F7 D0                     NOT         AX 
08BF    21 D1                     AND         CX,DX 
08C1    89 4E FA                  MOV         word ptr -0x6[BP],CX 
08C4    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
08C7    21 C1                     AND         CX,AX 
08C9    39 C1                     CMP         CX,AX 
08CB    75 05                     JNE         L$64 
08CD    3B 56 FA                  CMP         DX,word ptr -0x6[BP] 
08D0    74 1B                     JE          L$67 
08D2                          L$64:
08D2    89 F0                     MOV         AX,SI 
08D4    05 10 00                  ADD         AX,0x0010 
08D7    8C D9                     MOV         CX,DS 
08D9    8C C2                     MOV         DX,ES 
08DB                          L$65:
08DB    9A 00 00 00 00            CALL        char signed far Arp::resolve( char unsigned far *, char unsigned far * ) 
08E0    98                        CBW         
08E1    89 46 FC                  MOV         word ptr -0x4[BP],AX 
08E4    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
08E7                          L$66:
08E7    89 EC                     MOV         SP,BP 
08E9    5D                        POP         BP 
08EA    5F                        POP         DI 
08EB    5E                        POP         SI 
08EC    CB                        RETF        
08ED                          L$67:
08ED    36 A1 00 00               MOV         AX,word ptr SS:char unsigned const far Eth::Eth_Broadcast[] 
08F1    89 07                     MOV         word ptr [BX],AX 
08F3    36 A1 02 00               MOV         AX,word ptr SS:char unsigned const far Eth::Eth_Broadcast[]+0x2 
08F7    89 47 02                  MOV         word ptr 0x2[BX],AX 
08FA    36 A1 04 00               MOV         AX,word ptr SS:char unsigned const far Eth::Eth_Broadcast[]+0x4 
08FE    89 47 04                  MOV         word ptr 0x4[BX],AX 
0901    30 C0                     XOR         AL,AL 
0903    EB E2                     JMP         L$66 
0905                          L$68:
0905    8C D9                     MOV         CX,DS 
0907    B8 00 00                  MOV         AX,offset char unsigned far Gateway[] 
090A    8C D2                     MOV         DX,SS 
090C    EB CD                     JMP         L$65 

Routine Size: 192 bytes,    Routine Base: ip_TEXT + 084E

090E                          void far Icmp::init():
090E    36 A1 00 00               MOV         AX,word ptr SS:char unsigned far MyEthAddr[] 
0912    36 A3 06 00               MOV         word ptr SS:__oot5mIcmpEchoPacket_t far Icmp::icmpEchoPacket+0x6,AX 
0916    36 A1 02 00               MOV         AX,word ptr SS:char unsigned far MyEthAddr[]+0x2 
091A    36 A3 08 00               MOV         word ptr SS:__oot5mIcmpEchoPacket_t far Icmp::icmpEchoPacket+0x8,AX 
091E    36 A1 04 00               MOV         AX,word ptr SS:char unsigned far MyEthAddr[]+0x4 
0922    36 A3 0A 00               MOV         word ptr SS:__oot5mIcmpEchoPacket_t far Icmp::icmpEchoPacket+0xa,AX 
0926    B8 00 08                  MOV         AX,0x0800 
0929    86 E0                     XCHG        AL,AH 
092B    36 A3 0C 00               MOV         word ptr SS:__oot5mIcmpEchoPacket_t far Icmp::icmpEchoPacket+0xc,AX 
092F    31 C0                     XOR         AX,AX 
0931    36 A3 00 00               MOV         word ptr SS:void (far * far Icmp::icmpCallback)( char unsigned const far *, IcmpHeader const far * ),AX 
0935    36 A3 02 00               MOV         word ptr SS:void (far * far Icmp::icmpCallback)( char unsigned const far *, IcmpHeader const far * )+0x2,AX 
0939    CB                        RETF        

Routine Size: 44 bytes,    Routine Base: ip_TEXT + 090E

093A                          void near Icmp::process( char unsigned far *, IpHeader far * ):
093A    56                        PUSH        SI 
093B    57                        PUSH        DI 
093C    55                        PUSH        BP 
093D    89 E5                     MOV         BP,SP 
093F    83 EC 0C                  SUB         SP,0x000c 
0942    89 C7                     MOV         DI,AX 
0944    89 D6                     MOV         SI,DX 
0946    89 5E F4                  MOV         word ptr -0xc[BP],BX 
0949    89 4E FE                  MOV         word ptr -0x2[BP],CX 
094C    8E D9                     MOV         DS,CX 
094E    8A 07                     MOV         AL,byte ptr [BX] 
0950    24 0F                     AND         AL,0x0f 
0952    30 E4                     XOR         AH,AH 
0954    D1 E0                     SHL         AX,0x01 
0956    D1 E0                     SHL         AX,0x01 
0958    01 C3                     ADD         BX,AX 
095A    89 5E FA                  MOV         word ptr -0x6[BP],BX 
095D    89 5E F6                  MOV         word ptr -0xa[BP],BX 
0960    89 4E F8                  MOV         word ptr -0x8[BP],CX 
0963    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
0966    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0969    86 E0                     XCHG        AL,AH 
096B    89 C2                     MOV         DX,AX 
096D    8E D9                     MOV         DS,CX 
096F    8A 07                     MOV         AL,byte ptr [BX] 
0971    24 0F                     AND         AL,0x0f 
0973    30 E4                     XOR         AH,AH 
0975    D1 E0                     SHL         AX,0x01 
0977    D1 E0                     SHL         AX,0x01 
0979    29 C2                     SUB         DX,AX 
097B    89 56 FC                  MOV         word ptr -0x4[BP],DX 
097E    52                        PUSH        DX 
097F    51                        PUSH        CX 
0980    FF 76 FA                  PUSH        word ptr -0x6[BP] 
0983    8C D0                     MOV         AX,SS 
0985    8E D8                     MOV         DS,AX 
0987    9A 00 00 00 00            CALL        _ipchksum 
098C    83 C4 06                  ADD         SP,0x0006 
098F    85 C0                     TEST        AX,AX 
0991    74 03                     JE          L$70 
0993                          L$69:
0993    E9 A6 00                  JMP         L$74 
0996                          L$70:
0996    36 8B 16 00 00            MOV         DX,word ptr SS:void (far * far Icmp::icmpCallback)( char unsigned const far *, IcmpHeader const far * ) 
099B    36 A1 02 00               MOV         AX,word ptr SS:void (far * far Icmp::icmpCallback)( char unsigned const far *, IcmpHeader const far * )+0x2 
099F    85 C0                     TEST        AX,AX 
09A1    74 03                     JE          L$72 
09A3                          L$71:
09A3    E9 A5 00                  JMP         L$75 
09A6                          L$72:
09A6    85 D2                     TEST        DX,DX 
09A8    75 F9                     JNE         L$71 
09AA                          L$73:
09AA    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
09AD    80 3F 08                  CMP         byte ptr [BX],0x08 
09B0    75 E1                     JNE         L$69 
09B2    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
09B5    2D 08 00                  SUB         AX,0x0008 
09B8    3D 00 01                  CMP         AX,0x0100 
09BB    77 D6                     JA          L$69 
09BD    31 C0                     XOR         AX,AX 
09BF    50                        PUSH        AX 
09C0    50                        PUSH        AX 
09C1    FF 76 FC                  PUSH        word ptr -0x4[BP] 
09C4    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
09C7    05 0C 00                  ADD         AX,0x000c 
09CA    FF 76 FE                  PUSH        word ptr -0x2[BP] 
09CD    50                        PUSH        AX 
09CE    BB 01 00                  MOV         BX,0x0001 
09D1    B8 0E 00                  MOV         AX,offset __oot5mIcmpEchoPacket_t far Icmp::icmpEchoPacket+0xe 
09D4    8C D2                     MOV         DX,SS 
09D6    0E                        PUSH        CS 
09D7    E8 00 00                  CALL        void far IpHeader::set( char unsigned, char unsigned const far *, short unsigned, char unsigned, short unsigned ) 
09DA    8E DE                     MOV         DS,SI 
09DC    89 FB                     MOV         BX,DI 
09DE    83 C3 06                  ADD         BX,0x0006 
09E1    8B 07                     MOV         AX,word ptr [BX] 
09E3    36 A3 00 00               MOV         word ptr SS:__oot5mIcmpEchoPacket_t far Icmp::icmpEchoPacket,AX 
09E7    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
09EA    36 A3 02 00               MOV         word ptr SS:__oot5mIcmpEchoPacket_t far Icmp::icmpEchoPacket+0x2,AX 
09EE    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
09F1    36 A3 04 00               MOV         word ptr SS:__oot5mIcmpEchoPacket_t far Icmp::icmpEchoPacket+0x4,AX 
09F5    FF 76 FC                  PUSH        word ptr -0x4[BP] 
09F8    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
09FB    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
09FE    B8 22 00                  MOV         AX,offset __oot5mIcmpEchoPacket_t far Icmp::icmpEchoPacket+0x22 
0A01    8C D2                     MOV         DX,SS 
0A03    9A 00 00 00 00            CALL        memcpy_ 
0A08    30 C0                     XOR         AL,AL 
0A0A    36 A2 22 00               MOV         byte ptr SS:__oot5mIcmpEchoPacket_t far Icmp::icmpEchoPacket+0x22,AL 
0A0E    30 E4                     XOR         AH,AH 
0A10    36 A3 24 00               MOV         word ptr SS:__oot5mIcmpEchoPacket_t far Icmp::icmpEchoPacket+0x24,AX 
0A14    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0A17    16                        PUSH        SS 
0A18    B8 22 00                  MOV         AX,offset __oot5mIcmpEchoPacket_t far Icmp::icmpEchoPacket+0x22 
0A1B    50                        PUSH        AX 
0A1C    8C D0                     MOV         AX,SS 
0A1E    8E D8                     MOV         DS,AX 
0A20    9A 00 00 00 00            CALL        _ipchksum 
0A25    83 C4 06                  ADD         SP,0x0006 
0A28    36 A3 24 00               MOV         word ptr SS:__oot5mIcmpEchoPacket_t far Icmp::icmpEchoPacket+0x24,AX 
0A2C    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0A2F    83 C3 22                  ADD         BX,0x0022 
0A32    B8 00 00                  MOV         AX,offset __oot5mIcmpEchoPacket_t far Icmp::icmpEchoPacket 
0A35    8C D2                     MOV         DX,SS 
0A37    9A 00 00 00 00            CALL        void far Packet_send_pkt( void far *, short unsigned ) 
0A3C                          L$74:
0A3C    89 F8                     MOV         AX,DI 
0A3E    89 F2                     MOV         DX,SI 
0A40    9A 00 00 00 00            CALL        void far Buffer_free( char unsigned const far * ) 
0A45    89 EC                     MOV         SP,BP 
0A47    5D                        POP         BP 
0A48    5F                        POP         DI 
0A49    5E                        POP         SI 
0A4A    C3                        RET         
0A4B                          L$75:
0A4B    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0A4E    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
0A51    89 F8                     MOV         AX,DI 
0A53    89 F2                     MOV         DX,SI 
0A55    36 FF 1E 00 00            CALL        dword ptr SS:void (far * far Icmp::icmpCallback)( char unsigned const far *, IcmpHeader const far * ) 
0A5A    E9 4D FF                  JMP         L$73 

Routine Size: 291 bytes,    Routine Base: ip_TEXT + 093A

No disassembly errors

List of external references

SYMBOL
-------
__3ain8gBigPacket_t far * far BigPacketFreeList[]
			0179 017E 01F5 01FA 039B 03A3 
__49in4qIpFragControl_t far * far findFragControl( char unsigned far *, short unsigned )
			0417 
__49in4qIpFragControl_t far * far findOpenFragControl()
			046C 
__49in4qIpFragControl_t far fragControl[]
			0062 0069 0093 00A9 00CD 00E2 016D 01BD 01DE 0220 0231 0236 0242 
__oot5mIcmpEchoPacket_t far Icmp::icmpEchoPacket
			0914 091C 0924 092D 09D2 09E5 09EC 09F3 09FF 0A0C 0A12 0A19 0A2A 0A33 
_ipchksum		06AA 0821 0988 0A21 
char signed far Arp::resolve( char unsigned far *, char unsigned far * )
			08DC 
char unsigned const far Eth::Eth_Broadcast[]
			08EF 08F5 08FC 
char unsigned const far IpBroadcastNonRoutable[]
			086B 0872 
char unsigned far * far Ip::ipReassemblyMemoryEnd
			014D 0156 
char unsigned far * far Ip::ipReassemblyMemoryStart
			0145 0149 01CA 01CF 
char unsigned far * far makeBigPacket( __49in4qIpFragControl_t far * )
			067A 
char unsigned far * far processFragment( IpHeader far *, char unsigned far * )
			071C 
char unsigned far Gateway[]
			0908 
char unsigned far Ip::fragsInReassembly
			0107 048E 
char unsigned far MyEthAddr[]
			0910 0918 0920 
char unsigned far MyIpAddr[]
			07E3 07E8 
fprintf_		0034 
free_			01D2 
long unsigned far Ip::badChecksum
			000E 0013 06F2 06F8 
long unsigned far Ip::fragsReceived
			0018 001D 070A 0710 
long unsigned far Ip::goodReassemblies
			0379 037F 
long unsigned far Ip::icmpRecvPackets
			0022 0027 06D3 06D9 
long unsigned far Ip::notEnoughSlots
			0662 0668 
long unsigned far Ip::payloadTooBig
			050C 0512 052D 0533 
long unsigned far Ip::timeoutReassemblies
			024C 0252 
long unsigned far Ip::tooManyInFlight
			04EB 04F1 
long unsigned far Ip::unhandledProtocol
			0004 0009 
long unsigned far MyIpAddr_u
			0887 088B 
long unsigned far Netmask_u
			0890 0895 089A 08A7 08B5 08BB 
long unsigned volatile far Timer_CurrentTicks
			0227 022C 04B7 04BC 
malloc_			012E 
memcpy_			02A8 02CD 0341 0A04 
short unsigned far BigPacketFreeIndex
			018D 01EC 01FF 0273 038D 0392 
short unsigned far IpHeader::IpIdent
			0839 0841 
void (far * far Icmp::icmpCallback)( char unsigned const far *, IcmpHeader const far * )
			0933 0937 0999 099D 0A58 
void far Buffer_free( char unsigned const far * )
			011F 04FB 051C 053D 05D8 0701 0A41 
void far IpHeader::set( char unsigned, char unsigned const far *, short unsigned, char unsigned, short unsigned )
			09D8 
void far killFragmentControl( __49in4qIpFragControl_t far * )
			01E3 0247 036F 03AE 0547 05E2 065D 
void far Packet_send_pkt( void far *, short unsigned )
			0A38 
void far Tcp::process( char unsigned far *, IpHeader far * )
			0741 
void far Udp::process( char unsigned const far *, IpHeader far * )
			0756 
void near Icmp::process( char unsigned far *, IpHeader far * )
			06E6 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 PARA USE16 00000004 bytes
0000                          char unsigned const far IpBroadcastNonRoutable[]:
0000    FF FF FF FF                                     ....

Segment: _DATA PARA USE16 0000004A bytes
0000                          char far MyHostname[]:
0000    44 4F 53 52 55 4C 45 53 00 00 00 00 00 00 00 00 DOSRULES........
0010    00 00 00 00                                     ....
0014                          char unsigned far MyIpAddr[]:
0014    FF FF FF FF                                     ....
0018                          char unsigned far Netmask[]:
0018    FF FF FF FF                                     ....
001C                          long unsigned far MyIpAddr_u:
001C    FF FF FF FF                                     ....
0020                          long unsigned far Netmask_u:
0020    FF FF FF FF 00 00 00 00                         ........
0028                          char far Err_PacketTooBig[]:
0028    49 70 3A 20 50 61 63 6B 65 74 20 74 6F 6F 20 62 Ip: Packet too b
0038    69 67 20 74 6F 20 72 65 61 73 73 65 6D 62 6C 65 ig to reassemble
0048    0A 00                                           ..

Segment: _BSS PARA USE16 000002F4 bytes
0000                          char unsigned far Gateway[]:
0004                          char unsigned const far IpInvalid[]:
0008                          long unsigned far Ip::icmpRecvPackets:
000C                          long unsigned far Ip::ptrWrapCorrected:
0010                          long unsigned far Ip::badChecksum:
0014                          long unsigned far Ip::unhandledProtocol:
0018                          long unsigned far Ip::fragsReceived:
001C                          long unsigned far Ip::goodReassemblies:
0020                          long unsigned far Ip::timeoutReassemblies:
0024                          long unsigned far Ip::notEnoughSlots:
0028                          long unsigned far Ip::tooManyInFlight:
002C                          long unsigned far Ip::payloadTooBig:
0030                          short unsigned far IpHeader::IpIdent:
0032                          char unsigned far * far Ip::ipReassemblyMemoryStart:
0036                          char unsigned far * far Ip::ipReassemblyMemoryEnd:
003A                          char unsigned far Ip::fragsInReassembly:
003C                          __3ain8gBigPacket_t far * far BigPacketFreeList[]:
004C                          short unsigned far BigPacketFreeIndex:
004E                          __49in4qIpFragControl_t far fragControl[]:
01C6                          void (far * far Icmp::icmpCallback)( char unsigned const far *, IcmpHeader const far * ):
01CA                          __oot5mIcmpEchoPacket_t far Icmp::icmpEchoPacket:

BSS Size: 756 bytes

Segment: ip_DATA1 BYTE USE16 00000044 bytes
0000                          L$76:
0000    49 70 3A 20 20 49 63 6D 70 20 52 63 76 64 20 25 Ip:  Icmp Rcvd %
0010    6C 75 20 46 72 61 67 73 20 52 63 76 64 20 25 6C lu Frags Rcvd %l
0020    75 20 43 68 65 63 6B 73 75 6D 20 65 72 72 73 20 u Checksum errs 
0030    25 6C 75 20 4E 6F 20 48 61 6E 64 6C 65 72 20 25 %lu No Handler %
0040    6C 75 0A 00                                     lu..

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
__oot5mIcmpEchoPacket_t far Icmp::icmpEchoPacket
			_BSS			000001CA
char far MyHostname[]	_DATA			00000000
char signed far IpHeader::setDestEth( char unsigned far * )
			ip_TEXT			0000084E
char unsigned const far IpBroadcastNonRoutable[]
			CONST2			00000000
char unsigned const far IpInvalid[]
			_BSS			00000004
char unsigned far * far Ip::ipReassemblyMemoryEnd
			_BSS			00000036
char unsigned far * far Ip::ipReassemblyMemoryStart
			_BSS			00000032
char unsigned far Gateway[]
			_BSS			00000000
char unsigned far Ip::fragsInReassembly
			_BSS			0000003A
char unsigned far MyIpAddr[]
			_DATA			00000014
char unsigned far Netmask[]
			_DATA			00000018
int far Ip::initForReassembly()
			ip_TEXT			00000126
long unsigned far Ip::badChecksum
			_BSS			00000010
long unsigned far Ip::fragsReceived
			_BSS			00000018
long unsigned far Ip::goodReassemblies
			_BSS			0000001C
long unsigned far Ip::icmpRecvPackets
			_BSS			00000008
long unsigned far Ip::notEnoughSlots
			_BSS			00000024
long unsigned far Ip::payloadTooBig
			_BSS			0000002C
long unsigned far Ip::ptrWrapCorrected
			_BSS			0000000C
long unsigned far Ip::timeoutReassemblies
			_BSS			00000020
long unsigned far Ip::tooManyInFlight
			_BSS			00000028
long unsigned far Ip::unhandledProtocol
			_BSS			00000014
long unsigned far MyIpAddr_u
			_DATA			0000001C
long unsigned far Netmask_u
			_DATA			00000020
short unsigned far IpHeader::IpIdent
			_BSS			00000030
void (far * far Icmp::icmpCallback)( char unsigned const far *, IcmpHeader const far * )
			_BSS			000001C6
void far Icmp::init()	ip_TEXT			0000090E
void far Ip::dumpStats( __iobuf far * )
			ip_TEXT			00000000
void far Ip::process( char unsigned far *, short unsigned )
			ip_TEXT			00000682
void far Ip::purgeOverdue()
			ip_TEXT			00000204
void far Ip::reassemblyStop()
			ip_TEXT			000001A4
void far Ip::returnBigPacket( char unsigned far * )
			ip_TEXT			000001E8
void far IpHeader::set( char unsigned, char unsigned const far *, short unsigned, char unsigned, short unsigned )
			ip_TEXT			00000762
void near Icmp::process( char unsigned far *, IpHeader far * )
			ip_TEXT			0000093A
