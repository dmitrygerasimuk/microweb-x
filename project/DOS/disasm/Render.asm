Module: F:\DOS\MICROWEB\dev\src\Render.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Render_TEXT BYTE USE16 00000E50 bytes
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
00B9    E9 AA 08                  JMP         L$80 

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
022B    E9 34 07                  JMP         L$79 

Routine Size: 203 bytes,    Routine Base: Render_TEXT + 0163

022E                          void far PageRenderer::OnPageScroll( int ):
022E    51                        PUSH        CX 
022F    56                        PUSH        SI 
0230    57                        PUSH        DI 
0231    55                        PUSH        BP 
0232    89 E5                     MOV         BP,SP 
0234    83 EC 1C                  SUB         SP,0x001c 
0237    50                        PUSH        AX 
0238    52                        PUSH        DX 
0239    53                        PUSH        BX 
023A    85 DB                     TEST        BX,BX 
023C    74 2C                     JE          L$12 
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
0262    8B 5E E2                  MOV         BX,word ptr -0x1e[BP] 
0265    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0268    EB 04                     JMP         L$14 
026A                          L$12:
026A    E9 AA 01                  JMP         L$29 
026D                          L$13:
026D    40                        INC         AX 
026E                          L$14:
026E    8E 5E E0                  MOV         DS,word ptr -0x20[BP] 
0271    8B 5E E2                  MOV         BX,word ptr -0x1e[BP] 
0274    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0277    7D 6C                     JGE         L$19 
0279    B1 03                     MOV         CL,0x03 
027B    89 C3                     MOV         BX,AX 
027D    D3 E3                     SHL         BX,CL 
027F    8B 56 E2                  MOV         DX,word ptr -0x1e[BP] 
0282    83 C2 08                  ADD         DX,0x0008 
0285    01 D3                     ADD         BX,DX 
0287    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
028A    29 57 06                  SUB         word ptr 0x6[BX],DX 
028D    29 57 04                  SUB         word ptr 0x4[BX],DX 
0290    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
0293    3B 56 FE                  CMP         DX,word ptr -0x2[BP] 
0296    7D 06                     JGE         L$15 
0298    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
029B    89 57 04                  MOV         word ptr 0x4[BX],DX 
029E                          L$15:
029E    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
02A1    3B 56 FC                  CMP         DX,word ptr -0x4[BP] 
02A4    7E 06                     JLE         L$16 
02A6    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
02A9    89 57 06                  MOV         word ptr 0x6[BX],DX 
02AC                          L$16:
02AC    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
02AF    3B 57 04                  CMP         DX,word ptr 0x4[BX] 
02B2    7F B9                     JG          L$13 
02B4    89 C2                     MOV         DX,AX 
02B6    8E 5E E0                  MOV         DS,word ptr -0x20[BP] 
02B9    8B 5E E2                  MOV         BX,word ptr -0x1e[BP] 
02BC    FF 4F 06                  DEC         word ptr 0x6[BX] 
02BF    B1 03                     MOV         CL,0x03 
02C1    8E 5E E0                  MOV         DS,word ptr -0x20[BP] 
02C4    EB 14                     JMP         L$18 
02C6                          L$17:
02C6    89 D3                     MOV         BX,DX 
02C8    D3 E3                     SHL         BX,CL 
02CA    03 5E E2                  ADD         BX,word ptr -0x1e[BP] 
02CD    1E                        PUSH        DS 
02CE    07                        POP         ES 
02CF    8D 7F 08                  LEA         DI,0x8[BX] 
02D2    8D 77 10                  LEA         SI,0x10[BX] 
02D5    A5                        MOVSW       
02D6    A5                        MOVSW       
02D7    A5                        MOVSW       
02D8    A5                        MOVSW       
02D9    42                        INC         DX 
02DA                          L$18:
02DA    8B 5E E2                  MOV         BX,word ptr -0x1e[BP] 
02DD    3B 57 06                  CMP         DX,word ptr 0x6[BX] 
02E0    7C E4                     JL          L$17 
02E2    48                        DEC         AX 
02E3    EB 88                     JMP         L$13 
02E5                          L$19:
02E5    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
02E8    85 C0                     TEST        AX,AX 
02EA    7E 13                     JLE         L$21 
02EC    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
02EF    29 C3                     SUB         BX,AX 
02F1    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
02F4    39 C3                     CMP         BX,AX 
02F6    7D 02                     JGE         L$20 
02F8    89 C3                     MOV         BX,AX 
02FA                          L$20:
02FA    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
02FD    EB 15                     JMP         L$23 
02FF                          L$21:
02FF    7D 1D                     JGE         L$24 
0301    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0304    2B 46 DE                  SUB         AX,word ptr -0x22[BP] 
0307    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
030A    7E 03                     JLE         L$22 
030C    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
030F                          L$22:
030F    89 C1                     MOV         CX,AX 
0311    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
0314                          L$23:
0314    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
0317    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
031A    0E                        PUSH        CS 
031B    E8 00 00                  CALL        void far PageRenderer::FindOverlappingNodesInScreenRegion( int, int ) 
031E                          L$24:
031E    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0323    C4 37                     LES         SI,dword ptr [BX] 
0325    89 D8                     MOV         AX,BX 
0327    8C DA                     MOV         DX,DS 
0329    26 FF 5C 0C               CALL        dword ptr ES:0xc[SI] 
032D    8C D1                     MOV         CX,SS 
032F    8D 5E E4                  LEA         BX,-0x1c[BP] 
0332    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
0335    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
0338    0E                        PUSH        CS 
0339    E8 00 00                  CALL        void far PageRenderer::InitContext( DrawContext far & ) 
033C    83 7E DE 00               CMP         word ptr -0x22[BP],0x0000 
0340    7E 48                     JLE         L$26 
0342    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0347    C5 77 04                  LDS         SI,dword ptr 0x4[BX] 
034A    8B 5C 0A                  MOV         BX,word ptr 0xa[SI] 
034D    89 5E F6                  MOV         word ptr -0xa[BP],BX 
0350    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
0353    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0356    FF 76 DE                  PUSH        word ptr -0x22[BP] 
0359    C4 5E F8                  LES         BX,dword ptr -0x8[BP] 
035C    26 FF 77 04               PUSH        word ptr ES:0x4[BX] 
0360    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
0363    2B 7E DE                  SUB         DI,word ptr -0x22[BP] 
0366    89 F9                     MOV         CX,DI 
0368    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
036B    89 F0                     MOV         AX,SI 
036D    8C DA                     MOV         DX,DS 
036F    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
0372    8B 76 F6                  MOV         SI,word ptr -0xa[BP] 
0375    FF 5C 20                  CALL        dword ptr 0x20[SI] 
0378    89 7E EA                  MOV         word ptr -0x16[BP],DI 
037B    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
037E    39 C7                     CMP         DI,AX 
0380    7D 03                     JGE         L$25 
0382    89 46 EA                  MOV         word ptr -0x16[BP],AX 
0385                          L$25:
0385    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0388    EB 43                     JMP         L$27 
038A                          L$26:
038A    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
038F    C5 77 04                  LDS         SI,dword ptr 0x4[BX] 
0392    8B 5C 0A                  MOV         BX,word ptr 0xa[SI] 
0395    89 5E F4                  MOV         word ptr -0xc[BP],BX 
0398    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
039B    89 46 F6                  MOV         word ptr -0xa[BP],AX 
039E    FF 76 DE                  PUSH        word ptr -0x22[BP] 
03A1    C4 5E F8                  LES         BX,dword ptr -0x8[BP] 
03A4    26 FF 77 04               PUSH        word ptr ES:0x4[BX] 
03A8    8B 7E FE                  MOV         DI,word ptr -0x2[BP] 
03AB    2B 7E DE                  SUB         DI,word ptr -0x22[BP] 
03AE    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
03B1    89 FB                     MOV         BX,DI 
03B3    89 F0                     MOV         AX,SI 
03B5    8C DA                     MOV         DX,DS 
03B7    C5 76 F4                  LDS         SI,dword ptr -0xc[BP] 
03BA    FF 5C 20                  CALL        dword ptr 0x20[SI] 
03BD    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
03C0    89 46 EA                  MOV         word ptr -0x16[BP],AX 
03C3    89 7E EE                  MOV         word ptr -0x12[BP],DI 
03C6    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
03C9    39 C7                     CMP         DI,AX 
03CB    7E 03                     JLE         L$28 
03CD                          L$27:
03CD    89 46 EE                  MOV         word ptr -0x12[BP],AX 
03D0                          L$28:
03D0    C5 5E E4                  LDS         BX,dword ptr -0x1c[BP] 
03D3    C4 77 0A                  LES         SI,dword ptr 0xa[BX] 
03D6    8E 5E E0                  MOV         DS,word ptr -0x20[BP] 
03D9    8B 5E E2                  MOV         BX,word ptr -0x1e[BP] 
03DC    8B 1F                     MOV         BX,word ptr [BX] 
03DE    8B 7E E2                  MOV         DI,word ptr -0x1e[BP] 
03E1    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
03E4    8A 87 42 02               MOV         AL,byte ptr 0x242[BX] 
03E8    30 E4                     XOR         AH,AH 
03EA    50                        PUSH        AX 
03EB    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
03F0    FF 77 02                  PUSH        word ptr 0x2[BX] 
03F3    FF 37                     PUSH        word ptr [BX] 
03F5    30 C0                     XOR         AL,AL 
03F7    50                        PUSH        AX 
03F8    50                        PUSH        AX 
03F9    8C D1                     MOV         CX,SS 
03FB    8D 5E E4                  LEA         BX,-0x1c[BP] 
03FE    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
0401    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
0404    26 FF 5C 0C               CALL        dword ptr ES:0xc[SI] 
0408    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
040D    C4 37                     LES         SI,dword ptr [BX] 
040F    89 D8                     MOV         AX,BX 
0411    8C DA                     MOV         DX,DS 
0413    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
0417                          L$29:
0417    89 EC                     MOV         SP,BP 
0419    5D                        POP         BP 
041A    5F                        POP         DI 
041B    5E                        POP         SI 
041C    59                        POP         CX 
041D    CB                        RETF        

