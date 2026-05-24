Module: F:\DOS\MICROWEB\dev\src\Nodes\CheckBox.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: CheckBox_TEXT BYTE USE16 0000088D bytes
0000                          CheckBoxNode::Data far * far CheckBoxNode::Construct( Allocator far &, char const far *, char const far *, bool, bool ):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    55                        PUSH        BP 
0003    89 E5                     MOV         BP,SP 
0005    83 EC 0A                  SUB         SP,0x000a 
0008    89 C6                     MOV         SI,AX 
000A    89 56 F8                  MOV         word ptr -0x8[BP],DX 
000D    89 5E FE                  MOV         word ptr -0x2[BP],BX 
0010    89 4E F6                  MOV         word ptr -0xa[BP],CX 
0013    85 C9                     TEST        CX,CX 
0015    75 04                     JNE         L$1 
0017    85 DB                     TEST        BX,BX 
0019    74 3C                     JE          L$4 
001B                          L$1:
001B    8E DA                     MOV         DS,DX 
001D    8B 3C                     MOV         DI,word ptr [SI] 
001F    8B 4C 02                  MOV         CX,word ptr 0x2[SI] 
0022    89 D8                     MOV         AX,BX 
0024    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
0027    9A 00 00 00 00            CALL        strlen_ 
002C    89 C3                     MOV         BX,AX 
002E    43                        INC         BX 
002F    89 F0                     MOV         AX,SI 
0031    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0034    8E D9                     MOV         DS,CX 
0036    FF 1D                     CALL        dword ptr [DI] 
0038    89 C7                     MOV         DI,AX 
003A    89 56 FC                  MOV         word ptr -0x4[BP],DX 
003D    85 D2                     TEST        DX,DX 
003F    75 04                     JNE         L$2 
0041    85 C0                     TEST        AX,AX 
0043    74 0B                     JE          L$3 
0045                          L$2:
0045    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
0048    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
004B    9A 00 00 00 00            CALL        strcpy_ 
0050                          L$3:
0050    89 F8                     MOV         AX,DI 
0052    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0055    EB 04                     JMP         L$5 
0057                          L$4:
0057    31 C0                     XOR         AX,AX 
0059    31 D2                     XOR         DX,DX 
005B                          L$5:
005B    89 46 FE                  MOV         word ptr -0x2[BP],AX 
005E    89 56 F6                  MOV         word ptr -0xa[BP],DX 
0061    83 7E 0C 00               CMP         word ptr 0xc[BP],0x0000 
0065    75 06                     JNE         L$6 
0067    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
006B    74 3E                     JE          L$9 
006D                          L$6:
006D    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0070    8B 3C                     MOV         DI,word ptr [SI] 
0072    8B 4C 02                  MOV         CX,word ptr 0x2[SI] 
0075    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0078    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
007B    9A 00 00 00 00            CALL        strlen_ 
0080    89 C3                     MOV         BX,AX 
0082    43                        INC         BX 
0083    89 F0                     MOV         AX,SI 
0085    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0088    8E D9                     MOV         DS,CX 
008A    FF 1D                     CALL        dword ptr [DI] 
008C    89 C7                     MOV         DI,AX 
008E    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0091    85 D2                     TEST        DX,DX 
0093    75 04                     JNE         L$7 
0095    85 C0                     TEST        AX,AX 
0097    74 0B                     JE          L$8 
0099                          L$7:
0099    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
009C    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
009F    9A 00 00 00 00            CALL        strcpy_ 
00A4                          L$8:
00A4    89 FA                     MOV         DX,DI 
00A6    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
00A9    EB 04                     JMP         L$10 
00AB                          L$9:
00AB    31 D2                     XOR         DX,DX 
00AD    31 C0                     XOR         AX,AX 
00AF                          L$10:
00AF    89 56 0A                  MOV         word ptr 0xa[BP],DX 
00B2    89 46 0C                  MOV         word ptr 0xc[BP],AX 
00B5    8A 46 10                  MOV         AL,byte ptr 0x10[BP] 
00B8    84 C0                     TEST        AL,AL 
00BA    74 02                     JE          L$11 
00BC    B0 01                     MOV         AL,0x01 
00BE                          L$11:
00BE    30 E4                     XOR         AH,AH 
00C0    50                        PUSH        AX 
00C1    8A 46 0E                  MOV         AL,byte ptr 0xe[BP] 
00C4    84 C0                     TEST        AL,AL 
00C6    74 02                     JE          L$12 
00C8    B0 01                     MOV         AL,0x01 
00CA                          L$12:
00CA    30 E4                     XOR         AH,AH 
00CC    50                        PUSH        AX 
00CD    FF 76 0C                  PUSH        word ptr 0xc[BP] 
00D0    FF 76 0A                  PUSH        word ptr 0xa[BP] 
00D3    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
00D6    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
00D9    89 F0                     MOV         AX,SI 
00DB    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
00DE    9A 00 00 00 00            CALL        CheckBoxNode::Data far * far Allocator::Alloc<CheckBoxNode::Data far,char const far * far,char const far * far,bool far,bool far >( char const far *, char const far *, bool, bool ) 
00E3    89 EC                     MOV         SP,BP 
00E5    5D                        POP         BP 
00E6    5F                        POP         DI 
00E7    5E                        POP         SI 
00E8    CA 08 00                  RETF        0x0008 

Routine Size: 235 bytes,    Routine Base: CheckBox_TEXT + 0000

