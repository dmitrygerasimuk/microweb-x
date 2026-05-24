Module: F:\DOS\MICROWEB\dev\src\Nodes\ImgNode.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: ImgNode_TEXT BYTE USE16 00001470 bytes
0000                          bool far CanReuseImageState( ImageNode::Data far * ):
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    8A 47 32                  MOV         AL,byte ptr 0x32[BX] 
0008    3C 03                     CMP         AL,0x03 
000A    74 04                     JE          L$1 
000C    3C 05                     CMP         AL,0x05 
000E    75 04                     JNE         L$2 
0010                          L$1:
0010    B0 01                     MOV         AL,0x01 
0012    5B                        POP         BX 
0013    C3                        RET         
0014                          L$2:
0014    30 C0                     XOR         AL,AL 
0016    5B                        POP         BX 
0017    C3                        RET         
0018                          bool far TryReuseImageContent( Node far * ):
0018    53                        PUSH        BX 
0019    51                        PUSH        CX 
001A    56                        PUSH        SI 
001B    57                        PUSH        DI 
001C    55                        PUSH        BP 
001D    89 E5                     MOV         BP,SP 
001F    83 EC 0A                  SUB         SP,0x000a 
0022    50                        PUSH        AX 
0023    52                        PUSH        DX 
0024    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0027    89 56 FE                  MOV         word ptr -0x2[BP],DX 
002A    85 D2                     TEST        DX,DX 
002C    75 04                     JNE         L$3 
002E    85 C0                     TEST        AX,AX 
0030    74 21                     JE          L$5 
0032                          L$3:
0032    8E DA                     MOV         DS,DX 
0034    89 C6                     MOV         SI,AX 
0036    8B 54 2A                  MOV         DX,word ptr 0x2a[SI] 
0039    8B 44 2C                  MOV         AX,word ptr 0x2c[SI] 
003C    85 C0                     TEST        AX,AX 
003E    75 04                     JNE         L$4 
0040    85 D2                     TEST        DX,DX 
0042    74 0F                     JE          L$5 
0044                          L$4:
0044    36 C5 36 00 00            LDS         SI,dword ptr SS:App far * far App::app 
0049    8B 84 5A 02               MOV         AX,word ptr 0x25a[SI] 
004D    8B 94 5C 02               MOV         DX,word ptr 0x25c[SI] 
0051    EB 0D                     JMP         L$7 
0053                          L$5:
0053    E9 03 01                  JMP         L$15 
0056                          L$6:
0056    89 F0                     MOV         AX,SI 
0058    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
005B    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
0060                          L$7:
0060    89 C6                     MOV         SI,AX 
0062    89 56 F6                  MOV         word ptr -0xa[BP],DX 
0065    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0068    85 C0                     TEST        AX,AX 
006A    75 04                     JNE         L$8 
006C    85 F6                     TEST        SI,SI 
006E    74 E3                     JE          L$5 
0070                          L$8:
0070    3B 46 F2                  CMP         AX,word ptr -0xe[BP] 
0073    75 05                     JNE         L$9 
0075    3B 76 F4                  CMP         SI,word ptr -0xc[BP] 
0078    74 DC                     JE          L$6 
007A                          L$9:
007A    8E D8                     MOV         DS,AX 
007C    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
007F    24 7F                     AND         AL,0x7f 
0081    34 C0                     XOR         AL,0xc0 
0083    04 40                     ADD         AL,0x40 
0085    3C 03                     CMP         AL,0x03 
0087    75 CD                     JNE         L$6 
0089    89 76 F8                  MOV         word ptr -0x8[BP],SI 
008C    8C 5E FA                  MOV         word ptr -0x6[BP],DS 
008F    8B 54 2A                  MOV         DX,word ptr 0x2a[SI] 
0092    8B 44 2C                  MOV         AX,word ptr 0x2c[SI] 
0095    85 C0                     TEST        AX,AX 
0097    75 04                     JNE         L$10 
0099    85 D2                     TEST        DX,DX 
009B    74 B9                     JE          L$6 
009D                          L$10:
009D    89 D3                     MOV         BX,DX 
009F    89 C1                     MOV         CX,AX 
00A1    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
00A4    8B 45 2A                  MOV         AX,word ptr 0x2a[DI] 
00A7    8B 7D 2C                  MOV         DI,word ptr 0x2c[DI] 
00AA    89 FA                     MOV         DX,DI 
00AC    9A 00 00 00 00            CALL        strcmp_ 
00B1    85 C0                     TEST        AX,AX 
00B3    75 A1                     JNE         L$6 
00B5    89 F0                     MOV         AX,SI 
00B7    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
00BA    E8 00 00                  CALL        bool far CanReuseImageState( ImageNode::Data far * ) 
00BD    84 C0                     TEST        AL,AL 
00BF    74 95                     JE          L$6 
00C1    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
00C4    83 7D 14 00               CMP         word ptr 0x14[DI],0x0000 
00C8    76 12                     JBE         L$12 
00CA    83 7D 16 00               CMP         word ptr 0x16[DI],0x0000 
00CE    76 0C                     JBE         L$12 
00D0    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
00D3    80 7C 32 05               CMP         byte ptr 0x32[SI],0x05 
00D7    74 03                     JE          L$12 
00D9                          L$11:
00D9    E9 7A FF                  JMP         L$6 
00DC                          L$12:
00DC    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
00DF    83 7D 14 00               CMP         word ptr 0x14[DI],0x0000 
00E3    76 31                     JBE         L$13 
00E5    83 7D 16 00               CMP         word ptr 0x16[DI],0x0000 
00E9    76 2B                     JBE         L$13 
00EB    C5 7E F8                  LDS         DI,dword ptr -0x8[BP] 
00EE    83 7D 14 00               CMP         word ptr 0x14[DI],0x0000 
00F2    76 22                     JBE         L$13 
00F4    83 7D 16 00               CMP         word ptr 0x16[DI],0x0000 
00F8    76 1C                     JBE         L$13 
00FA    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
00FD    8B 45 14                  MOV         AX,word ptr 0x14[DI] 
0100    C5 7E F8                  LDS         DI,dword ptr -0x8[BP] 
0103    3B 45 14                  CMP         AX,word ptr 0x14[DI] 
0106    75 D1                     JNE         L$11 
0108    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
010B    8B 45 16                  MOV         AX,word ptr 0x16[DI] 
010E    C5 7E F8                  LDS         DI,dword ptr -0x8[BP] 
0111    3B 45 16                  CMP         AX,word ptr 0x16[DI] 
0114    75 C3                     JNE         L$11 
0116                          L$13:
0116    B9 0B 00                  MOV         CX,0x000b 
0119    C4 7E FC                  LES         DI,dword ptr -0x4[BP] 
011C    8D 7D 14                  LEA         DI,0x14[DI] 
011F    C5 76 F8                  LDS         SI,dword ptr -0x8[BP] 
0122    8D 74 14                  LEA         SI,0x14[SI] 
0125    F3 A5                     REP MOVSW   
0127    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
012A    8A 44 32                  MOV         AL,byte ptr 0x32[SI] 
012D    06                        PUSH        ES 
012E    1F                        POP         DS 
012F    8B 76 FC                  MOV         SI,word ptr -0x4[BP] 
0132    88 44 32                  MOV         byte ptr 0x32[SI],AL 
0135    3C 05                     CMP         AL,0x05 
0137    75 1C                     JNE         L$14 
0139    B8 FF FF                  MOV         AX,0xffff 
013C    50                        PUSH        AX 
013D    50                        PUSH        AX 
013E    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
0142    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
0147    05 E0 02                  ADD         AX,0x02e0 
014A    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
014D    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
0150    9A 00 00 00 00            CALL        void far PageRenderer::MarkNodeDirty( Node far *, int, int ) 
0155                          L$14:
0155    B0 01                     MOV         AL,0x01 
0157    EB 02                     JMP         L$16 
0159                          L$15:
0159    30 C0                     XOR         AL,AL 
015B                          L$16:
015B    89 EC                     MOV         SP,BP 
015D    5D                        POP         BP 
015E    5F                        POP         DI 
015F    5E                        POP         SI 
0160    59                        POP         CX 
0161    5B                        POP         BX 
0162    C3                        RET         

Routine Size: 355 bytes,    Routine Base: ImgNode_TEXT + 0000

