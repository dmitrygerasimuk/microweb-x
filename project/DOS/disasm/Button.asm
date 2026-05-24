Module: F:\DOS\MICROWEB\dev\src\Nodes\Button.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Button_TEXT BYTE USE16 00000795 bytes
0000                          void far ButtonNode::Draw( DrawContext far &, Node far * ):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    55                        PUSH        BP 
0003    89 E5                     MOV         BP,SP 
0005    83 EC 0E                  SUB         SP,0x000e 
0008    53                        PUSH        BX 
0009    51                        PUSH        CX 
000A    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
000D    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0010    8B 54 14                  MOV         DX,word ptr 0x14[SI] 
0013    8B 44 16                  MOV         AX,word ptr 0x16[SI] 
0016    85 C0                     TEST        AX,AX 
0018    75 07                     JNE         L$1 
001A    85 D2                     TEST        DX,DX 
001C    75 03                     JNE         L$1 
001E    E9 37 03                  JMP         L$4 
0021                          L$1:
0021    89 F0                     MOV         AX,SI 
0023    8C DA                     MOV         DX,DS 
0025    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
002A    89 46 F8                  MOV         word ptr -0x8[BP],AX 
002D    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0030    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0035    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
0038    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
003B    8A 57 0B                  MOV         DL,byte ptr 0xb[BX] 
003E    8E D9                     MOV         DS,CX 
0040    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
0043    C5 3F                     LDS         DI,dword ptr [BX] 
0045    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
0048    89 5E F4                  MOV         word ptr -0xc[BP],BX 
004B    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
004E    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0051    88 D0                     MOV         AL,DL 
0053    30 E4                     XOR         AH,AH 
0055    50                        PUSH        AX 
0056    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
0059    26 8B 44 09               MOV         AX,word ptr ES:0x9[SI] 
005D    48                        DEC         AX 
005E    48                        DEC         AX 
005F    50                        PUSH        AX 
0060    26 8B 44 07               MOV         AX,word ptr ES:0x7[SI] 
0064    48                        DEC         AX 
0065    48                        DEC         AX 
0066    50                        PUSH        AX 
0067    26 8B 44 05               MOV         AX,word ptr ES:0x5[SI] 
006B    40                        INC         AX 
006C    50                        PUSH        AX 
006D    26 8B 44 03               MOV         AX,word ptr ES:0x3[SI] 
0071    40                        INC         AX 
0072    50                        PUSH        AX 
0073    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
0076    89 F8                     MOV         AX,DI 
0078    8C DA                     MOV         DX,DS 
007A    C5 7E F4                  LDS         DI,dword ptr -0xc[BP] 
007D    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
0080    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
0083    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
0086    C5 3F                     LDS         DI,dword ptr [BX] 
0088    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
008B    89 5E F6                  MOV         word ptr -0xa[BP],BX 
008E    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
0091    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0094    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0097    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
009A    C6 46 FD 00               MOV         byte ptr -0x3[BP],0x00 
009E    FF 76 FC                  PUSH        word ptr -0x4[BP] 
00A1    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
00A4    26 8B 44 07               MOV         AX,word ptr ES:0x7[SI] 
00A8    48                        DEC         AX 
00A9    48                        DEC         AX 
00AA    50                        PUSH        AX 
00AB    26 FF 74 05               PUSH        word ptr ES:0x5[SI] 
00AF    26 8B 44 03               MOV         AX,word ptr ES:0x3[SI] 
00B3    40                        INC         AX 
00B4    50                        PUSH        AX 
00B5    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
00B8    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
00BB    89 F8                     MOV         AX,DI 
00BD    8C DA                     MOV         DX,DS 
00BF    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
00C2    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
00C5    FF 5D 04                  CALL        dword ptr 0x4[DI] 
00C8    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
00CB    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
00CE    C5 3F                     LDS         DI,dword ptr [BX] 
00D0    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
00D3    89 5E F4                  MOV         word ptr -0xc[BP],BX 
00D6    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
00D9    89 46 F6                  MOV         word ptr -0xa[BP],AX 
00DC    FF 76 FC                  PUSH        word ptr -0x4[BP] 
00DF    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
00E2    26 8B 44 07               MOV         AX,word ptr ES:0x7[SI] 
00E6    48                        DEC         AX 
00E7    48                        DEC         AX 
00E8    50                        PUSH        AX 
00E9    26 8B 5C 05               MOV         BX,word ptr ES:0x5[SI] 
00ED    26 03 5C 09               ADD         BX,word ptr ES:0x9[SI] 
00F1    4B                        DEC         BX 
00F2    53                        PUSH        BX 
00F3    26 8B 44 03               MOV         AX,word ptr ES:0x3[SI] 
00F7    40                        INC         AX 
00F8    50                        PUSH        AX 
00F9    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
00FC    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
00FF    89 F8                     MOV         AX,DI 
0101    8C DA                     MOV         DX,DS 
0103    C5 7E F4                  LDS         DI,dword ptr -0xc[BP] 
0106    FF 5D 04                  CALL        dword ptr 0x4[DI] 
0109    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
010C    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
010F    C5 3F                     LDS         DI,dword ptr [BX] 
0111    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
0114    89 5E F6                  MOV         word ptr -0xa[BP],BX 
0117    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
011A    89 46 F4                  MOV         word ptr -0xc[BP],AX 
011D    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0120    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
0123    26 8B 44 07               MOV         AX,word ptr ES:0x7[SI] 
0127    48                        DEC         AX 
0128    48                        DEC         AX 
0129    50                        PUSH        AX 
012A    26 8B 5C 05               MOV         BX,word ptr ES:0x5[SI] 
012E    26 03 5C 09               ADD         BX,word ptr ES:0x9[SI] 
0132    4B                        DEC         BX 
0133    4B                        DEC         BX 
0134    53                        PUSH        BX 
0135    26 8B 44 03               MOV         AX,word ptr ES:0x3[SI] 
0139    40                        INC         AX 
013A    50                        PUSH        AX 
013B    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
013E    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
0141    89 F8                     MOV         AX,DI 
0143    8C DA                     MOV         DX,DS 
0145    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
0148    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
014B    FF 5D 04                  CALL        dword ptr 0x4[DI] 
014E    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
0151    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
0154    C5 3F                     LDS         DI,dword ptr [BX] 
0156    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
0159    89 5E F6                  MOV         word ptr -0xa[BP],BX 
015C    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
015F    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0162    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0165    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
0168    26 8B 44 09               MOV         AX,word ptr ES:0x9[SI] 
016C    48                        DEC         AX 
016D    48                        DEC         AX 
016E    50                        PUSH        AX 
016F    26 8B 44 05               MOV         AX,word ptr ES:0x5[SI] 
0173    40                        INC         AX 
0174    50                        PUSH        AX 
0175    26 FF 74 03               PUSH        word ptr ES:0x3[SI] 
0179    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
017C    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
017F    89 F8                     MOV         AX,DI 
0181    8C DA                     MOV         DX,DS 
0183    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
0186    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
0189    FF 5D 08                  CALL        dword ptr 0x8[DI] 
018C    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
018F    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
0192    C5 3F                     LDS         DI,dword ptr [BX] 
0194    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
0197    89 5E F4                  MOV         word ptr -0xc[BP],BX 
019A    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
019D    89 46 F6                  MOV         word ptr -0xa[BP],AX 
01A0    FF 76 FC                  PUSH        word ptr -0x4[BP] 
01A3    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
01A6    26 8B 44 09               MOV         AX,word ptr ES:0x9[SI] 
01AA    48                        DEC         AX 
01AB    48                        DEC         AX 
01AC    50                        PUSH        AX 
01AD    26 8B 44 05               MOV         AX,word ptr ES:0x5[SI] 
01B1    40                        INC         AX 
01B2    50                        PUSH        AX 
01B3    26 8B 5C 03               MOV         BX,word ptr ES:0x3[SI] 
01B7    26 03 5C 07               ADD         BX,word ptr ES:0x7[SI] 
01BB    4B                        DEC         BX 
01BC    53                        PUSH        BX 
01BD    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
01C0    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
01C3    89 F8                     MOV         AX,DI 
01C5    8C DA                     MOV         DX,DS 
01C7    C5 7E F4                  LDS         DI,dword ptr -0xc[BP] 
01CA    FF 5D 08                  CALL        dword ptr 0x8[DI] 
01CD    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
01D0    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
01D3    8B 3F                     MOV         DI,word ptr [BX] 
01D5    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
01D8    89 46 F2                  MOV         word ptr -0xe[BP],AX 
01DB    8E D8                     MOV         DS,AX 
01DD    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
01E0    89 5E F6                  MOV         word ptr -0xa[BP],BX 
01E3    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
01E6    89 46 F4                  MOV         word ptr -0xc[BP],AX 
01E9    89 F0                     MOV         AX,SI 
01EB    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
01EE    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
01F3    89 C3                     MOV         BX,AX 
01F5    8E DA                     MOV         DS,DX 
01F7    8A 07                     MOV         AL,byte ptr [BX] 
01F9    34 80                     XOR         AL,0x80 
01FB    04 80                     ADD         AL,0x80 
01FD    98                        CBW         
01FE    50                        PUSH        AX 
01FF    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0202    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0205    8B 44 05                  MOV         AX,word ptr 0x5[SI] 
0208    40                        INC         AX 
0209    40                        INC         AX 
020A    50                        PUSH        AX 
020B    8B 44 03                  MOV         AX,word ptr 0x3[SI] 
020E    05 08 00                  ADD         AX,0x0008 
0211    50                        PUSH        AX 
0212    FF 74 16                  PUSH        word ptr 0x16[SI] 
0215    FF 74 14                  PUSH        word ptr 0x14[SI] 
0218    FF 76 FA                  PUSH        word ptr -0x6[BP] 
021B    FF 76 F8                  PUSH        word ptr -0x8[BP] 
021E    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
0221    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
0224    89 F8                     MOV         AX,DI 
0226    C5 56 F2                  LDS         DX,dword ptr -0xe[BP] 
0229    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
022C    FF 5D 14                  CALL        dword ptr 0x14[DI] 
022F    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
0234    81 C3 22 1D               ADD         BX,0x1d22 
0238    8B 97 18 02               MOV         DX,word ptr 0x218[BX] 
023C    8B 87 1A 02               MOV         AX,word ptr 0x21a[BX] 
0240    3B 46 0C                  CMP         AX,word ptr 0xc[BP] 
0243    74 03                     JE          L$3 
0245                          L$2:
0245    E9 10 01                  JMP         L$4 
0248                          L$3:
0248    39 F2                     CMP         DX,SI 
024A    75 F9                     JNE         L$2 
024C    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
024F    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
0252    C5 3F                     LDS         DI,dword ptr [BX] 
0254    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
0257    89 5E F6                  MOV         word ptr -0xa[BP],BX 
025A    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
025D    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0260    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0263    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
0266    26 8B 44 07               MOV         AX,word ptr ES:0x7[SI] 
026A    48                        DEC         AX 
026B    48                        DEC         AX 
026C    50                        PUSH        AX 
026D    26 8B 44 05               MOV         AX,word ptr ES:0x5[SI] 
0271    40                        INC         AX 
0272    50                        PUSH        AX 
0273    26 8B 44 03               MOV         AX,word ptr ES:0x3[SI] 
0277    40                        INC         AX 
0278    50                        PUSH        AX 
0279    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
027C    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
027F    89 F8                     MOV         AX,DI 
0281    8C DA                     MOV         DX,DS 
0283    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
0286    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
0289    FF 5D 04                  CALL        dword ptr 0x4[DI] 
028C    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
028F    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
0292    C5 3F                     LDS         DI,dword ptr [BX] 
0294    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
0297    89 5E F6                  MOV         word ptr -0xa[BP],BX 
029A    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
029D    89 46 F4                  MOV         word ptr -0xc[BP],AX 
02A0    FF 76 FC                  PUSH        word ptr -0x4[BP] 
02A3    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
02A6    26 8B 44 07               MOV         AX,word ptr ES:0x7[SI] 
02AA    48                        DEC         AX 
02AB    48                        DEC         AX 
02AC    50                        PUSH        AX 
02AD    26 8B 5C 05               MOV         BX,word ptr ES:0x5[SI] 
02B1    26 03 5C 09               ADD         BX,word ptr ES:0x9[SI] 
02B5    83 EB 03                  SUB         BX,0x0003 
02B8    53                        PUSH        BX 
02B9    26 8B 44 03               MOV         AX,word ptr ES:0x3[SI] 
02BD    40                        INC         AX 
02BE    50                        PUSH        AX 
02BF    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
02C2    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
02C5    89 F8                     MOV         AX,DI 
02C7    8C DA                     MOV         DX,DS 
02C9    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
02CC    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
02CF    FF 5D 04                  CALL        dword ptr 0x4[DI] 
02D2    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
02D5    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
02D8    C5 3F                     LDS         DI,dword ptr [BX] 
02DA    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
02DD    89 5E F6                  MOV         word ptr -0xa[BP],BX 
02E0    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
02E3    89 46 F4                  MOV         word ptr -0xc[BP],AX 
02E6    FF 76 FC                  PUSH        word ptr -0x4[BP] 
02E9    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
02EC    26 8B 44 09               MOV         AX,word ptr ES:0x9[SI] 
02F0    2D 05 00                  SUB         AX,0x0005 
02F3    50                        PUSH        AX 
02F4    26 8B 44 05               MOV         AX,word ptr ES:0x5[SI] 
02F8    40                        INC         AX 
02F9    40                        INC         AX 
02FA    50                        PUSH        AX 
02FB    26 8B 44 03               MOV         AX,word ptr ES:0x3[SI] 
02FF    40                        INC         AX 
0300    50                        PUSH        AX 
0301    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
0304    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
0307    89 F8                     MOV         AX,DI 
0309    8C DA                     MOV         DX,DS 
030B    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
030E    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
0311    FF 5D 08                  CALL        dword ptr 0x8[DI] 
0314    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
0317    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
031A    C5 3F                     LDS         DI,dword ptr [BX] 
031C    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
031F    89 5E F4                  MOV         word ptr -0xc[BP],BX 
0322    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
0325    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0328    FF 76 FC                  PUSH        word ptr -0x4[BP] 
032B    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
032E    26 8B 44 09               MOV         AX,word ptr ES:0x9[SI] 
0332    2D 05 00                  SUB         AX,0x0005 
0335    50                        PUSH        AX 
0336    26 8B 44 05               MOV         AX,word ptr ES:0x5[SI] 
033A    40                        INC         AX 
033B    40                        INC         AX 
033C    50                        PUSH        AX 
033D    26 8B 5C 03               MOV         BX,word ptr ES:0x3[SI] 
0341    26 03 5C 07               ADD         BX,word ptr ES:0x7[SI] 
0345    4B                        DEC         BX 
0346    4B                        DEC         BX 
0347    53                        PUSH        BX 
0348    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
034B    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
034E    89 F8                     MOV         AX,DI 
0350    8C DA                     MOV         DX,DS 
0352    C5 76 F4                  LDS         SI,dword ptr -0xc[BP] 
0355    FF 5C 08                  CALL        dword ptr 0x8[SI] 
0358                          L$4:
0358    89 EC                     MOV         SP,BP 
035A    5D                        POP         BP 
035B    5F                        POP         DI 
035C    5E                        POP         SI 
035D    CA 04 00                  RETF        0x0004 