00EB                          void far CheckBoxNode::Draw( DrawContext far &, Node far * ):
00EB    56                        PUSH        SI 
00EC    57                        PUSH        DI 
00ED    55                        PUSH        BP 
00EE    89 E5                     MOV         BP,SP 
00F0    83 EC 06                  SUB         SP,0x0006 
00F3    53                        PUSH        BX 
00F4    51                        PUSH        CX 
00F5    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
00F8    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
00FB    85 C0                     TEST        AX,AX 
00FD    75 04                     JNE         L$13 
00FF    85 F6                     TEST        SI,SI 
0101    74 74                     JE          L$16 
0103                          L$13:
0103    8E D8                     MOV         DS,AX 
0105    80 7C 1C 00               CMP         byte ptr 0x1c[SI],0x00 
0109    74 6E                     JE          L$17 
010B    80 7C 1E 00               CMP         byte ptr 0x1e[SI],0x00 
010F    74 35                     JE          L$14 
0111    8E D9                     MOV         DS,CX 
0113    C5 3F                     LDS         DI,dword ptr [BX] 
0115    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
0118    89 5E FC                  MOV         word ptr -0x4[BP],BX 
011B    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
011E    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0121    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
0124    26 FF 74 05               PUSH        word ptr ES:0x5[SI] 
0128    26 FF 74 03               PUSH        word ptr ES:0x3[SI] 
012C    36 FF 36 22 00            PUSH        word ptr SS:DataPack far Assets+0x22 
0131    36 FF 36 20 00            PUSH        word ptr SS:DataPack far Assets+0x20 
0136    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0139    89 F8                     MOV         AX,DI 
013B    8C DA                     MOV         DX,DS 
013D    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0140    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
0143    E9 8F 00                  JMP         L$19 
0146                          L$14:
0146    8E D9                     MOV         DS,CX 
0148    C5 3F                     LDS         DI,dword ptr [BX] 
014A    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
014D    89 5E FA                  MOV         word ptr -0x6[BP],BX 
0150    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
0153    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0156    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
0159    26 FF 74 05               PUSH        word ptr ES:0x5[SI] 
015D    26 FF 74 03               PUSH        word ptr ES:0x3[SI] 
0161    36 FF 36 1E 00            PUSH        word ptr SS:DataPack far Assets+0x1e 
0166    36 FF 36 1C 00            PUSH        word ptr SS:DataPack far Assets+0x1c 
016B                          L$15:
016B    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
016E    89 F8                     MOV         AX,DI 
0170    8C DA                     MOV         DX,DS 
0172    C5 7E FA                  LDS         DI,dword ptr -0x6[BP] 
0175    EB 5E                     JMP         L$19 
0177                          L$16:
0177    EB 5F                     JMP         L$20 
0179                          L$17:
0179    80 7C 1E 00               CMP         byte ptr 0x1e[SI],0x00 
017D    74 27                     JE          L$18 
017F    8E D9                     MOV         DS,CX 
0181    C5 3F                     LDS         DI,dword ptr [BX] 
0183    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
0186    89 5E FA                  MOV         word ptr -0x6[BP],BX 
0189    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
018C    89 46 FC                  MOV         word ptr -0x4[BP],AX 
018F    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
0192    26 FF 74 05               PUSH        word ptr ES:0x5[SI] 
0196    26 FF 74 03               PUSH        word ptr ES:0x3[SI] 
019A    36 FF 36 1A 00            PUSH        word ptr SS:DataPack far Assets+0x1a 
019F    36 FF 36 18 00            PUSH        word ptr SS:DataPack far Assets+0x18 
01A4    EB C5                     JMP         L$15 
01A6                          L$18:
01A6    8E D9                     MOV         DS,CX 
01A8    C5 3F                     LDS         DI,dword ptr [BX] 
01AA    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
01AD    89 5E FA                  MOV         word ptr -0x6[BP],BX 
01B0    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
01B3    89 46 FC                  MOV         word ptr -0x4[BP],AX 
01B6    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
01B9    26 FF 74 05               PUSH        word ptr ES:0x5[SI] 
01BD    26 FF 74 03               PUSH        word ptr ES:0x3[SI] 
01C1    36 FF 36 16 00            PUSH        word ptr SS:DataPack far Assets+0x16 
01C6    36 FF 36 14 00            PUSH        word ptr SS:DataPack far Assets+0x14 
01CB    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
01CE    89 F8                     MOV         AX,DI 
01D0    8C DA                     MOV         DX,DS 
01D2    C5 7E FA                  LDS         DI,dword ptr -0x6[BP] 
01D5                          L$19:
01D5    FF 5D 18                  CALL        dword ptr 0x18[DI] 
01D8                          L$20:
01D8    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
01DD    81 C3 22 1D               ADD         BX,0x1d22 
01E1    8B 87 18 02               MOV         AX,word ptr 0x218[BX] 
01E5    8B 9F 1A 02               MOV         BX,word ptr 0x21a[BX] 
01E9    3B 5E 0C                  CMP         BX,word ptr 0xc[BP] 
01EC    74 03                     JE          L$22 
01EE                          L$21:
01EE    E9 02 03                  JMP         L$40 
01F1                          L$22:
01F1    39 F0                     CMP         AX,SI 
01F3    75 F9                     JNE         L$21 
01F5    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
01FA    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
01FD    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0200    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0203    C5 3F                     LDS         DI,dword ptr [BX] 
0205    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
0208    89 5E FC                  MOV         word ptr -0x4[BP],BX 
020B    8B 5D 0C                  MOV         BX,word ptr 0xc[DI] 
020E    89 5E FA                  MOV         word ptr -0x6[BP],BX 
0211    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0214    C6 46 FF 00               MOV         byte ptr -0x1[BP],0x00 
0218    FF 76 FE                  PUSH        word ptr -0x2[BP] 
021B    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
021E    26 FF 74 07               PUSH        word ptr ES:0x7[SI] 
0222    26 FF 74 05               PUSH        word ptr ES:0x5[SI] 
0226    26 FF 74 03               PUSH        word ptr ES:0x3[SI] 
022A    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
022D    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
0230    89 F8                     MOV         AX,DI 
0232    8C DA                     MOV         DX,DS 
0234    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0237    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
023A    FF 5D 04                  CALL        dword ptr 0x4[DI] 
023D    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0240    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0243    C5 3F                     LDS         DI,dword ptr [BX] 
0245    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
0248    89 5E FC                  MOV         word ptr -0x4[BP],BX 
024B    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
024E    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0251    FF 76 FE                  PUSH        word ptr -0x2[BP] 
0254    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
0257    26 FF 74 07               PUSH        word ptr ES:0x7[SI] 
025B    26 8B 5C 05               MOV         BX,word ptr ES:0x5[SI] 
025F    26 03 5C 09               ADD         BX,word ptr ES:0x9[SI] 
0263    4B                        DEC         BX 
0264    53                        PUSH        BX 
0265    26 FF 74 03               PUSH        word ptr ES:0x3[SI] 
0269    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
026C    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
026F    89 F8                     MOV         AX,DI 
0271    8C DA                     MOV         DX,DS 
0273    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0276    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
0279    FF 5D 04                  CALL        dword ptr 0x4[DI] 
027C    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
027F    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0282    C5 3F                     LDS         DI,dword ptr [BX] 
0284    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
0287    89 5E FC                  MOV         word ptr -0x4[BP],BX 
028A    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
028D    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0290    FF 76 FE                  PUSH        word ptr -0x2[BP] 
0293    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
0296    26 8B 5C 09               MOV         BX,word ptr ES:0x9[SI] 
029A    4B                        DEC         BX 
029B    4B                        DEC         BX 
029C    53                        PUSH        BX 
029D    26 8B 44 05               MOV         AX,word ptr ES:0x5[SI] 
02A1    40                        INC         AX 
02A2    50                        PUSH        AX 
02A3    26 FF 74 03               PUSH        word ptr ES:0x3[SI] 
02A7    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
02AA    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
02AD    89 F8                     MOV         AX,DI 
02AF    8C DA                     MOV         DX,DS 
02B1    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
02B4    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
02B7    FF 5D 08                  CALL        dword ptr 0x8[DI] 
02BA    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
02BD    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
02C0    C5 3F                     LDS         DI,dword ptr [BX] 
02C2    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
02C5    89 5E FA                  MOV         word ptr -0x6[BP],BX 
02C8    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
02CB    89 46 FC                  MOV         word ptr -0x4[BP],AX 
02CE    FF 76 FE                  PUSH        word ptr -0x2[BP] 
02D1    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
02D4    26 8B 44 09               MOV         AX,word ptr ES:0x9[SI] 
02D8    48                        DEC         AX 
02D9    48                        DEC         AX 
02DA    50                        PUSH        AX 
02DB    26 8B 44 05               MOV         AX,word ptr ES:0x5[SI] 
02DF    40                        INC         AX 
02E0    50                        PUSH        AX 
02E1    26 8B 5C 03               MOV         BX,word ptr ES:0x3[SI] 
02E5    26 03 5C 07               ADD         BX,word ptr ES:0x7[SI] 
02E9    4B                        DEC         BX 
02EA    53                        PUSH        BX 
02EB    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
02EE    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
02F1    89 F8                     MOV         AX,DI 
02F3    8C DA                     MOV         DX,DS 
02F5    C5 76 FA                  LDS         SI,dword ptr -0x6[BP] 
02F8    FF 5C 08                  CALL        dword ptr 0x8[SI] 
02FB    E9 F5 01                  JMP         L$40 

