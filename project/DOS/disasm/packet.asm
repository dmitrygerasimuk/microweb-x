Module: F:\DOS\MICROWEB\dev\lib\mTCP\TCPLIB\packet.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: packet_TEXT PARA USE16 000004F9 bytes
0000                          char signed far Buffer_init():
0000    53                        PUSH        BX 
0001    51                        PUSH        CX 
0002    52                        PUSH        DX 
0003    56                        PUSH        SI 
0004    57                        PUSH        DI 
0005    55                        PUSH        BP 
0006    89 E5                     MOV         BP,SP 
0008    83 EC 02                  SUB         SP,0x0002 
000B    B8 48 76                  MOV         AX,0x7648 
000E    9A 00 00 00 00            CALL        malloc_ 
0013    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0016    89 D7                     MOV         DI,DX 
0018    85 D2                     TEST        DX,DX 
001A    75 04                     JNE         L$1 
001C    85 C0                     TEST        AX,AX 
001E    74 67                     JE          L$3 
0020                          L$1:
0020    30 DB                     XOR         BL,BL 
0022                          L$2:
0022    88 DA                     MOV         DL,BL 
0024    30 F6                     XOR         DH,DH 
0026    89 D0                     MOV         AX,DX 
0028    D1 E0                     SHL         AX,0x01 
002A    D1 E0                     SHL         AX,0x01 
002C    29 D0                     SUB         AX,DX 
002E    B1 04                     MOV         CL,0x04 
0030    D3 E0                     SHL         AX,CL 
0032    29 D0                     SUB         AX,DX 
0034    D1 E0                     SHL         AX,0x01 
0036    D1 E0                     SHL         AX,0x01 
0038    01 D0                     ADD         AX,DX 
003A    D1 E0                     SHL         AX,0x01 
003C    D1 E0                     SHL         AX,0x01 
003E    01 D0                     ADD         AX,DX 
0040    D1 E0                     SHL         AX,0x01 
0042    03 46 FE                  ADD         AX,word ptr -0x2[BP] 
0045    89 C6                     MOV         SI,AX 
0047    D3 EE                     SHR         SI,CL 
0049    89 F9                     MOV         CX,DI 
004B    01 F1                     ADD         CX,SI 
004D    25 0F 00                  AND         AX,0x000f 
0050    89 D6                     MOV         SI,DX 
0052    D1 E6                     SHL         SI,0x01 
0054    D1 E6                     SHL         SI,0x01 
0056    36 89 84 00 00            MOV         word ptr SS:char unsigned far * far Buffer_fs[][SI],AX 
005B    36 89 8C 02 00            MOV         word ptr SS:char unsigned far * far Buffer_fs[]+0x2[SI],CX 
0060    FE C3                     INC         BL 
0062    80 FB 14                  CMP         BL,0x14 
0065    72 BB                     JB          L$2 
0067    36 88 36 00 00            MOV         byte ptr SS:char unsigned far Buffer_fs_index,DH 
006C    36 C6 06 00 00 14         MOV         byte ptr SS:char unsigned far Buffer_lowFreeCount,0x14 
0072    30 C0                     XOR         AL,AL 
0074    36 88 36 00 00            MOV         byte ptr SS:char unsigned far Buffer_first,DH 
0079    36 88 36 00 00            MOV         byte ptr SS:char unsigned far Buffer_next,DH 
007E    89 EC                     MOV         SP,BP 
0080    5D                        POP         BP 
0081    5F                        POP         DI 
0082    5E                        POP         SI 
0083    5A                        POP         DX 
0084    59                        POP         CX 
0085    5B                        POP         BX 
0086    CB                        RETF        
0087                          L$3:
0087    B0 FF                     MOV         AL,0xff 
0089    89 EC                     MOV         SP,BP 
008B    5D                        POP         BP 
008C    5F                        POP         DI 
008D    5E                        POP         SI 
008E    5A                        POP         DX 
008F    59                        POP         CX 
0090    5B                        POP         BX 
0091    CB                        RETF        

Routine Size: 146 bytes,    Routine Base: packet_TEXT + 0000

0092                          void far Buffer_startReceiving():
0092    36 C6 06 00 00 14         MOV         byte ptr SS:char unsigned far Buffer_fs_index,0x14 
0098    CB                        RETF        
0099    FC                        CLD         

Routine Size: 8 bytes,    Routine Base: packet_TEXT + 0092