0163                          void far ImageNode::Draw( DrawContext far &, Node far * ):
0163    56                        PUSH        SI 
0164    57                        PUSH        DI 
0165    55                        PUSH        BP 
0166    89 E5                     MOV         BP,SP 
0168    83 EC 34                  SUB         SP,0x0034 
016B    53                        PUSH        BX 
016C    51                        PUSH        CX 
016D    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0170    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0173    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0176    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0179    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
017E    8A 87 43 02               MOV         AL,byte ptr 0x243[BX] 
0182    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0185    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0188    80 7F 32 05               CMP         byte ptr 0x32[BX],0x05 
018C    75 3D                     JNE         L$18 
018E    83 C3 1C                  ADD         BX,0x001c 
0191    8A 07                     MOV         AL,byte ptr [BX] 
0193    84 C0                     TEST        AL,AL 
0195    76 34                     JBE         L$18 
0197    3C 04                     CMP         AL,0x04 
0199    77 30                     JA          L$18 
019B    8E D9                     MOV         DS,CX 
019D    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
01A0    C5 37                     LDS         SI,dword ptr [BX] 
01A2    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
01A5    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
01A8    89 46 EE                  MOV         word ptr -0x12[BP],AX 
01AB    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
01AE    26 FF 77 05               PUSH        word ptr ES:0x5[BX] 
01B2    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
01B6    8D 47 14                  LEA         AX,0x14[BX] 
01B9    06                        PUSH        ES 
01BA    50                        PUSH        AX 
01BB    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
01BE                          L$17:
01BE    89 F0                     MOV         AX,SI 
01C0    8C DA                     MOV         DX,DS 
01C2    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
01C5    FF 5D 18                  CALL        dword ptr 0x18[DI] 
01C8    E9 FD 03                  JMP         L$34 
01CB                          L$18:
01CB    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
01CE    80 7F 32 04               CMP         byte ptr 0x32[BX],0x04 
01D2    74 03                     JE          L$20 
01D4                          L$19:
01D4    E9 82 01                  JMP         L$25 
01D7                          L$20:
01D7    9A 00 00 00 00            CALL        ImageDecoder far * far ImageDecoder::Get() 
01DC    89 C3                     MOV         BX,AX 
01DE    8E DA                     MOV         DS,DX 
01E0    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
01E3    85 C0                     TEST        AX,AX 
01E5    7E ED                     JLE         L$19 
01E7    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
01EA    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
01ED    C5 37                     LDS         SI,dword ptr [BX] 
01EF    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
01F2    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
01F5    89 46 EE                  MOV         word ptr -0x12[BP],AX 
01F8    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
01FB    88 46 F0                  MOV         byte ptr -0x10[BP],AL 
01FE    C6 46 F1 00               MOV         byte ptr -0xf[BP],0x00 
0202    FF 76 F0                  PUSH        word ptr -0x10[BP] 
0205    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0208    26 FF 77 07               PUSH        word ptr ES:0x7[BX] 
020C    26 FF 77 05               PUSH        word ptr ES:0x5[BX] 
0210    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
0214    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
0217    8B 4E C8                  MOV         CX,word ptr -0x38[BP] 
021A    89 F0                     MOV         AX,SI 
021C    8C DA                     MOV         DX,DS 
021E    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
0221    FF 5D 04                  CALL        dword ptr 0x4[DI] 
0224    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
0227    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
022A    C5 37                     LDS         SI,dword ptr [BX] 
022C    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
022F    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
0232    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0235    FF 76 F0                  PUSH        word ptr -0x10[BP] 
0238    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
023B    26 FF 77 07               PUSH        word ptr ES:0x7[BX] 
023F    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
0243    26 03 47 09               ADD         AX,word ptr ES:0x9[BX] 
0247    48                        DEC         AX 
0248    50                        PUSH        AX 
0249    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
024D    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
0250    8B 4E C8                  MOV         CX,word ptr -0x38[BP] 
0253    89 F0                     MOV         AX,SI 
0255    8C DA                     MOV         DX,DS 
0257    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
025A    FF 5D 04                  CALL        dword ptr 0x4[DI] 
025D    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
0260    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
0263    C5 37                     LDS         SI,dword ptr [BX] 
0265    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
0268    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
026B    89 46 EE                  MOV         word ptr -0x12[BP],AX 
026E    FF 76 F0                  PUSH        word ptr -0x10[BP] 
0271    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0274    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
0278    48                        DEC         AX 
0279    48                        DEC         AX 
027A    50                        PUSH        AX 
027B    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
027F    40                        INC         AX 
0280    50                        PUSH        AX 
0281    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
0285    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
0288    8B 4E C8                  MOV         CX,word ptr -0x38[BP] 
028B    89 F0                     MOV         AX,SI 
028D    8C DA                     MOV         DX,DS 
028F    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
0292    FF 5D 08                  CALL        dword ptr 0x8[DI] 
0295    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
0298    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
029B    C5 37                     LDS         SI,dword ptr [BX] 
029D    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
02A0    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
02A3    89 46 EE                  MOV         word ptr -0x12[BP],AX 
02A6    FF 76 F0                  PUSH        word ptr -0x10[BP] 
02A9    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
02AC    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
02B0    48                        DEC         AX 
02B1    48                        DEC         AX 
02B2    50                        PUSH        AX 
02B3    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
02B7    40                        INC         AX 
02B8    50                        PUSH        AX 
02B9    26 8B 47 03               MOV         AX,word ptr ES:0x3[BX] 
02BD    26 03 47 07               ADD         AX,word ptr ES:0x7[BX] 
02C1    48                        DEC         AX 
02C2    50                        PUSH        AX 
02C3    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
02C6    8B 4E C8                  MOV         CX,word ptr -0x38[BP] 
02C9    89 F0                     MOV         AX,SI 
02CB    8C DA                     MOV         DX,DS 
02CD    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
02D0    FF 5D 08                  CALL        dword ptr 0x8[DI] 
02D3    B9 08 00                  MOV         CX,0x0008 
02D6    16                        PUSH        SS 
02D7    07                        POP         ES 
02D8    8D 7E CC                  LEA         DI,-0x34[BP] 
02DB    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
02DE    8B 76 CA                  MOV         SI,word ptr -0x36[BP] 
02E1    F3 A5                     REP MOVSW   
02E3    9A 00 00 00 00            CALL        ImageDecoder far * far ImageDecoder::Get() 
02E8    89 C3                     MOV         BX,AX 
02EA    8E DA                     MOV         DS,DX 
02EC    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
02EF    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
02F2    03 57 05                  ADD         DX,word ptr 0x5[BX] 
02F5    8B 4F 03                  MOV         CX,word ptr 0x3[BX] 
02F8    03 4F 07                  ADD         CX,word ptr 0x7[BX] 
02FB    8B 47 03                  MOV         AX,word ptr 0x3[BX] 
02FE    8B 5F 05                  MOV         BX,word ptr 0x5[BX] 
0301    03 46 D8                  ADD         AX,word ptr -0x28[BP] 
0304    03 4E D8                  ADD         CX,word ptr -0x28[BP] 
0307    03 5E DA                  ADD         BX,word ptr -0x26[BP] 
030A    03 56 DA                  ADD         DX,word ptr -0x26[BP] 
030D    3B 46 D0                  CMP         AX,word ptr -0x30[BP] 
0310    7E 03                     JLE         L$21 
0312    89 46 D0                  MOV         word ptr -0x30[BP],AX 
0315                          L$21:
0315    3B 4E D4                  CMP         CX,word ptr -0x2c[BP] 
0318    7D 03                     JGE         L$22 
031A    89 4E D4                  MOV         word ptr -0x2c[BP],CX 
031D                          L$22:
031D    3B 5E D2                  CMP         BX,word ptr -0x2e[BP] 
0320    7E 03                     JLE         L$23 
0322    89 5E D2                  MOV         word ptr -0x2e[BP],BX 
0325                          L$23:
0325    3B 56 D6                  CMP         DX,word ptr -0x2a[BP] 
0328    7D 03                     JGE         L$24 
032A    89 56 D6                  MOV         word ptr -0x2a[BP],DX 
032D                          L$24:
032D    C5 5E CC                  LDS         BX,dword ptr -0x34[BP] 
0330    C5 77 0A                  LDS         SI,dword ptr 0xa[BX] 
0333    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0336    26 FF 77 05               PUSH        word ptr ES:0x5[BX] 
033A    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
033E    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0341    05 14 00                  ADD         AX,0x0014 
0344    FF 76 FA                  PUSH        word ptr -0x6[BP] 
0347    50                        PUSH        AX 
0348    8C D1                     MOV         CX,SS 
034A    8D 5E CC                  LEA         BX,-0x34[BP] 
034D    8B 46 CC                  MOV         AX,word ptr -0x34[BP] 
0350    8B 56 CE                  MOV         DX,word ptr -0x32[BP] 
0353    FF 5C 18                  CALL        dword ptr 0x18[SI] 
0356    E9 6F 02                  JMP         L$34 
0359                          L$25:
0359    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
035C    80 7F 32 06               CMP         byte ptr 0x32[BX],0x06 
0360    75 0E                     JNE         L$26 
0362    36 A1 10 00               MOV         AX,word ptr SS:DataPack far Assets+0x10 
0366    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0369    36 8B 0E 12 00            MOV         CX,word ptr SS:DataPack far Assets+0x12 
036E    EB 0C                     JMP         L$27 
0370                          L$26:
0370    36 A1 0C 00               MOV         AX,word ptr SS:DataPack far Assets+0xc 
0374    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0377    36 8B 0E 0E 00            MOV         CX,word ptr SS:DataPack far Assets+0xe 
037C                          L$27:
037C    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
037F    89 5E F2                  MOV         word ptr -0xe[BP],BX 
0382    89 4E F4                  MOV         word ptr -0xc[BP],CX 
0385    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0388    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
038B    0E                        PUSH        CS 
038C    E8 00 00                  CALL        bool far ImageNode::Data::IsBrokenImageWithoutDimensions() 
038F    84 C0                     TEST        AL,AL 
0391    74 29                     JE          L$28 
0393    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
0396    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
0399    C5 37                     LDS         SI,dword ptr [BX] 
039B    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
039E    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
03A1    89 46 EE                  MOV         word ptr -0x12[BP],AX 
03A4    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
03A7    26 FF 77 05               PUSH        word ptr ES:0x5[BX] 
03AB    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
03AF    51                        PUSH        CX 
03B0    FF 76 F6                  PUSH        word ptr -0xa[BP] 
03B3    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
03B6    8B 4E C8                  MOV         CX,word ptr -0x38[BP] 
03B9    E9 02 FE                  JMP         L$17 
03BC                          L$28:
03BC    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
03BF    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
03C2    C5 37                     LDS         SI,dword ptr [BX] 
03C4    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
03C7    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
03CA    89 46 EE                  MOV         word ptr -0x12[BP],AX 
03CD    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
03D0    88 46 F0                  MOV         byte ptr -0x10[BP],AL 
03D3    C6 46 F1 00               MOV         byte ptr -0xf[BP],0x00 
03D7    FF 76 F0                  PUSH        word ptr -0x10[BP] 
03DA    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
03DD    26 FF 77 07               PUSH        word ptr ES:0x7[BX] 
03E1    26 FF 77 05               PUSH        word ptr ES:0x5[BX] 
03E5    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
03E9    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
03EC    8B 4E C8                  MOV         CX,word ptr -0x38[BP] 
03EF    89 F0                     MOV         AX,SI 
03F1    8C DA                     MOV         DX,DS 
03F3    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
03F6    FF 5D 04                  CALL        dword ptr 0x4[DI] 
03F9    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
03FC    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
03FF    C5 37                     LDS         SI,dword ptr [BX] 
0401    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
0404    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
0407    89 46 EE                  MOV         word ptr -0x12[BP],AX 
040A    FF 76 F0                  PUSH        word ptr -0x10[BP] 
040D    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0410    26 FF 77 07               PUSH        word ptr ES:0x7[BX] 
0414    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
0418    26 03 47 09               ADD         AX,word ptr ES:0x9[BX] 
041C    48                        DEC         AX 
041D    50                        PUSH        AX 
041E    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
0422    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
0425    8B 4E C8                  MOV         CX,word ptr -0x38[BP] 
0428    89 F0                     MOV         AX,SI 
042A    8C DA                     MOV         DX,DS 
042C    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
042F    FF 5D 04                  CALL        dword ptr 0x4[DI] 
0432    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
0435    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
0438    C5 37                     LDS         SI,dword ptr [BX] 
043A    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
043D    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
0440    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0443    FF 76 F0                  PUSH        word ptr -0x10[BP] 
0446    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0449    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
044D    48                        DEC         AX 
044E    48                        DEC         AX 
044F    50                        PUSH        AX 
0450    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
0454    40                        INC         AX 
0455    50                        PUSH        AX 
0456    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
045A    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
045D    8B 4E C8                  MOV         CX,word ptr -0x38[BP] 
0460    89 F0                     MOV         AX,SI 
0462    8C DA                     MOV         DX,DS 
0464    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
0467    FF 5D 08                  CALL        dword ptr 0x8[DI] 
046A    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
046D    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
0470    C5 37                     LDS         SI,dword ptr [BX] 
0472    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
0475    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
0478    89 46 EE                  MOV         word ptr -0x12[BP],AX 
047B    FF 76 F0                  PUSH        word ptr -0x10[BP] 
047E    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0481    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
0485    48                        DEC         AX 
0486    48                        DEC         AX 
0487    50                        PUSH        AX 
0488    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
048C    40                        INC         AX 
048D    50                        PUSH        AX 
048E    26 8B 47 03               MOV         AX,word ptr ES:0x3[BX] 
0492    26 03 47 07               ADD         AX,word ptr ES:0x7[BX] 
0496    48                        DEC         AX 
0497    50                        PUSH        AX 
0498    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
049B    8B 4E C8                  MOV         CX,word ptr -0x38[BP] 
049E    89 F0                     MOV         AX,SI 
04A0    8C DA                     MOV         DX,DS 
04A2    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
04A5    FF 5D 08                  CALL        dword ptr 0x8[DI] 
04A8    B9 08 00                  MOV         CX,0x0008 
04AB    16                        PUSH        SS 
04AC    07                        POP         ES 
04AD    8D 7E DC                  LEA         DI,-0x24[BP] 
04B0    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
04B3    8B 76 CA                  MOV         SI,word ptr -0x36[BP] 
04B6    F3 A5                     REP MOVSW   
04B8    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
04BB    8B 5F 05                  MOV         BX,word ptr 0x5[BX] 
04BE    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
04C1    03 5C 09                  ADD         BX,word ptr 0x9[SI] 
04C4    8B 44 03                  MOV         AX,word ptr 0x3[SI] 
04C7    03 44 07                  ADD         AX,word ptr 0x7[SI] 
04CA    8B 74 05                  MOV         SI,word ptr 0x5[SI] 
04CD    46                        INC         SI 
04CE    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
04D1    8B 4D 03                  MOV         CX,word ptr 0x3[DI] 
04D4    41                        INC         CX 
04D5    48                        DEC         AX 
04D6    8D 7F FF                  LEA         DI,-0x1[BX] 
04D9    03 4E E8                  ADD         CX,word ptr -0x18[BP] 
04DC    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
04DF    01 C2                     ADD         DX,AX 
04E1    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
04E4    01 F3                     ADD         BX,SI 
04E6    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
04E9    01 F8                     ADD         AX,DI 
04EB    3B 4E E0                  CMP         CX,word ptr -0x20[BP] 
04EE    7E 03                     JLE         L$29 
04F0    89 4E E0                  MOV         word ptr -0x20[BP],CX 
04F3                          L$29:
04F3    3B 56 E4                  CMP         DX,word ptr -0x1c[BP] 
04F6    7D 03                     JGE         L$30 
04F8    89 56 E4                  MOV         word ptr -0x1c[BP],DX 
04FB                          L$30:
04FB    3B 5E E2                  CMP         BX,word ptr -0x1e[BP] 
04FE    7E 03                     JLE         L$31 
0500    89 5E E2                  MOV         word ptr -0x1e[BP],BX 
0503                          L$31:
0503    3B 46 E6                  CMP         AX,word ptr -0x1a[BP] 
0506    7D 03                     JGE         L$32 
0508    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
050B                          L$32:
050B    C5 5E DC                  LDS         BX,dword ptr -0x24[BP] 
050E    C5 77 0A                  LDS         SI,dword ptr 0xa[BX] 
0511    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0514    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
0518    40                        INC         AX 
0519    40                        INC         AX 
051A    50                        PUSH        AX 
051B    26 8B 47 03               MOV         AX,word ptr ES:0x3[BX] 
051F    40                        INC         AX 
0520    40                        INC         AX 
0521    50                        PUSH        AX 
0522    FF 76 F4                  PUSH        word ptr -0xc[BP] 
0525    FF 76 F2                  PUSH        word ptr -0xe[BP] 
0528    8C D1                     MOV         CX,SS 
052A    8D 5E DC                  LEA         BX,-0x24[BP] 
052D    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
0530    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
0533    FF 5C 18                  CALL        dword ptr 0x18[SI] 
0536    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0539    8B 57 2E                  MOV         DX,word ptr 0x2e[BX] 
053C    8B 47 30                  MOV         AX,word ptr 0x30[BX] 
053F    85 C0                     TEST        AX,AX 
0541    75 07                     JNE         L$33 
0543    85 D2                     TEST        DX,DX 
0545    75 03                     JNE         L$33 
0547    E9 7E 00                  JMP         L$34 
054A                          L$33:
054A    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
054D    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0550    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
0555    89 C1                     MOV         CX,AX 
0557    89 56 F0                  MOV         word ptr -0x10[BP],DX 
055A    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
055F    8A 87 43 02               MOV         AL,byte ptr 0x243[BX] 
0563    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
0566    8B 7E DC                  MOV         DI,word ptr -0x24[BP] 
0569    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
056C    89 46 EC                  MOV         word ptr -0x14[BP],AX 
056F    8E D8                     MOV         DS,AX 
0571    89 FB                     MOV         BX,DI 
0573    8B 77 0A                  MOV         SI,word ptr 0xa[BX] 
0576    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
0579    89 46 EE                  MOV         word ptr -0x12[BP],AX 
057C    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
057F    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0582    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
0587    89 C3                     MOV         BX,AX 
0589    8E DA                     MOV         DS,DX 
058B    8A 07                     MOV         AL,byte ptr [BX] 
058D    34 80                     XOR         AL,0x80 
058F    04 80                     ADD         AL,0x80 
0591    98                        CBW         
0592    50                        PUSH        AX 
0593    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
0596    30 E4                     XOR         AH,AH 
0598    50                        PUSH        AX 
0599    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
059C    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
059F    40                        INC         AX 
05A0    40                        INC         AX 
05A1    50                        PUSH        AX 
05A2    8B 47 03                  MOV         AX,word ptr 0x3[BX] 
05A5    C5 5E F2                  LDS         BX,dword ptr -0xe[BP] 
05A8    03 07                     ADD         AX,word ptr [BX] 
05AA    05 04 00                  ADD         AX,0x0004 
05AD    50                        PUSH        AX 
05AE    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
05B1    FF 77 30                  PUSH        word ptr 0x30[BX] 
05B4    FF 77 2E                  PUSH        word ptr 0x2e[BX] 
05B7    FF 76 F0                  PUSH        word ptr -0x10[BP] 
05BA    51                        PUSH        CX 
05BB    8C D1                     MOV         CX,SS 
05BD    8D 5E DC                  LEA         BX,-0x24[BP] 
05C0    89 F8                     MOV         AX,DI 
05C2    C5 56 EC                  LDS         DX,dword ptr -0x14[BP] 
05C5    FF 5C 14                  CALL        dword ptr 0x14[SI] 
05C8                          L$34:
05C8    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
05CD    81 C3 22 1D               ADD         BX,0x1d22 
05D1    8B 87 18 02               MOV         AX,word ptr 0x218[BX] 
05D5    8B 8F 1A 02               MOV         CX,word ptr 0x21a[BX] 
05D9    85 C9                     TEST        CX,CX 
05DB    75 04                     JNE         L$35 
05DD    85 C0                     TEST        AX,AX 
05DF    74 45                     JE          L$36 
05E1                          L$35:
05E1    89 C3                     MOV         BX,AX 
05E3    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
05E6    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
05E9    9A 00 00 00 00            CALL        bool far Node::IsChildOf( Node far * ) 
05EE    84 C0                     TEST        AL,AL 
05F0    74 34                     JE          L$36 
05F2    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
05F5    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
05F8    C5 37                     LDS         SI,dword ptr [BX] 
05FA    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
05FD    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
0600    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0603    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0606    26 FF 77 09               PUSH        word ptr ES:0x9[BX] 
060A    26 FF 77 07               PUSH        word ptr ES:0x7[BX] 
060E    26 FF 77 05               PUSH        word ptr ES:0x5[BX] 
0612    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
0616    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
0619    8B 4E C8                  MOV         CX,word ptr -0x38[BP] 
061C    89 F0                     MOV         AX,SI 
061E    8C DA                     MOV         DX,DS 
0620    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
0623    FF 5D 10                  CALL        dword ptr 0x10[DI] 
0626                          L$36:
0626    89 EC                     MOV         SP,BP 
0628    5D                        POP         BP 
0629    5F                        POP         DI 
062A                          L$37:
062A    5E                        POP         SI 
062B    CA 04 00                  RETF        0x0004 

