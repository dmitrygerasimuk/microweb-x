Module: F:\DOS\MICROWEB\dev\src\Layout.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Layout_TEXT BYTE USE16 00000A25 bytes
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
0178    83 EC 06                  SUB         SP,0x0006 
017B    89 C6                     MOV         SI,AX 
017D    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0180    E9 10 01                  JMP         L$10 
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
01A3    89 46 FA                  MOV         word ptr -0x6[BP],AX 
01A6    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
01A9    89 46 FC                  MOV         word ptr -0x4[BP],AX 
01AC    06                        PUSH        ES 
01AD    52                        PUSH        DX 
01AE    89 F3                     MOV         BX,SI 
01B0    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
01B3    89 F8                     MOV         AX,DI 
01B5    8C DA                     MOV         DX,DS 
01B7    C5 7E FA                  LDS         DI,dword ptr -0x6[BP] 
01BA    FF 5D 04                  CALL        dword ptr 0x4[DI] 
01BD    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
01C1    84 C0                     TEST        AL,AL 
01C3    75 24                     JNE         L$5 
01C5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01C8    C5 5C 0C                  LDS         BX,dword ptr 0xc[SI] 
01CB    83 C3 11                  ADD         BX,0x0011 
01CE    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
01D1    30 E4                     XOR         AH,AH 
01D3    8B 17                     MOV         DX,word ptr [BX] 
01D5    85 D2                     TEST        DX,DX 
01D7    75 04                     JNE         L$4 
01D9    85 C0                     TEST        AX,AX 
01DB    74 0F                     JE          L$6 
01DD                          L$4:
01DD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01E0    C5 5C 0C                  LDS         BX,dword ptr 0xc[SI] 
01E3    83 C3 11                  ADD         BX,0x0011 
01E6    E9 9C 00                  JMP         L$9 
01E9                          L$5:
01E9    E9 62 02                  JMP         L$29 
01EC                          L$6:
01EC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01EF    C4 54 0C                  LES         DX,dword ptr 0xc[SI] 
01F2    89 D3                     MOV         BX,DX 
01F4    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
01F8    24 7F                     AND         AL,0x7f 
01FA    34 C0                     XOR         AL,0xc0 
01FC    04 40                     ADD         AL,0x40 
01FE    98                        CBW         
01FF    89 C3                     MOV         BX,AX 
0201    D1 E3                     SHL         BX,0x01 
0203    D1 E3                     SHL         BX,0x01 
0205    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
020A    8B 05                     MOV         AX,word ptr [DI] 
020C    89 46 FA                  MOV         word ptr -0x6[BP],AX 
020F    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
0212    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0215    06                        PUSH        ES 
0216    52                        PUSH        DX 
0217    89 F3                     MOV         BX,SI 
0219    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
021C    89 F8                     MOV         AX,DI 
021E    8C DA                     MOV         DX,DS 
0220    C5 7E FA                  LDS         DI,dword ptr -0x6[BP] 
0223    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
0226    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
022A    84 C0                     TEST        AL,AL 
022C    75 BB                     JNE         L$5 
022E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0231    83 7C 2A 00               CMP         word ptr 0x2a[SI],0x0000 
0235    75 2A                     JNE         L$7 
0237    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
023A    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
023D    85 C0                     TEST        AX,AX 
023F    75 20                     JNE         L$7 
0241    85 D2                     TEST        DX,DX 
0243    75 1C                     JNE         L$7 
0245    8B 4C 0C                  MOV         CX,word ptr 0xc[SI] 
0248    8B 7C 0E                  MOV         DI,word ptr 0xe[SI] 
024B    C5 1C                     LDS         BX,dword ptr [SI] 
024D    8B 87 46 02               MOV         AX,word ptr 0x246[BX] 
0251    8B 97 48 02               MOV         DX,word ptr 0x248[BX] 
0255    05 E0 02                  ADD         AX,0x02e0 
0258    89 CB                     MOV         BX,CX 
025A    89 F9                     MOV         CX,DI 
025C    9A 00 00 00 00            CALL        void far PageRenderer::MarkNodeLayoutComplete( Node far * ) 
0261                          L$7:
0261    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0264    C5 5C 0C                  LDS         BX,dword ptr 0xc[SI] 
0267    83 C3 0E                  ADD         BX,0x000e 
026A    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
026D    30 E4                     XOR         AH,AH 
026F    8B 17                     MOV         DX,word ptr [BX] 
0271    85 D2                     TEST        DX,DX 
0273    75 07                     JNE         L$8 
0275    85 C0                     TEST        AX,AX 
0277    75 03                     JNE         L$8 
0279    E9 EB 00                  JMP         L$20 
027C                          L$8:
027C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
027F    C5 5C 0C                  LDS         BX,dword ptr 0xc[SI] 
0282    83 C3 0E                  ADD         BX,0x000e 
0285                          L$9:
0285    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0288    8B 17                     MOV         DX,word ptr [BX] 
028A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
028D    89 44 0C                  MOV         word ptr 0xc[SI],AX 
0290    89 54 0E                  MOV         word ptr 0xe[SI],DX 
0293                          L$10:
0293    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0296    8B 54 0C                  MOV         DX,word ptr 0xc[SI] 
0299    8B 44 0E                  MOV         AX,word ptr 0xe[SI] 
029C    85 C0                     TEST        AX,AX 
029E    75 07                     JNE         L$12 
02A0    85 D2                     TEST        DX,DX 
02A2    75 03                     JNE         L$12 
02A4                          L$11:
02A4    E9 A7 01                  JMP         L$29 
02A7                          L$12:
02A7    89 D1                     MOV         CX,DX 
02A9    89 C2                     MOV         DX,AX 
02AB    8B 5C 10                  MOV         BX,word ptr 0x10[SI] 
02AE    8B 44 12                  MOV         AX,word ptr 0x12[SI] 
02B1    39 C2                     CMP         DX,AX 
02B3    75 04                     JNE         L$13 
02B5    39 D9                     CMP         CX,BX 
02B7    74 EB                     JE          L$11 
02B9                          L$13:
02B9    89 CA                     MOV         DX,CX 
02BB    8E 44 0E                  MOV         ES,word ptr 0xe[SI] 
02BE    89 D3                     MOV         BX,DX 
02C0    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
02C4    24 7F                     AND         AL,0x7f 
02C6    34 C0                     XOR         AL,0xc0 
02C8    04 40                     ADD         AL,0x40 
02CA    98                        CBW         
02CB    89 C3                     MOV         BX,AX 
02CD    D1 E3                     SHL         BX,0x01 
02CF    D1 E3                     SHL         BX,0x01 
02D1    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
02D6    8B 05                     MOV         AX,word ptr [DI] 
02D8    89 46 FA                  MOV         word ptr -0x6[BP],AX 
02DB    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
02DE    89 46 FC                  MOV         word ptr -0x4[BP],AX 
02E1    06                        PUSH        ES 
02E2    52                        PUSH        DX 
02E3    89 F3                     MOV         BX,SI 
02E5    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
02E8    89 F8                     MOV         AX,DI 
02EA    8C DA                     MOV         DX,DS 
02EC    C5 7E FA                  LDS         DI,dword ptr -0x6[BP] 
02EF    FF 5D 08                  CALL        dword ptr 0x8[DI] 
02F2    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
02F6    84 C0                     TEST        AL,AL 
02F8    75 AA                     JNE         L$11 
02FA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
02FD    C5 5C 0C                  LDS         BX,dword ptr 0xc[SI] 
0300    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0303    24 7F                     AND         AL,0x7f 
0305    34 C0                     XOR         AL,0xc0 
0307    04 40                     ADD         AL,0x40 
0309    3C 03                     CMP         AL,0x03 
030B    74 03                     JE          L$15 
030D                          L$14:
030D    E9 73 FE                  JMP         L$3 
0310                          L$15:
0310    83 7F 14 00               CMP         word ptr 0x14[BX],0x0000 
0314    76 06                     JBE         L$16 
0316    83 7F 16 00               CMP         word ptr 0x16[BX],0x0000 
031A    77 F1                     JA          L$14 
031C                          L$16:
031C    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0320    24 01                     AND         AL,0x01 
0322    75 12                     JNE         L$17 
0324    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0327    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
032A    8B 54 0E                  MOV         DX,word ptr 0xe[SI] 
032D    9A 00 00 00 00            CALL        bool far ImageNode::ShouldLoadDimensionsWhenImagesDisabled( Node far * ) 
0332    84 C0                     TEST        AL,AL 
0334    74 D7                     JE          L$14 
0336                          L$17:
0336    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
033A    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
033F    05 FC 21                  ADD         AX,0x21fc 
0342    9A 00 00 00 00            CALL        bool far LoadTask::IsBusy() 
0347    84 C0                     TEST        AL,AL 
0349    74 03                     JE          L$19 
034B                          L$18:
034B    E9 1B FE                  JMP         L$1 
034E                          L$19:
034E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0351    8B 5C 0C                  MOV         BX,word ptr 0xc[SI] 
0354    8B 4C 0E                  MOV         CX,word ptr 0xe[SI] 
0357    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
035B    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
0360    9A 00 00 00 00            CALL        void far App::LoadImageNodeContent( Node far * ) 
0365    EB E4                     JMP         L$18 
0367                          L$20:
0367    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
036A    C5 5C 0C                  LDS         BX,dword ptr 0xc[SI] 
036D    83 C3 0B                  ADD         BX,0x000b 
0370    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0373    8B 17                     MOV         DX,word ptr [BX] 
0375    85 D2                     TEST        DX,DX 
0377    75 07                     JNE         L$22 
0379    85 C0                     TEST        AX,AX 
037B    75 03                     JNE         L$22 
037D                          L$21:
037D    E9 13 FF                  JMP         L$10 
0380                          L$22:
0380    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0383    8B 54 0C                  MOV         DX,word ptr 0xc[SI] 
0386    8B 44 0E                  MOV         AX,word ptr 0xe[SI] 
0389    85 C0                     TEST        AX,AX 
038B    75 04                     JNE         L$23 
038D    85 D2                     TEST        DX,DX 
038F    74 EC                     JE          L$21 
0391                          L$23:
0391    89 D3                     MOV         BX,DX 
0393    8E D8                     MOV         DS,AX 
0395    83 C3 0B                  ADD         BX,0x000b 
0398    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
039B    30 E4                     XOR         AH,AH 
039D    8B 17                     MOV         DX,word ptr [BX] 
039F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
03A2    89 44 0C                  MOV         word ptr 0xc[SI],AX 
03A5    89 54 0E                  MOV         word ptr 0xe[SI],DX 
03A8    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
03AB    85 D2                     TEST        DX,DX 
03AD    75 04                     JNE         L$24 
03AF    85 C0                     TEST        AX,AX 
03B1    74 CD                     JE          L$22 
03B3                          L$24:
03B3    89 C2                     MOV         DX,AX 
03B5    8E 44 0E                  MOV         ES,word ptr 0xe[SI] 
03B8    89 C3                     MOV         BX,AX 
03BA    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
03BE    24 7F                     AND         AL,0x7f 
03C0    34 C0                     XOR         AL,0xc0 
03C2    04 40                     ADD         AL,0x40 
03C4    98                        CBW         
03C5    89 C3                     MOV         BX,AX 
03C7    D1 E3                     SHL         BX,0x01 
03C9    D1 E3                     SHL         BX,0x01 
03CB    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
03D0    8B 05                     MOV         AX,word ptr [DI] 
03D2    89 46 FA                  MOV         word ptr -0x6[BP],AX 
03D5    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
03D8    89 46 FC                  MOV         word ptr -0x4[BP],AX 
03DB    06                        PUSH        ES 
03DC    52                        PUSH        DX 
03DD    89 F3                     MOV         BX,SI 
03DF    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
03E2    89 F8                     MOV         AX,DI 
03E4    8C DA                     MOV         DX,DS 
03E6    C5 7E FA                  LDS         DI,dword ptr -0x6[BP] 
03E9    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
03EC    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
03F0    84 C0                     TEST        AL,AL 
03F2    75 89                     JNE         L$21 
03F4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
03F7    83 7C 2A 00               CMP         word ptr 0x2a[SI],0x0000 
03FB    75 31                     JNE         L$25 
03FD    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
0400    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0403    85 C0                     TEST        AX,AX 
0405    75 27                     JNE         L$25 
0407    85 D2                     TEST        DX,DX 
0409    75 23                     JNE         L$25 
040B    8B 7C 0C                  MOV         DI,word ptr 0xc[SI] 
040E    8B 44 0E                  MOV         AX,word ptr 0xe[SI] 
0411    C5 1C                     LDS         BX,dword ptr [SI] 
0413    8B 8F 46 02               MOV         CX,word ptr 0x246[BX] 
0417    8B 97 48 02               MOV         DX,word ptr 0x248[BX] 
041B    81 C1 E0 02               ADD         CX,0x02e0 
041F    89 4E FA                  MOV         word ptr -0x6[BP],CX 
0422    89 FB                     MOV         BX,DI 
0424    89 C1                     MOV         CX,AX 
0426    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0429    9A 00 00 00 00            CALL        void far PageRenderer::MarkNodeLayoutComplete( Node far * ) 
042E                          L$25:
042E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0431    C5 5C 0C                  LDS         BX,dword ptr 0xc[SI] 
0434    83 C3 0E                  ADD         BX,0x000e 
0437    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
043A    30 E4                     XOR         AH,AH 
043C    8B 17                     MOV         DX,word ptr [BX] 
043E    85 D2                     TEST        DX,DX 
0440    74 03                     JE          L$27 
0442                          L$26:
0442    E9 37 FE                  JMP         L$8 
0445                          L$27:
0445    85 C0                     TEST        AX,AX 
0447    75 03                     JNE         L$28 
0449    E9 34 FF                  JMP         L$22 
044C                          L$28:
044C    EB F4                     JMP         L$26 
044E                          L$29:
044E    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
0452    84 C0                     TEST        AL,AL 
0454    74 6D                     JE          L$32 
0456    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0459    C7 44 0C 00 00            MOV         word ptr 0xc[SI],0x0000 
045E    C7 44 0E 00 00            MOV         word ptr 0xe[SI],0x0000 
0463    C7 44 10 00 00            MOV         word ptr 0x10[SI],0x0000 
0468    C7 44 12 00 00            MOV         word ptr 0x12[SI],0x0000 
046D    80 7C 40 00               CMP         byte ptr 0x40[SI],0x00 
0471    74 03                     JE          L$31 
0473                          L$30:
0473    E9 F3 FC                  JMP         L$1 
0476                          L$31:
0476    C5 1C                     LDS         BX,dword ptr [SI] 
0478    8B 87 46 02               MOV         AX,word ptr 0x246[BX] 
047C    8B 97 48 02               MOV         DX,word ptr 0x248[BX] 
0480    05 E0 02                  ADD         AX,0x02e0 
0483    9A 00 00 00 00            CALL        void far PageRenderer::MarkPageLayoutComplete() 
0488    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
048B    C5 1C                     LDS         BX,dword ptr [SI] 
048D    8B 87 5A 02               MOV         AX,word ptr 0x25a[BX] 
0491    8B 8F 5C 02               MOV         CX,word ptr 0x25c[BX] 
0495    36 8B 16 00 00            MOV         DX,word ptr SS:App far * far App::app 
049A    36 8B 3E 02 00            MOV         DI,word ptr SS:App far * far App::app+0x2 
049F    89 C3                     MOV         BX,AX 
04A1    89 D0                     MOV         AX,DX 
04A3    89 FA                     MOV         DX,DI 
04A5    9A 00 00 00 00            CALL        void far App::LoadImageNodeContent( Node far * ) 
04AA    31 C0                     XOR         AX,AX 
04AC    50                        PUSH        AX 
04AD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04B0    C5 1C                     LDS         BX,dword ptr [SI] 
04B2    8B 87 46 02               MOV         AX,word ptr 0x246[BX] 
04B6    8B 97 48 02               MOV         DX,word ptr 0x248[BX] 
04BA    05 22 1D                  ADD         AX,0x1d22 
04BD    BB 00 00                  MOV         BX,offset L$71 
04C0    E9 79 00                  JMP         L$33 
04C3                          L$32:
04C3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04C6    80 7C 40 00               CMP         byte ptr 0x40[SI],0x00 
04CA    75 A7                     JNE         L$30 
04CC    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
04D1    81 C3 F0 12               ADD         BX,0x12f0 
04D5    80 7F 04 05               CMP         byte ptr 0x4[BX],0x05 
04D9    75 98                     JNE         L$30 
04DB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04DE    8B 54 0C                  MOV         DX,word ptr 0xc[SI] 
04E1    8B 44 0E                  MOV         AX,word ptr 0xe[SI] 
04E4    85 C0                     TEST        AX,AX 
04E6    75 8B                     JNE         L$30 
04E8    85 D2                     TEST        DX,DX 
04EA    75 87                     JNE         L$30 
04EC    C5 1C                     LDS         BX,dword ptr [SI] 
04EE    8B 87 46 02               MOV         AX,word ptr 0x246[BX] 
04F2    8B 97 48 02               MOV         DX,word ptr 0x248[BX] 
04F6    05 E0 02                  ADD         AX,0x02e0 
04F9    9A 00 00 00 00            CALL        void far PageRenderer::MarkPageLayoutComplete() 
04FE    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
0502    84 C0                     TEST        AL,AL 
0504    75 3E                     JNE         L$34 
0506    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0509    C5 1C                     LDS         BX,dword ptr [SI] 
050B    8B 87 5A 02               MOV         AX,word ptr 0x25a[BX] 
050F    8B 8F 5C 02               MOV         CX,word ptr 0x25c[BX] 
0513    36 8B 3E 00 00            MOV         DI,word ptr SS:App far * far App::app 
0518    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
051D    89 C3                     MOV         BX,AX 
051F    89 F8                     MOV         AX,DI 
0521    9A 00 00 00 00            CALL        void far App::LoadImageNodeContent( Node far * ) 
0526    31 C0                     XOR         AX,AX 
0528    50                        PUSH        AX 
0529    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
052C    C5 1C                     LDS         BX,dword ptr [SI] 
052E    8B 87 46 02               MOV         AX,word ptr 0x246[BX] 
0532    8B 97 48 02               MOV         DX,word ptr 0x248[BX] 
0536    05 22 1D                  ADD         AX,0x1d22 
0539    BB 1B 00                  MOV         BX,offset L$72 
053C                          L$33:
053C    B9 00 00                  MOV         CX,Layout_DATA2 
053F    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
0544                          L$34:
0544    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0547    C6 44 40 01               MOV         byte ptr 0x40[SI],0x01 
054B    E9 1B FC                  JMP         L$1 

