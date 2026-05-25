Module: F:\DOS\MICROWEB\dev\src\Layout.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Layout_TEXT BYTE USE16 00000A15 bytes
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
0180    E9 1B 01                  JMP         L$10 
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
01A3    89 46 F8                  MOV         word ptr -0x8[BP],AX 
01A6    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
01A9    89 46 FC                  MOV         word ptr -0x4[BP],AX 
01AC    06                        PUSH        ES 
01AD    52                        PUSH        DX 
01AE    89 F3                     MOV         BX,SI 
01B0    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
01B3    89 F8                     MOV         AX,DI 
01B5    8C DA                     MOV         DX,DS 
01B7    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
01BA    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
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
01E9    E9 A4 00                  JMP         L$9 
01EC                          L$5:
01EC    E9 6D 02                  JMP         L$29 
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
020F    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0212    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
0215    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0218    06                        PUSH        ES 
0219    52                        PUSH        DX 
021A    89 F3                     MOV         BX,SI 
021C    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
021F    89 F8                     MOV         AX,DI 
0221    8C DA                     MOV         DX,DS 
0223    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0226    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
0229    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
022C    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
0230    84 C0                     TEST        AL,AL 
0232    75 B8                     JNE         L$5 
0234    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0237    83 7C 2A 00               CMP         word ptr 0x2a[SI],0x0000 
023B    75 2F                     JNE         L$7 
023D    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
0240    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
0243    85 D2                     TEST        DX,DX 
0245    75 25                     JNE         L$7 
0247    85 C0                     TEST        AX,AX 
0249    75 21                     JNE         L$7 
024B    8B 4C 0C                  MOV         CX,word ptr 0xc[SI] 
024E    8B 44 0E                  MOV         AX,word ptr 0xe[SI] 
0251    C5 1C                     LDS         BX,dword ptr [SI] 
0253    8B 97 46 02               MOV         DX,word ptr 0x246[BX] 
0257    8B BF 48 02               MOV         DI,word ptr 0x248[BX] 
025B    81 C2 E0 02               ADD         DX,0x02e0 
025F    89 CB                     MOV         BX,CX 
0261    89 C1                     MOV         CX,AX 
0263    89 D0                     MOV         AX,DX 
0265    89 FA                     MOV         DX,DI 
0267    9A 00 00 00 00            CALL        void far PageRenderer::MarkNodeLayoutComplete( Node far * ) 
026C                          L$7:
026C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
026F    C5 5C 0C                  LDS         BX,dword ptr 0xc[SI] 
0272    83 C3 0E                  ADD         BX,0x000e 
0275    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0278    30 E4                     XOR         AH,AH 
027A    8B 17                     MOV         DX,word ptr [BX] 
027C    85 D2                     TEST        DX,DX 
027E    75 07                     JNE         L$8 
0280    85 C0                     TEST        AX,AX 
0282    75 03                     JNE         L$8 
0284    E9 EE 00                  JMP         L$20 
0287                          L$8:
0287    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
028A    C5 5C 0C                  LDS         BX,dword ptr 0xc[SI] 
028D    83 C3 0E                  ADD         BX,0x000e 
0290                          L$9:
0290    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0293    8B 17                     MOV         DX,word ptr [BX] 
0295    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0298    89 44 0C                  MOV         word ptr 0xc[SI],AX 
029B    89 54 0E                  MOV         word ptr 0xe[SI],DX 
029E                          L$10:
029E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
02A1    8B 54 0C                  MOV         DX,word ptr 0xc[SI] 
02A4    8B 44 0E                  MOV         AX,word ptr 0xe[SI] 
02A7    85 C0                     TEST        AX,AX 
02A9    75 07                     JNE         L$12 
02AB    85 D2                     TEST        DX,DX 
02AD    75 03                     JNE         L$12 
02AF                          L$11:
02AF    E9 AA 01                  JMP         L$29 
02B2                          L$12:
02B2    89 D1                     MOV         CX,DX 
02B4    89 C2                     MOV         DX,AX 
02B6    8B 5C 10                  MOV         BX,word ptr 0x10[SI] 
02B9    8B 44 12                  MOV         AX,word ptr 0x12[SI] 
02BC    39 C2                     CMP         DX,AX 
02BE    75 04                     JNE         L$13 
02C0    39 D9                     CMP         CX,BX 
02C2    74 EB                     JE          L$11 
02C4                          L$13:
02C4    89 CA                     MOV         DX,CX 
02C6    8E 44 0E                  MOV         ES,word ptr 0xe[SI] 
02C9    89 D3                     MOV         BX,DX 
02CB    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
02CF    24 7F                     AND         AL,0x7f 
02D1    34 C0                     XOR         AL,0xc0 
02D3    04 40                     ADD         AL,0x40 
02D5    98                        CBW         
02D6    89 C3                     MOV         BX,AX 
02D8    D1 E3                     SHL         BX,0x01 
02DA    D1 E3                     SHL         BX,0x01 
02DC    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
02E1    8B 05                     MOV         AX,word ptr [DI] 
02E3    89 46 F8                  MOV         word ptr -0x8[BP],AX 
02E6    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
02E9    89 46 FC                  MOV         word ptr -0x4[BP],AX 
02EC    06                        PUSH        ES 
02ED    52                        PUSH        DX 
02EE    89 F3                     MOV         BX,SI 
02F0    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
02F3    89 F8                     MOV         AX,DI 
02F5    8C DA                     MOV         DX,DS 
02F7    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
02FA    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
02FD    FF 5D 08                  CALL        dword ptr 0x8[DI] 
0300    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
0304    84 C0                     TEST        AL,AL 
0306    75 A7                     JNE         L$11 
0308    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
030B    C5 5C 0C                  LDS         BX,dword ptr 0xc[SI] 
030E    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0311    24 7F                     AND         AL,0x7f 
0313    34 C0                     XOR         AL,0xc0 
0315    04 40                     ADD         AL,0x40 
0317    3C 03                     CMP         AL,0x03 
0319    74 03                     JE          L$15 
031B                          L$14:
031B    E9 65 FE                  JMP         L$3 
031E                          L$15:
031E    83 7F 14 00               CMP         word ptr 0x14[BX],0x0000 
0322    76 06                     JBE         L$16 
0324    83 7F 16 00               CMP         word ptr 0x16[BX],0x0000 
0328    77 F1                     JA          L$14 
032A                          L$16:
032A    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
032E    24 01                     AND         AL,0x01 
0330    75 12                     JNE         L$17 
0332    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0335    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
0338    8B 54 0E                  MOV         DX,word ptr 0xe[SI] 
033B    9A 00 00 00 00            CALL        bool far ImageNode::ShouldLoadDimensionsWhenImagesDisabled( Node far * ) 
0340    84 C0                     TEST        AL,AL 
0342    74 D7                     JE          L$14 
0344                          L$17:
0344    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
0348    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
034D    05 F8 21                  ADD         AX,0x21f8 
0350    9A 00 00 00 00            CALL        bool far LoadTask::IsBusy() 
0355    84 C0                     TEST        AL,AL 
0357    74 03                     JE          L$19 
0359                          L$18:
0359    E9 0D FE                  JMP         L$1 
035C                          L$19:
035C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
035F    8B 5C 0C                  MOV         BX,word ptr 0xc[SI] 
0362    8B 4C 0E                  MOV         CX,word ptr 0xe[SI] 
0365    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
0369    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
036E    9A 00 00 00 00            CALL        void far App::LoadImageNodeContent( Node far * ) 
0373    EB E4                     JMP         L$18 
0375                          L$20:
0375    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0378    C5 5C 0C                  LDS         BX,dword ptr 0xc[SI] 
037B    83 C3 0B                  ADD         BX,0x000b 
037E    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0381    8B 17                     MOV         DX,word ptr [BX] 
0383    85 D2                     TEST        DX,DX 
0385    75 07                     JNE         L$22 
0387    85 C0                     TEST        AX,AX 
0389    75 03                     JNE         L$22 
038B                          L$21:
038B    E9 10 FF                  JMP         L$10 
038E                          L$22:
038E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0391    8B 54 0C                  MOV         DX,word ptr 0xc[SI] 
0394    8B 44 0E                  MOV         AX,word ptr 0xe[SI] 
0397    85 C0                     TEST        AX,AX 
0399    75 04                     JNE         L$23 
039B    85 D2                     TEST        DX,DX 
039D    74 EC                     JE          L$21 
039F                          L$23:
039F    89 D3                     MOV         BX,DX 
03A1    8E D8                     MOV         DS,AX 
03A3    83 C3 0B                  ADD         BX,0x000b 
03A6    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
03A9    30 E4                     XOR         AH,AH 
03AB    8B 17                     MOV         DX,word ptr [BX] 
03AD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
03B0    89 44 0C                  MOV         word ptr 0xc[SI],AX 
03B3    89 54 0E                  MOV         word ptr 0xe[SI],DX 
03B6    8B 54 0C                  MOV         DX,word ptr 0xc[SI] 
03B9    8B 44 0E                  MOV         AX,word ptr 0xe[SI] 
03BC    85 C0                     TEST        AX,AX 
03BE    75 04                     JNE         L$24 
03C0    85 D2                     TEST        DX,DX 
03C2    74 CA                     JE          L$22 
03C4                          L$24:
03C4    8E C0                     MOV         ES,AX 
03C6    89 D3                     MOV         BX,DX 
03C8    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
03CC    24 7F                     AND         AL,0x7f 
03CE    34 C0                     XOR         AL,0xc0 
03D0    04 40                     ADD         AL,0x40 
03D2    98                        CBW         
03D3    89 C3                     MOV         BX,AX 
03D5    D1 E3                     SHL         BX,0x01 
03D7    D1 E3                     SHL         BX,0x01 
03D9    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
03DE    8B 05                     MOV         AX,word ptr [DI] 
03E0    89 46 FC                  MOV         word ptr -0x4[BP],AX 
03E3    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
03E6    89 46 F8                  MOV         word ptr -0x8[BP],AX 
03E9    06                        PUSH        ES 
03EA    52                        PUSH        DX 
03EB    89 F3                     MOV         BX,SI 
03ED    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
03F0    89 F8                     MOV         AX,DI 
03F2    8C DA                     MOV         DX,DS 
03F4    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
03F7    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
03FA    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
03FD    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
0401    84 C0                     TEST        AL,AL 
0403    75 86                     JNE         L$21 
0405    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0408    83 7C 2A 00               CMP         word ptr 0x2a[SI],0x0000 
040C    75 2E                     JNE         L$25 
040E    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
0411    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0414    85 C0                     TEST        AX,AX 
0416    75 24                     JNE         L$25 
0418    85 D2                     TEST        DX,DX 
041A    75 20                     JNE         L$25 
041C    8B 54 0C                  MOV         DX,word ptr 0xc[SI] 
041F    8B 4C 0E                  MOV         CX,word ptr 0xe[SI] 
0422    C5 1C                     LDS         BX,dword ptr [SI] 
0424    8B 87 46 02               MOV         AX,word ptr 0x246[BX] 
0428    8B 9F 48 02               MOV         BX,word ptr 0x248[BX] 
042C    89 5E FA                  MOV         word ptr -0x6[BP],BX 
042F    05 E0 02                  ADD         AX,0x02e0 
0432    89 D3                     MOV         BX,DX 
0434    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0437    9A 00 00 00 00            CALL        void far PageRenderer::MarkNodeLayoutComplete( Node far * ) 
043C                          L$25:
043C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
043F    C5 5C 0C                  LDS         BX,dword ptr 0xc[SI] 
0442    83 C3 0E                  ADD         BX,0x000e 
0445    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0448    30 E4                     XOR         AH,AH 
044A    8B 17                     MOV         DX,word ptr [BX] 
044C    85 D2                     TEST        DX,DX 
044E    74 03                     JE          L$27 
0450                          L$26:
0450    E9 34 FE                  JMP         L$8 
0453                          L$27:
0453    85 C0                     TEST        AX,AX 
0455    75 03                     JNE         L$28 
0457    E9 34 FF                  JMP         L$22 
045A                          L$28:
045A    EB F4                     JMP         L$26 
045C                          L$29:
045C    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
0460    84 C0                     TEST        AL,AL 
0462    74 4B                     JE          L$32 
0464    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0467    C7 44 0C 00 00            MOV         word ptr 0xc[SI],0x0000 
046C    C7 44 0E 00 00            MOV         word ptr 0xe[SI],0x0000 
0471    C7 44 10 00 00            MOV         word ptr 0x10[SI],0x0000 
0476    C7 44 12 00 00            MOV         word ptr 0x12[SI],0x0000 
047B    80 7C 40 00               CMP         byte ptr 0x40[SI],0x00 
047F    74 03                     JE          L$31 
0481                          L$30:
0481    E9 E5 FC                  JMP         L$1 
0484                          L$31:
0484    C5 1C                     LDS         BX,dword ptr [SI] 
0486    8B 87 46 02               MOV         AX,word ptr 0x246[BX] 
048A    8B 97 48 02               MOV         DX,word ptr 0x248[BX] 
048E    05 E0 02                  ADD         AX,0x02e0 
0491    9A 00 00 00 00            CALL        void far PageRenderer::MarkPageLayoutComplete() 
0496    31 C0                     XOR         AX,AX 
0498    50                        PUSH        AX 
0499    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
049C    C5 1C                     LDS         BX,dword ptr [SI] 
049E    8B 87 46 02               MOV         AX,word ptr 0x246[BX] 
04A2    8B 97 48 02               MOV         DX,word ptr 0x248[BX] 
04A6    05 22 1D                  ADD         AX,0x1d22 
04A9    BB 00 00                  MOV         BX,offset L$71 
04AC    E9 7D 00                  JMP         L$33 
04AF                          L$32:
04AF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04B2    80 7C 40 00               CMP         byte ptr 0x40[SI],0x00 
04B6    75 C9                     JNE         L$30 
04B8    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
04BD    81 C3 F0 12               ADD         BX,0x12f0 
04C1    80 7F 04 05               CMP         byte ptr 0x4[BX],0x05 
04C5    75 BA                     JNE         L$30 
04C7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04CA    8B 54 0C                  MOV         DX,word ptr 0xc[SI] 
04CD    8B 44 0E                  MOV         AX,word ptr 0xe[SI] 
04D0    85 C0                     TEST        AX,AX 
04D2    75 AD                     JNE         L$30 
04D4    85 D2                     TEST        DX,DX 
04D6    75 A9                     JNE         L$30 
04D8    C5 1C                     LDS         BX,dword ptr [SI] 
04DA    8B 87 46 02               MOV         AX,word ptr 0x246[BX] 
04DE    8B 97 48 02               MOV         DX,word ptr 0x248[BX] 
04E2    05 E0 02                  ADD         AX,0x02e0 
04E5    9A 00 00 00 00            CALL        void far PageRenderer::MarkPageLayoutComplete() 
04EA    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
04EE    84 C0                     TEST        AL,AL 
04F0    75 42                     JNE         L$34 
04F2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04F5    C5 1C                     LDS         BX,dword ptr [SI] 
04F7    8B 8F 5A 02               MOV         CX,word ptr 0x25a[BX] 
04FB    8B 87 5C 02               MOV         AX,word ptr 0x25c[BX] 
04FF    36 8B 16 00 00            MOV         DX,word ptr SS:App far * far App::app 
0504    36 8B 3E 02 00            MOV         DI,word ptr SS:App far * far App::app+0x2 
0509    89 CB                     MOV         BX,CX 
050B    89 C1                     MOV         CX,AX 
050D    89 D0                     MOV         AX,DX 
050F    89 FA                     MOV         DX,DI 
0511    9A 00 00 00 00            CALL        void far App::LoadImageNodeContent( Node far * ) 
0516    31 C0                     XOR         AX,AX 
0518    50                        PUSH        AX 
0519    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
051C    C5 1C                     LDS         BX,dword ptr [SI] 
051E    8B 87 46 02               MOV         AX,word ptr 0x246[BX] 
0522    8B 97 48 02               MOV         DX,word ptr 0x248[BX] 
0526    05 22 1D                  ADD         AX,0x1d22 
0529    BB 1B 00                  MOV         BX,offset L$72 
052C                          L$33:
052C    B9 00 00                  MOV         CX,Layout_DATA2 
052F    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
0534                          L$34:
0534    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0537    C6 44 40 01               MOV         byte ptr 0x40[SI],0x01 
053B    E9 2B FC                  JMP         L$1 