Routine Size: 1227 bytes,    Routine Base: ImgNode_TEXT + 0163

062E                          bool far ImageNode::Data::IsBrokenImageWithoutDimensions():
062E    53                        PUSH        BX 
062F    56                        PUSH        SI 
0630    89 C3                     MOV         BX,AX 
0632    8E DA                     MOV         DS,DX 
0634    80 7F 32 06               CMP         byte ptr 0x32[BX],0x06 
0638    75 1B                     JNE         L$38 
063A    36 C4 36 10 00            LES         SI,dword ptr SS:DataPack far Assets+0x10 
063F    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
0642    26 3B 04                  CMP         AX,word ptr ES:[SI] 
0645    75 0E                     JNE         L$38 
0647    8B 47 16                  MOV         AX,word ptr 0x16[BX] 
064A    26 3B 44 02               CMP         AX,word ptr ES:0x2[SI] 
064E    75 05                     JNE         L$38 
0650    B0 01                     MOV         AL,0x01 
0652    5E                        POP         SI 
0653    5B                        POP         BX 
0654    CB                        RETF        
0655                          L$38:
0655    30 C0                     XOR         AL,AL 
0657    5E                        POP         SI 
0658    5B                        POP         BX 
0659    CB                        RETF        

Routine Size: 44 bytes,    Routine Base: ImgNode_TEXT + 062E

065A                          ImageNode::Data far * far ImageNode::Construct( Allocator far & ):
065A    EA 00 00 00 00            JMP         ImageNode::Data far * far Allocator::Alloc<ImageNode::Data far >() 

Routine Size: 5 bytes,    Routine Base: ImgNode_TEXT + 065A

065F                          void far ImageNode::BeginLayoutContext( Layout far &, Node far * ):
065F    56                        PUSH        SI 
0660    57                        PUSH        DI 
0661    55                        PUSH        BP 
0662    89 E5                     MOV         BP,SP 
0664    50                        PUSH        AX 
0665    53                        PUSH        BX 
0666    C5 76 0A                  LDS         SI,dword ptr 0xa[BP] 
0669    89 F7                     MOV         DI,SI 
066B    8C 5E FE                  MOV         word ptr -0x2[BP],DS 
066E    8A 44 32                  MOV         AL,byte ptr 0x32[SI] 
0671    3C 04                     CMP         AL,0x04 
0673    74 B1                     JE          L$36 
0675    3C 05                     CMP         AL,0x05 
0677    74 AD                     JE          L$36 
0679    3C 06                     CMP         AL,0x06 
067B    74 A9                     JE          L$36 
067D    8D 5C 34                  LEA         BX,0x34[SI] 
0680    83 3F 00                  CMP         word ptr [BX],0x0000 
0683    74 1C                     JE          L$39 
0685    8B 5C 34                  MOV         BX,word ptr 0x34[SI] 
0688    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
068B    89 CA                     MOV         DX,CX 
068D    9A 00 00 00 00            CALL        int far Layout::CalculateWidth( ExplicitDimension ) 
0692    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0695    89 44 14                  MOV         word ptr 0x14[SI],AX 
0698    85 C0                     TEST        AX,AX 
069A    77 05                     JA          L$39 
069C    C7 44 14 01 00            MOV         word ptr 0x14[SI],0x0001 
06A1                          L$39:
06A1    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
06A4    8D 5D 36                  LEA         BX,0x36[DI] 
06A7    83 3F 00                  CMP         word ptr [BX],0x0000 
06AA    75 03                     JNE         L$41 
06AC                          L$40:
06AC    E9 77 FF                  JMP         L$36 
06AF                          L$41:
06AF    8B 5D 36                  MOV         BX,word ptr 0x36[DI] 
06B2    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
06B5    89 CA                     MOV         DX,CX 
06B7    9A 00 00 00 00            CALL        int far Layout::CalculateHeight( ExplicitDimension ) 
06BC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
06BF    89 45 16                  MOV         word ptr 0x16[DI],AX 
06C2    85 C0                     TEST        AX,AX 
06C4    77 E6                     JA          L$40 
06C6    C7 45 16 01 00            MOV         word ptr 0x16[DI],0x0001 
06CB    EB DF                     JMP         L$40 

Routine Size: 110 bytes,    Routine Base: ImgNode_TEXT + 065F

06CD                          void far ImageNode::GenerateLayout( Layout far &, Node far * ):
06CD    56                        PUSH        SI 
06CE    57                        PUSH        DI 
06CF    55                        PUSH        BP 
06D0    89 E5                     MOV         BP,SP 
06D2    83 EC 0A                  SUB         SP,0x000a 
06D5    89 DF                     MOV         DI,BX 
06D7    89 4E FE                  MOV         word ptr -0x2[BP],CX 
06DA    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
06DD    89 76 FC                  MOV         word ptr -0x4[BP],SI 
06E0    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
06E3    8A 44 32                  MOV         AL,byte ptr 0x32[SI] 
06E6    3C 04                     CMP         AL,0x04 
06E8    74 54                     JE          L$42 
06EA    3C 05                     CMP         AL,0x05 
06EC    74 50                     JE          L$42 
06EE    3C 06                     CMP         AL,0x06 
06F0    74 4C                     JE          L$42 
06F2    8E C1                     MOV         ES,CX 
06F4    83 C3 2C                  ADD         BX,0x002c 
06F7    26 C4 17                  LES         DX,dword ptr ES:[BX] 
06FA    89 D3                     MOV         BX,DX 
06FC    26 8B 47 02               MOV         AX,word ptr ES:0x2[BX] 
0700    26 2B 07                  SUB         AX,word ptr ES:[BX] 
0703    3B 44 14                  CMP         AX,word ptr 0x14[SI] 
0706    73 36                     JAE         L$42 
0708    8B 54 14                  MOV         DX,word ptr 0x14[SI] 
070B    89 56 FA                  MOV         word ptr -0x6[BP],DX 
070E    89 44 14                  MOV         word ptr 0x14[SI],AX 
0711    8B 44 16                  MOV         AX,word ptr 0x16[SI] 
0714    8B 5C 14                  MOV         BX,word ptr 0x14[SI] 
0717    31 D2                     XOR         DX,DX 
0719    31 C9                     XOR         CX,CX 
071B    9A 00 00 00 00            CALL        __I4M 
0720    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0723    89 D1                     MOV         CX,DX 
0725    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0728    99                        CWD         
0729    89 C3                     MOV         BX,AX 
072B    89 56 F8                  MOV         word ptr -0x8[BP],DX 
072E    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0731    89 CA                     MOV         DX,CX 
0733    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
0736    9A 00 00 00 00            CALL        __I4D 
073B    89 44 16                  MOV         word ptr 0x16[SI],AX 
073E                          L$42:
073E    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0741    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
0744    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
0747    26 89 44 07               MOV         word ptr ES:0x7[SI],AX 
074B    8B 47 16                  MOV         AX,word ptr 0x16[BX] 
074E    06                        PUSH        ES 
074F    1F                        POP         DS 
0750    89 44 09                  MOV         word ptr 0x9[SI],AX 
0753    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0756    8D 5D 2C                  LEA         BX,0x2c[DI] 
0759    C4 07                     LES         AX,dword ptr [BX] 
075B    8D 5D 14                  LEA         BX,0x14[DI] 
075E    C5 17                     LDS         DX,dword ptr [BX] 
0760    89 C3                     MOV         BX,AX 
0762    26 8B 47 02               MOV         AX,word ptr ES:0x2[BX] 
0766    89 D3                     MOV         BX,DX 
0768    2B 07                     SUB         AX,word ptr [BX] 
076A    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
076D    3B 44 07                  CMP         AX,word ptr 0x7[SI] 
0770    7D 0A                     JGE         L$43 
0772    89 F8                     MOV         AX,DI 
0774    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0777    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
077C                          L$43:
077C    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
077F    8B 4C 09                  MOV         CX,word ptr 0x9[SI] 
0782    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0785    8D 5D 14                  LEA         BX,0x14[DI] 
0788    C5 07                     LDS         AX,dword ptr [BX] 
078A    89 C3                     MOV         BX,AX 
078C    8B 17                     MOV         DX,word ptr [BX] 
078E    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0791    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0794    8B 5D 28                  MOV         BX,word ptr 0x28[DI] 
0797    29 CB                     SUB         BX,CX 
0799    01 D8                     ADD         AX,BX 
079B    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
079E    89 54 03                  MOV         word ptr 0x3[SI],DX 
07A1    89 44 05                  MOV         word ptr 0x5[SI],AX 
07A4    FF 74 09                  PUSH        word ptr 0x9[SI] 
07A7    FF 74 07                  PUSH        word ptr 0x7[SI] 
07AA    89 F3                     MOV         BX,SI 
07AC    8C D9                     MOV         CX,DS 
07AE    89 F8                     MOV         AX,DI 
07B0    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
07B3    9A 00 00 00 00            CALL        void far Layout::ProgressCursor( Node far *, int, int ) 
07B8    E9 6B FE                  JMP         L$36 

Routine Size: 238 bytes,    Routine Base: ImgNode_TEXT + 06CD