Routine Size: 864 bytes,    Routine Base: Button_TEXT + 0000

0360                          ButtonNode::Data far * far ButtonNode::Construct( Allocator far &, char const far *, void (far *)( )):
0360    56                        PUSH        SI 
0361    57                        PUSH        DI 
0362    55                        PUSH        BP 
0363    89 E5                     MOV         BP,SP 
0365    83 EC 0C                  SUB         SP,0x000c 
0368    89 C6                     MOV         SI,AX 
036A    89 56 FE                  MOV         word ptr -0x2[BP],DX 
036D    89 5E FC                  MOV         word ptr -0x4[BP],BX 
0370    31 C0                     XOR         AX,AX 
0372    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0375    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0378    85 C9                     TEST        CX,CX 
037A    75 04                     JNE         L$5 
037C    85 DB                     TEST        BX,BX 
037E    74 56                     JE          L$9 
0380                          L$5:
0380    8E DA                     MOV         DS,DX 
0382    8B 3C                     MOV         DI,word ptr [SI] 
0384    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
0387    89 46 F4                  MOV         word ptr -0xc[BP],AX 
038A    89 D8                     MOV         AX,BX 
038C    89 CA                     MOV         DX,CX 
038E    9A 00 00 00 00            CALL        strlen_ 
0393    89 C3                     MOV         BX,AX 
0395    43                        INC         BX 
0396    89 F0                     MOV         AX,SI 
0398    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
039B    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
039E    FF 1D                     CALL        dword ptr [DI] 
03A0    89 46 FA                  MOV         word ptr -0x6[BP],AX 
03A3    89 D7                     MOV         DI,DX 
03A5    85 D2                     TEST        DX,DX 
03A7    75 04                     JNE         L$6 
03A9    85 C0                     TEST        AX,AX 
03AB    74 08                     JE          L$7 
03AD                          L$6:
03AD    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
03B0    9A 00 00 00 00            CALL        strcpy_ 
03B5                          L$7:
03B5    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
03B8    89 46 F6                  MOV         word ptr -0xa[BP],AX 
03BB    89 7E F8                  MOV         word ptr -0x8[BP],DI 
03BE    85 FF                     TEST        DI,DI 
03C0    75 0A                     JNE         L$8 
03C2    85 C0                     TEST        AX,AX 
03C4    75 06                     JNE         L$8 
03C6    31 C0                     XOR         AX,AX 
03C8    31 D2                     XOR         DX,DX 
03CA    EB 8C                     JMP         L$4 
03CC                          L$8:
03CC    BB 01 00                  MOV         BX,0x0001 
03CF    89 FA                     MOV         DX,DI 
03D1    9A 00 00 00 00            CALL        void far HTMLParser::ReplaceAmpersandEscapeSequences( char far *, bool ) 
03D6                          L$9:
03D6    FF 76 0C                  PUSH        word ptr 0xc[BP] 
03D9    FF 76 0A                  PUSH        word ptr 0xa[BP] 
03DC    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
03DF    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
03E2    89 F0                     MOV         AX,SI 
03E4    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
03E7    9A 00 00 00 00            CALL        ButtonNode::Data far * far Allocator::Alloc<ButtonNode::Data far,char far * far,void (far * far)( Node far * )>( char far *, void (far *)( )) 
03EC    E9 69 FF                  JMP         L$4 