Routine Size: 973 bytes,    Routine Base: Layout_TEXT + 0171

053E                          void far Layout::BreakNewLine():
053E    53                        PUSH        BX 
053F    51                        PUSH        CX 
0540    56                        PUSH        SI 
0541    57                        PUSH        DI 
0542    55                        PUSH        BP 
0543    89 E5                     MOV         BP,SP 
0545    83 EC 06                  SUB         SP,0x0006 
0548    89 C6                     MOV         SI,AX 
054A    89 56 FE                  MOV         word ptr -0x2[BP],DX 
054D    8E DA                     MOV         DS,DX 
054F    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
0552    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0555    85 C0                     TEST        AX,AX 
0557    75 04                     JNE         L$35 
0559    85 D2                     TEST        DX,DX 
055B    74 3F                     JE          L$36 
055D                          L$35:
055D    89 D0                     MOV         AX,DX 
055F    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
0562    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
0567    89 C3                     MOV         BX,AX 
0569    8E DA                     MOV         DS,DX 
056B    8A 47 03                  MOV         AL,byte ptr 0x3[BX] 
056E    34 80                     XOR         AL,0x80 
0570    04 80                     ADD         AL,0x80 
0572    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0575    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0578    8D 4C 14                  LEA         CX,0x14[SI] 
057B    89 56 FC                  MOV         word ptr -0x4[BP],DX 
057E    8D 5C 2C                  LEA         BX,0x2c[SI] 
0581    3C 01                     CMP         AL,0x01 
0583    75 19                     JNE         L$37 
0585    8E DA                     MOV         DS,DX 
0587    C4 3F                     LES         DI,dword ptr [BX] 
0589    89 CB                     MOV         BX,CX 
058B    C5 17                     LDS         DX,dword ptr [BX] 
058D    26 8B 45 02               MOV         AX,word ptr ES:0x2[DI] 
0591    89 D3                     MOV         BX,DX 
0593    2B 07                     SUB         AX,word ptr [BX] 
0595    99                        CWD         
0596    2B C2                     SUB         AX,DX 
0598    D1 F8                     SAR         AX,0x01 
059A    EB 3A                     JMP         L$38 
059C                          L$36:
059C    EB 53                     JMP         L$39 
059E                          L$37:
059E    8E DA                     MOV         DS,DX 
05A0    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
05A3    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
05A6    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
05AB    89 C7                     MOV         DI,AX 
05AD    8E DA                     MOV         DS,DX 
05AF    8A 45 03                  MOV         AL,byte ptr 0x3[DI] 
05B2    34 80                     XOR         AL,0x80 
05B4    04 80                     ADD         AL,0x80 
05B6    3C 02                     CMP         AL,0x02 
05B8    75 37                     JNE         L$39 
05BA    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
05BD    C5 07                     LDS         AX,dword ptr [BX] 
05BF    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
05C2    89 CB                     MOV         BX,CX 
05C4    26 8B 1F                  MOV         BX,word ptr ES:[BX] 
05C7    89 CF                     MOV         DI,CX 
05C9    26 8B 55 02               MOV         DX,word ptr ES:0x2[DI] 
05CD    89 C7                     MOV         DI,AX 
05CF    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
05D2    8E DA                     MOV         DS,DX 
05D4    2B 07                     SUB         AX,word ptr [BX] 
05D6                          L$38:
05D6    31 D2                     XOR         DX,DX 
05D8    52                        PUSH        DX 
05D9    50                        PUSH        AX 
05DA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
05DD    FF 74 0A                  PUSH        word ptr 0xa[SI] 
05E0    FF 74 08                  PUSH        word ptr 0x8[SI] 
05E3    8B 5C 04                  MOV         BX,word ptr 0x4[SI] 
05E6    8B 4C 06                  MOV         CX,word ptr 0x6[SI] 
05E9    89 F0                     MOV         AX,SI 
05EB    8C DA                     MOV         DX,DS 
05ED    0E                        PUSH        CS 
05EE    E8 00 00                  CALL        void far Layout::TranslateNodes( Node far *, Node far *, int, int ) 
05F1                          L$39:
05F1    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
05F4    8D 5C 2C                  LEA         BX,0x2c[SI] 
05F7    C4 3F                     LES         DI,dword ptr [BX] 
05F9    8D 5C 14                  LEA         BX,0x14[SI] 
05FC    8B 17                     MOV         DX,word ptr [BX] 
05FE    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
0601    26 8B 05                  MOV         AX,word ptr ES:[DI] 
0604    8E C1                     MOV         ES,CX 
0606    89 D7                     MOV         DI,DX 
0608    26 89 05                  MOV         word ptr ES:[DI],AX 
060B    C5 3F                     LDS         DI,dword ptr [BX] 
060D    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0610    26 8B 44 28               MOV         AX,word ptr ES:0x28[SI] 
0614    01 45 02                  ADD         word ptr 0x2[DI],AX 
0617    06                        PUSH        ES 
0618    1F                        POP         DS 
0619    C7 44 28 00 00            MOV         word ptr 0x28[SI],0x0000 
061E    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
0623    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
0628    E9 3E FB                  JMP         L$1 