Routine Size: 989 bytes,    Routine Base: Layout_TEXT + 0171

054E                          void far Layout::BreakNewLine():
054E    53                        PUSH        BX 
054F    51                        PUSH        CX 
0550    56                        PUSH        SI 
0551    57                        PUSH        DI 
0552    55                        PUSH        BP 
0553    89 E5                     MOV         BP,SP 
0555    83 EC 06                  SUB         SP,0x0006 
0558    89 C6                     MOV         SI,AX 
055A    89 56 FE                  MOV         word ptr -0x2[BP],DX 
055D    8E DA                     MOV         DS,DX 
055F    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
0562    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0565    85 C0                     TEST        AX,AX 
0567    75 04                     JNE         L$35 
0569    85 D2                     TEST        DX,DX 
056B    74 3F                     JE          L$36 
056D                          L$35:
056D    89 D0                     MOV         AX,DX 
056F    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
0572    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
0577    89 C3                     MOV         BX,AX 
0579    8E DA                     MOV         DS,DX 
057B    8A 47 03                  MOV         AL,byte ptr 0x3[BX] 
057E    34 80                     XOR         AL,0x80 
0580    04 80                     ADD         AL,0x80 
0582    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0585    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0588    8D 4C 14                  LEA         CX,0x14[SI] 
058B    89 56 FC                  MOV         word ptr -0x4[BP],DX 
058E    8D 5C 2C                  LEA         BX,0x2c[SI] 
0591    3C 01                     CMP         AL,0x01 
0593    75 19                     JNE         L$37 
0595    8E DA                     MOV         DS,DX 
0597    C4 3F                     LES         DI,dword ptr [BX] 
0599    89 CB                     MOV         BX,CX 
059B    C5 17                     LDS         DX,dword ptr [BX] 
059D    26 8B 45 02               MOV         AX,word ptr ES:0x2[DI] 
05A1    89 D3                     MOV         BX,DX 
05A3    2B 07                     SUB         AX,word ptr [BX] 
05A5    99                        CWD         
05A6    2B C2                     SUB         AX,DX 
05A8    D1 F8                     SAR         AX,0x01 
05AA    EB 3A                     JMP         L$38 
05AC                          L$36:
05AC    EB 53                     JMP         L$39 
05AE                          L$37:
05AE    8E DA                     MOV         DS,DX 
05B0    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
05B3    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
05B6    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
05BB    89 C7                     MOV         DI,AX 
05BD    8E DA                     MOV         DS,DX 
05BF    8A 45 03                  MOV         AL,byte ptr 0x3[DI] 
05C2    34 80                     XOR         AL,0x80 
05C4    04 80                     ADD         AL,0x80 
05C6    3C 02                     CMP         AL,0x02 
05C8    75 37                     JNE         L$39 
05CA    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
05CD    C5 07                     LDS         AX,dword ptr [BX] 
05CF    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
05D2    89 CB                     MOV         BX,CX 
05D4    26 8B 1F                  MOV         BX,word ptr ES:[BX] 
05D7    89 CF                     MOV         DI,CX 
05D9    26 8B 55 02               MOV         DX,word ptr ES:0x2[DI] 
05DD    89 C7                     MOV         DI,AX 
05DF    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
05E2    8E DA                     MOV         DS,DX 
05E4    2B 07                     SUB         AX,word ptr [BX] 
05E6                          L$38:
05E6    31 D2                     XOR         DX,DX 
05E8    52                        PUSH        DX 
05E9    50                        PUSH        AX 
05EA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
05ED    FF 74 0A                  PUSH        word ptr 0xa[SI] 
05F0    FF 74 08                  PUSH        word ptr 0x8[SI] 
05F3    8B 5C 04                  MOV         BX,word ptr 0x4[SI] 
05F6    8B 4C 06                  MOV         CX,word ptr 0x6[SI] 
05F9    89 F0                     MOV         AX,SI 
05FB    8C DA                     MOV         DX,DS 
05FD    0E                        PUSH        CS 
05FE    E8 00 00                  CALL        void far Layout::TranslateNodes( Node far *, Node far *, int, int ) 
0601                          L$39:
0601    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0604    8D 5C 2C                  LEA         BX,0x2c[SI] 
0607    C4 3F                     LES         DI,dword ptr [BX] 
0609    8D 5C 14                  LEA         BX,0x14[SI] 
060C    8B 17                     MOV         DX,word ptr [BX] 
060E    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
0611    26 8B 05                  MOV         AX,word ptr ES:[DI] 
0614    8E C1                     MOV         ES,CX 
0616    89 D7                     MOV         DI,DX 
0618    26 89 05                  MOV         word ptr ES:[DI],AX 
061B    C5 3F                     LDS         DI,dword ptr [BX] 
061D    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0620    26 8B 44 28               MOV         AX,word ptr ES:0x28[SI] 
0624    01 45 02                  ADD         word ptr 0x2[DI],AX 
0627    06                        PUSH        ES 
0628    1F                        POP         DS 
0629    C7 44 28 00 00            MOV         word ptr 0x28[SI],0x0000 
062E    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
0633    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
0638    E9 2E FB                  JMP         L$1 

