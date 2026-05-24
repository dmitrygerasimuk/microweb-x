Module: F:\DOS\MICROWEB\dev\src\Nodes\Field.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Field_TEXT BYTE USE16 00001212 bytes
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
0513    E9 13 08                  JMP         L$83 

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
056C    B8 00 00                  MOV         AX,offset L$107 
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
0727    83 EC 1E                  SUB         SP,0x001e 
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
074A    8D 5E E2                  LEA         BX,-0x1e[BP] 
074D    9A 00 00 00 00            CALL        void far PageRenderer::GenerateDrawContext( DrawContext far &, Node far * ) 
0752    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0755    8A 47 04                  MOV         AL,byte ptr 0x4[BX] 
0758    3C 03                     CMP         AL,0x03 
075A    73 03                     JAE         L$21 
075C    E9 4D 04                  JMP         L$72 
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
07D5    8D 5E E2                  LEA         BX,-0x1e[BP] 
07D8    89 F0                     MOV         AX,SI 
07DA    8C DA                     MOV         DX,DS 
07DC    0E                        PUSH        CS 
07DD    E8 00 00                  CALL        void far TextFieldNode::DrawSelection( DrawContext far &, Node far * ) 
07E0    EB 3E                     JMP         L$27 
07E2                          L$24:
07E2    E9 D5 03                  JMP         L$74 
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
0815    8D 5E E2                  LEA         BX,-0x1e[BP] 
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
0839    E9 D6 02                  JMP         L$65 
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
08A9    8B 87 18 02               MOV         AX,word ptr 0x218[BX] 
08AD    8B 8F 1A 02               MOV         CX,word ptr 0x21a[BX] 
08B1    3B 4E FC                  CMP         CX,word ptr -0x4[BP] 
08B4    75 04                     JNE         L$33 
08B6    39 F8                     CMP         AX,DI 
08B8    74 10                     JE          L$34 
08BA                          L$33:
08BA    89 FB                     MOV         BX,DI 
08BC    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
08BF    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
08C2    9A 00 00 00 00            CALL        bool far AppInterface::FocusNode( Node far * ) 
08C7    E9 F0 02                  JMP         L$74 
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
08EB    E9 CC 02                  JMP         L$74 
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
093A    E9 7D 02                  JMP         L$74 
093D                          L$39:
093D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0940    C7 44 0C FF FF            MOV         word ptr 0xc[SI],0xffff 
0945    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0948    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
094B    3D 20 00                  CMP         AX,0x0020 
094E    72 36                     JB          L$41 
0950    3D FF 00                  CMP         AX,0x00ff 
0953    77 31                     JA          L$41 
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
096B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
096E    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0971    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0974    3B 47 18                  CMP         AX,word ptr 0x18[BX] 
0977    7D 61                     JGE         L$44 
0979    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
097C    8B 57 16                  MOV         DX,word ptr 0x16[BX] 
097F    9A 00 00 00 00            CALL        strlen_ 
0984    EB 12                     JMP         L$43 
0986                          L$41:
0986    EB 55                     JMP         L$45 
0988                          L$42:
0988    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
098B    C5 57 14                  LDS         DX,dword ptr 0x14[BX] 
098E    89 D3                     MOV         BX,DX 
0990    01 C3                     ADD         BX,AX 
0992    8A 17                     MOV         DL,byte ptr [BX] 
0994    88 57 01                  MOV         byte ptr 0x1[BX],DL 
0997    48                        DEC         AX 
0998                          L$43:
0998    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
099B    3B 44 06                  CMP         AX,word ptr 0x6[SI] 
099E    7D E8                     JGE         L$42 
09A0    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
09A3    C5 47 14                  LDS         AX,dword ptr 0x14[BX] 
09A6    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
09A9    26 8B 54 06               MOV         DX,word ptr ES:0x6[SI] 
09AD    01 C2                     ADD         DX,AX 
09AF    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
09B2    26 8A 47 06               MOV         AL,byte ptr ES:0x6[BX] 
09B6    89 D3                     MOV         BX,DX 
09B8    88 07                     MOV         byte ptr [BX],AL 
09BA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
09BD    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
09C0    40                        INC         AX 
09C1    50                        PUSH        AX 
09C2    89 FB                     MOV         BX,DI 
09C4    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
09C7    89 F0                     MOV         AX,SI 
09C9    8C DA                     MOV         DX,DS 
09CB    0E                        PUSH        CS 
09CC    E8 00 00                  CALL        void far TextFieldNode::MoveCursorPosition( Node far *, int ) 
09CF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
09D2    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
09D5    48                        DEC         AX 
09D6    50                        PUSH        AX 
09D7    E9 78 00                  JMP         L$51 
09DA                          L$44:
09DA    E9 27 01                  JMP         L$64 
09DD                          L$45:
09DD    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
09E0    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
09E3    3D 08 00                  CMP         AX,0x0008 
09E6    75 38                     JNE         L$47 
09E8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
09EB    83 7C 0A 00               CMP         word ptr 0xa[SI],0x0000 
09EF    7E 0F                     JLE         L$46 
09F1    89 FB                     MOV         BX,DI 
09F3    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
09F6    89 F0                     MOV         AX,SI 
09F8    8C DA                     MOV         DX,DS 
09FA    0E                        PUSH        CS 
09FB    E8 00 00                  CALL        void far TextFieldNode::DeleteSelectionContents( Node far * ) 
09FE    EB DA                     JMP         L$44 
0A00                          L$46:
0A00    83 7C 06 00               CMP         word ptr 0x6[SI],0x0000 
0A04    7E 59                     JLE         L$52 
0A06    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0A09    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
0A0C    8B 57 16                  MOV         DX,word ptr 0x16[BX] 
0A0F    9A 00 00 00 00            CALL        strlen_ 
0A14    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0A17    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0A1A    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0A1D    48                        DEC         AX 
0A1E    EB 12                     JMP         L$49 
0A20                          L$47:
0A20    EB 40                     JMP         L$53 
0A22                          L$48:
0A22    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0A25    C5 57 14                  LDS         DX,dword ptr 0x14[BX] 
0A28    89 D3                     MOV         BX,DX 
0A2A    01 C3                     ADD         BX,AX 
0A2C    8A 57 01                  MOV         DL,byte ptr 0x1[BX] 
0A2F    88 17                     MOV         byte ptr [BX],DL 
0A31    40                        INC         AX 
0A32                          L$49:
0A32    3B 46 F4                  CMP         AX,word ptr -0xc[BP] 
0A35    7C EB                     JL          L$48 
0A37    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0A3A    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0A3D    48                        DEC         AX 
0A3E    50                        PUSH        AX 
0A3F    89 FB                     MOV         BX,DI 
0A41    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0A44    89 F0                     MOV         AX,SI 
0A46    8C DA                     MOV         DX,DS 
0A48    0E                        PUSH        CS 
0A49    E8 00 00                  CALL        void far TextFieldNode::MoveCursorPosition( Node far *, int ) 
0A4C                          L$50:
0A4C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0A4F    FF 74 06                  PUSH        word ptr 0x6[SI] 
0A52                          L$51:
0A52    89 FB                     MOV         BX,DI 
0A54    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0A57    89 F0                     MOV         AX,SI 
0A59    8C DA                     MOV         DX,DS 
0A5B    0E                        PUSH        CS 
0A5C    E8 00 00                  CALL        void far TextFieldNode::RedrawModified( Node far *, int ) 
0A5F                          L$52:
0A5F    E9 A2 00                  JMP         L$64 
0A62                          L$53:
0A62    3D 00 53                  CMP         AX,0x5300 
0A65    75 4A                     JNE         L$57 
0A67    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0A6A    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
0A6D    8B 57 16                  MOV         DX,word ptr 0x16[BX] 
0A70    9A 00 00 00 00            CALL        strlen_ 
0A75    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0A78    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0A7B    83 7C 0A 00               CMP         word ptr 0xa[SI],0x0000 
0A7F    7E 0F                     JLE         L$54 
0A81    89 FB                     MOV         BX,DI 
0A83    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0A86    89 F0                     MOV         AX,SI 
0A88    8C DA                     MOV         DX,DS 
0A8A    0E                        PUSH        CS 
0A8B    E8 00 00                  CALL        void far TextFieldNode::DeleteSelectionContents( Node far * ) 
0A8E    EB CF                     JMP         L$52 
0A90                          L$54:
0A90    3B 44 06                  CMP         AX,word ptr 0x6[SI] 
0A93    7E 57                     JLE         L$60 
0A95    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0A98    EB 10                     JMP         L$56 
0A9A                          L$55:
0A9A    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0A9D    C5 57 14                  LDS         DX,dword ptr 0x14[BX] 
0AA0    89 D3                     MOV         BX,DX 
0AA2    01 C3                     ADD         BX,AX 
0AA4    8A 57 01                  MOV         DL,byte ptr 0x1[BX] 
0AA7    88 17                     MOV         byte ptr [BX],DL 
0AA9    40                        INC         AX 
0AAA                          L$56:
0AAA    3B 46 F2                  CMP         AX,word ptr -0xe[BP] 
0AAD    7C EB                     JL          L$55 
0AAF    EB 9B                     JMP         L$50 
0AB1                          L$57:
0AB1    3D 0D 00                  CMP         AX,0x000d 
0AB4    75 1B                     JNE         L$59 
0AB6    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0AB9    8B 57 20                  MOV         DX,word ptr 0x20[BX] 
0ABC    8B 47 22                  MOV         AX,word ptr 0x22[BX] 
0ABF    85 C0                     TEST        AX,AX 
0AC1    75 04                     JNE         L$58 
0AC3    85 D2                     TEST        DX,DX 
0AC5    74 4B                     JE          L$65 
0AC7                          L$58:
0AC7    89 F8                     MOV         AX,DI 
0AC9    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0ACC    FF 5F 20                  CALL        dword ptr 0x20[BX] 
0ACF    EB 41                     JMP         L$65 
0AD1                          L$59:
0AD1    3D 00 4B                  CMP         AX,0x4b00 
0AD4    75 41                     JNE         L$66 
0AD6    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0AD9    83 7C 0A 00               CMP         word ptr 0xa[SI],0x0000 
0ADD    7E 0F                     JLE         L$61 
0ADF    89 FB                     MOV         BX,DI 
0AE1    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0AE4    89 F0                     MOV         AX,SI 
0AE6    8C DA                     MOV         DX,DS 
0AE8    0E                        PUSH        CS 
0AE9    E8 00 00                  CALL        void far TextFieldNode::ClearSelection( Node far * ) 
0AEC                          L$60:
0AEC    EB 16                     JMP         L$64 
0AEE                          L$61:
0AEE    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0AF1    85 C0                     TEST        AX,AX 
0AF3    7E 0F                     JLE         L$64 
0AF5    48                        DEC         AX 
0AF6                          L$62:
0AF6    50                        PUSH        AX 
0AF7    89 FB                     MOV         BX,DI 
0AF9    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0AFC    89 F0                     MOV         AX,SI 
0AFE    8C DA                     MOV         DX,DS 
0B00                          L$63:
0B00    0E                        PUSH        CS 
0B01    E8 00 00                  CALL        void far TextFieldNode::MoveCursorPosition( Node far *, int ) 
0B04                          L$64:
0B04    89 FB                     MOV         BX,DI 
0B06    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0B09    89 F0                     MOV         AX,SI 
0B0B    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0B0E    0E                        PUSH        CS 
0B0F    E8 00 00                  CALL        void far TextFieldNode::ShiftIntoView( Node far * ) 
0B12                          L$65:
0B12    B0 01                     MOV         AL,0x01 
0B14    E9 F8 F8                  JMP         L$8 
0B17                          L$66:
0B17    3D 00 4D                  CMP         AX,0x4d00 
0B1A    75 34                     JNE         L$68 
0B1C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0B1F    83 7C 0A 00               CMP         word ptr 0xa[SI],0x0000 
0B23    7E 0F                     JLE         L$67 
0B25    89 FB                     MOV         BX,DI 
0B27    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0B2A    89 F0                     MOV         AX,SI 
0B2C    8C DA                     MOV         DX,DS 
0B2E    0E                        PUSH        CS 
0B2F    E8 00 00                  CALL        void far TextFieldNode::ClearSelection( Node far * ) 
0B32    EB D0                     JMP         L$64 
0B34                          L$67:
0B34    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0B37    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
0B3A    8B 57 16                  MOV         DX,word ptr 0x16[BX] 
0B3D    9A 00 00 00 00            CALL        strlen_ 
0B42    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0B45    3B 44 06                  CMP         AX,word ptr 0x6[SI] 
0B48    76 BA                     JBE         L$64 
0B4A    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0B4D    40                        INC         AX 
0B4E    EB A6                     JMP         L$62 
0B50                          L$68:
0B50    3D 00 4F                  CMP         AX,0x4f00 
0B53    75 34                     JNE         L$70 
0B55    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0B58    83 7C 0A 00               CMP         word ptr 0xa[SI],0x0000 
0B5C    7E 0F                     JLE         L$69 
0B5E    89 FB                     MOV         BX,DI 
0B60    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0B63    89 F0                     MOV         AX,SI 
0B65    8C DA                     MOV         DX,DS 
0B67    0E                        PUSH        CS 
0B68    E8 00 00                  CALL        void far TextFieldNode::ClearSelection( Node far * ) 
0B6B    EB 97                     JMP         L$64 
0B6D                          L$69:
0B6D    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0B70    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
0B73    8B 57 16                  MOV         DX,word ptr 0x16[BX] 
0B76    9A 00 00 00 00            CALL        strlen_ 
0B7B    50                        PUSH        AX 
0B7C    89 FB                     MOV         BX,DI 
0B7E    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0B81    89 F0                     MOV         AX,SI 
0B83    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0B86    E9 77 FF                  JMP         L$63 
0B89                          L$70:
0B89    3D 00 47                  CMP         AX,0x4700 
0B8C    75 2C                     JNE         L$74 
0B8E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0B91    83 7C 0A 00               CMP         word ptr 0xa[SI],0x0000 
0B95    7E 10                     JLE         L$71 
0B97    89 FB                     MOV         BX,DI 
0B99    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0B9C    89 F0                     MOV         AX,SI 
0B9E    8C DA                     MOV         DX,DS 
0BA0    0E                        PUSH        CS 
0BA1    E8 00 00                  CALL        void far TextFieldNode::ClearSelection( Node far * ) 
0BA4    E9 5D FF                  JMP         L$64 
0BA7                          L$71:
0BA7    30 E4                     XOR         AH,AH 
0BA9    E9 4A FF                  JMP         L$62 
0BAC                          L$72:
0BAC    3C 02                     CMP         AL,0x02 
0BAE    75 03                     JNE         L$73 
0BB0    E9 3B FD                  JMP         L$35 
0BB3                          L$73:
0BB3    84 C0                     TEST        AL,AL 
0BB5    75 03                     JNE         L$74 
0BB7    E9 C2 FC                  JMP         L$32 
0BBA                          L$74:
0BBA    30 C0                     XOR         AL,AL 
0BBC    E9 50 F8                  JMP         L$8 