Routine Size: 237 bytes,    Routine Base: Layout_TEXT + 053E

062B                          void far Layout::ProgressCursor( Node far *, int, int ):
062B    56                        PUSH        SI 
062C    57                        PUSH        DI 
062D    55                        PUSH        BP 
062E    89 E5                     MOV         BP,SP 
0630    89 C6                     MOV         SI,AX 
0632    89 D7                     MOV         DI,DX 
0634    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
0638    74 04                     JE          L$40 
063A    83 46 0A 02               ADD         word ptr 0xa[BP],0x0002 
063E                          L$40:
063E    8E DF                     MOV         DS,DI 
0640    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
0643    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0646    85 C0                     TEST        AX,AX 
0648    75 0A                     JNE         L$41 
064A    85 D2                     TEST        DX,DX 
064C    75 06                     JNE         L$41 
064E    89 5C 04                  MOV         word ptr 0x4[SI],BX 
0651    89 4C 06                  MOV         word ptr 0x6[SI],CX 
0654                          L$41:
0654    8E DF                     MOV         DS,DI 
0656    89 5C 08                  MOV         word ptr 0x8[SI],BX 
0659    89 4C 0A                  MOV         word ptr 0xa[SI],CX 
065C    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
065F    3B 44 28                  CMP         AX,word ptr 0x28[SI] 
0662    7E 1F                     JLE         L$42 
0664    2B 44 28                  SUB         AX,word ptr 0x28[SI] 
0667    50                        PUSH        AX 
0668    31 C0                     XOR         AX,AX 
066A    50                        PUSH        AX 
066B    51                        PUSH        CX 
066C    53                        PUSH        BX 
066D    8B 5C 04                  MOV         BX,word ptr 0x4[SI] 
0670    8B 4C 06                  MOV         CX,word ptr 0x6[SI] 
0673    89 F0                     MOV         AX,SI 
0675    89 FA                     MOV         DX,DI 
0677    0E                        PUSH        CS 
0678    E8 00 00                  CALL        void far Layout::TranslateNodes( Node far *, Node far *, int, int ) 
067B    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
067E    8E DF                     MOV         DS,DI 
0680    89 44 28                  MOV         word ptr 0x28[SI],AX 
0683                          L$42:
0683    8E DF                     MOV         DS,DI 
0685    83 C6 14                  ADD         SI,0x0014 
0688    C5 1C                     LDS         BX,dword ptr [SI] 
068A    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
068D    01 07                     ADD         word ptr [BX],AX 
068F    5D                        POP         BP 
0690    5F                        POP         DI 
0691    5E                        POP         SI 
0692    CA 04 00                  RETF        0x0004 