Routine Size: 237 bytes,    Routine Base: Layout_TEXT + 054E

063B                          void far Layout::ProgressCursor( Node far *, int, int ):
063B    56                        PUSH        SI 
063C    57                        PUSH        DI 
063D    55                        PUSH        BP 
063E    89 E5                     MOV         BP,SP 
0640    89 C6                     MOV         SI,AX 
0642    89 D7                     MOV         DI,DX 
0644    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
0648    74 04                     JE          L$40 
064A    83 46 0A 02               ADD         word ptr 0xa[BP],0x0002 
064E                          L$40:
064E    8E DF                     MOV         DS,DI 
0650    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
0653    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0656    85 C0                     TEST        AX,AX 
0658    75 0A                     JNE         L$41 
065A    85 D2                     TEST        DX,DX 
065C    75 06                     JNE         L$41 
065E    89 5C 04                  MOV         word ptr 0x4[SI],BX 
0661    89 4C 06                  MOV         word ptr 0x6[SI],CX 
0664                          L$41:
0664    8E DF                     MOV         DS,DI 
0666    89 5C 08                  MOV         word ptr 0x8[SI],BX 
0669    89 4C 0A                  MOV         word ptr 0xa[SI],CX 
066C    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
066F    3B 44 28                  CMP         AX,word ptr 0x28[SI] 
0672    7E 1F                     JLE         L$42 
0674    2B 44 28                  SUB         AX,word ptr 0x28[SI] 
0677    50                        PUSH        AX 
0678    31 C0                     XOR         AX,AX 
067A    50                        PUSH        AX 
067B    51                        PUSH        CX 
067C    53                        PUSH        BX 
067D    8B 5C 04                  MOV         BX,word ptr 0x4[SI] 
0680    8B 4C 06                  MOV         CX,word ptr 0x6[SI] 
0683    89 F0                     MOV         AX,SI 
0685    89 FA                     MOV         DX,DI 
0687    0E                        PUSH        CS 
0688    E8 00 00                  CALL        void far Layout::TranslateNodes( Node far *, Node far *, int, int ) 
068B    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
068E    8E DF                     MOV         DS,DI 
0690    89 44 28                  MOV         word ptr 0x28[SI],AX 
0693                          L$42:
0693    8E DF                     MOV         DS,DI 
0695    83 C6 14                  ADD         SI,0x0014 
0698    C5 1C                     LDS         BX,dword ptr [SI] 
069A    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
069D    01 07                     ADD         word ptr [BX],AX 
069F    5D                        POP         BP 
06A0    5F                        POP         DI 
06A1    5E                        POP         SI 
06A2    CA 04 00                  RETF        0x0004 

