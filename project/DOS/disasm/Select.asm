Module: F:\DOS\MICROWEB\dev\src\Nodes\Select.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Select_TEXT BYTE USE16 00000ECC bytes
0000                          SelectNode::Data far * far SelectNode::Construct( Allocator far &, char const far * ):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    55                        PUSH        BP 
0003    89 E5                     MOV         BP,SP 
0005    83 EC 08                  SUB         SP,0x0008 
0008    89 C6                     MOV         SI,AX 
000A    89 56 FE                  MOV         word ptr -0x2[BP],DX 
000D    89 5E FC                  MOV         word ptr -0x4[BP],BX 
0010    8E DA                     MOV         DS,DX 
0012    8B 3C                     MOV         DI,word ptr [SI] 
0014    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
0017    89 46 F8                  MOV         word ptr -0x8[BP],AX 
001A    89 D8                     MOV         AX,BX 
001C    89 CA                     MOV         DX,CX 
001E    9A 00 00 00 00            CALL        strlen_ 
0023    89 C3                     MOV         BX,AX 
0025    43                        INC         BX 
0026    89 F0                     MOV         AX,SI 
0028    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
002B    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
002E    FF 1D                     CALL        dword ptr [DI] 
0030    89 C7                     MOV         DI,AX 
0032    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0035    85 D2                     TEST        DX,DX 
0037    75 04                     JNE         L$1 
0039    85 C0                     TEST        AX,AX 
003B    74 08                     JE          L$2 
003D                          L$1:
003D    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0040    9A 00 00 00 00            CALL        strcpy_ 
0045                          L$2:
0045    89 FB                     MOV         BX,DI 
0047    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
004A    89 F0                     MOV         AX,SI 
004C    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
004F    9A 00 00 00 00            CALL        SelectNode::Data far * far Allocator::Alloc<SelectNode::Data far,char far * far >( char far * ) 
0054                          L$3:
0054    89 EC                     MOV         SP,BP 
0056    5D                        POP         BP 
0057    5F                        POP         DI 
0058    5E                        POP         SI 
0059    CB                        RETF        

Routine Size: 90 bytes,    Routine Base: Select_TEXT + 0000

005A                          void far SelectNode::ApplyStyle( Node far * ):
005A    56                        PUSH        SI 
005B    57                        PUSH        DI 
005C    55                        PUSH        BP 
005D    89 E5                     MOV         BP,SP 
005F    83 EC 06                  SUB         SP,0x0006 
0062    53                        PUSH        BX 
0063    51                        PUSH        CX 
0064    89 D8                     MOV         AX,BX 
0066    89 CA                     MOV         DX,CX 
0068    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
006D    16                        PUSH        SS 
006E    07                        POP         ES 
006F    8D 7E FA                  LEA         DI,-0x6[BP] 
0072    8E DA                     MOV         DS,DX 
0074    89 C6                     MOV         SI,AX 
0076    A5                        MOVSW       
0077    A5                        MOVSW       
0078    A4                        MOVSB       
0079    80 66 FA 00               AND         byte ptr -0x6[BP],0x00 
007D    C6 46 FB 01               MOV         byte ptr -0x5[BP],0x01 
0081    8C D1                     MOV         CX,SS 
0083    8D 5E FA                  LEA         BX,-0x6[BP] 
0086    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0089    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
008C    9A 00 00 00 00            CALL        void far Node::SetStyle( ElementStyle const far & ) 
0091    EB C1                     JMP         L$3 

Routine Size: 57 bytes,    Routine Base: Select_TEXT + 005A

