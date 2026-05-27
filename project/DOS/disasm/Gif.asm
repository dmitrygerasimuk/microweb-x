Module: F:\DOS\MICROWEB\dev\src\Image\Gif.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Gif_TEXT BYTE USE16 00001860 bytes
0000                          far GifDecoder::GifDecoder():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C7 07 00 00               MOV         word ptr [BX],0x0000 
0009    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
000E    C7 47 04 00 00            MOV         word ptr 0x4[BX],0x0000 
0013    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
0018    C6 47 08 00               MOV         byte ptr 0x8[BX],0x00 
001C    C7 47 0A 04 00            MOV         word ptr 0xa[BX],offset void (far * const far __vftbl[])()+0x4 
0021    C7 47 0C 00 00            MOV         word ptr 0xc[BX],seg void (far * const far __vftbl[])() 
0026    C7 47 0A 04 00            MOV         word ptr 0xa[BX],offset void (far * const far __vftbl[])()+0x4 
002B    C7 47 0C 00 00            MOV         word ptr 0xc[BX],seg void (far * const far __vftbl[])() 
0030    C6 47 0E 00               MOV         byte ptr 0xe[BX],0x00 
0034    C7 87 DC 6B 00 00         MOV         word ptr 0x6bdc[BX],0x0000 
003A    C7 87 14 14 FF FF         MOV         word ptr 0x1414[BX],0xffff 
0040    5B                        POP         BX 
0041    CB                        RETF        
0042                          L$1:
0042    79 00                                           DW	offset L$2
0044    07 03                                           DW	offset L$25
0046    CF 03                                           DW	offset L$32
0048    D6 04                                           DW	offset L$40
004A    62 05                                           DW	offset L$42
004C    B2 03                                           DW	offset L$31
004E    38 06                                           DW	offset L$46
0050    64 06                                           DW	offset L$48
0052    86 09                                           DW	offset L$73
0054    C6 09                                           DW	offset L$76
0056    96 0A                                           DW	offset L$83
0058    BE 0A                                           DW	offset L$85
005A    19 0A                                           DW	offset L$81

Routine Size: 92 bytes,    Routine Base: Gif_TEXT + 0000

