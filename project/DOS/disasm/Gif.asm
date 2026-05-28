Module: F:\DOS\MICROWEB\dev\src\Image\Gif.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Gif_TEXT BYTE USE16 0000193E bytes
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
0046    CC 03                                           DW	offset L$32
0048    26 05                                           DW	offset L$42
004A    B2 05                                           DW	offset L$44
004C    B2 03                                           DW	offset L$31
004E    84 06                                           DW	offset L$48
0050    AB 06                                           DW	offset L$50
0052    CF 09                                           DW	offset L$75
0054    0F 0A                                           DW	offset L$78
0056    DE 0A                                           DW	offset L$85
0058    01 0B                                           DW	offset L$87
005A    61 0A                                           DW	offset L$83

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
0076    E9 C0 09                  JMP         L$81 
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
00A1    BB 00 00                  MOV         BX,offset L$200 
00A4    B9 00 00                  MOV         CX,Gif_DATA2 
00A7    8B 56 DA                  MOV         DX,word ptr -0x26[BP] 
00AA    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
00AD    05 17 64                  ADD         AX,0x6417 
00B0    9A 00 00 00 00            CALL        memcmp_ 
00B5    85 C0                     TEST        AX,AX 
00B7    74 29                     JE          L$6 
00B9    B8 06 00                  MOV         AX,0x0006 
00BC    50                        PUSH        AX 
00BD    BB 07 00                  MOV         BX,offset L$201 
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
00DF    E9 29 0A                  JMP         L$88 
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
0109    E9 2D 09                  JMP         L$81 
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
016D    8D 76 E6                  LEA         SI,-0x1a[BP] 
0170    9A 00 00 00 00            CALL        MemBlockHandle far MemBlockAllocator::Allocate( short unsigned ) 
0175    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0178    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
017B    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
017E    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
0181    8E 44 06                  MOV         ES,word ptr 0x6[SI] 
0184    8D 7F 08                  LEA         DI,0x8[BX] 
0187    16                        PUSH        SS 
0188    1F                        POP         DS 
0189    8D 76 E6                  LEA         SI,-0x1a[BP] 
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
01C1    BB 0E 00                  MOV         BX,offset L$202 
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
01F3    8D 76 DE                  LEA         SI,-0x22[BP] 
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
0210    8D 76 DE                  LEA         SI,-0x22[BP] 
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
0270    BB 26 00                  MOV         BX,offset L$203 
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
02FD    E9 39 07                  JMP         L$81 
0300                          L$24:
0300    C6 47 0E 05               MOV         byte ptr 0xe[BX],0x05 
0304    E9 32 07                  JMP         L$81 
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
03AF    E9 87 06                  JMP         L$81 
03B2                          L$31:
03B2    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
03B5    8A 07                     MOV         AL,byte ptr [BX] 
03B7    89 4E F6                  MOV         word ptr -0xa[BP],CX 
03BA    89 56 0A                  MOV         word ptr 0xa[BP],DX 
03BD    3C 3B                     CMP         AL,0x3b 
03BF    74 DB                     JE          L$28 
03C1    3C 2C                     CMP         AL,0x2c 
03C3    74 CB                     JE          L$26 
03C5    3C 21                     CMP         AL,0x21 
03C7    74 DC                     JE          L$29 
03C9    E9 09 FD                  JMP         L$3 
03CC                          L$32:
03CC    B8 09 00                  MOV         AX,0x0009 
03CF    50                        PUSH        AX 
03D0    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
03D3    05 2C 64                  ADD         AX,0x642c 
03D6    1E                        PUSH        DS 
03D7    50                        PUSH        AX 
03D8    8D 56 0A                  LEA         DX,0xa[BP] 
03DB    16                        PUSH        SS 
03DC    52                        PUSH        DX 
03DD    8C D1                     MOV         CX,SS 
03DF    8D 5E F6                  LEA         BX,-0xa[BP] 
03E2    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
03E5    8C DA                     MOV         DX,DS 
03E7    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
03EC    84 C0                     TEST        AL,AL 
03EE    74 BF                     JE          L$30 
03F0    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
03F3    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
03F6    F6 87 34 64 40            TEST        byte ptr 0x6434[BX],0x40 
03FB    74 05                     JE          L$33 
03FD    B8 01 00                  MOV         AX,0x0001 
0400    EB 02                     JMP         L$34 
0402                          L$33:
0402    31 C0                     XOR         AX,AX 
0404                          L$34:
0404    50                        PUSH        AX 
0405    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0408    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
040B    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
040E    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
0411    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
0414    FF 77 02                  PUSH        word ptr 0x2[BX] 
0417    FF 37                     PUSH        word ptr [BX] 
0419    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
041C    89 F3                     MOV         BX,SI 
041E    FF B7 1F 64               PUSH        word ptr 0x641f[BX] 
0422    FF B7 1D 64               PUSH        word ptr 0x641d[BX] 
0426    FF B7 32 64               PUSH        word ptr 0x6432[BX] 
042A    FF B7 30 64               PUSH        word ptr 0x6430[BX] 
042E    FF B7 2E 64               PUSH        word ptr 0x642e[BX] 
0432    FF B7 2C 64               PUSH        word ptr 0x642c[BX] 
0436    B8 00 00                  MOV         AX,Gif_DATA2 
0439    50                        PUSH        AX 
043A    B8 3E 00                  MOV         AX,offset L$204 
043D    50                        PUSH        AX 
043E    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0443    83 C4 16                  ADD         SP,0x0016 
0446    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0449    83 BF 30 64 00            CMP         word ptr 0x6430[BX],0x0000 
044E    75 03                     JNE         L$36 
0450                          L$35:
0450    E9 82 FC                  JMP         L$3 
0453                          L$36:
0453    83 BF 32 64 00            CMP         word ptr 0x6432[BX],0x0000 
0458    74 F6                     JE          L$35 
045A    C7 87 DA 6B 01 00         MOV         word ptr 0x6bda[BX],0x0001 
0460    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0463    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0466                          L$37:
0466    8B 87 30 64               MOV         AX,word ptr 0x6430[BX] 
046A    31 D2                     XOR         DX,DX 
046C    F7 B7 DA 6B               DIV         word ptr 0x6bda[BX] 
0470    3D 80 02                  CMP         AX,0x0280 
0473    76 06                     JBE         L$38 
0475    FF 87 DA 6B               INC         word ptr 0x6bda[BX] 
0479    EB EB                     JMP         L$37 
047B                          L$38:
047B    C7 87 50 64 00 00         MOV         word ptr 0x6450[BX],0x0000 
0481    8B 87 50 64               MOV         AX,word ptr 0x6450[BX] 
0485    89 87 4E 64               MOV         word ptr 0x644e[BX],AX 
0489    C7 87 52 64 00 00         MOV         word ptr 0x6452[BX],0x0000 
048F    C7 87 D8 6B 00 00         MOV         word ptr 0x6bd8[BX],0x0000 
0495    C7 87 D4 6B 00 00         MOV         word ptr 0x6bd4[BX],0x0000 
049B    C7 87 DE 6B 00 00         MOV         word ptr 0x6bde[BX],0x0000 
04A1    C7 87 DC 6B 00 00         MOV         word ptr 0x6bdc[BX],0x0000 
04A7    C7 87 E2 6B 00 00         MOV         word ptr 0x6be2[BX],0x0000 
04AD    C7 87 E4 6B 00 00         MOV         word ptr 0x6be4[BX],0x0000 
04B3    83 BF 2C 64 00            CMP         word ptr 0x642c[BX],0x0000 
04B8    75 1B                     JNE         L$39 
04BA    83 BF 2E 64 00            CMP         word ptr 0x642e[BX],0x0000 
04BF    75 14                     JNE         L$39 
04C1    8B 87 30 64               MOV         AX,word ptr 0x6430[BX] 
04C5    3B 87 1D 64               CMP         AX,word ptr 0x641d[BX] 
04C9    75 0A                     JNE         L$39 
04CB    8B 87 32 64               MOV         AX,word ptr 0x6432[BX] 
04CF    3B 87 1F 64               CMP         AX,word ptr 0x641f[BX] 
04D3    74 13                     JE          L$40 
04D5                          L$39:
04D5    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
04D8    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
04DB    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
04DE    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
04E1    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
04E4    C6 47 14 01               MOV         byte ptr 0x14[BX],0x01 
04E8                          L$40:
04E8    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
04EB    8B 56 DA                  MOV         DX,word ptr -0x26[BP] 
04EE    0E                        PUSH        CS 
04EF    E8 00 00                  CALL        void far GifDecoder::BuildXScaleBuffer() 
04F2    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
04F5    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
04F8    F6 87 34 64 80            TEST        byte ptr 0x6434[BX],0x80 
04FD    74 20                     JE          L$41 
04FF    C6 47 0E 03               MOV         byte ptr 0xe[BX],0x03 
0503    C7 87 24 64 00 00         MOV         word ptr 0x6424[BX],0x0000 
0509    8A 8F 34 64               MOV         CL,byte ptr 0x6434[BX] 
050D    80 E1 07                  AND         CL,0x07 
0510    30 ED                     XOR         CH,CH 
0512    41                        INC         CX 
0513    B8 01 00                  MOV         AX,0x0001 
0516    D3 E0                     SHL         AX,CL 
0518    89 87 2A 64               MOV         word ptr 0x642a[BX],AX 
051C    E9 1A 05                  JMP         L$81 
051F                          L$41:
051F    C6 47 0E 04               MOV         byte ptr 0xe[BX],0x04 
0523    E9 13 05                  JMP         L$81 
0526                          L$42:
0526    B8 03 00                  MOV         AX,0x0003 
0529    50                        PUSH        AX 
052A    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
052D    05 26 64                  ADD         AX,0x6426 
0530    1E                        PUSH        DS 
0531    50                        PUSH        AX 
0532    8D 56 0A                  LEA         DX,0xa[BP] 
0535    16                        PUSH        SS 
0536    52                        PUSH        DX 
0537    8C D1                     MOV         CX,SS 
0539    8D 5E F6                  LEA         BX,-0xa[BP] 
053C    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
053F    8C DA                     MOV         DX,DS 
0541    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
0546    84 C0                     TEST        AL,AL 
0548    74 65                     JE          L$43 
054A    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
054D    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0550    8B 87 24 64               MOV         AX,word ptr 0x6424[BX] 
0554    BA 03 00                  MOV         DX,0x0003 
0557    F7 E2                     MUL         DX 
0559    01 C3                     ADD         BX,AX 
055B    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
055E    8A 84 26 64               MOV         AL,byte ptr 0x6426[SI] 
0562    88 47 0F                  MOV         byte ptr 0xf[BX],AL 
0565    89 F3                     MOV         BX,SI 
0567    8B 87 24 64               MOV         AX,word ptr 0x6424[BX] 
056B    BA 03 00                  MOV         DX,0x0003 
056E    F7 E2                     MUL         DX 
0570    01 C3                     ADD         BX,AX 
0572    8A 84 27 64               MOV         AL,byte ptr 0x6427[SI] 
0576    88 47 10                  MOV         byte ptr 0x10[BX],AL 
0579    89 F3                     MOV         BX,SI 
057B    8B 87 24 64               MOV         AX,word ptr 0x6424[BX] 
057F    BA 03 00                  MOV         DX,0x0003 
0582    F7 E2                     MUL         DX 
0584    01 C3                     ADD         BX,AX 
0586    8A 84 28 64               MOV         AL,byte ptr 0x6428[SI] 
058A    88 47 11                  MOV         byte ptr 0x11[BX],AL 
058D    89 F3                     MOV         BX,SI 
058F    FF 87 24 64               INC         word ptr 0x6424[BX] 
0593    8B 87 24 64               MOV         AX,word ptr 0x6424[BX] 
0597    3B 87 2A 64               CMP         AX,word ptr 0x642a[BX] 
059B    75 12                     JNE         L$43 
059D    89 C3                     MOV         BX,AX 
059F    89 F0                     MOV         AX,SI 
05A1    8C DA                     MOV         DX,DS 
05A3    0E                        PUSH        CS 
05A4    E8 00 00                  CALL        void far GifDecoder::BuildPaletteLUT( int ) 
05A7    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
05AA    89 F3                     MOV         BX,SI 
05AC    E9 70 FF                  JMP         L$41 
05AF                          L$43:
05AF    E9 87 04                  JMP         L$81 
05B2                          L$44:
05B2    16                        PUSH        SS 
05B3    1F                        POP         DS 
05B4    8D 5E F6                  LEA         BX,-0xa[BP] 
05B7    8D 76 0A                  LEA         SI,0xa[BP] 
05BA    C4 3F                     LES         DI,dword ptr [BX] 
05BC    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
05BF    FF 07                     INC         word ptr [BX] 
05C1    FF 0C                     DEC         word ptr [SI] 
05C3    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
05C6    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
05C9    88 87 16 14               MOV         byte ptr 0x1416[BX],AL 
05CD    C7 87 3E 64 00 00         MOV         word ptr 0x643e[BX],0x0000 
05D3    8A 8F 16 14               MOV         CL,byte ptr 0x1416[BX] 
05D7    B8 01 00                  MOV         AX,0x0001 
05DA    D3 E0                     SHL         AX,CL 
05DC    89 87 3A 64               MOV         word ptr 0x643a[BX],AX 
05E0    40                        INC         AX 
05E1    89 87 3C 64               MOV         word ptr 0x643c[BX],AX 
05E5    8A 87 16 14               MOV         AL,byte ptr 0x1416[BX] 
05E9    30 E4                     XOR         AH,AH 
05EB    40                        INC         AX 
05EC    89 87 38 64               MOV         word ptr 0x6438[BX],AX 
05F0    89 87 36 64               MOV         word ptr 0x6436[BX],AX 
05F4    89 C1                     MOV         CX,AX 
05F6    B8 01 00                  MOV         AX,0x0001 
05F9    D3 E0                     SHL         AX,CL 
05FB    89 87 44 64               MOV         word ptr 0x6444[BX],AX 
05FF    48                        DEC         AX 
0600    89 87 46 64               MOV         word ptr 0x6446[BX],AX 
0604    C7 87 48 64 00 00         MOV         word ptr 0x6448[BX],0x0000 
060A    C6 87 4A 64 00            MOV         byte ptr 0x644a[BX],0x00 
060F    C7 87 4C 64 00 00         MOV         word ptr 0x644c[BX],0x0000 
0615    C7 87 40 64 FF FF         MOV         word ptr 0x6440[BX],0xffff 
061B    C7 87 42 64 00 00         MOV         word ptr 0x6442[BX],0x0000 
0621    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
0624    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0627    EB 3D                     JMP         L$46 
0629                          L$45:
0629    89 C3                     MOV         BX,AX 
062B    D1 E3                     SHL         BX,0x01 
062D    D1 E3                     SHL         BX,0x01 
062F    03 5E DC                  ADD         BX,word ptr -0x24[BP] 
0632    8A 84 42 64               MOV         AL,byte ptr 0x6442[SI] 
0636    88 87 17 14               MOV         byte ptr 0x1417[BX],AL 
063A    89 F3                     MOV         BX,SI 
063C    8B 9F 42 64               MOV         BX,word ptr 0x6442[BX] 
0640    D1 E3                     SHL         BX,0x01 
0642    D1 E3                     SHL         BX,0x01 
0644    01 F3                     ADD         BX,SI 
0646    C7 87 18 14 FF FF         MOV         word ptr 0x1418[BX],0xffff 
064C    89 F3                     MOV         BX,SI 
064E    8B 9F 42 64               MOV         BX,word ptr 0x6442[BX] 
0652    D1 E3                     SHL         BX,0x01 
0654    D1 E3                     SHL         BX,0x01 
0656    01 F3                     ADD         BX,SI 
0658    8A 84 42 64               MOV         AL,byte ptr 0x6442[SI] 
065C    88 87 1A 14               MOV         byte ptr 0x141a[BX],AL 
0660    89 F3                     MOV         BX,SI 
0662    FF 87 42 64               INC         word ptr 0x6442[BX] 
0666                          L$46:
0666    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0669    8B 87 42 64               MOV         AX,word ptr 0x6442[BX] 
066D    3B 87 3A 64               CMP         AX,word ptr 0x643a[BX] 
0671    7C B6                     JL          L$45 
0673    8B 87 3A 64               MOV         AX,word ptr 0x643a[BX] 
0677    40                        INC         AX 
0678    40                        INC         AX 
0679    89 87 42 64               MOV         word ptr 0x6442[BX],AX 
067D                          L$47:
067D    C6 47 0E 06               MOV         byte ptr 0xe[BX],0x06 
0681    E9 B5 03                  JMP         L$81 
0684                          L$48:
0684    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
0687    8A 07                     MOV         AL,byte ptr [BX] 
0689    89 4E F6                  MOV         word ptr -0xa[BP],CX 
068C    89 56 0A                  MOV         word ptr 0xa[BP],DX 
068F    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0692    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0695    88 87 35 64               MOV         byte ptr 0x6435[BX],AL 
0699    84 C0                     TEST        AL,AL 
069B    75 07                     JNE         L$49 
069D    C6 47 0E 05               MOV         byte ptr 0xe[BX],0x05 
06A1    E9 86 FA                  JMP         L$10 
06A4                          L$49:
06A4    C6 47 0E 07               MOV         byte ptr 0xe[BX],0x07 
06A8    E9 8E 03                  JMP         L$81 
06AB                          L$50:
06AB    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
06AE    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
06B1    80 BF 35 64 00            CMP         byte ptr 0x6435[BX],0x00 
06B6    74 30                     JE          L$51 
06B8    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
06BC    74 2A                     JE          L$51 
06BE    FE 8F 35 64               DEC         byte ptr 0x6435[BX] 
06C2    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
06C5    FF 4E 0A                  DEC         word ptr 0xa[BP] 
06C8    FF 46 F6                  INC         word ptr -0xa[BP] 
06CB    8A 07                     MOV         AL,byte ptr [BX] 
06CD    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
06D0    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
06D3    83 BF 4C 64 08            CMP         word ptr 0x644c[BX],0x0008 
06D8    7D 11                     JGE         L$52 
06DA    30 E4                     XOR         AH,AH 
06DC    8A 8F 4C 64               MOV         CL,byte ptr 0x644c[BX] 
06E0    D3 E0                     SHL         AX,CL 
06E2    09 87 48 64               OR          word ptr 0x6448[BX],AX 
06E6    EB 20                     JMP         L$53 
06E8                          L$51:
06E8    E9 D4 02                  JMP         L$74 
06EB                          L$52:
06EB    88 C2                     MOV         DL,AL 
06ED    30 F6                     XOR         DH,DH 
06EF    8A 8F 4C 64               MOV         CL,byte ptr 0x644c[BX] 
06F3    D3 E2                     SHL         DX,CL 
06F5    09 97 48 64               OR          word ptr 0x6448[BX],DX 
06F9    B9 10 00                  MOV         CX,0x0010 
06FC    2B 8F 4C 64               SUB         CX,word ptr 0x644c[BX] 
0700    30 E4                     XOR         AH,AH 
0702    D3 F8                     SAR         AX,CL 
0704    08 87 4A 64               OR          byte ptr 0x644a[BX],AL 
0708                          L$53:
0708    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
070B    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
070E    83 87 4C 64 08            ADD         word ptr 0x644c[BX],0x0008 
0713                          L$54:
0713    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0716    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0719    8B 87 4C 64               MOV         AX,word ptr 0x644c[BX] 
071D    3B 87 36 64               CMP         AX,word ptr 0x6436[BX] 
0721    7C 88                     JL          L$50 
0723    8B 9F 48 64               MOV         BX,word ptr 0x6448[BX] 
0727    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
072A    23 9C 46 64               AND         BX,word ptr 0x6446[SI] 
072E    89 D8                     MOV         AX,BX 
0730    B9 10 00                  MOV         CX,0x0010 
0733    2B 8C 36 64               SUB         CX,word ptr 0x6436[SI] 
0737    8A 94 4A 64               MOV         DL,byte ptr 0x644a[SI] 
073B    30 F6                     XOR         DH,DH 
073D    89 D6                     MOV         SI,DX 
073F    D3 E6                     SHL         SI,CL 
0741    8B 7E DC                  MOV         DI,word ptr -0x24[BP] 
0744    8B 95 48 64               MOV         DX,word ptr 0x6448[DI] 
0748    8A 8D 36 64               MOV         CL,byte ptr 0x6436[DI] 
074C    D3 EA                     SHR         DX,CL 
074E    09 F2                     OR          DX,SI 
0750    89 FE                     MOV         SI,DI 
0752    89 94 48 64               MOV         word ptr 0x6448[SI],DX 
0756    8A 94 4A 64               MOV         DL,byte ptr 0x644a[SI] 
075A    30 F6                     XOR         DH,DH 
075C    8A 8C 36 64               MOV         CL,byte ptr 0x6436[SI] 
0760    D3 FA                     SAR         DX,CL 
0762    88 94 4A 64               MOV         byte ptr 0x644a[SI],DL 
0766    8B 94 36 64               MOV         DX,word ptr 0x6436[SI] 
076A    29 94 4C 64               SUB         word ptr 0x644c[SI],DX 
076E    3B 9C 3A 64               CMP         BX,word ptr 0x643a[SI] 
0772    75 2D                     JNE         L$55 
0774    89 FB                     MOV         BX,DI 
0776    8B 87 38 64               MOV         AX,word ptr 0x6438[BX] 
077A    89 87 36 64               MOV         word ptr 0x6436[BX],AX 
077E    89 C1                     MOV         CX,AX 
0780    B8 01 00                  MOV         AX,0x0001 
0783    D3 E0                     SHL         AX,CL 
0785    89 87 44 64               MOV         word ptr 0x6444[BX],AX 
0789    48                        DEC         AX 
078A    89 87 46 64               MOV         word ptr 0x6446[BX],AX 
078E    8B 87 3A 64               MOV         AX,word ptr 0x643a[BX] 
0792    40                        INC         AX 
0793    40                        INC         AX 
0794    89 87 42 64               MOV         word ptr 0x6442[BX],AX 
0798    C7 87 40 64 FF FF         MOV         word ptr 0x6440[BX],0xffff 
079E    E9 72 FF                  JMP         L$54 
07A1                          L$55:
07A1    3B 9C 3C 64               CMP         BX,word ptr 0x643c[SI] 
07A5    75 03                     JNE         L$57 
07A7                          L$56:
07A7    E9 69 FF                  JMP         L$54 
07AA                          L$57:
07AA    81 FB 00 10               CMP         BX,0x1000 
07AE    7C 05                     JL          L$58 
07B0    89 FB                     MOV         BX,DI 
07B2    E9 26 F9                  JMP         L$4 
07B5                          L$58:
07B5    83 BC 40 64 00            CMP         word ptr 0x6440[SI],0x0000 
07BA    7D 69                     JGE         L$61 
07BC    3B 9C 3A 64               CMP         BX,word ptr 0x643a[SI] 
07C0    7D 63                     JGE         L$61 
07C2    89 9C 40 64               MOV         word ptr 0x6440[SI],BX 
07C6    89 FB                     MOV         BX,DI 
07C8    8B 97 DA 6B               MOV         DX,word ptr 0x6bda[BX] 
07CC    4A                        DEC         DX 
07CD    3B 97 DC 6B               CMP         DX,word ptr 0x6bdc[BX] 
07D1    75 1B                     JNE         L$59 
07D3    8B 9F D4 6B               MOV         BX,word ptr 0x6bd4[BX] 
07D7    8D 57 01                  LEA         DX,0x1[BX] 
07DA    89 94 D4 6B               MOV         word ptr 0x6bd4[SI],DX 
07DE    01 FB                     ADD         BX,DI 
07E0    88 87 54 64               MOV         byte ptr 0x6454[BX],AL 
07E4    89 FB                     MOV         BX,DI 
07E6    C7 87 DC 6B 00 00         MOV         word ptr 0x6bdc[BX],0x0000 
07EC    EB 04                     JMP         L$60 
07EE                          L$59:
07EE    FF 87 DC 6B               INC         word ptr 0x6bdc[BX] 
07F2                          L$60:
07F2    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
07F5    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
07F8    FF 87 DE 6B               INC         word ptr 0x6bde[BX] 
07FC    8B 87 DE 6B               MOV         AX,word ptr 0x6bde[BX] 
0800    3B 87 30 64               CMP         AX,word ptr 0x6430[BX] 
0804    75 A1                     JNE         L$56 
0806    89 D8                     MOV         AX,BX 
0808    8C DA                     MOV         DX,DS 
080A    0E                        PUSH        CS 
080B    E8 00 00                  CALL        void far GifDecoder::ProcessLineBuffer() 
080E    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0811    C7 87 D4 6B 00 00         MOV         word ptr 0x6bd4[BX],0x0000 
0817    C7 87 DE 6B 00 00         MOV         word ptr 0x6bde[BX],0x0000 
081D    C7 87 DC 6B 00 00         MOV         word ptr 0x6bdc[BX],0x0000 
0823    EB 82                     JMP         L$56 
0825                          L$61:
0825    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0828    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
082B    83 BF 40 64 FF            CMP         word ptr 0x6440[BX],0xffff 
0830    7E 19                     JLE         L$63 
0832    81 BF 42 64 00 10         CMP         word ptr 0x6442[BX],0x1000 
0838    7D 11                     JGE         L$63 
083A    3B 87 42 64               CMP         AX,word ptr 0x6442[BX] 
083E    7E 03                     JLE         L$62 
0840    E9 98 F8                  JMP         L$4 
0843                          L$62:
0843    75 09                     JNE         L$64 
0845    8B 97 40 64               MOV         DX,word ptr 0x6440[BX] 
0849    EB 05                     JMP         L$65 
084B                          L$63:
084B    E9 85 00                  JMP         L$66 
084E                          L$64:
084E    89 C2                     MOV         DX,AX 
0850                          L$65:
0850    D1 E2                     SHL         DX,0x01 
0852    D1 E2                     SHL         DX,0x01 
0854    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0857    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
085A    01 D6                     ADD         SI,DX 
085C    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
085F    8B 9F 42 64               MOV         BX,word ptr 0x6442[BX] 
0863    D1 E3                     SHL         BX,0x01 
0865    D1 E3                     SHL         BX,0x01 
0867    03 5E DC                  ADD         BX,word ptr -0x24[BP] 
086A    8A 94 1A 14               MOV         DL,byte ptr 0x141a[SI] 
086E    88 97 17 14               MOV         byte ptr 0x1417[BX],DL 
0872    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0875    8B 9F 42 64               MOV         BX,word ptr 0x6442[BX] 
0879    D1 E3                     SHL         BX,0x01 
087B    D1 E3                     SHL         BX,0x01 
087D    03 5E DC                  ADD         BX,word ptr -0x24[BP] 
0880    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
0883    8B 94 40 64               MOV         DX,word ptr 0x6440[SI] 
0887    89 97 18 14               MOV         word ptr 0x1418[BX],DX 
088B    89 F3                     MOV         BX,SI 
088D    8B 97 40 64               MOV         DX,word ptr 0x6440[BX] 
0891    D1 E2                     SHL         DX,0x01 
0893    D1 E2                     SHL         DX,0x01 
0895    01 D6                     ADD         SI,DX 
0897    8B 9F 42 64               MOV         BX,word ptr 0x6442[BX] 
089B    D1 E3                     SHL         BX,0x01 
089D    D1 E3                     SHL         BX,0x01 
089F    03 5E DC                  ADD         BX,word ptr -0x24[BP] 
08A2    8A 94 1A 14               MOV         DL,byte ptr 0x141a[SI] 
08A6    88 97 1A 14               MOV         byte ptr 0x141a[BX],DL 
08AA    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
08AD    FF 87 42 64               INC         word ptr 0x6442[BX] 
08B1    8B 97 42 64               MOV         DX,word ptr 0x6442[BX] 
08B5    3B 97 44 64               CMP         DX,word ptr 0x6444[BX] 
08B9    75 18                     JNE         L$66 
08BB    83 BF 36 64 0C            CMP         word ptr 0x6436[BX],0x000c 
08C0    7D 11                     JGE         L$66 
08C2    FF 87 36 64               INC         word ptr 0x6436[BX] 
08C6    D1 A7 44 64               SHL         word ptr 0x6444[BX],0x01 
08CA    8B 97 44 64               MOV         DX,word ptr 0x6444[BX] 
08CE    4A                        DEC         DX 
08CF    89 97 46 64               MOV         word ptr 0x6446[BX],DX 
08D3                          L$66:
08D3    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
08D6    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
08D9    89 87 40 64               MOV         word ptr 0x6440[BX],AX 
08DD    31 C9                     XOR         CX,CX 
08DF                          L$67:
08DF    89 87 3E 64               MOV         word ptr 0x643e[BX],AX 
08E3    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
08E6    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
08E9    83 BF 3E 64 FF            CMP         word ptr 0x643e[BX],0xffff 
08EE    74 4D                     JE          L$69 
08F0    81 F9 00 10               CMP         CX,0x1000 
08F4    7C 10                     JL          L$68 
08F6    B8 00 00                  MOV         AX,Gif_DATA2 
08F9    50                        PUSH        AX 
08FA    B8 88 00                  MOV         AX,offset L$205 
08FD    50                        PUSH        AX 
08FE    9A 00 00 00 00            CALL        void far Platform::FatalError( char const far *, ... ) 
0903    83 C4 04                  ADD         SP,0x0004 
0906                          L$68:
0906    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0909    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
090C    8B 87 3E 64               MOV         AX,word ptr 0x643e[BX] 
0910    D1 E0                     SHL         AX,0x01 
0912    D1 E0                     SHL         AX,0x01 
0914    89 DE                     MOV         SI,BX 
0916    01 C6                     ADD         SI,AX 
0918    89 CB                     MOV         BX,CX 
091A    41                        INC         CX 
091B    03 5E DC                  ADD         BX,word ptr -0x24[BP] 
091E    8A 84 17 14               MOV         AL,byte ptr 0x1417[SI] 
0922    88 87 17 54               MOV         byte ptr 0x5417[BX],AL 
0926    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0929    8B 9F 3E 64               MOV         BX,word ptr 0x643e[BX] 
092D    D1 E3                     SHL         BX,0x01 
092F    D1 E3                     SHL         BX,0x01 
0931    03 5E DC                  ADD         BX,word ptr -0x24[BP] 
0934    8B 87 18 14               MOV         AX,word ptr 0x1418[BX] 
0938    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
093B    EB A2                     JMP         L$67 
093D                          L$69:
093D    8B 7E DC                  MOV         DI,word ptr -0x24[BP] 
0940                          L$70:
0940    85 C9                     TEST        CX,CX 
0942    74 6C                     JE          L$73 
0944    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0947    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
094A    8B 87 DA 6B               MOV         AX,word ptr 0x6bda[BX] 
094E    48                        DEC         AX 
094F    3B 87 DC 6B               CMP         AX,word ptr 0x6bdc[BX] 
0953    75 23                     JNE         L$71 
0955    89 DE                     MOV         SI,BX 
0957    01 CE                     ADD         SI,CX 
0959    8B 9F D4 6B               MOV         BX,word ptr 0x6bd4[BX] 
095D    8D 47 01                  LEA         AX,0x1[BX] 
0960    89 85 D4 6B               MOV         word ptr 0x6bd4[DI],AX 
0964    01 FB                     ADD         BX,DI 
0966    8A 84 16 54               MOV         AL,byte ptr 0x5416[SI] 
096A    88 87 54 64               MOV         byte ptr 0x6454[BX],AL 
096E    89 FB                     MOV         BX,DI 
0970    C7 87 DC 6B 00 00         MOV         word ptr 0x6bdc[BX],0x0000 
0976    EB 04                     JMP         L$72 
0978                          L$71:
0978    FF 87 DC 6B               INC         word ptr 0x6bdc[BX] 
097C                          L$72:
097C    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
097F    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0982    FF 87 DE 6B               INC         word ptr 0x6bde[BX] 
0986    49                        DEC         CX 
0987    8B 87 DE 6B               MOV         AX,word ptr 0x6bde[BX] 
098B    3B 87 30 64               CMP         AX,word ptr 0x6430[BX] 
098F    75 AF                     JNE         L$70 
0991    89 D8                     MOV         AX,BX 
0993    8C DA                     MOV         DX,DS 
0995    0E                        PUSH        CS 
0996    E8 00 00                  CALL        void far GifDecoder::ProcessLineBuffer() 
0999    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
099C    C7 87 D4 6B 00 00         MOV         word ptr 0x6bd4[BX],0x0000 
09A2    C7 87 DE 6B 00 00         MOV         word ptr 0x6bde[BX],0x0000 
09A8    C7 87 DC 6B 00 00         MOV         word ptr 0x6bdc[BX],0x0000 
09AE    EB 90                     JMP         L$70 
09B0                          L$73:
09B0    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
09B3    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
09B6    80 7F 08 01               CMP         byte ptr 0x8[BX],0x01 
09BA    75 50                     JNE         L$77 
09BC    E9 54 FD                  JMP         L$54 
09BF                          L$74:
09BF    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
09C2    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
09C5    80 BF 35 64 00            CMP         byte ptr 0x6435[BX],0x00 
09CA    75 6D                     JNE         L$81 
09CC    E9 AE FC                  JMP         L$47 
09CF                          L$75:
09CF    B8 02 00                  MOV         AX,0x0002 
09D2    50                        PUSH        AX 
09D3    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
09D6    05 E6 6B                  ADD         AX,0x6be6 
09D9    1E                        PUSH        DS 
09DA    50                        PUSH        AX 
09DB    8D 56 0A                  LEA         DX,0xa[BP] 
09DE    16                        PUSH        SS 
09DF    52                        PUSH        DX 
09E0    8C D1                     MOV         CX,SS 
09E2    8D 5E F6                  LEA         BX,-0xa[BP] 
09E5    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
09E8    8C DA                     MOV         DX,DS 
09EA    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
09EF    84 C0                     TEST        AL,AL 
09F1    74 46                     JE          L$81 
09F3    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
09F6    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
09F9    80 BF E6 6B F9            CMP         byte ptr 0x6be6[BX],0xf9 
09FE    75 06                     JNE         L$76 
0A00    C6 47 0E 0C               MOV         byte ptr 0xe[BX],0x0c 
0A04    EB 33                     JMP         L$81 
0A06                          L$76:
0A06    C6 47 0E 09               MOV         byte ptr 0xe[BX],0x09 
0A0A    EB 2D                     JMP         L$81 
0A0C                          L$77:
0A0C    E9 FC 00                  JMP         L$88 
0A0F                          L$78:
0A0F    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0A12    8A 87 E7 6B               MOV         AL,byte ptr 0x6be7[BX] 
0A16                          L$79:
0A16    50                        PUSH        AX 
0A17    8D 56 0A                  LEA         DX,0xa[BP] 
0A1A    16                        PUSH        SS 
0A1B    52                        PUSH        DX 
0A1C    8C D1                     MOV         CX,SS 
0A1E    8D 5E F6                  LEA         BX,-0xa[BP] 
0A21    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
0A24    8C DA                     MOV         DX,DS 
0A26    9A 00 00 00 00            CALL        bool far ImageDecoder::SkipBytes( char unsigned far * far *, int unsigned far &, int unsigned ) 
0A2B    84 C0                     TEST        AL,AL 
0A2D    74 0A                     JE          L$81 
0A2F                          L$80:
0A2F    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0A32    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0A35    C6 47 0E 0A               MOV         byte ptr 0xe[BX],0x0a 
0A39                          L$81:
0A39    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
0A3D    77 02                     JA          L$82 
0A3F    EB CB                     JMP         L$77 
0A41                          L$82:
0A41    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0A44    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0A47    8A 47 0E                  MOV         AL,byte ptr 0xe[BX] 
0A4A    3C 0C                     CMP         AL,0x0c 
0A4C    77 EB                     JA          L$81 
0A4E    30 E4                     XOR         AH,AH 
0A50    89 C3                     MOV         BX,AX 
0A52    D1 E3                     SHL         BX,0x01 
0A54    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
0A57    4A                        DEC         DX 
0A58    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
0A5B    41                        INC         CX 
0A5C    2E FF A7 42 00            JMP         word ptr CS:L$1[BX] 
0A61                          L$83:
0A61    B8 04 00                  MOV         AX,0x0004 
0A64    50                        PUSH        AX 
0A65    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
0A68    05 E9 6B                  ADD         AX,0x6be9 
0A6B    1E                        PUSH        DS 
0A6C    50                        PUSH        AX 
0A6D    8D 56 0A                  LEA         DX,0xa[BP] 
0A70    16                        PUSH        SS 
0A71    52                        PUSH        DX 
0A72    8C D1                     MOV         CX,SS 
0A74    8D 5E F6                  LEA         BX,-0xa[BP] 
0A77    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
0A7A    8C DA                     MOV         DX,DS 
0A7C    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
0A81    84 C0                     TEST        AL,AL 
0A83    74 B4                     JE          L$81 
0A85    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0A88    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0A8B    F6 87 E9 6B 01            TEST        byte ptr 0x6be9[BX],0x01 
0A90    74 9D                     JE          L$80 
0A92    8A 87 EC 6B               MOV         AL,byte ptr 0x6bec[BX] 
0A96    30 E4                     XOR         AH,AH 
0A98    89 87 14 14               MOV         word ptr 0x1414[BX],AX 
0A9C    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0A9F    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
0AA2    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
0AA5    C6 47 14 01               MOV         byte ptr 0x14[BX],0x01 
0AA9    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0AAC    89 F3                     MOV         BX,SI 
0AAE    89 F0                     MOV         AX,SI 
0AB0    03 87 14 14               ADD         AX,word ptr 0x1414[BX] 
0AB4    89 C3                     MOV         BX,AX 
0AB6    C6 87 0F 03 FF            MOV         byte ptr 0x30f[BX],0xff 
0ABB    31 C0                     XOR         AX,AX 
0ABD    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0AC0                          L$84:
0AC0    88 C6                     MOV         DH,AL 
0AC2    30 D2                     XOR         DL,DL 
0AC4    03 56 DC                  ADD         DX,word ptr -0x24[BP] 
0AC7    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0ACA    8B 9F 14 14               MOV         BX,word ptr 0x1414[BX] 
0ACE    01 D3                     ADD         BX,DX 
0AD0    C6 87 0F 04 FF            MOV         byte ptr 0x40f[BX],0xff 
0AD5    40                        INC         AX 
0AD6    3D 10 00                  CMP         AX,0x0010 
0AD9    7C E5                     JL          L$84 
0ADB    E9 51 FF                  JMP         L$80 
0ADE                          L$85:
0ADE    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
0AE1    8A 07                     MOV         AL,byte ptr [BX] 
0AE3    89 4E F6                  MOV         word ptr -0xa[BP],CX 
0AE6    89 56 0A                  MOV         word ptr 0xa[BP],DX 
0AE9    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0AEC    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0AEF    88 87 E8 6B               MOV         byte ptr 0x6be8[BX],AL 
0AF3    84 C0                     TEST        AL,AL 
0AF5    77 03                     JA          L$86 
0AF7    E9 06 F8                  JMP         L$24 
0AFA                          L$86:
0AFA    C6 47 0E 0B               MOV         byte ptr 0xe[BX],0x0b 
0AFE    E9 38 FF                  JMP         L$81 
0B01                          L$87:
0B01    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0B04    8A 87 E8 6B               MOV         AL,byte ptr 0x6be8[BX] 
0B08    E9 0B FF                  JMP         L$79 
0B0B                          L$88:
0B0B    89 EC                     MOV         SP,BP 
0B0D    5D                        POP         BP 
0B0E    5F                        POP         DI 
0B0F    5E                        POP         SI 
0B10    CA 02 00                  RETF        0x0002 