0093                          void far SelectNode::Draw( DrawContext far &, Node far * ):
0093    56                        PUSH        SI 
0094    57                        PUSH        DI 
0095    55                        PUSH        BP 
0096    89 E5                     MOV         BP,SP 
0098    83 EC 14                  SUB         SP,0x0014 
009B    50                        PUSH        AX 
009C    52                        PUSH        DX 
009D    53                        PUSH        BX 
009E    51                        PUSH        CX 
009F    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
00A2    89 F0                     MOV         AX,SI 
00A4    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
00A7    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
00AC    89 46 F6                  MOV         word ptr -0xa[BP],AX 
00AF    89 56 F8                  MOV         word ptr -0x8[BP],DX 
00B2    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
00B7    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
00BA    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
00BD    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
00C0    8A 4F 08                  MOV         CL,byte ptr 0x8[BX] 
00C3    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
00C6    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
00C9    8B 17                     MOV         DX,word ptr [BX] 
00CB    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
00CE    89 46 EC                  MOV         word ptr -0x14[BP],AX 
00D1    8E D8                     MOV         DS,AX 
00D3    89 D3                     MOV         BX,DX 
00D5    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
00D8    88 C8                     MOV         AL,CL 
00DA    30 E4                     XOR         AH,AH 
00DC    50                        PUSH        AX 
00DD    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
00E0    26 8B 44 09               MOV         AX,word ptr ES:0x9[SI] 
00E4    48                        DEC         AX 
00E5    48                        DEC         AX 
00E6    50                        PUSH        AX 
00E7    26 8B 44 07               MOV         AX,word ptr ES:0x7[SI] 
00EB    48                        DEC         AX 
00EC    48                        DEC         AX 
00ED    50                        PUSH        AX 
00EE    26 8B 44 05               MOV         AX,word ptr ES:0x5[SI] 
00F2    40                        INC         AX 
00F3    50                        PUSH        AX 
00F4    26 8B 44 03               MOV         AX,word ptr ES:0x3[SI] 
00F8    40                        INC         AX 
00F9    50                        PUSH        AX 
00FA    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
00FD    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
0100    89 D0                     MOV         AX,DX 
0102    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
0105    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
0108    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
010B    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
010E    C5 3F                     LDS         DI,dword ptr [BX] 
0110    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
0113    89 5E F2                  MOV         word ptr -0xe[BP],BX 
0116    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
0119    89 46 F0                  MOV         word ptr -0x10[BP],AX 
011C    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
011F    88 46 FA                  MOV         byte ptr -0x6[BP],AL 
0122    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
0126    FF 76 FA                  PUSH        word ptr -0x6[BP] 
0129    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
012C    26 8B 44 07               MOV         AX,word ptr ES:0x7[SI] 
0130    48                        DEC         AX 
0131    48                        DEC         AX 
0132    50                        PUSH        AX 
0133    26 FF 74 05               PUSH        word ptr ES:0x5[SI] 
0137    26 8B 44 03               MOV         AX,word ptr ES:0x3[SI] 
013B    40                        INC         AX 
013C    50                        PUSH        AX 
013D    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
0140    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
0143    89 F8                     MOV         AX,DI 
0145    8C DA                     MOV         DX,DS 
0147    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
014A    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
014D    FF 5D 04                  CALL        dword ptr 0x4[DI] 
0150    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
0153    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
0156    C5 3F                     LDS         DI,dword ptr [BX] 
0158    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
015B    89 5E F2                  MOV         word ptr -0xe[BP],BX 
015E    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
0161    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0164    FF 76 FA                  PUSH        word ptr -0x6[BP] 
0167    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
016A    26 8B 44 07               MOV         AX,word ptr ES:0x7[SI] 
016E    48                        DEC         AX 
016F    48                        DEC         AX 
0170    50                        PUSH        AX 
0171    26 8B 44 05               MOV         AX,word ptr ES:0x5[SI] 
0175    26 03 44 09               ADD         AX,word ptr ES:0x9[SI] 
0179    48                        DEC         AX 
017A    50                        PUSH        AX 
017B    26 8B 44 03               MOV         AX,word ptr ES:0x3[SI] 
017F    40                        INC         AX 
0180    50                        PUSH        AX 
0181    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
0184    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
0187    89 F8                     MOV         AX,DI 
0189    8C DA                     MOV         DX,DS 
018B    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
018E    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
0191    FF 5D 04                  CALL        dword ptr 0x4[DI] 
0194    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
0197    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
019A    C5 3F                     LDS         DI,dword ptr [BX] 
019C    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
019F    89 5E F2                  MOV         word ptr -0xe[BP],BX 
01A2    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
01A5    89 46 F0                  MOV         word ptr -0x10[BP],AX 
01A8    FF 76 FA                  PUSH        word ptr -0x6[BP] 
01AB    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
01AE    26 8B 44 09               MOV         AX,word ptr ES:0x9[SI] 
01B2    48                        DEC         AX 
01B3    48                        DEC         AX 
01B4    50                        PUSH        AX 
01B5    26 8B 44 05               MOV         AX,word ptr ES:0x5[SI] 
01B9    40                        INC         AX 
01BA    50                        PUSH        AX 
01BB    26 FF 74 03               PUSH        word ptr ES:0x3[SI] 
01BF    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
01C2    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
01C5    89 F8                     MOV         AX,DI 
01C7    8C DA                     MOV         DX,DS 
01C9    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
01CC    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
01CF    FF 5D 08                  CALL        dword ptr 0x8[DI] 
01D2    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
01D5    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
01D8    C5 3F                     LDS         DI,dword ptr [BX] 
01DA    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
01DD    89 5E F2                  MOV         word ptr -0xe[BP],BX 
01E0    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
01E3    89 46 F0                  MOV         word ptr -0x10[BP],AX 
01E6    FF 76 FA                  PUSH        word ptr -0x6[BP] 
01E9    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
01EC    26 8B 44 09               MOV         AX,word ptr ES:0x9[SI] 
01F0    48                        DEC         AX 
01F1    48                        DEC         AX 
01F2    50                        PUSH        AX 
01F3    26 8B 44 05               MOV         AX,word ptr ES:0x5[SI] 
01F7    40                        INC         AX 
01F8    50                        PUSH        AX 
01F9    26 8B 44 03               MOV         AX,word ptr ES:0x3[SI] 
01FD    26 03 44 07               ADD         AX,word ptr ES:0x7[SI] 
0201    48                        DEC         AX 
0202    50                        PUSH        AX 
0203    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
0206    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
0209    89 F8                     MOV         AX,DI 
020B    8C DA                     MOV         DX,DS 
020D    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0210    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
0213    FF 5D 08                  CALL        dword ptr 0x8[DI] 
0216    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0219    8B 54 1C                  MOV         DX,word ptr 0x1c[SI] 
021C    8B 44 1E                  MOV         AX,word ptr 0x1e[SI] 
021F    85 C0                     TEST        AX,AX 
0221    75 04                     JNE         L$4 
0223    85 D2                     TEST        DX,DX 
0225    74 77                     JE          L$6 
0227                          L$4:
0227    89 D3                     MOV         BX,DX 
0229    8E D8                     MOV         DS,AX 
022B    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
022E    8B 5F 16                  MOV         BX,word ptr 0x16[BX] 
0231    85 DB                     TEST        BX,BX 
0233    75 04                     JNE         L$5 
0235    85 C0                     TEST        AX,AX 
0237    74 65                     JE          L$6 
0239                          L$5:
0239    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
023C    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
023F    8B 3F                     MOV         DI,word ptr [BX] 
0241    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0244    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0247    8E D8                     MOV         DS,AX 
0249    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
024C    89 5E F4                  MOV         word ptr -0xc[BP],BX 
024F    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
0252    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0255    89 F0                     MOV         AX,SI 
0257    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
025A    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
025F    89 C3                     MOV         BX,AX 
0261    8E DA                     MOV         DS,DX 
0263    8A 07                     MOV         AL,byte ptr [BX] 
0265    34 80                     XOR         AL,0x80 
0267    04 80                     ADD         AL,0x80 
0269    98                        CBW         
026A    50                        PUSH        AX 
026B    FF 76 FA                  PUSH        word ptr -0x6[BP] 
026E    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0271    8B 44 05                  MOV         AX,word ptr 0x5[SI] 
0274    40                        INC         AX 
0275    40                        INC         AX 
0276    50                        PUSH        AX 
0277    8B 44 03                  MOV         AX,word ptr 0x3[SI] 
027A    05 03 00                  ADD         AX,0x0003 
027D    50                        PUSH        AX 
027E    C5 5C 1C                  LDS         BX,dword ptr 0x1c[SI] 
0281    FF 77 16                  PUSH        word ptr 0x16[BX] 
0284    FF 77 14                  PUSH        word ptr 0x14[BX] 
0287    FF 76 F8                  PUSH        word ptr -0x8[BP] 
028A    FF 76 F6                  PUSH        word ptr -0xa[BP] 
028D    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
0290    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
0293    89 F8                     MOV         AX,DI 
0295    C5 56 EE                  LDS         DX,dword ptr -0x12[BP] 
0298    8B 7E F4                  MOV         DI,word ptr -0xc[BP] 
029B    FF 5D 14                  CALL        dword ptr 0x14[DI] 
029E                          L$6:
029E    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
02A1    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
02A4    C5 3F                     LDS         DI,dword ptr [BX] 
02A6    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
02A9    89 5E F2                  MOV         word ptr -0xe[BP],BX 
02AC    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
02AF    89 46 F0                  MOV         word ptr -0x10[BP],AX 
02B2    36 8B 1E 24 00            MOV         BX,word ptr SS:DataPack far Assets+0x24 
02B7    36 8B 16 26 00            MOV         DX,word ptr SS:DataPack far Assets+0x26 
02BC    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
02BF    26 8B 44 09               MOV         AX,word ptr ES:0x9[SI] 
02C3    8E C2                     MOV         ES,DX 
02C5    26 2B 47 02               SUB         AX,word ptr ES:0x2[BX] 
02C9    D1 E8                     SHR         AX,0x01 
02CB    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
02CE    26 03 44 05               ADD         AX,word ptr ES:0x5[SI] 
02D2    50                        PUSH        AX 
02D3    26 8B 44 03               MOV         AX,word ptr ES:0x3[SI] 
02D7    26 03 44 07               ADD         AX,word ptr ES:0x7[SI] 
02DB    8E C2                     MOV         ES,DX 
02DD    26 2B 07                  SUB         AX,word ptr ES:[BX] 
02E0    48                        DEC         AX 
02E1    48                        DEC         AX 
02E2    50                        PUSH        AX 
02E3    52                        PUSH        DX 
02E4    53                        PUSH        BX 
02E5    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
02E8    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
02EB    89 F8                     MOV         AX,DI 
02ED    8C DA                     MOV         DX,DS 
02EF    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
02F2    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
02F5    FF 5D 18                  CALL        dword ptr 0x18[DI] 
02F8    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
02FD    81 C3 22 1D               ADD         BX,0x1d22 
0301    8B 97 18 02               MOV         DX,word ptr 0x218[BX] 
0305    8B 87 1A 02               MOV         AX,word ptr 0x21a[BX] 
0309    3B 46 0C                  CMP         AX,word ptr 0xc[BP] 
030C    75 21                     JNE         L$7 
030E    39 F2                     CMP         DX,SI 
0310    75 1D                     JNE         L$7 
0312    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
0315    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
0318    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
031B    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
031E    3B 46 0C                  CMP         AX,word ptr 0xc[BP] 
0321    75 0F                     JNE         L$8 
0323    39 D6                     CMP         SI,DX 
0325    75 0B                     JNE         L$8 
0327    89 D8                     MOV         AX,BX 
0329    8C DA                     MOV         DX,DS 
032B    0E                        PUSH        CS 
032C    E8 00 00                  CALL        void far SelectNode::DrawDropDownMenu() 
032F                          L$7:
032F    E9 96 06                  JMP         L$64 
0332                          L$8:
0332    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
0335    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
0338    C5 3F                     LDS         DI,dword ptr [BX] 
033A    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
033D    89 5E F2                  MOV         word ptr -0xe[BP],BX 
0340    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
0343    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0346    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0349    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
034C    C6 46 F5 00               MOV         byte ptr -0xb[BP],0x00 
0350    FF 76 F4                  PUSH        word ptr -0xc[BP] 
0353    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
0356    26 8B 44 07               MOV         AX,word ptr ES:0x7[SI] 
035A    48                        DEC         AX 
035B    48                        DEC         AX 
035C    50                        PUSH        AX 
035D    26 8B 44 05               MOV         AX,word ptr ES:0x5[SI] 
0361    40                        INC         AX 
0362    50                        PUSH        AX 
0363    26 8B 44 03               MOV         AX,word ptr ES:0x3[SI] 
0367    40                        INC         AX 
0368    50                        PUSH        AX 
0369    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
036C    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
036F    89 F8                     MOV         AX,DI 
0371    8C DA                     MOV         DX,DS 
0373    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0376    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
0379    FF 5D 04                  CALL        dword ptr 0x4[DI] 
037C    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
037F    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
0382    C5 3F                     LDS         DI,dword ptr [BX] 
0384    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
0387    89 5E F2                  MOV         word ptr -0xe[BP],BX 
038A    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
038D    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0390    FF 76 F4                  PUSH        word ptr -0xc[BP] 
0393    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
0396    26 8B 44 07               MOV         AX,word ptr ES:0x7[SI] 
039A    48                        DEC         AX 
039B    48                        DEC         AX 
039C    50                        PUSH        AX 
039D    26 8B 5C 05               MOV         BX,word ptr ES:0x5[SI] 
03A1    26 03 5C 09               ADD         BX,word ptr ES:0x9[SI] 
03A5    4B                        DEC         BX 
03A6    4B                        DEC         BX 
03A7    53                        PUSH        BX 
03A8    26 8B 44 03               MOV         AX,word ptr ES:0x3[SI] 
03AC    40                        INC         AX 
03AD    50                        PUSH        AX 
03AE    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
03B1    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
03B4    89 F8                     MOV         AX,DI 
03B6    8C DA                     MOV         DX,DS 
03B8    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
03BB    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
03BE    FF 5D 04                  CALL        dword ptr 0x4[DI] 
03C1    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
03C4    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
03C7    C5 3F                     LDS         DI,dword ptr [BX] 
03C9    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
03CC    89 5E F2                  MOV         word ptr -0xe[BP],BX 
03CF    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
03D2    89 46 F0                  MOV         word ptr -0x10[BP],AX 
03D5    FF 76 F4                  PUSH        word ptr -0xc[BP] 
03D8    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
03DB    26 8B 44 09               MOV         AX,word ptr ES:0x9[SI] 
03DF    48                        DEC         AX 
03E0    48                        DEC         AX 
03E1    50                        PUSH        AX 
03E2    26 8B 44 05               MOV         AX,word ptr ES:0x5[SI] 
03E6    40                        INC         AX 
03E7    50                        PUSH        AX 
03E8    26 8B 44 03               MOV         AX,word ptr ES:0x3[SI] 
03EC    40                        INC         AX 
03ED    50                        PUSH        AX 
03EE    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
03F1    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
03F4    89 F8                     MOV         AX,DI 
03F6    8C DA                     MOV         DX,DS 
03F8    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
03FB    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
03FE    FF 5D 08                  CALL        dword ptr 0x8[DI] 
0401    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
0404    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
0407    C5 3F                     LDS         DI,dword ptr [BX] 
0409    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
040C    89 5E F0                  MOV         word ptr -0x10[BP],BX 
040F    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
0412    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0415    FF 76 F4                  PUSH        word ptr -0xc[BP] 
0418    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
041B    26 8B 44 09               MOV         AX,word ptr ES:0x9[SI] 
041F    48                        DEC         AX 
0420    48                        DEC         AX 
0421    50                        PUSH        AX 
0422    26 8B 44 05               MOV         AX,word ptr ES:0x5[SI] 
0426    40                        INC         AX 
0427    50                        PUSH        AX 
0428    26 8B 44 03               MOV         AX,word ptr ES:0x3[SI] 
042C    26 03 44 07               ADD         AX,word ptr ES:0x7[SI] 
0430    48                        DEC         AX 
0431    48                        DEC         AX 
0432    50                        PUSH        AX 
0433    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
0436    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
0439    89 F8                     MOV         AX,DI 
043B    8C DA                     MOV         DX,DS 
043D    C5 76 F0                  LDS         SI,dword ptr -0x10[BP] 
0440    FF 5C 08                  CALL        dword ptr 0x8[SI] 
0443    E9 82 05                  JMP         L$64 

Routine Size: 947 bytes,    Routine Base: Select_TEXT + 0093