009A                          void far Buffer_free( char unsigned const far * ):
009A    53                        PUSH        BX 
009B    51                        PUSH        CX 
009C    56                        PUSH        SI 
009D    57                        PUSH        DI 
009E    55                        PUSH        BP 
009F    89 E5                     MOV         BP,SP 
00A1    50                        PUSH        AX 
00A2    52                        PUSH        DX 
00A3    36 A1 00 00               MOV         AX,word ptr SS:char unsigned far * far Ip::ipReassemblyMemoryStart 
00A7    36 8B 16 02 00            MOV         DX,word ptr SS:char unsigned far * far Ip::ipReassemblyMemoryStart+0x2 
00AC    3B 56 FC                  CMP         DX,word ptr -0x4[BP] 
00AF    75 1E                     JNE         L$4 
00B1    3B 46 FE                  CMP         AX,word ptr -0x2[BP] 
00B4    77 19                     JA          L$4 
00B6    36 A1 00 00               MOV         AX,word ptr SS:char unsigned far * far Ip::ipReassemblyMemoryEnd 
00BA    3B 46 FE                  CMP         AX,word ptr -0x2[BP] 
00BD    76 10                     JBE         L$4 
00BF    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
00C2    9A 00 00 00 00            CALL        void far Ip::returnBigPacket( char unsigned far * ) 
00C7    89 EC                     MOV         SP,BP 
00C9    5D                        POP         BP 
00CA    5F                        POP         DI 
00CB    5E                        POP         SI 
00CC    59                        POP         CX 
00CD    5B                        POP         BX 
00CE    CB                        RETF        
00CF                          L$4:
00CF    FA                        CLI         
00D0    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far Buffer_fs_index 
00D4    30 E4                     XOR         AH,AH 
00D6    89 C3                     MOV         BX,AX 
00D8    D1 E3                     SHL         BX,0x01 
00DA    D1 E3                     SHL         BX,0x01 
00DC    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
00DF    36 89 97 00 00            MOV         word ptr SS:char unsigned far * far Buffer_fs[][BX],DX 
00E4    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
00E7    36 89 97 02 00            MOV         word ptr SS:char unsigned far * far Buffer_fs[]+0x2[BX],DX 
00EC    FE C0                     INC         AL 
00EE    36 A2 00 00               MOV         byte ptr SS:char unsigned far Buffer_fs_index,AL 
00F2    FB                        STI         
00F3    89 EC                     MOV         SP,BP 
00F5    5D                        POP         BP 
00F6    5F                        POP         DI 
00F7    5E                        POP         SI 
00F8    59                        POP         CX 
00F9    5B                        POP         BX 
00FA    CB                        RETF        
00FB    FC                        CLD         

Routine Size: 98 bytes,    Routine Base: packet_TEXT + 009A

00FC                          void far Buffer_stopReceiving():
00FC    36 C6 06 00 00 00         MOV         byte ptr SS:char unsigned far Buffer_fs_index,0x00 
0102    CB                        RETF        
0103    FC                        CLD         

Routine Size: 8 bytes,    Routine Base: packet_TEXT + 00FC

0104                          void far Buffer_stop():
0104    52                        PUSH        DX 
0105    36 A1 00 00               MOV         AX,word ptr SS:void far * far BufferMemPtr 
0109    36 8B 16 02 00            MOV         DX,word ptr SS:void far * far BufferMemPtr+0x2 
010E    85 D2                     TEST        DX,DX 
0110    75 06                     JNE         L$5 
0112    85 C0                     TEST        AX,AX 
0114    75 02                     JNE         L$5 
0116    5A                        POP         DX 
0117    CB                        RETF        
0118                          L$5:
0118    9A 00 00 00 00            CALL        free_ 
011D    5A                        POP         DX 
011E    CB                        RETF        
011F    FC                        CLD         

Routine Size: 28 bytes,    Routine Base: packet_TEXT + 0104

0120                          char signed far Packet_registerEtherType( short unsigned, void (far *)()):
0120    52                        PUSH        DX 
0121    56                        PUSH        SI 
0122    89 DA                     MOV         DX,BX 
0124    36 80 3E 00 00 02         CMP         byte ptr SS:char unsigned far Packet_EtherTypeHandlers,0x02 
012A    75 07                     JNE         L$6 
012C    B4 FF                     MOV         AH,0xff 
012E    88 E0                     MOV         AL,AH 
0130    5E                        POP         SI 
0131    5A                        POP         DX 
0132    CB                        RETF        
0133                          L$6:
0133    86 E0                     XCHG        AL,AH 
0135    89 C3                     MOV         BX,AX 
0137    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far Packet_EtherTypeHandlers 
013B    30 E4                     XOR         AH,AH 
013D    89 C6                     MOV         SI,AX 
013F    D1 E6                     SHL         SI,0x01 
0141    36 89 9C 00 00            MOV         word ptr SS:short unsigned far Packet_EtherTypeVal[][SI],BX 
0146    89 C3                     MOV         BX,AX 
0148    D1 E3                     SHL         BX,0x01 
014A    D1 E3                     SHL         BX,0x01 
014C    36 89 97 00 00            MOV         word ptr SS:void (far * far Packet_EtherTypeHandler[])( char unsigned far *, short unsigned )[BX],DX 
0151    36 89 8F 02 00            MOV         word ptr SS:void (far * far Packet_EtherTypeHandler[])( char unsigned far *, short unsigned )+0x2[BX],CX 
0156    FE C0                     INC         AL 
0158    36 A2 00 00               MOV         byte ptr SS:char unsigned far Packet_EtherTypeHandlers,AL 
015C    88 E0                     MOV         AL,AH 
015E    5E                        POP         SI 
015F    5A                        POP         DX 
0160    CB                        RETF        
0161    FC                        CLD         

Routine Size: 66 bytes,    Routine Base: packet_TEXT + 0120

