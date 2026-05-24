Module: F:\DOS\MICROWEB\dev\src\Image\Gif.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Gif_TEXT BYTE USE16 000018FE bytes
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
0048    27 05                                           DW	offset L$42
004A    B3 05                                           DW	offset L$44
004C    B2 03                                           DW	offset L$31
004E    85 06                                           DW	offset L$48
0050    AC 06                                           DW	offset L$50
0052    9A 09                                           DW	offset L$74
0054    D7 09                                           DW	offset L$76
0056    A7 0A                                           DW	offset L$83
0058    CA 0A                                           DW	offset L$85
005A    2A 0A                                           DW	offset L$81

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
0076    E9 88 09                  JMP         L$79 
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
00A1    BB 00 00                  MOV         BX,offset L$198 
00A4    B9 00 00                  MOV         CX,Gif_DATA2 
00A7    8B 56 DA                  MOV         DX,word ptr -0x26[BP] 
00AA    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
00AD    05 17 64                  ADD         AX,0x6417 
00B0    9A 00 00 00 00            CALL        memcmp_ 
00B5    85 C0                     TEST        AX,AX 
00B7    74 29                     JE          L$6 
00B9    B8 06 00                  MOV         AX,0x0006 
00BC    50                        PUSH        AX 
00BD    BB 07 00                  MOV         BX,offset L$199 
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
00DF    E9 F2 09                  JMP         L$86 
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
0109    E9 F5 08                  JMP         L$79 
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
01BD    BB 81 00                  MOV         BX,0x0081 
01C0    53                        PUSH        BX 
01C1    BB 0E 00                  MOV         BX,offset L$200 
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
01F3    8D 76 EE                  LEA         SI,-0x12[BP] 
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
0210    8D 76 EE                  LEA         SI,-0x12[BP] 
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
026C    BA 95 00                  MOV         DX,0x0095 
026F    52                        PUSH        DX 
0270    BB 26 00                  MOV         BX,offset L$201 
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
028F    8D 7E E6                  LEA         DI,-0x1a[BP] 
0292    A5                        MOVSW       
0293    A5                        MOVSW       
0294    A5                        MOVSW       
0295    A4                        MOVSB       
0296    8C D2                     MOV         DX,SS 
0298    8D 46 E6                  LEA         AX,-0x1a[BP] 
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
02C4    8D 46 E6                  LEA         AX,-0x1a[BP] 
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
02FD    E9 01 07                  JMP         L$79 
0300                          L$24:
0300    C6 47 0E 05               MOV         byte ptr 0xe[BX],0x05 
0304    E9 FA 06                  JMP         L$79 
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
03AF    E9 4F 06                  JMP         L$79 
03B2                          L$31:
03B2    C5 76 F6                  LDS         SI,dword ptr -0xa[BP] 
03B5    8A 04                     MOV         AL,byte ptr [SI] 
03B7    89 5E F6                  MOV         word ptr -0xa[BP],BX 
03BA    89 4E 0A                  MOV         word ptr 0xa[BP],CX 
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
043A    B8 3E 00                  MOV         AX,offset L$202 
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
04FD    74 21                     JE          L$41 
04FF    C6 47 0E 03               MOV         byte ptr 0xe[BX],0x03 
0503    C7 87 24 64 00 00         MOV         word ptr 0x6424[BX],0x0000 
0509    8A 87 34 64               MOV         AL,byte ptr 0x6434[BX] 
050D    24 07                     AND         AL,0x07 
050F    30 E4                     XOR         AH,AH 
0511    89 C1                     MOV         CX,AX 
0513    41                        INC         CX 
0514    B8 01 00                  MOV         AX,0x0001 
0517    D3 E0                     SHL         AX,CL 
0519    89 87 2A 64               MOV         word ptr 0x642a[BX],AX 
051D    E9 E1 04                  JMP         L$79 
0520                          L$41:
0520    C6 47 0E 04               MOV         byte ptr 0xe[BX],0x04 
0524    E9 DA 04                  JMP         L$79 
0527                          L$42:
0527    B8 03 00                  MOV         AX,0x0003 
052A    50                        PUSH        AX 
052B    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
052E    05 26 64                  ADD         AX,0x6426 
0531    1E                        PUSH        DS 
0532    50                        PUSH        AX 
0533    8D 56 0A                  LEA         DX,0xa[BP] 
0536    16                        PUSH        SS 
0537    52                        PUSH        DX 
0538    8C D1                     MOV         CX,SS 
053A    8D 5E F6                  LEA         BX,-0xa[BP] 
053D    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
0540    8C DA                     MOV         DX,DS 
0542    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
0547    84 C0                     TEST        AL,AL 
0549    74 65                     JE          L$43 
054B    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
054E    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0551    8B 87 24 64               MOV         AX,word ptr 0x6424[BX] 
0555    BA 03 00                  MOV         DX,0x0003 
0558    F7 E2                     MUL         DX 
055A    01 C3                     ADD         BX,AX 
055C    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
055F    8A 84 26 64               MOV         AL,byte ptr 0x6426[SI] 
0563    88 47 0F                  MOV         byte ptr 0xf[BX],AL 
0566    89 F3                     MOV         BX,SI 
0568    8B 87 24 64               MOV         AX,word ptr 0x6424[BX] 
056C    BA 03 00                  MOV         DX,0x0003 
056F    F7 E2                     MUL         DX 
0571    01 C3                     ADD         BX,AX 
0573    8A 84 27 64               MOV         AL,byte ptr 0x6427[SI] 
0577    88 47 10                  MOV         byte ptr 0x10[BX],AL 
057A    89 F3                     MOV         BX,SI 
057C    8B 87 24 64               MOV         AX,word ptr 0x6424[BX] 
0580    BA 03 00                  MOV         DX,0x0003 
0583    F7 E2                     MUL         DX 
0585    01 C3                     ADD         BX,AX 
0587    8A 84 28 64               MOV         AL,byte ptr 0x6428[SI] 
058B    88 47 11                  MOV         byte ptr 0x11[BX],AL 
058E    89 F3                     MOV         BX,SI 
0590    FF 87 24 64               INC         word ptr 0x6424[BX] 
0594    8B 87 24 64               MOV         AX,word ptr 0x6424[BX] 
0598    3B 87 2A 64               CMP         AX,word ptr 0x642a[BX] 
059C    75 12                     JNE         L$43 
059E    89 C3                     MOV         BX,AX 
05A0    89 F0                     MOV         AX,SI 
05A2    8C DA                     MOV         DX,DS 
05A4    0E                        PUSH        CS 
05A5    E8 00 00                  CALL        void far GifDecoder::BuildPaletteLUT( int ) 
05A8    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
05AB    89 F3                     MOV         BX,SI 
05AD    E9 70 FF                  JMP         L$41 
05B0                          L$43:
05B0    E9 4E 04                  JMP         L$79 
05B3                          L$44:
05B3    16                        PUSH        SS 
05B4    1F                        POP         DS 
05B5    8D 5E F6                  LEA         BX,-0xa[BP] 
05B8    8D 76 0A                  LEA         SI,0xa[BP] 
05BB    C4 3F                     LES         DI,dword ptr [BX] 
05BD    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
05C0    FF 07                     INC         word ptr [BX] 
05C2    FF 0C                     DEC         word ptr [SI] 
05C4    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
05C7    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
05CA    88 87 16 14               MOV         byte ptr 0x1416[BX],AL 
05CE    C7 87 3E 64 00 00         MOV         word ptr 0x643e[BX],0x0000 
05D4    8A 8F 16 14               MOV         CL,byte ptr 0x1416[BX] 
05D8    B8 01 00                  MOV         AX,0x0001 
05DB    D3 E0                     SHL         AX,CL 
05DD    89 87 3A 64               MOV         word ptr 0x643a[BX],AX 
05E1    40                        INC         AX 
05E2    89 87 3C 64               MOV         word ptr 0x643c[BX],AX 
05E6    8A 87 16 14               MOV         AL,byte ptr 0x1416[BX] 
05EA    30 E4                     XOR         AH,AH 
05EC    40                        INC         AX 
05ED    89 87 38 64               MOV         word ptr 0x6438[BX],AX 
05F1    89 87 36 64               MOV         word ptr 0x6436[BX],AX 
05F5    89 C1                     MOV         CX,AX 
05F7    B8 01 00                  MOV         AX,0x0001 
05FA    D3 E0                     SHL         AX,CL 
05FC    89 87 44 64               MOV         word ptr 0x6444[BX],AX 
0600    48                        DEC         AX 
0601    89 87 46 64               MOV         word ptr 0x6446[BX],AX 
0605    C7 87 48 64 00 00         MOV         word ptr 0x6448[BX],0x0000 
060B    C6 87 4A 64 00            MOV         byte ptr 0x644a[BX],0x00 
0610    C7 87 4C 64 00 00         MOV         word ptr 0x644c[BX],0x0000 
0616    C7 87 40 64 FF FF         MOV         word ptr 0x6440[BX],0xffff 
061C    C7 87 42 64 00 00         MOV         word ptr 0x6442[BX],0x0000 
0622    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
0625    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0628    EB 3D                     JMP         L$46 
062A                          L$45:
062A    89 C3                     MOV         BX,AX 
062C    D1 E3                     SHL         BX,0x01 
062E    D1 E3                     SHL         BX,0x01 
0630    03 5E DC                  ADD         BX,word ptr -0x24[BP] 
0633    8A 84 42 64               MOV         AL,byte ptr 0x6442[SI] 
0637    88 87 17 14               MOV         byte ptr 0x1417[BX],AL 
063B    89 F3                     MOV         BX,SI 
063D    8B 9F 42 64               MOV         BX,word ptr 0x6442[BX] 
0641    D1 E3                     SHL         BX,0x01 
0643    D1 E3                     SHL         BX,0x01 
0645    01 F3                     ADD         BX,SI 
0647    C7 87 18 14 FF FF         MOV         word ptr 0x1418[BX],0xffff 
064D    89 F3                     MOV         BX,SI 
064F    8B 9F 42 64               MOV         BX,word ptr 0x6442[BX] 
0653    D1 E3                     SHL         BX,0x01 
0655    D1 E3                     SHL         BX,0x01 
0657    01 F3                     ADD         BX,SI 
0659    8A 84 42 64               MOV         AL,byte ptr 0x6442[SI] 
065D    88 87 1A 14               MOV         byte ptr 0x141a[BX],AL 
0661    89 F3                     MOV         BX,SI 
0663    FF 87 42 64               INC         word ptr 0x6442[BX] 
0667                          L$46:
0667    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
066A    8B 87 42 64               MOV         AX,word ptr 0x6442[BX] 
066E    3B 87 3A 64               CMP         AX,word ptr 0x643a[BX] 
0672    7C B6                     JL          L$45 
0674    8B 87 3A 64               MOV         AX,word ptr 0x643a[BX] 
0678    40                        INC         AX 
0679    40                        INC         AX 
067A    89 87 42 64               MOV         word ptr 0x6442[BX],AX 
067E                          L$47:
067E    C6 47 0E 06               MOV         byte ptr 0xe[BX],0x06 
0682    E9 7C 03                  JMP         L$79 
0685                          L$48:
0685    C5 76 F6                  LDS         SI,dword ptr -0xa[BP] 
0688    8A 04                     MOV         AL,byte ptr [SI] 
068A    89 5E F6                  MOV         word ptr -0xa[BP],BX 
068D    89 4E 0A                  MOV         word ptr 0xa[BP],CX 
0690    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0693    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0696    88 87 35 64               MOV         byte ptr 0x6435[BX],AL 
069A    84 C0                     TEST        AL,AL 
069C    75 07                     JNE         L$49 
069E    C6 47 0E 05               MOV         byte ptr 0xe[BX],0x05 
06A2    E9 85 FA                  JMP         L$10 
06A5                          L$49:
06A5    C6 47 0E 07               MOV         byte ptr 0xe[BX],0x07 
06A9    E9 55 03                  JMP         L$79 
06AC                          L$50:
06AC    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
06AF    80 BF 35 64 00            CMP         byte ptr 0x6435[BX],0x00 
06B4    74 C8                     JE          L$47 
06B6    FE 8F 35 64               DEC         byte ptr 0x6435[BX] 
06BA    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
06BD    8A 07                     MOV         AL,byte ptr [BX] 
06BF    FF 46 F6                  INC         word ptr -0xa[BP] 
06C2    FF 4E 0A                  DEC         word ptr 0xa[BP] 
06C5    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
06C8    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
06CB    83 BF 4C 64 08            CMP         word ptr 0x644c[BX],0x0008 
06D0    7D 0C                     JGE         L$51 
06D2    8A 8F 4C 64               MOV         CL,byte ptr 0x644c[BX] 
06D6    D3 E0                     SHL         AX,CL 
06D8    09 87 48 64               OR          word ptr 0x6448[BX],AX 
06DC    EB 1B                     JMP         L$52 
06DE                          L$51:
06DE    88 C2                     MOV         DL,AL 
06E0    30 F6                     XOR         DH,DH 
06E2    8A 8F 4C 64               MOV         CL,byte ptr 0x644c[BX] 
06E6    D3 E2                     SHL         DX,CL 
06E8    09 97 48 64               OR          word ptr 0x6448[BX],DX 
06EC    B9 10 00                  MOV         CX,0x0010 
06EF    2B 8F 4C 64               SUB         CX,word ptr 0x644c[BX] 
06F3    D3 F8                     SAR         AX,CL 
06F5    08 87 4A 64               OR          byte ptr 0x644a[BX],AL 
06F9                          L$52:
06F9    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
06FC    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
06FF    83 87 4C 64 08            ADD         word ptr 0x644c[BX],0x0008 
0704                          L$53:
0704    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0707    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
070A    8B 87 4C 64               MOV         AX,word ptr 0x644c[BX] 
070E    3B 87 36 64               CMP         AX,word ptr 0x6436[BX] 
0712    7D 03                     JGE         L$54 
0714    E9 EA 02                  JMP         L$79 
0717                          L$54:
0717    8B 9F 48 64               MOV         BX,word ptr 0x6448[BX] 
071B    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
071E    23 9C 46 64               AND         BX,word ptr 0x6446[SI] 
0722    89 D8                     MOV         AX,BX 
0724    B9 10 00                  MOV         CX,0x0010 
0727    2B 8C 36 64               SUB         CX,word ptr 0x6436[SI] 
072B    8A 94 4A 64               MOV         DL,byte ptr 0x644a[SI] 
072F    30 F6                     XOR         DH,DH 
0731    89 D6                     MOV         SI,DX 
0733    D3 E6                     SHL         SI,CL 
0735    8B 7E DC                  MOV         DI,word ptr -0x24[BP] 
0738    8B 95 48 64               MOV         DX,word ptr 0x6448[DI] 
073C    8A 8D 36 64               MOV         CL,byte ptr 0x6436[DI] 
0740    D3 EA                     SHR         DX,CL 
0742    09 F2                     OR          DX,SI 
0744    89 FE                     MOV         SI,DI 
0746    89 94 48 64               MOV         word ptr 0x6448[SI],DX 
074A    8A 94 4A 64               MOV         DL,byte ptr 0x644a[SI] 
074E    30 F6                     XOR         DH,DH 
0750    8A 8C 36 64               MOV         CL,byte ptr 0x6436[SI] 
0754    D3 FA                     SAR         DX,CL 
0756    88 94 4A 64               MOV         byte ptr 0x644a[SI],DL 
075A    8B 94 36 64               MOV         DX,word ptr 0x6436[SI] 
075E    29 94 4C 64               SUB         word ptr 0x644c[SI],DX 
0762    3B 9C 3A 64               CMP         BX,word ptr 0x643a[SI] 
0766    75 2D                     JNE         L$55 
0768    89 FB                     MOV         BX,DI 
076A    8B 87 38 64               MOV         AX,word ptr 0x6438[BX] 
076E    89 87 36 64               MOV         word ptr 0x6436[BX],AX 
0772    89 C1                     MOV         CX,AX 
0774    B8 01 00                  MOV         AX,0x0001 
0777    D3 E0                     SHL         AX,CL 
0779    89 87 44 64               MOV         word ptr 0x6444[BX],AX 
077D    48                        DEC         AX 
077E    89 87 46 64               MOV         word ptr 0x6446[BX],AX 
0782    8B 87 3A 64               MOV         AX,word ptr 0x643a[BX] 
0786    40                        INC         AX 
0787    40                        INC         AX 
0788    89 87 42 64               MOV         word ptr 0x6442[BX],AX 
078C    C7 87 40 64 FF FF         MOV         word ptr 0x6440[BX],0xffff 
0792    E9 6F FF                  JMP         L$53 
0795                          L$55:
0795    3B 9C 3C 64               CMP         BX,word ptr 0x643c[SI] 
0799    75 03                     JNE         L$57 
079B                          L$56:
079B    E9 66 FF                  JMP         L$53 
079E                          L$57:
079E    81 FB 00 10               CMP         BX,0x1000 
07A2    7C 05                     JL          L$58 
07A4    89 FB                     MOV         BX,DI 
07A6    E9 32 F9                  JMP         L$4 
07A9                          L$58:
07A9    83 BC 40 64 00            CMP         word ptr 0x6440[SI],0x0000 
07AE    7D 63                     JGE         L$61 
07B0    3B 9C 3A 64               CMP         BX,word ptr 0x643a[SI] 
07B4    7D 5D                     JGE         L$61 
07B6    89 9C 40 64               MOV         word ptr 0x6440[SI],BX 
07BA    89 FB                     MOV         BX,DI 
07BC    8B 97 DA 6B               MOV         DX,word ptr 0x6bda[BX] 
07C0    4A                        DEC         DX 
07C1    3B 97 DC 6B               CMP         DX,word ptr 0x6bdc[BX] 
07C5    75 1B                     JNE         L$59 
07C7    8B 9F D4 6B               MOV         BX,word ptr 0x6bd4[BX] 
07CB    8D 57 01                  LEA         DX,0x1[BX] 
07CE    89 94 D4 6B               MOV         word ptr 0x6bd4[SI],DX 
07D2    01 FB                     ADD         BX,DI 
07D4    88 87 54 64               MOV         byte ptr 0x6454[BX],AL 
07D8    89 FB                     MOV         BX,DI 
07DA    C7 87 DC 6B 00 00         MOV         word ptr 0x6bdc[BX],0x0000 
07E0    EB 04                     JMP         L$60 
07E2                          L$59:
07E2    FF 87 DC 6B               INC         word ptr 0x6bdc[BX] 
07E6                          L$60:
07E6    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
07E9    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
07EC    FF 87 DE 6B               INC         word ptr 0x6bde[BX] 
07F0    8B 87 DE 6B               MOV         AX,word ptr 0x6bde[BX] 
07F4    3B 87 30 64               CMP         AX,word ptr 0x6430[BX] 
07F8    75 A1                     JNE         L$56 
07FA    89 D8                     MOV         AX,BX 
07FC    8C DA                     MOV         DX,DS 
07FE    0E                        PUSH        CS 
07FF    E8 00 00                  CALL        void far GifDecoder::ProcessLineBuffer() 
0802    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0805    C7 87 D4 6B 00 00         MOV         word ptr 0x6bd4[BX],0x0000 
080B    C7 87 DE 6B 00 00         MOV         word ptr 0x6bde[BX],0x0000 
0811    EB 88                     JMP         L$56 
0813                          L$61:
0813    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0816    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0819    83 BF 40 64 FF            CMP         word ptr 0x6440[BX],0xffff 
081E    7E 19                     JLE         L$63 
0820    81 BF 42 64 00 10         CMP         word ptr 0x6442[BX],0x1000 
0826    7D 11                     JGE         L$63 
0828    3B 87 42 64               CMP         AX,word ptr 0x6442[BX] 
082C    7E 03                     JLE         L$62 
082E    E9 AA F8                  JMP         L$4 
0831                          L$62:
0831    75 09                     JNE         L$64 
0833    8B 97 40 64               MOV         DX,word ptr 0x6440[BX] 
0837    EB 05                     JMP         L$65 
0839                          L$63:
0839    E9 84 00                  JMP         L$66 
083C                          L$64:
083C    89 C2                     MOV         DX,AX 
083E                          L$65:
083E    D1 E2                     SHL         DX,0x01 
0840    D1 E2                     SHL         DX,0x01 
0842    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0845    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0848    01 D3                     ADD         BX,DX 
084A    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
084D    8B 94 42 64               MOV         DX,word ptr 0x6442[SI] 
0851    D1 E2                     SHL         DX,0x01 
0853    D1 E2                     SHL         DX,0x01 
0855    01 D6                     ADD         SI,DX 
0857    8A 97 1A 14               MOV         DL,byte ptr 0x141a[BX] 
085B    88 94 17 14               MOV         byte ptr 0x1417[SI],DL 
085F    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0862    8B 9F 42 64               MOV         BX,word ptr 0x6442[BX] 
0866    D1 E3                     SHL         BX,0x01 
0868    D1 E3                     SHL         BX,0x01 
086A    03 5E DC                  ADD         BX,word ptr -0x24[BP] 
086D    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
0870    8B 94 40 64               MOV         DX,word ptr 0x6440[SI] 
0874    89 97 18 14               MOV         word ptr 0x1418[BX],DX 
0878    89 F3                     MOV         BX,SI 
087A    8B 97 40 64               MOV         DX,word ptr 0x6440[BX] 
087E    D1 E2                     SHL         DX,0x01 
0880    D1 E2                     SHL         DX,0x01 
0882    01 D6                     ADD         SI,DX 
0884    8B 9F 42 64               MOV         BX,word ptr 0x6442[BX] 
0888    D1 E3                     SHL         BX,0x01 
088A    D1 E3                     SHL         BX,0x01 
088C    03 5E DC                  ADD         BX,word ptr -0x24[BP] 
088F    8A 94 1A 14               MOV         DL,byte ptr 0x141a[SI] 
0893    88 97 1A 14               MOV         byte ptr 0x141a[BX],DL 
0897    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
089A    FF 87 42 64               INC         word ptr 0x6442[BX] 
089E    8B 97 42 64               MOV         DX,word ptr 0x6442[BX] 
08A2    3B 97 44 64               CMP         DX,word ptr 0x6444[BX] 
08A6    75 18                     JNE         L$66 
08A8    83 BF 36 64 0C            CMP         word ptr 0x6436[BX],0x000c 
08AD    7D 11                     JGE         L$66 
08AF    FF 87 36 64               INC         word ptr 0x6436[BX] 
08B3    D1 A7 44 64               SHL         word ptr 0x6444[BX],0x01 
08B7    8B 97 44 64               MOV         DX,word ptr 0x6444[BX] 
08BB    4A                        DEC         DX 
08BC    89 97 46 64               MOV         word ptr 0x6446[BX],DX 
08C0                          L$66:
08C0    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
08C3    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
08C6    89 87 40 64               MOV         word ptr 0x6440[BX],AX 
08CA    31 C9                     XOR         CX,CX 
08CC                          L$67:
08CC    89 87 3E 64               MOV         word ptr 0x643e[BX],AX 
08D0    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
08D3    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
08D6    83 BF 3E 64 FF            CMP         word ptr 0x643e[BX],0xffff 
08DB    74 4D                     JE          L$69 
08DD    81 F9 00 10               CMP         CX,0x1000 
08E1    7C 10                     JL          L$68 
08E3    B8 00 00                  MOV         AX,Gif_DATA2 
08E6    50                        PUSH        AX 
08E7    B8 88 00                  MOV         AX,offset L$203 
08EA    50                        PUSH        AX 
08EB    9A 00 00 00 00            CALL        void far Platform::FatalError( char const far *, ... ) 
08F0    83 C4 04                  ADD         SP,0x0004 
08F3                          L$68:
08F3    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
08F6    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
08F9    8B 87 3E 64               MOV         AX,word ptr 0x643e[BX] 
08FD    D1 E0                     SHL         AX,0x01 
08FF    D1 E0                     SHL         AX,0x01 
0901    89 DE                     MOV         SI,BX 
0903    01 C6                     ADD         SI,AX 
0905    89 CB                     MOV         BX,CX 
0907    41                        INC         CX 
0908    03 5E DC                  ADD         BX,word ptr -0x24[BP] 
090B    8A 84 17 14               MOV         AL,byte ptr 0x1417[SI] 
090F    88 87 17 54               MOV         byte ptr 0x5417[BX],AL 
0913    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0916    8B 9F 3E 64               MOV         BX,word ptr 0x643e[BX] 
091A    D1 E3                     SHL         BX,0x01 
091C    D1 E3                     SHL         BX,0x01 
091E    03 5E DC                  ADD         BX,word ptr -0x24[BP] 
0921    8B 87 18 14               MOV         AX,word ptr 0x1418[BX] 
0925    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0928    EB A2                     JMP         L$67 
092A                          L$69:
092A    8B 7E DC                  MOV         DI,word ptr -0x24[BP] 
092D                          L$70:
092D    85 C9                     TEST        CX,CX 
092F    75 03                     JNE         L$71 
0931    E9 D0 FD                  JMP         L$53 
0934                          L$71:
0934    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0937    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
093A    8B 87 DA 6B               MOV         AX,word ptr 0x6bda[BX] 
093E    48                        DEC         AX 
093F    3B 87 DC 6B               CMP         AX,word ptr 0x6bdc[BX] 
0943    75 23                     JNE         L$72 
0945    89 DE                     MOV         SI,BX 
0947    01 CE                     ADD         SI,CX 
0949    8B 9F D4 6B               MOV         BX,word ptr 0x6bd4[BX] 
094D    8D 47 01                  LEA         AX,0x1[BX] 
0950    89 85 D4 6B               MOV         word ptr 0x6bd4[DI],AX 
0954    01 FB                     ADD         BX,DI 
0956    8A 84 16 54               MOV         AL,byte ptr 0x5416[SI] 
095A    88 87 54 64               MOV         byte ptr 0x6454[BX],AL 
095E    89 FB                     MOV         BX,DI 
0960    C7 87 DC 6B 00 00         MOV         word ptr 0x6bdc[BX],0x0000 
0966    EB 04                     JMP         L$73 
0968                          L$72:
0968    FF 87 DC 6B               INC         word ptr 0x6bdc[BX] 
096C                          L$73:
096C    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
096F    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0972    FF 87 DE 6B               INC         word ptr 0x6bde[BX] 
0976    49                        DEC         CX 
0977    8B 87 DE 6B               MOV         AX,word ptr 0x6bde[BX] 
097B    3B 87 30 64               CMP         AX,word ptr 0x6430[BX] 
097F    75 AC                     JNE         L$70 
0981    89 D8                     MOV         AX,BX 
0983    8C DA                     MOV         DX,DS 
0985    0E                        PUSH        CS 
0986    E8 00 00                  CALL        void far GifDecoder::ProcessLineBuffer() 
0989    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
098C    C7 87 D4 6B 00 00         MOV         word ptr 0x6bd4[BX],0x0000 
0992    C7 87 DE 6B 00 00         MOV         word ptr 0x6bde[BX],0x0000 
0998    EB 93                     JMP         L$70 
099A                          L$74:
099A    B8 02 00                  MOV         AX,0x0002 
099D    50                        PUSH        AX 
099E    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
09A1    05 E6 6B                  ADD         AX,0x6be6 
09A4    1E                        PUSH        DS 
09A5    50                        PUSH        AX 
09A6    8D 56 0A                  LEA         DX,0xa[BP] 
09A9    16                        PUSH        SS 
09AA    52                        PUSH        DX 
09AB    8C D1                     MOV         CX,SS 
09AD    8D 5E F6                  LEA         BX,-0xa[BP] 
09B0    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
09B3    8C DA                     MOV         DX,DS 
09B5    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
09BA    84 C0                     TEST        AL,AL 
09BC    74 43                     JE          L$79 
09BE    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
09C1    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
09C4    80 BF E6 6B F9            CMP         byte ptr 0x6be6[BX],0xf9 
09C9    75 06                     JNE         L$75 
09CB    C6 47 0E 0C               MOV         byte ptr 0xe[BX],0x0c 
09CF    EB 30                     JMP         L$79 
09D1                          L$75:
09D1    C6 47 0E 09               MOV         byte ptr 0xe[BX],0x09 
09D5    EB 2A                     JMP         L$79 
09D7                          L$76:
09D7    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
09DA    8A 87 E7 6B               MOV         AL,byte ptr 0x6be7[BX] 
09DE                          L$77:
09DE    50                        PUSH        AX 
09DF    8D 56 0A                  LEA         DX,0xa[BP] 
09E2    16                        PUSH        SS 
09E3    52                        PUSH        DX 
09E4    8C D1                     MOV         CX,SS 
09E6    8D 5E F6                  LEA         BX,-0xa[BP] 
09E9    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
09EC    8C DA                     MOV         DX,DS 
09EE    9A 00 00 00 00            CALL        bool far ImageDecoder::SkipBytes( char unsigned far * far *, int unsigned far &, int unsigned ) 
09F3    84 C0                     TEST        AL,AL 
09F5    74 0A                     JE          L$79 
09F7                          L$78:
09F7    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
09FA    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
09FD    C6 47 0E 0A               MOV         byte ptr 0xe[BX],0x0a 
0A01                          L$79:
0A01    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
0A05    77 03                     JA          L$80 
0A07    E9 CA 00                  JMP         L$86 
0A0A                          L$80:
0A0A    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0A0D    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0A10    8A 47 0E                  MOV         AL,byte ptr 0xe[BX] 
0A13    3C 0C                     CMP         AL,0x0c 
0A15    77 EA                     JA          L$79 
0A17    30 E4                     XOR         AH,AH 
0A19    89 C6                     MOV         SI,AX 
0A1B    D1 E6                     SHL         SI,0x01 
0A1D    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
0A20    49                        DEC         CX 
0A21    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
0A24    43                        INC         BX 
0A25    2E FF A4 42 00            JMP         word ptr CS:L$1[SI] 
0A2A                          L$81:
0A2A    B8 04 00                  MOV         AX,0x0004 
0A2D    50                        PUSH        AX 
0A2E    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
0A31    05 E9 6B                  ADD         AX,0x6be9 
0A34    1E                        PUSH        DS 
0A35    50                        PUSH        AX 
0A36    8D 56 0A                  LEA         DX,0xa[BP] 
0A39    16                        PUSH        SS 
0A3A    52                        PUSH        DX 
0A3B    8C D1                     MOV         CX,SS 
0A3D    8D 5E F6                  LEA         BX,-0xa[BP] 
0A40    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
0A43    8C DA                     MOV         DX,DS 
0A45    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
0A4A    84 C0                     TEST        AL,AL 
0A4C    74 B3                     JE          L$79 
0A4E    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0A51    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0A54    F6 87 E9 6B 01            TEST        byte ptr 0x6be9[BX],0x01 
0A59    74 9C                     JE          L$78 
0A5B    8A 87 EC 6B               MOV         AL,byte ptr 0x6bec[BX] 
0A5F    30 E4                     XOR         AH,AH 
0A61    89 87 14 14               MOV         word ptr 0x1414[BX],AX 
0A65    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0A68    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
0A6B    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
0A6E    C6 47 14 01               MOV         byte ptr 0x14[BX],0x01 
0A72    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0A75    89 F3                     MOV         BX,SI 
0A77    89 F0                     MOV         AX,SI 
0A79    03 87 14 14               ADD         AX,word ptr 0x1414[BX] 
0A7D    89 C3                     MOV         BX,AX 
0A7F    C6 87 0F 03 FF            MOV         byte ptr 0x30f[BX],0xff 
0A84    31 C0                     XOR         AX,AX 
0A86    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0A89                          L$82:
0A89    88 C6                     MOV         DH,AL 
0A8B    30 D2                     XOR         DL,DL 
0A8D    03 56 DC                  ADD         DX,word ptr -0x24[BP] 
0A90    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0A93    8B 9F 14 14               MOV         BX,word ptr 0x1414[BX] 
0A97    01 D3                     ADD         BX,DX 
0A99    C6 87 0F 04 FF            MOV         byte ptr 0x40f[BX],0xff 
0A9E    40                        INC         AX 
0A9F    3D 10 00                  CMP         AX,0x0010 
0AA2    7C E5                     JL          L$82 
0AA4    E9 50 FF                  JMP         L$78 
0AA7                          L$83:
0AA7    C5 76 F6                  LDS         SI,dword ptr -0xa[BP] 
0AAA    8A 04                     MOV         AL,byte ptr [SI] 
0AAC    89 5E F6                  MOV         word ptr -0xa[BP],BX 
0AAF    89 4E 0A                  MOV         word ptr 0xa[BP],CX 
0AB2    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0AB5    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0AB8    88 87 E8 6B               MOV         byte ptr 0x6be8[BX],AL 
0ABC    84 C0                     TEST        AL,AL 
0ABE    77 03                     JA          L$84 
0AC0    E9 3D F8                  JMP         L$24 
0AC3                          L$84:
0AC3    C6 47 0E 0B               MOV         byte ptr 0xe[BX],0x0b 
0AC7    E9 37 FF                  JMP         L$79 
0ACA                          L$85:
0ACA    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0ACD    8A 87 E8 6B               MOV         AL,byte ptr 0x6be8[BX] 
0AD1    E9 0A FF                  JMP         L$77 
0AD4                          L$86:
0AD4    89 EC                     MOV         SP,BP 
0AD6    5D                        POP         BP 
0AD7    5F                        POP         DI 
0AD8    5E                        POP         SI 
0AD9    CA 02 00                  RETF        0x0002 