Routine Size: 106 bytes,    Routine Base: Layout_TEXT + 062B

0695                          void far Layout::TranslateNodes( Node far *, Node far *, int, int ):
0695    55                        PUSH        BP 
0696    89 E5                     MOV         BP,SP 
0698    EB 0D                     JMP         L$44 
069A                          L$43:
069A    89 D8                     MOV         AX,BX 
069C    89 CA                     MOV         DX,CX 
069E    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
06A3    89 C3                     MOV         BX,AX 
06A5    89 D1                     MOV         CX,DX 
06A7                          L$44:
06A7    85 C9                     TEST        CX,CX 
06A9    75 04                     JNE         L$45 
06AB    85 DB                     TEST        BX,BX 
06AD    74 18                     JE          L$46 
06AF                          L$45:
06AF    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
06B2    8E D9                     MOV         DS,CX 
06B4    01 57 03                  ADD         word ptr 0x3[BX],DX 
06B7    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
06BA    01 57 05                  ADD         word ptr 0x5[BX],DX 
06BD    3B 4E 08                  CMP         CX,word ptr 0x8[BP] 
06C0    75 D8                     JNE         L$43 
06C2    3B 5E 06                  CMP         BX,word ptr 0x6[BP] 
06C5    75 D3                     JNE         L$43 
06C7                          L$46:
06C7    5D                        POP         BP 
06C8    CA 08 00                  RETF        0x0008 

