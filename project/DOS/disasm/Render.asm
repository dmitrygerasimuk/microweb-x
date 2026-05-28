Module: F:\DOS\MICROWEB\dev\src\Render.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Render_TEXT BYTE USE16 00000E45 bytes
0000                          far PageRenderer::PageRenderer( App far & ):
0000    56                        PUSH        SI 
0001    89 C6                     MOV         SI,AX 
0003    8E DA                     MOV         DS,DX 
0005    89 1C                     MOV         word ptr [SI],BX 
0007    89 4C 02                  MOV         word ptr 0x2[SI],CX 
000A    83 C6 04                  ADD         SI,0x0004 
000D    C7 44 02 00 00            MOV         word ptr 0x2[SI],0x0000 
0012    8B 5C 02                  MOV         BX,word ptr 0x2[SI] 
0015    89 1C                     MOV         word ptr [SI],BX 
0017    8D 44 FC                  LEA         AX,-0x4[SI] 
001A    5E                        POP         SI 
001B    CB                        RETF        

Routine Size: 28 bytes,    Routine Base: Render_TEXT + 0000

001C                          void far PageRenderer::InitContext( DrawContext far & ):
001C    56                        PUSH        SI 
001D    57                        PUSH        DI 
001E    55                        PUSH        BP 
001F    89 E5                     MOV         BP,SP 
0021    50                        PUSH        AX 
0022    89 C6                     MOV         SI,AX 
0024    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0027    8E D9                     MOV         DS,CX 
0029    36 C4 3E 00 00            LES         DI,dword ptr SS:VideoDriver far * far Platform::video 
002E    26 8B 55 04               MOV         DX,word ptr ES:0x4[DI] 
0032    26 8B 45 06               MOV         AX,word ptr ES:0x6[DI] 
0036    89 17                     MOV         word ptr [BX],DX 
0038    89 47 02                  MOV         word ptr 0x2[BX],AX 
003B    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
003E    26 C4 14                  LES         DX,dword ptr ES:[SI] 
0041    89 D6                     MOV         SI,DX 
0043    81 C6 26 1F               ADD         SI,0x1f26 
0047    26 8B 04                  MOV         AX,word ptr ES:[SI] 
004A    89 47 04                  MOV         word ptr 0x4[BX],AX 
004D    26 03 44 04               ADD         AX,word ptr ES:0x4[SI] 
0051    89 47 08                  MOV         word ptr 0x8[BX],AX 
0054    26 8B 44 02               MOV         AX,word ptr ES:0x2[SI] 
0058    89 47 06                  MOV         word ptr 0x6[BX],AX 
005B    26 03 44 06               ADD         AX,word ptr ES:0x6[SI] 
005F    89 47 0A                  MOV         word ptr 0xa[BX],AX 
0062    26 8B 04                  MOV         AX,word ptr ES:[SI] 
0065    89 47 0C                  MOV         word ptr 0xc[BX],AX 
0068    26 8B 44 02               MOV         AX,word ptr ES:0x2[SI] 
006C    89 47 0E                  MOV         word ptr 0xe[BX],AX 
006F                          L$1:
006F    89 EC                     MOV         SP,BP 
0071    5D                        POP         BP 
0072    5F                        POP         DI 
0073    5E                        POP         SI 
0074    CB                        RETF        

Routine Size: 89 bytes,    Routine Base: Render_TEXT + 001C

0075                          void far PageRenderer::ClampContextToRect( DrawContext far &, Rect far & ):
0075    56                        PUSH        SI 
0076    55                        PUSH        BP 
0077    89 E5                     MOV         BP,SP 
0079    8E D9                     MOV         DS,CX 
007B    C4 76 08                  LES         SI,dword ptr 0x8[BP] 
007E    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0081    26 3B 44 02               CMP         AX,word ptr ES:0x2[SI] 
0085    7D 07                     JGE         L$2 
0087    26 8B 44 02               MOV         AX,word ptr ES:0x2[SI] 
008B    89 47 06                  MOV         word ptr 0x6[BX],AX 
008E                          L$2:
008E    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
0091    26 3B 44 02               CMP         AX,word ptr ES:0x2[SI] 
0095    7D 07                     JGE         L$3 
0097    26 8B 44 02               MOV         AX,word ptr ES:0x2[SI] 
009B    89 47 0A                  MOV         word ptr 0xa[BX],AX 
009E                          L$3:
009E    26 8B 44 02               MOV         AX,word ptr ES:0x2[SI] 
00A2    26 03 44 06               ADD         AX,word ptr ES:0x6[SI] 
00A6    89 C2                     MOV         DX,AX 
00A8    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
00AB    7D 03                     JGE         L$4 
00AD    89 47 06                  MOV         word ptr 0x6[BX],AX 
00B0                          L$4:
00B0    3B 57 0A                  CMP         DX,word ptr 0xa[BX] 
00B3    7D 03                     JGE         L$5 
00B5    89 57 0A                  MOV         word ptr 0xa[BX],DX 
00B8                          L$5:
00B8    5D                        POP         BP 
00B9    E9 9F 08                  JMP         L$77 

Routine Size: 71 bytes,    Routine Base: Render_TEXT + 0075

00BC                          void far PageRenderer::RefreshAll():
00BC    53                        PUSH        BX 
00BD    51                        PUSH        CX 
00BE    56                        PUSH        SI 
00BF    57                        PUSH        DI 
00C0    55                        PUSH        BP 
00C1    89 E5                     MOV         BP,SP 
00C3    83 EC 16                  SUB         SP,0x0016 
00C6    89 C6                     MOV         SI,AX 
00C8    89 56 FE                  MOV         word ptr -0x2[BP],DX 
00CB    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
00D0    C4 3F                     LES         DI,dword ptr [BX] 
00D2    89 D8                     MOV         AX,BX 
00D4    8C DA                     MOV         DX,DS 
00D6    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
00DA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
00DD    8B 04                     MOV         AX,word ptr [SI] 
00DF    8B 5C 02                  MOV         BX,word ptr 0x2[SI] 
00E2    89 5E FC                  MOV         word ptr -0x4[BP],BX 
00E5    05 26 1F                  ADD         AX,0x1f26 
00E8    89 46 FA                  MOV         word ptr -0x6[BP],AX 
00EB    8C D1                     MOV         CX,SS 
00ED    8D 5E EA                  LEA         BX,-0x16[BP] 
00F0    89 F0                     MOV         AX,SI 
00F2    8C DA                     MOV         DX,DS 
00F4    0E                        PUSH        CS 
00F5    E8 00 00                  CALL        void far PageRenderer::InitContext( DrawContext far & ) 
00F8    C5 5E EA                  LDS         BX,dword ptr -0x16[BP] 
00FB    C4 7F 0A                  LES         DI,dword ptr 0xa[BX] 
00FE    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0101    C5 1C                     LDS         BX,dword ptr [SI] 
0103    8A 87 42 02               MOV         AL,byte ptr 0x242[BX] 
0107    30 E4                     XOR         AH,AH 
0109    50                        PUSH        AX 
010A    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
010F    FF 77 02                  PUSH        word ptr 0x2[BX] 
0112    FF 37                     PUSH        word ptr [BX] 
0114    30 C0                     XOR         AL,AL 
0116    50                        PUSH        AX 
0117    50                        PUSH        AX 
0118    8C D1                     MOV         CX,SS 
011A    8D 5E EA                  LEA         BX,-0x16[BP] 
011D    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
0120    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
0123    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
0127    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
012C    C4 3F                     LES         DI,dword ptr [BX] 
012E    89 D8                     MOV         AX,BX 
0130    8C DA                     MOV         DX,DS 
0132    26 FF 5D 10               CALL        dword ptr ES:0x10[DI] 
0136    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0139    8D 5C 04                  LEA         BX,0x4[SI] 
013C    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
0141    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0144    89 07                     MOV         word ptr [BX],AX 
0146    C5 5E FA                  LDS         BX,dword ptr -0x6[BP] 
0149    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
014C    03 4F 06                  ADD         CX,word ptr 0x6[BX] 
014F    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
0152    89 F0                     MOV         AX,SI 
0154    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0157    0E                        PUSH        CS 
0158    E8 00 00                  CALL        void far PageRenderer::FindOverlappingNodesInScreenRegion( int, int ) 
015B                          L$6:
015B    89 EC                     MOV         SP,BP 
015D    5D                        POP         BP 
015E                          L$7:
015E    5F                        POP         DI 
015F    5E                        POP         SI 
0160    59                        POP         CX 
0161    5B                        POP         BX 
0162    CB                        RETF        

Routine Size: 167 bytes,    Routine Base: Render_TEXT + 00BC