Routine Size: 496 bytes,    Routine Base: Render_TEXT + 022E

041E                          bool far PageRenderer::IsRenderableNode( Node far * ):
041E    56                        PUSH        SI 
041F    89 DE                     MOV         SI,BX 
0421    8E D9                     MOV         DS,CX 
0423    8E C1                     MOV         ES,CX 
0425    83 C3 07                  ADD         BX,0x0007 
0428    83 3F 00                  CMP         word ptr [BX],0x0000 
042B    75 0D                     JNE         L$31 
042D    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0430    85 C0                     TEST        AX,AX 
0432    75 06                     JNE         L$31 
0434    5E                        POP         SI 
0435    CB                        RETF        
0436                          L$30:
0436    30 C0                     XOR         AL,AL 
0438    5E                        POP         SI 
0439    CB                        RETF        
043A                          L$31:
043A    8A 5C 02                  MOV         BL,byte ptr 0x2[SI] 
043D    80 E3 7F                  AND         BL,0x7f 
0440    80 F3 C0                  XOR         BL,0xc0 
0443    80 C3 40                  ADD         BL,0x40 
0446    80 FB 05                  CMP         BL,0x05 
0449    72 10                     JB          L$33 
044B    76 E9                     JBE         L$30 
044D    80 FB 0A                  CMP         BL,0x0a 
0450    74 E4                     JE          L$30 
0452    80 FB 06                  CMP         BL,0x06 
0455                          L$32:
0455    74 DF                     JE          L$30 
0457    B0 01                     MOV         AL,0x01 
0459    5E                        POP         SI 
045A    CB                        RETF        
045B                          L$33:
045B    84 DB                     TEST        BL,BL 
045D    EB F6                     JMP         L$32 

Routine Size: 65 bytes,    Routine Base: Render_TEXT + 041E

045F                          int far PageRenderer::GetDrawOffsetY():
045F    53                        PUSH        BX 
0460    56                        PUSH        SI 
0461    89 C3                     MOV         BX,AX 
0463    8E DA                     MOV         DS,DX 
0465    C5 07                     LDS         AX,dword ptr [BX] 
0467    89 C3                     MOV         BX,AX 
0469    81 C3 26 1F               ADD         BX,0x1f26 
046D    89 C6                     MOV         SI,AX 
046F    81 C6 22 1D               ADD         SI,0x1d22 
0473    8B 84 6A 02               MOV         AX,word ptr 0x26a[SI] 
0477    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
047A    29 C2                     SUB         DX,AX 
047C    89 D0                     MOV         AX,DX 
047E    5E                        POP         SI 
047F    5B                        POP         BX 
0480    CB                        RETF        

Routine Size: 34 bytes,    Routine Base: Render_TEXT + 045F

0481                          void far PageRenderer::FindOverlappingNodesInScreenRegion( int, int ):
0481    56                        PUSH        SI 
0482    57                        PUSH        DI 
0483    55                        PUSH        BP 
0484    89 E5                     MOV         BP,SP 
0486    83 EC 0A                  SUB         SP,0x000a 
0489    89 C6                     MOV         SI,AX 
048B    89 56 FE                  MOV         word ptr -0x2[BP],DX 
048E    89 5E FA                  MOV         word ptr -0x6[BP],BX 
0491    89 4E F8                  MOV         word ptr -0x8[BP],CX 
0494    8E DA                     MOV         DS,DX 
0496    8B 1C                     MOV         BX,word ptr [SI] 
0498    8B 4C 02                  MOV         CX,word ptr 0x2[SI] 
049B    81 C3 26 1F               ADD         BX,0x1f26 
049F    0E                        PUSH        CS 
04A0    E8 00 00                  CALL        int far PageRenderer::GetDrawOffsetY() 
04A3    89 46 F6                  MOV         word ptr -0xa[BP],AX 
04A6    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
04A9    8E D9                     MOV         DS,CX 
04AB    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
04AE    7D 06                     JGE         L$34 
04B0    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
04B3    89 46 FA                  MOV         word ptr -0x6[BP],AX 
04B6                          L$34:
04B6    8E D9                     MOV         DS,CX 
04B8    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
04BB    03 47 06                  ADD         AX,word ptr 0x6[BX] 
04BE    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
04C1    7D 03                     JGE         L$35 
04C3    89 46 F8                  MOV         word ptr -0x8[BP],AX 
04C6                          L$35:
04C6    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04C9    8B 94 08 10               MOV         DX,word ptr 0x1008[SI] 
04CD    8B 84 0A 10               MOV         AX,word ptr 0x100a[SI] 
04D1    85 C0                     TEST        AX,AX 
04D3    75 07                     JNE         L$37 
04D5    85 D2                     TEST        DX,DX 
04D7    75 03                     JNE         L$37 
04D9                          L$36:
04D9    E9 93 FB                  JMP         L$1 
04DC                          L$37:
04DC    C5 1C                     LDS         BX,dword ptr [SI] 
04DE    8B BF 5A 02               MOV         DI,word ptr 0x25a[BX] 
04E2    8B 97 5C 02               MOV         DX,word ptr 0x25c[BX] 
04E6    EB 0C                     JMP         L$39 
04E8                          L$38:
04E8    89 F8                     MOV         AX,DI 
04EA    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
04ED    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
04F2    89 C7                     MOV         DI,AX 
04F4                          L$39:
04F4    89 56 FC                  MOV         word ptr -0x4[BP],DX 
04F7    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
04FA    85 C0                     TEST        AX,AX 
04FC    75 04                     JNE         L$40 
04FE    85 FF                     TEST        DI,DI 
0500    74 D7                     JE          L$36 
0502                          L$40:
0502    89 FB                     MOV         BX,DI 
0504    89 C1                     MOV         CX,AX 
0506    89 F0                     MOV         AX,SI 
0508    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
050B    0E                        PUSH        CS 
050C    E8 00 00                  CALL        bool far PageRenderer::IsRenderableNode( Node far * ) 
050F    84 C0                     TEST        AL,AL 
0511    74 36                     JE          L$43 
0513    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0516    8B 5D 05                  MOV         BX,word ptr 0x5[DI] 
0519    03 5E F6                  ADD         BX,word ptr -0xa[BP] 
051C    8B 45 09                  MOV         AX,word ptr 0x9[DI] 
051F    01 D8                     ADD         AX,BX 
0521    3B 5E FA                  CMP         BX,word ptr -0x6[BP] 
0524    7D 03                     JGE         L$41 
0526    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0529                          L$41:
0529    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
052C    7E 03                     JLE         L$42 
052E    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0531                          L$42:
0531    89 C2                     MOV         DX,AX 
0533    29 DA                     SUB         DX,BX 
0535    85 D2                     TEST        DX,DX 
0537    7E 10                     JLE         L$43 
0539    50                        PUSH        AX 
053A    53                        PUSH        BX 
053B    89 FB                     MOV         BX,DI 
053D    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0540    89 F0                     MOV         AX,SI 
0542    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0545    0E                        PUSH        CS 
0546    E8 00 00                  CALL        void far PageRenderer::AddToQueue( Node far *, int, int ) 
0549                          L$43:
0549    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
054C    8B 94 08 10               MOV         DX,word ptr 0x1008[SI] 
0550    8B 84 0A 10               MOV         AX,word ptr 0x100a[SI] 
0554    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
0557    75 8F                     JNE         L$38 
0559    39 D7                     CMP         DI,DX 
055B    75 8B                     JNE         L$38 
055D    E9 0F FB                  JMP         L$1 