0446                          void far SelectNode::DrawHighlight( Node far *, char unsigned ):
0446    56                        PUSH        SI 
0447    57                        PUSH        DI 
0448    55                        PUSH        BP 
0449    89 E5                     MOV         BP,SP 
044B    83 EC 14                  SUB         SP,0x0014 
044E    89 DE                     MOV         SI,BX 
0450    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0453    51                        PUSH        CX 
0454    53                        PUSH        BX 
0455    36 8B 1E 00 00            MOV         BX,word ptr SS:App far * far App::app 
045A    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
045F    8D 87 E0 02               LEA         AX,0x2e0[BX] 
0463    8C D1                     MOV         CX,SS 
0465    8D 5E EC                  LEA         BX,-0x14[BP] 
0468    9A 00 00 00 00            CALL        void far PageRenderer::GenerateDrawContext( DrawContext far &, Node far * ) 
046D    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0472    C4 3F                     LES         DI,dword ptr [BX] 
0474    89 D8                     MOV         AX,BX 
0476    8C DA                     MOV         DX,DS 
0478    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
047C    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
047F    C4 7F 0A                  LES         DI,dword ptr 0xa[BX] 
0482    8A 56 0A                  MOV         DL,byte ptr 0xa[BP] 
0485    88 56 FC                  MOV         byte ptr -0x4[BP],DL 
0488    C6 46 FD 00               MOV         byte ptr -0x3[BP],0x00 
048C    FF 76 FC                  PUSH        word ptr -0x4[BP] 
048F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0492    8B 44 07                  MOV         AX,word ptr 0x7[SI] 
0495    48                        DEC         AX 
0496    48                        DEC         AX 
0497    50                        PUSH        AX 
0498    8B 44 05                  MOV         AX,word ptr 0x5[SI] 
049B    40                        INC         AX 
049C    50                        PUSH        AX 
049D    8B 44 03                  MOV         AX,word ptr 0x3[SI] 
04A0    40                        INC         AX 
04A1    50                        PUSH        AX 
04A2    8C D1                     MOV         CX,SS 
04A4    8D 5E EC                  LEA         BX,-0x14[BP] 
04A7    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
04AA    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
04AD    26 FF 5D 04               CALL        dword ptr ES:0x4[DI] 
04B1    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
04B4    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
04B7    FF 76 FC                  PUSH        word ptr -0x4[BP] 
04BA    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
04BD    26 8B 54 07               MOV         DX,word ptr ES:0x7[SI] 
04C1    4A                        DEC         DX 
04C2    4A                        DEC         DX 
04C3    52                        PUSH        DX 
04C4    26 8B 5C 05               MOV         BX,word ptr ES:0x5[SI] 
04C8    26 03 5C 09               ADD         BX,word ptr ES:0x9[SI] 
04CC    4B                        DEC         BX 
04CD    4B                        DEC         BX 
04CE    53                        PUSH        BX 
04CF    26 8B 54 03               MOV         DX,word ptr ES:0x3[SI] 
04D3    42                        INC         DX 
04D4    52                        PUSH        DX 
04D5    8C D1                     MOV         CX,SS 
04D7    8D 5E EC                  LEA         BX,-0x14[BP] 
04DA    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
04DD    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
04E0    FF 5D 04                  CALL        dword ptr 0x4[DI] 
04E3    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
04E6    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
04E9    FF 76 FC                  PUSH        word ptr -0x4[BP] 
04EC    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
04EF    26 8B 54 09               MOV         DX,word ptr ES:0x9[SI] 
04F3    4A                        DEC         DX 
04F4    4A                        DEC         DX 
04F5    52                        PUSH        DX 
04F6    26 8B 54 05               MOV         DX,word ptr ES:0x5[SI] 
04FA    42                        INC         DX 
04FB    52                        PUSH        DX 
04FC    26 8B 54 03               MOV         DX,word ptr ES:0x3[SI] 
0500    42                        INC         DX 
0501    52                        PUSH        DX 
0502    8C D1                     MOV         CX,SS 
0504    8D 5E EC                  LEA         BX,-0x14[BP] 
0507    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
050A    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
050D    FF 5D 08                  CALL        dword ptr 0x8[DI] 
0510    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
0513    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
0516    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0519    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
051C    26 8B 54 09               MOV         DX,word ptr ES:0x9[SI] 
0520    4A                        DEC         DX 
0521    4A                        DEC         DX 
0522    52                        PUSH        DX 
0523    26 8B 54 05               MOV         DX,word ptr ES:0x5[SI] 
0527    42                        INC         DX 
0528    52                        PUSH        DX 
0529    26 8B 5C 03               MOV         BX,word ptr ES:0x3[SI] 
052D    26 03 5C 07               ADD         BX,word ptr ES:0x7[SI] 
0531    4B                        DEC         BX 
0532    4B                        DEC         BX 
0533    53                        PUSH        BX 
0534    8C D1                     MOV         CX,SS 
0536    8D 5E EC                  LEA         BX,-0x14[BP] 
0539    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
053C    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
053F    FF 5D 08                  CALL        dword ptr 0x8[DI] 
0542    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0547    C4 37                     LES         SI,dword ptr [BX] 
0549    89 D8                     MOV         AX,BX 
054B    8C DA                     MOV         DX,DS 
054D    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
0551    89 EC                     MOV         SP,BP 
0553    5D                        POP         BP 
0554    5F                        POP         DI 
0555    5E                        POP         SI 
0556    CA 02 00                  RETF        0x0002 

Routine Size: 275 bytes,    Routine Base: Select_TEXT + 0446

0559                          void far SelectNode::EndLayoutContext( Layout far &, Node far * ):
0559    56                        PUSH        SI 
055A    57                        PUSH        DI 
055B    55                        PUSH        BP 
055C    89 E5                     MOV         BP,SP 
055E    50                        PUSH        AX 
055F    89 DF                     MOV         DI,BX 
0561    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0564    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0567    89 D8                     MOV         AX,BX 
0569    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
056C    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
0571    89 C6                     MOV         SI,AX 
0573    8E DA                     MOV         DS,DX 
0575    8A 84 60 04               MOV         AL,byte ptr 0x460[SI] 
0579    30 E4                     XOR         AH,AH 
057B    05 04 00                  ADD         AX,0x0004 
057E    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0581    89 47 09                  MOV         word ptr 0x9[BX],AX 
0584    89 47 07                  MOV         word ptr 0x7[BX],AX 
0587    8B 77 18                  MOV         SI,word ptr 0x18[BX] 
058A    8B 4F 1A                  MOV         CX,word ptr 0x1a[BX] 
058D    EB 0A                     JMP         L$10 
058F                          L$9:
058F    8E D9                     MOV         DS,CX 
0591    8B 54 18                  MOV         DX,word ptr 0x18[SI] 
0594    8B 4C 1A                  MOV         CX,word ptr 0x1a[SI] 
0597    89 D6                     MOV         SI,DX 
0599                          L$10:
0599    85 C9                     TEST        CX,CX 
059B    75 04                     JNE         L$11 
059D    85 F6                     TEST        SI,SI 
059F    74 1A                     JE          L$12 
05A1                          L$11:
05A1    8E D9                     MOV         DS,CX 
05A3    8B 44 07                  MOV         AX,word ptr 0x7[SI] 
05A6    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
05A9    3B 47 07                  CMP         AX,word ptr 0x7[BX] 
05AC    7E E1                     JLE         L$9 
05AE    8E D9                     MOV         DS,CX 
05B0    8B 44 07                  MOV         AX,word ptr 0x7[SI] 
05B3    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
05B6    89 47 07                  MOV         word ptr 0x7[BX],AX 
05B9    EB D4                     JMP         L$9 
05BB                          L$12:
05BB    36 C5 36 24 00            LDS         SI,dword ptr SS:DataPack far Assets+0x24 
05C0    8B 04                     MOV         AX,word ptr [SI] 
05C2    05 08 00                  ADD         AX,0x0008 
05C5    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
05C8    01 47 07                  ADD         word ptr 0x7[BX],AX 
05CB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
05CE    8D 75 2C                  LEA         SI,0x2c[DI] 
05D1    C4 04                     LES         AX,dword ptr [SI] 
05D3    8D 75 14                  LEA         SI,0x14[DI] 
05D6    C5 14                     LDS         DX,dword ptr [SI] 
05D8    89 C6                     MOV         SI,AX 
05DA    26 8B 44 02               MOV         AX,word ptr ES:0x2[SI] 
05DE    89 D6                     MOV         SI,DX 
05E0    2B 04                     SUB         AX,word ptr [SI] 
05E2    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
05E5    3B 47 07                  CMP         AX,word ptr 0x7[BX] 
05E8    7D 0A                     JGE         L$13 
05EA    89 F8                     MOV         AX,DI 
05EC    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
05EF    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
05F4                          L$13:
05F4    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
05F7    8B 57 09                  MOV         DX,word ptr 0x9[BX] 
05FA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
05FD    8D 75 14                  LEA         SI,0x14[DI] 
0600    C5 04                     LDS         AX,dword ptr [SI] 
0602    89 C6                     MOV         SI,AX 
0604    8B 0C                     MOV         CX,word ptr [SI] 
0606    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
0609    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
060C    8B 75 28                  MOV         SI,word ptr 0x28[DI] 
060F    29 D6                     SUB         SI,DX 
0611    01 F0                     ADD         AX,SI 
0613    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0616    89 4F 03                  MOV         word ptr 0x3[BX],CX 
0619    89 47 05                  MOV         word ptr 0x5[BX],AX 
061C    FF 77 09                  PUSH        word ptr 0x9[BX] 
061F    FF 77 07                  PUSH        word ptr 0x7[BX] 
0622    8C D9                     MOV         CX,DS 
0624    89 F8                     MOV         AX,DI 
0626    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0629    9A 00 00 00 00            CALL        void far Layout::ProgressCursor( Node far *, int, int ) 
062E    E9 97 03                  JMP         L$64 

Routine Size: 216 bytes,    Routine Base: Select_TEXT + 0559

0631                          OptionNode::Data far * far OptionNode::Construct( Allocator far & ):
0631    EA 00 00 00 00            JMP         OptionNode::Data far * far Allocator::Alloc<OptionNode::Data far >() 

Routine Size: 5 bytes,    Routine Base: Select_TEXT + 0631