Routine Size: 54 bytes,    Routine Base: Layout_TEXT + 0695

06CB                          void far Layout::OnNodeEmitted( Node far * ):
06CB    56                        PUSH        SI 
06CC    89 C6                     MOV         SI,AX 
06CE    8E DA                     MOV         DS,DX 
06D0    89 D8                     MOV         AX,BX 
06D2    8B 5C 0C                  MOV         BX,word ptr 0xc[SI] 
06D5    8B 54 0E                  MOV         DX,word ptr 0xe[SI] 
06D8    85 D2                     TEST        DX,DX 
06DA    75 16                     JNE         L$47 
06DC    85 DB                     TEST        BX,BX 
06DE    75 12                     JNE         L$47 
06E0    C4 1C                     LES         BX,dword ptr [SI] 
06E2    26 8B 97 5A 02            MOV         DX,word ptr ES:0x25a[BX] 
06E7    26 8B 9F 5C 02            MOV         BX,word ptr ES:0x25c[BX] 
06EC    89 54 0C                  MOV         word ptr 0xc[SI],DX 
06EF    89 5C 0E                  MOV         word ptr 0xe[SI],BX 
06F2                          L$47:
06F2    89 44 10                  MOV         word ptr 0x10[SI],AX 
06F5    89 4C 12                  MOV         word ptr 0x12[SI],CX 
06F8    5E                        POP         SI 
06F9    CB                        RETF        

Routine Size: 47 bytes,    Routine Base: Layout_TEXT + 06CB

06FA                          void far Layout::PadHorizontal( int, int ):
06FA    56                        PUSH        SI 
06FB    57                        PUSH        DI 
06FC    55                        PUSH        BP 
06FD    89 E5                     MOV         BP,SP 
06FF    50                        PUSH        AX 
0700    89 C7                     MOV         DI,AX 
0702    8E C2                     MOV         ES,DX 
0704    89 D8                     MOV         AX,BX 
0706    8E DA                     MOV         DS,DX 
0708    8D 75 2C                  LEA         SI,0x2c[DI] 
070B    C5 1C                     LDS         BX,dword ptr [SI] 
070D    89 DE                     MOV         SI,BX 
070F    8C 5E FE                  MOV         word ptr -0x2[BP],DS 
0712    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0715    29 CA                     SUB         DX,CX 
0717    03 07                     ADD         AX,word ptr [BX] 
0719    39 D0                     CMP         AX,DX 
071B    7C 14                     JL          L$48 
071D    03 47 02                  ADD         AX,word ptr 0x2[BX] 
0720    29 C8                     SUB         AX,CX 
0722    99                        CWD         
0723    2B C2                     SUB         AX,DX 
0725    D1 F8                     SAR         AX,0x01 
0727    89 07                     MOV         word ptr [BX],AX 
0729    89 C1                     MOV         CX,AX 
072B    41                        INC         CX 
072C    89 4F 02                  MOV         word ptr 0x2[BX],CX 
072F    EB 05                     JMP         L$49 
0731                          L$48:
0731    89 07                     MOV         word ptr [BX],AX 
0733    29 4F 02                  SUB         word ptr 0x2[BX],CX 
0736                          L$49:
0736    8D 5D 14                  LEA         BX,0x14[DI] 
0739    26 C5 3F                  LDS         DI,dword ptr ES:[BX] 
073C    8B 05                     MOV         AX,word ptr [DI] 
073E    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0741    26 3B 04                  CMP         AX,word ptr ES:[SI] 
0744    7D 05                     JGE         L$50 
0746    26 8B 04                  MOV         AX,word ptr ES:[SI] 
0749    89 05                     MOV         word ptr [DI],AX 
074B                          L$50:
074B    89 EC                     MOV         SP,BP 
074D    5D                        POP         BP 
074E    5F                        POP         DI 
074F    5E                        POP         SI 
0750    CB                        RETF        

Routine Size: 87 bytes,    Routine Base: Layout_TEXT + 06FA

0751                          void far Layout::RestrictHorizontal( int ):
0751    51                        PUSH        CX 
0752    56                        PUSH        SI 
0753    57                        PUSH        DI 
0754    89 D9                     MOV         CX,BX 
0756    8E DA                     MOV         DS,DX 
0758    89 C6                     MOV         SI,AX 
075A    83 C6 2C                  ADD         SI,0x002c 
075D    C4 1C                     LES         BX,dword ptr [SI] 
075F    89 C6                     MOV         SI,AX 
0761    83 C6 14                  ADD         SI,0x0014 
0764    C5 3C                     LDS         DI,dword ptr [SI] 
0766    8B 05                     MOV         AX,word ptr [DI] 
0768    01 C8                     ADD         AX,CX 
076A    26 3B 47 02               CMP         AX,word ptr ES:0x2[BX] 
076E    7D 04                     JGE         L$51 
0770    26 89 47 02               MOV         word ptr ES:0x2[BX],AX 
0774                          L$51:
0774    5F                        POP         DI 
0775    5E                        POP         SI 
0776    59                        POP         CX 
0777    CB                        RETF        

Routine Size: 39 bytes,    Routine Base: Layout_TEXT + 0751