07BB                          void far ImageNode::LoadContent( Node far *, LoadTask far & ):
07BB    56                        PUSH        SI 
07BC    57                        PUSH        DI 
07BD    55                        PUSH        BP 
07BE    89 E5                     MOV         BP,SP 
07C0    83 EC 50                  SUB         SP,0x0050 
07C3    89 C7                     MOV         DI,AX 
07C5    89 56 D6                  MOV         word ptr -0x2a[BP],DX 
07C8    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
07CC    24 01                     AND         AL,0x01 
07CE    75 03                     JNE         L$45 
07D0                          L$44:
07D0    E9 53 FE                  JMP         L$36 
07D3                          L$45:
07D3    89 5E E8                  MOV         word ptr -0x18[BP],BX 
07D6    89 4E F6                  MOV         word ptr -0xa[BP],CX 
07D9    85 C9                     TEST        CX,CX 
07DB    75 04                     JNE         L$46 
07DD    85 DB                     TEST        BX,BX 
07DF    74 EF                     JE          L$44 
07E1                          L$46:
07E1    8E D9                     MOV         DS,CX 
07E3    8A 47 32                  MOV         AL,byte ptr 0x32[BX] 
07E6    3C 06                     CMP         AL,0x06 
07E8    74 E6                     JE          L$44 
07EA    3C 05                     CMP         AL,0x05 
07EC    74 E2                     JE          L$44 
07EE    89 D8                     MOV         AX,BX 
07F0    89 CA                     MOV         DX,CX 
07F2    E8 00 00                  CALL        bool far TryReuseImageContent( Node far * ) 
07F5    84 C0                     TEST        AL,AL 
07F7    75 D7                     JNE         L$44 
07F9    8E D9                     MOV         DS,CX 
07FB    83 7F 14 00               CMP         word ptr 0x14[BX],0x0000 
07FF    76 11                     JBE         L$47 
0801    83 7F 16 00               CMP         word ptr 0x16[BX],0x0000 
0805    76 0B                     JBE         L$47 
0807    36 C5 36 00 00            LDS         SI,dword ptr SS:App far * far App::app 
080C    80 7C 40 00               CMP         byte ptr 0x40[SI],0x00 
0810    74 BE                     JE          L$44 
0812                          L$47:
0812    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0815    8B 76 E8                  MOV         SI,word ptr -0x18[BP] 
0818    8B 54 2A                  MOV         DX,word ptr 0x2a[SI] 
081B    8B 44 2C                  MOV         AX,word ptr 0x2c[SI] 
081E    85 C0                     TEST        AX,AX 
0820    75 0F                     JNE         L$48 
0822    85 D2                     TEST        DX,DX 
0824    75 0B                     JNE         L$48 
0826    89 F8                     MOV         AX,DI 
0828    8B 56 D6                  MOV         DX,word ptr -0x2a[BP] 
082B    0E                        PUSH        CS 
082C    E8 00 00                  CALL        void far ImageNode::ImageLoadError( Node far * ) 
082F    EB 9F                     JMP         L$44 
0831                          L$48:
0831    89 F3                     MOV         BX,SI 
0833    83 7F 14 00               CMP         word ptr 0x14[BX],0x0000 
0837    76 1E                     JBE         L$49 
0839    83 7F 16 00               CMP         word ptr 0x16[BX],0x0000 
083D    76 18                     JBE         L$49 
083F    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
0843    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
0848    05 E0 1F                  ADD         AX,0x1fe0 
084B    9A 00 00 00 00            CALL        bool far LoadTask::HasContent() 
0850    84 C0                     TEST        AL,AL 
0852    74 03                     JE          L$49 
0854    E9 CF FD                  JMP         L$36 
0857                          L$49:
0857    31 C0                     XOR         AX,AX 
0859    50                        PUSH        AX 
085A    50                        PUSH        AX 
085B    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
085F    36 8B 3E 02 00            MOV         DI,word ptr SS:App far * far App::app+0x2 
0864    05 42 00                  ADD         AX,0x0042 
0867    89 46 FE                  MOV         word ptr -0x2[BP],AX 
086A    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
086D    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
0870    8B 77 2A                  MOV         SI,word ptr 0x2a[BX] 
0873    8B 47 2C                  MOV         AX,word ptr 0x2c[BX] 
0876    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
0879    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
087F    75 0C                     JNE         L$50 
0881    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
0887    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
088D                          L$50:
088D    BB 00 00                  MOV         BX,offset L$209 
0890    B9 00 00                  MOV         CX,ImgNode_DATA2 
0893    89 F0                     MOV         AX,SI 
0895    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
0898    9A 00 00 00 00            CALL        strstr_ 
089D    89 C1                     MOV         CX,AX 
089F    85 D2                     TEST        DX,DX 
08A1    75 04                     JNE         L$51 
08A3    85 C0                     TEST        AX,AX 
08A5    74 64                     JE          L$58 
08A7                          L$51:
08A7    BB 3F 00                  MOV         BX,0x003f 
08AA    89 F0                     MOV         AX,SI 
08AC    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
08AF    9A 00 00 00 00            CALL        strchr_ 
08B4    85 D2                     TEST        DX,DX 
08B6    75 04                     JNE         L$52 
08B8    85 C0                     TEST        AX,AX 
08BA    74 04                     JE          L$53 
08BC                          L$52:
08BC    39 C1                     CMP         CX,AX 
08BE    73 4B                     JAE         L$58 
08C0                          L$53:
08C0    89 F3                     MOV         BX,SI 
08C2    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
08C5    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
08C8    8C D2                     MOV         DX,SS 
08CA    9A 00 00 00 00            CALL        strcpy_ 
08CF    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
08D2    16                        PUSH        SS 
08D3    1F                        POP         DS 
08D4    EB 01                     JMP         L$55 
08D6                          L$54:
08D6    43                        INC         BX 
08D7                          L$55:
08D7    8A 07                     MOV         AL,byte ptr [BX] 
08D9    84 C0                     TEST        AL,AL 
08DB    74 09                     JE          L$56 
08DD    3C 5C                     CMP         AL,0x5c 
08DF    75 F5                     JNE         L$54 
08E1    C6 07 2F                  MOV         byte ptr [BX],0x2f 
08E4    EB F0                     JMP         L$54 
08E6                          L$56:
08E6    BB 04 00                  MOV         BX,offset L$210 
08E9    B9 00 00                  MOV         CX,ImgNode_DATA2 
08EC    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
08EF    8C D2                     MOV         DX,SS 
08F1    9A 00 00 00 00            CALL        strstr_ 
08F6    85 D2                     TEST        DX,DX 
08F8    75 04                     JNE         L$57 
08FA    85 C0                     TEST        AX,AX 
08FC    74 10                     JE          L$59 
08FE                          L$57:
08FE    89 C3                     MOV         BX,AX 
0900    43                        INC         BX 
0901    43                        INC         BX 
0902    89 D1                     MOV         CX,DX 
0904    9A 00 00 00 00            CALL        strcpy_ 
0909    EB DB                     JMP         L$56 
090B                          L$58:
090B    E9 51 01                  JMP         L$77 
090E                          L$59:
090E    BB 08 00                  MOV         BX,offset L$211 
0911    B9 00 00                  MOV         CX,ImgNode_DATA2 
0914    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0917    8C D2                     MOV         DX,SS 
0919    9A 00 00 00 00            CALL        strstr_ 
091E    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0921    89 D7                     MOV         DI,DX 
0923    BB 0D 00                  MOV         BX,offset L$212 
0926    B9 00 00                  MOV         CX,ImgNode_DATA2 
0929    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
092C    8C D2                     MOV         DX,SS 
092E    9A 00 00 00 00            CALL        strstr_ 
0933    89 C6                     MOV         SI,AX 
0935    89 46 DA                  MOV         word ptr -0x26[BP],AX 
0938    85 D2                     TEST        DX,DX 
093A    75 04                     JNE         L$60 
093C    85 C0                     TEST        AX,AX 
093E    74 06                     JE          L$61 
0940                          L$60:
0940    83 C6 03                  ADD         SI,0x0003 
0943    89 76 DA                  MOV         word ptr -0x26[BP],SI 
0946                          L$61:
0946    85 FF                     TEST        DI,DI 
0948    75 06                     JNE         L$62 
094A    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
094E    74 24                     JE          L$64 
0950                          L$62:
0950    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0953    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0956    76 1C                     JBE         L$64 
0958    89 7E F0                  MOV         word ptr -0x10[BP],DI 
095B    89 C6                     MOV         SI,AX 
095D    4E                        DEC         SI 
095E    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0961                          L$63:
0961    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0965    76 0F                     JBE         L$65 
0967    80 3C 2F                  CMP         byte ptr [SI],0x2f 
096A    74 0A                     JE          L$65 
096C    3B 76 DA                  CMP         SI,word ptr -0x26[BP] 
096F    76 05                     JBE         L$65 
0971    4E                        DEC         SI 
0972    EB ED                     JMP         L$63 
0974                          L$64:
0974    EB 6A                     JMP         L$69 
0976                          L$65:
0976    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0979    80 3C 2F                  CMP         byte ptr [SI],0x2f 
097C    75 06                     JNE         L$66 
097E    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0982    77 33                     JA          L$68 
0984                          L$66:
0984    85 FF                     TEST        DI,DI 
0986    75 06                     JNE         L$67 
0988    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
098C    74 52                     JE          L$69 
098E                          L$67:
098E    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0991    83 C3 03                  ADD         BX,0x0003 
0994    89 F9                     MOV         CX,DI 
0996    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0999    89 FA                     MOV         DX,DI 
099B    9A 00 00 00 00            CALL        strcpy_ 
09A0    BB 16 00                  MOV         BX,offset L$214 
09A3    B9 00 00                  MOV         CX,ImgNode_DATA2 
09A6    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
09A9    8C D2                     MOV         DX,SS 
09AB    9A 00 00 00 00            CALL        strstr_ 
09B0    89 46 F8                  MOV         word ptr -0x8[BP],AX 
09B3    89 D7                     MOV         DI,DX 
09B5    EB CD                     JMP         L$66 
09B7                          L$68:
09B7    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
09BA    83 C3 03                  ADD         BX,0x0003 
09BD    89 F9                     MOV         CX,DI 
09BF    89 F0                     MOV         AX,SI 
09C1    8C DA                     MOV         DX,DS 
09C3    9A 00 00 00 00            CALL        strcpy_ 
09C8    BB 11 00                  MOV         BX,offset L$213 
09CB    B9 00 00                  MOV         CX,ImgNode_DATA2 
09CE    89 F0                     MOV         AX,SI 
09D0    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
09D3    9A 00 00 00 00            CALL        strstr_ 
09D8    89 46 F8                  MOV         word ptr -0x8[BP],AX 
09DB    89 D7                     MOV         DI,DX 
09DD    E9 66 FF                  JMP         L$61 
09E0                          L$69:
09E0    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
09E3    8C 56 C8                  MOV         word ptr -0x38[BP],SS 
09E6    16                        PUSH        SS 
09E7    07                        POP         ES 
09E8    EB 01                     JMP         L$71 
09EA                          L$70:
09EA    43                        INC         BX 
09EB                          L$71:
09EB    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
09EE    80 3F 00                  CMP         byte ptr [BX],0x00 
09F1    74 49                     JE          L$75 
09F3    89 5E D4                  MOV         word ptr -0x2c[BP],BX 
09F6    8C D9                     MOV         CX,DS 
09F8    8D 7E C2                  LEA         DI,-0x3e[BP] 
09FB    16                        PUSH        SS 
09FC    1F                        POP         DS 
09FD    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
0A00    A5                        MOVSW       
0A01    A5                        MOVSW       
0A02    A4                        MOVSB       
0A03    8E D9                     MOV         DS,CX 
0A05    80 3F 26                  CMP         byte ptr [BX],0x26 
0A08    75 E0                     JNE         L$70 
0A0A    31 F6                     XOR         SI,SI 
0A0C    8E D9                     MOV         DS,CX 
0A0E    EB 0F                     JMP         L$74 
0A10                          L$72:
0A10    30 E4                     XOR         AH,AH 
0A12    89 C2                     MOV         DX,AX 
0A14                          L$73:
0A14    3A 52 C2                  CMP         DL,byte ptr -0x3e[BP+SI] 
0A17    75 D1                     JNE         L$70 
0A19    46                        INC         SI 
0A1A    83 FE 04                  CMP         SI,0x0004 
0A1D    7D 20                     JGE         L$76 
0A1F                          L$74:
0A1F    8B 7E D4                  MOV         DI,word ptr -0x2c[BP] 
0A22    01 F7                     ADD         DI,SI 
0A24    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
0A27    84 C0                     TEST        AL,AL 
0A29    74 BF                     JE          L$70 
0A2B    3C 41                     CMP         AL,0x41 
0A2D    72 E1                     JB          L$72 
0A2F    3C 5A                     CMP         AL,0x5a 
0A31    77 DD                     JA          L$72 
0A33    30 E4                     XOR         AH,AH 
0A35    89 C2                     MOV         DX,AX 
0A37    83 C2 20                  ADD         DX,0x0020 
0A3A    EB D8                     JMP         L$73 
0A3C                          L$75:
0A3C    E9 B1 06                  JMP         L$172 
0A3F                          L$76:
0A3F    8D 4F 05                  LEA         CX,0x5[BX] 
0A42    89 C8                     MOV         AX,CX 
0A44    8B 56 C8                  MOV         DX,word ptr -0x38[BP] 
0A47    9A 00 00 00 00            CALL        strlen_ 
0A4C    40                        INC         AX 
0A4D    50                        PUSH        AX 
0A4E    8D 47 01                  LEA         AX,0x1[BX] 
0A51    89 CB                     MOV         BX,CX 
0A53    8B 4E C8                  MOV         CX,word ptr -0x38[BP] 
0A56    89 CA                     MOV         DX,CX 
0A58    9A 00 00 00 00            CALL        memmove_ 
0A5D    EB 81                     JMP         L$69 
0A5F                          L$77:
0A5F    BB 1B 00                  MOV         BX,offset L$215 
0A62    B9 00 00                  MOV         CX,ImgNode_DATA2 
0A65    89 F0                     MOV         AX,SI 
0A67    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
0A6A    9A 00 00 00 00            CALL        strstr_ 
0A6F    3B 56 E4                  CMP         DX,word ptr -0x1c[BP] 
0A72    75 5F                     JNE         L$82 
0A74    39 F0                     CMP         AX,SI 
0A76    75 5B                     JNE         L$82 
0A78    BB 1E 00                  MOV         BX,offset L$216 
0A7B    B9 00 00                  MOV         CX,ImgNode_DATA2 
0A7E    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A81    8C D2                     MOV         DX,SS 
0A83    9A 00 00 00 00            CALL        strcpy_ 
0A88    89 F3                     MOV         BX,SI 
0A8A    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
0A8D    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
0A90    8C D2                     MOV         DX,SS 
0A92    9A 00 00 00 00            CALL        strcpy_ 
0A97    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A9A    16                        PUSH        SS 
0A9B    1F                        POP         DS 
0A9C    EB 01                     JMP         L$79 
0A9E                          L$78:
0A9E    43                        INC         BX 
0A9F                          L$79:
0A9F    8A 07                     MOV         AL,byte ptr [BX] 
0AA1    84 C0                     TEST        AL,AL 
0AA3    74 09                     JE          L$80 
0AA5    3C 5C                     CMP         AL,0x5c 
0AA7    75 F5                     JNE         L$78 
0AA9    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0AAC    EB F0                     JMP         L$78 
0AAE                          L$80:
0AAE    BB 04 00                  MOV         BX,offset L$210 
0AB1    B9 00 00                  MOV         CX,ImgNode_DATA2 
0AB4    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0AB7    8C D2                     MOV         DX,SS 
0AB9    9A 00 00 00 00            CALL        strstr_ 
0ABE    85 D2                     TEST        DX,DX 
0AC0    75 04                     JNE         L$81 
0AC2    85 C0                     TEST        AX,AX 
0AC4    74 10                     JE          L$83 
0AC6                          L$81:
0AC6    89 C3                     MOV         BX,AX 
0AC8    43                        INC         BX 
0AC9    43                        INC         BX 
0ACA    89 D1                     MOV         CX,DX 
0ACC    9A 00 00 00 00            CALL        strcpy_ 
0AD1    EB DB                     JMP         L$80 
0AD3                          L$82:
0AD3    E9 51 01                  JMP         L$101 
0AD6                          L$83:
0AD6    BB 08 00                  MOV         BX,offset L$211 
0AD9    B9 00 00                  MOV         CX,ImgNode_DATA2 
0ADC    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0ADF    8C D2                     MOV         DX,SS 
0AE1    9A 00 00 00 00            CALL        strstr_ 
0AE6    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0AE9    89 D7                     MOV         DI,DX 
0AEB    BB 0D 00                  MOV         BX,offset L$212 
0AEE    B9 00 00                  MOV         CX,ImgNode_DATA2 
0AF1    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0AF4    8C D2                     MOV         DX,SS 
0AF6    9A 00 00 00 00            CALL        strstr_ 
0AFB    89 C6                     MOV         SI,AX 
0AFD    89 46 D8                  MOV         word ptr -0x28[BP],AX 
0B00    85 D2                     TEST        DX,DX 
0B02    75 04                     JNE         L$84 
0B04    85 C0                     TEST        AX,AX 
0B06    74 06                     JE          L$85 
0B08                          L$84:
0B08    83 C6 03                  ADD         SI,0x0003 
0B0B    89 76 D8                  MOV         word ptr -0x28[BP],SI 
0B0E                          L$85:
0B0E    85 FF                     TEST        DI,DI 
0B10    75 06                     JNE         L$86 
0B12    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
0B16    74 24                     JE          L$88 
0B18                          L$86:
0B18    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0B1B    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B1E    76 1C                     JBE         L$88 
0B20    89 7E EE                  MOV         word ptr -0x12[BP],DI 
0B23    89 C6                     MOV         SI,AX 
0B25    4E                        DEC         SI 
0B26    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
0B29                          L$87:
0B29    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B2D    76 0F                     JBE         L$89 
0B2F    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0B32    74 0A                     JE          L$89 
0B34    3B 76 D8                  CMP         SI,word ptr -0x28[BP] 
0B37    76 05                     JBE         L$89 
0B39    4E                        DEC         SI 
0B3A    EB ED                     JMP         L$87 
0B3C                          L$88:
0B3C    EB 6A                     JMP         L$93 
0B3E                          L$89:
0B3E    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
0B41    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0B44    75 06                     JNE         L$90 
0B46    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B4A    77 33                     JA          L$92 
0B4C                          L$90:
0B4C    85 FF                     TEST        DI,DI 
0B4E    75 06                     JNE         L$91 
0B50    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
0B54    74 52                     JE          L$93 
0B56                          L$91:
0B56    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0B59    83 C3 03                  ADD         BX,0x0003 
0B5C    89 F9                     MOV         CX,DI 
0B5E    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0B61    89 FA                     MOV         DX,DI 
0B63    9A 00 00 00 00            CALL        strcpy_ 
0B68    BB 16 00                  MOV         BX,offset L$214 
0B6B    B9 00 00                  MOV         CX,ImgNode_DATA2 
0B6E    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B71    8C D2                     MOV         DX,SS 
0B73    9A 00 00 00 00            CALL        strstr_ 
0B78    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0B7B    89 D7                     MOV         DI,DX 
0B7D    EB CD                     JMP         L$90 
0B7F                          L$92:
0B7F    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0B82    83 C3 03                  ADD         BX,0x0003 
0B85    89 F9                     MOV         CX,DI 
0B87    89 F0                     MOV         AX,SI 
0B89    8C DA                     MOV         DX,DS 
0B8B    9A 00 00 00 00            CALL        strcpy_ 
0B90    BB 11 00                  MOV         BX,offset L$213 
0B93    B9 00 00                  MOV         CX,ImgNode_DATA2 
0B96    89 F0                     MOV         AX,SI 
0B98    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
0B9B    9A 00 00 00 00            CALL        strstr_ 
0BA0    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0BA3    89 D7                     MOV         DI,DX 
0BA5    E9 66 FF                  JMP         L$85 
0BA8                          L$93:
0BA8    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0BAB    8C 56 CA                  MOV         word ptr -0x36[BP],SS 
0BAE    16                        PUSH        SS 
0BAF    07                        POP         ES 
0BB0    EB 01                     JMP         L$95 
0BB2                          L$94:
0BB2    43                        INC         BX 
0BB3                          L$95:
0BB3    8E 5E CA                  MOV         DS,word ptr -0x36[BP] 
0BB6    80 3F 00                  CMP         byte ptr [BX],0x00 
0BB9    74 49                     JE          L$99 
0BBB    89 5E CE                  MOV         word ptr -0x32[BP],BX 
0BBE    8C D9                     MOV         CX,DS 
0BC0    8D 7E B0                  LEA         DI,-0x50[BP] 
0BC3    16                        PUSH        SS 
0BC4    1F                        POP         DS 
0BC5    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
0BC8    A5                        MOVSW       
0BC9    A5                        MOVSW       
0BCA    A4                        MOVSB       
0BCB    8E D9                     MOV         DS,CX 
0BCD    80 3F 26                  CMP         byte ptr [BX],0x26 
0BD0    75 E0                     JNE         L$94 
0BD2    31 F6                     XOR         SI,SI 
0BD4    8E D9                     MOV         DS,CX 
0BD6    EB 0F                     JMP         L$98 
0BD8                          L$96:
0BD8    30 E4                     XOR         AH,AH 
0BDA    89 C2                     MOV         DX,AX 
0BDC                          L$97:
0BDC    3A 52 B0                  CMP         DL,byte ptr -0x50[BP+SI] 
0BDF    75 D1                     JNE         L$94 
0BE1    46                        INC         SI 
0BE2    83 FE 04                  CMP         SI,0x0004 
0BE5    7D 20                     JGE         L$100 
0BE7                          L$98:
0BE7    8B 7E CE                  MOV         DI,word ptr -0x32[BP] 
0BEA    01 F7                     ADD         DI,SI 
0BEC    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
0BEF    84 C0                     TEST        AL,AL 
0BF1    74 BF                     JE          L$94 
0BF3    3C 41                     CMP         AL,0x41 
0BF5    72 E1                     JB          L$96 
0BF7    3C 5A                     CMP         AL,0x5a 
0BF9    77 DD                     JA          L$96 
0BFB    30 E4                     XOR         AH,AH 
0BFD    89 C2                     MOV         DX,AX 
0BFF    83 C2 20                  ADD         DX,0x0020 
0C02    EB D8                     JMP         L$97 
0C04                          L$99:
0C04    E9 E9 04                  JMP         L$172 
0C07                          L$100:
0C07    8D 4F 05                  LEA         CX,0x5[BX] 
0C0A    89 C8                     MOV         AX,CX 
0C0C    8B 56 CA                  MOV         DX,word ptr -0x36[BP] 
0C0F    9A 00 00 00 00            CALL        strlen_ 
0C14    40                        INC         AX 
0C15    50                        PUSH        AX 
0C16    8D 47 01                  LEA         AX,0x1[BX] 
0C19    89 CB                     MOV         BX,CX 
0C1B    8B 4E CA                  MOV         CX,word ptr -0x36[BP] 
0C1E    89 CA                     MOV         DX,CX 
0C20    9A 00 00 00 00            CALL        memmove_ 
0C25    EB 81                     JMP         L$93 
0C27                          L$101:
0C27    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
0C2A    80 3C 23                  CMP         byte ptr [SI],0x23 
0C2D    75 5B                     JNE         L$106 
0C2F    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
0C32    89 F9                     MOV         CX,DI 
0C34    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0C37    8C D2                     MOV         DX,SS 
0C39    9A 00 00 00 00            CALL        strcpy_ 
0C3E    BB 23 00                  MOV         BX,0x0023 
0C41    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0C44    8C D2                     MOV         DX,SS 
0C46    9A 00 00 00 00            CALL        strchr_ 
0C4B    89 C3                     MOV         BX,AX 
0C4D    85 D2                     TEST        DX,DX 
0C4F    75 04                     JNE         L$102 
0C51    85 C0                     TEST        AX,AX 
0C53    74 05                     JE          L$103 
0C55                          L$102:
0C55    8E DA                     MOV         DS,DX 
0C57    C6 07 00                  MOV         byte ptr [BX],0x00 
0C5A                          L$103:
0C5A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0C5D    8C D2                     MOV         DX,SS 
0C5F    9A 00 00 00 00            CALL        strlen_ 
0C64    8C D2                     MOV         DX,SS 
0C66    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0C69    89 F3                     MOV         BX,SI 
0C6B    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
0C6E    9A 00 00 00 00            CALL        strcpy_ 
0C73    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0C76    16                        PUSH        SS 
0C77    1F                        POP         DS 
0C78    EB 01                     JMP         L$105 
0C7A                          L$104:
0C7A    43                        INC         BX 
0C7B                          L$105:
0C7B    8A 07                     MOV         AL,byte ptr [BX] 
0C7D    84 C0                     TEST        AL,AL 
0C7F    74 0C                     JE          L$107 
0C81    3C 5C                     CMP         AL,0x5c 
0C83    75 F5                     JNE         L$104 
0C85    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0C88    EB F0                     JMP         L$104 
0C8A                          L$106:
0C8A    E9 79 01                  JMP         L$127 
0C8D                          L$107:
0C8D    BB 04 00                  MOV         BX,offset L$210 
0C90    B9 00 00                  MOV         CX,ImgNode_DATA2 
0C93    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0C96    8C D2                     MOV         DX,SS 
0C98    9A 00 00 00 00            CALL        strstr_ 
0C9D    85 D2                     TEST        DX,DX 
0C9F    75 04                     JNE         L$108 
0CA1    85 C0                     TEST        AX,AX 
0CA3    74 0D                     JE          L$109 
0CA5                          L$108:
0CA5    89 C3                     MOV         BX,AX 
0CA7    43                        INC         BX 
0CA8    43                        INC         BX 
0CA9    89 D1                     MOV         CX,DX 
0CAB    9A 00 00 00 00            CALL        strcpy_ 
0CB0    EB DB                     JMP         L$107 
0CB2                          L$109:
0CB2    BB 08 00                  MOV         BX,offset L$211 
0CB5    B9 00 00                  MOV         CX,ImgNode_DATA2 
0CB8    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0CBB    8C D2                     MOV         DX,SS 
0CBD    9A 00 00 00 00            CALL        strstr_ 
0CC2    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0CC5    89 D7                     MOV         DI,DX 
0CC7    BB 0D 00                  MOV         BX,offset L$212 
0CCA    B9 00 00                  MOV         CX,ImgNode_DATA2 
0CCD    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0CD0    8C D2                     MOV         DX,SS 
0CD2    9A 00 00 00 00            CALL        strstr_ 
0CD7    89 C6                     MOV         SI,AX 
0CD9    89 46 DE                  MOV         word ptr -0x22[BP],AX 
0CDC    85 D2                     TEST        DX,DX 
0CDE    75 04                     JNE         L$110 
0CE0    85 C0                     TEST        AX,AX 
0CE2    74 06                     JE          L$111 
0CE4                          L$110:
0CE4    83 C6 03                  ADD         SI,0x0003 
0CE7    89 76 DE                  MOV         word ptr -0x22[BP],SI 
0CEA                          L$111:
0CEA    85 FF                     TEST        DI,DI 
0CEC    75 06                     JNE         L$112 
0CEE    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
0CF2    74 24                     JE          L$114 
0CF4                          L$112:
0CF4    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0CF7    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0CFA    76 1C                     JBE         L$114 
0CFC    89 7E EC                  MOV         word ptr -0x14[BP],DI 
0CFF    89 C6                     MOV         SI,AX 
0D01    4E                        DEC         SI 
0D02    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
0D05                          L$113:
0D05    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D09    76 0F                     JBE         L$115 
0D0B    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0D0E    74 0A                     JE          L$115 
0D10    3B 76 DE                  CMP         SI,word ptr -0x22[BP] 
0D13    76 05                     JBE         L$115 
0D15    4E                        DEC         SI 
0D16    EB ED                     JMP         L$113 
0D18                          L$114:
0D18    EB 6A                     JMP         L$119 
0D1A                          L$115:
0D1A    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
0D1D    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0D20    75 06                     JNE         L$116 
0D22    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D26    77 33                     JA          L$118 
0D28                          L$116:
0D28    85 FF                     TEST        DI,DI 
0D2A    75 06                     JNE         L$117 
0D2C    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
0D30    74 52                     JE          L$119 
0D32                          L$117:
0D32    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0D35    83 C3 03                  ADD         BX,0x0003 
0D38    89 F9                     MOV         CX,DI 
0D3A    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0D3D    89 FA                     MOV         DX,DI 
0D3F    9A 00 00 00 00            CALL        strcpy_ 
0D44    BB 16 00                  MOV         BX,offset L$214 
0D47    B9 00 00                  MOV         CX,ImgNode_DATA2 
0D4A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D4D    8C D2                     MOV         DX,SS 
0D4F    9A 00 00 00 00            CALL        strstr_ 
0D54    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0D57    89 D7                     MOV         DI,DX 
0D59    EB CD                     JMP         L$116 
0D5B                          L$118:
0D5B    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0D5E    83 C3 03                  ADD         BX,0x0003 
0D61    89 F9                     MOV         CX,DI 
0D63    89 F0                     MOV         AX,SI 
0D65    8C DA                     MOV         DX,DS 
0D67    9A 00 00 00 00            CALL        strcpy_ 
0D6C    BB 11 00                  MOV         BX,offset L$213 
0D6F    B9 00 00                  MOV         CX,ImgNode_DATA2 
0D72    89 F0                     MOV         AX,SI 
0D74    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
0D77    9A 00 00 00 00            CALL        strstr_ 
0D7C    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0D7F    89 D7                     MOV         DI,DX 
0D81    E9 66 FF                  JMP         L$111 
0D84                          L$119:
0D84    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D87    8C 56 F4                  MOV         word ptr -0xc[BP],SS 
0D8A    16                        PUSH        SS 
0D8B    07                        POP         ES 
0D8C    EB 01                     JMP         L$121 
0D8E                          L$120:
0D8E    43                        INC         BX 
0D8F                          L$121:
0D8F    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
0D92    80 3F 00                  CMP         byte ptr [BX],0x00 
0D95    74 4B                     JE          L$125 
0D97    89 D9                     MOV         CX,BX 
0D99    8C D8                     MOV         AX,DS 
0D9B    8C 5E D0                  MOV         word ptr -0x30[BP],DS 
0D9E    8D 7E BC                  LEA         DI,-0x44[BP] 
0DA1    16                        PUSH        SS 
0DA2    1F                        POP         DS 
0DA3    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
0DA6    A5                        MOVSW       
0DA7    A5                        MOVSW       
0DA8    A4                        MOVSB       
0DA9    8E D8                     MOV         DS,AX 
0DAB    80 3F 26                  CMP         byte ptr [BX],0x26 
0DAE    75 DE                     JNE         L$120 
0DB0    31 F6                     XOR         SI,SI 
0DB2    8E 5E D0                  MOV         DS,word ptr -0x30[BP] 
0DB5    EB 0F                     JMP         L$124 
0DB7                          L$122:
0DB7    30 E4                     XOR         AH,AH 
0DB9    89 C2                     MOV         DX,AX 
0DBB                          L$123:
0DBB    3A 52 BC                  CMP         DL,byte ptr -0x44[BP+SI] 
0DBE    75 CE                     JNE         L$120 
0DC0    46                        INC         SI 
0DC1    83 FE 04                  CMP         SI,0x0004 
0DC4    7D 1F                     JGE         L$126 
0DC6                          L$124:
0DC6    89 CF                     MOV         DI,CX 
0DC8    01 F7                     ADD         DI,SI 
0DCA    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
0DCD    84 C0                     TEST        AL,AL 
0DCF    74 BD                     JE          L$120 
0DD1    3C 41                     CMP         AL,0x41 
0DD3    72 E2                     JB          L$122 
0DD5    3C 5A                     CMP         AL,0x5a 
0DD7    77 DE                     JA          L$122 
0DD9    30 E4                     XOR         AH,AH 
0DDB    89 C2                     MOV         DX,AX 
0DDD    83 C2 20                  ADD         DX,0x0020 
0DE0    EB D9                     JMP         L$123 
0DE2                          L$125:
0DE2    E9 0B 03                  JMP         L$172 
0DE5                          L$126:
0DE5    8D 4F 05                  LEA         CX,0x5[BX] 
0DE8    89 C8                     MOV         AX,CX 
0DEA    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
0DED    9A 00 00 00 00            CALL        strlen_ 
0DF2    40                        INC         AX 
0DF3    50                        PUSH        AX 
0DF4    8D 47 01                  LEA         AX,0x1[BX] 
0DF7    89 CB                     MOV         BX,CX 
0DF9    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
0DFC    89 CA                     MOV         DX,CX 
0DFE    9A 00 00 00 00            CALL        memmove_ 
0E03    E9 7E FF                  JMP         L$119 
0E06                          L$127:
0E06    BB 3F 00                  MOV         BX,0x003f 
0E09    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0E0C    89 FA                     MOV         DX,DI 
0E0E    9A 00 00 00 00            CALL        strchr_ 
0E13    89 C1                     MOV         CX,AX 
0E15    85 D2                     TEST        DX,DX 
0E17    75 04                     JNE         L$128 
0E19    85 C0                     TEST        AX,AX 
0E1B    74 3C                     JE          L$132 
0E1D                          L$128:
0E1D    BB 2F 00                  MOV         BX,0x002f 
0E20    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0E23    89 FA                     MOV         DX,DI 
0E25    9A 00 00 00 00            CALL        strchr_ 
0E2A                          L$129:
0E2A    89 46 CC                  MOV         word ptr -0x34[BP],AX 
0E2D    89 56 E2                  MOV         word ptr -0x1e[BP],DX 
0E30    83 7E E2 00               CMP         word ptr -0x1e[BP],0x0000 
0E34    75 06                     JNE         L$130 
0E36    83 7E CC 00               CMP         word ptr -0x34[BP],0x0000 
0E3A    74 3D                     JE          L$134 
0E3C                          L$130:
0E3C    8B 46 CC                  MOV         AX,word ptr -0x34[BP] 
0E3F    40                        INC         AX 
0E40    BB 2F 00                  MOV         BX,0x002f 
0E43    8B 56 E2                  MOV         DX,word ptr -0x1e[BP] 
0E46    9A 00 00 00 00            CALL        strchr_ 
0E4B    85 D2                     TEST        DX,DX 
0E4D    75 04                     JNE         L$131 
0E4F    85 C0                     TEST        AX,AX 
0E51    74 5C                     JE          L$137 
0E53                          L$131:
0E53    39 C8                     CMP         AX,CX 
0E55    73 58                     JAE         L$137 
0E57    EB D1                     JMP         L$129 
0E59                          L$132:
0E59    BB 24 00                  MOV         BX,offset L$217 
0E5C    B9 00 00                  MOV         CX,ImgNode_DATA2 
0E5F    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0E62    89 FA                     MOV         DX,DI 
0E64    9A 00 00 00 00            CALL        strstr_ 
0E69    85 D2                     TEST        DX,DX 
0E6B    75 04                     JNE         L$133 
0E6D    85 C0                     TEST        AX,AX 
0E6F    74 0A                     JE          L$135 
0E71                          L$133:
0E71    05 03 00                  ADD         AX,0x0003 
0E74    BB 2F 00                  MOV         BX,0x002f 
0E77    EB 0A                     JMP         L$136 
0E79                          L$134:
0E79    EB 34                     JMP         L$137 
0E7B                          L$135:
0E7B    BB 2F 00                  MOV         BX,0x002f 
0E7E    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0E81    89 FA                     MOV         DX,DI 
0E83                          L$136:
0E83    9A 00 00 00 00            CALL        strrchr_ 
0E88    89 46 CC                  MOV         word ptr -0x34[BP],AX 
0E8B    89 56 E2                  MOV         word ptr -0x1e[BP],DX 
0E8E    83 7E E2 00               CMP         word ptr -0x1e[BP],0x0000 
0E92    75 1B                     JNE         L$137 
0E94    83 7E CC 00               CMP         word ptr -0x34[BP],0x0000 
0E98    75 15                     JNE         L$137 
0E9A    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0E9D    89 FA                     MOV         DX,DI 
0E9F    9A 00 00 00 00            CALL        strlen_ 
0EA4    89 7E E2                  MOV         word ptr -0x1e[BP],DI 
0EA7    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0EAA    01 C2                     ADD         DX,AX 
0EAC    89 56 CC                  MOV         word ptr -0x34[BP],DX 
0EAF                          L$137:
0EAF    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
0EB2    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0EB5    75 3C                     JNE         L$142 
0EB7    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
0EBA                          L$138:
0EBA    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0EBD    75 03                     JNE         L$139 
0EBF    46                        INC         SI 
0EC0    EB F8                     JMP         L$138 
0EC2                          L$139:
0EC2    BB 28 00                  MOV         BX,offset L$218 
0EC5    B9 00 00                  MOV         CX,ImgNode_DATA2 
0EC8    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0ECB    89 FA                     MOV         DX,DI 
0ECD    9A 00 00 00 00            CALL        strstr_ 
0ED2    85 D2                     TEST        DX,DX 
0ED4    75 04                     JNE         L$140 
0ED6    85 C0                     TEST        AX,AX 
0ED8    74 19                     JE          L$142 
0EDA                          L$140:
0EDA    05 03 00                  ADD         AX,0x0003 
0EDD    BB 2F 00                  MOV         BX,0x002f 
0EE0    9A 00 00 00 00            CALL        strchr_ 
0EE5    85 D2                     TEST        DX,DX 
0EE7    75 04                     JNE         L$141 
0EE9    85 C0                     TEST        AX,AX 
0EEB    74 06                     JE          L$142 
0EED                          L$141:
0EED    89 46 CC                  MOV         word ptr -0x34[BP],AX 
0EF0    89 56 E2                  MOV         word ptr -0x1e[BP],DX 
0EF3                          L$142:
0EF3    83 7E E2 00               CMP         word ptr -0x1e[BP],0x0000 
0EF7    75 06                     JNE         L$143 
0EF9    83 7E CC 00               CMP         word ptr -0x34[BP],0x0000 
0EFD    74 44                     JE          L$148 
0EFF                          L$143:
0EFF    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F02    16                        PUSH        SS 
0F03    1F                        POP         DS 
0F04    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
0F07    89 7E E0                  MOV         word ptr -0x20[BP],DI 
0F0A    EB 0C                     JMP         L$145 
0F0C                          L$144:
0F0C    8E C2                     MOV         ES,DX 
0F0E    89 CF                     MOV         DI,CX 
0F10    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
0F13    88 17                     MOV         byte ptr [BX],DL 
0F15    89 C3                     MOV         BX,AX 
0F17    41                        INC         CX 
0F18                          L$145:
0F18    8D 47 01                  LEA         AX,0x1[BX] 
0F1B    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
0F1E    3B 56 E2                  CMP         DX,word ptr -0x1e[BP] 
0F21    75 E9                     JNE         L$144 
0F23    3B 4E CC                  CMP         CX,word ptr -0x34[BP] 
0F26    75 E4                     JNE         L$144 
0F28    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0F2B    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
0F2E    89 C3                     MOV         BX,AX 
0F30    8E C2                     MOV         ES,DX 
0F32    EB 04                     JMP         L$147 
0F34                          L$146:
0F34    88 07                     MOV         byte ptr [BX],AL 
0F36    43                        INC         BX 
0F37    46                        INC         SI 
0F38                          L$147:
0F38    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
0F3B    84 C0                     TEST        AL,AL 
0F3D    75 F5                     JNE         L$146 
0F3F    88 07                     MOV         byte ptr [BX],AL 
0F41    EB 1F                     JMP         L$149 
0F43                          L$148:
0F43    BB 2C 00                  MOV         BX,offset L$219 
0F46    B9 00 00                  MOV         CX,ImgNode_DATA2 
0F49    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F4C    8C D2                     MOV         DX,SS 
0F4E    9A 00 00 00 00            CALL        strcpy_ 
0F53    89 F3                     MOV         BX,SI 
0F55    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
0F58    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
0F5B    8C D2                     MOV         DX,SS 
0F5D    9A 00 00 00 00            CALL        strcpy_ 
0F62                          L$149:
0F62    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F65    16                        PUSH        SS 
0F66    1F                        POP         DS 
0F67    EB 01                     JMP         L$151 
0F69                          L$150:
0F69    43                        INC         BX 
0F6A                          L$151:
0F6A    8A 07                     MOV         AL,byte ptr [BX] 
0F6C    84 C0                     TEST        AL,AL 
0F6E    74 09                     JE          L$152 
0F70    3C 5C                     CMP         AL,0x5c 
0F72    75 F5                     JNE         L$150 
0F74    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0F77    EB F0                     JMP         L$150 
0F79                          L$152:
0F79    BB 04 00                  MOV         BX,offset L$210 
0F7C    B9 00 00                  MOV         CX,ImgNode_DATA2 
0F7F    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F82    8C D2                     MOV         DX,SS 
0F84    9A 00 00 00 00            CALL        strstr_ 
0F89    85 D2                     TEST        DX,DX 
0F8B    75 04                     JNE         L$153 
0F8D    85 C0                     TEST        AX,AX 
0F8F    74 0D                     JE          L$154 
0F91                          L$153:
0F91    89 C3                     MOV         BX,AX 
0F93    43                        INC         BX 
0F94    43                        INC         BX 
0F95    89 D1                     MOV         CX,DX 
0F97    9A 00 00 00 00            CALL        strcpy_ 
0F9C    EB DB                     JMP         L$152 
0F9E                          L$154:
0F9E    BB 08 00                  MOV         BX,offset L$211 
0FA1    B9 00 00                  MOV         CX,ImgNode_DATA2 
0FA4    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0FA7    8C D2                     MOV         DX,SS 
0FA9    9A 00 00 00 00            CALL        strstr_ 
0FAE    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0FB1    89 D7                     MOV         DI,DX 
0FB3    BB 0D 00                  MOV         BX,offset L$212 
0FB6    B9 00 00                  MOV         CX,ImgNode_DATA2 
0FB9    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0FBC    8C D2                     MOV         DX,SS 
0FBE    9A 00 00 00 00            CALL        strstr_ 
0FC3    89 C6                     MOV         SI,AX 
0FC5    89 46 DC                  MOV         word ptr -0x24[BP],AX 
0FC8    85 D2                     TEST        DX,DX 
0FCA    75 04                     JNE         L$155 
0FCC    85 C0                     TEST        AX,AX 
0FCE    74 06                     JE          L$156 
0FD0                          L$155:
0FD0    83 C6 03                  ADD         SI,0x0003 
0FD3    89 76 DC                  MOV         word ptr -0x24[BP],SI 
0FD6                          L$156:
0FD6    85 FF                     TEST        DI,DI 
0FD8    75 06                     JNE         L$157 
0FDA    83 7E F2 00               CMP         word ptr -0xe[BP],0x0000 
0FDE    74 24                     JE          L$159 
0FE0                          L$157:
0FE0    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
0FE3    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0FE6    76 1C                     JBE         L$159 
0FE8    89 7E EA                  MOV         word ptr -0x16[BP],DI 
0FEB    89 C6                     MOV         SI,AX 
0FED    4E                        DEC         SI 
0FEE    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
0FF1                          L$158:
0FF1    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0FF5    76 0F                     JBE         L$160 
0FF7    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0FFA    74 0A                     JE          L$160 
0FFC    3B 76 DC                  CMP         SI,word ptr -0x24[BP] 
0FFF    76 05                     JBE         L$160 
1001    4E                        DEC         SI 
1002    EB ED                     JMP         L$158 
1004                          L$159:
1004    EB 6A                     JMP         L$164 
1006                          L$160:
1006    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
1009    80 3C 2F                  CMP         byte ptr [SI],0x2f 
100C    75 06                     JNE         L$161 
100E    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1012    77 33                     JA          L$163 
1014                          L$161:
1014    85 FF                     TEST        DI,DI 
1016    75 06                     JNE         L$162 
1018    83 7E F2 00               CMP         word ptr -0xe[BP],0x0000 
101C    74 52                     JE          L$164 
101E                          L$162:
101E    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
1021    83 C3 03                  ADD         BX,0x0003 
1024    89 F9                     MOV         CX,DI 
1026    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1029    89 FA                     MOV         DX,DI 
102B    9A 00 00 00 00            CALL        strcpy_ 
1030    BB 16 00                  MOV         BX,offset L$214 
1033    B9 00 00                  MOV         CX,ImgNode_DATA2 
1036    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1039    8C D2                     MOV         DX,SS 
103B    9A 00 00 00 00            CALL        strstr_ 
1040    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1043    89 D7                     MOV         DI,DX 
1045    EB CD                     JMP         L$161 
1047                          L$163:
1047    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
104A    83 C3 03                  ADD         BX,0x0003 
104D    89 F9                     MOV         CX,DI 
104F    89 F0                     MOV         AX,SI 
1051    8C DA                     MOV         DX,DS 
1053    9A 00 00 00 00            CALL        strcpy_ 
1058    BB 11 00                  MOV         BX,offset L$213 
105B    B9 00 00                  MOV         CX,ImgNode_DATA2 
105E    89 F0                     MOV         AX,SI 
1060    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
1063    9A 00 00 00 00            CALL        strstr_ 
1068    89 46 F2                  MOV         word ptr -0xe[BP],AX 
106B    89 D7                     MOV         DI,DX 
106D    E9 66 FF                  JMP         L$156 
1070                          L$164:
1070    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1073    8C 56 E6                  MOV         word ptr -0x1a[BP],SS 
1076    16                        PUSH        SS 
1077    07                        POP         ES 
1078    EB 01                     JMP         L$166 
107A                          L$165:
107A    43                        INC         BX 
107B                          L$166:
107B    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
107E    80 3F 00                  CMP         byte ptr [BX],0x00 
1081    74 4B                     JE          L$170 
1083    89 D9                     MOV         CX,BX 
1085    8C D8                     MOV         AX,DS 
1087    8C 5E D2                  MOV         word ptr -0x2e[BP],DS 
108A    8D 7E B6                  LEA         DI,-0x4a[BP] 
108D    16                        PUSH        SS 
108E    1F                        POP         DS 
108F    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1092    A5                        MOVSW       
1093    A5                        MOVSW       
1094    A4                        MOVSB       
1095    8E D8                     MOV         DS,AX 
1097    80 3F 26                  CMP         byte ptr [BX],0x26 
109A    75 DE                     JNE         L$165 
109C    31 F6                     XOR         SI,SI 
109E    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
10A1    EB 0F                     JMP         L$169 
10A3                          L$167:
10A3    30 E4                     XOR         AH,AH 
10A5    89 C2                     MOV         DX,AX 
10A7                          L$168:
10A7    3A 52 B6                  CMP         DL,byte ptr -0x4a[BP+SI] 
10AA    75 CE                     JNE         L$165 
10AC    46                        INC         SI 
10AD    83 FE 04                  CMP         SI,0x0004 
10B0    7D 1E                     JGE         L$171 
10B2                          L$169:
10B2    89 CF                     MOV         DI,CX 
10B4    01 F7                     ADD         DI,SI 
10B6    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
10B9    84 C0                     TEST        AL,AL 
10BB    74 BD                     JE          L$165 
10BD    3C 41                     CMP         AL,0x41 
10BF    72 E2                     JB          L$167 
10C1    3C 5A                     CMP         AL,0x5a 
10C3    77 DE                     JA          L$167 
10C5    30 E4                     XOR         AH,AH 
10C7    89 C2                     MOV         DX,AX 
10C9    83 C2 20                  ADD         DX,0x0020 
10CC    EB D9                     JMP         L$168 
10CE                          L$170:
10CE    EB 20                     JMP         L$172 
10D0                          L$171:
10D0    8D 4F 05                  LEA         CX,0x5[BX] 
10D3    89 C8                     MOV         AX,CX 
10D5    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
10D8    9A 00 00 00 00            CALL        strlen_ 
10DD    40                        INC         AX 
10DE    50                        PUSH        AX 
10DF    8D 47 01                  LEA         AX,0x1[BX] 
10E2    89 CB                     MOV         BX,CX 
10E4    8B 4E E6                  MOV         CX,word ptr -0x1a[BP] 
10E7    89 CA                     MOV         DX,CX 
10E9    9A 00 00 00 00            CALL        memmove_ 
10EE    EB 80                     JMP         L$164 
10F0                          L$172:
10F0    BE 00 00                  MOV         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
10F3    8C D0                     MOV         AX,SS 
10F5    50                        PUSH        AX 
10F6    56                        PUSH        SI 
10F7    31 DB                     XOR         BX,BX 
10F9    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
10FC    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
10FF    9A 00 00 00 00            CALL        void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
1104    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
1107    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
110A    C6 47 32 01               MOV         byte ptr 0x32[BX],0x01 
110E    E9 15 F5                  JMP         L$36 