0163                          void far PageRenderer::MarkScreenRegionDirty( int, int, int, int ):
0163    56                        PUSH        SI 
0164    57                        PUSH        DI 
0165    55                        PUSH        BP 
0166    89 E5                     MOV         BP,SP 
0168    83 EC 16                  SUB         SP,0x0016 
016B    89 C6                     MOV         SI,AX 
016D    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0170    89 DF                     MOV         DI,BX 
0172    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0175    8E DA                     MOV         DS,DX 
0177    C5 1C                     LDS         BX,dword ptr [SI] 
0179    81 C3 26 1F               ADD         BX,0x1f26 
017D    3B 4F 02                  CMP         CX,word ptr 0x2[BX] 
0180    7D 06                     JGE         L$8 
0182    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0185    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0188                          L$8:
0188    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
018B    03 47 06                  ADD         AX,word ptr 0x6[BX] 
018E    3B 46 0C                  CMP         AX,word ptr 0xc[BP] 
0191    7D 03                     JGE         L$9 
0193    89 46 0C                  MOV         word ptr 0xc[BP],AX 
0196                          L$9:
0196    8B 07                     MOV         AX,word ptr [BX] 
0198    39 C7                     CMP         DI,AX 
019A    7D 02                     JGE         L$10 
019C    89 C7                     MOV         DI,AX 
019E                          L$10:
019E    8B 07                     MOV         AX,word ptr [BX] 
01A0    03 47 04                  ADD         AX,word ptr 0x4[BX] 
01A3    3B 46 0A                  CMP         AX,word ptr 0xa[BP] 
01A6    7D 03                     JGE         L$11 
01A8    89 46 0A                  MOV         word ptr 0xa[BP],AX 
01AB                          L$11:
01AB    8C D1                     MOV         CX,SS 
01AD    8D 5E EA                  LEA         BX,-0x16[BP] 
01B0    89 F0                     MOV         AX,SI 
01B2    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
01B5    0E                        PUSH        CS 
01B6    E8 00 00                  CALL        void far PageRenderer::InitContext( DrawContext far & ) 
01B9    C7 46 F8 00 00            MOV         word ptr -0x8[BP],0x0000 
01BE    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
01C3    C4 0F                     LES         CX,dword ptr [BX] 
01C5    89 D8                     MOV         AX,BX 
01C7    8C DA                     MOV         DX,DS 
01C9    89 CB                     MOV         BX,CX 
01CB    26 FF 5F 0C               CALL        dword ptr ES:0xc[BX] 
01CF    C5 5E EA                  LDS         BX,dword ptr -0x16[BP] 
01D2    8B 5F 0A                  MOV         BX,word ptr 0xa[BX] 
01D5    89 5E FA                  MOV         word ptr -0x6[BP],BX 
01D8    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
01DB    8E 47 0C                  MOV         ES,word ptr 0xc[BX] 
01DE    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01E1    C5 1C                     LDS         BX,dword ptr [SI] 
01E3    8A 87 42 02               MOV         AL,byte ptr 0x242[BX] 
01E7    30 E4                     XOR         AH,AH 
01E9    50                        PUSH        AX 
01EA    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
01ED    2B 46 FC                  SUB         AX,word ptr -0x4[BP] 
01F0    50                        PUSH        AX 
01F1    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
01F4    29 F8                     SUB         AX,DI 
01F6    50                        PUSH        AX 
01F7    FF 76 FC                  PUSH        word ptr -0x4[BP] 
01FA    57                        PUSH        DI 
01FB    8C D1                     MOV         CX,SS 
01FD    8D 5E EA                  LEA         BX,-0x16[BP] 
0200    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
0203    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
0206    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
0209    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
020D    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0212    C4 3F                     LES         DI,dword ptr [BX] 
0214    89 D8                     MOV         AX,BX 
0216    8C DA                     MOV         DX,DS 
0218    26 FF 5D 10               CALL        dword ptr ES:0x10[DI] 
021C    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
021F    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0222    89 F0                     MOV         AX,SI 
0224    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0227    0E                        PUSH        CS 
0228    E8 00 00                  CALL        void far PageRenderer::FindOverlappingNodesInScreenRegion( int, int ) 
022B    E9 29 07                  JMP         L$76 

Routine Size: 203 bytes,    Routine Base: Render_TEXT + 0163

022E                          void far PageRenderer::OnPageScroll( int ):
022E    51                        PUSH        CX 
022F    56                        PUSH        SI 
0230    57                        PUSH        DI 
0231    55                        PUSH        BP 
0232    89 E5                     MOV         BP,SP 
0234    83 EC 24                  SUB         SP,0x0024 
0237    50                        PUSH        AX 
0238    52                        PUSH        DX 
0239    53                        PUSH        BX 
023A    85 DB                     TEST        BX,BX 
023C    74 2E                     JE          L$12 
023E    8E DA                     MOV         DS,DX 
0240    89 C3                     MOV         BX,AX 
0242    8B 07                     MOV         AX,word ptr [BX] 
0244    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
0247    89 4E FA                  MOV         word ptr -0x6[BP],CX 
024A    05 26 1F                  ADD         AX,0x1f26 
024D    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0250    8E D9                     MOV         DS,CX 
0252    89 C3                     MOV         BX,AX 
0254    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0257    89 46 FE                  MOV         word ptr -0x2[BP],AX 
025A    03 47 06                  ADD         AX,word ptr 0x6[BX] 
025D    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0260    8E DA                     MOV         DS,DX 
0262    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
0265    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0268    89 DA                     MOV         DX,BX 
026A    EB 04                     JMP         L$14 
026C                          L$12:
026C    E9 9D 01                  JMP         L$26 
026F                          L$13:
026F    42                        INC         DX 
0270                          L$14:
0270    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
0273    8B 76 DA                  MOV         SI,word ptr -0x26[BP] 
0276    3B 54 06                  CMP         DX,word ptr 0x6[SI] 
0279    7D 5E                     JGE         L$17 
027B    B1 03                     MOV         CL,0x03 
027D    89 D0                     MOV         AX,DX 
027F    D3 E0                     SHL         AX,CL 
0281    01 C6                     ADD         SI,AX 
0283    16                        PUSH        SS 
0284    07                        POP         ES 
0285    8D 7E EC                  LEA         DI,-0x14[BP] 
0288    8D 74 08                  LEA         SI,0x8[SI] 
028B    A5                        MOVSW       
028C    A5                        MOVSW       
028D    A5                        MOVSW       
028E    A5                        MOVSW       
028F    8B 46 D6                  MOV         AX,word ptr -0x2a[BP] 
0292    29 46 F2                  SUB         word ptr -0xe[BP],AX 
0295    29 46 F0                  SUB         word ptr -0x10[BP],AX 
0298    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
029B    3B 46 FE                  CMP         AX,word ptr -0x2[BP] 
029E    7D 06                     JGE         L$15 
02A0    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
02A3    89 46 F0                  MOV         word ptr -0x10[BP],AX 
02A6                          L$15:
02A6    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
02A9    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
02AC    7E 06                     JLE         L$16 
02AE    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
02B1    89 46 F2                  MOV         word ptr -0xe[BP],AX 
02B4                          L$16:
02B4    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
02B7    3B 46 F0                  CMP         AX,word ptr -0x10[BP] 
02BA    7E B3                     JLE         L$13 
02BC    B1 03                     MOV         CL,0x03 
02BE    89 D8                     MOV         AX,BX 
02C0    D3 E0                     SHL         AX,CL 
02C2    43                        INC         BX 
02C3    8B 7E DA                  MOV         DI,word ptr -0x26[BP] 
02C6    01 C7                     ADD         DI,AX 
02C8    8E 46 D8                  MOV         ES,word ptr -0x28[BP] 
02CB    8D 7D 08                  LEA         DI,0x8[DI] 
02CE    16                        PUSH        SS 
02CF    1F                        POP         DS 
02D0    8D 76 EC                  LEA         SI,-0x14[BP] 
02D3    A5                        MOVSW       
02D4    A5                        MOVSW       
02D5    A5                        MOVSW       
02D6    A5                        MOVSW       
02D7    EB 96                     JMP         L$13 
02D9                          L$17:
02D9    89 5C 06                  MOV         word ptr 0x6[SI],BX 
02DC    8B 46 D6                  MOV         AX,word ptr -0x2a[BP] 
02DF    85 C0                     TEST        AX,AX 
02E1    7E 13                     JLE         L$19 
02E3    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
02E6    29 C3                     SUB         BX,AX 
02E8    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
02EB    39 C3                     CMP         BX,AX 
02ED    7D 02                     JGE         L$18 
02EF    89 C3                     MOV         BX,AX 
02F1                          L$18:
02F1    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
02F4    EB 13                     JMP         L$21 
02F6                          L$19:
02F6    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
02F9    2B 46 D6                  SUB         AX,word ptr -0x2a[BP] 
02FC    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
02FF    7E 03                     JLE         L$20 
0301    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0304                          L$20:
0304    89 C1                     MOV         CX,AX 
0306    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
0309                          L$21:
0309    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
030C    8B 56 D8                  MOV         DX,word ptr -0x28[BP] 
030F    0E                        PUSH        CS 
0310    E8 00 00                  CALL        void far PageRenderer::FindOverlappingNodesInScreenRegion( int, int ) 
0313    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0318    C4 37                     LES         SI,dword ptr [BX] 
031A    89 D8                     MOV         AX,BX 
031C    8C DA                     MOV         DX,DS 
031E    26 FF 5C 0C               CALL        dword ptr ES:0xc[SI] 
0322    8C D1                     MOV         CX,SS 
0324    8D 5E DC                  LEA         BX,-0x24[BP] 
0327    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
032A    8B 56 D8                  MOV         DX,word ptr -0x28[BP] 
032D    0E                        PUSH        CS 
032E    E8 00 00                  CALL        void far PageRenderer::InitContext( DrawContext far & ) 
0331    83 7E D6 00               CMP         word ptr -0x2a[BP],0x0000 
0335    7E 45                     JLE         L$23 
0337    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
033C    C5 77 04                  LDS         SI,dword ptr 0x4[BX] 
033F    8B 5C 0A                  MOV         BX,word ptr 0xa[SI] 
0342    89 5E F4                  MOV         word ptr -0xc[BP],BX 
0345    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
0348    89 46 F6                  MOV         word ptr -0xa[BP],AX 
034B    FF 76 D6                  PUSH        word ptr -0x2a[BP] 
034E    C4 5E F8                  LES         BX,dword ptr -0x8[BP] 
0351    26 FF 77 04               PUSH        word ptr ES:0x4[BX] 
0355    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
0358    2B 7E D6                  SUB         DI,word ptr -0x2a[BP] 
035B    89 F9                     MOV         CX,DI 
035D    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
0360    89 F0                     MOV         AX,SI 
0362    8C DA                     MOV         DX,DS 
0364    C5 76 F4                  LDS         SI,dword ptr -0xc[BP] 
0367    FF 5C 20                  CALL        dword ptr 0x20[SI] 
036A    89 7E E2                  MOV         word ptr -0x1e[BP],DI 
036D    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0370    39 C7                     CMP         DI,AX 
0372    7D 03                     JGE         L$22 
0374    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
0377                          L$22:
0377    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
037A    EB 46                     JMP         L$24 
037C                          L$23:
037C    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0381    C5 77 04                  LDS         SI,dword ptr 0x4[BX] 
0384    8B 5C 0A                  MOV         BX,word ptr 0xa[SI] 
0387    89 5E F6                  MOV         word ptr -0xa[BP],BX 
038A    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
038D    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0390    FF 76 D6                  PUSH        word ptr -0x2a[BP] 
0393    C4 5E F8                  LES         BX,dword ptr -0x8[BP] 
0396    26 FF 77 04               PUSH        word ptr ES:0x4[BX] 
039A    8B 7E FE                  MOV         DI,word ptr -0x2[BP] 
039D    2B 7E D6                  SUB         DI,word ptr -0x2a[BP] 
03A0    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
03A3    89 FB                     MOV         BX,DI 
03A5    89 F0                     MOV         AX,SI 
03A7    8C DA                     MOV         DX,DS 
03A9    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
03AC    8B 76 F6                  MOV         SI,word ptr -0xa[BP] 
03AF    FF 5C 20                  CALL        dword ptr 0x20[SI] 
03B2    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
03B5    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
03B8    89 7E E6                  MOV         word ptr -0x1a[BP],DI 
03BB    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
03BE    39 C7                     CMP         DI,AX 
03C0    7E 03                     JLE         L$25 
03C2                          L$24:
03C2    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
03C5                          L$25:
03C5    C5 5E DC                  LDS         BX,dword ptr -0x24[BP] 
03C8    C4 77 0A                  LES         SI,dword ptr 0xa[BX] 
03CB    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
03CE    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
03D1    8B 1F                     MOV         BX,word ptr [BX] 
03D3    8B 7E DA                  MOV         DI,word ptr -0x26[BP] 
03D6    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
03D9    8A 87 42 02               MOV         AL,byte ptr 0x242[BX] 
03DD    30 E4                     XOR         AH,AH 
03DF    50                        PUSH        AX 
03E0    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
03E5    FF 77 02                  PUSH        word ptr 0x2[BX] 
03E8    FF 37                     PUSH        word ptr [BX] 
03EA    30 C0                     XOR         AL,AL 
03EC    50                        PUSH        AX 
03ED    50                        PUSH        AX 
03EE    8C D1                     MOV         CX,SS 
03F0    8D 5E DC                  LEA         BX,-0x24[BP] 
03F3    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
03F6    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
03F9    26 FF 5C 0C               CALL        dword ptr ES:0xc[SI] 
03FD    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0402    C4 37                     LES         SI,dword ptr [BX] 
0404    89 D8                     MOV         AX,BX 
0406    8C DA                     MOV         DX,DS 
0408    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
040C                          L$26:
040C    89 EC                     MOV         SP,BP 
040E    5D                        POP         BP 
040F    5F                        POP         DI 
0410    5E                        POP         SI 
0411    59                        POP         CX 
0412    CB                        RETF        