Routine Size: 531 bytes,    Routine Base: CheckBox_TEXT + 00EB

02FE                          void far CheckBoxNode::GenerateLayout( Layout far &, Node far * ):
02FE    56                        PUSH        SI 
02FF    57                        PUSH        DI 
0300    55                        PUSH        BP 
0301    89 E5                     MOV         BP,SP 
0303    50                        PUSH        AX 
0304    89 DF                     MOV         DI,BX 
0306    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0309    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
030C    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
030F    80 7F 1C 00               CMP         byte ptr 0x1c[BX],0x00 
0313    74 0C                     JE          L$23 
0315    36 8B 36 1C 00            MOV         SI,word ptr SS:DataPack far Assets+0x1c 
031A    36 8B 0E 1E 00            MOV         CX,word ptr SS:DataPack far Assets+0x1e 
031F    EB 0A                     JMP         L$24 
0321                          L$23:
0321    36 8B 36 14 00            MOV         SI,word ptr SS:DataPack far Assets+0x14 
0326    36 8B 0E 16 00            MOV         CX,word ptr SS:DataPack far Assets+0x16 
032B                          L$24:
032B    89 D8                     MOV         AX,BX 
032D    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0330    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
0335    8E D9                     MOV         DS,CX 
0337    8B 04                     MOV         AX,word ptr [SI] 
0339    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
033C    89 47 07                  MOV         word ptr 0x7[BX],AX 
033F    8E D9                     MOV         DS,CX 
0341    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
0344    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0347    89 47 09                  MOV         word ptr 0x9[BX],AX 
034A    89 C1                     MOV         CX,AX 
034C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
034F    8D 75 14                  LEA         SI,0x14[DI] 
0352    C5 04                     LDS         AX,dword ptr [SI] 
0354    89 C6                     MOV         SI,AX 
0356    8B 14                     MOV         DX,word ptr [SI] 
0358    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
035B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
035E    8B 75 28                  MOV         SI,word ptr 0x28[DI] 
0361    29 CE                     SUB         SI,CX 
0363    01 F0                     ADD         AX,SI 
0365    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0368    89 57 03                  MOV         word ptr 0x3[BX],DX 
036B    89 47 05                  MOV         word ptr 0x5[BX],AX 
036E    FF 77 09                  PUSH        word ptr 0x9[BX] 
0371    FF 77 07                  PUSH        word ptr 0x7[BX] 
0374    8C D9                     MOV         CX,DS 
0376    89 F8                     MOV         AX,DI 
0378    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
037B    9A 00 00 00 00            CALL        void far Layout::ProgressCursor( Node far *, int, int ) 
0380    E9 70 01                  JMP         L$40 

Routine Size: 133 bytes,    Routine Base: CheckBox_TEXT + 02FE

0383                          Node far * far CheckBoxNode::FindPreviousRadioNode( Node far * ):
0383    56                        PUSH        SI 
0384    57                        PUSH        DI 
0385    55                        PUSH        BP 
0386    89 E5                     MOV         BP,SP 
0388    83 EC 08                  SUB         SP,0x0008 
038B    89 C6                     MOV         SI,AX 
038D    89 D7                     MOV         DI,DX 
038F    89 5E FC                  MOV         word ptr -0x4[BP],BX 
0392    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0395    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0398    89 4E FA                  MOV         word ptr -0x6[BP],CX 
039B                          L$25:
039B    0E                        PUSH        CS 
039C    E8 00 00                  CALL        Node far * far CheckBoxNode::FindNextRadioNode( Node far * ) 
039F    89 C3                     MOV         BX,AX 
03A1    89 D1                     MOV         CX,DX 
03A3    3B 4E FE                  CMP         CX,word ptr -0x2[BP] 
03A6    75 05                     JNE         L$26 
03A8    3B 5E FC                  CMP         BX,word ptr -0x4[BP] 
03AB    74 0C                     JE          L$27 
03AD                          L$26:
03AD    89 5E F8                  MOV         word ptr -0x8[BP],BX 
03B0    89 4E FA                  MOV         word ptr -0x6[BP],CX 
03B3    89 F0                     MOV         AX,SI 
03B5    89 FA                     MOV         DX,DI 
03B7    EB E2                     JMP         L$25 
03B9                          L$27:
03B9    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
03BC    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
03BF                          L$28:
03BF    89 EC                     MOV         SP,BP 
03C1    5D                        POP         BP 
03C2    5F                        POP         DI 
03C3    5E                        POP         SI 
03C4    CB                        RETF        