Routine Size: 2390 bytes,    Routine Base: ImgNode_TEXT + 07BB

1111                          void far ImageNode::FinishContent( Node far *, LoadTask far & ):
1111    56                        PUSH        SI 
1112    55                        PUSH        BP 
1113    89 E5                     MOV         BP,SP 
1115    89 CE                     MOV         SI,CX 
1117    85 C9                     TEST        CX,CX 
1119    75 0E                     JNE         L$174 
111B    85 DB                     TEST        BX,BX 
111D    75 0A                     JNE         L$174 
111F    EB 1C                     JMP         L$175 
1121                          L$173:
1121    89 F1                     MOV         CX,SI 
1123    0E                        PUSH        CS 
1124    E8 00 00                  CALL        void far ImageNode::ImageLoadError( Node far * ) 
1127    EB 14                     JMP         L$175 
1129                          L$174:
1129    8E D9                     MOV         DS,CX 
112B    8A 4F 32                  MOV         CL,byte ptr 0x32[BX] 
112E    80 F9 04                  CMP         CL,0x04 
1131    74 EE                     JE          L$173 
1133    80 F9 02                  CMP         CL,0x02 
1136    74 E9                     JE          L$173 
1138    80 F9 01                  CMP         CL,0x01 
113B    74 E4                     JE          L$173 
113D                          L$175:
113D    5D                        POP         BP 
113E    E9 E9 F4                  JMP         L$37 