0636                          void far OptionNode::GenerateLayout( Layout far &, Node far * ):
0636    56                        PUSH        SI 
0637    57                        PUSH        DI 
0638    55                        PUSH        BP 
0639    89 E5                     MOV         BP,SP 
063B    83 EC 06                  SUB         SP,0x0006 
063E    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0641    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0644    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0647    8E D8                     MOV         DS,AX 
0649    89 FB                     MOV         BX,DI 
064B    80 7F 1C 00               CMP         byte ptr 0x1c[BX],0x00 
064F    75 3F                     JNE         L$16 
0651    BB 10 00                  MOV         BX,0x0010 
0654    89 F8                     MOV         AX,DI 
0656    8C DA                     MOV         DX,DS 
0658    9A 00 00 00 00            CALL        SelectNode::Data far * far Node::FindParentDataOfType<SelectNode::Data far >( Node::Type ) 
065D    89 C3                     MOV         BX,AX 
065F    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0662    89 C2                     MOV         DX,AX 
0664    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0667    8C D8                     MOV         AX,DS 
0669    85 C0                     TEST        AX,AX 
066B    75 04                     JNE         L$14 
066D    85 DB                     TEST        BX,BX 
066F    74 22                     JE          L$17 
0671                          L$14:
0671    8B 4F 18                  MOV         CX,word ptr 0x18[BX] 
0674    8B 47 1A                  MOV         AX,word ptr 0x1a[BX] 
0677    85 C0                     TEST        AX,AX 
0679    75 0F                     JNE         L$15 
067B    85 C9                     TEST        CX,CX 
067D    75 0B                     JNE         L$15 
067F    89 7F 18                  MOV         word ptr 0x18[BX],DI 
0682    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0685    89 47 1A                  MOV         word ptr 0x1a[BX],AX 
0688    EB 34                     JMP         L$21 
068A                          L$15:
068A    89 CE                     MOV         SI,CX 
068C    89 C1                     MOV         CX,AX 
068E    EB 09                     JMP         L$19 
0690                          L$16:
0690    E9 35 03                  JMP         L$64 
0693                          L$17:
0693    EB 4D                     JMP         L$23 
0695                          L$18:
0695    89 D9                     MOV         CX,BX 
0697    89 C6                     MOV         SI,AX 
0699                          L$19:
0699    85 C9                     TEST        CX,CX 
069B    75 04                     JNE         L$20 
069D    85 F6                     TEST        SI,SI 
069F    74 1D                     JE          L$21 
06A1                          L$20:
06A1    8E C1                     MOV         ES,CX 
06A3    26 8B 44 18               MOV         AX,word ptr ES:0x18[SI] 
06A7    26 8B 5C 1A               MOV         BX,word ptr ES:0x1a[SI] 
06AB    85 DB                     TEST        BX,BX 
06AD    75 E6                     JNE         L$18 
06AF    85 C0                     TEST        AX,AX 
06B1    75 E2                     JNE         L$18 
06B3    26 89 7C 18               MOV         word ptr ES:0x18[SI],DI 
06B7    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
06BA    26 89 44 1A               MOV         word ptr ES:0x1a[SI],AX 
06BE                          L$21:
06BE    89 D3                     MOV         BX,DX 
06C0    8B 5F 1C                  MOV         BX,word ptr 0x1c[BX] 
06C3    89 D6                     MOV         SI,DX 
06C5    8B 44 1E                  MOV         AX,word ptr 0x1e[SI] 
06C8    85 C0                     TEST        AX,AX 
06CA    75 0F                     JNE         L$22 
06CC    85 DB                     TEST        BX,BX 
06CE    75 0B                     JNE         L$22 
06D0    89 D3                     MOV         BX,DX 
06D2    89 7F 1C                  MOV         word ptr 0x1c[BX],DI 
06D5    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
06D8    89 47 1E                  MOV         word ptr 0x1e[BX],AX 
06DB                          L$22:
06DB    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
06DE    C6 45 1C 01               MOV         byte ptr 0x1c[DI],0x01 
06E2                          L$23:
06E2    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
06E5    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
06E8    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
06ED    89 C6                     MOV         SI,AX 
06EF    89 56 FC                  MOV         word ptr -0x4[BP],DX 
06F2    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
06F5    8B 5D 14                  MOV         BX,word ptr 0x14[DI] 
06F8    8B 45 16                  MOV         AX,word ptr 0x16[DI] 
06FB    85 C0                     TEST        AX,AX 
06FD    75 04                     JNE         L$24 
06FF    85 DB                     TEST        BX,BX 
0701    74 30                     JE          L$25 
0703                          L$24:
0703    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0706    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0709    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
070E    89 C3                     MOV         BX,AX 
0710    8E DA                     MOV         DS,DX 
0712    8A 07                     MOV         AL,byte ptr [BX] 
0714    34 80                     XOR         AL,0x80 
0716    04 80                     ADD         AL,0x80 
0718    98                        CBW         
0719    50                        PUSH        AX 
071A    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
071D    8B 5D 14                  MOV         BX,word ptr 0x14[DI] 
0720    8B 4D 16                  MOV         CX,word ptr 0x16[DI] 
0723    89 F0                     MOV         AX,SI 
0725    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0728    9A 00 00 00 00            CALL        int far Font::CalculateWidth( char const far *, FontStyle::Type ) 
072D    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0730    89 47 07                  MOV         word ptr 0x7[BX],AX 
0733                          L$25:
0733    E9 92 02                  JMP         L$64 

Routine Size: 256 bytes,    Routine Base: Select_TEXT + 0636

