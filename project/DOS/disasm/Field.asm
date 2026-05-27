Module: F:\DOS\MICROWEB\dev\src\Nodes\Field.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Field_TEXT BYTE USE16 00001240 bytes
0000                          void far TextFieldNode::Draw( DrawContext far &, Node far * ):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    55                        PUSH        BP 
0003    89 E5                     MOV         BP,SP 
0005    83 EC 22                  SUB         SP,0x0022 
0008    50                        PUSH        AX 
0009    52                        PUSH        DX 
000A    53                        PUSH        BX 
000B    51                        PUSH        CX 
000C    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
000F    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0012    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
0017    89 46 F6                  MOV         word ptr -0xa[BP],AX 
001A    89 56 F8                  MOV         word ptr -0x8[BP],DX 
001D    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0022    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
0025    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0028    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
002B    8A 4F 08                  MOV         CL,byte ptr 0x8[BX] 
002E    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0031    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
0034    C5 37                     LDS         SI,dword ptr [BX] 
0036    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
0039    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
003C    89 46 F0                  MOV         word ptr -0x10[BP],AX 
003F    88 C8                     MOV         AL,CL 
0041    30 E4                     XOR         AH,AH 
0043    50                        PUSH        AX 
0044    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0047    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
004B    48                        DEC         AX 
004C    48                        DEC         AX 
004D    50                        PUSH        AX 
004E    26 8B 47 07               MOV         AX,word ptr ES:0x7[BX] 
0052    48                        DEC         AX 
0053    48                        DEC         AX 
0054    50                        PUSH        AX 
0055    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
0059    40                        INC         AX 
005A    50                        PUSH        AX 
005B    26 8B 47 03               MOV         AX,word ptr ES:0x3[BX] 
005F    40                        INC         AX 
0060    50                        PUSH        AX 
0061    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
0064    8B 4E D6                  MOV         CX,word ptr -0x2a[BP] 
0067    89 F0                     MOV         AX,SI 
0069    8C DA                     MOV         DX,DS 
006B    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
006E    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
0071    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0074    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
0077    C5 37                     LDS         SI,dword ptr [BX] 
0079    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
007C    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
007F    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0082    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0085    88 46 FA                  MOV         byte ptr -0x6[BP],AL 
0088    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
008C    FF 76 FA                  PUSH        word ptr -0x6[BP] 
008F    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0092    26 8B 47 07               MOV         AX,word ptr ES:0x7[BX] 
0096    48                        DEC         AX 
0097    48                        DEC         AX 
0098    50                        PUSH        AX 
0099    26 FF 77 05               PUSH        word ptr ES:0x5[BX] 
009D    26 8B 47 03               MOV         AX,word ptr ES:0x3[BX] 
00A1    40                        INC         AX 
00A2    50                        PUSH        AX 
00A3    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
00A6    8B 4E D6                  MOV         CX,word ptr -0x2a[BP] 
00A9    89 F0                     MOV         AX,SI 
00AB    8C DA                     MOV         DX,DS 
00AD    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
00B0    FF 5D 04                  CALL        dword ptr 0x4[DI] 
00B3    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
00B6    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
00B9    C5 37                     LDS         SI,dword ptr [BX] 
00BB    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
00BE    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
00C1    89 46 F4                  MOV         word ptr -0xc[BP],AX 
00C4    FF 76 FA                  PUSH        word ptr -0x6[BP] 
00C7    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
00CA    26 8B 47 07               MOV         AX,word ptr ES:0x7[BX] 
00CE    48                        DEC         AX 
00CF    48                        DEC         AX 
00D0    50                        PUSH        AX 
00D1    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
00D5    26 03 47 09               ADD         AX,word ptr ES:0x9[BX] 
00D9    48                        DEC         AX 
00DA    50                        PUSH        AX 
00DB    26 8B 47 03               MOV         AX,word ptr ES:0x3[BX] 
00DF    40                        INC         AX 
00E0    50                        PUSH        AX 
00E1    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
00E4    8B 4E D6                  MOV         CX,word ptr -0x2a[BP] 
00E7    89 F0                     MOV         AX,SI 
00E9    8C DA                     MOV         DX,DS 
00EB    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
00EE    FF 5D 04                  CALL        dword ptr 0x4[DI] 
00F1    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
00F4    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
00F7    C5 37                     LDS         SI,dword ptr [BX] 
00F9    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
00FC    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
00FF    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0102    FF 76 FA                  PUSH        word ptr -0x6[BP] 
0105    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0108    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
010C    48                        DEC         AX 
010D    48                        DEC         AX 
010E    50                        PUSH        AX 
010F    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
0113    40                        INC         AX 
0114    50                        PUSH        AX 
0115    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
0119    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
011C    8B 4E D6                  MOV         CX,word ptr -0x2a[BP] 
011F    89 F0                     MOV         AX,SI 
0121    8C DA                     MOV         DX,DS 
0123    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0126    FF 5D 08                  CALL        dword ptr 0x8[DI] 
0129    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
012C    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
012F    C5 37                     LDS         SI,dword ptr [BX] 
0131    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
0134    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
0137    89 46 F0                  MOV         word ptr -0x10[BP],AX 
013A    FF 76 FA                  PUSH        word ptr -0x6[BP] 
013D    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0140    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
0144    48                        DEC         AX 
0145    48                        DEC         AX 
0146    50                        PUSH        AX 
0147    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
014B    40                        INC         AX 
014C    50                        PUSH        AX 
014D    26 8B 47 03               MOV         AX,word ptr ES:0x3[BX] 
0151    26 03 47 07               ADD         AX,word ptr ES:0x7[BX] 
0155    48                        DEC         AX 
0156    50                        PUSH        AX 
0157    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
015A    8B 4E D6                  MOV         CX,word ptr -0x2a[BP] 
015D    89 F0                     MOV         AX,SI 
015F    8C DA                     MOV         DX,DS 
0161    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0164    FF 5D 08                  CALL        dword ptr 0x8[DI] 
0167    B9 08 00                  MOV         CX,0x0008 
016A    16                        PUSH        SS 
016B    07                        POP         ES 
016C    8D 7E DE                  LEA         DI,-0x22[BP] 
016F    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0172    8B 76 D8                  MOV         SI,word ptr -0x28[BP] 
0175    F3 A5                     REP MOVSW   
0177    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
017A    8B 47 03                  MOV         AX,word ptr 0x3[BX] 
017D    03 47 07                  ADD         AX,word ptr 0x7[BX] 
0180    48                        DEC         AX 
0181    48                        DEC         AX 
0182    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
0185    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
018A    81 C3 22 1D               ADD         BX,0x1d22 
018E    8B 87 18 02               MOV         AX,word ptr 0x218[BX] 
0192    8B 9F 1A 02               MOV         BX,word ptr 0x21a[BX] 
0196    3B 5E 0C                  CMP         BX,word ptr 0xc[BP] 
0199    75 47                     JNE         L$1 
019B    3B 46 0A                  CMP         AX,word ptr 0xa[BP] 
019E    75 42                     JNE         L$1 
01A0    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
01A3    80 7F 1E 00               CMP         byte ptr 0x1e[BX],0x00 
01A7    74 3C                     JE          L$2 
01A9    FF 76 FA                  PUSH        word ptr -0x6[BP] 
01AC    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
01AF    40                        INC         AX 
01B0    40                        INC         AX 
01B1    50                        PUSH        AX 
01B2    8B 47 03                  MOV         AX,word ptr 0x3[BX] 
01B5    05 04 00                  ADD         AX,0x0004 
01B8    50                        PUSH        AX 
01B9    8B 5F 14                  MOV         BX,word ptr 0x14[BX] 
01BC    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
01BF    8B 44 16                  MOV         AX,word ptr 0x16[SI] 
01C2    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
01C5    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
01C8    03 5C 04                  ADD         BX,word ptr 0x4[SI] 
01CB    50                        PUSH        AX 
01CC    53                        PUSH        BX 
01CD    FF 76 F8                  PUSH        word ptr -0x8[BP] 
01D0    FF 76 F6                  PUSH        word ptr -0xa[BP] 
01D3    8C D1                     MOV         CX,SS 
01D5    8D 5E DE                  LEA         BX,-0x22[BP] 
01D8    89 F0                     MOV         AX,SI 
01DA    8C DA                     MOV         DX,DS 
01DC    0E                        PUSH        CS 
01DD    E8 00 00                  CALL        void far TextFieldNode::DrawPasswordString( DrawContext far &, Font far *, char const far *, int, int, char unsigned ) 
01E0    EB 67                     JMP         L$3 
01E2                          L$1:
01E2    E9 9A 01                  JMP         L$6 
01E5                          L$2:
01E5    8B 7E DE                  MOV         DI,word ptr -0x22[BP] 
01E8    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
01EB    89 46 EE                  MOV         word ptr -0x12[BP],AX 
01EE    8E D8                     MOV         DS,AX 
01F0    89 FB                     MOV         BX,DI 
01F2    8B 77 0A                  MOV         SI,word ptr 0xa[BX] 
01F5    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
01F8    89 46 F0                  MOV         word ptr -0x10[BP],AX 
01FB    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
01FE    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0201    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
0206    89 C3                     MOV         BX,AX 
0208    8E DA                     MOV         DS,DX 
020A    8A 07                     MOV         AL,byte ptr [BX] 
020C    34 80                     XOR         AL,0x80 
020E    04 80                     ADD         AL,0x80 
0210    98                        CBW         
0211    50                        PUSH        AX 
0212    FF 76 FA                  PUSH        word ptr -0x6[BP] 
0215    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0218    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
021B    40                        INC         AX 
021C    40                        INC         AX 
021D    50                        PUSH        AX 
021E    8B 47 03                  MOV         AX,word ptr 0x3[BX] 
0221    05 04 00                  ADD         AX,0x0004 
0224    50                        PUSH        AX 
0225    8B 4F 14                  MOV         CX,word ptr 0x14[BX] 
0228    8B 47 16                  MOV         AX,word ptr 0x16[BX] 
022B    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
022E    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0231    03 4F 04                  ADD         CX,word ptr 0x4[BX] 
0234    50                        PUSH        AX 
0235    51                        PUSH        CX 
0236    FF 76 F8                  PUSH        word ptr -0x8[BP] 
0239    FF 76 F6                  PUSH        word ptr -0xa[BP] 
023C    8C D1                     MOV         CX,SS 
023E    8D 5E DE                  LEA         BX,-0x22[BP] 
0241    89 F8                     MOV         AX,DI 
0243    C5 56 EE                  LDS         DX,dword ptr -0x12[BP] 
0246    FF 5C 14                  CALL        dword ptr 0x14[SI] 
0249                          L$3:
0249    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
024C    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
024F    83 7F 0A 00               CMP         word ptr 0xa[BX],0x0000 
0253    7E 16                     JLE         L$4 
0255    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0258    FF 76 0A                  PUSH        word ptr 0xa[BP] 
025B    8C D1                     MOV         CX,SS 
025D    8D 5E DE                  LEA         BX,-0x22[BP] 
0260    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
0263    8C DA                     MOV         DX,DS 
0265    0E                        PUSH        CS 
0266    E8 00 00                  CALL        void far TextFieldNode::DrawSelection( DrawContext far &, Node far * ) 
0269    EB 15                     JMP         L$5 
026B                          L$4:
026B    FF 76 0C                  PUSH        word ptr 0xc[BP] 
026E    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0271    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
0274    8B 4E D6                  MOV         CX,word ptr -0x2a[BP] 
0277    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
027A    8C DA                     MOV         DX,DS 
027C    0E                        PUSH        CS 
027D    E8 00 00                  CALL        void far TextFieldNode::DrawCursor( DrawContext far &, Node far * ) 
0280                          L$5:
0280    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0283    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
0286    C5 37                     LDS         SI,dword ptr [BX] 
0288    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
028B    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
028E    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0291    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
0294    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
0297    C6 46 F5 00               MOV         byte ptr -0xb[BP],0x00 
029B    FF 76 F4                  PUSH        word ptr -0xc[BP] 
029E    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
02A1    26 8B 47 07               MOV         AX,word ptr ES:0x7[BX] 
02A5    48                        DEC         AX 
02A6    48                        DEC         AX 
02A7    50                        PUSH        AX 
02A8    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
02AC    40                        INC         AX 
02AD    50                        PUSH        AX 
02AE    26 8B 47 03               MOV         AX,word ptr ES:0x3[BX] 
02B2    40                        INC         AX 
02B3    50                        PUSH        AX 
02B4    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
02B7    8B 4E D6                  MOV         CX,word ptr -0x2a[BP] 
02BA    89 F0                     MOV         AX,SI 
02BC    8C DA                     MOV         DX,DS 
02BE    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
02C1    FF 5D 04                  CALL        dword ptr 0x4[DI] 
02C4    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
02C7    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
02CA    C5 37                     LDS         SI,dword ptr [BX] 
02CC    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
02CF    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
02D2    89 46 F0                  MOV         word ptr -0x10[BP],AX 
02D5    FF 76 F4                  PUSH        word ptr -0xc[BP] 
02D8    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
02DB    26 8B 47 07               MOV         AX,word ptr ES:0x7[BX] 
02DF    48                        DEC         AX 
02E0    48                        DEC         AX 
02E1    50                        PUSH        AX 
02E2    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
02E6    26 03 47 09               ADD         AX,word ptr ES:0x9[BX] 
02EA    48                        DEC         AX 
02EB    48                        DEC         AX 
02EC    50                        PUSH        AX 
02ED    26 8B 47 03               MOV         AX,word ptr ES:0x3[BX] 
02F1    40                        INC         AX 
02F2    50                        PUSH        AX 
02F3    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
02F6    8B 4E D6                  MOV         CX,word ptr -0x2a[BP] 
02F9    89 F0                     MOV         AX,SI 
02FB    8C DA                     MOV         DX,DS 
02FD    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0300    FF 5D 04                  CALL        dword ptr 0x4[DI] 
0303    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0306    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
0309    C5 37                     LDS         SI,dword ptr [BX] 
030B    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
030E    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
0311    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0314    FF 76 F4                  PUSH        word ptr -0xc[BP] 
0317    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
031A    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
031E    48                        DEC         AX 
031F    48                        DEC         AX 
0320    50                        PUSH        AX 
0321    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
0325    40                        INC         AX 
0326    50                        PUSH        AX 
0327    26 8B 47 03               MOV         AX,word ptr ES:0x3[BX] 
032B    40                        INC         AX 
032C    50                        PUSH        AX 
032D    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
0330    8B 4E D6                  MOV         CX,word ptr -0x2a[BP] 
0333    89 F0                     MOV         AX,SI 
0335    8C DA                     MOV         DX,DS 
0337    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
033A    FF 5D 08                  CALL        dword ptr 0x8[DI] 
033D    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0340    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
0343    C5 37                     LDS         SI,dword ptr [BX] 
0345    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
0348    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
034B    89 46 F0                  MOV         word ptr -0x10[BP],AX 
034E    FF 76 F4                  PUSH        word ptr -0xc[BP] 
0351    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0354    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
0358    48                        DEC         AX 
0359    48                        DEC         AX 
035A    50                        PUSH        AX 
035B    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
035F    40                        INC         AX 
0360    50                        PUSH        AX 
0361    26 8B 47 03               MOV         AX,word ptr ES:0x3[BX] 
0365    26 03 47 07               ADD         AX,word ptr ES:0x7[BX] 
0369    48                        DEC         AX 
036A    48                        DEC         AX 
036B    50                        PUSH        AX 
036C    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
036F    8B 4E D6                  MOV         CX,word ptr -0x2a[BP] 
0372    89 F0                     MOV         AX,SI 
0374    8C DA                     MOV         DX,DS 
0376    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0379    FF 5D 08                  CALL        dword ptr 0x8[DI] 
037C    E9 90 00                  JMP         L$8 
037F                          L$6:
037F    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0382    80 7F 1E 00               CMP         byte ptr 0x1e[BX],0x00 
0386    74 2D                     JE          L$7 
0388    FF 76 FA                  PUSH        word ptr -0x6[BP] 
038B    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
038E    40                        INC         AX 
038F    40                        INC         AX 
0390    50                        PUSH        AX 
0391    8B 47 03                  MOV         AX,word ptr 0x3[BX] 
0394    05 04 00                  ADD         AX,0x0004 
0397    50                        PUSH        AX 
0398    FF 77 16                  PUSH        word ptr 0x16[BX] 
039B    FF 77 14                  PUSH        word ptr 0x14[BX] 
039E    FF 76 F8                  PUSH        word ptr -0x8[BP] 
03A1    FF 76 F6                  PUSH        word ptr -0xa[BP] 
03A4    8C D1                     MOV         CX,SS 
03A6    8D 5E DE                  LEA         BX,-0x22[BP] 
03A9    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
03AC    8B 56 DA                  MOV         DX,word ptr -0x26[BP] 
03AF    0E                        PUSH        CS 
03B0    E8 00 00                  CALL        void far TextFieldNode::DrawPasswordString( DrawContext far &, Font far *, char const far *, int, int, char unsigned ) 
03B3    EB 5A                     JMP         L$8 
03B5                          L$7:
03B5    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
03B8    89 5E F2                  MOV         word ptr -0xe[BP],BX 
03BB    8B 7E E0                  MOV         DI,word ptr -0x20[BP] 
03BE    8E DF                     MOV         DS,DI 
03C0    8B 77 0A                  MOV         SI,word ptr 0xa[BX] 
03C3    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
03C6    89 46 F4                  MOV         word ptr -0xc[BP],AX 
03C9    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
03CC    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
03CF    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
03D4    89 C3                     MOV         BX,AX 
03D6    8E DA                     MOV         DS,DX 
03D8    8A 07                     MOV         AL,byte ptr [BX] 
03DA    34 80                     XOR         AL,0x80 
03DC    04 80                     ADD         AL,0x80 
03DE    98                        CBW         
03DF    50                        PUSH        AX 
03E0    FF 76 FA                  PUSH        word ptr -0x6[BP] 
03E3    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
03E6    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
03E9    40                        INC         AX 
03EA    40                        INC         AX 
03EB    50                        PUSH        AX 
03EC    8B 47 03                  MOV         AX,word ptr 0x3[BX] 
03EF    05 04 00                  ADD         AX,0x0004 
03F2    50                        PUSH        AX 
03F3    FF 77 16                  PUSH        word ptr 0x16[BX] 
03F6    FF 77 14                  PUSH        word ptr 0x14[BX] 
03F9    FF 76 F8                  PUSH        word ptr -0x8[BP] 
03FC    FF 76 F6                  PUSH        word ptr -0xa[BP] 
03FF    8C D1                     MOV         CX,SS 
0401    8D 5E DE                  LEA         BX,-0x22[BP] 
0404    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
0407    89 FA                     MOV         DX,DI 
0409    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
040C    FF 5C 14                  CALL        dword ptr 0x14[SI] 
040F                          L$8:
040F    89 EC                     MOV         SP,BP 
0411    5D                        POP         BP 
0412    5F                        POP         DI 
0413    5E                        POP         SI 
0414    CA 04 00                  RETF        0x0004 

