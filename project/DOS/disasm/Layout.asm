Module: F:\DOS\MICROWEB\dev\src\Layout.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Layout_TEXT BYTE USE16 00000A00 bytes
0000                          far Layout::Layout( Page far & ):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    89 C6                     MOV         SI,AX 
0004    8E DA                     MOV         DS,DX 
0006    89 1C                     MOV         word ptr [SI],BX 
0008    89 4C 02                  MOV         word ptr 0x2[SI],CX 
000B    8D 5C 14                  LEA         BX,0x14[SI] 
000E    C7 47 10 00 00            MOV         word ptr 0x10[BX],offset LinearAllocator far MemoryManager::pageAllocator 
0013    8C 57 12                  MOV         word ptr 0x12[BX],SS 
0016    89 57 02                  MOV         word ptr 0x2[BX],DX 
0019    8D 47 04                  LEA         AX,0x4[BX] 
001C    89 07                     MOV         word ptr [BX],AX 
001E    89 C6                     MOV         SI,AX 
0020    8E 47 02                  MOV         ES,word ptr 0x2[BX] 
0023    26 C7 44 08 00 00         MOV         word ptr ES:0x8[SI],0x0000 
0029    26 C7 44 0A 00 00         MOV         word ptr ES:0xa[SI],0x0000 
002F    8B 3F                     MOV         DI,word ptr [BX] 
0031    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0034    26 8B 4C 08               MOV         CX,word ptr ES:0x8[SI] 
0038    26 8B 44 0A               MOV         AX,word ptr ES:0xa[SI] 
003C    8E C2                     MOV         ES,DX 
003E    26 89 4D 04               MOV         word ptr ES:0x4[DI],CX 
0042    26 89 45 06               MOV         word ptr ES:0x6[DI],AX 
0046    83 C3 18                  ADD         BX,0x0018 
0049    C7 47 10 00 00            MOV         word ptr 0x10[BX],offset LinearAllocator far MemoryManager::pageAllocator 
004E    8C 57 12                  MOV         word ptr 0x12[BX],SS 
0051    8C 5F 02                  MOV         word ptr 0x2[BX],DS 
0054    8D 47 04                  LEA         AX,0x4[BX] 
0057    89 07                     MOV         word ptr [BX],AX 
0059    89 C6                     MOV         SI,AX 
005B    8E 47 02                  MOV         ES,word ptr 0x2[BX] 
005E    26 C7 44 08 00 00         MOV         word ptr ES:0x8[SI],0x0000 
0064    26 C7 44 0A 00 00         MOV         word ptr ES:0xa[SI],0x0000 
006A    8B 3F                     MOV         DI,word ptr [BX] 
006C    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
006F    26 8B 4C 08               MOV         CX,word ptr ES:0x8[SI] 
0073    26 8B 44 0A               MOV         AX,word ptr ES:0xa[SI] 
0077    8E C2                     MOV         ES,DX 
0079    26 89 4D 04               MOV         word ptr ES:0x4[DI],CX 
007D    26 89 45 06               MOV         word ptr ES:0x6[DI],AX 
0081    8D 47 D4                  LEA         AX,-0x2c[BX] 
0084    8C DA                     MOV         DX,DS 
0086    5F                        POP         DI 
0087    5E                        POP         SI 
0088    CB                        RETF        

Routine Size: 137 bytes,    Routine Base: Layout_TEXT + 0000

0089                          void far Layout::Reset():
0089    53                        PUSH        BX 
008A    51                        PUSH        CX 
008B    56                        PUSH        SI 
008C    57                        PUSH        DI 
008D    55                        PUSH        BP 
008E    89 E5                     MOV         BP,SP 
0090    50                        PUSH        AX 
0091    50                        PUSH        AX 
0092    89 C3                     MOV         BX,AX 
0094    8E DA                     MOV         DS,DX 
0096    8D 4F 2C                  LEA         CX,0x2c[BX] 
0099    89 CE                     MOV         SI,CX 
009B    89 54 02                  MOV         word ptr 0x2[SI],DX 
009E    05 30 00                  ADD         AX,0x0030 
00A1    89 04                     MOV         word ptr [SI],AX 
00A3    89 C6                     MOV         SI,AX 
00A5    89 CF                     MOV         DI,CX 
00A7    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
00AA    26 C7 44 08 00 00         MOV         word ptr ES:0x8[SI],0x0000 
00B0    26 C7 44 0A 00 00         MOV         word ptr ES:0xa[SI],0x0000 
00B6    8B 05                     MOV         AX,word ptr [DI] 
00B8    89 46 FE                  MOV         word ptr -0x2[BP],AX 
00BB    8B 7D 02                  MOV         DI,word ptr 0x2[DI] 
00BE    26 8B 44 08               MOV         AX,word ptr ES:0x8[SI] 
00C2    26 8B 54 0A               MOV         DX,word ptr ES:0xa[SI] 
00C6    8E C7                     MOV         ES,DI 
00C8    8B 76 FE                  MOV         SI,word ptr -0x2[BP] 
00CB    26 89 44 04               MOV         word ptr ES:0x4[SI],AX 
00CF    26 89 54 06               MOV         word ptr ES:0x6[SI],DX 
00D3    8D 77 14                  LEA         SI,0x14[BX] 
00D6    8C 5C 02                  MOV         word ptr 0x2[SI],DS 
00D9    89 D8                     MOV         AX,BX 
00DB    05 18 00                  ADD         AX,0x0018 
00DE    89 04                     MOV         word ptr [SI],AX 
00E0    89 C7                     MOV         DI,AX 
00E2    8E 44 02                  MOV         ES,word ptr 0x2[SI] 
00E5    26 C7 45 08 00 00         MOV         word ptr ES:0x8[DI],0x0000 
00EB    26 C7 45 0A 00 00         MOV         word ptr ES:0xa[DI],0x0000 
00F1    8B 14                     MOV         DX,word ptr [SI] 
00F3    89 56 FC                  MOV         word ptr -0x4[BP],DX 
00F6    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
00F9    89 56 FE                  MOV         word ptr -0x2[BP],DX 
00FC    26 8B 55 08               MOV         DX,word ptr ES:0x8[DI] 
0100    26 8B 45 0A               MOV         AX,word ptr ES:0xa[DI] 
0104    C4 7E FC                  LES         DI,dword ptr -0x4[BP] 
0107    26 89 55 04               MOV         word ptr ES:0x4[DI],DX 
010B    26 89 45 06               MOV         word ptr ES:0x6[DI],AX 
010F    C7 47 28 00 00            MOV         word ptr 0x28[BX],0x0000 
0114    C7 47 04 00 00            MOV         word ptr 0x4[BX],0x0000 
0119    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
011E    C7 47 08 00 00            MOV         word ptr 0x8[BX],0x0000 
0123    C7 47 0A 00 00            MOV         word ptr 0xa[BX],0x0000 
0128    C7 47 0C 00 00            MOV         word ptr 0xc[BX],0x0000 
012D    C7 47 0E 00 00            MOV         word ptr 0xe[BX],0x0000 
0132    C4 3C                     LES         DI,dword ptr [SI] 
0134    26 C7 45 02 00 00         MOV         word ptr ES:0x2[DI],0x0000 
013A    26 8B 45 02               MOV         AX,word ptr ES:0x2[DI] 
013E    26 89 05                  MOV         word ptr ES:[DI],AX 
0141    C7 47 2A 00 00            MOV         word ptr 0x2a[BX],0x0000 
0146    C6 47 40 00               MOV         byte ptr 0x40[BX],0x00 
014A    89 CE                     MOV         SI,CX 
014C    8B 34                     MOV         SI,word ptr [SI] 
014E    89 CF                     MOV         DI,CX 
0150    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0153    8E C2                     MOV         ES,DX 
0155    26 C7 04 00 00            MOV         word ptr ES:[SI],0x0000 
015A    C5 3F                     LDS         DI,dword ptr [BX] 
015C    C5 9D 46 02               LDS         BX,dword ptr 0x246[DI] 
0160    8B 87 2A 1F               MOV         AX,word ptr 0x1f2a[BX] 
0164    8E DA                     MOV         DS,DX 
0166    89 44 02                  MOV         word ptr 0x2[SI],AX 
0169                          L$1:
0169    89 EC                     MOV         SP,BP 
016B    5D                        POP         BP 
016C                          L$2:
016C    5F                        POP         DI 
016D    5E                        POP         SI 
016E    59                        POP         CX 
016F    5B                        POP         BX 
0170    CB                        RETF        