Routine Size: 66 bytes,    Routine Base: CheckBox_TEXT + 0383

03C5                          Node far * far CheckBoxNode::FindNextRadioNode( Node far * ):
03C5    56                        PUSH        SI 
03C6    57                        PUSH        DI 
03C7    55                        PUSH        BP 
03C8    89 E5                     MOV         BP,SP 
03CA    83 EC 08                  SUB         SP,0x0008 
03CD    50                        PUSH        AX 
03CE    52                        PUSH        DX 
03CF    89 DE                     MOV         SI,BX 
03D1    89 CF                     MOV         DI,CX 
03D3    89 D8                     MOV         AX,BX 
03D5    89 CA                     MOV         DX,CX 
03D7    EB 06                     JMP         L$30 
03D9                          L$29:
03D9    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
03DC    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
03DF                          L$30:
03DF    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
03E4    89 46 FC                  MOV         word ptr -0x4[BP],AX 
03E7    89 56 F8                  MOV         word ptr -0x8[BP],DX 
03EA    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
03EE    75 06                     JNE         L$31 
03F0    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
03F4    74 20                     JE          L$32 
03F6                          L$31:
03F6    FF 76 F8                  PUSH        word ptr -0x8[BP] 
03F9    FF 76 FC                  PUSH        word ptr -0x4[BP] 
03FC    89 F3                     MOV         BX,SI 
03FE    89 F9                     MOV         CX,DI 
0400    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0403    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
0406    0E                        PUSH        CS 
0407    E8 00 00                  CALL        bool far CheckBoxNode::IsPartOfRadioSet( Node far *, Node far * ) 
040A    84 C0                     TEST        AL,AL 
040C    74 CB                     JE          L$29 
040E    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0411    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0414    EB A9                     JMP         L$28 
0416                          L$32:
0416    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
041B    8B 97 5A 02               MOV         DX,word ptr 0x25a[BX] 
041F    8B 87 5C 02               MOV         AX,word ptr 0x25c[BX] 
0423    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0426    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0429    EB 11                     JMP         L$34 
042B                          L$33:
042B    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
042E    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0431    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
0436    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0439    89 56 FA                  MOV         word ptr -0x6[BP],DX 
043C                          L$34:
043C    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
0440    75 06                     JNE         L$35 
0442    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
0446    74 2B                     JE          L$37 
0448                          L$35:
0448    3B 7E FA                  CMP         DI,word ptr -0x6[BP] 
044B    75 05                     JNE         L$36 
044D    3B 76 FE                  CMP         SI,word ptr -0x2[BP] 
0450    74 21                     JE          L$37 
0452                          L$36:
0452    FF 76 FA                  PUSH        word ptr -0x6[BP] 
0455    FF 76 FE                  PUSH        word ptr -0x2[BP] 
0458    89 F3                     MOV         BX,SI 
045A    89 F9                     MOV         CX,DI 
045C    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
045F    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
0462    0E                        PUSH        CS 
0463    E8 00 00                  CALL        bool far CheckBoxNode::IsPartOfRadioSet( Node far *, Node far * ) 
0466    84 C0                     TEST        AL,AL 
0468    74 C1                     JE          L$33 
046A    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
046D    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0470    E9 4C FF                  JMP         L$28 
0473                          L$37:
0473    89 F0                     MOV         AX,SI 
0475    89 FA                     MOV         DX,DI 
0477    E9 45 FF                  JMP         L$28 

Routine Size: 181 bytes,    Routine Base: CheckBox_TEXT + 03C5

047A                          bool far CheckBoxNode::IsPartOfRadioSet( Node far *, Node far * ):
047A    56                        PUSH        SI 
047B    57                        PUSH        DI 
047C    55                        PUSH        BP 
047D    89 E5                     MOV         BP,SP 
047F    50                        PUSH        AX 
0480    50                        PUSH        AX 
0481    89 DF                     MOV         DI,BX 
0483    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0486    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
0489    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
048C    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
048F    24 7F                     AND         AL,0x7f 
0491    34 C0                     XOR         AL,0xc0 
0493    04 40                     ADD         AL,0x40 
0495    3C 14                     CMP         AL,0x14 
0497    75 58                     JNE         L$39 
0499    BB 0A 00                  MOV         BX,0x000a 
049C    89 F8                     MOV         AX,DI 
049E    89 CA                     MOV         DX,CX 
04A0    9A 00 00 00 00            CALL        Node far * far Node::FindParentOfType( Node::Type ) 
04A5    89 46 FC                  MOV         word ptr -0x4[BP],AX 
04A8    89 D1                     MOV         CX,DX 
04AA    BB 0A 00                  MOV         BX,0x000a 
04AD    89 F0                     MOV         AX,SI 
04AF    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
04B2    9A 00 00 00 00            CALL        Node far * far Node::FindParentOfType( Node::Type ) 
04B7    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
04BA    80 7C 1C 00               CMP         byte ptr 0x1c[SI],0x00 
04BE    74 31                     JE          L$39 
04C0    39 D1                     CMP         CX,DX 
04C2    75 2D                     JNE         L$39 
04C4    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
04C7    75 28                     JNE         L$39 
04C9    8B 54 14                  MOV         DX,word ptr 0x14[SI] 
04CC    8B 44 16                  MOV         AX,word ptr 0x16[SI] 
04CF    85 C0                     TEST        AX,AX 
04D1    75 04                     JNE         L$38 
04D3    85 D2                     TEST        DX,DX 
04D5    74 1A                     JE          L$39 
04D7                          L$38:
04D7    89 D3                     MOV         BX,DX 
04D9    89 C1                     MOV         CX,AX 
04DB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04DE    8B 45 14                  MOV         AX,word ptr 0x14[DI] 
04E1    8B 55 16                  MOV         DX,word ptr 0x16[DI] 
04E4    9A 00 00 00 00            CALL        strcmp_ 
04E9    85 C0                     TEST        AX,AX 
04EB    75 04                     JNE         L$39 
04ED    B0 01                     MOV         AL,0x01 
04EF    EB 02                     JMP         L$40 
04F1                          L$39:
04F1    30 C0                     XOR         AL,AL 
04F3                          L$40:
04F3    89 EC                     MOV         SP,BP 
04F5    5D                        POP         BP 
04F6    5F                        POP         DI 
04F7    5E                        POP         SI 
04F8    CA 04 00                  RETF        0x0004 

Routine Size: 129 bytes,    Routine Base: CheckBox_TEXT + 047A