Routine Size: 1047 bytes,    Routine Base: Field_TEXT + 0000

0417                          void far TextFieldNode::DrawHighlight( Node far *, char unsigned ):
0417    56                        PUSH        SI 
0418    57                        PUSH        DI 
0419    55                        PUSH        BP 
041A    89 E5                     MOV         BP,SP 
041C    83 EC 14                  SUB         SP,0x0014 
041F    89 DE                     MOV         SI,BX 
0421    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0424    51                        PUSH        CX 
0425    53                        PUSH        BX 
0426    36 8B 1E 00 00            MOV         BX,word ptr SS:App far * far App::app 
042B    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
0430    8D 87 E0 02               LEA         AX,0x2e0[BX] 
0434    8C D1                     MOV         CX,SS 
0436    8D 5E EC                  LEA         BX,-0x14[BP] 
0439    9A 00 00 00 00            CALL        void far PageRenderer::GenerateDrawContext( DrawContext far &, Node far * ) 
043E    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0443    C4 3F                     LES         DI,dword ptr [BX] 
0445    89 D8                     MOV         AX,BX 
0447    8C DA                     MOV         DX,DS 
0449    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
044D    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
0450    C4 7F 0A                  LES         DI,dword ptr 0xa[BX] 
0453    8A 56 0A                  MOV         DL,byte ptr 0xa[BP] 
0456    88 56 FC                  MOV         byte ptr -0x4[BP],DL 
0459    C6 46 FD 00               MOV         byte ptr -0x3[BP],0x00 
045D    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0460    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0463    8B 44 07                  MOV         AX,word ptr 0x7[SI] 
0466    48                        DEC         AX 
0467    48                        DEC         AX 
0468    50                        PUSH        AX 
0469    8B 44 05                  MOV         AX,word ptr 0x5[SI] 
046C    40                        INC         AX 
046D    50                        PUSH        AX 
046E    8B 44 03                  MOV         AX,word ptr 0x3[SI] 
0471    40                        INC         AX 
0472    50                        PUSH        AX 
0473    8C D1                     MOV         CX,SS 
0475    8D 5E EC                  LEA         BX,-0x14[BP] 
0478    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
047B    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
047E    26 FF 5D 04               CALL        dword ptr ES:0x4[DI] 
0482    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
0485    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
0488    FF 76 FC                  PUSH        word ptr -0x4[BP] 
048B    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
048E    26 8B 54 07               MOV         DX,word ptr ES:0x7[SI] 
0492    4A                        DEC         DX 
0493    4A                        DEC         DX 
0494    52                        PUSH        DX 
0495    26 8B 5C 05               MOV         BX,word ptr ES:0x5[SI] 
0499    26 03 5C 09               ADD         BX,word ptr ES:0x9[SI] 
049D    4B                        DEC         BX 
049E    4B                        DEC         BX 
049F    53                        PUSH        BX 
04A0    26 8B 54 03               MOV         DX,word ptr ES:0x3[SI] 
04A4    42                        INC         DX 
04A5    52                        PUSH        DX 
04A6    8C D1                     MOV         CX,SS 
04A8    8D 5E EC                  LEA         BX,-0x14[BP] 
04AB    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
04AE    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
04B1    FF 5D 04                  CALL        dword ptr 0x4[DI] 
04B4    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
04B7    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
04BA    FF 76 FC                  PUSH        word ptr -0x4[BP] 
04BD    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
04C0    26 8B 54 09               MOV         DX,word ptr ES:0x9[SI] 
04C4    4A                        DEC         DX 
04C5    4A                        DEC         DX 
04C6    52                        PUSH        DX 
04C7    26 8B 54 05               MOV         DX,word ptr ES:0x5[SI] 
04CB    42                        INC         DX 
04CC    52                        PUSH        DX 
04CD    26 8B 54 03               MOV         DX,word ptr ES:0x3[SI] 
04D1    42                        INC         DX 
04D2    52                        PUSH        DX 
04D3    8C D1                     MOV         CX,SS 
04D5    8D 5E EC                  LEA         BX,-0x14[BP] 
04D8    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
04DB    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
04DE    FF 5D 08                  CALL        dword ptr 0x8[DI] 
04E1    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
04E4    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
04E7    FF 76 FC                  PUSH        word ptr -0x4[BP] 
04EA    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
04ED    26 8B 54 09               MOV         DX,word ptr ES:0x9[SI] 
04F1    4A                        DEC         DX 
04F2    4A                        DEC         DX 
04F3    52                        PUSH        DX 
04F4    26 8B 54 05               MOV         DX,word ptr ES:0x5[SI] 
04F8    42                        INC         DX 
04F9    52                        PUSH        DX 
04FA    26 8B 5C 03               MOV         BX,word ptr ES:0x3[SI] 
04FE    26 03 5C 07               ADD         BX,word ptr ES:0x7[SI] 
0502    4B                        DEC         BX 
0503    4B                        DEC         BX 
0504    53                        PUSH        BX 
0505    8C D1                     MOV         CX,SS 
0507    8D 5E EC                  LEA         BX,-0x14[BP] 
050A    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
050D    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
0510    FF 5D 08                  CALL        dword ptr 0x8[DI] 
0513    E9 1C 08                  JMP         L$83 

Routine Size: 255 bytes,    Routine Base: Field_TEXT + 0417

0516                          void far TextFieldNode::DrawPasswordString( DrawContext far &, Font far *, char const far *, int, int, char unsigned ):
0516    56                        PUSH        SI 
0517    57                        PUSH        DI 
0518    55                        PUSH        BP 
0519    89 E5                     MOV         BP,SP 
051B    83 EC 08                  SUB         SP,0x0008 
051E    89 DE                     MOV         SI,BX 
0520    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0523    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
0526    8B 56 10                  MOV         DX,word ptr 0x10[BP] 
0529    9A 00 00 00 00            CALL        strlen_ 
052E    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0531    31 C9                     XOR         CX,CX 
0533    BB 95 00                  MOV         BX,0x0095 
0536    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0539    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
053C    9A 00 00 00 00            CALL        int far Font::GetGlyphWidth( char, FontStyle::Type ) 
0541    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0544                          L$9:
0544    FF 4E FA                  DEC         word ptr -0x6[BP] 
0547    83 7E FA FF               CMP         word ptr -0x6[BP],0xffff 
054B    74 41                     JE          L$10 
054D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0550    C5 3C                     LDS         DI,dword ptr [SI] 
0552    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
0555    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0558    8E 45 0C                  MOV         ES,word ptr 0xc[DI] 
055B    31 C0                     XOR         AX,AX 
055D    50                        PUSH        AX 
055E    8A 46 16                  MOV         AL,byte ptr 0x16[BP] 
0561    50                        PUSH        AX 
0562    FF 76 14                  PUSH        word ptr 0x14[BP] 
0565    FF 76 12                  PUSH        word ptr 0x12[BP] 
0568    B8 00 00                  MOV         AX,Field_DATA2 
056B    50                        PUSH        AX 
056C    B8 00 00                  MOV         AX,offset L$111 
056F    50                        PUSH        AX 
0570    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0573    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0576    89 F3                     MOV         BX,SI 
0578    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
057B    89 F8                     MOV         AX,DI 
057D    8C DA                     MOV         DX,DS 
057F    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
0582    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
0586    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0589    01 46 12                  ADD         word ptr 0x12[BP],AX 
058C    EB B6                     JMP         L$9 
058E                          L$10:
058E    89 EC                     MOV         SP,BP 
0590    5D                        POP         BP 
0591    5F                        POP         DI 
0592    5E                        POP         SI 
0593    CA 0E 00                  RETF        0x000e 