Routine Size: 232 bytes,    Routine Base: Layout_TEXT + 0089

0171                          void far Layout::Update():
0171    53                        PUSH        BX 
0172    51                        PUSH        CX 
0173    56                        PUSH        SI 
0174    57                        PUSH        DI 
0175    55                        PUSH        BP 
0176    89 E5                     MOV         BP,SP 
0178    83 EC 08                  SUB         SP,0x0008 
017B    89 C6                     MOV         SI,AX 
017D    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0180    E9 17 01                  JMP         L$10 
0183                          L$3:
0183    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0186    C4 54 0C                  LES         DX,dword ptr 0xc[SI] 
0189    89 D3                     MOV         BX,DX 
018B    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
018F    24 7F                     AND         AL,0x7f 
0191    34 C0                     XOR         AL,0xc0 
0193    04 40                     ADD         AL,0x40 
0195    98                        CBW         
0196    89 C3                     MOV         BX,AX 
0198    D1 E3                     SHL         BX,0x01 
019A    D1 E3                     SHL         BX,0x01 
019C    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
01A1    8B 05                     MOV         AX,word ptr [DI] 
01A3    89 46 FC                  MOV         word ptr -0x4[BP],AX 
01A6    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
01A9    89 46 F8                  MOV         word ptr -0x8[BP],AX 
01AC    06                        PUSH        ES 
01AD    52                        PUSH        DX 
01AE    89 F3                     MOV         BX,SI 
01B0    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
01B3    89 F8                     MOV         AX,DI 
01B5    8C DA                     MOV         DX,DS 
01B7    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
01BA    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
01BD    FF 5D 04                  CALL        dword ptr 0x4[DI] 
01C0    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
01C4    84 C0                     TEST        AL,AL 
01C6    75 24                     JNE         L$5 
01C8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01CB    C5 5C 0C                  LDS         BX,dword ptr 0xc[SI] 
01CE    83 C3 11                  ADD         BX,0x0011 
01D1    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
01D4    30 E4                     XOR         AH,AH 
01D6    8B 17                     MOV         DX,word ptr [BX] 
01D8    85 D2                     TEST        DX,DX 
01DA    75 04                     JNE         L$4 
01DC    85 C0                     TEST        AX,AX 
01DE    74 0F                     JE          L$6 
01E0                          L$4:
01E0    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01E3    C5 5C 0C                  LDS         BX,dword ptr 0xc[SI] 
01E6    83 C3 11                  ADD         BX,0x0011 
01E9    E9 A0 00                  JMP         L$9 
01EC                          L$5:
01EC    E9 56 02                  JMP         L$28 
01EF                          L$6:
01EF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01F2    C4 54 0C                  LES         DX,dword ptr 0xc[SI] 
01F5    89 D3                     MOV         BX,DX 
01F7    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
01FB    24 7F                     AND         AL,0x7f 
01FD    34 C0                     XOR         AL,0xc0 
01FF    04 40                     ADD         AL,0x40 
0201    98                        CBW         
0202    89 C3                     MOV         BX,AX 
0204    D1 E3                     SHL         BX,0x01 
0206    D1 E3                     SHL         BX,0x01 
0208    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
020D    8B 05                     MOV         AX,word ptr [DI] 
020F    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0212    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
0215    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0218    06                        PUSH        ES 
0219    52                        PUSH        DX 
021A    89 F3                     MOV         BX,SI 
021C    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
021F    89 F8                     MOV         AX,DI 
0221    8C DA                     MOV         DX,DS 
0223    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0226    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
0229    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
022C    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
0230    84 C0                     TEST        AL,AL 
0232    75 B8                     JNE         L$5 
0234    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0237    83 7C 2A 00               CMP         word ptr 0x2a[SI],0x0000 
023B    75 2B                     JNE         L$7 
023D    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
0240    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0243    85 C0                     TEST        AX,AX 
0245    75 21                     JNE         L$7 
0247    85 D2                     TEST        DX,DX 
0249    75 1D                     JNE         L$7 
024B    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
024E    8B 4C 0E                  MOV         CX,word ptr 0xe[SI] 
0251    C5 1C                     LDS         BX,dword ptr [SI] 
0253    8B BF 46 02               MOV         DI,word ptr 0x246[BX] 
0257    8B 97 48 02               MOV         DX,word ptr 0x248[BX] 
025B    81 C7 E0 02               ADD         DI,0x02e0 
025F    89 C3                     MOV         BX,AX 
0261    89 F8                     MOV         AX,DI 
0263    9A 00 00 00 00            CALL        void far PageRenderer::MarkNodeLayoutComplete( Node far * ) 
0268                          L$7:
0268    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
026B    C5 5C 0C                  LDS         BX,dword ptr 0xc[SI] 
026E    83 C3 0E                  ADD         BX,0x000e 
0271    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0274    30 E4                     XOR         AH,AH 
0276    8B 17                     MOV         DX,word ptr [BX] 
0278    85 D2                     TEST        DX,DX 
027A    75 07                     JNE         L$8 
027C    85 C0                     TEST        AX,AX 
027E    75 03                     JNE         L$8 
0280    E9 DC 00                  JMP         L$19 
0283                          L$8:
0283    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0286    C5 5C 0C                  LDS         BX,dword ptr 0xc[SI] 
0289    83 C3 0E                  ADD         BX,0x000e 
028C                          L$9:
028C    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
028F    8B 17                     MOV         DX,word ptr [BX] 
0291    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0294    89 44 0C                  MOV         word ptr 0xc[SI],AX 
0297    89 54 0E                  MOV         word ptr 0xe[SI],DX 
029A                          L$10:
029A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
029D    8B 54 0C                  MOV         DX,word ptr 0xc[SI] 
02A0    8B 44 0E                  MOV         AX,word ptr 0xe[SI] 
02A3    85 C0                     TEST        AX,AX 
02A5    75 07                     JNE         L$12 
02A7    85 D2                     TEST        DX,DX 
02A9    75 03                     JNE         L$12 
02AB                          L$11:
02AB    E9 97 01                  JMP         L$28 
02AE                          L$12:
02AE    89 D1                     MOV         CX,DX 
02B0    89 C2                     MOV         DX,AX 
02B2    8B 5C 10                  MOV         BX,word ptr 0x10[SI] 
02B5    8B 44 12                  MOV         AX,word ptr 0x12[SI] 
02B8    39 C2                     CMP         DX,AX 
02BA    75 04                     JNE         L$13 
02BC    39 D9                     CMP         CX,BX 
02BE    74 EB                     JE          L$11 
02C0                          L$13:
02C0    89 CA                     MOV         DX,CX 
02C2    8E 44 0E                  MOV         ES,word ptr 0xe[SI] 
02C5    89 D3                     MOV         BX,DX 
02C7    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
02CB    24 7F                     AND         AL,0x7f 
02CD    34 C0                     XOR         AL,0xc0 
02CF    04 40                     ADD         AL,0x40 
02D1    98                        CBW         
02D2    89 C3                     MOV         BX,AX 
02D4    D1 E3                     SHL         BX,0x01 
02D6    D1 E3                     SHL         BX,0x01 
02D8    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
02DD    8B 05                     MOV         AX,word ptr [DI] 
02DF    89 46 FC                  MOV         word ptr -0x4[BP],AX 
02E2    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
02E5    89 46 F8                  MOV         word ptr -0x8[BP],AX 
02E8    06                        PUSH        ES 
02E9    52                        PUSH        DX 
02EA    89 F3                     MOV         BX,SI 
02EC    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
02EF    89 F8                     MOV         AX,DI 
02F1    8C DA                     MOV         DX,DS 
02F3    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
02F6    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
02F9    FF 5D 08                  CALL        dword ptr 0x8[DI] 
02FC    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
0300    84 C0                     TEST        AL,AL 
0302    75 A7                     JNE         L$11 
0304    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0307    C5 5C 0C                  LDS         BX,dword ptr 0xc[SI] 
030A    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
030D    24 7F                     AND         AL,0x7f 
030F    34 C0                     XOR         AL,0xc0 
0311    04 40                     ADD         AL,0x40 
0313    3C 03                     CMP         AL,0x03 
0315    74 03                     JE          L$15 
0317                          L$14:
0317    E9 69 FE                  JMP         L$3 
031A                          L$15:
031A    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
031E    24 01                     AND         AL,0x01 
0320    74 F5                     JE          L$14 
0322    83 7F 14 00               CMP         word ptr 0x14[BX],0x0000 
0326    76 06                     JBE         L$16 
0328    83 7F 16 00               CMP         word ptr 0x16[BX],0x0000 
032C    77 E9                     JA          L$14 
032E                          L$16:
032E    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
0332    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
0337    05 F8 21                  ADD         AX,0x21f8 
033A    9A 00 00 00 00            CALL        bool far LoadTask::IsBusy() 
033F    84 C0                     TEST        AL,AL 
0341    74 03                     JE          L$18 
0343                          L$17:
0343    E9 23 FE                  JMP         L$1 
0346                          L$18:
0346    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0349    8B 5C 0C                  MOV         BX,word ptr 0xc[SI] 
034C    8B 4C 0E                  MOV         CX,word ptr 0xe[SI] 
034F    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
0353    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
0358    9A 00 00 00 00            CALL        void far App::LoadImageNodeContent( Node far * ) 
035D    EB E4                     JMP         L$17 
035F                          L$19:
035F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0362    C5 5C 0C                  LDS         BX,dword ptr 0xc[SI] 
0365    83 C3 0B                  ADD         BX,0x000b 
0368    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
036B    8B 17                     MOV         DX,word ptr [BX] 
036D    85 D2                     TEST        DX,DX 
036F    75 07                     JNE         L$21 
0371    85 C0                     TEST        AX,AX 
0373    75 03                     JNE         L$21 
0375                          L$20:
0375    E9 22 FF                  JMP         L$10 
0378                          L$21:
0378    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
037B    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
037E    8B 54 0E                  MOV         DX,word ptr 0xe[SI] 
0381    85 D2                     TEST        DX,DX 
0383    75 04                     JNE         L$22 
0385    85 C0                     TEST        AX,AX 
0387    74 EC                     JE          L$20 
0389                          L$22:
0389    89 C3                     MOV         BX,AX 
038B    8E DA                     MOV         DS,DX 
038D    83 C3 0B                  ADD         BX,0x000b 
0390    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0393    30 E4                     XOR         AH,AH 
0395    8B 17                     MOV         DX,word ptr [BX] 
0397    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
039A    89 44 0C                  MOV         word ptr 0xc[SI],AX 
039D    89 54 0E                  MOV         word ptr 0xe[SI],DX 
03A0    8B 54 0C                  MOV         DX,word ptr 0xc[SI] 
03A3    8B 44 0E                  MOV         AX,word ptr 0xe[SI] 
03A6    85 C0                     TEST        AX,AX 
03A8    75 04                     JNE         L$23 
03AA    85 D2                     TEST        DX,DX 
03AC    74 CA                     JE          L$21 
03AE                          L$23:
03AE    8E C0                     MOV         ES,AX 
03B0    89 D3                     MOV         BX,DX 
03B2    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
03B6    24 7F                     AND         AL,0x7f 
03B8    34 C0                     XOR         AL,0xc0 
03BA    04 40                     ADD         AL,0x40 
03BC    98                        CBW         
03BD    89 C3                     MOV         BX,AX 
03BF    D1 E3                     SHL         BX,0x01 
03C1    D1 E3                     SHL         BX,0x01 
03C3    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
03C8    8B 05                     MOV         AX,word ptr [DI] 
03CA    89 46 F8                  MOV         word ptr -0x8[BP],AX 
03CD    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
03D0    89 46 FC                  MOV         word ptr -0x4[BP],AX 
03D3    06                        PUSH        ES 
03D4    52                        PUSH        DX 
03D5    89 F3                     MOV         BX,SI 
03D7    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
03DA    89 F8                     MOV         AX,DI 
03DC    8C DA                     MOV         DX,DS 
03DE    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
03E1    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
03E4    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
03E7    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
03EB    84 C0                     TEST        AL,AL 
03ED    75 86                     JNE         L$20 
03EF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
03F2    83 7C 2A 00               CMP         word ptr 0x2a[SI],0x0000 
03F6    75 2D                     JNE         L$24 
03F8    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
03FB    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
03FE    85 D2                     TEST        DX,DX 
0400    75 23                     JNE         L$24 
0402    85 C0                     TEST        AX,AX 
0404    75 1F                     JNE         L$24 
0406    8B 4C 0C                  MOV         CX,word ptr 0xc[SI] 
0409    8B 44 0E                  MOV         AX,word ptr 0xe[SI] 
040C    C5 1C                     LDS         BX,dword ptr [SI] 
040E    8B BF 46 02               MOV         DI,word ptr 0x246[BX] 
0412    8B 97 48 02               MOV         DX,word ptr 0x248[BX] 
0416    81 C7 E0 02               ADD         DI,0x02e0 
041A    89 CB                     MOV         BX,CX 
041C    89 C1                     MOV         CX,AX 
041E    89 F8                     MOV         AX,DI 
0420    9A 00 00 00 00            CALL        void far PageRenderer::MarkNodeLayoutComplete( Node far * ) 
0425                          L$24:
0425    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0428    C5 5C 0C                  LDS         BX,dword ptr 0xc[SI] 
042B    83 C3 0E                  ADD         BX,0x000e 
042E    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0431    30 E4                     XOR         AH,AH 
0433    8B 17                     MOV         DX,word ptr [BX] 
0435    85 D2                     TEST        DX,DX 
0437    74 03                     JE          L$26 
0439                          L$25:
0439    E9 47 FE                  JMP         L$8 
043C                          L$26:
043C    85 C0                     TEST        AX,AX 
043E    75 03                     JNE         L$27 
0440    E9 35 FF                  JMP         L$21 
0443                          L$27:
0443    EB F4                     JMP         L$25 
0445                          L$28:
0445    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
0449    84 C0                     TEST        AL,AL 
044B    74 4B                     JE          L$31 
044D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0450    C7 44 0C 00 00            MOV         word ptr 0xc[SI],0x0000 
0455    C7 44 0E 00 00            MOV         word ptr 0xe[SI],0x0000 
045A    C7 44 10 00 00            MOV         word ptr 0x10[SI],0x0000 
045F    C7 44 12 00 00            MOV         word ptr 0x12[SI],0x0000 
0464    80 7C 40 00               CMP         byte ptr 0x40[SI],0x00 
0468    74 03                     JE          L$30 
046A                          L$29:
046A    E9 FC FC                  JMP         L$1 
046D                          L$30:
046D    C5 1C                     LDS         BX,dword ptr [SI] 
046F    8B 87 46 02               MOV         AX,word ptr 0x246[BX] 
0473    8B 97 48 02               MOV         DX,word ptr 0x248[BX] 
0477    05 E0 02                  ADD         AX,0x02e0 
047A    9A 00 00 00 00            CALL        void far PageRenderer::MarkPageLayoutComplete() 
047F    31 C0                     XOR         AX,AX 
0481    50                        PUSH        AX 
0482    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0485    C5 1C                     LDS         BX,dword ptr [SI] 
0487    8B 87 46 02               MOV         AX,word ptr 0x246[BX] 
048B    8B 97 48 02               MOV         DX,word ptr 0x248[BX] 
048F    05 22 1D                  ADD         AX,0x1d22 
0492    BB 00 00                  MOV         BX,offset L$70 
0495    E9 7F 00                  JMP         L$32 
0498                          L$31:
0498    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
049B    80 7C 40 00               CMP         byte ptr 0x40[SI],0x00 
049F    75 C9                     JNE         L$29 
04A1    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
04A6    81 C3 F0 12               ADD         BX,0x12f0 
04AA    80 7F 04 05               CMP         byte ptr 0x4[BX],0x05 
04AE    75 BA                     JNE         L$29 
04B0    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04B3    8B 54 0C                  MOV         DX,word ptr 0xc[SI] 
04B6    8B 44 0E                  MOV         AX,word ptr 0xe[SI] 
04B9    85 C0                     TEST        AX,AX 
04BB    75 AD                     JNE         L$29 
04BD    85 D2                     TEST        DX,DX 
04BF    75 A9                     JNE         L$29 
04C1    C5 1C                     LDS         BX,dword ptr [SI] 
04C3    8B 87 46 02               MOV         AX,word ptr 0x246[BX] 
04C7    8B 97 48 02               MOV         DX,word ptr 0x248[BX] 
04CB    05 E0 02                  ADD         AX,0x02e0 
04CE    9A 00 00 00 00            CALL        void far PageRenderer::MarkPageLayoutComplete() 
04D3    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
04D7    84 C0                     TEST        AL,AL 
04D9    75 44                     JNE         L$33 
04DB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04DE    C5 1C                     LDS         BX,dword ptr [SI] 
04E0    8B 87 5A 02               MOV         AX,word ptr 0x25a[BX] 
04E4    8B 8F 5C 02               MOV         CX,word ptr 0x25c[BX] 
04E8    36 8B 3E 00 00            MOV         DI,word ptr SS:App far * far App::app 
04ED    36 8B 1E 02 00            MOV         BX,word ptr SS:App far * far App::app+0x2 
04F2    89 5E FA                  MOV         word ptr -0x6[BP],BX 
04F5    89 C3                     MOV         BX,AX 
04F7    89 F8                     MOV         AX,DI 
04F9    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
04FC    9A 00 00 00 00            CALL        void far App::LoadImageNodeContent( Node far * ) 
0501    31 C0                     XOR         AX,AX 
0503    50                        PUSH        AX 
0504    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0507    C5 1C                     LDS         BX,dword ptr [SI] 
0509    8B 87 46 02               MOV         AX,word ptr 0x246[BX] 
050D    8B 97 48 02               MOV         DX,word ptr 0x248[BX] 
0511    05 22 1D                  ADD         AX,0x1d22 
0514    BB 1B 00                  MOV         BX,offset L$71 
0517                          L$32:
0517    B9 00 00                  MOV         CX,Layout_DATA2 
051A    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
051F                          L$33:
051F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0522    C6 44 40 01               MOV         byte ptr 0x40[SI],0x01 
0526    E9 40 FC                  JMP         L$1 