005C                          void far GifDecoder::Process( char unsigned far *, int unsigned ):
005C    56                        PUSH        SI 
005D    57                        PUSH        DI 
005E    55                        PUSH        BP 
005F    89 E5                     MOV         BP,SP 
0061    83 EC 22                  SUB         SP,0x0022 
0064    50                        PUSH        AX 
0065    52                        PUSH        DX 
0066    89 5E F6                  MOV         word ptr -0xa[BP],BX 
0069    89 4E F8                  MOV         word ptr -0x8[BP],CX 
006C    8E DA                     MOV         DS,DX 
006E    89 C3                     MOV         BX,AX 
0070    80 7F 08 01               CMP         byte ptr 0x8[BX],0x01 
0074    75 69                     JNE         L$5 
0076    E9 79 09                  JMP         L$79 
0079                          L$2:
0079    B8 0D 00                  MOV         AX,0x000d 
007C    50                        PUSH        AX 
007D    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
0080    05 17 64                  ADD         AX,0x6417 
0083    1E                        PUSH        DS 
0084    50                        PUSH        AX 
0085    8D 56 0A                  LEA         DX,0xa[BP] 
0088    16                        PUSH        SS 
0089    52                        PUSH        DX 
008A    8C D1                     MOV         CX,SS 
008C    8D 5E F6                  LEA         BX,-0xa[BP] 
008F    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
0092    8C DA                     MOV         DX,DS 
0094    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
0099    84 C0                     TEST        AL,AL 
009B    74 6C                     JE          L$8 
009D    B8 06 00                  MOV         AX,0x0006 
00A0    50                        PUSH        AX 
00A1    BB 00 00                  MOV         BX,offset L$196 
00A4    B9 00 00                  MOV         CX,Gif_DATA2 
00A7    8B 56 DA                  MOV         DX,word ptr -0x26[BP] 
00AA    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
00AD    05 17 64                  ADD         AX,0x6417 
00B0    9A 00 00 00 00            CALL        memcmp_ 
00B5    85 C0                     TEST        AX,AX 
00B7    74 29                     JE          L$6 
00B9    B8 06 00                  MOV         AX,0x0006 
00BC    50                        PUSH        AX 
00BD    BB 07 00                  MOV         BX,offset L$197 
00C0    B9 00 00                  MOV         CX,Gif_DATA2 
00C3    8B 56 DA                  MOV         DX,word ptr -0x26[BP] 
00C6    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
00C9    05 17 64                  ADD         AX,0x6417 
00CC    9A 00 00 00 00            CALL        memcmp_ 
00D1    85 C0                     TEST        AX,AX 
00D3    74 0D                     JE          L$6 
00D5                          L$3:
00D5    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
00D8    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
00DB                          L$4:
00DB    C6 47 08 03               MOV         byte ptr 0x8[BX],0x03 
00DF                          L$5:
00DF    E9 E6 09                  JMP         L$86 
00E2                          L$6:
00E2    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
00E5    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
00E8    C7 87 DA 6B 01 00         MOV         word ptr 0x6bda[BX],0x0001 
00EE    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
00F1    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
00F4                          L$7:
00F4    8B 87 1D 64               MOV         AX,word ptr 0x641d[BX] 
00F8    31 D2                     XOR         DX,DX 
00FA    F7 B7 DA 6B               DIV         word ptr 0x6bda[BX] 
00FE    3D 80 02                  CMP         AX,0x0280 
0101    76 09                     JBE         L$9 
0103    FF 87 DA 6B               INC         word ptr 0x6bda[BX] 
0107    EB EB                     JMP         L$7 
0109                          L$8:
0109    E9 E6 08                  JMP         L$79 
010C                          L$9:
010C    8B 8F 1F 64               MOV         CX,word ptr 0x641f[BX] 
0110    8B 9F 1D 64               MOV         BX,word ptr 0x641d[BX] 
0114    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
0117    8C DA                     MOV         DX,DS 
0119    9A 00 00 00 00            CALL        void far ImageDecoder::CalculateImageDimensions( int, int ) 
011E    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0121    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0124    80 7F 09 00               CMP         byte ptr 0x9[BX],0x00 
0128    74 06                     JE          L$11 
012A                          L$10:
012A    C6 47 08 02               MOV         byte ptr 0x8[BX],0x02 
012E    EB AF                     JMP         L$5 
0130                          L$11:
0130    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0133    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
0136    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
0139    80 7F 06 01               CMP         byte ptr 0x6[BX],0x01 
013D    75 0B                     JNE         L$12 
013F    8B 07                     MOV         AX,word ptr [BX] 
0141    05 07 00                  ADD         AX,0x0007 
0144    B1 03                     MOV         CL,0x03 
0146    D3 E8                     SHR         AX,CL 
0148    EB 02                     JMP         L$13 
014A                          L$12:
014A    8B 07                     MOV         AX,word ptr [BX] 
014C                          L$13:
014C    89 47 04                  MOV         word ptr 0x4[BX],AX 
014F    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0152    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0155    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0158    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
015B    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
015E    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0161    BA 07 00                  MOV         DX,0x0007 
0164    F7 E2                     MUL         DX 
0166    89 C3                     MOV         BX,AX 
0168    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
016B    8C D2                     MOV         DX,SS 
016D    8D 76 DE                  LEA         SI,-0x22[BP] 
0170    9A 00 00 00 00            CALL        MemBlockHandle far MemBlockAllocator::Allocate( short unsigned ) 
0175    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0178    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
017B    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
017E    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
0181    8E 44 06                  MOV         ES,word ptr 0x6[SI] 
0184    8D 7F 08                  LEA         DI,0x8[BX] 
0187    16                        PUSH        SS 
0188    1F                        POP         DS 
0189    8D 76 DE                  LEA         SI,-0x22[BP] 
018C    A5                        MOVSW       
018D    A5                        MOVSW       
018E    A5                        MOVSW       
018F    A4                        MOVSB       
0190    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0193    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0196    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0199    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
019C    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
019F    83 C3 08                  ADD         BX,0x0008 
01A2    8A 07                     MOV         AL,byte ptr [BX] 
01A4    84 C0                     TEST        AL,AL 
01A6    77 03                     JA          L$15 
01A8                          L$14:
01A8    E9 2A FF                  JMP         L$3 
01AB                          L$15:
01AB    3C 04                     CMP         AL,0x04 
01AD    77 F9                     JA          L$14 
01AF    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
01B2    89 F3                     MOV         BX,SI 
01B4    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
01B7    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
01BA    05 08 00                  ADD         AX,0x0008 
01BD    BB 88 00                  MOV         BX,0x0088 
01C0    53                        PUSH        BX 
01C1    BB 0E 00                  MOV         BX,offset L$198 
01C4    B9 00 00                  MOV         CX,Gif_DATA2 
01C7    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
01CC    89 46 FA                  MOV         word ptr -0x6[BP],AX 
01CF    89 56 FC                  MOV         word ptr -0x4[BP],DX 
01D2    31 C9                     XOR         CX,CX 
01D4    EB 01                     JMP         L$17 
01D6                          L$16:
01D6    41                        INC         CX 
01D7                          L$17:
01D7    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
01DA    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
01DD    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
01E0    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
01E3    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
01E6    3B 4F 02                  CMP         CX,word ptr 0x2[BX] 
01E9    73 53                     JAE         L$19 
01EB    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
01EE    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
01F1    8C D2                     MOV         DX,SS 
01F3    8D 76 E6                  LEA         SI,-0x1a[BP] 
01F6    9A 00 00 00 00            CALL        MemBlockHandle far MemBlockAllocator::Allocate( short unsigned ) 
01FB    89 C8                     MOV         AX,CX 
01FD    BA 07 00                  MOV         DX,0x0007 
0200    F7 EA                     IMUL        DX 
0202    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0205    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0208    01 C3                     ADD         BX,AX 
020A    8E C2                     MOV         ES,DX 
020C    89 DF                     MOV         DI,BX 
020E    16                        PUSH        SS 
020F    1F                        POP         DS 
0210    8D 76 E6                  LEA         SI,-0x1a[BP] 
0213    A5                        MOVSW       
0214    A5                        MOVSW       
0215    A5                        MOVSW       
0216    A4                        MOVSB       
0217    8E DA                     MOV         DS,DX 
0219    8A 07                     MOV         AL,byte ptr [BX] 
021B    84 C0                     TEST        AL,AL 
021D    76 04                     JBE         L$18 
021F    3C 04                     CMP         AL,0x04 
0221    76 B3                     JBE         L$16 
0223                          L$18:
0223    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0226    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0229    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
022C    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
022F    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
0232    C6 47 08 00               MOV         byte ptr 0x8[BX],0x00 
0236    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0239    89 F3                     MOV         BX,SI 
023B    E9 9D FE                  JMP         L$4 
023E                          L$19:
023E    8D 47 08                  LEA         AX,0x8[BX] 
0241    8C DA                     MOV         DX,DS 
0243    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
0248    C7 46 FE 00 00            MOV         word ptr -0x2[BP],0x0000 
024D    EB 03                     JMP         L$21 
024F                          L$20:
024F    FF 46 FE                  INC         word ptr -0x2[BP] 
0252                          L$21:
0252    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0255    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0258    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
025B    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
025E    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
0261    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0264    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
0267    73 65                     JAE         L$23 
0269    8D 47 08                  LEA         AX,0x8[BX] 
026C    BA 9C 00                  MOV         DX,0x009c 
026F    52                        PUSH        DX 
0270    BB 26 00                  MOV         BX,offset L$199 
0273    B9 00 00                  MOV         CX,Gif_DATA2 
0276    8C DA                     MOV         DX,DS 
0278    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
027D    89 C1                     MOV         CX,AX 
027F    8E DA                     MOV         DS,DX 
0281    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0284    BA 07 00                  MOV         DX,0x0007 
0287    F7 EA                     IMUL        DX 
0289    89 C6                     MOV         SI,AX 
028B    01 CE                     ADD         SI,CX 
028D    16                        PUSH        SS 
028E    07                        POP         ES 
028F    8D 7E EE                  LEA         DI,-0x12[BP] 
0292    A5                        MOVSW       
0293    A5                        MOVSW       
0294    A5                        MOVSW       
0295    A4                        MOVSB       
0296    8C D2                     MOV         DX,SS 
0298    8D 46 EE                  LEA         AX,-0x12[BP] 
029B    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtr() 
02A0    85 D2                     TEST        DX,DX 
02A2    75 04                     JNE         L$22 
02A4    85 C0                     TEST        AX,AX 
02A6    74 A7                     JE          L$20 
02A8                          L$22:
02A8    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
02AB    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
02AE    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
02B1    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
02B4    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
02B7    8B 4F 04                  MOV         CX,word ptr 0x4[BX] 
02BA    BB FF 00                  MOV         BX,0x00ff 
02BD    9A 00 00 00 00            CALL        memset_ 
02C2    8C D2                     MOV         DX,SS 
02C4    8D 46 EE                  LEA         AX,-0x12[BP] 
02C7    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
02CC    EB 81                     JMP         L$20 
02CE                          L$23:
02CE    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
02D1    89 F3                     MOV         BX,SI 
02D3    8A 87 22 64               MOV         AL,byte ptr 0x6422[BX] 
02D7    88 87 12 14               MOV         byte ptr 0x1412[BX],AL 
02DB    8A 87 21 64               MOV         AL,byte ptr 0x6421[BX] 
02DF    A8 80                     TEST        AL,0x80 
02E1    74 1D                     JE          L$24 
02E3    24 07                     AND         AL,0x07 
02E5    30 E4                     XOR         AH,AH 
02E7    89 C1                     MOV         CX,AX 
02E9    41                        INC         CX 
02EA    B8 01 00                  MOV         AX,0x0001 
02ED    D3 E0                     SHL         AX,CL 
02EF    89 87 10 14               MOV         word ptr 0x1410[BX],AX 
02F3    C6 47 0E 01               MOV         byte ptr 0xe[BX],0x01 
02F7    C7 87 24 64 00 00         MOV         word ptr 0x6424[BX],0x0000 
02FD    E9 F2 06                  JMP         L$79 
0300                          L$24:
0300    C6 47 0E 05               MOV         byte ptr 0xe[BX],0x05 
0304    E9 EB 06                  JMP         L$79 
0307                          L$25:
0307    B8 03 00                  MOV         AX,0x0003 
030A    50                        PUSH        AX 
030B    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
030E    05 26 64                  ADD         AX,0x6426 
0311    1E                        PUSH        DS 
0312    50                        PUSH        AX 
0313    8D 56 0A                  LEA         DX,0xa[BP] 
0316    16                        PUSH        SS 
0317    52                        PUSH        DX 
0318    8C D1                     MOV         CX,SS 
031A    8D 5E F6                  LEA         BX,-0xa[BP] 
031D    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
0320    8C DA                     MOV         DX,DS 
0322    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
0327    84 C0                     TEST        AL,AL 
0329    74 6F                     JE          L$27 
032B    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
032E    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0331    8B 87 24 64               MOV         AX,word ptr 0x6424[BX] 
0335    BA 03 00                  MOV         DX,0x0003 
0338    F7 E2                     MUL         DX 
033A    01 C3                     ADD         BX,AX 
033C    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
033F    8A 84 26 64               MOV         AL,byte ptr 0x6426[SI] 
0343    88 47 0F                  MOV         byte ptr 0xf[BX],AL 
0346    89 F3                     MOV         BX,SI 
0348    8B 87 24 64               MOV         AX,word ptr 0x6424[BX] 
034C    BA 03 00                  MOV         DX,0x0003 
034F    F7 E2                     MUL         DX 
0351    01 C3                     ADD         BX,AX 
0353    8A 84 27 64               MOV         AL,byte ptr 0x6427[SI] 
0357    88 47 10                  MOV         byte ptr 0x10[BX],AL 
035A    89 F3                     MOV         BX,SI 
035C    8B 87 24 64               MOV         AX,word ptr 0x6424[BX] 
0360    BA 03 00                  MOV         DX,0x0003 
0363    F7 E2                     MUL         DX 
0365    01 C3                     ADD         BX,AX 
0367    8A 84 28 64               MOV         AL,byte ptr 0x6428[SI] 
036B    88 47 11                  MOV         byte ptr 0x11[BX],AL 
036E    89 F3                     MOV         BX,SI 
0370    FF 87 24 64               INC         word ptr 0x6424[BX] 
0374    8B 87 24 64               MOV         AX,word ptr 0x6424[BX] 
0378    3B 87 10 14               CMP         AX,word ptr 0x1410[BX] 
037C    75 31                     JNE         L$30 
037E    89 C3                     MOV         BX,AX 
0380    89 F0                     MOV         AX,SI 
0382    8C DA                     MOV         DX,DS 
0384    0E                        PUSH        CS 
0385    E8 00 00                  CALL        void far GifDecoder::BuildPaletteLUT( int ) 
0388    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
038B    89 F3                     MOV         BX,SI 
038D    E9 70 FF                  JMP         L$24 
0390                          L$26:
0390    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0393    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0396    C6 47 0E 02               MOV         byte ptr 0xe[BX],0x02 
039A                          L$27:
039A    EB 13                     JMP         L$30 
039C                          L$28:
039C    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
039F    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
03A2    E9 85 FD                  JMP         L$10 
03A5                          L$29:
03A5    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
03A8    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
03AB    C6 47 0E 08               MOV         byte ptr 0xe[BX],0x08 
03AF                          L$30:
03AF    E9 40 06                  JMP         L$79 
03B2                          L$31:
03B2    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
03B5    8A 1F                     MOV         BL,byte ptr [BX] 
03B7    89 46 F6                  MOV         word ptr -0xa[BP],AX 
03BA    89 56 0A                  MOV         word ptr 0xa[BP],DX 
03BD    80 FB 3B                  CMP         BL,0x3b 
03C0    74 DA                     JE          L$28 
03C2    80 FB 2C                  CMP         BL,0x2c 
03C5    74 C9                     JE          L$26 
03C7    80 FB 21                  CMP         BL,0x21 
03CA    74 D9                     JE          L$29 
03CC    E9 06 FD                  JMP         L$3 
03CF                          L$32:
03CF    B8 09 00                  MOV         AX,0x0009 
03D2    50                        PUSH        AX 
03D3    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
03D6    05 2C 64                  ADD         AX,0x642c 
03D9    1E                        PUSH        DS 
03DA    50                        PUSH        AX 
03DB    8D 56 0A                  LEA         DX,0xa[BP] 
03DE    16                        PUSH        SS 
03DF    52                        PUSH        DX 
03E0    8C D1                     MOV         CX,SS 
03E2    8D 5E F6                  LEA         BX,-0xa[BP] 
03E5    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
03E8    8C DA                     MOV         DX,DS 
03EA    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
03EF    84 C0                     TEST        AL,AL 
03F1    74 BC                     JE          L$30 
03F3    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
03F6    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
03F9    83 BF 30 64 00            CMP         word ptr 0x6430[BX],0x0000 
03FE    75 03                     JNE         L$34 
0400                          L$33:
0400    E9 D2 FC                  JMP         L$3 
0403                          L$34:
0403    83 BF 32 64 00            CMP         word ptr 0x6432[BX],0x0000 
0408    74 F6                     JE          L$33 
040A    C7 87 DA 6B 01 00         MOV         word ptr 0x6bda[BX],0x0001 
0410    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0413    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0416                          L$35:
0416    8B 87 30 64               MOV         AX,word ptr 0x6430[BX] 
041A    31 D2                     XOR         DX,DX 
041C    F7 B7 DA 6B               DIV         word ptr 0x6bda[BX] 
0420    3D 80 02                  CMP         AX,0x0280 
0423    76 06                     JBE         L$36 
0425    FF 87 DA 6B               INC         word ptr 0x6bda[BX] 
0429    EB EB                     JMP         L$35 
042B                          L$36:
042B    C7 87 50 64 00 00         MOV         word ptr 0x6450[BX],0x0000 
0431    8B 87 50 64               MOV         AX,word ptr 0x6450[BX] 
0435    89 87 4E 64               MOV         word ptr 0x644e[BX],AX 
0439    C7 87 52 64 00 00         MOV         word ptr 0x6452[BX],0x0000 
043F    C7 87 D8 6B 00 00         MOV         word ptr 0x6bd8[BX],0x0000 
0445    C7 87 D4 6B 00 00         MOV         word ptr 0x6bd4[BX],0x0000 
044B    C7 87 DE 6B 00 00         MOV         word ptr 0x6bde[BX],0x0000 
0451    C7 87 DC 6B 00 00         MOV         word ptr 0x6bdc[BX],0x0000 
0457    C7 87 E2 6B 00 00         MOV         word ptr 0x6be2[BX],0x0000 
045D    C7 87 E4 6B 00 00         MOV         word ptr 0x6be4[BX],0x0000 
0463    83 BF 2C 64 00            CMP         word ptr 0x642c[BX],0x0000 
0468    75 1B                     JNE         L$37 
046A    83 BF 2E 64 00            CMP         word ptr 0x642e[BX],0x0000 
046F    75 14                     JNE         L$37 
0471    8B 87 30 64               MOV         AX,word ptr 0x6430[BX] 
0475    3B 87 1D 64               CMP         AX,word ptr 0x641d[BX] 
0479    75 0A                     JNE         L$37 
047B    8B 87 32 64               MOV         AX,word ptr 0x6432[BX] 
047F    3B 87 1F 64               CMP         AX,word ptr 0x641f[BX] 
0483    74 13                     JE          L$38 
0485                          L$37:
0485    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0488    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
048B    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
048E    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
0491    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
0494    C6 47 14 01               MOV         byte ptr 0x14[BX],0x01 
0498                          L$38:
0498    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
049B    8B 56 DA                  MOV         DX,word ptr -0x26[BP] 
049E    0E                        PUSH        CS 
049F    E8 00 00                  CALL        void far GifDecoder::BuildXScaleBuffer() 
04A2    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
04A5    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
04A8    F6 87 34 64 80            TEST        byte ptr 0x6434[BX],0x80 
04AD    74 20                     JE          L$39 
04AF    C6 47 0E 03               MOV         byte ptr 0xe[BX],0x03 
04B3    C7 87 24 64 00 00         MOV         word ptr 0x6424[BX],0x0000 
04B9    8A 8F 34 64               MOV         CL,byte ptr 0x6434[BX] 
04BD    80 E1 07                  AND         CL,0x07 
04C0    30 ED                     XOR         CH,CH 
04C2    41                        INC         CX 
04C3    B8 01 00                  MOV         AX,0x0001 
04C6    D3 E0                     SHL         AX,CL 
04C8    89 87 2A 64               MOV         word ptr 0x642a[BX],AX 
04CC    E9 23 05                  JMP         L$79 
04CF                          L$39:
04CF    C6 47 0E 04               MOV         byte ptr 0xe[BX],0x04 
04D3    E9 1C 05                  JMP         L$79 
04D6                          L$40:
04D6    B8 03 00                  MOV         AX,0x0003 
04D9    50                        PUSH        AX 
04DA    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
04DD    05 26 64                  ADD         AX,0x6426 
04E0    1E                        PUSH        DS 
04E1    50                        PUSH        AX 
04E2    8D 56 0A                  LEA         DX,0xa[BP] 
04E5    16                        PUSH        SS 
04E6    52                        PUSH        DX 
04E7    8C D1                     MOV         CX,SS 
04E9    8D 5E F6                  LEA         BX,-0xa[BP] 
04EC    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
04EF    8C DA                     MOV         DX,DS 
04F1    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
04F6    84 C0                     TEST        AL,AL 
04F8    74 65                     JE          L$41 
04FA    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
04FD    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0500    8B 87 24 64               MOV         AX,word ptr 0x6424[BX] 
0504    BA 03 00                  MOV         DX,0x0003 
0507    F7 E2                     MUL         DX 
0509    01 C3                     ADD         BX,AX 
050B    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
050E    8A 84 26 64               MOV         AL,byte ptr 0x6426[SI] 
0512    88 47 0F                  MOV         byte ptr 0xf[BX],AL 
0515    89 F3                     MOV         BX,SI 
0517    8B 87 24 64               MOV         AX,word ptr 0x6424[BX] 
051B    BA 03 00                  MOV         DX,0x0003 
051E    F7 E2                     MUL         DX 
0520    01 C3                     ADD         BX,AX 
0522    8A 84 27 64               MOV         AL,byte ptr 0x6427[SI] 
0526    88 47 10                  MOV         byte ptr 0x10[BX],AL 
0529    89 F3                     MOV         BX,SI 
052B    8B 87 24 64               MOV         AX,word ptr 0x6424[BX] 
052F    BA 03 00                  MOV         DX,0x0003 
0532    F7 E2                     MUL         DX 
0534    01 C3                     ADD         BX,AX 
0536    8A 84 28 64               MOV         AL,byte ptr 0x6428[SI] 
053A    88 47 11                  MOV         byte ptr 0x11[BX],AL 
053D    89 F3                     MOV         BX,SI 
053F    FF 87 24 64               INC         word ptr 0x6424[BX] 
0543    8B 87 24 64               MOV         AX,word ptr 0x6424[BX] 
0547    3B 87 2A 64               CMP         AX,word ptr 0x642a[BX] 
054B    75 12                     JNE         L$41 
054D    89 C3                     MOV         BX,AX 
054F    89 F0                     MOV         AX,SI 
0551    8C DA                     MOV         DX,DS 
0553    0E                        PUSH        CS 
0554    E8 00 00                  CALL        void far GifDecoder::BuildPaletteLUT( int ) 
0557    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
055A    89 F3                     MOV         BX,SI 
055C    E9 70 FF                  JMP         L$39 
055F                          L$41:
055F    E9 90 04                  JMP         L$79 
0562                          L$42:
0562    16                        PUSH        SS 
0563    1F                        POP         DS 
0564    8D 5E F6                  LEA         BX,-0xa[BP] 
0567    8D 76 0A                  LEA         SI,0xa[BP] 
056A    C4 3F                     LES         DI,dword ptr [BX] 
056C    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
056F    FF 07                     INC         word ptr [BX] 
0571    FF 0C                     DEC         word ptr [SI] 
0573    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0576    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0579    88 87 16 14               MOV         byte ptr 0x1416[BX],AL 
057D    C7 87 3E 64 00 00         MOV         word ptr 0x643e[BX],0x0000 
0583    8A 87 16 14               MOV         AL,byte ptr 0x1416[BX] 
0587    30 E4                     XOR         AH,AH 
0589    89 C1                     MOV         CX,AX 
058B    B8 01 00                  MOV         AX,0x0001 
058E    D3 E0                     SHL         AX,CL 
0590    89 87 3A 64               MOV         word ptr 0x643a[BX],AX 
0594    40                        INC         AX 
0595    89 87 3C 64               MOV         word ptr 0x643c[BX],AX 
0599    8A 87 16 14               MOV         AL,byte ptr 0x1416[BX] 
059D    30 E4                     XOR         AH,AH 
059F    40                        INC         AX 
05A0    89 87 38 64               MOV         word ptr 0x6438[BX],AX 
05A4    89 87 36 64               MOV         word ptr 0x6436[BX],AX 
05A8    89 C1                     MOV         CX,AX 
05AA    B8 01 00                  MOV         AX,0x0001 
05AD    D3 E0                     SHL         AX,CL 
05AF    89 87 44 64               MOV         word ptr 0x6444[BX],AX 
05B3    48                        DEC         AX 
05B4    89 87 46 64               MOV         word ptr 0x6446[BX],AX 
05B8    C7 87 48 64 00 00         MOV         word ptr 0x6448[BX],0x0000 
05BE    C6 87 4A 64 00            MOV         byte ptr 0x644a[BX],0x00 
05C3    C7 87 4C 64 00 00         MOV         word ptr 0x644c[BX],0x0000 
05C9    C7 87 40 64 FF FF         MOV         word ptr 0x6440[BX],0xffff 
05CF    C7 87 42 64 00 00         MOV         word ptr 0x6442[BX],0x0000 
05D5    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
05D8    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
05DB    EB 3D                     JMP         L$44 
05DD                          L$43:
05DD    89 C3                     MOV         BX,AX 
05DF    D1 E3                     SHL         BX,0x01 
05E1    D1 E3                     SHL         BX,0x01 
05E3    03 5E DC                  ADD         BX,word ptr -0x24[BP] 
05E6    8A 84 42 64               MOV         AL,byte ptr 0x6442[SI] 
05EA    88 87 17 14               MOV         byte ptr 0x1417[BX],AL 
05EE    89 F3                     MOV         BX,SI 
05F0    8B 9F 42 64               MOV         BX,word ptr 0x6442[BX] 
05F4    D1 E3                     SHL         BX,0x01 
05F6    D1 E3                     SHL         BX,0x01 
05F8    01 F3                     ADD         BX,SI 
05FA    C7 87 18 14 FF FF         MOV         word ptr 0x1418[BX],0xffff 
0600    89 F3                     MOV         BX,SI 
0602    8B 9F 42 64               MOV         BX,word ptr 0x6442[BX] 
0606    D1 E3                     SHL         BX,0x01 
0608    D1 E3                     SHL         BX,0x01 
060A    01 F3                     ADD         BX,SI 
060C    8A 84 42 64               MOV         AL,byte ptr 0x6442[SI] 
0610    88 87 1A 14               MOV         byte ptr 0x141a[BX],AL 
0614    89 F3                     MOV         BX,SI 
0616    FF 87 42 64               INC         word ptr 0x6442[BX] 
061A                          L$44:
061A    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
061D    8B 87 42 64               MOV         AX,word ptr 0x6442[BX] 
0621    3B 87 3A 64               CMP         AX,word ptr 0x643a[BX] 
0625    7C B6                     JL          L$43 
0627    8B 87 3A 64               MOV         AX,word ptr 0x643a[BX] 
062B    40                        INC         AX 
062C    40                        INC         AX 
062D    89 87 42 64               MOV         word ptr 0x6442[BX],AX 
0631                          L$45:
0631    C6 47 0E 06               MOV         byte ptr 0xe[BX],0x06 
0635    E9 BA 03                  JMP         L$79 
0638                          L$46:
0638    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
063B    8A 1F                     MOV         BL,byte ptr [BX] 
063D    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0640    89 56 0A                  MOV         word ptr 0xa[BP],DX 
0643    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0646    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
0649    88 9C 35 64               MOV         byte ptr 0x6435[SI],BL 
064D    89 F3                     MOV         BX,SI 
064F    80 BF 35 64 00            CMP         byte ptr 0x6435[BX],0x00 
0654    75 07                     JNE         L$47 
0656    C6 47 0E 05               MOV         byte ptr 0xe[BX],0x05 
065A    E9 CD FA                  JMP         L$10 
065D                          L$47:
065D    C6 47 0E 07               MOV         byte ptr 0xe[BX],0x07 
0661    E9 8E 03                  JMP         L$79 
0664                          L$48:
0664    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0667    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
066A    80 BF 35 64 00            CMP         byte ptr 0x6435[BX],0x00 
066F    74 30                     JE          L$49 
0671    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
0675    74 2A                     JE          L$49 
0677    FE 8F 35 64               DEC         byte ptr 0x6435[BX] 
067B    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
067E    FF 4E 0A                  DEC         word ptr 0xa[BP] 
0681    FF 46 F6                  INC         word ptr -0xa[BP] 
0684    8A 07                     MOV         AL,byte ptr [BX] 
0686    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0689    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
068C    83 BF 4C 64 08            CMP         word ptr 0x644c[BX],0x0008 
0691    7D 11                     JGE         L$50 
0693    30 E4                     XOR         AH,AH 
0695    8A 8F 4C 64               MOV         CL,byte ptr 0x644c[BX] 
0699    D3 E0                     SHL         AX,CL 
069B    09 87 48 64               OR          word ptr 0x6448[BX],AX 
069F    EB 20                     JMP         L$51 
06A1                          L$49:
06A1    E9 D2 02                  JMP         L$72 
06A4                          L$50:
06A4    88 C2                     MOV         DL,AL 
06A6    30 F6                     XOR         DH,DH 
06A8    8A 8F 4C 64               MOV         CL,byte ptr 0x644c[BX] 
06AC    D3 E2                     SHL         DX,CL 
06AE    09 97 48 64               OR          word ptr 0x6448[BX],DX 
06B2    B9 10 00                  MOV         CX,0x0010 
06B5    2B 8F 4C 64               SUB         CX,word ptr 0x644c[BX] 
06B9    30 E4                     XOR         AH,AH 
06BB    D3 F8                     SAR         AX,CL 
06BD    08 87 4A 64               OR          byte ptr 0x644a[BX],AL 
06C1                          L$51:
06C1    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
06C4    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
06C7    83 87 4C 64 08            ADD         word ptr 0x644c[BX],0x0008 
06CC                          L$52:
06CC    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
06CF    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
06D2    8B 87 4C 64               MOV         AX,word ptr 0x644c[BX] 
06D6    3B 87 36 64               CMP         AX,word ptr 0x6436[BX] 
06DA    7C 88                     JL          L$48 
06DC    8B 9F 48 64               MOV         BX,word ptr 0x6448[BX] 
06E0    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
06E3    23 9C 46 64               AND         BX,word ptr 0x6446[SI] 
06E7    89 D8                     MOV         AX,BX 
06E9    B9 10 00                  MOV         CX,0x0010 
06EC    2B 8C 36 64               SUB         CX,word ptr 0x6436[SI] 
06F0    8A 94 4A 64               MOV         DL,byte ptr 0x644a[SI] 
06F4    30 F6                     XOR         DH,DH 
06F6    89 D6                     MOV         SI,DX 
06F8    D3 E6                     SHL         SI,CL 
06FA    8B 7E DC                  MOV         DI,word ptr -0x24[BP] 
06FD    8B 95 48 64               MOV         DX,word ptr 0x6448[DI] 
0701    8A 8D 36 64               MOV         CL,byte ptr 0x6436[DI] 
0705    D3 EA                     SHR         DX,CL 
0707    09 F2                     OR          DX,SI 
0709    89 FE                     MOV         SI,DI 
070B    89 94 48 64               MOV         word ptr 0x6448[SI],DX 
070F    8A 94 4A 64               MOV         DL,byte ptr 0x644a[SI] 
0713    30 F6                     XOR         DH,DH 
0715    8A 8C 36 64               MOV         CL,byte ptr 0x6436[SI] 
0719    D3 FA                     SAR         DX,CL 
071B    88 94 4A 64               MOV         byte ptr 0x644a[SI],DL 
071F    8B 94 36 64               MOV         DX,word ptr 0x6436[SI] 
0723    29 94 4C 64               SUB         word ptr 0x644c[SI],DX 
0727    3B 9C 3A 64               CMP         BX,word ptr 0x643a[SI] 
072B    75 2D                     JNE         L$53 
072D    89 FB                     MOV         BX,DI 
072F    8B 87 38 64               MOV         AX,word ptr 0x6438[BX] 
0733    89 87 36 64               MOV         word ptr 0x6436[BX],AX 
0737    89 C1                     MOV         CX,AX 
0739    B8 01 00                  MOV         AX,0x0001 
073C    D3 E0                     SHL         AX,CL 
073E    89 87 44 64               MOV         word ptr 0x6444[BX],AX 
0742    48                        DEC         AX 
0743    89 87 46 64               MOV         word ptr 0x6446[BX],AX 
0747    8B 87 3A 64               MOV         AX,word ptr 0x643a[BX] 
074B    40                        INC         AX 
074C    40                        INC         AX 
074D    89 87 42 64               MOV         word ptr 0x6442[BX],AX 
0751    C7 87 40 64 FF FF         MOV         word ptr 0x6440[BX],0xffff 
0757    E9 72 FF                  JMP         L$52 
075A                          L$53:
075A    3B 9C 3C 64               CMP         BX,word ptr 0x643c[SI] 
075E    75 03                     JNE         L$55 
0760                          L$54:
0760    E9 69 FF                  JMP         L$52 
0763                          L$55:
0763    81 FB 00 10               CMP         BX,0x1000 
0767    7C 05                     JL          L$56 
0769    89 FB                     MOV         BX,DI 
076B    E9 6D F9                  JMP         L$4 
076E                          L$56:
076E    83 BC 40 64 00            CMP         word ptr 0x6440[SI],0x0000 
0773    7D 69                     JGE         L$59 
0775    3B 9C 3A 64               CMP         BX,word ptr 0x643a[SI] 
0779    7D 63                     JGE         L$59 
077B    89 9C 40 64               MOV         word ptr 0x6440[SI],BX 
077F    89 FB                     MOV         BX,DI 
0781    8B 97 DA 6B               MOV         DX,word ptr 0x6bda[BX] 
0785    4A                        DEC         DX 
0786    3B 97 DC 6B               CMP         DX,word ptr 0x6bdc[BX] 
078A    75 1B                     JNE         L$57 
078C    8B 9F D4 6B               MOV         BX,word ptr 0x6bd4[BX] 
0790    8D 57 01                  LEA         DX,0x1[BX] 
0793    89 94 D4 6B               MOV         word ptr 0x6bd4[SI],DX 
0797    01 FB                     ADD         BX,DI 
0799    88 87 54 64               MOV         byte ptr 0x6454[BX],AL 
079D    89 FB                     MOV         BX,DI 
079F    C7 87 DC 6B 00 00         MOV         word ptr 0x6bdc[BX],0x0000 
07A5    EB 04                     JMP         L$58 
07A7                          L$57:
07A7    FF 87 DC 6B               INC         word ptr 0x6bdc[BX] 
07AB                          L$58:
07AB    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
07AE    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
07B1    FF 87 DE 6B               INC         word ptr 0x6bde[BX] 
07B5    8B 87 DE 6B               MOV         AX,word ptr 0x6bde[BX] 
07B9    3B 87 30 64               CMP         AX,word ptr 0x6430[BX] 
07BD    75 A1                     JNE         L$54 
07BF    89 D8                     MOV         AX,BX 
07C1    8C DA                     MOV         DX,DS 
07C3    0E                        PUSH        CS 
07C4    E8 00 00                  CALL        void far GifDecoder::ProcessLineBuffer() 
07C7    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
07CA    C7 87 D4 6B 00 00         MOV         word ptr 0x6bd4[BX],0x0000 
07D0    C7 87 DE 6B 00 00         MOV         word ptr 0x6bde[BX],0x0000 
07D6    C7 87 DC 6B 00 00         MOV         word ptr 0x6bdc[BX],0x0000 
07DC    EB 82                     JMP         L$54 
07DE                          L$59:
07DE    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
07E1    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
07E4    83 BF 40 64 FF            CMP         word ptr 0x6440[BX],0xffff 
07E9    7E 19                     JLE         L$61 
07EB    81 BF 42 64 00 10         CMP         word ptr 0x6442[BX],0x1000 
07F1    7D 11                     JGE         L$61 
07F3    3B 87 42 64               CMP         AX,word ptr 0x6442[BX] 
07F7    7E 03                     JLE         L$60 
07F9    E9 DF F8                  JMP         L$4 
07FC                          L$60:
07FC    75 09                     JNE         L$62 
07FE    8B 97 40 64               MOV         DX,word ptr 0x6440[BX] 
0802    EB 05                     JMP         L$63 
0804                          L$61:
0804    E9 83 00                  JMP         L$64 
0807                          L$62:
0807    89 C2                     MOV         DX,AX 
0809                          L$63:
0809    D1 E2                     SHL         DX,0x01 
080B    D1 E2                     SHL         DX,0x01 
080D    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0810    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0813    01 D3                     ADD         BX,DX 
0815    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
0818    8B 94 42 64               MOV         DX,word ptr 0x6442[SI] 
081C    D1 E2                     SHL         DX,0x01 
081E    D1 E2                     SHL         DX,0x01 
0820    01 D6                     ADD         SI,DX 
0822    8A 97 1A 14               MOV         DL,byte ptr 0x141a[BX] 
0826    88 94 17 14               MOV         byte ptr 0x1417[SI],DL 
082A    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
082D    8B 9F 42 64               MOV         BX,word ptr 0x6442[BX] 
0831    D1 E3                     SHL         BX,0x01 
0833    D1 E3                     SHL         BX,0x01 
0835    03 5E DC                  ADD         BX,word ptr -0x24[BP] 
0838    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
083B    8B 94 40 64               MOV         DX,word ptr 0x6440[SI] 
083F    89 97 18 14               MOV         word ptr 0x1418[BX],DX 
0843    89 F3                     MOV         BX,SI 
0845    8B 9F 40 64               MOV         BX,word ptr 0x6440[BX] 
0849    D1 E3                     SHL         BX,0x01 
084B    D1 E3                     SHL         BX,0x01 
084D    01 F3                     ADD         BX,SI 
084F    8B 94 42 64               MOV         DX,word ptr 0x6442[SI] 
0853    D1 E2                     SHL         DX,0x01 
0855    D1 E2                     SHL         DX,0x01 
0857    01 D6                     ADD         SI,DX 
0859    8A 97 1A 14               MOV         DL,byte ptr 0x141a[BX] 
085D    88 94 1A 14               MOV         byte ptr 0x141a[SI],DL 
0861    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0864    FF 87 42 64               INC         word ptr 0x6442[BX] 
0868    8B 97 42 64               MOV         DX,word ptr 0x6442[BX] 
086C    3B 97 44 64               CMP         DX,word ptr 0x6444[BX] 
0870    75 18                     JNE         L$64 
0872    83 BF 36 64 0C            CMP         word ptr 0x6436[BX],0x000c 
0877    7D 11                     JGE         L$64 
0879    FF 87 36 64               INC         word ptr 0x6436[BX] 
087D    D1 A7 44 64               SHL         word ptr 0x6444[BX],0x01 
0881    8B 97 44 64               MOV         DX,word ptr 0x6444[BX] 
0885    4A                        DEC         DX 
0886    89 97 46 64               MOV         word ptr 0x6446[BX],DX 
088A                          L$64:
088A    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
088D    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0890    89 87 40 64               MOV         word ptr 0x6440[BX],AX 
0894    31 C9                     XOR         CX,CX 
0896                          L$65:
0896    89 87 3E 64               MOV         word ptr 0x643e[BX],AX 
089A    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
089D    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
08A0    83 BF 3E 64 FF            CMP         word ptr 0x643e[BX],0xffff 
08A5    74 4D                     JE          L$67 
08A7    81 F9 00 10               CMP         CX,0x1000 
08AB    7C 10                     JL          L$66 
08AD    B8 00 00                  MOV         AX,Gif_DATA2 
08B0    50                        PUSH        AX 
08B1    B8 88 00                  MOV         AX,offset L$200 
08B4    50                        PUSH        AX 
08B5    9A 00 00 00 00            CALL        void far Platform::FatalError( char const far *, ... ) 
08BA    83 C4 04                  ADD         SP,0x0004 
08BD                          L$66:
08BD    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
08C0    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
08C3    8B 87 3E 64               MOV         AX,word ptr 0x643e[BX] 
08C7    D1 E0                     SHL         AX,0x01 
08C9    D1 E0                     SHL         AX,0x01 
08CB    89 DE                     MOV         SI,BX 
08CD    01 C6                     ADD         SI,AX 
08CF    89 CB                     MOV         BX,CX 
08D1    41                        INC         CX 
08D2    03 5E DC                  ADD         BX,word ptr -0x24[BP] 
08D5    8A 84 17 14               MOV         AL,byte ptr 0x1417[SI] 
08D9    88 87 17 54               MOV         byte ptr 0x5417[BX],AL 
08DD    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
08E0    8B 9F 3E 64               MOV         BX,word ptr 0x643e[BX] 
08E4    D1 E3                     SHL         BX,0x01 
08E6    D1 E3                     SHL         BX,0x01 
08E8    03 5E DC                  ADD         BX,word ptr -0x24[BP] 
08EB    8B 87 18 14               MOV         AX,word ptr 0x1418[BX] 
08EF    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
08F2    EB A2                     JMP         L$65 
08F4                          L$67:
08F4    8B 7E DC                  MOV         DI,word ptr -0x24[BP] 
08F7                          L$68:
08F7    85 C9                     TEST        CX,CX 
08F9    74 6C                     JE          L$71 
08FB    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
08FE    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0901    8B 87 DA 6B               MOV         AX,word ptr 0x6bda[BX] 
0905    48                        DEC         AX 
0906    3B 87 DC 6B               CMP         AX,word ptr 0x6bdc[BX] 
090A    75 23                     JNE         L$69 
090C    89 DE                     MOV         SI,BX 
090E    01 CE                     ADD         SI,CX 
0910    8B 9F D4 6B               MOV         BX,word ptr 0x6bd4[BX] 
0914    8D 47 01                  LEA         AX,0x1[BX] 
0917    89 85 D4 6B               MOV         word ptr 0x6bd4[DI],AX 
091B    01 FB                     ADD         BX,DI 
091D    8A 84 16 54               MOV         AL,byte ptr 0x5416[SI] 
0921    88 87 54 64               MOV         byte ptr 0x6454[BX],AL 
0925    89 FB                     MOV         BX,DI 
0927    C7 87 DC 6B 00 00         MOV         word ptr 0x6bdc[BX],0x0000 
092D    EB 04                     JMP         L$70 
092F                          L$69:
092F    FF 87 DC 6B               INC         word ptr 0x6bdc[BX] 
0933                          L$70:
0933    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0936    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0939    FF 87 DE 6B               INC         word ptr 0x6bde[BX] 
093D    49                        DEC         CX 
093E    8B 87 DE 6B               MOV         AX,word ptr 0x6bde[BX] 
0942    3B 87 30 64               CMP         AX,word ptr 0x6430[BX] 
0946    75 AF                     JNE         L$68 
0948    89 D8                     MOV         AX,BX 
094A    8C DA                     MOV         DX,DS 
094C    0E                        PUSH        CS 
094D    E8 00 00                  CALL        void far GifDecoder::ProcessLineBuffer() 
0950    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0953    C7 87 D4 6B 00 00         MOV         word ptr 0x6bd4[BX],0x0000 
0959    C7 87 DE 6B 00 00         MOV         word ptr 0x6bde[BX],0x0000 
095F    C7 87 DC 6B 00 00         MOV         word ptr 0x6bdc[BX],0x0000 
0965    EB 90                     JMP         L$68 
0967                          L$71:
0967    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
096A    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
096D    80 7F 08 01               CMP         byte ptr 0x8[BX],0x01 
0971    75 50                     JNE         L$75 
0973    E9 56 FD                  JMP         L$52 
0976                          L$72:
0976    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0979    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
097C    80 BF 35 64 00            CMP         byte ptr 0x6435[BX],0x00 
0981    75 6F                     JNE         L$79 
0983    E9 AB FC                  JMP         L$45 
0986                          L$73:
0986    B8 02 00                  MOV         AX,0x0002 
0989    50                        PUSH        AX 
098A    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
098D    05 E6 6B                  ADD         AX,0x6be6 
0990    1E                        PUSH        DS 
0991    50                        PUSH        AX 
0992    8D 56 0A                  LEA         DX,0xa[BP] 
0995    16                        PUSH        SS 
0996    52                        PUSH        DX 
0997    8C D1                     MOV         CX,SS 
0999    8D 5E F6                  LEA         BX,-0xa[BP] 
099C    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
099F    8C DA                     MOV         DX,DS 
09A1    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
09A6    84 C0                     TEST        AL,AL 
09A8    74 48                     JE          L$79 
09AA    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
09AD    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
09B0    80 BF E6 6B F9            CMP         byte ptr 0x6be6[BX],0xf9 
09B5    75 06                     JNE         L$74 
09B7    C6 47 0E 0C               MOV         byte ptr 0xe[BX],0x0c 
09BB    EB 35                     JMP         L$79 
09BD                          L$74:
09BD    C6 47 0E 09               MOV         byte ptr 0xe[BX],0x09 
09C1    EB 2F                     JMP         L$79 
09C3                          L$75:
09C3    E9 02 01                  JMP         L$86 
09C6                          L$76:
09C6    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
09C9    8A 87 E7 6B               MOV         AL,byte ptr 0x6be7[BX] 
09CD                          L$77:
09CD    30 E4                     XOR         AH,AH 
09CF    50                        PUSH        AX 
09D0    8D 56 0A                  LEA         DX,0xa[BP] 
09D3    16                        PUSH        SS 
09D4    52                        PUSH        DX 
09D5    8C D1                     MOV         CX,SS 
09D7    8D 5E F6                  LEA         BX,-0xa[BP] 
09DA    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
09DD    8C DA                     MOV         DX,DS 
09DF    9A 00 00 00 00            CALL        bool far ImageDecoder::SkipBytes( char unsigned far * far *, int unsigned far &, int unsigned ) 
09E4    84 C0                     TEST        AL,AL 
09E6    74 0A                     JE          L$79 
09E8                          L$78:
09E8    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
09EB    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
09EE    C6 47 0E 0A               MOV         byte ptr 0xe[BX],0x0a 
09F2                          L$79:
09F2    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
09F5    85 C0                     TEST        AX,AX 
09F7    77 02                     JA          L$80 
09F9    EB C8                     JMP         L$75 
09FB                          L$80:
09FB    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
09FE    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0A01    8A 5F 0E                  MOV         BL,byte ptr 0xe[BX] 
0A04    80 FB 0C                  CMP         BL,0x0c 
0A07    77 E9                     JA          L$79 
0A09    30 FF                     XOR         BH,BH 
0A0B    D1 E3                     SHL         BX,0x01 
0A0D    89 C2                     MOV         DX,AX 
0A0F    4A                        DEC         DX 
0A10    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0A13    40                        INC         AX 
0A14    2E FF A7 42 00            JMP         word ptr CS:L$1[BX] 
0A19                          L$81:
0A19    B8 04 00                  MOV         AX,0x0004 
0A1C    50                        PUSH        AX 
0A1D    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
0A20    05 E9 6B                  ADD         AX,0x6be9 
0A23    1E                        PUSH        DS 
0A24    50                        PUSH        AX 
0A25    8D 56 0A                  LEA         DX,0xa[BP] 
0A28    16                        PUSH        SS 
0A29    52                        PUSH        DX 
0A2A    8C D1                     MOV         CX,SS 
0A2C    8D 5E F6                  LEA         BX,-0xa[BP] 
0A2F    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
0A32    8C DA                     MOV         DX,DS 
0A34    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
0A39    84 C0                     TEST        AL,AL 
0A3B    74 B5                     JE          L$79 
0A3D    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0A40    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0A43    F6 87 E9 6B 01            TEST        byte ptr 0x6be9[BX],0x01 
0A48    74 9E                     JE          L$78 
0A4A    8A 87 EC 6B               MOV         AL,byte ptr 0x6bec[BX] 
0A4E    30 E4                     XOR         AH,AH 
0A50    89 87 14 14               MOV         word ptr 0x1414[BX],AX 
0A54    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0A57    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
0A5A    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
0A5D    C6 47 14 01               MOV         byte ptr 0x14[BX],0x01 
0A61    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0A64    89 F3                     MOV         BX,SI 
0A66    89 F0                     MOV         AX,SI 
0A68    03 87 14 14               ADD         AX,word ptr 0x1414[BX] 
0A6C    89 C3                     MOV         BX,AX 
0A6E    C6 87 0F 03 FF            MOV         byte ptr 0x30f[BX],0xff 
0A73    31 C0                     XOR         AX,AX 
0A75    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0A78                          L$82:
0A78    88 C6                     MOV         DH,AL 
0A7A    30 D2                     XOR         DL,DL 
0A7C    03 56 DC                  ADD         DX,word ptr -0x24[BP] 
0A7F    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0A82    8B 9F 14 14               MOV         BX,word ptr 0x1414[BX] 
0A86    01 D3                     ADD         BX,DX 
0A88    C6 87 0F 04 FF            MOV         byte ptr 0x40f[BX],0xff 
0A8D    40                        INC         AX 
0A8E    3D 10 00                  CMP         AX,0x0010 
0A91    7C E5                     JL          L$82 
0A93    E9 52 FF                  JMP         L$78 
0A96                          L$83:
0A96    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
0A99    8A 1F                     MOV         BL,byte ptr [BX] 
0A9B    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0A9E    89 56 0A                  MOV         word ptr 0xa[BP],DX 
0AA1    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0AA4    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
0AA7    88 9C E8 6B               MOV         byte ptr 0x6be8[SI],BL 
0AAB    89 F3                     MOV         BX,SI 
0AAD    80 BF E8 6B 00            CMP         byte ptr 0x6be8[BX],0x00 
0AB2    77 03                     JA          L$84 
0AB4    E9 49 F8                  JMP         L$24 
0AB7                          L$84:
0AB7    C6 47 0E 0B               MOV         byte ptr 0xe[BX],0x0b 
0ABB    E9 34 FF                  JMP         L$79 
0ABE                          L$85:
0ABE    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0AC1    8A 87 E8 6B               MOV         AL,byte ptr 0x6be8[BX] 
0AC5    E9 05 FF                  JMP         L$77 
0AC8                          L$86:
0AC8    89 EC                     MOV         SP,BP 
0ACA    5D                        POP         BP 
0ACB    5F                        POP         DI 
0ACC    5E                        POP         SI 
0ACD    CA 02 00                  RETF        0x0002 