Routine Size: 485 bytes,    Routine Base: Render_TEXT + 022E

0413                          bool far PageRenderer::IsRenderableNode( Node far * ):
0413    56                        PUSH        SI 
0414    89 DE                     MOV         SI,BX 
0416    8E D9                     MOV         DS,CX 
0418    8E C1                     MOV         ES,CX 
041A    83 C3 07                  ADD         BX,0x0007 
041D    83 3F 00                  CMP         word ptr [BX],0x0000 
0420    75 0D                     JNE         L$28 
0422    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0425    85 C0                     TEST        AX,AX 
0427    75 06                     JNE         L$28 
0429    5E                        POP         SI 
042A    CB                        RETF        
042B                          L$27:
042B    30 C0                     XOR         AL,AL 
042D    5E                        POP         SI 
042E    CB                        RETF        
042F                          L$28:
042F    8A 5C 02                  MOV         BL,byte ptr 0x2[SI] 
0432    80 E3 7F                  AND         BL,0x7f 
0435    80 F3 C0                  XOR         BL,0xc0 
0438    80 C3 40                  ADD         BL,0x40 
043B    80 FB 05                  CMP         BL,0x05 
043E    72 10                     JB          L$30 
0440    76 E9                     JBE         L$27 
0442    80 FB 0A                  CMP         BL,0x0a 
0445    74 E4                     JE          L$27 
0447    80 FB 06                  CMP         BL,0x06 
044A                          L$29:
044A    74 DF                     JE          L$27 
044C    B0 01                     MOV         AL,0x01 
044E    5E                        POP         SI 
044F    CB                        RETF        
0450                          L$30:
0450    84 DB                     TEST        BL,BL 
0452    EB F6                     JMP         L$29 

Routine Size: 65 bytes,    Routine Base: Render_TEXT + 0413

0454                          int far PageRenderer::GetDrawOffsetY():
0454    53                        PUSH        BX 
0455    56                        PUSH        SI 
0456    89 C3                     MOV         BX,AX 
0458    8E DA                     MOV         DS,DX 
045A    C5 07                     LDS         AX,dword ptr [BX] 
045C    89 C3                     MOV         BX,AX 
045E    81 C3 26 1F               ADD         BX,0x1f26 
0462    89 C6                     MOV         SI,AX 
0464    81 C6 22 1D               ADD         SI,0x1d22 
0468    8B 84 6E 02               MOV         AX,word ptr 0x26e[SI] 
046C    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
046F    29 C2                     SUB         DX,AX 
0471    89 D0                     MOV         AX,DX 
0473    5E                        POP         SI 
0474    5B                        POP         BX 
0475    CB                        RETF        

Routine Size: 34 bytes,    Routine Base: Render_TEXT + 0454

0476                          void far PageRenderer::FindOverlappingNodesInScreenRegion( int, int ):
0476    56                        PUSH        SI 
0477    57                        PUSH        DI 
0478    55                        PUSH        BP 
0479    89 E5                     MOV         BP,SP 
047B    83 EC 0A                  SUB         SP,0x000a 
047E    89 C6                     MOV         SI,AX 
0480    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0483    89 5E FA                  MOV         word ptr -0x6[BP],BX 
0486    89 4E F8                  MOV         word ptr -0x8[BP],CX 
0489    8E DA                     MOV         DS,DX 
048B    8B 1C                     MOV         BX,word ptr [SI] 
048D    8B 4C 02                  MOV         CX,word ptr 0x2[SI] 
0490    81 C3 26 1F               ADD         BX,0x1f26 
0494    0E                        PUSH        CS 
0495    E8 00 00                  CALL        int far PageRenderer::GetDrawOffsetY() 
0498    89 46 F6                  MOV         word ptr -0xa[BP],AX 
049B    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
049E    8E D9                     MOV         DS,CX 
04A0    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
04A3    7D 06                     JGE         L$31 
04A5    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
04A8    89 46 FA                  MOV         word ptr -0x6[BP],AX 
04AB                          L$31:
04AB    8E D9                     MOV         DS,CX 
04AD    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
04B0    03 47 06                  ADD         AX,word ptr 0x6[BX] 
04B3    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
04B6    7D 03                     JGE         L$32 
04B8    89 46 F8                  MOV         word ptr -0x8[BP],AX 
04BB                          L$32:
04BB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04BE    8B 94 08 10               MOV         DX,word ptr 0x1008[SI] 
04C2    8B 84 0A 10               MOV         AX,word ptr 0x100a[SI] 
04C6    85 C0                     TEST        AX,AX 
04C8    75 07                     JNE         L$34 
04CA    85 D2                     TEST        DX,DX 
04CC    75 03                     JNE         L$34 
04CE                          L$33:
04CE    E9 9E FB                  JMP         L$1 
04D1                          L$34:
04D1    C5 1C                     LDS         BX,dword ptr [SI] 
04D3    8B BF 5A 02               MOV         DI,word ptr 0x25a[BX] 
04D7    8B 97 5C 02               MOV         DX,word ptr 0x25c[BX] 
04DB    EB 0C                     JMP         L$36 
04DD                          L$35:
04DD    89 F8                     MOV         AX,DI 
04DF    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
04E2    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
04E7    89 C7                     MOV         DI,AX 
04E9                          L$36:
04E9    89 56 FC                  MOV         word ptr -0x4[BP],DX 
04EC    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
04EF    85 C0                     TEST        AX,AX 
04F1    75 04                     JNE         L$37 
04F3    85 FF                     TEST        DI,DI 
04F5    74 D7                     JE          L$33 
04F7                          L$37:
04F7    89 FB                     MOV         BX,DI 
04F9    89 C1                     MOV         CX,AX 
04FB    89 F0                     MOV         AX,SI 
04FD    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0500    0E                        PUSH        CS 
0501    E8 00 00                  CALL        bool far PageRenderer::IsRenderableNode( Node far * ) 
0504    84 C0                     TEST        AL,AL 
0506    74 36                     JE          L$40 
0508    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
050B    8B 5D 05                  MOV         BX,word ptr 0x5[DI] 
050E    03 5E F6                  ADD         BX,word ptr -0xa[BP] 
0511    8B 45 09                  MOV         AX,word ptr 0x9[DI] 
0514    01 D8                     ADD         AX,BX 
0516    3B 5E FA                  CMP         BX,word ptr -0x6[BP] 
0519    7D 03                     JGE         L$38 
051B    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
051E                          L$38:
051E    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
0521    7E 03                     JLE         L$39 
0523    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0526                          L$39:
0526    89 C2                     MOV         DX,AX 
0528    29 DA                     SUB         DX,BX 
052A    85 D2                     TEST        DX,DX 
052C    7E 10                     JLE         L$40 
052E    50                        PUSH        AX 
052F    53                        PUSH        BX 
0530    89 FB                     MOV         BX,DI 
0532    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0535    89 F0                     MOV         AX,SI 
0537    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
053A    0E                        PUSH        CS 
053B    E8 00 00                  CALL        void far PageRenderer::AddToQueue( Node far *, int, int ) 
053E                          L$40:
053E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0541    8B 94 08 10               MOV         DX,word ptr 0x1008[SI] 
0545    8B 84 0A 10               MOV         AX,word ptr 0x100a[SI] 
0549    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
054C    75 8F                     JNE         L$35 
054E    39 D7                     CMP         DI,DX 
0550    75 8B                     JNE         L$35 
0552    E9 1A FB                  JMP         L$1 

Routine Size: 223 bytes,    Routine Base: Render_TEXT + 0476

0555                          void far PageRenderer::Init():

Routine Size: 0 bytes,    Routine Base: Render_TEXT + 0555