Routine Size: 1181 bytes,    Routine Base: Field_TEXT + 0722

0BBF                          int far TextFieldNode::GetBufferPixelWidth( Node far *, int, int ):
0BBF    56                        PUSH        SI 
0BC0    57                        PUSH        DI 
0BC1    55                        PUSH        BP 
0BC2    89 E5                     MOV         BP,SP 
0BC4    83 EC 08                  SUB         SP,0x0008 
0BC7    89 CA                     MOV         DX,CX 
0BC9    89 DE                     MOV         SI,BX 
0BCB    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0BCE    89 D8                     MOV         AX,BX 
0BD0    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
0BD5    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0BD8    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0BDB    31 FF                     XOR         DI,DI 
0BDD    89 7E FE                  MOV         word ptr -0x2[BP],DI 
0BE0    EB 03                     JMP         L$76 
0BE2                          L$75:
0BE2    FF 46 FE                  INC         word ptr -0x2[BP] 
0BE5                          L$76:
0BE5    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0BE8    3B 46 0C                  CMP         AX,word ptr 0xc[BP] 
0BEB    7D 38                     JGE         L$79 
0BED    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0BF0    C5 5C 14                  LDS         BX,dword ptr 0x14[SI] 
0BF3    01 C3                     ADD         BX,AX 
0BF5    80 3F 00                  CMP         byte ptr [BX],0x00 
0BF8    74 2B                     JE          L$79 
0BFA    3B 46 0A                  CMP         AX,word ptr 0xa[BP] 
0BFD    7C E3                     JL          L$75 
0BFF    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
0C02    26 80 7C 1E 00            CMP         byte ptr ES:0x1e[SI],0x00 
0C07    74 14                     JE          L$78 
0C09    31 C9                     XOR         CX,CX 
0C0B    BB 95 00                  MOV         BX,0x0095 
0C0E                          L$77:
0C0E    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0C11    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0C14    9A 00 00 00 00            CALL        int far Font::GetGlyphWidth( char, FontStyle::Type ) 
0C19    01 C7                     ADD         DI,AX 
0C1B    EB C5                     JMP         L$75 
0C1D                          L$78:
0C1D    8A 1F                     MOV         BL,byte ptr [BX] 
0C1F    30 FF                     XOR         BH,BH 
0C21    31 C9                     XOR         CX,CX 
0C23    EB E9                     JMP         L$77 
0C25                          L$79:
0C25    89 F8                     MOV         AX,DI 
0C27    E9 E5 F7                  JMP         L$8 