04FB                          bool far CheckBoxNode::HandleEvent( Node far *, Event const far & ):
04FB    56                        PUSH        SI 
04FC    57                        PUSH        DI 
04FD    55                        PUSH        BP 
04FE    89 E5                     MOV         BP,SP 
0500    83 EC 16                  SUB         SP,0x0016 
0503    89 C7                     MOV         DI,AX 
0505    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0508    89 DE                     MOV         SI,BX 
050A    89 4E EA                  MOV         word ptr -0x16[BP],CX 
050D    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
0510    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
0514    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
0519    89 56 F0                  MOV         word ptr -0x10[BP],DX 
051C    05 22 1D                  ADD         AX,0x1d22 
051F    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0522    89 5E F2                  MOV         word ptr -0xe[BP],BX 
0525    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
0528    89 46 F4                  MOV         word ptr -0xc[BP],AX 
052B    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
052E    89 CB                     MOV         BX,CX 
0530    8A 47 04                  MOV         AL,byte ptr 0x4[BX] 
0533    3C 03                     CMP         AL,0x03 
0535    72 49                     JB          L$43 
0537    76 4A                     JBE         L$44 
0539    3C 05                     CMP         AL,0x05 
053B    74 49                     JE          L$45 
053D    3C 04                     CMP         AL,0x04 
053F    75 B0                     JNE         L$39 
0541    E9 BA 00                  JMP         L$55 
0544                          L$41:
0544    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
0547    80 7C 1C 00               CMP         byte ptr 0x1c[SI],0x00 
054B    74 3C                     JE          L$46 
054D    80 7C 1E 00               CMP         byte ptr 0x1e[SI],0x00 
0551    75 38                     JNE         L$47 
0553    C6 44 1E 01               MOV         byte ptr 0x1e[SI],0x01 
0557    8B 54 14                  MOV         DX,word ptr 0x14[SI] 
055A    8B 44 16                  MOV         AX,word ptr 0x16[SI] 
055D    85 C0                     TEST        AX,AX 
055F    75 04                     JNE         L$42 
0561    85 D2                     TEST        DX,DX 
0563    74 26                     JE          L$47 
0565                          L$42:
0565    BB 0A 00                  MOV         BX,0x000a 
0568    89 F0                     MOV         AX,SI 
056A    8C DA                     MOV         DX,DS 
056C    9A 00 00 00 00            CALL        Node far * far Node::FindParentOfType( Node::Type ) 
0571    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
0576    8B 87 5A 02               MOV         AX,word ptr 0x25a[BX] 
057A    8B 97 5C 02               MOV         DX,word ptr 0x25c[BX] 
057E    EB 18                     JMP         L$49 
0580                          L$43:
0580    E9 FD 01                  JMP         L$84 
0583                          L$44:
0583    E9 1D 01                  JMP         L$65 
0586                          L$45:
0586    E9 10 01                  JMP         L$64 
0589                          L$46:
0589    EB 54                     JMP         L$52 
058B                          L$47:
058B    EB 60                     JMP         L$54 
058D                          L$48:
058D    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0590    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0593    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
0598                          L$49:
0598    89 46 FA                  MOV         word ptr -0x6[BP],AX 
059B    89 56 FC                  MOV         word ptr -0x4[BP],DX 
059E    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
05A2    75 06                     JNE         L$50 
05A4    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
05A8    74 43                     JE          L$54 
05AA                          L$50:
05AA    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
05AD    3B 46 EA                  CMP         AX,word ptr -0x16[BP] 
05B0    75 05                     JNE         L$51 
05B2    3B 76 FA                  CMP         SI,word ptr -0x6[BP] 
05B5    74 D6                     JE          L$48 
05B7                          L$51:
05B7    50                        PUSH        AX 
05B8    FF 76 FA                  PUSH        word ptr -0x6[BP] 
05BB    89 F3                     MOV         BX,SI 
05BD    8B 4E EA                  MOV         CX,word ptr -0x16[BP] 
05C0    89 F8                     MOV         AX,DI 
05C2    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
05C5    0E                        PUSH        CS 
05C6    E8 00 00                  CALL        bool far CheckBoxNode::IsPartOfRadioSet( Node far *, Node far * ) 
05C9    84 C0                     TEST        AL,AL 
05CB    74 C0                     JE          L$48 
05CD    C5 5E FA                  LDS         BX,dword ptr -0x6[BP] 
05D0    C6 47 1E 00               MOV         byte ptr 0x1e[BX],0x00 
05D4    89 D8                     MOV         AX,BX 
05D6    8C DA                     MOV         DX,DS 
05D8    9A 00 00 00 00            CALL        void far Node::Redraw() 
05DD    EB AE                     JMP         L$48 
05DF                          L$52:
05DF    80 7C 1E 00               CMP         byte ptr 0x1e[SI],0x00 
05E3    75 02                     JNE         L$53 
05E5    B0 01                     MOV         AL,0x01 
05E7                          L$53:
05E7    C5 5E F2                  LDS         BX,dword ptr -0xe[BP] 
05EA    88 47 1E                  MOV         byte ptr 0x1e[BX],AL 
05ED                          L$54:
05ED    89 F0                     MOV         AX,SI 
05EF    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
05F2    9A 00 00 00 00            CALL        void far Node::Redraw() 
05F7    31 DB                     XOR         BX,BX 
05F9    31 C9                     XOR         CX,CX 
05FB    E9 F4 00                  JMP         L$70 
05FE                          L$55:
05FE    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
0601    80 7C 1C 00               CMP         byte ptr 0x1c[SI],0x00 
0605    74 07                     JE          L$56 
0607    8A 44 1E                  MOV         AL,byte ptr 0x1e[SI] 
060A    84 C0                     TEST        AL,AL 
060C    74 02                     JE          L$57 
060E                          L$56:
060E    B0 01                     MOV         AL,0x01 
0610                          L$57:
0610    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0613    84 C0                     TEST        AL,AL 
0615    75 5D                     JNE         L$61 
0617    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
061B    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
0620    8B 97 5A 02               MOV         DX,word ptr 0x25a[BX] 
0624    8B 87 5C 02               MOV         AX,word ptr 0x25c[BX] 
0628    89 56 F6                  MOV         word ptr -0xa[BP],DX 
062B    89 46 EC                  MOV         word ptr -0x14[BP],AX 
062E    EB 11                     JMP         L$59 
0630                          L$58:
0630    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0633    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
0636    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
063B    89 46 F6                  MOV         word ptr -0xa[BP],AX 
063E    89 56 EC                  MOV         word ptr -0x14[BP],DX 
0641                          L$59:
0641    83 7E EC 00               CMP         word ptr -0x14[BP],0x0000 
0645    75 06                     JNE         L$60 
0647    83 7E F6 00               CMP         word ptr -0xa[BP],0x0000 
064B    74 27                     JE          L$61 
064D                          L$60:
064D    FF 76 EC                  PUSH        word ptr -0x14[BP] 
0650    FF 76 F6                  PUSH        word ptr -0xa[BP] 
0653    89 F3                     MOV         BX,SI 
0655    8B 4E EA                  MOV         CX,word ptr -0x16[BP] 
0658    89 F8                     MOV         AX,DI 
065A    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
065D    0E                        PUSH        CS 
065E    E8 00 00                  CALL        bool far CheckBoxNode::IsPartOfRadioSet( Node far *, Node far * ) 
0661    84 C0                     TEST        AL,AL 
0663    74 CB                     JE          L$58 
0665    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
0668    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
066B    80 7F 1E 00               CMP         byte ptr 0x1e[BX],0x00 
066F    74 BF                     JE          L$58 
0671    E9 7D FE                  JMP         L$39 
0674                          L$61:
0674    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
0678    75 03                     JNE         L$62 
067A    E9 74 FE                  JMP         L$39 
067D                          L$62:
067D    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0682    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
0685                          L$63:
0685    30 E4                     XOR         AH,AH 
0687    50                        PUSH        AX 
0688    89 F3                     MOV         BX,SI 
068A    8B 4E EA                  MOV         CX,word ptr -0x16[BP] 
068D    89 F8                     MOV         AX,DI 
068F    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0692    0E                        PUSH        CS 
0693    E8 00 00                  CALL        void far CheckBoxNode::DrawHighlight( Node far *, char unsigned ) 
0696    E9 8E 00                  JMP         L$75 
0699                          L$64:
0699    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
069E    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
06A1    EB E2                     JMP         L$63 
06A3                          L$65:
06A3    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
06A6    80 7C 1C 00               CMP         byte ptr 0x1c[SI],0x00 
06AA    75 63                     JNE         L$72 
06AC    E9 C3 00                  JMP         L$83 
06AF                          L$66:
06AF    89 F3                     MOV         BX,SI 
06B1    8B 4E EA                  MOV         CX,word ptr -0x16[BP] 
06B4    89 F8                     MOV         AX,DI 
06B6    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
06B9    0E                        PUSH        CS 
06BA    E8 00 00                  CALL        Node far * far CheckBoxNode::FindPreviousRadioNode( Node far * ) 
06BD                          L$67:
06BD    89 C3                     MOV         BX,AX 
06BF    89 D1                     MOV         CX,DX 
06C1    85 D2                     TEST        DX,DX 
06C3    75 04                     JNE         L$68 
06C5    85 C0                     TEST        AX,AX 
06C7    74 5E                     JE          L$75 
06C9                          L$68:
06C9    3B 56 EA                  CMP         DX,word ptr -0x16[BP] 
06CC    75 04                     JNE         L$69 
06CE    39 F0                     CMP         AX,SI 
06D0    74 55                     JE          L$75 
06D2                          L$69:
06D2    C5 7E F2                  LDS         DI,dword ptr -0xe[BP] 
06D5    C6 45 1E 00               MOV         byte ptr 0x1e[DI],0x00 
06D9    8E DA                     MOV         DS,DX 
06DB    C6 47 1E 01               MOV         byte ptr 0x1e[BX],0x01 
06DF    89 F0                     MOV         AX,SI 
06E1    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
06E4    9A 00 00 00 00            CALL        void far Node::Redraw() 
06E9    89 D8                     MOV         AX,BX 
06EB    89 CA                     MOV         DX,CX 
06ED    9A 00 00 00 00            CALL        void far Node::Redraw() 
06F2                          L$70:
06F2    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
06F5    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
06F8    9A 00 00 00 00            CALL        bool far AppInterface::FocusNode( Node far * ) 
06FD    EB 28                     JMP         L$75 
06FF                          L$71:
06FF    89 F3                     MOV         BX,SI 
0701    8B 4E EA                  MOV         CX,word ptr -0x16[BP] 
0704    89 F8                     MOV         AX,DI 
0706    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0709    0E                        PUSH        CS 
070A    E8 00 00                  CALL        Node far * far CheckBoxNode::FindNextRadioNode( Node far * ) 
070D    EB AE                     JMP         L$67 
070F                          L$72:
070F    EB 1B                     JMP         L$76 
0711                          L$73:
0711    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
0714    80 7C 1E 00               CMP         byte ptr 0x1e[SI],0x00 
0718    75 0D                     JNE         L$75 
071A    C6 44 1E 01               MOV         byte ptr 0x1e[SI],0x01 
071E    89 F0                     MOV         AX,SI 
0720    8C DA                     MOV         DX,DS 
0722                          L$74:
0722    9A 00 00 00 00            CALL        void far Node::Redraw() 
0727                          L$75:
0727    B0 01                     MOV         AL,0x01 
0729    E9 C7 FD                  JMP         L$40 
072C                          L$76:
072C    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
072F    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0732    3D 00 4B                  CMP         AX,0x4b00 
0735    72 12                     JB          L$79 
0737    77 03                     JA          L$78 
0739                          L$77:
0739    E9 73 FF                  JMP         L$66 
073C                          L$78:
073C    3D 00 50                  CMP         AX,0x5000 
073F    74 BE                     JE          L$71 
0741    3D 00 4D                  CMP         AX,0x4d00 
0744    74 B9                     JE          L$71 
0746    E9 A8 FD                  JMP         L$39 
0749                          L$79:
0749    3D 00 48                  CMP         AX,0x4800 
074C    74 EB                     JE          L$77 
074E    3D 20 00                  CMP         AX,0x0020 
0751    74 BE                     JE          L$73 
0753    E9 9B FD                  JMP         L$39 
0756                          L$80:
0756    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
0759    80 7C 1E 00               CMP         byte ptr 0x1e[SI],0x00 
075D    75 04                     JNE         L$81 
075F    B0 01                     MOV         AL,0x01 
0761    EB 02                     JMP         L$82 
0763                          L$81:
0763    30 C0                     XOR         AL,AL 
0765                          L$82:
0765    C5 5E F2                  LDS         BX,dword ptr -0xe[BP] 
0768    88 47 1E                  MOV         byte ptr 0x1e[BX],AL 
076B    89 F0                     MOV         AX,SI 
076D    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
0770    EB B0                     JMP         L$74 
0772                          L$83:
0772    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0775    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0778    3D 20 00                  CMP         AX,0x0020 
077B    74 D9                     JE          L$80 
077D    E9 71 FD                  JMP         L$39 
0780                          L$84:
0780    84 C0                     TEST        AL,AL 
0782    75 03                     JNE         L$85 
0784    E9 BD FD                  JMP         L$41 
0787                          L$85:
0787    E9 67 FD                  JMP         L$39 