Routine Size: 2676 bytes,    Routine Base: Gif_TEXT + 005C

0AD0                          void far GifDecoder::ClearDictionary():
0AD0    53                        PUSH        BX 
0AD1    89 C3                     MOV         BX,AX 
0AD3    8E DA                     MOV         DS,DX 
0AD5    8B 87 3A 64               MOV         AX,word ptr 0x643a[BX] 
0AD9    40                        INC         AX 
0ADA    40                        INC         AX 
0ADB    89 87 42 64               MOV         word ptr 0x6442[BX],AX 
0ADF    5B                        POP         BX 
0AE0    CB                        RETF        

Routine Size: 17 bytes,    Routine Base: Gif_TEXT + 0AD0

0AE1                          void far GifDecoder::BuildXScaleBuffer():
0AE1    53                        PUSH        BX 
0AE2    56                        PUSH        SI 
0AE3    57                        PUSH        DI 
0AE4    55                        PUSH        BP 
0AE5    89 E5                     MOV         BP,SP 
0AE7    50                        PUSH        AX 
0AE8    50                        PUSH        AX 
0AE9    89 C3                     MOV         BX,AX 
0AEB    8E DA                     MOV         DS,DX 
0AED    8B 87 30 64               MOV         AX,word ptr 0x6430[BX] 
0AF1    31 D2                     XOR         DX,DX 
0AF3    F7 B7 DA 6B               DIV         word ptr 0x6bda[BX] 
0AF7    89 87 D6 6B               MOV         word ptr 0x6bd6[BX],AX 
0AFB    C7 87 E0 6B 00 00         MOV         word ptr 0x6be0[BX],0x0000 
0B01    83 BF D6 6B 00            CMP         word ptr 0x6bd6[BX],0x0000 
0B06    7F 06                     JG          L$87 
0B08    C7 87 D6 6B 01 00         MOV         word ptr 0x6bd6[BX],0x0001 
0B0E                          L$87:
0B0E    C4 77 04                  LES         SI,dword ptr 0x4[BX] 
0B11    26 8B 04                  MOV         AX,word ptr ES:[SI] 
0B14    3B 87 D6 6B               CMP         AX,word ptr 0x6bd6[BX] 
0B18    74 48                     JE          L$92 
0B1A    3D 80 02                  CMP         AX,0x0280 
0B1D    77 43                     JA          L$92 
0B1F    8B 87 D6 6B               MOV         AX,word ptr 0x6bd6[BX] 
0B23    D1 E0                     SHL         AX,0x01 
0B25    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0B28    26 8B 04                  MOV         AX,word ptr ES:[SI] 
0B2B    D1 E0                     SHL         AX,0x01 
0B2D    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0B30    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0B33    26 2B 04                  SUB         AX,word ptr ES:[SI] 
0B36    31 F6                     XOR         SI,SI 
0B38    31 D2                     XOR         DX,DX 
0B3A    EB 04                     JMP         L$89 
0B3C                          L$88:
0B3C    03 46 FE                  ADD         AX,word ptr -0x2[BP] 
0B3F    42                        INC         DX 
0B40                          L$89:
0B40    C4 7F 04                  LES         DI,dword ptr 0x4[BX] 
0B43    26 3B 15                  CMP         DX,word ptr ES:[DI] 
0B46    73 14                     JAE         L$91 
0B48    89 D7                     MOV         DI,DX 
0B4A    D1 E7                     SHL         DI,0x01 
0B4C    01 DF                     ADD         DI,BX 
0B4E    89 B5 D4 66               MOV         word ptr 0x66d4[DI],SI 
0B52                          L$90:
0B52    85 C0                     TEST        AX,AX 
0B54    7E E6                     JLE         L$88 
0B56    46                        INC         SI 
0B57    2B 46 FC                  SUB         AX,word ptr -0x4[BP] 
0B5A    EB F6                     JMP         L$90 
0B5C                          L$91:
0B5C    C7 87 E0 6B 01 00         MOV         word ptr 0x6be0[BX],0x0001 
0B62                          L$92:
0B62    89 EC                     MOV         SP,BP 
0B64    5D                        POP         BP 
0B65    5F                        POP         DI 
0B66    5E                        POP         SI 
0B67    5B                        POP         BX 
0B68    CB                        RETF        