0555                          void far PageRenderer::Reset():
0555    53                        PUSH        BX 
0556    56                        PUSH        SI 
0557    89 C3                     MOV         BX,AX 
0559    8E DA                     MOV         DS,DX 
055B    8D 77 04                  LEA         SI,0x4[BX] 
055E    C7 44 02 00 00            MOV         word ptr 0x2[SI],0x0000 
0563    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
0566    89 04                     MOV         word ptr [SI],AX 
0568    C7 87 08 10 00 00         MOV         word ptr 0x1008[BX],0x0000 
056E    C7 87 0A 10 00 00         MOV         word ptr 0x100a[BX],0x0000 
0574    C7 87 0C 10 00 00         MOV         word ptr 0x100c[BX],0x0000 
057A    C6 87 0E 10 00            MOV         byte ptr 0x100e[BX],0x00 
057F    5E                        POP         SI 
0580    5B                        POP         BX 
0581    CB                        RETF        

Routine Size: 45 bytes,    Routine Base: Render_TEXT + 0555

0582                          bool far PageRenderer::DoesOverlapWithContext( Node far *, DrawContext far & ):
0582    56                        PUSH        SI 
0583    55                        PUSH        BP 
0584    89 E5                     MOV         BP,SP 
0586    8E D9                     MOV         DS,CX 
0588    C4 76 08                  LES         SI,dword ptr 0x8[BP] 
058B    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
058E    26 03 44 0E               ADD         AX,word ptr ES:0xe[SI] 
0592    26 3B 44 0A               CMP         AX,word ptr ES:0xa[SI] 
0596    7E 05                     JLE         L$42 
0598                          L$41:
0598    30 C0                     XOR         AL,AL 
059A    E9 1B FB                  JMP         L$5 
059D                          L$42:
059D    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
05A0    03 47 09                  ADD         AX,word ptr 0x9[BX] 
05A3    26 03 44 0E               ADD         AX,word ptr ES:0xe[SI] 
05A7    26 3B 44 06               CMP         AX,word ptr ES:0x6[SI] 
05AB    7C EB                     JL          L$41 
05AD    B0 01                     MOV         AL,0x01 
05AF    E9 06 FB                  JMP         L$5 

Routine Size: 48 bytes,    Routine Base: Render_TEXT + 0582

05B2                          void far PageRenderer::Update():
05B2    53                        PUSH        BX 
05B3    51                        PUSH        CX 
05B4    56                        PUSH        SI 
05B5    57                        PUSH        DI 
05B6    55                        PUSH        BP 
05B7    89 E5                     MOV         BP,SP 
05B9    83 EC 1C                  SUB         SP,0x001c 
05BC    89 C6                     MOV         SI,AX 
05BE    89 56 F4                  MOV         word ptr -0xc[BP],DX 
05C1    8E DA                     MOV         DS,DX 
05C3    80 BC 0E 10 00            CMP         byte ptr 0x100e[SI],0x00 
05C8    74 03                     JE          L$44 
05CA                          L$43:
05CA    E9 8E FB                  JMP         L$6 
05CD                          L$44:
05CD    8D 5C 04                  LEA         BX,0x4[SI] 
05D0    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
05D3    2B 07                     SUB         AX,word ptr [BX] 
05D5    74 F3                     JE          L$43 
05D7    9A 00 00 00 00            CALL        clock_ 
05DC    05 C8 00                  ADD         AX,0x00c8 
05DF    89 46 FA                  MOV         word ptr -0x6[BP],AX 
05E2    83 D2 00                  ADC         DX,0x0000 
05E5    89 56 FC                  MOV         word ptr -0x4[BP],DX 
05E8    8C D1                     MOV         CX,SS 
05EA    8D 5E E4                  LEA         BX,-0x1c[BP] 
05ED    89 F0                     MOV         AX,SI 
05EF    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
05F2    0E                        PUSH        CS 
05F3    E8 00 00                  CALL        void far PageRenderer::InitContext( DrawContext far & ) 
05F6    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
05F9    C5 1C                     LDS         BX,dword ptr [SI] 
05FB    81 C3 22 1D               ADD         BX,0x1d22 
05FF    8B 87 6C 02               MOV         AX,word ptr 0x26c[BX] 
0603    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0606    F7 5E F0                  NEG         word ptr -0x10[BP] 
0609    89 F0                     MOV         AX,SI 
060B    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
060E    0E                        PUSH        CS 
060F    E8 00 00                  CALL        int far PageRenderer::GetDrawOffsetY() 
0612    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0615    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
061A    C4 3F                     LES         DI,dword ptr [BX] 
061C    89 D8                     MOV         AX,BX 
061E    8C DA                     MOV         DX,DS 
0620    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
0624                          L$45:
0624    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
0627    8D 5C 04                  LEA         BX,0x4[SI] 
062A    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
062D    2B 07                     SUB         AX,word ptr [BX] 
062F    75 03                     JNE         L$46 
0631    E9 0F 01                  JMP         L$54 
0634                          L$46:
0634    B1 03                     MOV         CL,0x03 
0636    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
0639    D3 E0                     SHL         AX,CL 
063B    8D 5C 08                  LEA         BX,0x8[SI] 
063E    8C D9                     MOV         CX,DS 
0640    01 C3                     ADD         BX,AX 
0642    C5 17                     LDS         DX,dword ptr [BX] 
0644    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
0648    8E C1                     MOV         ES,CX 
064A    26 8B 47 04               MOV         AX,word ptr ES:0x4[BX] 
064E    89 46 EA                  MOV         word ptr -0x16[BP],AX 
0651    26 8B 47 06               MOV         AX,word ptr ES:0x6[BX] 
0655    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0658    89 D7                     MOV         DI,DX 
065A    8A 45 02                  MOV         AL,byte ptr 0x2[DI] 
065D    24 7F                     AND         AL,0x7f 
065F    34 C0                     XOR         AL,0xc0 
0661    04 40                     ADD         AL,0x40 
0663    3C 03                     CMP         AL,0x03 
0665    75 2D                     JNE         L$47 
0667    80 7D 32 05               CMP         byte ptr 0x32[DI],0x05 
066B    75 27                     JNE         L$47 
066D    1E                        PUSH        DS 
066E    07                        POP         ES 
066F    83 C7 1C                  ADD         DI,0x001c 
0672    8A 05                     MOV         AL,byte ptr [DI] 
0674    84 C0                     TEST        AL,AL 
0676    76 1C                     JBE         L$47 
0678    3C 04                     CMP         AL,0x04 
067A    77 18                     JA          L$47 
067C    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
067F    05 10 00                  ADD         AX,0x0010 
0682    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
0685    7D 0D                     JGE         L$47 
0687    89 46 EE                  MOV         word ptr -0x12[BP],AX 
068A    8E C1                     MOV         ES,CX 
068C    26 89 47 04               MOV         word ptr ES:0x4[BX],AX 
0690    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
0694                          L$47:
0694    89 D3                     MOV         BX,DX 
0696    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0699    24 7F                     AND         AL,0x7f 
069B    34 C0                     XOR         AL,0xc0 
069D    04 40                     ADD         AL,0x40 
069F    98                        CBW         
06A0    89 C3                     MOV         BX,AX 
06A2    D1 E3                     SHL         BX,0x01 
06A4    D1 E3                     SHL         BX,0x01 
06A6    36 C4 BF 00 00            LES         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
06AB    26 8B 05                  MOV         AX,word ptr ES:[DI] 
06AE    89 46 F6                  MOV         word ptr -0xa[BP],AX 
06B1    26 8B 45 02               MOV         AX,word ptr ES:0x2[DI] 
06B5    89 46 F8                  MOV         word ptr -0x8[BP],AX 
06B8    1E                        PUSH        DS 
06B9    52                        PUSH        DX 
06BA    8C D1                     MOV         CX,SS 
06BC    8D 5E E4                  LEA         BX,-0x1c[BP] 
06BF    89 F8                     MOV         AX,DI 
06C1    8C C2                     MOV         DX,ES 
06C3    C5 7E F6                  LDS         DI,dword ptr -0xa[BP] 
06C6    FF 1D                     CALL        dword ptr [DI] 
06C8    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
06CC    74 61                     JE          L$51 
06CE    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
06D1    8D 5C 04                  LEA         BX,0x4[SI] 
06D4    8B 07                     MOV         AX,word ptr [BX] 
06D6    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
06D9    7D 12                     JGE         L$48 
06DB    FF 07                     INC         word ptr [BX] 
06DD    8B 07                     MOV         AX,word ptr [BX] 
06DF    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
06E2    75 09                     JNE         L$48 
06E4    C7 07 00 00               MOV         word ptr [BX],0x0000 
06E8    8B 07                     MOV         AX,word ptr [BX] 
06EA    89 47 02                  MOV         word ptr 0x2[BX],AX 
06ED                          L$48:
06ED    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
06F1    24 01                     AND         AL,0x01 
06F3    75 27                     JNE         L$50 
06F5    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
06FA    80 BF 16 24 00            CMP         byte ptr 0x2416[BX],0x00 
06FF    75 1B                     JNE         L$50 
0701    36 8B 1E 00 00            MOV         BX,word ptr SS:NetworkDriver far * far Platform::network 
0706    36 8B 16 02 00            MOV         DX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
070B    85 D2                     TEST        DX,DX 
070D    75 04                     JNE         L$49 
070F    85 DB                     TEST        BX,BX 
0711    74 09                     JE          L$50 
0713                          L$49:
0713    8E DA                     MOV         DS,DX 
0715    C5 3F                     LDS         DI,dword ptr [BX] 
0717    89 D8                     MOV         AX,BX 
0719    FF 5D 08                  CALL        dword ptr 0x8[DI] 
071C                          L$50:
071C    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0721    C4 3F                     LES         DI,dword ptr [BX] 
0723    89 D8                     MOV         AX,BX 
0725    8C DA                     MOV         DX,DS 
0727    26 FF 5D 30               CALL        dword ptr ES:0x30[DI] 
072B    84 C0                     TEST        AL,AL 
072D    75 14                     JNE         L$54 
072F                          L$51:
072F    9A 00 00 00 00            CALL        clock_ 
0734    3B 56 FC                  CMP         DX,word ptr -0x4[BP] 
0737    77 0A                     JA          L$54 
0739    74 03                     JE          L$53 
073B                          L$52:
073B    E9 E6 FE                  JMP         L$45 
073E                          L$53:
073E    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
0741    76 F8                     JBE         L$52 
0743                          L$54:
0743    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0748    C4 37                     LES         SI,dword ptr [BX] 
074A    89 D8                     MOV         AX,BX 
074C    8C DA                     MOV         DX,DS 
074E    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
0752    E9 06 FA                  JMP         L$6 