0778                          void far Layout::PadVertical( int ):
0778    51                        PUSH        CX 
0779    56                        PUSH        SI 
077A    57                        PUSH        DI 
077B    8E DA                     MOV         DS,DX 
077D    89 DA                     MOV         DX,BX 
077F    89 C3                     MOV         BX,AX 
0781    83 C3 2C                  ADD         BX,0x002c 
0784    C4 3F                     LES         DI,dword ptr [BX] 
0786    89 C3                     MOV         BX,AX 
0788    83 C3 14                  ADD         BX,0x0014 
078B    8B 37                     MOV         SI,word ptr [BX] 
078D    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
0790    26 8B 05                  MOV         AX,word ptr ES:[DI] 
0793    8E C1                     MOV         ES,CX 
0795    26 89 04                  MOV         word ptr ES:[SI],AX 
0798    C5 37                     LDS         SI,dword ptr [BX] 
079A    01 54 02                  ADD         word ptr 0x2[SI],DX 
079D    EB D5                     JMP         L$51 

Routine Size: 39 bytes,    Routine Base: Layout_TEXT + 0778

079F                          void far Layout::RecalculateLayoutForNode( Node far * ):
079F    56                        PUSH        SI 
07A0    57                        PUSH        DI 
07A1    55                        PUSH        BP 
07A2    89 E5                     MOV         BP,SP 
07A4    83 EC 06                  SUB         SP,0x0006 
07A7    50                        PUSH        AX 
07A8    52                        PUSH        DX 
07A9    89 DE                     MOV         SI,BX 
07AB    89 4E FC                  MOV         word ptr -0x4[BP],CX 
07AE    8E D9                     MOV         DS,CX 
07B0    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
07B3    24 7F                     AND         AL,0x7f 
07B5    34 C0                     XOR         AL,0xc0 
07B7    04 40                     ADD         AL,0x40 
07B9    98                        CBW         
07BA    89 C3                     MOV         BX,AX 
07BC    D1 E3                     SHL         BX,0x01 
07BE    D1 E3                     SHL         BX,0x01 
07C0    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
07C5    8B 1D                     MOV         BX,word ptr [DI] 
07C7    89 5E FE                  MOV         word ptr -0x2[BP],BX 
07CA    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
07CD    51                        PUSH        CX 
07CE    56                        PUSH        SI 
07CF    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
07D2    89 D1                     MOV         CX,DX 
07D4    89 F8                     MOV         AX,DI 
07D6    8C DA                     MOV         DX,DS 
07D8    8B 7E FE                  MOV         DI,word ptr -0x2[BP] 
07DB    26 FF 5D 08               CALL        dword ptr ES:0x8[DI] 
07DF    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
07E2    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
07E5    24 7F                     AND         AL,0x7f 
07E7    34 C0                     XOR         AL,0xc0 
07E9    04 40                     ADD         AL,0x40 
07EB    98                        CBW         
07EC    89 C3                     MOV         BX,AX 
07EE    D1 E3                     SHL         BX,0x01 
07F0    D1 E3                     SHL         BX,0x01 
07F2    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
07F7    8B 1D                     MOV         BX,word ptr [DI] 
07F9    89 5E FE                  MOV         word ptr -0x2[BP],BX 
07FC    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
07FF    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0802    56                        PUSH        SI 
0803    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0806    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
0809    89 F8                     MOV         AX,DI 
080B    8C DA                     MOV         DX,DS 
080D    8B 7E FE                  MOV         DI,word ptr -0x2[BP] 
0810    26 FF 5D 04               CALL        dword ptr ES:0x4[DI] 
0814    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0817    8D 5C 11                  LEA         BX,0x11[SI] 
081A    EB 17                     JMP         L$53 
081C                          L$52:
081C    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
081F    89 F9                     MOV         CX,DI 
0821    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0824    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
0827    0E                        PUSH        CS 
0828    E8 00 00                  CALL        void far Layout::RecalculateLayoutForNode( Node far * ) 
082B    8E DF                     MOV         DS,DI 
082D    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0830    83 C3 0E                  ADD         BX,0x000e 
0833                          L$53:
0833    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0836    30 E4                     XOR         AH,AH 
0838    8B 1F                     MOV         BX,word ptr [BX] 
083A    89 46 FA                  MOV         word ptr -0x6[BP],AX 
083D    89 DF                     MOV         DI,BX 
083F    85 FF                     TEST        DI,DI 
0841    75 D9                     JNE         L$52 
0843    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
0847    75 D3                     JNE         L$52 
0849    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
084C    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
084F    24 7F                     AND         AL,0x7f 
0851    34 C0                     XOR         AL,0xc0 
0853    04 40                     ADD         AL,0x40 
0855    98                        CBW         
0856    89 C3                     MOV         BX,AX 
0858    D1 E3                     SHL         BX,0x01 
085A    D1 E3                     SHL         BX,0x01 
085C    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
0861    8B 1D                     MOV         BX,word ptr [DI] 
0863    89 5E FE                  MOV         word ptr -0x2[BP],BX 
0866    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
0869    FF 76 FC                  PUSH        word ptr -0x4[BP] 
086C    56                        PUSH        SI 
086D    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0870    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
0873    89 F8                     MOV         AX,DI 
0875    8C DA                     MOV         DX,DS 
0877    8B 76 FE                  MOV         SI,word ptr -0x2[BP] 
087A    26 FF 5C 0C               CALL        dword ptr ES:0xc[SI] 
087E    E9 CA FE                  JMP         L$50 

Routine Size: 226 bytes,    Routine Base: Layout_TEXT + 079F