Routine Size: 223 bytes,    Routine Base: Render_TEXT + 0481

0560                          void far PageRenderer::Init():

Routine Size: 0 bytes,    Routine Base: Render_TEXT + 0560

0560                          void far PageRenderer::Reset():
0560    53                        PUSH        BX 
0561    56                        PUSH        SI 
0562    89 C3                     MOV         BX,AX 
0564    8E DA                     MOV         DS,DX 
0566    8D 77 04                  LEA         SI,0x4[BX] 
0569    C7 44 02 00 00            MOV         word ptr 0x2[SI],0x0000 
056E    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
0571    89 04                     MOV         word ptr [SI],AX 
0573    C7 87 08 10 00 00         MOV         word ptr 0x1008[BX],0x0000 
0579    C7 87 0A 10 00 00         MOV         word ptr 0x100a[BX],0x0000 
057F    C7 87 0C 10 00 00         MOV         word ptr 0x100c[BX],0x0000 
0585    C6 87 0E 10 00            MOV         byte ptr 0x100e[BX],0x00 
058A    5E                        POP         SI 
058B    5B                        POP         BX 
058C    CB                        RETF        

Routine Size: 45 bytes,    Routine Base: Render_TEXT + 0560

058D                          bool far PageRenderer::DoesOverlapWithContext( Node far *, DrawContext far & ):
058D    56                        PUSH        SI 
058E    55                        PUSH        BP 
058F    89 E5                     MOV         BP,SP 
0591    8E D9                     MOV         DS,CX 
0593    C4 76 08                  LES         SI,dword ptr 0x8[BP] 
0596    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
0599    26 03 44 0E               ADD         AX,word ptr ES:0xe[SI] 
059D    26 3B 44 0A               CMP         AX,word ptr ES:0xa[SI] 
05A1    7E 05                     JLE         L$45 
05A3                          L$44:
05A3    30 C0                     XOR         AL,AL 
05A5    E9 10 FB                  JMP         L$5 
05A8                          L$45:
05A8    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
05AB    03 47 09                  ADD         AX,word ptr 0x9[BX] 
05AE    26 03 44 0E               ADD         AX,word ptr ES:0xe[SI] 
05B2    26 3B 44 06               CMP         AX,word ptr ES:0x6[SI] 
05B6    7C EB                     JL          L$44 
05B8    B0 01                     MOV         AL,0x01 
05BA    E9 FB FA                  JMP         L$5 

Routine Size: 48 bytes,    Routine Base: Render_TEXT + 058D

05BD                          void far PageRenderer::Update():
05BD    53                        PUSH        BX 
05BE    51                        PUSH        CX 
05BF    56                        PUSH        SI 
05C0    57                        PUSH        DI 
05C1    55                        PUSH        BP 
05C2    89 E5                     MOV         BP,SP 
05C4    83 EC 1C                  SUB         SP,0x001c 
05C7    89 C6                     MOV         SI,AX 
05C9    89 56 F4                  MOV         word ptr -0xc[BP],DX 
05CC    8E DA                     MOV         DS,DX 
05CE    80 BC 0E 10 00            CMP         byte ptr 0x100e[SI],0x00 
05D3    74 03                     JE          L$47 
05D5                          L$46:
05D5    E9 83 FB                  JMP         L$6 
05D8                          L$47:
05D8    8D 5C 04                  LEA         BX,0x4[SI] 
05DB    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
05DE    2B 07                     SUB         AX,word ptr [BX] 
05E0    74 F3                     JE          L$46 
05E2    9A 00 00 00 00            CALL        clock_ 
05E7    05 C8 00                  ADD         AX,0x00c8 
05EA    89 46 FA                  MOV         word ptr -0x6[BP],AX 
05ED    83 D2 00                  ADC         DX,0x0000 
05F0    89 56 FC                  MOV         word ptr -0x4[BP],DX 
05F3    8C D1                     MOV         CX,SS 
05F5    8D 5E E4                  LEA         BX,-0x1c[BP] 
05F8    89 F0                     MOV         AX,SI 
05FA    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
05FD    0E                        PUSH        CS 
05FE    E8 00 00                  CALL        void far PageRenderer::InitContext( DrawContext far & ) 
0601    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
0604    C5 1C                     LDS         BX,dword ptr [SI] 
0606    81 C3 22 1D               ADD         BX,0x1d22 
060A    8B 87 68 02               MOV         AX,word ptr 0x268[BX] 
060E    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0611    F7 5E F0                  NEG         word ptr -0x10[BP] 
0614    89 F0                     MOV         AX,SI 
0616    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
0619    0E                        PUSH        CS 
061A    E8 00 00                  CALL        int far PageRenderer::GetDrawOffsetY() 
061D    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0620    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0625    C4 3F                     LES         DI,dword ptr [BX] 
0627    89 D8                     MOV         AX,BX 
0629    8C DA                     MOV         DX,DS 
062B    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
062F                          L$48:
062F    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
0632    8D 5C 04                  LEA         BX,0x4[SI] 
0635    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0638    2B 07                     SUB         AX,word ptr [BX] 
063A    75 03                     JNE         L$49 
063C    E9 0F 01                  JMP         L$57 
063F                          L$49:
063F    B1 03                     MOV         CL,0x03 
0641    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
0644    D3 E0                     SHL         AX,CL 
0646    8D 5C 08                  LEA         BX,0x8[SI] 
0649    8C D9                     MOV         CX,DS 
064B    01 C3                     ADD         BX,AX 
064D    C5 17                     LDS         DX,dword ptr [BX] 
064F    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
0653    8E C1                     MOV         ES,CX 
0655    26 8B 47 04               MOV         AX,word ptr ES:0x4[BX] 
0659    89 46 EA                  MOV         word ptr -0x16[BP],AX 
065C    26 8B 47 06               MOV         AX,word ptr ES:0x6[BX] 
0660    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0663    89 D7                     MOV         DI,DX 
0665    8A 45 02                  MOV         AL,byte ptr 0x2[DI] 
0668    24 7F                     AND         AL,0x7f 
066A    34 C0                     XOR         AL,0xc0 
066C    04 40                     ADD         AL,0x40 
066E    3C 03                     CMP         AL,0x03 
0670    75 2D                     JNE         L$50 
0672    80 7D 32 05               CMP         byte ptr 0x32[DI],0x05 
0676    75 27                     JNE         L$50 
0678    1E                        PUSH        DS 
0679    07                        POP         ES 
067A    83 C7 1C                  ADD         DI,0x001c 
067D    8A 05                     MOV         AL,byte ptr [DI] 
067F    84 C0                     TEST        AL,AL 
0681    76 1C                     JBE         L$50 
0683    3C 04                     CMP         AL,0x04 
0685    77 18                     JA          L$50 
0687    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
068A    05 10 00                  ADD         AX,0x0010 
068D    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
0690    7D 0D                     JGE         L$50 
0692    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0695    8E C1                     MOV         ES,CX 
0697    26 89 47 04               MOV         word ptr ES:0x4[BX],AX 
069B    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
069F                          L$50:
069F    89 D3                     MOV         BX,DX 
06A1    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
06A4    24 7F                     AND         AL,0x7f 
06A6    34 C0                     XOR         AL,0xc0 
06A8    04 40                     ADD         AL,0x40 
06AA    98                        CBW         
06AB    89 C3                     MOV         BX,AX 
06AD    D1 E3                     SHL         BX,0x01 
06AF    D1 E3                     SHL         BX,0x01 
06B1    36 C4 BF 00 00            LES         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
06B6    26 8B 05                  MOV         AX,word ptr ES:[DI] 
06B9    89 46 F6                  MOV         word ptr -0xa[BP],AX 
06BC    26 8B 45 02               MOV         AX,word ptr ES:0x2[DI] 
06C0    89 46 F8                  MOV         word ptr -0x8[BP],AX 
06C3    1E                        PUSH        DS 
06C4    52                        PUSH        DX 
06C5    8C D1                     MOV         CX,SS 
06C7    8D 5E E4                  LEA         BX,-0x1c[BP] 
06CA    89 F8                     MOV         AX,DI 
06CC    8C C2                     MOV         DX,ES 
06CE    C5 7E F6                  LDS         DI,dword ptr -0xa[BP] 
06D1    FF 1D                     CALL        dword ptr [DI] 
06D3    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
06D7    74 61                     JE          L$54 
06D9    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
06DC    8D 5C 04                  LEA         BX,0x4[SI] 
06DF    8B 07                     MOV         AX,word ptr [BX] 
06E1    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
06E4    7D 12                     JGE         L$51 
06E6    FF 07                     INC         word ptr [BX] 
06E8    8B 07                     MOV         AX,word ptr [BX] 
06EA    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
06ED    75 09                     JNE         L$51 
06EF    C7 07 00 00               MOV         word ptr [BX],0x0000 
06F3    8B 07                     MOV         AX,word ptr [BX] 
06F5    89 47 02                  MOV         word ptr 0x2[BX],AX 
06F8                          L$51:
06F8    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
06FC    24 01                     AND         AL,0x01 
06FE    75 27                     JNE         L$53 
0700    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
0705    80 BF 12 24 00            CMP         byte ptr 0x2412[BX],0x00 
070A    75 1B                     JNE         L$53 
070C    36 8B 1E 00 00            MOV         BX,word ptr SS:NetworkDriver far * far Platform::network 
0711    36 8B 16 02 00            MOV         DX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
0716    85 D2                     TEST        DX,DX 
0718    75 04                     JNE         L$52 
071A    85 DB                     TEST        BX,BX 
071C    74 09                     JE          L$53 
071E                          L$52:
071E    8E DA                     MOV         DS,DX 
0720    C5 3F                     LDS         DI,dword ptr [BX] 
0722    89 D8                     MOV         AX,BX 
0724    FF 5D 08                  CALL        dword ptr 0x8[DI] 
0727                          L$53:
0727    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
072C    C4 3F                     LES         DI,dword ptr [BX] 
072E    89 D8                     MOV         AX,BX 
0730    8C DA                     MOV         DX,DS 
0732    26 FF 5D 30               CALL        dword ptr ES:0x30[DI] 
0736    84 C0                     TEST        AL,AL 
0738    75 14                     JNE         L$57 
073A                          L$54:
073A    9A 00 00 00 00            CALL        clock_ 
073F    3B 56 FC                  CMP         DX,word ptr -0x4[BP] 
0742    77 0A                     JA          L$57 
0744    74 03                     JE          L$56 
0746                          L$55:
0746    E9 E6 FE                  JMP         L$48 
0749                          L$56:
0749    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
074C    76 F8                     JBE         L$55 
074E                          L$57:
074E    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0753    C4 37                     LES         SI,dword ptr [BX] 
0755    89 D8                     MOV         AX,BX 
0757    8C DA                     MOV         DX,DS 
0759    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
075D    E9 FB F9                  JMP         L$6 