0162                          void far Packet_registerDefault( void (far *)()):
0162    36 A3 00 00               MOV         word ptr SS:void (far * far Packet_typeUnhandled)( char unsigned far *, short unsigned ),AX 
0166    36 89 16 02 00            MOV         word ptr SS:void (far * far Packet_typeUnhandled)( char unsigned far *, short unsigned )+0x2,DX 
016B    CB                        RETF        
016C                          void far receiver( INTPACK ):
016C    50                        PUSH        AX 
016D    51                        PUSH        CX 
016E    52                        PUSH        DX 
016F    53                        PUSH        BX 
0170    54                        PUSH        SP 
0171    55                        PUSH        BP 
0172    56                        PUSH        SI 
0173    57                        PUSH        DI 
0174    1E                        PUSH        DS 
0175    06                        PUSH        ES 
0176    50                        PUSH        AX 
0177    50                        PUSH        AX 
0178    89 E5                     MOV         BP,SP 
017A    FC                        CLD         
017B    83 7E 16 00               CMP         word ptr 0x16[BP],0x0000 
017F    75 6A                     JNE         L$10 
0181    81 7E 14 EA 05            CMP         word ptr 0x14[BP],0x05ea 
0186    77 0C                     JA          L$7 
0188    B8 00 00                  MOV         AX,DGROUP:CONST 
018B    8E D8                     MOV         DS,AX 
018D    80 3E 00 00 00            CMP         byte ptr char unsigned far Buffer_fs_index,0x00 
0192    75 31                     JNE         L$9 
0194                          L$7:
0194    31 C0                     XOR         AX,AX 
0196    89 46 08                  MOV         word ptr 0x8[BP],AX 
0199    89 46 04                  MOV         word ptr 0x4[BP],AX 
019C    B8 00 00                  MOV         AX,DGROUP:CONST 
019F    8E D8                     MOV         DS,AX 
01A1    83 06 00 00 01            ADD         word ptr long unsigned far Packets_dropped,0x0001 
01A6    83 16 02 00 00            ADC         word ptr long unsigned far Packets_dropped+0x2,0x0000 
01AB                          L$8:
01AB    58                        POP         AX 
01AC    58                        POP         AX 
01AD    07                        POP         ES 
01AE    1F                        POP         DS 
01AF    5F                        POP         DI 
01B0    5E                        POP         SI 
01B1    5D                        POP         BP 
01B2    5B                        POP         BX 
01B3    5B                        POP         BX 
01B4    5A                        POP         DX 
01B5    59                        POP         CX 
01B6    58                        POP         AX 
01B7    CB                        RETF        
01B8    58                        POP         AX 
01B9    58                        POP         AX 
01BA    07                        POP         ES 
01BB    1F                        POP         DS 
01BC    5F                        POP         DI 
01BD    5E                        POP         SI 
01BE    5D                        POP         BP 
01BF    5B                        POP         BX 
01C0    5B                        POP         BX 
01C1    5A                        POP         DX 
01C2    59                        POP         CX 
01C3    58                        POP         AX 
01C4    CF                        IRET        
01C5                          L$9:
01C5    FE 0E 00 00               DEC         byte ptr char unsigned far Buffer_fs_index 
01C9    A0 00 00                  MOV         AL,byte ptr char unsigned far Buffer_fs_index 
01CC    30 E4                     XOR         AH,AH 
01CE    89 C3                     MOV         BX,AX 
01D0    D1 E3                     SHL         BX,0x01 
01D2    D1 E3                     SHL         BX,0x01 
01D4    8B 87 00 00               MOV         AX,word ptr char unsigned far * far Buffer_fs[][BX] 
01D8    8B 97 02 00               MOV         DX,word ptr char unsigned far * far Buffer_fs[]+0x2[BX] 
01DC    A3 00 00                  MOV         word ptr char unsigned far * far Buffer_packetBeingCopied,AX 
01DF    89 16 02 00               MOV         word ptr char unsigned far * far Buffer_packetBeingCopied+0x2,DX 
01E3    89 56 04                  MOV         word ptr 0x4[BP],DX 
01E6    89 46 08                  MOV         word ptr 0x8[BP],AX 
01E9    EB C0                     JMP         L$8 
01EB                          L$10:
01EB    B8 00 00                  MOV         AX,DGROUP:CONST 
01EE    8E D8                     MOV         DS,AX 
01F0    A0 00 00                  MOV         AL,byte ptr char unsigned far Buffer_next 
01F3    30 E4                     XOR         AH,AH 
01F5    89 C3                     MOV         BX,AX 
01F7    D1 E3                     SHL         BX,0x01 
01F9    D1 E3                     SHL         BX,0x01 
01FB    8B 16 00 00               MOV         DX,word ptr char unsigned far * far Buffer_packetBeingCopied 
01FF    8B 0E 02 00               MOV         CX,word ptr char unsigned far * far Buffer_packetBeingCopied+0x2 
0203    89 97 00 00               MOV         word ptr char unsigned far * far Buffer[][BX],DX 
0207    89 8F 02 00               MOV         word ptr char unsigned far * far Buffer[]+0x2[BX],CX 
020B    89 C3                     MOV         BX,AX 
020D    D1 E3                     SHL         BX,0x01 
020F    8B 46 14                  MOV         AX,word ptr 0x14[BP] 
0212    89 87 00 00               MOV         word ptr short unsigned far Buffer_len[][BX],AX 
0216    83 06 00 00 01            ADD         word ptr long unsigned far Packets_received,0x0001 
021B    83 16 02 00 00            ADC         word ptr long unsigned far Packets_received+0x2,0x0000 
0220    FE 06 00 00               INC         byte ptr char unsigned far Buffer_next 
0224    80 3E 00 00 15            CMP         byte ptr char unsigned far Buffer_next,0x15 
0229    75 05                     JNE         L$11 
022B    C6 06 00 00 00            MOV         byte ptr char unsigned far Buffer_next,0x00 
0230                          L$11:
0230    B8 00 00                  MOV         AX,DGROUP:CONST 
0233    8E D8                     MOV         DS,AX 
0235    A0 00 00                  MOV         AL,byte ptr char unsigned far Buffer_lowFreeCount 
0238    3A 06 00 00               CMP         AL,byte ptr char unsigned far Buffer_fs_index 
023C    77 03                     JA          L$12 
023E    E9 6A FF                  JMP         L$8 
0241                          L$12:
0241    A0 00 00                  MOV         AL,byte ptr char unsigned far Buffer_fs_index 
0244    A2 00 00                  MOV         byte ptr char unsigned far Buffer_lowFreeCount,AL 
0247    E9 61 FF                  JMP         L$8 