Routine Size: 655 bytes,    Routine Base: CheckBox_TEXT + 04FB

078A                          void far CheckBoxNode::DrawHighlight( Node far *, char unsigned ):
078A    56                        PUSH        SI 
078B    57                        PUSH        DI 
078C    55                        PUSH        BP 
078D    89 E5                     MOV         BP,SP 
078F    83 EC 14                  SUB         SP,0x0014 
0792    89 DE                     MOV         SI,BX 
0794    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0797    51                        PUSH        CX 
0798    53                        PUSH        BX 
0799    36 8B 1E 00 00            MOV         BX,word ptr SS:App far * far App::app 
079E    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
07A3    8D 87 E0 02               LEA         AX,0x2e0[BX] 
07A7    8C D1                     MOV         CX,SS 
07A9    8D 5E EC                  LEA         BX,-0x14[BP] 
07AC    9A 00 00 00 00            CALL        void far PageRenderer::GenerateDrawContext( DrawContext far &, Node far * ) 
07B1    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
07B6    C4 3F                     LES         DI,dword ptr [BX] 
07B8    89 D8                     MOV         AX,BX 
07BA    8C DA                     MOV         DX,DS 
07BC    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
07C0    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
07C3    C4 7F 0A                  LES         DI,dword ptr 0xa[BX] 
07C6    8A 56 0A                  MOV         DL,byte ptr 0xa[BP] 
07C9    88 56 FC                  MOV         byte ptr -0x4[BP],DL 
07CC    C6 46 FD 00               MOV         byte ptr -0x3[BP],0x00 
07D0    FF 76 FC                  PUSH        word ptr -0x4[BP] 
07D3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
07D6    FF 74 07                  PUSH        word ptr 0x7[SI] 
07D9    FF 74 05                  PUSH        word ptr 0x5[SI] 
07DC    FF 74 03                  PUSH        word ptr 0x3[SI] 
07DF    8C D1                     MOV         CX,SS 
07E1    8D 5E EC                  LEA         BX,-0x14[BP] 
07E4    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
07E7    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
07EA    26 FF 5D 04               CALL        dword ptr ES:0x4[DI] 
07EE    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
07F1    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
07F4    FF 76 FC                  PUSH        word ptr -0x4[BP] 
07F7    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
07FA    26 FF 74 07               PUSH        word ptr ES:0x7[SI] 
07FE    26 8B 54 05               MOV         DX,word ptr ES:0x5[SI] 
0802    26 03 54 09               ADD         DX,word ptr ES:0x9[SI] 
0806    4A                        DEC         DX 
0807    52                        PUSH        DX 
0808    26 FF 74 03               PUSH        word ptr ES:0x3[SI] 
080C    8C D1                     MOV         CX,SS 
080E    8D 5E EC                  LEA         BX,-0x14[BP] 
0811    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
0814    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
0817    FF 5D 04                  CALL        dword ptr 0x4[DI] 
081A    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
081D    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
0820    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0823    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0826    26 8B 54 09               MOV         DX,word ptr ES:0x9[SI] 
082A    4A                        DEC         DX 
082B    4A                        DEC         DX 
082C    52                        PUSH        DX 
082D    26 8B 54 05               MOV         DX,word ptr ES:0x5[SI] 
0831    42                        INC         DX 
0832    52                        PUSH        DX 
0833    26 FF 74 03               PUSH        word ptr ES:0x3[SI] 
0837    8C D1                     MOV         CX,SS 
0839    8D 5E EC                  LEA         BX,-0x14[BP] 
083C    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
083F    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
0842    FF 5D 08                  CALL        dword ptr 0x8[DI] 
0845    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
0848    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
084B    FF 76 FC                  PUSH        word ptr -0x4[BP] 
084E    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0851    26 8B 54 09               MOV         DX,word ptr ES:0x9[SI] 
0855    4A                        DEC         DX 
0856    4A                        DEC         DX 
0857    52                        PUSH        DX 
0858    26 8B 54 05               MOV         DX,word ptr ES:0x5[SI] 
085C    42                        INC         DX 
085D    52                        PUSH        DX 
085E    26 8B 54 03               MOV         DX,word ptr ES:0x3[SI] 
0862    26 03 54 07               ADD         DX,word ptr ES:0x7[SI] 
0866    4A                        DEC         DX 
0867    52                        PUSH        DX 
0868    8C D1                     MOV         CX,SS 
086A    8D 5E EC                  LEA         BX,-0x14[BP] 
086D    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
0870    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
0873    FF 5D 08                  CALL        dword ptr 0x8[DI] 
0876    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
087B    C4 37                     LES         SI,dword ptr [BX] 
087D    89 D8                     MOV         AX,BX 
087F    8C DA                     MOV         DX,DS 
0881    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
0885    89 EC                     MOV         SP,BP 
0887    5D                        POP         BP 
0888    5F                        POP         DI 
0889    5E                        POP         SI 
088A    CA 02 00                  RETF        0x0002 