Routine Size: 419 bytes,    Routine Base: Render_TEXT + 05BD

0760                          void far PageRenderer::AddToQueue( Node far *, int, int ):
0760    56                        PUSH        SI 
0761    57                        PUSH        DI 
0762    55                        PUSH        BP 
0763    89 E5                     MOV         BP,SP 
0765    50                        PUSH        AX 
0766    50                        PUSH        AX 
0767    52                        PUSH        DX 
0768    53                        PUSH        BX 
0769    51                        PUSH        CX 
076A    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
076D    3B 46 0A                  CMP         AX,word ptr 0xa[BP] 
0770    7E 10                     JLE         L$58 
0772    8E DA                     MOV         DS,DX 
0774    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0777    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
077A    89 46 FE                  MOV         word ptr -0x2[BP],AX 
077D    8B 77 04                  MOV         SI,word ptr 0x4[BX] 
0780    EB 04                     JMP         L$60 
0782                          L$58:
0782    E9 DD 01                  JMP         L$79 
0785                          L$59:
0785    46                        INC         SI 
0786                          L$60:
0786    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0789    83 C2 08                  ADD         DX,0x0008 
078C    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
078F    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0792    3B 77 06                  CMP         SI,word ptr 0x6[BX] 
0795    7D 50                     JGE         L$65 
0797    B1 03                     MOV         CL,0x03 
0799    89 F3                     MOV         BX,SI 
079B    D3 E3                     SHL         BX,CL 
079D    01 D3                     ADD         BX,DX 
079F    8B 07                     MOV         AX,word ptr [BX] 
07A1    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
07A4    3B 56 F6                  CMP         DX,word ptr -0xa[BP] 
07A7    75 40                     JNE         L$66 
07A9    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
07AC    75 3B                     JNE         L$66 
07AE    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
07B1    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
07B4    7F 08                     JG          L$61 
07B6    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
07B9    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
07BC    7D 10                     JGE         L$62 
07BE                          L$61:
07BE    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
07C1    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
07C4    7C BF                     JL          L$59 
07C6    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
07C9    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
07CC    7F B7                     JG          L$59 
07CE                          L$62:
07CE    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
07D1    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
07D4    7D 03                     JGE         L$63 
07D6    89 47 04                  MOV         word ptr 0x4[BX],AX 
07D9                          L$63:
07D9    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
07DC    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
07DF    7E 03                     JLE         L$64 
07E1    89 47 06                  MOV         word ptr 0x6[BX],AX 
07E4                          L$64:
07E4    E9 7B 01                  JMP         L$79 
07E7                          L$65:
07E7    EB 19                     JMP         L$67 
07E9                          L$66:
07E9    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
07EC    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
07EF    9A 00 00 00 00            CALL        bool far Node::IsChildOf( Node far * ) 
07F4    84 C0                     TEST        AL,AL 
07F6    74 8D                     JE          L$59 
07F8    3B 76 FE                  CMP         SI,word ptr -0x2[BP] 
07FB    7D 88                     JGE         L$59 
07FD    89 76 FE                  MOV         word ptr -0x2[BP],SI 
0800    EB 83                     JMP         L$59 
0802                          L$67:
0802    83 C3 04                  ADD         BX,0x0004 
0805    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0808    2B 07                     SUB         AX,word ptr [BX] 
080A    3D 00 02                  CMP         AX,0x0200 
080D    7D D5                     JGE         L$64 
080F    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0812    81 7F 06 00 02            CMP         word ptr 0x6[BX],0x0200 
0817    75 2E                     JNE         L$68 
0819    B1 03                     MOV         CL,0x03 
081B    D3 E0                     SHL         AX,CL 
081D    50                        PUSH        AX 
081E    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0821    D3 E3                     SHL         BX,CL 
0823    01 D3                     ADD         BX,DX 
0825    8C D9                     MOV         CX,DS 
0827    89 D0                     MOV         AX,DX 
0829    8C DA                     MOV         DX,DS 
082B    9A 00 00 00 00            CALL        memcpy_ 
0830    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0833    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0836    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0839    29 47 06                  SUB         word ptr 0x6[BX],AX 
083C    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
083F    29 46 FE                  SUB         word ptr -0x2[BP],AX 
0842    C7 47 04 00 00            MOV         word ptr 0x4[BX],0x0000 
0847                          L$68:
0847    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
084A    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
084D    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0850    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0853    74 22                     JE          L$71 
0855    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0858    B1 03                     MOV         CL,0x03 
085A    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
085D    EB 13                     JMP         L$70 
085F                          L$69:
085F    89 C3                     MOV         BX,AX 
0861    D3 E3                     SHL         BX,CL 
0863    03 5E FC                  ADD         BX,word ptr -0x4[BP] 
0866    8D 7F 08                  LEA         DI,0x8[BX] 
0869    06                        PUSH        ES 
086A    1F                        POP         DS 
086B    89 DE                     MOV         SI,BX 
086D    A5                        MOVSW       
086E    A5                        MOVSW       
086F    A5                        MOVSW       
0870    A5                        MOVSW       
0871    48                        DEC         AX 
0872                          L$70:
0872    3B 46 FE                  CMP         AX,word ptr -0x2[BP] 
0875    7F E8                     JG          L$69 
0877                          L$71:
0877    B1 03                     MOV         CL,0x03 
0879    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
087C    D3 E0                     SHL         AX,CL 
087E    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0881    83 C3 08                  ADD         BX,0x0008 
0884    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0887    01 C3                     ADD         BX,AX 
0889    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
088C    89 07                     MOV         word ptr [BX],AX 
088E    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0891    89 47 02                  MOV         word ptr 0x2[BX],AX 
0894    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0897    89 47 04                  MOV         word ptr 0x4[BX],AX 
089A    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
089D    89 47 06                  MOV         word ptr 0x6[BX],AX 
08A0    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
08A3    FF 47 06                  INC         word ptr 0x6[BX] 
08A6    E9 B9 00                  JMP         L$79 