Routine Size: 143 bytes,    Routine Base: Button_TEXT + 0360

03EF                          Coord far ButtonNode::CalculateSize( Node far * ):
03EF    53                        PUSH        BX 
03F0    51                        PUSH        CX 
03F1    56                        PUSH        SI 
03F2    57                        PUSH        DI 
03F3    55                        PUSH        BP 
03F4    89 E5                     MOV         BP,SP 
03F6    50                        PUSH        AX 
03F7    50                        PUSH        AX 
03F8    89 C3                     MOV         BX,AX 
03FA    89 D1                     MOV         CX,DX 
03FC    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
0401    89 C6                     MOV         SI,AX 
0403    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0406    8E DA                     MOV         DS,DX 
0408    8A 84 60 04               MOV         AL,byte ptr 0x460[SI] 
040C    30 E4                     XOR         AH,AH 
040E    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0411    30 C0                     XOR         AL,AL 
0413    8E D9                     MOV         DS,CX 
0415    8B 7F 14                  MOV         DI,word ptr 0x14[BX] 
0418    8B 57 16                  MOV         DX,word ptr 0x16[BX] 
041B    85 D2                     TEST        DX,DX 
041D    75 04                     JNE         L$10 
041F    85 FF                     TEST        DI,DI 
0421    74 29                     JE          L$11 
0423                          L$10:
0423    89 D8                     MOV         AX,BX 
0425    89 CA                     MOV         DX,CX 
0427    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
042C    89 C7                     MOV         DI,AX 
042E    8E DA                     MOV         DS,DX 
0430    8A 05                     MOV         AL,byte ptr [DI] 
0432    34 80                     XOR         AL,0x80 
0434    04 80                     ADD         AL,0x80 
0436    98                        CBW         
0437    50                        PUSH        AX 
0438    8E D9                     MOV         DS,CX 
043A    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
043D    8B 4F 16                  MOV         CX,word ptr 0x16[BX] 
0440    89 C3                     MOV         BX,AX 
0442    89 F0                     MOV         AX,SI 
0444    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0447    9A 00 00 00 00            CALL        int far Font::CalculateWidth( char const far *, FontStyle::Type ) 
044C                          L$11:
044C    05 10 00                  ADD         AX,0x0010 
044F    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0452    83 C2 04                  ADD         DX,0x0004 
0455    89 EC                     MOV         SP,BP 
0457    5D                        POP         BP 
0458    5F                        POP         DI 
0459    5E                        POP         SI 
045A    59                        POP         CX 
045B    5B                        POP         BX 
045C    CB                        RETF        