Routine Size: 419 bytes,    Routine Base: Render_TEXT + 05B2

0755                          void far PageRenderer::AddToQueue( Node far *, int, int ):
0755    56                        PUSH        SI 
0756    57                        PUSH        DI 
0757    55                        PUSH        BP 
0758    89 E5                     MOV         BP,SP 
075A    50                        PUSH        AX 
075B    50                        PUSH        AX 
075C    52                        PUSH        DX 
075D    53                        PUSH        BX 
075E    51                        PUSH        CX 
075F    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0762    3B 46 0A                  CMP         AX,word ptr 0xa[BP] 
0765    7E 10                     JLE         L$55 
0767    8E DA                     MOV         DS,DX 
0769    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
076C    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
076F    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0772    8B 77 04                  MOV         SI,word ptr 0x4[BX] 
0775    EB 04                     JMP         L$57 
0777                          L$55:
0777    E9 DD 01                  JMP         L$76 
077A                          L$56:
077A    46                        INC         SI 
077B                          L$57:
077B    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
077E    83 C2 08                  ADD         DX,0x0008 
0781    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0784    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0787    3B 77 06                  CMP         SI,word ptr 0x6[BX] 
078A    7D 50                     JGE         L$62 
078C    B1 03                     MOV         CL,0x03 
078E    89 F3                     MOV         BX,SI 
0790    D3 E3                     SHL         BX,CL 
0792    01 D3                     ADD         BX,DX 
0794    8B 07                     MOV         AX,word ptr [BX] 
0796    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0799    3B 56 F6                  CMP         DX,word ptr -0xa[BP] 
079C    75 40                     JNE         L$63 
079E    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
07A1    75 3B                     JNE         L$63 
07A3    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
07A6    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
07A9    7F 08                     JG          L$58 
07AB    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
07AE    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
07B1    7D 10                     JGE         L$59 
07B3                          L$58:
07B3    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
07B6    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
07B9    7C BF                     JL          L$56 
07BB    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
07BE    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
07C1    7F B7                     JG          L$56 
07C3                          L$59:
07C3    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
07C6    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
07C9    7D 03                     JGE         L$60 
07CB    89 47 04                  MOV         word ptr 0x4[BX],AX 
07CE                          L$60:
07CE    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
07D1    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
07D4    7E 03                     JLE         L$61 
07D6    89 47 06                  MOV         word ptr 0x6[BX],AX 
07D9                          L$61:
07D9    E9 7B 01                  JMP         L$76 
07DC                          L$62:
07DC    EB 19                     JMP         L$64 
07DE                          L$63:
07DE    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
07E1    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
07E4    9A 00 00 00 00            CALL        bool far Node::IsChildOf( Node far * ) 
07E9    84 C0                     TEST        AL,AL 
07EB    74 8D                     JE          L$56 
07ED    3B 76 FE                  CMP         SI,word ptr -0x2[BP] 
07F0    7D 88                     JGE         L$56 
07F2    89 76 FE                  MOV         word ptr -0x2[BP],SI 
07F5    EB 83                     JMP         L$56 
07F7                          L$64:
07F7    83 C3 04                  ADD         BX,0x0004 
07FA    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
07FD    2B 07                     SUB         AX,word ptr [BX] 
07FF    3D 00 02                  CMP         AX,0x0200 
0802    7D D5                     JGE         L$61 
0804    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0807    81 7F 06 00 02            CMP         word ptr 0x6[BX],0x0200 
080C    75 2E                     JNE         L$65 
080E    B1 03                     MOV         CL,0x03 
0810    D3 E0                     SHL         AX,CL 
0812    50                        PUSH        AX 
0813    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0816    D3 E3                     SHL         BX,CL 
0818    01 D3                     ADD         BX,DX 
081A    8C D9                     MOV         CX,DS 
081C    89 D0                     MOV         AX,DX 
081E    8C DA                     MOV         DX,DS 
0820    9A 00 00 00 00            CALL        memcpy_ 
0825    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0828    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
082B    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
082E    29 47 06                  SUB         word ptr 0x6[BX],AX 
0831    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0834    29 46 FE                  SUB         word ptr -0x2[BP],AX 
0837    C7 47 04 00 00            MOV         word ptr 0x4[BX],0x0000 
083C                          L$65:
083C    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
083F    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0842    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0845    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0848    74 22                     JE          L$68 
084A    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
084D    B1 03                     MOV         CL,0x03 
084F    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
0852    EB 13                     JMP         L$67 
0854                          L$66:
0854    89 C3                     MOV         BX,AX 
0856    D3 E3                     SHL         BX,CL 
0858    03 5E FC                  ADD         BX,word ptr -0x4[BP] 
085B    8D 7F 08                  LEA         DI,0x8[BX] 
085E    06                        PUSH        ES 
085F    1F                        POP         DS 
0860    89 DE                     MOV         SI,BX 
0862    A5                        MOVSW       
0863    A5                        MOVSW       
0864    A5                        MOVSW       
0865    A5                        MOVSW       
0866    48                        DEC         AX 
0867                          L$67:
0867    3B 46 FE                  CMP         AX,word ptr -0x2[BP] 
086A    7F E8                     JG          L$66 
086C                          L$68:
086C    B1 03                     MOV         CL,0x03 
086E    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0871    D3 E0                     SHL         AX,CL 
0873    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0876    83 C3 08                  ADD         BX,0x0008 
0879    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
087C    01 C3                     ADD         BX,AX 
087E    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0881    89 07                     MOV         word ptr [BX],AX 
0883    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0886    89 47 02                  MOV         word ptr 0x2[BX],AX 
0889    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
088C    89 47 04                  MOV         word ptr 0x4[BX],AX 
088F    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0892    89 47 06                  MOV         word ptr 0x6[BX],AX 
0895    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0898    FF 47 06                  INC         word ptr 0x6[BX] 
089B    E9 B9 00                  JMP         L$76 

Routine Size: 329 bytes,    Routine Base: Render_TEXT + 0755

089E                          bool far PageRenderer::IsInRenderQueue( Node far * ):
089E    56                        PUSH        SI 
089F    57                        PUSH        DI 
08A0    89 C6                     MOV         SI,AX 
08A2    8E DA                     MOV         DS,DX 
08A4    89 DF                     MOV         DI,BX 
08A6    89 CA                     MOV         DX,CX 
08A8    85 C9                     TEST        CX,CX 
08AA    75 04                     JNE         L$69 
08AC    85 DB                     TEST        BX,BX 
08AE    74 2A                     JE          L$72 
08B0                          L$69:
08B0    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
08B3    EB 01                     JMP         L$71 
08B5                          L$70:
08B5    40                        INC         AX 
08B6                          L$71:
08B6    3B 44 06                  CMP         AX,word ptr 0x6[SI] 
08B9    7D 1F                     JGE         L$72 
08BB    B1 03                     MOV         CL,0x03 
08BD    89 C3                     MOV         BX,AX 
08BF    D3 E3                     SHL         BX,CL 
08C1    89 D9                     MOV         CX,BX 
08C3    8D 5C 08                  LEA         BX,0x8[SI] 
08C6    01 CB                     ADD         BX,CX 
08C8    8B 0F                     MOV         CX,word ptr [BX] 
08CA    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
08CD    39 D3                     CMP         BX,DX 
08CF    75 E4                     JNE         L$70 
08D1    39 F9                     CMP         CX,DI 
08D3    75 E0                     JNE         L$70 
08D5    B0 01                     MOV         AL,0x01 
08D7    5F                        POP         DI 
08D8    5E                        POP         SI 
08D9    CB                        RETF        
08DA                          L$72:
08DA    30 C0                     XOR         AL,AL 
08DC    5F                        POP         DI 
08DD    5E                        POP         SI 
08DE    CB                        RETF        

Routine Size: 65 bytes,    Routine Base: Render_TEXT + 089E

08DF                          void far PageRenderer::DrawAll( DrawContext far &, Node far * ):
08DF    56                        PUSH        SI 
08E0    57                        PUSH        DI 
08E1    55                        PUSH        BP 
08E2    89 E5                     MOV         BP,SP 
08E4    50                        PUSH        AX 
08E5    53                        PUSH        BX 
08E6    51                        PUSH        CX 
08E7    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
08EA    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
08EF    C4 37                     LES         SI,dword ptr [BX] 
08F1    89 D8                     MOV         AX,BX 
08F3    8C DA                     MOV         DX,DS 
08F5    26 FF 5C 0C               CALL        dword ptr ES:0xc[SI] 
08F9                          L$73:
08F9    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
08FC    85 C0                     TEST        AX,AX 
08FE    75 04                     JNE         L$74 
0900    85 FF                     TEST        DI,DI 
0902    74 44                     JE          L$75 
0904                          L$74:
0904    8E D8                     MOV         DS,AX 
0906    8A 45 02                  MOV         AL,byte ptr 0x2[DI] 
0909    24 7F                     AND         AL,0x7f 
090B    34 C0                     XOR         AL,0xc0 
090D    04 40                     ADD         AL,0x40 
090F    98                        CBW         
0910    89 C3                     MOV         BX,AX 
0912    D1 E3                     SHL         BX,0x01 
0914    D1 E3                     SHL         BX,0x01 
0916    36 C5 B7 00 00            LDS         SI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
091B    8B 1C                     MOV         BX,word ptr [SI] 
091D    89 5E FE                  MOV         word ptr -0x2[BP],BX 
0920    8E 44 02                  MOV         ES,word ptr 0x2[SI] 
0923    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0926    57                        PUSH        DI 
0927    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
092A    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
092D    89 F0                     MOV         AX,SI 
092F    8C DA                     MOV         DX,DS 
0931    8B 76 FE                  MOV         SI,word ptr -0x2[BP] 
0934    26 FF 1C                  CALL        dword ptr ES:[SI] 
0937    89 F8                     MOV         AX,DI 
0939    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
093C    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
0941    89 C7                     MOV         DI,AX 
0943    89 56 0C                  MOV         word ptr 0xc[BP],DX 
0946    EB B1                     JMP         L$73 
0948                          L$75:
0948    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
094D    C4 37                     LES         SI,dword ptr [BX] 
094F    89 D8                     MOV         AX,BX 
0951    8C DA                     MOV         DX,DS 
0953    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
0957                          L$76:
0957    89 EC                     MOV         SP,BP 
0959    5D                        POP         BP 
095A    5F                        POP         DI 
095B                          L$77:
095B    5E                        POP         SI 
095C    CA 04 00                  RETF        0x0004 