0881                          void far Layout::RecalculateLayout():
0881    53                        PUSH        BX 
0882    51                        PUSH        CX 
0883    56                        PUSH        SI 
0884    57                        PUSH        DI 
0885    89 C6                     MOV         SI,AX 
0887    89 D7                     MOV         DI,DX 
0889    0E                        PUSH        CS 
088A    E8 00 00                  CALL        void far Layout::Reset() 
088D    8E DF                     MOV         DS,DI 
088F    C5 1C                     LDS         BX,dword ptr [SI] 
0891    8B 97 5A 02               MOV         DX,word ptr 0x25a[BX] 
0895    8B 8F 5C 02               MOV         CX,word ptr 0x25c[BX] 
0899    89 D3                     MOV         BX,DX 
089B    89 F0                     MOV         AX,SI 
089D    89 FA                     MOV         DX,DI 
089F    0E                        PUSH        CS 
08A0    E8 00 00                  CALL        void far Layout::RecalculateLayoutForNode( Node far * ) 
08A3    8E DF                     MOV         DS,DI 
08A5    C5 1C                     LDS         BX,dword ptr [SI] 
08A7    8B 87 46 02               MOV         AX,word ptr 0x246[BX] 
08AB    8B 97 48 02               MOV         DX,word ptr 0x248[BX] 
08AF    05 E0 02                  ADD         AX,0x02e0 
08B2    9A 00 00 00 00            CALL        void far PageRenderer::MarkPageLayoutComplete() 
08B7    8E DF                     MOV         DS,DI 
08B9    C5 1C                     LDS         BX,dword ptr [SI] 
08BB    8B 87 46 02               MOV         AX,word ptr 0x246[BX] 
08BF    8B 97 48 02               MOV         DX,word ptr 0x248[BX] 
08C3    05 E0 02                  ADD         AX,0x02e0 
08C6    9A 00 00 00 00            CALL        void far PageRenderer::RefreshAll() 
08CB    E9 9E F8                  JMP         L$2 

Routine Size: 77 bytes,    Routine Base: Layout_TEXT + 0881

08CE                          void far Layout::MarkParsingComplete():
08CE    53                        PUSH        BX 
08CF    89 C3                     MOV         BX,AX 
08D1    8E DA                     MOV         DS,DX 
08D3    C7 47 10 00 00            MOV         word ptr 0x10[BX],0x0000 
08D8    C7 47 12 00 00            MOV         word ptr 0x12[BX],0x0000 
08DD    5B                        POP         BX 
08DE    CB                        RETF        

Routine Size: 17 bytes,    Routine Base: Layout_TEXT + 08CE

08DF                          int far Layout::CalculateWidth( ExplicitDimension ):
08DF    51                        PUSH        CX 
08E0    56                        PUSH        SI 
08E1    57                        PUSH        DI 
08E2    85 DB                     TEST        BX,BX 
08E4    74 6B                     JE          L$61 
08E6    7D 26                     JGE         L$55 
08E8    8E DA                     MOV         DS,DX 
08EA    89 C7                     MOV         DI,AX 
08EC    83 C7 2C                  ADD         DI,0x002c 
08EF    C5 35                     LDS         SI,dword ptr [DI] 
08F1    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
08F4    2B 04                     SUB         AX,word ptr [SI] 
08F6    99                        CWD         
08F7    89 C7                     MOV         DI,AX 
08F9    89 D6                     MOV         SI,DX 
08FB    85 DB                     TEST        BX,BX 
08FD    7D 02                     JGE         L$54 
08FF    F7 DB                     NEG         BX 
0901                          L$54:
0901    89 D8                     MOV         AX,BX 
0903    99                        CWD         
0904    89 C3                     MOV         BX,AX 
0906    89 D1                     MOV         CX,DX 
0908    89 F8                     MOV         AX,DI 
090A    89 F2                     MOV         DX,SI 
090C    EB 32                     JMP         L$60 
090E                          L$55:
090E    7D 06                     JGE         L$56 
0910    89 D9                     MOV         CX,BX 
0912    F7 D9                     NEG         CX 
0914    EB 02                     JMP         L$57 
0916                          L$56:
0916    89 D9                     MOV         CX,BX 
0918                          L$57:
0918    89 C8                     MOV         AX,CX 
091A    36 C5 36 00 00            LDS         SI,dword ptr SS:VideoDriver far * far Platform::video 
091F    C5 5C 10                  LDS         BX,dword ptr 0x10[SI] 
0922    83 7F 0E 64               CMP         word ptr 0xe[BX],0x0064 
0926    75 03                     JNE         L$59 
0928                          L$58:
0928    E9 49 FE                  JMP         L$51 
092B                          L$59:
092B    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
092E    99                        CWD         
092F    89 C6                     MOV         SI,AX 
0931    89 D3                     MOV         BX,DX 
0933    89 C8                     MOV         AX,CX 
0935    99                        CWD         
0936    89 C7                     MOV         DI,AX 
0938    89 D1                     MOV         CX,DX 
093A    89 F0                     MOV         AX,SI 
093C    89 DA                     MOV         DX,BX 
093E    89 FB                     MOV         BX,DI 
0940                          L$60:
0940    9A 00 00 00 00            CALL        __I4M 
0945    BB 64 00                  MOV         BX,0x0064 
0948    31 C9                     XOR         CX,CX 
094A    9A 00 00 00 00            CALL        __I4D 
094F    EB D7                     JMP         L$58 
0951                          L$61:
0951    31 C0                     XOR         AX,AX 
0953    EB D3                     JMP         L$58 

Routine Size: 118 bytes,    Routine Base: Layout_TEXT + 08DF