Routine Size: 106 bytes,    Routine Base: Layout_TEXT + 063B

06A5                          void far Layout::TranslateNodes( Node far *, Node far *, int, int ):
06A5    55                        PUSH        BP 
06A6    89 E5                     MOV         BP,SP 
06A8    EB 0D                     JMP         L$44 
06AA                          L$43:
06AA    89 D8                     MOV         AX,BX 
06AC    89 CA                     MOV         DX,CX 
06AE    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
06B3    89 C3                     MOV         BX,AX 
06B5    89 D1                     MOV         CX,DX 
06B7                          L$44:
06B7    85 C9                     TEST        CX,CX 
06B9    75 04                     JNE         L$45 
06BB    85 DB                     TEST        BX,BX 
06BD    74 18                     JE          L$46 
06BF                          L$45:
06BF    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
06C2    8E D9                     MOV         DS,CX 
06C4    01 57 03                  ADD         word ptr 0x3[BX],DX 
06C7    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
06CA    01 57 05                  ADD         word ptr 0x5[BX],DX 
06CD    3B 4E 08                  CMP         CX,word ptr 0x8[BP] 
06D0    75 D8                     JNE         L$43 
06D2    3B 5E 06                  CMP         BX,word ptr 0x6[BP] 
06D5    75 D3                     JNE         L$43 
06D7                          L$46:
06D7    5D                        POP         BP 
06D8    CA 08 00                  RETF        0x0008 