Routine Size: 232 bytes,    Routine Base: packet_TEXT + 0162

024A                          char signed far Packet_init( char unsigned ):
024A    53                        PUSH        BX 
024B    51                        PUSH        CX 
024C    52                        PUSH        DX 
024D    55                        PUSH        BP 
024E    89 E5                     MOV         BP,SP 
0250    83 EC 28                  SUB         SP,0x0028 
0253    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0256    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
0259    30 C0                     XOR         AL,AL 
025B    88 46 FD                  MOV         byte ptr -0x3[BP],AL 
025E    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0261    D1 E3                     SHL         BX,0x01 
0263    D1 E3                     SHL         BX,0x01 
0265    30 E4                     XOR         AH,AH 
0267    8E D8                     MOV         DS,AX 
0269    8B 17                     MOV         DX,word ptr [BX] 
026B    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
026E    B8 08 00                  MOV         AX,0x0008 
0271    50                        PUSH        AX 
0272    89 D3                     MOV         BX,DX 
0274    83 C3 03                  ADD         BX,0x0003 
0277    36 A1 00 00               MOV         AX,word ptr SS:char const far * far PKT_DRVR_EYE_CATCHER 
027B    36 8B 16 02 00            MOV         DX,word ptr SS:char const far * far PKT_DRVR_EYE_CATCHER+0x2 
0280    9A 00 00 00 00            CALL        _fmemcmp_ 
0285    85 C0                     TEST        AX,AX 
0287    74 09                     JE          L$13 
0289    B0 FF                     MOV         AL,0xff 
028B    89 EC                     MOV         SP,BP 
028D    5D                        POP         BP 
028E    5A                        POP         DX 
028F    59                        POP         CX 
0290    5B                        POP         BX 
0291    CB                        RETF        
0292                          L$13:
0292    C7 46 E6 01 02            MOV         word ptr -0x1a[BP],0x0201 
0297    B8 FF FF                  MOV         AX,0xffff 
029A    89 46 E8                  MOV         word ptr -0x18[BP],AX 
029D    30 E0                     XOR         AL,AH 
029F    88 46 EC                  MOV         byte ptr -0x14[BP],AL 
02A2    31 C0                     XOR         AX,AX 
02A4    89 46 FA                  MOV         word ptr -0x6[BP],AX 
02A7    89 46 EE                  MOV         word ptr -0x12[BP],AX 
02AA    89 46 EA                  MOV         word ptr -0x16[BP],AX 
02AD    C7 46 F4 00 00            MOV         word ptr -0xc[BP],seg void far receiver( INTPACK ) 
02B2    C7 46 F0 00 00            MOV         word ptr -0x10[BP],offset void far receiver( INTPACK ) 
02B7    8D 56 F4                  LEA         DX,-0xc[BP] 
02BA    16                        PUSH        SS 
02BB    52                        PUSH        DX 
02BC    8D 56 D8                  LEA         DX,-0x28[BP] 
02BF    16                        PUSH        SS 
02C0    52                        PUSH        DX 
02C1    8C D1                     MOV         CX,SS 
02C3    8D 5E E6                  LEA         BX,-0x1a[BP] 
02C6    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
02C9    9A 00 00 00 00            CALL        int86x_ 
02CE    83 7E E4 00               CMP         word ptr -0x1c[BP],0x0000 
02D2    74 0A                     JE          L$14 
02D4    8A 46 DF                  MOV         AL,byte ptr -0x21[BP] 
02D7    89 EC                     MOV         SP,BP 
02D9    5D                        POP         BP 
02DA    5A                        POP         DX 
02DB    59                        POP         CX 
02DC    5B                        POP         BX 
02DD    CB                        RETF        
02DE                          L$14:
02DE    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
02E1    36 A2 00 00               MOV         byte ptr SS:char unsigned far Packet_int,AL 
02E5    8B 46 D8                  MOV         AX,word ptr -0x28[BP] 
02E8    36 A3 00 00               MOV         word ptr SS:short unsigned far Packet_handle,AX 
02EC    30 C0                     XOR         AL,AL 
02EE    89 EC                     MOV         SP,BP 
02F0    5D                        POP         BP 
02F1    5A                        POP         DX 
02F2    59                        POP         CX 
02F3    5B                        POP         BX 
02F4    CB                        RETF        
02F5    FC                        CLD         