Routine Size: 329 bytes,    Routine Base: Render_TEXT + 0760

08A9                          bool far PageRenderer::IsInRenderQueue( Node far * ):
08A9    56                        PUSH        SI 
08AA    57                        PUSH        DI 
08AB    89 C6                     MOV         SI,AX 
08AD    8E DA                     MOV         DS,DX 
08AF    89 DF                     MOV         DI,BX 
08B1    89 CA                     MOV         DX,CX 
08B3    85 C9                     TEST        CX,CX 
08B5    75 04                     JNE         L$72 
08B7    85 DB                     TEST        BX,BX 
08B9    74 2A                     JE          L$75 
08BB                          L$72:
08BB    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
08BE    EB 01                     JMP         L$74 
08C0                          L$73:
08C0    40                        INC         AX 
08C1                          L$74:
08C1    3B 44 06                  CMP         AX,word ptr 0x6[SI] 
08C4    7D 1F                     JGE         L$75 
08C6    B1 03                     MOV         CL,0x03 
08C8    89 C3                     MOV         BX,AX 
08CA    D3 E3                     SHL         BX,CL 
08CC    89 D9                     MOV         CX,BX 
08CE    8D 5C 08                  LEA         BX,0x8[SI] 
08D1    01 CB                     ADD         BX,CX 
08D3    8B 0F                     MOV         CX,word ptr [BX] 
08D5    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
08D8    39 D3                     CMP         BX,DX 
08DA    75 E4                     JNE         L$73 
08DC    39 F9                     CMP         CX,DI 
08DE    75 E0                     JNE         L$73 
08E0    B0 01                     MOV         AL,0x01 
08E2    5F                        POP         DI 
08E3    5E                        POP         SI 
08E4    CB                        RETF        
08E5                          L$75:
08E5    30 C0                     XOR         AL,AL 
08E7    5F                        POP         DI 
08E8    5E                        POP         SI 
08E9    CB                        RETF        

Routine Size: 65 bytes,    Routine Base: Render_TEXT + 08A9

08EA                          void far PageRenderer::DrawAll( DrawContext far &, Node far * ):
08EA    56                        PUSH        SI 
08EB    57                        PUSH        DI 
08EC    55                        PUSH        BP 
08ED    89 E5                     MOV         BP,SP 
08EF    50                        PUSH        AX 
08F0    53                        PUSH        BX 
08F1    51                        PUSH        CX 
08F2    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
08F5    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
08FA    C4 37                     LES         SI,dword ptr [BX] 
08FC    89 D8                     MOV         AX,BX 
08FE    8C DA                     MOV         DX,DS 
0900    26 FF 5C 0C               CALL        dword ptr ES:0xc[SI] 
0904                          L$76:
0904    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0907    85 C0                     TEST        AX,AX 
0909    75 04                     JNE         L$77 
090B    85 FF                     TEST        DI,DI 
090D    74 44                     JE          L$78 
090F                          L$77:
090F    8E D8                     MOV         DS,AX 
0911    8A 45 02                  MOV         AL,byte ptr 0x2[DI] 
0914    24 7F                     AND         AL,0x7f 
0916    34 C0                     XOR         AL,0xc0 
0918    04 40                     ADD         AL,0x40 
091A    98                        CBW         
091B    89 C3                     MOV         BX,AX 
091D    D1 E3                     SHL         BX,0x01 
091F    D1 E3                     SHL         BX,0x01 
0921    36 C5 B7 00 00            LDS         SI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
0926    8B 1C                     MOV         BX,word ptr [SI] 
0928    89 5E FE                  MOV         word ptr -0x2[BP],BX 
092B    8E 44 02                  MOV         ES,word ptr 0x2[SI] 
092E    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0931    57                        PUSH        DI 
0932    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0935    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
0938    89 F0                     MOV         AX,SI 
093A    8C DA                     MOV         DX,DS 
093C    8B 76 FE                  MOV         SI,word ptr -0x2[BP] 
093F    26 FF 1C                  CALL        dword ptr ES:[SI] 
0942    89 F8                     MOV         AX,DI 
0944    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0947    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
094C    89 C7                     MOV         DI,AX 
094E    89 56 0C                  MOV         word ptr 0xc[BP],DX 
0951    EB B1                     JMP         L$76 
0953                          L$78:
0953    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0958    C4 37                     LES         SI,dword ptr [BX] 
095A    89 D8                     MOV         AX,BX 
095C    8C DA                     MOV         DX,DS 
095E    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
0962                          L$79:
0962    89 EC                     MOV         SP,BP 
0964    5D                        POP         BP 
0965    5F                        POP         DI 
0966                          L$80:
0966    5E                        POP         SI 
0967    CA 04 00                  RETF        0x0004 

Routine Size: 128 bytes,    Routine Base: Render_TEXT + 08EA

096A                          void far PageRenderer::GenerateDrawContext( DrawContext far &, Node far * ):
096A    56                        PUSH        SI 
096B    57                        PUSH        DI 
096C    55                        PUSH        BP 
096D    89 E5                     MOV         BP,SP 
096F    50                        PUSH        AX 
0970    50                        PUSH        AX 
0971    89 C7                     MOV         DI,AX 
0973    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0976    89 DE                     MOV         SI,BX 
0978    89 4E FE                  MOV         word ptr -0x2[BP],CX 
097B    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0980    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0983    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
0986    8E D9                     MOV         DS,CX 
0988    89 04                     MOV         word ptr [SI],AX 
098A    89 54 02                  MOV         word ptr 0x2[SI],DX 
098D    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0990    8B 05                     MOV         AX,word ptr [DI] 
0992    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0995    05 22 1D                  ADD         AX,0x1d22 
0998    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
099B    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
099E    9A 00 00 00 00            CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
09A3    84 C0                     TEST        AL,AL 
09A5    74 34                     JE          L$81 
09A7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
09AA    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
09AF    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
09B4    8B 07                     MOV         AX,word ptr [BX] 
09B6    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
09B9    89 44 08                  MOV         word ptr 0x8[SI],AX 
09BC    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
09C1    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
09C6    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
09C9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
09CC    89 44 0A                  MOV         word ptr 0xa[SI],AX 
09CF    C7 44 0C 00 00            MOV         word ptr 0xc[SI],0x0000 
09D4    C7 44 0E 00 00            MOV         word ptr 0xe[SI],0x0000 
09D9    EB 87                     JMP         L$79 
09DB                          L$81:
09DB    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
09DE    C5 0D                     LDS         CX,dword ptr [DI] 
09E0    81 C1 26 1F               ADD         CX,0x1f26 
09E4    89 CB                     MOV         BX,CX 
09E6    8B 07                     MOV         AX,word ptr [BX] 
09E8    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
09EB    26 89 44 04               MOV         word ptr ES:0x4[SI],AX 
09EF    03 47 04                  ADD         AX,word ptr 0x4[BX] 
09F2    26 89 44 08               MOV         word ptr ES:0x8[SI],AX 
09F6    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
09F9    26 89 44 06               MOV         word ptr ES:0x6[SI],AX 
09FD    03 47 06                  ADD         AX,word ptr 0x6[BX] 
0A00    26 89 44 0A               MOV         word ptr ES:0xa[SI],AX 
0A04    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
0A07    26 C4 1D                  LES         BX,dword ptr ES:[DI] 
0A0A    81 C3 22 1D               ADD         BX,0x1d22 
0A0E    26 8B 97 68 02            MOV         DX,word ptr ES:0x268[BX] 
0A13    89 CB                     MOV         BX,CX 
0A15    8B 07                     MOV         AX,word ptr [BX] 
0A17    29 D0                     SUB         AX,DX 
0A19    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0A1C    26 89 44 0C               MOV         word ptr ES:0xc[SI],AX 
0A20    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
0A23    26 C4 1D                  LES         BX,dword ptr ES:[DI] 
0A26    81 C3 22 1D               ADD         BX,0x1d22 
0A2A    26 8B 97 6A 02            MOV         DX,word ptr ES:0x26a[BX] 
0A2F    89 CB                     MOV         BX,CX 
0A31    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0A34    29 D0                     SUB         AX,DX 
0A36    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0A39    89 44 0E                  MOV         word ptr 0xe[SI],AX 
0A3C    E9 23 FF                  JMP         L$79 

Routine Size: 213 bytes,    Routine Base: Render_TEXT + 096A