Routine Size: 54 bytes,    Routine Base: Layout_TEXT + 06A5

06DB                          void far Layout::OnNodeEmitted( Node far * ):
06DB    56                        PUSH        SI 
06DC    89 C6                     MOV         SI,AX 
06DE    8E DA                     MOV         DS,DX 
06E0    89 D8                     MOV         AX,BX 
06E2    8B 5C 0C                  MOV         BX,word ptr 0xc[SI] 
06E5    8B 54 0E                  MOV         DX,word ptr 0xe[SI] 
06E8    85 D2                     TEST        DX,DX 
06EA    75 16                     JNE         L$47 
06EC    85 DB                     TEST        BX,BX 
06EE    75 12                     JNE         L$47 
06F0    C4 1C                     LES         BX,dword ptr [SI] 
06F2    26 8B 97 5A 02            MOV         DX,word ptr ES:0x25a[BX] 
06F7    26 8B 9F 5C 02            MOV         BX,word ptr ES:0x25c[BX] 
06FC    89 54 0C                  MOV         word ptr 0xc[SI],DX 
06FF    89 5C 0E                  MOV         word ptr 0xe[SI],BX 
0702                          L$47:
0702    89 44 10                  MOV         word ptr 0x10[SI],AX 
0705    89 4C 12                  MOV         word ptr 0x12[SI],CX 
0708    5E                        POP         SI 
0709    CB                        RETF        

Routine Size: 47 bytes,    Routine Base: Layout_TEXT + 06DB

070A                          void far Layout::PadHorizontal( int, int ):
070A    56                        PUSH        SI 
070B    57                        PUSH        DI 
070C    55                        PUSH        BP 
070D    89 E5                     MOV         BP,SP 
070F    50                        PUSH        AX 
0710    89 C7                     MOV         DI,AX 
0712    8E C2                     MOV         ES,DX 
0714    89 D8                     MOV         AX,BX 
0716    8E DA                     MOV         DS,DX 
0718    8D 75 2C                  LEA         SI,0x2c[DI] 
071B    C5 1C                     LDS         BX,dword ptr [SI] 
071D    89 DE                     MOV         SI,BX 
071F    8C 5E FE                  MOV         word ptr -0x2[BP],DS 
0722    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0725    29 CA                     SUB         DX,CX 
0727    03 07                     ADD         AX,word ptr [BX] 
0729    39 D0                     CMP         AX,DX 
072B    7C 14                     JL          L$48 
072D    03 47 02                  ADD         AX,word ptr 0x2[BX] 
0730    29 C8                     SUB         AX,CX 
0732    99                        CWD         
0733    2B C2                     SUB         AX,DX 
0735    D1 F8                     SAR         AX,0x01 
0737    89 07                     MOV         word ptr [BX],AX 
0739    89 C1                     MOV         CX,AX 
073B    41                        INC         CX 
073C    89 4F 02                  MOV         word ptr 0x2[BX],CX 
073F    EB 05                     JMP         L$49 
0741                          L$48:
0741    89 07                     MOV         word ptr [BX],AX 
0743    29 4F 02                  SUB         word ptr 0x2[BX],CX 
0746                          L$49:
0746    8D 5D 14                  LEA         BX,0x14[DI] 
0749    26 C5 3F                  LDS         DI,dword ptr ES:[BX] 
074C    8B 05                     MOV         AX,word ptr [DI] 
074E    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0751    26 3B 04                  CMP         AX,word ptr ES:[SI] 
0754    7D 05                     JGE         L$50 
0756    26 8B 04                  MOV         AX,word ptr ES:[SI] 
0759    89 05                     MOV         word ptr [DI],AX 
075B                          L$50:
075B    89 EC                     MOV         SP,BP 
075D    5D                        POP         BP 
075E    5F                        POP         DI 
075F    5E                        POP         SI 
0760    CB                        RETF        

Routine Size: 87 bytes,    Routine Base: Layout_TEXT + 070A