Routine Size: 110 bytes,    Routine Base: Button_TEXT + 03EF

045D                          void far ButtonNode::GenerateLayout( Layout far &, Node far * ):
045D    56                        PUSH        SI 
045E    57                        PUSH        DI 
045F    55                        PUSH        BP 
0460    89 E5                     MOV         BP,SP 
0462    50                        PUSH        AX 
0463    89 DE                     MOV         SI,BX 
0465    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0468    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
046B    89 D8                     MOV         AX,BX 
046D    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0470    0E                        PUSH        CS 
0471    E8 00 00                  CALL        Coord far ButtonNode::CalculateSize( Node far * ) 
0474    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0477    89 47 07                  MOV         word ptr 0x7[BX],AX 
047A    89 57 09                  MOV         word ptr 0x9[BX],DX 
047D    8E D9                     MOV         DS,CX 
047F    8D 7C 2C                  LEA         DI,0x2c[SI] 
0482    C4 05                     LES         AX,dword ptr [DI] 
0484    8D 7C 14                  LEA         DI,0x14[SI] 
0487    C5 15                     LDS         DX,dword ptr [DI] 
0489    89 C7                     MOV         DI,AX 
048B    26 8B 45 02               MOV         AX,word ptr ES:0x2[DI] 
048F    89 D7                     MOV         DI,DX 
0491    2B 05                     SUB         AX,word ptr [DI] 
0493    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0496    3B 47 07                  CMP         AX,word ptr 0x7[BX] 
0499    7D 09                     JGE         L$12 
049B    89 F0                     MOV         AX,SI 
049D    89 CA                     MOV         DX,CX 
049F    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
04A4                          L$12:
04A4    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
04A7    8B 57 09                  MOV         DX,word ptr 0x9[BX] 
04AA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04AD    8D 7C 14                  LEA         DI,0x14[SI] 
04B0    C5 05                     LDS         AX,dword ptr [DI] 
04B2    89 C7                     MOV         DI,AX 
04B4    8B 0D                     MOV         CX,word ptr [DI] 
04B6    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
04B9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04BC    8B 7C 28                  MOV         DI,word ptr 0x28[SI] 
04BF    29 D7                     SUB         DI,DX 
04C1    01 F8                     ADD         AX,DI 
04C3    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
04C6    89 4F 03                  MOV         word ptr 0x3[BX],CX 
04C9    89 47 05                  MOV         word ptr 0x5[BX],AX 
04CC    FF 77 09                  PUSH        word ptr 0x9[BX] 
04CF    FF 77 07                  PUSH        word ptr 0x7[BX] 
04D2    8C D9                     MOV         CX,DS 
04D4    89 F0                     MOV         AX,SI 
04D6    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
04D9    9A 00 00 00 00            CALL        void far Layout::ProgressCursor( Node far *, int, int ) 
04DE    E9 77 FE                  JMP         L$4 