Routine Size: 107 bytes,    Routine Base: Field_TEXT + 0BBF

0C2A                          void far TextFieldNode::DrawCursor( DrawContext far &, Node far * ):
0C2A    56                        PUSH        SI 
0C2B    57                        PUSH        DI 
0C2C    55                        PUSH        BP 
0C2D    89 E5                     MOV         BP,SP 
0C2F    83 EC 0A                  SUB         SP,0x000a 
0C32    89 C6                     MOV         SI,AX 
0C34    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0C37    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0C3A    89 4E FA                  MOV         word ptr -0x6[BP],CX 
0C3D    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0C40    8E DA                     MOV         DS,DX 
0C42    83 7C 06 00               CMP         word ptr 0x6[SI],0x0000 
0C46    7D 03                     JGE         L$81 
0C48                          L$80:
0C48    E9 C4 F7                  JMP         L$8 
0C4B                          L$81:
0C4B    89 F8                     MOV         AX,DI 
0C4D    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0C50    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
0C55    89 C3                     MOV         BX,AX 
0C57    8E DA                     MOV         DS,DX 
0C59    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
0C5C    26 8B 45 03               MOV         AX,word ptr ES:0x3[DI] 
0C60    05 04 00                  ADD         AX,0x0004 
0C63    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0C66    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
0C6A    88 46 F6                  MOV         byte ptr -0xa[BP],AL 
0C6D    C6 46 F7 00               MOV         byte ptr -0x9[BP],0x00 
0C71    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C74    FF 74 06                  PUSH        word ptr 0x6[SI] 
0C77    FF 74 04                  PUSH        word ptr 0x4[SI] 
0C7A    89 FB                     MOV         BX,DI 
0C7C    8C C1                     MOV         CX,ES 
0C7E    89 F0                     MOV         AX,SI 
0C80    8C DA                     MOV         DX,DS 
0C82    0E                        PUSH        CS 
0C83    E8 00 00                  CALL        int far TextFieldNode::GetBufferPixelWidth( Node far *, int, int ) 
0C86    01 46 FC                  ADD         word ptr -0x4[BP],AX 
0C89    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0C8C    8B 5D 03                  MOV         BX,word ptr 0x3[DI] 
0C8F    03 5D 07                  ADD         BX,word ptr 0x7[DI] 
0C92    4B                        DEC         BX 
0C93    3B 5E FC                  CMP         BX,word ptr -0x4[BP] 
0C96    7E B0                     JLE         L$80 
0C98    8B 45 05                  MOV         AX,word ptr 0x5[DI] 
0C9B    40                        INC         AX 
0C9C    40                        INC         AX 
0C9D    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0CA0    C5 37                     LDS         SI,dword ptr [BX] 
0CA2    C4 7C 0A                  LES         DI,dword ptr 0xa[SI] 
0CA5    FF 76 F6                  PUSH        word ptr -0xa[BP] 
0CA8    BB 01 00                  MOV         BX,0x0001 
0CAB    53                        PUSH        BX 
0CAC    50                        PUSH        AX 
0CAD    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0CB0    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0CB3    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
0CB6    89 F0                     MOV         AX,SI 
0CB8    8C DA                     MOV         DX,DS 
0CBA    26 FF 5D 10               CALL        dword ptr ES:0x10[DI] 
0CBE    EB 88                     JMP         L$80 

Routine Size: 150 bytes,    Routine Base: Field_TEXT + 0C2A