Routine Size: 128 bytes,    Routine Base: Field_TEXT + 0516

0596                          TextFieldNode::Data far * far TextFieldNode::Construct( Allocator far &, char const far *, void (far *)( )):
0596    56                        PUSH        SI 
0597    57                        PUSH        DI 
0598    55                        PUSH        BP 
0599    89 E5                     MOV         BP,SP 
059B    83 EC 0A                  SUB         SP,0x000a 
059E    89 C7                     MOV         DI,AX 
05A0    89 56 FC                  MOV         word ptr -0x4[BP],DX 
05A3    89 5E F8                  MOV         word ptr -0x8[BP],BX 
05A6    89 4E FA                  MOV         word ptr -0x6[BP],CX 
05A9    8E DA                     MOV         DS,DX 
05AB    C5 35                     LDS         SI,dword ptr [DI] 
05AD    BB 50 00                  MOV         BX,0x0050 
05B0    FF 1C                     CALL        dword ptr [SI] 
05B2    89 C6                     MOV         SI,AX 
05B4    89 56 FE                  MOV         word ptr -0x2[BP],DX 
05B7    85 D2                     TEST        DX,DX 
05B9    75 04                     JNE         L$11 
05BB    85 C0                     TEST        AX,AX 
05BD    74 5C                     JE          L$16 
05BF                          L$11:
05BF    FF 76 0C                  PUSH        word ptr 0xc[BP] 
05C2    FF 76 0A                  PUSH        word ptr 0xa[BP] 
05C5    B8 50 00                  MOV         AX,0x0050 
05C8    50                        PUSH        AX 
05C9    89 F3                     MOV         BX,SI 
05CB    89 D1                     MOV         CX,DX 
05CD    89 F8                     MOV         AX,DI 
05CF    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
05D2    9A 00 00 00 00            CALL        TextFieldNode::Data far * far Allocator::Alloc<TextFieldNode::Data far,char far * far,int far,void (far * far)( Node far * )>( char far *, int, void (far *)( )) 
05D7    89 46 F6                  MOV         word ptr -0xa[BP],AX 
05DA    89 D7                     MOV         DI,DX 
05DC    85 D2                     TEST        DX,DX 
05DE    75 04                     JNE         L$12 
05E0    85 C0                     TEST        AX,AX 
05E2    74 37                     JE          L$16 
05E4                          L$12:
05E4    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
05E8    75 06                     JNE         L$13 
05EA    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
05EE    74 1D                     JE          L$14 
05F0                          L$13:
05F0    B8 50 00                  MOV         AX,0x0050 
05F3    50                        PUSH        AX 
05F4    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
05F7    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
05FA    89 F0                     MOV         AX,SI 
05FC    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
05FF    9A 00 00 00 00            CALL        strncpy_ 
0604    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0607    C6 44 4F 00               MOV         byte ptr 0x4f[SI],0x00 
060B    EB 06                     JMP         L$15 
060D                          L$14:
060D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0610    C6 04 00                  MOV         byte ptr [SI],0x00 
0613                          L$15:
0613    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0616    89 FA                     MOV         DX,DI 
0618    E9 F4 FD                  JMP         L$8 
061B                          L$16:
061B    31 C0                     XOR         AX,AX 
061D    31 D2                     XOR         DX,DX 
061F    E9 ED FD                  JMP         L$8 

Routine Size: 140 bytes,    Routine Base: Field_TEXT + 0596

0622                          TextFieldNode::Data far * far TextFieldNode::Construct( Allocator far &, char far *, int, void (far *)( )):
0622    55                        PUSH        BP 
0623    89 E5                     MOV         BP,SP 
0625    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0628    FF 76 08                  PUSH        word ptr 0x8[BP] 
062B    FF 76 06                  PUSH        word ptr 0x6[BP] 
062E    9A 00 00 00 00            CALL        TextFieldNode::Data far * far Allocator::Alloc<TextFieldNode::Data far,char far * far,int far,void (far * far)( Node far * )>( char far *, int, void (far *)( )) 
0633    5D                        POP         BP 
0634    CA 06 00                  RETF        0x0006 

Routine Size: 21 bytes,    Routine Base: Field_TEXT + 0622

0637                          void far TextFieldNode::GenerateLayout( Layout far &, Node far * ):
0637    56                        PUSH        SI 
0638    57                        PUSH        DI 
0639    55                        PUSH        BP 
063A    89 E5                     MOV         BP,SP 
063C    83 EC 06                  SUB         SP,0x0006 
063F    89 DF                     MOV         DI,BX 
0641    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0644    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
0647    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
064A    89 46 FA                  MOV         word ptr -0x6[BP],AX 
064D    89 F0                     MOV         AX,SI 
064F    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0652    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
0657    89 C1                     MOV         CX,AX 
0659    89 56 FC                  MOV         word ptr -0x4[BP],DX 
065C    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
065F    8D 5C 24                  LEA         BX,0x24[SI] 
0662    83 3F 00                  CMP         word ptr [BX],0x0000 
0665    74 12                     JE          L$17 
0667    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
066A    8B 5C 24                  MOV         BX,word ptr 0x24[SI] 
066D    89 F8                     MOV         AX,DI 
066F    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0672    9A 00 00 00 00            CALL        int far Layout::CalculateWidth( ExplicitDimension ) 
0677    EB 0D                     JMP         L$18 
0679                          L$17:
0679    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
067E    8B 07                     MOV         AX,word ptr [BX] 
0680    99                        CWD         
0681    BB 03 00                  MOV         BX,0x0003 
0684    F7 FB                     IDIV        BX 
0686                          L$18:
0686    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0689    89 44 07                  MOV         word ptr 0x7[SI],AX 
068C    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
068F    89 CB                     MOV         BX,CX 
0691    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
0695    30 E4                     XOR         AH,AH 
0697    05 04 00                  ADD         AX,0x0004 
069A    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
069D    89 44 09                  MOV         word ptr 0x9[SI],AX 
06A0    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
06A3    8D 5D 2C                  LEA         BX,0x2c[DI] 
06A6    C5 17                     LDS         DX,dword ptr [BX] 
06A8    89 D3                     MOV         BX,DX 
06AA    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
06AD    2B 07                     SUB         AX,word ptr [BX] 
06AF    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
06B2    3B 44 07                  CMP         AX,word ptr 0x7[SI] 
06B5    7D 03                     JGE         L$19 
06B7    89 44 07                  MOV         word ptr 0x7[SI],AX 
06BA                          L$19:
06BA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
06BD    8D 5D 2C                  LEA         BX,0x2c[DI] 
06C0    C4 07                     LES         AX,dword ptr [BX] 
06C2    8D 5D 14                  LEA         BX,0x14[DI] 
06C5    C5 17                     LDS         DX,dword ptr [BX] 
06C7    89 C3                     MOV         BX,AX 
06C9    26 8B 47 02               MOV         AX,word ptr ES:0x2[BX] 
06CD    89 D3                     MOV         BX,DX 
06CF    2B 07                     SUB         AX,word ptr [BX] 
06D1    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
06D4    3B 44 07                  CMP         AX,word ptr 0x7[SI] 
06D7    7D 0A                     JGE         L$20 
06D9    89 F8                     MOV         AX,DI 
06DB    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
06DE    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
06E3                          L$20:
06E3    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
06E6    8B 54 09                  MOV         DX,word ptr 0x9[SI] 
06E9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
06EC    8D 5D 14                  LEA         BX,0x14[DI] 
06EF    C5 07                     LDS         AX,dword ptr [BX] 
06F1    89 C3                     MOV         BX,AX 
06F3    8B 0F                     MOV         CX,word ptr [BX] 
06F5    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
06F8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
06FB    8B 5D 28                  MOV         BX,word ptr 0x28[DI] 
06FE    29 D3                     SUB         BX,DX 
0700    01 D8                     ADD         AX,BX 
0702    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0705    89 4C 03                  MOV         word ptr 0x3[SI],CX 
0708    89 44 05                  MOV         word ptr 0x5[SI],AX 
070B    FF 74 09                  PUSH        word ptr 0x9[SI] 
070E    FF 74 07                  PUSH        word ptr 0x7[SI] 
0711    89 F3                     MOV         BX,SI 
0713    8C D9                     MOV         CX,DS 
0715    89 F8                     MOV         AX,DI 
0717    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
071A    9A 00 00 00 00            CALL        void far Layout::ProgressCursor( Node far *, int, int ) 
071F    E9 ED FC                  JMP         L$8 

Routine Size: 235 bytes,    Routine Base: Field_TEXT + 0637