Routine Size: 2688 bytes,    Routine Base: Gif_TEXT + 005C

0ADC                          void far GifDecoder::ClearDictionary():
0ADC    53                        PUSH        BX 
0ADD    89 C3                     MOV         BX,AX 
0ADF    8E DA                     MOV         DS,DX 
0AE1    8B 87 3A 64               MOV         AX,word ptr 0x643a[BX] 
0AE5    40                        INC         AX 
0AE6    40                        INC         AX 
0AE7    89 87 42 64               MOV         word ptr 0x6442[BX],AX 
0AEB    5B                        POP         BX 
0AEC    CB                        RETF        

Routine Size: 17 bytes,    Routine Base: Gif_TEXT + 0ADC

0AED                          void far GifDecoder::BuildXScaleBuffer():
0AED    53                        PUSH        BX 
0AEE    56                        PUSH        SI 
0AEF    57                        PUSH        DI 
0AF0    55                        PUSH        BP 
0AF1    89 E5                     MOV         BP,SP 
0AF3    50                        PUSH        AX 
0AF4    50                        PUSH        AX 
0AF5    89 C3                     MOV         BX,AX 
0AF7    8E DA                     MOV         DS,DX 
0AF9    8B 87 30 64               MOV         AX,word ptr 0x6430[BX] 
0AFD    31 D2                     XOR         DX,DX 
0AFF    F7 B7 DA 6B               DIV         word ptr 0x6bda[BX] 
0B03    89 87 D6 6B               MOV         word ptr 0x6bd6[BX],AX 
0B07    C7 87 E0 6B 00 00         MOV         word ptr 0x6be0[BX],0x0000 
0B0D    83 BF D6 6B 00            CMP         word ptr 0x6bd6[BX],0x0000 
0B12    7F 06                     JG          L$87 
0B14    C7 87 D6 6B 01 00         MOV         word ptr 0x6bd6[BX],0x0001 
0B1A                          L$87:
0B1A    C4 77 04                  LES         SI,dword ptr 0x4[BX] 
0B1D    26 8B 04                  MOV         AX,word ptr ES:[SI] 
0B20    3B 87 D6 6B               CMP         AX,word ptr 0x6bd6[BX] 
0B24    74 48                     JE          L$92 
0B26    3D 80 02                  CMP         AX,0x0280 
0B29    77 43                     JA          L$92 
0B2B    8B 87 D6 6B               MOV         AX,word ptr 0x6bd6[BX] 
0B2F    D1 E0                     SHL         AX,0x01 
0B31    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0B34    26 8B 04                  MOV         AX,word ptr ES:[SI] 
0B37    D1 E0                     SHL         AX,0x01 
0B39    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0B3C    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0B3F    26 2B 04                  SUB         AX,word ptr ES:[SI] 
0B42    31 F6                     XOR         SI,SI 
0B44    31 D2                     XOR         DX,DX 
0B46    EB 04                     JMP         L$89 
0B48                          L$88:
0B48    03 46 FE                  ADD         AX,word ptr -0x2[BP] 
0B4B    42                        INC         DX 
0B4C                          L$89:
0B4C    C4 7F 04                  LES         DI,dword ptr 0x4[BX] 
0B4F    26 3B 15                  CMP         DX,word ptr ES:[DI] 
0B52    73 14                     JAE         L$91 
0B54    89 D7                     MOV         DI,DX 
0B56    D1 E7                     SHL         DI,0x01 
0B58    01 DF                     ADD         DI,BX 
0B5A    89 B5 D4 66               MOV         word ptr 0x66d4[DI],SI 
0B5E                          L$90:
0B5E    85 C0                     TEST        AX,AX 
0B60    7E E6                     JLE         L$88 
0B62    46                        INC         SI 
0B63    2B 46 FC                  SUB         AX,word ptr -0x4[BP] 
0B66    EB F6                     JMP         L$90 
0B68                          L$91:
0B68    C7 87 E0 6B 01 00         MOV         word ptr 0x6be0[BX],0x0001 
0B6E                          L$92:
0B6E    89 EC                     MOV         SP,BP 
0B70    5D                        POP         BP 
0B71    5F                        POP         DI 
0B72    5E                        POP         SI 
0B73    5B                        POP         BX 
0B74    CB                        RETF        