Routine Size: 172 bytes,    Routine Base: packet_TEXT + 024A

02F6                          char signed far Packet_release_type():
02F6    53                        PUSH        BX 
02F7    51                        PUSH        CX 
02F8    52                        PUSH        DX 
02F9    55                        PUSH        BP 
02FA    89 E5                     MOV         BP,SP 
02FC    83 EC 24                  SUB         SP,0x0024 
02FF    B2 FF                     MOV         DL,0xff 
0301    C6 46 EB 03               MOV         byte ptr -0x15[BP],0x03 
0305    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far Packet_handle 
0309    89 46 EC                  MOV         word ptr -0x14[BP],AX 
030C    8D 5E F8                  LEA         BX,-0x8[BP] 
030F    16                        PUSH        SS 
0310    53                        PUSH        BX 
0311    8D 5E DC                  LEA         BX,-0x24[BP] 
0314    16                        PUSH        SS 
0315    53                        PUSH        BX 
0316    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far Packet_int 
031A    30 E4                     XOR         AH,AH 
031C    8C D1                     MOV         CX,SS 
031E    8D 5E EA                  LEA         BX,-0x16[BP] 
0321    9A 00 00 00 00            CALL        int86x_ 
0326    83 7E E8 00               CMP         word ptr -0x18[BP],0x0000 
032A    74 09                     JE          L$15 
032C    88 D0                     MOV         AL,DL 
032E    89 EC                     MOV         SP,BP 
0330    5D                        POP         BP 
0331    5A                        POP         DX 
0332    59                        POP         CX 
0333    5B                        POP         BX 
0334    CB                        RETF        
0335                          L$15:
0335    30 D2                     XOR         DL,DL 
0337    88 D0                     MOV         AL,DL 
0339    89 EC                     MOV         SP,BP 
033B    5D                        POP         BP 
033C    5A                        POP         DX 
033D    59                        POP         CX 
033E    5B                        POP         BX 
033F    CB                        RETF        

Routine Size: 74 bytes,    Routine Base: packet_TEXT + 02F6

0340                          void far Packet_get_addr( char unsigned far * ):
0340    53                        PUSH        BX 
0341    51                        PUSH        CX 
0342    55                        PUSH        BP 
0343    89 E5                     MOV         BP,SP 
0345    83 EC 24                  SUB         SP,0x0024 
0348    C6 46 EB 06               MOV         byte ptr -0x15[BP],0x06 
034C    36 8B 1E 00 00            MOV         BX,word ptr SS:short unsigned far Packet_handle 
0351    89 5E EC                  MOV         word ptr -0x14[BP],BX 
0354    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0357    89 46 F4                  MOV         word ptr -0xc[BP],AX 
035A    B8 06 00                  MOV         AX,0x0006 
035D    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0360    8D 56 F8                  LEA         DX,-0x8[BP] 
0363    16                        PUSH        SS 
0364    52                        PUSH        DX 
0365    8D 56 DC                  LEA         DX,-0x24[BP] 
0368    16                        PUSH        SS 
0369    52                        PUSH        DX 
036A    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far Packet_int 
036E    8C D1                     MOV         CX,SS 
0370    8D 5E EA                  LEA         BX,-0x16[BP] 
0373    9A 00 00 00 00            CALL        int86x_ 
0378    89 EC                     MOV         SP,BP 
037A    5D                        POP         BP 
037B    59                        POP         CX 
037C    5B                        POP         BX 
037D    CB                        RETF        

Routine Size: 62 bytes,    Routine Base: packet_TEXT + 0340