Routine Size: 952 bytes,    Routine Base: Layout_TEXT + 0171

0529                          void far Layout::BreakNewLine():
0529    53                        PUSH        BX 
052A    51                        PUSH        CX 
052B    56                        PUSH        SI 
052C    57                        PUSH        DI 
052D    55                        PUSH        BP 
052E    89 E5                     MOV         BP,SP 
0530    83 EC 06                  SUB         SP,0x0006 
0533    89 C6                     MOV         SI,AX 
0535    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0538    8E DA                     MOV         DS,DX 
053A    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
053D    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0540    85 C0                     TEST        AX,AX 
0542    75 04                     JNE         L$34 
0544    85 D2                     TEST        DX,DX 
0546    74 3F                     JE          L$35 
0548                          L$34:
0548    89 D0                     MOV         AX,DX 
054A    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
054D    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
0552    89 C3                     MOV         BX,AX 
0554    8E DA                     MOV         DS,DX 
0556    8A 47 03                  MOV         AL,byte ptr 0x3[BX] 
0559    34 80                     XOR         AL,0x80 
055B    04 80                     ADD         AL,0x80 
055D    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0560    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0563    8D 4C 14                  LEA         CX,0x14[SI] 
0566    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0569    8D 5C 2C                  LEA         BX,0x2c[SI] 
056C    3C 01                     CMP         AL,0x01 
056E    75 19                     JNE         L$36 
0570    8E DA                     MOV         DS,DX 
0572    C4 3F                     LES         DI,dword ptr [BX] 
0574    89 CB                     MOV         BX,CX 
0576    C5 17                     LDS         DX,dword ptr [BX] 
0578    26 8B 45 02               MOV         AX,word ptr ES:0x2[DI] 
057C    89 D3                     MOV         BX,DX 
057E    2B 07                     SUB         AX,word ptr [BX] 
0580    99                        CWD         
0581    2B C2                     SUB         AX,DX 
0583    D1 F8                     SAR         AX,0x01 
0585    EB 3A                     JMP         L$37 
0587                          L$35:
0587    EB 53                     JMP         L$38 
0589                          L$36:
0589    8E DA                     MOV         DS,DX 
058B    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
058E    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
0591    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
0596    89 C7                     MOV         DI,AX 
0598    8E DA                     MOV         DS,DX 
059A    8A 45 03                  MOV         AL,byte ptr 0x3[DI] 
059D    34 80                     XOR         AL,0x80 
059F    04 80                     ADD         AL,0x80 
05A1    3C 02                     CMP         AL,0x02 
05A3    75 37                     JNE         L$38 
05A5    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
05A8    C5 07                     LDS         AX,dword ptr [BX] 
05AA    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
05AD    89 CB                     MOV         BX,CX 
05AF    26 8B 1F                  MOV         BX,word ptr ES:[BX] 
05B2    89 CF                     MOV         DI,CX 
05B4    26 8B 55 02               MOV         DX,word ptr ES:0x2[DI] 
05B8    89 C7                     MOV         DI,AX 
05BA    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
05BD    8E DA                     MOV         DS,DX 
05BF    2B 07                     SUB         AX,word ptr [BX] 
05C1                          L$37:
05C1    31 D2                     XOR         DX,DX 
05C3    52                        PUSH        DX 
05C4    50                        PUSH        AX 
05C5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
05C8    FF 74 0A                  PUSH        word ptr 0xa[SI] 
05CB    FF 74 08                  PUSH        word ptr 0x8[SI] 
05CE    8B 5C 04                  MOV         BX,word ptr 0x4[SI] 
05D1    8B 4C 06                  MOV         CX,word ptr 0x6[SI] 
05D4    89 F0                     MOV         AX,SI 
05D6    8C DA                     MOV         DX,DS 
05D8    0E                        PUSH        CS 
05D9    E8 00 00                  CALL        void far Layout::TranslateNodes( Node far *, Node far *, int, int ) 
05DC                          L$38:
05DC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
05DF    8D 5C 2C                  LEA         BX,0x2c[SI] 
05E2    C4 3F                     LES         DI,dword ptr [BX] 
05E4    8D 5C 14                  LEA         BX,0x14[SI] 
05E7    8B 17                     MOV         DX,word ptr [BX] 
05E9    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
05EC    26 8B 05                  MOV         AX,word ptr ES:[DI] 
05EF    8E C1                     MOV         ES,CX 
05F1    89 D7                     MOV         DI,DX 
05F3    26 89 05                  MOV         word ptr ES:[DI],AX 
05F6    C5 3F                     LDS         DI,dword ptr [BX] 
05F8    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
05FB    26 8B 44 28               MOV         AX,word ptr ES:0x28[SI] 
05FF    01 45 02                  ADD         word ptr 0x2[DI],AX 
0602    06                        PUSH        ES 
0603    1F                        POP         DS 
0604    C7 44 28 00 00            MOV         word ptr 0x28[SI],0x0000 
0609    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
060E    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
0613    E9 53 FB                  JMP         L$1 