Routine Size: 259 bytes,    Routine Base: CheckBox_TEXT + 078A

No disassembly errors

List of external references

SYMBOL
-------
App far * far App::app	01DB 0419 0512 0517 0574 061E 079C 07A1 
bool far AppInterface::FocusNode( Node far * )
			06F9 
bool far CheckBoxNode::IsPartOfRadioSet( Node far *, Node far * )
			0408 0464 05C7 065F 
CheckBoxNode::Data far * far Allocator::Alloc<CheckBoxNode::Data far,char const far * far,char const far * far,bool far,bool far >( char const far *, char const far *, bool, bool )
			00DF 
DataPack far Assets	012F 0134 0164 0169 019D 01A2 01C4 01C9 0318 031D 0324 0329 
Font far * far Node::GetStyleFont()
			0331 
InputDriver far * far Platform::input
			07B4 0879 
Node far * far CheckBoxNode::FindNextRadioNode( Node far * )
			039D 070B 
Node far * far CheckBoxNode::FindPreviousRadioNode( Node far * )
			06BB 
Node far * far Node::FindParentOfType( Node::Type )
			04A1 04B3 056D 
Node far * far Node::GetNextInTree()
			03E0 0432 0594 0637 
strcmp_			04E5 
strcpy_			004C 00A0 
strlen_			0028 007C 
VideoDriver far * far Platform::video
			01F8 0680 069C 