Routine Size: 132 bytes,    Routine Base: Button_TEXT + 045D

04E1                          bool far ButtonNode::HandleEvent( Node far *, Event const far & ):
04E1    56                        PUSH        SI 
04E2    57                        PUSH        DI 
04E3    55                        PUSH        BP 
04E4    89 E5                     MOV         BP,SP 
04E6    83 EC 0A                  SUB         SP,0x000a 
04E9    89 C7                     MOV         DI,AX 
04EB    89 56 FC                  MOV         word ptr -0x4[BP],DX 
04EE    89 DE                     MOV         SI,BX 
04F0    89 4E FE                  MOV         word ptr -0x2[BP],CX 
04F3    36 8B 1E 00 00            MOV         BX,word ptr SS:App far * far App::app 
04F8    36 8B 0E 02 00            MOV         CX,word ptr SS:App far * far App::app+0x2 
04FD    89 4E FA                  MOV         word ptr -0x6[BP],CX 
0500    81 C3 22 1D               ADD         BX,0x1d22 
0504    89 5E F6                  MOV         word ptr -0xa[BP],BX 
0507    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
050A    89 5E F8                  MOV         word ptr -0x8[BP],BX 
050D    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0510    8A 47 04                  MOV         AL,byte ptr 0x4[BX] 
0513    3C 03                     CMP         AL,0x03 
0515    72 34                     JB          L$14 
0517    76 35                     JBE         L$15 
0519    3C 05                     CMP         AL,0x05 
051B    74 33                     JE          L$16 
051D    3C 04                     CMP         AL,0x04 
051F    74 32                     JE          L$17 
0521    E9 D9 00                  JMP         L$29 
0524                          L$13:
0524    8E DA                     MOV         DS,DX 
0526    C6 45 04 01               MOV         byte ptr 0x4[DI],0x01 
052A    89 F3                     MOV         BX,SI 
052C    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
052F    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0532    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0535    9A 00 00 00 00            CALL        bool far AppInterface::FocusNode( Node far * ) 
053A    89 F3                     MOV         BX,SI 
053C    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
053F    89 F8                     MOV         AX,DI 
0541    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0544    0E                        PUSH        CS 
0545    E8 00 00                  CALL        void far ButtonNode::InvertButton( Node far * ) 
0548    E9 8F 00                  JMP         L$24 
054B                          L$14:
054B    E9 A1 00                  JMP         L$27 
054E                          L$15:
054E    EB 55                     JMP         L$21 
0550                          L$16:
0550    E9 92 00                  JMP         L$26 
0553                          L$17:
0553    EB 67                     JMP         L$22 
0555                          L$18:
0555    89 F3                     MOV         BX,SI 
0557    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
055A    89 F8                     MOV         AX,DI 
055C    0E                        PUSH        CS 
055D    E8 00 00                  CALL        void far ButtonNode::InvertButton( Node far * ) 
0560    31 DB                     XOR         BX,BX 
0562    31 C9                     XOR         CX,CX 
0564    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0567    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
056A    9A 00 00 00 00            CALL        bool far AppInterface::FocusNode( Node far * ) 
056F    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0572    8B 4F 0A                  MOV         CX,word ptr 0xa[BX] 
0575    8B 5F 08                  MOV         BX,word ptr 0x8[BX] 
0578    89 F0                     MOV         AX,SI 
057A    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
057D    9A 00 00 00 00            CALL        bool far Node::IsPointInsideNode( int, int ) 
0582    84 C0                     TEST        AL,AL 
0584    74 54                     JE          L$24 
0586    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0589    8B 4C 18                  MOV         CX,word ptr 0x18[SI] 
058C    8B 5C 1A                  MOV         BX,word ptr 0x1a[SI] 
058F    85 DB                     TEST        BX,BX 
0591    75 04                     JNE         L$20 
0593    85 C9                     TEST        CX,CX 
0595                          L$19:
0595    74 43                     JE          L$24 
0597                          L$20:
0597    89 F0                     MOV         AX,SI 
0599    8C DA                     MOV         DX,DS 
059B    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
059E    89 C3                     MOV         BX,AX 
05A0    FF 5F 18                  CALL        dword ptr 0x18[BX] 
05A3    EB 35                     JMP         L$24 
05A5                          L$21:
05A5    83 7F 06 0D               CMP         word ptr 0x6[BX],0x000d 
05A9    75 52                     JNE         L$29 
05AB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
05AE    8B 5C 18                  MOV         BX,word ptr 0x18[SI] 
05B1    8B 4C 1A                  MOV         CX,word ptr 0x1a[SI] 
05B4    85 C9                     TEST        CX,CX 
05B6    75 DF                     JNE         L$20 
05B8    85 DB                     TEST        BX,BX 
05BA    EB D9                     JMP         L$19 
05BC                          L$22:
05BC    8E DA                     MOV         DS,DX 
05BE    80 7D 04 00               CMP         byte ptr 0x4[DI],0x00 
05C2    75 1B                     JNE         L$25 
05C4    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
05C9    8A 5F 09                  MOV         BL,byte ptr 0x9[BX] 
05CC                          L$23:
05CC    30 FF                     XOR         BH,BH 
05CE    53                        PUSH        BX 
05CF    89 F3                     MOV         BX,SI 
05D1    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
05D4    89 F8                     MOV         AX,DI 
05D6    0E                        PUSH        CS 
05D7    E8 00 00                  CALL        void far ButtonNode::HighlightButton( Node far *, char unsigned ) 
05DA                          L$24:
05DA    B0 01                     MOV         AL,0x01 
05DC    E9 79 FD                  JMP         L$4 
05DF                          L$25:
05DF    C6 45 04 00               MOV         byte ptr 0x4[DI],0x00 
05E3    EB F5                     JMP         L$24 
05E5                          L$26:
05E5    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
05EA    8A 5F 0B                  MOV         BL,byte ptr 0xb[BX] 
05ED    EB DD                     JMP         L$23 
05EF                          L$27:
05EF    3C 01                     CMP         AL,0x01 
05F1    75 03                     JNE         L$28 
05F3    E9 5F FF                  JMP         L$18 
05F6                          L$28:
05F6    84 C0                     TEST        AL,AL 
05F8    75 03                     JNE         L$29 
05FA    E9 27 FF                  JMP         L$13 
05FD                          L$29:
05FD    30 C0                     XOR         AL,AL 
05FF    E9 56 FD                  JMP         L$4 