Routine Size: 237 bytes,    Routine Base: Layout_TEXT + 0529

0616                          void far Layout::ProgressCursor( Node far *, int, int ):
0616    56                        PUSH        SI 
0617    57                        PUSH        DI 
0618    55                        PUSH        BP 
0619    89 E5                     MOV         BP,SP 
061B    89 C6                     MOV         SI,AX 
061D    89 D7                     MOV         DI,DX 
061F    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
0623    74 04                     JE          L$39 
0625    83 46 0A 02               ADD         word ptr 0xa[BP],0x0002 
0629                          L$39:
0629    8E DF                     MOV         DS,DI 
062B    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
062E    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0631    85 C0                     TEST        AX,AX 
0633    75 0A                     JNE         L$40 
0635    85 D2                     TEST        DX,DX 
0637    75 06                     JNE         L$40 
0639    89 5C 04                  MOV         word ptr 0x4[SI],BX 
063C    89 4C 06                  MOV         word ptr 0x6[SI],CX 
063F                          L$40:
063F    8E DF                     MOV         DS,DI 
0641    89 5C 08                  MOV         word ptr 0x8[SI],BX 
0644    89 4C 0A                  MOV         word ptr 0xa[SI],CX 
0647    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
064A    3B 44 28                  CMP         AX,word ptr 0x28[SI] 
064D    7E 1F                     JLE         L$41 
064F    2B 44 28                  SUB         AX,word ptr 0x28[SI] 
0652    50                        PUSH        AX 
0653    31 C0                     XOR         AX,AX 
0655    50                        PUSH        AX 
0656    51                        PUSH        CX 
0657    53                        PUSH        BX 
0658    8B 5C 04                  MOV         BX,word ptr 0x4[SI] 
065B    8B 4C 06                  MOV         CX,word ptr 0x6[SI] 
065E    89 F0                     MOV         AX,SI 
0660    89 FA                     MOV         DX,DI 
0662    0E                        PUSH        CS 
0663    E8 00 00                  CALL        void far Layout::TranslateNodes( Node far *, Node far *, int, int ) 
0666    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0669    8E DF                     MOV         DS,DI 
066B    89 44 28                  MOV         word ptr 0x28[SI],AX 
066E                          L$41:
066E    8E DF                     MOV         DS,DI 
0670    83 C6 14                  ADD         SI,0x0014 
0673    C5 1C                     LDS         BX,dword ptr [SI] 
0675    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0678    01 07                     ADD         word ptr [BX],AX 
067A    5D                        POP         BP 
067B    5F                        POP         DI 
067C    5E                        POP         SI 
067D    CA 04 00                  RETF        0x0004 