0A3F                          void far PageRenderer::MarkNodeLayoutComplete( Node far * ):
0A3F    56                        PUSH        SI 
0A40    57                        PUSH        DI 
0A41    55                        PUSH        BP 
0A42    89 E5                     MOV         BP,SP 
0A44    83 EC 10                  SUB         SP,0x0010 
0A47    89 C6                     MOV         SI,AX 
0A49    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0A4C    89 5E F0                  MOV         word ptr -0x10[BP],BX 
0A4F    8E DA                     MOV         DS,DX 
0A51    8B 3C                     MOV         DI,word ptr [SI] 
0A53    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
0A56    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0A59    81 C7 26 1F               ADD         DI,0x1f26 
0A5D    89 F0                     MOV         AX,SI 
0A5F    0E                        PUSH        CS 
0A60    E8 00 00                  CALL        int far PageRenderer::GetDrawOffsetY() 
0A63    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0A66    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0A69    8B 84 08 10               MOV         AX,word ptr 0x1008[SI] 
0A6D    8B 94 0A 10               MOV         DX,word ptr 0x100a[SI] 
0A71    85 D2                     TEST        DX,DX 
0A73    75 04                     JNE         L$82 
0A75    85 C0                     TEST        AX,AX 
0A77    74 07                     JE          L$83 
0A79                          L$82:
0A79    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
0A7E    EB 0A                     JMP         L$84 
0A80                          L$83:
0A80    C5 1C                     LDS         BX,dword ptr [SI] 
0A82    8B 87 5A 02               MOV         AX,word ptr 0x25a[BX] 
0A86    8B 97 5C 02               MOV         DX,word ptr 0x25c[BX] 
0A8A                          L$84:
0A8A    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
0A8D    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0A90    89 9C 08 10               MOV         word ptr 0x1008[SI],BX 
0A94    89 8C 0A 10               MOV         word ptr 0x100a[SI],CX 
0A98    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
0A9B    8B 5D 02                  MOV         BX,word ptr 0x2[DI] 
0A9E    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0AA1    03 5D 06                  ADD         BX,word ptr 0x6[DI] 
0AA4    89 5E F6                  MOV         word ptr -0xa[BP],BX 
0AA7    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
0AAB    EB 0A                     JMP         L$86 
0AAD                          L$85:
0AAD    89 F8                     MOV         AX,DI 
0AAF    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0AB2    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
0AB7                          L$86:
0AB7    89 C7                     MOV         DI,AX 
0AB9    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0ABC    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0ABF    85 C0                     TEST        AX,AX 
0AC1    75 07                     JNE         L$87 
0AC3    85 FF                     TEST        DI,DI 
0AC5    75 03                     JNE         L$87 
0AC7    E9 77 00                  JMP         L$94 
0ACA                          L$87:
0ACA    8E D8                     MOV         DS,AX 
0ACC    80 4D 02 80               OR          byte ptr 0x2[DI],0x80 
0AD0    89 FB                     MOV         BX,DI 
0AD2    89 C1                     MOV         CX,AX 
0AD4    89 F0                     MOV         AX,SI 
0AD6    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0AD9    0E                        PUSH        CS 
0ADA    E8 00 00                  CALL        bool far PageRenderer::IsRenderableNode( Node far * ) 
0ADD    84 C0                     TEST        AL,AL 
0ADF    74 49                     JE          L$91 
0AE1    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0AE4    8B 5D 05                  MOV         BX,word ptr 0x5[DI] 
0AE7    03 5E F2                  ADD         BX,word ptr -0xe[BP] 
0AEA    8B 45 09                  MOV         AX,word ptr 0x9[DI] 
0AED    01 D8                     ADD         AX,BX 
0AEF    8B 55 05                  MOV         DX,word ptr 0x5[DI] 
0AF2    03 55 09                  ADD         DX,word ptr 0x9[DI] 
0AF5    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0AF8    3B 94 0C 10               CMP         DX,word ptr 0x100c[SI] 
0AFC    7E 08                     JLE         L$88 
0AFE    89 94 0C 10               MOV         word ptr 0x100c[SI],DX 
0B02    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
0B06                          L$88:
0B06    3B 5E F8                  CMP         BX,word ptr -0x8[BP] 
0B09    7D 03                     JGE         L$89 
0B0B    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0B0E                          L$89:
0B0E    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
0B11    7E 03                     JLE         L$90 
0B13    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0B16                          L$90:
0B16    39 D8                     CMP         AX,BX 
0B18    7E 10                     JLE         L$91 
0B1A    50                        PUSH        AX 
0B1B    53                        PUSH        BX 
0B1C    89 FB                     MOV         BX,DI 
0B1E    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
0B21    89 F0                     MOV         AX,SI 
0B23    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0B26    0E                        PUSH        CS 
0B27    E8 00 00                  CALL        void far PageRenderer::AddToQueue( Node far *, int, int ) 
0B2A                          L$91:
0B2A    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0B2D    8B 94 08 10               MOV         DX,word ptr 0x1008[SI] 
0B31    8B 84 0A 10               MOV         AX,word ptr 0x100a[SI] 
0B35    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
0B38    74 03                     JE          L$93 
0B3A                          L$92:
0B3A    E9 70 FF                  JMP         L$85 
0B3D                          L$93:
0B3D    39 D7                     CMP         DI,DX 
0B3F    75 F9                     JNE         L$92 
0B41                          L$94:
0B41    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
0B45    75 03                     JNE         L$96 
0B47                          L$95:
0B47    E9 25 F5                  JMP         L$1 
0B4A                          L$96:
0B4A    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
0B4E    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
0B53    05 22 1D                  ADD         AX,0x1d22 
0B56    9A 00 00 00 00            CALL        void far AppInterface::UpdatePageScrollBar() 
0B5B    EB EA                     JMP         L$95 

Routine Size: 286 bytes,    Routine Base: Render_TEXT + 0A3F