Routine Size: 128 bytes,    Routine Base: Render_TEXT + 08DF

095F                          void far PageRenderer::GenerateDrawContext( DrawContext far &, Node far * ):
095F    56                        PUSH        SI 
0960    57                        PUSH        DI 
0961    55                        PUSH        BP 
0962    89 E5                     MOV         BP,SP 
0964    50                        PUSH        AX 
0965    50                        PUSH        AX 
0966    89 C7                     MOV         DI,AX 
0968    89 56 FC                  MOV         word ptr -0x4[BP],DX 
096B    89 DE                     MOV         SI,BX 
096D    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0970    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0975    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0978    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
097B    8E D9                     MOV         DS,CX 
097D    89 04                     MOV         word ptr [SI],AX 
097F    89 54 02                  MOV         word ptr 0x2[SI],DX 
0982    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0985    8B 05                     MOV         AX,word ptr [DI] 
0987    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
098A    05 22 1D                  ADD         AX,0x1d22 
098D    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0990    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
0993    9A 00 00 00 00            CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
0998    84 C0                     TEST        AL,AL 
099A    74 34                     JE          L$78 
099C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
099F    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
09A4    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
09A9    8B 07                     MOV         AX,word ptr [BX] 
09AB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
09AE    89 44 08                  MOV         word ptr 0x8[SI],AX 
09B1    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
09B6    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
09BB    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
09BE    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
09C1    89 44 0A                  MOV         word ptr 0xa[SI],AX 
09C4    C7 44 0C 00 00            MOV         word ptr 0xc[SI],0x0000 
09C9    C7 44 0E 00 00            MOV         word ptr 0xe[SI],0x0000 
09CE    EB 87                     JMP         L$76 
09D0                          L$78:
09D0    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
09D3    C5 0D                     LDS         CX,dword ptr [DI] 
09D5    81 C1 26 1F               ADD         CX,0x1f26 
09D9    89 CB                     MOV         BX,CX 
09DB    8B 07                     MOV         AX,word ptr [BX] 
09DD    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
09E0    26 89 44 04               MOV         word ptr ES:0x4[SI],AX 
09E4    03 47 04                  ADD         AX,word ptr 0x4[BX] 
09E7    26 89 44 08               MOV         word ptr ES:0x8[SI],AX 
09EB    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
09EE    26 89 44 06               MOV         word ptr ES:0x6[SI],AX 
09F2    03 47 06                  ADD         AX,word ptr 0x6[BX] 
09F5    26 89 44 0A               MOV         word ptr ES:0xa[SI],AX 
09F9    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
09FC    26 C4 1D                  LES         BX,dword ptr ES:[DI] 
09FF    81 C3 22 1D               ADD         BX,0x1d22 
0A03    26 8B 97 6C 02            MOV         DX,word ptr ES:0x26c[BX] 
0A08    89 CB                     MOV         BX,CX 
0A0A    8B 07                     MOV         AX,word ptr [BX] 
0A0C    29 D0                     SUB         AX,DX 
0A0E    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0A11    26 89 44 0C               MOV         word ptr ES:0xc[SI],AX 
0A15    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
0A18    26 C4 1D                  LES         BX,dword ptr ES:[DI] 
0A1B    81 C3 22 1D               ADD         BX,0x1d22 
0A1F    26 8B 97 6E 02            MOV         DX,word ptr ES:0x26e[BX] 
0A24    89 CB                     MOV         BX,CX 
0A26    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0A29    29 D0                     SUB         AX,DX 
0A2B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0A2E    89 44 0E                  MOV         word ptr 0xe[SI],AX 
0A31    E9 23 FF                  JMP         L$76 

Routine Size: 213 bytes,    Routine Base: Render_TEXT + 095F

0A34                          void far PageRenderer::MarkNodeLayoutComplete( Node far * ):
0A34    56                        PUSH        SI 
0A35    57                        PUSH        DI 
0A36    55                        PUSH        BP 
0A37    89 E5                     MOV         BP,SP 
0A39    83 EC 10                  SUB         SP,0x0010 
0A3C    89 C6                     MOV         SI,AX 
0A3E    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0A41    89 5E F0                  MOV         word ptr -0x10[BP],BX 
0A44    8E DA                     MOV         DS,DX 
0A46    8B 3C                     MOV         DI,word ptr [SI] 
0A48    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
0A4B    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0A4E    81 C7 26 1F               ADD         DI,0x1f26 
0A52    89 F0                     MOV         AX,SI 
0A54    0E                        PUSH        CS 
0A55    E8 00 00                  CALL        int far PageRenderer::GetDrawOffsetY() 
0A58    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0A5B    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0A5E    8B 84 08 10               MOV         AX,word ptr 0x1008[SI] 
0A62    8B 94 0A 10               MOV         DX,word ptr 0x100a[SI] 
0A66    85 D2                     TEST        DX,DX 
0A68    75 04                     JNE         L$79 
0A6A    85 C0                     TEST        AX,AX 
0A6C    74 07                     JE          L$80 
0A6E                          L$79:
0A6E    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
0A73    EB 0A                     JMP         L$81 
0A75                          L$80:
0A75    C5 1C                     LDS         BX,dword ptr [SI] 
0A77    8B 87 5A 02               MOV         AX,word ptr 0x25a[BX] 
0A7B    8B 97 5C 02               MOV         DX,word ptr 0x25c[BX] 
0A7F                          L$81:
0A7F    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
0A82    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0A85    89 9C 08 10               MOV         word ptr 0x1008[SI],BX 
0A89    89 8C 0A 10               MOV         word ptr 0x100a[SI],CX 
0A8D    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
0A90    8B 5D 02                  MOV         BX,word ptr 0x2[DI] 
0A93    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0A96    03 5D 06                  ADD         BX,word ptr 0x6[DI] 
0A99    89 5E F6                  MOV         word ptr -0xa[BP],BX 
0A9C    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
0AA0    EB 0A                     JMP         L$83 
0AA2                          L$82:
0AA2    89 F8                     MOV         AX,DI 
0AA4    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0AA7    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
0AAC                          L$83:
0AAC    89 C7                     MOV         DI,AX 
0AAE    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0AB1    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0AB4    85 C0                     TEST        AX,AX 
0AB6    75 07                     JNE         L$84 
0AB8    85 FF                     TEST        DI,DI 
0ABA    75 03                     JNE         L$84 
0ABC    E9 77 00                  JMP         L$91 
0ABF                          L$84:
0ABF    8E D8                     MOV         DS,AX 
0AC1    80 4D 02 80               OR          byte ptr 0x2[DI],0x80 
0AC5    89 FB                     MOV         BX,DI 
0AC7    89 C1                     MOV         CX,AX 
0AC9    89 F0                     MOV         AX,SI 
0ACB    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0ACE    0E                        PUSH        CS 
0ACF    E8 00 00                  CALL        bool far PageRenderer::IsRenderableNode( Node far * ) 
0AD2    84 C0                     TEST        AL,AL 
0AD4    74 49                     JE          L$88 
0AD6    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0AD9    8B 5D 05                  MOV         BX,word ptr 0x5[DI] 
0ADC    03 5E F2                  ADD         BX,word ptr -0xe[BP] 
0ADF    8B 45 09                  MOV         AX,word ptr 0x9[DI] 
0AE2    01 D8                     ADD         AX,BX 
0AE4    8B 55 05                  MOV         DX,word ptr 0x5[DI] 
0AE7    03 55 09                  ADD         DX,word ptr 0x9[DI] 
0AEA    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0AED    3B 94 0C 10               CMP         DX,word ptr 0x100c[SI] 
0AF1    7E 08                     JLE         L$85 
0AF3    89 94 0C 10               MOV         word ptr 0x100c[SI],DX 
0AF7    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
0AFB                          L$85:
0AFB    3B 5E F8                  CMP         BX,word ptr -0x8[BP] 
0AFE    7D 03                     JGE         L$86 
0B00    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0B03                          L$86:
0B03    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
0B06    7E 03                     JLE         L$87 
0B08    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0B0B                          L$87:
0B0B    39 D8                     CMP         AX,BX 
0B0D    7E 10                     JLE         L$88 
0B0F    50                        PUSH        AX 
0B10    53                        PUSH        BX 
0B11    89 FB                     MOV         BX,DI 
0B13    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
0B16    89 F0                     MOV         AX,SI 
0B18    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0B1B    0E                        PUSH        CS 
0B1C    E8 00 00                  CALL        void far PageRenderer::AddToQueue( Node far *, int, int ) 
0B1F                          L$88:
0B1F    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0B22    8B 94 08 10               MOV         DX,word ptr 0x1008[SI] 
0B26    8B 84 0A 10               MOV         AX,word ptr 0x100a[SI] 
0B2A    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
0B2D    74 03                     JE          L$90 
0B2F                          L$89:
0B2F    E9 70 FF                  JMP         L$82 
0B32                          L$90:
0B32    39 D7                     CMP         DI,DX 
0B34    75 F9                     JNE         L$89 
0B36                          L$91:
0B36    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
0B3A    75 03                     JNE         L$93 
0B3C                          L$92:
0B3C    E9 30 F5                  JMP         L$1 
0B3F                          L$93:
0B3F    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
0B43    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
0B48    05 22 1D                  ADD         AX,0x1d22 
0B4B    9A 00 00 00 00            CALL        void far AppInterface::UpdatePageScrollBar() 
0B50    EB EA                     JMP         L$92 

Routine Size: 286 bytes,    Routine Base: Render_TEXT + 0A34