Routine Size: 106 bytes,    Routine Base: Layout_TEXT + 0616

0680                          void far Layout::TranslateNodes( Node far *, Node far *, int, int ):
0680    55                        PUSH        BP 
0681    89 E5                     MOV         BP,SP 
0683    EB 0D                     JMP         L$43 
0685                          L$42:
0685    89 D8                     MOV         AX,BX 
0687    89 CA                     MOV         DX,CX 
0689    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
068E    89 C3                     MOV         BX,AX 
0690    89 D1                     MOV         CX,DX 
0692                          L$43:
0692    85 C9                     TEST        CX,CX 
0694    75 04                     JNE         L$44 
0696    85 DB                     TEST        BX,BX 
0698    74 18                     JE          L$45 
069A                          L$44:
069A    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
069D    8E D9                     MOV         DS,CX 
069F    01 57 03                  ADD         word ptr 0x3[BX],DX 
06A2    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
06A5    01 57 05                  ADD         word ptr 0x5[BX],DX 
06A8    3B 4E 08                  CMP         CX,word ptr 0x8[BP] 
06AB    75 D8                     JNE         L$42 
06AD    3B 5E 06                  CMP         BX,word ptr 0x6[BP] 
06B0    75 D3                     JNE         L$42 
06B2                          L$45:
06B2    5D                        POP         BP 
06B3    CA 08 00                  RETF        0x0008 

Routine Size: 54 bytes,    Routine Base: Layout_TEXT + 0680

06B6                          void far Layout::OnNodeEmitted( Node far * ):
06B6    56                        PUSH        SI 
06B7    89 C6                     MOV         SI,AX 
06B9    8E DA                     MOV         DS,DX 
06BB    89 D8                     MOV         AX,BX 
06BD    8B 5C 0C                  MOV         BX,word ptr 0xc[SI] 
06C0    8B 54 0E                  MOV         DX,word ptr 0xe[SI] 
06C3    85 D2                     TEST        DX,DX 
06C5    75 16                     JNE         L$46 
06C7    85 DB                     TEST        BX,BX 
06C9    75 12                     JNE         L$46 
06CB    C4 1C                     LES         BX,dword ptr [SI] 
06CD    26 8B 97 5A 02            MOV         DX,word ptr ES:0x25a[BX] 
06D2    26 8B 9F 5C 02            MOV         BX,word ptr ES:0x25c[BX] 
06D7    89 54 0C                  MOV         word ptr 0xc[SI],DX 
06DA    89 5C 0E                  MOV         word ptr 0xe[SI],BX 
06DD                          L$46:
06DD    89 44 10                  MOV         word ptr 0x10[SI],AX 
06E0    89 4C 12                  MOV         word ptr 0x12[SI],CX 
06E3    5E                        POP         SI 
06E4    CB                        RETF        

Routine Size: 47 bytes,    Routine Base: Layout_TEXT + 06B6