Routine Size: 136 bytes,    Routine Base: Gif_TEXT + 0AE1

0B69                          void far GifDecoder::BuildPaletteLUT( int ):
0B69    51                        PUSH        CX 
0B6A    56                        PUSH        SI 
0B6B    57                        PUSH        DI 
0B6C    55                        PUSH        BP 
0B6D    89 E5                     MOV         BP,SP 
0B6F    83 EC 08                  SUB         SP,0x0008 
0B72    89 C6                     MOV         SI,AX 
0B74    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0B77    89 5E FC                  MOV         word ptr -0x4[BP],BX 
0B7A    8E DA                     MOV         DS,DX 
0B7C    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
0B7F    80 7F 06 08               CMP         byte ptr 0x6[BX],0x08 
0B83    75 6C                     JNE         L$95 
0B85    31 FF                     XOR         DI,DI 
0B87    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
0B8A    EB 51                     JMP         L$94 
0B8C                          L$93:
0B8C    89 F8                     MOV         AX,DI 
0B8E    BB 03 00                  MOV         BX,0x0003 
0B91    F7 EB                     IMUL        BX 
0B93    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0B96    89 F3                     MOV         BX,SI 
0B98    01 C3                     ADD         BX,AX 
0B9A    8A 47 10                  MOV         AL,byte ptr 0x10[BX] 
0B9D    24 E0                     AND         AL,0xe0 
0B9F    30 E4                     XOR         AH,AH 
0BA1    B1 03                     MOV         CL,0x03 
0BA3    D3 F8                     SAR         AX,CL 
0BA5    89 C1                     MOV         CX,AX 
0BA7    8A 47 0F                  MOV         AL,byte ptr 0xf[BX] 
0BAA    24 E0                     AND         AL,0xe0 
0BAC    30 E4                     XOR         AH,AH 
0BAE    09 C8                     OR          AX,CX 
0BB0    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0BB3    8A 47 11                  MOV         AL,byte ptr 0x11[BX] 
0BB6    24 C0                     AND         AL,0xc0 
0BB8    30 E4                     XOR         AH,AH 
0BBA    B1 06                     MOV         CL,0x06 
0BBC    D3 F8                     SAR         AX,CL 
0BBE    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0BC1    09 C2                     OR          DX,AX 
0BC3    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0BC8    C5 4F 0C                  LDS         CX,dword ptr 0xc[BX] 
0BCB    89 CB                     MOV         BX,CX 
0BCD    01 D3                     ADD         BX,DX 
0BCF    89 F2                     MOV         DX,SI 
0BD1    01 FA                     ADD         DX,DI 
0BD3    8A 07                     MOV         AL,byte ptr [BX] 
0BD5    89 D3                     MOV         BX,DX 
0BD7    26 88 87 0F 03            MOV         byte ptr ES:0x30f[BX],AL 
0BDC    47                        INC         DI 
0BDD                          L$94:
0BDD    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0BE0    39 C7                     CMP         DI,AX 
0BE2    7C A8                     JL          L$93 
0BE4    89 C3                     MOV         BX,AX 
0BE6    89 F0                     MOV         AX,SI 
0BE8    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0BEB    0E                        PUSH        CS 
0BEC    E8 00 00                  CALL        void far GifDecoder::BuildColourDitherLUT( int ) 
0BEF    EB 4B                     JMP         L$98 
0BF1                          L$95:
0BF1    31 FF                     XOR         DI,DI 
0BF3    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0BF6    EB 3F                     JMP         L$97 
0BF8                          L$96:
0BF8    89 F8                     MOV         AX,DI 
0BFA    BB 03 00                  MOV         BX,0x0003 
0BFD    F7 EB                     IMUL        BX 
0BFF    89 F3                     MOV         BX,SI 
0C01    01 C3                     ADD         BX,AX 
0C03    8A 47 0F                  MOV         AL,byte ptr 0xf[BX] 
0C06    8A 57 10                  MOV         DL,byte ptr 0x10[BX] 
0C09    8A 67 11                  MOV         AH,byte ptr 0x11[BX] 
0C0C    88 66 FE                  MOV         byte ptr -0x2[BP],AH 
0C0F    30 E4                     XOR         AH,AH 
0C11    89 C1                     MOV         CX,AX 
0C13    D1 E1                     SHL         CX,0x01 
0C15    88 D3                     MOV         BL,DL 
0C17    30 FF                     XOR         BH,BH 
0C19    89 D8                     MOV         AX,BX 
0C1B    D1 E0                     SHL         AX,0x01 
0C1D    D1 E0                     SHL         AX,0x01 
0C1F    01 C8                     ADD         AX,CX 
0C21    01 C3                     ADD         BX,AX 
0C23    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0C26    30 E4                     XOR         AH,AH 
0C28    01 D8                     ADD         AX,BX 
0C2A    B1 03                     MOV         CL,0x03 
0C2C    D3 E8                     SHR         AX,CL 
0C2E    89 F3                     MOV         BX,SI 
0C30    01 FB                     ADD         BX,DI 
0C32    88 87 0F 03               MOV         byte ptr 0x30f[BX],AL 
0C36    47                        INC         DI 
0C37                          L$97:
0C37    3B 7E FC                  CMP         DI,word ptr -0x4[BP] 
0C3A    7C BC                     JL          L$96 
0C3C                          L$98:
0C3C    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0C3F    8B 84 14 14               MOV         AX,word ptr 0x1414[SI] 
0C43    85 C0                     TEST        AX,AX 
0C45    7C 25                     JL          L$100 
0C47    89 C3                     MOV         BX,AX 
0C49    01 F3                     ADD         BX,SI 
0C4B    C6 87 0F 03 FF            MOV         byte ptr 0x30f[BX],0xff 
0C50    31 DB                     XOR         BX,BX 
0C52    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0C55                          L$99:
0C55    88 DC                     MOV         AH,BL 
0C57    30 C0                     XOR         AL,AL 
0C59    01 F0                     ADD         AX,SI 
0C5B    8B BC 14 14               MOV         DI,word ptr 0x1414[SI] 
0C5F    01 C7                     ADD         DI,AX 
0C61    C6 85 0F 04 FF            MOV         byte ptr 0x40f[DI],0xff 
0C66    43                        INC         BX 
0C67    83 FB 10                  CMP         BX,0x0010 
0C6A    7C E9                     JL          L$99 
0C6C                          L$100:
0C6C    89 EC                     MOV         SP,BP 
0C6E    5D                        POP         BP 
0C6F    5F                        POP         DI 
0C70    5E                        POP         SI 
0C71    59                        POP         CX 
0C72    CB                        RETF        

Routine Size: 266 bytes,    Routine Base: Gif_TEXT + 0B69