Routine Size: 48 bytes,    Routine Base: ImgNode_TEXT + 1111

1141                          void far ImageNode::ImageLoadError( Node far * ):
1141    56                        PUSH        SI 
1142    57                        PUSH        DI 
1143    55                        PUSH        BP 
1144    89 E5                     MOV         BP,SP 
1146    83 EC 0A                  SUB         SP,0x000a 
1149    89 DF                     MOV         DI,BX 
114B    89 4E FC                  MOV         word ptr -0x4[BP],CX 
114E    89 DE                     MOV         SI,BX 
1150    8E D9                     MOV         DS,CX 
1152    89 4E FE                  MOV         word ptr -0x2[BP],CX 
1155    80 7D 32 06               CMP         byte ptr 0x32[DI],0x06 
1159    75 03                     JNE         L$176 
115B    E9 98 00                  JMP         L$181 
115E                          L$176:
115E    83 7D 14 00               CMP         word ptr 0x14[DI],0x0000 
1162    76 09                     JBE         L$177 
1164    83 7D 16 00               CMP         word ptr 0x16[DI],0x0000 
1168    76 03                     JBE         L$177 
116A    E9 82 00                  JMP         L$180 
116D                          L$177:
116D    36 C5 1E 10 00            LDS         BX,dword ptr SS:DataPack far Assets+0x10 
1172    8B 07                     MOV         AX,word ptr [BX] 
1174    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1177    89 44 14                  MOV         word ptr 0x14[SI],AX 
117A    36 C5 1E 10 00            LDS         BX,dword ptr SS:DataPack far Assets+0x10 
117F    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1182    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1185    89 44 16                  MOV         word ptr 0x16[SI],AX 
1188    8B 5C 2E                  MOV         BX,word ptr 0x2e[SI] 
118B    8B 44 30                  MOV         AX,word ptr 0x30[SI] 
118E    85 C0                     TEST        AX,AX 
1190    75 04                     JNE         L$178 
1192    85 DB                     TEST        BX,BX 
1194    74 59                     JE          L$180 
1196                          L$178:
1196    89 C1                     MOV         CX,AX 
1198    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
119B    8C D2                     MOV         DX,SS 
119D    9A 00 00 00 00            CALL        TextElement::Data far * far TextElement::Construct( Allocator far &, char const far * ) 
11A2    89 46 F8                  MOV         word ptr -0x8[BP],AX 
11A5    89 56 FA                  MOV         word ptr -0x6[BP],DX 
11A8    85 D2                     TEST        DX,DX 
11AA    75 04                     JNE         L$179 
11AC    85 C0                     TEST        AX,AX 
11AE    74 3F                     JE          L$180 
11B0                          L$179:
11B0    89 C3                     MOV         BX,AX 
11B2    89 D1                     MOV         CX,DX 
11B4    89 F8                     MOV         AX,DI 
11B6    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
11B9    9A 00 00 00 00            CALL        void far Node::InsertSibling( Node far * ) 
11BE    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
11C1    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
11C4    24 7F                     AND         AL,0x7f 
11C6    34 C0                     XOR         AL,0xc0 
11C8    04 40                     ADD         AL,0x40 
11CA    98                        CBW         
11CB    89 C3                     MOV         BX,AX 
11CD    D1 E3                     SHL         BX,0x01 
11CF    D1 E3                     SHL         BX,0x01 
11D1    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
11D6    8B 1D                     MOV         BX,word ptr [DI] 
11D8    89 5E F6                  MOV         word ptr -0xa[BP],BX 
11DB    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
11DE    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
11E1    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
11E4    89 F8                     MOV         AX,DI 
11E6    8C DA                     MOV         DX,DS 
11E8    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
11EB    26 FF 5D 10               CALL        dword ptr ES:0x10[DI] 
11EF                          L$180:
11EF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
11F2    C6 44 32 06               MOV         byte ptr 0x32[SI],0x06 
11F6                          L$181:
11F6    89 EC                     MOV         SP,BP 
11F8    5D                        POP         BP 
11F9    5F                        POP         DI 
11FA    5E                        POP         SI 
11FB    CB                        RETF        