0CC0                          void far TextFieldNode::MoveCursorPosition( Node far *, int ):
0CC0    56                        PUSH        SI 
0CC1    57                        PUSH        DI 
0CC2    55                        PUSH        BP 
0CC3    89 E5                     MOV         BP,SP 
0CC5    83 EC 14                  SUB         SP,0x0014 
0CC8    89 C6                     MOV         SI,AX 
0CCA    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0CCD    89 5E FE                  MOV         word ptr -0x2[BP],BX 
0CD0    89 CF                     MOV         DI,CX 
0CD2    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0CD7    C4 0F                     LES         CX,dword ptr [BX] 
0CD9    89 D8                     MOV         AX,BX 
0CDB    8C DA                     MOV         DX,DS 
0CDD    89 CB                     MOV         BX,CX 
0CDF    26 FF 5F 0C               CALL        dword ptr ES:0xc[BX] 
0CE3    57                        PUSH        DI 
0CE4    FF 76 FE                  PUSH        word ptr -0x2[BP] 
0CE7    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
0CEB    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
0CF0    05 E0 02                  ADD         AX,0x02e0 
0CF3    8C D1                     MOV         CX,SS 
0CF5    8D 5E EC                  LEA         BX,-0x14[BP] 
0CF8    9A 00 00 00 00            CALL        void far PageRenderer::GenerateDrawContext( DrawContext far &, Node far * ) 
0CFD    57                        PUSH        DI 
0CFE    FF 76 FE                  PUSH        word ptr -0x2[BP] 
0D01    8C D1                     MOV         CX,SS 
0D03    8D 5E EC                  LEA         BX,-0x14[BP] 
0D06    89 F0                     MOV         AX,SI 
0D08    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0D0B    0E                        PUSH        CS 
0D0C    E8 00 00                  CALL        void far TextFieldNode::DrawCursor( DrawContext far &, Node far * ) 
0D0F    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0D12    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0D15    89 44 06                  MOV         word ptr 0x6[SI],AX 
0D18    57                        PUSH        DI 
0D19    FF 76 FE                  PUSH        word ptr -0x2[BP] 
0D1C    8C D1                     MOV         CX,SS 
0D1E    8D 5E EC                  LEA         BX,-0x14[BP] 
0D21    89 F0                     MOV         AX,SI 
0D23    8C DA                     MOV         DX,DS 
0D25                          L$82:
0D25    0E                        PUSH        CS 
0D26    E8 00 00                  CALL        void far TextFieldNode::DrawCursor( DrawContext far &, Node far * ) 
0D29                          L$83:
0D29    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0D2E    C4 37                     LES         SI,dword ptr [BX] 
0D30    89 D8                     MOV         AX,BX 
0D32    8C DA                     MOV         DX,DS 
0D34    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
0D38    89 EC                     MOV         SP,BP 
0D3A    5D                        POP         BP 
0D3B    5F                        POP         DI 
0D3C    5E                        POP         SI 
0D3D    CA 02 00                  RETF        0x0002 

Routine Size: 128 bytes,    Routine Base: Field_TEXT + 0CC0