Routine Size: 2743 bytes,    Routine Base: Gif_TEXT + 005C

0B13                          void far GifDecoder::ClearDictionary():
0B13    53                        PUSH        BX 
0B14    89 C3                     MOV         BX,AX 
0B16    8E DA                     MOV         DS,DX 
0B18    8B 87 3A 64               MOV         AX,word ptr 0x643a[BX] 
0B1C    40                        INC         AX 
0B1D    40                        INC         AX 
0B1E    89 87 42 64               MOV         word ptr 0x6442[BX],AX 
0B22    5B                        POP         BX 
0B23    CB                        RETF        

Routine Size: 17 bytes,    Routine Base: Gif_TEXT + 0B13

0B24                          void far GifDecoder::BuildXScaleBuffer():
0B24    53                        PUSH        BX 
0B25    56                        PUSH        SI 
0B26    57                        PUSH        DI 
0B27    55                        PUSH        BP 
0B28    89 E5                     MOV         BP,SP 
0B2A    50                        PUSH        AX 
0B2B    50                        PUSH        AX 
0B2C    89 C3                     MOV         BX,AX 
0B2E    8E DA                     MOV         DS,DX 
0B30    8B 87 30 64               MOV         AX,word ptr 0x6430[BX] 
0B34    31 D2                     XOR         DX,DX 
0B36    F7 B7 DA 6B               DIV         word ptr 0x6bda[BX] 
0B3A    89 87 D6 6B               MOV         word ptr 0x6bd6[BX],AX 
0B3E    C7 87 E0 6B 00 00         MOV         word ptr 0x6be0[BX],0x0000 
0B44    83 BF D6 6B 00            CMP         word ptr 0x6bd6[BX],0x0000 
0B49    7F 06                     JG          L$89 
0B4B    C7 87 D6 6B 01 00         MOV         word ptr 0x6bd6[BX],0x0001 
0B51                          L$89:
0B51    C4 77 04                  LES         SI,dword ptr 0x4[BX] 
0B54    26 8B 04                  MOV         AX,word ptr ES:[SI] 
0B57    3B 87 D6 6B               CMP         AX,word ptr 0x6bd6[BX] 
0B5B    74 48                     JE          L$94 
0B5D    3D 80 02                  CMP         AX,0x0280 
0B60    77 43                     JA          L$94 
0B62    8B 87 D6 6B               MOV         AX,word ptr 0x6bd6[BX] 
0B66    D1 E0                     SHL         AX,0x01 
0B68    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0B6B    26 8B 04                  MOV         AX,word ptr ES:[SI] 
0B6E    D1 E0                     SHL         AX,0x01 
0B70    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0B73    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0B76    26 2B 04                  SUB         AX,word ptr ES:[SI] 
0B79    31 F6                     XOR         SI,SI 
0B7B    31 D2                     XOR         DX,DX 
0B7D    EB 04                     JMP         L$91 
0B7F                          L$90:
0B7F    03 46 FE                  ADD         AX,word ptr -0x2[BP] 
0B82    42                        INC         DX 
0B83                          L$91:
0B83    C4 7F 04                  LES         DI,dword ptr 0x4[BX] 
0B86    26 3B 15                  CMP         DX,word ptr ES:[DI] 
0B89    73 14                     JAE         L$93 
0B8B    89 D7                     MOV         DI,DX 
0B8D    D1 E7                     SHL         DI,0x01 
0B8F    01 DF                     ADD         DI,BX 
0B91    89 B5 D4 66               MOV         word ptr 0x66d4[DI],SI 
0B95                          L$92:
0B95    85 C0                     TEST        AX,AX 
0B97    7E E6                     JLE         L$90 
0B99    46                        INC         SI 
0B9A    2B 46 FC                  SUB         AX,word ptr -0x4[BP] 
0B9D    EB F6                     JMP         L$92 
0B9F                          L$93:
0B9F    C7 87 E0 6B 01 00         MOV         word ptr 0x6be0[BX],0x0001 
0BA5                          L$94:
0BA5    89 EC                     MOV         SP,BP 
0BA7    5D                        POP         BP 
0BA8    5F                        POP         DI 
0BA9    5E                        POP         SI 
0BAA    5B                        POP         BX 
0BAB    CB                        RETF        