0736                          bool far SelectNode::HandleEvent( Node far *, Event const far & ):
0736    56                        PUSH        SI 
0737    57                        PUSH        DI 
0738    55                        PUSH        BP 
0739    89 E5                     MOV         BP,SP 
073B    83 EC 14                  SUB         SP,0x0014 
073E    89 C7                     MOV         DI,AX 
0740    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0743    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0746    89 4E FA                  MOV         word ptr -0x6[BP],CX 
0749    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
074C    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
0750    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
0755    89 56 EE                  MOV         word ptr -0x12[BP],DX 
0758    89 56 EC                  MOV         word ptr -0x14[BP],DX 
075B    05 22 1D                  ADD         AX,0x1d22 
075E    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0761    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
0764    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0767    8A 47 04                  MOV         AL,byte ptr 0x4[BX] 
076A    3C 03                     CMP         AL,0x03 
076C    72 4C                     JB          L$27 
076E    76 4D                     JBE         L$28 
0770    3C 05                     CMP         AL,0x05 
0772    74 4C                     JE          L$29 
0774    3C 04                     CMP         AL,0x04 
0776    74 4B                     JE          L$30 
0778    E9 4B 02                  JMP         L$63 
077B                          L$26:
077B    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
077E    26 8B 55 04               MOV         DX,word ptr ES:0x4[DI] 
0782    26 8B 45 06               MOV         AX,word ptr ES:0x6[DI] 
0786    39 C8                     CMP         AX,CX 
0788    75 3C                     JNE         L$31 
078A    39 F2                     CMP         DX,SI 
078C    75 38                     JNE         L$31 
078E    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
0791    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0794    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
0797    89 46 F4                  MOV         word ptr -0xc[BP],AX 
079A    89 C1                     MOV         CX,AX 
079C    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
079F    89 F0                     MOV         AX,SI 
07A1    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
07A4    9A 00 00 00 00            CALL        bool far Node::IsPointInsideNode( int, int ) 
07A9    84 C0                     TEST        AL,AL 
07AB    74 1C                     JE          L$32 
07AD    31 DB                     XOR         BX,BX 
07AF    31 C9                     XOR         CX,CX 
07B1    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
07B4    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
07B7    E9 CA 00                  JMP         L$42 
07BA                          L$27:
07BA    E9 49 02                  JMP         L$71 
07BD                          L$28:
07BD    E9 10 02                  JMP         L$65 
07C0                          L$29:
07C0    E9 FB 00                  JMP         L$46 
07C3                          L$30:
07C3    E9 C5 00                  JMP         L$43 
07C6                          L$31:
07C6    E9 A6 00                  JMP         L$41 
07C9                          L$32:
07C9    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
07CC    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
07CF    3B 45 0A                  CMP         AX,word ptr 0xa[DI] 
07D2    7C 4F                     JL          L$33 
07D4    8B 45 0A                  MOV         AX,word ptr 0xa[DI] 
07D7    03 45 0E                  ADD         AX,word ptr 0xe[DI] 
07DA    3B 46 F0                  CMP         AX,word ptr -0x10[BP] 
07DD    7E 44                     JLE         L$33 
07DF    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
07E2    3B 45 0C                  CMP         AX,word ptr 0xc[DI] 
07E5    7C 3C                     JL          L$33 
07E7    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
07EA    03 45 10                  ADD         AX,word ptr 0x10[DI] 
07ED    3B 46 F4                  CMP         AX,word ptr -0xc[BP] 
07F0    7E 71                     JLE         L$40 
07F2    89 F0                     MOV         AX,SI 
07F4    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
07F7    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
07FC    89 C3                     MOV         BX,AX 
07FE    8E DA                     MOV         DS,DX 
0800    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0803    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
0806    26 2B 45 0C               SUB         AX,word ptr ES:0xc[DI] 
080A    8A 9F 60 04               MOV         BL,byte ptr 0x460[BX] 
080E    30 FF                     XOR         BH,BH 
0810    40                        INC         AX 
0811    99                        CWD         
0812    F7 FB                     IDIV        BX 
0814    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0817    89 F3                     MOV         BX,SI 
0819    8B 5F 18                  MOV         BX,word ptr 0x18[BX] 
081C    89 F7                     MOV         DI,SI 
081E    8B 4D 1A                  MOV         CX,word ptr 0x1a[DI] 
0821    EB 0C                     JMP         L$35 
0823                          L$33:
0823    EB 3E                     JMP         L$40 
0825                          L$34:
0825    8E D9                     MOV         DS,CX 
0827    C5 57 18                  LDS         DX,dword ptr 0x18[BX] 
082A    89 D3                     MOV         BX,DX 
082C    8C D9                     MOV         CX,DS 
082E    48                        DEC         AX 
082F                          L$35:
082F    85 C9                     TEST        CX,CX 
0831    75 04                     JNE         L$36 
0833    85 DB                     TEST        BX,BX 
0835    74 0D                     JE          L$37 
0837                          L$36:
0837    85 C0                     TEST        AX,AX 
0839    75 EA                     JNE         L$34 
083B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
083E    89 5C 1C                  MOV         word ptr 0x1c[SI],BX 
0841    89 4C 1E                  MOV         word ptr 0x1e[SI],CX 
0844                          L$37:
0844    31 DB                     XOR         BX,BX 
0846    31 C9                     XOR         CX,CX 
0848    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
084B    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
084E    9A 00 00 00 00            CALL        bool far AppInterface::FocusNode( Node far * ) 
0853                          L$38:
0853    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0856    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0859    9A 00 00 00 00            CALL        void far Node::Redraw() 
085E                          L$39:
085E    B0 01                     MOV         AL,0x01 
0860    E9 65 01                  JMP         L$64 
0863                          L$40:
0863    31 DB                     XOR         BX,BX 
0865    31 C9                     XOR         CX,CX 
0867    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
086A    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
086D    EB 15                     JMP         L$42 
086F                          L$41:
086F    89 F3                     MOV         BX,SI 
0871    89 F8                     MOV         AX,DI 
0873    8C C2                     MOV         DX,ES 
0875    0E                        PUSH        CS 
0876    E8 00 00                  CALL        void far SelectNode::ShowDropDownMenu( Node far * ) 
0879    89 F3                     MOV         BX,SI 
087B    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
087E    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
0881    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
0884                          L$42:
0884    9A 00 00 00 00            CALL        bool far AppInterface::FocusNode( Node far * ) 
0889    EB D3                     JMP         L$39 
088B                          L$43:
088B    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
088E    8B 55 04                  MOV         DX,word ptr 0x4[DI] 
0891    8B 45 06                  MOV         AX,word ptr 0x6[DI] 
0894    39 C8                     CMP         AX,CX 
0896    75 0E                     JNE         L$44 
0898    39 F2                     CMP         DX,SI 
089A    75 0A                     JNE         L$44 
089C    89 F8                     MOV         AX,DI 
089E    8C DA                     MOV         DX,DS 
08A0    0E                        PUSH        CS 
08A1    E8 00 00                  CALL        void far SelectNode::DrawDropDownMenu() 
08A4    EB B8                     JMP         L$39 
08A6                          L$44:
08A6    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
08AB    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
08AE                          L$45:
08AE    30 E4                     XOR         AH,AH 
08B0    50                        PUSH        AX 
08B1    89 F3                     MOV         BX,SI 
08B3    89 F8                     MOV         AX,DI 
08B5    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
08B8    0E                        PUSH        CS 
08B9    E8 00 00                  CALL        void far SelectNode::DrawHighlight( Node far *, char unsigned ) 
08BC    EB A0                     JMP         L$39 
08BE                          L$46:
08BE    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
08C1    8B 55 04                  MOV         DX,word ptr 0x4[DI] 
08C4    8B 45 06                  MOV         AX,word ptr 0x6[DI] 
08C7    39 C8                     CMP         AX,CX 
08C9    75 0E                     JNE         L$47 
08CB    39 F2                     CMP         DX,SI 
08CD    75 0A                     JNE         L$47 
08CF    89 F8                     MOV         AX,DI 
08D1    8C DA                     MOV         DX,DS 
08D3    0E                        PUSH        CS 
08D4    E8 00 00                  CALL        void far SelectNode::CloseDropDownMenu() 
08D7    EB 85                     JMP         L$39 
08D9                          L$47:
08D9    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
08DE    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
08E1    EB CB                     JMP         L$45 
08E3                          L$48:
08E3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
08E6    8B 54 1C                  MOV         DX,word ptr 0x1c[SI] 
08E9    8B 44 1E                  MOV         AX,word ptr 0x1e[SI] 
08EC    85 C0                     TEST        AX,AX 
08EE    75 07                     JNE         L$49 
08F0    85 D2                     TEST        DX,DX 
08F2    75 03                     JNE         L$49 
08F4    E9 67 FF                  JMP         L$39 
08F7                          L$49:
08F7    89 D1                     MOV         CX,DX 
08F9    89 C2                     MOV         DX,AX 
08FB    8B 5C 18                  MOV         BX,word ptr 0x18[SI] 
08FE    8B 44 1A                  MOV         AX,word ptr 0x1a[SI] 
0901    39 C2                     CMP         DX,AX 
0903    75 26                     JNE         L$53 
0905    39 D9                     CMP         CX,BX 
0907    75 22                     JNE         L$53 
0909                          L$50:
0909    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
090C    C5 5C 1C                  LDS         BX,dword ptr 0x1c[SI] 
090F    8B 57 18                  MOV         DX,word ptr 0x18[BX] 
0912    8B 47 1A                  MOV         AX,word ptr 0x1a[BX] 
0915    85 C0                     TEST        AX,AX 
0917    75 07                     JNE         L$52 
0919    85 D2                     TEST        DX,DX 
091B    75 03                     JNE         L$52 
091D                          L$51:
091D    E9 33 FF                  JMP         L$38 
0920                          L$52:
0920    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0923    89 54 1C                  MOV         word ptr 0x1c[SI],DX 
0926    89 44 1E                  MOV         word ptr 0x1e[SI],AX 
0929    EB DE                     JMP         L$50 
092B                          L$53:
092B    89 DF                     MOV         DI,BX 
092D    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0930    EB 0E                     JMP         L$55 
0932                          L$54:
0932    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0935    8B 45 18                  MOV         AX,word ptr 0x18[DI] 
0938    8B 5D 1A                  MOV         BX,word ptr 0x1a[DI] 
093B    89 C7                     MOV         DI,AX 
093D    89 5E F6                  MOV         word ptr -0xa[BP],BX 
0940                          L$55:
0940    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0943    85 C0                     TEST        AX,AX 
0945    75 04                     JNE         L$56 
0947    85 FF                     TEST        DI,DI 
0949    74 D2                     JE          L$51 
094B                          L$56:
094B    8E D8                     MOV         DS,AX 
094D    8B 45 18                  MOV         AX,word ptr 0x18[DI] 
0950    8B 4D 1A                  MOV         CX,word ptr 0x1a[DI] 
0953    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0956    8B 54 1C                  MOV         DX,word ptr 0x1c[SI] 
0959    8B 5C 1E                  MOV         BX,word ptr 0x1e[SI] 
095C    39 D9                     CMP         CX,BX 
095E    75 D2                     JNE         L$54 
0960    39 D0                     CMP         AX,DX 
0962    75 CE                     JNE         L$54 
0964    89 7C 1C                  MOV         word ptr 0x1c[SI],DI 
0967    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
096A    89 44 1E                  MOV         word ptr 0x1e[SI],AX 
096D    EB AE                     JMP         L$51 
096F                          L$57:
096F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0972    8B 44 1C                  MOV         AX,word ptr 0x1c[SI] 
0975    8B 5C 1E                  MOV         BX,word ptr 0x1e[SI] 
0978    85 DB                     TEST        BX,BX 
097A    75 07                     JNE         L$59 
097C    85 C0                     TEST        AX,AX 
097E    75 03                     JNE         L$59 
0980                          L$58:
0980    E9 DB FE                  JMP         L$39 
0983                          L$59:
0983    89 C3                     MOV         BX,AX 
0985    8E 5C 1E                  MOV         DS,word ptr 0x1e[SI] 
0988    8B 47 18                  MOV         AX,word ptr 0x18[BX] 
098B    8B 57 1A                  MOV         DX,word ptr 0x1a[BX] 
098E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0991    89 44 1C                  MOV         word ptr 0x1c[SI],AX 
0994    89 54 1E                  MOV         word ptr 0x1e[SI],DX 
0997    8B 44 1C                  MOV         AX,word ptr 0x1c[SI] 
099A    85 D2                     TEST        DX,DX 
099C    74 03                     JE          L$61 
099E                          L$60:
099E    E9 B2 FE                  JMP         L$38 
09A1                          L$61:
09A1    85 C0                     TEST        AX,AX 
09A3    75 F9                     JNE         L$60 
09A5    8B 44 18                  MOV         AX,word ptr 0x18[SI] 
09A8    8B 54 1A                  MOV         DX,word ptr 0x1a[SI] 
09AB    89 44 1C                  MOV         word ptr 0x1c[SI],AX 
09AE    89 54 1E                  MOV         word ptr 0x1e[SI],DX 
09B1    EB EB                     JMP         L$60 
09B3                          L$62:
09B3    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
09B6    8B 45 04                  MOV         AX,word ptr 0x4[DI] 
09B9    8B 55 06                  MOV         DX,word ptr 0x6[DI] 
09BC    3B 56 FA                  CMP         DX,word ptr -0x6[BP] 
09BF    75 05                     JNE         L$63 
09C1    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
09C4    74 BA                     JE          L$58 
09C6                          L$63:
09C6    30 C0                     XOR         AL,AL 
09C8                          L$64:
09C8    89 EC                     MOV         SP,BP 
09CA    5D                        POP         BP 
09CB    5F                        POP         DI 
09CC    5E                        POP         SI 
09CD    CA 04 00                  RETF        0x0004 
09D0                          L$65:
09D0    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
09D3    3D 00 4B                  CMP         AX,0x4b00 
09D6    72 1D                     JB          L$70 
09D8    77 03                     JA          L$67 
09DA                          L$66:
09DA    E9 06 FF                  JMP         L$48 
09DD                          L$67:
09DD    3D 00 4F                  CMP         AX,0x4f00 
09E0    72 0E                     JB          L$69 
09E2    76 CF                     JBE         L$62 
09E4    3D 00 51                  CMP         AX,0x5100 
09E7    74 CA                     JE          L$62 
09E9    3D 00 50                  CMP         AX,0x5000 
09EC                          L$68:
09EC    74 81                     JE          L$57 
09EE    EB D6                     JMP         L$63 
09F0                          L$69:
09F0    3D 00 4D                  CMP         AX,0x4d00 
09F3    EB F7                     JMP         L$68 
09F5                          L$70:
09F5    3D 00 49                  CMP         AX,0x4900 
09F8    74 B9                     JE          L$62 
09FA    3D 00 48                  CMP         AX,0x4800 
09FD    74 DB                     JE          L$66 
09FF    3D 00 47                  CMP         AX,0x4700 
0A02    74 AF                     JE          L$62 
0A04    EB C0                     JMP         L$63 
0A06                          L$71:
0A06    84 C0                     TEST        AL,AL 
0A08    75 BC                     JNE         L$63 
0A0A    E9 6E FD                  JMP         L$26 

Routine Size: 727 bytes,    Routine Base: Select_TEXT + 0736

0A0D                          Node far * far SelectNode::Pick( Node far *, int, int ):
0A0D    56                        PUSH        SI 
0A0E    57                        PUSH        DI 
0A0F    55                        PUSH        BP 
0A10    89 E5                     MOV         BP,SP 
0A12    50                        PUSH        AX 
0A13    89 C6                     MOV         SI,AX 
0A15    8E DA                     MOV         DS,DX 
0A17    89 5E FE                  MOV         word ptr -0x2[BP],BX 
0A1A    89 CF                     MOV         DI,CX 
0A1C    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
0A1F    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
0A22    85 FF                     TEST        DI,DI 
0A24    75 04                     JNE         L$72 
0A26    85 DB                     TEST        BX,BX 
0A28    74 32                     JE          L$74 
0A2A                          L$72:
0A2A    8B 5C 04                  MOV         BX,word ptr 0x4[SI] 
0A2D    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0A30    39 C7                     CMP         DI,AX 
0A32    75 28                     JNE         L$74 
0A34    3B 5E FE                  CMP         BX,word ptr -0x2[BP] 
0A37    75 23                     JNE         L$74 
0A39    3B 54 0A                  CMP         DX,word ptr 0xa[SI] 
0A3C    7C 1E                     JL          L$74 
0A3E    3B 4C 0C                  CMP         CX,word ptr 0xc[SI] 
0A41    7C 19                     JL          L$74 
0A43    8B 44 0A                  MOV         AX,word ptr 0xa[SI] 
0A46    03 44 0E                  ADD         AX,word ptr 0xe[SI] 
0A49    39 C2                     CMP         DX,AX 
0A4B    7D 0F                     JGE         L$74 
0A4D    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
0A50    03 44 10                  ADD         AX,word ptr 0x10[SI] 
0A53    39 C1                     CMP         CX,AX 
0A55    7D 05                     JGE         L$74 
0A57                          L$73:
0A57    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0A5A    EB 31                     JMP         L$78 
0A5C                          L$74:
0A5C    85 FF                     TEST        DI,DI 
0A5E    75 06                     JNE         L$75 
0A60    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
0A64    74 23                     JE          L$77 
0A66                          L$75:
0A66    8E DF                     MOV         DS,DI 
0A68    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
0A6B    83 C3 07                  ADD         BX,0x0007 
0A6E    83 3F 00                  CMP         word ptr [BX],0x0000 
0A71    75 06                     JNE         L$76 
0A73    83 7F 02 00               CMP         word ptr 0x2[BX],0x0000 
0A77    74 10                     JE          L$77 
0A79                          L$76:
0A79    89 D3                     MOV         BX,DX 
0A7B    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0A7E    89 FA                     MOV         DX,DI 
0A80    9A 00 00 00 00            CALL        bool far Node::IsPointInsideNode( int, int ) 
0A85    84 C0                     TEST        AL,AL 
0A87    75 CE                     JNE         L$73 
0A89                          L$77:
0A89    31 C0                     XOR         AX,AX 
0A8B    31 FF                     XOR         DI,DI 
0A8D                          L$78:
0A8D    89 FA                     MOV         DX,DI 
0A8F    E9 36 FF                  JMP         L$64 