Routine Size: 136 bytes,    Routine Base: Gif_TEXT + 0AED

0B75                          void far GifDecoder::BuildPaletteLUT( int ):
0B75    51                        PUSH        CX 
0B76    56                        PUSH        SI 
0B77    57                        PUSH        DI 
0B78    55                        PUSH        BP 
0B79    89 E5                     MOV         BP,SP 
0B7B    83 EC 06                  SUB         SP,0x0006 
0B7E    89 C6                     MOV         SI,AX 
0B80    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0B83    89 5E FE                  MOV         word ptr -0x2[BP],BX 
0B86    8E DA                     MOV         DS,DX 
0B88    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
0B8B    80 7F 06 08               CMP         byte ptr 0x6[BX],0x08 
0B8F    75 6A                     JNE         L$95 
0B91    31 FF                     XOR         DI,DI 
0B93    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
0B96    EB 4F                     JMP         L$94 
0B98                          L$93:
0B98    89 F8                     MOV         AX,DI 
0B9A    BB 03 00                  MOV         BX,0x0003 
0B9D    F7 EB                     IMUL        BX 
0B9F    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0BA2    89 F3                     MOV         BX,SI 
0BA4    01 C3                     ADD         BX,AX 
0BA6    8A 47 10                  MOV         AL,byte ptr 0x10[BX] 
0BA9    24 E0                     AND         AL,0xe0 
0BAB    30 E4                     XOR         AH,AH 
0BAD    B1 03                     MOV         CL,0x03 
0BAF    D3 F8                     SAR         AX,CL 
0BB1    89 C1                     MOV         CX,AX 
0BB3    8A 47 0F                  MOV         AL,byte ptr 0xf[BX] 
0BB6    24 E0                     AND         AL,0xe0 
0BB8    30 E4                     XOR         AH,AH 
0BBA    09 C8                     OR          AX,CX 
0BBC    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0BBF    8A 47 11                  MOV         AL,byte ptr 0x11[BX] 
0BC2    24 C0                     AND         AL,0xc0 
0BC4    30 E4                     XOR         AH,AH 
0BC6    B1 06                     MOV         CL,0x06 
0BC8    D3 F8                     SAR         AX,CL 
0BCA    0B 46 FA                  OR          AX,word ptr -0x6[BP] 
0BCD    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0BD2    C5 57 0C                  LDS         DX,dword ptr 0xc[BX] 
0BD5    89 D3                     MOV         BX,DX 
0BD7    01 C3                     ADD         BX,AX 
0BD9    89 F2                     MOV         DX,SI 
0BDB    01 FA                     ADD         DX,DI 
0BDD    8A 07                     MOV         AL,byte ptr [BX] 
0BDF    89 D3                     MOV         BX,DX 
0BE1    26 88 87 0F 03            MOV         byte ptr ES:0x30f[BX],AL 
0BE6    47                        INC         DI 
0BE7                          L$94:
0BE7    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0BEA    39 C7                     CMP         DI,AX 
0BEC    7C AA                     JL          L$93 
0BEE    89 C3                     MOV         BX,AX 
0BF0    89 F0                     MOV         AX,SI 
0BF2    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0BF5    0E                        PUSH        CS 
0BF6    E8 00 00                  CALL        void far GifDecoder::BuildColourDitherLUT( int ) 
0BF9    EB 44                     JMP         L$98 
0BFB                          L$95:
0BFB    31 C9                     XOR         CX,CX 
0BFD    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0C00    EB 38                     JMP         L$97 
0C02                          L$96:
0C02    89 C8                     MOV         AX,CX 
0C04    BB 03 00                  MOV         BX,0x0003 
0C07    F7 EB                     IMUL        BX 
0C09    89 F3                     MOV         BX,SI 
0C0B    01 C3                     ADD         BX,AX 
0C0D    8A 47 10                  MOV         AL,byte ptr 0x10[BX] 
0C10    30 E4                     XOR         AH,AH 
0C12    BA 96 00                  MOV         DX,0x0096 
0C15    F7 EA                     IMUL        DX 
0C17    89 C7                     MOV         DI,AX 
0C19    8A 47 0F                  MOV         AL,byte ptr 0xf[BX] 
0C1C    30 E4                     XOR         AH,AH 
0C1E    BA 4C 00                  MOV         DX,0x004c 
0C21    F7 EA                     IMUL        DX 
0C23    01 C7                     ADD         DI,AX 
0C25    8A 47 11                  MOV         AL,byte ptr 0x11[BX] 
0C28    30 E4                     XOR         AH,AH 
0C2A    BB 1E 00                  MOV         BX,0x001e 
0C2D    F7 EB                     IMUL        BX 
0C2F    01 F8                     ADD         AX,DI 
0C31    89 F3                     MOV         BX,SI 
0C33    01 CB                     ADD         BX,CX 
0C35    88 A7 0F 03               MOV         byte ptr 0x30f[BX],AH 
0C39    41                        INC         CX 
0C3A                          L$97:
0C3A    3B 4E FE                  CMP         CX,word ptr -0x2[BP] 
0C3D    7C C3                     JL          L$96 
0C3F                          L$98:
0C3F    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0C42    8B 84 14 14               MOV         AX,word ptr 0x1414[SI] 
0C46    85 C0                     TEST        AX,AX 
0C48    7C 25                     JL          L$100 
0C4A    89 C3                     MOV         BX,AX 
0C4C    01 F3                     ADD         BX,SI 
0C4E    C6 87 0F 03 FF            MOV         byte ptr 0x30f[BX],0xff 
0C53    31 DB                     XOR         BX,BX 
0C55    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0C58                          L$99:
0C58    88 DC                     MOV         AH,BL 
0C5A    30 C0                     XOR         AL,AL 
0C5C    01 F0                     ADD         AX,SI 
0C5E    8B BC 14 14               MOV         DI,word ptr 0x1414[SI] 
0C62    01 C7                     ADD         DI,AX 
0C64    C6 85 0F 04 FF            MOV         byte ptr 0x40f[DI],0xff 
0C69    43                        INC         BX 
0C6A    83 FB 10                  CMP         BX,0x0010 
0C6D    7C E9                     JL          L$99 
0C6F                          L$100:
0C6F    89 EC                     MOV         SP,BP 
0C71    5D                        POP         BP 
0C72    5F                        POP         DI 
0C73    5E                        POP         SI 
0C74    59                        POP         CX 
0C75    CB                        RETF        