Routine Size: 136 bytes,    Routine Base: Gif_TEXT + 0B24

0BAC                          void far GifDecoder::BuildPaletteLUT( int ):
0BAC    51                        PUSH        CX 
0BAD    56                        PUSH        SI 
0BAE    57                        PUSH        DI 
0BAF    55                        PUSH        BP 
0BB0    89 E5                     MOV         BP,SP 
0BB2    83 EC 08                  SUB         SP,0x0008 
0BB5    89 C6                     MOV         SI,AX 
0BB7    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0BBA    89 5E FC                  MOV         word ptr -0x4[BP],BX 
0BBD    8E DA                     MOV         DS,DX 
0BBF    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
0BC2    80 7F 06 08               CMP         byte ptr 0x6[BX],0x08 
0BC6    75 6C                     JNE         L$97 
0BC8    31 FF                     XOR         DI,DI 
0BCA    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
0BCD    EB 51                     JMP         L$96 
0BCF                          L$95:
0BCF    89 F8                     MOV         AX,DI 
0BD1    BB 03 00                  MOV         BX,0x0003 
0BD4    F7 EB                     IMUL        BX 
0BD6    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0BD9    89 F3                     MOV         BX,SI 
0BDB    01 C3                     ADD         BX,AX 
0BDD    8A 47 10                  MOV         AL,byte ptr 0x10[BX] 
0BE0    24 E0                     AND         AL,0xe0 
0BE2    30 E4                     XOR         AH,AH 
0BE4    B1 03                     MOV         CL,0x03 
0BE6    D3 F8                     SAR         AX,CL 
0BE8    89 C1                     MOV         CX,AX 
0BEA    8A 47 0F                  MOV         AL,byte ptr 0xf[BX] 
0BED    24 E0                     AND         AL,0xe0 
0BEF    30 E4                     XOR         AH,AH 
0BF1    09 C8                     OR          AX,CX 
0BF3    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0BF6    8A 47 11                  MOV         AL,byte ptr 0x11[BX] 
0BF9    24 C0                     AND         AL,0xc0 
0BFB    30 E4                     XOR         AH,AH 
0BFD    B1 06                     MOV         CL,0x06 
0BFF    D3 F8                     SAR         AX,CL 
0C01    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0C04    09 C2                     OR          DX,AX 
0C06    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0C0B    C5 4F 0C                  LDS         CX,dword ptr 0xc[BX] 
0C0E    89 CB                     MOV         BX,CX 
0C10    01 D3                     ADD         BX,DX 
0C12    89 F2                     MOV         DX,SI 
0C14    01 FA                     ADD         DX,DI 
0C16    8A 07                     MOV         AL,byte ptr [BX] 
0C18    89 D3                     MOV         BX,DX 
0C1A    26 88 87 0F 03            MOV         byte ptr ES:0x30f[BX],AL 
0C1F    47                        INC         DI 
0C20                          L$96:
0C20    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0C23    39 C7                     CMP         DI,AX 
0C25    7C A8                     JL          L$95 
0C27    89 C3                     MOV         BX,AX 
0C29    89 F0                     MOV         AX,SI 
0C2B    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0C2E    0E                        PUSH        CS 
0C2F    E8 00 00                  CALL        void far GifDecoder::BuildColourDitherLUT( int ) 
0C32    EB 4B                     JMP         L$100 
0C34                          L$97:
0C34    31 FF                     XOR         DI,DI 
0C36    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0C39    EB 3F                     JMP         L$99 
0C3B                          L$98:
0C3B    89 F8                     MOV         AX,DI 
0C3D    BB 03 00                  MOV         BX,0x0003 
0C40    F7 EB                     IMUL        BX 
0C42    89 F3                     MOV         BX,SI 
0C44    01 C3                     ADD         BX,AX 
0C46    8A 47 0F                  MOV         AL,byte ptr 0xf[BX] 
0C49    8A 57 10                  MOV         DL,byte ptr 0x10[BX] 
0C4C    8A 67 11                  MOV         AH,byte ptr 0x11[BX] 
0C4F    88 66 FE                  MOV         byte ptr -0x2[BP],AH 
0C52    30 E4                     XOR         AH,AH 
0C54    89 C1                     MOV         CX,AX 
0C56    D1 E1                     SHL         CX,0x01 
0C58    88 D3                     MOV         BL,DL 
0C5A    30 FF                     XOR         BH,BH 
0C5C    89 D8                     MOV         AX,BX 
0C5E    D1 E0                     SHL         AX,0x01 
0C60    D1 E0                     SHL         AX,0x01 
0C62    01 C8                     ADD         AX,CX 
0C64    01 C3                     ADD         BX,AX 
0C66    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0C69    30 E4                     XOR         AH,AH 
0C6B    01 D8                     ADD         AX,BX 
0C6D    B1 03                     MOV         CL,0x03 
0C6F    D3 E8                     SHR         AX,CL 
0C71    89 F3                     MOV         BX,SI 
0C73    01 FB                     ADD         BX,DI 
0C75    88 87 0F 03               MOV         byte ptr 0x30f[BX],AL 
0C79    47                        INC         DI 
0C7A                          L$99:
0C7A    3B 7E FC                  CMP         DI,word ptr -0x4[BP] 
0C7D    7C BC                     JL          L$98 
0C7F                          L$100:
0C7F    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0C82    8B 84 14 14               MOV         AX,word ptr 0x1414[SI] 
0C86    85 C0                     TEST        AX,AX 
0C88    7C 25                     JL          L$102 
0C8A    89 C3                     MOV         BX,AX 
0C8C    01 F3                     ADD         BX,SI 
0C8E    C6 87 0F 03 FF            MOV         byte ptr 0x30f[BX],0xff 
0C93    31 DB                     XOR         BX,BX 
0C95    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0C98                          L$101:
0C98    88 DC                     MOV         AH,BL 
0C9A    30 C0                     XOR         AL,AL 
0C9C    01 F0                     ADD         AX,SI 
0C9E    8B BC 14 14               MOV         DI,word ptr 0x1414[SI] 
0CA2    01 C7                     ADD         DI,AX 
0CA4    C6 85 0F 04 FF            MOV         byte ptr 0x40f[DI],0xff 
0CA9    43                        INC         BX 
0CAA    83 FB 10                  CMP         BX,0x0010 
0CAD    7C E9                     JL          L$101 
0CAF                          L$102:
0CAF    89 EC                     MOV         SP,BP 
0CB1    5D                        POP         BP 
0CB2    5F                        POP         DI 
0CB3    5E                        POP         SI 
0CB4    59                        POP         CX 
0CB5    CB                        RETF        