Routine Size: 133 bytes,    Routine Base: Select_TEXT + 0A0D

0A92                          Node far * far SelectNode::GetActiveDropDownNode():
0A92    53                        PUSH        BX 
0A93    36 8B 1E 00 00            MOV         BX,word ptr SS:SelectNode far * far activeDropDownHandler 
0A98    36 A1 02 00               MOV         AX,word ptr SS:SelectNode far * far activeDropDownHandler+0x2 
0A9C    85 C0                     TEST        AX,AX 
0A9E    75 04                     JNE         L$79 
0AA0    85 DB                     TEST        BX,BX 
0AA2    74 10                     JE          L$80 
0AA4                          L$79:
0AA4    8E D8                     MOV         DS,AX 
0AA6    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0AA9    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
0AAC    85 D2                     TEST        DX,DX 
0AAE    75 08                     JNE         L$81 
0AB0    85 C0                     TEST        AX,AX 
0AB2    75 04                     JNE         L$81 
0AB4                          L$80:
0AB4    31 C0                     XOR         AX,AX 
0AB6    31 D2                     XOR         DX,DX 
0AB8                          L$81:
0AB8    5B                        POP         BX 
0AB9    CB                        RETF        

Routine Size: 40 bytes,    Routine Base: Select_TEXT + 0A92

0ABA                          void far SelectNode::DrawDropDownMenu():
0ABA    53                        PUSH        BX 
0ABB    51                        PUSH        CX 
0ABC    56                        PUSH        SI 
0ABD    57                        PUSH        DI 
0ABE    55                        PUSH        BP 
0ABF    89 E5                     MOV         BP,SP 
0AC1    83 EC 26                  SUB         SP,0x0026 
0AC4    89 C6                     MOV         SI,AX 
0AC6    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0AC9    8E DA                     MOV         DS,DX 
0ACB    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
0ACE    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
0AD1    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
0AD6    89 46 EC                  MOV         word ptr -0x14[BP],AX 
0AD9    89 56 EE                  MOV         word ptr -0x12[BP],DX 
0ADC    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0ADF    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
0AE2    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0AE5    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0AE8    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0AEB    50                        PUSH        AX 
0AEC    FF 76 F0                  PUSH        word ptr -0x10[BP] 
0AEF    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
0AF3    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
0AF8    05 E0 02                  ADD         AX,0x02e0 
0AFB    8C D1                     MOV         CX,SS 
0AFD    8D 5E DA                  LEA         BX,-0x26[BP] 
0B00    9A 00 00 00 00            CALL        void far PageRenderer::GenerateDrawContext( DrawContext far &, Node far * ) 
0B05    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0B0A    C4 3F                     LES         DI,dword ptr [BX] 
0B0C    89 D8                     MOV         AX,BX 
0B0E    8C DA                     MOV         DX,DS 
0B10    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
0B14    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0B19    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
0B1C    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
0B1F    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
0B22    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0B25    C5 5E DA                  LDS         BX,dword ptr -0x26[BP] 
0B28    C4 7F 0A                  LES         DI,dword ptr 0xa[BX] 
0B2B    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
0B2E    30 E4                     XOR         AH,AH 
0B30    50                        PUSH        AX 
0B31    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0B34    FF 74 10                  PUSH        word ptr 0x10[SI] 
0B37    FF 74 0E                  PUSH        word ptr 0xe[SI] 
0B3A    FF 74 0C                  PUSH        word ptr 0xc[SI] 
0B3D    FF 74 0A                  PUSH        word ptr 0xa[SI] 
0B40    8C D1                     MOV         CX,SS 
0B42    8D 5E DA                  LEA         BX,-0x26[BP] 
0B45    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
0B48    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
0B4B    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
0B4F    C5 7E DA                  LDS         DI,dword ptr -0x26[BP] 
0B52    8B 7D 0A                  MOV         DI,word ptr 0xa[DI] 
0B55    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
0B58    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
0B5B    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0B5E    88 46 EA                  MOV         byte ptr -0x16[BP],AL 
0B61    C6 46 EB 00               MOV         byte ptr -0x15[BP],0x00 
0B65    FF 76 EA                  PUSH        word ptr -0x16[BP] 
0B68    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
0B6B    26 FF 74 0E               PUSH        word ptr ES:0xe[SI] 
0B6F    26 FF 74 0C               PUSH        word ptr ES:0xc[SI] 
0B73    26 FF 74 0A               PUSH        word ptr ES:0xa[SI] 
0B77    8C D1                     MOV         CX,SS 
0B79    8D 5E DA                  LEA         BX,-0x26[BP] 
0B7C    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
0B7F    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
0B82    FF 5D 04                  CALL        dword ptr 0x4[DI] 
0B85    C5 7E DA                  LDS         DI,dword ptr -0x26[BP] 
0B88    8B 7D 0A                  MOV         DI,word ptr 0xa[DI] 
0B8B    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
0B8E    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
0B91    FF 76 EA                  PUSH        word ptr -0x16[BP] 
0B94    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
0B97    26 FF 74 0E               PUSH        word ptr ES:0xe[SI] 
0B9B    26 8B 44 0C               MOV         AX,word ptr ES:0xc[SI] 
0B9F    26 03 44 10               ADD         AX,word ptr ES:0x10[SI] 
0BA3    48                        DEC         AX 
0BA4    50                        PUSH        AX 
0BA5    26 FF 74 0A               PUSH        word ptr ES:0xa[SI] 
0BA9    8C D1                     MOV         CX,SS 
0BAB    8D 5E DA                  LEA         BX,-0x26[BP] 
0BAE    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
0BB1    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
0BB4    FF 5D 04                  CALL        dword ptr 0x4[DI] 
0BB7    C5 7E DA                  LDS         DI,dword ptr -0x26[BP] 
0BBA    8B 7D 0A                  MOV         DI,word ptr 0xa[DI] 
0BBD    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
0BC0    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
0BC3    FF 76 EA                  PUSH        word ptr -0x16[BP] 
0BC6    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
0BC9    26 8B 44 10               MOV         AX,word ptr ES:0x10[SI] 
0BCD    48                        DEC         AX 
0BCE    48                        DEC         AX 
0BCF    50                        PUSH        AX 
0BD0    26 8B 44 0C               MOV         AX,word ptr ES:0xc[SI] 
0BD4    40                        INC         AX 
0BD5    50                        PUSH        AX 
0BD6    26 FF 74 0A               PUSH        word ptr ES:0xa[SI] 
0BDA    8C D1                     MOV         CX,SS 
0BDC    8D 5E DA                  LEA         BX,-0x26[BP] 
0BDF    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
0BE2    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
0BE5    FF 5D 08                  CALL        dword ptr 0x8[DI] 
0BE8    C5 7E DA                  LDS         DI,dword ptr -0x26[BP] 
0BEB    8B 7D 0A                  MOV         DI,word ptr 0xa[DI] 
0BEE    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
0BF1    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
0BF4    FF 76 EA                  PUSH        word ptr -0x16[BP] 
0BF7    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
0BFA    26 8B 44 10               MOV         AX,word ptr ES:0x10[SI] 
0BFE    48                        DEC         AX 
0BFF    48                        DEC         AX 
0C00    50                        PUSH        AX 
0C01    26 8B 44 0C               MOV         AX,word ptr ES:0xc[SI] 
0C05    40                        INC         AX 
0C06    50                        PUSH        AX 
0C07    26 8B 44 0A               MOV         AX,word ptr ES:0xa[SI] 
0C0B    26 03 44 0E               ADD         AX,word ptr ES:0xe[SI] 
0C0F    48                        DEC         AX 
0C10    50                        PUSH        AX 
0C11    8C D1                     MOV         CX,SS 
0C13    8D 5E DA                  LEA         BX,-0x26[BP] 
0C16    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
0C19    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
0C1C    FF 5D 08                  CALL        dword ptr 0x8[DI] 
0C1F    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0C22    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
0C25    40                        INC         AX 
0C26    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0C29    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
0C2C    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
0C2F    8B 47 18                  MOV         AX,word ptr 0x18[BX] 
0C32    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0C35    8B 47 1A                  MOV         AX,word ptr 0x1a[BX] 
0C38    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0C3B    EB 1B                     JMP         L$83 
0C3D                          L$82:
0C3D    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
0C40    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
0C44    30 E4                     XOR         AH,AH 
0C46    01 46 F2                  ADD         word ptr -0xe[BP],AX 
0C49    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
0C4C    8B 47 18                  MOV         AX,word ptr 0x18[BX] 
0C4F    8B 5F 1A                  MOV         BX,word ptr 0x1a[BX] 
0C52    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0C55    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0C58                          L$83:
0C58    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
0C5C    75 09                     JNE         L$84 
0C5E    83 7E F6 00               CMP         word ptr -0xa[BP],0x0000 
0C62    75 03                     JNE         L$84 
0C64    E9 96 00                  JMP         L$87 
0C67                          L$84:
0C67    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
0C6A    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
0C6D    8B 57 1C                  MOV         DX,word ptr 0x1c[BX] 
0C70    8B 47 1E                  MOV         AX,word ptr 0x1e[BX] 
0C73    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
0C76    75 77                     JNE         L$86 
0C78    3B 56 F6                  CMP         DX,word ptr -0xa[BP] 
0C7B    75 72                     JNE         L$86 
0C7D    C5 5E DA                  LDS         BX,dword ptr -0x26[BP] 
0C80    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
0C83    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0C86    30 E4                     XOR         AH,AH 
0C88    50                        PUSH        AX 
0C89    C4 5E EC                  LES         BX,dword ptr -0x14[BP] 
0C8C    26 8A 87 60 04            MOV         AL,byte ptr ES:0x460[BX] 
0C91    50                        PUSH        AX 
0C92    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
0C95    26 8B 44 0E               MOV         AX,word ptr ES:0xe[SI] 
0C99    48                        DEC         AX 
0C9A    48                        DEC         AX 
0C9B    50                        PUSH        AX 
0C9C    FF 76 F2                  PUSH        word ptr -0xe[BP] 
0C9F    26 8B 44 0A               MOV         AX,word ptr ES:0xa[SI] 
0CA3    40                        INC         AX 
0CA4    50                        PUSH        AX 
0CA5    8C D1                     MOV         CX,SS 
0CA7    8D 5E DA                  LEA         BX,-0x26[BP] 
0CAA    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
0CAD    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
0CB0    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
0CB3    C5 5E DA                  LDS         BX,dword ptr -0x26[BP] 
0CB6    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
0CB9    31 C0                     XOR         AX,AX 
0CBB    50                        PUSH        AX 
0CBC    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
0CBF                          L$85:
0CBF    50                        PUSH        AX 
0CC0    FF 76 F2                  PUSH        word ptr -0xe[BP] 
0CC3    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
0CC6    26 8B 44 0A               MOV         AX,word ptr ES:0xa[SI] 
0CCA    40                        INC         AX 
0CCB    40                        INC         AX 
0CCC    50                        PUSH        AX 
0CCD    C4 5E F6                  LES         BX,dword ptr -0xa[BP] 
0CD0    26 FF 77 16               PUSH        word ptr ES:0x16[BX] 
0CD4    26 FF 77 14               PUSH        word ptr ES:0x14[BX] 
0CD8    FF 76 EE                  PUSH        word ptr -0x12[BP] 
0CDB    FF 76 EC                  PUSH        word ptr -0x14[BP] 
0CDE    8C D1                     MOV         CX,SS 
0CE0    8D 5E DA                  LEA         BX,-0x26[BP] 
0CE3    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
0CE6    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
0CE9    FF 5D 14                  CALL        dword ptr 0x14[DI] 
0CEC    E9 4E FF                  JMP         L$82 
0CEF                          L$86:
0CEF    C5 5E DA                  LDS         BX,dword ptr -0x26[BP] 
0CF2    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
0CF5    31 C0                     XOR         AX,AX 
0CF7    50                        PUSH        AX 
0CF8    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0CFB    EB C2                     JMP         L$85 
0CFD                          L$87:
0CFD    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
0D02    C4 1C                     LES         BX,dword ptr [SI] 
0D04    89 F0                     MOV         AX,SI 
0D06    8C DA                     MOV         DX,DS 
0D08    26 FF 5F 10               CALL        dword ptr ES:0x10[BX] 
0D0C                          L$88:
0D0C    89 EC                     MOV         SP,BP 
0D0E    5D                        POP         BP 
0D0F    5F                        POP         DI 
0D10    5E                        POP         SI 
0D11    59                        POP         CX 
0D12    5B                        POP         BX 
0D13    CB                        RETF        