Routine Size: 257 bytes,    Routine Base: Gif_TEXT + 0B75

0C76                          void far GifDecoder::BuildColourDitherLUT( int ):
0C76    51                        PUSH        CX 
0C77    56                        PUSH        SI 
0C78    57                        PUSH        DI 
0C79    55                        PUSH        BP 
0C7A    89 E5                     MOV         BP,SP 
0C7C    83 EC 0A                  SUB         SP,0x000a 
0C7F    50                        PUSH        AX 
0C80    8E DA                     MOV         DS,DX 
0C82    89 5E FC                  MOV         word ptr -0x4[BP],BX 
0C85    36 C4 1E 00 00            LES         BX,dword ptr SS:VideoDriver far * far Platform::video 
0C8A    26 8B 47 0C               MOV         AX,word ptr ES:0xc[BX] 
0C8E    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0C91    26 8B 47 0E               MOV         AX,word ptr ES:0xe[BX] 
0C95    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0C98    31 DB                     XOR         BX,BX 
0C9A    8E 46 F6                  MOV         ES,word ptr -0xa[BP] 
0C9D    EB 06                     JMP         L$102 
0C9F                          L$101:
0C9F    43                        INC         BX 
0CA0    83 FB 10                  CMP         BX,0x0010 
0CA3    7D CA                     JGE         L$100 
0CA5                          L$102:
0CA5    36 8A 87 00 00            MOV         AL,byte ptr SS:char signed const far ImageDecoder::colourDitherMatrix[][BX] 
0CAA    98                        CBW         
0CAB    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0CAE    31 C0                     XOR         AX,AX 
0CB0    E9 85 00                  JMP         L$109 
0CB3                          L$103:
0CB3    85 F6                     TEST        SI,SI 
0CB5    7D 02                     JGE         L$104 
0CB7    31 F6                     XOR         SI,SI 
0CB9                          L$104:
0CB9    8B 7E F4                  MOV         DI,word ptr -0xc[BP] 
0CBC    01 CF                     ADD         DI,CX 
0CBE    8A 55 10                  MOV         DL,byte ptr 0x10[DI] 
0CC1    88 56 FA                  MOV         byte ptr -0x6[BP],DL 
0CC4    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
0CC8    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0CCB    03 56 FE                  ADD         DX,word ptr -0x2[BP] 
0CCE    81 FA FF 00               CMP         DX,0x00ff 
0CD2    7E 05                     JLE         L$105 
0CD4    BA FF 00                  MOV         DX,0x00ff 
0CD7    EB 06                     JMP         L$106 
0CD9                          L$105:
0CD9    85 D2                     TEST        DX,DX 
0CDB    7D 02                     JGE         L$106 
0CDD    31 D2                     XOR         DX,DX 
0CDF                          L$106:
0CDF    89 CF                     MOV         DI,CX 
0CE1    03 7E F4                  ADD         DI,word ptr -0xc[BP] 
0CE4    8A 4D 11                  MOV         CL,byte ptr 0x11[DI] 
0CE7    88 4E FA                  MOV         byte ptr -0x6[BP],CL 
0CEA    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
0CEE    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
0CF1    03 7E FE                  ADD         DI,word ptr -0x2[BP] 
0CF4    81 FF FF 00               CMP         DI,0x00ff 
0CF8    7E 05                     JLE         L$107 
0CFA    BF FF 00                  MOV         DI,0x00ff 
0CFD    EB 06                     JMP         L$108 
0CFF                          L$107:
0CFF    85 FF                     TEST        DI,DI 
0D01    7D 02                     JGE         L$108 
0D03    31 FF                     XOR         DI,DI 
0D05                          L$108:
0D05    81 E2 E0 00               AND         DX,0x00e0 
0D09    B1 03                     MOV         CL,0x03 
0D0B    D3 FA                     SAR         DX,CL 
0D0D    81 E6 E0 00               AND         SI,0x00e0 
0D11    09 D6                     OR          SI,DX 
0D13    89 FA                     MOV         DX,DI 
0D15    30 F6                     XOR         DH,DH 
0D17    80 E2 C0                  AND         DL,0xc0 
0D1A    B1 06                     MOV         CL,0x06 
0D1C    D3 FA                     SAR         DX,CL 
0D1E    09 F2                     OR          DX,SI 
0D20    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
0D23    01 D6                     ADD         SI,DX 
0D25    88 DE                     MOV         DH,BL 
0D27    30 D2                     XOR         DL,DL 
0D29    89 D7                     MOV         DI,DX 
0D2B    03 7E F4                  ADD         DI,word ptr -0xc[BP] 
0D2E    01 C7                     ADD         DI,AX 
0D30    26 8A 14                  MOV         DL,byte ptr ES:[SI] 
0D33    88 95 0F 04               MOV         byte ptr 0x40f[DI],DL 
0D37    40                        INC         AX 
0D38                          L$109:
0D38    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
0D3B    7C 03                     JL          L$110 
0D3D    E9 5F FF                  JMP         L$101 
0D40                          L$110:
0D40    89 C1                     MOV         CX,AX 
0D42    D1 E1                     SHL         CX,0x01 
0D44    01 C1                     ADD         CX,AX 
0D46    8B 76 F4                  MOV         SI,word ptr -0xc[BP] 
0D49    01 CE                     ADD         SI,CX 
0D4B    8A 54 0F                  MOV         DL,byte ptr 0xf[SI] 
0D4E    88 56 FA                  MOV         byte ptr -0x6[BP],DL 
0D51    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
0D55    8B 76 FA                  MOV         SI,word ptr -0x6[BP] 
0D58    03 76 FE                  ADD         SI,word ptr -0x2[BP] 
0D5B    81 FE FF 00               CMP         SI,0x00ff 
0D5F    7F 03                     JG          L$111 
0D61    E9 4F FF                  JMP         L$103 
0D64                          L$111:
0D64    BE FF 00                  MOV         SI,0x00ff 
0D67    E9 4F FF                  JMP         L$104 

Routine Size: 244 bytes,    Routine Base: Gif_TEXT + 0C76

0D6A                          int far GifDecoder::CalculateLineIndex( int ):
0D6A    51                        PUSH        CX 
0D6B    56                        PUSH        SI 
0D6C    89 C6                     MOV         SI,AX 
0D6E    8E DA                     MOV         DS,DX 
0D70    8B 94 32 64               MOV         DX,word ptr 0x6432[SI] 
0D74    89 D0                     MOV         AX,DX 
0D76    05 07 00                  ADD         AX,0x0007 
0D79    B1 03                     MOV         CL,0x03 
0D7B    D3 F8                     SAR         AX,CL 
0D7D    39 C3                     CMP         BX,AX 
0D7F    7D 07                     JGE         L$112 
0D81    89 D8                     MOV         AX,BX 
0D83    D3 E0                     SHL         AX,CL 
0D85    5E                        POP         SI 
0D86    59                        POP         CX 
0D87    CB                        RETF        
0D88                          L$112:
0D88    29 C3                     SUB         BX,AX 
0D8A    83 FA 04                  CMP         DX,0x0004 
0D8D    7E 09                     JLE         L$113 
0D8F    89 D0                     MOV         AX,DX 
0D91    05 03 00                  ADD         AX,0x0003 
0D94    D3 F8                     SAR         AX,CL 
0D96    EB 02                     JMP         L$114 
0D98                          L$113:
0D98    31 C0                     XOR         AX,AX 
0D9A                          L$114:
0D9A    39 C3                     CMP         BX,AX 
0D9C    7D 0C                     JGE         L$115 
0D9E    B1 03                     MOV         CL,0x03 
0DA0    89 D8                     MOV         AX,BX 
0DA2    D3 E0                     SHL         AX,CL 
0DA4    05 04 00                  ADD         AX,0x0004 
0DA7    5E                        POP         SI 
0DA8    59                        POP         CX 
0DA9    CB                        RETF        
0DAA                          L$115:
0DAA    29 C3                     SUB         BX,AX 
0DAC    89 D0                     MOV         AX,DX 
0DAE    40                        INC         AX 
0DAF    D1 F8                     SAR         AX,0x01 
0DB1    D1 F8                     SAR         AX,0x01 
0DB3    39 C3                     CMP         BX,AX 
0DB5    7D 0B                     JGE         L$116 
0DB7    89 D8                     MOV         AX,BX 
0DB9    D1 E0                     SHL         AX,0x01 
0DBB    D1 E0                     SHL         AX,0x01 
0DBD    40                        INC         AX 
0DBE    40                        INC         AX 
0DBF    5E                        POP         SI 
0DC0    59                        POP         CX 
0DC1    CB                        RETF        
0DC2                          L$116:
0DC2    29 C3                     SUB         BX,AX 
0DC4    89 D8                     MOV         AX,BX 
0DC6    D1 E0                     SHL         AX,0x01 
0DC8    40                        INC         AX 
0DC9    5E                        POP         SI 
0DCA    59                        POP         CX 
0DCB    CB                        RETF        

Routine Size: 98 bytes,    Routine Base: Gif_TEXT + 0D6A