0D40                          void far TextFieldNode::DrawSelection( DrawContext far &, Node far * ):
0D40    56                        PUSH        SI 
0D41    57                        PUSH        DI 
0D42    55                        PUSH        BP 
0D43    89 E5                     MOV         BP,SP 
0D45    83 EC 30                  SUB         SP,0x0030 
0D48    50                        PUSH        AX 
0D49    52                        PUSH        DX 
0D4A    89 DE                     MOV         SI,BX 
0D4C    89 4E EA                  MOV         word ptr -0x16[BP],CX 
0D4F    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0D52    89 5E F4                  MOV         word ptr -0xc[BP],BX 
0D55    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0D58    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0D5B    89 D8                     MOV         AX,BX 
0D5D    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0D60    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
0D65    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0D68    89 56 F2                  MOV         word ptr -0xe[BP],DX 
0D6B    8E 5E CC                  MOV         DS,word ptr -0x34[BP] 
0D6E    8B 5E CE                  MOV         BX,word ptr -0x32[BP] 
0D71    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
0D74    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0D77    03 47 0A                  ADD         AX,word ptr 0xa[BX] 
0D7A    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0D7D    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0D80    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
0D83    8B 57 16                  MOV         DX,word ptr 0x16[BX] 
0D86    9A 00 00 00 00            CALL        strlen_ 
0D8B    89 C2                     MOV         DX,AX 
0D8D    8E 5E CC                  MOV         DS,word ptr -0x34[BP] 
0D90    8B 5E CE                  MOV         BX,word ptr -0x32[BP] 
0D93    83 7F 0A 00               CMP         word ptr 0xa[BX],0x0000 
0D97    7F 03                     JG          L$85 
0D99                          L$84:
0D99    E9 73 F6                  JMP         L$8 
0D9C                          L$85:
0D9C    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0D9F    8B 7E CE                  MOV         DI,word ptr -0x32[BP] 
0DA2    3B 5D 04                  CMP         BX,word ptr 0x4[DI] 
0DA5    7E F2                     JLE         L$84 
0DA7    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
0DAA    7E ED                     JLE         L$84 
0DAC    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0DAF    89 FB                     MOV         BX,DI 
0DB1    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
0DB4    7D 06                     JGE         L$86 
0DB6    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0DB9    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0DBC                          L$86:
0DBC    3B 56 F8                  CMP         DX,word ptr -0x8[BP] 
0DBF    7D 03                     JGE         L$87 
0DC1    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0DC4                          L$87:
0DC4    FF 76 FA                  PUSH        word ptr -0x6[BP] 
0DC7    8E 5E CC                  MOV         DS,word ptr -0x34[BP] 
0DCA    8B 5E CE                  MOV         BX,word ptr -0x32[BP] 
0DCD    FF 77 04                  PUSH        word ptr 0x4[BX] 
0DD0    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0DD3    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
0DD6    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
0DD9    8C DA                     MOV         DX,DS 
0DDB    0E                        PUSH        CS 
0DDC    E8 00 00                  CALL        int far TextFieldNode::GetBufferPixelWidth( Node far *, int, int ) 
0DDF    89 C7                     MOV         DI,AX 
0DE1    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
0DE4    FF 76 F8                  PUSH        word ptr -0x8[BP] 
0DE7    8E 5E CC                  MOV         DS,word ptr -0x34[BP] 
0DEA    8B 5E CE                  MOV         BX,word ptr -0x32[BP] 
0DED    FF 77 04                  PUSH        word ptr 0x4[BX] 
0DF0    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0DF3    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
0DF6    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
0DF9    8C DA                     MOV         DX,DS 
0DFB    0E                        PUSH        CS 
0DFC    E8 00 00                  CALL        int far TextFieldNode::GetBufferPixelWidth( Node far *, int, int ) 
0DFF    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0E02    39 F8                     CMP         AX,DI 
0E04    7E 93                     JLE         L$84 
0E06    B9 08 00                  MOV         CX,0x0008 
0E09    16                        PUSH        SS 
0E0A    07                        POP         ES 
0E0B    8D 7E D0                  LEA         DI,-0x30[BP] 
0E0E    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
0E11    F3 A5                     REP MOVSW   
0E13    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0E16    8B 47 03                  MOV         AX,word ptr 0x3[BX] 
0E19    40                        INC         AX 
0E1A    8B 5F 03                  MOV         BX,word ptr 0x3[BX] 
0E1D    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
0E20    03 5C 07                  ADD         BX,word ptr 0x7[SI] 
0E23    4B                        DEC         BX 
0E24    4B                        DEC         BX 
0E25    3B 46 D4                  CMP         AX,word ptr -0x2c[BP] 
0E28    7E 03                     JLE         L$88 
0E2A    89 46 D4                  MOV         word ptr -0x2c[BP],AX 
0E2D                          L$88:
0E2D    3B 5E D8                  CMP         BX,word ptr -0x28[BP] 
0E30    7D 03                     JGE         L$89 
0E32    89 5E D8                  MOV         word ptr -0x28[BP],BX 
0E35                          L$89:
0E35    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0E3A    C4 37                     LES         SI,dword ptr [BX] 
0E3C    89 D8                     MOV         AX,BX 
0E3E    8C DA                     MOV         DX,DS 
0E40    26 FF 5C 0C               CALL        dword ptr ES:0xc[SI] 
0E44    8B 7E E6                  MOV         DI,word ptr -0x1a[BP] 
0E47    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0E4A    03 7F 03                  ADD         DI,word ptr 0x3[BX] 
0E4D    83 C7 04                  ADD         DI,0x0004 
0E50    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
0E53    40                        INC         AX 
0E54    40                        INC         AX 
0E55    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0E58    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0E5D    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
0E60    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0E63    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
0E66    C5 5E D0                  LDS         BX,dword ptr -0x30[BP] 
0E69    C5 77 0A                  LDS         SI,dword ptr 0xa[BX] 
0E6C    30 E4                     XOR         AH,AH 
0E6E    50                        PUSH        AX 
0E6F    C4 5E F0                  LES         BX,dword ptr -0x10[BP] 
0E72    26 8A 87 60 04            MOV         AL,byte ptr ES:0x460[BX] 
0E77    50                        PUSH        AX 
0E78    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
0E7B    2B 46 E6                  SUB         AX,word ptr -0x1a[BP] 
0E7E    50                        PUSH        AX 
0E7F    FF 76 EE                  PUSH        word ptr -0x12[BP] 
0E82    57                        PUSH        DI 
0E83    8C D1                     MOV         CX,SS 
0E85    8D 5E D0                  LEA         BX,-0x30[BP] 
0E88    8B 46 D0                  MOV         AX,word ptr -0x30[BP] 
0E8B    8B 56 D2                  MOV         DX,word ptr -0x2e[BP] 
0E8E    FF 5C 0C                  CALL        dword ptr 0xc[SI] 
0E91    C5 5E F4                  LDS         BX,dword ptr -0xc[BP] 
0E94    8B 5F 14                  MOV         BX,word ptr 0x14[BX] 
0E97    8B 76 F4                  MOV         SI,word ptr -0xc[BP] 
0E9A    8B 4C 16                  MOV         CX,word ptr 0x16[SI] 
0E9D    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0EA0    01 D8                     ADD         AX,BX 
0EA2    89 46 EC                  MOV         word ptr -0x14[BP],AX 
0EA5    8E D9                     MOV         DS,CX 
0EA7    03 5E F8                  ADD         BX,word ptr -0x8[BP] 
0EAA    8A 07                     MOV         AL,byte ptr [BX] 
0EAC    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
0EAF    C6 07 00                  MOV         byte ptr [BX],0x00 
0EB2    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0EB5    89 F3                     MOV         BX,SI 
0EB7    80 7F 1E 00               CMP         byte ptr 0x1e[BX],0x00 
0EBB    74 25                     JE          L$90 
0EBD    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0EC0    30 E4                     XOR         AH,AH 
0EC2    50                        PUSH        AX 
0EC3    FF 76 EE                  PUSH        word ptr -0x12[BP] 
0EC6    57                        PUSH        DI 
0EC7    51                        PUSH        CX 
0EC8    FF 76 EC                  PUSH        word ptr -0x14[BP] 
0ECB    FF 76 F2                  PUSH        word ptr -0xe[BP] 
0ECE    FF 76 F0                  PUSH        word ptr -0x10[BP] 
0ED1    8C D1                     MOV         CX,SS 
0ED3    8D 5E D0                  LEA         BX,-0x30[BP] 
0ED6    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
0ED9    8B 56 CC                  MOV         DX,word ptr -0x34[BP] 
0EDC    0E                        PUSH        CS 
0EDD    E8 00 00                  CALL        void far TextFieldNode::DrawPasswordString( DrawContext far &, Font far *, char const far *, int, int, char unsigned ) 
0EE0    EB 50                     JMP         L$91 
0EE2                          L$90:
0EE2    8B 5E D0                  MOV         BX,word ptr -0x30[BP] 
0EE5    89 5E E0                  MOV         word ptr -0x20[BP],BX 
0EE8    8B 46 D2                  MOV         AX,word ptr -0x2e[BP] 
0EEB    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
0EEE    8E D8                     MOV         DS,AX 
0EF0    8B 77 0A                  MOV         SI,word ptr 0xa[BX] 
0EF3    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
0EF6    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
0EF9    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0EFC    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0EFF    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
0F04    89 C3                     MOV         BX,AX 
0F06    8E DA                     MOV         DS,DX 
0F08    8A 07                     MOV         AL,byte ptr [BX] 
0F0A    34 80                     XOR         AL,0x80 
0F0C    04 80                     ADD         AL,0x80 
0F0E    98                        CBW         
0F0F    50                        PUSH        AX 
0F10    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0F13    30 E4                     XOR         AH,AH 
0F15    50                        PUSH        AX 
0F16    FF 76 EE                  PUSH        word ptr -0x12[BP] 
0F19    57                        PUSH        DI 
0F1A    51                        PUSH        CX 
0F1B    FF 76 EC                  PUSH        word ptr -0x14[BP] 
0F1E    FF 76 F2                  PUSH        word ptr -0xe[BP] 
0F21    FF 76 F0                  PUSH        word ptr -0x10[BP] 
0F24    8C D1                     MOV         CX,SS 
0F26    8D 5E D0                  LEA         BX,-0x30[BP] 
0F29    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
0F2C    C5 56 E2                  LDS         DX,dword ptr -0x1e[BP] 
0F2F    FF 5C 14                  CALL        dword ptr 0x14[SI] 
0F32                          L$91:
0F32    C5 5E F4                  LDS         BX,dword ptr -0xc[BP] 
0F35    8B 5F 14                  MOV         BX,word ptr 0x14[BX] 
0F38    8B 76 F4                  MOV         SI,word ptr -0xc[BP] 
0F3B    8E 5C 16                  MOV         DS,word ptr 0x16[SI] 
0F3E    03 5E F8                  ADD         BX,word ptr -0x8[BP] 
0F41    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
0F44    88 07                     MOV         byte ptr [BX],AL 
0F46    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0F4B    C4 37                     LES         SI,dword ptr [BX] 
0F4D    89 D8                     MOV         AX,BX 
0F4F    8C DA                     MOV         DX,DS 
0F51    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
0F55    E9 B7 F4                  JMP         L$8 