0955                          int far Layout::CalculateHeight( ExplicitDimension ):
0955    51                        PUSH        CX 
0956    56                        PUSH        SI 
0957    57                        PUSH        DI 
0958    55                        PUSH        BP 
0959    89 E5                     MOV         BP,SP 
095B    50                        PUSH        AX 
095C    50                        PUSH        AX 
095D    85 DB                     TEST        BX,BX 
095F    74 3F                     JE          L$64 
0961    7D 35                     JGE         L$63 
0963    36 C5 36 00 00            LDS         SI,dword ptr SS:App far * far App::app 
0968    81 C6 22 1D               ADD         SI,0x1d22 
096C    8B 84 6C 02               MOV         AX,word ptr 0x26c[SI] 
0970    99                        CWD         
0971    89 C6                     MOV         SI,AX 
0973    89 D7                     MOV         DI,DX 
0975    85 DB                     TEST        BX,BX 
0977    7D 02                     JGE         L$62 
0979    F7 DB                     NEG         BX 
097B                          L$62:
097B    89 D8                     MOV         AX,BX 
097D    99                        CWD         
097E    89 C3                     MOV         BX,AX 
0980    89 D1                     MOV         CX,DX 
0982    89 F0                     MOV         AX,SI 
0984    89 FA                     MOV         DX,DI 
0986    9A 00 00 00 00            CALL        __I4M 
098B    BB 64 00                  MOV         BX,0x0064 
098E    31 C9                     XOR         CX,CX 
0990    9A 00 00 00 00            CALL        __I4D 
0995    E9 77 00                  JMP         L$70 
0998                          L$63:
0998    7D 08                     JGE         L$65 
099A    89 DF                     MOV         DI,BX 
099C    F7 DF                     NEG         DI 
099E    EB 04                     JMP         L$66 
09A0                          L$64:
09A0    EB 6B                     JMP         L$69 
09A2                          L$65:
09A2    89 DF                     MOV         DI,BX 
09A4                          L$66:
09A4    89 F9                     MOV         CX,DI 
09A6    36 C5 36 00 00            LDS         SI,dword ptr SS:VideoDriver far * far Platform::video 
09AB    C5 5C 10                  LDS         BX,dword ptr 0x10[SI] 
09AE    89 DE                     MOV         SI,BX 
09B0    1E                        PUSH        DS 
09B1    07                        POP         ES 
09B2    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
09B5    3D 64 00                  CMP         AX,0x0064 
09B8    74 21                     JE          L$67 
09BA    99                        CWD         
09BB    89 46 FC                  MOV         word ptr -0x4[BP],AX 
09BE    89 56 FE                  MOV         word ptr -0x2[BP],DX 
09C1    89 F8                     MOV         AX,DI 
09C3    99                        CWD         
09C4    BB 64 00                  MOV         BX,0x0064 
09C7    31 F9                     XOR         CX,DI 
09C9    9A 00 00 00 00            CALL        __I4M 
09CE    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
09D1    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
09D4    9A 00 00 00 00            CALL        __I4D 
09D9    89 C1                     MOV         CX,AX 
09DB                          L$67:
09DB    26 8B 44 0E               MOV         AX,word ptr ES:0xe[SI] 
09DF    3D 64 00                  CMP         AX,0x0064 
09E2    74 25                     JE          L$68 
09E4    99                        CWD         
09E5    89 C3                     MOV         BX,AX 
09E7    89 D6                     MOV         SI,DX 
09E9    89 C8                     MOV         AX,CX 
09EB    99                        CWD         
09EC    89 C1                     MOV         CX,AX 
09EE    89 D7                     MOV         DI,DX 
09F0    89 D8                     MOV         AX,BX 
09F2    89 F2                     MOV         DX,SI 
09F4    89 CB                     MOV         BX,CX 
09F6    89 F9                     MOV         CX,DI 
09F8    9A 00 00 00 00            CALL        __I4M 
09FD    BB 64 00                  MOV         BX,0x0064 
0A00    31 C9                     XOR         CX,CX 
0A02    9A 00 00 00 00            CALL        __I4D 
0A07    89 C1                     MOV         CX,AX 
0A09                          L$68:
0A09    89 C8                     MOV         AX,CX 
0A0B    EB 02                     JMP         L$70 
0A0D                          L$69:
0A0D    31 C0                     XOR         AX,AX 
0A0F                          L$70:
0A0F    89 EC                     MOV         SP,BP 
0A11    5D                        POP         BP 
0A12    E9 5F FD                  JMP         L$51 

Routine Size: 192 bytes,    Routine Base: Layout_TEXT + 0955

No disassembly errors

List of external references

SYMBOL
-------
__I4D			094B 0991 09D5 0A03 
__I4M			0941 0987 09CA 09F9 
App far * far App::app	0346 034B 0367 036C 04BB 0502 0507 0966 
AppConfig far App::config
			032C 
bool far ImageNode::ShouldLoadDimensionsWhenImagesDisabled( Node far * )
			033C 
bool far LoadTask::IsBusy()
			0351 
ElementStyle const far & far Node::GetStyle()
			0563 05A7 
LinearAllocator far MemoryManager::pageAllocator
			0011 004C 01C2 022E 0302 03FF 045E 04EC 
Node far * far Node::GetNextInTree()
			069F 
NodeHandler far * far Node::nodeHandlers[]
			019F 020B 02DF 03DC 07C3 07F5 085F 
VideoDriver far * far Platform::video
			091D 09A9 
void far App::LoadImageNodeContent( Node far * )
			036F 0512 
void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType )
			0530 
void far Layout::RecalculateLayoutForNode( Node far * )
			0829 08A1 
void far Layout::Reset()088B 
void far Layout::TranslateNodes( Node far *, Node far *, int, int )
			05EF 0679 
void far PageRenderer::MarkNodeLayoutComplete( Node far * )
			0268 0438 
void far PageRenderer::MarkPageLayoutComplete()
			0492 04E6 08B3 
void far PageRenderer::RefreshAll()
			08C7 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Layout_DATA1 PARA USE16 00000000 bytes

Segment: Layout_DATA2 BYTE USE16 0000002D bytes
0000                          L$71:
0000    4F 75 74 20 6F 66 20 6D 65 6D 6F 72 79 20 6C 6F Out of memory lo
0010    61 64 69 6E 67 20 70 61 67 65 00                ading page.
001B                          L$72:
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
0012    75 04                     JNE         L$73 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$74 
0018                          L$73:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$75 
0026                          L$74:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$75:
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
0012    75 04                     JNE         L$76 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$77 
0018                          L$76:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$78 
0026                          L$77:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$78:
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
			Layout_TEXT		00000955
int far Layout::CalculateWidth( ExplicitDimension )
			Layout_TEXT		000008DF
void far Layout::BreakNewLine()
			Layout_TEXT		0000053E
void far Layout::MarkParsingComplete()
			Layout_TEXT		000008CE
void far Layout::OnNodeEmitted( Node far * )
			Layout_TEXT		000006CB
void far Layout::PadHorizontal( int, int )
			Layout_TEXT		000006FA
void far Layout::PadVertical( int )
			Layout_TEXT		00000778
void far Layout::ProgressCursor( Node far *, int, int )
			Layout_TEXT		0000062B
void far Layout::RecalculateLayout()
			Layout_TEXT		00000881
void far Layout::RecalculateLayoutForNode( Node far * )
			Layout_TEXT		0000079F
void far Layout::Reset()Layout_TEXT		00000089
void far Layout::RestrictHorizontal( int )
			Layout_TEXT		00000751
void far Layout::TranslateNodes( Node far *, Node far *, int, int )
			Layout_TEXT		00000695
void far Layout::Update()
			Layout_TEXT		00000171