0DCC                          void far GifDecoder::ProcessLineBuffer():
0DCC    53                        PUSH        BX 
0DCD    51                        PUSH        CX 
0DCE    56                        PUSH        SI 
0DCF    57                        PUSH        DI 
0DD0    55                        PUSH        BP 
0DD1    89 E5                     MOV         BP,SP 
0DD3    83 EC 0C                  SUB         SP,0x000c 
0DD6    89 C6                     MOV         SI,AX 
0DD8    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0DDB    8E DA                     MOV         DS,DX 
0DDD    8B 84 D8 6B               MOV         AX,word ptr 0x6bd8[SI] 
0DE1    3B 84 32 64               CMP         AX,word ptr 0x6432[SI] 
0DE5    72 29                     JB          L$117 
0DE7    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
0DEA    FF 77 02                  PUSH        word ptr 0x2[BX] 
0DED    8E DA                     MOV         DS,DX 
0DEF    FF B4 1F 64               PUSH        word ptr 0x641f[SI] 
0DF3    FF B4 32 64               PUSH        word ptr 0x6432[SI] 
0DF7    FF B4 D8 6B               PUSH        word ptr 0x6bd8[SI] 
0DFB    B8 00 00                  MOV         AX,Gif_DATA2 
0DFE    50                        PUSH        AX 
0DFF    B8 A7 00                  MOV         AX,offset L$204 
0E02    50                        PUSH        AX 
0E03    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0E08    83 C4 0C                  ADD         SP,0x000c 
0E0B    8E DA                     MOV         DS,DX 
0E0D    E9 1E 01                  JMP         L$129 
0E10                          L$117:
0E10    8B BC 2E 64               MOV         DI,word ptr 0x642e[SI] 
0E14    01 C7                     ADD         DI,AX 
0E16    8B 84 1F 64               MOV         AX,word ptr 0x641f[SI] 
0E1A    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0E1D    85 C0                     TEST        AX,AX 
0E1F    7F 07                     JG          L$118 
0E21    8B 84 32 64               MOV         AX,word ptr 0x6432[SI] 
0E25    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0E28                          L$118:
0E28    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E2B    F6 84 34 64 40            TEST        byte ptr 0x6434[SI],0x40 
0E30    74 2E                     JE          L$119 
0E32    8B 9C D8 6B               MOV         BX,word ptr 0x6bd8[SI] 
0E36    89 F0                     MOV         AX,SI 
0E38    8C DA                     MOV         DX,DS 
0E3A    0E                        PUSH        CS 
0E3B    E8 00 00                  CALL        int far GifDecoder::CalculateLineIndex( int ) 
0E3E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E41    8B BC 2E 64               MOV         DI,word ptr 0x642e[SI] 
0E45    01 C7                     ADD         DI,AX 
0E47    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
0E4A    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0E4D    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
0E50    75 10                     JNE         L$120 
0E52    89 FB                     MOV         BX,DI 
0E54    89 F0                     MOV         AX,SI 
0E56    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0E59    0E                        PUSH        CS 
0E5A    E8 00 00                  CALL        void far GifDecoder::EmitLine( int ) 
0E5D    E9 CB 00                  JMP         L$128 
0E60                          L$119:
0E60    EB 62                     JMP         L$123 
0E62                          L$120:
0E62    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0E65    89 F8                     MOV         AX,DI 
0E67    99                        CWD         
0E68    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0E6B    31 C9                     XOR         CX,CX 
0E6D    9A 00 00 00 00            CALL        __I4M 
0E72    89 C3                     MOV         BX,AX 
0E74    89 D1                     MOV         CX,DX 
0E76    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0E79    99                        CWD         
0E7A    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0E7D    89 56 F6                  MOV         word ptr -0xa[BP],DX 
0E80    89 D8                     MOV         AX,BX 
0E82    89 CA                     MOV         DX,CX 
0E84    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
0E87    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
0E8A    9A 00 00 00 00            CALL        __I4D 
0E8F    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0E92    8D 45 01                  LEA         AX,0x1[DI] 
0E95    99                        CWD         
0E96    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0E99    31 C9                     XOR         CX,CX 
0E9B    9A 00 00 00 00            CALL        __I4M 
0EA0    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
0EA3    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
0EA6    9A 00 00 00 00            CALL        __I4D 
0EAB    89 C7                     MOV         DI,AX 
0EAD    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
0EB0    EB 0C                     JMP         L$122 
0EB2                          L$121:
0EB2    89 CB                     MOV         BX,CX 
0EB4    89 F0                     MOV         AX,SI 
0EB6    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0EB9    0E                        PUSH        CS 
0EBA    E8 00 00                  CALL        void far GifDecoder::EmitLine( int ) 
0EBD    41                        INC         CX 
0EBE                          L$122:
0EBE    39 F9                     CMP         CX,DI 
0EC0    7C F0                     JL          L$121 
0EC2    EB 67                     JMP         L$128 
0EC4                          L$123:
0EC4    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
0EC7    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0ECA    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
0ECD    75 14                     JNE         L$124 
0ECF    89 FB                     MOV         BX,DI 
0ED1    89 F0                     MOV         AX,SI 
0ED3    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0ED6    0E                        PUSH        CS 
0ED7    E8 00 00                  CALL        void far GifDecoder::EmitLine( int ) 
0EDA    47                        INC         DI 
0EDB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0EDE    89 7C 02                  MOV         word ptr 0x2[SI],DI 
0EE1    EB 48                     JMP         L$128 
0EE3                          L$124:
0EE3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0EE6    01 84 E4 6B               ADD         word ptr 0x6be4[SI],AX 
0EEA                          L$125:
0EEA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0EED    8B 84 E4 6B               MOV         AX,word ptr 0x6be4[SI] 
0EF1    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
0EF4    7C 2E                     JL          L$127 
0EF6    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
0EF9    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0EFC    26 8B 84 E2 6B            MOV         AX,word ptr ES:0x6be2[SI] 
0F01    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
0F04    73 0E                     JAE         L$126 
0F06    06                        PUSH        ES 
0F07    1F                        POP         DS 
0F08    8B 9C E2 6B               MOV         BX,word ptr 0x6be2[SI] 
0F0C    89 F0                     MOV         AX,SI 
0F0E    8C C2                     MOV         DX,ES 
0F10    0E                        PUSH        CS 
0F11    E8 00 00                  CALL        void far GifDecoder::EmitLine( int ) 
0F14                          L$126:
0F14    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0F17    FF 84 E2 6B               INC         word ptr 0x6be2[SI] 
0F1B    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0F1E    29 84 E4 6B               SUB         word ptr 0x6be4[SI],AX 
0F22    EB C6                     JMP         L$125 
0F24                          L$127:
0F24    8B 84 E2 6B               MOV         AX,word ptr 0x6be2[SI] 
0F28    89 44 02                  MOV         word ptr 0x2[SI],AX 
0F2B                          L$128:
0F2B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0F2E                          L$129:
0F2E    FF 84 D8 6B               INC         word ptr 0x6bd8[SI] 
0F32    89 EC                     MOV         SP,BP 
0F34    5D                        POP         BP 
0F35    5F                        POP         DI 
0F36    5E                        POP         SI 
0F37    59                        POP         CX 
0F38    5B                        POP         BX 
0F39    CB                        RETF        

Routine Size: 366 bytes,    Routine Base: Gif_TEXT + 0DCC