0B52                          void far PageRenderer::MarkNodeDirty( Node far *, int, int ):
0B52    56                        PUSH        SI 
0B53    57                        PUSH        DI 
0B54    55                        PUSH        BP 
0B55    89 E5                     MOV         BP,SP 
0B57    83 EC 1E                  SUB         SP,0x001e 
0B5A    89 C6                     MOV         SI,AX 
0B5C    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0B5F    89 DF                     MOV         DI,BX 
0B61    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0B64    8E DA                     MOV         DS,DX 
0B66    C5 1C                     LDS         BX,dword ptr [SI] 
0B68    80 7F 40 00               CMP         byte ptr 0x40[BX],0x00 
0B6C    75 3A                     JNE         L$99 
0B6E    8E DA                     MOV         DS,DX 
0B70    C5 1C                     LDS         BX,dword ptr [SI] 
0B72    8B 87 5A 02               MOV         AX,word ptr 0x25a[BX] 
0B76    8B 97 5C 02               MOV         DX,word ptr 0x25c[BX] 
0B7A    EB 05                     JMP         L$95 
0B7C                          L$94:
0B7C    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
0B81                          L$95:
0B81    85 D2                     TEST        DX,DX 
0B83    75 04                     JNE         L$96 
0B85    85 C0                     TEST        AX,AX 
0B87    74 1F                     JE          L$99 
0B89                          L$96:
0B89    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0B8C    8B 8C 08 10               MOV         CX,word ptr 0x1008[SI] 
0B90    8B 9C 0A 10               MOV         BX,word ptr 0x100a[SI] 
0B94    39 DA                     CMP         DX,BX 
0B96    75 07                     JNE         L$98 
0B98    39 C8                     CMP         AX,CX 
0B9A    75 03                     JNE         L$98 
0B9C                          L$97:
0B9C    E9 B8 FD                  JMP         L$76 
0B9F                          L$98:
0B9F    3B 56 FC                  CMP         DX,word ptr -0x4[BP] 
0BA2    75 D8                     JNE         L$94 
0BA4    39 F8                     CMP         AX,DI 
0BA6    75 D4                     JNE         L$94 
0BA8                          L$99:
0BA8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0BAB    8B 1C                     MOV         BX,word ptr [SI] 
0BAD    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
0BB0    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0BB3    81 C3 26 1F               ADD         BX,0x1f26 
0BB7    89 F0                     MOV         AX,SI 
0BB9    8C DA                     MOV         DX,DS 
0BBB    0E                        PUSH        CS 
0BBC    E8 00 00                  CALL        int far PageRenderer::GetDrawOffsetY() 
0BBF    89 C2                     MOV         DX,AX 
0BC1    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0BC4    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
0BC7    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0BCA    01 C8                     ADD         AX,CX 
0BCC    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0BCF    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
0BD3    7C 2A                     JL          L$101 
0BD5    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0BD8    85 C0                     TEST        AX,AX 
0BDA    7C 23                     JL          L$101 
0BDC    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0BDF    3B 45 09                  CMP         AX,word ptr 0x9[DI] 
0BE2    7E 06                     JLE         L$100 
0BE4    8B 45 09                  MOV         AX,word ptr 0x9[DI] 
0BE7    89 46 0C                  MOV         word ptr 0xc[BP],AX 
0BEA                          L$100:
0BEA    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0BED    8B 45 05                  MOV         AX,word ptr 0x5[DI] 
0BF0    03 46 0A                  ADD         AX,word ptr 0xa[BP] 
0BF3    01 D0                     ADD         AX,DX 
0BF5    8B 5D 05                  MOV         BX,word ptr 0x5[DI] 
0BF8    03 5E 0C                  ADD         BX,word ptr 0xc[BP] 
0BFB    01 DA                     ADD         DX,BX 
0BFD    EB 0D                     JMP         L$102 
0BFF                          L$101:
0BFF    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0C02    8B 45 05                  MOV         AX,word ptr 0x5[DI] 
0C05    01 D0                     ADD         AX,DX 
0C07    8B 55 09                  MOV         DX,word ptr 0x9[DI] 
0C0A    01 C2                     ADD         DX,AX 
0C0C                          L$102:
0C0C    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
0C0F    7F 8B                     JG          L$97 
0C11    39 CA                     CMP         DX,CX 
0C13    7C 87                     JL          L$97 
0C15    39 C8                     CMP         AX,CX 
0C17    7D 02                     JGE         L$103 
0C19    89 C8                     MOV         AX,CX 
0C1B                          L$103:
0C1B    3B 56 FA                  CMP         DX,word ptr -0x6[BP] 
0C1E    7E 03                     JLE         L$104 
0C20    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0C23                          L$104:
0C23    52                        PUSH        DX 
0C24    50                        PUSH        AX 
0C25    89 FB                     MOV         BX,DI 
0C27    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0C2A    89 F0                     MOV         AX,SI 
0C2C    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0C2F    0E                        PUSH        CS 
0C30    E8 00 00                  CALL        void far PageRenderer::AddToQueue( Node far *, int, int ) 
0C33    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0C38    C4 0F                     LES         CX,dword ptr [BX] 
0C3A    89 D8                     MOV         AX,BX 
0C3C    8C DA                     MOV         DX,DS 
0C3E    89 CB                     MOV         BX,CX 
0C40    26 FF 5F 0C               CALL        dword ptr ES:0xc[BX] 
0C44    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C47    8B 14                     MOV         DX,word ptr [SI] 
0C49    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
0C4C    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0C4F    81 C2 26 1F               ADD         DX,0x1f26 
0C53    89 56 F4                  MOV         word ptr -0xc[BP],DX 
0C56    8C D1                     MOV         CX,SS 
0C58    8D 5E E2                  LEA         BX,-0x1e[BP] 
0C5B    89 F0                     MOV         AX,SI 
0C5D    8C DA                     MOV         DX,DS 
0C5F    0E                        PUSH        CS 
0C60    E8 00 00                  CALL        void far PageRenderer::InitContext( DrawContext far & ) 
0C63    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
0C66    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
0C69    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0C6C    03 47 06                  ADD         AX,word ptr 0x6[BX] 
0C6F    89 46 EC                  MOV         word ptr -0x14[BP],AX 
0C72    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C75    C5 1C                     LDS         BX,dword ptr [SI] 
0C77    81 C3 22 1D               ADD         BX,0x1d22 
0C7B    8B 87 6C 02               MOV         AX,word ptr 0x26c[BX] 
0C7F    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0C82    F7 5E EE                  NEG         word ptr -0x12[BP] 
0C85    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C88    C5 1C                     LDS         BX,dword ptr [SI] 
0C8A    81 C3 22 1D               ADD         BX,0x1d22 
0C8E    8B 87 6E 02               MOV         AX,word ptr 0x26e[BX] 
0C92    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
0C95    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
0C98    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0C9B    29 C2                     SUB         DX,AX 
0C9D    89 56 F0                  MOV         word ptr -0x10[BP],DX 
0CA0    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
0CA4    7C 37                     JL          L$105 
0CA6    83 7E 0C 00               CMP         word ptr 0xc[BP],0x0000 
0CAA    7C 31                     JL          L$105 
0CAC    C5 5E E2                  LDS         BX,dword ptr -0x1e[BP] 
0CAF    8B 5F 0A                  MOV         BX,word ptr 0xa[BX] 
0CB2    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0CB5    8B 5E E2                  MOV         BX,word ptr -0x1e[BP] 
0CB8    8E 47 0C                  MOV         ES,word ptr 0xc[BX] 
0CBB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0CBE    C5 1C                     LDS         BX,dword ptr [SI] 
0CC0    8A 87 42 02               MOV         AL,byte ptr 0x242[BX] 
0CC4    30 E4                     XOR         AH,AH 
0CC6    50                        PUSH        AX 
0CC7    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0CCA    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
0CCD    50                        PUSH        AX 
0CCE    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0CD1    FF 75 07                  PUSH        word ptr 0x7[DI] 
0CD4    8B 45 05                  MOV         AX,word ptr 0x5[DI] 
0CD7    03 46 0A                  ADD         AX,word ptr 0xa[BP] 
0CDA    50                        PUSH        AX 
0CDB    EB 27                     JMP         L$106 
0CDD                          L$105:
0CDD    C5 5E E2                  LDS         BX,dword ptr -0x1e[BP] 
0CE0    8B 5F 0A                  MOV         BX,word ptr 0xa[BX] 
0CE3    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0CE6    8B 5E E2                  MOV         BX,word ptr -0x1e[BP] 
0CE9    8E 47 0C                  MOV         ES,word ptr 0xc[BX] 
0CEC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0CEF    C5 1C                     LDS         BX,dword ptr [SI] 
0CF1    8A 87 42 02               MOV         AL,byte ptr 0x242[BX] 
0CF5    30 E4                     XOR         AH,AH 
0CF7    50                        PUSH        AX 
0CF8    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0CFB    FF 75 09                  PUSH        word ptr 0x9[DI] 
0CFE    FF 75 07                  PUSH        word ptr 0x7[DI] 
0D01    FF 75 05                  PUSH        word ptr 0x5[DI] 
0D04                          L$106:
0D04    FF 75 03                  PUSH        word ptr 0x3[DI] 
0D07    8C D1                     MOV         CX,SS 
0D09    8D 5E E2                  LEA         BX,-0x1e[BP] 
0D0C    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
0D0F    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
0D12    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
0D15    26 FF 5C 0C               CALL        dword ptr ES:0xc[SI] 
0D19    E9 2C FC                  JMP         L$75 

Routine Size: 458 bytes,    Routine Base: Render_TEXT + 0B52