Routine Size: 536 bytes,    Routine Base: Field_TEXT + 0D40

0F58                          void far TextFieldNode::RedrawModified( Node far *, int ):
0F58    56                        PUSH        SI 
0F59    57                        PUSH        DI 
0F5A    55                        PUSH        BP 
0F5B    89 E5                     MOV         BP,SP 
0F5D    83 EC 24                  SUB         SP,0x0024 
0F60    50                        PUSH        AX 
0F61    52                        PUSH        DX 
0F62    89 DE                     MOV         SI,BX 
0F64    89 4E FA                  MOV         word ptr -0x6[BP],CX 
0F67    89 D8                     MOV         AX,BX 
0F69    89 CA                     MOV         DX,CX 
0F6B    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
0F70    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0F73    89 56 F6                  MOV         word ptr -0xa[BP],DX 
0F76    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0F7B    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
0F7E    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0F81    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
0F84    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
0F87    8E D9                     MOV         DS,CX 
0F89    8B 5C 03                  MOV         BX,word ptr 0x3[SI] 
0F8C    03 5C 07                  ADD         BX,word ptr 0x7[SI] 
0F8F    4B                        DEC         BX 
0F90    4B                        DEC         BX 
0F91    89 5E E4                  MOV         word ptr -0x1c[BP],BX 
0F94    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0F97    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
0F9A    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
0F9D    FF 77 04                  PUSH        word ptr 0x4[BX] 
0FA0    89 F3                     MOV         BX,SI 
0FA2    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
0FA5    8C DA                     MOV         DX,DS 
0FA7    0E                        PUSH        CS 
0FA8    E8 00 00                  CALL        int far TextFieldNode::GetBufferPixelWidth( Node far *, int, int ) 
0FAB    05 04 00                  ADD         AX,0x0004 
0FAE    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0FB1    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0FB4    8B 44 07                  MOV         AX,word ptr 0x7[SI] 
0FB7    48                        DEC         AX 
0FB8    48                        DEC         AX 
0FB9    2B 46 F8                  SUB         AX,word ptr -0x8[BP] 
0FBC    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0FBF    8B 44 03                  MOV         AX,word ptr 0x3[SI] 
0FC2    01 46 F8                  ADD         word ptr -0x8[BP],AX 
0FC5    1E                        PUSH        DS 
0FC6    56                        PUSH        SI 
0FC7    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
0FCB    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
0FD0    05 E0 02                  ADD         AX,0x02e0 
0FD3    8C D1                     MOV         CX,SS 
0FD5    8D 5E DC                  LEA         BX,-0x24[BP] 
0FD8    9A 00 00 00 00            CALL        void far PageRenderer::GenerateDrawContext( DrawContext far &, Node far * ) 
0FDD    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0FE2    C4 3F                     LES         DI,dword ptr [BX] 
0FE4    89 D8                     MOV         AX,BX 
0FE6    8C DA                     MOV         DX,DS 
0FE8    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
0FEC    C5 5E DC                  LDS         BX,dword ptr -0x24[BP] 
0FEF    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
0FF2    8A 5E FC                  MOV         BL,byte ptr -0x4[BP] 
0FF5    30 FF                     XOR         BH,BH 
0FF7    53                        PUSH        BX 
0FF8    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
0FFB    26 8B 44 09               MOV         AX,word ptr ES:0x9[SI] 
0FFF    2D 04 00                  SUB         AX,0x0004 
1002    50                        PUSH        AX 
1003    FF 76 F2                  PUSH        word ptr -0xe[BP] 
1006    26 8B 44 05               MOV         AX,word ptr ES:0x5[SI] 
100A    40                        INC         AX 
100B    40                        INC         AX 
100C    50                        PUSH        AX 
100D    FF 76 F8                  PUSH        word ptr -0x8[BP] 
1010    8C D1                     MOV         CX,SS 
1012    8D 5E DC                  LEA         BX,-0x24[BP] 
1015    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
1018    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
101B    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
101E    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1021    80 7C 1E 00               CMP         byte ptr 0x1e[SI],0x00 
1025    74 31                     JE          L$92 
1027    8A 5E FE                  MOV         BL,byte ptr -0x2[BP] 
102A    30 FF                     XOR         BH,BH 
102C    53                        PUSH        BX 
102D    8B 44 05                  MOV         AX,word ptr 0x5[SI] 
1030    40                        INC         AX 
1031    40                        INC         AX 
1032    50                        PUSH        AX 
1033    FF 76 F8                  PUSH        word ptr -0x8[BP] 
1036    8B 54 14                  MOV         DX,word ptr 0x14[SI] 
1039    8B 44 16                  MOV         AX,word ptr 0x16[SI] 
103C    03 56 0A                  ADD         DX,word ptr 0xa[BP] 
103F    50                        PUSH        AX 
1040    52                        PUSH        DX 
1041    FF 76 F6                  PUSH        word ptr -0xa[BP] 
1044    FF 76 F4                  PUSH        word ptr -0xc[BP] 
1047    8C D1                     MOV         CX,SS 
1049    8D 5E DC                  LEA         BX,-0x24[BP] 
104C    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
104F    8B 56 D8                  MOV         DX,word ptr -0x28[BP] 
1052    0E                        PUSH        CS 
1053    E8 00 00                  CALL        void far TextFieldNode::DrawPasswordString( DrawContext far &, Font far *, char const far *, int, int, char unsigned ) 
1056    EB 5E                     JMP         L$93 
1058                          L$92:
1058    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
105B    89 5E EC                  MOV         word ptr -0x14[BP],BX 
105E    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
1061    89 46 EE                  MOV         word ptr -0x12[BP],AX 
1064    8E D8                     MOV         DS,AX 
1066    8B 7F 0A                  MOV         DI,word ptr 0xa[BX] 
1069    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
106C    89 46 F0                  MOV         word ptr -0x10[BP],AX 
106F    89 F0                     MOV         AX,SI 
1071    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
1074    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
1079    89 C3                     MOV         BX,AX 
107B    8E DA                     MOV         DS,DX 
107D    8A 07                     MOV         AL,byte ptr [BX] 
107F    34 80                     XOR         AL,0x80 
1081    04 80                     ADD         AL,0x80 
1083    98                        CBW         
1084    50                        PUSH        AX 
1085    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1088    30 E4                     XOR         AH,AH 
108A    50                        PUSH        AX 
108B    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
108E    8B 44 05                  MOV         AX,word ptr 0x5[SI] 
1091    40                        INC         AX 
1092    40                        INC         AX 
1093    50                        PUSH        AX 
1094    FF 76 F8                  PUSH        word ptr -0x8[BP] 
1097    8B 44 14                  MOV         AX,word ptr 0x14[SI] 
109A    8B 54 16                  MOV         DX,word ptr 0x16[SI] 
109D    03 46 0A                  ADD         AX,word ptr 0xa[BP] 
10A0    52                        PUSH        DX 
10A1    50                        PUSH        AX 
10A2    FF 76 F6                  PUSH        word ptr -0xa[BP] 
10A5    FF 76 F4                  PUSH        word ptr -0xc[BP] 
10A8    8C D1                     MOV         CX,SS 
10AA    8D 5E DC                  LEA         BX,-0x24[BP] 
10AD    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
10B0    C5 56 EE                  LDS         DX,dword ptr -0x12[BP] 
10B3    FF 5D 14                  CALL        dword ptr 0x14[DI] 
10B6                          L$93:
10B6    FF 76 FA                  PUSH        word ptr -0x6[BP] 
10B9    56                        PUSH        SI 
10BA    8C D1                     MOV         CX,SS 
10BC    8D 5E DC                  LEA         BX,-0x24[BP] 
10BF    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
10C2    8B 56 D8                  MOV         DX,word ptr -0x28[BP] 
10C5    E9 5D FC                  JMP         L$82 