0722                          bool far TextFieldNode::HandleEvent( Node far *, Event const far & ):
0722    56                        PUSH        SI 
0723    57                        PUSH        DI 
0724    55                        PUSH        BP 
0725    89 E5                     MOV         BP,SP 
0727    83 EC 1C                  SUB         SP,0x001c 
072A    89 C6                     MOV         SI,AX 
072C    89 56 FE                  MOV         word ptr -0x2[BP],DX 
072F    89 DF                     MOV         DI,BX 
0731    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0734    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0737    89 4E FA                  MOV         word ptr -0x6[BP],CX 
073A    51                        PUSH        CX 
073B    53                        PUSH        BX 
073C    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
0740    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
0745    05 E0 02                  ADD         AX,0x02e0 
0748    8C D1                     MOV         CX,SS 
074A    8D 5E E4                  LEA         BX,-0x1c[BP] 
074D    9A 00 00 00 00            CALL        void far PageRenderer::GenerateDrawContext( DrawContext far &, Node far * ) 
0752    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0755    8A 47 04                  MOV         AL,byte ptr 0x4[BX] 
0758    3C 03                     CMP         AL,0x03 
075A    73 03                     JAE         L$21 
075C    E9 56 04                  JMP         L$72 
075F                          L$21:
075F    77 03                     JA          L$22 
0761    E9 D9 01                  JMP         L$39 
0764                          L$22:
0764    3C 05                     CMP         AL,0x05 
0766    75 03                     JNE         L$23 
0768    E9 D1 00                  JMP         L$29 
076B                          L$23:
076B    3C 04                     CMP         AL,0x04 
076D    75 73                     JNE         L$24 
076F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0772    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
0777    89 FB                     MOV         BX,DI 
0779    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
077C    89 F0                     MOV         AX,SI 
077E    8C DA                     MOV         DX,DS 
0780    0E                        PUSH        CS 
0781    E8 00 00                  CALL        void far TextFieldNode::ShiftIntoView( Node far * ) 
0784    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
0788    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
078D    05 22 1D                  ADD         AX,0x1d22 
0790    89 FB                     MOV         BX,DI 
0792    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0795    9A 00 00 00 00            CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
079A    84 C0                     TEST        AL,AL 
079C    74 47                     JE          L$25 
079E    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
07A1    8B 45 14                  MOV         AX,word ptr 0x14[DI] 
07A4    8B 55 16                  MOV         DX,word ptr 0x16[DI] 
07A7    9A 00 00 00 00            CALL        strlen_ 
07AC    85 C0                     TEST        AX,AX 
07AE    76 35                     JBE         L$25 
07B0    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
07B3    8B 45 14                  MOV         AX,word ptr 0x14[DI] 
07B6    8B 55 16                  MOV         DX,word ptr 0x16[DI] 
07B9    9A 00 00 00 00            CALL        strlen_ 
07BE    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
07C1    89 44 06                  MOV         word ptr 0x6[SI],AX 
07C4    C7 44 08 00 00            MOV         word ptr 0x8[SI],0x0000 
07C9    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
07CC    89 44 0A                  MOV         word ptr 0xa[SI],AX 
07CF    FF 76 FC                  PUSH        word ptr -0x4[BP] 
07D2    57                        PUSH        DI 
07D3    8C D1                     MOV         CX,SS 
07D5    8D 5E E4                  LEA         BX,-0x1c[BP] 
07D8    89 F0                     MOV         AX,SI 
07DA    8C DA                     MOV         DX,DS 
07DC    0E                        PUSH        CS 
07DD    E8 00 00                  CALL        void far TextFieldNode::DrawSelection( DrawContext far &, Node far * ) 
07E0    EB 3E                     JMP         L$27 
07E2                          L$24:
07E2    E9 DE 03                  JMP         L$74 
07E5                          L$25:
07E5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
07E8    C7 44 0A 00 00            MOV         word ptr 0xa[SI],0x0000 
07ED    8B 44 0A                  MOV         AX,word ptr 0xa[SI] 
07F0    89 44 08                  MOV         word ptr 0x8[SI],AX 
07F3    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
07F6    3D FF FF                  CMP         AX,0xffff 
07F9    75 0E                     JNE         L$26 
07FB    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
07FE    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
0801    8B 57 16                  MOV         DX,word ptr 0x16[BX] 
0804    9A 00 00 00 00            CALL        strlen_ 
0809                          L$26:
0809    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
080C    89 44 06                  MOV         word ptr 0x6[SI],AX 
080F    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0812    57                        PUSH        DI 
0813    8C D1                     MOV         CX,SS 
0815    8D 5E E4                  LEA         BX,-0x1c[BP] 
0818    89 F0                     MOV         AX,SI 
081A    8C DA                     MOV         DX,DS 
081C    0E                        PUSH        CS 
081D    E8 00 00                  CALL        void far TextFieldNode::DrawCursor( DrawContext far &, Node far * ) 
0820                          L$27:
0820    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0825    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
0828                          L$28:
0828    30 E4                     XOR         AH,AH 
082A    50                        PUSH        AX 
082B    89 FB                     MOV         BX,DI 
082D    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0830    89 F0                     MOV         AX,SI 
0832    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0835    0E                        PUSH        CS 
0836    E8 00 00                  CALL        void far TextFieldNode::DrawHighlight( Node far *, char unsigned ) 
0839    E9 DF 02                  JMP         L$65 
083C                          L$29:
083C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
083F    C7 44 0C FF FF            MOV         word ptr 0xc[SI],0xffff 
0844    83 7C 04 00               CMP         word ptr 0x4[SI],0x0000 
0848    7F 0C                     JG          L$30 
084A    83 7C 0A 00               CMP         word ptr 0xa[SI],0x0000 
084E    7F 06                     JG          L$30 
0850    83 7C 06 00               CMP         word ptr 0x6[SI],0x0000 
0854    7C 1C                     JL          L$31 
0856                          L$30:
0856    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0859    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
085E    C7 44 0A 00 00            MOV         word ptr 0xa[SI],0x0000 
0863    C7 44 06 FF FF            MOV         word ptr 0x6[SI],0xffff 
0868    89 F8                     MOV         AX,DI 
086A    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
086D    9A 00 00 00 00            CALL        void far Node::Redraw() 
0872                          L$31:
0872    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0877    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
087A    EB AC                     JMP         L$28 
087C                          L$32:
087C    FF 77 0A                  PUSH        word ptr 0xa[BX] 
087F    FF 77 08                  PUSH        word ptr 0x8[BX] 
0882    89 FB                     MOV         BX,DI 
0884    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0887    89 F0                     MOV         AX,SI 
0889    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
088C    0E                        PUSH        CS 
088D    E8 00 00                  CALL        int far TextFieldNode::PickPosition( Node far *, int, int ) 
0890    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0893    89 44 0C                  MOV         word ptr 0xc[SI],AX 
0896    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
089A    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
089F    8E DA                     MOV         DS,DX 
08A1    05 22 1D                  ADD         AX,0x1d22 
08A4    89 46 F6                  MOV         word ptr -0xa[BP],AX 
08A7    89 C3                     MOV         BX,AX 
08A9    8B 8F 18 02               MOV         CX,word ptr 0x218[BX] 
08AD    8B 87 1A 02               MOV         AX,word ptr 0x21a[BX] 
08B1    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
08B4    75 04                     JNE         L$33 
08B6    39 F9                     CMP         CX,DI 
08B8    74 10                     JE          L$34 
08BA                          L$33:
08BA    89 FB                     MOV         BX,DI 
08BC    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
08BF    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
08C2    9A 00 00 00 00            CALL        bool far AppInterface::FocusNode( Node far * ) 
08C7    E9 F9 02                  JMP         L$74 
08CA                          L$34:
08CA    89 FB                     MOV         BX,DI 
08CC    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
08CF    89 F0                     MOV         AX,SI 
08D1    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
08D4    0E                        PUSH        CS 
08D5    E8 00 00                  CALL        void far TextFieldNode::ClearSelection( Node far * ) 
08D8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
08DB    FF 74 0C                  PUSH        word ptr 0xc[SI] 
08DE    89 FB                     MOV         BX,DI 
08E0    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
08E3    89 F0                     MOV         AX,SI 
08E5    8C DA                     MOV         DX,DS 
08E7    0E                        PUSH        CS 
08E8    E8 00 00                  CALL        void far TextFieldNode::MoveCursorPosition( Node far *, int ) 
08EB    E9 D5 02                  JMP         L$74 
08EE                          L$35:
08EE    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
08F1    83 7C 0C FF               CMP         word ptr 0xc[SI],0xffff 
08F5    74 43                     JE          L$38 
08F7    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
08FA    FF 77 0A                  PUSH        word ptr 0xa[BX] 
08FD    FF 77 08                  PUSH        word ptr 0x8[BX] 
0900    89 FB                     MOV         BX,DI 
0902    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0905    89 F0                     MOV         AX,SI 
0907    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
090A    0E                        PUSH        CS 
090B    E8 00 00                  CALL        int far TextFieldNode::PickPosition( Node far *, int, int ) 
090E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0911    3B 44 0C                  CMP         AX,word ptr 0xc[SI] 
0914    74 24                     JE          L$38 
0916    7D 0D                     JGE         L$36 
0918    89 44 08                  MOV         word ptr 0x8[SI],AX 
091B    8B 54 0C                  MOV         DX,word ptr 0xc[SI] 
091E    29 C2                     SUB         DX,AX 
0920    89 54 0A                  MOV         word ptr 0xa[SI],DX 
0923    EB 0B                     JMP         L$37 
0925                          L$36:
0925    8B 54 0C                  MOV         DX,word ptr 0xc[SI] 
0928    89 54 08                  MOV         word ptr 0x8[SI],DX 
092B    29 D0                     SUB         AX,DX 
092D    89 44 0A                  MOV         word ptr 0xa[SI],AX 
0930                          L$37:
0930    89 F8                     MOV         AX,DI 
0932    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0935    9A 00 00 00 00            CALL        void far Node::Redraw() 
093A                          L$38:
093A    E9 86 02                  JMP         L$74 
093D                          L$39:
093D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0940    C7 44 0C FF FF            MOV         word ptr 0xc[SI],0xffff 
0945    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0948    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
094B    3D 20 00                  CMP         AX,0x0020 
094E    72 3E                     JB          L$41 
0950    3D FF 00                  CMP         AX,0x00ff 
0953    77 39                     JA          L$41 
0955    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0958    83 7C 0A 00               CMP         word ptr 0xa[SI],0x0000 
095C    7E 0D                     JLE         L$40 
095E    89 FB                     MOV         BX,DI 
0960    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0963    89 F0                     MOV         AX,SI 
0965    8C DA                     MOV         DX,DS 
0967    0E                        PUSH        CS 
0968    E8 00 00                  CALL        void far TextFieldNode::DeleteSelectionContents( Node far * ) 
096B                          L$40:
096B    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
096E    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
0971    8B 57 16                  MOV         DX,word ptr 0x16[BX] 
0974    9A 00 00 00 00            CALL        strlen_ 
0979    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
097C    8B 57 18                  MOV         DX,word ptr 0x18[BX] 
097F    4A                        DEC         DX 
0980    39 D0                     CMP         AX,DX 
0982    7D 5E                     JGE         L$44 
0984    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0987    3B 44 06                  CMP         AX,word ptr 0x6[SI] 
098A    7C 56                     JL          L$44 
098C    EB 12                     JMP         L$43 
098E                          L$41:
098E    EB 55                     JMP         L$45 
0990                          L$42:
0990    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0993    C5 57 14                  LDS         DX,dword ptr 0x14[BX] 
0996    89 D3                     MOV         BX,DX 
0998    01 C3                     ADD         BX,AX 
099A    8A 17                     MOV         DL,byte ptr [BX] 
099C    88 57 01                  MOV         byte ptr 0x1[BX],DL 
099F    48                        DEC         AX 
09A0                          L$43:
09A0    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
09A3    3B 44 06                  CMP         AX,word ptr 0x6[SI] 
09A6    7D E8                     JGE         L$42 
09A8    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
09AB    C5 47 14                  LDS         AX,dword ptr 0x14[BX] 
09AE    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
09B1    26 8B 54 06               MOV         DX,word ptr ES:0x6[SI] 
09B5    01 C2                     ADD         DX,AX 
09B7    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
09BA    26 8A 47 06               MOV         AL,byte ptr ES:0x6[BX] 
09BE    89 D3                     MOV         BX,DX 
09C0    88 07                     MOV         byte ptr [BX],AL 
09C2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
09C5    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
09C8    40                        INC         AX 
09C9    50                        PUSH        AX 
09CA    89 FB                     MOV         BX,DI 
09CC    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
09CF    89 F0                     MOV         AX,SI 
09D1    8C DA                     MOV         DX,DS 
09D3    0E                        PUSH        CS 
09D4    E8 00 00                  CALL        void far TextFieldNode::MoveCursorPosition( Node far *, int ) 
09D7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
09DA    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
09DD    48                        DEC         AX 
09DE    50                        PUSH        AX 
09DF    E9 78 00                  JMP         L$51 
09E2                          L$44:
09E2    E9 28 01                  JMP         L$64 
09E5                          L$45:
09E5    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
09E8    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
09EB    3D 08 00                  CMP         AX,0x0008 
09EE    75 38                     JNE         L$47 
09F0    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
09F3    83 7C 0A 00               CMP         word ptr 0xa[SI],0x0000 
09F7    7E 0F                     JLE         L$46 
09F9    89 FB                     MOV         BX,DI 
09FB    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
09FE    89 F0                     MOV         AX,SI 
0A00    8C DA                     MOV         DX,DS 
0A02    0E                        PUSH        CS 
0A03    E8 00 00                  CALL        void far TextFieldNode::DeleteSelectionContents( Node far * ) 
0A06    EB DA                     JMP         L$44 
0A08                          L$46:
0A08    83 7C 06 00               CMP         word ptr 0x6[SI],0x0000 
0A0C    7E 59                     JLE         L$52 
0A0E    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0A11    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
0A14    8B 57 16                  MOV         DX,word ptr 0x16[BX] 
0A17    9A 00 00 00 00            CALL        strlen_ 
0A1C    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0A1F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0A22    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0A25    48                        DEC         AX 
0A26    EB 12                     JMP         L$49 
0A28                          L$47:
0A28    EB 40                     JMP         L$53 
0A2A                          L$48:
0A2A    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0A2D    C5 57 14                  LDS         DX,dword ptr 0x14[BX] 
0A30    89 D3                     MOV         BX,DX 
0A32    01 C3                     ADD         BX,AX 
0A34    8A 57 01                  MOV         DL,byte ptr 0x1[BX] 
0A37    88 17                     MOV         byte ptr [BX],DL 
0A39    40                        INC         AX 
0A3A                          L$49:
0A3A    3B 46 F4                  CMP         AX,word ptr -0xc[BP] 
0A3D    7C EB                     JL          L$48 
0A3F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0A42    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0A45    48                        DEC         AX 
0A46    50                        PUSH        AX 
0A47    89 FB                     MOV         BX,DI 
0A49    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0A4C    89 F0                     MOV         AX,SI 
0A4E    8C DA                     MOV         DX,DS 
0A50    0E                        PUSH        CS 
0A51    E8 00 00                  CALL        void far TextFieldNode::MoveCursorPosition( Node far *, int ) 
0A54                          L$50:
0A54    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0A57    FF 74 06                  PUSH        word ptr 0x6[SI] 
0A5A                          L$51:
0A5A    89 FB                     MOV         BX,DI 
0A5C    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0A5F    89 F0                     MOV         AX,SI 
0A61    8C DA                     MOV         DX,DS 
0A63    0E                        PUSH        CS 
0A64    E8 00 00                  CALL        void far TextFieldNode::RedrawModified( Node far *, int ) 
0A67                          L$52:
0A67    E9 A3 00                  JMP         L$64 
0A6A                          L$53:
0A6A    3D 00 53                  CMP         AX,0x5300 
0A6D    75 4B                     JNE         L$57 
0A6F    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0A72    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
0A75    8B 57 16                  MOV         DX,word ptr 0x16[BX] 
0A78    9A 00 00 00 00            CALL        strlen_ 
0A7D    89 C2                     MOV         DX,AX 
0A7F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0A82    83 7C 0A 00               CMP         word ptr 0xa[SI],0x0000 
0A86    7E 0F                     JLE         L$54 
0A88    89 FB                     MOV         BX,DI 
0A8A    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0A8D    89 F0                     MOV         AX,SI 
0A8F    8C DA                     MOV         DX,DS 
0A91    0E                        PUSH        CS 
0A92    E8 00 00                  CALL        void far TextFieldNode::DeleteSelectionContents( Node far * ) 
0A95    EB D0                     JMP         L$52 
0A97                          L$54:
0A97    3B 44 06                  CMP         AX,word ptr 0x6[SI] 
0A9A    7E 59                     JLE         L$60 
0A9C    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0A9F    EB 13                     JMP         L$56 
0AA1                          L$55:
0AA1    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0AA4    8B 4F 14                  MOV         CX,word ptr 0x14[BX] 
0AA7    8E 5F 16                  MOV         DS,word ptr 0x16[BX] 
0AAA    89 CB                     MOV         BX,CX 
0AAC    01 C3                     ADD         BX,AX 
0AAE    8A 4F 01                  MOV         CL,byte ptr 0x1[BX] 
0AB1    88 0F                     MOV         byte ptr [BX],CL 
0AB3    40                        INC         AX 
0AB4                          L$56:
0AB4    39 D0                     CMP         AX,DX 
0AB6    7C E9                     JL          L$55 
0AB8    EB 9A                     JMP         L$50 
0ABA                          L$57:
0ABA    3D 0D 00                  CMP         AX,0x000d 
0ABD    75 1B                     JNE         L$59 
0ABF    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0AC2    8B 57 20                  MOV         DX,word ptr 0x20[BX] 
0AC5    8B 47 22                  MOV         AX,word ptr 0x22[BX] 
0AC8    85 C0                     TEST        AX,AX 
0ACA    75 04                     JNE         L$58 
0ACC    85 D2                     TEST        DX,DX 
0ACE    74 4B                     JE          L$65 
0AD0                          L$58:
0AD0    89 F8                     MOV         AX,DI 
0AD2    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0AD5    FF 5F 20                  CALL        dword ptr 0x20[BX] 
0AD8    EB 41                     JMP         L$65 
0ADA                          L$59:
0ADA    3D 00 4B                  CMP         AX,0x4b00 
0ADD    75 41                     JNE         L$66 
0ADF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0AE2    83 7C 0A 00               CMP         word ptr 0xa[SI],0x0000 
0AE6    7E 0F                     JLE         L$61 
0AE8    89 FB                     MOV         BX,DI 
0AEA    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0AED    89 F0                     MOV         AX,SI 
0AEF    8C DA                     MOV         DX,DS 
0AF1    0E                        PUSH        CS 
0AF2    E8 00 00                  CALL        void far TextFieldNode::ClearSelection( Node far * ) 
0AF5                          L$60:
0AF5    EB 16                     JMP         L$64 
0AF7                          L$61:
0AF7    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0AFA    85 C0                     TEST        AX,AX 
0AFC    7E 0F                     JLE         L$64 
0AFE    48                        DEC         AX 
0AFF                          L$62:
0AFF    50                        PUSH        AX 
0B00    89 FB                     MOV         BX,DI 
0B02    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0B05    89 F0                     MOV         AX,SI 
0B07    8C DA                     MOV         DX,DS 
0B09                          L$63:
0B09    0E                        PUSH        CS 
0B0A    E8 00 00                  CALL        void far TextFieldNode::MoveCursorPosition( Node far *, int ) 
0B0D                          L$64:
0B0D    89 FB                     MOV         BX,DI 
0B0F    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0B12    89 F0                     MOV         AX,SI 
0B14    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0B17    0E                        PUSH        CS 
0B18    E8 00 00                  CALL        void far TextFieldNode::ShiftIntoView( Node far * ) 
0B1B                          L$65:
0B1B    B0 01                     MOV         AL,0x01 
0B1D    E9 EF F8                  JMP         L$8 
0B20                          L$66:
0B20    3D 00 4D                  CMP         AX,0x4d00 
0B23    75 34                     JNE         L$68 
0B25    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0B28    83 7C 0A 00               CMP         word ptr 0xa[SI],0x0000 
0B2C    7E 0F                     JLE         L$67 
0B2E    89 FB                     MOV         BX,DI 
0B30    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0B33    89 F0                     MOV         AX,SI 
0B35    8C DA                     MOV         DX,DS 
0B37    0E                        PUSH        CS 
0B38    E8 00 00                  CALL        void far TextFieldNode::ClearSelection( Node far * ) 
0B3B    EB D0                     JMP         L$64 
0B3D                          L$67:
0B3D    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0B40    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
0B43    8B 57 16                  MOV         DX,word ptr 0x16[BX] 
0B46    9A 00 00 00 00            CALL        strlen_ 
0B4B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0B4E    3B 44 06                  CMP         AX,word ptr 0x6[SI] 
0B51    76 BA                     JBE         L$64 
0B53    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0B56    40                        INC         AX 
0B57    EB A6                     JMP         L$62 
0B59                          L$68:
0B59    3D 00 4F                  CMP         AX,0x4f00 
0B5C    75 34                     JNE         L$70 
0B5E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0B61    83 7C 0A 00               CMP         word ptr 0xa[SI],0x0000 
0B65    7E 0F                     JLE         L$69 
0B67    89 FB                     MOV         BX,DI 
0B69    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0B6C    89 F0                     MOV         AX,SI 
0B6E    8C DA                     MOV         DX,DS 
0B70    0E                        PUSH        CS 
0B71    E8 00 00                  CALL        void far TextFieldNode::ClearSelection( Node far * ) 
0B74    EB 97                     JMP         L$64 
0B76                          L$69:
0B76    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0B79    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
0B7C    8B 57 16                  MOV         DX,word ptr 0x16[BX] 
0B7F    9A 00 00 00 00            CALL        strlen_ 
0B84    50                        PUSH        AX 
0B85    89 FB                     MOV         BX,DI 
0B87    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0B8A    89 F0                     MOV         AX,SI 
0B8C    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0B8F    E9 77 FF                  JMP         L$63 
0B92                          L$70:
0B92    3D 00 47                  CMP         AX,0x4700 
0B95    75 2C                     JNE         L$74 
0B97    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0B9A    83 7C 0A 00               CMP         word ptr 0xa[SI],0x0000 
0B9E    7E 10                     JLE         L$71 
0BA0    89 FB                     MOV         BX,DI 
0BA2    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0BA5    89 F0                     MOV         AX,SI 
0BA7    8C DA                     MOV         DX,DS 
0BA9    0E                        PUSH        CS 
0BAA    E8 00 00                  CALL        void far TextFieldNode::ClearSelection( Node far * ) 
0BAD    E9 5D FF                  JMP         L$64 
0BB0                          L$71:
0BB0    30 E4                     XOR         AH,AH 
0BB2    E9 4A FF                  JMP         L$62 
0BB5                          L$72:
0BB5    3C 02                     CMP         AL,0x02 
0BB7    75 03                     JNE         L$73 
0BB9    E9 32 FD                  JMP         L$35 
0BBC                          L$73:
0BBC    84 C0                     TEST        AL,AL 
0BBE    75 03                     JNE         L$74 
0BC0    E9 B9 FC                  JMP         L$32 
0BC3                          L$74:
0BC3    30 C0                     XOR         AL,AL 
0BC5    E9 47 F8                  JMP         L$8 