0D1C                          void far PageRenderer::MarkPageLayoutComplete():
0D1C    53                        PUSH        BX 
0D1D    51                        PUSH        CX 
0D1E    56                        PUSH        SI 
0D1F    57                        PUSH        DI 
0D20    89 C6                     MOV         SI,AX 
0D22    89 D7                     MOV         DI,DX 
0D24    8E DA                     MOV         DS,DX 
0D26    8B 9C 08 10               MOV         BX,word ptr 0x1008[SI] 
0D2A    8B 8C 0A 10               MOV         CX,word ptr 0x100a[SI] 
0D2E    85 C9                     TEST        CX,CX 
0D30    75 10                     JNE         L$107 
0D32    85 DB                     TEST        BX,BX 
0D34    75 0C                     JNE         L$107 
0D36    C5 1C                     LDS         BX,dword ptr [SI] 
0D38    8B 87 5A 02               MOV         AX,word ptr 0x25a[BX] 
0D3C    8B 8F 5C 02               MOV         CX,word ptr 0x25c[BX] 
0D40    89 C3                     MOV         BX,AX 
0D42                          L$107:
0D42    85 C9                     TEST        CX,CX 
0D44    75 07                     JNE         L$109 
0D46    85 DB                     TEST        BX,BX 
0D48    75 03                     JNE         L$109 
0D4A                          L$108:
0D4A    E9 11 F4                  JMP         L$7 
0D4D                          L$109:
0D4D    89 D8                     MOV         AX,BX 
0D4F    89 CA                     MOV         DX,CX 
0D51    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
0D56    85 D2                     TEST        DX,DX 
0D58    75 0E                     JNE         L$110 
0D5A    85 C0                     TEST        AX,AX 
0D5C    75 0A                     JNE         L$110 
0D5E    89 F0                     MOV         AX,SI 
0D60    89 FA                     MOV         DX,DI 
0D62    0E                        PUSH        CS 
0D63    E8 00 00                  CALL        void far PageRenderer::MarkNodeLayoutComplete( Node far * ) 
0D66    EB E2                     JMP         L$108 
0D68                          L$110:
0D68    89 C3                     MOV         BX,AX 
0D6A    89 D1                     MOV         CX,DX 
0D6C    EB D4                     JMP         L$107 

Routine Size: 82 bytes,    Routine Base: Render_TEXT + 0D1C

0D6E                          void far PageRenderer::InvertNode( Node far * ):
0D6E    56                        PUSH        SI 
0D6F    57                        PUSH        DI 
0D70    55                        PUSH        BP 
0D71    89 E5                     MOV         BP,SP 
0D73    83 EC 18                  SUB         SP,0x0018 
0D76    89 C6                     MOV         SI,AX 
0D78    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0D7B    89 DF                     MOV         DI,BX 
0D7D    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0D80    85 C9                     TEST        CX,CX 
0D82    75 07                     JNE         L$112 
0D84    85 DB                     TEST        BX,BX 
0D86    75 03                     JNE         L$112 
0D88                          L$111:
0D88    E9 E4 F2                  JMP         L$1 
0D8B                          L$112:
0D8B    B1 07                     MOV         CL,0x07 
0D8D    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0D90    8A 45 02                  MOV         AL,byte ptr 0x2[DI] 
0D93    D2 E8                     SHR         AL,CL 
0D95    84 C0                     TEST        AL,AL 
0D97    74 EF                     JE          L$111 
0D99    8C D9                     MOV         CX,DS 
0D9B    89 F0                     MOV         AX,SI 
0D9D    0E                        PUSH        CS 
0D9E    E8 00 00                  CALL        bool far PageRenderer::IsInRenderQueue( Node far * ) 
0DA1    84 C0                     TEST        AL,AL 
0DA3    75 E3                     JNE         L$111 
0DA5    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0DAA    C4 0F                     LES         CX,dword ptr [BX] 
0DAC    89 D8                     MOV         AX,BX 
0DAE    8C DA                     MOV         DX,DS 
0DB0    89 CB                     MOV         BX,CX 
0DB2    26 FF 5F 0C               CALL        dword ptr ES:0xc[BX] 
0DB6    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0DB9    8B 1C                     MOV         BX,word ptr [SI] 
0DBB    8B 4C 02                  MOV         CX,word ptr 0x2[SI] 
0DBE    89 4E FA                  MOV         word ptr -0x6[BP],CX 
0DC1    81 C3 26 1F               ADD         BX,0x1f26 
0DC5    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0DC8    8C D1                     MOV         CX,SS 
0DCA    8D 5E E8                  LEA         BX,-0x18[BP] 
0DCD    89 F0                     MOV         AX,SI 
0DCF    8C DA                     MOV         DX,DS 
0DD1    0E                        PUSH        CS 
0DD2    E8 00 00                  CALL        void far PageRenderer::InitContext( DrawContext far & ) 
0DD5    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0DD8    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
0DDB    03 4F 06                  ADD         CX,word ptr 0x6[BX] 
0DDE    89 4E F2                  MOV         word ptr -0xe[BP],CX 
0DE1    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0DE4    C5 1C                     LDS         BX,dword ptr [SI] 
0DE6    81 C3 22 1D               ADD         BX,0x1d22 
0DEA    8B 9F 6C 02               MOV         BX,word ptr 0x26c[BX] 
0DEE    89 5E F4                  MOV         word ptr -0xc[BP],BX 
0DF1    F7 5E F4                  NEG         word ptr -0xc[BP] 
0DF4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0DF7    C5 1C                     LDS         BX,dword ptr [SI] 
0DF9    81 C3 22 1D               ADD         BX,0x1d22 
0DFD    8B 9F 6E 02               MOV         BX,word ptr 0x26e[BX] 
0E01    C5 76 F8                  LDS         SI,dword ptr -0x8[BP] 
0E04    8B 4C 02                  MOV         CX,word ptr 0x2[SI] 
0E07    29 D9                     SUB         CX,BX 
0E09    89 4E F6                  MOV         word ptr -0xa[BP],CX 
0E0C    C5 5E E8                  LDS         BX,dword ptr -0x18[BP] 
0E0F    C5 77 0A                  LDS         SI,dword ptr 0xa[BX] 
0E12    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
0E15    26 FF 75 09               PUSH        word ptr ES:0x9[DI] 
0E19    26 FF 75 07               PUSH        word ptr ES:0x7[DI] 
0E1D    26 FF 75 05               PUSH        word ptr ES:0x5[DI] 
0E21    26 FF 75 03               PUSH        word ptr ES:0x3[DI] 
0E25    8C D1                     MOV         CX,SS 
0E27    8D 5E E8                  LEA         BX,-0x18[BP] 
0E2A    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
0E2D    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
0E30    FF 5C 10                  CALL        dword ptr 0x10[SI] 
0E33    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0E38    C4 37                     LES         SI,dword ptr [BX] 
0E3A    89 D8                     MOV         AX,BX 
0E3C    8C DA                     MOV         DX,DS 
0E3E    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
0E42    E9 2A F2                  JMP         L$1 

Routine Size: 215 bytes,    Routine Base: Render_TEXT + 0D6E

No disassembly errors

List of external references

SYMBOL
-------
App far * far App::app	06F8 0B41 0B46 
AppConfig far App::config
			06EF 
bool far AppInterface::IsInterfaceNode( Node far * )
			0994 
bool far Node::IsChildOf( Node far * )
			07E5 
bool far PageRenderer::IsInRenderQueue( Node far * )
			0D9F 
bool far PageRenderer::IsRenderableNode( Node far * )
			0502 0AD0 
clock_			05D8 0730 
InputDriver far * far Platform::input
			00CE 012A 01C1 0210 0316 0400 0618 071F 0746 08ED 094B 0C36 0DA8 0E36 
int far PageRenderer::GetDrawOffsetY()
			0496 0610 0A56 0BBD 
memcpy_			0821 
NetworkDriver far * far Platform::network
			0704 0709 
Node far * far Node::GetNextInTree()
			04E3 093D 0A6F 0AA8 0B7D 0D52 
NodeHandler far * far Node::nodeHandlers[]
			06A9 0919 
VideoDriver far * far Platform::video
			002C 010D 033A 037F 03E3 0973 09A7 09B9 
void far AppInterface::UpdatePageScrollBar()
			0B4C 
void far PageRenderer::AddToQueue( Node far *, int, int )
			053C 0B1D 0C31 
void far PageRenderer::FindOverlappingNodesInScreenRegion( int, int )
			0159 0229 0311 
void far PageRenderer::InitContext( DrawContext far & )
			00F6 01B7 032F 05F4 0C61 0DD3 
void far PageRenderer::MarkNodeLayoutComplete( Node far * )
			0D64 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Render_DATA1 PARA USE16 00000000 bytes

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'Render_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$113 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$114 
0018                          L$113:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$115 
0026                          L$114:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$115:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'Render_TEXT' 0000002F bytes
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
bool far PageRenderer::DoesOverlapWithContext( Node far *, DrawContext far & )
			Render_TEXT		00000582
bool far PageRenderer::IsInRenderQueue( Node far * )
			Render_TEXT		0000089E
bool far PageRenderer::IsRenderableNode( Node far * )
			Render_TEXT		00000413
far PageRenderer::PageRenderer( App far & )
			Render_TEXT		00000000
int far PageRenderer::GetDrawOffsetY()
			Render_TEXT		00000454
void far PageRenderer::AddToQueue( Node far *, int, int )
			Render_TEXT		00000755
void far PageRenderer::ClampContextToRect( DrawContext far &, Rect far & )
			Render_TEXT		00000075
void far PageRenderer::DrawAll( DrawContext far &, Node far * )
			Render_TEXT		000008DF
void far PageRenderer::FindOverlappingNodesInScreenRegion( int, int )
			Render_TEXT		00000476
void far PageRenderer::GenerateDrawContext( DrawContext far &, Node far * )
			Render_TEXT		0000095F
void far PageRenderer::Init()
			Render_TEXT		00000555
void far PageRenderer::InitContext( DrawContext far & )
			Render_TEXT		0000001C
void far PageRenderer::InvertNode( Node far * )
			Render_TEXT		00000D6E
void far PageRenderer::MarkNodeDirty( Node far *, int, int )
			Render_TEXT		00000B52
void far PageRenderer::MarkNodeLayoutComplete( Node far * )
			Render_TEXT		00000A34
void far PageRenderer::MarkPageLayoutComplete()
			Render_TEXT		00000D1C
void far PageRenderer::MarkScreenRegionDirty( int, int, int, int )
			Render_TEXT		00000163
void far PageRenderer::OnPageScroll( int )
			Render_TEXT		0000022E
void far PageRenderer::RefreshAll()
			Render_TEXT		000000BC
void far PageRenderer::Reset()
			Render_TEXT		00000555
void far PageRenderer::Update()
			Render_TEXT		000005B2