06E5                          void far Layout::PadHorizontal( int, int ):
06E5    56                        PUSH        SI 
06E6    57                        PUSH        DI 
06E7    55                        PUSH        BP 
06E8    89 E5                     MOV         BP,SP 
06EA    50                        PUSH        AX 
06EB    89 C7                     MOV         DI,AX 
06ED    8E C2                     MOV         ES,DX 
06EF    89 D8                     MOV         AX,BX 
06F1    8E DA                     MOV         DS,DX 
06F3    8D 75 2C                  LEA         SI,0x2c[DI] 
06F6    C5 1C                     LDS         BX,dword ptr [SI] 
06F8    89 DE                     MOV         SI,BX 
06FA    8C 5E FE                  MOV         word ptr -0x2[BP],DS 
06FD    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0700    29 CA                     SUB         DX,CX 
0702    03 07                     ADD         AX,word ptr [BX] 
0704    39 D0                     CMP         AX,DX 
0706    7C 14                     JL          L$47 
0708    03 47 02                  ADD         AX,word ptr 0x2[BX] 
070B    29 C8                     SUB         AX,CX 
070D    99                        CWD         
070E    2B C2                     SUB         AX,DX 
0710    D1 F8                     SAR         AX,0x01 
0712    89 07                     MOV         word ptr [BX],AX 
0714    89 C1                     MOV         CX,AX 
0716    41                        INC         CX 
0717    89 4F 02                  MOV         word ptr 0x2[BX],CX 
071A    EB 05                     JMP         L$48 
071C                          L$47:
071C    89 07                     MOV         word ptr [BX],AX 
071E    29 4F 02                  SUB         word ptr 0x2[BX],CX 
0721                          L$48:
0721    8D 5D 14                  LEA         BX,0x14[DI] 
0724    26 C5 3F                  LDS         DI,dword ptr ES:[BX] 
0727    8B 05                     MOV         AX,word ptr [DI] 
0729    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
072C    26 3B 04                  CMP         AX,word ptr ES:[SI] 
072F    7D 05                     JGE         L$49 
0731    26 8B 04                  MOV         AX,word ptr ES:[SI] 
0734    89 05                     MOV         word ptr [DI],AX 
0736                          L$49:
0736    89 EC                     MOV         SP,BP 
0738    5D                        POP         BP 
0739    5F                        POP         DI 
073A    5E                        POP         SI 
073B    CB                        RETF        

Routine Size: 87 bytes,    Routine Base: Layout_TEXT + 06E5

073C                          void far Layout::RestrictHorizontal( int ):
073C    51                        PUSH        CX 
073D    56                        PUSH        SI 
073E    57                        PUSH        DI 
073F    89 D9                     MOV         CX,BX 
0741    8E DA                     MOV         DS,DX 
0743    89 C6                     MOV         SI,AX 
0745    83 C6 2C                  ADD         SI,0x002c 
0748    C4 1C                     LES         BX,dword ptr [SI] 
074A    89 C6                     MOV         SI,AX 
074C    83 C6 14                  ADD         SI,0x0014 
074F    C5 3C                     LDS         DI,dword ptr [SI] 
0751    8B 05                     MOV         AX,word ptr [DI] 
0753    01 C8                     ADD         AX,CX 
0755    26 3B 47 02               CMP         AX,word ptr ES:0x2[BX] 
0759    7D 04                     JGE         L$50 
075B    26 89 47 02               MOV         word ptr ES:0x2[BX],AX 
075F                          L$50:
075F    5F                        POP         DI 
0760    5E                        POP         SI 
0761    59                        POP         CX 
0762    CB                        RETF        

Routine Size: 39 bytes,    Routine Base: Layout_TEXT + 073C

0763                          void far Layout::PadVertical( int ):
0763    51                        PUSH        CX 
0764    56                        PUSH        SI 
0765    57                        PUSH        DI 
0766    8E DA                     MOV         DS,DX 
0768    89 DA                     MOV         DX,BX 
076A    89 C3                     MOV         BX,AX 
076C    83 C3 2C                  ADD         BX,0x002c 
076F    C4 3F                     LES         DI,dword ptr [BX] 
0771    89 C3                     MOV         BX,AX 
0773    83 C3 14                  ADD         BX,0x0014 
0776    8B 37                     MOV         SI,word ptr [BX] 
0778    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
077B    26 8B 05                  MOV         AX,word ptr ES:[DI] 
077E    8E C1                     MOV         ES,CX 
0780    26 89 04                  MOV         word ptr ES:[SI],AX 
0783    C5 37                     LDS         SI,dword ptr [BX] 
0785    01 54 02                  ADD         word ptr 0x2[SI],DX 
0788    EB D5                     JMP         L$50 

Routine Size: 39 bytes,    Routine Base: Layout_TEXT + 0763

078A                          void far Layout::RecalculateLayoutForNode( Node far * ):
078A    56                        PUSH        SI 
078B    57                        PUSH        DI 
078C    55                        PUSH        BP 
078D    89 E5                     MOV         BP,SP 
078F    83 EC 06                  SUB         SP,0x0006 
0792    50                        PUSH        AX 
0793    52                        PUSH        DX 
0794    89 DE                     MOV         SI,BX 
0796    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0799    8E D9                     MOV         DS,CX 
079B    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
079E    24 7F                     AND         AL,0x7f 
07A0    34 C0                     XOR         AL,0xc0 
07A2    04 40                     ADD         AL,0x40 
07A4    98                        CBW         
07A5    89 C3                     MOV         BX,AX 
07A7    D1 E3                     SHL         BX,0x01 
07A9    D1 E3                     SHL         BX,0x01 
07AB    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
07B0    8B 1D                     MOV         BX,word ptr [DI] 
07B2    89 5E FE                  MOV         word ptr -0x2[BP],BX 
07B5    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
07B8    51                        PUSH        CX 
07B9    56                        PUSH        SI 
07BA    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
07BD    89 D1                     MOV         CX,DX 
07BF    89 F8                     MOV         AX,DI 
07C1    8C DA                     MOV         DX,DS 
07C3    8B 7E FE                  MOV         DI,word ptr -0x2[BP] 
07C6    26 FF 5D 08               CALL        dword ptr ES:0x8[DI] 
07CA    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
07CD    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
07D0    24 7F                     AND         AL,0x7f 
07D2    34 C0                     XOR         AL,0xc0 
07D4    04 40                     ADD         AL,0x40 
07D6    98                        CBW         
07D7    89 C3                     MOV         BX,AX 
07D9    D1 E3                     SHL         BX,0x01 
07DB    D1 E3                     SHL         BX,0x01 
07DD    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
07E2    8B 1D                     MOV         BX,word ptr [DI] 
07E4    89 5E FE                  MOV         word ptr -0x2[BP],BX 
07E7    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
07EA    FF 76 FC                  PUSH        word ptr -0x4[BP] 
07ED    56                        PUSH        SI 
07EE    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
07F1    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
07F4    89 F8                     MOV         AX,DI 
07F6    8C DA                     MOV         DX,DS 
07F8    8B 7E FE                  MOV         DI,word ptr -0x2[BP] 
07FB    26 FF 5D 04               CALL        dword ptr ES:0x4[DI] 
07FF    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0802    8D 5C 11                  LEA         BX,0x11[SI] 
0805    EB 17                     JMP         L$52 
0807                          L$51:
0807    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
080A    89 F9                     MOV         CX,DI 
080C    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
080F    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
0812    0E                        PUSH        CS 
0813    E8 00 00                  CALL        void far Layout::RecalculateLayoutForNode( Node far * ) 
0816    8E DF                     MOV         DS,DI 
0818    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
081B    83 C3 0E                  ADD         BX,0x000e 
081E                          L$52:
081E    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0821    30 E4                     XOR         AH,AH 
0823    8B 1F                     MOV         BX,word ptr [BX] 
0825    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0828    89 DF                     MOV         DI,BX 
082A    85 FF                     TEST        DI,DI 
082C    75 D9                     JNE         L$51 
082E    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
0832    75 D3                     JNE         L$51 
0834    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0837    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
083A    24 7F                     AND         AL,0x7f 
083C    34 C0                     XOR         AL,0xc0 
083E    04 40                     ADD         AL,0x40 
0840    98                        CBW         
0841    89 C3                     MOV         BX,AX 
0843    D1 E3                     SHL         BX,0x01 
0845    D1 E3                     SHL         BX,0x01 
0847    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
084C    8B 1D                     MOV         BX,word ptr [DI] 
084E    89 5E FE                  MOV         word ptr -0x2[BP],BX 
0851    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
0854    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0857    56                        PUSH        SI 
0858    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
085B    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
085E    89 F8                     MOV         AX,DI 
0860    8C DA                     MOV         DX,DS 
0862    8B 76 FE                  MOV         SI,word ptr -0x2[BP] 
0865    26 FF 5C 0C               CALL        dword ptr ES:0xc[SI] 
0869    E9 CA FE                  JMP         L$49 