0C73                          void far GifDecoder::BuildColourDitherLUT( int ):
0C73    51                        PUSH        CX 
0C74    56                        PUSH        SI 
0C75    57                        PUSH        DI 
0C76    55                        PUSH        BP 
0C77    89 E5                     MOV         BP,SP 
0C79    83 EC 0A                  SUB         SP,0x000a 
0C7C    50                        PUSH        AX 
0C7D    8E DA                     MOV         DS,DX 
0C7F    89 5E FC                  MOV         word ptr -0x4[BP],BX 
0C82    36 C4 1E 00 00            LES         BX,dword ptr SS:VideoDriver far * far Platform::video 
0C87    26 8B 47 0C               MOV         AX,word ptr ES:0xc[BX] 
0C8B    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0C8E    26 8B 47 0E               MOV         AX,word ptr ES:0xe[BX] 
0C92    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0C95    31 DB                     XOR         BX,BX 
0C97    8E 46 F6                  MOV         ES,word ptr -0xa[BP] 
0C9A    EB 06                     JMP         L$102 
0C9C                          L$101:
0C9C    43                        INC         BX 
0C9D    83 FB 10                  CMP         BX,0x0010 
0CA0    7D CA                     JGE         L$100 
0CA2                          L$102:
0CA2    36 8A 87 00 00            MOV         AL,byte ptr SS:char signed const far ImageDecoder::colourDitherMatrix[][BX] 
0CA7    98                        CBW         
0CA8    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0CAB    31 C0                     XOR         AX,AX 
0CAD    E9 85 00                  JMP         L$109 
0CB0                          L$103:
0CB0    85 F6                     TEST        SI,SI 
0CB2    7D 02                     JGE         L$104 
0CB4    31 F6                     XOR         SI,SI 
0CB6                          L$104:
0CB6    8B 7E F4                  MOV         DI,word ptr -0xc[BP] 
0CB9    01 CF                     ADD         DI,CX 
0CBB    8A 55 10                  MOV         DL,byte ptr 0x10[DI] 
0CBE    88 56 FA                  MOV         byte ptr -0x6[BP],DL 
0CC1    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
0CC5    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0CC8    03 56 FE                  ADD         DX,word ptr -0x2[BP] 
0CCB    81 FA FF 00               CMP         DX,0x00ff 
0CCF    7E 05                     JLE         L$105 
0CD1    BA FF 00                  MOV         DX,0x00ff 
0CD4    EB 06                     JMP         L$106 
0CD6                          L$105:
0CD6    85 D2                     TEST        DX,DX 
0CD8    7D 02                     JGE         L$106 
0CDA    31 D2                     XOR         DX,DX 
0CDC                          L$106:
0CDC    89 CF                     MOV         DI,CX 
0CDE    03 7E F4                  ADD         DI,word ptr -0xc[BP] 
0CE1    8A 4D 11                  MOV         CL,byte ptr 0x11[DI] 
0CE4    88 4E FA                  MOV         byte ptr -0x6[BP],CL 
0CE7    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
0CEB    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
0CEE    03 7E FE                  ADD         DI,word ptr -0x2[BP] 
0CF1    81 FF FF 00               CMP         DI,0x00ff 
0CF5    7E 05                     JLE         L$107 
0CF7    BF FF 00                  MOV         DI,0x00ff 
0CFA    EB 06                     JMP         L$108 
0CFC                          L$107:
0CFC    85 FF                     TEST        DI,DI 
0CFE    7D 02                     JGE         L$108 
0D00    31 FF                     XOR         DI,DI 
0D02                          L$108:
0D02    81 E2 E0 00               AND         DX,0x00e0 
0D06    B1 03                     MOV         CL,0x03 
0D08    D3 FA                     SAR         DX,CL 
0D0A    81 E6 E0 00               AND         SI,0x00e0 
0D0E    09 D6                     OR          SI,DX 
0D10    89 FA                     MOV         DX,DI 
0D12    30 F6                     XOR         DH,DH 
0D14    80 E2 C0                  AND         DL,0xc0 
0D17    B1 06                     MOV         CL,0x06 
0D19    D3 FA                     SAR         DX,CL 
0D1B    09 F2                     OR          DX,SI 
0D1D    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
0D20    01 D6                     ADD         SI,DX 
0D22    88 DE                     MOV         DH,BL 
0D24    30 D2                     XOR         DL,DL 
0D26    89 D7                     MOV         DI,DX 
0D28    03 7E F4                  ADD         DI,word ptr -0xc[BP] 
0D2B    01 C7                     ADD         DI,AX 
0D2D    26 8A 14                  MOV         DL,byte ptr ES:[SI] 
0D30    88 95 0F 04               MOV         byte ptr 0x40f[DI],DL 
0D34    40                        INC         AX 
0D35                          L$109:
0D35    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
0D38    7C 03                     JL          L$110 
0D3A    E9 5F FF                  JMP         L$101 
0D3D                          L$110:
0D3D    89 C1                     MOV         CX,AX 
0D3F    D1 E1                     SHL         CX,0x01 
0D41    01 C1                     ADD         CX,AX 
0D43    8B 76 F4                  MOV         SI,word ptr -0xc[BP] 
0D46    01 CE                     ADD         SI,CX 
0D48    8A 54 0F                  MOV         DL,byte ptr 0xf[SI] 
0D4B    88 56 FA                  MOV         byte ptr -0x6[BP],DL 
0D4E    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
0D52    8B 76 FA                  MOV         SI,word ptr -0x6[BP] 
0D55    03 76 FE                  ADD         SI,word ptr -0x2[BP] 
0D58    81 FE FF 00               CMP         SI,0x00ff 
0D5C    7F 03                     JG          L$111 
0D5E    E9 4F FF                  JMP         L$103 
0D61                          L$111:
0D61    BE FF 00                  MOV         SI,0x00ff 
0D64    E9 4F FF                  JMP         L$104 

Routine Size: 244 bytes,    Routine Base: Gif_TEXT + 0C73

0D67                          int far GifDecoder::CalculateLineIndex( int ):
0D67    51                        PUSH        CX 
0D68    56                        PUSH        SI 
0D69    89 C6                     MOV         SI,AX 
0D6B    8E DA                     MOV         DS,DX 
0D6D    8B 94 32 64               MOV         DX,word ptr 0x6432[SI] 
0D71    89 D0                     MOV         AX,DX 
0D73    05 07 00                  ADD         AX,0x0007 
0D76    B1 03                     MOV         CL,0x03 
0D78    D3 F8                     SAR         AX,CL 
0D7A    39 C3                     CMP         BX,AX 
0D7C    7D 07                     JGE         L$112 
0D7E    89 D8                     MOV         AX,BX 
0D80    D3 E0                     SHL         AX,CL 
0D82    5E                        POP         SI 
0D83    59                        POP         CX 
0D84    CB                        RETF        
0D85                          L$112:
0D85    29 C3                     SUB         BX,AX 
0D87    83 FA 04                  CMP         DX,0x0004 
0D8A    7E 09                     JLE         L$113 
0D8C    89 D0                     MOV         AX,DX 
0D8E    05 03 00                  ADD         AX,0x0003 
0D91    D3 F8                     SAR         AX,CL 
0D93    EB 02                     JMP         L$114 
0D95                          L$113:
0D95    31 C0                     XOR         AX,AX 
0D97                          L$114:
0D97    39 C3                     CMP         BX,AX 
0D99    7D 0C                     JGE         L$115 
0D9B    B1 03                     MOV         CL,0x03 
0D9D    89 D8                     MOV         AX,BX 
0D9F    D3 E0                     SHL         AX,CL 
0DA1    05 04 00                  ADD         AX,0x0004 
0DA4    5E                        POP         SI 
0DA5    59                        POP         CX 
0DA6    CB                        RETF        
0DA7                          L$115:
0DA7    29 C3                     SUB         BX,AX 
0DA9    89 D0                     MOV         AX,DX 
0DAB    40                        INC         AX 
0DAC    D1 F8                     SAR         AX,0x01 
0DAE    D1 F8                     SAR         AX,0x01 
0DB0    39 C3                     CMP         BX,AX 
0DB2    7D 0B                     JGE         L$116 
0DB4    89 D8                     MOV         AX,BX 
0DB6    D1 E0                     SHL         AX,0x01 
0DB8    D1 E0                     SHL         AX,0x01 
0DBA    40                        INC         AX 
0DBB    40                        INC         AX 
0DBC    5E                        POP         SI 
0DBD    59                        POP         CX 
0DBE    CB                        RETF        
0DBF                          L$116:
0DBF    29 C3                     SUB         BX,AX 
0DC1    89 D8                     MOV         AX,BX 
0DC3    D1 E0                     SHL         AX,0x01 
0DC5    40                        INC         AX 
0DC6    5E                        POP         SI 
0DC7    59                        POP         CX 
0DC8    CB                        RETF        

Routine Size: 98 bytes,    Routine Base: Gif_TEXT + 0D67

0DC9                          void far GifDecoder::ProcessLineBuffer():
0DC9    53                        PUSH        BX 
0DCA    51                        PUSH        CX 
0DCB    56                        PUSH        SI 
0DCC    57                        PUSH        DI 
0DCD    55                        PUSH        BP 
0DCE    89 E5                     MOV         BP,SP 
0DD0    83 EC 0C                  SUB         SP,0x000c 
0DD3    89 C6                     MOV         SI,AX 
0DD5    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0DD8    8E DA                     MOV         DS,DX 
0DDA    8B 84 D8 6B               MOV         AX,word ptr 0x6bd8[SI] 
0DDE    3B 84 32 64               CMP         AX,word ptr 0x6432[SI] 
0DE2    73 50                     JAE         L$118 
0DE4    8B BC 2E 64               MOV         DI,word ptr 0x642e[SI] 
0DE8    01 C7                     ADD         DI,AX 
0DEA    8B 84 1F 64               MOV         AX,word ptr 0x641f[SI] 
0DEE    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0DF1    85 C0                     TEST        AX,AX 
0DF3    7F 07                     JG          L$117 
0DF5    8B 84 32 64               MOV         AX,word ptr 0x6432[SI] 
0DF9    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0DFC                          L$117:
0DFC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0DFF    F6 84 34 64 40            TEST        byte ptr 0x6434[SI],0x40 
0E04    74 31                     JE          L$119 
0E06    8B 9C D8 6B               MOV         BX,word ptr 0x6bd8[SI] 
0E0A    89 F0                     MOV         AX,SI 
0E0C    8C DA                     MOV         DX,DS 
0E0E    0E                        PUSH        CS 
0E0F    E8 00 00                  CALL        int far GifDecoder::CalculateLineIndex( int ) 
0E12    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E15    8B BC 2E 64               MOV         DI,word ptr 0x642e[SI] 
0E19    01 C7                     ADD         DI,AX 
0E1B    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
0E1E    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0E21    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
0E24    75 13                     JNE         L$120 
0E26    89 FB                     MOV         BX,DI 
0E28    89 F0                     MOV         AX,SI 
0E2A    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0E2D    0E                        PUSH        CS 
0E2E    E8 00 00                  CALL        void far GifDecoder::EmitLine( int ) 
0E31    E9 CE 00                  JMP         L$128 
0E34                          L$118:
0E34    E9 CE 00                  JMP         L$129 
0E37                          L$119:
0E37    EB 62                     JMP         L$123 
0E39                          L$120:
0E39    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0E3C    89 F8                     MOV         AX,DI 
0E3E    99                        CWD         
0E3F    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0E42    31 C9                     XOR         CX,CX 
0E44    9A 00 00 00 00            CALL        __I4M 
0E49    89 C1                     MOV         CX,AX 
0E4B    89 D3                     MOV         BX,DX 
0E4D    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0E50    99                        CWD         
0E51    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0E54    89 56 F4                  MOV         word ptr -0xc[BP],DX 
0E57    89 C8                     MOV         AX,CX 
0E59    89 DA                     MOV         DX,BX 
0E5B    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0E5E    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
0E61    9A 00 00 00 00            CALL        __I4D 
0E66    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0E69    8D 45 01                  LEA         AX,0x1[DI] 
0E6C    99                        CWD         
0E6D    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0E70    31 C9                     XOR         CX,CX 
0E72    9A 00 00 00 00            CALL        __I4M 
0E77    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0E7A    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
0E7D    9A 00 00 00 00            CALL        __I4D 
0E82    89 C7                     MOV         DI,AX 
0E84    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
0E87    EB 0C                     JMP         L$122 
0E89                          L$121:
0E89    89 CB                     MOV         BX,CX 
0E8B    89 F0                     MOV         AX,SI 
0E8D    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0E90    0E                        PUSH        CS 
0E91    E8 00 00                  CALL        void far GifDecoder::EmitLine( int ) 
0E94    41                        INC         CX 
0E95                          L$122:
0E95    39 F9                     CMP         CX,DI 
0E97    7C F0                     JL          L$121 
0E99    EB 67                     JMP         L$128 
0E9B                          L$123:
0E9B    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
0E9E    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0EA1    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
0EA4    75 14                     JNE         L$124 
0EA6    89 FB                     MOV         BX,DI 
0EA8    89 F0                     MOV         AX,SI 
0EAA    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0EAD    0E                        PUSH        CS 
0EAE    E8 00 00                  CALL        void far GifDecoder::EmitLine( int ) 
0EB1    47                        INC         DI 
0EB2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0EB5    89 7C 02                  MOV         word ptr 0x2[SI],DI 
0EB8    EB 48                     JMP         L$128 
0EBA                          L$124:
0EBA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0EBD    01 84 E4 6B               ADD         word ptr 0x6be4[SI],AX 
0EC1                          L$125:
0EC1    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0EC4    8B 84 E4 6B               MOV         AX,word ptr 0x6be4[SI] 
0EC8    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
0ECB    7C 2E                     JL          L$127 
0ECD    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
0ED0    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0ED3    26 8B 84 E2 6B            MOV         AX,word ptr ES:0x6be2[SI] 
0ED8    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
0EDB    73 0E                     JAE         L$126 
0EDD    06                        PUSH        ES 
0EDE    1F                        POP         DS 
0EDF    8B 9C E2 6B               MOV         BX,word ptr 0x6be2[SI] 
0EE3    89 F0                     MOV         AX,SI 
0EE5    8C C2                     MOV         DX,ES 
0EE7    0E                        PUSH        CS 
0EE8    E8 00 00                  CALL        void far GifDecoder::EmitLine( int ) 
0EEB                          L$126:
0EEB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0EEE    FF 84 E2 6B               INC         word ptr 0x6be2[SI] 
0EF2    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0EF5    29 84 E4 6B               SUB         word ptr 0x6be4[SI],AX 
0EF9    EB C6                     JMP         L$125 
0EFB                          L$127:
0EFB    8B 84 E2 6B               MOV         AX,word ptr 0x6be2[SI] 
0EFF    89 44 02                  MOV         word ptr 0x2[SI],AX 
0F02                          L$128:
0F02    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0F05                          L$129:
0F05    FF 84 D8 6B               INC         word ptr 0x6bd8[SI] 
0F09    89 EC                     MOV         SP,BP 
0F0B    5D                        POP         BP 
0F0C    5F                        POP         DI 
0F0D    5E                        POP         SI 
0F0E    59                        POP         CX 
0F0F    5B                        POP         BX 
0F10    CB                        RETF        

Routine Size: 328 bytes,    Routine Base: Gif_TEXT + 0DC9