Routine Size: 187 bytes,    Routine Base: ImgNode_TEXT + 1141

11FC                          bool far ImageNode::ParseContent( Node far *, char far *, int unsigned ):
11FC    56                        PUSH        SI 
11FD    57                        PUSH        DI 
11FE    55                        PUSH        BP 
11FF    89 E5                     MOV         BP,SP 
1201    83 EC 1C                  SUB         SP,0x001c 
1204    89 C6                     MOV         SI,AX 
1206    89 56 F0                  MOV         word ptr -0x10[BP],DX 
1209    89 5E F2                  MOV         word ptr -0xe[BP],BX 
120C    89 4E F4                  MOV         word ptr -0xc[BP],CX 
120F    89 5E F8                  MOV         word ptr -0x8[BP],BX 
1212    8E D9                     MOV         DS,CX 
1214    89 4E FA                  MOV         word ptr -0x6[BP],CX 
1217    80 7F 32 01               CMP         byte ptr 0x32[BX],0x01 
121B    75 10                     JNE         L$183 
121D    83 7F 14 00               CMP         word ptr 0x14[BX],0x0000 
1221    76 06                     JBE         L$182 
1223    83 7F 16 00               CMP         word ptr 0x16[BX],0x0000 
1227    77 07                     JA          L$184 
1229                          L$182:
1229    B0 01                     MOV         AL,0x01 
122B    EB 05                     JMP         L$185 
122D                          L$183:
122D    E9 90 00                  JMP         L$192 
1230                          L$184:
1230    30 C0                     XOR         AL,AL 
1232                          L$185:
1232    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
1235    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
123A    81 C3 F8 21               ADD         BX,0x21f8 
123E    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
1243    75 18                     JNE         L$186 
1245    8B 87 02 02               MOV         AX,word ptr 0x202[BX] 
1249    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
124D    05 5E 04                  ADD         AX,0x045e 
1250    9A 00 00 00 00            CALL        ImageDecoder far * far ImageDecoder::CreateFromMIME( char const far * ) 
1255    85 D2                     TEST        DX,DX 
1257    75 1A                     JNE         L$187 
1259    85 C0                     TEST        AX,AX 
125B    75 16                     JNE         L$187 
125D                          L$186:
125D    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
1260    8B 47 2A                  MOV         AX,word ptr 0x2a[BX] 
1263    8B 57 2C                  MOV         DX,word ptr 0x2c[BX] 
1266    9A 00 00 00 00            CALL        ImageDecoder far * far ImageDecoder::CreateFromExtension( char const far * ) 
126B    85 D2                     TEST        DX,DX 
126D    75 04                     JNE         L$187 
126F    85 C0                     TEST        AX,AX 
1271    74 2D                     JE          L$190 
1273                          L$187:
1273    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1276    84 C0                     TEST        AL,AL 
1278    74 02                     JE          L$188 
127A    B0 01                     MOV         AL,0x01 
127C                          L$188:
127C    30 E4                     XOR         AH,AH 
127E    50                        PUSH        AX 
127F    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
1282    83 C3 14                  ADD         BX,0x0014 
1285    9A 00 00 00 00            CALL        ImageDecoder far * far ImageDecoder::Get() 
128A    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
128D    9A 00 00 00 00            CALL        void far ImageDecoder::Begin( Image far *, bool ) 
1292    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
1296    74 04                     JE          L$189 
1298    B0 02                     MOV         AL,0x02 
129A    EB 16                     JMP         L$191 
129C                          L$189:
129C    B0 04                     MOV         AL,0x04 
129E    EB 12                     JMP         L$191 
12A0                          L$190:
12A0    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
12A3    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
12A6    89 F0                     MOV         AX,SI 
12A8    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
12AB    0E                        PUSH        CS 
12AC    E8 00 00                  CALL        void far ImageNode::ImageLoadError( Node far * ) 
12AF    E9 B4 01                  JMP         L$207 
12B2                          L$191:
12B2    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
12B5    88 47 32                  MOV         byte ptr 0x32[BX],AL 
12B8    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
12BB    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
12C0                          L$192:
12C0    9A 00 00 00 00            CALL        ImageDecoder far * far ImageDecoder::Get() 
12C5    89 46 EC                  MOV         word ptr -0x14[BP],AX 
12C8    89 56 EE                  MOV         word ptr -0x12[BP],DX 
12CB    89 C3                     MOV         BX,AX 
12CD    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
12D0    8E DA                     MOV         DS,DX 
12D2    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
12D5    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
12D8    FF 76 0E                  PUSH        word ptr 0xe[BP] 
12DB    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
12DE    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
12E1    FF 1D                     CALL        dword ptr [DI] 
12E3    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
12E6    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
12E9    3C 02                     CMP         AL,0x02 
12EB    75 40                     JNE         L$195 
12ED    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
12F0    3A 47 32                  CMP         AL,byte ptr 0x32[BX] 
12F3    75 06                     JNE         L$193 
12F5    C6 47 32 03               MOV         byte ptr 0x32[BX],0x03 
12F9    EB 24                     JMP         L$194 
12FB                          L$193:
12FB    C6 47 32 05               MOV         byte ptr 0x32[BX],0x05 
12FF    C5 5E F2                  LDS         BX,dword ptr -0xe[BP] 
1302    FF 77 09                  PUSH        word ptr 0x9[BX] 
1305    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
1308    FF 74 04                  PUSH        word ptr 0x4[SI] 
130B    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
130F    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
1314    05 E0 02                  ADD         AX,0x02e0 
1317    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
131A    9A 00 00 00 00            CALL        void far PageRenderer::MarkNodeDirty( Node far *, int, int ) 
131F                          L$194:
131F    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
1322    89 5E FC                  MOV         word ptr -0x4[BP],BX 
1325    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1328    89 46 F6                  MOV         word ptr -0xa[BP],AX 
132B    EB 14                     JMP         L$197 
132D                          L$195:
132D    E9 EB 00                  JMP         L$204 
1330                          L$196:
1330    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
1333    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1336    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
133B    89 46 FC                  MOV         word ptr -0x4[BP],AX 
133E    89 56 F6                  MOV         word ptr -0xa[BP],DX 
1341                          L$197:
1341    83 7E F6 00               CMP         word ptr -0xa[BP],0x0000 
1345    75 09                     JNE         L$198 
1347    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
134B    75 03                     JNE         L$198 
134D    E9 0C 01                  JMP         L$206 
1350                          L$198:
1350    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
1353    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
1356    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
1359    24 7F                     AND         AL,0x7f 
135B    34 C0                     XOR         AL,0xc0 
135D    04 40                     ADD         AL,0x40 
135F    3C 03                     CMP         AL,0x03 
1361    75 CD                     JNE         L$196 
1363    89 5E E8                  MOV         word ptr -0x18[BP],BX 
1366    8C 5E EA                  MOV         word ptr -0x16[BP],DS 
1369    8B 47 2A                  MOV         AX,word ptr 0x2a[BX] 
136C    8B 57 2C                  MOV         DX,word ptr 0x2c[BX] 
136F    85 D2                     TEST        DX,DX 
1371    75 04                     JNE         L$199 
1373    85 C0                     TEST        AX,AX 
1375    74 B9                     JE          L$196 
1377                          L$199:
1377    89 C3                     MOV         BX,AX 
1379    8B 76 FC                  MOV         SI,word ptr -0x4[BP] 
137C    8B 4C 2C                  MOV         CX,word ptr 0x2c[SI] 
137F    C5 76 F8                  LDS         SI,dword ptr -0x8[BP] 
1382    8B 44 2A                  MOV         AX,word ptr 0x2a[SI] 
1385    8B 54 2C                  MOV         DX,word ptr 0x2c[SI] 
1388    9A 00 00 00 00            CALL        strcmp_ 
138D    85 C0                     TEST        AX,AX 
138F    75 9F                     JNE         L$196 
1391    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1394    3B 46 F4                  CMP         AX,word ptr -0xc[BP] 
1397    75 08                     JNE         L$200 
1399    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
139C    3B 5E F2                  CMP         BX,word ptr -0xe[BP] 
139F    74 8F                     JE          L$196 
13A1                          L$200:
13A1    8E D8                     MOV         DS,AX 
13A3    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
13A6    83 7F 14 00               CMP         word ptr 0x14[BX],0x0000 
13AA    76 2C                     JBE         L$203 
13AC    83 7F 16 00               CMP         word ptr 0x16[BX],0x0000 
13B0    76 26                     JBE         L$203 
13B2    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
13B5    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
13B8    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
13BB    89 F3                     MOV         BX,SI 
13BD    3B 47 14                  CMP         AX,word ptr 0x14[BX] 
13C0    74 03                     JE          L$202 
13C2                          L$201:
13C2    E9 6B FF                  JMP         L$196 
13C5                          L$202:
13C5    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
13C8    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
13CB    8B 47 16                  MOV         AX,word ptr 0x16[BX] 
13CE    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
13D1    89 F3                     MOV         BX,SI 
13D3    3B 47 16                  CMP         AX,word ptr 0x16[BX] 
13D6    75 EA                     JNE         L$201 
13D8                          L$203:
13D8    B9 0B 00                  MOV         CX,0x000b 
13DB    C4 5E E8                  LES         BX,dword ptr -0x18[BP] 
13DE    8D 7F 14                  LEA         DI,0x14[BX] 
13E1    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
13E4    8D 77 14                  LEA         SI,0x14[BX] 
13E7    F3 A5                     REP MOVSW   
13E9    8A 47 32                  MOV         AL,byte ptr 0x32[BX] 
13EC    06                        PUSH        ES 
13ED    1F                        POP         DS 
13EE    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
13F1    88 47 32                  MOV         byte ptr 0x32[BX],AL 
13F4    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
13F7    80 7F 32 05               CMP         byte ptr 0x32[BX],0x05 
13FB    75 C5                     JNE         L$201 
13FD    B8 FF FF                  MOV         AX,0xffff 
1400    50                        PUSH        AX 
1401    50                        PUSH        AX 
1402    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
1406    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
140B    05 E0 02                  ADD         AX,0x02e0 
140E    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
1411    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
1414    9A 00 00 00 00            CALL        void far PageRenderer::MarkNodeDirty( Node far *, int, int ) 
1419    EB A7                     JMP         L$201 
141B                          L$204:
141B    3C 01                     CMP         AL,0x01 
141D    75 2E                     JNE         L$205 
141F    8B 7F 02                  MOV         DI,word ptr 0x2[BX] 
1422    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
1425    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
1428    39 C7                     CMP         DI,AX 
142A    7E 30                     JLE         L$206 
142C    57                        PUSH        DI 
142D    50                        PUSH        AX 
142E    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
1432    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
1437    05 E0 02                  ADD         AX,0x02e0 
143A    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
143D    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
1440    9A 00 00 00 00            CALL        void far PageRenderer::MarkNodeDirty( Node far *, int, int ) 
1445    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
1448    89 7C 04                  MOV         word ptr 0x4[SI],DI 
144B    EB 0F                     JMP         L$206 
144D                          L$205:
144D    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
1450    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
1453    89 F0                     MOV         AX,SI 
1455    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
1458    0E                        PUSH        CS 
1459    E8 00 00                  CALL        void far ImageNode::ImageLoadError( Node far * ) 
145C                          L$206:
145C    C5 5E E4                  LDS         BX,dword ptr -0x1c[BP] 
145F    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
1462    3C 01                     CMP         AL,0x01 
1464    74 02                     JE          L$208 
1466                          L$207:
1466    30 C0                     XOR         AL,AL 
1468                          L$208:
1468    89 EC                     MOV         SP,BP 
146A    5D                        POP         BP 
146B    5F                        POP         DI 
146C    5E                        POP         SI 
146D    CA 06 00                  RETF        0x0006 