Routine Size: 602 bytes,    Routine Base: Select_TEXT + 0ABA

0D14                          void far SelectNode::ShowDropDownMenu( Node far * ):
0D14    56                        PUSH        SI 
0D15    57                        PUSH        DI 
0D16    55                        PUSH        BP 
0D17    89 E5                     MOV         BP,SP 
0D19    83 EC 0A                  SUB         SP,0x000a 
0D1C    89 C6                     MOV         SI,AX 
0D1E    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0D21    89 D8                     MOV         AX,BX 
0D23    89 CA                     MOV         DX,CX 
0D25    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D28    89 5C 04                  MOV         word ptr 0x4[SI],BX 
0D2B    89 4C 06                  MOV         word ptr 0x6[SI],CX 
0D2E    36 89 36 00 00            MOV         word ptr SS:SelectNode far * far activeDropDownHandler,SI 
0D33    36 8C 1E 02 00            MOV         word ptr SS:SelectNode far * far activeDropDownHandler+0x2,DS 
0D38    C7 44 08 00 00            MOV         word ptr 0x8[SI],0x0000 
0D3D    C5 7C 04                  LDS         DI,dword ptr 0x4[SI] 
0D40    8B 5D 18                  MOV         BX,word ptr 0x18[DI] 
0D43    8B 4D 1A                  MOV         CX,word ptr 0x1a[DI] 
0D46    89 4E FA                  MOV         word ptr -0x6[BP],CX 
0D49    EB 14                     JMP         L$90 
0D4B                          L$89:
0D4B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D4E    FF 44 08                  INC         word ptr 0x8[SI] 
0D51    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0D54    8B 4F 18                  MOV         CX,word ptr 0x18[BX] 
0D57    8B 7F 1A                  MOV         DI,word ptr 0x1a[BX] 
0D5A    89 CB                     MOV         BX,CX 
0D5C    89 7E FA                  MOV         word ptr -0x6[BP],DI 
0D5F                          L$90:
0D5F    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
0D63    75 E6                     JNE         L$89 
0D65    85 DB                     TEST        BX,BX 
0D67    75 E2                     JNE         L$89 
0D69    36 8B 1E 00 00            MOV         BX,word ptr SS:App far * far App::app 
0D6E    36 8B 0E 02 00            MOV         CX,word ptr SS:App far * far App::app+0x2 
0D73    8D BF 22 1D               LEA         DI,0x1d22[BX] 
0D77    89 7E F6                  MOV         word ptr -0xa[BP],DI 
0D7A    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0D7D    81 C3 26 1F               ADD         BX,0x1f26 
0D81    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
0D86    89 C7                     MOV         DI,AX 
0D88    8E DA                     MOV         DS,DX 
0D8A    8A 85 60 04               MOV         AL,byte ptr 0x460[DI] 
0D8E    30 E4                     XOR         AH,AH 
0D90    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D93    F7 6C 08                  IMUL        word ptr 0x8[SI] 
0D96    40                        INC         AX 
0D97    40                        INC         AX 
0D98    89 44 10                  MOV         word ptr 0x10[SI],AX 
0D9B    C5 7C 04                  LDS         DI,dword ptr 0x4[SI] 
0D9E    8B 45 07                  MOV         AX,word ptr 0x7[DI] 
0DA1    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0DA4    89 44 0E                  MOV         word ptr 0xe[SI],AX 
0DA7    C5 7C 04                  LDS         DI,dword ptr 0x4[SI] 
0DAA    8B 45 03                  MOV         AX,word ptr 0x3[DI] 
0DAD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0DB0    89 44 0A                  MOV         word ptr 0xa[SI],AX 
0DB3    C5 7C 04                  LDS         DI,dword ptr 0x4[SI] 
0DB6    8B 45 05                  MOV         AX,word ptr 0x5[DI] 
0DB9    03 45 09                  ADD         AX,word ptr 0x9[DI] 
0DBC    48                        DEC         AX 
0DBD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0DC0    89 44 0C                  MOV         word ptr 0xc[SI],AX 
0DC3    8E D9                     MOV         DS,CX 
0DC5    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
0DC8    8B 85 6A 02               MOV         AX,word ptr 0x26a[DI] 
0DCC    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0DCF    29 C2                     SUB         DX,AX 
0DD1    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0DD4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0DD7    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
0DDA    03 44 10                  ADD         AX,word ptr 0x10[SI] 
0DDD    89 D1                     MOV         CX,DX 
0DDF    01 C1                     ADD         CX,AX 
0DE1    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0DE4    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0DE7    03 47 06                  ADD         AX,word ptr 0x6[BX] 
0DEA    39 C1                     CMP         CX,AX 
0DEC    7E 2E                     JLE         L$92 
0DEE    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0DF1    C5 7C 04                  LDS         DI,dword ptr 0x4[SI] 
0DF4    8B 55 05                  MOV         DX,word ptr 0x5[DI] 
0DF7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0DFA    2B 54 10                  SUB         DX,word ptr 0x10[SI] 
0DFD    42                        INC         DX 
0DFE    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
0E01    01 D7                     ADD         DI,DX 
0E03    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0E06    3B 7F 02                  CMP         DI,word ptr 0x2[BX] 
0E09    7D 0B                     JGE         L$91 
0E0B    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
0E0E    29 FB                     SUB         BX,DI 
0E10    29 C1                     SUB         CX,AX 
0E12    39 CB                     CMP         BX,CX 
0E14    7D 06                     JGE         L$92 
0E16                          L$91:
0E16    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E19    89 54 0C                  MOV         word ptr 0xc[SI],DX 
0E1C                          L$92:
0E1C    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
0E21    81 C3 E0 02               ADD         BX,0x02e0 
0E25    C6 87 0E 10 01            MOV         byte ptr 0x100e[BX],0x01 
0E2A    E9 27 F2                  JMP         L$3 

Routine Size: 281 bytes,    Routine Base: Select_TEXT + 0D14

0E2D                          void far SelectNode::CloseDropDownMenu():
0E2D    53                        PUSH        BX 
0E2E    51                        PUSH        CX 
0E2F    56                        PUSH        SI 
0E30    57                        PUSH        DI 
0E31    55                        PUSH        BP 
0E32    89 E5                     MOV         BP,SP 
0E34    50                        PUSH        AX 
0E35    89 C6                     MOV         SI,AX 
0E37    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0E3A    8E DA                     MOV         DS,DX 
0E3C    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
0E3F    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0E42    85 C0                     TEST        AX,AX 
0E44    75 07                     JNE         L$93 
0E46    85 D2                     TEST        DX,DX 
0E48    75 03                     JNE         L$93 
0E4A    E9 BF FE                  JMP         L$88 
0E4D                          L$93:
0E4D    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
0E52    8D BF 22 1D               LEA         DI,0x1d22[BX] 
0E56    8B 95 6A 02               MOV         DX,word ptr 0x26a[DI] 
0E5A    8B 87 28 1F               MOV         AX,word ptr 0x1f28[BX] 
0E5E    29 D0                     SUB         AX,DX 
0E60    89 C2                     MOV         DX,AX 
0E62    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0E65    26 8B 44 0C               MOV         AX,word ptr ES:0xc[SI] 
0E69    26 03 44 10               ADD         AX,word ptr ES:0x10[SI] 
0E6D    01 D0                     ADD         AX,DX 
0E6F    50                        PUSH        AX 
0E70    26 8B 44 0A               MOV         AX,word ptr ES:0xa[SI] 
0E74    26 03 44 0E               ADD         AX,word ptr ES:0xe[SI] 
0E78    50                        PUSH        AX 
0E79    89 D1                     MOV         CX,DX 
0E7B    26 03 4C 0C               ADD         CX,word ptr ES:0xc[SI] 
0E7F    26 8B 44 0A               MOV         AX,word ptr ES:0xa[SI] 
0E83    8D BF E0 02               LEA         DI,0x2e0[BX] 
0E87    89 C3                     MOV         BX,AX 
0E89    89 F8                     MOV         AX,DI 
0E8B    8C DA                     MOV         DX,DS 
0E8D    9A 00 00 00 00            CALL        void far PageRenderer::MarkScreenRegionDirty( int, int, int, int ) 
0E92    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E95    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
0E9A    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
0E9F    36 8B 16 00 00            MOV         DX,word ptr SS:SelectNode far * far activeDropDownHandler 
0EA4    36 A1 02 00               MOV         AX,word ptr SS:SelectNode far * far activeDropDownHandler+0x2 
0EA8    3B 46 FE                  CMP         AX,word ptr -0x2[BP] 
0EAB    75 0E                     JNE         L$94 
0EAD    39 F2                     CMP         DX,SI 
0EAF    75 0A                     JNE         L$94 
0EB1    31 C0                     XOR         AX,AX 
0EB3    36 A3 00 00               MOV         word ptr SS:SelectNode far * far activeDropDownHandler,AX 
0EB7    36 A3 02 00               MOV         word ptr SS:SelectNode far * far activeDropDownHandler+0x2,AX 
0EBB                          L$94:
0EBB    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
0EC0    81 C3 E0 02               ADD         BX,0x02e0 
0EC4    C6 87 0E 10 00            MOV         byte ptr 0x100e[BX],0x00 
0EC9    E9 40 FE                  JMP         L$88 