void far CheckBoxNode::DrawHighlight( Node far *, char unsigned )
			0694 
void far Layout::ProgressCursor( Node far *, int, int )
			037C 
void far Node::Redraw()	05D9 05F3 06E5 06EE 0723 
void far PageRenderer::GenerateDrawContext( DrawContext far &, Node far * )
			07AD 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000000 bytes

BSS Size: 0 bytes

Segment: CheckBox_DATA1 PARA USE16 00000000 bytes

File contains no line numbers.
Comdat: CheckBoxNode::Data far * far Allocator::Alloc<CheckBoxNode::Data far,char const far * far,char const far * far,bool far,bool far >( char const far *, char const far *, bool, bool ) SEGMENT ANY 'CheckBox_TEXT' 000000B0 bytes
0000                          CheckBoxNode::Data far * far Allocator::Alloc<CheckBoxNode::Data far,char const far * far,char const far * far,bool far,bool far >( char const far *, char const far *, bool, bool ):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    55                        PUSH        BP 
0003    89 E5                     MOV         BP,SP 
0005    83 EC 08                  SUB         SP,0x0008 
0008    89 C6                     MOV         SI,AX 
000A    8E DA                     MOV         DS,DX 
000C    89 5E FA                  MOV         word ptr -0x6[BP],BX 
000F    89 4E F8                  MOV         word ptr -0x8[BP],CX 
0012    C4 3C                     LES         DI,dword ptr [SI] 
0014    BB 20 00                  MOV         BX,0x0020 
0017    26 FF 1D                  CALL        dword ptr ES:[DI] 
001A    85 D2                     TEST        DX,DX 
001C    75 04                     JNE         L$86 
001E    85 C0                     TEST        AX,AX 
0020    74 2D                     JE          L$89 
0022                          L$86:
0022    89 C3                     MOV         BX,AX 
0024    89 D1                     MOV         CX,DX 
0026    B8 20 00                  MOV         AX,0x0020 
0029    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
002E    89 C6                     MOV         SI,AX 
0030    89 D1                     MOV         CX,DX 
0032    85 D2                     TEST        DX,DX 
0034    75 04                     JNE         L$87 
0036    85 C0                     TEST        AX,AX 
0038    74 6E                     JE          L$95 
003A                          L$87:
003A    8A 46 10                  MOV         AL,byte ptr 0x10[BP] 
003D    84 C0                     TEST        AL,AL 
003F    74 02                     JE          L$88 
0041    B0 01                     MOV         AL,0x01 
0043                          L$88:
0043    80 7E 0E 00               CMP         byte ptr 0xe[BP],0x00 
0047    74 08                     JE          L$90 
0049    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
004D    EB 06                     JMP         L$91 
004F                          L$89:
004F    EB 53                     JMP         L$94 
0051                          L$90:
0051    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
0055                          L$91:
0055    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
0058    BB 14 00                  MOV         BX,0x0014 
005B    89 F0                     MOV         AX,SI 
005D    89 CA                     MOV         DX,CX 
005F    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
0064    89 C3                     MOV         BX,AX 
0066    8E DA                     MOV         DS,DX 
0068    89 C6                     MOV         SI,AX 
006A    8E C2                     MOV         ES,DX 
006C    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
006F    89 47 14                  MOV         word ptr 0x14[BX],AX 
0072    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0075    89 47 16                  MOV         word ptr 0x16[BX],AX 
0078    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
007B    89 47 18                  MOV         word ptr 0x18[BX],AX 
007E    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0081    89 47 1A                  MOV         word ptr 0x1a[BX],AX 
0084    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0087    84 C0                     TEST        AL,AL 
0089    74 02                     JE          L$92 
008B    B0 01                     MOV         AL,0x01 
008D                          L$92:
008D    26 88 44 1C               MOV         byte ptr ES:0x1c[SI],AL 
0091    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
0094    84 C0                     TEST        AL,AL 
0096    74 02                     JE          L$93 
0098    B0 01                     MOV         AL,0x01 
009A                          L$93:
009A    26 88 44 1E               MOV         byte ptr ES:0x1e[SI],AL 
009E    89 F0                     MOV         AX,SI 
00A0    8C C2                     MOV         DX,ES 
00A2    EB 04                     JMP         L$95 
00A4                          L$94:
00A4    31 C0                     XOR         AX,AX 
00A6    31 D2                     XOR         DX,DX 
00A8                          L$95:
00A8    89 EC                     MOV         SP,BP 
00AA    5D                        POP         BP 
00AB    5F                        POP         DI 
00AC    5E                        POP         SI 
00AD    CA 08 00                  RETF        0x0008 

Routine Size: 176 bytes,    Routine Base: W?Alloc$::1f$Data$:CheckBoxNode$$1fpfxa1fpfxa1fq1fq:Allocator$f(pfxapfxaqq)pf$1:2$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far Node::Node( Node::Type )
			0060 
void far * far operator new( int unsigned, void far * )
			002A 

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'CheckBox_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$96 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$97 
0018                          L$96:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$98 
0026                          L$97:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$98:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'CheckBox_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$99 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$100 
0018                          L$99:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$101 
0026                          L$100:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$101:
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
bool far CheckBoxNode::HandleEvent( Node far *, Event const far & )
			CheckBox_TEXT		000004FB
bool far CheckBoxNode::IsPartOfRadioSet( Node far *, Node far * )
			CheckBox_TEXT		0000047A
CheckBoxNode::Data far * far CheckBoxNode::Construct( Allocator far &, char const far *, char const far *, bool, bool )
			CheckBox_TEXT		00000000
Node far * far CheckBoxNode::FindNextRadioNode( Node far * )
			CheckBox_TEXT		000003C5
Node far * far CheckBoxNode::FindPreviousRadioNode( Node far * )
			CheckBox_TEXT		00000383
void far CheckBoxNode::Draw( DrawContext far &, Node far * )
			CheckBox_TEXT		000000EB
void far CheckBoxNode::DrawHighlight( Node far *, char unsigned )
			CheckBox_TEXT		0000078A
void far CheckBoxNode::GenerateLayout( Layout far &, Node far * )
			CheckBox_TEXT		000002FE