Routine Size: 266 bytes,    Routine Base: Gif_TEXT + 0BAC

0CB6                          void far GifDecoder::BuildColourDitherLUT( int ):
0CB6    51                        PUSH        CX 
0CB7    56                        PUSH        SI 
0CB8    57                        PUSH        DI 
0CB9    55                        PUSH        BP 
0CBA    89 E5                     MOV         BP,SP 
0CBC    83 EC 0A                  SUB         SP,0x000a 
0CBF    50                        PUSH        AX 
0CC0    8E DA                     MOV         DS,DX 
0CC2    89 5E FC                  MOV         word ptr -0x4[BP],BX 
0CC5    36 C4 1E 00 00            LES         BX,dword ptr SS:VideoDriver far * far Platform::video 
0CCA    26 8B 47 0C               MOV         AX,word ptr ES:0xc[BX] 
0CCE    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0CD1    26 8B 47 0E               MOV         AX,word ptr ES:0xe[BX] 
0CD5    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0CD8    31 DB                     XOR         BX,BX 
0CDA    8E 46 F6                  MOV         ES,word ptr -0xa[BP] 
0CDD    EB 06                     JMP         L$104 
0CDF                          L$103:
0CDF    43                        INC         BX 
0CE0    83 FB 10                  CMP         BX,0x0010 
0CE3    7D CA                     JGE         L$102 
0CE5                          L$104:
0CE5    36 8A 87 00 00            MOV         AL,byte ptr SS:char signed const far ImageDecoder::colourDitherMatrix[][BX] 
0CEA    98                        CBW         
0CEB    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0CEE    31 C0                     XOR         AX,AX 
0CF0    E9 85 00                  JMP         L$111 
0CF3                          L$105:
0CF3    85 F6                     TEST        SI,SI 
0CF5    7D 02                     JGE         L$106 
0CF7    31 F6                     XOR         SI,SI 
0CF9                          L$106:
0CF9    8B 7E F4                  MOV         DI,word ptr -0xc[BP] 
0CFC    01 CF                     ADD         DI,CX 
0CFE    8A 55 10                  MOV         DL,byte ptr 0x10[DI] 
0D01    88 56 FA                  MOV         byte ptr -0x6[BP],DL 
0D04    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
0D08    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0D0B    03 56 FE                  ADD         DX,word ptr -0x2[BP] 
0D0E    81 FA FF 00               CMP         DX,0x00ff 
0D12    7E 05                     JLE         L$107 
0D14    BA FF 00                  MOV         DX,0x00ff 
0D17    EB 06                     JMP         L$108 
0D19                          L$107:
0D19    85 D2                     TEST        DX,DX 
0D1B    7D 02                     JGE         L$108 
0D1D    31 D2                     XOR         DX,DX 
0D1F                          L$108:
0D1F    89 CF                     MOV         DI,CX 
0D21    03 7E F4                  ADD         DI,word ptr -0xc[BP] 
0D24    8A 4D 11                  MOV         CL,byte ptr 0x11[DI] 
0D27    88 4E FA                  MOV         byte ptr -0x6[BP],CL 
0D2A    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
0D2E    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
0D31    03 7E FE                  ADD         DI,word ptr -0x2[BP] 
0D34    81 FF FF 00               CMP         DI,0x00ff 
0D38    7E 05                     JLE         L$109 
0D3A    BF FF 00                  MOV         DI,0x00ff 
0D3D    EB 06                     JMP         L$110 
0D3F                          L$109:
0D3F    85 FF                     TEST        DI,DI 
0D41    7D 02                     JGE         L$110 
0D43    31 FF                     XOR         DI,DI 
0D45                          L$110:
0D45    81 E2 E0 00               AND         DX,0x00e0 
0D49    B1 03                     MOV         CL,0x03 
0D4B    D3 FA                     SAR         DX,CL 
0D4D    81 E6 E0 00               AND         SI,0x00e0 
0D51    09 D6                     OR          SI,DX 
0D53    89 FA                     MOV         DX,DI 
0D55    30 F6                     XOR         DH,DH 
0D57    80 E2 C0                  AND         DL,0xc0 
0D5A    B1 06                     MOV         CL,0x06 
0D5C    D3 FA                     SAR         DX,CL 
0D5E    09 F2                     OR          DX,SI 
0D60    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
0D63    01 D6                     ADD         SI,DX 
0D65    88 DE                     MOV         DH,BL 
0D67    30 D2                     XOR         DL,DL 
0D69    89 D7                     MOV         DI,DX 
0D6B    03 7E F4                  ADD         DI,word ptr -0xc[BP] 
0D6E    01 C7                     ADD         DI,AX 
0D70    26 8A 14                  MOV         DL,byte ptr ES:[SI] 
0D73    88 95 0F 04               MOV         byte ptr 0x40f[DI],DL 
0D77    40                        INC         AX 
0D78                          L$111:
0D78    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
0D7B    7C 03                     JL          L$112 
0D7D    E9 5F FF                  JMP         L$103 
0D80                          L$112:
0D80    89 C1                     MOV         CX,AX 
0D82    D1 E1                     SHL         CX,0x01 
0D84    01 C1                     ADD         CX,AX 
0D86    8B 76 F4                  MOV         SI,word ptr -0xc[BP] 
0D89    01 CE                     ADD         SI,CX 
0D8B    8A 54 0F                  MOV         DL,byte ptr 0xf[SI] 
0D8E    88 56 FA                  MOV         byte ptr -0x6[BP],DL 
0D91    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
0D95    8B 76 FA                  MOV         SI,word ptr -0x6[BP] 
0D98    03 76 FE                  ADD         SI,word ptr -0x2[BP] 
0D9B    81 FE FF 00               CMP         SI,0x00ff 
0D9F    7F 03                     JG          L$113 
0DA1    E9 4F FF                  JMP         L$105 
0DA4                          L$113:
0DA4    BE FF 00                  MOV         SI,0x00ff 
0DA7    E9 4F FF                  JMP         L$106 

Routine Size: 244 bytes,    Routine Base: Gif_TEXT + 0CB6

0DAA                          int far GifDecoder::CalculateLineIndex( int ):
0DAA    51                        PUSH        CX 
0DAB    56                        PUSH        SI 
0DAC    89 C6                     MOV         SI,AX 
0DAE    8E DA                     MOV         DS,DX 
0DB0    8B 94 32 64               MOV         DX,word ptr 0x6432[SI] 
0DB4    89 D0                     MOV         AX,DX 
0DB6    05 07 00                  ADD         AX,0x0007 
0DB9    B1 03                     MOV         CL,0x03 
0DBB    D3 F8                     SAR         AX,CL 
0DBD    39 C3                     CMP         BX,AX 
0DBF    7D 07                     JGE         L$114 
0DC1    89 D8                     MOV         AX,BX 
0DC3    D3 E0                     SHL         AX,CL 
0DC5    5E                        POP         SI 
0DC6    59                        POP         CX 
0DC7    CB                        RETF        
0DC8                          L$114:
0DC8    29 C3                     SUB         BX,AX 
0DCA    83 FA 04                  CMP         DX,0x0004 
0DCD    7E 09                     JLE         L$115 
0DCF    89 D0                     MOV         AX,DX 
0DD1    05 03 00                  ADD         AX,0x0003 
0DD4    D3 F8                     SAR         AX,CL 
0DD6    EB 02                     JMP         L$116 
0DD8                          L$115:
0DD8    31 C0                     XOR         AX,AX 
0DDA                          L$116:
0DDA    39 C3                     CMP         BX,AX 
0DDC    7D 0C                     JGE         L$117 
0DDE    B1 03                     MOV         CL,0x03 
0DE0    89 D8                     MOV         AX,BX 
0DE2    D3 E0                     SHL         AX,CL 
0DE4    05 04 00                  ADD         AX,0x0004 
0DE7    5E                        POP         SI 
0DE8    59                        POP         CX 
0DE9    CB                        RETF        
0DEA                          L$117:
0DEA    29 C3                     SUB         BX,AX 
0DEC    89 D0                     MOV         AX,DX 
0DEE    40                        INC         AX 
0DEF    D1 F8                     SAR         AX,0x01 
0DF1    D1 F8                     SAR         AX,0x01 
0DF3    39 C3                     CMP         BX,AX 
0DF5    7D 0B                     JGE         L$118 
0DF7    89 D8                     MOV         AX,BX 
0DF9    D1 E0                     SHL         AX,0x01 
0DFB    D1 E0                     SHL         AX,0x01 
0DFD    40                        INC         AX 
0DFE    40                        INC         AX 
0DFF    5E                        POP         SI 
0E00    59                        POP         CX 
0E01    CB                        RETF        
0E02                          L$118:
0E02    29 C3                     SUB         BX,AX 
0E04    89 D8                     MOV         AX,BX 
0E06    D1 E0                     SHL         AX,0x01 
0E08    40                        INC         AX 
0E09    5E                        POP         SI 
0E0A    59                        POP         CX 
0E0B    CB                        RETF        