Routine Size: 159 bytes,    Routine Base: Select_TEXT + 0E2D

No disassembly errors

List of external references

SYMBOL
-------
App far * far App::app	02FB 0458 045D 074E 0753 0AF1 0AF6 0D6C 0D71 0E1F 0E50 0EBE 
bool far AppInterface::FocusNode( Node far * )
			084F 0885 
bool far Node::IsPointInsideNode( int, int )
			07A5 0A81 
DataPack far Assets	02B5 02BA 05BE 
ElementStyle const far & far Node::GetStyle()
			0069 025B 070A 
Font far * far Node::GetStyleFont()
			00A8 056D 06E9 07F8 0AD2 0D82 
InputDriver far * far Platform::input
			0470 0545 0B08 0D00 
int far Font::CalculateWidth( char const far *, FontStyle::Type )
			0729 
OptionNode::Data far * far Allocator::Alloc<OptionNode::Data far >()
			0632 
SelectNode far * far activeDropDownHandler
			0A96 0A9A 0D31 0D36 0EA2 0EA6 0EB5 0EB9 
SelectNode::Data far * far Allocator::Alloc<SelectNode::Data far,char far * far >( char far * )
			0050 
SelectNode::Data far * far Node::FindParentDataOfType<SelectNode::Data far >( Node::Type )
			0659 
strcpy_			0041 
strlen_			001F 
VideoDriver far * far Platform::video
			00B5 08A9 08DC 0B17 
void far Layout::BreakNewLine()
			05F0 
void far Layout::ProgressCursor( Node far *, int, int )
			062A 
void far Node::Redraw()	085A 
void far Node::SetStyle( ElementStyle const far & )
			008D 
void far PageRenderer::GenerateDrawContext( DrawContext far &, Node far * )
			0469 0B01 
void far PageRenderer::MarkScreenRegionDirty( int, int, int, int )
			0E8E 
void far SelectNode::CloseDropDownMenu()
			08D5 
void far SelectNode::DrawDropDownMenu()
			032D 08A2 
void far SelectNode::DrawHighlight( Node far *, char unsigned )
			08BA 
void far SelectNode::ShowDropDownMenu( Node far * )
			0877 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000004 bytes
0000                          SelectNode far * far activeDropDownHandler:

BSS Size: 4 bytes

Segment: Select_DATA1 PARA USE16 00000000 bytes

File contains no line numbers.
Comdat: OptionNode::Data far * far Allocator::Alloc<OptionNode::Data far >() SEGMENT ANY 'Select_TEXT' 0000005B bytes
0000                          OptionNode::Data far * far Allocator::Alloc<OptionNode::Data far >():
0000    53                        PUSH        BX 
0001    51                        PUSH        CX 
0002    56                        PUSH        SI 
0003    57                        PUSH        DI 
0004    89 C6                     MOV         SI,AX 
0006    8E DA                     MOV         DS,DX 
0008    C4 3C                     LES         DI,dword ptr [SI] 
000A    BB 1E 00                  MOV         BX,0x001e 
000D    26 FF 1D                  CALL        dword ptr ES:[DI] 
0010    85 D2                     TEST        DX,DX 
0012    75 04                     JNE         L$95 
0014    85 C0                     TEST        AX,AX 
0016    74 3A                     JE          L$97 
0018                          L$95:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 1E 00                  MOV         AX,0x001e 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    85 D2                     TEST        DX,DX 
0026    75 04                     JNE         L$96 
0028    85 C0                     TEST        AX,AX 
002A    74 2A                     JE          L$98 
002C                          L$96:
002C    BB 11 00                  MOV         BX,0x0011 
002F    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
0034    89 C3                     MOV         BX,AX 
0036    8E DA                     MOV         DS,DX 
0038    C7 47 14 00 00            MOV         word ptr 0x14[BX],0x0000 
003D    C7 47 16 00 00            MOV         word ptr 0x16[BX],0x0000 
0042    C7 47 18 00 00            MOV         word ptr 0x18[BX],0x0000 
0047    C7 47 1A 00 00            MOV         word ptr 0x1a[BX],0x0000 
004C    C6 47 1C 00               MOV         byte ptr 0x1c[BX],0x00 
0050    EB 04                     JMP         L$98 
0052                          L$97:
0052    31 C0                     XOR         AX,AX 
0054    31 D2                     XOR         DX,DX 
0056                          L$98:
0056    5F                        POP         DI 
0057    5E                        POP         SI 
0058    59                        POP         CX 
0059    5B                        POP         BX 
005A    CB                        RETF        

Routine Size: 91 bytes,    Routine Base: W?Alloc$::1f$Data$:OptionNode$$:Allocator$f()pf$1:2$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far Node::Node( Node::Type )
			0030 
void far * far operator new( int unsigned, void far * )
			0020 

File contains no line numbers.
Comdat: SelectNode::Data far * far Allocator::Alloc<SelectNode::Data far,char far * far >( char far * ) SEGMENT ANY 'Select_TEXT' 0000006F bytes
0000                          SelectNode::Data far * far Allocator::Alloc<SelectNode::Data far,char far * far >( char far * ):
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
0013    BB 20 00                  MOV         BX,0x0020 
0016    26 FF 1D                  CALL        dword ptr ES:[DI] 
0019    85 D2                     TEST        DX,DX 
001B    75 04                     JNE         L$99 
001D    85 C0                     TEST        AX,AX 
001F    74 44                     JE          L$101 
0021                          L$99:
0021    89 C3                     MOV         BX,AX 
0023    89 D1                     MOV         CX,DX 
0025    B8 20 00                  MOV         AX,0x0020 
0028    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
002D    85 D2                     TEST        DX,DX 
002F    75 04                     JNE         L$100 
0031    85 C0                     TEST        AX,AX 
0033    74 34                     JE          L$102 
0035                          L$100:
0035    BB 10 00                  MOV         BX,0x0010 
0038    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
003D    89 C3                     MOV         BX,AX 
003F    8E DA                     MOV         DS,DX 
0041    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0044    89 47 14                  MOV         word ptr 0x14[BX],AX 
0047    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
004A    89 47 16                  MOV         word ptr 0x16[BX],AX 
004D    C7 47 18 00 00            MOV         word ptr 0x18[BX],0x0000 
0052    C7 47 1A 00 00            MOV         word ptr 0x1a[BX],0x0000 
0057    C7 47 1C 00 00            MOV         word ptr 0x1c[BX],0x0000 
005C    C7 47 1E 00 00            MOV         word ptr 0x1e[BX],0x0000 
0061    89 D8                     MOV         AX,BX 
0063    EB 04                     JMP         L$102 
0065                          L$101:
0065    31 C0                     XOR         AX,AX 
0067    31 D2                     XOR         DX,DX 
0069                          L$102:
0069    89 EC                     MOV         SP,BP 
006B    5D                        POP         BP 
006C    5F                        POP         DI 
006D    5E                        POP         SI 
006E    CB                        RETF        

Routine Size: 111 bytes,    Routine Base: W?Alloc$::1f$Data$:SelectNode$$1fpfa:Allocator$f(pfa)pf$1:2$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far Node::Node( Node::Type )
			0039 
void far * far operator new( int unsigned, void far * )
			0029 

File contains no line numbers.
Comdat: SelectNode::Data far * far Node::FindParentDataOfType<SelectNode::Data far >( Node::Type ) SEGMENT ANY 'Select_TEXT' 0000001D bytes
0000                          SelectNode::Data far * far Node::FindParentDataOfType<SelectNode::Data far >( Node::Type ):
0000    51                        PUSH        CX 
0001    89 C1                     MOV         CX,AX 
0003    88 D8                     MOV         AL,BL 
0005    98                        CBW         
0006    89 C3                     MOV         BX,AX 
0008    89 C8                     MOV         AX,CX 
000A    9A 00 00 00 00            CALL        Node far * far Node::FindParentOfType( Node::Type ) 
000F    85 D2                     TEST        DX,DX 
0011    75 08                     JNE         L$103 
0013    85 C0                     TEST        AX,AX 
0015    75 04                     JNE         L$103 
0017    31 C0                     XOR         AX,AX 
0019    31 D2                     XOR         DX,DX 
001B                          L$103:
001B    59                        POP         CX 
001C    CB                        RETF        

Routine Size: 29 bytes,    Routine Base: W?FindParentDataOfType$::1f$Data$:SelectNode$$:Node$f($Type$:3$)pf$1:2$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
Node far * far Node::FindParentOfType( Node::Type )
			000B 

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'Select_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$104 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$105 
0018                          L$104:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$106 
0026                          L$105:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$106:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'Select_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$107 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$108 
0018                          L$107:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$109 
0026                          L$108:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$109:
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
bool far SelectNode::HandleEvent( Node far *, Event const far & )
			Select_TEXT		00000736
Node far * far SelectNode::GetActiveDropDownNode()
			Select_TEXT		00000A92
Node far * far SelectNode::Pick( Node far *, int, int )
			Select_TEXT		00000A0D
OptionNode::Data far * far OptionNode::Construct( Allocator far & )
			Select_TEXT		00000631
SelectNode::Data far * far SelectNode::Construct( Allocator far &, char const far * )
			Select_TEXT		00000000
void far OptionNode::GenerateLayout( Layout far &, Node far * )
			Select_TEXT		00000636
void far SelectNode::ApplyStyle( Node far * )
			Select_TEXT		0000005A
void far SelectNode::CloseDropDownMenu()
			Select_TEXT		00000E2D
void far SelectNode::Draw( DrawContext far &, Node far * )
			Select_TEXT		00000093
void far SelectNode::DrawDropDownMenu()
			Select_TEXT		00000ABA
void far SelectNode::DrawHighlight( Node far *, char unsigned )
			Select_TEXT		00000446
void far SelectNode::EndLayoutContext( Layout far &, Node far * )
			Select_TEXT		00000559
void far SelectNode::ShowDropDownMenu( Node far * )
			Select_TEXT		00000D14