0B5D                          void far PageRenderer::MarkNodeDirty( Node far *, int, int ):
0B5D    56                        PUSH        SI 
0B5E    57                        PUSH        DI 
0B5F    55                        PUSH        BP 
0B60    89 E5                     MOV         BP,SP 
0B62    83 EC 1E                  SUB         SP,0x001e 
0B65    89 C6                     MOV         SI,AX 
0B67    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0B6A    89 DF                     MOV         DI,BX 
0B6C    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0B6F    8E DA                     MOV         DS,DX 
0B71    C5 1C                     LDS         BX,dword ptr [SI] 
0B73    80 7F 40 00               CMP         byte ptr 0x40[BX],0x00 
0B77    75 3A                     JNE         L$102 
0B79    8E DA                     MOV         DS,DX 
0B7B    C5 1C                     LDS         BX,dword ptr [SI] 
0B7D    8B 87 5A 02               MOV         AX,word ptr 0x25a[BX] 
0B81    8B 97 5C 02               MOV         DX,word ptr 0x25c[BX] 
0B85    EB 05                     JMP         L$98 
0B87                          L$97:
0B87    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
0B8C                          L$98:
0B8C    85 D2                     TEST        DX,DX 
0B8E    75 04                     JNE         L$99 
0B90    85 C0                     TEST        AX,AX 
0B92    74 1F                     JE          L$102 
0B94                          L$99:
0B94    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0B97    8B 8C 08 10               MOV         CX,word ptr 0x1008[SI] 
0B9B    8B 9C 0A 10               MOV         BX,word ptr 0x100a[SI] 
0B9F    39 DA                     CMP         DX,BX 
0BA1    75 07                     JNE         L$101 
0BA3    39 C8                     CMP         AX,CX 
0BA5    75 03                     JNE         L$101 
0BA7                          L$100:
0BA7    E9 B8 FD                  JMP         L$79 
0BAA                          L$101:
0BAA    3B 56 FC                  CMP         DX,word ptr -0x4[BP] 
0BAD    75 D8                     JNE         L$97 
0BAF    39 F8                     CMP         AX,DI 
0BB1    75 D4                     JNE         L$97 
0BB3                          L$102:
0BB3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0BB6    8B 1C                     MOV         BX,word ptr [SI] 
0BB8    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
0BBB    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0BBE    81 C3 26 1F               ADD         BX,0x1f26 
0BC2    89 F0                     MOV         AX,SI 
0BC4    8C DA                     MOV         DX,DS 
0BC6    0E                        PUSH        CS 
0BC7    E8 00 00                  CALL        int far PageRenderer::GetDrawOffsetY() 
0BCA    89 C2                     MOV         DX,AX 
0BCC    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0BCF    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
0BD2    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0BD5    01 C8                     ADD         AX,CX 
0BD7    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0BDA    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
0BDE    7C 2A                     JL          L$104 
0BE0    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0BE3    85 C0                     TEST        AX,AX 
0BE5    7C 23                     JL          L$104 
0BE7    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0BEA    3B 45 09                  CMP         AX,word ptr 0x9[DI] 
0BED    7E 06                     JLE         L$103 
0BEF    8B 45 09                  MOV         AX,word ptr 0x9[DI] 
0BF2    89 46 0C                  MOV         word ptr 0xc[BP],AX 
0BF5                          L$103:
0BF5    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0BF8    8B 45 05                  MOV         AX,word ptr 0x5[DI] 
0BFB    03 46 0A                  ADD         AX,word ptr 0xa[BP] 
0BFE    01 D0                     ADD         AX,DX 
0C00    8B 5D 05                  MOV         BX,word ptr 0x5[DI] 
0C03    03 5E 0C                  ADD         BX,word ptr 0xc[BP] 
0C06    01 DA                     ADD         DX,BX 
0C08    EB 0D                     JMP         L$105 
0C0A                          L$104:
0C0A    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0C0D    8B 45 05                  MOV         AX,word ptr 0x5[DI] 
0C10    01 D0                     ADD         AX,DX 
0C12    8B 55 09                  MOV         DX,word ptr 0x9[DI] 
0C15    01 C2                     ADD         DX,AX 
0C17                          L$105:
0C17    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
0C1A    7F 8B                     JG          L$100 
0C1C    39 CA                     CMP         DX,CX 
0C1E    7C 87                     JL          L$100 
0C20    39 C8                     CMP         AX,CX 
0C22    7D 02                     JGE         L$106 
0C24    89 C8                     MOV         AX,CX 
0C26                          L$106:
0C26    3B 56 FA                  CMP         DX,word ptr -0x6[BP] 
0C29    7E 03                     JLE         L$107 
0C2B    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0C2E                          L$107:
0C2E    52                        PUSH        DX 
0C2F    50                        PUSH        AX 
0C30    89 FB                     MOV         BX,DI 
0C32    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0C35    89 F0                     MOV         AX,SI 
0C37    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0C3A    0E                        PUSH        CS 
0C3B    E8 00 00                  CALL        void far PageRenderer::AddToQueue( Node far *, int, int ) 
0C3E    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0C43    C4 0F                     LES         CX,dword ptr [BX] 
0C45    89 D8                     MOV         AX,BX 
0C47    8C DA                     MOV         DX,DS 
0C49    89 CB                     MOV         BX,CX 
0C4B    26 FF 5F 0C               CALL        dword ptr ES:0xc[BX] 
0C4F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C52    8B 14                     MOV         DX,word ptr [SI] 
0C54    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
0C57    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0C5A    81 C2 26 1F               ADD         DX,0x1f26 
0C5E    89 56 F4                  MOV         word ptr -0xc[BP],DX 
0C61    8C D1                     MOV         CX,SS 
0C63    8D 5E E2                  LEA         BX,-0x1e[BP] 
0C66    89 F0                     MOV         AX,SI 
0C68    8C DA                     MOV         DX,DS 
0C6A    0E                        PUSH        CS 
0C6B    E8 00 00                  CALL        void far PageRenderer::InitContext( DrawContext far & ) 
0C6E    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
0C71    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
0C74    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0C77    03 47 06                  ADD         AX,word ptr 0x6[BX] 
0C7A    89 46 EC                  MOV         word ptr -0x14[BP],AX 
0C7D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C80    C5 1C                     LDS         BX,dword ptr [SI] 
0C82    81 C3 22 1D               ADD         BX,0x1d22 
0C86    8B 87 68 02               MOV         AX,word ptr 0x268[BX] 
0C8A    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0C8D    F7 5E EE                  NEG         word ptr -0x12[BP] 
0C90    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C93    C5 1C                     LDS         BX,dword ptr [SI] 
0C95    81 C3 22 1D               ADD         BX,0x1d22 
0C99    8B 87 6A 02               MOV         AX,word ptr 0x26a[BX] 
0C9D    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
0CA0    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
0CA3    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0CA6    29 C2                     SUB         DX,AX 
0CA8    89 56 F0                  MOV         word ptr -0x10[BP],DX 
0CAB    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
0CAF    7C 37                     JL          L$108 
0CB1    83 7E 0C 00               CMP         word ptr 0xc[BP],0x0000 
0CB5    7C 31                     JL          L$108 
0CB7    C5 5E E2                  LDS         BX,dword ptr -0x1e[BP] 
0CBA    8B 5F 0A                  MOV         BX,word ptr 0xa[BX] 
0CBD    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0CC0    8B 5E E2                  MOV         BX,word ptr -0x1e[BP] 
0CC3    8E 47 0C                  MOV         ES,word ptr 0xc[BX] 
0CC6    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0CC9    C5 1C                     LDS         BX,dword ptr [SI] 
0CCB    8A 87 42 02               MOV         AL,byte ptr 0x242[BX] 
0CCF    30 E4                     XOR         AH,AH 
0CD1    50                        PUSH        AX 
0CD2    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0CD5    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
0CD8    50                        PUSH        AX 
0CD9    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0CDC    FF 75 07                  PUSH        word ptr 0x7[DI] 
0CDF    8B 45 05                  MOV         AX,word ptr 0x5[DI] 
0CE2    03 46 0A                  ADD         AX,word ptr 0xa[BP] 
0CE5    50                        PUSH        AX 
0CE6    EB 27                     JMP         L$109 
0CE8                          L$108:
0CE8    C5 5E E2                  LDS         BX,dword ptr -0x1e[BP] 
0CEB    8B 5F 0A                  MOV         BX,word ptr 0xa[BX] 
0CEE    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0CF1    8B 5E E2                  MOV         BX,word ptr -0x1e[BP] 
0CF4    8E 47 0C                  MOV         ES,word ptr 0xc[BX] 
0CF7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0CFA    C5 1C                     LDS         BX,dword ptr [SI] 
0CFC    8A 87 42 02               MOV         AL,byte ptr 0x242[BX] 
0D00    30 E4                     XOR         AH,AH 
0D02    50                        PUSH        AX 
0D03    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0D06    FF 75 09                  PUSH        word ptr 0x9[DI] 
0D09    FF 75 07                  PUSH        word ptr 0x7[DI] 
0D0C    FF 75 05                  PUSH        word ptr 0x5[DI] 
0D0F                          L$109:
0D0F    FF 75 03                  PUSH        word ptr 0x3[DI] 
0D12    8C D1                     MOV         CX,SS 
0D14    8D 5E E2                  LEA         BX,-0x1e[BP] 
0D17    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
0D1A    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
0D1D    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
0D20    26 FF 5C 0C               CALL        dword ptr ES:0xc[SI] 
0D24    E9 2C FC                  JMP         L$78 

Routine Size: 458 bytes,    Routine Base: Render_TEXT + 0B5D

0D27                          void far PageRenderer::MarkPageLayoutComplete():
0D27    53                        PUSH        BX 
0D28    51                        PUSH        CX 
0D29    56                        PUSH        SI 
0D2A    57                        PUSH        DI 
0D2B    89 C6                     MOV         SI,AX 
0D2D    89 D7                     MOV         DI,DX 
0D2F    8E DA                     MOV         DS,DX 
0D31    8B 9C 08 10               MOV         BX,word ptr 0x1008[SI] 
0D35    8B 8C 0A 10               MOV         CX,word ptr 0x100a[SI] 
0D39    85 C9                     TEST        CX,CX 
0D3B    75 10                     JNE         L$110 
0D3D    85 DB                     TEST        BX,BX 
0D3F    75 0C                     JNE         L$110 
0D41    C5 1C                     LDS         BX,dword ptr [SI] 
0D43    8B 87 5A 02               MOV         AX,word ptr 0x25a[BX] 
0D47    8B 8F 5C 02               MOV         CX,word ptr 0x25c[BX] 
0D4B    89 C3                     MOV         BX,AX 
0D4D                          L$110:
0D4D    85 C9                     TEST        CX,CX 
0D4F    75 07                     JNE         L$112 
0D51    85 DB                     TEST        BX,BX 
0D53    75 03                     JNE         L$112 
0D55                          L$111:
0D55    E9 06 F4                  JMP         L$7 
0D58                          L$112:
0D58    89 D8                     MOV         AX,BX 
0D5A    89 CA                     MOV         DX,CX 
0D5C    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
0D61    85 D2                     TEST        DX,DX 
0D63    75 0E                     JNE         L$113 
0D65    85 C0                     TEST        AX,AX 
0D67    75 0A                     JNE         L$113 
0D69    89 F0                     MOV         AX,SI 
0D6B    89 FA                     MOV         DX,DI 
0D6D    0E                        PUSH        CS 
0D6E    E8 00 00                  CALL        void far PageRenderer::MarkNodeLayoutComplete( Node far * ) 
0D71    EB E2                     JMP         L$111 
0D73                          L$113:
0D73    89 C3                     MOV         BX,AX 
0D75    89 D1                     MOV         CX,DX 
0D77    EB D4                     JMP         L$110 