Routine Size: 98 bytes,    Routine Base: Gif_TEXT + 0DAA

0E0C                          void far GifDecoder::ProcessLineBuffer():
0E0C    53                        PUSH        BX 
0E0D    51                        PUSH        CX 
0E0E    56                        PUSH        SI 
0E0F    57                        PUSH        DI 
0E10    55                        PUSH        BP 
0E11    89 E5                     MOV         BP,SP 
0E13    83 EC 0C                  SUB         SP,0x000c 
0E16    89 C6                     MOV         SI,AX 
0E18    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0E1B    8E DA                     MOV         DS,DX 
0E1D    8B 84 D8 6B               MOV         AX,word ptr 0x6bd8[SI] 
0E21    3B 84 32 64               CMP         AX,word ptr 0x6432[SI] 
0E25    72 29                     JB          L$119 
0E27    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
0E2A    FF 77 02                  PUSH        word ptr 0x2[BX] 
0E2D    8E DA                     MOV         DS,DX 
0E2F    FF B4 1F 64               PUSH        word ptr 0x641f[SI] 
0E33    FF B4 32 64               PUSH        word ptr 0x6432[SI] 
0E37    FF B4 D8 6B               PUSH        word ptr 0x6bd8[SI] 
0E3B    B8 00 00                  MOV         AX,Gif_DATA2 
0E3E    50                        PUSH        AX 
0E3F    B8 A7 00                  MOV         AX,offset L$206 
0E42    50                        PUSH        AX 
0E43    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E48    83 C4 0C                  ADD         SP,0x000c 
0E4B    8E DA                     MOV         DS,DX 
0E4D    E9 1E 01                  JMP         L$131 
0E50                          L$119:
0E50    8B BC 2E 64               MOV         DI,word ptr 0x642e[SI] 
0E54    01 C7                     ADD         DI,AX 
0E56    8B 84 1F 64               MOV         AX,word ptr 0x641f[SI] 
0E5A    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0E5D    85 C0                     TEST        AX,AX 
0E5F    7F 07                     JG          L$120 
0E61    8B 84 32 64               MOV         AX,word ptr 0x6432[SI] 
0E65    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0E68                          L$120:
0E68    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E6B    F6 84 34 64 40            TEST        byte ptr 0x6434[SI],0x40 
0E70    74 2E                     JE          L$121 
0E72    8B 9C D8 6B               MOV         BX,word ptr 0x6bd8[SI] 
0E76    89 F0                     MOV         AX,SI 
0E78    8C DA                     MOV         DX,DS 
0E7A    0E                        PUSH        CS 
0E7B    E8 00 00                  CALL        int far GifDecoder::CalculateLineIndex( int ) 
0E7E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E81    8B BC 2E 64               MOV         DI,word ptr 0x642e[SI] 
0E85    01 C7                     ADD         DI,AX 
0E87    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
0E8A    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0E8D    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
0E90    75 10                     JNE         L$122 
0E92    89 FB                     MOV         BX,DI 
0E94    89 F0                     MOV         AX,SI 
0E96    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0E99    0E                        PUSH        CS 
0E9A    E8 00 00                  CALL        void far GifDecoder::EmitLine( int ) 
0E9D    E9 CB 00                  JMP         L$130 
0EA0                          L$121:
0EA0    EB 62                     JMP         L$125 
0EA2                          L$122:
0EA2    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0EA5    89 F8                     MOV         AX,DI 
0EA7    99                        CWD         
0EA8    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0EAB    31 C9                     XOR         CX,CX 
0EAD    9A 00 00 00 00            CALL        __I4M 
0EB2    89 C3                     MOV         BX,AX 
0EB4    89 D1                     MOV         CX,DX 
0EB6    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0EB9    99                        CWD         
0EBA    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0EBD    89 56 F6                  MOV         word ptr -0xa[BP],DX 
0EC0    89 D8                     MOV         AX,BX 
0EC2    89 CA                     MOV         DX,CX 
0EC4    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
0EC7    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
0ECA    9A 00 00 00 00            CALL        __I4D 
0ECF    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0ED2    8D 45 01                  LEA         AX,0x1[DI] 
0ED5    99                        CWD         
0ED6    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0ED9    31 C9                     XOR         CX,CX 
0EDB    9A 00 00 00 00            CALL        __I4M 
0EE0    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
0EE3    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
0EE6    9A 00 00 00 00            CALL        __I4D 
0EEB    89 C7                     MOV         DI,AX 
0EED    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
0EF0    EB 0C                     JMP         L$124 
0EF2                          L$123:
0EF2    89 CB                     MOV         BX,CX 
0EF4    89 F0                     MOV         AX,SI 
0EF6    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0EF9    0E                        PUSH        CS 
0EFA    E8 00 00                  CALL        void far GifDecoder::EmitLine( int ) 
0EFD    41                        INC         CX 
0EFE                          L$124:
0EFE    39 F9                     CMP         CX,DI 
0F00    7C F0                     JL          L$123 
0F02    EB 67                     JMP         L$130 
0F04                          L$125:
0F04    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
0F07    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0F0A    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
0F0D    75 14                     JNE         L$126 
0F0F    89 FB                     MOV         BX,DI 
0F11    89 F0                     MOV         AX,SI 
0F13    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0F16    0E                        PUSH        CS 
0F17    E8 00 00                  CALL        void far GifDecoder::EmitLine( int ) 
0F1A    47                        INC         DI 
0F1B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0F1E    89 7C 02                  MOV         word ptr 0x2[SI],DI 
0F21    EB 48                     JMP         L$130 
0F23                          L$126:
0F23    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0F26    01 84 E4 6B               ADD         word ptr 0x6be4[SI],AX 
0F2A                          L$127:
0F2A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0F2D    8B 84 E4 6B               MOV         AX,word ptr 0x6be4[SI] 
0F31    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
0F34    7C 2E                     JL          L$129 
0F36    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
0F39    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0F3C    26 8B 84 E2 6B            MOV         AX,word ptr ES:0x6be2[SI] 
0F41    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
0F44    73 0E                     JAE         L$128 
0F46    06                        PUSH        ES 
0F47    1F                        POP         DS 
0F48    8B 9C E2 6B               MOV         BX,word ptr 0x6be2[SI] 
0F4C    89 F0                     MOV         AX,SI 
0F4E    8C C2                     MOV         DX,ES 
0F50    0E                        PUSH        CS 
0F51    E8 00 00                  CALL        void far GifDecoder::EmitLine( int ) 
0F54                          L$128:
0F54    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0F57    FF 84 E2 6B               INC         word ptr 0x6be2[SI] 
0F5B    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0F5E    29 84 E4 6B               SUB         word ptr 0x6be4[SI],AX 
0F62    EB C6                     JMP         L$127 
0F64                          L$129:
0F64    8B 84 E2 6B               MOV         AX,word ptr 0x6be2[SI] 
0F68    89 44 02                  MOV         word ptr 0x2[SI],AX 
0F6B                          L$130:
0F6B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0F6E                          L$131:
0F6E    FF 84 D8 6B               INC         word ptr 0x6bd8[SI] 
0F72    89 EC                     MOV         SP,BP 
0F74    5D                        POP         BP 
0F75    5F                        POP         DI 
0F76    5E                        POP         SI 
0F77    59                        POP         CX 
0F78    5B                        POP         BX 
0F79    CB                        RETF        

Routine Size: 366 bytes,    Routine Base: Gif_TEXT + 0E0C