Routine Size: 368 bytes,    Routine Base: Field_TEXT + 0F58

10C8                          void far TextFieldNode::ShiftIntoView( Node far * ):
10C8    56                        PUSH        SI 
10C9    57                        PUSH        DI 
10CA    55                        PUSH        BP 
10CB    89 E5                     MOV         BP,SP 
10CD    83 EC 06                  SUB         SP,0x0006 
10D0    89 C6                     MOV         SI,AX 
10D2    89 56 FC                  MOV         word ptr -0x4[BP],DX 
10D5    89 DF                     MOV         DI,BX 
10D7    89 4E FA                  MOV         word ptr -0x6[BP],CX 
10DA    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
10DE    8E DA                     MOV         DS,DX 
10E0    83 7C 06 00               CMP         word ptr 0x6[SI],0x0000 
10E4    7D 05                     JGE         L$94 
10E6    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
10EB                          L$94:
10EB    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
10EE    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
10F1    3B 44 04                  CMP         AX,word ptr 0x4[SI] 
10F4    7D 05                     JGE         L$95 
10F6    89 44 04                  MOV         word ptr 0x4[SI],AX 
10F9    EB 33                     JMP         L$98 
10FB                          L$95:
10FB    50                        PUSH        AX 
10FC                          L$96:
10FC    FF 74 04                  PUSH        word ptr 0x4[SI] 
10FF    89 FB                     MOV         BX,DI 
1101    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1104    89 F0                     MOV         AX,SI 
1106    8C DA                     MOV         DX,DS 
1108    0E                        PUSH        CS 
1109    E8 00 00                  CALL        int far TextFieldNode::GetBufferPixelWidth( Node far *, int, int ) 
110C    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
110F    8B 55 07                  MOV         DX,word ptr 0x7[DI] 
1112    83 EA 04                  SUB         DX,0x0004 
1115    39 D0                     CMP         AX,DX 
1117    7E 0F                     JLE         L$97 
1119    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
111D    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1120    FF 44 04                  INC         word ptr 0x4[SI] 
1123    FF 74 06                  PUSH        word ptr 0x6[SI] 
1126    EB D4                     JMP         L$96 
1128                          L$97:
1128    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
112C    74 13                     JE          L$100 
112E                          L$98:
112E    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1131    FF 74 04                  PUSH        word ptr 0x4[SI] 
1134    89 FB                     MOV         BX,DI 
1136    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1139                          L$99:
1139    89 F0                     MOV         AX,SI 
113B    8C DA                     MOV         DX,DS 
113D    0E                        PUSH        CS 
113E    E8 00 00                  CALL        void far TextFieldNode::RedrawModified( Node far *, int ) 
1141                          L$100:
1141    89 EC                     MOV         SP,BP 
1143    5D                        POP         BP 
1144    5F                        POP         DI 
1145    5E                        POP         SI 
1146    CB                        RETF        

Routine Size: 127 bytes,    Routine Base: Field_TEXT + 10C8

1147                          void far TextFieldNode::DeleteSelectionContents( Node far * ):
1147    56                        PUSH        SI 
1148    57                        PUSH        DI 
1149    55                        PUSH        BP 
114A    89 E5                     MOV         BP,SP 
114C    50                        PUSH        AX 
114D    50                        PUSH        AX 
114E    89 C6                     MOV         SI,AX 
1150    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1153    89 DF                     MOV         DI,BX 
1155    89 4E FC                  MOV         word ptr -0x4[BP],CX 
1158    8E D9                     MOV         DS,CX 
115A    8B 45 14                  MOV         AX,word ptr 0x14[DI] 
115D    8B 55 16                  MOV         DX,word ptr 0x16[DI] 
1160    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1163    03 44 08                  ADD         AX,word ptr 0x8[SI] 
1166    8B 5C 0A                  MOV         BX,word ptr 0xa[SI] 
1169    01 C3                     ADD         BX,AX 
116B    89 D1                     MOV         CX,DX 
116D    9A 00 00 00 00            CALL        strcpy_ 
1172    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1175    8B 44 08                  MOV         AX,word ptr 0x8[SI] 
1178    89 44 06                  MOV         word ptr 0x6[SI],AX 
117B    C7 44 0A 00 00            MOV         word ptr 0xa[SI],0x0000 
1180    FF 74 06                  PUSH        word ptr 0x6[SI] 
1183    89 FB                     MOV         BX,DI 
1185    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
1188    EB AF                     JMP         L$99 

Routine Size: 67 bytes,    Routine Base: Field_TEXT + 1147

118A                          void far TextFieldNode::ClearSelection( Node far * ):
118A    56                        PUSH        SI 
118B    89 C6                     MOV         SI,AX 
118D    8E DA                     MOV         DS,DX 
118F    89 D8                     MOV         AX,BX 
1191    89 CA                     MOV         DX,CX 
1193    83 7C 0A 00               CMP         word ptr 0xa[SI],0x0000 
1197    7E 0A                     JLE         L$101 
1199    C7 44 0A 00 00            MOV         word ptr 0xa[SI],0x0000 
119E    9A 00 00 00 00            CALL        void far Node::Redraw() 
11A3                          L$101:
11A3    5E                        POP         SI 
11A4    CB                        RETF        

Routine Size: 27 bytes,    Routine Base: Field_TEXT + 118A