Routine Size: 226 bytes,    Routine Base: Layout_TEXT + 078A

086C                          void far Layout::RecalculateLayout():
086C    53                        PUSH        BX 
086D    51                        PUSH        CX 
086E    56                        PUSH        SI 
086F    57                        PUSH        DI 
0870    89 C6                     MOV         SI,AX 
0872    89 D7                     MOV         DI,DX 
0874    0E                        PUSH        CS 
0875    E8 00 00                  CALL        void far Layout::Reset() 
0878    8E DF                     MOV         DS,DI 
087A    C5 1C                     LDS         BX,dword ptr [SI] 
087C    8B 97 5A 02               MOV         DX,word ptr 0x25a[BX] 
0880    8B 8F 5C 02               MOV         CX,word ptr 0x25c[BX] 
0884    89 D3                     MOV         BX,DX 
0886    89 F0                     MOV         AX,SI 
0888    89 FA                     MOV         DX,DI 
088A    0E                        PUSH        CS 
088B    E8 00 00                  CALL        void far Layout::RecalculateLayoutForNode( Node far * ) 
088E    8E DF                     MOV         DS,DI 
0890    C5 1C                     LDS         BX,dword ptr [SI] 
0892    8B 87 46 02               MOV         AX,word ptr 0x246[BX] 
0896    8B 97 48 02               MOV         DX,word ptr 0x248[BX] 
089A    05 E0 02                  ADD         AX,0x02e0 
089D    9A 00 00 00 00            CALL        void far PageRenderer::MarkPageLayoutComplete() 
08A2    8E DF                     MOV         DS,DI 
08A4    C5 1C                     LDS         BX,dword ptr [SI] 
08A6    8B 87 46 02               MOV         AX,word ptr 0x246[BX] 
08AA    8B 97 48 02               MOV         DX,word ptr 0x248[BX] 
08AE    05 E0 02                  ADD         AX,0x02e0 
08B1    9A 00 00 00 00            CALL        void far PageRenderer::RefreshAll() 
08B6    E9 B3 F8                  JMP         L$2 

Routine Size: 77 bytes,    Routine Base: Layout_TEXT + 086C

08B9                          void far Layout::MarkParsingComplete():
08B9    53                        PUSH        BX 
08BA    89 C3                     MOV         BX,AX 
08BC    8E DA                     MOV         DS,DX 
08BE    C7 47 10 00 00            MOV         word ptr 0x10[BX],0x0000 
08C3    C7 47 12 00 00            MOV         word ptr 0x12[BX],0x0000 
08C8    5B                        POP         BX 
08C9    CB                        RETF        

Routine Size: 17 bytes,    Routine Base: Layout_TEXT + 08B9

08CA                          int far Layout::CalculateWidth( ExplicitDimension ):
08CA    51                        PUSH        CX 
08CB    56                        PUSH        SI 
08CC    57                        PUSH        DI 
08CD    85 DB                     TEST        BX,BX 
08CF    74 6B                     JE          L$60 
08D1    7D 26                     JGE         L$54 
08D3    8E DA                     MOV         DS,DX 
08D5    89 C7                     MOV         DI,AX 
08D7    83 C7 2C                  ADD         DI,0x002c 
08DA    C5 35                     LDS         SI,dword ptr [DI] 
08DC    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
08DF    2B 04                     SUB         AX,word ptr [SI] 
08E1    99                        CWD         
08E2    89 C7                     MOV         DI,AX 
08E4    89 D6                     MOV         SI,DX 
08E6    85 DB                     TEST        BX,BX 
08E8    7D 02                     JGE         L$53 
08EA    F7 DB                     NEG         BX 
08EC                          L$53:
08EC    89 D8                     MOV         AX,BX 
08EE    99                        CWD         
08EF    89 C3                     MOV         BX,AX 
08F1    89 D1                     MOV         CX,DX 
08F3    89 F8                     MOV         AX,DI 
08F5    89 F2                     MOV         DX,SI 
08F7    EB 32                     JMP         L$59 
08F9                          L$54:
08F9    7D 06                     JGE         L$55 
08FB    89 D9                     MOV         CX,BX 
08FD    F7 D9                     NEG         CX 
08FF    EB 02                     JMP         L$56 
0901                          L$55:
0901    89 D9                     MOV         CX,BX 
0903                          L$56:
0903    89 C8                     MOV         AX,CX 
0905    36 C5 36 00 00            LDS         SI,dword ptr SS:VideoDriver far * far Platform::video 
090A    C5 5C 10                  LDS         BX,dword ptr 0x10[SI] 
090D    83 7F 0E 64               CMP         word ptr 0xe[BX],0x0064 
0911    75 03                     JNE         L$58 
0913                          L$57:
0913    E9 49 FE                  JMP         L$50 
0916                          L$58:
0916    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
0919    99                        CWD         
091A    89 C6                     MOV         SI,AX 
091C    89 D3                     MOV         BX,DX 
091E    89 C8                     MOV         AX,CX 
0920    99                        CWD         
0921    89 C7                     MOV         DI,AX 
0923    89 D1                     MOV         CX,DX 
0925    89 F0                     MOV         AX,SI 
0927    89 DA                     MOV         DX,BX 
0929    89 FB                     MOV         BX,DI 
092B                          L$59:
092B    9A 00 00 00 00            CALL        __I4M 
0930    BB 64 00                  MOV         BX,0x0064 
0933    31 C9                     XOR         CX,CX 
0935    9A 00 00 00 00            CALL        __I4D 
093A    EB D7                     JMP         L$57 
093C                          L$60:
093C    31 C0                     XOR         AX,AX 
093E    EB D3                     JMP         L$57 

Routine Size: 118 bytes,    Routine Base: Layout_TEXT + 08CA