0F11                          void far GifDecoder::EmitLine( int ):
0F11    51                        PUSH        CX 
0F12    56                        PUSH        SI 
0F13    57                        PUSH        DI 
0F14    55                        PUSH        BP 
0F15    89 E5                     MOV         BP,SP 
0F17    83 EC 56                  SUB         SP,0x0056 
0F1A    50                        PUSH        AX 
0F1B    52                        PUSH        DX 
0F1C    53                        PUSH        BX 
0F1D    85 DB                     TEST        BX,BX 
0F1F    7D 03                     JGE         L$131 
0F21                          L$130:
0F21    E9 48 FD                  JMP         L$100 
0F24                          L$131:
0F24    8E DA                     MOV         DS,DX 
0F26    89 C3                     MOV         BX,AX 
0F28    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0F2B    89 C6                     MOV         SI,AX 
0F2D    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
0F30    8B 46 A4                  MOV         AX,word ptr -0x5c[BP] 
0F33    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
0F36    73 E9                     JAE         L$130 
0F38    8D 47 08                  LEA         AX,0x8[BX] 
0F3B    BA CD 03                  MOV         DX,0x03cd 
0F3E    52                        PUSH        DX 
0F3F    BB 23 01                  MOV         BX,offset L$201 
0F42    B9 00 00                  MOV         CX,Gif_DATA2 
0F45    8C DA                     MOV         DX,DS 
0F47    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0F4C    89 C1                     MOV         CX,AX 
0F4E    8E DA                     MOV         DS,DX 
0F50    8B 46 A4                  MOV         AX,word ptr -0x5c[BP] 
0F53    BA 07 00                  MOV         DX,0x0007 
0F56    F7 EA                     IMUL        DX 
0F58    89 C6                     MOV         SI,AX 
0F5A    01 CE                     ADD         SI,CX 
0F5C    16                        PUSH        SS 
0F5D    07                        POP         ES 
0F5E    8D 7E AA                  LEA         DI,-0x56[BP] 
0F61    A5                        MOVSW       
0F62    A5                        MOVSW       
0F63    A5                        MOVSW       
0F64    A4                        MOVSB       
0F65    8A 46 AA                  MOV         AL,byte ptr -0x56[BP] 
0F68    84 C0                     TEST        AL,AL 
0F6A    76 B5                     JBE         L$130 
0F6C    3C 04                     CMP         AL,0x04 
0F6E    77 B1                     JA          L$130 
0F70    B8 DA 03                  MOV         AX,0x03da 
0F73    50                        PUSH        AX 
0F74    BB A3 01                  MOV         BX,offset L$202 
0F77    B9 00 00                  MOV         CX,Gif_DATA2 
0F7A    8C D2                     MOV         DX,SS 
0F7C    8D 46 AA                  LEA         AX,-0x56[BP] 
0F7F    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0F84    89 C3                     MOV         BX,AX 
0F86    8E DA                     MOV         DS,DX 
0F88    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
0F8B    8B 76 A8                  MOV         SI,word ptr -0x58[BP] 
0F8E    26 8B 74 04               MOV         SI,word ptr ES:0x4[SI] 
0F92    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
0F95    26 8B 45 06               MOV         AX,word ptr ES:0x6[DI] 
0F99    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0F9C    8E C0                     MOV         ES,AX 
0F9E    26 80 7C 06 08            CMP         byte ptr ES:0x6[SI],0x08 
0FA3    74 03                     JE          L$132 
0FA5    E9 40 03                  JMP         L$149 
0FA8                          L$132:
0FA8    8B 46 A4                  MOV         AX,word ptr -0x5c[BP] 
0FAB    25 03 00                  AND         AX,0x0003 
0FAE    89 C2                     MOV         DX,AX 
0FB0    D1 E2                     SHL         DX,0x01 
0FB2    D1 E2                     SHL         DX,0x01 
0FB4    89 56 EC                  MOV         word ptr -0x14[BP],DX 
0FB7    C7 46 F4 00 00            MOV         word ptr -0xc[BP],0x0000 
0FBC    8D 95 0F 04               LEA         DX,0x40f[DI] 
0FC0    B1 0A                     MOV         CL,0x0a 
0FC2    D3 E0                     SHL         AX,CL 
0FC4    89 C1                     MOV         CX,AX 
0FC6    80 C5 03                  ADD         CH,0x03 
0FC9    89 4E B6                  MOV         word ptr -0x4a[BP],CX 
0FCC    89 C1                     MOV         CX,AX 
0FCE    80 C5 02                  ADD         CH,0x02 
0FD1    89 C7                     MOV         DI,AX 
0FD3    81 C7 00 01               ADD         DI,0x0100 
0FD7    89 7E D8                  MOV         word ptr -0x28[BP],DI 
0FDA    89 D7                     MOV         DI,DX 
0FDC    01 C7                     ADD         DI,AX 
0FDE    89 7E E0                  MOV         word ptr -0x20[BP],DI 
0FE1    8B 46 B6                  MOV         AX,word ptr -0x4a[BP] 
0FE4    01 D0                     ADD         AX,DX 
0FE6    01 D1                     ADD         CX,DX 
0FE8    03 56 D8                  ADD         DX,word ptr -0x28[BP] 
0FEB    26 8B 34                  MOV         SI,word ptr ES:[SI] 
0FEE    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
0FF1    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
0FF4    26 3B B5 D4 6B            CMP         SI,word ptr ES:0x6bd4[DI] 
0FF9    74 03                     JE          L$133 
0FFB    E9 E0 00                  JMP         L$138 
0FFE                          L$133:
0FFE    8B 76 E0                  MOV         SI,word ptr -0x20[BP] 
1001    89 76 C4                  MOV         word ptr -0x3c[BP],SI 
1004    8C 46 B2                  MOV         word ptr -0x4e[BP],ES 
1007    89 56 BE                  MOV         word ptr -0x42[BP],DX 
100A    8C C2                     MOV         DX,ES 
100C    8C 46 C2                  MOV         word ptr -0x3e[BP],ES 
100F    89 4E D2                  MOV         word ptr -0x2e[BP],CX 
1012    8C 46 CC                  MOV         word ptr -0x34[BP],ES 
1015    89 46 CE                  MOV         word ptr -0x32[BP],AX 
1018    8C C0                     MOV         AX,ES 
101A    8C 46 C8                  MOV         word ptr -0x38[BP],ES 
101D    31 D0                     XOR         AX,DX 
101F                          L$134:
101F    89 C2                     MOV         DX,AX 
1021    83 C2 03                  ADD         DX,0x0003 
1024    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
1027    8B 76 A8                  MOV         SI,word ptr -0x58[BP] 
102A    26 3B 94 D4 6B            CMP         DX,word ptr ES:0x6bd4[SI] 
102F    7D 6C                     JGE         L$135 
1031    8C 46 B8                  MOV         word ptr -0x48[BP],ES 
1034    01 C6                     ADD         SI,AX 
1036    26 8A 94 54 64            MOV         DL,byte ptr ES:0x6454[SI] 
103B    30 F6                     XOR         DH,DH 
103D    8E 46 B2                  MOV         ES,word ptr -0x4e[BP] 
1040    8B 7E C4                  MOV         DI,word ptr -0x3c[BP] 
1043    01 D7                     ADD         DI,DX 
1045    89 D9                     MOV         CX,BX 
1047    01 C1                     ADD         CX,AX 
1049    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
104C    89 CF                     MOV         DI,CX 
104E    88 15                     MOV         byte ptr [DI],DL 
1050    8E 46 B8                  MOV         ES,word ptr -0x48[BP] 
1053    26 8A 94 55 64            MOV         DL,byte ptr ES:0x6455[SI] 
1058    8E 46 C2                  MOV         ES,word ptr -0x3e[BP] 
105B    8B 7E BE                  MOV         DI,word ptr -0x42[BP] 
105E    01 D7                     ADD         DI,DX 
1060    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
1063    89 CF                     MOV         DI,CX 
1065    88 55 01                  MOV         byte ptr 0x1[DI],DL 
1068    8E 46 B8                  MOV         ES,word ptr -0x48[BP] 
106B    26 8A 94 56 64            MOV         DL,byte ptr ES:0x6456[SI] 
1070    8E 46 CC                  MOV         ES,word ptr -0x34[BP] 
1073    8B 7E D2                  MOV         DI,word ptr -0x2e[BP] 
1076    01 D7                     ADD         DI,DX 
1078    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
107B    89 CF                     MOV         DI,CX 
107D    88 55 02                  MOV         byte ptr 0x2[DI],DL 
1080    8E 46 B8                  MOV         ES,word ptr -0x48[BP] 
1083    26 8A 94 57 64            MOV         DL,byte ptr ES:0x6457[SI] 
1088    8E 46 C8                  MOV         ES,word ptr -0x38[BP] 
108B    8B 76 CE                  MOV         SI,word ptr -0x32[BP] 
108E    01 D6                     ADD         SI,DX 
1090    26 8A 14                  MOV         DL,byte ptr ES:[SI] 
1093    89 CE                     MOV         SI,CX 
1095    88 54 03                  MOV         byte ptr 0x3[SI],DL 
1098    05 04 00                  ADD         AX,0x0004 
109B    EB 82                     JMP         L$134 
109D                          L$135:
109D    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
10A0                          L$136:
10A0    8B 76 A8                  MOV         SI,word ptr -0x58[BP] 
10A3    26 3B 84 D4 6B            CMP         AX,word ptr ES:0x6bd4[SI] 
10A8    7D 31                     JGE         L$137 
10AA    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
10AD    03 56 F4                  ADD         DX,word ptr -0xc[BP] 
10B0    88 D6                     MOV         DH,DL 
10B2    30 D2                     XOR         DL,DL 
10B4    89 F7                     MOV         DI,SI 
10B6    01 D7                     ADD         DI,DX 
10B8    01 C6                     ADD         SI,AX 
10BA    26 8A 94 54 64            MOV         DL,byte ptr ES:0x6454[SI] 
10BF    30 F6                     XOR         DH,DH 
10C1    01 D7                     ADD         DI,DX 
10C3    89 DE                     MOV         SI,BX 
10C5    01 C6                     ADD         SI,AX 
10C7    26 8A 95 0F 04            MOV         DL,byte ptr ES:0x40f[DI] 
10CC    88 14                     MOV         byte ptr [SI],DL 
10CE    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
10D1    42                        INC         DX 
10D2    83 E2 03                  AND         DX,0x0003 
10D5    89 56 F4                  MOV         word ptr -0xc[BP],DX 
10D8    40                        INC         AX 
10D9    EB C5                     JMP         L$136 
10DB                          L$137:
10DB    E9 75 07                  JMP         L$195 
10DE                          L$138:
10DE    89 FE                     MOV         SI,DI 
10E0    26 83 BC E0 6B 00         CMP         word ptr ES:0x6be0[SI],0x0000 
10E6    75 03                     JNE         L$140 
10E8                          L$139:
10E8    E9 61 01                  JMP         L$144 
10EB                          L$140:
10EB    26 8B B4 D4 6B            MOV         SI,word ptr ES:0x6bd4[SI] 
10F0    26 3B B5 D6 6B            CMP         SI,word ptr ES:0x6bd6[DI] 
10F5    75 F1                     JNE         L$139 
10F7    8B 76 E0                  MOV         SI,word ptr -0x20[BP] 
10FA    89 76 C0                  MOV         word ptr -0x40[BP],SI 
10FD    8C 46 D6                  MOV         word ptr -0x2a[BP],ES 
1100    89 56 CA                  MOV         word ptr -0x36[BP],DX 
1103    8C 46 D0                  MOV         word ptr -0x30[BP],ES 
1106    89 4E D4                  MOV         word ptr -0x2c[BP],CX 
1109    8C 46 DC                  MOV         word ptr -0x24[BP],ES 
110C    89 46 DA                  MOV         word ptr -0x26[BP],AX 
110F    8C C1                     MOV         CX,ES 
1111    31 C0                     XOR         AX,AX 
1113                          L$141:
1113    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
1116    8B 76 A8                  MOV         SI,word ptr -0x58[BP] 
1119    26 8B 74 04               MOV         SI,word ptr ES:0x4[SI] 
111D    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
1120    26 8E 45 06               MOV         ES,word ptr ES:0x6[DI] 
1124    89 C2                     MOV         DX,AX 
1126    83 C2 03                  ADD         DX,0x0003 
1129    26 3B 14                  CMP         DX,word ptr ES:[SI] 
112C    72 03                     JB          L$142 
112E    E9 BE 00                  JMP         L$143 
1131                          L$142:
1131    89 C2                     MOV         DX,AX 
1133    D1 E2                     SHL         DX,0x01 
1135    8B 76 A6                  MOV         SI,word ptr -0x5a[BP] 
1138    89 76 BA                  MOV         word ptr -0x46[BP],SI 
113B    89 FE                     MOV         SI,DI 
113D    01 D6                     ADD         SI,DX 
113F    89 76 B8                  MOV         word ptr -0x48[BP],SI 
1142    8B 56 A6                  MOV         DX,word ptr -0x5a[BP] 
1145    8E 46 BA                  MOV         ES,word ptr -0x46[BP] 
1148    26 03 BC D4 66            ADD         DI,word ptr ES:0x66d4[SI] 
114D    89 FE                     MOV         SI,DI 
114F    8E C2                     MOV         ES,DX 
1151    26 8A 94 54 64            MOV         DL,byte ptr ES:0x6454[SI] 
1156    30 F6                     XOR         DH,DH 
1158    8E 46 D6                  MOV         ES,word ptr -0x2a[BP] 
115B    8B 7E C0                  MOV         DI,word ptr -0x40[BP] 
115E    01 D7                     ADD         DI,DX 
1160    89 DE                     MOV         SI,BX 
1162    01 C6                     ADD         SI,AX 
1164    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
1167    88 14                     MOV         byte ptr [SI],DL 
1169    8B 56 A6                  MOV         DX,word ptr -0x5a[BP] 
116C    89 56 BC                  MOV         word ptr -0x44[BP],DX 
116F    C4 7E B8                  LES         DI,dword ptr -0x48[BP] 
1172    8B 56 A8                  MOV         DX,word ptr -0x58[BP] 
1175    26 03 95 D6 66            ADD         DX,word ptr ES:0x66d6[DI] 
117A    89 D7                     MOV         DI,DX 
117C    8E 46 BC                  MOV         ES,word ptr -0x44[BP] 
117F    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
1184    30 F6                     XOR         DH,DH 
1186    8E 46 D0                  MOV         ES,word ptr -0x30[BP] 
1189    8B 7E CA                  MOV         DI,word ptr -0x36[BP] 
118C    01 D7                     ADD         DI,DX 
118E    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
1191    88 54 01                  MOV         byte ptr 0x1[SI],DL 
1194    8B 56 A6                  MOV         DX,word ptr -0x5a[BP] 
1197    89 56 BC                  MOV         word ptr -0x44[BP],DX 
119A    C4 7E B8                  LES         DI,dword ptr -0x48[BP] 
119D    8B 56 A8                  MOV         DX,word ptr -0x58[BP] 
11A0    26 03 95 D8 66            ADD         DX,word ptr ES:0x66d8[DI] 
11A5    89 D7                     MOV         DI,DX 
11A7    8E 46 BC                  MOV         ES,word ptr -0x44[BP] 
11AA    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
11AF    30 F6                     XOR         DH,DH 
11B1    8E 46 DC                  MOV         ES,word ptr -0x24[BP] 
11B4    8B 7E D4                  MOV         DI,word ptr -0x2c[BP] 
11B7    01 D7                     ADD         DI,DX 
11B9    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
11BC    88 54 02                  MOV         byte ptr 0x2[SI],DL 
11BF    8B 56 A6                  MOV         DX,word ptr -0x5a[BP] 
11C2    89 56 BC                  MOV         word ptr -0x44[BP],DX 
11C5    C4 7E B8                  LES         DI,dword ptr -0x48[BP] 
11C8    8B 56 A8                  MOV         DX,word ptr -0x58[BP] 
11CB    26 03 95 DA 66            ADD         DX,word ptr ES:0x66da[DI] 
11D0    89 D7                     MOV         DI,DX 
11D2    8E 46 BC                  MOV         ES,word ptr -0x44[BP] 
11D5    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
11DA    30 F6                     XOR         DH,DH 
11DC    8E C1                     MOV         ES,CX 
11DE    8B 7E DA                  MOV         DI,word ptr -0x26[BP] 
11E1    01 D7                     ADD         DI,DX 
11E3    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
11E6    88 54 03                  MOV         byte ptr 0x3[SI],DL 
11E9    05 04 00                  ADD         AX,0x0004 
11EC    E9 24 FF                  JMP         L$141 
11EF                          L$143:
11EF    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
11F2    8B 76 A8                  MOV         SI,word ptr -0x58[BP] 
11F5    26 8B 74 04               MOV         SI,word ptr ES:0x4[SI] 
11F9    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
11FC    26 8E 45 06               MOV         ES,word ptr ES:0x6[DI] 
1200    26 3B 04                  CMP         AX,word ptr ES:[SI] 
1203    73 79                     JAE         L$145 
1205    89 C2                     MOV         DX,AX 
1207    D1 E2                     SHL         DX,0x01 
1209    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
120C    89 FE                     MOV         SI,DI 
120E    01 D6                     ADD         SI,DX 
1210    26 03 BC D4 66            ADD         DI,word ptr ES:0x66d4[SI] 
1215    89 FE                     MOV         SI,DI 
1217    26 8A 94 54 64            MOV         DL,byte ptr ES:0x6454[SI] 
121C    30 F6                     XOR         DH,DH 
121E    89 C1                     MOV         CX,AX 
1220    30 E5                     XOR         CH,AH 
1222    80 E1 03                  AND         CL,0x03 
1225    8B 76 EC                  MOV         SI,word ptr -0x14[BP] 
1228    01 CE                     ADD         SI,CX 
122A    89 76 B8                  MOV         word ptr -0x48[BP],SI 
122D    8A 4E B8                  MOV         CL,byte ptr -0x48[BP] 
1230    88 4E B9                  MOV         byte ptr -0x47[BP],CL 
1233    88 76 B8                  MOV         byte ptr -0x48[BP],DH 
1236    8B 76 A8                  MOV         SI,word ptr -0x58[BP] 
1239    03 76 B8                  ADD         SI,word ptr -0x48[BP] 
123C    01 D6                     ADD         SI,DX 
123E    89 DF                     MOV         DI,BX 
1240    01 C7                     ADD         DI,AX 
1242    26 8A 94 0F 04            MOV         DL,byte ptr ES:0x40f[SI] 
1247    88 15                     MOV         byte ptr [DI],DL 
1249    40                        INC         AX 
124A    EB A3                     JMP         L$143 
124C                          L$144:
124C    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
124F    8B 76 A8                  MOV         SI,word ptr -0x58[BP] 
1252    26 8B 84 D4 6B            MOV         AX,word ptr ES:0x6bd4[SI] 
1257    D1 E0                     SHL         AX,0x01 
1259    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
125C    26 8B 74 04               MOV         SI,word ptr ES:0x4[SI] 
1260    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
1263    26 8E 45 06               MOV         ES,word ptr ES:0x6[DI] 
1267    26 8B 04                  MOV         AX,word ptr ES:[SI] 
126A    D1 E0                     SHL         AX,0x01 
126C    89 46 B4                  MOV         word ptr -0x4c[BP],AX 
126F    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1272    26 2B 04                  SUB         AX,word ptr ES:[SI] 
1275    C7 46 EA 00 00            MOV         word ptr -0x16[BP],0x0000 
127A    31 C9                     XOR         CX,CX 
127C    EB 07                     JMP         L$147 
127E                          L$145:
127E    E9 D2 05                  JMP         L$195 
1281                          L$146:
1281    03 46 E2                  ADD         AX,word ptr -0x1e[BP] 
1284    41                        INC         CX 
1285                          L$147:
1285    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
1288    8B 76 A8                  MOV         SI,word ptr -0x58[BP] 
128B    26 8B 74 04               MOV         SI,word ptr ES:0x4[SI] 
128F    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
1292    26 8E 45 06               MOV         ES,word ptr ES:0x6[DI] 
1296    26 3B 0C                  CMP         CX,word ptr ES:[SI] 
1299    73 E3                     JAE         L$145 
129B    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
129E    03 56 F4                  ADD         DX,word ptr -0xc[BP] 
12A1    88 56 B9                  MOV         byte ptr -0x47[BP],DL 
12A4    C6 46 B8 00               MOV         byte ptr -0x48[BP],0x00 
12A8    03 7E B8                  ADD         DI,word ptr -0x48[BP] 
12AB    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
12AE    8B 76 A8                  MOV         SI,word ptr -0x58[BP] 
12B1    03 76 EA                  ADD         SI,word ptr -0x16[BP] 
12B4    26 8A 94 54 64            MOV         DL,byte ptr ES:0x6454[SI] 
12B9    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
12BC    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
12C0    8B 76 BC                  MOV         SI,word ptr -0x44[BP] 
12C3    01 FE                     ADD         SI,DI 
12C5    89 DF                     MOV         DI,BX 
12C7    01 CF                     ADD         DI,CX 
12C9    26 8A 94 0F 04            MOV         DL,byte ptr ES:0x40f[SI] 
12CE    88 15                     MOV         byte ptr [DI],DL 
12D0    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
12D3    42                        INC         DX 
12D4    30 F6                     XOR         DH,DH 
12D6    80 E2 03                  AND         DL,0x03 
12D9    89 56 F4                  MOV         word ptr -0xc[BP],DX 
12DC                          L$148:
12DC    85 C0                     TEST        AX,AX 
12DE    7E A1                     JLE         L$146 
12E0    FF 46 EA                  INC         word ptr -0x16[BP] 
12E3    2B 46 B4                  SUB         AX,word ptr -0x4c[BP] 
12E6    EB F4                     JMP         L$148 
12E8                          L$149:
12E8    8B 46 A4                  MOV         AX,word ptr -0x5c[BP] 
12EB    30 E4                     XOR         AH,AH 
12ED    24 0F                     AND         AL,0x0f 
12EF    B1 04                     MOV         CL,0x04 
12F1    D3 E0                     SHL         AX,CL 
12F3    8C 56 F2                  MOV         word ptr -0xe[BP],SS 
12F6    BA 00 00                  MOV         DX,offset char unsigned const far ImageDecoder::greyDitherMatrix[] 
12F9    01 C2                     ADD         DX,AX 
12FB    89 56 F0                  MOV         word ptr -0x10[BP],DX 
12FE    30 C0                     XOR         AL,AL 
1300    B4 80                     MOV         AH,0x80 
1302    C7 46 FE 00 00            MOV         word ptr -0x2[BP],0x0000 
1307    26 8B 14                  MOV         DX,word ptr ES:[SI] 
130A    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
130D    26 3B 95 D4 6B            CMP         DX,word ptr ES:0x6bd4[DI] 
1312    75 20                     JNE         L$151 
1314    8C 46 F6                  MOV         word ptr -0xa[BP],ES 
1317    8D B5 54 64               LEA         SI,0x6454[DI] 
131B    B1 03                     MOV         CL,0x03 
131D    D3 FA                     SAR         DX,CL 
131F    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
1322    31 C9                     XOR         CX,CX 
1324                          L$150:
1324    83 7E E6 00               CMP         word ptr -0x1a[BP],0x0000 
1328    74 0D                     JE          L$152 
132A    F6 C1 08                  TEST        CL,0x08 
132D    74 0B                     JE          L$153 
132F    BA 08 00                  MOV         DX,0x0008 
1332    EB 08                     JMP         L$154 
1334                          L$151:
1334    E9 DD 01                  JMP         L$168 
1337                          L$152:
1337    E9 6E 01                  JMP         L$163 
133A                          L$153:
133A    31 D2                     XOR         DX,DX 
133C                          L$154:
133C    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
133F    89 7E FC                  MOV         word ptr -0x4[BP],DI 
1342    8B 7E F0                  MOV         DI,word ptr -0x10[BP] 
1345    01 D7                     ADD         DI,DX 
1347    89 7E F8                  MOV         word ptr -0x8[BP],DI 
134A    30 C0                     XOR         AL,AL 
134C    8E 46 F6                  MOV         ES,word ptr -0xa[BP] 
134F    26 8A 14                  MOV         DL,byte ptr ES:[SI] 
1352    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
1355    88 46 BD                  MOV         byte ptr -0x43[BP],AL 
1358    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
135B    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
135E    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
1361    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
1366    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
1369    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
136C    26 3A 15                  CMP         DL,byte ptr ES:[DI] 
136F    76 02                     JBE         L$155 
1371    B0 80                     MOV         AL,0x80 
1373                          L$155:
1373    8E 46 F6                  MOV         ES,word ptr -0xa[BP] 
1376    26 8A 54 01               MOV         DL,byte ptr ES:0x1[SI] 
137A    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
137D    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
1381    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
1384    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
1387    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
138A    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
138F    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
1392    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
1395    26 3A 55 01               CMP         DL,byte ptr ES:0x1[DI] 
1399    76 02                     JBE         L$156 
139B    0C 40                     OR          AL,0x40 
139D                          L$156:
139D    8E 46 F6                  MOV         ES,word ptr -0xa[BP] 
13A0    26 8A 54 02               MOV         DL,byte ptr ES:0x2[SI] 
13A4    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
13A7    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
13AB    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
13AE    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
13B1    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
13B4    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
13B9    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
13BC    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
13BF    26 3A 55 02               CMP         DL,byte ptr ES:0x2[DI] 
13C3    76 02                     JBE         L$157 
13C5    0C 20                     OR          AL,0x20 
13C7                          L$157:
13C7    8E 46 F6                  MOV         ES,word ptr -0xa[BP] 
13CA    26 8A 54 03               MOV         DL,byte ptr ES:0x3[SI] 
13CE    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
13D1    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
13D5    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
13D8    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
13DB    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
13DE    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
13E3    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
13E6    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
13E9    26 3A 55 03               CMP         DL,byte ptr ES:0x3[DI] 
13ED    76 02                     JBE         L$158 
13EF    0C 10                     OR          AL,0x10 
13F1                          L$158:
13F1    8E 46 F6                  MOV         ES,word ptr -0xa[BP] 
13F4    26 8A 54 04               MOV         DL,byte ptr ES:0x4[SI] 
13F8    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
13FB    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
13FF    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
1402    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
1405    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
1408    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
140D    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
1410    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
1413    26 3A 55 04               CMP         DL,byte ptr ES:0x4[DI] 
1417    76 02                     JBE         L$159 
1419    0C 08                     OR          AL,0x08 
141B                          L$159:
141B    8E 46 F6                  MOV         ES,word ptr -0xa[BP] 
141E    26 8A 54 05               MOV         DL,byte ptr ES:0x5[SI] 
1422    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
1425    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
1429    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
142C    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
142F    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
1432    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
1437    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
143A    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
143D    26 3A 55 05               CMP         DL,byte ptr ES:0x5[DI] 
1441    76 02                     JBE         L$160 
1443    0C 04                     OR          AL,0x04 
1445                          L$160:
1445    8E 46 F6                  MOV         ES,word ptr -0xa[BP] 
1448    26 8A 54 06               MOV         DL,byte ptr ES:0x6[SI] 
144C    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
144F    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
1453    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
1456    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
1459    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
145C    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
1461    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
1464    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
1467    26 3A 55 06               CMP         DL,byte ptr ES:0x6[DI] 
146B    76 02                     JBE         L$161 
146D    0C 02                     OR          AL,0x02 
146F                          L$161:
146F    8E 46 F6                  MOV         ES,word ptr -0xa[BP] 
1472    26 8A 54 07               MOV         DL,byte ptr ES:0x7[SI] 
1476    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
1479    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
147D    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
1480    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
1483    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
1486    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
148B    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
148E    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
1491    26 3A 55 07               CMP         DL,byte ptr ES:0x7[DI] 
1495    76 02                     JBE         L$162 
1497    0C 01                     OR          AL,0x01 
1499                          L$162:
1499    88 07                     MOV         byte ptr [BX],AL 
149B    43                        INC         BX 
149C    83 C6 08                  ADD         SI,0x0008 
149F    83 C1 08                  ADD         CX,0x0008 
14A2    FF 4E E6                  DEC         word ptr -0x1a[BP] 
14A5    E9 7C FE                  JMP         L$150 
14A8                          L$163:
14A8    89 CA                     MOV         DX,CX 
14AA    30 EE                     XOR         DH,CH 
14AC    80 E2 0F                  AND         DL,0x0f 
14AF    89 56 FE                  MOV         word ptr -0x2[BP],DX 
14B2    30 C0                     XOR         AL,AL 
14B4                          L$164:
14B4    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
14B7    8B 76 A8                  MOV         SI,word ptr -0x58[BP] 
14BA    26 3B 8C D4 6B            CMP         CX,word ptr ES:0x6bd4[SI] 
14BF    7D 4B                     JGE         L$167 
14C1    01 CE                     ADD         SI,CX 
14C3    26 8A 94 54 64            MOV         DL,byte ptr ES:0x6454[SI] 
14C8    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
14CB    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
14CF    8B 76 A8                  MOV         SI,word ptr -0x58[BP] 
14D2    03 76 BC                  ADD         SI,word ptr -0x44[BP] 
14D5    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
14D8    89 56 B8                  MOV         word ptr -0x48[BP],DX 
14DB    8B 7E F0                  MOV         DI,word ptr -0x10[BP] 
14DE    03 7E FE                  ADD         DI,word ptr -0x2[BP] 
14E1    26 8A 94 0F 03            MOV         DL,byte ptr ES:0x30f[SI] 
14E6    8E 46 B8                  MOV         ES,word ptr -0x48[BP] 
14E9    26 3A 15                  CMP         DL,byte ptr ES:[DI] 
14EC    76 02                     JBE         L$165 
14EE    08 E0                     OR          AL,AH 
14F0                          L$165:
14F0    D0 EC                     SHR         AH,0x01 
14F2    84 E4                     TEST        AH,AH 
14F4    75 07                     JNE         L$166 
14F6    88 07                     MOV         byte ptr [BX],AL 
14F8    30 C0                     XOR         AL,AL 
14FA    B4 80                     MOV         AH,0x80 
14FC    43                        INC         BX 
14FD                          L$166:
14FD    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1500    42                        INC         DX 
1501    30 F6                     XOR         DH,DH 
1503    80 E2 0F                  AND         DL,0x0f 
1506    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1509    41                        INC         CX 
150A    EB A8                     JMP         L$164 
150C                          L$167:
150C    80 FC 80                  CMP         AH,0x80 
150F    74 36                     JE          L$170 
1511    E9 3D 03                  JMP         L$194 
1514                          L$168:
1514    26 83 BD E0 6B 00         CMP         word ptr ES:0x6be0[DI],0x0000 
151A    74 2E                     JE          L$171 
151C    26 8B 95 D4 6B            MOV         DX,word ptr ES:0x6bd4[DI] 
1521    26 3B 95 D6 6B            CMP         DX,word ptr ES:0x6bd6[DI] 
1526    75 22                     JNE         L$171 
1528    B1 03                     MOV         CL,0x03 
152A    8E 46 EE                  MOV         ES,word ptr -0x12[BP] 
152D    26 8B 14                  MOV         DX,word ptr ES:[SI] 
1530    D3 EA                     SHR         DX,CL 
1532    89 56 E4                  MOV         word ptr -0x1c[BP],DX 
1535    31 C9                     XOR         CX,CX 
1537                          L$169:
1537    83 7E E4 00               CMP         word ptr -0x1c[BP],0x0000 
153B    74 10                     JE          L$172 
153D    F6 C1 08                  TEST        CL,0x08 
1540    74 0E                     JE          L$173 
1542    BA 08 00                  MOV         DX,0x0008 
1545    EB 0B                     JMP         L$174 
1547                          L$170:
1547    E9 09 03                  JMP         L$195 
154A                          L$171:
154A    E9 5C 02                  JMP         L$188 
154D                          L$172:
154D    E9 D9 01                  JMP         L$183 
1550                          L$173:
1550    31 D2                     XOR         DX,DX 
1552                          L$174:
1552    8B 76 F2                  MOV         SI,word ptr -0xe[BP] 
1555    89 76 FA                  MOV         word ptr -0x6[BP],SI 
1558    8B 76 F0                  MOV         SI,word ptr -0x10[BP] 
155B    01 D6                     ADD         SI,DX 
155D    30 C0                     XOR         AL,AL 
155F    89 CA                     MOV         DX,CX 
1561    D1 E2                     SHL         DX,0x01 
1563    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
1566    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
1569    01 D7                     ADD         DI,DX 
156B    8B 56 A8                  MOV         DX,word ptr -0x58[BP] 
156E    26 03 95 D4 66            ADD         DX,word ptr ES:0x66d4[DI] 
1573    89 D7                     MOV         DI,DX 
1575    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
157A    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
157D    88 46 BD                  MOV         byte ptr -0x43[BP],AL 
1580    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
1583    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
1586    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
158B    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
158E    26 3A 14                  CMP         DL,byte ptr ES:[SI] 
1591    76 02                     JBE         L$175 
1593    B0 80                     MOV         AL,0x80 
1595                          L$175:
1595    89 CA                     MOV         DX,CX 
1597    D1 E2                     SHL         DX,0x01 
1599    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
159C    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
159F    01 D7                     ADD         DI,DX 
15A1    8B 56 A8                  MOV         DX,word ptr -0x58[BP] 
15A4    26 03 95 D6 66            ADD         DX,word ptr ES:0x66d6[DI] 
15A9    89 D7                     MOV         DI,DX 
15AB    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
15B0    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
15B3    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
15B7    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
15BA    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
15BD    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
15C2    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
15C5    26 3A 54 01               CMP         DL,byte ptr ES:0x1[SI] 
15C9    76 02                     JBE         L$176 
15CB    0C 40                     OR          AL,0x40 
15CD                          L$176:
15CD    89 CA                     MOV         DX,CX 
15CF    D1 E2                     SHL         DX,0x01 
15D1    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
15D4    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
15D7    01 D7                     ADD         DI,DX 
15D9    8B 56 A8                  MOV         DX,word ptr -0x58[BP] 
15DC    26 03 95 D8 66            ADD         DX,word ptr ES:0x66d8[DI] 
15E1    89 D7                     MOV         DI,DX 
15E3    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
15E8    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
15EB    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
15EF    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
15F2    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
15F5    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
15FA    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
15FD    26 3A 54 02               CMP         DL,byte ptr ES:0x2[SI] 
1601    76 02                     JBE         L$177 
1603    0C 20                     OR          AL,0x20 
1605                          L$177:
1605    89 CA                     MOV         DX,CX 
1607    D1 E2                     SHL         DX,0x01 
1609    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
160C    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
160F    01 D7                     ADD         DI,DX 
1611    8B 56 A8                  MOV         DX,word ptr -0x58[BP] 
1614    26 03 95 DA 66            ADD         DX,word ptr ES:0x66da[DI] 
1619    89 D7                     MOV         DI,DX 
161B    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
1620    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
1623    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
1627    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
162A    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
162D    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
1632    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1635    26 3A 54 03               CMP         DL,byte ptr ES:0x3[SI] 
1639    76 02                     JBE         L$178 
163B    0C 10                     OR          AL,0x10 
163D                          L$178:
163D    89 CA                     MOV         DX,CX 
163F    D1 E2                     SHL         DX,0x01 
1641    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
1644    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
1647    01 D7                     ADD         DI,DX 
1649    8B 56 A8                  MOV         DX,word ptr -0x58[BP] 
164C    26 03 95 DC 66            ADD         DX,word ptr ES:0x66dc[DI] 
1651    89 D7                     MOV         DI,DX 
1653    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
1658    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
165B    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
165F    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
1662    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
1665    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
166A    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
166D    26 3A 54 04               CMP         DL,byte ptr ES:0x4[SI] 
1671    76 02                     JBE         L$179 
1673    0C 08                     OR          AL,0x08 
1675                          L$179:
1675    89 CA                     MOV         DX,CX 
1677    D1 E2                     SHL         DX,0x01 
1679    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
167C    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
167F    01 D7                     ADD         DI,DX 
1681    8B 56 A8                  MOV         DX,word ptr -0x58[BP] 
1684    26 03 95 DE 66            ADD         DX,word ptr ES:0x66de[DI] 
1689    89 D7                     MOV         DI,DX 
168B    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
1690    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
1693    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
1697    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
169A    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
169D    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
16A2    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
16A5    26 3A 54 05               CMP         DL,byte ptr ES:0x5[SI] 
16A9    76 02                     JBE         L$180 
16AB    0C 04                     OR          AL,0x04 
16AD                          L$180:
16AD    89 CA                     MOV         DX,CX 
16AF    D1 E2                     SHL         DX,0x01 
16B1    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
16B4    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
16B7    01 D7                     ADD         DI,DX 
16B9    8B 56 A8                  MOV         DX,word ptr -0x58[BP] 
16BC    26 03 95 E0 66            ADD         DX,word ptr ES:0x66e0[DI] 
16C1    89 D7                     MOV         DI,DX 
16C3    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
16C8    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
16CB    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
16CF    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
16D2    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
16D5    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
16DA    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
16DD    26 3A 54 06               CMP         DL,byte ptr ES:0x6[SI] 
16E1    76 02                     JBE         L$181 
16E3    0C 02                     OR          AL,0x02 
16E5                          L$181:
16E5    89 CA                     MOV         DX,CX 
16E7    D1 E2                     SHL         DX,0x01 
16E9    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
16EC    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
16EF    01 D7                     ADD         DI,DX 
16F1    8B 56 A8                  MOV         DX,word ptr -0x58[BP] 
16F4    26 03 95 E2 66            ADD         DX,word ptr ES:0x66e2[DI] 
16F9    89 D7                     MOV         DI,DX 
16FB    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
1700    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
1703    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
1707    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
170A    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
170D    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
1712    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1715    26 3A 54 07               CMP         DL,byte ptr ES:0x7[SI] 
1719    76 02                     JBE         L$182 
171B    0C 01                     OR          AL,0x01 
171D                          L$182:
171D    88 07                     MOV         byte ptr [BX],AL 
171F    43                        INC         BX 
1720    83 C1 08                  ADD         CX,0x0008 
1723    FF 4E E4                  DEC         word ptr -0x1c[BP] 
1726    E9 0E FE                  JMP         L$169 
1729                          L$183:
1729    89 CA                     MOV         DX,CX 
172B    30 EE                     XOR         DH,CH 
172D    80 E2 0F                  AND         DL,0x0f 
1730    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1733    30 C0                     XOR         AL,AL 
1735                          L$184:
1735    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
1738    8B 76 A8                  MOV         SI,word ptr -0x58[BP] 
173B    26 8B 74 04               MOV         SI,word ptr ES:0x4[SI] 
173F    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
1742    26 8E 45 06               MOV         ES,word ptr ES:0x6[DI] 
1746    26 3B 0C                  CMP         CX,word ptr ES:[SI] 
1749    72 03                     JB          L$185 
174B    E9 BE FD                  JMP         L$167 
174E                          L$185:
174E    89 CA                     MOV         DX,CX 
1750    D1 E2                     SHL         DX,0x01 
1752    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
1755    89 FE                     MOV         SI,DI 
1757    01 D6                     ADD         SI,DX 
1759    26 03 BC D4 66            ADD         DI,word ptr ES:0x66d4[SI] 
175E    89 FE                     MOV         SI,DI 
1760    26 8A 94 54 64            MOV         DL,byte ptr ES:0x6454[SI] 
1765    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
1768    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
176C    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
176F    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
1772    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
1775    89 56 BC                  MOV         word ptr -0x44[BP],DX 
1778    8B 76 F0                  MOV         SI,word ptr -0x10[BP] 
177B    03 76 FE                  ADD         SI,word ptr -0x2[BP] 
177E    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
1783    8E 46 BC                  MOV         ES,word ptr -0x44[BP] 
1786    26 3A 14                  CMP         DL,byte ptr ES:[SI] 
1789    76 02                     JBE         L$186 
178B    08 E0                     OR          AL,AH 
178D                          L$186:
178D    D0 EC                     SHR         AH,0x01 
178F    84 E4                     TEST        AH,AH 
1791    75 07                     JNE         L$187 
1793    88 07                     MOV         byte ptr [BX],AL 
1795    30 C0                     XOR         AL,AL 
1797    B4 80                     MOV         AH,0x80 
1799    43                        INC         BX 
179A                          L$187:
179A    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
179D    42                        INC         DX 
179E    30 F6                     XOR         DH,DH 
17A0    80 E2 0F                  AND         DL,0x0f 
17A3    89 56 FE                  MOV         word ptr -0x2[BP],DX 
17A6    41                        INC         CX 
17A7    EB 8C                     JMP         L$184 
17A9                          L$188:
17A9    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
17AC    8B 76 A8                  MOV         SI,word ptr -0x58[BP] 
17AF    26 8B 94 D4 6B            MOV         DX,word ptr ES:0x6bd4[SI] 
17B4    D1 E2                     SHL         DX,0x01 
17B6    89 56 DE                  MOV         word ptr -0x22[BP],DX 
17B9    26 8B 74 04               MOV         SI,word ptr ES:0x4[SI] 
17BD    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
17C0    26 8E 45 06               MOV         ES,word ptr ES:0x6[DI] 
17C4    26 8B 14                  MOV         DX,word ptr ES:[SI] 
17C7    D1 E2                     SHL         DX,0x01 
17C9    89 56 C6                  MOV         word ptr -0x3a[BP],DX 
17CC    8B 4E DE                  MOV         CX,word ptr -0x22[BP] 
17CF    26 2B 0C                  SUB         CX,word ptr ES:[SI] 
17D2    31 F6                     XOR         SI,SI 
17D4    89 76 E8                  MOV         word ptr -0x18[BP],SI 
17D7    EB 06                     JMP         L$190 
17D9                          L$189:
17D9    03 4E DE                  ADD         CX,word ptr -0x22[BP] 
17DC    FF 46 E8                  INC         word ptr -0x18[BP] 
17DF                          L$190:
17DF    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
17E2    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
17E5    26 8B 55 04               MOV         DX,word ptr ES:0x4[DI] 
17E9    89 56 BC                  MOV         word ptr -0x44[BP],DX 
17EC    26 8E 45 06               MOV         ES,word ptr ES:0x6[DI] 
17F0    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
17F3    8B 7E BC                  MOV         DI,word ptr -0x44[BP] 
17F6    26 3B 15                  CMP         DX,word ptr ES:[DI] 
17F9    73 51                     JAE         L$193 
17FB    8E 46 A6                  MOV         ES,word ptr -0x5a[BP] 
17FE    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
1801    01 F7                     ADD         DI,SI 
1803    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
1808    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
180B    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
180F    8B 7E A8                  MOV         DI,word ptr -0x58[BP] 
1812    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
1815    26 8A B5 0F 03            MOV         DH,byte ptr ES:0x30f[DI] 
181A    C4 7E F0                  LES         DI,dword ptr -0x10[BP] 
181D    03 7E FE                  ADD         DI,word ptr -0x2[BP] 
1820    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
1823    38 D6                     CMP         DH,DL 
1825    76 02                     JBE         L$191 
1827    08 E0                     OR          AL,AH 
1829                          L$191:
1829    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
182C    42                        INC         DX 
182D    30 F6                     XOR         DH,DH 
182F    80 E2 0F                  AND         DL,0x0f 
1832    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1835    D0 EC                     SHR         AH,0x01 
1837    84 E4                     TEST        AH,AH 
1839    75 07                     JNE         L$192 
183B    88 07                     MOV         byte ptr [BX],AL 
183D    30 C0                     XOR         AL,AL 
183F    B4 80                     MOV         AH,0x80 
1841    43                        INC         BX 
1842                          L$192:
1842    85 C9                     TEST        CX,CX 
1844    7E 93                     JLE         L$189 
1846    46                        INC         SI 
1847    2B 4E C6                  SUB         CX,word ptr -0x3a[BP] 
184A    EB F6                     JMP         L$192 
184C                          L$193:
184C    80 FC 80                  CMP         AH,0x80 
184F    74 02                     JE          L$195 
1851                          L$194:
1851    88 07                     MOV         byte ptr [BX],AL 
1853                          L$195:
1853    8C D2                     MOV         DX,SS 
1855    8D 46 AA                  LEA         AX,-0x56[BP] 
1858    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
185D    E9 0C F4                  JMP         L$100 