037E                          void far Packet_send_pkt( void far *, short unsigned ):
037E    51                        PUSH        CX 
037F    55                        PUSH        BP 
0380    89 E5                     MOV         BP,SP 
0382    83 EC 26                  SUB         SP,0x0026 
0385    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Packets_sent,0x0001 
038B    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Packets_sent+0x2,0x0000 
0391    83 FB 3C                  CMP         BX,0x003c 
0394    72 4B                     JB          L$19 
0396                          L$16:
0396    C6 46 E9 04               MOV         byte ptr -0x17[BP],0x04 
039A    89 5E EC                  MOV         word ptr -0x14[BP],BX 
039D    89 46 F0                  MOV         word ptr -0x10[BP],AX 
03A0    89 56 FC                  MOV         word ptr -0x4[BP],DX 
03A3    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
03A7                          L$17:
03A7    8D 56 F6                  LEA         DX,-0xa[BP] 
03AA    16                        PUSH        SS 
03AB    52                        PUSH        DX 
03AC    8D 56 DA                  LEA         DX,-0x26[BP] 
03AF    16                        PUSH        SS 
03B0    52                        PUSH        DX 
03B1    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far Packet_int 
03B5    30 E4                     XOR         AH,AH 
03B7    8C D1                     MOV         CX,SS 
03B9    8D 5E E8                  LEA         BX,-0x18[BP] 
03BC    9A 00 00 00 00            CALL        int86x_ 
03C1    83 7E E6 00               CMP         word ptr -0x1a[BP],0x0000 
03C5    74 15                     JE          L$18 
03C7    FE 46 FE                  INC         byte ptr -0x2[BP] 
03CA    80 7E FE 05               CMP         byte ptr -0x2[BP],0x05 
03CE    72 D7                     JB          L$17 
03D0    36 83 06 00 00 01         ADD         word ptr SS:long unsigned far Packets_send_errs,0x0001 
03D6    36 83 16 02 00 00         ADC         word ptr SS:long unsigned far Packets_send_errs+0x2,0x0000 
03DC                          L$18:
03DC    89 EC                     MOV         SP,BP 
03DE    5D                        POP         BP 
03DF    59                        POP         CX 
03E0    CB                        RETF        
03E1                          L$19:
03E1    BB 3C 00                  MOV         BX,0x003c 
03E4    EB B0                     JMP         L$16 

Routine Size: 104 bytes,    Routine Base: packet_TEXT + 037E

03E6                          void far Packet_process_internal():
03E6    53                        PUSH        BX 
03E7    51                        PUSH        CX 
03E8    52                        PUSH        DX 
03E9    56                        PUSH        SI 
03EA    57                        PUSH        DI 
03EB    55                        PUSH        BP 
03EC    89 E5                     MOV         BP,SP 
03EE    83 EC 04                  SUB         SP,0x0004 
03F1    FA                        CLI         
03F2    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far Buffer_first 
03F6    30 E4                     XOR         AH,AH 
03F8    89 C3                     MOV         BX,AX 
03FA    D1 E3                     SHL         BX,0x01 
03FC    D1 E3                     SHL         BX,0x01 
03FE    36 8B B7 00 00            MOV         SI,word ptr SS:char unsigned far * far Buffer[][BX] 
0403    89 76 FE                  MOV         word ptr -0x2[BP],SI 
0406    36 8E 9F 02 00            MOV         DS,word ptr SS:char unsigned far * far Buffer[]+0x2[BX] 
040B    89 C3                     MOV         BX,AX 
040D    D1 E3                     SHL         BX,0x01 
040F    36 8B 97 00 00            MOV         DX,word ptr SS:short unsigned far Buffer_len[][BX] 
0414    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0417    FE C0                     INC         AL 
0419    36 A2 00 00               MOV         byte ptr SS:char unsigned far Buffer_first,AL 
041D    3C 15                     CMP         AL,0x15 
041F    75 05                     JNE         L$20 
0421    36 88 26 00 00            MOV         byte ptr SS:char unsigned far Buffer_first,AH 
0426                          L$20:
0426    FB                        STI         
0427    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
042A    8B 4F 0C                  MOV         CX,word ptr 0xc[BX] 
042D    30 C0                     XOR         AL,AL 
042F                          L$21:
042F    36 3A 06 00 00            CMP         AL,byte ptr SS:char unsigned far Packet_EtherTypeHandlers 
0434    73 2F                     JAE         L$23 
0436    88 C2                     MOV         DL,AL 
0438    30 F6                     XOR         DH,DH 
043A    89 D3                     MOV         BX,DX 
043C    D1 E3                     SHL         BX,0x01 
043E    36 3B 8F 00 00            CMP         CX,word ptr SS:short unsigned far Packet_EtherTypeVal[][BX] 
0443    74 04                     JE          L$22 
0445    FE C0                     INC         AL 
0447    EB E6                     JMP         L$21 
0449                          L$22:
0449    89 D6                     MOV         SI,DX 
044B    D1 E6                     SHL         SI,0x01 
044D    D1 E6                     SHL         SI,0x01 
044F    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0452    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0455    8C DA                     MOV         DX,DS 
0457    36 FF 9C 00 00            CALL        dword ptr SS:void (far * far Packet_EtherTypeHandler[])( char unsigned far *, short unsigned )[SI] 
045C    89 EC                     MOV         SP,BP 
045E    5D                        POP         BP 
045F    5F                        POP         DI 
0460    5E                        POP         SI 
0461    5A                        POP         DX 
0462    59                        POP         CX 
0463    5B                        POP         BX 
0464    CB                        RETF        
0465                          L$23:
0465    36 A1 00 00               MOV         AX,word ptr SS:void (far * far Packet_typeUnhandled)( char unsigned far *, short unsigned ) 
0469    36 8B 16 02 00            MOV         DX,word ptr SS:void (far * far Packet_typeUnhandled)( char unsigned far *, short unsigned )+0x2 
046E    85 D2                     TEST        DX,DX 
0470    75 04                     JNE         L$24 
0472    85 C0                     TEST        AX,AX 
0474    74 16                     JE          L$25 
0476                          L$24:
0476    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0479    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
047C    8C DA                     MOV         DX,DS 
047E    36 FF 1E 00 00            CALL        dword ptr SS:void (far * far Packet_typeUnhandled)( char unsigned far *, short unsigned ) 
0483    89 EC                     MOV         SP,BP 
0485    5D                        POP         BP 
0486    5F                        POP         DI 
0487    5E                        POP         SI 
0488    5A                        POP         DX 
0489    59                        POP         CX 
048A    5B                        POP         BX 
048B    CB                        RETF        
048C                          L$25:
048C    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
048F    8C DA                     MOV         DX,DS 
0491    0E                        PUSH        CS 
0492    E8 00 00                  CALL        void far Buffer_free( char unsigned const far * ) 
0495    89 EC                     MOV         SP,BP 
0497    5D                        POP         BP 
0498    5F                        POP         DI 
0499    5E                        POP         SI 
049A    5A                        POP         DX 
049B    59                        POP         CX 
049C    5B                        POP         BX 
049D    CB                        RETF        