0761                          void far Layout::RestrictHorizontal( int ):
0761    51                        PUSH        CX 
0762    56                        PUSH        SI 
0763    57                        PUSH        DI 
0764    89 D9                     MOV         CX,BX 
0766    8E DA                     MOV         DS,DX 
0768    89 C6                     MOV         SI,AX 
076A    83 C6 2C                  ADD         SI,0x002c 
076D    C4 1C                     LES         BX,dword ptr [SI] 
076F    89 C6                     MOV         SI,AX 
0771    83 C6 14                  ADD         SI,0x0014 
0774    C5 3C                     LDS         DI,dword ptr [SI] 
0776    8B 05                     MOV         AX,word ptr [DI] 
0778    01 C8                     ADD         AX,CX 
077A    26 3B 47 02               CMP         AX,word ptr ES:0x2[BX] 
077E    7D 04                     JGE         L$51 
0780    26 89 47 02               MOV         word ptr ES:0x2[BX],AX 
0784                          L$51:
0784    5F                        POP         DI 
0785    5E                        POP         SI 
0786    59                        POP         CX 
0787    CB                        RETF        

Routine Size: 39 bytes,    Routine Base: Layout_TEXT + 0761

0788                          void far Layout::PadVertical( int ):
0788    51                        PUSH        CX 
0789    56                        PUSH        SI 
078A    57                        PUSH        DI 
078B    8E DA                     MOV         DS,DX 
078D    89 DA                     MOV         DX,BX 
078F    89 C3                     MOV         BX,AX 
0791    83 C3 2C                  ADD         BX,0x002c 
0794    C4 3F                     LES         DI,dword ptr [BX] 
0796    89 C3                     MOV         BX,AX 
0798    83 C3 14                  ADD         BX,0x0014 
079B    8B 37                     MOV         SI,word ptr [BX] 
079D    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
07A0    26 8B 05                  MOV         AX,word ptr ES:[DI] 
07A3    8E C1                     MOV         ES,CX 
07A5    26 89 04                  MOV         word ptr ES:[SI],AX 
07A8    C5 37                     LDS         SI,dword ptr [BX] 
07AA    01 54 02                  ADD         word ptr 0x2[SI],DX 
07AD    EB D5                     JMP         L$51 

Routine Size: 39 bytes,    Routine Base: Layout_TEXT + 0788

07AF                          void far Layout::RecalculateLayoutForNode( Node far * ):
07AF    56                        PUSH        SI 
07B0    57                        PUSH        DI 
07B1    55                        PUSH        BP 
07B2    89 E5                     MOV         BP,SP 
07B4    83 EC 06                  SUB         SP,0x0006 
07B7    50                        PUSH        AX 
07B8    52                        PUSH        DX 
07B9    89 DE                     MOV         SI,BX 
07BB    89 4E FC                  MOV         word ptr -0x4[BP],CX 
07BE    8E D9                     MOV         DS,CX 
07C0    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
07C3    24 7F                     AND         AL,0x7f 
07C5    34 C0                     XOR         AL,0xc0 
07C7    04 40                     ADD         AL,0x40 
07C9    98                        CBW         
07CA    89 C3                     MOV         BX,AX 
07CC    D1 E3                     SHL         BX,0x01 
07CE    D1 E3                     SHL         BX,0x01 
07D0    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
07D5    8B 1D                     MOV         BX,word ptr [DI] 
07D7    89 5E FE                  MOV         word ptr -0x2[BP],BX 
07DA    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
07DD    51                        PUSH        CX 
07DE    56                        PUSH        SI 
07DF    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
07E2    89 D1                     MOV         CX,DX 
07E4    89 F8                     MOV         AX,DI 
07E6    8C DA                     MOV         DX,DS 
07E8    8B 7E FE                  MOV         DI,word ptr -0x2[BP] 
07EB    26 FF 5D 08               CALL        dword ptr ES:0x8[DI] 
07EF    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
07F2    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
07F5    24 7F                     AND         AL,0x7f 
07F7    34 C0                     XOR         AL,0xc0 
07F9    04 40                     ADD         AL,0x40 
07FB    98                        CBW         
07FC    89 C3                     MOV         BX,AX 
07FE    D1 E3                     SHL         BX,0x01 
0800    D1 E3                     SHL         BX,0x01 
0802    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
0807    8B 1D                     MOV         BX,word ptr [DI] 
0809    89 5E FE                  MOV         word ptr -0x2[BP],BX 
080C    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
080F    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0812    56                        PUSH        SI 
0813    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0816    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
0819    89 F8                     MOV         AX,DI 
081B    8C DA                     MOV         DX,DS 
081D    8B 7E FE                  MOV         DI,word ptr -0x2[BP] 
0820    26 FF 5D 04               CALL        dword ptr ES:0x4[DI] 
0824    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0827    8D 5C 11                  LEA         BX,0x11[SI] 
082A    EB 17                     JMP         L$53 
082C                          L$52:
082C    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
082F    89 F9                     MOV         CX,DI 
0831    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0834    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
0837    0E                        PUSH        CS 
0838    E8 00 00                  CALL        void far Layout::RecalculateLayoutForNode( Node far * ) 
083B    8E DF                     MOV         DS,DI 
083D    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0840    83 C3 0E                  ADD         BX,0x000e 
0843                          L$53:
0843    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0846    30 E4                     XOR         AH,AH 
0848    8B 1F                     MOV         BX,word ptr [BX] 
084A    89 46 FA                  MOV         word ptr -0x6[BP],AX 
084D    89 DF                     MOV         DI,BX 
084F    85 FF                     TEST        DI,DI 
0851    75 D9                     JNE         L$52 
0853    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
0857    75 D3                     JNE         L$52 
0859    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
085C    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
085F    24 7F                     AND         AL,0x7f 
0861    34 C0                     XOR         AL,0xc0 
0863    04 40                     ADD         AL,0x40 
0865    98                        CBW         
0866    89 C3                     MOV         BX,AX 
0868    D1 E3                     SHL         BX,0x01 
086A    D1 E3                     SHL         BX,0x01 
086C    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
0871    8B 1D                     MOV         BX,word ptr [DI] 
0873    89 5E FE                  MOV         word ptr -0x2[BP],BX 
0876    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
0879    FF 76 FC                  PUSH        word ptr -0x4[BP] 
087C    56                        PUSH        SI 
087D    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0880    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
0883    89 F8                     MOV         AX,DI 
0885    8C DA                     MOV         DX,DS 
0887    8B 76 FE                  MOV         SI,word ptr -0x2[BP] 
088A    26 FF 5C 0C               CALL        dword ptr ES:0xc[SI] 
088E    E9 CA FE                  JMP         L$50 