0F3A                          void far GifDecoder::EmitLine( int ):
0F3A    51                        PUSH        CX 
0F3B    56                        PUSH        SI 
0F3C    57                        PUSH        DI 
0F3D    55                        PUSH        BP 
0F3E    89 E5                     MOV         BP,SP 
0F40    83 EC 54                  SUB         SP,0x0054 
0F43    50                        PUSH        AX 
0F44    52                        PUSH        DX 
0F45    53                        PUSH        BX 
0F46    85 DB                     TEST        BX,BX 
0F48    7C 14                     JL          L$130 
0F4A    8E DA                     MOV         DS,DX 
0F4C    89 C3                     MOV         BX,AX 
0F4E    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0F51    89 C6                     MOV         SI,AX 
0F53    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
0F56    8B 46 A6                  MOV         AX,word ptr -0x5a[BP] 
0F59    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
0F5C    72 34                     JB          L$131 
0F5E                          L$130:
0F5E    8E 5E A8                  MOV         DS,word ptr -0x58[BP] 
0F61    8B 5E AA                  MOV         BX,word ptr -0x56[BP] 
0F64    FF B7 D8 6B               PUSH        word ptr 0x6bd8[BX] 
0F68    FF B7 1F 64               PUSH        word ptr 0x641f[BX] 
0F6C    FF B7 32 64               PUSH        word ptr 0x6432[BX] 
0F70    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0F73    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
0F76    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
0F79    FF 77 02                  PUSH        word ptr 0x2[BX] 
0F7C    FF 76 A6                  PUSH        word ptr -0x5a[BP] 
0F7F    B8 00 00                  MOV         AX,Gif_DATA2 
0F82    50                        PUSH        AX 
0F83    B8 E2 00                  MOV         AX,offset L$205 
0F86    50                        PUSH        AX 
0F87    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0F8C    83 C4 0E                  ADD         SP,0x000e 
0F8F    E9 DD FC                  JMP         L$100 
0F92                          L$131:
0F92    8D 47 08                  LEA         AX,0x8[BX] 
0F95    BA B4 03                  MOV         DX,0x03b4 
0F98    52                        PUSH        DX 
0F99    BB 23 01                  MOV         BX,offset L$206 
0F9C    B9 00 00                  MOV         CX,Gif_DATA2 
0F9F    8C DA                     MOV         DX,DS 
0FA1    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0FA6    89 C1                     MOV         CX,AX 
0FA8    8E DA                     MOV         DS,DX 
0FAA    8B 46 A6                  MOV         AX,word ptr -0x5a[BP] 
0FAD    BA 07 00                  MOV         DX,0x0007 
0FB0    F7 EA                     IMUL        DX 
0FB2    89 C6                     MOV         SI,AX 
0FB4    01 CE                     ADD         SI,CX 
0FB6    16                        PUSH        SS 
0FB7    07                        POP         ES 
0FB8    8D 7E AC                  LEA         DI,-0x54[BP] 
0FBB    A5                        MOVSW       
0FBC    A5                        MOVSW       
0FBD    A5                        MOVSW       
0FBE    A4                        MOVSB       
0FBF    8A 46 AC                  MOV         AL,byte ptr -0x54[BP] 
0FC2    84 C0                     TEST        AL,AL 
0FC4    76 04                     JBE         L$132 
0FC6    3C 04                     CMP         AL,0x04 
0FC8    76 4D                     JBE         L$133 
0FCA                          L$132:
0FCA    8A 46 AC                  MOV         AL,byte ptr -0x54[BP] 
0FCD    30 E4                     XOR         AH,AH 
0FCF    50                        PUSH        AX 
0FD0    8A 56 B0                  MOV         DL,byte ptr -0x50[BP] 
0FD3    30 F6                     XOR         DH,DH 
0FD5    52                        PUSH        DX 
0FD6    8A 56 AF                  MOV         DL,byte ptr -0x51[BP] 
0FD9    52                        PUSH        DX 
0FDA    8A 56 AE                  MOV         DL,byte ptr -0x52[BP] 
0FDD    52                        PUSH        DX 
0FDE    8A 56 AD                  MOV         DL,byte ptr -0x53[BP] 
0FE1    52                        PUSH        DX 
0FE2    50                        PUSH        AX 
0FE3    8E 5E A8                  MOV         DS,word ptr -0x58[BP] 
0FE6    8B 5E AA                  MOV         BX,word ptr -0x56[BP] 
0FE9    FF B7 D8 6B               PUSH        word ptr 0x6bd8[BX] 
0FED    FF B7 1F 64               PUSH        word ptr 0x641f[BX] 
0FF1    FF B7 32 64               PUSH        word ptr 0x6432[BX] 
0FF5    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0FF8    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
0FFB    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
0FFE    FF 77 02                  PUSH        word ptr 0x2[BX] 
1001    FF 76 A6                  PUSH        word ptr -0x5a[BP] 
1004    B8 00 00                  MOV         AX,Gif_DATA2 
1007    50                        PUSH        AX 
1008    B8 3B 01                  MOV         AX,offset L$207 
100B    50                        PUSH        AX 
100C    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1011    83 C4 1A                  ADD         SP,0x001a 
1014    E9 58 FC                  JMP         L$100 
1017                          L$133:
1017    B8 C1 03                  MOV         AX,0x03c1 
101A    50                        PUSH        AX 
101B    BB A3 01                  MOV         BX,offset L$208 
101E    B9 00 00                  MOV         CX,Gif_DATA2 
1021    8C D2                     MOV         DX,SS 
1023    8D 46 AC                  LEA         AX,-0x54[BP] 
1026    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
102B    89 C3                     MOV         BX,AX 
102D    8E DA                     MOV         DS,DX 
102F    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
1032    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
1035    26 8B 74 04               MOV         SI,word ptr ES:0x4[SI] 
1039    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
103C    26 8B 45 06               MOV         AX,word ptr ES:0x6[DI] 
1040    89 46 EE                  MOV         word ptr -0x12[BP],AX 
1043    8E C0                     MOV         ES,AX 
1045    26 80 7C 06 08            CMP         byte ptr ES:0x6[SI],0x08 
104A    74 03                     JE          L$134 
104C    E9 35 03                  JMP         L$151 
104F                          L$134:
104F    8B 56 A6                  MOV         DX,word ptr -0x5a[BP] 
1052    83 E2 03                  AND         DX,0x0003 
1055    89 D0                     MOV         AX,DX 
1057    D1 E0                     SHL         AX,0x01 
1059    D1 E0                     SHL         AX,0x01 
105B    89 46 EC                  MOV         word ptr -0x14[BP],AX 
105E    C7 46 F4 00 00            MOV         word ptr -0xc[BP],0x0000 
1063    8D 85 0F 04               LEA         AX,0x40f[DI] 
1067    B1 0A                     MOV         CL,0x0a 
1069    D3 E2                     SHL         DX,CL 
106B    89 D1                     MOV         CX,DX 
106D    80 C5 03                  ADD         CH,0x03 
1070    89 4E D8                  MOV         word ptr -0x28[BP],CX 
1073    89 D7                     MOV         DI,DX 
1075    81 C7 00 02               ADD         DI,0x0200 
1079    89 D1                     MOV         CX,DX 
107B    FE C5                     INC         CH 
107D    89 4E BE                  MOV         word ptr -0x42[BP],CX 
1080    89 C1                     MOV         CX,AX 
1082    01 D1                     ADD         CX,DX 
1084    8B 56 D8                  MOV         DX,word ptr -0x28[BP] 
1087    01 C2                     ADD         DX,AX 
1089    89 56 E0                  MOV         word ptr -0x20[BP],DX 
108C    89 C2                     MOV         DX,AX 
108E    01 FA                     ADD         DX,DI 
1090    03 46 BE                  ADD         AX,word ptr -0x42[BP] 
1093    26 8B 34                  MOV         SI,word ptr ES:[SI] 
1096    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
1099    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
109C    26 3B B5 D4 6B            CMP         SI,word ptr ES:0x6bd4[DI] 
10A1    74 03                     JE          L$135 
10A3    E9 E3 00                  JMP         L$140 
10A6                          L$135:
10A6    8C C6                     MOV         SI,ES 
10A8    8C 46 CC                  MOV         word ptr -0x34[BP],ES 
10AB    89 46 C2                  MOV         word ptr -0x3e[BP],AX 
10AE    8C 46 CE                  MOV         word ptr -0x32[BP],ES 
10B1    89 56 DA                  MOV         word ptr -0x26[BP],DX 
10B4    8C 46 C6                  MOV         word ptr -0x3a[BP],ES 
10B7    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
10BA    89 46 C8                  MOV         word ptr -0x38[BP],AX 
10BD    8C C0                     MOV         AX,ES 
10BF    8C 46 D6                  MOV         word ptr -0x2a[BP],ES 
10C2    31 F0                     XOR         AX,SI 
10C4                          L$136:
10C4    89 C2                     MOV         DX,AX 
10C6    83 C2 03                  ADD         DX,0x0003 
10C9    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
10CC    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
10CF    26 3B 94 D4 6B            CMP         DX,word ptr ES:0x6bd4[SI] 
10D4    7D 70                     JGE         L$137 
10D6    8C 46 B6                  MOV         word ptr -0x4a[BP],ES 
10D9    01 C6                     ADD         SI,AX 
10DB    89 76 BC                  MOV         word ptr -0x44[BP],SI 
10DE    26 8A 94 54 64            MOV         DL,byte ptr ES:0x6454[SI] 
10E3    30 F6                     XOR         DH,DH 
10E5    8E 46 CC                  MOV         ES,word ptr -0x34[BP] 
10E8    89 CF                     MOV         DI,CX 
10EA    01 D7                     ADD         DI,DX 
10EC    89 DE                     MOV         SI,BX 
10EE    01 C6                     ADD         SI,AX 
10F0    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
10F3    88 14                     MOV         byte ptr [SI],DL 
10F5    8E 46 B6                  MOV         ES,word ptr -0x4a[BP] 
10F8    8B 7E BC                  MOV         DI,word ptr -0x44[BP] 
10FB    26 8A 95 55 64            MOV         DL,byte ptr ES:0x6455[DI] 
1100    8E 46 CE                  MOV         ES,word ptr -0x32[BP] 
1103    8B 7E C2                  MOV         DI,word ptr -0x3e[BP] 
1106    01 D7                     ADD         DI,DX 
1108    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
110B    88 54 01                  MOV         byte ptr 0x1[SI],DL 
110E    8E 46 B6                  MOV         ES,word ptr -0x4a[BP] 
1111    8B 7E BC                  MOV         DI,word ptr -0x44[BP] 
1114    26 8A 95 56 64            MOV         DL,byte ptr ES:0x6456[DI] 
1119    8E 46 C6                  MOV         ES,word ptr -0x3a[BP] 
111C    8B 7E DA                  MOV         DI,word ptr -0x26[BP] 
111F    01 D7                     ADD         DI,DX 
1121    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
1124    88 54 02                  MOV         byte ptr 0x2[SI],DL 
1127    8E 46 B6                  MOV         ES,word ptr -0x4a[BP] 
112A    8B 7E BC                  MOV         DI,word ptr -0x44[BP] 
112D    26 8A 95 57 64            MOV         DL,byte ptr ES:0x6457[DI] 
1132    8E 46 D6                  MOV         ES,word ptr -0x2a[BP] 
1135    8B 7E C8                  MOV         DI,word ptr -0x38[BP] 
1138    01 D7                     ADD         DI,DX 
113A    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
113D    88 54 03                  MOV         byte ptr 0x3[SI],DL 
1140    05 04 00                  ADD         AX,0x0004 
1143    E9 7E FF                  JMP         L$136 
1146                          L$137:
1146    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
1149                          L$138:
1149    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
114C    26 3B 84 D4 6B            CMP         AX,word ptr ES:0x6bd4[SI] 
1151    7D 33                     JGE         L$139 
1153    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
1156    03 56 F4                  ADD         DX,word ptr -0xc[BP] 
1159    88 D6                     MOV         DH,DL 
115B    30 D2                     XOR         DL,DL 
115D    89 F7                     MOV         DI,SI 
115F    01 D7                     ADD         DI,DX 
1161    01 C6                     ADD         SI,AX 
1163    26 8A 94 54 64            MOV         DL,byte ptr ES:0x6454[SI] 
1168    30 F6                     XOR         DH,DH 
116A    01 D7                     ADD         DI,DX 
116C    89 DE                     MOV         SI,BX 
116E    01 C6                     ADD         SI,AX 
1170    26 8A 95 0F 04            MOV         DL,byte ptr ES:0x40f[DI] 
1175    88 14                     MOV         byte ptr [SI],DL 
1177    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
117A    42                        INC         DX 
117B    30 F6                     XOR         DH,DH 
117D    80 E2 03                  AND         DL,0x03 
1180    89 56 F4                  MOV         word ptr -0xc[BP],DX 
1183    40                        INC         AX 
1184    EB C3                     JMP         L$138 
1186                          L$139:
1186    E9 68 07                  JMP         L$197 
1189                          L$140:
1189    89 FE                     MOV         SI,DI 
118B    26 83 BC E0 6B 00         CMP         word ptr ES:0x6be0[SI],0x0000 
1191    75 03                     JNE         L$142 
1193                          L$141:
1193    E9 52 01                  JMP         L$146 
1196                          L$142:
1196    26 8B B4 D4 6B            MOV         SI,word ptr ES:0x6bd4[SI] 
119B    26 3B B5 D6 6B            CMP         SI,word ptr ES:0x6bd6[DI] 
11A0    75 F1                     JNE         L$141 
11A2    89 4E BA                  MOV         word ptr -0x46[BP],CX 
11A5    8C C1                     MOV         CX,ES 
11A7    89 46 D0                  MOV         word ptr -0x30[BP],AX 
11AA    8C 46 B8                  MOV         word ptr -0x48[BP],ES 
11AD    89 56 B4                  MOV         word ptr -0x4c[BP],DX 
11B0    8C 46 D2                  MOV         word ptr -0x2e[BP],ES 
11B3    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
11B6    89 46 CA                  MOV         word ptr -0x36[BP],AX 
11B9    8C C0                     MOV         AX,ES 
11BB    8C 46 D4                  MOV         word ptr -0x2c[BP],ES 
11BE    31 C8                     XOR         AX,CX 
11C0                          L$143:
11C0    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
11C3    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
11C6    26 8B 74 04               MOV         SI,word ptr ES:0x4[SI] 
11CA    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
11CD    26 8E 45 06               MOV         ES,word ptr ES:0x6[DI] 
11D1    89 C2                     MOV         DX,AX 
11D3    83 C2 03                  ADD         DX,0x0003 
11D6    26 3B 14                  CMP         DX,word ptr ES:[SI] 
11D9    72 03                     JB          L$144 
11DB    E9 B8 00                  JMP         L$145 
11DE                          L$144:
11DE    89 C2                     MOV         DX,AX 
11E0    D1 E2                     SHL         DX,0x01 
11E2    8B 76 A8                  MOV         SI,word ptr -0x58[BP] 
11E5    89 76 BC                  MOV         word ptr -0x44[BP],SI 
11E8    89 FE                     MOV         SI,DI 
11EA    01 D6                     ADD         SI,DX 
11EC    8B 56 A8                  MOV         DX,word ptr -0x58[BP] 
11EF    8E 46 BC                  MOV         ES,word ptr -0x44[BP] 
11F2    26 03 BC D4 66            ADD         DI,word ptr ES:0x66d4[SI] 
11F7    8E C2                     MOV         ES,DX 
11F9    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
11FE    30 F6                     XOR         DH,DH 
1200    8E C1                     MOV         ES,CX 
1202    8B 7E BA                  MOV         DI,word ptr -0x46[BP] 
1205    01 D7                     ADD         DI,DX 
1207    89 DA                     MOV         DX,BX 
1209    01 C2                     ADD         DX,AX 
120B    89 56 B6                  MOV         word ptr -0x4a[BP],DX 
120E    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
1211    8B 7E B6                  MOV         DI,word ptr -0x4a[BP] 
1214    88 15                     MOV         byte ptr [DI],DL 
1216    8B 56 A8                  MOV         DX,word ptr -0x58[BP] 
1219    8E 46 BC                  MOV         ES,word ptr -0x44[BP] 
121C    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
121F    26 03 BC D6 66            ADD         DI,word ptr ES:0x66d6[SI] 
1224    8E C2                     MOV         ES,DX 
1226    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
122B    30 F6                     XOR         DH,DH 
122D    8E 46 B8                  MOV         ES,word ptr -0x48[BP] 
1230    8B 7E D0                  MOV         DI,word ptr -0x30[BP] 
1233    01 D7                     ADD         DI,DX 
1235    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
1238    8B 7E B6                  MOV         DI,word ptr -0x4a[BP] 
123B    88 55 01                  MOV         byte ptr 0x1[DI],DL 
123E    8B 56 A8                  MOV         DX,word ptr -0x58[BP] 
1241    8E 46 BC                  MOV         ES,word ptr -0x44[BP] 
1244    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
1247    26 03 BC D8 66            ADD         DI,word ptr ES:0x66d8[SI] 
124C    8E C2                     MOV         ES,DX 
124E    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
1253    30 F6                     XOR         DH,DH 
1255    8E 46 D2                  MOV         ES,word ptr -0x2e[BP] 
1258    8B 7E B4                  MOV         DI,word ptr -0x4c[BP] 
125B    01 D7                     ADD         DI,DX 
125D    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
1260    8B 7E B6                  MOV         DI,word ptr -0x4a[BP] 
1263    88 55 02                  MOV         byte ptr 0x2[DI],DL 
1266    8B 56 A8                  MOV         DX,word ptr -0x58[BP] 
1269    8E 46 BC                  MOV         ES,word ptr -0x44[BP] 
126C    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
126F    26 03 BC DA 66            ADD         DI,word ptr ES:0x66da[SI] 
1274    89 FE                     MOV         SI,DI 
1276    8E C2                     MOV         ES,DX 
1278    26 8A 94 54 64            MOV         DL,byte ptr ES:0x6454[SI] 
127D    30 F6                     XOR         DH,DH 
127F    8E 46 D4                  MOV         ES,word ptr -0x2c[BP] 
1282    8B 76 CA                  MOV         SI,word ptr -0x36[BP] 
1285    01 D6                     ADD         SI,DX 
1287    26 8A 14                  MOV         DL,byte ptr ES:[SI] 
128A    8B 76 B6                  MOV         SI,word ptr -0x4a[BP] 
128D    88 54 03                  MOV         byte ptr 0x3[SI],DL 
1290    05 04 00                  ADD         AX,0x0004 
1293    E9 2A FF                  JMP         L$143 
1296                          L$145:
1296    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
1299    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
129C    26 8B 74 04               MOV         SI,word ptr ES:0x4[SI] 
12A0    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
12A3    26 8E 45 06               MOV         ES,word ptr ES:0x6[DI] 
12A7    26 3B 04                  CMP         AX,word ptr ES:[SI] 
12AA    73 6E                     JAE         L$147 
12AC    89 C2                     MOV         DX,AX 
12AE    D1 E2                     SHL         DX,0x01 
12B0    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
12B3    89 FE                     MOV         SI,DI 
12B5    01 D6                     ADD         SI,DX 
12B7    26 03 BC D4 66            ADD         DI,word ptr ES:0x66d4[SI] 
12BC    89 FE                     MOV         SI,DI 
12BE    26 8A 8C 54 64            MOV         CL,byte ptr ES:0x6454[SI] 
12C3    30 ED                     XOR         CH,CH 
12C5    89 C2                     MOV         DX,AX 
12C7    30 E6                     XOR         DH,AH 
12C9    80 E2 03                  AND         DL,0x03 
12CC    03 56 EC                  ADD         DX,word ptr -0x14[BP] 
12CF    88 D6                     MOV         DH,DL 
12D1    30 D2                     XOR         DL,DL 
12D3    89 D6                     MOV         SI,DX 
12D5    03 76 AA                  ADD         SI,word ptr -0x56[BP] 
12D8    01 CE                     ADD         SI,CX 
12DA    89 DF                     MOV         DI,BX 
12DC    01 C7                     ADD         DI,AX 
12DE    26 8A 94 0F 04            MOV         DL,byte ptr ES:0x40f[SI] 
12E3    88 15                     MOV         byte ptr [DI],DL 
12E5    40                        INC         AX 
12E6    EB AE                     JMP         L$145 
12E8                          L$146:
12E8    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
12EB    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
12EE    26 8B 84 D4 6B            MOV         AX,word ptr ES:0x6bd4[SI] 
12F3    D1 E0                     SHL         AX,0x01 
12F5    89 46 DE                  MOV         word ptr -0x22[BP],AX 
12F8    26 8B 74 04               MOV         SI,word ptr ES:0x4[SI] 
12FC    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
12FF    26 8E 45 06               MOV         ES,word ptr ES:0x6[DI] 
1303    26 8B 04                  MOV         AX,word ptr ES:[SI] 
1306    D1 E0                     SHL         AX,0x01 
1308    89 46 C0                  MOV         word ptr -0x40[BP],AX 
130B    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
130E    26 2B 04                  SUB         AX,word ptr ES:[SI] 
1311    C7 46 E4 00 00            MOV         word ptr -0x1c[BP],0x0000 
1316    31 C9                     XOR         CX,CX 
1318    EB 07                     JMP         L$149 
131A                          L$147:
131A    E9 D4 05                  JMP         L$197 
131D                          L$148:
131D    03 46 DE                  ADD         AX,word ptr -0x22[BP] 
1320    41                        INC         CX 
1321                          L$149:
1321    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
1324    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
1327    26 8B 74 04               MOV         SI,word ptr ES:0x4[SI] 
132B    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
132E    26 8E 45 06               MOV         ES,word ptr ES:0x6[DI] 
1332    26 3B 0C                  CMP         CX,word ptr ES:[SI] 
1335    73 E3                     JAE         L$147 
1337    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
133A    03 56 F4                  ADD         DX,word ptr -0xc[BP] 
133D    88 56 BD                  MOV         byte ptr -0x43[BP],DL 
1340    C6 46 BC 00               MOV         byte ptr -0x44[BP],0x00 
1344    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
1347    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
134A    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
134D    03 76 E4                  ADD         SI,word ptr -0x1c[BP] 
1350    26 8A 94 54 64            MOV         DL,byte ptr ES:0x6454[SI] 
1355    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
1358    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
135C    8B 76 BC                  MOV         SI,word ptr -0x44[BP] 
135F    01 FE                     ADD         SI,DI 
1361    89 DF                     MOV         DI,BX 
1363    01 CF                     ADD         DI,CX 
1365    26 8A 94 0F 04            MOV         DL,byte ptr ES:0x40f[SI] 
136A    88 15                     MOV         byte ptr [DI],DL 
136C    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
136F    42                        INC         DX 
1370    30 F6                     XOR         DH,DH 
1372    80 E2 03                  AND         DL,0x03 
1375    89 56 F4                  MOV         word ptr -0xc[BP],DX 
1378                          L$150:
1378    85 C0                     TEST        AX,AX 
137A    7E A1                     JLE         L$148 
137C    FF 46 E4                  INC         word ptr -0x1c[BP] 
137F    2B 46 C0                  SUB         AX,word ptr -0x40[BP] 
1382    EB F4                     JMP         L$150 
1384                          L$151:
1384    8B 46 A6                  MOV         AX,word ptr -0x5a[BP] 
1387    25 0F 00                  AND         AX,0x000f 
138A    B1 04                     MOV         CL,0x04 
138C    D3 E0                     SHL         AX,CL 
138E    8C 56 F2                  MOV         word ptr -0xe[BP],SS 
1391    BA 00 00                  MOV         DX,offset char unsigned const far ImageDecoder::greyDitherMatrix[] 
1394    01 C2                     ADD         DX,AX 
1396    89 56 F0                  MOV         word ptr -0x10[BP],DX 
1399    30 C0                     XOR         AL,AL 
139B    B4 80                     MOV         AH,0x80 
139D    C7 46 FE 00 00            MOV         word ptr -0x2[BP],0x0000 
13A2    26 8B 14                  MOV         DX,word ptr ES:[SI] 
13A5    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
13A8    26 3B 95 D4 6B            CMP         DX,word ptr ES:0x6bd4[DI] 
13AD    75 20                     JNE         L$153 
13AF    8C 46 F8                  MOV         word ptr -0x8[BP],ES 
13B2    8D B5 54 64               LEA         SI,0x6454[DI] 
13B6    B1 03                     MOV         CL,0x03 
13B8    D3 FA                     SAR         DX,CL 
13BA    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
13BD    31 C9                     XOR         CX,CX 
13BF                          L$152:
13BF    83 7E E6 00               CMP         word ptr -0x1a[BP],0x0000 
13C3    74 0D                     JE          L$154 
13C5    F6 C1 08                  TEST        CL,0x08 
13C8    74 0B                     JE          L$155 
13CA    BA 08 00                  MOV         DX,0x0008 
13CD    EB 08                     JMP         L$156 
13CF                          L$153:
13CF    E9 DD 01                  JMP         L$170 
13D2                          L$154:
13D2    E9 6E 01                  JMP         L$165 
13D5                          L$155:
13D5    31 D2                     XOR         DX,DX 
13D7                          L$156:
13D7    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
13DA    89 7E FA                  MOV         word ptr -0x6[BP],DI 
13DD    8B 7E F0                  MOV         DI,word ptr -0x10[BP] 
13E0    01 D7                     ADD         DI,DX 
13E2    89 7E F6                  MOV         word ptr -0xa[BP],DI 
13E5    30 C0                     XOR         AL,AL 
13E7    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
13EA    26 8A 14                  MOV         DL,byte ptr ES:[SI] 
13ED    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
13F0    88 46 BD                  MOV         byte ptr -0x43[BP],AL 
13F3    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
13F6    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
13F9    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
13FC    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
1401    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1404    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
1407    26 3A 15                  CMP         DL,byte ptr ES:[DI] 
140A    76 02                     JBE         L$157 
140C    B0 80                     MOV         AL,0x80 
140E                          L$157:
140E    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
1411    26 8A 54 01               MOV         DL,byte ptr ES:0x1[SI] 
1415    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
1418    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
141C    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
141F    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
1422    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
1425    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
142A    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
142D    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
1430    26 3A 55 01               CMP         DL,byte ptr ES:0x1[DI] 
1434    76 02                     JBE         L$158 
1436    0C 40                     OR          AL,0x40 
1438                          L$158:
1438    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
143B    26 8A 54 02               MOV         DL,byte ptr ES:0x2[SI] 
143F    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
1442    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
1446    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
1449    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
144C    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
144F    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
1454    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1457    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
145A    26 3A 55 02               CMP         DL,byte ptr ES:0x2[DI] 
145E    76 02                     JBE         L$159 
1460    0C 20                     OR          AL,0x20 
1462                          L$159:
1462    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
1465    26 8A 54 03               MOV         DL,byte ptr ES:0x3[SI] 
1469    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
146C    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
1470    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
1473    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
1476    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
1479    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
147E    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1481    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
1484    26 3A 55 03               CMP         DL,byte ptr ES:0x3[DI] 
1488    76 02                     JBE         L$160 
148A    0C 10                     OR          AL,0x10 
148C                          L$160:
148C    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
148F    26 8A 54 04               MOV         DL,byte ptr ES:0x4[SI] 
1493    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
1496    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
149A    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
149D    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
14A0    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
14A3    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
14A8    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
14AB    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
14AE    26 3A 55 04               CMP         DL,byte ptr ES:0x4[DI] 
14B2    76 02                     JBE         L$161 
14B4    0C 08                     OR          AL,0x08 
14B6                          L$161:
14B6    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
14B9    26 8A 54 05               MOV         DL,byte ptr ES:0x5[SI] 
14BD    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
14C0    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
14C4    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
14C7    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
14CA    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
14CD    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
14D2    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
14D5    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
14D8    26 3A 55 05               CMP         DL,byte ptr ES:0x5[DI] 
14DC    76 02                     JBE         L$162 
14DE    0C 04                     OR          AL,0x04 
14E0                          L$162:
14E0    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
14E3    26 8A 54 06               MOV         DL,byte ptr ES:0x6[SI] 
14E7    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
14EA    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
14EE    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
14F1    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
14F4    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
14F7    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
14FC    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
14FF    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
1502    26 3A 55 06               CMP         DL,byte ptr ES:0x6[DI] 
1506    76 02                     JBE         L$163 
1508    0C 02                     OR          AL,0x02 
150A                          L$163:
150A    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
150D    26 8A 54 07               MOV         DL,byte ptr ES:0x7[SI] 
1511    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
1514    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
1518    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
151B    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
151E    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
1521    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
1526    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1529    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
152C    26 3A 55 07               CMP         DL,byte ptr ES:0x7[DI] 
1530    76 02                     JBE         L$164 
1532    0C 01                     OR          AL,0x01 
1534                          L$164:
1534    88 07                     MOV         byte ptr [BX],AL 
1536    43                        INC         BX 
1537    83 C6 08                  ADD         SI,0x0008 
153A    83 C1 08                  ADD         CX,0x0008 
153D    FF 4E E6                  DEC         word ptr -0x1a[BP] 
1540    E9 7C FE                  JMP         L$152 
1543                          L$165:
1543    89 CA                     MOV         DX,CX 
1545    30 EE                     XOR         DH,CH 
1547    80 E2 0F                  AND         DL,0x0f 
154A    89 56 FE                  MOV         word ptr -0x2[BP],DX 
154D    30 C0                     XOR         AL,AL 
154F                          L$166:
154F    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
1552    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
1555    26 3B 8C D4 6B            CMP         CX,word ptr ES:0x6bd4[SI] 
155A    7D 4B                     JGE         L$169 
155C    01 CE                     ADD         SI,CX 
155E    26 8A 94 54 64            MOV         DL,byte ptr ES:0x6454[SI] 
1563    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
1566    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
156A    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
156D    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
1570    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
1573    89 56 BC                  MOV         word ptr -0x44[BP],DX 
1576    8B 76 F0                  MOV         SI,word ptr -0x10[BP] 
1579    03 76 FE                  ADD         SI,word ptr -0x2[BP] 
157C    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
1581    8E 46 BC                  MOV         ES,word ptr -0x44[BP] 
1584    26 3A 14                  CMP         DL,byte ptr ES:[SI] 
1587    76 02                     JBE         L$167 
1589    08 E0                     OR          AL,AH 
158B                          L$167:
158B    D0 EC                     SHR         AH,0x01 
158D    84 E4                     TEST        AH,AH 
158F    75 07                     JNE         L$168 
1591    88 07                     MOV         byte ptr [BX],AL 
1593    30 C0                     XOR         AL,AL 
1595    B4 80                     MOV         AH,0x80 
1597    43                        INC         BX 
1598                          L$168:
1598    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
159B    42                        INC         DX 
159C    30 F6                     XOR         DH,DH 
159E    80 E2 0F                  AND         DL,0x0f 
15A1    89 56 FE                  MOV         word ptr -0x2[BP],DX 
15A4    41                        INC         CX 
15A5    EB A8                     JMP         L$166 
15A7                          L$169:
15A7    80 FC 80                  CMP         AH,0x80 
15AA    74 36                     JE          L$172 
15AC    E9 40 03                  JMP         L$196 
15AF                          L$170:
15AF    26 83 BD E0 6B 00         CMP         word ptr ES:0x6be0[DI],0x0000 
15B5    74 2E                     JE          L$173 
15B7    26 8B 95 D4 6B            MOV         DX,word ptr ES:0x6bd4[DI] 
15BC    26 3B 95 D6 6B            CMP         DX,word ptr ES:0x6bd6[DI] 
15C1    75 22                     JNE         L$173 
15C3    B1 03                     MOV         CL,0x03 
15C5    8E 46 EE                  MOV         ES,word ptr -0x12[BP] 
15C8    26 8B 14                  MOV         DX,word ptr ES:[SI] 
15CB    D3 EA                     SHR         DX,CL 
15CD    89 56 EA                  MOV         word ptr -0x16[BP],DX 
15D0    31 C9                     XOR         CX,CX 
15D2                          L$171:
15D2    83 7E EA 00               CMP         word ptr -0x16[BP],0x0000 
15D6    74 10                     JE          L$174 
15D8    F6 C1 08                  TEST        CL,0x08 
15DB    74 0E                     JE          L$175 
15DD    BA 08 00                  MOV         DX,0x0008 
15E0    EB 0B                     JMP         L$176 
15E2                          L$172:
15E2    E9 0C 03                  JMP         L$197 
15E5                          L$173:
15E5    E9 5C 02                  JMP         L$190 
15E8                          L$174:
15E8    E9 D9 01                  JMP         L$185 
15EB                          L$175:
15EB    31 D2                     XOR         DX,DX 
15ED                          L$176:
15ED    8B 76 F2                  MOV         SI,word ptr -0xe[BP] 
15F0    89 76 FC                  MOV         word ptr -0x4[BP],SI 
15F3    8B 76 F0                  MOV         SI,word ptr -0x10[BP] 
15F6    01 D6                     ADD         SI,DX 
15F8    30 C0                     XOR         AL,AL 
15FA    89 CA                     MOV         DX,CX 
15FC    D1 E2                     SHL         DX,0x01 
15FE    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
1601    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
1604    01 D7                     ADD         DI,DX 
1606    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
1609    26 03 95 D4 66            ADD         DX,word ptr ES:0x66d4[DI] 
160E    89 D7                     MOV         DI,DX 
1610    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
1615    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
1618    88 46 BD                  MOV         byte ptr -0x43[BP],AL 
161B    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
161E    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
1621    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
1626    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
1629    26 3A 14                  CMP         DL,byte ptr ES:[SI] 
162C    76 02                     JBE         L$177 
162E    B0 80                     MOV         AL,0x80 
1630                          L$177:
1630    89 CA                     MOV         DX,CX 
1632    D1 E2                     SHL         DX,0x01 
1634    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
1637    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
163A    01 D7                     ADD         DI,DX 
163C    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
163F    26 03 95 D6 66            ADD         DX,word ptr ES:0x66d6[DI] 
1644    89 D7                     MOV         DI,DX 
1646    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
164B    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
164E    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
1652    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
1655    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
1658    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
165D    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
1660    26 3A 54 01               CMP         DL,byte ptr ES:0x1[SI] 
1664    76 02                     JBE         L$178 
1666    0C 40                     OR          AL,0x40 
1668                          L$178:
1668    89 CA                     MOV         DX,CX 
166A    D1 E2                     SHL         DX,0x01 
166C    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
166F    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
1672    01 D7                     ADD         DI,DX 
1674    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
1677    26 03 95 D8 66            ADD         DX,word ptr ES:0x66d8[DI] 
167C    89 D7                     MOV         DI,DX 
167E    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
1683    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
1686    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
168A    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
168D    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
1690    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
1695    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
1698    26 3A 54 02               CMP         DL,byte ptr ES:0x2[SI] 
169C    76 02                     JBE         L$179 
169E    0C 20                     OR          AL,0x20 
16A0                          L$179:
16A0    89 CA                     MOV         DX,CX 
16A2    D1 E2                     SHL         DX,0x01 
16A4    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
16A7    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
16AA    01 D7                     ADD         DI,DX 
16AC    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
16AF    26 03 95 DA 66            ADD         DX,word ptr ES:0x66da[DI] 
16B4    89 D7                     MOV         DI,DX 
16B6    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
16BB    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
16BE    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
16C2    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
16C5    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
16C8    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
16CD    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
16D0    26 3A 54 03               CMP         DL,byte ptr ES:0x3[SI] 
16D4    76 02                     JBE         L$180 
16D6    0C 10                     OR          AL,0x10 
16D8                          L$180:
16D8    89 CA                     MOV         DX,CX 
16DA    D1 E2                     SHL         DX,0x01 
16DC    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
16DF    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
16E2    01 D7                     ADD         DI,DX 
16E4    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
16E7    26 03 95 DC 66            ADD         DX,word ptr ES:0x66dc[DI] 
16EC    89 D7                     MOV         DI,DX 
16EE    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
16F3    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
16F6    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
16FA    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
16FD    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
1700    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
1705    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
1708    26 3A 54 04               CMP         DL,byte ptr ES:0x4[SI] 
170C    76 02                     JBE         L$181 
170E    0C 08                     OR          AL,0x08 
1710                          L$181:
1710    89 CA                     MOV         DX,CX 
1712    D1 E2                     SHL         DX,0x01 
1714    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
1717    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
171A    01 D7                     ADD         DI,DX 
171C    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
171F    26 03 95 DE 66            ADD         DX,word ptr ES:0x66de[DI] 
1724    89 D7                     MOV         DI,DX 
1726    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
172B    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
172E    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
1732    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
1735    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
1738    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
173D    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
1740    26 3A 54 05               CMP         DL,byte ptr ES:0x5[SI] 
1744    76 02                     JBE         L$182 
1746    0C 04                     OR          AL,0x04 
1748                          L$182:
1748    89 CA                     MOV         DX,CX 
174A    D1 E2                     SHL         DX,0x01 
174C    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
174F    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
1752    01 D7                     ADD         DI,DX 
1754    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
1757    26 03 95 E0 66            ADD         DX,word ptr ES:0x66e0[DI] 
175C    89 D7                     MOV         DI,DX 
175E    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
1763    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
1766    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
176A    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
176D    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
1770    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
1775    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
1778    26 3A 54 06               CMP         DL,byte ptr ES:0x6[SI] 
177C    76 02                     JBE         L$183 
177E    0C 02                     OR          AL,0x02 
1780                          L$183:
1780    89 CA                     MOV         DX,CX 
1782    D1 E2                     SHL         DX,0x01 
1784    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
1787    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
178A    01 D7                     ADD         DI,DX 
178C    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
178F    26 03 95 E2 66            ADD         DX,word ptr ES:0x66e2[DI] 
1794    89 D7                     MOV         DI,DX 
1796    26 8A 95 54 64            MOV         DL,byte ptr ES:0x6454[DI] 
179B    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
179E    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
17A2    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
17A5    03 7E BC                  ADD         DI,word ptr -0x44[BP] 
17A8    26 8A 95 0F 03            MOV         DL,byte ptr ES:0x30f[DI] 
17AD    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
17B0    26 3A 54 07               CMP         DL,byte ptr ES:0x7[SI] 
17B4    76 02                     JBE         L$184 
17B6    0C 01                     OR          AL,0x01 
17B8                          L$184:
17B8    88 07                     MOV         byte ptr [BX],AL 
17BA    43                        INC         BX 
17BB    83 C1 08                  ADD         CX,0x0008 
17BE    FF 4E EA                  DEC         word ptr -0x16[BP] 
17C1    E9 0E FE                  JMP         L$171 
17C4                          L$185:
17C4    89 CA                     MOV         DX,CX 
17C6    30 EE                     XOR         DH,CH 
17C8    80 E2 0F                  AND         DL,0x0f 
17CB    89 56 FE                  MOV         word ptr -0x2[BP],DX 
17CE    30 C0                     XOR         AL,AL 
17D0                          L$186:
17D0    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
17D3    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
17D6    26 8B 74 04               MOV         SI,word ptr ES:0x4[SI] 
17DA    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
17DD    26 8E 45 06               MOV         ES,word ptr ES:0x6[DI] 
17E1    26 3B 0C                  CMP         CX,word ptr ES:[SI] 
17E4    72 03                     JB          L$187 
17E6    E9 BE FD                  JMP         L$169 
17E9                          L$187:
17E9    89 CA                     MOV         DX,CX 
17EB    D1 E2                     SHL         DX,0x01 
17ED    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
17F0    89 FE                     MOV         SI,DI 
17F2    01 D6                     ADD         SI,DX 
17F4    26 03 BC D4 66            ADD         DI,word ptr ES:0x66d4[SI] 
17F9    89 FE                     MOV         SI,DI 
17FB    26 8A 94 54 64            MOV         DL,byte ptr ES:0x6454[SI] 
1800    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
1803    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
1807    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
180A    03 76 BC                  ADD         SI,word ptr -0x44[BP] 
180D    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
1810    89 56 BC                  MOV         word ptr -0x44[BP],DX 
1813    8B 7E F0                  MOV         DI,word ptr -0x10[BP] 
1816    03 7E FE                  ADD         DI,word ptr -0x2[BP] 
1819    26 8A 94 0F 03            MOV         DL,byte ptr ES:0x30f[SI] 
181E    8E 46 BC                  MOV         ES,word ptr -0x44[BP] 
1821    26 3A 15                  CMP         DL,byte ptr ES:[DI] 
1824    76 02                     JBE         L$188 
1826    08 E0                     OR          AL,AH 
1828                          L$188:
1828    D0 EC                     SHR         AH,0x01 
182A    84 E4                     TEST        AH,AH 
182C    75 07                     JNE         L$189 
182E    88 07                     MOV         byte ptr [BX],AL 
1830    30 C0                     XOR         AL,AL 
1832    B4 80                     MOV         AH,0x80 
1834    43                        INC         BX 
1835                          L$189:
1835    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1838    42                        INC         DX 
1839    30 F6                     XOR         DH,DH 
183B    80 E2 0F                  AND         DL,0x0f 
183E    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1841    41                        INC         CX 
1842    EB 8C                     JMP         L$186 
1844                          L$190:
1844    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
1847    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
184A    26 8B 94 D4 6B            MOV         DX,word ptr ES:0x6bd4[SI] 
184F    D1 E2                     SHL         DX,0x01 
1851    89 56 DC                  MOV         word ptr -0x24[BP],DX 
1854    26 8B 74 04               MOV         SI,word ptr ES:0x4[SI] 
1858    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
185B    26 8E 45 06               MOV         ES,word ptr ES:0x6[DI] 
185F    26 8B 14                  MOV         DX,word ptr ES:[SI] 
1862    D1 E2                     SHL         DX,0x01 
1864    89 56 C4                  MOV         word ptr -0x3c[BP],DX 
1867    8B 4E DC                  MOV         CX,word ptr -0x24[BP] 
186A    26 2B 0C                  SUB         CX,word ptr ES:[SI] 
186D    C7 46 E2 00 00            MOV         word ptr -0x1e[BP],0x0000 
1872    C7 46 E8 00 00            MOV         word ptr -0x18[BP],0x0000 
1877    8B 7E AA                  MOV         DI,word ptr -0x56[BP] 
187A    EB 06                     JMP         L$192 
187C                          L$191:
187C    03 4E DC                  ADD         CX,word ptr -0x24[BP] 
187F    FF 46 E8                  INC         word ptr -0x18[BP] 
1882                          L$192:
1882    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
1885    8B 76 AA                  MOV         SI,word ptr -0x56[BP] 
1888    26 8B 74 04               MOV         SI,word ptr ES:0x4[SI] 
188C    26 8E 45 06               MOV         ES,word ptr ES:0x6[DI] 
1890    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
1893    26 3B 14                  CMP         DX,word ptr ES:[SI] 
1896    73 52                     JAE         L$195 
1898    8E 46 A8                  MOV         ES,word ptr -0x58[BP] 
189B    89 FE                     MOV         SI,DI 
189D    03 76 E2                  ADD         SI,word ptr -0x1e[BP] 
18A0    26 8A 94 54 64            MOV         DL,byte ptr ES:0x6454[SI] 
18A5    88 56 BC                  MOV         byte ptr -0x44[BP],DL 
18A8    C6 46 BD 00               MOV         byte ptr -0x43[BP],0x00 
18AC    89 FE                     MOV         SI,DI 
18AE    03 76 BC                  ADD         SI,word ptr -0x44[BP] 
18B1    26 8A B4 0F 03            MOV         DH,byte ptr ES:0x30f[SI] 
18B6    C4 76 F0                  LES         SI,dword ptr -0x10[BP] 
18B9    03 76 FE                  ADD         SI,word ptr -0x2[BP] 
18BC    26 8A 14                  MOV         DL,byte ptr ES:[SI] 
18BF    38 D6                     CMP         DH,DL 
18C1    76 02                     JBE         L$193 
18C3    08 E0                     OR          AL,AH 
18C5                          L$193:
18C5    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
18C8    42                        INC         DX 
18C9    30 F6                     XOR         DH,DH 
18CB    80 E2 0F                  AND         DL,0x0f 
18CE    89 56 FE                  MOV         word ptr -0x2[BP],DX 
18D1    D0 EC                     SHR         AH,0x01 
18D3    84 E4                     TEST        AH,AH 
18D5    75 07                     JNE         L$194 
18D7    88 07                     MOV         byte ptr [BX],AL 
18D9    30 C0                     XOR         AL,AL 
18DB    B4 80                     MOV         AH,0x80 
18DD    43                        INC         BX 
18DE                          L$194:
18DE    85 C9                     TEST        CX,CX 
18E0    7E 9A                     JLE         L$191 
18E2    FF 46 E2                  INC         word ptr -0x1e[BP] 
18E5    2B 4E C4                  SUB         CX,word ptr -0x3c[BP] 
18E8    EB F4                     JMP         L$194 
18EA                          L$195:
18EA    80 FC 80                  CMP         AH,0x80 
18ED    74 02                     JE          L$197 
18EF                          L$196:
18EF    88 07                     MOV         byte ptr [BX],AL 
18F1                          L$197:
18F1    8C D2                     MOV         DX,SS 
18F3    8D 46 AC                  LEA         AX,-0x54[BP] 
18F6    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
18FB    E9 71 F3                  JMP         L$100 