0940                          int far Layout::CalculateHeight( ExplicitDimension ):
0940    51                        PUSH        CX 
0941    56                        PUSH        SI 
0942    57                        PUSH        DI 
0943    55                        PUSH        BP 
0944    89 E5                     MOV         BP,SP 
0946    50                        PUSH        AX 
0947    50                        PUSH        AX 
0948    85 DB                     TEST        BX,BX 
094A    74 3F                     JE          L$63 
094C    7D 35                     JGE         L$62 
094E    36 C5 36 00 00            LDS         SI,dword ptr SS:App far * far App::app 
0953    81 C6 22 1D               ADD         SI,0x1d22 
0957    8B 84 6C 02               MOV         AX,word ptr 0x26c[SI] 
095B    99                        CWD         
095C    89 C6                     MOV         SI,AX 
095E    89 D7                     MOV         DI,DX 
0960    85 DB                     TEST        BX,BX 
0962    7D 02                     JGE         L$61 
0964    F7 DB                     NEG         BX 
0966                          L$61:
0966    89 D8                     MOV         AX,BX 
0968    99                        CWD         
0969    89 C3                     MOV         BX,AX 
096B    89 D1                     MOV         CX,DX 
096D    89 F0                     MOV         AX,SI 
096F    89 FA                     MOV         DX,DI 
0971    9A 00 00 00 00            CALL        __I4M 
0976    BB 64 00                  MOV         BX,0x0064 
0979    31 C9                     XOR         CX,CX 
097B    9A 00 00 00 00            CALL        __I4D 
0980    E9 77 00                  JMP         L$69 
0983                          L$62:
0983    7D 08                     JGE         L$64 
0985    89 DF                     MOV         DI,BX 
0987    F7 DF                     NEG         DI 
0989    EB 04                     JMP         L$65 
098B                          L$63:
098B    EB 6B                     JMP         L$68 
098D                          L$64:
098D    89 DF                     MOV         DI,BX 
098F                          L$65:
098F    89 F9                     MOV         CX,DI 
0991    36 C5 36 00 00            LDS         SI,dword ptr SS:VideoDriver far * far Platform::video 
0996    C5 5C 10                  LDS         BX,dword ptr 0x10[SI] 
0999    89 DE                     MOV         SI,BX 
099B    1E                        PUSH        DS 
099C    07                        POP         ES 
099D    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
09A0    3D 64 00                  CMP         AX,0x0064 
09A3    74 21                     JE          L$66 
09A5    99                        CWD         
09A6    89 46 FC                  MOV         word ptr -0x4[BP],AX 
09A9    89 56 FE                  MOV         word ptr -0x2[BP],DX 
09AC    89 F8                     MOV         AX,DI 
09AE    99                        CWD         
09AF    BB 64 00                  MOV         BX,0x0064 
09B2    31 F9                     XOR         CX,DI 
09B4    9A 00 00 00 00            CALL        __I4M 
09B9    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
09BC    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
09BF    9A 00 00 00 00            CALL        __I4D 
09C4    89 C1                     MOV         CX,AX 
09C6                          L$66:
09C6    26 8B 44 0E               MOV         AX,word ptr ES:0xe[SI] 
09CA    3D 64 00                  CMP         AX,0x0064 
09CD    74 25                     JE          L$67 
09CF    99                        CWD         
09D0    89 C3                     MOV         BX,AX 
09D2    89 D6                     MOV         SI,DX 
09D4    89 C8                     MOV         AX,CX 
09D6    99                        CWD         
09D7    89 C1                     MOV         CX,AX 
09D9    89 D7                     MOV         DI,DX 
09DB    89 D8                     MOV         AX,BX 
09DD    89 F2                     MOV         DX,SI 
09DF    89 CB                     MOV         BX,CX 
09E1    89 F9                     MOV         CX,DI 
09E3    9A 00 00 00 00            CALL        __I4M 
09E8    BB 64 00                  MOV         BX,0x0064 
09EB    31 C9                     XOR         CX,CX 
09ED    9A 00 00 00 00            CALL        __I4D 
09F2    89 C1                     MOV         CX,AX 
09F4                          L$67:
09F4    89 C8                     MOV         AX,CX 
09F6    EB 02                     JMP         L$69 
09F8                          L$68:
09F8    31 C0                     XOR         AX,AX 
09FA                          L$69:
09FA    89 EC                     MOV         SP,BP 
09FC    5D                        POP         BP 
09FD    E9 5F FD                  JMP         L$50 

Routine Size: 192 bytes,    Routine Base: Layout_TEXT + 0940

No disassembly errors

List of external references

SYMBOL
-------
__I4D			0936 097C 09C0 09EE 
__I4M			092C 0972 09B5 09E4 
App far * far App::app	0330 0335 0351 0356 04A4 04EB 04F0 0951 
AppConfig far App::config
			031C 
bool far LoadTask::IsBusy()
			033B 
ElementStyle const far & far Node::GetStyle()
			054E 0592 
LinearAllocator far MemoryManager::pageAllocator
			0011 004C 01C2 022E 02FE 03E9 0447 04D5 
Node far * far Node::GetNextInTree()
			068A 
NodeHandler far * far Node::nodeHandlers[]
			019F 020B 02DB 03C6 07AE 07E0 084A 
VideoDriver far * far Platform::video
			0908 0994 
void far App::LoadImageNodeContent( Node far * )
			0359 04FD 
void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType )
			051B 
void far Layout::RecalculateLayoutForNode( Node far * )
			0814 088C 
void far Layout::Reset()0876 
void far Layout::TranslateNodes( Node far *, Node far *, int, int )
			05DA 0664 
void far PageRenderer::MarkNodeLayoutComplete( Node far * )
			0264 0421 
void far PageRenderer::MarkPageLayoutComplete()
			047B 04CF 089E 
void far PageRenderer::RefreshAll()
			08B2 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Layout_DATA1 PARA USE16 00000000 bytes

Segment: Layout_DATA2 BYTE USE16 0000002D bytes
0000                          L$70:
0000    4F 75 74 20 6F 66 20 6D 65 6D 6F 72 79 20 6C 6F Out of memory lo
0010    61 64 69 6E 67 20 70 61 67 65 00                ading page.
001B                          L$71:
001B    4C 6F 61 64 69 6E 67 20 69 6D 61 67 65 73 2E 2E Loading images..
002B    2E 00                                           ..

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'Layout_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$72 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$73 
0018                          L$72:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$74 
0026                          L$73:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$74:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'Layout_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$75 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$76 
0018                          L$75:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$77 
0026                          L$76:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$77:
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
far Layout::Layout( Page far & )
			Layout_TEXT		00000000
int far Layout::CalculateHeight( ExplicitDimension )
			Layout_TEXT		00000940
int far Layout::CalculateWidth( ExplicitDimension )
			Layout_TEXT		000008CA
void far Layout::BreakNewLine()
			Layout_TEXT		00000529
void far Layout::MarkParsingComplete()
			Layout_TEXT		000008B9
void far Layout::OnNodeEmitted( Node far * )
			Layout_TEXT		000006B6
void far Layout::PadHorizontal( int, int )
			Layout_TEXT		000006E5
void far Layout::PadVertical( int )
			Layout_TEXT		00000763
void far Layout::ProgressCursor( Node far *, int, int )
			Layout_TEXT		00000616
void far Layout::RecalculateLayout()
			Layout_TEXT		0000086C
void far Layout::RecalculateLayoutForNode( Node far * )
			Layout_TEXT		0000078A
void far Layout::Reset()Layout_TEXT		00000089
void far Layout::RestrictHorizontal( int )
			Layout_TEXT		0000073C
void far Layout::TranslateNodes( Node far *, Node far *, int, int )
			Layout_TEXT		00000680
void far Layout::Update()
			Layout_TEXT		00000171