0F7A                          void far GifDecoder::EmitLine( int ):
0F7A    51                        PUSH        CX 
0F7B    56                        PUSH        SI 
0F7C    57                        PUSH        DI 
0F7D    55                        PUSH        BP 
0F7E    89 E5                     MOV         BP,SP 
0F80    83 EC 54                  SUB         SP,0x0054 
0F83    50                        PUSH        AX 
0F84    52                        PUSH        DX 
0F85    53                        PUSH        BX 
0F86    85 DB                     TEST        BX,BX 
0F88    7C 14                     JL          L$132 
0F8A    8E DA                     MOV         DS,DX 
0F8C    89 C3                     MOV         BX,AX 
0F8E    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0F91    89 C6                     MOV         SI,AX 
0F93    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
0F96    8B 46 A6                  MOV         AX,word ptr -0x5a[BP] 
0F99    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
0F9C    72 34                     JB          L$133 
0F9E                          L$132:
0F9E    8E 5E A8                  MOV         DS,word ptr -0x58[BP] 
0FA1    8B 5E AA                  MOV         BX,word ptr -0x56[BP] 
0FA4    FF B7 D8 6B               PUSH        word ptr 0x6bd8[BX] 
0FA8    FF B7 1F 64               PUSH        word ptr 0x641f[BX] 
0FAC    FF B7 32 64               PUSH        word ptr 0x6432[BX] 
0FB0    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0FB3    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
0FB6    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
0FB9    FF 77 02                  PUSH        word ptr 0x2[BX] 
0FBC    FF 76 A6                  PUSH        word ptr -0x5a[BP] 
0FBF    B8 00 00                  MOV         AX,Gif_DATA2 
0FC2    50                        PUSH        AX 
0FC3    B8 E2 00                  MOV         AX,offset L$207 
0FC6    50                        PUSH        AX 
0FC7    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0FCC    83 C4 0E                  ADD         SP,0x000e 
0FCF    E9 DD FC                  JMP         L$102 
0FD2                          L$133:
0FD2    8D 47 08                  LEA         AX,0x8[BX] 
0FD5    BA CD 03                  MOV         DX,0x03cd 
0FD8    52                        PUSH        DX 
0FD9    BB 23 01                  MOV         BX,offset L$208 
0FDC    B9 00 00                  MOV         CX,Gif_DATA2 
0FDF    8C DA                     MOV         DX,DS 
0FE1    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0FE6    89 C1                     MOV         CX,AX 
0FE8    8E DA                     MOV         DS,DX 
0FEA    8B 46 A6                  MOV         AX,word ptr -0x5a[BP] 
0FED    BA 07 00                  MOV         DX,0x0007 
0FF0    F7 EA                     IMUL        DX 
0FF2    89 C6                     MOV         SI,AX 
0FF4    01 CE                     ADD         SI,CX 
0FF6    16                        PUSH        SS 
0FF7    07                        POP         ES 
0FF8    8D 7E AC                  LEA         DI,-0x54[BP] 
0FFB    A5                        MOVSW       
0FFC    A5                        MOVSW       
0FFD    A5                        MOVSW       
0FFE    A4                        MOVSB       
0FFF    8A 46 AC                  MOV         AL,byte ptr -0x54[BP] 
1002    84 C0                     TEST        AL,AL 
1004    76 04                     JBE         L$134 
1006    3C 04                     CMP         AL,0x04 
1008    76 4D                     JBE         L$135 
100A                          L$134:
100A    8A 46 AC                  MOV         AL,byte ptr -0x54[BP] 
100D    30 E4                     XOR         AH,AH 
100F    50                        PUSH        AX 
1010    8A 56 B0                  MOV         DL,byte ptr -0x50[BP] 
1013    30 F6                     XOR         DH,DH 
1015    52                        PUSH        DX 
1016    8A 56 AF                  MOV         DL,byte ptr -0x51[BP] 
1019    52                        PUSH        DX 
101A    8A 56 AE                  MOV         DL,byte ptr -0x52[BP] 
101D    52                        PUSH        DX 
101E    8A 56 AD                  MOV         DL,byte ptr -0x53[BP] 
1021    52                        PUSH        DX 
1022    50                        PUSH        AX 
1023    8E 5E A8                  MOV         DS,word ptr -0x58[BP] 
1026    8B 5E AA                  MOV         BX,word ptr -0x56[BP] 
1029    FF B7 D8 6B               PUSH        word ptr 0x6bd8[BX] 
102D    FF B7 1F 64               PUSH        word ptr 0x641f[BX] 
1031    FF B7 32 64               PUSH        word ptr 0x6432[BX] 
1035    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
1038    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
103B    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
103E    FF 77 02                  PUSH        word ptr 0x2[BX] 
1041    FF 76 A6                  PUSH        word ptr -0x5a[BP] 
1044    B8 00 00                  MOV         AX,Gif_DATA2 
1047    50                        PUSH        AX 
1048    B8 3B 01                  MOV         AX,offset L$209 
104B    50                        PUSH        AX 
104C    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1051    83 C4 1A                  ADD         SP,0x001a 
1054    E9 58 FC                  JMP         L$102 
1057                          L$135:
1057    B8 DA 03                  MOV         AX,0x03da 
105A    50                        PUSH        AX 
105B    BB A3 01                  MOV         BX,offset L$210 
105E    B9 00 00                  MOV         CX,Gif_DATA2 
1061    8C D2                     MOV         DX,SS 
1063    8D 46 AC                  LEA         AX,-0x54[BP] 
1066    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
106B    89 C3                     MOV         BX,AX 
106D    8E DA                     MOV         DS,DX 
106F    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
1072    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
1075    26 8B 74 04               MOV         SI,word ptr ES:0x4[SI] 
1079    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
107C    26 8B 45 06               MOV         AX,word ptr ES:0x6[DI] 
1080    89 46 EE                  MOV         word ptr -0x12[BP],AX 
1083    8E C0                     MOV         ES,AX 
1085    26 80 7C 06 08            CMP         byte ptr ES:0x6[SI],0x08 
108A    74 03                     JE          L$136 
108C    E9 35 03                  JMP         L$153 
108F                          L$136:
108F    8B 56 A6                  MOV         DX,word ptr -0x5a[BP] 
1092    83 E2 03                  AND         DX,0x0003 
1095    89 D0                     MOV         AX,DX 
1097    D1 E0                     SHL         AX,0x01 
1099    D1 E0                     SHL         AX,0x01 
109B    89 46 EC                  MOV         word ptr -0x14[BP],AX 
109E    C7 46 F4 00 00            MOV         word ptr -0xc[BP],0x0000 
10A3    8D 85 0F 04               LEA         AX,0x40f[DI] 
10A7    B1 0A                     MOV         CL,0x0a 
10A9    D3 E2                     SHL         DX,CL 
10AB    89 D1                     MOV         CX,DX 
10AD    80 C5 03                  ADD         CH,0x03 
10B0    89 4E D8                  MOV         word ptr -0x28[BP],CX 
10B3    89 D7                     MOV         DI,DX 
10B5    81 C7 00 02               ADD         DI,0x0200 
10B9    89 D1                     MOV         CX,DX 
10BB    FE C5                     INC         CH 
10BD    89 4E BE                  MOV         word ptr -0x42[BP],CX 
10C0    89 C1                     MOV         CX,AX 
10C2    01 D1                     ADD         CX,DX 
10C4    8B 56 D8                  MOV         DX,word ptr -0x28[BP] 
10C7    01 C2                     ADD         DX,AX 
10C9    89 56 E0                  MOV         word ptr -0x20[BP],DX 
10CC    89 C2                     MOV         DX,AX 
10CE    01 FA                     ADD         DX,DI 
10D0    03 46 BE                  ADD         AX,word ptr -0x42[BP] 
10D3    26 8B 34                  MOV         SI,word ptr ES:[SI] 
10D6    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
10D9    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
10DC    26 3B B5 D4 6B            CMP         SI,word ptr ES:0x6bd4[DI] 
10E1    74 03                     JE          L$137 
10E3    E9 E3 00                  JMP         L$142 
10E6                          L$137:
10E6    8C C6                     MOV         SI,ES 
10E8    8C 46 CC                  MOV         word ptr -0x34[BP],ES 
10EB    89 46 C2                  MOV         word ptr -0x3e[BP],AX 
10EE    8C 46 CE                  MOV         word ptr -0x32[BP],ES 
10F1    89 56 DA                  MOV         word ptr -0x26[BP],DX 
10F4    8C 46 C6                  MOV         word ptr -0x3a[BP],ES 
10F7    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
10FA    89 46 C8                  MOV         word ptr -0x38[BP],AX 
10FD    8C C0                     MOV         AX,ES 
10FF    8C 46 D6                  MOV         word ptr -0x2a[BP],ES 
1102    31 F0                     XOR         AX,SI 
1104                          L$138:
1104    89 C2                     MOV         DX,AX 
1106    83 C2 03                  ADD         DX,0x0003 
1109    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
110C    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
110F    26 3B 94 D4 6B            CMP         DX,word ptr ES:0x6bd4[SI] 
1114    7D 70                     JGE         L$139 
1116    8C 46 B6                  MOV         word ptr -0x4a[BP],ES 
1119    01 C6                     ADD         SI,AX 
111B    89 76 BC                  MOV         word ptr -0x44[BP],SI 
111E    26 8A 94 54 64            MOV         DL,byte ptr ES:0x6454[SI] 
1123    30 F6                     XOR         DH,DH 
1125    8E 46 CC                  MOV         ES,word ptr -0x34[BP] 
1128    89 CF                     MOV         DI,CX 
112A    01 D7                     ADD         DI,DX 
112C    89 DE                     MOV         SI,BX 
112E    01 C6                     ADD         SI,AX 
1130    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
1133    88 14                     MOV         byte ptr [SI],DL 
1135    8E 46 B6                  MOV         ES,word ptr -0x4a[BP] 
1138    8B 7E BC                  MOV         DI,word ptr -0x44[BP] 
113B    26 8A 95 55 64            MOV         DL,byte ptr ES:0x6455[DI] 
1140    8E 46 CE                  MOV         ES,word ptr -0x32[BP] 
1143    8B 7E C2                  MOV         DI,word ptr -0x3e[BP] 
1146    01 D7                     ADD         DI,DX 
1148    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
114B    88 54 01                  MOV         byte ptr 0x1[SI],DL 
114E    8E 46 B6                  MOV         ES,word ptr -0x4a[BP] 
1151    8B 7E BC                  MOV         DI,word ptr -0x44[BP] 
1154    26 8A 95 56 64            MOV         DL,byte ptr ES:0x6456[DI] 
1159    8E 46 C6                  MOV         ES,word ptr -0x3a[BP] 
115C    8B 7E DA                  MOV         DI,word ptr -0x26[BP] 
115F    01 D7                     ADD         DI,DX 
1161    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
1164    88 54 02                  MOV         byte ptr 0x2[SI],DL 
1167    8E 46 B6                  MOV         ES,word ptr -0x4a[BP] 
116A    8B 7E BC                  MOV         DI,word ptr -0x44[BP] 
116D    26 8A 95 57 64            MOV         DL,byte ptr ES:0x6457[DI] 
1172    8E 46 D6                  MOV         ES,word ptr -0x2a[BP] 
1175    8B 7E C8                  MOV         DI,word ptr -0x38[BP] 
1178    01 D7                     ADD         DI,DX 
117A    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
117D    88 54 03                  MOV         byte ptr 0x3[SI],DL 
1180    05 04 00                  ADD         AX,0x0004 
1183    E9 7E FF                  JMP         L$138 
1186                          L$139:
1186    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
1189                          L$140:
1189    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
118C    26 3B 84 D4 6B            CMP         AX,word ptr ES:0x6bd4[SI] 
1191    7D 33                     JGE         L$141 
1193    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
1196    03 56 F4                  ADD         DX,word ptr -0xc[BP] 
1199    88 D6                     MOV         DH,DL 
119B    30 D2                     XOR         DL,DL 
119D    89 F7                     MOV         DI,SI 
119F    01 D7                     ADD         DI,DX 
11A1    01 C6                     ADD         SI,AX 
11A3    26 8A 94 54 64            MOV         DL,byte ptr ES:0x6454[SI] 
11A8    30 F6                     XOR         DH,DH 
11AA    01 D7                     ADD         DI,DX 
11AC    89 DE                     MOV         SI,BX 
11AE    01 C6                     ADD         SI,AX 
11B0    26 8A 95 0F 04            MOV         DL,byte ptr ES:0x40f[DI] 
11B5    88 14                     MOV         byte ptr [SI],DL 
11B7    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
11BA    42                        INC         DX 
11BB    30 F6                     XOR         DH,DH 
11BD    80 E2 03                  AND         DL,0x03 
11C0    89 56 F4                  MOV         word ptr -0xc[BP],DX 
11C3    40                        INC         AX 
11C4    EB C3                     JMP         L$140 
11C6                          L$141:
11C6    E9 68 07                  JMP         L$199 
11C9                          L$142:
11C9    89 FE                     MOV         SI,DI 
11CB    26 83 BC E0 6B 00         CMP         word ptr ES:0x6be0[SI],0x0000 
11D1    75 03                     JNE         L$144 
11D3                          L$143:
11D3    E9 52 01                  JMP         L$148 
11D6                          L$144:
11D6    26 8B B4 D4 6B            MOV         SI,word ptr ES:0x6bd4[SI] 
11DB    26 3B B5 D6 6B            CMP         SI,word ptr ES:0x6bd6[DI] 
11E0    75 F1                     JNE         L$143 
11E2    89 4E BA                  MOV         word ptr -0x46[BP],CX 
11E5    8C C1                     MOV         CX,ES 
11E7    89 46 D0                  MOV         word ptr -0x30[BP],AX 
11EA    8C 46 B8                  MOV         word ptr -0x48[BP],ES 
11ED    89 56 B4                  MOV         word ptr -0x4c[BP],DX 
11F0    8C 46 D2                  MOV         word ptr -0x2e[BP],ES 
11F3    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
11F6    89 46 CA                  MOV         word ptr -0x36[BP],AX 
11F9    8C C0                     MOV         AX,ES 
11FB    8C 46 D4                  MOV         word ptr -0x2c[BP],ES 
11FE    31 C8                     XOR         AX,CX 
1200                          L$145:
1200    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
1203    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
1206    26 8B 74 04               MOV         SI,word ptr ES:0x4[SI] 
120A    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
120D    26 8E 45 06               MOV         ES,word ptr ES:0x6[DI] 
1211    89 C2                     MOV         DX,AX 
1213    83 C2 03                  ADD         DX,0x0003 
1216    26 3B 14                  CMP         DX,word ptr ES:[SI] 
1219    72 03                     JB          L$146 
121B    E9 B8 00                  JMP         L$147 
121E                          L$146:
121E    89 C2                     MOV         DX,AX 
1220    D1 E2                     SHL         DX,0x01 
1222    8B 76 A8                  MOV         SI,word ptr -0x58[BP] 
1225    89 76 BC                  MOV         word ptr -0x44[BP],SI 
1228    89 FE                     MOV         SI,DI 
122A    01 D6                     ADD         SI,DX 
122C    8B 56 A8                  MOV         DX,word ptr -0x58[BP] 
122F    8E 46 BC                  MOV         ES,word ptr -0x44[BP] 
1232    26 03 BC D4 66            ADD         DI,word ptr ES:0x66d4[SI] 
1237    8E C2                     MOV         ES,DX 
1239    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
123E    30 F6                     XOR         DH,DH 
1240    8E C1                     MOV         ES,CX 
1242    8B 7E BA                  MOV         DI,word ptr -0x46[BP] 
1245    01 D7                     ADD         DI,DX 
1247    89 DA                     MOV         DX,BX 
1249    01 C2                     ADD         DX,AX 
124B    89 56 B6                  MOV         word ptr -0x4a[BP],DX 
124E    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
1251    8B 7E B6                  MOV         DI,word ptr -0x4a[BP] 
1254    88 15                     MOV         byte ptr [DI],DL 
1256    8B 56 A8                  MOV         DX,word ptr -0x58[BP] 
1259    8E 46 BC                  MOV         ES,word ptr -0x44[BP] 
125C    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
125F    26 03 BC D6 66            ADD         DI,word ptr ES:0x66d6[SI] 
1264    8E C2                     MOV         ES,DX 
1266    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
126B    30 F6                     XOR         DH,DH 
126D    8E 46 B8                  MOV         ES,word ptr -0x48[BP] 
1270    8B 7E D0                  MOV         DI,word ptr -0x30[BP] 
1273    01 D7                     ADD         DI,DX 
1275    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
1278    8B 7E B6                  MOV         DI,word ptr -0x4a[BP] 
127B    88 55 01                  MOV         byte ptr 0x1[DI],DL 
127E    8B 56 A8                  MOV         DX,word ptr -0x58[BP] 
1281    8E 46 BC                  MOV         ES,word ptr -0x44[BP] 
1284    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
1287    26 03 BC D8 66            ADD         DI,word ptr ES:0x66d8[SI] 
128C    8E C2                     MOV         ES,DX 
128E    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
1293    30 F6                     XOR         DH,DH 
1295    8E 46 D2                  MOV         ES,word ptr -0x2e[BP] 
1298    8B 7E B4                  MOV         DI,word ptr -0x4c[BP] 
129B    01 D7                     ADD         DI,DX 
129D    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
12A0    8B 7E B6                  MOV         DI,word ptr -0x4a[BP] 
12A3    88 55 02                  MOV         byte ptr 0x2[DI],DL 
12A6    8B 56 A8                  MOV         DX,word ptr -0x58[BP] 
12A9    8E 46 BC                  MOV         ES,word ptr -0x44[BP] 
12AC    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
12AF    26 03 BC DA 66            ADD         DI,word ptr ES:0x66da[SI] 
12B4    89 FE                     MOV         SI,DI 
12B6    8E C2                     MOV         ES,DX 
12B8    26 8A 94 54 64            MOV         DL,byte ptr ES:0x6454[SI] 
12BD    30 F6                     XOR         DH,DH 
12BF    8E 46 D4                  MOV         ES,word ptr -0x2c[BP] 
12C2    8B 76 CA                  MOV         SI,word ptr -0x36[BP] 
12C5    01 D6                     ADD         SI,DX 
12C7    26 8A 14                  MOV         DL,byte ptr ES:[SI] 
12CA    8B 76 B6                  MOV         SI,word ptr -0x4a[BP] 
12CD    88 54 03                  MOV         byte ptr 0x3[SI],DL 
12D0    05 04 00                  ADD         AX,0x0004 
12D3    E9 2A FF                  JMP         L$145 
12D6                          L$147:
12D6    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
12D9    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
12DC    26 8B 74 04               MOV         SI,word ptr ES:0x4[SI] 
12E0    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
12E3    26 8E 45 06               MOV         ES,word ptr ES:0x6[DI] 
12E7    26 3B 04                  CMP         AX,word ptr ES:[SI] 
12EA    73 6E                     JAE         L$149 
12EC    89 C2                     MOV         DX,AX 
12EE    D1 E2                     SHL         DX,0x01 
12F0    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
12F3    89 FE                     MOV         SI,DI 
12F5    01 D6                     ADD         SI,DX 
12F7    26 03 BC D4 66            ADD         DI,word ptr ES:0x66d4[SI] 
12FC    89 FE                     MOV         SI,DI 
12FE    26 8A 8C 54 64            MOV         CL,byte ptr ES:0x6454[SI] 
1303    30 ED                     XOR         CH,CH 
1305    89 C2                     MOV         DX,AX 
1307    30 E6                     XOR         DH,AH 
1309    80 E2 03                  AND         DL,0x03 
130C    03 56 EC                  ADD         DX,word ptr -0x14[BP] 
130F    88 D6                     MOV         DH,DL 
1311    30 D2                     XOR         DL,DL 
1313    89 D6                     MOV         SI,DX 
1315    03 76 AA                  ADD         SI,word ptr -0x56[BP] 
1318    01 CE                     ADD         SI,CX 
131A    89 DF                     MOV         DI,BX 
131C    01 C7                     ADD         DI,AX 
131E    26 8A 94 0F 04            MOV         DL,byte ptr ES:0x40f[SI] 
1323    88 15                     MOV         byte ptr [DI],DL 
1325    40                        INC         AX 
1326    EB AE                     JMP         L$147 
1328                          L$148:
1328    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
132B    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
132E    26 8B 84 D4 6B            MOV         AX,word ptr ES:0x6bd4[SI] 
1333    D1 E0                     SHL         AX,0x01 
1335    89 46 DE                  MOV         word ptr -0x22[BP],AX 
1338    26 8B 74 04               MOV         SI,word ptr ES:0x4[SI] 
133C    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
133F    26 8E 45 06               MOV         ES,word ptr ES:0x6[DI] 
1343    26 8B 04                  MOV         AX,word ptr ES:[SI] 
1346    D1 E0                     SHL         AX,0x01 
1348    89 46 C0                  MOV         word ptr -0x40[BP],AX 
134B    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
134E    26 2B 04                  SUB         AX,word ptr ES:[SI] 
1351    C7 46 E4 00 00            MOV         word ptr -0x1c[BP],0x0000 
1356    31 C9                     XOR         CX,CX 
1358    EB 07                     JMP         L$151 
135A                          L$149:
135A    E9 D4 05                  JMP         L$199 
135D                          L$150:
135D    03 46 DE                  ADD         AX,word ptr -0x22[BP] 
1360    41                        INC         CX 
1361                          L$151:
1361    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
1364    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
1367    26 8B 74 04               MOV         SI,word ptr ES:0x4[SI] 
136B    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
136E    26 8E 45 06               MOV         ES,word ptr ES:0x6[DI] 
1372    26 3B 0C                  CMP         CX,word ptr ES:[SI] 
1375    73 E3                     JAE         L$149 
1377    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
137A    03 56 F4                  ADD         DX,word ptr -0xc[BP] 
137D    88 56 BD                  MOV         byte ptr -0x43[BP],DL 
1380    C6 46 BC 00               MOV         byte ptr -0x44[BP],0x00 
1384    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
1387    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
138A    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
138D    03 76 E4                  ADD         SI,word ptr -0x1c[BP] 
1390    26 8A 94 54 64            MOV         DL,byte ptr ES:0x6454[SI] 
1395    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
1398    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
139C    8B 76 BC                  MOV         SI,word ptr -0x44[BP] 
139F    01 FE                     ADD         SI,DI 
13A1    89 DF                     MOV         DI,BX 
13A3    01 CF                     ADD         DI,CX 
13A5    26 8A 94 0F 04            MOV         DL,byte ptr ES:0x40f[SI] 
13AA    88 15                     MOV         byte ptr [DI],DL 
13AC    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
13AF    42                        INC         DX 
13B0    30 F6                     XOR         DH,DH 
13B2    80 E2 03                  AND         DL,0x03 
13B5    89 56 F4                  MOV         word ptr -0xc[BP],DX 
13B8                          L$152:
13B8    85 C0                     TEST        AX,AX 
13BA    7E A1                     JLE         L$150 
13BC    FF 46 E4                  INC         word ptr -0x1c[BP] 
13BF    2B 46 C0                  SUB         AX,word ptr -0x40[BP] 
13C2    EB F4                     JMP         L$152 
13C4                          L$153:
13C4    8B 46 A6                  MOV         AX,word ptr -0x5a[BP] 
13C7    25 0F 00                  AND         AX,0x000f 
13CA    B1 04                     MOV         CL,0x04 
13CC    D3 E0                     SHL         AX,CL 
13CE    8C 56 F2                  MOV         word ptr -0xe[BP],SS 
13D1    BA 00 00                  MOV         DX,offset char unsigned const far ImageDecoder::greyDitherMatrix[] 
13D4    01 C2                     ADD         DX,AX 
13D6    89 56 F0                  MOV         word ptr -0x10[BP],DX 
13D9    30 C0                     XOR         AL,AL 
13DB    B4 80                     MOV         AH,0x80 
13DD    C7 46 FE 00 00            MOV         word ptr -0x2[BP],0x0000 
13E2    26 8B 14                  MOV         DX,word ptr ES:[SI] 
13E5    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
13E8    26 3B 95 D4 6B            CMP         DX,word ptr ES:0x6bd4[DI] 
13ED    75 20                     JNE         L$155 
13EF    8C 46 F8                  MOV         word ptr -0x8[BP],ES 
13F2    8D B5 54 64               LEA         SI,0x6454[DI] 
13F6    B1 03                     MOV         CL,0x03 
13F8    D3 FA                     SAR         DX,CL 
13FA    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
13FD    31 C9                     XOR         CX,CX 
13FF                          L$154:
13FF    83 7E E6 00               CMP         word ptr -0x1a[BP],0x0000 
1403    74 0D                     JE          L$156 
1405    F6 C1 08                  TEST        CL,0x08 
1408    74 0B                     JE          L$157 
140A    BA 08 00                  MOV         DX,0x0008 
140D    EB 08                     JMP         L$158 
140F                          L$155:
140F    E9 DD 01                  JMP         L$172 
1412                          L$156:
1412    E9 6E 01                  JMP         L$167 
1415                          L$157:
1415    31 D2                     XOR         DX,DX 
1417                          L$158:
1417    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
141A    89 7E FA                  MOV         word ptr -0x6[BP],DI 
141D    8B 7E F0                  MOV         DI,word ptr -0x10[BP] 
1420    01 D7                     ADD         DI,DX 
1422    89 7E F6                  MOV         word ptr -0xa[BP],DI 
1425    30 C0                     XOR         AL,AL 
1427    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
142A    26 8A 14                  MOV         DL,byte ptr ES:[SI] 
142D    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
1430    88 46 BD                  MOV         byte ptr -0x43[BP],AL 
1433    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
1436    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
1439    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
143C    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
1441    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1444    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
1447    26 3A 15                  CMP         DL,byte ptr ES:[DI] 
144A    76 02                     JBE         L$159 
144C    B0 80                     MOV         AL,0x80 
144E                          L$159:
144E    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
1451    26 8A 54 01               MOV         DL,byte ptr ES:0x1[SI] 
1455    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
1458    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
145C    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
145F    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
1462    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
1465    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
146A    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
146D    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
1470    26 3A 55 01               CMP         DL,byte ptr ES:0x1[DI] 
1474    76 02                     JBE         L$160 
1476    0C 40                     OR          AL,0x40 
1478                          L$160:
1478    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
147B    26 8A 54 02               MOV         DL,byte ptr ES:0x2[SI] 
147F    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
1482    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
1486    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
1489    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
148C    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
148F    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
1494    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1497    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
149A    26 3A 55 02               CMP         DL,byte ptr ES:0x2[DI] 
149E    76 02                     JBE         L$161 
14A0    0C 20                     OR          AL,0x20 
14A2                          L$161:
14A2    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
14A5    26 8A 54 03               MOV         DL,byte ptr ES:0x3[SI] 
14A9    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
14AC    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
14B0    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
14B3    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
14B6    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
14B9    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
14BE    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
14C1    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
14C4    26 3A 55 03               CMP         DL,byte ptr ES:0x3[DI] 
14C8    76 02                     JBE         L$162 
14CA    0C 10                     OR          AL,0x10 
14CC                          L$162:
14CC    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
14CF    26 8A 54 04               MOV         DL,byte ptr ES:0x4[SI] 
14D3    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
14D6    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
14DA    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
14DD    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
14E0    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
14E3    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
14E8    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
14EB    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
14EE    26 3A 55 04               CMP         DL,byte ptr ES:0x4[DI] 
14F2    76 02                     JBE         L$163 
14F4    0C 08                     OR          AL,0x08 
14F6                          L$163:
14F6    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
14F9    26 8A 54 05               MOV         DL,byte ptr ES:0x5[SI] 
14FD    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
1500    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
1504    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
1507    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
150A    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
150D    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
1512    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1515    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
1518    26 3A 55 05               CMP         DL,byte ptr ES:0x5[DI] 
151C    76 02                     JBE         L$164 
151E    0C 04                     OR          AL,0x04 
1520                          L$164:
1520    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
1523    26 8A 54 06               MOV         DL,byte ptr ES:0x6[SI] 
1527    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
152A    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
152E    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
1531    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
1534    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
1537    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
153C    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
153F    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
1542    26 3A 55 06               CMP         DL,byte ptr ES:0x6[DI] 
1546    76 02                     JBE         L$165 
1548    0C 02                     OR          AL,0x02 
154A                          L$165:
154A    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
154D    26 8A 54 07               MOV         DL,byte ptr ES:0x7[SI] 
1551    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
1554    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
1558    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
155B    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
155E    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
1561    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
1566    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1569    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
156C    26 3A 55 07               CMP         DL,byte ptr ES:0x7[DI] 
1570    76 02                     JBE         L$166 
1572    0C 01                     OR          AL,0x01 
1574                          L$166:
1574    88 07                     MOV         byte ptr [BX],AL 
1576    43                        INC         BX 
1577    83 C6 08                  ADD         SI,0x0008 
157A    83 C1 08                  ADD         CX,0x0008 
157D    FF 4E E6                  DEC         word ptr -0x1a[BP] 
1580    E9 7C FE                  JMP         L$154 
1583                          L$167:
1583    89 CA                     MOV         DX,CX 
1585    30 EE                     XOR         DH,CH 
1587    80 E2 0F                  AND         DL,0x0f 
158A    89 56 FE                  MOV         word ptr -0x2[BP],DX 
158D    30 C0                     XOR         AL,AL 
158F                          L$168:
158F    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
1592    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
1595    26 3B 8C D4 6B            CMP         CX,word ptr ES:0x6bd4[SI] 
159A    7D 4B                     JGE         L$171 
159C    01 CE                     ADD         SI,CX 
159E    26 8A 94 54 64            MOV         DL,byte ptr ES:0x6454[SI] 
15A3    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
15A6    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
15AA    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
15AD    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
15B0    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
15B3    89 56 BC                  MOV         word ptr -0x44[BP],DX 
15B6    8B 76 F0                  MOV         SI,word ptr -0x10[BP] 
15B9    03 76 FE                  ADD         SI,word ptr -0x2[BP] 
15BC    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
15C1    8E 46 BC                  MOV         ES,word ptr -0x44[BP] 
15C4    26 3A 14                  CMP         DL,byte ptr ES:[SI] 
15C7    76 02                     JBE         L$169 
15C9    08 E0                     OR          AL,AH 
15CB                          L$169:
15CB    D0 EC                     SHR         AH,0x01 
15CD    84 E4                     TEST        AH,AH 
15CF    75 07                     JNE         L$170 
15D1    88 07                     MOV         byte ptr [BX],AL 
15D3    30 C0                     XOR         AL,AL 
15D5    B4 80                     MOV         AH,0x80 
15D7    43                        INC         BX 
15D8                          L$170:
15D8    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
15DB    42                        INC         DX 
15DC    30 F6                     XOR         DH,DH 
15DE    80 E2 0F                  AND         DL,0x0f 
15E1    89 56 FE                  MOV         word ptr -0x2[BP],DX 
15E4    41                        INC         CX 
15E5    EB A8                     JMP         L$168 
15E7                          L$171:
15E7    80 FC 80                  CMP         AH,0x80 
15EA    74 36                     JE          L$174 
15EC    E9 40 03                  JMP         L$198 
15EF                          L$172:
15EF    26 83 BD E0 6B 00         CMP         word ptr ES:0x6be0[DI],0x0000 
15F5    74 2E                     JE          L$175 
15F7    26 8B 95 D4 6B            MOV         DX,word ptr ES:0x6bd4[DI] 
15FC    26 3B 95 D6 6B            CMP         DX,word ptr ES:0x6bd6[DI] 
1601    75 22                     JNE         L$175 
1603    B1 03                     MOV         CL,0x03 
1605    8E 46 EE                  MOV         ES,word ptr -0x12[BP] 
1608    26 8B 14                  MOV         DX,word ptr ES:[SI] 
160B    D3 EA                     SHR         DX,CL 
160D    89 56 EA                  MOV         word ptr -0x16[BP],DX 
1610    31 C9                     XOR         CX,CX 
1612                          L$173:
1612    83 7E EA 00               CMP         word ptr -0x16[BP],0x0000 
1616    74 10                     JE          L$176 
1618    F6 C1 08                  TEST        CL,0x08 
161B    74 0E                     JE          L$177 
161D    BA 08 00                  MOV         DX,0x0008 
1620    EB 0B                     JMP         L$178 
1622                          L$174:
1622    E9 0C 03                  JMP         L$199 
1625                          L$175:
1625    E9 5C 02                  JMP         L$192 
1628                          L$176:
1628    E9 D9 01                  JMP         L$187 
162B                          L$177:
162B    31 D2                     XOR         DX,DX 
162D                          L$178:
162D    8B 76 F2                  MOV         SI,word ptr -0xe[BP] 
1630    89 76 FC                  MOV         word ptr -0x4[BP],SI 
1633    8B 76 F0                  MOV         SI,word ptr -0x10[BP] 
1636    01 D6                     ADD         SI,DX 
1638    30 C0                     XOR         AL,AL 
163A    89 CA                     MOV         DX,CX 
163C    D1 E2                     SHL         DX,0x01 
163E    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
1641    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
1644    01 D7                     ADD         DI,DX 
1646    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
1649    26 03 95 D4 66            ADD         DX,word ptr ES:0x66d4[DI] 
164E    89 D7                     MOV         DI,DX 
1650    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
1655    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
1658    88 46 BD                  MOV         byte ptr -0x43[BP],AL 
165B    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
165E    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
1661    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
1666    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
1669    26 3A 14                  CMP         DL,byte ptr ES:[SI] 
166C    76 02                     JBE         L$179 
166E    B0 80                     MOV         AL,0x80 
1670                          L$179:
1670    89 CA                     MOV         DX,CX 
1672    D1 E2                     SHL         DX,0x01 
1674    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
1677    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
167A    01 D7                     ADD         DI,DX 
167C    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
167F    26 03 95 D6 66            ADD         DX,word ptr ES:0x66d6[DI] 
1684    89 D7                     MOV         DI,DX 
1686    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
168B    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
168E    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
1692    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
1695    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
1698    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
169D    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
16A0    26 3A 54 01               CMP         DL,byte ptr ES:0x1[SI] 
16A4    76 02                     JBE         L$180 
16A6    0C 40                     OR          AL,0x40 
16A8                          L$180:
16A8    89 CA                     MOV         DX,CX 
16AA    D1 E2                     SHL         DX,0x01 
16AC    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
16AF    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
16B2    01 D7                     ADD         DI,DX 
16B4    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
16B7    26 03 95 D8 66            ADD         DX,word ptr ES:0x66d8[DI] 
16BC    89 D7                     MOV         DI,DX 
16BE    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
16C3    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
16C6    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
16CA    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
16CD    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
16D0    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
16D5    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
16D8    26 3A 54 02               CMP         DL,byte ptr ES:0x2[SI] 
16DC    76 02                     JBE         L$181 
16DE    0C 20                     OR          AL,0x20 
16E0                          L$181:
16E0    89 CA                     MOV         DX,CX 
16E2    D1 E2                     SHL         DX,0x01 
16E4    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
16E7    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
16EA    01 D7                     ADD         DI,DX 
16EC    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
16EF    26 03 95 DA 66            ADD         DX,word ptr ES:0x66da[DI] 
16F4    89 D7                     MOV         DI,DX 
16F6    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
16FB    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
16FE    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
1702    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
1705    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
1708    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
170D    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
1710    26 3A 54 03               CMP         DL,byte ptr ES:0x3[SI] 
1714    76 02                     JBE         L$182 
1716    0C 10                     OR          AL,0x10 
1718                          L$182:
1718    89 CA                     MOV         DX,CX 
171A    D1 E2                     SHL         DX,0x01 
171C    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
171F    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
1722    01 D7                     ADD         DI,DX 
1724    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
1727    26 03 95 DC 66            ADD         DX,word ptr ES:0x66dc[DI] 
172C    89 D7                     MOV         DI,DX 
172E    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
1733    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
1736    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
173A    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
173D    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
1740    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
1745    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
1748    26 3A 54 04               CMP         DL,byte ptr ES:0x4[SI] 
174C    76 02                     JBE         L$183 
174E    0C 08                     OR          AL,0x08 
1750                          L$183:
1750    89 CA                     MOV         DX,CX 
1752    D1 E2                     SHL         DX,0x01 
1754    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
1757    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
175A    01 D7                     ADD         DI,DX 
175C    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
175F    26 03 95 DE 66            ADD         DX,word ptr ES:0x66de[DI] 
1764    89 D7                     MOV         DI,DX 
1766    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
176B    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
176E    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
1772    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
1775    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
1778    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
177D    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
1780    26 3A 54 05               CMP         DL,byte ptr ES:0x5[SI] 
1784    76 02                     JBE         L$184 
1786    0C 04                     OR          AL,0x04 
1788                          L$184:
1788    89 CA                     MOV         DX,CX 
178A    D1 E2                     SHL         DX,0x01 
178C    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
178F    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
1792    01 D7                     ADD         DI,DX 
1794    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
1797    26 03 95 E0 66            ADD         DX,word ptr ES:0x66e0[DI] 
179C    89 D7                     MOV         DI,DX 
179E    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
17A3    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
17A6    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
17AA    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
17AD    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
17B0    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
17B5    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
17B8    26 3A 54 06               CMP         DL,byte ptr ES:0x6[SI] 
17BC    76 02                     JBE         L$185 
17BE    0C 02                     OR          AL,0x02 
17C0                          L$185:
17C0    89 CA                     MOV         DX,CX 
17C2    D1 E2                     SHL         DX,0x01 
17C4    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
17C7    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
17CA    01 D7                     ADD         DI,DX 
17CC    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
17CF    26 03 95 E2 66            ADD         DX,word ptr ES:0x66e2[DI] 
17D4    89 D7                     MOV         DI,DX 
17D6    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
17DB    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
17DE    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
17E2    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
17E5    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
17E8    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
17ED    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
17F0    26 3A 54 07               CMP         DL,byte ptr ES:0x7[SI] 
17F4    76 02                     JBE         L$186 
17F6    0C 01                     OR          AL,0x01 
17F8                          L$186:
17F8    88 07                     MOV         byte ptr [BX],AL 
17FA    43                        INC         BX 
17FB    83 C1 08                  ADD         CX,0x0008 
17FE    FF 4E EA                  DEC         word ptr -0x16[BP] 
1801    E9 0E FE                  JMP         L$173 
1804                          L$187:
1804    89 CA                     MOV         DX,CX 
1806    30 EE                     XOR         DH,CH 
1808    80 E2 0F                  AND         DL,0x0f 
180B    89 56 FE                  MOV         word ptr -0x2[BP],DX 
180E    30 C0                     XOR         AL,AL 
1810                          L$188:
1810    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
1813    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
1816    26 8B 74 04               MOV         SI,word ptr ES:0x4[SI] 
181A    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
181D    26 8E 45 06               MOV         ES,word ptr ES:0x6[DI] 
1821    26 3B 0C                  CMP         CX,word ptr ES:[SI] 
1824    72 03                     JB          L$189 
1826    E9 BE FD                  JMP         L$171 
1829                          L$189:
1829    89 CA                     MOV         DX,CX 
182B    D1 E2                     SHL         DX,0x01 
182D    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
1830    89 FE                     MOV         SI,DI 
1832    01 D6                     ADD         SI,DX 
1834    26 03 BC D4 66            ADD         DI,word ptr ES:0x66d4[SI] 
1839    89 FE                     MOV         SI,DI 
183B    26 8A 94 54 64            MOV         DL,byte ptr ES:0x6454[SI] 
1840    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
1843    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
1847    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
184A    03 76 BC                  ADD         SI,word ptr -0x44[BP] 
184D    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
1850    89 56 BC                  MOV         word ptr -0x44[BP],DX 
1853    8B 7E F0                  MOV         DI,word ptr -0x10[BP] 
1856    03 7E FE                  ADD         DI,word ptr -0x2[BP] 
1859    26 8A 94 0F 03            MOV         DL,byte ptr ES:0x30f[SI] 
185E    8E 46 BC                  MOV         ES,word ptr -0x44[BP] 
1861    26 3A 15                  CMP         DL,byte ptr ES:[DI] 
1864    76 02                     JBE         L$190 
1866    08 E0                     OR          AL,AH 
1868                          L$190:
1868    D0 EC                     SHR         AH,0x01 
186A    84 E4                     TEST        AH,AH 
186C    75 07                     JNE         L$191 
186E    88 07                     MOV         byte ptr [BX],AL 
1870    30 C0                     XOR         AL,AL 
1872    B4 80                     MOV         AH,0x80 
1874    43                        INC         BX 
1875                          L$191:
1875    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1878    42                        INC         DX 
1879    30 F6                     XOR         DH,DH 
187B    80 E2 0F                  AND         DL,0x0f 
187E    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1881    41                        INC         CX 
1882    EB 8C                     JMP         L$188 
1884                          L$192:
1884    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
1887    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
188A    26 8B 94 D4 6B            MOV         DX,word ptr ES:0x6bd4[SI] 
188F    D1 E2                     SHL         DX,0x01 
1891    89 56 DC                  MOV         word ptr -0x24[BP],DX 
1894    26 8B 74 04               MOV         SI,word ptr ES:0x4[SI] 
1898    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
189B    26 8E 45 06               MOV         ES,word ptr ES:0x6[DI] 
189F    26 8B 14                  MOV         DX,word ptr ES:[SI] 
18A2    D1 E2                     SHL         DX,0x01 
18A4    89 56 C4                  MOV         word ptr -0x3c[BP],DX 
18A7    8B 4E DC                  MOV         CX,word ptr -0x24[BP] 
18AA    26 2B 0C                  SUB         CX,word ptr ES:[SI] 
18AD    C7 46 E2 00 00            MOV         word ptr -0x1e[BP],0x0000 
18B2    C7 46 E8 00 00            MOV         word ptr -0x18[BP],0x0000 
18B7    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
18BA    EB 06                     JMP         L$194 
18BC                          L$193:
18BC    03 4E DC                  ADD         CX,word ptr -0x24[BP] 
18BF    FF 46 E8                  INC         word ptr -0x18[BP] 
18C2                          L$194:
18C2    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
18C5    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
18C8    26 8B 74 04               MOV         SI,word ptr ES:0x4[SI] 
18CC    26 8E 45 06               MOV         ES,word ptr ES:0x6[DI] 
18D0    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
18D3    26 3B 14                  CMP         DX,word ptr ES:[SI] 
18D6    73 52                     JAE         L$197 
18D8    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
18DB    89 FE                     MOV         SI,DI 
18DD    03 76 E2                  ADD         SI,word ptr -0x1e[BP] 
18E0    26 8A 94 54 64            MOV         DL,byte ptr ES:0x6454[SI] 
18E5    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
18E8    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
18EC    89 FE                     MOV         SI,DI 
18EE    03 76 BC                  ADD         SI,word ptr -0x44[BP] 
18F1    26 8A B4 0F 03            MOV         DH,byte ptr ES:0x30f[SI] 
18F6    C4 76 F0                  LES         SI,dword ptr -0x10[BP] 
18F9    03 76 FE                  ADD         SI,word ptr -0x2[BP] 
18FC    26 8A 14                  MOV         DL,byte ptr ES:[SI] 
18FF    38 D6                     CMP         DH,DL 
1901    76 02                     JBE         L$195 
1903    08 E0                     OR          AL,AH 
1905                          L$195:
1905    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1908    42                        INC         DX 
1909    30 F6                     XOR         DH,DH 
190B    80 E2 0F                  AND         DL,0x0f 
190E    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1911    D0 EC                     SHR         AH,0x01 
1913    84 E4                     TEST        AH,AH 
1915    75 07                     JNE         L$196 
1917    88 07                     MOV         byte ptr [BX],AL 
1919    30 C0                     XOR         AL,AL 
191B    B4 80                     MOV         AH,0x80 
191D    43                        INC         BX 
191E                          L$196:
191E    85 C9                     TEST        CX,CX 
1920    7E 9A                     JLE         L$193 
1922    FF 46 E2                  INC         word ptr -0x1e[BP] 
1925    2B 4E C4                  SUB         CX,word ptr -0x3c[BP] 
1928    EB F4                     JMP         L$196 
192A                          L$197:
192A    80 FC 80                  CMP         AH,0x80 
192D    74 02                     JE          L$199 
192F                          L$198:
192F    88 07                     MOV         byte ptr [BX],AL 
1931                          L$199:
1931    8C D2                     MOV         DX,SS 
1933    8D 46 AC                  LEA         AX,-0x54[BP] 
1936    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
193B    E9 71 F3                  JMP         L$102 