Routine Size: 82 bytes,    Routine Base: Render_TEXT + 0D27

0D79                          void far PageRenderer::InvertNode( Node far * ):
0D79    56                        PUSH        SI 
0D7A    57                        PUSH        DI 
0D7B    55                        PUSH        BP 
0D7C    89 E5                     MOV         BP,SP 
0D7E    83 EC 18                  SUB         SP,0x0018 
0D81    89 C6                     MOV         SI,AX 
0D83    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0D86    89 DF                     MOV         DI,BX 
0D88    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0D8B    85 C9                     TEST        CX,CX 
0D8D    75 07                     JNE         L$115 
0D8F    85 DB                     TEST        BX,BX 
0D91    75 03                     JNE         L$115 
0D93                          L$114:
0D93    E9 D9 F2                  JMP         L$1 
0D96                          L$115:
0D96    B1 07                     MOV         CL,0x07 
0D98    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0D9B    8A 45 02                  MOV         AL,byte ptr 0x2[DI] 
0D9E    D2 E8                     SHR         AL,CL 
0DA0    84 C0                     TEST        AL,AL 
0DA2    74 EF                     JE          L$114 
0DA4    8C D9                     MOV         CX,DS 
0DA6    89 F0                     MOV         AX,SI 
0DA8    0E                        PUSH        CS 
0DA9    E8 00 00                  CALL        bool far PageRenderer::IsInRenderQueue( Node far * ) 
0DAC    84 C0                     TEST        AL,AL 
0DAE    75 E3                     JNE         L$114 
0DB0    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0DB5    C4 0F                     LES         CX,dword ptr [BX] 
0DB7    89 D8                     MOV         AX,BX 
0DB9    8C DA                     MOV         DX,DS 
0DBB    89 CB                     MOV         BX,CX 
0DBD    26 FF 5F 0C               CALL        dword ptr ES:0xc[BX] 
0DC1    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0DC4    8B 1C                     MOV         BX,word ptr [SI] 
0DC6    8B 4C 02                  MOV         CX,word ptr 0x2[SI] 
0DC9    89 4E FA                  MOV         word ptr -0x6[BP],CX 
0DCC    81 C3 26 1F               ADD         BX,0x1f26 
0DD0    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0DD3    8C D1                     MOV         CX,SS 
0DD5    8D 5E E8                  LEA         BX,-0x18[BP] 
0DD8    89 F0                     MOV         AX,SI 
0DDA    8C DA                     MOV         DX,DS 
0DDC    0E                        PUSH        CS 
0DDD    E8 00 00                  CALL        void far PageRenderer::InitContext( DrawContext far & ) 
0DE0    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0DE3    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
0DE6    03 4F 06                  ADD         CX,word ptr 0x6[BX] 
0DE9    89 4E F2                  MOV         word ptr -0xe[BP],CX 
0DEC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0DEF    C5 1C                     LDS         BX,dword ptr [SI] 
0DF1    81 C3 22 1D               ADD         BX,0x1d22 
0DF5    8B 9F 68 02               MOV         BX,word ptr 0x268[BX] 
0DF9    89 5E F4                  MOV         word ptr -0xc[BP],BX 
0DFC    F7 5E F4                  NEG         word ptr -0xc[BP] 
0DFF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E02    C5 1C                     LDS         BX,dword ptr [SI] 
0E04    81 C3 22 1D               ADD         BX,0x1d22 
0E08    8B 9F 6A 02               MOV         BX,word ptr 0x26a[BX] 
0E0C    C5 76 F8                  LDS         SI,dword ptr -0x8[BP] 
0E0F    8B 4C 02                  MOV         CX,word ptr 0x2[SI] 
0E12    29 D9                     SUB         CX,BX 
0E14    89 4E F6                  MOV         word ptr -0xa[BP],CX 
0E17    C5 5E E8                  LDS         BX,dword ptr -0x18[BP] 
0E1A    C5 77 0A                  LDS         SI,dword ptr 0xa[BX] 
0E1D    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
0E20    26 FF 75 09               PUSH        word ptr ES:0x9[DI] 
0E24    26 FF 75 07               PUSH        word ptr ES:0x7[DI] 
0E28    26 FF 75 05               PUSH        word ptr ES:0x5[DI] 
0E2C    26 FF 75 03               PUSH        word ptr ES:0x3[DI] 
0E30    8C D1                     MOV         CX,SS 
0E32    8D 5E E8                  LEA         BX,-0x18[BP] 
0E35    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
0E38    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
0E3B    FF 5C 10                  CALL        dword ptr 0x10[SI] 
0E3E    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0E43    C4 37                     LES         SI,dword ptr [BX] 
0E45    89 D8                     MOV         AX,BX 
0E47    8C DA                     MOV         DX,DS 
0E49    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
0E4D    E9 1F F2                  JMP         L$1 

Routine Size: 215 bytes,    Routine Base: Render_TEXT + 0D79

No disassembly errors

List of external references

SYMBOL
-------
App far * far App::app	0703 0B4C 0B51 
AppConfig far App::config
			06FA 
bool far AppInterface::IsInterfaceNode( Node far * )
			099F 
bool far Node::IsChildOf( Node far * )
			07F0 
bool far PageRenderer::IsInRenderQueue( Node far * )
			0DAA 
bool far PageRenderer::IsRenderableNode( Node far * )
			050D 0ADB 
clock_			05E3 073B 
InputDriver far * far Platform::input
			00CE 012A 01C1 0210 0321 040B 0623 072A 0751 08F8 0956 0C41 0DB3 0E41 
int far PageRenderer::GetDrawOffsetY()
			04A1 061B 0A61 0BC8 
memcpy_			082C 
NetworkDriver far * far Platform::network
			070F 0714 
Node far * far Node::GetNextInTree()
			04EE 0948 0A7A 0AB3 0B88 0D5D 
NodeHandler far * far Node::nodeHandlers[]
			06B4 0924 
VideoDriver far * far Platform::video
			002C 010D 0345 038D 03EE 097E 09B2 09C4 
void far AppInterface::UpdatePageScrollBar()
			0B57 
void far PageRenderer::AddToQueue( Node far *, int, int )
			0547 0B28 0C3C 
void far PageRenderer::FindOverlappingNodesInScreenRegion( int, int )
			0159 0229 031C 
void far PageRenderer::InitContext( DrawContext far & )
			00F6 01B7 033A 05FF 0C6C 0DDE 
void far PageRenderer::MarkNodeLayoutComplete( Node far * )
			0D6F 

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
bool far PageRenderer::DoesOverlapWithContext( Node far *, DrawContext far & )
			Render_TEXT		0000058D
bool far PageRenderer::IsInRenderQueue( Node far * )
			Render_TEXT		000008A9
bool far PageRenderer::IsRenderableNode( Node far * )
			Render_TEXT		0000041E
far PageRenderer::PageRenderer( App far & )
			Render_TEXT		00000000
int far PageRenderer::GetDrawOffsetY()
			Render_TEXT		0000045F
void far PageRenderer::AddToQueue( Node far *, int, int )
			Render_TEXT		00000760
void far PageRenderer::ClampContextToRect( DrawContext far &, Rect far & )
			Render_TEXT		00000075
void far PageRenderer::DrawAll( DrawContext far &, Node far * )
			Render_TEXT		000008EA
void far PageRenderer::FindOverlappingNodesInScreenRegion( int, int )
			Render_TEXT		00000481
void far PageRenderer::GenerateDrawContext( DrawContext far &, Node far * )
			Render_TEXT		0000096A
void far PageRenderer::Init()
			Render_TEXT		00000560
void far PageRenderer::InitContext( DrawContext far & )
			Render_TEXT		0000001C
void far PageRenderer::InvertNode( Node far * )
			Render_TEXT		00000D79
void far PageRenderer::MarkNodeDirty( Node far *, int, int )
			Render_TEXT		00000B5D
void far PageRenderer::MarkNodeLayoutComplete( Node far * )
			Render_TEXT		00000A3F
void far PageRenderer::MarkPageLayoutComplete()
			Render_TEXT		00000D27
void far PageRenderer::MarkScreenRegionDirty( int, int, int, int )
			Render_TEXT		00000163
void far PageRenderer::OnPageScroll( int )
			Render_TEXT		0000022E
void far PageRenderer::RefreshAll()
			Render_TEXT		000000BC
void far PageRenderer::Reset()
			Render_TEXT		00000560
void far PageRenderer::Update()
			Render_TEXT		000005BD