Routine Size: 2500 bytes,    Routine Base: Gif_TEXT + 0F3A

No disassembly errors

List of external references

SYMBOL
-------
__I4D			0E8B 0EA7 
__I4M			0E6E 0E9C 
bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned )
			0095 0323 03E8 0543 09B6 0A46 
bool far ImageDecoder::SkipBytes( char unsigned far * far *, int unsigned far &, int unsigned )
			09EF 
char signed const far ImageDecoder::colourDitherMatrix[]
			0CA8 
char unsigned const far ImageDecoder::greyDitherMatrix[]
			1392 
int far GifDecoder::CalculateLineIndex( int )
			0E3C 
MemBlockAllocator far MemoryManager::pageBlockAllocator
			0169 01EF 
MemBlockHandle far MemBlockAllocator::Allocate( short unsigned )
			0171 01F7 
memcmp_			00B1 00CD 
memset_			02BE 
VideoDriver far * far Platform::video
			0BD0 0C88 
void (far * const far __vftbl[])()
			001F 0024 
void (far * const far __vftbl[])()
			0029 002E 
void far * far MemBlockHandle::GetPtr()
			029C 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			01C8 0279 0FA2 1027 
void far GifDecoder::BuildColourDitherLUT( int )
			0BF7 
void far GifDecoder::BuildPaletteLUT( int )
			0386 05A6 