Routine Size: 289 bytes,    Routine Base: Button_TEXT + 04E1

0602                          void far ButtonNode::InvertButton( Node far * ):
0602    56                        PUSH        SI 
0603    57                        PUSH        DI 
0604    55                        PUSH        BP 
0605    89 E5                     MOV         BP,SP 
0607    83 EC 12                  SUB         SP,0x0012 
060A    89 DE                     MOV         SI,BX 
060C    89 4E FE                  MOV         word ptr -0x2[BP],CX 
060F    51                        PUSH        CX 
0610    53                        PUSH        BX 
0611    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
0615    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
061A    05 E0 02                  ADD         AX,0x02e0 
061D    8C D1                     MOV         CX,SS 
061F    8D 5E EE                  LEA         BX,-0x12[BP] 
0622    9A 00 00 00 00            CALL        void far PageRenderer::GenerateDrawContext( DrawContext far &, Node far * ) 
0627    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
062C    C4 3F                     LES         DI,dword ptr [BX] 
062E    89 D8                     MOV         AX,BX 
0630    8C DA                     MOV         DX,DS 
0632    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
0636    C5 5E EE                  LDS         BX,dword ptr -0x12[BP] 
0639    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
063C    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
063F    26 8B 44 09               MOV         AX,word ptr ES:0x9[SI] 
0643    2D 03 00                  SUB         AX,0x0003 
0646    50                        PUSH        AX 
0647    26 8B 44 07               MOV         AX,word ptr ES:0x7[SI] 
064B    48                        DEC         AX 
064C    48                        DEC         AX 
064D    50                        PUSH        AX 
064E    26 8B 44 05               MOV         AX,word ptr ES:0x5[SI] 
0652    40                        INC         AX 
0653    50                        PUSH        AX 
0654    26 8B 44 03               MOV         AX,word ptr ES:0x3[SI] 
0658    40                        INC         AX 
0659    50                        PUSH        AX 
065A    8C D1                     MOV         CX,SS 
065C    8D 5E EE                  LEA         BX,-0x12[BP] 
065F    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
0662    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
0665    FF 5D 10                  CALL        dword ptr 0x10[DI] 
0668    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
066D    C4 37                     LES         SI,dword ptr [BX] 
066F    89 D8                     MOV         AX,BX 
0671    8C DA                     MOV         DX,DS 
0673    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
0677    89 EC                     MOV         SP,BP 
0679    5D                        POP         BP 
067A    5F                        POP         DI 
067B    5E                        POP         SI 
067C    CB                        RETF        