Routine Size: 1190 bytes,    Routine Base: Field_TEXT + 0722

0BC8                          int far TextFieldNode::GetBufferPixelWidth( Node far *, int, int ):
0BC8    56                        PUSH        SI 
0BC9    57                        PUSH        DI 
0BCA    55                        PUSH        BP 
0BCB    89 E5                     MOV         BP,SP 
0BCD    83 EC 08                  SUB         SP,0x0008 
0BD0    89 CA                     MOV         DX,CX 
0BD2    89 DE                     MOV         SI,BX 
0BD4    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0BD7    89 D8                     MOV         AX,BX 
0BD9    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
0BDE    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0BE1    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0BE4    31 FF                     XOR         DI,DI 
0BE6    89 7E FE                  MOV         word ptr -0x2[BP],DI 
0BE9    EB 03                     JMP         L$76 
0BEB                          L$75:
0BEB    FF 46 FE                  INC         word ptr -0x2[BP] 
0BEE                          L$76:
0BEE    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0BF1    3B 46 0C                  CMP         AX,word ptr 0xc[BP] 
0BF4    7D 38                     JGE         L$79 
0BF6    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0BF9    C5 5C 14                  LDS         BX,dword ptr 0x14[SI] 
0BFC    01 C3                     ADD         BX,AX 
0BFE    80 3F 00                  CMP         byte ptr [BX],0x00 
0C01    74 2B                     JE          L$79 
0C03    3B 46 0A                  CMP         AX,word ptr 0xa[BP] 
0C06    7C E3                     JL          L$75 
0C08    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
0C0B    26 80 7C 1E 00            CMP         byte ptr ES:0x1e[SI],0x00 
0C10    74 14                     JE          L$78 
0C12    31 C9                     XOR         CX,CX 
0C14    BB 95 00                  MOV         BX,0x0095 
0C17                          L$77:
0C17    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0C1A    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0C1D    9A 00 00 00 00            CALL        int far Font::GetGlyphWidth( char, FontStyle::Type ) 
0C22    01 C7                     ADD         DI,AX 
0C24    EB C5                     JMP         L$75 
0C26                          L$78:
0C26    8A 1F                     MOV         BL,byte ptr [BX] 
0C28    30 FF                     XOR         BH,BH 
0C2A    31 C9                     XOR         CX,CX 
0C2C    EB E9                     JMP         L$77 
0C2E                          L$79:
0C2E    89 F8                     MOV         AX,DI 
0C30    E9 DC F7                  JMP         L$8 

Routine Size: 107 bytes,    Routine Base: Field_TEXT + 0BC8

0C33                          void far TextFieldNode::DrawCursor( DrawContext far &, Node far * ):
0C33    56                        PUSH        SI 
0C34    57                        PUSH        DI 
0C35    55                        PUSH        BP 
0C36    89 E5                     MOV         BP,SP 
0C38    83 EC 0A                  SUB         SP,0x000a 
0C3B    89 C6                     MOV         SI,AX 
0C3D    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0C40    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0C43    89 4E FA                  MOV         word ptr -0x6[BP],CX 
0C46    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0C49    8E DA                     MOV         DS,DX 
0C4B    83 7C 06 00               CMP         word ptr 0x6[SI],0x0000 
0C4F    7D 03                     JGE         L$81 
0C51                          L$80:
0C51    E9 BB F7                  JMP         L$8 
0C54                          L$81:
0C54    89 F8                     MOV         AX,DI 
0C56    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0C59    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
0C5E    89 C3                     MOV         BX,AX 
0C60    8E DA                     MOV         DS,DX 
0C62    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
0C65    26 8B 45 03               MOV         AX,word ptr ES:0x3[DI] 
0C69    05 04 00                  ADD         AX,0x0004 
0C6C    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0C6F    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
0C73    88 46 F6                  MOV         byte ptr -0xa[BP],AL 
0C76    C6 46 F7 00               MOV         byte ptr -0x9[BP],0x00 
0C7A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C7D    FF 74 06                  PUSH        word ptr 0x6[SI] 
0C80    FF 74 04                  PUSH        word ptr 0x4[SI] 
0C83    89 FB                     MOV         BX,DI 
0C85    8C C1                     MOV         CX,ES 
0C87    89 F0                     MOV         AX,SI 
0C89    8C DA                     MOV         DX,DS 
0C8B    0E                        PUSH        CS 
0C8C    E8 00 00                  CALL        int far TextFieldNode::GetBufferPixelWidth( Node far *, int, int ) 
0C8F    01 46 FC                  ADD         word ptr -0x4[BP],AX 
0C92    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0C95    8B 5D 03                  MOV         BX,word ptr 0x3[DI] 
0C98    03 5D 07                  ADD         BX,word ptr 0x7[DI] 
0C9B    4B                        DEC         BX 
0C9C    3B 5E FC                  CMP         BX,word ptr -0x4[BP] 
0C9F    7E B0                     JLE         L$80 
0CA1    8B 45 05                  MOV         AX,word ptr 0x5[DI] 
0CA4    40                        INC         AX 
0CA5    40                        INC         AX 
0CA6    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0CA9    C5 37                     LDS         SI,dword ptr [BX] 
0CAB    C4 7C 0A                  LES         DI,dword ptr 0xa[SI] 
0CAE    FF 76 F6                  PUSH        word ptr -0xa[BP] 
0CB1    BB 01 00                  MOV         BX,0x0001 
0CB4    53                        PUSH        BX 
0CB5    50                        PUSH        AX 
0CB6    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0CB9    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0CBC    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
0CBF    89 F0                     MOV         AX,SI 
0CC1    8C DA                     MOV         DX,DS 
0CC3    26 FF 5D 10               CALL        dword ptr ES:0x10[DI] 
0CC7    EB 88                     JMP         L$80 