Routine Size: 226 bytes,    Routine Base: Layout_TEXT + 07AF

0891                          void far Layout::RecalculateLayout():
0891    53                        PUSH        BX 
0892    51                        PUSH        CX 
0893    56                        PUSH        SI 
0894    57                        PUSH        DI 
0895    89 C6                     MOV         SI,AX 
0897    89 D7                     MOV         DI,DX 
0899    0E                        PUSH        CS 
089A    E8 00 00                  CALL        void far Layout::Reset() 
089D    8E DF                     MOV         DS,DI 
089F    C5 1C                     LDS         BX,dword ptr [SI] 
08A1    8B 97 5A 02               MOV         DX,word ptr 0x25a[BX] 
08A5    8B 8F 5C 02               MOV         CX,word ptr 0x25c[BX] 
08A9    89 D3                     MOV         BX,DX 
08AB    89 F0                     MOV         AX,SI 
08AD    89 FA                     MOV         DX,DI 
08AF    0E                        PUSH        CS 
08B0    E8 00 00                  CALL        void far Layout::RecalculateLayoutForNode( Node far * ) 
08B3    8E DF                     MOV         DS,DI 
08B5    C5 1C                     LDS         BX,dword ptr [SI] 
08B7    8B 87 46 02               MOV         AX,word ptr 0x246[BX] 
08BB    8B 97 48 02               MOV         DX,word ptr 0x248[BX] 
08BF    05 E0 02                  ADD         AX,0x02e0 
08C2    9A 00 00 00 00            CALL        void far PageRenderer::MarkPageLayoutComplete() 
08C7    8E DF                     MOV         DS,DI 
08C9    C5 1C                     LDS         BX,dword ptr [SI] 
08CB    8B 87 46 02               MOV         AX,word ptr 0x246[BX] 
08CF    8B 97 48 02               MOV         DX,word ptr 0x248[BX] 
08D3    05 E0 02                  ADD         AX,0x02e0 
08D6    9A 00 00 00 00            CALL        void far PageRenderer::RefreshAll() 
08DB    E9 8E F8                  JMP         L$2 

Routine Size: 77 bytes,    Routine Base: Layout_TEXT + 0891

08DE                          void far Layout::MarkParsingComplete():
08DE    53                        PUSH        BX 
08DF    89 C3                     MOV         BX,AX 
08E1    8E DA                     MOV         DS,DX 
08E3    C7 47 10 00 00            MOV         word ptr 0x10[BX],0x0000 
08E8    C7 47 12 00 00            MOV         word ptr 0x12[BX],0x0000 
08ED    5B                        POP         BX 
08EE    CB                        RETF        

Routine Size: 17 bytes,    Routine Base: Layout_TEXT + 08DE

08EF                          int far Layout::CalculateWidth( ExplicitDimension ):
08EF    51                        PUSH        CX 
08F0    56                        PUSH        SI 
08F1    57                        PUSH        DI 
08F2    85 DB                     TEST        BX,BX 
08F4    74 6B                     JE          L$61 
08F6    7D 26                     JGE         L$55 
08F8    8E DA                     MOV         DS,DX 
08FA    89 C7                     MOV         DI,AX 
08FC    83 C7 2C                  ADD         DI,0x002c 
08FF    C5 35                     LDS         SI,dword ptr [DI] 
0901    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
0904    2B 04                     SUB         AX,word ptr [SI] 
0906    99                        CWD         
0907    89 C7                     MOV         DI,AX 
0909    89 D6                     MOV         SI,DX 
090B    85 DB                     TEST        BX,BX 
090D    7D 02                     JGE         L$54 
090F    F7 DB                     NEG         BX 
0911                          L$54:
0911    89 D8                     MOV         AX,BX 
0913    99                        CWD         
0914    89 C3                     MOV         BX,AX 
0916    89 D1                     MOV         CX,DX 
0918    89 F8                     MOV         AX,DI 
091A    89 F2                     MOV         DX,SI 
091C    EB 32                     JMP         L$60 
091E                          L$55:
091E    7D 06                     JGE         L$56 
0920    89 D9                     MOV         CX,BX 
0922    F7 D9                     NEG         CX 
0924    EB 02                     JMP         L$57 
0926                          L$56:
0926    89 D9                     MOV         CX,BX 
0928                          L$57:
0928    89 C8                     MOV         AX,CX 
092A    36 C5 36 00 00            LDS         SI,dword ptr SS:VideoDriver far * far Platform::video 
092F    C5 5C 10                  LDS         BX,dword ptr 0x10[SI] 
0932    83 7F 0E 64               CMP         word ptr 0xe[BX],0x0064 
0936    75 03                     JNE         L$59 
0938                          L$58:
0938    E9 49 FE                  JMP         L$51 
093B                          L$59:
093B    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
093E    99                        CWD         
093F    89 C6                     MOV         SI,AX 
0941    89 D3                     MOV         BX,DX 
0943    89 C8                     MOV         AX,CX 
0945    99                        CWD         
0946    89 C7                     MOV         DI,AX 
0948    89 D1                     MOV         CX,DX 
094A    89 F0                     MOV         AX,SI 
094C    89 DA                     MOV         DX,BX 
094E    89 FB                     MOV         BX,DI 
0950                          L$60:
0950    9A 00 00 00 00            CALL        __I4M 
0955    BB 64 00                  MOV         BX,0x0064 
0958    31 C9                     XOR         CX,CX 
095A    9A 00 00 00 00            CALL        __I4D 
095F    EB D7                     JMP         L$58 
0961                          L$61:
0961    31 C0                     XOR         AX,AX 
0963    EB D3                     JMP         L$58 

Routine Size: 118 bytes,    Routine Base: Layout_TEXT + 08EF