Routine Size: 2500 bytes,    Routine Base: Gif_TEXT + 0F7A

No disassembly errors

List of external references

SYMBOL
-------
__I4D			0ECB 0EE7 
__I4M			0EAE 0EDC 
bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned )
			0095 0323 03E8 0542 09EB 0A7D 
bool far ImageDecoder::SkipBytes( char unsigned far * far *, int unsigned far &, int unsigned )
			0A27 
char signed const far ImageDecoder::colourDitherMatrix[]
			0CE8 
char unsigned const far ImageDecoder::greyDitherMatrix[]
			13D2 
int far GifDecoder::CalculateLineIndex( int )
			0E7C 
MemBlockAllocator far MemoryManager::pageBlockAllocator
			0169 01EF 
MemBlockHandle far MemBlockAllocator::Allocate( short unsigned )
			0171 01F7 
memcmp_			00B1 00CD 
memset_			02BE 
VideoDriver far * far Platform::video
			0C09 0CC8 
void (far * const far __vftbl[])()
			001F 0024 
void (far * const far __vftbl[])()
			0029 002E 
void far * far MemBlockHandle::GetPtr()
			029C 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			01C8 0279 0FE2 1067 
void far GifDecoder::BuildColourDitherLUT( int )
			0C30 
void far GifDecoder::BuildPaletteLUT( int )
			0386 05A5 