Routine Size: 2383 bytes,    Routine Base: Gif_TEXT + 0F11

No disassembly errors

List of external references

SYMBOL
-------
__I4D			0E62 0E7E 
__I4M			0E45 0E73 
bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned )
			0095 0323 03EB 04F2 09A2 0A35 
bool far ImageDecoder::SkipBytes( char unsigned far * far *, int unsigned far &, int unsigned )
			09E0 
char signed const far ImageDecoder::colourDitherMatrix[]
			0CA5 
char unsigned const far ImageDecoder::greyDitherMatrix[]
			12F7 
int far GifDecoder::CalculateLineIndex( int )
			0E10 
MemBlockAllocator far MemoryManager::pageBlockAllocator
			0169 01EF 
MemBlockHandle far MemBlockAllocator::Allocate( short unsigned )
			0171 01F7 
memcmp_			00B1 00CD 
memset_			02BE 
VideoDriver far * far Platform::video
			0BC6 0C85 
void (far * const far __vftbl[])()
			001F 0024 
void (far * const far __vftbl[])()
			0029 002E 
void far * far MemBlockHandle::GetPtr()
			029C 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			01C8 0279 0F48 0F80 
void far GifDecoder::BuildColourDitherLUT( int )
			0BED 
void far GifDecoder::BuildPaletteLUT( int )
			0386 0555 