Routine Size: 150 bytes,    Routine Base: Field_TEXT + 0C33

0CC9                          void far TextFieldNode::MoveCursorPosition( Node far *, int ):
0CC9    56                        PUSH        SI 
0CCA    57                        PUSH        DI 
0CCB    55                        PUSH        BP 
0CCC    89 E5                     MOV         BP,SP 
0CCE    83 EC 14                  SUB         SP,0x0014 
0CD1    89 C6                     MOV         SI,AX 
0CD3    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0CD6    89 5E FE                  MOV         word ptr -0x2[BP],BX 
0CD9    89 CF                     MOV         DI,CX 
0CDB    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0CE0    C4 0F                     LES         CX,dword ptr [BX] 
0CE2    89 D8                     MOV         AX,BX 
0CE4    8C DA                     MOV         DX,DS 
0CE6    89 CB                     MOV         BX,CX 
0CE8    26 FF 5F 0C               CALL        dword ptr ES:0xc[BX] 
0CEC    57                        PUSH        DI 
0CED    FF 76 FE                  PUSH        word ptr -0x2[BP] 
0CF0    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
0CF4    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
0CF9    05 E0 02                  ADD         AX,0x02e0 
0CFC    8C D1                     MOV         CX,SS 
0CFE    8D 5E EC                  LEA         BX,-0x14[BP] 
0D01    9A 00 00 00 00            CALL        void far PageRenderer::GenerateDrawContext( DrawContext far &, Node far * ) 
0D06    57                        PUSH        DI 
0D07    FF 76 FE                  PUSH        word ptr -0x2[BP] 
0D0A    8C D1                     MOV         CX,SS 
0D0C    8D 5E EC                  LEA         BX,-0x14[BP] 
0D0F    89 F0                     MOV         AX,SI 
0D11    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0D14    0E                        PUSH        CS 
0D15    E8 00 00                  CALL        void far TextFieldNode::DrawCursor( DrawContext far &, Node far * ) 
0D18    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0D1B    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0D1E    89 44 06                  MOV         word ptr 0x6[SI],AX 
0D21    57                        PUSH        DI 
0D22    FF 76 FE                  PUSH        word ptr -0x2[BP] 
0D25    8C D1                     MOV         CX,SS 
0D27    8D 5E EC                  LEA         BX,-0x14[BP] 
0D2A    89 F0                     MOV         AX,SI 
0D2C    8C DA                     MOV         DX,DS 
0D2E                          L$82:
0D2E    0E                        PUSH        CS 
0D2F    E8 00 00                  CALL        void far TextFieldNode::DrawCursor( DrawContext far &, Node far * ) 
0D32                          L$83:
0D32    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0D37    C4 37                     LES         SI,dword ptr [BX] 
0D39    89 D8                     MOV         AX,BX 
0D3B    8C DA                     MOV         DX,DS 
0D3D    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
0D41                          L$84:
0D41    89 EC                     MOV         SP,BP 
0D43    5D                        POP         BP 
0D44    5F                        POP         DI 
0D45    5E                        POP         SI 
0D46    CA 02 00                  RETF        0x0002 

Routine Size: 128 bytes,    Routine Base: Field_TEXT + 0CC9

0D49                          void far TextFieldNode::DrawSelection( DrawContext far &, Node far * ):
0D49    56                        PUSH        SI 
0D4A    57                        PUSH        DI 
0D4B    55                        PUSH        BP 
0D4C    89 E5                     MOV         BP,SP 
0D4E    83 EC 30                  SUB         SP,0x0030 
0D51    50                        PUSH        AX 
0D52    52                        PUSH        DX 
0D53    89 DE                     MOV         SI,BX 
0D55    89 4E EA                  MOV         word ptr -0x16[BP],CX 
0D58    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0D5B    89 5E F4                  MOV         word ptr -0xc[BP],BX 
0D5E    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0D61    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0D64    89 D8                     MOV         AX,BX 
0D66    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0D69    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
0D6E    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0D71    89 56 F2                  MOV         word ptr -0xe[BP],DX 
0D74    8E 5E CC                  MOV         DS,word ptr -0x34[BP] 
0D77    8B 5E CE                  MOV         BX,word ptr -0x32[BP] 
0D7A    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
0D7D    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0D80    03 47 0A                  ADD         AX,word ptr 0xa[BX] 
0D83    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0D86    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0D89    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
0D8C    8B 57 16                  MOV         DX,word ptr 0x16[BX] 
0D8F    9A 00 00 00 00            CALL        strlen_ 
0D94    89 C2                     MOV         DX,AX 
0D96    8E 5E CC                  MOV         DS,word ptr -0x34[BP] 
0D99    8B 5E CE                  MOV         BX,word ptr -0x32[BP] 
0D9C    83 7F 0A 00               CMP         word ptr 0xa[BX],0x0000 
0DA0    7F 03                     JG          L$86 
0DA2                          L$85:
0DA2    E9 6A F6                  JMP         L$8 
0DA5                          L$86:
0DA5    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0DA8    8B 7E CE                  MOV         DI,word ptr -0x32[BP] 
0DAB    3B 5D 04                  CMP         BX,word ptr 0x4[DI] 
0DAE    7E F2                     JLE         L$85 
0DB0    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
0DB3    7E ED                     JLE         L$85 
0DB5    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0DB8    89 FB                     MOV         BX,DI 
0DBA    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
0DBD    7D 06                     JGE         L$87 
0DBF    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0DC2    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0DC5                          L$87:
0DC5    3B 56 F8                  CMP         DX,word ptr -0x8[BP] 
0DC8    7D 03                     JGE         L$88 
0DCA    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0DCD                          L$88:
0DCD    FF 76 FA                  PUSH        word ptr -0x6[BP] 
0DD0    8E 5E CC                  MOV         DS,word ptr -0x34[BP] 
0DD3    8B 5E CE                  MOV         BX,word ptr -0x32[BP] 
0DD6    FF 77 04                  PUSH        word ptr 0x4[BX] 
0DD9    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0DDC    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
0DDF    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
0DE2    8C DA                     MOV         DX,DS 
0DE4    0E                        PUSH        CS 
0DE5    E8 00 00                  CALL        int far TextFieldNode::GetBufferPixelWidth( Node far *, int, int ) 
0DE8    89 C7                     MOV         DI,AX 
0DEA    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
0DED    FF 76 F8                  PUSH        word ptr -0x8[BP] 
0DF0    8E 5E CC                  MOV         DS,word ptr -0x34[BP] 
0DF3    8B 5E CE                  MOV         BX,word ptr -0x32[BP] 
0DF6    FF 77 04                  PUSH        word ptr 0x4[BX] 
0DF9    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0DFC    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
0DFF    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
0E02    8C DA                     MOV         DX,DS 
0E04    0E                        PUSH        CS 
0E05    E8 00 00                  CALL        int far TextFieldNode::GetBufferPixelWidth( Node far *, int, int ) 
0E08    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0E0B    39 F8                     CMP         AX,DI 
0E0D    7E 93                     JLE         L$85 
0E0F    B9 08 00                  MOV         CX,0x0008 
0E12    16                        PUSH        SS 
0E13    07                        POP         ES 
0E14    8D 7E D0                  LEA         DI,-0x30[BP] 
0E17    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
0E1A    F3 A5                     REP MOVSW   
0E1C    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0E1F    8B 47 03                  MOV         AX,word ptr 0x3[BX] 
0E22    40                        INC         AX 
0E23    8B 5F 03                  MOV         BX,word ptr 0x3[BX] 
0E26    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
0E29    03 5C 07                  ADD         BX,word ptr 0x7[SI] 
0E2C    4B                        DEC         BX 
0E2D    4B                        DEC         BX 
0E2E    3B 46 D4                  CMP         AX,word ptr -0x2c[BP] 
0E31    7E 03                     JLE         L$89 
0E33    89 46 D4                  MOV         word ptr -0x2c[BP],AX 
0E36                          L$89:
0E36    3B 5E D8                  CMP         BX,word ptr -0x28[BP] 
0E39    7D 03                     JGE         L$90 
0E3B    89 5E D8                  MOV         word ptr -0x28[BP],BX 
0E3E                          L$90:
0E3E    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0E43    C4 37                     LES         SI,dword ptr [BX] 
0E45    89 D8                     MOV         AX,BX 
0E47    8C DA                     MOV         DX,DS 
0E49    26 FF 5C 0C               CALL        dword ptr ES:0xc[SI] 
0E4D    8B 7E E6                  MOV         DI,word ptr -0x1a[BP] 
0E50    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0E53    03 7F 03                  ADD         DI,word ptr 0x3[BX] 
0E56    83 C7 04                  ADD         DI,0x0004 
0E59    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
0E5C    40                        INC         AX 
0E5D    40                        INC         AX 
0E5E    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0E61    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0E66    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
0E69    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0E6C    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
0E6F    C5 5E D0                  LDS         BX,dword ptr -0x30[BP] 
0E72    C5 77 0A                  LDS         SI,dword ptr 0xa[BX] 
0E75    30 E4                     XOR         AH,AH 
0E77    50                        PUSH        AX 
0E78    C4 5E F0                  LES         BX,dword ptr -0x10[BP] 
0E7B    26 8A 87 60 04            MOV         AL,byte ptr ES:0x460[BX] 
0E80    50                        PUSH        AX 
0E81    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
0E84    2B 46 E6                  SUB         AX,word ptr -0x1a[BP] 
0E87    50                        PUSH        AX 
0E88    FF 76 EE                  PUSH        word ptr -0x12[BP] 
0E8B    57                        PUSH        DI 
0E8C    8C D1                     MOV         CX,SS 
0E8E    8D 5E D0                  LEA         BX,-0x30[BP] 
0E91    8B 46 D0                  MOV         AX,word ptr -0x30[BP] 
0E94    8B 56 D2                  MOV         DX,word ptr -0x2e[BP] 
0E97    FF 5C 0C                  CALL        dword ptr 0xc[SI] 
0E9A    C5 5E F4                  LDS         BX,dword ptr -0xc[BP] 
0E9D    8B 5F 14                  MOV         BX,word ptr 0x14[BX] 
0EA0    8B 76 F4                  MOV         SI,word ptr -0xc[BP] 
0EA3    8B 4C 16                  MOV         CX,word ptr 0x16[SI] 
0EA6    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0EA9    01 D8                     ADD         AX,BX 
0EAB    89 46 EC                  MOV         word ptr -0x14[BP],AX 
0EAE    8E D9                     MOV         DS,CX 
0EB0    03 5E F8                  ADD         BX,word ptr -0x8[BP] 
0EB3    8A 07                     MOV         AL,byte ptr [BX] 
0EB5    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
0EB8    C6 07 00                  MOV         byte ptr [BX],0x00 
0EBB    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0EBE    89 F3                     MOV         BX,SI 
0EC0    80 7F 1E 00               CMP         byte ptr 0x1e[BX],0x00 
0EC4    74 25                     JE          L$91 
0EC6    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0EC9    30 E4                     XOR         AH,AH 
0ECB    50                        PUSH        AX 
0ECC    FF 76 EE                  PUSH        word ptr -0x12[BP] 
0ECF    57                        PUSH        DI 
0ED0    51                        PUSH        CX 
0ED1    FF 76 EC                  PUSH        word ptr -0x14[BP] 
0ED4    FF 76 F2                  PUSH        word ptr -0xe[BP] 
0ED7    FF 76 F0                  PUSH        word ptr -0x10[BP] 
0EDA    8C D1                     MOV         CX,SS 
0EDC    8D 5E D0                  LEA         BX,-0x30[BP] 
0EDF    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
0EE2    8B 56 CC                  MOV         DX,word ptr -0x34[BP] 
0EE5    0E                        PUSH        CS 
0EE6    E8 00 00                  CALL        void far TextFieldNode::DrawPasswordString( DrawContext far &, Font far *, char const far *, int, int, char unsigned ) 
0EE9    EB 50                     JMP         L$92 
0EEB                          L$91:
0EEB    8B 5E D0                  MOV         BX,word ptr -0x30[BP] 
0EEE    89 5E E0                  MOV         word ptr -0x20[BP],BX 
0EF1    8B 46 D2                  MOV         AX,word ptr -0x2e[BP] 
0EF4    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
0EF7    8E D8                     MOV         DS,AX 
0EF9    8B 77 0A                  MOV         SI,word ptr 0xa[BX] 
0EFC    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
0EFF    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
0F02    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0F05    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0F08    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
0F0D    89 C3                     MOV         BX,AX 
0F0F    8E DA                     MOV         DS,DX 
0F11    8A 07                     MOV         AL,byte ptr [BX] 
0F13    34 80                     XOR         AL,0x80 
0F15    04 80                     ADD         AL,0x80 
0F17    98                        CBW         
0F18    50                        PUSH        AX 
0F19    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0F1C    30 E4                     XOR         AH,AH 
0F1E    50                        PUSH        AX 
0F1F    FF 76 EE                  PUSH        word ptr -0x12[BP] 
0F22    57                        PUSH        DI 
0F23    51                        PUSH        CX 
0F24    FF 76 EC                  PUSH        word ptr -0x14[BP] 
0F27    FF 76 F2                  PUSH        word ptr -0xe[BP] 
0F2A    FF 76 F0                  PUSH        word ptr -0x10[BP] 
0F2D    8C D1                     MOV         CX,SS 
0F2F    8D 5E D0                  LEA         BX,-0x30[BP] 
0F32    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
0F35    C5 56 E2                  LDS         DX,dword ptr -0x1e[BP] 
0F38    FF 5C 14                  CALL        dword ptr 0x14[SI] 
0F3B                          L$92:
0F3B    C5 5E F4                  LDS         BX,dword ptr -0xc[BP] 
0F3E    8B 5F 14                  MOV         BX,word ptr 0x14[BX] 
0F41    8B 76 F4                  MOV         SI,word ptr -0xc[BP] 
0F44    8E 5C 16                  MOV         DS,word ptr 0x16[SI] 
0F47    03 5E F8                  ADD         BX,word ptr -0x8[BP] 
0F4A    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
0F4D    88 07                     MOV         byte ptr [BX],AL 
0F4F    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0F54    C4 37                     LES         SI,dword ptr [BX] 
0F56    89 D8                     MOV         AX,BX 
0F58    8C DA                     MOV         DX,DS 
0F5A    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
0F5E    E9 AE F4                  JMP         L$8 