Routine Size: 123 bytes,    Routine Base: Button_TEXT + 0602

067D                          void far ButtonNode::HighlightButton( Node far *, char unsigned ):
067D    56                        PUSH        SI 
067E    57                        PUSH        DI 
067F    55                        PUSH        BP 
0680    89 E5                     MOV         BP,SP 
0682    83 EC 14                  SUB         SP,0x0014 
0685    89 DE                     MOV         SI,BX 
0687    89 4E FE                  MOV         word ptr -0x2[BP],CX 
068A    51                        PUSH        CX 
068B    53                        PUSH        BX 
068C    36 8B 1E 00 00            MOV         BX,word ptr SS:App far * far App::app 
0691    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
0696    8D 87 E0 02               LEA         AX,0x2e0[BX] 
069A    8C D1                     MOV         CX,SS 
069C    8D 5E EC                  LEA         BX,-0x14[BP] 
069F    9A 00 00 00 00            CALL        void far PageRenderer::GenerateDrawContext( DrawContext far &, Node far * ) 
06A4    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
06A9    C4 3F                     LES         DI,dword ptr [BX] 
06AB    89 D8                     MOV         AX,BX 
06AD    8C DA                     MOV         DX,DS 
06AF    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
06B3    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
06B6    C4 7F 0A                  LES         DI,dword ptr 0xa[BX] 
06B9    8A 56 0A                  MOV         DL,byte ptr 0xa[BP] 
06BC    88 56 FC                  MOV         byte ptr -0x4[BP],DL 
06BF    C6 46 FD 00               MOV         byte ptr -0x3[BP],0x00 
06C3    FF 76 FC                  PUSH        word ptr -0x4[BP] 
06C6    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
06C9    8B 44 07                  MOV         AX,word ptr 0x7[SI] 
06CC    48                        DEC         AX 
06CD    48                        DEC         AX 
06CE    50                        PUSH        AX 
06CF    8B 44 05                  MOV         AX,word ptr 0x5[SI] 
06D2    40                        INC         AX 
06D3    50                        PUSH        AX 
06D4    8B 44 03                  MOV         AX,word ptr 0x3[SI] 
06D7    40                        INC         AX 
06D8    50                        PUSH        AX 
06D9    8C D1                     MOV         CX,SS 
06DB    8D 5E EC                  LEA         BX,-0x14[BP] 
06DE    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
06E1    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
06E4    26 FF 5D 04               CALL        dword ptr ES:0x4[DI] 
06E8    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
06EB    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
06EE    FF 76 FC                  PUSH        word ptr -0x4[BP] 
06F1    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
06F4    26 8B 54 07               MOV         DX,word ptr ES:0x7[SI] 
06F8    4A                        DEC         DX 
06F9    4A                        DEC         DX 
06FA    52                        PUSH        DX 
06FB    26 8B 5C 05               MOV         BX,word ptr ES:0x5[SI] 
06FF    26 03 5C 09               ADD         BX,word ptr ES:0x9[SI] 
0703    83 EB 03                  SUB         BX,0x0003 
0706    53                        PUSH        BX 
0707    26 8B 54 03               MOV         DX,word ptr ES:0x3[SI] 
070B    42                        INC         DX 
070C    52                        PUSH        DX 
070D    8C D1                     MOV         CX,SS 
070F    8D 5E EC                  LEA         BX,-0x14[BP] 
0712    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
0715    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
0718    FF 5D 04                  CALL        dword ptr 0x4[DI] 
071B    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
071E    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
0721    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0724    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0727    26 8B 54 09               MOV         DX,word ptr ES:0x9[SI] 
072B    83 EA 05                  SUB         DX,0x0005 
072E    52                        PUSH        DX 
072F    26 8B 54 05               MOV         DX,word ptr ES:0x5[SI] 
0733    42                        INC         DX 
0734    42                        INC         DX 
0735    52                        PUSH        DX 
0736    26 8B 54 03               MOV         DX,word ptr ES:0x3[SI] 
073A    42                        INC         DX 
073B    52                        PUSH        DX 
073C    8C D1                     MOV         CX,SS 
073E    8D 5E EC                  LEA         BX,-0x14[BP] 
0741    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
0744    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
0747    FF 5D 08                  CALL        dword ptr 0x8[DI] 
074A    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
074D    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
0750    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0753    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0756    26 8B 54 09               MOV         DX,word ptr ES:0x9[SI] 
075A    83 EA 05                  SUB         DX,0x0005 
075D    52                        PUSH        DX 
075E    26 8B 54 05               MOV         DX,word ptr ES:0x5[SI] 
0762    42                        INC         DX 
0763    42                        INC         DX 
0764    52                        PUSH        DX 
0765    26 8B 5C 03               MOV         BX,word ptr ES:0x3[SI] 
0769    26 03 5C 07               ADD         BX,word ptr ES:0x7[SI] 
076D    4B                        DEC         BX 
076E    4B                        DEC         BX 
076F    53                        PUSH        BX 
0770    8C D1                     MOV         CX,SS 
0772    8D 5E EC                  LEA         BX,-0x14[BP] 
0775    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
0778    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
077B    FF 5D 08                  CALL        dword ptr 0x8[DI] 
077E    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0783    C4 37                     LES         SI,dword ptr [BX] 
0785    89 D8                     MOV         AX,BX 
0787    8C DA                     MOV         DX,DS 
0789    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
078D    89 EC                     MOV         SP,BP 
078F    5D                        POP         BP 
0790    5F                        POP         DI 
0791    5E                        POP         SI 
0792    CA 02 00                  RETF        0x0002 