Routine Size: 184 bytes,    Routine Base: packet_TEXT + 03E6

049E                          void far Packet_dumpStats( __iobuf far * ):
049E    53                        PUSH        BX 
049F    89 C3                     MOV         BX,AX 
04A1    36 FF 36 02 00            PUSH        word ptr SS:long unsigned far Packets_send_retries+0x2 
04A6    36 FF 36 00 00            PUSH        word ptr SS:long unsigned far Packets_send_retries 
04AB    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far Buffer_lowFreeCount 
04AF    30 E4                     XOR         AH,AH 
04B1    50                        PUSH        AX 
04B2    36 FF 36 02 00            PUSH        word ptr SS:long unsigned far Packets_send_errs+0x2 
04B7    36 FF 36 00 00            PUSH        word ptr SS:long unsigned far Packets_send_errs 
04BC    36 FF 36 02 00            PUSH        word ptr SS:long unsigned far Packets_dropped+0x2 
04C1    36 FF 36 00 00            PUSH        word ptr SS:long unsigned far Packets_dropped 
04C6    36 FF 36 02 00            PUSH        word ptr SS:long unsigned far Packets_received+0x2 
04CB    36 FF 36 00 00            PUSH        word ptr SS:long unsigned far Packets_received 
04D0    36 FF 36 02 00            PUSH        word ptr SS:long unsigned far Packets_sent+0x2 
04D5    36 FF 36 00 00            PUSH        word ptr SS:long unsigned far Packets_sent 
04DA    B8 00 00                  MOV         AX,packet_DATA1 
04DD    50                        PUSH        AX 
04DE    B8 00 00                  MOV         AX,offset L$26 
04E1    50                        PUSH        AX 
04E2    52                        PUSH        DX 
04E3    53                        PUSH        BX 
04E4    9A 00 00 00 00            CALL        fprintf_ 
04E9    83 C4 1E                  ADD         SP,0x001e 
04EC    5B                        POP         BX 
04ED    CB                        RETF        

Routine Size: 80 bytes,    Routine Base: packet_TEXT + 049E

04EE                          char unsigned far Packet_getSoftwareInt():
04EE    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far Packet_int 
04F2    CB                        RETF        
04F3    FC                        CLD         

Routine Size: 6 bytes,    Routine Base: packet_TEXT + 04EE

04F4                          short unsigned far Packet_getHandle():
04F4    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far Packet_handle 
04F8    CB                        RETF        

Routine Size: 5 bytes,    Routine Base: packet_TEXT + 04F4

No disassembly errors

List of external references

SYMBOL
-------
_fmemcmp_		0281 
char const far * far PKT_DRVR_EYE_CATCHER
			0279 027E 
char unsigned far * far Buffer[]
			0205 0209 0401 0409 
char unsigned far * far Buffer_fs[]
			0059 005E 00E2 00EA 01D6 01DA 
char unsigned far * far Buffer_packetBeingCopied
			01DD 01E1 01FD 0201 
char unsigned far * far Ip::ipReassemblyMemoryEnd
			00B8 
char unsigned far * far Ip::ipReassemblyMemoryStart
			00A5 00AA 
char unsigned far Buffer_first
			0077 03F4 041B 0424 
char unsigned far Buffer_fs_index
			006A 0095 00D2 00F0 00FF 018F 01C7 01CA 023A 0242 
char unsigned far Buffer_lowFreeCount
			006F 0236 0245 04AD 
char unsigned far Buffer_next
			007C 01F1 0222 0226 022D 
char unsigned far Packet_EtherTypeHandlers
			0127 0139 015A 0432 
char unsigned far Packet_int
			02E3 0318 036C 03B3 04F0 
fprintf_		04E5 
free_			0119 
int86x_			02CA 0322 0374 03BD 
long unsigned far Packets_dropped
			01A3 01A8 04BF 04C4 
long unsigned far Packets_received
			0218 021D 04C9 04CE 
long unsigned far Packets_send_errs
			03D3 03D9 04B5 04BA 
long unsigned far Packets_send_retries
			04A4 04A9 