Routine Size: 536 bytes,    Routine Base: Field_TEXT + 0D49

0F61                          void far TextFieldNode::RedrawModified( Node far *, int ):
0F61    56                        PUSH        SI 
0F62    57                        PUSH        DI 
0F63    55                        PUSH        BP 
0F64    89 E5                     MOV         BP,SP 
0F66    83 EC 26                  SUB         SP,0x0026 
0F69    50                        PUSH        AX 
0F6A    52                        PUSH        DX 
0F6B    89 DE                     MOV         SI,BX 
0F6D    89 4E FA                  MOV         word ptr -0x6[BP],CX 
0F70    89 5E F4                  MOV         word ptr -0xc[BP],BX 
0F73    89 4E F6                  MOV         word ptr -0xa[BP],CX 
0F76    89 D8                     MOV         AX,BX 
0F78    89 CA                     MOV         DX,CX 
0F7A    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
0F7F    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0F82    89 56 F0                  MOV         word ptr -0x10[BP],DX 
0F85    51                        PUSH        CX 
0F86    53                        PUSH        BX 
0F87    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
0F8B    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
0F90    05 E0 02                  ADD         AX,0x02e0 
0F93    8C D1                     MOV         CX,SS 
0F95    8D 5E DA                  LEA         BX,-0x26[BP] 
0F98    9A 00 00 00 00            CALL        void far PageRenderer::GenerateDrawContext( DrawContext far &, Node far * ) 
0F9D    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0FA2    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
0FA5    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
0FA8    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
0FAB    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0FAE    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0FB1    8B 44 03                  MOV         AX,word ptr 0x3[SI] 
0FB4    40                        INC         AX 
0FB5    8B 5C 03                  MOV         BX,word ptr 0x3[SI] 
0FB8    03 5C 07                  ADD         BX,word ptr 0x7[SI] 
0FBB    4B                        DEC         BX 
0FBC    4B                        DEC         BX 
0FBD    3B 46 DE                  CMP         AX,word ptr -0x22[BP] 
0FC0    7E 03                     JLE         L$93 
0FC2    89 46 DE                  MOV         word ptr -0x22[BP],AX 
0FC5                          L$93:
0FC5    3B 5E E2                  CMP         BX,word ptr -0x1e[BP] 
0FC8    7D 03                     JGE         L$94 
0FCA    89 5E E2                  MOV         word ptr -0x1e[BP],BX 
0FCD                          L$94:
0FCD    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0FD0    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
0FD3    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
0FD6    FF 77 04                  PUSH        word ptr 0x4[BX] 
0FD9    89 F3                     MOV         BX,SI 
0FDB    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
0FDE    8B 46 D8                  MOV         AX,word ptr -0x28[BP] 
0FE1    8C DA                     MOV         DX,DS 
0FE3    0E                        PUSH        CS 
0FE4    E8 00 00                  CALL        int far TextFieldNode::GetBufferPixelWidth( Node far *, int, int ) 
0FE7    05 04 00                  ADD         AX,0x0004 
0FEA    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0FED    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0FF0    8B 4C 07                  MOV         CX,word ptr 0x7[SI] 
0FF3    49                        DEC         CX 
0FF4    49                        DEC         CX 
0FF5    29 C1                     SUB         CX,AX 
0FF7    85 C9                     TEST        CX,CX 
0FF9    7F 03                     JG          L$95 
0FFB    E9 43 FD                  JMP         L$84 
0FFE                          L$95:
0FFE    8B 44 03                  MOV         AX,word ptr 0x3[SI] 
1001    01 46 F8                  ADD         word ptr -0x8[BP],AX 
1004    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1009    C4 3F                     LES         DI,dword ptr [BX] 
100B    89 D8                     MOV         AX,BX 
100D    8C DA                     MOV         DX,DS 
100F    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
1013    C5 5E DA                  LDS         BX,dword ptr -0x26[BP] 
1016    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1019    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
101C    30 E4                     XOR         AH,AH 
101E    50                        PUSH        AX 
101F    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1022    26 8B 44 09               MOV         AX,word ptr ES:0x9[SI] 
1026    2D 04 00                  SUB         AX,0x0004 
1029    50                        PUSH        AX 
102A    51                        PUSH        CX 
102B    26 8B 44 05               MOV         AX,word ptr ES:0x5[SI] 
102F    40                        INC         AX 
1030    40                        INC         AX 
1031    50                        PUSH        AX 
1032    FF 76 F8                  PUSH        word ptr -0x8[BP] 
1035    8C D1                     MOV         CX,SS 
1037    8D 5E DA                  LEA         BX,-0x26[BP] 
103A    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
103D    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
1040    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
1043    C5 5E F4                  LDS         BX,dword ptr -0xc[BP] 
1046    80 7F 1E 00               CMP         byte ptr 0x1e[BX],0x00 
104A    74 37                     JE          L$96 
104C    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
104F    30 E4                     XOR         AH,AH 
1051    50                        PUSH        AX 
1052    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1055    8B 44 05                  MOV         AX,word ptr 0x5[SI] 
1058    40                        INC         AX 
1059    40                        INC         AX 
105A    50                        PUSH        AX 
105B    FF 76 F8                  PUSH        word ptr -0x8[BP] 
105E    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
1061    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
1064    8B 57 16                  MOV         DX,word ptr 0x16[BX] 
1067    03 46 0A                  ADD         AX,word ptr 0xa[BP] 
106A    52                        PUSH        DX 
106B    50                        PUSH        AX 
106C    FF 76 F0                  PUSH        word ptr -0x10[BP] 
106F    FF 76 F2                  PUSH        word ptr -0xe[BP] 
1072    8C D1                     MOV         CX,SS 
1074    8D 5E DA                  LEA         BX,-0x26[BP] 
1077    8B 46 D8                  MOV         AX,word ptr -0x28[BP] 
107A    8B 56 D6                  MOV         DX,word ptr -0x2a[BP] 
107D    0E                        PUSH        CS 
107E    E8 00 00                  CALL        void far TextFieldNode::DrawPasswordString( DrawContext far &, Font far *, char const far *, int, int, char unsigned ) 
1081    EB 61                     JMP         L$97 
1083                          L$96:
1083    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
1086    89 5E EA                  MOV         word ptr -0x16[BP],BX 
1089    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
108C    89 46 EC                  MOV         word ptr -0x14[BP],AX 
108F    8E D8                     MOV         DS,AX 
1091    8B 7F 0A                  MOV         DI,word ptr 0xa[BX] 
1094    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
1097    89 46 EE                  MOV         word ptr -0x12[BP],AX 
109A    89 F0                     MOV         AX,SI 
109C    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
109F    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
10A4    89 C3                     MOV         BX,AX 
10A6    8E DA                     MOV         DS,DX 
10A8    8A 07                     MOV         AL,byte ptr [BX] 
10AA    34 80                     XOR         AL,0x80 
10AC    04 80                     ADD         AL,0x80 
10AE    98                        CBW         
10AF    50                        PUSH        AX 
10B0    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
10B3    30 E4                     XOR         AH,AH 
10B5    50                        PUSH        AX 
10B6    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
10B9    8B 44 05                  MOV         AX,word ptr 0x5[SI] 
10BC    40                        INC         AX 
10BD    40                        INC         AX 
10BE    50                        PUSH        AX 
10BF    FF 76 F8                  PUSH        word ptr -0x8[BP] 
10C2    C5 5E F4                  LDS         BX,dword ptr -0xc[BP] 
10C5    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
10C8    8B 57 16                  MOV         DX,word ptr 0x16[BX] 
10CB    03 46 0A                  ADD         AX,word ptr 0xa[BP] 
10CE    52                        PUSH        DX 
10CF    50                        PUSH        AX 
10D0    FF 76 F0                  PUSH        word ptr -0x10[BP] 
10D3    FF 76 F2                  PUSH        word ptr -0xe[BP] 
10D6    8C D1                     MOV         CX,SS 
10D8    8D 5E DA                  LEA         BX,-0x26[BP] 
10DB    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
10DE    C5 56 EC                  LDS         DX,dword ptr -0x14[BP] 
10E1    FF 5D 14                  CALL        dword ptr 0x14[DI] 
10E4                          L$97:
10E4    FF 76 FA                  PUSH        word ptr -0x6[BP] 
10E7    56                        PUSH        SI 
10E8    8C D1                     MOV         CX,SS 
10EA    8D 5E DA                  LEA         BX,-0x26[BP] 
10ED    8B 46 D8                  MOV         AX,word ptr -0x28[BP] 
10F0    8B 56 D6                  MOV         DX,word ptr -0x2a[BP] 
10F3    E9 38 FC                  JMP         L$82 

Routine Size: 405 bytes,    Routine Base: Field_TEXT + 0F61

10F6                          void far TextFieldNode::ShiftIntoView( Node far * ):
10F6    56                        PUSH        SI 
10F7    57                        PUSH        DI 
10F8    55                        PUSH        BP 
10F9    89 E5                     MOV         BP,SP 
10FB    83 EC 06                  SUB         SP,0x0006 
10FE    89 C6                     MOV         SI,AX 
1100    89 56 FC                  MOV         word ptr -0x4[BP],DX 
1103    89 DF                     MOV         DI,BX 
1105    89 4E FA                  MOV         word ptr -0x6[BP],CX 
1108    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
110C    8E DA                     MOV         DS,DX 
110E    83 7C 06 00               CMP         word ptr 0x6[SI],0x0000 
1112    7D 05                     JGE         L$98 
1114    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
1119                          L$98:
1119    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
111C    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
111F    3B 44 04                  CMP         AX,word ptr 0x4[SI] 
1122    7D 05                     JGE         L$99 
1124    89 44 04                  MOV         word ptr 0x4[SI],AX 
1127    EB 33                     JMP         L$102 
1129                          L$99:
1129    50                        PUSH        AX 
112A                          L$100:
112A    FF 74 04                  PUSH        word ptr 0x4[SI] 
112D    89 FB                     MOV         BX,DI 
112F    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1132    89 F0                     MOV         AX,SI 
1134    8C DA                     MOV         DX,DS 
1136    0E                        PUSH        CS 
1137    E8 00 00                  CALL        int far TextFieldNode::GetBufferPixelWidth( Node far *, int, int ) 
113A    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
113D    8B 55 07                  MOV         DX,word ptr 0x7[DI] 
1140    83 EA 04                  SUB         DX,0x0004 
1143    39 D0                     CMP         AX,DX 
1145    7E 0F                     JLE         L$101 
1147    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
114B    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
114E    FF 44 04                  INC         word ptr 0x4[SI] 
1151    FF 74 06                  PUSH        word ptr 0x6[SI] 
1154    EB D4                     JMP         L$100 
1156                          L$101:
1156    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
115A    74 13                     JE          L$104 
115C                          L$102:
115C    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
115F    FF 74 04                  PUSH        word ptr 0x4[SI] 
1162    89 FB                     MOV         BX,DI 
1164    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1167                          L$103:
1167    89 F0                     MOV         AX,SI 
1169    8C DA                     MOV         DX,DS 
116B    0E                        PUSH        CS 
116C    E8 00 00                  CALL        void far TextFieldNode::RedrawModified( Node far *, int ) 
116F                          L$104:
116F    89 EC                     MOV         SP,BP 
1171    5D                        POP         BP 
1172    5F                        POP         DI 
1173    5E                        POP         SI 
1174    CB                        RETF        