Routine Size: 280 bytes,    Routine Base: Button_TEXT + 067D

No disassembly errors

List of external references

SYMBOL
-------
App far * far App::app	0232 04F6 04FB 0613 0618 068F 0694 
bool far AppInterface::FocusNode( Node far * )
			0536 056B 
bool far Node::IsPointInsideNode( int, int )
			057E 
ButtonNode::Data far * far Allocator::Alloc<ButtonNode::Data far,char far * far,void (far * far)( Node far * )>( char far *, void (far *)( ))
			03E8 
Coord far ButtonNode::CalculateSize( Node far * )
			0472 
ElementStyle const far & far Node::GetStyle()
			01EF 0428 
Font far * far Node::GetStyleFont()
			0026 03FD 
InputDriver far * far Platform::input
			062A 066B 06A7 0781 
int far Font::CalculateWidth( char const far *, FontStyle::Type )
			0448 
strcpy_			03B1 
strlen_			038F 
VideoDriver far * far Platform::video
			0033 05C7 05E8 
void far ButtonNode::HighlightButton( Node far *, char unsigned )
			05D8 
void far ButtonNode::InvertButton( Node far * )
			0546 055E 
void far HTMLParser::ReplaceAmpersandEscapeSequences( char far *, bool )
			03D2 
void far Layout::BreakNewLine()
			04A0 
void far Layout::ProgressCursor( Node far *, int, int )
			04DA 
void far PageRenderer::GenerateDrawContext( DrawContext far &, Node far * )
			0623 06A0 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Button_DATA1 PARA USE16 00000000 bytes

File contains no line numbers.
Comdat: ButtonNode::Data far * far Allocator::Alloc<ButtonNode::Data far,char far * far,void (far * far)( Node far * )>( char far *, void (far *)( )) SEGMENT ANY 'Button_TEXT' 00000069 bytes
0000                          ButtonNode::Data far * far Allocator::Alloc<ButtonNode::Data far,char far * far,void (far * far)( Node far * )>( char far *, void (far *)( )):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    55                        PUSH        BP 
0003    89 E5                     MOV         BP,SP 
0005    50                        PUSH        AX 
0006    50                        PUSH        AX 
0007    89 C6                     MOV         SI,AX 
0009    8E DA                     MOV         DS,DX 
000B    89 5E FC                  MOV         word ptr -0x4[BP],BX 
000E    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0011    C4 3C                     LES         DI,dword ptr [SI] 
0013    BB 1C 00                  MOV         BX,0x001c 
0016    26 FF 1D                  CALL        dword ptr ES:[DI] 
0019    85 D2                     TEST        DX,DX 
001B    75 04                     JNE         L$30 
001D    85 C0                     TEST        AX,AX 
001F    74 3C                     JE          L$32 
0021                          L$30:
0021    89 C3                     MOV         BX,AX 
0023    89 D1                     MOV         CX,DX 
0025    B8 1C 00                  MOV         AX,0x001c 
0028    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
002D    85 D2                     TEST        DX,DX 
002F    75 04                     JNE         L$31 
0031    85 C0                     TEST        AX,AX 
0033    74 2C                     JE          L$33 
0035                          L$31:
0035    BB 08 00                  MOV         BX,0x0008 
0038    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
003D    89 C3                     MOV         BX,AX 
003F    8E DA                     MOV         DS,DX 
0041    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0044    89 47 14                  MOV         word ptr 0x14[BX],AX 
0047    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
004A    89 47 16                  MOV         word ptr 0x16[BX],AX 
004D    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0050    89 47 18                  MOV         word ptr 0x18[BX],AX 
0053    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0056    89 47 1A                  MOV         word ptr 0x1a[BX],AX 
0059    89 D8                     MOV         AX,BX 
005B    EB 04                     JMP         L$33 
005D                          L$32:
005D    31 C0                     XOR         AX,AX 
005F    31 D2                     XOR         DX,DX 
0061                          L$33:
0061    89 EC                     MOV         SP,BP 
0063    5D                        POP         BP 
0064    5F                        POP         DI 
0065    5E                        POP         SI 
0066    CA 04 00                  RETF        0x0004 

Routine Size: 105 bytes,    Routine Base: W?Alloc$::1f$Data$:ButtonNode$$1fpfa1fpf(pf$Node$$)v:Allocator$f(pfapf(pf$3$)v)pf$1:2$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far Node::Node( Node::Type )
			0039 
void far * far operator new( int unsigned, void far * )
			0029 

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'Button_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$34 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$35 
0018                          L$34:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$36 
0026                          L$35:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$36:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'Button_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$37 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$38 
0018                          L$37:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$39 
0026                          L$38:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$39:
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
bool far ButtonNode::HandleEvent( Node far *, Event const far & )
			Button_TEXT		000004E1
ButtonNode::Data far * far ButtonNode::Construct( Allocator far &, char const far *, void (far *)( ))
			Button_TEXT		00000360
Coord far ButtonNode::CalculateSize( Node far * )
			Button_TEXT		000003EF
void far ButtonNode::Draw( DrawContext far &, Node far * )
			Button_TEXT		00000000
void far ButtonNode::GenerateLayout( Layout far &, Node far * )
			Button_TEXT		0000045D
void far ButtonNode::HighlightButton( Node far *, char unsigned )
			Button_TEXT		0000067D
void far ButtonNode::InvertButton( Node far * )
			Button_TEXT		00000602