void far GifDecoder::BuildXScaleBuffer()
			04F0 
void far GifDecoder::EmitLine( int )
			0E5B 0EBB 0ED8 0F12 
void far GifDecoder::ProcessLineBuffer()
			0800 0987 
void far ImageDecoder::CalculateImageDimensions( int, int )
			011A 
void far MemBlockHandle::Commit()
			0244 02C8 18F7 
void far MemoryDebugLog( char const far *, ... )
			043F 0E04 0F88 100D 
void far Platform::FatalError( char const far *, ... )
			08EC 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Gif_DATA1 PARA USE16 00000000 bytes

Segment: Gif_DATA2 BYTE USE16 000001BB bytes
0000                          L$198:
0000    47 49 46 38 39 61 00                            GIF89a.
0007                          L$199:
0007    47 49 46 38 37 61 00                            GIF87a.
000E                          L$200:
000E    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
001E    47 69 66 2E 63 70 70 00                         Gif.cpp.
0026                          L$201:
0026    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
0036    47 69 66 2E 63 70 70 00                         Gif.cpp.
003E                          L$202:
003E    47 49 46 20 64 65 73 63 72 69 70 74 6F 72 20 78 GIF descriptor x
004E    3D 25 75 20 79 3D 25 75 20 77 3D 25 75 20 68 3D =%u y=%u w=%u h=
005E    25 75 20 73 63 72 65 65 6E 3D 25 75 78 25 75 20 %u screen=%ux%u 
006E    6F 75 74 70 75 74 3D 25 75 78 25 75 20 69 6E 74 output=%ux%u int
007E    65 72 6C 61 63 65 3D 25 75 00                   erlace=%u.
0088                          L$203:
0088    53 74 61 63 6B 20 6F 76 65 72 66 6C 6F 77 20 69 Stack overflow i
0098    6E 20 47 49 46 20 64 65 63 6F 64 69 6E 67 00    n GIF decoding.
00A7                          L$204:
00A7    47 49 46 20 73 6B 69 70 2D 65 78 74 72 61 2D 6C GIF skip-extra-l
00B7    69 6E 65 20 6C 69 6E 65 3D 25 64 20 64 65 73 63 ine line=%d desc
00C7    48 3D 25 75 20 73 63 72 65 65 6E 48 3D 25 75 20 H=%u screenH=%u 
00D7    6F 75 74 70 75 74 48 3D 25 75 00                outputH=%u.
00E2                          L$205:
00E2    47 49 46 20 65 6D 69 74 20 73 6B 69 70 2D 79 20 GIF emit skip-y 
00F2    79 3D 25 64 20 6F 75 74 70 75 74 48 3D 25 75 20 y=%d outputH=%u 
0102    64 65 73 63 48 3D 25 75 20 73 63 72 65 65 6E 48 descH=%u screenH
0112    3D 25 75 20 70 72 6F 63 65 73 73 65 64 3D 25 64 =%u processed=%d
0122    00                                              .
0123                          L$206:
0123    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
0133    47 69 66 2E 63 70 70 00                         Gif.cpp.
013B                          L$207:
013B    47 49 46 20 65 6D 69 74 20 62 61 64 2D 6C 69 6E GIF emit bad-lin
014B    65 20 79 3D 25 64 20 6F 75 74 70 75 74 48 3D 25 e y=%d outputH=%
015B    75 20 64 65 73 63 48 3D 25 75 20 73 63 72 65 65 u descH=%u scree
016B    6E 48 3D 25 75 20 70 72 6F 63 65 73 73 65 64 3D nH=%u processed=
017B    25 64 20 72 61 77 3D 25 30 32 78 20 25 30 32 78 %d raw=%02x %02x
018B    20 25 30 32 78 20 25 30 32 78 20 25 30 32 78 20  %02x %02x %02x 
019B    74 79 70 65 3D 25 75 00                         type=%u.
01A3                          L$208:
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
0012    75 04                     JNE         L$209 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$210 
0018                          L$209:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$211 
0026                          L$210:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$211:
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
0012    75 04                     JNE         L$212 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$213 
0018                          L$212:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$214 
0026                          L$213:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$214:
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
			Gif_TEXT		00000D6A
void far GifDecoder::BuildColourDitherLUT( int )
			Gif_TEXT		00000C76
void far GifDecoder::BuildPaletteLUT( int )
			Gif_TEXT		00000B75
void far GifDecoder::BuildXScaleBuffer()
			Gif_TEXT		00000AED
void far GifDecoder::ClearDictionary()
			Gif_TEXT		00000ADC
void far GifDecoder::EmitLine( int )
			Gif_TEXT		00000F3A
void far GifDecoder::Process( char unsigned far *, int unsigned )
			Gif_TEXT		0000005C
void far GifDecoder::ProcessLineBuffer()
			Gif_TEXT		00000DCC