Routine Size: 127 bytes,    Routine Base: Field_TEXT + 10F6

1175                          void far TextFieldNode::DeleteSelectionContents( Node far * ):
1175    56                        PUSH        SI 
1176    57                        PUSH        DI 
1177    55                        PUSH        BP 
1178    89 E5                     MOV         BP,SP 
117A    50                        PUSH        AX 
117B    50                        PUSH        AX 
117C    89 C6                     MOV         SI,AX 
117E    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1181    89 DF                     MOV         DI,BX 
1183    89 4E FC                  MOV         word ptr -0x4[BP],CX 
1186    8E D9                     MOV         DS,CX 
1188    8B 45 14                  MOV         AX,word ptr 0x14[DI] 
118B    8B 55 16                  MOV         DX,word ptr 0x16[DI] 
118E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1191    03 44 08                  ADD         AX,word ptr 0x8[SI] 
1194    8B 5C 0A                  MOV         BX,word ptr 0xa[SI] 
1197    01 C3                     ADD         BX,AX 
1199    89 D1                     MOV         CX,DX 
119B    9A 00 00 00 00            CALL        strcpy_ 
11A0    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
11A3    8B 44 08                  MOV         AX,word ptr 0x8[SI] 
11A6    89 44 06                  MOV         word ptr 0x6[SI],AX 
11A9    C7 44 0A 00 00            MOV         word ptr 0xa[SI],0x0000 
11AE    FF 74 06                  PUSH        word ptr 0x6[SI] 
11B1    89 FB                     MOV         BX,DI 
11B3    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
11B6    EB AF                     JMP         L$103 

Routine Size: 67 bytes,    Routine Base: Field_TEXT + 1175

11B8                          void far TextFieldNode::ClearSelection( Node far * ):
11B8    56                        PUSH        SI 
11B9    89 C6                     MOV         SI,AX 
11BB    8E DA                     MOV         DS,DX 
11BD    89 D8                     MOV         AX,BX 
11BF    89 CA                     MOV         DX,CX 
11C1    83 7C 0A 00               CMP         word ptr 0xa[SI],0x0000 
11C5    7E 0A                     JLE         L$105 
11C7    C7 44 0A 00 00            MOV         word ptr 0xa[SI],0x0000 
11CC    9A 00 00 00 00            CALL        void far Node::Redraw() 
11D1                          L$105:
11D1    5E                        POP         SI 
11D2    CB                        RETF        

Routine Size: 27 bytes,    Routine Base: Field_TEXT + 11B8

11D3                          int far TextFieldNode::PickPosition( Node far *, int, int ):
11D3    56                        PUSH        SI 
11D4    57                        PUSH        DI 
11D5    55                        PUSH        BP 
11D6    89 E5                     MOV         BP,SP 
11D8    83 EC 06                  SUB         SP,0x0006 
11DB    89 C7                     MOV         DI,AX 
11DD    8E C2                     MOV         ES,DX 
11DF    8E D9                     MOV         DS,CX 
11E1    8B 47 03                  MOV         AX,word ptr 0x3[BX] 
11E4    05 04 00                  ADD         AX,0x0004 
11E7    29 46 0A                  SUB         word ptr 0xa[BP],AX 
11EA    26 8B 7D 04               MOV         DI,word ptr ES:0x4[DI] 
11EE    89 DE                     MOV         SI,BX 
11F0    89 4E FE                  MOV         word ptr -0x2[BP],CX 
11F3    89 D8                     MOV         AX,BX 
11F5    89 CA                     MOV         DX,CX 
11F7    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
11FC    89 46 FA                  MOV         word ptr -0x6[BP],AX 
11FF    89 56 FC                  MOV         word ptr -0x4[BP],DX 
1202                          L$106:
1202    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
1206    7F 03                     JG          L$108 
1208                          L$107:
1208    E9 23 FA                  JMP         L$79 
120B                          L$108:
120B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
120E    C5 5C 14                  LDS         BX,dword ptr 0x14[SI] 
1211    01 FB                     ADD         BX,DI 
1213    80 3F 00                  CMP         byte ptr [BX],0x00 
1216    74 F0                     JE          L$107 
1218    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
121B    26 80 7C 1E 00            CMP         byte ptr ES:0x1e[SI],0x00 
1220    74 07                     JE          L$109 
1222    31 C9                     XOR         CX,CX 
1224    BB 95 00                  MOV         BX,0x0095 
1227    EB 06                     JMP         L$110 
1229                          L$109:
1229    8A 1F                     MOV         BL,byte ptr [BX] 
122B    30 FF                     XOR         BH,BH 
122D    31 C9                     XOR         CX,CX 
122F                          L$110:
122F    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1232    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1235    9A 00 00 00 00            CALL        int far Font::GetGlyphWidth( char, FontStyle::Type ) 
123A    29 46 0A                  SUB         word ptr 0xa[BP],AX 
123D    47                        INC         DI 
123E    EB C2                     JMP         L$106 

Routine Size: 109 bytes,    Routine Base: Field_TEXT + 11D3

No disassembly errors

List of external references

SYMBOL
-------
App far * far App::app	0188 0429 042E 073E 0743 0786 078B 0898 089D 0CF2 0CF7 0F89 0F8E 
bool far AppInterface::FocusNode( Node far * )
			08C3 
bool far AppInterface::IsInterfaceNode( Node far * )
			0796 
ElementStyle const far & far Node::GetStyle()
			0202 03D0 0F09 10A0 
Font far * far Node::GetStyleFont()
			0013 0653 0BDA 0C5A 0D6A 0F7B 11F8 
InputDriver far * far Platform::input
			0441 0CDE 0D35 0E41 0F52 1007 
int far Font::GetGlyphWidth( char, FontStyle::Type )
			053D 0C1E 1236 
int far Layout::CalculateWidth( ExplicitDimension )
			0673 
int far TextFieldNode::GetBufferPixelWidth( Node far *, int, int )
			0C8D 0DE6 0E06 0FE5 1138 
int far TextFieldNode::PickPosition( Node far *, int, int )
			088E 090C 
strcpy_			119C 
strlen_			052A 07A8 07BA 0805 0975 0A18 0A79 0B47 0B80 0D90 
strncpy_		0600 
TextFieldNode::Data far * far Allocator::Alloc<TextFieldNode::Data far,char far * far,int far,void (far * far)( Node far * )>( char far *, int, void (far *)( ))
			05D3 062F 
VideoDriver far * far Platform::video
			0020 067C 0823 0875 0E64 0FA0 
void far Layout::BreakNewLine()
			06DF 
void far Layout::ProgressCursor( Node far *, int, int )
			071B 
void far Node::Redraw()	086E 0936 11CD 
void far PageRenderer::GenerateDrawContext( DrawContext far &, Node far * )
			043A 074E 0D02 0F99 
void far TextFieldNode::ClearSelection( Node far * )
			08D6 0AF3 0B39 0B72 0BAB 
void far TextFieldNode::DeleteSelectionContents( Node far * )
			0969 0A04 0A93 
void far TextFieldNode::DrawCursor( DrawContext far &, Node far * )
			027E 081E 0D16 0D30 
void far TextFieldNode::DrawHighlight( Node far *, char unsigned )
			0837 
void far TextFieldNode::DrawPasswordString( DrawContext far &, Font far *, char const far *, int, int, char unsigned )
			01DE 03B1 0EE7 107F 
void far TextFieldNode::DrawSelection( DrawContext far &, Node far * )
			0267 07DE 
void far TextFieldNode::MoveCursorPosition( Node far *, int )
			08E9 09D5 0A52 0B0B 
void far TextFieldNode::RedrawModified( Node far *, int )
			0A65 116D 
void far TextFieldNode::ShiftIntoView( Node far * )
			0782 0B19 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Field_DATA1 PARA USE16 00000000 bytes

Segment: Field_DATA2 BYTE USE16 00000002 bytes
0000                          L$111:
0000    95 00                                           ..

File contains no line numbers.
Comdat: TextFieldNode::Data far * far Allocator::Alloc<TextFieldNode::Data far,char far * far,int far,void (far * far)( Node far * )>( char far *, int, void (far *)( )) SEGMENT ANY 'Field_TEXT' 00000085 bytes
0000                          TextFieldNode::Data far * far Allocator::Alloc<TextFieldNode::Data far,char far * far,int far,void (far * far)( Node far * )>( char far *, int, void (far *)( )):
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
0013    BB 26 00                  MOV         BX,0x0026 
0016    26 FF 1D                  CALL        dword ptr ES:[DI] 
0019    85 D2                     TEST        DX,DX 
001B    75 04                     JNE         L$112 
001D    85 C0                     TEST        AX,AX 
001F    74 58                     JE          L$114 
0021                          L$112:
0021    89 C3                     MOV         BX,AX 
0023    89 D1                     MOV         CX,DX 
0025    B8 26 00                  MOV         AX,0x0026 
0028    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
002D    85 D2                     TEST        DX,DX 
002F    75 04                     JNE         L$113 
0031    85 C0                     TEST        AX,AX 
0033    74 48                     JE          L$115 
0035                          L$113:
0035    BB 09 00                  MOV         BX,0x0009 
0038    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
003D    89 C3                     MOV         BX,AX 
003F    8E DA                     MOV         DS,DX 
0041    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0044    89 47 14                  MOV         word ptr 0x14[BX],AX 
0047    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
004A    89 47 16                  MOV         word ptr 0x16[BX],AX 
004D    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0050    89 47 18                  MOV         word ptr 0x18[BX],AX 
0053    C7 47 1A 00 00            MOV         word ptr 0x1a[BX],0x0000 
0058    C7 47 1C 00 00            MOV         word ptr 0x1c[BX],0x0000 
005D    C6 47 1E 00               MOV         byte ptr 0x1e[BX],0x00 
0061    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0064    89 47 20                  MOV         word ptr 0x20[BX],AX 
0067    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
006A    89 47 22                  MOV         word ptr 0x22[BX],AX 
006D    83 C3 24                  ADD         BX,0x0024 
0070    C7 07 00 00               MOV         word ptr [BX],0x0000 
0074    8D 47 DC                  LEA         AX,-0x24[BX] 
0077    EB 04                     JMP         L$115 
0079                          L$114:
0079    31 C0                     XOR         AX,AX 
007B    31 D2                     XOR         DX,DX 
007D                          L$115:
007D    89 EC                     MOV         SP,BP 
007F    5D                        POP         BP 
0080    5F                        POP         DI 
0081    5E                        POP         SI 
0082    CA 06 00                  RETF        0x0006 

Routine Size: 133 bytes,    Routine Base: W?Alloc$::1f$Data$:TextFieldNode$$1fpfa1fi1fpf(pf$Node$$)v:Allocator$f(pfaipf(pf$3$)v)pf$1:2$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far Node::Node( Node::Type )
			0039 
void far * far operator new( int unsigned, void far * )
			0029 

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'Field_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$116 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$117 
0018                          L$116:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$118 
0026                          L$117:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$118:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'Field_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$119 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$120 
0018                          L$119:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$121 
0026                          L$120:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$121:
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
bool far TextFieldNode::HandleEvent( Node far *, Event const far & )
			Field_TEXT		00000722
int far TextFieldNode::GetBufferPixelWidth( Node far *, int, int )
			Field_TEXT		00000BC8
int far TextFieldNode::PickPosition( Node far *, int, int )
			Field_TEXT		000011D3
TextFieldNode::Data far * far TextFieldNode::Construct( Allocator far &, char const far *, void (far *)( ))
			Field_TEXT		00000596
TextFieldNode::Data far * far TextFieldNode::Construct( Allocator far &, char far *, int, void (far *)( ))
			Field_TEXT		00000622
void far TextFieldNode::ClearSelection( Node far * )
			Field_TEXT		000011B8
void far TextFieldNode::DeleteSelectionContents( Node far * )
			Field_TEXT		00001175
void far TextFieldNode::Draw( DrawContext far &, Node far * )
			Field_TEXT		00000000
void far TextFieldNode::DrawCursor( DrawContext far &, Node far * )
			Field_TEXT		00000C33
void far TextFieldNode::DrawHighlight( Node far *, char unsigned )
			Field_TEXT		00000417
void far TextFieldNode::DrawPasswordString( DrawContext far &, Font far *, char const far *, int, int, char unsigned )
			Field_TEXT		00000516
void far TextFieldNode::DrawSelection( DrawContext far &, Node far * )
			Field_TEXT		00000D49
void far TextFieldNode::GenerateLayout( Layout far &, Node far * )
			Field_TEXT		00000637
void far TextFieldNode::MoveCursorPosition( Node far *, int )
			Field_TEXT		00000CC9
void far TextFieldNode::RedrawModified( Node far *, int )
			Field_TEXT		00000F61
void far TextFieldNode::ShiftIntoView( Node far * )
			Field_TEXT		000010F6