Routine Size: 628 bytes,    Routine Base: ImgNode_TEXT + 11FC

No disassembly errors

List of external references

SYMBOL
-------
__I4D			0737 
__I4M			071C 
App far * far App::app	0047 0140 0145 017C 055D 05CB 080A 0841 0846 085D 0862 1238 130D 1312 1404 1409 1430 1435 
AppConfig far App::config
			07CA 
bool far CanReuseImageState( ImageNode::Data far * )
			00BB 
bool far ImageNode::Data::IsBrokenImageWithoutDimensions()
			038D 
bool far LoadTask::HasContent()
			084C 
bool far Node::IsChildOf( Node far * )
			05EA 
bool far TryReuseImageContent( Node far * )
			07F3 
char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]
			09FE 0BC6 0DA4 1090 
char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]
			087C 0884 
DataPack far Assets	0364 036C 0372 037A 063D 1170 117D 
ElementStyle const far & far Node::GetStyle()
			0583 
Font far * far Node::GetStyleFont()
			0551 
GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result
			088A 08C6 08D0 08ED 0915 092A 0954 0963 0980 09A7 09E1 0A7F 0A8E 0A98 0AB5 0ADD 0AF2 0B1C 0B2B 0B48 0B6F 0BA9 0C35 0C42 0C5B 0C67 0C74 0C94 0CB9 0CCE 0CF8 0D07 0D24 0D4B 0D85 0F00 0F4A 0F59 0F63 0F80 0FA5 0FBA 0FE4 0FF3 1010 1037 1071 10F1 
ImageDecoder far * far ImageDecoder::CreateFromExtension( char const far * )
			1267 
ImageDecoder far * far ImageDecoder::CreateFromMIME( char const far * )
			1251 
ImageDecoder far * far ImageDecoder::Get()
			01D8 02E4 1286 12C1 
ImageNode::Data far * far Allocator::Alloc<ImageNode::Data far >()
			065B 
int far Layout::CalculateHeight( ExplicitDimension )
			06B8 
int far Layout::CalculateWidth( ExplicitDimension )
			068E 
LinearAllocator far MemoryManager::pageAllocator
			1199 
memmove_		0A59 0C21 0DFF 10EA 
Node far * far Node::GetNextInTree()
			005C 1337 
NodeHandler far * far Node::nodeHandlers[]
			11D4 
strchr_			08B0 0C47 0E0F 0E26 0E47 0EE1 
strcmp_			00AD 1389 
strcpy_			08CB 0905 099C 09C4 0A84 0A93 0ACD 0B64 0B8C 0C3A 0C6F 0CAC 0D40 0D68 0F4F 0F5E 0F98 102C 1054 
strlen_			0A48 0C10 0C60 0DEE 0EA0 10D9 
strrchr_		0E84 
strstr_			0899 08F2 091A 092F 09AC 09D4 0A6B 0ABA 0AE2 0AF7 0B74 0B9C 0C99 0CBE 0CD3 0D50 0D78 0E65 0ECE 0F85 0FAA 0FBF 103C 1064 
TextElement::Data far * far TextElement::Construct( Allocator far &, char const far * )
			119E 
void far ImageDecoder::Begin( Image far *, bool )
			128E 
void far ImageNode::ImageLoadError( Node far * )
			082D 1125 12AD 145A 
void far Layout::BreakNewLine()
			0778 
void far Layout::ProgressCursor( Node far *, int, int )
			07B4 
void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			1100 
void far Node::InsertSibling( Node far * )
			11BA 
void far PageRenderer::MarkNodeDirty( Node far *, int, int )
			0151 131B 1415 1441 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000001 bytes
0000                          char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]:

BSS Size: 1 bytes

Segment: ImgNode_DATA1 PARA USE16 00000000 bytes

Segment: ImgNode_DATA2 BYTE USE16 00000034 bytes
0000                          L$209:
0000    3A 2F 2F 00                                     ://.
0004                          L$210:
0004    2F 2E 2F 00                                     /./.
0008                          L$211:
0008    2F 2E 2E 2F 00                                  /../.
000D                          L$212:
000D    3A 2F 2F 00                                     ://.
0011                          L$213:
0011    2F 2E 2E 2F 00                                  /../.
0016                          L$214:
0016    2F 2E 2E 2F 00                                  /../.
001B                          L$215:
001B    2F 2F 00                                        //.
001E                          L$216:
001E    68 74 74 70 3A 00                               http:.
0024                          L$217:
0024    3A 2F 2F 00                                     ://.
0028                          L$218:
0028    3A 2F 2F 00                                     ://.
002C                          L$219:
002C    68 74 74 70 3A 2F 2F 00                         http://.

File contains no line numbers.
Comdat: far MemBlockHandle::MemBlockHandle( MemBlockHandle const far & ) SEGMENT ANY 'ImgNode_TEXT' 00000018 bytes
0000                          far MemBlockHandle::MemBlockHandle( MemBlockHandle const far & ):
0000    56                        PUSH        SI 
0001    89 C6                     MOV         SI,AX 
0003    8E C2                     MOV         ES,DX 
0005    8E D9                     MOV         DS,CX 
0007    8A 07                     MOV         AL,byte ptr [BX] 
0009    26 88 04                  MOV         byte ptr ES:[SI],AL 
000C    43                        INC         BX 
000D    8D 44 01                  LEA         AX,0x1[SI] 
0010    9A 00 00 00 00            CALL        far MemBlockHandle::__fdhid::__fdhid( MemBlockHandle::__fdhid const far & ) 
0015    48                        DEC         AX 
0016    5E                        POP         SI 
0017    CB                        RETF        

Routine Size: 24 bytes,    Routine Base: W?$ct:MemBlockHandle$f(rfx$0$)_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far MemBlockHandle::__fdhid::__fdhid( MemBlockHandle::__fdhid const far & )
			0011 

File contains no line numbers.
Comdat: far MemBlockHandle::__fdhid::__fdhid( MemBlockHandle::__fdhid const far & ) SEGMENT ANY 'ImgNode_TEXT' 00000010 bytes
0000                          far MemBlockHandle::__fdhid::__fdhid( MemBlockHandle::__fdhid const far & ):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    8E C2                     MOV         ES,DX 
0004    89 C7                     MOV         DI,AX 
0006    8E D9                     MOV         DS,CX 
0008    89 DE                     MOV         SI,BX 
000A    A5                        MOVSW       
000B    A5                        MOVSW       
000C    A5                        MOVSW       
000D    5F                        POP         DI 
000E    5E                        POP         SI 
000F    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: W?$ct:__fdhid$:MemBlockHandle$f(rfx$0:1$)_ + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: ImageNode::Data far * far Allocator::Alloc<ImageNode::Data far >() SEGMENT ANY 'ImgNode_TEXT' 00000096 bytes
0000                          ImageNode::Data far * far Allocator::Alloc<ImageNode::Data far >():
0000    53                        PUSH        BX 
0001    51                        PUSH        CX 
0002    56                        PUSH        SI 
0003    57                        PUSH        DI 
0004    89 C6                     MOV         SI,AX 
0006    8E DA                     MOV         DS,DX 
0008    C4 3C                     LES         DI,dword ptr [SI] 
000A    BB 38 00                  MOV         BX,0x0038 
000D    26 FF 1D                  CALL        dword ptr ES:[DI] 
0010    85 D2                     TEST        DX,DX 
0012    75 04                     JNE         L$220 
0014    85 C0                     TEST        AX,AX 
0016    74 75                     JE          L$222 
0018                          L$220:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 38 00                  MOV         AX,0x0038 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    85 D2                     TEST        DX,DX 
0026    75 04                     JNE         L$221 
0028    85 C0                     TEST        AX,AX 
002A    74 65                     JE          L$223 
002C                          L$221:
002C    BB 03 00                  MOV         BX,0x0003 
002F    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
0034    8E DA                     MOV         DS,DX 
0036    89 C3                     MOV         BX,AX 
0038    83 C3 1C                  ADD         BX,0x001c 
003B    C6 07 00                  MOV         byte ptr [BX],0x00 
003E    83 EB 08                  SUB         BX,0x0008 
0041    C7 47 12 00 00            MOV         word ptr 0x12[BX],0x0000 
0046    8B 47 12                  MOV         AX,word ptr 0x12[BX] 
0049    89 47 10                  MOV         word ptr 0x10[BX],AX 
004C    89 47 04                  MOV         word ptr 0x4[BX],AX 
004F    89 47 02                  MOV         word ptr 0x2[BX],AX 
0052    89 07                     MOV         word ptr [BX],AX 
0054    C6 47 06 00               MOV         byte ptr 0x6[BX],0x00 
0058    C6 47 14 00               MOV         byte ptr 0x14[BX],0x00 
005C    83 EB 14                  SUB         BX,0x0014 
005F    C7 47 2A 00 00            MOV         word ptr 0x2a[BX],0x0000 
0064    C7 47 2C 00 00            MOV         word ptr 0x2c[BX],0x0000 
0069    C7 47 2E 00 00            MOV         word ptr 0x2e[BX],0x0000 
006E    C7 47 30 00 00            MOV         word ptr 0x30[BX],0x0000 
0073    C6 47 32 00               MOV         byte ptr 0x32[BX],0x00 
0077    C6 47 33 00               MOV         byte ptr 0x33[BX],0x00 
007B    83 C3 34                  ADD         BX,0x0034 
007E    C7 07 00 00               MOV         word ptr [BX],0x0000 
0082    43                        INC         BX 
0083    43                        INC         BX 
0084    C7 07 00 00               MOV         word ptr [BX],0x0000 
0088    8D 47 CA                  LEA         AX,-0x36[BX] 
008B    EB 04                     JMP         L$223 
008D                          L$222:
008D    31 C0                     XOR         AX,AX 
008F    31 D2                     XOR         DX,DX 
0091                          L$223:
0091    5F                        POP         DI 
0092    5E                        POP         SI 
0093    59                        POP         CX 
0094    5B                        POP         BX 
0095    CB                        RETF        

Routine Size: 150 bytes,    Routine Base: W?Alloc$::1f$Data$:ImageNode$$:Allocator$f()pf$1:2$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far Node::Node( Node::Type )
			0030 
void far * far operator new( int unsigned, void far * )
			0020 

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'ImgNode_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$224 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$225 
0018                          L$224:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$226 
0026                          L$225:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$226:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'ImgNode_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$227 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$228 
0018                          L$227:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$229 
0026                          L$228:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$229:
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
bool far ImageNode::Data::IsBrokenImageWithoutDimensions()
			ImgNode_TEXT		0000062E
bool far ImageNode::ParseContent( Node far *, char far *, int unsigned )
			ImgNode_TEXT		000011FC
ImageNode::Data far * far ImageNode::Construct( Allocator far & )
			ImgNode_TEXT		0000065A
void far ImageNode::BeginLayoutContext( Layout far &, Node far * )
			ImgNode_TEXT		0000065F
void far ImageNode::Draw( DrawContext far &, Node far * )
			ImgNode_TEXT		00000163
void far ImageNode::FinishContent( Node far *, LoadTask far & )
			ImgNode_TEXT		00001111
void far ImageNode::GenerateLayout( Layout far &, Node far * )
			ImgNode_TEXT		000006CD
void far ImageNode::ImageLoadError( Node far * )
			ImgNode_TEXT		00001141
void far ImageNode::LoadContent( Node far *, LoadTask far & )
			ImgNode_TEXT		000007BB