void far GifDecoder::BuildXScaleBuffer()
			04A0 
void far GifDecoder::EmitLine( int )
			0E2F 0E92 0EAF 0EE9 
void far GifDecoder::ProcessLineBuffer()
			07C5 094E 
void far ImageDecoder::CalculateImageDimensions( int, int )
			011A 
void far MemBlockHandle::Commit()
			0244 02C8 1859 
void far Platform::FatalError( char const far *, ... )
			08B6 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Gif_DATA1 PARA USE16 00000000 bytes

Segment: Gif_DATA2 BYTE USE16 000001BB bytes
0000                          L$196:
0000    47 49 46 38 39 61 00                            GIF89a.
0007                          L$197:
0007    47 49 46 38 37 61 00                            GIF87a.
000E                          L$198:
000E    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
001E    47 69 66 2E 63 70 70 00                         Gif.cpp.
0026                          L$199:
0026    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
0036    47 69 66 2E 63 70 70 00 47 49 46 20 64 65 73 63 Gif.cpp.GIF desc
0046    72 69 70 74 6F 72 20 78 3D 25 75 20 79 3D 25 75 riptor x=%u y=%u
0056    20 77 3D 25 75 20 68 3D 25 75 20 73 63 72 65 65  w=%u h=%u scree
0066    6E 3D 25 75 78 25 75 20 6F 75 74 70 75 74 3D 25 n=%ux%u output=%
0076    75 78 25 75 20 69 6E 74 65 72 6C 61 63 65 3D 25 ux%u interlace=%
0086    75 00                                           u.
0088                          L$200:
0088    53 74 61 63 6B 20 6F 76 65 72 66 6C 6F 77 20 69 Stack overflow i
0098    6E 20 47 49 46 20 64 65 63 6F 64 69 6E 67 00 47 n GIF decoding.G
00A8    49 46 20 73 6B 69 70 2D 65 78 74 72 61 2D 6C 69 IF skip-extra-li
00B8    6E 65 20 6C 69 6E 65 3D 25 64 20 64 65 73 63 48 ne line=%d descH
00C8    3D 25 75 20 73 63 72 65 65 6E 48 3D 25 75 20 6F =%u screenH=%u o
00D8    75 74 70 75 74 48 3D 25 75 00 47 49 46 20 65 6D utputH=%u.GIF em
00E8    69 74 20 73 6B 69 70 2D 79 20 79 3D 25 64 20 6F it skip-y y=%d o
00F8    75 74 70 75 74 48 3D 25 75 20 64 65 73 63 48 3D utputH=%u descH=
0108    25 75 20 73 63 72 65 65 6E 48 3D 25 75 20 70 72 %u screenH=%u pr
0118    6F 63 65 73 73 65 64 3D 25 64 00                ocessed=%d.
0123                          L$201:
0123    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
0133    47 69 66 2E 63 70 70 00 47 49 46 20 65 6D 69 74 Gif.cpp.GIF emit
0143    20 62 61 64 2D 6C 69 6E 65 20 79 3D 25 64 20 6F  bad-line y=%d o
0153    75 74 70 75 74 48 3D 25 75 20 64 65 73 63 48 3D utputH=%u descH=
0163    25 75 20 73 63 72 65 65 6E 48 3D 25 75 20 70 72 %u screenH=%u pr
0173    6F 63 65 73 73 65 64 3D 25 64 20 72 61 77 3D 25 ocessed=%d raw=%
0183    30 32 78 20 25 30 32 78 20 25 30 32 78 20 25 30 02x %02x %02x %0
0193    32 78 20 25 30 32 78 20 74 79 70 65 3D 25 75 00 2x %02x type=%u.
01A3                          L$202:
01A3    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
01B3    47 69 66 2E 63 70 70 00                         Gif.cpp.

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Gif_DATA1' 00000008 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far ImageDecoder::Process( char unsigned far *, int unsigned )

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'Gif_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$203 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$204 
0018                          L$203:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$205 
0026                          L$204:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$205:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'Gif_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$206 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$207 
0018                          L$206:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$208 
0026                          L$207:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$208:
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

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Gif_DATA1' 00000008 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far GifDecoder::Process( char unsigned far *, int unsigned )

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
far GifDecoder::GifDecoder()
			Gif_TEXT		00000000
int far GifDecoder::CalculateLineIndex( int )
			Gif_TEXT		00000D67
void far GifDecoder::BuildColourDitherLUT( int )
			Gif_TEXT		00000C73
void far GifDecoder::BuildPaletteLUT( int )
			Gif_TEXT		00000B69
void far GifDecoder::BuildXScaleBuffer()
			Gif_TEXT		00000AE1
void far GifDecoder::ClearDictionary()
			Gif_TEXT		00000AD0
void far GifDecoder::EmitLine( int )
			Gif_TEXT		00000F11
void far GifDecoder::Process( char unsigned far *, int unsigned )
			Gif_TEXT		0000005C
void far GifDecoder::ProcessLineBuffer()
			Gif_TEXT		00000DC9