long unsigned far Packets_sent
			0388 038E 04D3 04D8 
malloc_			000F 
short unsigned far Buffer_len[]
			0214 0412 
short unsigned far Packet_EtherTypeVal[]
			0144 0441 
short unsigned far Packet_handle
			02EA 0307 034F 04F6 
void (far * far Packet_EtherTypeHandler[])( char unsigned far *, short unsigned )
			014F 0154 045A 
void (far * far Packet_typeUnhandled)( char unsigned far *, short unsigned )
			0164 0169 0467 046C 0481 
void far * far BufferMemPtr
			0107 010C 
void far Buffer_free( char unsigned const far * )
			0493 
void far Ip::returnBigPacket( char unsigned far * )
			00C3 
void far receiver( INTPACK )
			02B0 02B5 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA WORD USE16 00000004 bytes
0000                          char const far * far PKT_DRVR_EYE_CATCHER:
0000    4D 00 00 00                                     DD	L$27

Segment: _BSS PARA USE16 00000106 bytes
0000                          char unsigned far * far Buffer[]:
0054                          short unsigned far Buffer_len[]:
007E                          char unsigned far Buffer_first:
007F                          char unsigned far Buffer_next:
0080                          char unsigned far * far Buffer_fs[]:
00D0                          char unsigned far Buffer_fs_index:
00D2                          void far * far BufferMemPtr:
00D6                          char unsigned far * far Buffer_packetBeingCopied:
00DA                          char unsigned far Buffer_lowFreeCount:
00DC                          long unsigned far Packets_dropped:
00E0                          long unsigned far Packets_received:
00E4                          long unsigned far Packets_sent:
00E8                          long unsigned far Packets_send_errs:
00EC                          long unsigned far Packets_send_retries:
00F0                          short unsigned far Packet_handle:
00F2                          char unsigned far Packet_int:
00F4                          void (far * far Packet_EtherTypeHandler[])( char unsigned far *, short unsigned ):
00FC                          short unsigned far Packet_EtherTypeVal[]:
0100                          char unsigned far Packet_EtherTypeHandlers:
0102                          void (far * far Packet_typeUnhandled)( char unsigned far *, short unsigned ):

BSS Size: 262 bytes

Segment: packet_DATA1 BYTE USE16 00000056 bytes
0000                          L$26:
0000    50 6B 74 3A 20 53 65 6E 74 20 25 6C 75 20 52 63 Pkt: Sent %lu Rc
0010    76 64 20 25 6C 75 20 44 72 6F 70 70 65 64 20 25 vd %lu Dropped %
0020    6C 75 20 53 6E 64 45 72 72 73 20 25 6C 75 20 4C lu SndErrs %lu L
0030    6F 77 46 72 65 65 42 75 66 73 20 25 75 20 53 6E owFreeBufs %u Sn
0040    64 52 65 74 72 69 65 73 20 25 75 0A 00          dRetries %u..
004D                          L$27:
004D    50 4B 54 20 44 52 56 52 00                      PKT DRVR.

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
char const far * far PKT_DRVR_EYE_CATCHER
			_DATA			00000000
char signed far Buffer_init()
			packet_TEXT		00000000
char signed far Packet_init( char unsigned )
			packet_TEXT		0000024A
char signed far Packet_registerEtherType( short unsigned, void (far *)())
			packet_TEXT		00000120
char signed far Packet_release_type()
			packet_TEXT		000002F6
char unsigned far Buffer_first
			_BSS			0000007E
char unsigned far Buffer_lowFreeCount
			_BSS			000000DA
char unsigned far Buffer_next
			_BSS			0000007F
char unsigned far Packet_EtherTypeHandlers
			_BSS			00000100
char unsigned far Packet_getSoftwareInt()
			packet_TEXT		000004EE
long unsigned far Packets_dropped
			_BSS			000000DC
long unsigned far Packets_received
			_BSS			000000E0
long unsigned far Packets_send_errs
			_BSS			000000E8
long unsigned far Packets_send_retries
			_BSS			000000EC
long unsigned far Packets_sent
			_BSS			000000E4
short unsigned far Packet_EtherTypeVal[]
			_BSS			000000FC
short unsigned far Packet_getHandle()
			packet_TEXT		000004F4
void (far * far Packet_EtherTypeHandler[])( char unsigned far *, short unsigned )
			_BSS			000000F4
void (far * far Packet_typeUnhandled)( char unsigned far *, short unsigned )
			_BSS			00000102
void far Buffer_free( char unsigned const far * )
			packet_TEXT		0000009A
void far Buffer_startReceiving()
			packet_TEXT		00000092
void far Buffer_stop()	packet_TEXT		00000104
void far Buffer_stopReceiving()
			packet_TEXT		000000FC
void far Packet_dumpStats( __iobuf far * )
			packet_TEXT		0000049E
void far Packet_get_addr( char unsigned far * )
			packet_TEXT		00000340
void far Packet_process_internal()
			packet_TEXT		000003E6
void far Packet_registerDefault( void (far *)())
			packet_TEXT		00000162
void far Packet_send_pkt( void far *, short unsigned )
			packet_TEXT		0000037E