void far GifDecoder::BuildXScaleBuffer()
			04F0 
void far GifDecoder::EmitLine( int )
			0E9B 0EFB 0F18 0F52 
void far GifDecoder::ProcessLineBuffer()
			080C 0997 
void far ImageDecoder::CalculateImageDimensions( int, int )
			011A 
void far MemBlockHandle::Commit()
			0244 02C8 1937 
void far MemoryDebugLog( char const far *, ... )
			043F 0E44 0FC8 104D 
void far Platform::FatalError( char const far *, ... )
			08FF 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Gif_DATA1 PARA USE16 00000000 bytes

Segment: Gif_DATA2 BYTE USE16 000001BB bytes
0000                          L$200:
0000    47 49 46 38 39 61 00                            GIF89a.
0007                          L$201:
0007    47 49 46 38 37 61 00                            GIF87a.
000E                          L$202:
000E    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
001E    47 69 66 2E 63 70 70 00                         Gif.cpp.
0026                          L$203:
0026    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
0036    47 69 66 2E 63 70 70 00                         Gif.cpp.
003E                          L$204:
003E    47 49 46 20 64 65 73 63 72 69 70 74 6F 72 20 78 GIF descriptor x
004E    3D 25 75 20 79 3D 25 75 20 77 3D 25 75 20 68 3D =%u y=%u w=%u h=
005E    25 75 20 73 63 72 65 65 6E 3D 25 75 78 25 75 20 %u screen=%ux%u 
006E    6F 75 74 70 75 74 3D 25 75 78 25 75 20 69 6E 74 output=%ux%u int
007E    65 72 6C 61 63 65 3D 25 75 00                   erlace=%u.
0088                          L$205:
0088    53 74 61 63 6B 20 6F 76 65 72 66 6C 6F 77 20 69 Stack overflow i
0098    6E 20 47 49 46 20 64 65 63 6F 64 69 6E 67 00    n GIF decoding.
00A7                          L$206:
00A7    47 49 46 20 73 6B 69 70 2D 65 78 74 72 61 2D 6C GIF skip-extra-l
00B7    69 6E 65 20 6C 69 6E 65 3D 25 64 20 64 65 73 63 ine line=%d desc
00C7    48 3D 25 75 20 73 63 72 65 65 6E 48 3D 25 75 20 H=%u screenH=%u 
00D7    6F 75 74 70 75 74 48 3D 25 75 00                outputH=%u.
00E2                          L$207:
00E2    47 49 46 20 65 6D 69 74 20 73 6B 69 70 2D 79 20 GIF emit skip-y 
00F2    79 3D 25 64 20 6F 75 74 70 75 74 48 3D 25 75 20 y=%d outputH=%u 
0102    64 65 73 63 48 3D 25 75 20 73 63 72 65 65 6E 48 descH=%u screenH
0112    3D 25 75 20 70 72 6F 63 65 73 73 65 64 3D 25 64 =%u processed=%d
0122    00                                              .
0123                          L$208:
0123    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
0133    47 69 66 2E 63 70 70 00                         Gif.cpp.
013B                          L$209:
013B    47 49 46 20 65 6D 69 74 20 62 61 64 2D 6C 69 6E GIF emit bad-lin
014B    65 20 79 3D 25 64 20 6F 75 74 70 75 74 48 3D 25 e y=%d outputH=%
015B    75 20 64 65 73 63 48 3D 25 75 20 73 63 72 65 65 u descH=%u scree
016B    6E 48 3D 25 75 20 70 72 6F 63 65 73 73 65 64 3D nH=%u processed=
017B    25 64 20 72 61 77 3D 25 30 32 78 20 25 30 32 78 %d raw=%02x %02x
018B    20 25 30 32 78 20 25 30 32 78 20 25 30 32 78 20  %02x %02x %02x 
019B    74 79 70 65 3D 25 75 00                         type=%u.
01A3                          L$210:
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
0012    75 04                     JNE         L$211 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$212 
0018                          L$211:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$213 
0026                          L$212:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$213:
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
0012    75 04                     JNE         L$214 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$215 
0018                          L$214:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$216 
0026                          L$215:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$216:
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
			Gif_TEXT		00000DAA
void far GifDecoder::BuildColourDitherLUT( int )
			Gif_TEXT		00000CB6
void far GifDecoder::BuildPaletteLUT( int )
			Gif_TEXT		00000BAC
void far GifDecoder::BuildXScaleBuffer()
			Gif_TEXT		00000B24
void far GifDecoder::ClearDictionary()
			Gif_TEXT		00000B13
void far GifDecoder::EmitLine( int )
			Gif_TEXT		00000F7A
void far GifDecoder::Process( char unsigned far *, int unsigned )
			Gif_TEXT		0000005C
void far GifDecoder::ProcessLineBuffer()
			Gif_TEXT		00000E0C