0965                          int far Layout::CalculateHeight( ExplicitDimension ):
0965    51                        PUSH        CX 
0966    56                        PUSH        SI 
0967    57                        PUSH        DI 
0968    55                        PUSH        BP 
0969    89 E5                     MOV         BP,SP 
096B    50                        PUSH        AX 
096C    50                        PUSH        AX 
096D    85 DB                     TEST        BX,BX 
096F    74 3F                     JE          L$64 
0971    7D 35                     JGE         L$63 
0973    36 C5 36 00 00            LDS         SI,dword ptr SS:App far * far App::app 
0978    81 C6 22 1D               ADD         SI,0x1d22 
097C    8B 84 70 02               MOV         AX,word ptr 0x270[SI] 
0980    99                        CWD         
0981    89 C6                     MOV         SI,AX 
0983    89 D7                     MOV         DI,DX 
0985    85 DB                     TEST        BX,BX 
0987    7D 02                     JGE         L$62 
0989    F7 DB                     NEG         BX 
098B                          L$62:
098B    89 D8                     MOV         AX,BX 
098D    99                        CWD         
098E    89 C3                     MOV         BX,AX 
0990    89 D1                     MOV         CX,DX 
0992    89 F0                     MOV         AX,SI 
0994    89 FA                     MOV         DX,DI 
0996    9A 00 00 00 00            CALL        __I4M 
099B    BB 64 00                  MOV         BX,0x0064 
099E    31 C9                     XOR         CX,CX 
09A0    9A 00 00 00 00            CALL        __I4D 
09A5    E9 77 00                  JMP         L$70 
09A8                          L$63:
09A8    7D 08                     JGE         L$65 
09AA    89 DF                     MOV         DI,BX 
09AC    F7 DF                     NEG         DI 
09AE    EB 04                     JMP         L$66 
09B0                          L$64:
09B0    EB 6B                     JMP         L$69 
09B2                          L$65:
09B2    89 DF                     MOV         DI,BX 
09B4                          L$66:
09B4    89 F9                     MOV         CX,DI 
09B6    36 C5 36 00 00            LDS         SI,dword ptr SS:VideoDriver far * far Platform::video 
09BB    C5 5C 10                  LDS         BX,dword ptr 0x10[SI] 
09BE    89 DE                     MOV         SI,BX 
09C0    1E                        PUSH        DS 
09C1    07                        POP         ES 
09C2    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
09C5    3D 64 00                  CMP         AX,0x0064 
09C8    74 21                     JE          L$67 
09CA    99                        CWD         
09CB    89 46 FC                  MOV         word ptr -0x4[BP],AX 
09CE    89 56 FE                  MOV         word ptr -0x2[BP],DX 
09D1    89 F8                     MOV         AX,DI 
09D3    99                        CWD         
09D4    BB 64 00                  MOV         BX,0x0064 
09D7    31 F9                     XOR         CX,DI 
09D9    9A 00 00 00 00            CALL        __I4M 
09DE    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
09E1    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
09E4    9A 00 00 00 00            CALL        __I4D 
09E9    89 C1                     MOV         CX,AX 
09EB                          L$67:
09EB    26 8B 44 0E               MOV         AX,word ptr ES:0xe[SI] 
09EF    3D 64 00                  CMP         AX,0x0064 
09F2    74 25                     JE          L$68 
09F4    99                        CWD         
09F5    89 C3                     MOV         BX,AX 
09F7    89 D6                     MOV         SI,DX 
09F9    89 C8                     MOV         AX,CX 
09FB    99                        CWD         
09FC    89 C1                     MOV         CX,AX 
09FE    89 D7                     MOV         DI,DX 
0A00    89 D8                     MOV         AX,BX 
0A02    89 F2                     MOV         DX,SI 
0A04    89 CB                     MOV         BX,CX 
0A06    89 F9                     MOV         CX,DI 
0A08    9A 00 00 00 00            CALL        __I4M 
0A0D    BB 64 00                  MOV         BX,0x0064 
0A10    31 C9                     XOR         CX,CX 
0A12    9A 00 00 00 00            CALL        __I4D 
0A17    89 C1                     MOV         CX,AX 
0A19                          L$68:
0A19    89 C8                     MOV         AX,CX 
0A1B    EB 02                     JMP         L$70 
0A1D                          L$69:
0A1D    31 C0                     XOR         AX,AX 
0A1F                          L$70:
0A1F    89 EC                     MOV         SP,BP 
0A21    5D                        POP         BP 
0A22    E9 5F FD                  JMP         L$51 

Routine Size: 192 bytes,    Routine Base: Layout_TEXT + 0965

No disassembly errors

List of external references

SYMBOL
-------
__I4D			095B 09A1 09E5 0A13 
__I4M			0951 0997 09DA 0A09 
App far * far App::app	0338 033D 0359 035E 0498 049D 04CF 0516 051B 0976 
AppConfig far App::config
			031E 
bool far ImageNode::ShouldLoadDimensionsWhenImagesDisabled( Node far * )
			032E 
bool far LoadTask::IsBusy()
			0343 
ElementStyle const far & far Node::GetStyle()
			0573 05B7 
LinearAllocator far MemoryManager::pageAllocator
			0011 004C 01BF 0228 02F4 03EE 0450 0500 
Node far * far Node::GetNextInTree()
			06AF 
NodeHandler far * far Node::nodeHandlers[]
			019F 0208 02D4 03CE 07D3 0805 086F 
VideoDriver far * far Platform::video
			092D 09B9 
void far App::LoadImageNodeContent( Node far * )
			0361 04A6 0522 
void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType )
			0540 
void far Layout::RecalculateLayoutForNode( Node far * )
			0839 08B1 
void far Layout::Reset()089B 
void far Layout::TranslateNodes( Node far *, Node far *, int, int )
			05FF 0689 
void far PageRenderer::MarkNodeLayoutComplete( Node far * )
			025D 042A 
void far PageRenderer::MarkPageLayoutComplete()
			0484 04FA 08C3 
void far PageRenderer::RefreshAll()
			08D7 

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
			Layout_TEXT		00000965
int far Layout::CalculateWidth( ExplicitDimension )
			Layout_TEXT		000008EF
void far Layout::BreakNewLine()
			Layout_TEXT		0000054E
void far Layout::MarkParsingComplete()
			Layout_TEXT		000008DE
void far Layout::OnNodeEmitted( Node far * )
			Layout_TEXT		000006DB
void far Layout::PadHorizontal( int, int )
			Layout_TEXT		0000070A
void far Layout::PadVertical( int )
			Layout_TEXT		00000788
void far Layout::ProgressCursor( Node far *, int, int )
			Layout_TEXT		0000063B
void far Layout::RecalculateLayout()
			Layout_TEXT		00000891
void far Layout::RecalculateLayoutForNode( Node far * )
			Layout_TEXT		000007AF
void far Layout::Reset()Layout_TEXT		00000089
void far Layout::RestrictHorizontal( int )
			Layout_TEXT		00000761
void far Layout::TranslateNodes( Node far *, Node far *, int, int )
			Layout_TEXT		000006A5
void far Layout::Update()
			Layout_TEXT		00000171