11A5                          int far TextFieldNode::PickPosition( Node far *, int, int ):
11A5    56                        PUSH        SI 
11A6    57                        PUSH        DI 
11A7    55                        PUSH        BP 
11A8    89 E5                     MOV         BP,SP 
11AA    83 EC 06                  SUB         SP,0x0006 
11AD    89 C7                     MOV         DI,AX 
11AF    8E C2                     MOV         ES,DX 
11B1    8E D9                     MOV         DS,CX 
11B3    8B 47 03                  MOV         AX,word ptr 0x3[BX] 
11B6    05 04 00                  ADD         AX,0x0004 
11B9    29 46 0A                  SUB         word ptr 0xa[BP],AX 
11BC    26 8B 7D 04               MOV         DI,word ptr ES:0x4[DI] 
11C0    89 DE                     MOV         SI,BX 
11C2    89 4E FE                  MOV         word ptr -0x2[BP],CX 
11C5    89 D8                     MOV         AX,BX 
11C7    89 CA                     MOV         DX,CX 
11C9    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
11CE    89 46 FA                  MOV         word ptr -0x6[BP],AX 
11D1    89 56 FC                  MOV         word ptr -0x4[BP],DX 
11D4                          L$102:
11D4    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
11D8    7F 03                     JG          L$104 
11DA                          L$103:
11DA    E9 48 FA                  JMP         L$79 
11DD                          L$104:
11DD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
11E0    C5 5C 14                  LDS         BX,dword ptr 0x14[SI] 
11E3    01 FB                     ADD         BX,DI 
11E5    80 3F 00                  CMP         byte ptr [BX],0x00 
11E8    74 F0                     JE          L$103 
11EA    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
11ED    26 80 7C 1E 00            CMP         byte ptr ES:0x1e[SI],0x00 
11F2    74 07                     JE          L$105 
11F4    31 C9                     XOR         CX,CX 
11F6    BB 95 00                  MOV         BX,0x0095 
11F9    EB 06                     JMP         L$106 
11FB                          L$105:
11FB    8A 1F                     MOV         BL,byte ptr [BX] 
11FD    30 FF                     XOR         BH,BH 
11FF    31 C9                     XOR         CX,CX 
1201                          L$106:
1201    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1204    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1207    9A 00 00 00 00            CALL        int far Font::GetGlyphWidth( char, FontStyle::Type ) 
120C    29 46 0A                  SUB         word ptr 0xa[BP],AX 
120F    47                        INC         DI 
1210    EB C2                     JMP         L$102 

Routine Size: 109 bytes,    Routine Base: Field_TEXT + 11A5

No disassembly errors

List of external references

SYMBOL
-------
App far * far App::app	0188 0429 042E 073E 0743 0786 078B 0898 089D 0CE9 0CEE 0FC9 0FCE 
bool far AppInterface::FocusNode( Node far * )
			08C3 
bool far AppInterface::IsInterfaceNode( Node far * )
			0796 
ElementStyle const far & far Node::GetStyle()
			0202 03D0 0F00 1075 
Font far * far Node::GetStyleFont()
			0013 0653 0BD1 0C51 0D61 0F6C 11CA 
InputDriver far * far Platform::input
			0441 0CD5 0D2C 0E38 0F49 0FE0 
int far Font::GetGlyphWidth( char, FontStyle::Type )
			053D 0C15 1208 
int far Layout::CalculateWidth( ExplicitDimension )
			0673 
int far TextFieldNode::GetBufferPixelWidth( Node far *, int, int )
			0C84 0DDD 0DFD 0FA9 110A 
int far TextFieldNode::PickPosition( Node far *, int, int )
			088E 090C 
strcpy_			116E 
strlen_			052A 07A8 07BA 0805 0980 0A10 0A71 0B3E 0B77 0D87 
strncpy_		0600 
TextFieldNode::Data far * far Allocator::Alloc<TextFieldNode::Data far,char far * far,int far,void (far * far)( Node far * )>( char far *, int, void (far *)( ))
			05D3 062F 
VideoDriver far * far Platform::video
			0020 067C 0823 0875 0E5B 0F79 
void far Layout::BreakNewLine()
			06DF 
void far Layout::ProgressCursor( Node far *, int, int )
			071B 
void far Node::Redraw()	086E 0936 119F 
void far PageRenderer::GenerateDrawContext( DrawContext far &, Node far * )
			043A 074E 0CF9 0FD9 
void far TextFieldNode::ClearSelection( Node far * )
			08D6 0AEA 0B30 0B69 0BA2 
void far TextFieldNode::DeleteSelectionContents( Node far * )
			0969 09FC 0A8C 
void far TextFieldNode::DrawCursor( DrawContext far &, Node far * )
			027E 081E 0D0D 0D27 
void far TextFieldNode::DrawHighlight( Node far *, char unsigned )
			0837 
void far TextFieldNode::DrawPasswordString( DrawContext far &, Font far *, char const far *, int, int, char unsigned )
			01DE 03B1 0EDE 1054 
void far TextFieldNode::DrawSelection( DrawContext far &, Node far * )
			0267 07DE 
void far TextFieldNode::MoveCursorPosition( Node far *, int )
			08E9 09CD 0A4A 0B02 
void far TextFieldNode::RedrawModified( Node far *, int )
			0A5D 113F 
void far TextFieldNode::ShiftIntoView( Node far * )
			0782 0B10 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Field_DATA1 PARA USE16 00000000 bytes

Segment: Field_DATA2 BYTE USE16 00000002 bytes
0000                          L$107:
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
001B    75 04                     JNE         L$108 
001D    85 C0                     TEST        AX,AX 
001F    74 58                     JE          L$110 
0021                          L$108:
0021    89 C3                     MOV         BX,AX 
0023    89 D1                     MOV         CX,DX 
0025    B8 26 00                  MOV         AX,0x0026 
0028    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
002D    85 D2                     TEST        DX,DX 
002F    75 04                     JNE         L$109 
0031    85 C0                     TEST        AX,AX 
0033    74 48                     JE          L$111 
0035                          L$109:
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
0077    EB 04                     JMP         L$111 
0079                          L$110:
0079    31 C0                     XOR         AX,AX 
007B    31 D2                     XOR         DX,DX 
007D                          L$111:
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
0012    75 04                     JNE         L$112 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$113 
0018                          L$112:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$114 
0026                          L$113:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$114:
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
0012    75 04                     JNE         L$115 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$116 
0018                          L$115:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$117 
0026                          L$116:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$117:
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
			Field_TEXT		00000BBF
int far TextFieldNode::PickPosition( Node far *, int, int )
			Field_TEXT		000011A5
TextFieldNode::Data far * far TextFieldNode::Construct( Allocator far &, char const far *, void (far *)( ))
			Field_TEXT		00000596
TextFieldNode::Data far * far TextFieldNode::Construct( Allocator far &, char far *, int, void (far *)( ))
			Field_TEXT		00000622
void far TextFieldNode::ClearSelection( Node far * )
			Field_TEXT		0000118A
void far TextFieldNode::DeleteSelectionContents( Node far * )
			Field_TEXT		00001147
void far TextFieldNode::Draw( DrawContext far &, Node far * )
			Field_TEXT		00000000
void far TextFieldNode::DrawCursor( DrawContext far &, Node far * )
			Field_TEXT		00000C2A
void far TextFieldNode::DrawHighlight( Node far *, char unsigned )
			Field_TEXT		00000417
void far TextFieldNode::DrawPasswordString( DrawContext far &, Font far *, char const far *, int, int, char unsigned )
			Field_TEXT		00000516
void far TextFieldNode::DrawSelection( DrawContext far &, Node far * )
			Field_TEXT		00000D40
void far TextFieldNode::GenerateLayout( Layout far &, Node far * )
			Field_TEXT		00000637
void far TextFieldNode::MoveCursorPosition( Node far *, int )
			Field_TEXT		00000CC0
void far TextFieldNode::RedrawModified( Node far *, int )
			Field_TEXT		00000F58
void far TextFieldNode::ShiftIntoView( Node far * )
			Field_TEXT		000010C8
