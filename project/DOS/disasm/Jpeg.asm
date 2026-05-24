Module: F:\DOS\MICROWEB\dev\src\Image\Jpeg.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Jpeg_TEXT BYTE USE16 00003221 bytes
0000                          far JpegDecoder::JpegDecoder():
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
0026    C6 47 0E 00               MOV         byte ptr 0xe[BX],0x00 
002A    83 C3 16                  ADD         BX,0x0016 
002D    31 C0                     XOR         AX,AX 
002F    88 07                     MOV         byte ptr [BX],AL 
0031    88 47 01                  MOV         byte ptr 0x1[BX],AL 
0034    83 EB 16                  SUB         BX,0x0016 
0037    88 47 25                  MOV         byte ptr 0x25[BX],AL 
003A    88 47 26                  MOV         byte ptr 0x26[BX],AL 
003D    C7 47 0A 04 00            MOV         word ptr 0xa[BX],offset void (far * const far __vftbl[])()+0x4 
0042    C7 47 0C 00 00            MOV         word ptr 0xc[BX],seg void (far * const far __vftbl[])() 
0047    C6 87 52 0C 80            MOV         byte ptr 0xc52[BX],0x80 
004C    88 87 54 0C               MOV         byte ptr 0xc54[BX],AL 
0050    88 87 53 0C               MOV         byte ptr 0xc53[BX],AL 
0054    89 D8                     MOV         AX,BX 
0056    5B                        POP         BX 
0057    CB                        RETF        
0058                          L$1:
0058    DD DB DA D9 CF CE CD CB CA C9 C7 C6 C5 C4 C3 C2 ................
0068    C1 C0                                           ..
006A                          L$2:
006A    9E 01                                           DW	offset L$23
006C    58 01                                           DW	offset L$13
006E    58 01                                           DW	offset L$13
0070    58 01                                           DW	offset L$13
0072    58 01                                           DW	offset L$13
0074    64 01                                           DW	offset L$14
0076    58 01                                           DW	offset L$13
0078    58 01                                           DW	offset L$13
007A    58 01                                           DW	offset L$13
007C    58 01                                           DW	offset L$13
007E    58 01                                           DW	offset L$13
0080    58 01                                           DW	offset L$13
0082    58 01                                           DW	offset L$13
0084    58 01                                           DW	offset L$13
0086    58 01                                           DW	offset L$13
0088    50 01                                           DW	offset L$11
008A    98 01                                           DW	offset L$22
008C    8A 01                                           DW	offset L$20
008E    7C 01                                           DW	offset L$18
0090                          L$3:
0090    CB 00                                           DW	offset L$4
0092    11 01                                           DW	offset L$10
0094    E7 01                                           DW	offset L$25
0096    3E 02                                           DW	offset L$31
0098    03 05                                           DW	offset L$52
009A    C9 07                                           DW	offset L$74
009C    5C 08                                           DW	offset L$80
009E    B8 05                                           DW	offset L$58
00A0    60 06                                           DW	offset L$64
00A2    FE 06                                           DW	offset L$69
00A4    C6 09                                           DW	offset L$97
00A6    E9 09                                           DW	offset L$98
00A8    6D 0A                                           DW	offset L$103
00AA    15 02                                           DW	offset L$29
00AC    D0 0B                                           DW	offset L$118

Routine Size: 174 bytes,    Routine Base: Jpeg_TEXT + 0000

00AE                          void far JpegDecoder::Process( char unsigned far *, int unsigned ):
00AE    56                        PUSH        SI 
00AF    57                        PUSH        DI 
00B0    55                        PUSH        BP 
00B1    89 E5                     MOV         BP,SP 
00B3    83 EC 46                  SUB         SP,0x0046 
00B6    50                        PUSH        AX 
00B7    52                        PUSH        DX 
00B8    89 5E D2                  MOV         word ptr -0x2e[BP],BX 
00BB    89 4E D4                  MOV         word ptr -0x2c[BP],CX 
00BE    8E DA                     MOV         DS,DX 
00C0    89 C3                     MOV         BX,AX 
00C2    80 7F 08 01               CMP         byte ptr 0x8[BX],0x01 
00C6    75 43                     JNE         L$8 
00C8    E9 4A 01                  JMP         L$29 
00CB                          L$4:
00CB    B8 02 00                  MOV         AX,0x0002 
00CE    50                        PUSH        AX 
00CF    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
00D2    05 12 00                  ADD         AX,0x0012 
00D5    1E                        PUSH        DS 
00D6    50                        PUSH        AX 
00D7    8D 56 0A                  LEA         DX,0xa[BP] 
00DA    16                        PUSH        SS 
00DB    52                        PUSH        DX 
00DC    8C D1                     MOV         CX,SS 
00DE    8D 5E D2                  LEA         BX,-0x2e[BP] 
00E1    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
00E4    8C DA                     MOV         DX,DS 
00E6    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
00EB    84 C0                     TEST        AL,AL 
00ED    74 67                     JE          L$12 
00EF    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
00F2    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
00F5    80 7F 12 FF               CMP         byte ptr 0x12[BX],0xff 
00F9    75 06                     JNE         L$5 
00FB    80 7F 13 D8               CMP         byte ptr 0x13[BX],0xd8 
00FF    74 0D                     JE          L$9 
0101                          L$5:
0101    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
0104                          L$6:
0104    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
0107                          L$7:
0107    C6 47 08 03               MOV         byte ptr 0x8[BX],0x03 
010B                          L$8:
010B    E9 78 0B                  JMP         L$123 
010E                          L$9:
010E    E9 00 01                  JMP         L$28 
0111                          L$10:
0111    B8 04 00                  MOV         AX,0x0004 
0114    50                        PUSH        AX 
0115    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
0118    05 12 00                  ADD         AX,0x0012 
011B    1E                        PUSH        DS 
011C    50                        PUSH        AX 
011D    8D 56 0A                  LEA         DX,0xa[BP] 
0120    16                        PUSH        SS 
0121    52                        PUSH        DX 
0122    8C D1                     MOV         CX,SS 
0124    8D 5E D2                  LEA         BX,-0x2e[BP] 
0127    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
012A    8C DA                     MOV         DX,DS 
012C    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
0131    84 C0                     TEST        AL,AL 
0133    74 44                     JE          L$17 
0135    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
0138    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
013B    80 7F 12 FF               CMP         byte ptr 0x12[BX],0xff 
013F    75 C6                     JNE         L$7 
0141    83 C3 14                  ADD         BX,0x0014 
0144    8A 27                     MOV         AH,byte ptr [BX] 
0146    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
0149    3D 02 00                  CMP         AX,0x0002 
014C    73 56                     JAE         L$24 
014E    EB B4                     JMP         L$6 
0150                          L$11:
0150    C6 47 08 02               MOV         byte ptr 0x8[BX],0x02 
0154    EB B5                     JMP         L$8 
0156                          L$12:
0156    EB 21                     JMP         L$17 
0158                          L$13:
0158    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
015B    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
015E    C6 47 0E 03               MOV         byte ptr 0xe[BX],0x03 
0162    EB 15                     JMP         L$17 
0164                          L$14:
0164    80 7F 09 00               CMP         byte ptr 0x9[BX],0x00 
0168    74 04                     JE          L$15 
016A    B0 02                     MOV         AL,0x02 
016C    EB 02                     JMP         L$16 
016E                          L$15:
016E    B0 07                     MOV         AL,0x07 
0170                          L$16:
0170    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
0173    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
0176    88 47 0E                  MOV         byte ptr 0xe[BX],AL 
0179                          L$17:
0179    E9 99 00                  JMP         L$29 
017C                          L$18:
017C    80 7F 09 00               CMP         byte ptr 0x9[BX],0x00 
0180    74 04                     JE          L$19 
0182    B0 02                     MOV         AL,0x02 
0184    EB EA                     JMP         L$16 
0186                          L$19:
0186    B0 0A                     MOV         AL,0x0a 
0188    EB E6                     JMP         L$16 
018A                          L$20:
018A    80 7F 09 00               CMP         byte ptr 0x9[BX],0x00 
018E    74 04                     JE          L$21 
0190    B0 02                     MOV         AL,0x02 
0192    EB DC                     JMP         L$16 
0194                          L$21:
0194    B0 05                     MOV         AL,0x05 
0196    EB D8                     JMP         L$16 
0198                          L$22:
0198    C6 47 0E 0B               MOV         byte ptr 0xe[BX],0x0b 
019C    EB 77                     JMP         L$29 
019E                          L$23:
019E    C6 47 0E 02               MOV         byte ptr 0xe[BX],0x02 
01A2    EB 71                     JMP         L$29 
01A4                          L$24:
01A4    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
01A7    83 C3 14                  ADD         BX,0x0014 
01AA    8A 37                     MOV         DH,byte ptr [BX] 
01AC    8A 57 01                  MOV         DL,byte ptr 0x1[BX] 
01AF    4A                        DEC         DX 
01B0    4A                        DEC         DX 
01B1    88 76 D6                  MOV         byte ptr -0x2a[BP],DH 
01B4    88 56 D7                  MOV         byte ptr -0x29[BP],DL 
01B7    8C D1                     MOV         CX,SS 
01B9    8D 5E D6                  LEA         BX,-0x2a[BP] 
01BC    8C DA                     MOV         DX,DS 
01BE    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
01C1    05 14 00                  ADD         AX,0x0014 
01C4    9A 00 00 00 00            CALL        uint16_be far & far uint16_be::operator =( uint16_be const far & ) 
01C9    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
01CC    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
01CF    8A 47 13                  MOV         AL,byte ptr 0x13[BX] 
01D2    0E                        PUSH        CS 
01D3    07                        POP         ES 
01D4    B9 13 00                  MOV         CX,0x0013 
01D7    BF 58 00                  MOV         DI,offset L$1 
01DA    F2 AE                     REPNE SCASB 
01DC    D1 E1                     SHL         CX,0x01 
01DE    89 CF                     MOV         DI,CX 
01E0    2E 8B 85 6A 00            MOV         AX,word ptr CS:L$2[DI] 
01E5    FF E0                     JMP         AX 
01E7                          L$25:
01E7    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
01EA    83 C3 14                  ADD         BX,0x0014 
01ED    8A 37                     MOV         DH,byte ptr [BX] 
01EF    8A 57 01                  MOV         DL,byte ptr 0x1[BX] 
01F2    52                        PUSH        DX 
01F3    8D 56 0A                  LEA         DX,0xa[BP] 
01F6    16                        PUSH        SS 
01F7    52                        PUSH        DX 
01F8    8C D1                     MOV         CX,SS 
01FA    8D 5E D2                  LEA         BX,-0x2e[BP] 
01FD    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
0200    8C DA                     MOV         DX,DS 
0202    9A 00 00 00 00            CALL        bool far ImageDecoder::SkipBytes( char unsigned far * far *, int unsigned far &, int unsigned ) 
0207                          L$26:
0207    84 C0                     TEST        AL,AL 
0209    74 0A                     JE          L$29 
020B    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
020E                          L$27:
020E    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
0211                          L$28:
0211    C6 47 0E 01               MOV         byte ptr 0xe[BX],0x01 
0215                          L$29:
0215    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
0219    77 03                     JA          L$30 
021B    E9 68 0A                  JMP         L$123 
021E                          L$30:
021E    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
0221    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
0224    8A 5F 0E                  MOV         BL,byte ptr 0xe[BX] 
0227    80 FB 0E                  CMP         BL,0x0e 
022A    77 E9                     JA          L$29 
022C    30 FF                     XOR         BH,BH 
022E    D1 E3                     SHL         BX,0x01 
0230    8C 5E F0                  MOV         word ptr -0x10[BP],DS 
0233    8B 76 B8                  MOV         SI,word ptr -0x48[BP] 
0236    83 C6 14                  ADD         SI,0x0014 
0239    2E FF A7 90 00            JMP         word ptr CS:L$3[BX] 
023E                          L$31:
023E    B8 06 00                  MOV         AX,0x0006 
0241    50                        PUSH        AX 
0242    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
0245    05 1E 00                  ADD         AX,0x001e 
0248    1E                        PUSH        DS 
0249    50                        PUSH        AX 
024A    8D 56 0A                  LEA         DX,0xa[BP] 
024D    16                        PUSH        SS 
024E    52                        PUSH        DX 
024F    8C D1                     MOV         CX,SS 
0251    8D 5E D2                  LEA         BX,-0x2e[BP] 
0254    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
0257    8C DA                     MOV         DX,DS 
0259    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
025E    84 C0                     TEST        AL,AL 
0260    74 B3                     JE          L$29 
0262    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
0265    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
0268    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
026B    8B 76 B8                  MOV         SI,word ptr -0x48[BP] 
026E    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
0271    83 3F 00                  CMP         word ptr [BX],0x0000 
0274    74 11                     JE          L$32 
0276    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
0279    89 F3                     MOV         BX,SI 
027B    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
027E    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
0281    83 7F 02 00               CMP         word ptr 0x2[BX],0x0000 
0285    75 3A                     JNE         L$33 
0287                          L$32:
0287    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
028A    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
028D    83 C3 1F                  ADD         BX,0x001f 
0290    8A 37                     MOV         DH,byte ptr [BX] 
0292    30 D2                     XOR         DL,DL 
0294    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
0297    89 D1                     MOV         CX,DX 
0299    88 C1                     MOV         CL,AL 
029B    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
029E    83 C3 21                  ADD         BX,0x0021 
02A1    8A 27                     MOV         AH,byte ptr [BX] 
02A3    8A 5F 01                  MOV         BL,byte ptr 0x1[BX] 
02A6    88 E7                     MOV         BH,AH 
02A8    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
02AB    8C DA                     MOV         DX,DS 
02AD    9A 00 00 00 00            CALL        void far ImageDecoder::CalculateImageDimensions( int, int ) 
02B2    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
02B5    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
02B8    80 7F 09 00               CMP         byte ptr 0x9[BX],0x00 
02BC    74 03                     JE          L$33 
02BE    E9 8F FE                  JMP         L$11 
02C1                          L$33:
02C1    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
02C4    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
02C7    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
02CA    8B 76 B8                  MOV         SI,word ptr -0x48[BP] 
02CD    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
02D0    83 3F 00                  CMP         word ptr [BX],0x0000 
02D3    75 03                     JNE         L$35 
02D5                          L$34:
02D5    E9 29 FE                  JMP         L$5 
02D8                          L$35:
02D8    83 7F 02 00               CMP         word ptr 0x2[BX],0x0000 
02DC    74 F7                     JE          L$34 
02DE    8B 07                     MOV         AX,word ptr [BX] 
02E0    89 47 04                  MOV         word ptr 0x4[BX],AX 
02E3    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
02E6    89 F3                     MOV         BX,SI 
02E8    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
02EB    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
02EE    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
02F1    BA 07 00                  MOV         DX,0x0007 
02F4    F7 E2                     MUL         DX 
02F6    89 C3                     MOV         BX,AX 
02F8    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
02FB    8C D2                     MOV         DX,SS 
02FD    8D 76 CA                  LEA         SI,-0x36[BP] 
0300    9A 00 00 00 00            CALL        MemBlockHandle far MemBlockAllocator::Allocate( short unsigned ) 
0305    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
0308    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
030B    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
030E    8B 76 B8                  MOV         SI,word ptr -0x48[BP] 
0311    8E 44 06                  MOV         ES,word ptr 0x6[SI] 
0314    8D 7F 08                  LEA         DI,0x8[BX] 
0317    16                        PUSH        SS 
0318    1F                        POP         DS 
0319    8D 76 CA                  LEA         SI,-0x36[BP] 
031C    A5                        MOVSW       
031D    A5                        MOVSW       
031E    A5                        MOVSW       
031F    A4                        MOVSB       
0320    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
0323    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
0326    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0329    8B 76 B8                  MOV         SI,word ptr -0x48[BP] 
032C    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
032F    83 C3 08                  ADD         BX,0x0008 
0332    8A 07                     MOV         AL,byte ptr [BX] 
0334    84 C0                     TEST        AL,AL 
0336    76 9D                     JBE         L$34 
0338    3C 04                     CMP         AL,0x04 
033A    77 99                     JA          L$34 
033C    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
033F    89 F3                     MOV         BX,SI 
0341    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0344    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
0347    05 08 00                  ADD         AX,0x0008 
034A    BB D7 00                  MOV         BX,0x00d7 
034D    53                        PUSH        BX 
034E    BB 00 00                  MOV         BX,offset L$569 
0351    B9 00 00                  MOV         CX,Jpeg_DATA2 
0354    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0359    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
035C    89 56 EC                  MOV         word ptr -0x14[BP],DX 
035F    31 C9                     XOR         CX,CX 
0361    EB 01                     JMP         L$37 
0363                          L$36:
0363    41                        INC         CX 
0364                          L$37:
0364    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
0367    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
036A    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
036D    8B 76 B8                  MOV         SI,word ptr -0x48[BP] 
0370    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
0373    3B 4F 02                  CMP         CX,word ptr 0x2[BX] 
0376    73 53                     JAE         L$40 
0378    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
037B    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
037E    8C D2                     MOV         DX,SS 
0380    8D 76 C2                  LEA         SI,-0x3e[BP] 
0383    9A 00 00 00 00            CALL        MemBlockHandle far MemBlockAllocator::Allocate( short unsigned ) 
0388    89 C8                     MOV         AX,CX 
038A    BA 07 00                  MOV         DX,0x0007 
038D    F7 EA                     IMUL        DX 
038F    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
0392    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
0395    01 C3                     ADD         BX,AX 
0397    8E C2                     MOV         ES,DX 
0399    89 DF                     MOV         DI,BX 
039B    16                        PUSH        SS 
039C    1F                        POP         DS 
039D    8D 76 C2                  LEA         SI,-0x3e[BP] 
03A0    A5                        MOVSW       
03A1    A5                        MOVSW       
03A2    A5                        MOVSW       
03A3    A4                        MOVSB       
03A4    8E DA                     MOV         DS,DX 
03A6    8A 07                     MOV         AL,byte ptr [BX] 
03A8    84 C0                     TEST        AL,AL 
03AA    76 04                     JBE         L$38 
03AC    3C 04                     CMP         AL,0x04 
03AE    76 B3                     JBE         L$36 
03B0                          L$38:
03B0    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
03B3    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
03B6    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
03B9    8B 76 B8                  MOV         SI,word ptr -0x48[BP] 
03BC    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
03BF    C6 47 08 00               MOV         byte ptr 0x8[BX],0x00 
03C3    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
03C6                          L$39:
03C6    89 F3                     MOV         BX,SI 
03C8    E9 3C FD                  JMP         L$7 
03CB                          L$40:
03CB    8D 47 08                  LEA         AX,0x8[BX] 
03CE    8C DA                     MOV         DX,DS 
03D0    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
03D5    C7 46 F2 00 00            MOV         word ptr -0xe[BP],0x0000 
03DA    EB 1A                     JMP         L$44 
03DC                          L$41:
03DC    BB 0F 00                  MOV         BX,0x000f 
03DF                          L$42:
03DF    89 F0                     MOV         AX,SI 
03E1    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
03E4    9A 00 00 00 00            CALL        memset_ 
03E9    8C D2                     MOV         DX,SS 
03EB    8D 46 BA                  LEA         AX,-0x46[BP] 
03EE    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
03F3                          L$43:
03F3    FF 46 F2                  INC         word ptr -0xe[BP] 
03F6                          L$44:
03F6    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
03F9    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
03FC    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
03FF    8B 76 B8                  MOV         SI,word ptr -0x48[BP] 
0402    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
0405    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
0408    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
040B    73 65                     JAE         L$47 
040D    8D 47 08                  LEA         AX,0x8[BX] 
0410    BA EA 00                  MOV         DX,0x00ea 
0413    52                        PUSH        DX 
0414    BB 19 00                  MOV         BX,offset L$570 
0417    B9 00 00                  MOV         CX,Jpeg_DATA2 
041A    8C DA                     MOV         DX,DS 
041C    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0421    89 C1                     MOV         CX,AX 
0423    8E DA                     MOV         DS,DX 
0425    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
0428    BA 07 00                  MOV         DX,0x0007 
042B    F7 EA                     IMUL        DX 
042D    89 C6                     MOV         SI,AX 
042F    01 CE                     ADD         SI,CX 
0431    16                        PUSH        SS 
0432    07                        POP         ES 
0433    8D 7E BA                  LEA         DI,-0x46[BP] 
0436    A5                        MOVSW       
0437    A5                        MOVSW       
0438    A5                        MOVSW       
0439    A4                        MOVSB       
043A    8C D2                     MOV         DX,SS 
043C    8D 46 BA                  LEA         AX,-0x46[BP] 
043F    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtr() 
0444    89 C6                     MOV         SI,AX 
0446    89 56 F4                  MOV         word ptr -0xc[BP],DX 
0449    85 D2                     TEST        DX,DX 
044B    75 04                     JNE         L$45 
044D    85 C0                     TEST        AX,AX 
044F    74 A2                     JE          L$43 
0451                          L$45:
0451    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
0454    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
0457    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
045A    8B 7E B8                  MOV         DI,word ptr -0x48[BP] 
045D    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
0460    8B 4F 04                  MOV         CX,word ptr 0x4[BX] 
0463    80 7F 06 01               CMP         byte ptr 0x6[BX],0x01 
0467    74 03                     JE          L$46 
0469    E9 70 FF                  JMP         L$41 
046C                          L$46:
046C    BB FF 00                  MOV         BX,0x00ff 
046F    E9 6D FF                  JMP         L$42 
0472                          L$47:
0472    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
0475    8D 5C 21                  LEA         BX,0x21[SI] 
0478    8A 27                     MOV         AH,byte ptr [BX] 
047A    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
047D    89 F3                     MOV         BX,SI 
047F    89 87 22 0B               MOV         word ptr 0xb22[BX],AX 
0483    8D 5C 1F                  LEA         BX,0x1f[SI] 
0486    8A 27                     MOV         AH,byte ptr [BX] 
0488    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
048B    89 F3                     MOV         BX,SI 
048D    89 87 24 0B               MOV         word ptr 0xb24[BX],AX 
0491    8A 47 23                  MOV         AL,byte ptr 0x23[BX] 
0494    88 87 26 0B               MOV         byte ptr 0xb26[BX],AL 
0498    8A 47 13                  MOV         AL,byte ptr 0x13[BX] 
049B    3C C0                     CMP         AL,0xc0 
049D    75 06                     JNE         L$48 
049F    C6 47 24 00               MOV         byte ptr 0x24[BX],0x00 
04A3    EB 0B                     JMP         L$51 
04A5                          L$48:
04A5    3C C2                     CMP         AL,0xc2 
04A7    74 03                     JE          L$50 
04A9                          L$49:
04A9    E9 5B FC                  JMP         L$7 
04AC                          L$50:
04AC    C6 47 24 01               MOV         byte ptr 0x24[BX],0x01 
04B0                          L$51:
04B0    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
04B3    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
04B6    80 BF 26 0B 03            CMP         byte ptr 0xb26[BX],0x03 
04BB    77 EC                     JA          L$49 
04BD    8C DF                     MOV         DI,DS 
04BF    8D 77 14                  LEA         SI,0x14[BX] 
04C2    8A 24                     MOV         AH,byte ptr [SI] 
04C4    8A 44 01                  MOV         AL,byte ptr 0x1[SI] 
04C7    2D 06 00                  SUB         AX,0x0006 
04CA    88 66 DE                  MOV         byte ptr -0x22[BP],AH 
04CD    88 46 DF                  MOV         byte ptr -0x21[BP],AL 
04D0    8C D1                     MOV         CX,SS 
04D2    8D 5E DE                  LEA         BX,-0x22[BP] 
04D5    89 F0                     MOV         AX,SI 
04D7    8C DA                     MOV         DX,DS 
04D9    9A 00 00 00 00            CALL        uint16_be far & far uint16_be::operator =( uint16_be const far & ) 
04DE    8E DF                     MOV         DS,DI 
04E0    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
04E3    8A 87 26 0B               MOV         AL,byte ptr 0xb26[BX] 
04E7    30 E4                     XOR         AH,AH 
04E9    BA 03 00                  MOV         DX,0x0003 
04EC    F7 EA                     IMUL        DX 
04EE    8A 34                     MOV         DH,byte ptr [SI] 
04F0    8A 54 01                  MOV         DL,byte ptr 0x1[SI] 
04F3    39 C2                     CMP         DX,AX 
04F5    75 B2                     JNE         L$49 
04F7    C7 47 10 00 00            MOV         word ptr 0x10[BX],0x0000 
04FC    C6 47 0E 04               MOV         byte ptr 0xe[BX],0x04 
0500    E9 12 FD                  JMP         L$29 
0503                          L$52:
0503    B8 03 00                  MOV         AX,0x0003 
0506    50                        PUSH        AX 
0507    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
050A    05 27 0B                  ADD         AX,0x0b27 
050D    1E                        PUSH        DS 
050E    50                        PUSH        AX 
050F    8D 56 0A                  LEA         DX,0xa[BP] 
0512    16                        PUSH        SS 
0513    52                        PUSH        DX 
0514    8C D1                     MOV         CX,SS 
0516    8D 5E D2                  LEA         BX,-0x2e[BP] 
0519    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
051C    8C DA                     MOV         DX,DS 
051E    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
0523    84 C0                     TEST        AL,AL 
0525    75 03                     JNE         L$54 
0527                          L$53:
0527    E9 EB FC                  JMP         L$29 
052A                          L$54:
052A    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
052D    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
0530    89 D8                     MOV         AX,BX 
0532    03 47 10                  ADD         AX,word ptr 0x10[BX] 
0535    89 C3                     MOV         BX,AX 
0537    8B 76 B8                  MOV         SI,word ptr -0x48[BP] 
053A    8A 84 27 0B               MOV         AL,byte ptr 0xb27[SI] 
053E    88 87 2A 0B               MOV         byte ptr 0xb2a[BX],AL 
0542    89 F3                     MOV         BX,SI 
0544    8A 87 28 0B               MOV         AL,byte ptr 0xb28[BX] 
0548    30 E4                     XOR         AH,AH 
054A    B1 04                     MOV         CL,0x04 
054C    D3 F8                     SAR         AX,CL 
054E    89 F2                     MOV         DX,SI 
0550    03 57 10                  ADD         DX,word ptr 0x10[BX] 
0553    89 D3                     MOV         BX,DX 
0555    88 87 2D 0B               MOV         byte ptr 0xb2d[BX],AL 
0559    89 F3                     MOV         BX,SI 
055B    8A 87 28 0B               MOV         AL,byte ptr 0xb28[BX] 
055F    24 0F                     AND         AL,0x0f 
0561    89 F2                     MOV         DX,SI 
0563    03 57 10                  ADD         DX,word ptr 0x10[BX] 
0566    89 D3                     MOV         BX,DX 
0568    88 87 30 0B               MOV         byte ptr 0xb30[BX],AL 
056C    89 F3                     MOV         BX,SI 
056E    89 F0                     MOV         AX,SI 
0570    03 47 10                  ADD         AX,word ptr 0x10[BX] 
0573    89 C3                     MOV         BX,AX 
0575    8A 84 29 0B               MOV         AL,byte ptr 0xb29[SI] 
0579    88 87 33 0B               MOV         byte ptr 0xb33[BX],AL 
057D    89 F3                     MOV         BX,SI 
057F    89 F0                     MOV         AX,SI 
0581    03 47 10                  ADD         AX,word ptr 0x10[BX] 
0584    89 C3                     MOV         BX,AX 
0586    80 BF 33 0B 01            CMP         byte ptr 0xb33[BX],0x01 
058B    76 03                     JBE         L$55 
058D    E9 36 FE                  JMP         L$39 
0590                          L$55:
0590    89 F3                     MOV         BX,SI 
0592    FF 47 10                  INC         word ptr 0x10[BX] 
0595    8A 87 26 0B               MOV         AL,byte ptr 0xb26[BX] 
0599    30 E4                     XOR         AH,AH 
059B    3B 47 10                  CMP         AX,word ptr 0x10[BX] 
059E    75 87                     JNE         L$53 
05A0    89 F0                     MOV         AX,SI 
05A2    8C DA                     MOV         DX,DS 
05A4    0E                        PUSH        CS 
05A5    E8 00 00                  CALL        bool far JpegDecoder::InitFrame() 
05A8    84 C0                     TEST        AL,AL 
05AA    75 06                     JNE         L$57 
05AC                          L$56:
05AC    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
05AF    E9 55 FB                  JMP         L$7 
05B2                          L$57:
05B2    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
05B5    E9 59 FC                  JMP         L$28 
05B8                          L$58:
05B8    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
05BB    83 C3 14                  ADD         BX,0x0014 
05BE    8A 27                     MOV         AH,byte ptr [BX] 
05C0    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
05C3    85 C0                     TEST        AX,AX 
05C5    75 03                     JNE         L$59 
05C7    E9 3A FB                  JMP         L$6 
05CA                          L$59:
05CA    B8 01 00                  MOV         AX,0x0001 
05CD    50                        PUSH        AX 
05CE    8D 56 F8                  LEA         DX,-0x8[BP] 
05D1    16                        PUSH        SS 
05D2    52                        PUSH        DX 
05D3    8D 56 0A                  LEA         DX,0xa[BP] 
05D6    16                        PUSH        SS 
05D7    52                        PUSH        DX 
05D8    8C D1                     MOV         CX,SS 
05DA    8D 5E D2                  LEA         BX,-0x2e[BP] 
05DD    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
05E0    8C DA                     MOV         DX,DS 
05E2    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
05E7    84 C0                     TEST        AL,AL 
05E9    75 03                     JNE         L$61 
05EB                          L$60:
05EB    E9 27 FC                  JMP         L$29 
05EE                          L$61:
05EE    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
05F1    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
05F4    83 C3 14                  ADD         BX,0x0014 
05F7    8A 37                     MOV         DH,byte ptr [BX] 
05F9    8A 57 01                  MOV         DL,byte ptr 0x1[BX] 
05FC    4A                        DEC         DX 
05FD    88 76 DC                  MOV         byte ptr -0x24[BP],DH 
0600    88 56 DD                  MOV         byte ptr -0x23[BP],DL 
0603    8C D1                     MOV         CX,SS 
0605    8D 5E DC                  LEA         BX,-0x24[BP] 
0608    8C DA                     MOV         DX,DS 
060A    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
060D    05 14 00                  ADD         AX,0x0014 
0610    9A 00 00 00 00            CALL        uint16_be far & far uint16_be::operator =( uint16_be const far & ) 
0615    8A 46 F8                  MOV         AL,byte ptr -0x8[BP] 
0618    24 0F                     AND         AL,0x0f 
061A    3C 01                     CMP         AL,0x01 
061C    76 03                     JBE         L$63 
061E                          L$62:
061E    E9 E0 FA                  JMP         L$5 
0621                          L$63:
0621    8A 46 F8                  MOV         AL,byte ptr -0x8[BP] 
0624    24 F0                     AND         AL,0xf0 
0626    3C 10                     CMP         AL,0x10 
0628    77 F4                     JA          L$62 
062A    8A 46 F8                  MOV         AL,byte ptr -0x8[BP] 
062D    30 E4                     XOR         AH,AH 
062F    B1 03                     MOV         CL,0x03 
0631    89 C2                     MOV         DX,AX 
0633    D3 FA                     SAR         DX,CL 
0635    83 E2 02                  AND         DX,0x0002 
0638    24 01                     AND         AL,0x01 
063A    01 D0                     ADD         AX,DX 
063C    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
063F    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
0642    88 87 AE 07               MOV         byte ptr 0x7ae[BX],AL 
0646    88 C1                     MOV         CL,AL 
0648    B0 01                     MOV         AL,0x01 
064A    D2 E0                     SHL         AL,CL 
064C    08 47 25                  OR          byte ptr 0x25[BX],AL 
064F    C7 87 C0 07 00 00         MOV         word ptr 0x7c0[BX],0x0000 
0655    C7 47 10 00 00            MOV         word ptr 0x10[BX],0x0000 
065A    C6 47 0E 08               MOV         byte ptr 0xe[BX],0x08 
065E    EB 8B                     JMP         L$60 
0660                          L$64:
0660    8A 24                     MOV         AH,byte ptr [SI] 
0662    8A 44 01                  MOV         AL,byte ptr 0x1[SI] 
0665    85 C0                     TEST        AX,AX 
0667    75 03                     JNE         L$65 
0669    E9 98 FA                  JMP         L$6 
066C                          L$65:
066C    B8 01 00                  MOV         AX,0x0001 
066F    50                        PUSH        AX 
0670    8D 56 FA                  LEA         DX,-0x6[BP] 
0673    16                        PUSH        SS 
0674    52                        PUSH        DX 
0675    8D 56 0A                  LEA         DX,0xa[BP] 
0678    16                        PUSH        SS 
0679    52                        PUSH        DX 
067A    8C D1                     MOV         CX,SS 
067C    8D 5E D2                  LEA         BX,-0x2e[BP] 
067F    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
0682    8C DA                     MOV         DX,DS 
0684    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
0689    84 C0                     TEST        AL,AL 
068B    75 03                     JNE         L$67 
068D                          L$66:
068D    E9 85 FB                  JMP         L$29 
0690                          L$67:
0690    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0693    8A 24                     MOV         AH,byte ptr [SI] 
0695    8A 44 01                  MOV         AL,byte ptr 0x1[SI] 
0698    48                        DEC         AX 
0699    88 66 EA                  MOV         byte ptr -0x16[BP],AH 
069C    88 46 EB                  MOV         byte ptr -0x15[BP],AL 
069F    8C D1                     MOV         CX,SS 
06A1    8D 5E EA                  LEA         BX,-0x16[BP] 
06A4    89 F0                     MOV         AX,SI 
06A6    8B 56 B6                  MOV         DX,word ptr -0x4a[BP] 
06A9    9A 00 00 00 00            CALL        uint16_be far & far uint16_be::operator =( uint16_be const far & ) 
06AE    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
06B1    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
06B4    8B 5F 10                  MOV         BX,word ptr 0x10[BX] 
06B7    8D 47 01                  LEA         AX,0x1[BX] 
06BA    8B 76 B8                  MOV         SI,word ptr -0x48[BP] 
06BD    89 44 10                  MOV         word ptr 0x10[SI],AX 
06C0    01 F3                     ADD         BX,SI 
06C2    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
06C5    88 87 AF 07               MOV         byte ptr 0x7af[BX],AL 
06C9    30 E4                     XOR         AH,AH 
06CB    89 F3                     MOV         BX,SI 
06CD    01 87 C0 07               ADD         word ptr 0x7c0[BX],AX 
06D1    83 7F 10 10               CMP         word ptr 0x10[BX],0x0010 
06D5    75 B6                     JNE         L$66 
06D7    8A 9F AE 07               MOV         BL,byte ptr 0x7ae[BX] 
06DB    30 FF                     XOR         BH,BH 
06DD    89 F0                     MOV         AX,SI 
06DF    8C DA                     MOV         DX,DS 
06E1    0E                        PUSH        CS 
06E2    E8 F5 05                  CALL        short unsigned far JpegDecoder::GetMaxHuffCodes( char unsigned ) 
06E5    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
06E8    89 F3                     MOV         BX,SI 
06EA    3B 87 C0 07               CMP         AX,word ptr 0x7c0[BX] 
06EE    73 03                     JAE         L$68 
06F0    E9 14 FA                  JMP         L$7 
06F3                          L$68:
06F3    C7 47 10 00 00            MOV         word ptr 0x10[BX],0x0000 
06F8    C6 47 0E 09               MOV         byte ptr 0xe[BX],0x09 
06FC    EB 8F                     JMP         L$66 
06FE                          L$69:
06FE    8A 24                     MOV         AH,byte ptr [SI] 
0700    8A 44 01                  MOV         AL,byte ptr 0x1[SI] 
0703    85 C0                     TEST        AX,AX 
0705    75 03                     JNE         L$70 
0707    E9 FA F9                  JMP         L$6 
070A                          L$70:
070A    B8 01 00                  MOV         AX,0x0001 
070D    50                        PUSH        AX 
070E    8D 56 FC                  LEA         DX,-0x4[BP] 
0711    16                        PUSH        SS 
0712    52                        PUSH        DX 
0713    8D 56 0A                  LEA         DX,0xa[BP] 
0716    16                        PUSH        SS 
0717    52                        PUSH        DX 
0718    8C D1                     MOV         CX,SS 
071A    8D 5E D2                  LEA         BX,-0x2e[BP] 
071D    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
0720    8C DA                     MOV         DX,DS 
0722    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
0727    84 C0                     TEST        AL,AL 
0729    75 03                     JNE         L$72 
072B                          L$71:
072B    E9 E7 FA                  JMP         L$29 
072E                          L$72:
072E    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0731    8A 24                     MOV         AH,byte ptr [SI] 
0733    8A 44 01                  MOV         AL,byte ptr 0x1[SI] 
0736    48                        DEC         AX 
0737    88 66 E0                  MOV         byte ptr -0x20[BP],AH 
073A    88 46 E1                  MOV         byte ptr -0x1f[BP],AL 
073D    8C D1                     MOV         CX,SS 
073F    8D 5E E0                  LEA         BX,-0x20[BP] 
0742    89 F0                     MOV         AX,SI 
0744    8B 56 B6                  MOV         DX,word ptr -0x4a[BP] 
0747    9A 00 00 00 00            CALL        uint16_be far & far uint16_be::operator =( uint16_be const far & ) 
074C    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
074F    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
0752    8A 9F AE 07               MOV         BL,byte ptr 0x7ae[BX] 
0756    30 FF                     XOR         BH,BH 
0758    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
075B    8C DA                     MOV         DX,DS 
075D    0E                        PUSH        CS 
075E    E8 C2 05                  CALL        char unsigned far * far JpegDecoder::GetHuffVal( char unsigned ) 
0761    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
0764    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
0767    8B 5F 10                  MOV         BX,word ptr 0x10[BX] 
076A    8D 4F 01                  LEA         CX,0x1[BX] 
076D    8B 7E B8                  MOV         DI,word ptr -0x48[BP] 
0770    89 4D 10                  MOV         word ptr 0x10[DI],CX 
0773    8E DA                     MOV         DS,DX 
0775    01 C3                     ADD         BX,AX 
0777    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
077A    88 07                     MOV         byte ptr [BX],AL 
077C    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
077F    89 FB                     MOV         BX,DI 
0781    8B 47 10                  MOV         AX,word ptr 0x10[BX] 
0784    3B 87 C0 07               CMP         AX,word ptr 0x7c0[BX] 
0788    75 A1                     JNE         L$71 
078A    8A 9F AE 07               MOV         BL,byte ptr 0x7ae[BX] 
078E    30 FF                     XOR         BH,BH 
0790    89 F8                     MOV         AX,DI 
0792    8C DA                     MOV         DX,DS 
0794    0E                        PUSH        CS 
0795    E8 5F 05                  CALL        JpegDecoder::HuffTableT far * far JpegDecoder::GetHuffTable( char unsigned ) 
0798    52                        PUSH        DX 
0799    50                        PUSH        AX 
079A    8D 9D AF 07               LEA         BX,0x7af[DI] 
079E    8B 4E B6                  MOV         CX,word ptr -0x4a[BP] 
07A1    89 F8                     MOV         AX,DI 
07A3    89 CA                     MOV         DX,CX 
07A5    0E                        PUSH        CS 
07A6    E8 00 00                  CALL        void far JpegDecoder::HuffCreate( char unsigned const far *, JpegDecoder::HuffTableT far * ) 
07A9    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
07AC    8A 24                     MOV         AH,byte ptr [SI] 
07AE    8A 44 01                  MOV         AL,byte ptr 0x1[SI] 
07B1    85 C0                     TEST        AX,AX 
07B3    76 0C                     JBE         L$73 
07B5    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
07B8    89 FB                     MOV         BX,DI 
07BA    C6 47 0E 07               MOV         byte ptr 0xe[BX],0x07 
07BE    E9 54 FA                  JMP         L$29 
07C1                          L$73:
07C1    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
07C4    89 FB                     MOV         BX,DI 
07C6    E9 48 FA                  JMP         L$28 
07C9                          L$74:
07C9    B8 01 00                  MOV         AX,0x0001 
07CC    50                        PUSH        AX 
07CD    8D 56 FE                  LEA         DX,-0x2[BP] 
07D0    16                        PUSH        SS 
07D1    52                        PUSH        DX 
07D2    8D 56 0A                  LEA         DX,0xa[BP] 
07D5    16                        PUSH        SS 
07D6    52                        PUSH        DX 
07D7    8C D1                     MOV         CX,SS 
07D9    8D 5E D2                  LEA         BX,-0x2e[BP] 
07DC    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
07DF    8C DA                     MOV         DX,DS 
07E1    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
07E6    84 C0                     TEST        AL,AL 
07E8    75 03                     JNE         L$76 
07EA                          L$75:
07EA    E9 28 FA                  JMP         L$29 
07ED                          L$76:
07ED    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
07F0    24 0F                     AND         AL,0x0f 
07F2    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
07F5    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
07F8    88 47 1C                  MOV         byte ptr 0x1c[BX],AL 
07FB    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
07FE    30 E4                     XOR         AH,AH 
0800    B1 04                     MOV         CL,0x04 
0802    D3 F8                     SAR         AX,CL 
0804    88 47 1D                  MOV         byte ptr 0x1d[BX],AL 
0807    80 7F 1C 01               CMP         byte ptr 0x1c[BX],0x01 
080B    76 03                     JBE         L$77 
080D    E9 F7 F8                  JMP         L$7 
0810                          L$77:
0810    83 C3 26                  ADD         BX,0x0026 
0813    8B 76 B8                  MOV         SI,word ptr -0x48[BP] 
0816    80 7C 1C 00               CMP         byte ptr 0x1c[SI],0x00 
081A    74 05                     JE          L$78 
081C    B9 02 00                  MOV         CX,0x0002 
081F    EB 03                     JMP         L$79 
0821                          L$78:
0821    B9 01 00                  MOV         CX,0x0001 
0824                          L$79:
0824    8A 07                     MOV         AL,byte ptr [BX] 
0826    30 E4                     XOR         AH,AH 
0828    89 C2                     MOV         DX,AX 
082A    09 CA                     OR          DX,CX 
082C    88 17                     MOV         byte ptr [BX],DL 
082E    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
0831    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
0834    C7 47 10 00 00            MOV         word ptr 0x10[BX],0x0000 
0839    C6 47 0E 06               MOV         byte ptr 0xe[BX],0x06 
083D    8D 77 14                  LEA         SI,0x14[BX] 
0840    8A 24                     MOV         AH,byte ptr [SI] 
0842    8A 44 01                  MOV         AL,byte ptr 0x1[SI] 
0845    48                        DEC         AX 
0846    88 66 EE                  MOV         byte ptr -0x12[BP],AH 
0849    88 46 EF                  MOV         byte ptr -0x11[BP],AL 
084C    8C D1                     MOV         CX,SS 
084E    8D 5E EE                  LEA         BX,-0x12[BP] 
0851    89 F0                     MOV         AX,SI 
0853    8C DA                     MOV         DX,DS 
0855    9A 00 00 00 00            CALL        uint16_be far & far uint16_be::operator =( uint16_be const far & ) 
085A    EB 8E                     JMP         L$75 
085C                          L$80:
085C    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
085F    80 7F 1D 00               CMP         byte ptr 0x1d[BX],0x00 
0863    74 53                     JE          L$82 
0865    83 C3 14                  ADD         BX,0x0014 
0868    8A 27                     MOV         AH,byte ptr [BX] 
086A    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
086D    3D 01 00                  CMP         AX,0x0001 
0870    77 03                     JA          L$81 
0872    E9 8F F8                  JMP         L$6 
0875                          L$81:
0875    B8 02 00                  MOV         AX,0x0002 
0878    50                        PUSH        AX 
0879    8D 56 D8                  LEA         DX,-0x28[BP] 
087C    16                        PUSH        SS 
087D    52                        PUSH        DX 
087E    8D 56 0A                  LEA         DX,0xa[BP] 
0881    16                        PUSH        SS 
0882    52                        PUSH        DX 
0883    8C D1                     MOV         CX,SS 
0885    8D 5E D2                  LEA         BX,-0x2e[BP] 
0888    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
088B    8C DA                     MOV         DX,DS 
088D    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
0892    84 C0                     TEST        AL,AL 
0894    74 56                     JE          L$85 
0896    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
0899    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
089C    80 7F 1C 00               CMP         byte ptr 0x1c[BX],0x00 
08A0    74 18                     JE          L$83 
08A2    8A 76 D8                  MOV         DH,byte ptr -0x28[BP] 
08A5    8A 56 D9                  MOV         DL,byte ptr -0x27[BP] 
08A8    8B 47 10                  MOV         AX,word ptr 0x10[BX] 
08AB    D1 E0                     SHL         AX,0x01 
08AD    FF 47 10                  INC         word ptr 0x10[BX] 
08B0    01 C3                     ADD         BX,AX 
08B2    89 97 28 07               MOV         word ptr 0x728[BX],DX 
08B6    EB 16                     JMP         L$84 
08B8                          L$82:
08B8    EB 35                     JMP         L$86 
08BA                          L$83:
08BA    8A 76 D8                  MOV         DH,byte ptr -0x28[BP] 
08BD    8A 56 D9                  MOV         DL,byte ptr -0x27[BP] 
08C0    8B 47 10                  MOV         AX,word ptr 0x10[BX] 
08C3    D1 E0                     SHL         AX,0x01 
08C5    FF 47 10                  INC         word ptr 0x10[BX] 
08C8    01 C3                     ADD         BX,AX 
08CA    89 97 A8 06               MOV         word ptr 0x6a8[BX],DX 
08CE                          L$84:
08CE    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
08D1    8B 76 B8                  MOV         SI,word ptr -0x48[BP] 
08D4    83 C6 14                  ADD         SI,0x0014 
08D7    8A 24                     MOV         AH,byte ptr [SI] 
08D9    8A 44 01                  MOV         AL,byte ptr 0x1[SI] 
08DC    48                        DEC         AX 
08DD    48                        DEC         AX 
08DE    88 66 DA                  MOV         byte ptr -0x26[BP],AH 
08E1    88 46 DB                  MOV         byte ptr -0x25[BP],AL 
08E4    8C D1                     MOV         CX,SS 
08E6    8D 5E DA                  LEA         BX,-0x26[BP] 
08E9    E9 86 00                  JMP         L$90 
08EC                          L$85:
08EC    E9 8C 00                  JMP         L$91 
08EF                          L$86:
08EF    83 C3 14                  ADD         BX,0x0014 
08F2    8A 27                     MOV         AH,byte ptr [BX] 
08F4    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
08F7    85 C0                     TEST        AX,AX 
08F9    75 03                     JNE         L$87 
08FB    E9 06 F8                  JMP         L$6 
08FE                          L$87:
08FE    B8 01 00                  MOV         AX,0x0001 
0901    50                        PUSH        AX 
0902    8D 56 F6                  LEA         DX,-0xa[BP] 
0905    16                        PUSH        SS 
0906    52                        PUSH        DX 
0907    8D 56 0A                  LEA         DX,0xa[BP] 
090A    16                        PUSH        SS 
090B    52                        PUSH        DX 
090C    8C D1                     MOV         CX,SS 
090E    8D 5E D2                  LEA         BX,-0x2e[BP] 
0911    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
0914    8C DA                     MOV         DX,DS 
0916    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
091B    84 C0                     TEST        AL,AL 
091D    74 5C                     JE          L$91 
091F    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
0922    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
0925    80 7F 1C 00               CMP         byte ptr 0x1c[BX],0x00 
0929    74 18                     JE          L$88 
092B    8A 46 F6                  MOV         AL,byte ptr -0xa[BP] 
092E    30 E4                     XOR         AH,AH 
0930    8B 5F 10                  MOV         BX,word ptr 0x10[BX] 
0933    D1 E3                     SHL         BX,0x01 
0935    8B 76 B8                  MOV         SI,word ptr -0x48[BP] 
0938    FF 44 10                  INC         word ptr 0x10[SI] 
093B    01 F3                     ADD         BX,SI 
093D    89 87 28 07               MOV         word ptr 0x728[BX],AX 
0941    EB 15                     JMP         L$89 
0943                          L$88:
0943    8A 46 F6                  MOV         AL,byte ptr -0xa[BP] 
0946    30 E4                     XOR         AH,AH 
0948    89 C2                     MOV         DX,AX 
094A    8B 47 10                  MOV         AX,word ptr 0x10[BX] 
094D    D1 E0                     SHL         AX,0x01 
094F    FF 47 10                  INC         word ptr 0x10[BX] 
0952    01 C3                     ADD         BX,AX 
0954    89 97 A8 06               MOV         word ptr 0x6a8[BX],DX 
0958                          L$89:
0958    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
095B    8B 76 B8                  MOV         SI,word ptr -0x48[BP] 
095E    83 C6 14                  ADD         SI,0x0014 
0961    8A 24                     MOV         AH,byte ptr [SI] 
0963    8A 44 01                  MOV         AL,byte ptr 0x1[SI] 
0966    48                        DEC         AX 
0967    88 66 E6                  MOV         byte ptr -0x1a[BP],AH 
096A    88 46 E7                  MOV         byte ptr -0x19[BP],AL 
096D    8C D1                     MOV         CX,SS 
096F    8D 5E E6                  LEA         BX,-0x1a[BP] 
0972                          L$90:
0972    89 F0                     MOV         AX,SI 
0974    8C DA                     MOV         DX,DS 
0976    9A 00 00 00 00            CALL        uint16_be far & far uint16_be::operator =( uint16_be const far & ) 
097B                          L$91:
097B    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
097E    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
0981    83 7F 10 40               CMP         word ptr 0x10[BX],0x0040 
0985    74 03                     JE          L$93 
0987                          L$92:
0987    E9 8B F8                  JMP         L$29 
098A                          L$93:
098A    80 7F 1C 00               CMP         byte ptr 0x1c[BX],0x00 
098E    74 08                     JE          L$94 
0990    8C D9                     MOV         CX,DS 
0992    81 C3 28 07               ADD         BX,0x0728 
0996    EB 06                     JMP         L$95 
0998                          L$94:
0998    8C D9                     MOV         CX,DS 
099A    81 C3 A8 06               ADD         BX,0x06a8 
099E                          L$95:
099E    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
09A1    8B 56 B6                  MOV         DX,word ptr -0x4a[BP] 
09A4    0E                        PUSH        CS 
09A5    E8 00 00                  CALL        void far JpegDecoder::CreateWinogradQuant( short far * ) 
09A8    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
09AB    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
09AE    83 C3 14                  ADD         BX,0x0014 
09B1    8A 27                     MOV         AH,byte ptr [BX] 
09B3    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
09B6    85 C0                     TEST        AX,AX 
09B8    75 03                     JNE         L$96 
09BA    E9 51 F8                  JMP         L$27 
09BD                          L$96:
09BD    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
09C0    C6 47 0E 05               MOV         byte ptr 0xe[BX],0x05 
09C4    EB C1                     JMP         L$92 
09C6                          L$97:
09C6    B8 02 00                  MOV         AX,0x0002 
09C9    50                        PUSH        AX 
09CA    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
09CD    05 16 00                  ADD         AX,0x0016 
09D0    1E                        PUSH        DS 
09D1    50                        PUSH        AX 
09D2    8D 56 0A                  LEA         DX,0xa[BP] 
09D5    16                        PUSH        SS 
09D6    52                        PUSH        DX 
09D7    8C D1                     MOV         CX,SS 
09D9    8D 5E D2                  LEA         BX,-0x2e[BP] 
09DC    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
09DF    8C DA                     MOV         DX,DS 
09E1    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
09E6    E9 1E F8                  JMP         L$26 
09E9                          L$98:
09E9    B8 01 00                  MOV         AX,0x0001 
09EC    50                        PUSH        AX 
09ED    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
09F0    05 36 0B                  ADD         AX,0x0b36 
09F3    1E                        PUSH        DS 
09F4    50                        PUSH        AX 
09F5    8D 56 0A                  LEA         DX,0xa[BP] 
09F8    16                        PUSH        SS 
09F9    52                        PUSH        DX 
09FA    8C D1                     MOV         CX,SS 
09FC    8D 5E D2                  LEA         BX,-0x2e[BP] 
09FF    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
0A02    8C DA                     MOV         DX,DS 
0A04    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
0A09    84 C0                     TEST        AL,AL 
0A0B    75 03                     JNE         L$100 
0A0D                          L$99:
0A0D    E9 05 F8                  JMP         L$29 
0A10                          L$100:
0A10    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0A13    8A 24                     MOV         AH,byte ptr [SI] 
0A15    8A 44 01                  MOV         AL,byte ptr 0x1[SI] 
0A18    48                        DEC         AX 
0A19    88 66 E2                  MOV         byte ptr -0x1e[BP],AH 
0A1C    88 46 E3                  MOV         byte ptr -0x1d[BP],AL 
0A1F    8C D1                     MOV         CX,SS 
0A21    8D 5E E2                  LEA         BX,-0x1e[BP] 
0A24    89 F0                     MOV         AX,SI 
0A26    8B 56 B6                  MOV         DX,word ptr -0x4a[BP] 
0A29    9A 00 00 00 00            CALL        uint16_be far & far uint16_be::operator =( uint16_be const far & ) 
0A2E    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
0A31    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
0A34    8A 97 36 0B               MOV         DL,byte ptr 0xb36[BX] 
0A38    30 F6                     XOR         DH,DH 
0A3A    89 D3                     MOV         BX,DX 
0A3C    01 D3                     ADD         BX,DX 
0A3E    83 C3 03                  ADD         BX,0x0003 
0A41    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0A44    8A 24                     MOV         AH,byte ptr [SI] 
0A46    8A 44 01                  MOV         AL,byte ptr 0x1[SI] 
0A49    39 D8                     CMP         AX,BX 
0A4B    74 03                     JE          L$102 
0A4D                          L$101:
0A4D    E9 B1 F6                  JMP         L$5 
0A50                          L$102:
0A50    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
0A53    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
0A56    8A 87 36 0B               MOV         AL,byte ptr 0xb36[BX] 
0A5A    3C 01                     CMP         AL,0x01 
0A5C    72 EF                     JB          L$101 
0A5E    3C 03                     CMP         AL,0x03 
0A60    77 EB                     JA          L$101 
0A62    C7 47 10 00 00            MOV         word ptr 0x10[BX],0x0000 
0A67    C6 47 0E 0C               MOV         byte ptr 0xe[BX],0x0c 
0A6B    EB A0                     JMP         L$99 
0A6D                          L$103:
0A6D    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
0A70    8A 87 36 0B               MOV         AL,byte ptr 0xb36[BX] 
0A74    30 E4                     XOR         AH,AH 
0A76    3B 47 10                  CMP         AX,word ptr 0x10[BX] 
0A79    7E 59                     JLE         L$105 
0A7B    B8 02 00                  MOV         AX,0x0002 
0A7E    50                        PUSH        AX 
0A7F    8D 87 27 0B               LEA         AX,0xb27[BX] 
0A83    1E                        PUSH        DS 
0A84    50                        PUSH        AX 
0A85    8D 56 0A                  LEA         DX,0xa[BP] 
0A88    16                        PUSH        SS 
0A89    52                        PUSH        DX 
0A8A    8C D1                     MOV         CX,SS 
0A8C    8D 5E D2                  LEA         BX,-0x2e[BP] 
0A8F    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
0A92    8C DA                     MOV         DX,DS 
0A94    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
0A99    84 C0                     TEST        AL,AL 
0A9B    75 03                     JNE         L$104 
0A9D    E9 75 F7                  JMP         L$29 
0AA0                          L$104:
0AA0    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0AA3    8A 24                     MOV         AH,byte ptr [SI] 
0AA5    8A 44 01                  MOV         AL,byte ptr 0x1[SI] 
0AA8    48                        DEC         AX 
0AA9    48                        DEC         AX 
0AAA    88 66 E8                  MOV         byte ptr -0x18[BP],AH 
0AAD    88 46 E9                  MOV         byte ptr -0x17[BP],AL 
0AB0    8C D1                     MOV         CX,SS 
0AB2    8D 5E E8                  LEA         BX,-0x18[BP] 
0AB5    89 F0                     MOV         AX,SI 
0AB7    8B 56 B6                  MOV         DX,word ptr -0x4a[BP] 
0ABA    9A 00 00 00 00            CALL        uint16_be far & far uint16_be::operator =( uint16_be const far & ) 
0ABF    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
0AC2    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
0AC5    8A 97 27 0B               MOV         DL,byte ptr 0xb27[BX] 
0AC9    8A A7 28 0B               MOV         AH,byte ptr 0xb28[BX] 
0ACD    30 C0                     XOR         AL,AL 
0ACF    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
0AD2    EB 04                     JMP         L$107 
0AD4                          L$105:
0AD4    EB 59                     JMP         L$110 
0AD6                          L$106:
0AD6    FE C0                     INC         AL 
0AD8                          L$107:
0AD8    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
0ADB    3A 87 26 0B               CMP         AL,byte ptr 0xb26[BX] 
0ADF    73 0D                     JAE         L$108 
0AE1    88 C3                     MOV         BL,AL 
0AE3    30 FF                     XOR         BH,BH 
0AE5    03 5E B8                  ADD         BX,word ptr -0x48[BP] 
0AE8    3A 97 2A 0B               CMP         DL,byte ptr 0xb2a[BX] 
0AEC    75 E8                     JNE         L$106 
0AEE                          L$108:
0AEE    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
0AF1    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
0AF4    3A 87 26 0B               CMP         AL,byte ptr 0xb26[BX] 
0AF8    72 03                     JB          L$109 
0AFA    E9 0A F6                  JMP         L$7 
0AFD                          L$109:
0AFD    8B 5F 10                  MOV         BX,word ptr 0x10[BX] 
0B00    8D 57 01                  LEA         DX,0x1[BX] 
0B03    8B 76 B8                  MOV         SI,word ptr -0x48[BP] 
0B06    89 54 10                  MOV         word ptr 0x10[SI],DX 
0B09    01 F3                     ADD         BX,SI 
0B0B    88 87 37 0B               MOV         byte ptr 0xb37[BX],AL 
0B0F    88 E2                     MOV         DL,AH 
0B11    30 F6                     XOR         DH,DH 
0B13    B1 04                     MOV         CL,0x04 
0B15    D3 FA                     SAR         DX,CL 
0B17    80 E2 0F                  AND         DL,0x0f 
0B1A    88 C3                     MOV         BL,AL 
0B1C    30 FF                     XOR         BH,BH 
0B1E    01 F3                     ADD         BX,SI 
0B20    88 97 3A 0B               MOV         byte ptr 0xb3a[BX],DL 
0B24    88 E0                     MOV         AL,AH 
0B26    24 0F                     AND         AL,0x0f 
0B28    88 87 3D 0B               MOV         byte ptr 0xb3d[BX],AL 
0B2C    E9 E6 F6                  JMP         L$29 
0B2F                          L$110:
0B2F    8A 24                     MOV         AH,byte ptr [SI] 
0B31    8A 44 01                  MOV         AL,byte ptr 0x1[SI] 
0B34    50                        PUSH        AX 
0B35    8D 56 0A                  LEA         DX,0xa[BP] 
0B38    16                        PUSH        SS 
0B39    52                        PUSH        DX 
0B3A    8C D1                     MOV         CX,SS 
0B3C    8D 5E D2                  LEA         BX,-0x2e[BP] 
0B3F    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
0B42    8C DA                     MOV         DX,DS 
0B44    9A 00 00 00 00            CALL        bool far ImageDecoder::SkipBytes( char unsigned far * far *, int unsigned far &, int unsigned ) 
0B49    84 C0                     TEST        AL,AL 
0B4B    75 03                     JNE         L$112 
0B4D                          L$111:
0B4D    E9 C5 F6                  JMP         L$29 
0B50                          L$112:
0B50    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
0B53    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
0B56    80 7F 24 00               CMP         byte ptr 0x24[BX],0x00 
0B5A    75 1C                     JNE         L$115 
0B5C    89 D8                     MOV         AX,BX 
0B5E    8C DA                     MOV         DX,DS 
0B60    0E                        PUSH        CS 
0B61    E8 00 00                  CALL        char unsigned far JpegDecoder::CheckHuffTables() 
0B64    84 C0                     TEST        AL,AL 
0B66    74 03                     JE          L$114 
0B68                          L$113:
0B68    E9 41 FA                  JMP         L$56 
0B6B                          L$114:
0B6B    89 D8                     MOV         AX,BX 
0B6D    8B 56 B6                  MOV         DX,word ptr -0x4a[BP] 
0B70    0E                        PUSH        CS 
0B71    E8 00 00                  CALL        char unsigned far JpegDecoder::CheckQuantTables() 
0B74    84 C0                     TEST        AL,AL 
0B76    75 F0                     JNE         L$113 
0B78                          L$115:
0B78    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
0B7B    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
0B7E    C7 87 A8 07 00 00         MOV         word ptr 0x7a8[BX],0x0000 
0B84    C7 87 AA 07 00 00         MOV         word ptr 0x7aa[BX],0x0000 
0B8A    C7 87 AC 07 00 00         MOV         word ptr 0x7ac[BX],0x0000 
0B90    C7 87 5C 0C 00 00         MOV         word ptr 0xc5c[BX],0x0000 
0B96    8B 87 5C 0C               MOV         AX,word ptr 0xc5c[BX] 
0B9A    89 87 5A 0C               MOV         word ptr 0xc5a[BX],AX 
0B9E    83 C3 16                  ADD         BX,0x0016 
0BA1    8A 27                     MOV         AH,byte ptr [BX] 
0BA3    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
0BA6    85 C0                     TEST        AX,AX 
0BA8    74 0B                     JE          L$116 
0BAA    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
0BAD    89 47 1A                  MOV         word ptr 0x1a[BX],AX 
0BB0    C7 47 18 00 00            MOV         word ptr 0x18[BX],0x0000 
0BB5                          L$116:
0BB5    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
0BB8    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
0BBB    C6 87 59 0C 00            MOV         byte ptr 0xc59[BX],0x00 
0BC0    C6 47 0E 0E               MOV         byte ptr 0xe[BX],0x0e 
0BC4    C6 87 57 0C 00            MOV         byte ptr 0xc57[BX],0x00 
0BC9    EB 82                     JMP         L$111 
0BCB                          L$117:
0BCB    C6 87 57 0C 01            MOV         byte ptr 0xc57[BX],0x01 
0BD0                          L$118:
0BD0    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
0BD3    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
0BD6    80 7F 08 01               CMP         byte ptr 0x8[BX],0x01 
0BDA    74 03                     JE          L$119 
0BDC    E9 36 F6                  JMP         L$29 
0BDF                          L$119:
0BDF    8D 56 0A                  LEA         DX,0xa[BP] 
0BE2    16                        PUSH        SS 
0BE3    52                        PUSH        DX 
0BE4    8C D1                     MOV         CX,SS 
0BE6    8D 5E D2                  LEA         BX,-0x2e[BP] 
0BE9    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
0BEC    8C DA                     MOV         DX,DS 
0BEE    0E                        PUSH        CS 
0BEF    E8 00 00                  CALL        void far JpegDecoder::FillBitBuffer( char unsigned far * far *, int unsigned far & ) 
0BF2    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
0BF5    8B 56 B6                  MOV         DX,word ptr -0x4a[BP] 
0BF8    0E                        PUSH        CS 
0BF9    E8 00 00                  CALL        void far JpegDecoder::SaveBitBufferState() 
0BFC    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
0BFF    8B 56 B6                  MOV         DX,word ptr -0x4a[BP] 
0C02    0E                        PUSH        CS 
0C03    E8 00 00                  CALL        bool far JpegDecoder::ProcessMCU() 
0C06    84 C0                     TEST        AL,AL 
0C08    74 69                     JE          L$122 
0C0A    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
0C0D    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
0C10    80 BF 57 0C 04            CMP         byte ptr 0xc57[BX],0x04 
0C15    75 B9                     JNE         L$118 
0C17    FE 87 59 0C               INC         byte ptr 0xc59[BX] 
0C1B    8A 87 59 0C               MOV         AL,byte ptr 0xc59[BX] 
0C1F    3A 87 41 0B               CMP         AL,byte ptr 0xb41[BX] 
0C23    75 A6                     JNE         L$117 
0C25    89 D8                     MOV         AX,BX 
0C27    8C DA                     MOV         DX,DS 
0C29    0E                        PUSH        CS 
0C2A    E8 00 00                  CALL        void far JpegDecoder::BlitBlock() 
0C2D    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
0C30    C6 87 59 0C 00            MOV         byte ptr 0xc59[BX],0x00 
0C35    FF 8F 48 0B               DEC         word ptr 0xb48[BX] 
0C39    75 13                     JNE         L$120 
0C3B    FF 8F 4A 0B               DEC         word ptr 0xb4a[BX] 
0C3F    83 BF 4A 0B 00            CMP         word ptr 0xb4a[BX],0x0000 
0C44    76 08                     JBE         L$120 
0C46    8B 87 44 0B               MOV         AX,word ptr 0xb44[BX] 
0C4A    89 87 48 0B               MOV         word ptr 0xb48[BX],AX 
0C4E                          L$120:
0C4E    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
0C51    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
0C54    83 BF 48 0B 00            CMP         word ptr 0xb48[BX],0x0000 
0C59    75 0A                     JNE         L$121 
0C5B    83 BF 4A 0B 00            CMP         word ptr 0xb4a[BX],0x0000 
0C60    75 03                     JNE         L$121 
0C62    E9 EB F4                  JMP         L$11 
0C65                          L$121:
0C65    8E 5E B6                  MOV         DS,word ptr -0x4a[BP] 
0C68    8B 5E B8                  MOV         BX,word ptr -0x48[BP] 
0C6B    C6 87 57 0C 00            MOV         byte ptr 0xc57[BX],0x00 
0C70    E9 5D FF                  JMP         L$118 
0C73                          L$122:
0C73    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
0C76    8B 56 B6                  MOV         DX,word ptr -0x4a[BP] 
0C79    0E                        PUSH        CS 
0C7A    E8 00 00                  CALL        void far JpegDecoder::RestoreBitBufferState() 
0C7D    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
0C81    76 03                     JBE         L$123 
0C83    E9 7B F4                  JMP         L$5 
0C86                          L$123:
0C86    89 EC                     MOV         SP,BP 
0C88    5D                        POP         BP 
0C89    5F                        POP         DI 
0C8A    5E                        POP         SI 
0C8B    CA 02 00                  RETF        0x0002 

Routine Size: 3040 bytes,    Routine Base: Jpeg_TEXT + 00AE

0C8E                          void far JpegDecoder::CreateWinogradQuant( short far * ):
0C8E    56                        PUSH        SI 
0C8F    57                        PUSH        DI 
0C90    55                        PUSH        BP 
0C91    89 E5                     MOV         BP,SP 
0C93    50                        PUSH        AX 
0C94    89 DF                     MOV         DI,BX 
0C96    8E C1                     MOV         ES,CX 
0C98    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
0C9C    06                        PUSH        ES 
0C9D    1F                        POP         DS 
0C9E                          L$124:
0C9E    8A 5E FE                  MOV         BL,byte ptr -0x2[BP] 
0CA1    30 FF                     XOR         BH,BH 
0CA3    89 D8                     MOV         AX,BX 
0CA5    D1 E0                     SHL         AX,0x01 
0CA7    89 FE                     MOV         SI,DI 
0CA9    01 C6                     ADD         SI,AX 
0CAB    8B 04                     MOV         AX,word ptr [SI] 
0CAD    99                        CWD         
0CAE    36 8A 9F 00 00            MOV         BL,byte ptr SS:char unsigned const far gWinogradQuant[][BX] 
0CB3    31 C9                     XOR         CX,CX 
0CB5    9A 00 00 00 00            CALL        __I4M 
0CBA    05 04 00                  ADD         AX,0x0004 
0CBD    83 D2 00                  ADC         DX,0x0000 
0CC0    B9 03 00                  MOV         CX,0x0003 
0CC3                          L$125:
0CC3    D1 FA                     SAR         DX,0x01 
0CC5    D1 D8                     RCR         AX,0x01 
0CC7    E2 FA                     LOOP        L$125 
0CC9    89 04                     MOV         word ptr [SI],AX 
0CCB    FE 46 FE                  INC         byte ptr -0x2[BP] 
0CCE    80 7E FE 40               CMP         byte ptr -0x2[BP],0x40 
0CD2    72 CA                     JB          L$124 
0CD4                          L$126:
0CD4    89 EC                     MOV         SP,BP 
0CD6    5D                        POP         BP 
0CD7    5F                        POP         DI 
0CD8    5E                        POP         SI 
0CD9    CB                        RETF        

Routine Size: 76 bytes,    Routine Base: Jpeg_TEXT + 0C8E

0CDA                          short unsigned far JpegDecoder::GetMaxHuffCodes( char unsigned ):
0CDA    80 FB 02                  CMP         BL,0x02 
0CDD    73 04                     JAE         L$127 
0CDF    B8 0C 00                  MOV         AX,0x000c 
0CE2    CB                        RETF        
0CE3                          L$127:
0CE3    B8 FF 00                  MOV         AX,0x00ff 
0CE6    CB                        RETF        
0CE7                          L$128:
0CE7    05 C2 07                  ADD         AX,0x07c2 
0CEA    CB                        RETF        
0CEB                          L$129:
0CEB    05 22 08                  ADD         AX,0x0822 
0CEE    CB                        RETF        
0CEF                          L$130:
0CEF    05 82 08                  ADD         AX,0x0882 
0CF2    CB                        RETF        
0CF3                          L$131:
0CF3    05 D2 09                  ADD         AX,0x09d2 
0CF6    CB                        RETF        

Routine Size: 29 bytes,    Routine Base: Jpeg_TEXT + 0CDA

0CF7                          JpegDecoder::HuffTableT far * far JpegDecoder::GetHuffTable( char unsigned ):
0CF7    80 FB 01                  CMP         BL,0x01 
0CFA    72 0E                     JB          L$132 
0CFC    76 ED                     JBE         L$129 
0CFE    80 FB 03                  CMP         BL,0x03 
0D01    74 F0                     JE          L$131 
0D03    80 FB 02                  CMP         BL,0x02 
0D06    74 E7                     JE          L$130 
0D08    EB 04                     JMP         L$133 
0D0A                          L$132:
0D0A    84 DB                     TEST        BL,BL 
0D0C    74 D9                     JE          L$128 
0D0E                          L$133:
0D0E    31 C0                     XOR         AX,AX 
0D10    31 D2                     XOR         DX,DX 
0D12    CB                        RETF        
0D13                          L$134:
0D13    05 12 08                  ADD         AX,0x0812 
0D16    CB                        RETF        
0D17                          L$135:
0D17    05 72 08                  ADD         AX,0x0872 
0D1A    CB                        RETF        
0D1B                          L$136:
0D1B    05 D2 08                  ADD         AX,0x08d2 
0D1E    CB                        RETF        
0D1F                          L$137:
0D1F    05 22 0A                  ADD         AX,0x0a22 
0D22    CB                        RETF        

Routine Size: 44 bytes,    Routine Base: Jpeg_TEXT + 0CF7

0D23                          char unsigned far * far JpegDecoder::GetHuffVal( char unsigned ):
0D23    80 FB 01                  CMP         BL,0x01 
0D26    72 0E                     JB          L$138 
0D28    76 ED                     JBE         L$135 
0D2A    80 FB 03                  CMP         BL,0x03 
0D2D    74 F0                     JE          L$137 
0D2F    80 FB 02                  CMP         BL,0x02 
0D32    74 E7                     JE          L$136 
0D34    EB 04                     JMP         L$139 
0D36                          L$138:
0D36    84 DB                     TEST        BL,BL 
0D38    74 D9                     JE          L$134 
0D3A                          L$139:
0D3A    31 C0                     XOR         AX,AX 
0D3C    31 D2                     XOR         DX,DX 
0D3E    CB                        RETF        

Routine Size: 28 bytes,    Routine Base: Jpeg_TEXT + 0D23

0D3F                          void far JpegDecoder::HuffCreate( char unsigned const far *, JpegDecoder::HuffTableT far * ):
0D3F    56                        PUSH        SI 
0D40    57                        PUSH        DI 
0D41    55                        PUSH        BP 
0D42    89 E5                     MOV         BP,SP 
0D44    50                        PUSH        AX 
0D45    50                        PUSH        AX 
0D46    53                        PUSH        BX 
0D47    8E C1                     MOV         ES,CX 
0D49    30 D2                     XOR         DL,DL 
0D4B    30 F6                     XOR         DH,DH 
0D4D    31 C0                     XOR         AX,AX 
0D4F                          L$140:
0D4F    88 D3                     MOV         BL,DL 
0D51    30 FF                     XOR         BH,BH 
0D53    06                        PUSH        ES 
0D54    1F                        POP         DS 
0D55    8B 76 FA                  MOV         SI,word ptr -0x6[BP] 
0D58    01 DE                     ADD         SI,BX 
0D5A    8A 0C                     MOV         CL,byte ptr [SI] 
0D5C    8B 76 0C                  MOV         SI,word ptr 0xc[BP] 
0D5F    89 76 FE                  MOV         word ptr -0x2[BP],SI 
0D62    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
0D65    01 DE                     ADD         SI,BX 
0D67    D1 E3                     SHL         BX,0x01 
0D69    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0D6C    03 5E 0A                  ADD         BX,word ptr 0xa[BP] 
0D6F    84 C9                     TEST        CL,CL 
0D71    75 11                     JNE         L$141 
0D73    C7 07 00 00               MOV         word ptr [BX],0x0000 
0D77    C7 47 20 FF FF            MOV         word ptr 0x20[BX],0xffff 
0D7C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D7F    88 4C 40                  MOV         byte ptr 0x40[SI],CL 
0D82    EB 1A                     JMP         L$142 
0D84                          L$141:
0D84    89 07                     MOV         word ptr [BX],AX 
0D86    88 4E FC                  MOV         byte ptr -0x4[BP],CL 
0D89    C6 46 FD 00               MOV         byte ptr -0x3[BP],0x00 
0D8D    03 46 FC                  ADD         AX,word ptr -0x4[BP] 
0D90    89 C7                     MOV         DI,AX 
0D92    4F                        DEC         DI 
0D93    89 7F 20                  MOV         word ptr 0x20[BX],DI 
0D96    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D99    88 74 40                  MOV         byte ptr 0x40[SI],DH 
0D9C    00 CE                     ADD         DH,CL 
0D9E                          L$142:
0D9E    D1 E0                     SHL         AX,0x01 
0DA0    FE C2                     INC         DL 
0DA2    80 FA 0F                  CMP         DL,0x0f 
0DA5    76 A8                     JBE         L$140 
0DA7                          L$143:
0DA7    89 EC                     MOV         SP,BP 
0DA9    5D                        POP         BP 
0DAA    5F                        POP         DI 
0DAB                          L$144:
0DAB    5E                        POP         SI 
0DAC    CA 04 00                  RETF        0x0004 

Routine Size: 112 bytes,    Routine Base: Jpeg_TEXT + 0D3F

0DAF                          char unsigned far JpegDecoder::CheckHuffTables():
0DAF    53                        PUSH        BX 
0DB0    51                        PUSH        CX 
0DB1    56                        PUSH        SI 
0DB2    89 C3                     MOV         BX,AX 
0DB4    8E DA                     MOV         DS,DX 
0DB6    30 C0                     XOR         AL,AL 
0DB8    EB 02                     JMP         L$146 
0DBA                          L$145:
0DBA    FE C0                     INC         AL 
0DBC                          L$146:
0DBC    3A 87 36 0B               CMP         AL,byte ptr 0xb36[BX] 
0DC0    73 37                     JAE         L$148 
0DC2    88 C2                     MOV         DL,AL 
0DC4    30 F6                     XOR         DH,DH 
0DC6    89 DE                     MOV         SI,BX 
0DC8    01 D6                     ADD         SI,DX 
0DCA    8A 94 37 0B               MOV         DL,byte ptr 0xb37[SI] 
0DCE    89 DE                     MOV         SI,BX 
0DD0    01 D6                     ADD         SI,DX 
0DD2    8A 8C 3A 0B               MOV         CL,byte ptr 0xb3a[SI] 
0DD6    8A A4 3D 0B               MOV         AH,byte ptr 0xb3d[SI] 
0DDA    80 C4 02                  ADD         AH,0x02 
0DDD    8A 57 25                  MOV         DL,byte ptr 0x25[BX] 
0DE0    BE 01 00                  MOV         SI,0x0001 
0DE3    D3 E6                     SHL         SI,CL 
0DE5    85 F2                     TEST        DX,SI 
0DE7    74 0B                     JE          L$147 
0DE9    88 E1                     MOV         CL,AH 
0DEB    BE 01 00                  MOV         SI,0x0001 
0DEE    D3 E6                     SHL         SI,CL 
0DF0    85 F2                     TEST        DX,SI 
0DF2    75 C6                     JNE         L$145 
0DF4                          L$147:
0DF4    B0 01                     MOV         AL,0x01 
0DF6    E9 9C 07                  JMP         L$258 
0DF9                          L$148:
0DF9    30 C0                     XOR         AL,AL 
0DFB    E9 97 07                  JMP         L$258 

Routine Size: 79 bytes,    Routine Base: Jpeg_TEXT + 0DAF

0DFE                          char unsigned far JpegDecoder::CheckQuantTables():
0DFE    53                        PUSH        BX 
0DFF    51                        PUSH        CX 
0E00    56                        PUSH        SI 
0E01    89 C3                     MOV         BX,AX 
0E03    8E DA                     MOV         DS,DX 
0E05    30 C0                     XOR         AL,AL 
0E07    EB 02                     JMP         L$150 
0E09                          L$149:
0E09    FE C0                     INC         AL 
0E0B                          L$150:
0E0B    3A 87 36 0B               CMP         AL,byte ptr 0xb36[BX] 
0E0F    73 E8                     JAE         L$148 
0E11    88 C2                     MOV         DL,AL 
0E13    30 F6                     XOR         DH,DH 
0E15    89 DE                     MOV         SI,BX 
0E17    01 D6                     ADD         SI,DX 
0E19    8A 94 37 0B               MOV         DL,byte ptr 0xb37[SI] 
0E1D    89 DE                     MOV         SI,BX 
0E1F    01 D6                     ADD         SI,DX 
0E21    80 BC 33 0B 00            CMP         byte ptr 0xb33[SI],0x00 
0E26    74 05                     JE          L$151 
0E28    BA 02 00                  MOV         DX,0x0002 
0E2B    EB 03                     JMP         L$152 
0E2D                          L$151:
0E2D    BA 01 00                  MOV         DX,0x0001 
0E30                          L$152:
0E30    8A 4F 26                  MOV         CL,byte ptr 0x26[BX] 
0E33    30 ED                     XOR         CH,CH 
0E35    30 F6                     XOR         DH,DH 
0E37    85 D1                     TEST        CX,DX 
0E39    75 CE                     JNE         L$149 
0E3B    EB B7                     JMP         L$147 

Routine Size: 63 bytes,    Routine Base: Jpeg_TEXT + 0DFE

0E3D                          void far JpegDecoder::FillBitBuffer( char unsigned far * far *, int unsigned far & ):
0E3D    56                        PUSH        SI 
0E3E    57                        PUSH        DI 
0E3F    55                        PUSH        BP 
0E40    89 E5                     MOV         BP,SP 
0E42    83 EC 08                  SUB         SP,0x0008 
0E45    89 C6                     MOV         SI,AX 
0E47    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0E4A    89 DF                     MOV         DI,BX 
0E4C    89 4E F8                  MOV         word ptr -0x8[BP],CX 
0E4F    8E DA                     MOV         DS,DX 
0E51    8A 84 54 0C               MOV         AL,byte ptr 0xc54[SI] 
0E55    3A 84 53 0C               CMP         AL,byte ptr 0xc53[SI] 
0E59    72 68                     JB          L$156 
0E5B    80 BC 53 0C 00            CMP         byte ptr 0xc53[SI],0x00 
0E60    75 07                     JNE         L$153 
0E62    30 E4                     XOR         AH,AH 
0E64    BB FF 00                  MOV         BX,0x00ff 
0E67    EB 05                     JMP         L$154 
0E69                          L$153:
0E69    30 E4                     XOR         AH,AH 
0E6B    BB 00 01                  MOV         BX,0x0100 
0E6E                          L$154:
0E6E    29 C3                     SUB         BX,AX 
0E70    89 5E FC                  MOV         word ptr -0x4[BP],BX 
0E73    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0E76    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0E79    3B 07                     CMP         AX,word ptr [BX] 
0E7B    76 05                     JBE         L$155 
0E7D    8B 07                     MOV         AX,word ptr [BX] 
0E7F    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0E82                          L$155:
0E82    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0E85    85 C0                     TEST        AX,AX 
0E87    76 3A                     JBE         L$156 
0E89    50                        PUSH        AX 
0E8A    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0E8D    8B 1D                     MOV         BX,word ptr [DI] 
0E8F    8B 4D 02                  MOV         CX,word ptr 0x2[DI] 
0E92    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E95    8A 84 54 0C               MOV         AL,byte ptr 0xc54[SI] 
0E99    30 E4                     XOR         AH,AH 
0E9B    8D 94 52 0B               LEA         DX,0xb52[SI] 
0E9F    01 D0                     ADD         AX,DX 
0EA1    8C DA                     MOV         DX,DS 
0EA3    9A 00 00 00 00            CALL        memcpy_ 
0EA8    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0EAB    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0EAE    29 07                     SUB         word ptr [BX],AX 
0EB0    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0EB3    01 05                     ADD         word ptr [DI],AX 
0EB5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0EB8    8A 84 54 0C               MOV         AL,byte ptr 0xc54[SI] 
0EBC    02 46 FC                  ADD         AL,byte ptr -0x4[BP] 
0EBF    88 84 54 0C               MOV         byte ptr 0xc54[SI],AL 
0EC3                          L$156:
0EC3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0EC6    8A 84 54 0C               MOV         AL,byte ptr 0xc54[SI] 
0ECA    3A 84 53 0C               CMP         AL,byte ptr 0xc53[SI] 
0ECE    72 03                     JB          L$158 
0ED0                          L$157:
0ED0    E9 D4 FE                  JMP         L$143 
0ED3                          L$158:
0ED3    8A 9C 53 0C               MOV         BL,byte ptr 0xc53[SI] 
0ED7    30 FF                     XOR         BH,BH 
0ED9    30 E4                     XOR         AH,AH 
0EDB    29 C3                     SUB         BX,AX 
0EDD    4B                        DEC         BX 
0EDE    89 5E FA                  MOV         word ptr -0x6[BP],BX 
0EE1    89 D8                     MOV         AX,BX 
0EE3    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0EE6    3B 07                     CMP         AX,word ptr [BX] 
0EE8    76 05                     JBE         L$159 
0EEA    8B 07                     MOV         AX,word ptr [BX] 
0EEC    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0EEF                          L$159:
0EEF    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0EF2    85 C0                     TEST        AX,AX 
0EF4    76 DA                     JBE         L$157 
0EF6    50                        PUSH        AX 
0EF7    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0EFA    8B 1D                     MOV         BX,word ptr [DI] 
0EFC    8B 4D 02                  MOV         CX,word ptr 0x2[DI] 
0EFF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0F02    8A 84 54 0C               MOV         AL,byte ptr 0xc54[SI] 
0F06    30 E4                     XOR         AH,AH 
0F08    8D 94 52 0B               LEA         DX,0xb52[SI] 
0F0C    01 D0                     ADD         AX,DX 
0F0E    8C DA                     MOV         DX,DS 
0F10    9A 00 00 00 00            CALL        memcpy_ 
0F15    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0F18    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0F1B    29 07                     SUB         word ptr [BX],AX 
0F1D    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0F20    01 05                     ADD         word ptr [DI],AX 
0F22    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0F25    00 84 54 0C               ADD         byte ptr 0xc54[SI],AL 
0F29    EB A5                     JMP         L$157 

Routine Size: 238 bytes,    Routine Base: Jpeg_TEXT + 0E3D

0F2B                          bool far JpegDecoder::GetBit( char unsigned far & ):
0F2B    56                        PUSH        SI 
0F2C    57                        PUSH        DI 
0F2D    55                        PUSH        BP 
0F2E    89 E5                     MOV         BP,SP 
0F30    50                        PUSH        AX 
0F31    89 C6                     MOV         SI,AX 
0F33    8E DA                     MOV         DS,DX 
0F35    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0F38    8A 84 53 0C               MOV         AL,byte ptr 0xc53[SI] 
0F3C    3A 84 54 0C               CMP         AL,byte ptr 0xc54[SI] 
0F40    74 5B                     JE          L$161 
0F42    30 E4                     XOR         AH,AH 
0F44    89 F7                     MOV         DI,SI 
0F46    01 C7                     ADD         DI,AX 
0F48    8A 85 52 0B               MOV         AL,byte ptr 0xb52[DI] 
0F4C    80 BC 52 0C 80            CMP         byte ptr 0xc52[SI],0x80 
0F51    75 37                     JNE         L$160 
0F53    3C FF                     CMP         AL,0xff 
0F55    75 33                     JNE         L$160 
0F57    8A A4 53 0C               MOV         AH,byte ptr 0xc53[SI] 
0F5B    FE C4                     INC         AH 
0F5D    3A A4 54 0C               CMP         AH,byte ptr 0xc54[SI] 
0F61    74 3A                     JE          L$161 
0F63    88 E2                     MOV         DL,AH 
0F65    30 F6                     XOR         DH,DH 
0F67    89 F7                     MOV         DI,SI 
0F69    01 D7                     ADD         DI,DX 
0F6B    80 BD 52 0B 00            CMP         byte ptr 0xb52[DI],0x00 
0F70    74 18                     JE          L$160 
0F72    88 E0                     MOV         AL,AH 
0F74    FE C0                     INC         AL 
0F76    3A 84 54 0C               CMP         AL,byte ptr 0xc54[SI] 
0F7A    74 56                     JE          L$165 
0F7C    88 84 53 0C               MOV         byte ptr 0xc53[SI],AL 
0F80    30 E4                     XOR         AH,AH 
0F82    89 F7                     MOV         DI,SI 
0F84    01 C7                     ADD         DI,AX 
0F86    8A 85 52 0B               MOV         AL,byte ptr 0xb52[DI] 
0F8A                          L$160:
0F8A    8A 94 52 0C               MOV         DL,byte ptr 0xc52[SI] 
0F8E    30 F6                     XOR         DH,DH 
0F90    88 C1                     MOV         CL,AL 
0F92    30 ED                     XOR         CH,CH 
0F94    85 D1                     TEST        CX,DX 
0F96    74 07                     JE          L$162 
0F98    BA 01 00                  MOV         DX,0x0001 
0F9B    EB 04                     JMP         L$163 
0F9D                          L$161:
0F9D    EB 33                     JMP         L$165 
0F9F                          L$162:
0F9F    30 D2                     XOR         DL,DL 
0FA1                          L$163:
0FA1    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0FA4    26 88 17                  MOV         byte ptr ES:[BX],DL 
0FA7    D0 AC 52 0C               SHR         byte ptr 0xc52[SI],0x01 
0FAB    80 BC 52 0C 00            CMP         byte ptr 0xc52[SI],0x00 
0FB0    75 1B                     JNE         L$164 
0FB2    C6 84 52 0C 80            MOV         byte ptr 0xc52[SI],0x80 
0FB7    8A A4 53 0C               MOV         AH,byte ptr 0xc53[SI] 
0FBB    FE C4                     INC         AH 
0FBD    88 A4 53 0C               MOV         byte ptr 0xc53[SI],AH 
0FC1    3C FF                     CMP         AL,0xff 
0FC3    75 08                     JNE         L$164 
0FC5    88 E0                     MOV         AL,AH 
0FC7    FE C0                     INC         AL 
0FC9    88 84 53 0C               MOV         byte ptr 0xc53[SI],AL 
0FCD                          L$164:
0FCD    B0 01                     MOV         AL,0x01 
0FCF    E9 02 FD                  JMP         L$126 
0FD2                          L$165:
0FD2    30 C0                     XOR         AL,AL 
0FD4    E9 FD FC                  JMP         L$126 

Routine Size: 172 bytes,    Routine Base: Jpeg_TEXT + 0F2B

0FD7                          bool far JpegDecoder::GetBits( char unsigned, short unsigned far & ):
0FD7    51                        PUSH        CX 
0FD8    56                        PUSH        SI 
0FD9    57                        PUSH        DI 
0FDA    55                        PUSH        BP 
0FDB    89 E5                     MOV         BP,SP 
0FDD    50                        PUSH        AX 
0FDE    50                        PUSH        AX 
0FDF    50                        PUSH        AX 
0FE0    89 D7                     MOV         DI,DX 
0FE2    88 5E FC                  MOV         byte ptr -0x4[BP],BL 
0FE5    8B 76 0C                  MOV         SI,word ptr 0xc[BP] 
0FE8    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
0FEB    C7 04 00 00               MOV         word ptr [SI],0x0000 
0FEF                          L$166:
0FEF    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
0FF2    FE 4E FC                  DEC         byte ptr -0x4[BP] 
0FF5    84 C0                     TEST        AL,AL 
0FF7    74 20                     JE          L$167 
0FF9    8C D1                     MOV         CX,SS 
0FFB    8D 5E FE                  LEA         BX,-0x2[BP] 
0FFE    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1001    89 FA                     MOV         DX,DI 
1003    0E                        PUSH        CS 
1004    E8 00 00                  CALL        bool far JpegDecoder::GetBit( char unsigned far & ) 
1007    84 C0                     TEST        AL,AL 
1009    74 10                     JE          L$168 
100B    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
100E    D1 24                     SHL         word ptr [SI],0x01 
1010    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1013    30 E4                     XOR         AH,AH 
1015    09 04                     OR          word ptr [SI],AX 
1017    EB D6                     JMP         L$166 
1019                          L$167:
1019    B0 01                     MOV         AL,0x01 
101B                          L$168:
101B    89 EC                     MOV         SP,BP 
101D    5D                        POP         BP 
101E    5F                        POP         DI 
101F    5E                        POP         SI 
1020    59                        POP         CX 
1021    CA 04 00                  RETF        0x0004 

Routine Size: 77 bytes,    Routine Base: Jpeg_TEXT + 0FD7

1024                          void far JpegDecoder::SaveBitBufferState():
1024    53                        PUSH        BX 
1025    89 C3                     MOV         BX,AX 
1027    8E DA                     MOV         DS,DX 
1029    8A 87 52 0C               MOV         AL,byte ptr 0xc52[BX] 
102D    88 87 55 0C               MOV         byte ptr 0xc55[BX],AL 
1031    8A 87 53 0C               MOV         AL,byte ptr 0xc53[BX] 
1035    88 87 56 0C               MOV         byte ptr 0xc56[BX],AL 
1039    5B                        POP         BX 
103A    CB                        RETF        

Routine Size: 23 bytes,    Routine Base: Jpeg_TEXT + 1024

103B                          void far JpegDecoder::RestoreBitBufferState():
103B    53                        PUSH        BX 
103C    89 C3                     MOV         BX,AX 
103E    8E DA                     MOV         DS,DX 
1040    8A 87 55 0C               MOV         AL,byte ptr 0xc55[BX] 
1044    88 87 52 0C               MOV         byte ptr 0xc52[BX],AL 
1048    8A 87 56 0C               MOV         AL,byte ptr 0xc56[BX] 
104C    88 87 53 0C               MOV         byte ptr 0xc53[BX],AL 
1050    5B                        POP         BX 
1051    CB                        RETF        
1052                          L$169:
1052    80 10                                           DW	offset L$170
1054    83 10                                           DW	offset L$171
1056    87 10                                           DW	offset L$172
1058    8B 10                                           DW	offset L$173
105A    8F 10                                           DW	offset L$174
105C    93 10                                           DW	offset L$175
105E    97 10                                           DW	offset L$176
1060    9B 10                                           DW	offset L$177
1062    9F 10                                           DW	offset L$178
1064    A3 10                                           DW	offset L$179
1066    A7 10                                           DW	offset L$180
1068    AB 10                                           DW	offset L$181
106A    AF 10                                           DW	offset L$182
106C    B3 10                                           DW	offset L$183
106E    B7 10                                           DW	offset L$184
1070    BB 10                                           DW	offset L$185

Routine Size: 55 bytes,    Routine Base: Jpeg_TEXT + 103B

1072                          short unsigned far JpegDecoder::GetExtendTest( char unsigned ):
1072    80 FB 0F                  CMP         BL,0x0f 
1075    77 09                     JA          L$170 
1077    30 FF                     XOR         BH,BH 
1079    D1 E3                     SHL         BX,0x01 
107B    2E FF A7 52 10            JMP         word ptr CS:L$169[BX] 
1080                          L$170:
1080    31 C0                     XOR         AX,AX 
1082    CB                        RETF        
1083                          L$171:
1083    B8 01 00                  MOV         AX,0x0001 
1086    CB                        RETF        
1087                          L$172:
1087    B8 02 00                  MOV         AX,0x0002 
108A    CB                        RETF        
108B                          L$173:
108B    B8 04 00                  MOV         AX,0x0004 
108E    CB                        RETF        
108F                          L$174:
108F    B8 08 00                  MOV         AX,0x0008 
1092    CB                        RETF        
1093                          L$175:
1093    B8 10 00                  MOV         AX,0x0010 
1096    CB                        RETF        
1097                          L$176:
1097    B8 20 00                  MOV         AX,0x0020 
109A    CB                        RETF        
109B                          L$177:
109B    B8 40 00                  MOV         AX,0x0040 
109E    CB                        RETF        
109F                          L$178:
109F    B8 80 00                  MOV         AX,0x0080 
10A2    CB                        RETF        
10A3                          L$179:
10A3    B8 00 01                  MOV         AX,0x0100 
10A6    CB                        RETF        
10A7                          L$180:
10A7    B8 00 02                  MOV         AX,0x0200 
10AA    CB                        RETF        
10AB                          L$181:
10AB    B8 00 04                  MOV         AX,0x0400 
10AE    CB                        RETF        
10AF                          L$182:
10AF    B8 00 08                  MOV         AX,0x0800 
10B2    CB                        RETF        
10B3                          L$183:
10B3    B8 00 10                  MOV         AX,0x1000 
10B6    CB                        RETF        
10B7                          L$184:
10B7    B8 00 20                  MOV         AX,0x2000 
10BA    CB                        RETF        
10BB                          L$185:
10BB    B8 00 40                  MOV         AX,0x4000 
10BE    CB                        RETF        
10BF                          L$186:
10BF    ED 10                                           DW	offset L$187
10C1    F0 10                                           DW	offset L$188
10C3    F4 10                                           DW	offset L$189
10C5    F8 10                                           DW	offset L$190
10C7    FC 10                                           DW	offset L$191
10C9    00 11                                           DW	offset L$192
10CB    04 11                                           DW	offset L$193
10CD    08 11                                           DW	offset L$194
10CF    0C 11                                           DW	offset L$195
10D1    10 11                                           DW	offset L$196
10D3    14 11                                           DW	offset L$197
10D5    18 11                                           DW	offset L$198
10D7    1C 11                                           DW	offset L$199
10D9    20 11                                           DW	offset L$200
10DB    24 11                                           DW	offset L$201
10DD    28 11                                           DW	offset L$202

Routine Size: 109 bytes,    Routine Base: Jpeg_TEXT + 1072

10DF                          short far JpegDecoder::GetExtendOffset( char unsigned ):
10DF    80 FB 0F                  CMP         BL,0x0f 
10E2    77 09                     JA          L$187 
10E4    30 FF                     XOR         BH,BH 
10E6    D1 E3                     SHL         BX,0x01 
10E8    2E FF A7 BF 10            JMP         word ptr CS:L$186[BX] 
10ED                          L$187:
10ED    31 C0                     XOR         AX,AX 
10EF    CB                        RETF        
10F0                          L$188:
10F0    B8 FF FF                  MOV         AX,0xffff 
10F3    CB                        RETF        
10F4                          L$189:
10F4    B8 FD FF                  MOV         AX,0xfffd 
10F7    CB                        RETF        
10F8                          L$190:
10F8    B8 F9 FF                  MOV         AX,0xfff9 
10FB    CB                        RETF        
10FC                          L$191:
10FC    B8 F1 FF                  MOV         AX,0xfff1 
10FF    CB                        RETF        
1100                          L$192:
1100    B8 E1 FF                  MOV         AX,0xffe1 
1103    CB                        RETF        
1104                          L$193:
1104    B8 C1 FF                  MOV         AX,0xffc1 
1107    CB                        RETF        
1108                          L$194:
1108    B8 81 FF                  MOV         AX,0xff81 
110B    CB                        RETF        
110C                          L$195:
110C    B8 01 FF                  MOV         AX,0xff01 
110F    CB                        RETF        
1110                          L$196:
1110    B8 01 FE                  MOV         AX,0xfe01 
1113    CB                        RETF        
1114                          L$197:
1114    B8 01 FC                  MOV         AX,0xfc01 
1117    CB                        RETF        
1118                          L$198:
1118    B8 01 F8                  MOV         AX,0xf801 
111B    CB                        RETF        
111C                          L$199:
111C    B8 01 F0                  MOV         AX,0xf001 
111F    CB                        RETF        
1120                          L$200:
1120    B8 01 E0                  MOV         AX,0xe001 
1123    CB                        RETF        
1124                          L$201:
1124    B8 01 C0                  MOV         AX,0xc001 
1127    CB                        RETF        
1128                          L$202:
1128    B8 01 80                  MOV         AX,0x8001 
112B    CB                        RETF        

Routine Size: 77 bytes,    Routine Base: Jpeg_TEXT + 10DF

112C                          short far JpegDecoder::HuffExtend( short unsigned, char unsigned ):
112C    56                        PUSH        SI 
112D    57                        PUSH        DI 
112E    55                        PUSH        BP 
112F    89 E5                     MOV         BP,SP 
1131    50                        PUSH        AX 
1132    89 C7                     MOV         DI,AX 
1134    89 D6                     MOV         SI,DX 
1136    89 5E FE                  MOV         word ptr -0x2[BP],BX 
1139    30 ED                     XOR         CH,CH 
113B    89 CB                     MOV         BX,CX 
113D    0E                        PUSH        CS 
113E    E8 31 FF                  CALL        short unsigned far JpegDecoder::GetExtendTest( char unsigned ) 
1141    3B 46 FE                  CMP         AX,word ptr -0x2[BP] 
1144    76 10                     JBE         L$203 
1146    89 CB                     MOV         BX,CX 
1148    89 F8                     MOV         AX,DI 
114A    89 F2                     MOV         DX,SI 
114C    0E                        PUSH        CS 
114D    E8 8F FF                  CALL        short far JpegDecoder::GetExtendOffset( char unsigned ) 
1150    03 46 FE                  ADD         AX,word ptr -0x2[BP] 
1153    E9 7E FB                  JMP         L$126 
1156                          L$203:
1156    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
1159    E9 78 FB                  JMP         L$126 

Routine Size: 48 bytes,    Routine Base: Jpeg_TEXT + 112C

115C                          bool far JpegDecoder::HuffDecode( JpegDecoder::HuffTableT const far *, char unsigned const far *, char unsigned far & ):
115C    56                        PUSH        SI 
115D    57                        PUSH        DI 
115E    55                        PUSH        BP 
115F    89 E5                     MOV         BP,SP 
1161    83 EC 0A                  SUB         SP,0x000a 
1164    89 C7                     MOV         DI,AX 
1166    89 D6                     MOV         SI,DX 
1168    89 5E F6                  MOV         word ptr -0xa[BP],BX 
116B    89 4E F8                  MOV         word ptr -0x8[BP],CX 
116E    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
1172    8C D1                     MOV         CX,SS 
1174    8D 5E FC                  LEA         BX,-0x4[BP] 
1177    0E                        PUSH        CS 
1178    E8 00 00                  CALL        bool far JpegDecoder::GetBit( char unsigned far & ) 
117B    84 C0                     TEST        AL,AL 
117D    74 53                     JE          L$207 
117F    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1182    30 E4                     XOR         AH,AH 
1184    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1187                          L$204:
1187    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
118A    3C 10                     CMP         AL,0x10 
118C    75 08                     JNE         L$205 
118E    C5 5E 0E                  LDS         BX,dword ptr 0xe[BP] 
1191    C6 07 00                  MOV         byte ptr [BX],0x00 
1194    EB 5B                     JMP         L$209 
1196                          L$205:
1196    88 C1                     MOV         CL,AL 
1198    30 ED                     XOR         CH,CH 
119A    89 CB                     MOV         BX,CX 
119C    D1 E3                     SHL         BX,0x01 
119E    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
11A1    03 5E F6                  ADD         BX,word ptr -0xa[BP] 
11A4    8B 47 20                  MOV         AX,word ptr 0x20[BX] 
11A7    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
11AA    72 05                     JB          L$206 
11AC    3D FF FF                  CMP         AX,0xffff 
11AF    75 23                     JNE         L$208 
11B1                          L$206:
11B1    D1 66 FA                  SHL         word ptr -0x6[BP],0x01 
11B4    FE 46 FE                  INC         byte ptr -0x2[BP] 
11B7    8C D1                     MOV         CX,SS 
11B9    8D 5E FC                  LEA         BX,-0x4[BP] 
11BC    89 F8                     MOV         AX,DI 
11BE    89 F2                     MOV         DX,SI 
11C0    0E                        PUSH        CS 
11C1    E8 00 00                  CALL        bool far JpegDecoder::GetBit( char unsigned far & ) 
11C4    84 C0                     TEST        AL,AL 
11C6    74 2B                     JE          L$210 
11C8    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
11CB    30 E4                     XOR         AH,AH 
11CD    09 46 FA                  OR          word ptr -0x6[BP],AX 
11D0    EB B5                     JMP         L$204 
11D2                          L$207:
11D2    EB 1F                     JMP         L$210 
11D4                          L$208:
11D4    8B 76 F6                  MOV         SI,word ptr -0xa[BP] 
11D7    01 CE                     ADD         SI,CX 
11D9    8A 44 40                  MOV         AL,byte ptr 0x40[SI] 
11DC    8A 66 FA                  MOV         AH,byte ptr -0x6[BP] 
11DF    2A 27                     SUB         AH,byte ptr [BX] 
11E1    00 E0                     ADD         AL,AH 
11E3    30 E4                     XOR         AH,AH 
11E5    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
11E8    01 C3                     ADD         BX,AX 
11EA    8A 07                     MOV         AL,byte ptr [BX] 
11EC    C5 5E 0E                  LDS         BX,dword ptr 0xe[BP] 
11EF    88 07                     MOV         byte ptr [BX],AL 
11F1                          L$209:
11F1    B0 01                     MOV         AL,0x01 
11F3                          L$210:
11F3    89 EC                     MOV         SP,BP 
11F5    5D                        POP         BP 
11F6    5F                        POP         DI 
11F7    5E                        POP         SI 
11F8    CA 08 00                  RETF        0x0008 

Routine Size: 159 bytes,    Routine Base: Jpeg_TEXT + 115C

11FB                          bool far JpegDecoder::FindIntervalMarker():
11FB    53                        PUSH        BX 
11FC    51                        PUSH        CX 
11FD    56                        PUSH        SI 
11FE    89 C3                     MOV         BX,AX 
1200    8E DA                     MOV         DS,DX 
1202    8A 87 53 0C               MOV         AL,byte ptr 0xc53[BX] 
1206    1E                        PUSH        DS 
1207    07                        POP         ES 
1208                          L$211:
1208    3A 87 54 0C               CMP         AL,byte ptr 0xc54[BX] 
120C    75 03                     JNE         L$213 
120E                          L$212:
120E    E9 E8 FB                  JMP         L$148 
1211                          L$213:
1211    88 C4                     MOV         AH,AL 
1213    FE C4                     INC         AH 
1215    88 E1                     MOV         CL,AH 
1217    88 C2                     MOV         DL,AL 
1219    30 F6                     XOR         DH,DH 
121B    89 DE                     MOV         SI,BX 
121D    01 D6                     ADD         SI,DX 
121F    80 BC 52 0B FF            CMP         byte ptr 0xb52[SI],0xff 
1224    75 2A                     JNE         L$214 
1226    3A A7 54 0C               CMP         AH,byte ptr 0xc54[BX] 
122A    74 E2                     JE          L$212 
122C    88 E2                     MOV         DL,AH 
122E    89 DE                     MOV         SI,BX 
1230    01 D6                     ADD         SI,DX 
1232    8A 84 52 0B               MOV         AL,byte ptr 0xb52[SI] 
1236    3C D0                     CMP         AL,0xd0 
1238    72 16                     JB          L$214 
123A    3C D7                     CMP         AL,0xd7 
123C    77 12                     JA          L$214 
123E    88 E0                     MOV         AL,AH 
1240    FE C0                     INC         AL 
1242    88 87 53 0C               MOV         byte ptr 0xc53[BX],AL 
1246    C6 87 52 0C 80            MOV         byte ptr 0xc52[BX],0x80 
124B    B0 01                     MOV         AL,0x01 
124D    E9 45 03                  JMP         L$258 
1250                          L$214:
1250    88 C8                     MOV         AL,CL 
1252    EB B4                     JMP         L$211 

Routine Size: 89 bytes,    Routine Base: Jpeg_TEXT + 11FB

1254                          bool far JpegDecoder::ProcessMCU():
1254    53                        PUSH        BX 
1255    51                        PUSH        CX 
1256    56                        PUSH        SI 
1257    57                        PUSH        DI 
1258    55                        PUSH        BP 
1259    89 E5                     MOV         BP,SP 
125B    83 EC 14                  SUB         SP,0x0014 
125E    89 C6                     MOV         SI,AX 
1260    89 56 F0                  MOV         word ptr -0x10[BP],DX 
1263    8E DA                     MOV         DS,DX 
1265    8A 84 57 0C               MOV         AL,byte ptr 0xc57[SI] 
1269    3C 01                     CMP         AL,0x01 
126B    72 6A                     JB          L$218 
126D    8D 8C 28 07               LEA         CX,0x728[SI] 
1271    8D 94 A8 06               LEA         DX,0x6a8[SI] 
1275    76 6C                     JBE         L$222 
1277    3C 03                     CMP         AL,0x03 
1279    74 5F                     JE          L$219 
127B    3C 02                     CMP         AL,0x02 
127D    74 5E                     JE          L$220 
127F    E9 0D 03                  JMP         L$255 
1282                          L$215:
1282    89 D1                     MOV         CX,DX 
1284    8D 5C 16                  LEA         BX,0x16[SI] 
1287    8A 27                     MOV         AH,byte ptr [BX] 
1289    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
128C    85 C0                     TEST        AX,AX 
128E    74 3C                     JE          L$217 
1290    83 7C 1A 00               CMP         word ptr 0x1a[SI],0x0000 
1294    75 30                     JNE         L$216 
1296    89 F0                     MOV         AX,SI 
1298    0E                        PUSH        CS 
1299    E8 00 00                  CALL        bool far JpegDecoder::FindIntervalMarker() 
129C    84 C0                     TEST        AL,AL 
129E    74 40                     JE          L$221 
12A0    8E D9                     MOV         DS,CX 
12A2    C7 84 A8 07 00 00         MOV         word ptr 0x7a8[SI],0x0000 
12A8    C7 84 AA 07 00 00         MOV         word ptr 0x7aa[SI],0x0000 
12AE    C7 84 AC 07 00 00         MOV         word ptr 0x7ac[SI],0x0000 
12B4    8A 27                     MOV         AH,byte ptr [BX] 
12B6    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
12B9    89 44 1A                  MOV         word ptr 0x1a[SI],AX 
12BC    8B 44 18                  MOV         AX,word ptr 0x18[SI] 
12BF    40                        INC         AX 
12C0    25 07 00                  AND         AX,0x0007 
12C3    89 44 18                  MOV         word ptr 0x18[SI],AX 
12C6                          L$216:
12C6    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
12C9    FF 4C 1A                  DEC         word ptr 0x1a[SI] 
12CC                          L$217:
12CC    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
12CF    C6 84 57 0C 01            MOV         byte ptr 0xc57[SI],0x01 
12D4    E9 B8 02                  JMP         L$255 
12D7                          L$218:
12D7    E9 AE 02                  JMP         L$254 
12DA                          L$219:
12DA    E9 69 02                  JMP         L$251 
12DD                          L$220:
12DD    E9 E8 00                  JMP         L$232 
12E0                          L$221:
12E0    E9 AE 02                  JMP         L$256 
12E3                          L$222:
12E3    8A 84 59 0C               MOV         AL,byte ptr 0xc59[SI] 
12E7    30 E4                     XOR         AH,AH 
12E9    89 F3                     MOV         BX,SI 
12EB    01 C3                     ADD         BX,AX 
12ED    8A 87 4C 0B               MOV         AL,byte ptr 0xb4c[BX] 
12F1    88 46 F6                  MOV         byte ptr -0xa[BP],AL 
12F4    89 F3                     MOV         BX,SI 
12F6    01 C3                     ADD         BX,AX 
12F8    8A 87 33 0B               MOV         AL,byte ptr 0xb33[BX] 
12FC    8A A7 3A 0B               MOV         AH,byte ptr 0xb3a[BX] 
1300    88 66 F8                  MOV         byte ptr -0x8[BP],AH 
1303    84 C0                     TEST        AL,AL 
1305    74 02                     JE          L$223 
1307    89 CA                     MOV         DX,CX 
1309                          L$223:
1309    8C DB                     MOV         BX,DS 
130B    89 D7                     MOV         DI,DX 
130D    89 5E F2                  MOV         word ptr -0xe[BP],BX 
1310    8D 56 FC                  LEA         DX,-0x4[BP] 
1313    16                        PUSH        SS 
1314    52                        PUSH        DX 
1315    80 7E F8 00               CMP         byte ptr -0x8[BP],0x00 
1319    74 09                     JE          L$224 
131B    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
131E    8D 84 72 08               LEA         AX,0x872[SI] 
1322    EB 07                     JMP         L$225 
1324                          L$224:
1324    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
1327    8D 84 12 08               LEA         AX,0x812[SI] 
132B                          L$225:
132B    53                        PUSH        BX 
132C    50                        PUSH        AX 
132D    74 09                     JE          L$226 
132F    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1332    8D 94 22 08               LEA         DX,0x822[SI] 
1336    EB 07                     JMP         L$227 
1338                          L$226:
1338    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
133B    8D 94 C2 07               LEA         DX,0x7c2[SI] 
133F                          L$227:
133F    89 D3                     MOV         BX,DX 
1341    89 C1                     MOV         CX,AX 
1343    89 F0                     MOV         AX,SI 
1345    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
1348    0E                        PUSH        CS 
1349    E8 00 00                  CALL        bool far JpegDecoder::HuffDecode( JpegDecoder::HuffTableT const far *, char unsigned const far *, char unsigned far & ) 
134C    84 C0                     TEST        AL,AL 
134E    74 90                     JE          L$221 
1350    31 C0                     XOR         AX,AX 
1352    89 46 EC                  MOV         word ptr -0x14[BP],AX 
1355    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1358    24 0F                     AND         AL,0x0f 
135A    74 14                     JE          L$228 
135C    8D 5E EC                  LEA         BX,-0x14[BP] 
135F    16                        PUSH        SS 
1360    53                        PUSH        BX 
1361    89 C3                     MOV         BX,AX 
1363    89 F0                     MOV         AX,SI 
1365    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
1368    0E                        PUSH        CS 
1369    E8 00 00                  CALL        bool far JpegDecoder::GetBits( char unsigned, short unsigned far & ) 
136C    84 C0                     TEST        AL,AL 
136E    74 55                     JE          L$231 
1370                          L$228:
1370    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1373    30 E4                     XOR         AH,AH 
1375    89 C1                     MOV         CX,AX 
1377    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
137A    89 F0                     MOV         AX,SI 
137C    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
137F    0E                        PUSH        CS 
1380    E8 00 00                  CALL        short far JpegDecoder::HuffExtend( short unsigned, char unsigned ) 
1383    89 C2                     MOV         DX,AX 
1385    8A 46 F6                  MOV         AL,byte ptr -0xa[BP] 
1388    30 E4                     XOR         AH,AH 
138A    D1 E0                     SHL         AX,0x01 
138C    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
138F    89 F3                     MOV         BX,SI 
1391    01 C3                     ADD         BX,AX 
1393    8B 87 A8 07               MOV         AX,word ptr 0x7a8[BX] 
1397    01 D0                     ADD         AX,DX 
1399    89 87 A8 07               MOV         word ptr 0x7a8[BX],AX 
139D    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
13A0    8B 15                     MOV         DX,word ptr [DI] 
13A2    F7 E2                     MUL         DX 
13A4    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
13A7    89 44 28                  MOV         word ptr 0x28[SI],AX 
13AA    C6 84 58 0C 01            MOV         byte ptr 0xc58[SI],0x01 
13AF    80 7C 24 00               CMP         byte ptr 0x24[SI],0x00 
13B3    74 08                     JE          L$230 
13B5                          L$229:
13B5    C6 84 57 0C 03            MOV         byte ptr 0xc57[SI],0x03 
13BA    E9 D2 01                  JMP         L$255 
13BD                          L$230:
13BD    C6 84 57 0C 02            MOV         byte ptr 0xc57[SI],0x02 
13C2    E9 CA 01                  JMP         L$255 
13C5                          L$231:
13C5    E9 C9 01                  JMP         L$256 
13C8                          L$232:
13C8    8A 84 59 0C               MOV         AL,byte ptr 0xc59[SI] 
13CC    30 E4                     XOR         AH,AH 
13CE    89 F3                     MOV         BX,SI 
13D0    01 C3                     ADD         BX,AX 
13D2    8A 87 4C 0B               MOV         AL,byte ptr 0xb4c[BX] 
13D6    89 F3                     MOV         BX,SI 
13D8    01 C3                     ADD         BX,AX 
13DA    8A 87 3D 0B               MOV         AL,byte ptr 0xb3d[BX] 
13DE    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
13E1    8A 87 33 0B               MOV         AL,byte ptr 0xb33[BX] 
13E5    84 C0                     TEST        AL,AL 
13E7    74 02                     JE          L$233 
13E9    89 CA                     MOV         DX,CX 
13EB                          L$233:
13EB    8C DB                     MOV         BX,DS 
13ED    89 D7                     MOV         DI,DX 
13EF    89 5E F4                  MOV         word ptr -0xc[BP],BX 
13F2    8D 56 FA                  LEA         DX,-0x6[BP] 
13F5    16                        PUSH        SS 
13F6    52                        PUSH        DX 
13F7    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
13FB    74 09                     JE          L$234 
13FD    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
1400    8D 84 22 0A               LEA         AX,0xa22[SI] 
1404    EB 07                     JMP         L$235 
1406                          L$234:
1406    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
1409    8D 84 D2 08               LEA         AX,0x8d2[SI] 
140D                          L$235:
140D    53                        PUSH        BX 
140E    50                        PUSH        AX 
140F    74 09                     JE          L$236 
1411    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1414    8D 94 D2 09               LEA         DX,0x9d2[SI] 
1418    EB 07                     JMP         L$237 
141A                          L$236:
141A    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
141D    8D 94 82 08               LEA         DX,0x882[SI] 
1421                          L$237:
1421    89 D3                     MOV         BX,DX 
1423    89 C1                     MOV         CX,AX 
1425    89 F0                     MOV         AX,SI 
1427    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
142A    0E                        PUSH        CS 
142B    E8 00 00                  CALL        bool far JpegDecoder::HuffDecode( JpegDecoder::HuffTableT const far *, char unsigned const far *, char unsigned far & ) 
142E    84 C0                     TEST        AL,AL 
1430    74 49                     JE          L$240 
1432    31 C0                     XOR         AX,AX 
1434    89 46 EE                  MOV         word ptr -0x12[BP],AX 
1437    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
143A    24 0F                     AND         AL,0x0f 
143C    74 14                     JE          L$238 
143E    8D 5E EE                  LEA         BX,-0x12[BP] 
1441    16                        PUSH        SS 
1442    53                        PUSH        BX 
1443    89 C3                     MOV         BX,AX 
1445    89 F0                     MOV         AX,SI 
1447    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
144A    0E                        PUSH        CS 
144B    E8 00 00                  CALL        bool far JpegDecoder::GetBits( char unsigned, short unsigned far & ) 
144E    84 C0                     TEST        AL,AL 
1450    74 29                     JE          L$240 
1452                          L$238:
1452    8A 56 FA                  MOV         DL,byte ptr -0x6[BP] 
1455    30 F6                     XOR         DH,DH 
1457    B1 04                     MOV         CL,0x04 
1459    D3 FA                     SAR         DX,CL 
145B    80 66 FA 0F               AND         byte ptr -0x6[BP],0x0f 
145F    74 46                     JE          L$243 
1461    85 D2                     TEST        DX,DX 
1463    74 44                     JE          L$244 
1465    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
1468    8A 84 58 0C               MOV         AL,byte ptr 0xc58[SI] 
146C    30 E4                     XOR         AH,AH 
146E    01 D0                     ADD         AX,DX 
1470    3D 3F 00                  CMP         AX,0x003f 
1473    76 09                     JBE         L$241 
1475                          L$239:
1475    C6 44 08 03               MOV         byte ptr 0x8[SI],0x03 
1479    30 C0                     XOR         AL,AL 
147B                          L$240:
147B    E9 13 01                  JMP         L$256 
147E                          L$241:
147E    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
1481                          L$242:
1481    85 D2                     TEST        DX,DX 
1483    74 24                     JE          L$244 
1485    8A 84 58 0C               MOV         AL,byte ptr 0xc58[SI] 
1489    88 C3                     MOV         BL,AL 
148B    30 FF                     XOR         BH,BH 
148D    FE C0                     INC         AL 
148F    88 84 58 0C               MOV         byte ptr 0xc58[SI],AL 
1493    36 8A 87 00 00            MOV         AL,byte ptr SS:char signed const far ZAG[][BX] 
1498    98                        CBW         
1499    D1 E0                     SHL         AX,0x01 
149B    89 F3                     MOV         BX,SI 
149D    01 C3                     ADD         BX,AX 
149F    C7 47 28 00 00            MOV         word ptr 0x28[BX],0x0000 
14A4    4A                        DEC         DX 
14A5    EB DA                     JMP         L$242 
14A7                          L$243:
14A7    EB 3D                     JMP         L$245 
14A9                          L$244:
14A9    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
14AC    30 E4                     XOR         AH,AH 
14AE    89 C1                     MOV         CX,AX 
14B0    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
14B3    89 F0                     MOV         AX,SI 
14B5    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
14B8    0E                        PUSH        CS 
14B9    E8 00 00                  CALL        short far JpegDecoder::HuffExtend( short unsigned, char unsigned ) 
14BC    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
14BF    8A 9C 58 0C               MOV         BL,byte ptr 0xc58[SI] 
14C3    30 FF                     XOR         BH,BH 
14C5    89 DA                     MOV         DX,BX 
14C7    D1 E2                     SHL         DX,0x01 
14C9    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
14CC    01 D7                     ADD         DI,DX 
14CE    F7 2D                     IMUL        word ptr [DI] 
14D0    89 C2                     MOV         DX,AX 
14D2    36 8A 87 00 00            MOV         AL,byte ptr SS:char signed const far ZAG[][BX] 
14D7    98                        CBW         
14D8    D1 E0                     SHL         AX,0x01 
14DA    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
14DD    89 F3                     MOV         BX,SI 
14DF    01 C3                     ADD         BX,AX 
14E1    89 57 28                  MOV         word ptr 0x28[BX],DX 
14E4    EB 4F                     JMP         L$250 
14E6                          L$245:
14E6    83 FA 0F                  CMP         DX,0x000f 
14E9    75 40                     JNE         L$248 
14EB    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
14EE    8A 84 58 0C               MOV         AL,byte ptr 0xc58[SI] 
14F2    30 E4                     XOR         AH,AH 
14F4    05 10 00                  ADD         AX,0x0010 
14F7    3D 40 00                  CMP         AX,0x0040 
14FA    7E 03                     JLE         L$246 
14FC    E9 76 FF                  JMP         L$239 
14FF                          L$246:
14FF    BA 10 00                  MOV         DX,0x0010 
1502    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
1505                          L$247:
1505    8A 84 58 0C               MOV         AL,byte ptr 0xc58[SI] 
1509    88 C3                     MOV         BL,AL 
150B    30 FF                     XOR         BH,BH 
150D    FE C0                     INC         AL 
150F    88 84 58 0C               MOV         byte ptr 0xc58[SI],AL 
1513    36 8A 87 00 00            MOV         AL,byte ptr SS:char signed const far ZAG[][BX] 
1518    98                        CBW         
1519    D1 E0                     SHL         AX,0x01 
151B    89 F3                     MOV         BX,SI 
151D    01 C3                     ADD         BX,AX 
151F    C7 47 28 00 00            MOV         word ptr 0x28[BX],0x0000 
1524    4A                        DEC         DX 
1525    85 D2                     TEST        DX,DX 
1527    77 DC                     JA          L$247 
1529    EB 06                     JMP         L$249 
152B                          L$248:
152B    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
152E    E9 84 FE                  JMP         L$229 
1531                          L$249:
1531    FE 8C 58 0C               DEC         byte ptr 0xc58[SI] 
1535                          L$250:
1535    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
1538    FE 84 58 0C               INC         byte ptr 0xc58[SI] 
153C    80 BC 58 0C 40            CMP         byte ptr 0xc58[SI],0x40 
1541    72 4C                     JB          L$255 
1543    E9 6F FE                  JMP         L$229 
1546                          L$251:
1546    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
1549                          L$252:
1549    8A 84 58 0C               MOV         AL,byte ptr 0xc58[SI] 
154D    3C 40                     CMP         AL,0x40 
154F    73 1D                     JAE         L$253 
1551    88 C3                     MOV         BL,AL 
1553    30 FF                     XOR         BH,BH 
1555    FE C0                     INC         AL 
1557    88 84 58 0C               MOV         byte ptr 0xc58[SI],AL 
155B    36 8A 87 00 00            MOV         AL,byte ptr SS:char signed const far ZAG[][BX] 
1560    98                        CBW         
1561    D1 E0                     SHL         AX,0x01 
1563    89 F3                     MOV         BX,SI 
1565    01 C3                     ADD         BX,AX 
1567    C7 47 28 00 00            MOV         word ptr 0x28[BX],0x0000 
156C    EB DB                     JMP         L$252 
156E                          L$253:
156E    8A 94 59 0C               MOV         DL,byte ptr 0xc59[SI] 
1572    30 F6                     XOR         DH,DH 
1574    89 D3                     MOV         BX,DX 
1576    89 F0                     MOV         AX,SI 
1578    8C DA                     MOV         DX,DS 
157A    0E                        PUSH        CS 
157B    E8 00 00                  CALL        void far JpegDecoder::TransformBlock( char unsigned ) 
157E    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
1581    C6 84 57 0C 04            MOV         byte ptr 0xc57[SI],0x04 
1586    EB 07                     JMP         L$255 
1588                          L$254:
1588    84 C0                     TEST        AL,AL 
158A    75 03                     JNE         L$255 
158C    E9 F3 FC                  JMP         L$215 
158F                          L$255:
158F    B0 01                     MOV         AL,0x01 
1591                          L$256:
1591    89 EC                     MOV         SP,BP 
1593                          L$257:
1593    5D                        POP         BP 
1594    5F                        POP         DI 
1595                          L$258:
1595    5E                        POP         SI 
1596    59                        POP         CX 
1597    5B                        POP         BX 
1598    CB                        RETF        

Routine Size: 837 bytes,    Routine Base: Jpeg_TEXT + 1254

1599                          bool far JpegDecoder::InitFrame():
1599    53                        PUSH        BX 
159A    51                        PUSH        CX 
159B    56                        PUSH        SI 
159C    89 C3                     MOV         BX,AX 
159E    8E DA                     MOV         DS,DX 
15A0    8A 87 26 0B               MOV         AL,byte ptr 0xb26[BX] 
15A4    3C 01                     CMP         AL,0x01 
15A6    75 47                     JNE         L$264 
15A8    3A 87 2D 0B               CMP         AL,byte ptr 0xb2d[BX] 
15AC    75 06                     JNE         L$259 
15AE    3A 87 30 0B               CMP         AL,byte ptr 0xb30[BX] 
15B2    74 04                     JE          L$260 
15B4                          L$259:
15B4    30 C0                     XOR         AL,AL 
15B6    EB DD                     JMP         L$258 
15B8                          L$260:
15B8    C6 87 40 0B 00            MOV         byte ptr 0xb40[BX],0x00 
15BD    C4 77 04                  LES         SI,dword ptr 0x4[BX] 
15C0    26 3A 44 06               CMP         AL,byte ptr ES:0x6[SI] 
15C4    74 16                     JE          L$262 
15C6    31 C0                     XOR         AX,AX 
15C8                          L$261:
15C8    89 DE                     MOV         SI,BX 
15CA    01 C6                     ADD         SI,AX 
15CC    C6 84 A8 04 80            MOV         byte ptr 0x4a8[SI],0x80 
15D1    C6 84 A8 05 80            MOV         byte ptr 0x5a8[SI],0x80 
15D6    40                        INC         AX 
15D7    3D 00 01                  CMP         AX,0x0100 
15DA    7C EC                     JL          L$261 
15DC                          L$262:
15DC    C6 87 41 0B 01            MOV         byte ptr 0xb41[BX],0x01 
15E1    C6 87 4C 0B 00            MOV         byte ptr 0xb4c[BX],0x00 
15E6                          L$263:
15E6    C7 87 42 0B 08 08         MOV         word ptr 0xb42[BX],0x0808 
15EC    E9 DF 00                  JMP         L$270 
15EF                          L$264:
15EF    3C 03                     CMP         AL,0x03 
15F1    75 C1                     JNE         L$259 
15F3    80 BF 2E 0B 01            CMP         byte ptr 0xb2e[BX],0x01 
15F8    75 BA                     JNE         L$259 
15FA    80 BF 31 0B 01            CMP         byte ptr 0xb31[BX],0x01 
15FF    75 B3                     JNE         L$259 
1601    80 BF 2F 0B 01            CMP         byte ptr 0xb2f[BX],0x01 
1606    75 AC                     JNE         L$259 
1608    80 BF 32 0B 01            CMP         byte ptr 0xb32[BX],0x01 
160D    75 A5                     JNE         L$259 
160F    80 BF 2D 0B 01            CMP         byte ptr 0xb2d[BX],0x01 
1614    75 21                     JNE         L$265 
1616    8A 87 30 0B               MOV         AL,byte ptr 0xb30[BX] 
161A    3C 01                     CMP         AL,0x01 
161C    75 19                     JNE         L$265 
161E    88 87 40 0B               MOV         byte ptr 0xb40[BX],AL 
1622    C6 87 41 0B 03            MOV         byte ptr 0xb41[BX],0x03 
1627    C6 87 4C 0B 00            MOV         byte ptr 0xb4c[BX],0x00 
162C    88 87 4D 0B               MOV         byte ptr 0xb4d[BX],AL 
1630    C6 87 4E 0B 02            MOV         byte ptr 0xb4e[BX],0x02 
1635    EB AF                     JMP         L$263 
1637                          L$265:
1637    80 BF 2D 0B 01            CMP         byte ptr 0xb2d[BX],0x01 
163C    75 29                     JNE         L$266 
163E    8A 87 30 0B               MOV         AL,byte ptr 0xb30[BX] 
1642    3C 02                     CMP         AL,0x02 
1644    75 21                     JNE         L$266 
1646    C6 87 40 0B 03            MOV         byte ptr 0xb40[BX],0x03 
164B    C6 87 41 0B 04            MOV         byte ptr 0xb41[BX],0x04 
1650    C7 87 4C 0B 00 00         MOV         word ptr 0xb4c[BX],0x0000 
1656    C6 87 4E 0B 01            MOV         byte ptr 0xb4e[BX],0x01 
165B    88 87 4F 0B               MOV         byte ptr 0xb4f[BX],AL 
165F    C7 87 42 0B 08 10         MOV         word ptr 0xb42[BX],0x1008 
1665    EB 67                     JMP         L$270 
1667                          L$266:
1667    80 BF 2D 0B 02            CMP         byte ptr 0xb2d[BX],0x02 
166C    75 29                     JNE         L$267 
166E    8A 87 30 0B               MOV         AL,byte ptr 0xb30[BX] 
1672    3C 01                     CMP         AL,0x01 
1674    75 21                     JNE         L$267 
1676    C6 87 40 0B 02            MOV         byte ptr 0xb40[BX],0x02 
167B    C6 87 41 0B 04            MOV         byte ptr 0xb41[BX],0x04 
1680    C7 87 4C 0B 00 00         MOV         word ptr 0xb4c[BX],0x0000 
1686    88 87 4E 0B               MOV         byte ptr 0xb4e[BX],AL 
168A    C6 87 4F 0B 02            MOV         byte ptr 0xb4f[BX],0x02 
168F    C7 87 42 0B 10 08         MOV         word ptr 0xb42[BX],0x0810 
1695    EB 37                     JMP         L$270 
1697                          L$267:
1697    80 BF 2D 0B 02            CMP         byte ptr 0xb2d[BX],0x02 
169C    74 03                     JE          L$269 
169E                          L$268:
169E    E9 13 FF                  JMP         L$259 
16A1                          L$269:
16A1    8A 87 30 0B               MOV         AL,byte ptr 0xb30[BX] 
16A5    3C 02                     CMP         AL,0x02 
16A7    75 F5                     JNE         L$268 
16A9    C6 87 40 0B 04            MOV         byte ptr 0xb40[BX],0x04 
16AE    C6 87 41 0B 06            MOV         byte ptr 0xb41[BX],0x06 
16B3    C7 87 4C 0B 00 00         MOV         word ptr 0xb4c[BX],0x0000 
16B9    C7 87 4E 0B 00 00         MOV         word ptr 0xb4e[BX],0x0000 
16BF    C6 87 50 0B 01            MOV         byte ptr 0xb50[BX],0x01 
16C4    88 87 51 0B               MOV         byte ptr 0xb51[BX],AL 
16C8    C7 87 42 0B 10 10         MOV         word ptr 0xb42[BX],0x1010 
16CE                          L$270:
16CE    8A 87 42 0B               MOV         AL,byte ptr 0xb42[BX] 
16D2    30 E4                     XOR         AH,AH 
16D4    48                        DEC         AX 
16D5    8B 97 22 0B               MOV         DX,word ptr 0xb22[BX] 
16D9    01 C2                     ADD         DX,AX 
16DB    80 BF 42 0B 08            CMP         byte ptr 0xb42[BX],0x08 
16E0    75 05                     JNE         L$271 
16E2    B8 03 00                  MOV         AX,0x0003 
16E5    EB 03                     JMP         L$272 
16E7                          L$271:
16E7    B8 04 00                  MOV         AX,0x0004 
16EA                          L$272:
16EA    88 C1                     MOV         CL,AL 
16EC    D3 EA                     SHR         DX,CL 
16EE    89 97 44 0B               MOV         word ptr 0xb44[BX],DX 
16F2    8A 87 43 0B               MOV         AL,byte ptr 0xb43[BX] 
16F6    30 E4                     XOR         AH,AH 
16F8    48                        DEC         AX 
16F9    8B 97 24 0B               MOV         DX,word ptr 0xb24[BX] 
16FD    01 C2                     ADD         DX,AX 
16FF    80 BF 43 0B 08            CMP         byte ptr 0xb43[BX],0x08 
1704    75 05                     JNE         L$273 
1706    B8 03 00                  MOV         AX,0x0003 
1709    EB 03                     JMP         L$274 
170B                          L$273:
170B    B8 04 00                  MOV         AX,0x0004 
170E                          L$274:
170E    88 C1                     MOV         CL,AL 
1710    D3 EA                     SHR         DX,CL 
1712    89 97 46 0B               MOV         word ptr 0xb46[BX],DX 
1716    8B 87 44 0B               MOV         AX,word ptr 0xb44[BX] 
171A    89 87 48 0B               MOV         word ptr 0xb48[BX],AX 
171E    8B 87 46 0B               MOV         AX,word ptr 0xb46[BX] 
1722    89 87 4A 0B               MOV         word ptr 0xb4a[BX],AX 
1726    E9 CB F6                  JMP         L$147 

Routine Size: 400 bytes,    Routine Base: Jpeg_TEXT + 1599

1729                          void far JpegDecoder::idctRows():
1729    53                        PUSH        BX 
172A    51                        PUSH        CX 
172B    56                        PUSH        SI 
172C    57                        PUSH        DI 
172D    55                        PUSH        BP 
172E    89 E5                     MOV         BP,SP 
1730    83 EC 1E                  SUB         SP,0x001e 
1733    8E DA                     MOV         DS,DX 
1735    89 C6                     MOV         SI,AX 
1737    83 C6 28                  ADD         SI,0x0028 
173A    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
173E    EB 0F                     JMP         L$276 
1740                          L$275:
1740    83 C6 10                  ADD         SI,0x0010 
1743    FE 46 FE                  INC         byte ptr -0x2[BP] 
1746    80 7E FE 08               CMP         byte ptr -0x2[BP],0x08 
174A    72 03                     JB          L$276 
174C    E9 42 FE                  JMP         L$256 
174F                          L$276:
174F    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
1752    0B 44 04                  OR          AX,word ptr 0x4[SI] 
1755    0B 44 06                  OR          AX,word ptr 0x6[SI] 
1758    0B 44 08                  OR          AX,word ptr 0x8[SI] 
175B    0B 44 0A                  OR          AX,word ptr 0xa[SI] 
175E    0B 44 0C                  OR          AX,word ptr 0xc[SI] 
1761    0B 44 0E                  OR          AX,word ptr 0xe[SI] 
1764    75 19                     JNE         L$278 
1766    8B 04                     MOV         AX,word ptr [SI] 
1768    89 44 02                  MOV         word ptr 0x2[SI],AX 
176B    89 44 04                  MOV         word ptr 0x4[SI],AX 
176E    89 44 06                  MOV         word ptr 0x6[SI],AX 
1771    89 44 08                  MOV         word ptr 0x8[SI],AX 
1774    89 44 0A                  MOV         word ptr 0xa[SI],AX 
1777    89 44 0C                  MOV         word ptr 0xc[SI],AX 
177A                          L$277:
177A    89 44 0E                  MOV         word ptr 0xe[SI],AX 
177D    EB C1                     JMP         L$275 
177F                          L$278:
177F    8B 44 0A                  MOV         AX,word ptr 0xa[SI] 
1782    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
1785    89 C3                     MOV         BX,AX 
1787    29 D3                     SUB         BX,DX 
1789    89 5E E8                  MOV         word ptr -0x18[BP],BX 
178C    89 C7                     MOV         DI,AX 
178E    01 D7                     ADD         DI,DX 
1790    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
1793    8B 44 0E                  MOV         AX,word ptr 0xe[SI] 
1796    89 D3                     MOV         BX,DX 
1798    01 C3                     ADD         BX,AX 
179A    89 5E F6                  MOV         word ptr -0xa[BP],BX 
179D    29 C2                     SUB         DX,AX 
179F    89 56 F0                  MOV         word ptr -0x10[BP],DX 
17A2    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
17A5    29 D0                     SUB         AX,DX 
17A7    99                        CWD         
17A8    BB C4 00                  MOV         BX,0x00c4 
17AB    31 C9                     XOR         CX,CX 
17AD    9A 00 00 00 00            CALL        __I4M 
17B2    05 80 00                  ADD         AX,0x0080 
17B5    83 D2 00                  ADC         DX,0x0000 
17B8    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
17BB    89 56 E4                  MOV         word ptr -0x1c[BP],DX 
17BE    B9 08 00                  MOV         CX,0x0008 
17C1                          L$279:
17C1    D1 7E E4                  SAR         word ptr -0x1c[BP],0x01 
17C4    D1 5E E2                  RCR         word ptr -0x1e[BP],0x01 
17C7    E2 F8                     LOOP        L$279 
17C9    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
17CC    99                        CWD         
17CD    BB 15 01                  MOV         BX,0x0115 
17D0    31 C9                     XOR         CX,CX 
17D2    9A 00 00 00 00            CALL        __I4M 
17D7    05 80 00                  ADD         AX,0x0080 
17DA    83 D2 00                  ADC         DX,0x0000 
17DD    B9 08 00                  MOV         CX,0x0008 
17E0                          L$280:
17E0    D1 FA                     SAR         DX,0x01 
17E2    D1 D8                     RCR         AX,0x01 
17E4    E2 FA                     LOOP        L$280 
17E6    2B 46 E2                  SUB         AX,word ptr -0x1e[BP] 
17E9    89 46 EC                  MOV         word ptr -0x14[BP],AX 
17EC    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
17EF    99                        CWD         
17F0    BB 9D 02                  MOV         BX,0x029d 
17F3    31 C9                     XOR         CX,CX 
17F5    9A 00 00 00 00            CALL        __I4M 
17FA    05 80 00                  ADD         AX,0x0080 
17FD    83 D2 00                  ADC         DX,0x0000 
1800    B9 08 00                  MOV         CX,0x0008 
1803                          L$281:
1803    D1 FA                     SAR         DX,0x01 
1805    D1 D8                     RCR         AX,0x01 
1807    E2 FA                     LOOP        L$281 
1809    8B 56 E2                  MOV         DX,word ptr -0x1e[BP] 
180C    29 C2                     SUB         DX,AX 
180E    89 56 EE                  MOV         word ptr -0x12[BP],DX 
1811    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1814    29 F8                     SUB         AX,DI 
1816    03 7E F6                  ADD         DI,word ptr -0xa[BP] 
1819    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
181C    29 FA                     SUB         DX,DI 
181E    89 56 F8                  MOV         word ptr -0x8[BP],DX 
1821    99                        CWD         
1822    BB 6A 01                  MOV         BX,0x016a 
1825    31 C9                     XOR         CX,CX 
1827    9A 00 00 00 00            CALL        __I4M 
182C    05 80 00                  ADD         AX,0x0080 
182F    83 D2 00                  ADC         DX,0x0000 
1832    B9 08 00                  MOV         CX,0x0008 
1835                          L$282:
1835    D1 FA                     SAR         DX,0x01 
1837    D1 D8                     RCR         AX,0x01 
1839    E2 FA                     LOOP        L$282 
183B    2B 46 F8                  SUB         AX,word ptr -0x8[BP] 
183E    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
1841    03 46 EE                  ADD         AX,word ptr -0x12[BP] 
1844    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1847    8B 14                     MOV         DX,word ptr [SI] 
1849    8B 44 08                  MOV         AX,word ptr 0x8[SI] 
184C    89 D3                     MOV         BX,DX 
184E    01 C3                     ADD         BX,AX 
1850    89 5E FA                  MOV         word ptr -0x6[BP],BX 
1853    29 C2                     SUB         DX,AX 
1855    89 56 F4                  MOV         word ptr -0xc[BP],DX 
1858    8B 5C 04                  MOV         BX,word ptr 0x4[SI] 
185B    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
185E    89 DA                     MOV         DX,BX 
1860    29 C2                     SUB         DX,AX 
1862    01 C3                     ADD         BX,AX 
1864    89 5E EA                  MOV         word ptr -0x16[BP],BX 
1867    89 D0                     MOV         AX,DX 
1869    99                        CWD         
186A    BB 6A 01                  MOV         BX,0x016a 
186D    31 C9                     XOR         CX,CX 
186F    9A 00 00 00 00            CALL        __I4M 
1874    05 80 00                  ADD         AX,0x0080 
1877    83 D2 00                  ADC         DX,0x0000 
187A    B9 08 00                  MOV         CX,0x0008 
187D                          L$283:
187D    D1 FA                     SAR         DX,0x01 
187F    D1 D8                     RCR         AX,0x01 
1881    E2 FA                     LOOP        L$283 
1883    89 C2                     MOV         DX,AX 
1885    2B 56 EA                  SUB         DX,word ptr -0x16[BP] 
1888    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
188B    03 46 EA                  ADD         AX,word ptr -0x16[BP] 
188E    89 46 FC                  MOV         word ptr -0x4[BP],AX 
1891    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1894    2B 46 EA                  SUB         AX,word ptr -0x16[BP] 
1897    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
189A    01 D3                     ADD         BX,DX 
189C    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
189F    29 D1                     SUB         CX,DX 
18A1    89 CA                     MOV         DX,CX 
18A3    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
18A6    01 F9                     ADD         CX,DI 
18A8    89 0C                     MOV         word ptr [SI],CX 
18AA    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
18AD    01 D9                     ADD         CX,BX 
18AF    89 4C 02                  MOV         word ptr 0x2[SI],CX 
18B2    8B 4E E6                  MOV         CX,word ptr -0x1a[BP] 
18B5    01 D1                     ADD         CX,DX 
18B7    89 4C 04                  MOV         word ptr 0x4[SI],CX 
18BA    89 C1                     MOV         CX,AX 
18BC    2B 4E F2                  SUB         CX,word ptr -0xe[BP] 
18BF    89 4C 06                  MOV         word ptr 0x6[SI],CX 
18C2    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
18C5    01 C1                     ADD         CX,AX 
18C7    89 4C 08                  MOV         word ptr 0x8[SI],CX 
18CA    2B 56 E6                  SUB         DX,word ptr -0x1a[BP] 
18CD    89 54 0A                  MOV         word ptr 0xa[SI],DX 
18D0    2B 5E F8                  SUB         BX,word ptr -0x8[BP] 
18D3    89 5C 0C                  MOV         word ptr 0xc[SI],BX 
18D6    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
18D9    29 F8                     SUB         AX,DI 
18DB    E9 9C FE                  JMP         L$277 

Routine Size: 437 bytes,    Routine Base: Jpeg_TEXT + 1729

18DE                          void far JpegDecoder::idctCols():
18DE    53                        PUSH        BX 
18DF    51                        PUSH        CX 
18E0    56                        PUSH        SI 
18E1    57                        PUSH        DI 
18E2    55                        PUSH        BP 
18E3    89 E5                     MOV         BP,SP 
18E5    83 EC 20                  SUB         SP,0x0020 
18E8    8E DA                     MOV         DS,DX 
18EA    89 C6                     MOV         SI,AX 
18EC    83 C6 28                  ADD         SI,0x0028 
18EF    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
18F3    EB 32                     JMP         L$288 
18F5                          L$284:
18F5    3D FF 00                  CMP         AX,0x00ff 
18F8    7E 04                     JLE         L$285 
18FA    B0 FF                     MOV         AL,0xff 
18FC    EB 02                     JMP         L$286 
18FE                          L$285:
18FE    88 D0                     MOV         AL,DL 
1900                          L$286:
1900    30 E4                     XOR         AH,AH 
1902    89 04                     MOV         word ptr [SI],AX 
1904    89 44 10                  MOV         word ptr 0x10[SI],AX 
1907    89 44 20                  MOV         word ptr 0x20[SI],AX 
190A    89 44 30                  MOV         word ptr 0x30[SI],AX 
190D    89 44 40                  MOV         word ptr 0x40[SI],AX 
1910    89 44 50                  MOV         word ptr 0x50[SI],AX 
1913    89 44 60                  MOV         word ptr 0x60[SI],AX 
1916                          L$287:
1916    89 44 70                  MOV         word ptr 0x70[SI],AX 
1919    46                        INC         SI 
191A    46                        INC         SI 
191B    FE 46 FE                  INC         byte ptr -0x2[BP] 
191E    80 7E FE 08               CMP         byte ptr -0x2[BP],0x08 
1922    72 03                     JB          L$288 
1924    E9 6A FC                  JMP         L$256 
1927                          L$288:
1927    8B 44 10                  MOV         AX,word ptr 0x10[SI] 
192A    0B 44 20                  OR          AX,word ptr 0x20[SI] 
192D    0B 44 30                  OR          AX,word ptr 0x30[SI] 
1930    0B 44 40                  OR          AX,word ptr 0x40[SI] 
1933    0B 44 50                  OR          AX,word ptr 0x50[SI] 
1936    0B 44 60                  OR          AX,word ptr 0x60[SI] 
1939    0B 44 70                  OR          AX,word ptr 0x70[SI] 
193C    75 1B                     JNE         L$289 
193E    8B 04                     MOV         AX,word ptr [SI] 
1940    05 40 00                  ADD         AX,0x0040 
1943    B1 07                     MOV         CL,0x07 
1945    D3 F8                     SAR         AX,CL 
1947    05 80 00                  ADD         AX,0x0080 
194A    89 C2                     MOV         DX,AX 
194C    3D FF 00                  CMP         AX,0x00ff 
194F    76 AD                     JBE         L$285 
1951    85 C0                     TEST        AX,AX 
1953    7D A0                     JGE         L$284 
1955    30 C0                     XOR         AL,AL 
1957    EB A7                     JMP         L$286 
1959                          L$289:
1959    8B 44 50                  MOV         AX,word ptr 0x50[SI] 
195C    8B 54 30                  MOV         DX,word ptr 0x30[SI] 
195F    89 C3                     MOV         BX,AX 
1961    29 D3                     SUB         BX,DX 
1963    89 5E E8                  MOV         word ptr -0x18[BP],BX 
1966    89 C7                     MOV         DI,AX 
1968    01 D7                     ADD         DI,DX 
196A    8B 54 10                  MOV         DX,word ptr 0x10[SI] 
196D    8B 44 70                  MOV         AX,word ptr 0x70[SI] 
1970    89 D3                     MOV         BX,DX 
1972    01 C3                     ADD         BX,AX 
1974    89 5E EA                  MOV         word ptr -0x16[BP],BX 
1977    29 C2                     SUB         DX,AX 
1979    89 56 E4                  MOV         word ptr -0x1c[BP],DX 
197C    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
197F    29 D0                     SUB         AX,DX 
1981    99                        CWD         
1982    BB C4 00                  MOV         BX,0x00c4 
1985    31 C9                     XOR         CX,CX 
1987    9A 00 00 00 00            CALL        __I4M 
198C    05 80 00                  ADD         AX,0x0080 
198F    83 D2 00                  ADC         DX,0x0000 
1992    89 46 E0                  MOV         word ptr -0x20[BP],AX 
1995    89 56 E2                  MOV         word ptr -0x1e[BP],DX 
1998    B9 08 00                  MOV         CX,0x0008 
199B                          L$290:
199B    D1 7E E2                  SAR         word ptr -0x1e[BP],0x01 
199E    D1 5E E0                  RCR         word ptr -0x20[BP],0x01 
19A1    E2 F8                     LOOP        L$290 
19A3    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
19A6    99                        CWD         
19A7    BB 15 01                  MOV         BX,0x0115 
19AA    31 C9                     XOR         CX,CX 
19AC    9A 00 00 00 00            CALL        __I4M 
19B1    05 80 00                  ADD         AX,0x0080 
19B4    83 D2 00                  ADC         DX,0x0000 
19B7    B9 08 00                  MOV         CX,0x0008 
19BA                          L$291:
19BA    D1 FA                     SAR         DX,0x01 
19BC    D1 D8                     RCR         AX,0x01 
19BE    E2 FA                     LOOP        L$291 
19C0    2B 46 E0                  SUB         AX,word ptr -0x20[BP] 
19C3    89 46 EE                  MOV         word ptr -0x12[BP],AX 
19C6    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
19C9    99                        CWD         
19CA    BB 9D 02                  MOV         BX,0x029d 
19CD    31 C9                     XOR         CX,CX 
19CF    9A 00 00 00 00            CALL        __I4M 
19D4    05 80 00                  ADD         AX,0x0080 
19D7    83 D2 00                  ADC         DX,0x0000 
19DA    B9 08 00                  MOV         CX,0x0008 
19DD                          L$292:
19DD    D1 FA                     SAR         DX,0x01 
19DF    D1 D8                     RCR         AX,0x01 
19E1    E2 FA                     LOOP        L$292 
19E3    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
19E6    29 C2                     SUB         DX,AX 
19E8    89 56 F2                  MOV         word ptr -0xe[BP],DX 
19EB    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
19EE    29 F8                     SUB         AX,DI 
19F0    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
19F3    01 FA                     ADD         DX,DI 
19F5    89 56 FC                  MOV         word ptr -0x4[BP],DX 
19F8    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
19FB    2B 56 FC                  SUB         DX,word ptr -0x4[BP] 
19FE    89 56 F4                  MOV         word ptr -0xc[BP],DX 
1A01    99                        CWD         
1A02    BB 6A 01                  MOV         BX,0x016a 
1A05    31 C9                     XOR         CX,CX 
1A07    9A 00 00 00 00            CALL        __I4M 
1A0C    05 80 00                  ADD         AX,0x0080 
1A0F    83 D2 00                  ADC         DX,0x0000 
1A12    B9 08 00                  MOV         CX,0x0008 
1A15                          L$293:
1A15    D1 FA                     SAR         DX,0x01 
1A17    D1 D8                     RCR         AX,0x01 
1A19    E2 FA                     LOOP        L$293 
1A1B    89 C7                     MOV         DI,AX 
1A1D    2B 7E F4                  SUB         DI,word ptr -0xc[BP] 
1A20    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1A23    01 F8                     ADD         AX,DI 
1A25    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1A28    8B 14                     MOV         DX,word ptr [SI] 
1A2A    8B 44 40                  MOV         AX,word ptr 0x40[SI] 
1A2D    89 D3                     MOV         BX,DX 
1A2F    01 C3                     ADD         BX,AX 
1A31    89 5E EC                  MOV         word ptr -0x14[BP],BX 
1A34    29 C2                     SUB         DX,AX 
1A36    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
1A39    8B 54 20                  MOV         DX,word ptr 0x20[SI] 
1A3C    8B 44 60                  MOV         AX,word ptr 0x60[SI] 
1A3F    89 D3                     MOV         BX,DX 
1A41    29 C3                     SUB         BX,AX 
1A43    01 C2                     ADD         DX,AX 
1A45    89 56 F0                  MOV         word ptr -0x10[BP],DX 
1A48    89 D8                     MOV         AX,BX 
1A4A    99                        CWD         
1A4B    BB 6A 01                  MOV         BX,0x016a 
1A4E    31 C9                     XOR         CX,CX 
1A50    9A 00 00 00 00            CALL        __I4M 
1A55    05 80 00                  ADD         AX,0x0080 
1A58    83 D2 00                  ADC         DX,0x0000 
1A5B    B9 08 00                  MOV         CX,0x0008 
1A5E                          L$294:
1A5E    D1 FA                     SAR         DX,0x01 
1A60    D1 D8                     RCR         AX,0x01 
1A62    E2 FA                     LOOP        L$294 
1A64    2B 46 F0                  SUB         AX,word ptr -0x10[BP] 
1A67    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
1A6A    03 56 F0                  ADD         DX,word ptr -0x10[BP] 
1A6D    89 56 F8                  MOV         word ptr -0x8[BP],DX 
1A70    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
1A73    2B 56 F0                  SUB         DX,word ptr -0x10[BP] 
1A76    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
1A79    01 C3                     ADD         BX,AX 
1A7B    89 5E F6                  MOV         word ptr -0xa[BP],BX 
1A7E    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
1A81    29 C3                     SUB         BX,AX 
1A83    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1A86    03 46 FC                  ADD         AX,word ptr -0x4[BP] 
1A89    05 40 00                  ADD         AX,0x0040 
1A8C    B1 07                     MOV         CL,0x07 
1A8E    D3 F8                     SAR         AX,CL 
1A90    05 80 00                  ADD         AX,0x0080 
1A93    89 C1                     MOV         CX,AX 
1A95    3D FF 00                  CMP         AX,0x00ff 
1A98    76 11                     JBE         L$296 
1A9A    85 C0                     TEST        AX,AX 
1A9C    7D 04                     JGE         L$295 
1A9E    30 C0                     XOR         AL,AL 
1AA0    EB 0B                     JMP         L$297 
1AA2                          L$295:
1AA2    3D FF 00                  CMP         AX,0x00ff 
1AA5    7E 04                     JLE         L$296 
1AA7    B0 FF                     MOV         AL,0xff 
1AA9    EB 02                     JMP         L$297 
1AAB                          L$296:
1AAB    88 C8                     MOV         AL,CL 
1AAD                          L$297:
1AAD    30 E4                     XOR         AH,AH 
1AAF    89 04                     MOV         word ptr [SI],AX 
1AB1    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1AB4    03 46 F4                  ADD         AX,word ptr -0xc[BP] 
1AB7    05 40 00                  ADD         AX,0x0040 
1ABA    B1 07                     MOV         CL,0x07 
1ABC    D3 F8                     SAR         AX,CL 
1ABE    05 80 00                  ADD         AX,0x0080 
1AC1    89 C1                     MOV         CX,AX 
1AC3    3D FF 00                  CMP         AX,0x00ff 
1AC6    76 11                     JBE         L$299 
1AC8    85 C0                     TEST        AX,AX 
1ACA    7D 04                     JGE         L$298 
1ACC    30 C0                     XOR         AL,AL 
1ACE    EB 0B                     JMP         L$300 
1AD0                          L$298:
1AD0    3D FF 00                  CMP         AX,0x00ff 
1AD3    7E 04                     JLE         L$299 
1AD5    B0 FF                     MOV         AL,0xff 
1AD7    EB 02                     JMP         L$300 
1AD9                          L$299:
1AD9    88 C8                     MOV         AL,CL 
1ADB                          L$300:
1ADB    30 E4                     XOR         AH,AH 
1ADD    89 44 10                  MOV         word ptr 0x10[SI],AX 
1AE0    89 D8                     MOV         AX,BX 
1AE2    01 F8                     ADD         AX,DI 
1AE4    05 40 00                  ADD         AX,0x0040 
1AE7    B1 07                     MOV         CL,0x07 
1AE9    D3 F8                     SAR         AX,CL 
1AEB    05 80 00                  ADD         AX,0x0080 
1AEE    89 C1                     MOV         CX,AX 
1AF0    3D FF 00                  CMP         AX,0x00ff 
1AF3    76 11                     JBE         L$302 
1AF5    85 C0                     TEST        AX,AX 
1AF7    7D 04                     JGE         L$301 
1AF9    30 C0                     XOR         AL,AL 
1AFB    EB 0B                     JMP         L$303 
1AFD                          L$301:
1AFD    3D FF 00                  CMP         AX,0x00ff 
1B00    7E 04                     JLE         L$302 
1B02    B0 FF                     MOV         AL,0xff 
1B04    EB 02                     JMP         L$303 
1B06                          L$302:
1B06    88 C8                     MOV         AL,CL 
1B08                          L$303:
1B08    30 E4                     XOR         AH,AH 
1B0A    89 44 20                  MOV         word ptr 0x20[SI],AX 
1B0D    89 D0                     MOV         AX,DX 
1B0F    2B 46 FA                  SUB         AX,word ptr -0x6[BP] 
1B12    05 40 00                  ADD         AX,0x0040 
1B15    B1 07                     MOV         CL,0x07 
1B17    D3 F8                     SAR         AX,CL 
1B19    05 80 00                  ADD         AX,0x0080 
1B1C    89 C1                     MOV         CX,AX 
1B1E    3D FF 00                  CMP         AX,0x00ff 
1B21    76 11                     JBE         L$305 
1B23    85 C0                     TEST        AX,AX 
1B25    7D 04                     JGE         L$304 
1B27    30 C0                     XOR         AL,AL 
1B29    EB 0B                     JMP         L$306 
1B2B                          L$304:
1B2B    3D FF 00                  CMP         AX,0x00ff 
1B2E    7E 04                     JLE         L$305 
1B30    B0 FF                     MOV         AL,0xff 
1B32    EB 02                     JMP         L$306 
1B34                          L$305:
1B34    88 C8                     MOV         AL,CL 
1B36                          L$306:
1B36    30 E4                     XOR         AH,AH 
1B38    89 44 30                  MOV         word ptr 0x30[SI],AX 
1B3B    89 D0                     MOV         AX,DX 
1B3D    03 46 FA                  ADD         AX,word ptr -0x6[BP] 
1B40    05 40 00                  ADD         AX,0x0040 
1B43    B1 07                     MOV         CL,0x07 
1B45    D3 F8                     SAR         AX,CL 
1B47    05 80 00                  ADD         AX,0x0080 
1B4A    89 C2                     MOV         DX,AX 
1B4C    3D FF 00                  CMP         AX,0x00ff 
1B4F    76 11                     JBE         L$308 
1B51    85 C0                     TEST        AX,AX 
1B53    7D 04                     JGE         L$307 
1B55    30 C0                     XOR         AL,AL 
1B57    EB 0B                     JMP         L$309 
1B59                          L$307:
1B59    3D FF 00                  CMP         AX,0x00ff 
1B5C    7E 04                     JLE         L$308 
1B5E    B0 FF                     MOV         AL,0xff 
1B60    EB 02                     JMP         L$309 
1B62                          L$308:
1B62    88 D0                     MOV         AL,DL 
1B64                          L$309:
1B64    30 E4                     XOR         AH,AH 
1B66    89 44 40                  MOV         word ptr 0x40[SI],AX 
1B69    89 D8                     MOV         AX,BX 
1B6B    29 F8                     SUB         AX,DI 
1B6D    05 40 00                  ADD         AX,0x0040 
1B70    B1 07                     MOV         CL,0x07 
1B72    D3 F8                     SAR         AX,CL 
1B74    05 80 00                  ADD         AX,0x0080 
1B77    89 C2                     MOV         DX,AX 
1B79    3D FF 00                  CMP         AX,0x00ff 
1B7C    76 11                     JBE         L$311 
1B7E    85 C0                     TEST        AX,AX 
1B80    7D 04                     JGE         L$310 
1B82    30 C0                     XOR         AL,AL 
1B84    EB 0B                     JMP         L$312 
1B86                          L$310:
1B86    3D FF 00                  CMP         AX,0x00ff 
1B89    7E 04                     JLE         L$311 
1B8B    B0 FF                     MOV         AL,0xff 
1B8D    EB 02                     JMP         L$312 
1B8F                          L$311:
1B8F    88 D0                     MOV         AL,DL 
1B91                          L$312:
1B91    30 E4                     XOR         AH,AH 
1B93    89 44 50                  MOV         word ptr 0x50[SI],AX 
1B96    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1B99    2B 46 F4                  SUB         AX,word ptr -0xc[BP] 
1B9C    05 40 00                  ADD         AX,0x0040 
1B9F    B1 07                     MOV         CL,0x07 
1BA1    D3 F8                     SAR         AX,CL 
1BA3    05 80 00                  ADD         AX,0x0080 
1BA6    89 C2                     MOV         DX,AX 
1BA8    3D FF 00                  CMP         AX,0x00ff 
1BAB    76 11                     JBE         L$314 
1BAD    85 C0                     TEST        AX,AX 
1BAF    7D 04                     JGE         L$313 
1BB1    30 C0                     XOR         AL,AL 
1BB3    EB 0B                     JMP         L$315 
1BB5                          L$313:
1BB5    3D FF 00                  CMP         AX,0x00ff 
1BB8    7E 04                     JLE         L$314 
1BBA    B0 FF                     MOV         AL,0xff 
1BBC    EB 02                     JMP         L$315 
1BBE                          L$314:
1BBE    88 D0                     MOV         AL,DL 
1BC0                          L$315:
1BC0    30 E4                     XOR         AH,AH 
1BC2    89 44 60                  MOV         word ptr 0x60[SI],AX 
1BC5    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1BC8    2B 46 FC                  SUB         AX,word ptr -0x4[BP] 
1BCB    05 40 00                  ADD         AX,0x0040 
1BCE    B1 07                     MOV         CL,0x07 
1BD0    D3 F8                     SAR         AX,CL 
1BD2    05 80 00                  ADD         AX,0x0080 
1BD5    89 C2                     MOV         DX,AX 
1BD7    3D FF 00                  CMP         AX,0x00ff 
1BDA    76 11                     JBE         L$317 
1BDC    85 C0                     TEST        AX,AX 
1BDE    7D 04                     JGE         L$316 
1BE0    30 C0                     XOR         AL,AL 
1BE2    EB 0B                     JMP         L$318 
1BE4                          L$316:
1BE4    3D FF 00                  CMP         AX,0x00ff 
1BE7    7E 04                     JLE         L$317 
1BE9    B0 FF                     MOV         AL,0xff 
1BEB    EB 02                     JMP         L$318 
1BED                          L$317:
1BED    88 D0                     MOV         AL,DL 
1BEF                          L$318:
1BEF    30 E4                     XOR         AH,AH 
1BF1    E9 22 FD                  JMP         L$287 

Routine Size: 790 bytes,    Routine Base: Jpeg_TEXT + 18DE

1BF4                          void far JpegDecoder::upsampleCb( char unsigned, char unsigned ):
1BF4    56                        PUSH        SI 
1BF5    57                        PUSH        DI 
1BF6    55                        PUSH        BP 
1BF7    89 E5                     MOV         BP,SP 
1BF9    83 EC 0A                  SUB         SP,0x000a 
1BFC    30 FF                     XOR         BH,BH 
1BFE    D1 E3                     SHL         BX,0x01 
1C00    89 C7                     MOV         DI,AX 
1C02    83 C7 28                  ADD         DI,0x0028 
1C05    89 56 F6                  MOV         word ptr -0xa[BP],DX 
1C08    01 DF                     ADD         DI,BX 
1C0A    30 ED                     XOR         CH,CH 
1C0C    89 C3                     MOV         BX,AX 
1C0E    81 C3 A8 01               ADD         BX,0x01a8 
1C12    89 56 F8                  MOV         word ptr -0x8[BP],DX 
1C15    01 CB                     ADD         BX,CX 
1C17    89 C6                     MOV         SI,AX 
1C19    81 C6 A8 02               ADD         SI,0x02a8 
1C1D    8E DA                     MOV         DS,DX 
1C1F    01 CE                     ADD         SI,CX 
1C21    88 6E FC                  MOV         byte ptr -0x4[BP],CH 
1C24    EB 15                     JMP         L$320 
1C26                          L$319:
1C26    83 C7 08                  ADD         DI,0x0008 
1C29    83 C3 08                  ADD         BX,0x0008 
1C2C    83 C6 08                  ADD         SI,0x0008 
1C2F    FE 46 FC                  INC         byte ptr -0x4[BP] 
1C32    80 7E FC 04               CMP         byte ptr -0x4[BP],0x04 
1C36    72 03                     JB          L$320 
1C38    E9 99 F0                  JMP         L$126 
1C3B                          L$320:
1C3B    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
1C3F    E9 35 01                  JMP         L$337 
1C42                          L$321:
1C42    81 FA FF 00               CMP         DX,0x00ff 
1C46    7E 02                     JLE         L$322 
1C48    B2 FF                     MOV         DL,0xff 
1C4A                          L$322:
1C4A    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
1C4D    26 88 17                  MOV         byte ptr ES:[BX],DL 
1C50    26 8A 6F 01               MOV         CH,byte ptr ES:0x1[BX] 
1C54    88 6E FA                  MOV         byte ptr -0x6[BP],CH 
1C57    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
1C5B    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
1C5E    29 C2                     SUB         DX,AX 
1C60    81 FA FF 00               CMP         DX,0x00ff 
1C64    76 10                     JBE         L$324 
1C66    85 D2                     TEST        DX,DX 
1C68    7D 04                     JGE         L$323 
1C6A    30 D2                     XOR         DL,DL 
1C6C    EB 08                     JMP         L$324 
1C6E                          L$323:
1C6E    81 FA FF 00               CMP         DX,0x00ff 
1C72    7E 02                     JLE         L$324 
1C74    B2 FF                     MOV         DL,0xff 
1C76                          L$324:
1C76    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
1C79    26 88 57 01               MOV         byte ptr ES:0x1[BX],DL 
1C7D    26 8A 6F 08               MOV         CH,byte ptr ES:0x8[BX] 
1C81    88 6E FA                  MOV         byte ptr -0x6[BP],CH 
1C84    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
1C88    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
1C8B    29 C2                     SUB         DX,AX 
1C8D    81 FA FF 00               CMP         DX,0x00ff 
1C91    76 10                     JBE         L$326 
1C93    85 D2                     TEST        DX,DX 
1C95    7D 04                     JGE         L$325 
1C97    30 D2                     XOR         DL,DL 
1C99    EB 08                     JMP         L$326 
1C9B                          L$325:
1C9B    81 FA FF 00               CMP         DX,0x00ff 
1C9F    7E 02                     JLE         L$326 
1CA1    B2 FF                     MOV         DL,0xff 
1CA3                          L$326:
1CA3    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
1CA6    26 88 57 08               MOV         byte ptr ES:0x8[BX],DL 
1CAA    26 8A 6F 09               MOV         CH,byte ptr ES:0x9[BX] 
1CAE    88 6E FA                  MOV         byte ptr -0x6[BP],CH 
1CB1    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
1CB5    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
1CB8    29 C2                     SUB         DX,AX 
1CBA    81 FA FF 00               CMP         DX,0x00ff 
1CBE    76 10                     JBE         L$328 
1CC0    85 D2                     TEST        DX,DX 
1CC2    7D 04                     JGE         L$327 
1CC4    30 D2                     XOR         DL,DL 
1CC6    EB 08                     JMP         L$328 
1CC8                          L$327:
1CC8    81 FA FF 00               CMP         DX,0x00ff 
1CCC    7E 02                     JLE         L$328 
1CCE    B2 FF                     MOV         DL,0xff 
1CD0                          L$328:
1CD0    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
1CD3    26 88 57 09               MOV         byte ptr ES:0x9[BX],DL 
1CD7    30 ED                     XOR         CH,CH 
1CD9    89 C8                     MOV         AX,CX 
1CDB    BA C6 00                  MOV         DX,0x00c6 
1CDE    F7 E2                     MUL         DX 
1CE0    88 E0                     MOV         AL,AH 
1CE2    30 E4                     XOR         AH,AH 
1CE4    01 C8                     ADD         AX,CX 
1CE6    2D E3 00                  SUB         AX,0x00e3 
1CE9    8A 14                     MOV         DL,byte ptr [SI] 
1CEB    30 F6                     XOR         DH,DH 
1CED    01 C2                     ADD         DX,AX 
1CEF    81 FA FF 00               CMP         DX,0x00ff 
1CF3    76 10                     JBE         L$330 
1CF5    85 D2                     TEST        DX,DX 
1CF7    7D 04                     JGE         L$329 
1CF9    30 D2                     XOR         DL,DL 
1CFB    EB 08                     JMP         L$330 
1CFD                          L$329:
1CFD    81 FA FF 00               CMP         DX,0x00ff 
1D01    7E 02                     JLE         L$330 
1D03    B2 FF                     MOV         DL,0xff 
1D05                          L$330:
1D05    88 14                     MOV         byte ptr [SI],DL 
1D07    8A 54 01                  MOV         DL,byte ptr 0x1[SI] 
1D0A    30 F6                     XOR         DH,DH 
1D0C    01 C2                     ADD         DX,AX 
1D0E    81 FA FF 00               CMP         DX,0x00ff 
1D12    76 10                     JBE         L$332 
1D14    85 D2                     TEST        DX,DX 
1D16    7D 04                     JGE         L$331 
1D18    30 D2                     XOR         DL,DL 
1D1A    EB 08                     JMP         L$332 
1D1C                          L$331:
1D1C    81 FA FF 00               CMP         DX,0x00ff 
1D20    7E 02                     JLE         L$332 
1D22    B2 FF                     MOV         DL,0xff 
1D24                          L$332:
1D24    88 54 01                  MOV         byte ptr 0x1[SI],DL 
1D27    8A 54 08                  MOV         DL,byte ptr 0x8[SI] 
1D2A    30 F6                     XOR         DH,DH 
1D2C    01 C2                     ADD         DX,AX 
1D2E    81 FA FF 00               CMP         DX,0x00ff 
1D32    76 10                     JBE         L$334 
1D34    85 D2                     TEST        DX,DX 
1D36    7D 04                     JGE         L$333 
1D38    30 D2                     XOR         DL,DL 
1D3A    EB 08                     JMP         L$334 
1D3C                          L$333:
1D3C    81 FA FF 00               CMP         DX,0x00ff 
1D40    7E 02                     JLE         L$334 
1D42    B2 FF                     MOV         DL,0xff 
1D44                          L$334:
1D44    88 54 08                  MOV         byte ptr 0x8[SI],DL 
1D47    8A 54 09                  MOV         DL,byte ptr 0x9[SI] 
1D4A    30 F6                     XOR         DH,DH 
1D4C    01 C2                     ADD         DX,AX 
1D4E    81 FA FF 00               CMP         DX,0x00ff 
1D52    76 10                     JBE         L$336 
1D54    85 D2                     TEST        DX,DX 
1D56    7D 04                     JGE         L$335 
1D58    30 D2                     XOR         DL,DL 
1D5A    EB 08                     JMP         L$336 
1D5C                          L$335:
1D5C    81 FA FF 00               CMP         DX,0x00ff 
1D60    7E 02                     JLE         L$336 
1D62    B2 FF                     MOV         DL,0xff 
1D64                          L$336:
1D64    88 54 09                  MOV         byte ptr 0x9[SI],DL 
1D67    43                        INC         BX 
1D68    43                        INC         BX 
1D69    46                        INC         SI 
1D6A    46                        INC         SI 
1D6B    FE 46 FE                  INC         byte ptr -0x2[BP] 
1D6E    80 7E FE 04               CMP         byte ptr -0x2[BP],0x04 
1D72    72 03                     JB          L$337 
1D74    E9 AF FE                  JMP         L$319 
1D77                          L$337:
1D77    8E 46 F6                  MOV         ES,word ptr -0xa[BP] 
1D7A    26 8A 0D                  MOV         CL,byte ptr ES:[DI] 
1D7D    88 C8                     MOV         AL,CL 
1D7F    30 E4                     XOR         AH,AH 
1D81    BA 58 00                  MOV         DX,0x0058 
1D84    F7 E2                     MUL         DX 
1D86    88 E0                     MOV         AL,AH 
1D88    30 E4                     XOR         AH,AH 
1D8A    47                        INC         DI 
1D8B    47                        INC         DI 
1D8C    2D 2C 00                  SUB         AX,0x002c 
1D8F    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
1D92    26 8A 2F                  MOV         CH,byte ptr ES:[BX] 
1D95    88 6E FA                  MOV         byte ptr -0x6[BP],CH 
1D98    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
1D9C    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
1D9F    29 C2                     SUB         DX,AX 
1DA1    81 FA FF 00               CMP         DX,0x00ff 
1DA5    77 03                     JA          L$339 
1DA7                          L$338:
1DA7    E9 A0 FE                  JMP         L$322 
1DAA                          L$339:
1DAA    85 D2                     TEST        DX,DX 
1DAC    7C 03                     JL          L$340 
1DAE    E9 91 FE                  JMP         L$321 
1DB1                          L$340:
1DB1    30 D2                     XOR         DL,DL 
1DB3    EB F2                     JMP         L$338 

Routine Size: 449 bytes,    Routine Base: Jpeg_TEXT + 1BF4

1DB5                          void far JpegDecoder::upsampleCbH( char unsigned, char unsigned ):
1DB5    56                        PUSH        SI 
1DB6    57                        PUSH        DI 
1DB7    55                        PUSH        BP 
1DB8    89 E5                     MOV         BP,SP 
1DBA    83 EC 08                  SUB         SP,0x0008 
1DBD    30 FF                     XOR         BH,BH 
1DBF    D1 E3                     SHL         BX,0x01 
1DC1    89 C7                     MOV         DI,AX 
1DC3    83 C7 28                  ADD         DI,0x0028 
1DC6    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1DC9    01 DF                     ADD         DI,BX 
1DCB    30 ED                     XOR         CH,CH 
1DCD    89 C3                     MOV         BX,AX 
1DCF    81 C3 A8 01               ADD         BX,0x01a8 
1DD3    89 56 F8                  MOV         word ptr -0x8[BP],DX 
1DD6    01 CB                     ADD         BX,CX 
1DD8    89 C6                     MOV         SI,AX 
1DDA    81 C6 A8 02               ADD         SI,0x02a8 
1DDE    8E DA                     MOV         DS,DX 
1DE0    01 CE                     ADD         SI,CX 
1DE2    88 6E FE                  MOV         byte ptr -0x2[BP],CH 
1DE5    EB 0F                     JMP         L$342 
1DE7                          L$341:
1DE7    83 C7 08                  ADD         DI,0x0008 
1DEA    FE 46 FE                  INC         byte ptr -0x2[BP] 
1DED    80 7E FE 08               CMP         byte ptr -0x2[BP],0x08 
1DF1    72 03                     JB          L$342 
1DF3    E9 DE EE                  JMP         L$126 
1DF6                          L$342:
1DF6    C6 46 FC 00               MOV         byte ptr -0x4[BP],0x00 
1DFA    E9 8D 00                  JMP         L$351 
1DFD                          L$343:
1DFD    3D FF 00                  CMP         AX,0x00ff 
1E00    7E 02                     JLE         L$344 
1E02    B0 FF                     MOV         AL,0xff 
1E04                          L$344:
1E04    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
1E07    26 88 07                  MOV         byte ptr ES:[BX],AL 
1E0A    26 8A 47 01               MOV         AL,byte ptr ES:0x1[BX] 
1E0E    30 E4                     XOR         AH,AH 
1E10    29 D0                     SUB         AX,DX 
1E12    3D FF 00                  CMP         AX,0x00ff 
1E15    76 0F                     JBE         L$346 
1E17    85 C0                     TEST        AX,AX 
1E19    7D 04                     JGE         L$345 
1E1B    30 C0                     XOR         AL,AL 
1E1D    EB 07                     JMP         L$346 
1E1F                          L$345:
1E1F    3D FF 00                  CMP         AX,0x00ff 
1E22    7E 02                     JLE         L$346 
1E24    B0 FF                     MOV         AL,0xff 
1E26                          L$346:
1E26    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
1E29    26 88 47 01               MOV         byte ptr ES:0x1[BX],AL 
1E2D    30 ED                     XOR         CH,CH 
1E2F    89 C8                     MOV         AX,CX 
1E31    BA C6 00                  MOV         DX,0x00c6 
1E34    F7 E2                     MUL         DX 
1E36    88 E0                     MOV         AL,AH 
1E38    30 E4                     XOR         AH,AH 
1E3A    89 C2                     MOV         DX,AX 
1E3C    01 CA                     ADD         DX,CX 
1E3E    81 EA E3 00               SUB         DX,0x00e3 
1E42    8A 04                     MOV         AL,byte ptr [SI] 
1E44    01 D0                     ADD         AX,DX 
1E46    3D FF 00                  CMP         AX,0x00ff 
1E49    76 0F                     JBE         L$348 
1E4B    85 C0                     TEST        AX,AX 
1E4D    7D 04                     JGE         L$347 
1E4F    30 C0                     XOR         AL,AL 
1E51    EB 07                     JMP         L$348 
1E53                          L$347:
1E53    3D FF 00                  CMP         AX,0x00ff 
1E56    7E 02                     JLE         L$348 
1E58    B0 FF                     MOV         AL,0xff 
1E5A                          L$348:
1E5A    88 04                     MOV         byte ptr [SI],AL 
1E5C    8A 44 01                  MOV         AL,byte ptr 0x1[SI] 
1E5F    30 E4                     XOR         AH,AH 
1E61    01 D0                     ADD         AX,DX 
1E63    3D FF 00                  CMP         AX,0x00ff 
1E66    76 0F                     JBE         L$350 
1E68    85 C0                     TEST        AX,AX 
1E6A    7D 04                     JGE         L$349 
1E6C    30 C0                     XOR         AL,AL 
1E6E    EB 07                     JMP         L$350 
1E70                          L$349:
1E70    3D FF 00                  CMP         AX,0x00ff 
1E73    7E 02                     JLE         L$350 
1E75    B0 FF                     MOV         AL,0xff 
1E77                          L$350:
1E77    88 44 01                  MOV         byte ptr 0x1[SI],AL 
1E7A    43                        INC         BX 
1E7B    43                        INC         BX 
1E7C    46                        INC         SI 
1E7D    46                        INC         SI 
1E7E    FE 46 FC                  INC         byte ptr -0x4[BP] 
1E81    80 7E FC 04               CMP         byte ptr -0x4[BP],0x04 
1E85    72 03                     JB          L$351 
1E87    E9 5D FF                  JMP         L$341 
1E8A                          L$351:
1E8A    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1E8D    26 8A 0D                  MOV         CL,byte ptr ES:[DI] 
1E90    88 C8                     MOV         AL,CL 
1E92    30 E4                     XOR         AH,AH 
1E94    BA 58 00                  MOV         DX,0x0058 
1E97    F7 E2                     MUL         DX 
1E99    88 E2                     MOV         DL,AH 
1E9B    30 F6                     XOR         DH,DH 
1E9D    47                        INC         DI 
1E9E    47                        INC         DI 
1E9F    83 EA 2C                  SUB         DX,0x002c 
1EA2    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
1EA5    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
1EA8    30 E4                     XOR         AH,AH 
1EAA    29 D0                     SUB         AX,DX 
1EAC    3D FF 00                  CMP         AX,0x00ff 
1EAF    77 03                     JA          L$353 
1EB1                          L$352:
1EB1    E9 50 FF                  JMP         L$344 
1EB4                          L$353:
1EB4    85 C0                     TEST        AX,AX 
1EB6    7C 03                     JL          L$354 
1EB8    E9 42 FF                  JMP         L$343 
1EBB                          L$354:
1EBB    30 C0                     XOR         AL,AL 
1EBD    EB F2                     JMP         L$352 

Routine Size: 266 bytes,    Routine Base: Jpeg_TEXT + 1DB5

1EBF                          void far JpegDecoder::upsampleCbV( char unsigned, char unsigned ):
1EBF    56                        PUSH        SI 
1EC0    57                        PUSH        DI 
1EC1    55                        PUSH        BP 
1EC2    89 E5                     MOV         BP,SP 
1EC4    83 EC 08                  SUB         SP,0x0008 
1EC7    30 FF                     XOR         BH,BH 
1EC9    D1 E3                     SHL         BX,0x01 
1ECB    89 C7                     MOV         DI,AX 
1ECD    83 C7 28                  ADD         DI,0x0028 
1ED0    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1ED3    01 DF                     ADD         DI,BX 
1ED5    30 ED                     XOR         CH,CH 
1ED7    89 C3                     MOV         BX,AX 
1ED9    81 C3 A8 01               ADD         BX,0x01a8 
1EDD    89 56 F8                  MOV         word ptr -0x8[BP],DX 
1EE0    01 CB                     ADD         BX,CX 
1EE2    89 C6                     MOV         SI,AX 
1EE4    81 C6 A8 02               ADD         SI,0x02a8 
1EE8    8E DA                     MOV         DS,DX 
1EEA    01 CE                     ADD         SI,CX 
1EEC    88 6E FE                  MOV         byte ptr -0x2[BP],CH 
1EEF    EB 12                     JMP         L$356 
1EF1                          L$355:
1EF1    83 C3 08                  ADD         BX,0x0008 
1EF4    83 C6 08                  ADD         SI,0x0008 
1EF7    FE 46 FE                  INC         byte ptr -0x2[BP] 
1EFA    80 7E FE 04               CMP         byte ptr -0x2[BP],0x04 
1EFE    72 03                     JB          L$356 
1F00    E9 D1 ED                  JMP         L$126 
1F03                          L$356:
1F03    C6 46 FC 00               MOV         byte ptr -0x4[BP],0x00 
1F07    E9 8B 00                  JMP         L$365 
1F0A                          L$357:
1F0A    3D FF 00                  CMP         AX,0x00ff 
1F0D    7E 02                     JLE         L$358 
1F0F    B0 FF                     MOV         AL,0xff 
1F11                          L$358:
1F11    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
1F14    26 88 07                  MOV         byte ptr ES:[BX],AL 
1F17    26 8A 47 08               MOV         AL,byte ptr ES:0x8[BX] 
1F1B    30 E4                     XOR         AH,AH 
1F1D    29 D0                     SUB         AX,DX 
1F1F    3D FF 00                  CMP         AX,0x00ff 
1F22    76 0F                     JBE         L$360 
1F24    85 C0                     TEST        AX,AX 
1F26    7D 04                     JGE         L$359 
1F28    30 C0                     XOR         AL,AL 
1F2A    EB 07                     JMP         L$360 
1F2C                          L$359:
1F2C    3D FF 00                  CMP         AX,0x00ff 
1F2F    7E 02                     JLE         L$360 
1F31    B0 FF                     MOV         AL,0xff 
1F33                          L$360:
1F33    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
1F36    26 88 47 08               MOV         byte ptr ES:0x8[BX],AL 
1F3A    30 ED                     XOR         CH,CH 
1F3C    89 C8                     MOV         AX,CX 
1F3E    BA C6 00                  MOV         DX,0x00c6 
1F41    F7 E2                     MUL         DX 
1F43    88 E0                     MOV         AL,AH 
1F45    30 E4                     XOR         AH,AH 
1F47    89 C2                     MOV         DX,AX 
1F49    01 CA                     ADD         DX,CX 
1F4B    81 EA E3 00               SUB         DX,0x00e3 
1F4F    8A 04                     MOV         AL,byte ptr [SI] 
1F51    01 D0                     ADD         AX,DX 
1F53    3D FF 00                  CMP         AX,0x00ff 
1F56    76 0F                     JBE         L$362 
1F58    85 C0                     TEST        AX,AX 
1F5A    7D 04                     JGE         L$361 
1F5C    30 C0                     XOR         AL,AL 
1F5E    EB 07                     JMP         L$362 
1F60                          L$361:
1F60    3D FF 00                  CMP         AX,0x00ff 
1F63    7E 02                     JLE         L$362 
1F65    B0 FF                     MOV         AL,0xff 
1F67                          L$362:
1F67    88 04                     MOV         byte ptr [SI],AL 
1F69    8A 44 08                  MOV         AL,byte ptr 0x8[SI] 
1F6C    30 E4                     XOR         AH,AH 
1F6E    01 D0                     ADD         AX,DX 
1F70    3D FF 00                  CMP         AX,0x00ff 
1F73    76 0F                     JBE         L$364 
1F75    85 C0                     TEST        AX,AX 
1F77    7D 04                     JGE         L$363 
1F79    30 C0                     XOR         AL,AL 
1F7B    EB 07                     JMP         L$364 
1F7D                          L$363:
1F7D    3D FF 00                  CMP         AX,0x00ff 
1F80    7E 02                     JLE         L$364 
1F82    B0 FF                     MOV         AL,0xff 
1F84                          L$364:
1F84    88 44 08                  MOV         byte ptr 0x8[SI],AL 
1F87    43                        INC         BX 
1F88    46                        INC         SI 
1F89    FE 46 FC                  INC         byte ptr -0x4[BP] 
1F8C    80 7E FC 08               CMP         byte ptr -0x4[BP],0x08 
1F90    72 03                     JB          L$365 
1F92    E9 5C FF                  JMP         L$355 
1F95                          L$365:
1F95    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1F98    26 8A 0D                  MOV         CL,byte ptr ES:[DI] 
1F9B    88 C8                     MOV         AL,CL 
1F9D    30 E4                     XOR         AH,AH 
1F9F    BA 58 00                  MOV         DX,0x0058 
1FA2    F7 E2                     MUL         DX 
1FA4    88 E2                     MOV         DL,AH 
1FA6    30 F6                     XOR         DH,DH 
1FA8    47                        INC         DI 
1FA9    47                        INC         DI 
1FAA    83 EA 2C                  SUB         DX,0x002c 
1FAD    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
1FB0    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
1FB3    30 E4                     XOR         AH,AH 
1FB5    29 D0                     SUB         AX,DX 
1FB7    3D FF 00                  CMP         AX,0x00ff 
1FBA    77 03                     JA          L$367 
1FBC                          L$366:
1FBC    E9 52 FF                  JMP         L$358 
1FBF                          L$367:
1FBF    85 C0                     TEST        AX,AX 
1FC1    7C 03                     JL          L$368 
1FC3    E9 44 FF                  JMP         L$357 
1FC6                          L$368:
1FC6    30 C0                     XOR         AL,AL 
1FC8    EB F2                     JMP         L$366 

Routine Size: 267 bytes,    Routine Base: Jpeg_TEXT + 1EBF

1FCA                          void far JpegDecoder::upsampleCr( char unsigned, char unsigned ):
1FCA    56                        PUSH        SI 
1FCB    57                        PUSH        DI 
1FCC    55                        PUSH        BP 
1FCD    89 E5                     MOV         BP,SP 
1FCF    83 EC 0A                  SUB         SP,0x000a 
1FD2    30 FF                     XOR         BH,BH 
1FD4    D1 E3                     SHL         BX,0x01 
1FD6    89 C7                     MOV         DI,AX 
1FD8    83 C7 28                  ADD         DI,0x0028 
1FDB    89 56 F6                  MOV         word ptr -0xa[BP],DX 
1FDE    01 DF                     ADD         DI,BX 
1FE0    30 ED                     XOR         CH,CH 
1FE2    89 C3                     MOV         BX,AX 
1FE4    81 C3 A8 00               ADD         BX,0x00a8 
1FE8    89 56 F8                  MOV         word ptr -0x8[BP],DX 
1FEB    01 CB                     ADD         BX,CX 
1FED    89 C6                     MOV         SI,AX 
1FEF    81 C6 A8 01               ADD         SI,0x01a8 
1FF3    8E DA                     MOV         DS,DX 
1FF5    01 CE                     ADD         SI,CX 
1FF7    88 6E FA                  MOV         byte ptr -0x6[BP],CH 
1FFA    EB 15                     JMP         L$370 
1FFC                          L$369:
1FFC    83 C7 08                  ADD         DI,0x0008 
1FFF    83 C3 08                  ADD         BX,0x0008 
2002    83 C6 08                  ADD         SI,0x0008 
2005    FE 46 FA                  INC         byte ptr -0x6[BP] 
2008    80 7E FA 04               CMP         byte ptr -0x6[BP],0x04 
200C    72 03                     JB          L$370 
200E    E9 C3 EC                  JMP         L$126 
2011                          L$370:
2011    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
2015    E9 1C 01                  JMP         L$387 
2018                          L$371:
2018    81 FA FF 00               CMP         DX,0x00ff 
201C    7E 02                     JLE         L$372 
201E    B2 FF                     MOV         DL,0xff 
2020                          L$372:
2020    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
2023    26 88 17                  MOV         byte ptr ES:[BX],DL 
2026    26 8A 57 01               MOV         DL,byte ptr ES:0x1[BX] 
202A    30 F6                     XOR         DH,DH 
202C    01 C2                     ADD         DX,AX 
202E    81 FA FF 00               CMP         DX,0x00ff 
2032    76 10                     JBE         L$374 
2034    85 D2                     TEST        DX,DX 
2036    7D 04                     JGE         L$373 
2038    30 D2                     XOR         DL,DL 
203A    EB 08                     JMP         L$374 
203C                          L$373:
203C    81 FA FF 00               CMP         DX,0x00ff 
2040    7E 02                     JLE         L$374 
2042    B2 FF                     MOV         DL,0xff 
2044                          L$374:
2044    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
2047    26 88 57 01               MOV         byte ptr ES:0x1[BX],DL 
204B    26 8A 57 08               MOV         DL,byte ptr ES:0x8[BX] 
204F    30 F6                     XOR         DH,DH 
2051    01 C2                     ADD         DX,AX 
2053    81 FA FF 00               CMP         DX,0x00ff 
2057    76 10                     JBE         L$376 
2059    85 D2                     TEST        DX,DX 
205B    7D 04                     JGE         L$375 
205D    30 D2                     XOR         DL,DL 
205F    EB 08                     JMP         L$376 
2061                          L$375:
2061    81 FA FF 00               CMP         DX,0x00ff 
2065    7E 02                     JLE         L$376 
2067    B2 FF                     MOV         DL,0xff 
2069                          L$376:
2069    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
206C    26 88 57 08               MOV         byte ptr ES:0x8[BX],DL 
2070    26 8A 57 09               MOV         DL,byte ptr ES:0x9[BX] 
2074    30 F6                     XOR         DH,DH 
2076    01 C2                     ADD         DX,AX 
2078    81 FA FF 00               CMP         DX,0x00ff 
207C    76 10                     JBE         L$378 
207E    85 D2                     TEST        DX,DX 
2080    7D 04                     JGE         L$377 
2082    30 D2                     XOR         DL,DL 
2084    EB 08                     JMP         L$378 
2086                          L$377:
2086    81 FA FF 00               CMP         DX,0x00ff 
208A    7E 02                     JLE         L$378 
208C    B2 FF                     MOV         DL,0xff 
208E                          L$378:
208E    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
2091    26 88 57 09               MOV         byte ptr ES:0x9[BX],DL 
2095    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
2098    30 E4                     XOR         AH,AH 
209A    BA B7 00                  MOV         DX,0x00b7 
209D    F7 E2                     MUL         DX 
209F    88 E0                     MOV         AL,AH 
20A1    30 E4                     XOR         AH,AH 
20A3    2D 5B 00                  SUB         AX,0x005b 
20A6    8A 14                     MOV         DL,byte ptr [SI] 
20A8    30 F6                     XOR         DH,DH 
20AA    29 C2                     SUB         DX,AX 
20AC    81 FA FF 00               CMP         DX,0x00ff 
20B0    76 10                     JBE         L$380 
20B2    85 D2                     TEST        DX,DX 
20B4    7D 04                     JGE         L$379 
20B6    30 D2                     XOR         DL,DL 
20B8    EB 08                     JMP         L$380 
20BA                          L$379:
20BA    81 FA FF 00               CMP         DX,0x00ff 
20BE    7E 02                     JLE         L$380 
20C0    B2 FF                     MOV         DL,0xff 
20C2                          L$380:
20C2    88 14                     MOV         byte ptr [SI],DL 
20C4    8A 54 01                  MOV         DL,byte ptr 0x1[SI] 
20C7    30 F6                     XOR         DH,DH 
20C9    29 C2                     SUB         DX,AX 
20CB    81 FA FF 00               CMP         DX,0x00ff 
20CF    76 10                     JBE         L$382 
20D1    85 D2                     TEST        DX,DX 
20D3    7D 04                     JGE         L$381 
20D5    30 D2                     XOR         DL,DL 
20D7    EB 08                     JMP         L$382 
20D9                          L$381:
20D9    81 FA FF 00               CMP         DX,0x00ff 
20DD    7E 02                     JLE         L$382 
20DF    B2 FF                     MOV         DL,0xff 
20E1                          L$382:
20E1    88 54 01                  MOV         byte ptr 0x1[SI],DL 
20E4    8A 54 08                  MOV         DL,byte ptr 0x8[SI] 
20E7    30 F6                     XOR         DH,DH 
20E9    29 C2                     SUB         DX,AX 
20EB    81 FA FF 00               CMP         DX,0x00ff 
20EF    76 10                     JBE         L$384 
20F1    85 D2                     TEST        DX,DX 
20F3    7D 04                     JGE         L$383 
20F5    30 D2                     XOR         DL,DL 
20F7    EB 08                     JMP         L$384 
20F9                          L$383:
20F9    81 FA FF 00               CMP         DX,0x00ff 
20FD    7E 02                     JLE         L$384 
20FF    B2 FF                     MOV         DL,0xff 
2101                          L$384:
2101    88 54 08                  MOV         byte ptr 0x8[SI],DL 
2104    8A 54 09                  MOV         DL,byte ptr 0x9[SI] 
2107    30 F6                     XOR         DH,DH 
2109    29 C2                     SUB         DX,AX 
210B    81 FA FF 00               CMP         DX,0x00ff 
210F    76 10                     JBE         L$386 
2111    85 D2                     TEST        DX,DX 
2113    7D 04                     JGE         L$385 
2115    30 D2                     XOR         DL,DL 
2117    EB 08                     JMP         L$386 
2119                          L$385:
2119    81 FA FF 00               CMP         DX,0x00ff 
211D    7E 02                     JLE         L$386 
211F    B2 FF                     MOV         DL,0xff 
2121                          L$386:
2121    88 54 09                  MOV         byte ptr 0x9[SI],DL 
2124    43                        INC         BX 
2125    43                        INC         BX 
2126    46                        INC         SI 
2127    46                        INC         SI 
2128    FE 46 FE                  INC         byte ptr -0x2[BP] 
212B    80 7E FE 04               CMP         byte ptr -0x2[BP],0x04 
212F    72 03                     JB          L$387 
2131    E9 C8 FE                  JMP         L$369 
2134                          L$387:
2134    8E 46 F6                  MOV         ES,word ptr -0xa[BP] 
2137    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
213A    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
213D    88 C1                     MOV         CL,AL 
213F    30 ED                     XOR         CH,CH 
2141    89 C8                     MOV         AX,CX 
2143    BA 67 00                  MOV         DX,0x0067 
2146    F7 E2                     MUL         DX 
2148    88 E0                     MOV         AL,AH 
214A    30 E4                     XOR         AH,AH 
214C    47                        INC         DI 
214D    47                        INC         DI 
214E    01 C8                     ADD         AX,CX 
2150    2D B3 00                  SUB         AX,0x00b3 
2153    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
2156    26 8A 17                  MOV         DL,byte ptr ES:[BX] 
2159    30 F6                     XOR         DH,DH 
215B    01 C2                     ADD         DX,AX 
215D    81 FA FF 00               CMP         DX,0x00ff 
2161    77 03                     JA          L$389 
2163                          L$388:
2163    E9 BA FE                  JMP         L$372 
2166                          L$389:
2166    85 D2                     TEST        DX,DX 
2168    7C 03                     JL          L$390 
216A    E9 AB FE                  JMP         L$371 
216D                          L$390:
216D    30 D2                     XOR         DL,DL 
216F    EB F2                     JMP         L$388 

Routine Size: 423 bytes,    Routine Base: Jpeg_TEXT + 1FCA

2171                          void far JpegDecoder::upsampleCrH( char unsigned, char unsigned ):
2171    56                        PUSH        SI 
2172    57                        PUSH        DI 
2173    55                        PUSH        BP 
2174    89 E5                     MOV         BP,SP 
2176    83 EC 0A                  SUB         SP,0x000a 
2179    30 FF                     XOR         BH,BH 
217B    D1 E3                     SHL         BX,0x01 
217D    89 C7                     MOV         DI,AX 
217F    83 C7 28                  ADD         DI,0x0028 
2182    89 56 F8                  MOV         word ptr -0x8[BP],DX 
2185    01 DF                     ADD         DI,BX 
2187    30 ED                     XOR         CH,CH 
2189    89 C3                     MOV         BX,AX 
218B    81 C3 A8 00               ADD         BX,0x00a8 
218F    8E DA                     MOV         DS,DX 
2191    01 CB                     ADD         BX,CX 
2193    89 C6                     MOV         SI,AX 
2195    81 C6 A8 01               ADD         SI,0x01a8 
2199    89 56 F6                  MOV         word ptr -0xa[BP],DX 
219C    01 CE                     ADD         SI,CX 
219E    88 6E FC                  MOV         byte ptr -0x4[BP],CH 
21A1    EB 0F                     JMP         L$392 
21A3                          L$391:
21A3    83 C7 08                  ADD         DI,0x0008 
21A6    FE 46 FC                  INC         byte ptr -0x4[BP] 
21A9    80 7E FC 08               CMP         byte ptr -0x4[BP],0x08 
21AD    72 03                     JB          L$392 
21AF    E9 22 EB                  JMP         L$126 
21B2                          L$392:
21B2    C6 46 FA 00               MOV         byte ptr -0x6[BP],0x00 
21B6    E9 8F 00                  JMP         L$401 
21B9                          L$393:
21B9    3D FF 00                  CMP         AX,0x00ff 
21BC    7E 02                     JLE         L$394 
21BE    B0 FF                     MOV         AL,0xff 
21C0                          L$394:
21C0    88 07                     MOV         byte ptr [BX],AL 
21C2    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
21C5    30 E4                     XOR         AH,AH 
21C7    01 C8                     ADD         AX,CX 
21C9    3D FF 00                  CMP         AX,0x00ff 
21CC    76 0F                     JBE         L$396 
21CE    85 C0                     TEST        AX,AX 
21D0    7D 04                     JGE         L$395 
21D2    30 C0                     XOR         AL,AL 
21D4    EB 07                     JMP         L$396 
21D6                          L$395:
21D6    3D FF 00                  CMP         AX,0x00ff 
21D9    7E 02                     JLE         L$396 
21DB    B0 FF                     MOV         AL,0xff 
21DD                          L$396:
21DD    88 47 01                  MOV         byte ptr 0x1[BX],AL 
21E0    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
21E3    30 E4                     XOR         AH,AH 
21E5    BA B7 00                  MOV         DX,0x00b7 
21E8    F7 E2                     MUL         DX 
21EA    88 E2                     MOV         DL,AH 
21EC    30 F6                     XOR         DH,DH 
21EE    83 EA 5B                  SUB         DX,0x005b 
21F1    8E 46 F6                  MOV         ES,word ptr -0xa[BP] 
21F4    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
21F7    30 E4                     XOR         AH,AH 
21F9    29 D0                     SUB         AX,DX 
21FB    3D FF 00                  CMP         AX,0x00ff 
21FE    76 0F                     JBE         L$398 
2200    85 C0                     TEST        AX,AX 
2202    7D 04                     JGE         L$397 
2204    30 C0                     XOR         AL,AL 
2206    EB 07                     JMP         L$398 
2208                          L$397:
2208    3D FF 00                  CMP         AX,0x00ff 
220B    7E 02                     JLE         L$398 
220D    B0 FF                     MOV         AL,0xff 
220F                          L$398:
220F    8E 46 F6                  MOV         ES,word ptr -0xa[BP] 
2212    26 88 04                  MOV         byte ptr ES:[SI],AL 
2215    26 8A 44 01               MOV         AL,byte ptr ES:0x1[SI] 
2219    30 E4                     XOR         AH,AH 
221B    29 D0                     SUB         AX,DX 
221D    3D FF 00                  CMP         AX,0x00ff 
2220    76 0F                     JBE         L$400 
2222    85 C0                     TEST        AX,AX 
2224    7D 04                     JGE         L$399 
2226    30 C0                     XOR         AL,AL 
2228    EB 07                     JMP         L$400 
222A                          L$399:
222A    3D FF 00                  CMP         AX,0x00ff 
222D    7E 02                     JLE         L$400 
222F    B0 FF                     MOV         AL,0xff 
2231                          L$400:
2231    8E 46 F6                  MOV         ES,word ptr -0xa[BP] 
2234    26 88 44 01               MOV         byte ptr ES:0x1[SI],AL 
2238    43                        INC         BX 
2239    43                        INC         BX 
223A    46                        INC         SI 
223B    46                        INC         SI 
223C    FE 46 FA                  INC         byte ptr -0x6[BP] 
223F    80 7E FA 04               CMP         byte ptr -0x6[BP],0x04 
2243    72 03                     JB          L$401 
2245    E9 5B FF                  JMP         L$391 
2248                          L$401:
2248    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
224B    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
224E    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
2251    88 C1                     MOV         CL,AL 
2253    30 ED                     XOR         CH,CH 
2255    89 C8                     MOV         AX,CX 
2257    BA 67 00                  MOV         DX,0x0067 
225A    F7 E2                     MUL         DX 
225C    88 E0                     MOV         AL,AH 
225E    30 E4                     XOR         AH,AH 
2260    47                        INC         DI 
2261    47                        INC         DI 
2262    01 C1                     ADD         CX,AX 
2264    81 E9 B3 00               SUB         CX,0x00b3 
2268    8A 07                     MOV         AL,byte ptr [BX] 
226A    01 C8                     ADD         AX,CX 
226C    3D FF 00                  CMP         AX,0x00ff 
226F    77 03                     JA          L$403 
2271                          L$402:
2271    E9 4C FF                  JMP         L$394 
2274                          L$403:
2274    85 C0                     TEST        AX,AX 
2276    7C 03                     JL          L$404 
2278    E9 3E FF                  JMP         L$393 
227B                          L$404:
227B    30 C0                     XOR         AL,AL 
227D    EB F2                     JMP         L$402 

Routine Size: 270 bytes,    Routine Base: Jpeg_TEXT + 2171

227F                          void far JpegDecoder::upsampleCrV( char unsigned, char unsigned ):
227F    56                        PUSH        SI 
2280    57                        PUSH        DI 
2281    55                        PUSH        BP 
2282    89 E5                     MOV         BP,SP 
2284    83 EC 0A                  SUB         SP,0x000a 
2287    30 FF                     XOR         BH,BH 
2289    D1 E3                     SHL         BX,0x01 
228B    89 C7                     MOV         DI,AX 
228D    83 C7 28                  ADD         DI,0x0028 
2290    89 56 F8                  MOV         word ptr -0x8[BP],DX 
2293    01 DF                     ADD         DI,BX 
2295    30 ED                     XOR         CH,CH 
2297    89 C3                     MOV         BX,AX 
2299    81 C3 A8 00               ADD         BX,0x00a8 
229D    89 56 F6                  MOV         word ptr -0xa[BP],DX 
22A0    01 CB                     ADD         BX,CX 
22A2    89 C6                     MOV         SI,AX 
22A4    81 C6 A8 01               ADD         SI,0x01a8 
22A8    8E DA                     MOV         DS,DX 
22AA    01 CE                     ADD         SI,CX 
22AC    88 6E FA                  MOV         byte ptr -0x6[BP],CH 
22AF    EB 12                     JMP         L$406 
22B1                          L$405:
22B1    83 C3 08                  ADD         BX,0x0008 
22B4    83 C6 08                  ADD         SI,0x0008 
22B7    FE 46 FA                  INC         byte ptr -0x6[BP] 
22BA    80 7E FA 04               CMP         byte ptr -0x6[BP],0x04 
22BE    72 03                     JB          L$406 
22C0    E9 11 EA                  JMP         L$126 
22C3                          L$406:
22C3    C6 46 FC 00               MOV         byte ptr -0x4[BP],0x00 
22C7    E9 89 00                  JMP         L$415 
22CA                          L$407:
22CA    3D FF 00                  CMP         AX,0x00ff 
22CD    7E 02                     JLE         L$408 
22CF    B0 FF                     MOV         AL,0xff 
22D1                          L$408:
22D1    8E 46 F6                  MOV         ES,word ptr -0xa[BP] 
22D4    26 88 07                  MOV         byte ptr ES:[BX],AL 
22D7    26 8A 47 08               MOV         AL,byte ptr ES:0x8[BX] 
22DB    30 E4                     XOR         AH,AH 
22DD    01 D0                     ADD         AX,DX 
22DF    3D FF 00                  CMP         AX,0x00ff 
22E2    76 0F                     JBE         L$410 
22E4    85 C0                     TEST        AX,AX 
22E6    7D 04                     JGE         L$409 
22E8    30 C0                     XOR         AL,AL 
22EA    EB 07                     JMP         L$410 
22EC                          L$409:
22EC    3D FF 00                  CMP         AX,0x00ff 
22EF    7E 02                     JLE         L$410 
22F1    B0 FF                     MOV         AL,0xff 
22F3                          L$410:
22F3    8E 46 F6                  MOV         ES,word ptr -0xa[BP] 
22F6    26 88 47 08               MOV         byte ptr ES:0x8[BX],AL 
22FA    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
22FD    30 E4                     XOR         AH,AH 
22FF    BA B7 00                  MOV         DX,0x00b7 
2302    F7 E2                     MUL         DX 
2304    88 E2                     MOV         DL,AH 
2306    30 F6                     XOR         DH,DH 
2308    83 EA 5B                  SUB         DX,0x005b 
230B    8A 04                     MOV         AL,byte ptr [SI] 
230D    30 E4                     XOR         AH,AH 
230F    29 D0                     SUB         AX,DX 
2311    3D FF 00                  CMP         AX,0x00ff 
2314    76 0F                     JBE         L$412 
2316    85 C0                     TEST        AX,AX 
2318    7D 04                     JGE         L$411 
231A    30 C0                     XOR         AL,AL 
231C    EB 07                     JMP         L$412 
231E                          L$411:
231E    3D FF 00                  CMP         AX,0x00ff 
2321    7E 02                     JLE         L$412 
2323    B0 FF                     MOV         AL,0xff 
2325                          L$412:
2325    88 04                     MOV         byte ptr [SI],AL 
2327    8A 44 08                  MOV         AL,byte ptr 0x8[SI] 
232A    30 E4                     XOR         AH,AH 
232C    29 D0                     SUB         AX,DX 
232E    3D FF 00                  CMP         AX,0x00ff 
2331    76 0F                     JBE         L$414 
2333    85 C0                     TEST        AX,AX 
2335    7D 04                     JGE         L$413 
2337    30 C0                     XOR         AL,AL 
2339    EB 07                     JMP         L$414 
233B                          L$413:
233B    3D FF 00                  CMP         AX,0x00ff 
233E    7E 02                     JLE         L$414 
2340    B0 FF                     MOV         AL,0xff 
2342                          L$414:
2342    88 44 08                  MOV         byte ptr 0x8[SI],AL 
2345    43                        INC         BX 
2346    46                        INC         SI 
2347    FE 46 FC                  INC         byte ptr -0x4[BP] 
234A    80 7E FC 08               CMP         byte ptr -0x4[BP],0x08 
234E    72 03                     JB          L$415 
2350    E9 5E FF                  JMP         L$405 
2353                          L$415:
2353    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
2356    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
2359    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
235C    88 C1                     MOV         CL,AL 
235E    30 ED                     XOR         CH,CH 
2360    89 C8                     MOV         AX,CX 
2362    BA 67 00                  MOV         DX,0x0067 
2365    F7 E2                     MUL         DX 
2367    88 E0                     MOV         AL,AH 
2369    30 E4                     XOR         AH,AH 
236B    47                        INC         DI 
236C    47                        INC         DI 
236D    89 C2                     MOV         DX,AX 
236F    01 CA                     ADD         DX,CX 
2371    81 EA B3 00               SUB         DX,0x00b3 
2375    8E 46 F6                  MOV         ES,word ptr -0xa[BP] 
2378    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
237B    01 D0                     ADD         AX,DX 
237D    3D FF 00                  CMP         AX,0x00ff 
2380    77 03                     JA          L$417 
2382                          L$416:
2382    E9 4C FF                  JMP         L$408 
2385                          L$417:
2385    85 C0                     TEST        AX,AX 
2387    7C 03                     JL          L$418 
2389    E9 3E FF                  JMP         L$407 
238C                          L$418:
238C    30 C0                     XOR         AL,AL 
238E    EB F2                     JMP         L$416 

Routine Size: 273 bytes,    Routine Base: Jpeg_TEXT + 227F

2390                          void far JpegDecoder::copyY( char unsigned ):
2390    51                        PUSH        CX 
2391    56                        PUSH        SI 
2392    57                        PUSH        DI 
2393    55                        PUSH        BP 
2394    89 E5                     MOV         BP,SP 
2396    83 EC 06                  SUB         SP,0x0006 
2399    30 FF                     XOR         BH,BH 
239B    89 C1                     MOV         CX,AX 
239D    81 C1 A8 00               ADD         CX,0x00a8 
23A1    8E DA                     MOV         DS,DX 
23A3    01 D9                     ADD         CX,BX 
23A5    89 4E FE                  MOV         word ptr -0x2[BP],CX 
23A8    89 C6                     MOV         SI,AX 
23AA    81 C6 A8 01               ADD         SI,0x01a8 
23AE    89 56 FC                  MOV         word ptr -0x4[BP],DX 
23B1    01 DE                     ADD         SI,BX 
23B3    89 C1                     MOV         CX,AX 
23B5    81 C1 A8 02               ADD         CX,0x02a8 
23B9    89 56 FA                  MOV         word ptr -0x6[BP],DX 
23BC    01 CB                     ADD         BX,CX 
23BE    89 D1                     MOV         CX,DX 
23C0    89 C2                     MOV         DX,AX 
23C2    83 C2 28                  ADD         DX,0x0028 
23C5    B0 40                     MOV         AL,0x40 
23C7                          L$419:
23C7    8E C1                     MOV         ES,CX 
23C9    89 D7                     MOV         DI,DX 
23CB    26 8A 25                  MOV         AH,byte ptr ES:[DI] 
23CE    8B 7E FE                  MOV         DI,word ptr -0x2[BP] 
23D1    88 25                     MOV         byte ptr [DI],AH 
23D3    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
23D6    26 88 24                  MOV         byte ptr ES:[SI],AH 
23D9    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
23DC    26 88 27                  MOV         byte ptr ES:[BX],AH 
23DF    42                        INC         DX 
23E0    42                        INC         DX 
23E1    FF 46 FE                  INC         word ptr -0x2[BP] 
23E4    46                        INC         SI 
23E5    43                        INC         BX 
23E6    FE C8                     DEC         AL 
23E8    84 C0                     TEST        AL,AL 
23EA    77 DB                     JA          L$419 
23EC                          L$420:
23EC    89 EC                     MOV         SP,BP 
23EE    5D                        POP         BP 
23EF    5F                        POP         DI 
23F0    5E                        POP         SI 
23F1    59                        POP         CX 
23F2    CB                        RETF        

Routine Size: 99 bytes,    Routine Base: Jpeg_TEXT + 2390

23F3                          void far JpegDecoder::convertCb( char unsigned ):
23F3    51                        PUSH        CX 
23F4    56                        PUSH        SI 
23F5    57                        PUSH        DI 
23F6    55                        PUSH        BP 
23F7    89 E5                     MOV         BP,SP 
23F9    83 EC 08                  SUB         SP,0x0008 
23FC    30 FF                     XOR         BH,BH 
23FE    89 C6                     MOV         SI,AX 
2400    81 C6 A8 01               ADD         SI,0x01a8 
2404    89 56 FA                  MOV         word ptr -0x6[BP],DX 
2407    01 DE                     ADD         SI,BX 
2409    89 C1                     MOV         CX,AX 
240B    81 C1 A8 02               ADD         CX,0x02a8 
240F    8E DA                     MOV         DS,DX 
2411    01 CB                     ADD         BX,CX 
2413    89 56 FC                  MOV         word ptr -0x4[BP],DX 
2416    89 C7                     MOV         DI,AX 
2418    83 C7 28                  ADD         DI,0x0028 
241B    C6 46 FE 40               MOV         byte ptr -0x2[BP],0x40 
241F    EB 47                     JMP         L$425 
2421                          L$421:
2421    3D FF 00                  CMP         AX,0x00ff 
2424    7E 02                     JLE         L$422 
2426    B0 FF                     MOV         AL,0xff 
2428                          L$422:
2428    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
242B    26 88 04                  MOV         byte ptr ES:[SI],AL 
242E    30 ED                     XOR         CH,CH 
2430    89 C8                     MOV         AX,CX 
2432    BA C6 00                  MOV         DX,0x00c6 
2435    F7 E2                     MUL         DX 
2437    88 E0                     MOV         AL,AH 
2439    30 E4                     XOR         AH,AH 
243B    46                        INC         SI 
243C    89 C2                     MOV         DX,AX 
243E    01 CA                     ADD         DX,CX 
2440    81 EA E3 00               SUB         DX,0x00e3 
2444    8A 07                     MOV         AL,byte ptr [BX] 
2446    01 D0                     ADD         AX,DX 
2448    3D FF 00                  CMP         AX,0x00ff 
244B    76 0F                     JBE         L$424 
244D    85 C0                     TEST        AX,AX 
244F    7D 04                     JGE         L$423 
2451    30 C0                     XOR         AL,AL 
2453    EB 07                     JMP         L$424 
2455                          L$423:
2455    3D FF 00                  CMP         AX,0x00ff 
2458    7E 02                     JLE         L$424 
245A    B0 FF                     MOV         AL,0xff 
245C                          L$424:
245C    88 07                     MOV         byte ptr [BX],AL 
245E    43                        INC         BX 
245F    FE 4E FE                  DEC         byte ptr -0x2[BP] 
2462    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
2466    76 84                     JBE         L$420 
2468                          L$425:
2468    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
246B    26 8A 0D                  MOV         CL,byte ptr ES:[DI] 
246E    88 C8                     MOV         AL,CL 
2470    30 E4                     XOR         AH,AH 
2472    BA 58 00                  MOV         DX,0x0058 
2475    F7 E2                     MUL         DX 
2477    88 E0                     MOV         AL,AH 
2479    30 E4                     XOR         AH,AH 
247B    47                        INC         DI 
247C    47                        INC         DI 
247D    2D 2C 00                  SUB         AX,0x002c 
2480    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2483    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
2486    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
2489    30 E4                     XOR         AH,AH 
248B    2B 46 F8                  SUB         AX,word ptr -0x8[BP] 
248E    3D FF 00                  CMP         AX,0x00ff 
2491    76 95                     JBE         L$422 
2493    85 C0                     TEST        AX,AX 
2495    7D 8A                     JGE         L$421 
2497    30 C0                     XOR         AL,AL 
2499    EB 8D                     JMP         L$422 

Routine Size: 168 bytes,    Routine Base: Jpeg_TEXT + 23F3

249B                          void far JpegDecoder::convertCr( char unsigned ):
249B    51                        PUSH        CX 
249C    56                        PUSH        SI 
249D    57                        PUSH        DI 
249E    55                        PUSH        BP 
249F    89 E5                     MOV         BP,SP 
24A1    83 EC 08                  SUB         SP,0x0008 
24A4    30 FF                     XOR         BH,BH 
24A6    89 C6                     MOV         SI,AX 
24A8    81 C6 A8 00               ADD         SI,0x00a8 
24AC    8E DA                     MOV         DS,DX 
24AE    01 DE                     ADD         SI,BX 
24B0    89 C1                     MOV         CX,AX 
24B2    81 C1 A8 01               ADD         CX,0x01a8 
24B6    89 56 F8                  MOV         word ptr -0x8[BP],DX 
24B9    01 CB                     ADD         BX,CX 
24BB    89 56 FA                  MOV         word ptr -0x6[BP],DX 
24BE    89 C7                     MOV         DI,AX 
24C0    83 C7 28                  ADD         DI,0x0028 
24C3    C6 46 FE 40               MOV         byte ptr -0x2[BP],0x40 
24C7    EB 4C                     JMP         L$430 
24C9                          L$426:
24C9    3D FF 00                  CMP         AX,0x00ff 
24CC    7E 02                     JLE         L$427 
24CE    B0 FF                     MOV         AL,0xff 
24D0                          L$427:
24D0    88 04                     MOV         byte ptr [SI],AL 
24D2    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
24D5    30 E4                     XOR         AH,AH 
24D7    BA B7 00                  MOV         DX,0x00b7 
24DA    F7 E2                     MUL         DX 
24DC    88 E2                     MOV         DL,AH 
24DE    30 F6                     XOR         DH,DH 
24E0    46                        INC         SI 
24E1    83 EA 5B                  SUB         DX,0x005b 
24E4    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
24E7    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
24EA    30 E4                     XOR         AH,AH 
24EC    29 D0                     SUB         AX,DX 
24EE    3D FF 00                  CMP         AX,0x00ff 
24F1    76 0F                     JBE         L$429 
24F3    85 C0                     TEST        AX,AX 
24F5    7D 04                     JGE         L$428 
24F7    30 C0                     XOR         AL,AL 
24F9    EB 07                     JMP         L$429 
24FB                          L$428:
24FB    3D FF 00                  CMP         AX,0x00ff 
24FE    7E 02                     JLE         L$429 
2500    B0 FF                     MOV         AL,0xff 
2502                          L$429:
2502    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
2505    26 88 07                  MOV         byte ptr ES:[BX],AL 
2508    43                        INC         BX 
2509    FE 4E FE                  DEC         byte ptr -0x2[BP] 
250C    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
2510    77 03                     JA          L$430 
2512    E9 D7 FE                  JMP         L$420 
2515                          L$430:
2515    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
2518    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
251B    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
251E    88 C1                     MOV         CL,AL 
2520    30 ED                     XOR         CH,CH 
2522    89 C8                     MOV         AX,CX 
2524    BA 67 00                  MOV         DX,0x0067 
2527    F7 E2                     MUL         DX 
2529    88 E0                     MOV         AL,AH 
252B    30 E4                     XOR         AH,AH 
252D    47                        INC         DI 
252E    47                        INC         DI 
252F    89 C2                     MOV         DX,AX 
2531    01 CA                     ADD         DX,CX 
2533    81 EA B3 00               SUB         DX,0x00b3 
2537    8A 04                     MOV         AL,byte ptr [SI] 
2539    01 D0                     ADD         AX,DX 
253B    3D FF 00                  CMP         AX,0x00ff 
253E    76 90                     JBE         L$427 
2540    85 C0                     TEST        AX,AX 
2542    7D 85                     JGE         L$426 
2544    30 C0                     XOR         AL,AL 
2546    EB 88                     JMP         L$427 

Routine Size: 173 bytes,    Routine Base: Jpeg_TEXT + 249B

2548                          void far JpegDecoder::CopyValues( char unsigned far * ):
2548    56                        PUSH        SI 
2549    8E D9                     MOV         DS,CX 
254B    8E C2                     MOV         ES,DX 
254D    89 C6                     MOV         SI,AX 
254F    83 C6 28                  ADD         SI,0x0028 
2552    B8 40 00                  MOV         AX,0x0040 
2555                          L$431:
2555    26 8A 14                  MOV         DL,byte ptr ES:[SI] 
2558    88 17                     MOV         byte ptr [BX],DL 
255A    46                        INC         SI 
255B    46                        INC         SI 
255C    43                        INC         BX 
255D    48                        DEC         AX 
255E    85 C0                     TEST        AX,AX 
2560    7F F3                     JG          L$431 
2562    5E                        POP         SI 
2563    CB                        RETF        

Routine Size: 28 bytes,    Routine Base: Jpeg_TEXT + 2548

2564                          void far JpegDecoder::UpsampleValuesH( int, char unsigned far * ):
2564    56                        PUSH        SI 
2565    55                        PUSH        BP 
2566    89 E5                     MOV         BP,SP 
2568    8B 76 08                  MOV         SI,word ptr 0x8[BP] 
256B    D1 E3                     SHL         BX,0x01 
256D    05 28 00                  ADD         AX,0x0028 
2570    8E DA                     MOV         DS,DX 
2572    01 C3                     ADD         BX,AX 
2574    30 E4                     XOR         AH,AH 
2576    8E 46 0A                  MOV         ES,word ptr 0xa[BP] 
2579    EB 0A                     JMP         L$433 
257B                          L$432:
257B    83 C3 08                  ADD         BX,0x0008 
257E    FE C4                     INC         AH 
2580    80 FC 08                  CMP         AH,0x08 
2583    73 17                     JAE         L$435 
2585                          L$433:
2585    30 C0                     XOR         AL,AL 
2587                          L$434:
2587    8A 17                     MOV         DL,byte ptr [BX] 
2589    26 88 14                  MOV         byte ptr ES:[SI],DL 
258C    26 88 54 01               MOV         byte ptr ES:0x1[SI],DL 
2590    43                        INC         BX 
2591    43                        INC         BX 
2592    46                        INC         SI 
2593    46                        INC         SI 
2594    FE C0                     INC         AL 
2596    3C 04                     CMP         AL,0x04 
2598    72 ED                     JB          L$434 
259A    EB DF                     JMP         L$432 
259C                          L$435:
259C    5D                        POP         BP 
259D    E9 0B E8                  JMP         L$144 

Routine Size: 60 bytes,    Routine Base: Jpeg_TEXT + 2564

25A0                          void far JpegDecoder::UpsampleValuesV( int, char unsigned far * ):
25A0    56                        PUSH        SI 
25A1    55                        PUSH        BP 
25A2    89 E5                     MOV         BP,SP 
25A4    89 C6                     MOV         SI,AX 
25A6    89 D8                     MOV         AX,BX 
25A8    8B 5E 08                  MOV         BX,word ptr 0x8[BP] 
25AB    D1 E0                     SHL         AX,0x01 
25AD    83 C6 28                  ADD         SI,0x0028 
25B0    8E DA                     MOV         DS,DX 
25B2    01 C6                     ADD         SI,AX 
25B4    30 E4                     XOR         AH,AH 
25B6    8E 46 0A                  MOV         ES,word ptr 0xa[BP] 
25B9    EB 0A                     JMP         L$437 
25BB                          L$436:
25BB    83 C3 08                  ADD         BX,0x0008 
25BE    FE C4                     INC         AH 
25C0    80 FC 04                  CMP         AH,0x04 
25C3    73 D7                     JAE         L$435 
25C5                          L$437:
25C5    30 C0                     XOR         AL,AL 
25C7                          L$438:
25C7    8A 14                     MOV         DL,byte ptr [SI] 
25C9    26 88 17                  MOV         byte ptr ES:[BX],DL 
25CC    26 88 57 08               MOV         byte ptr ES:0x8[BX],DL 
25D0    46                        INC         SI 
25D1    46                        INC         SI 
25D2    43                        INC         BX 
25D3    FE C0                     INC         AL 
25D5    3C 08                     CMP         AL,0x08 
25D7    72 EE                     JB          L$438 
25D9    EB E0                     JMP         L$436 

Routine Size: 59 bytes,    Routine Base: Jpeg_TEXT + 25A0

25DB                          void far JpegDecoder::UpsampleValues( int, char unsigned far * ):
25DB    56                        PUSH        SI 
25DC    55                        PUSH        BP 
25DD    89 E5                     MOV         BP,SP 
25DF    89 DE                     MOV         SI,BX 
25E1    C4 5E 08                  LES         BX,dword ptr 0x8[BP] 
25E4    D1 E6                     SHL         SI,0x01 
25E6    05 28 00                  ADD         AX,0x0028 
25E9    8E DA                     MOV         DS,DX 
25EB    01 C6                     ADD         SI,AX 
25ED    30 D2                     XOR         DL,DL 
25EF    EB 0D                     JMP         L$440 
25F1                          L$439:
25F1    83 C6 08                  ADD         SI,0x0008 
25F4    83 C3 08                  ADD         BX,0x0008 
25F7    FE C2                     INC         DL 
25F9    80 FA 04                  CMP         DL,0x04 
25FC    73 9E                     JAE         L$435 
25FE                          L$440:
25FE    30 E4                     XOR         AH,AH 
2600                          L$441:
2600    8A 04                     MOV         AL,byte ptr [SI] 
2602    26 88 07                  MOV         byte ptr ES:[BX],AL 
2605    26 88 47 01               MOV         byte ptr ES:0x1[BX],AL 
2609    26 88 47 08               MOV         byte ptr ES:0x8[BX],AL 
260D    26 88 47 09               MOV         byte ptr ES:0x9[BX],AL 
2611    46                        INC         SI 
2612    46                        INC         SI 
2613    43                        INC         BX 
2614    43                        INC         BX 
2615    FE C4                     INC         AH 
2617    80 FC 04                  CMP         AH,0x04 
261A    72 E4                     JB          L$441 
261C    EB D3                     JMP         L$439 

Routine Size: 67 bytes,    Routine Base: Jpeg_TEXT + 25DB

261E                          void far JpegDecoder::TransformBlock( char unsigned ):
261E    51                        PUSH        CX 
261F    56                        PUSH        SI 
2620    57                        PUSH        DI 
2621    55                        PUSH        BP 
2622    89 E5                     MOV         BP,SP 
2624    83 EC 0C                  SUB         SP,0x000c 
2627    89 C6                     MOV         SI,AX 
2629    89 56 F4                  MOV         word ptr -0xc[BP],DX 
262C    8E DA                     MOV         DS,DX 
262E    C5 7C 04                  LDS         DI,dword ptr 0x4[SI] 
2631    80 7D 06 01               CMP         byte ptr 0x6[DI],0x01 
2635    74 17                     JE          L$447 
2637    E9 2F 00                  JMP         L$449 
263A                          L$442:
263A    84 DB                     TEST        BL,BL 
263C                          L$443:
263C    76 03                     JBE         L$444 
263E    E9 AB FD                  JMP         L$420 
2641                          L$444:
2641    E9 25 00                  JMP         L$449 
2644                          L$445:
2644    80 FB 01                  CMP         BL,0x01 
2647    EB F3                     JMP         L$443 
2649                          L$446:
2649    80 FB 03                  CMP         BL,0x03 
264C    EB EE                     JMP         L$443 
264E                          L$447:
264E    8E DA                     MOV         DS,DX 
2650    8A 84 40 0B               MOV         AL,byte ptr 0xb40[SI] 
2654    3C 02                     CMP         AL,0x02 
2656    72 0D                     JB          L$448 
2658    76 EA                     JBE         L$445 
265A    3C 04                     CMP         AL,0x04 
265C    74 EB                     JE          L$446 
265E    3C 03                     CMP         AL,0x03 
2660    74 E2                     JE          L$445 
2662    E9 04 00                  JMP         L$449 
2665                          L$448:
2665    3C 01                     CMP         AL,0x01 
2667    74 D1                     JE          L$442 
2669                          L$449:
2669    89 F0                     MOV         AX,SI 
266B    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
266E    0E                        PUSH        CS 
266F    E8 00 00                  CALL        void far JpegDecoder::idctRows() 
2672    89 F0                     MOV         AX,SI 
2674    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
2677    0E                        PUSH        CS 
2678    E8 00 00                  CALL        void far JpegDecoder::idctCols() 
267B    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
267E    8A 84 40 0B               MOV         AL,byte ptr 0xb40[SI] 
2682    3C 02                     CMP         AL,0x02 
2684    72 60                     JB          L$454 
2686    8D 94 E8 04               LEA         DX,0x4e8[SI] 
268A    89 56 FA                  MOV         word ptr -0x6[BP],DX 
268D    8D 94 A8 04               LEA         DX,0x4a8[SI] 
2691    89 56 FC                  MOV         word ptr -0x4[BP],DX 
2694    8D 94 E8 05               LEA         DX,0x5e8[SI] 
2698    89 56 F6                  MOV         word ptr -0xa[BP],DX 
269B    8D 94 A8 05               LEA         DX,0x5a8[SI] 
269F    89 56 FE                  MOV         word ptr -0x2[BP],DX 
26A2    76 67                     JBE         L$460 
26A4    8D 94 A8 03               LEA         DX,0x3a8[SI] 
26A8    8D 8C 28 04               LEA         CX,0x428[SI] 
26AC    8D BC 28 05               LEA         DI,0x528[SI] 
26B0    89 7E F8                  MOV         word ptr -0x8[BP],DI 
26B3    8D BC 28 06               LEA         DI,0x628[SI] 
26B7    3C 04                     CMP         AL,0x04 
26B9    74 57                     JE          L$462 
26BB    3C 03                     CMP         AL,0x03 
26BD    74 56                     JE          L$463 
26BF    E9 2A FD                  JMP         L$420 
26C2                          L$450:
26C2    8C D9                     MOV         CX,DS 
26C4    8D 9C A8 03               LEA         BX,0x3a8[SI] 
26C8    EB 36                     JMP         L$458 
26CA                          L$451:
26CA    8C D9                     MOV         CX,DS 
26CC    8D 9C A8 03               LEA         BX,0x3a8[SI] 
26D0    8C DA                     MOV         DX,DS 
26D2    89 F0                     MOV         AX,SI 
26D4    EB 2E                     JMP         L$459 
26D6                          L$452:
26D6    8C D9                     MOV         CX,DS 
26D8    8D 9C A8 05               LEA         BX,0x5a8[SI] 
26DC    EB 22                     JMP         L$458 
26DE                          L$453:
26DE    8C D9                     MOV         CX,DS 
26E0    8D 9C A8 04               LEA         BX,0x4a8[SI] 
26E4    EB 1A                     JMP         L$458 
26E6                          L$454:
26E6    E9 8D 01                  JMP         L$486 
26E9                          L$455:
26E9    88 D8                     MOV         AL,BL 
26EB    80 FB 02                  CMP         BL,0x02 
26EE    74 EE                     JE          L$453 
26F0    80 FB 01                  CMP         BL,0x01 
26F3    74 E1                     JE          L$452 
26F5    84 DB                     TEST        BL,BL 
26F7    74 D1                     JE          L$451 
26F9    E9 F0 FC                  JMP         L$420 
26FC                          L$456:
26FC    89 D3                     MOV         BX,DX 
26FE                          L$457:
26FE    8C D9                     MOV         CX,DS 
2700                          L$458:
2700    89 F0                     MOV         AX,SI 
2702    8C DA                     MOV         DX,DS 
2704                          L$459:
2704    0E                        PUSH        CS 
2705    E8 00 00                  CALL        void far JpegDecoder::CopyValues( char unsigned far * ) 
2708    E9 E1 FC                  JMP         L$420 
270B                          L$460:
270B    E9 94 00                  JMP         L$473 
270E                          L$461:
270E    89 CB                     MOV         BX,CX 
2710    EB EC                     JMP         L$457 
2712                          L$462:
2712    E9 35 01                  JMP         L$480 
2715                          L$463:
2715    80 FB 01                  CMP         BL,0x01 
2718    72 44                     JB          L$468 
271A    76 F2                     JBE         L$461 
271C    38 C3                     CMP         BL,AL 
271E    74 28                     JE          L$467 
2720    80 FB 02                  CMP         BL,0x02 
2723    74 03                     JE          L$465 
2725                          L$464:
2725    E9 C4 FC                  JMP         L$420 
2728                          L$465:
2728    1E                        PUSH        DS 
2729    FF 76 FE                  PUSH        word ptr -0x2[BP] 
272C    31 DB                     XOR         BX,BX 
272E    89 F0                     MOV         AX,SI 
2730    8C DA                     MOV         DX,DS 
2732    0E                        PUSH        CS 
2733    E8 00 00                  CALL        void far JpegDecoder::UpsampleValuesV( int, char unsigned far * ) 
2736    FF 76 F4                  PUSH        word ptr -0xc[BP] 
2739    57                        PUSH        DI 
273A                          L$466:
273A    BB 20 00                  MOV         BX,0x0020 
273D    89 F0                     MOV         AX,SI 
273F    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
2742    0E                        PUSH        CS 
2743    E8 00 00                  CALL        void far JpegDecoder::UpsampleValuesV( int, char unsigned far * ) 
2746    EB DD                     JMP         L$464 
2748                          L$467:
2748    1E                        PUSH        DS 
2749    FF 76 FC                  PUSH        word ptr -0x4[BP] 
274C    31 DB                     XOR         BX,BX 
274E    89 F0                     MOV         AX,SI 
2750    8C DA                     MOV         DX,DS 
2752    0E                        PUSH        CS 
2753    E8 00 00                  CALL        void far JpegDecoder::UpsampleValuesV( int, char unsigned far * ) 
2756    FF 76 F4                  PUSH        word ptr -0xc[BP] 
2759    FF 76 F8                  PUSH        word ptr -0x8[BP] 
275C    EB DC                     JMP         L$466 
275E                          L$468:
275E    84 DB                     TEST        BL,BL 
2760    74 9A                     JE          L$456 
2762    EB C1                     JMP         L$464 
2764                          L$469:
2764    8C D9                     MOV         CX,DS 
2766    8D 9C E8 03               LEA         BX,0x3e8[SI] 
276A    EB 94                     JMP         L$458 
276C                          L$470:
276C    1E                        PUSH        DS 
276D    52                        PUSH        DX 
276E    31 DB                     XOR         BX,BX 
2770    89 F0                     MOV         AX,SI 
2772    8C DA                     MOV         DX,DS 
2774    0E                        PUSH        CS 
2775    E8 00 00                  CALL        void far JpegDecoder::UpsampleValuesH( int, char unsigned far * ) 
2778    FF 76 F4                  PUSH        word ptr -0xc[BP] 
277B    FF 76 F6                  PUSH        word ptr -0xa[BP] 
277E                          L$471:
277E    BB 04 00                  MOV         BX,0x0004 
2781    89 F0                     MOV         AX,SI 
2783    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
2786    0E                        PUSH        CS 
2787    E8 00 00                  CALL        void far JpegDecoder::UpsampleValuesH( int, char unsigned far * ) 
278A    EB 99                     JMP         L$464 
278C                          L$472:
278C    1E                        PUSH        DS 
278D    FF 76 FC                  PUSH        word ptr -0x4[BP] 
2790    31 DB                     XOR         BX,BX 
2792    89 F0                     MOV         AX,SI 
2794    8C DA                     MOV         DX,DS 
2796    0E                        PUSH        CS 
2797    E8 00 00                  CALL        void far JpegDecoder::UpsampleValuesH( int, char unsigned far * ) 
279A    FF 76 F4                  PUSH        word ptr -0xc[BP] 
279D    FF 76 FA                  PUSH        word ptr -0x6[BP] 
27A0    EB DC                     JMP         L$471 
27A2                          L$473:
27A2    88 D8                     MOV         AL,BL 
27A4    80 FB 01                  CMP         BL,0x01 
27A7    72 0F                     JB          L$474 
27A9    76 B9                     JBE         L$469 
27AB    80 FB 03                  CMP         BL,0x03 
27AE    74 DC                     JE          L$472 
27B0    80 FB 02                  CMP         BL,0x02 
27B3    74 B7                     JE          L$470 
27B5    E9 34 FC                  JMP         L$420 
27B8                          L$474:
27B8    84 DB                     TEST        BL,BL 
27BA    E9 C2 00                  JMP         L$488 
27BD                          L$475:
27BD    8D 9C E8 03               LEA         BX,0x3e8[SI] 
27C1    E9 3A FF                  JMP         L$457 
27C4                          L$476:
27C4    8D 9C 68 04               LEA         BX,0x468[SI] 
27C8    E9 33 FF                  JMP         L$457 
27CB                          L$477:
27CB    1E                        PUSH        DS 
27CC    FF 76 FE                  PUSH        word ptr -0x2[BP] 
27CF    31 DB                     XOR         BX,BX 
27D1    89 F0                     MOV         AX,SI 
27D3    8C DA                     MOV         DX,DS 
27D5    0E                        PUSH        CS 
27D6    E8 00 00                  CALL        void far JpegDecoder::UpsampleValues( int, char unsigned far * ) 
27D9    FF 76 F4                  PUSH        word ptr -0xc[BP] 
27DC    FF 76 F6                  PUSH        word ptr -0xa[BP] 
27DF    BB 04 00                  MOV         BX,0x0004 
27E2    89 F0                     MOV         AX,SI 
27E4    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
27E7    0E                        PUSH        CS 
27E8    E8 00 00                  CALL        void far JpegDecoder::UpsampleValues( int, char unsigned far * ) 
27EB    FF 76 F4                  PUSH        word ptr -0xc[BP] 
27EE    57                        PUSH        DI 
27EF    BB 20 00                  MOV         BX,0x0020 
27F2    89 F0                     MOV         AX,SI 
27F4    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
27F7    0E                        PUSH        CS 
27F8    E8 00 00                  CALL        void far JpegDecoder::UpsampleValues( int, char unsigned far * ) 
27FB    8D 84 68 06               LEA         AX,0x668[SI] 
27FF                          L$478:
27FF    FF 76 F4                  PUSH        word ptr -0xc[BP] 
2802    50                        PUSH        AX 
2803    BB 24 00                  MOV         BX,0x0024 
2806    89 F0                     MOV         AX,SI 
2808    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
280B    0E                        PUSH        CS 
280C    E8 00 00                  CALL        void far JpegDecoder::UpsampleValues( int, char unsigned far * ) 
280F    E9 DA FB                  JMP         L$420 
2812                          L$479:
2812    1E                        PUSH        DS 
2813    FF 76 FC                  PUSH        word ptr -0x4[BP] 
2816    31 DB                     XOR         BX,BX 
2818    89 F0                     MOV         AX,SI 
281A    8C DA                     MOV         DX,DS 
281C    0E                        PUSH        CS 
281D    E8 00 00                  CALL        void far JpegDecoder::UpsampleValues( int, char unsigned far * ) 
2820    FF 76 F4                  PUSH        word ptr -0xc[BP] 
2823    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2826    BB 04 00                  MOV         BX,0x0004 
2829    89 F0                     MOV         AX,SI 
282B    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
282E    0E                        PUSH        CS 
282F    E8 00 00                  CALL        void far JpegDecoder::UpsampleValues( int, char unsigned far * ) 
2832    FF 76 F4                  PUSH        word ptr -0xc[BP] 
2835    FF 76 F8                  PUSH        word ptr -0x8[BP] 
2838    BB 20 00                  MOV         BX,0x0020 
283B    89 F0                     MOV         AX,SI 
283D    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
2840    0E                        PUSH        CS 
2841    E8 00 00                  CALL        void far JpegDecoder::UpsampleValues( int, char unsigned far * ) 
2844    8D 84 68 05               LEA         AX,0x568[SI] 
2848    EB B5                     JMP         L$478 
284A                          L$480:
284A    80 FB 02                  CMP         BL,0x02 
284D    72 1C                     JB          L$484 
284F    77 03                     JA          L$481 
2851    E9 BA FE                  JMP         L$461 
2854                          L$481:
2854    80 FB 05                  CMP         BL,0x05 
2857    74 B9                     JE          L$479 
2859    38 C3                     CMP         BL,AL 
285B    75 03                     JNE         L$482 
285D    E9 6B FF                  JMP         L$477 
2860                          L$482:
2860    80 FB 03                  CMP         BL,0x03 
2863    75 03                     JNE         L$483 
2865    E9 5C FF                  JMP         L$476 
2868                          L$483:
2868    E9 81 FB                  JMP         L$420 
286B                          L$484:
286B    80 FB 01                  CMP         BL,0x01 
286E    75 03                     JNE         L$485 
2870    E9 4A FF                  JMP         L$475 
2873                          L$485:
2873    E9 E8 FE                  JMP         L$468 
2876                          L$486:
2876    3C 01                     CMP         AL,0x01 
2878    75 03                     JNE         L$487 
287A    E9 6C FE                  JMP         L$455 
287D                          L$487:
287D    84 C0                     TEST        AL,AL 
287F                          L$488:
287F    75 03                     JNE         L$489 
2881    E9 3E FE                  JMP         L$450 
2884                          L$489:
2884    E9 65 FB                  JMP         L$420 

Routine Size: 617 bytes,    Routine Base: Jpeg_TEXT + 261E

2887                          void far JpegDecoder::BlitBlock():
2887    53                        PUSH        BX 
2888    51                        PUSH        CX 
2889    56                        PUSH        SI 
288A    57                        PUSH        DI 
288B    55                        PUSH        BP 
288C    89 E5                     MOV         BP,SP 
288E    81 EC B4 00               SUB         SP,0x00b4 
2892    50                        PUSH        AX 
2893    52                        PUSH        DX 
2894    81 ED 80 00               SUB         BP,0x0080 
2898    8E DA                     MOV         DS,DX 
289A    89 C3                     MOV         BX,AX 
289C    8A 97 43 0B               MOV         DL,byte ptr 0xb43[BX] 
28A0    30 F6                     XOR         DH,DH 
28A2    8B 87 5C 0C               MOV         AX,word ptr 0xc5c[BX] 
28A6    F7 EA                     IMUL        DX 
28A8    89 46 76                  MOV         word ptr 0x76[BP],AX 
28AB    8A 97 42 0B               MOV         DL,byte ptr 0xb42[BX] 
28AF    30 F6                     XOR         DH,DH 
28B1    8B 87 5A 0C               MOV         AX,word ptr 0xc5a[BX] 
28B5    F7 EA                     IMUL        DX 
28B7    89 46 72                  MOV         word ptr 0x72[BP],AX 
28BA    8B 46 76                  MOV         AX,word ptr 0x76[BP] 
28BD    89 46 5C                  MOV         word ptr 0x5c[BP],AX 
28C0    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
28C3    8B 76 CA                  MOV         SI,word ptr -0x36[BP] 
28C6    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
28C9    80 7F 06 08               CMP         byte ptr 0x6[BX],0x08 
28CD    75 68                     JNE         L$493 
28CF    8B 07                     MOV         AX,word ptr [BX] 
28D1    8E 46 C8                  MOV         ES,word ptr -0x38[BP] 
28D4    26 3B 84 22 0B            CMP         AX,word ptr ES:0xb22[SI] 
28D9    75 5F                     JNE         L$494 
28DB    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
28DE    06                        PUSH        ES 
28DF    1F                        POP         DS 
28E0    89 F3                     MOV         BX,SI 
28E2    3B 87 24 0B               CMP         AX,word ptr 0xb24[BX] 
28E6    75 52                     JNE         L$494 
28E8    C7 46 EE 00 00            MOV         word ptr -0x12[BP],0x0000 
28ED    EB 04                     JMP         L$491 
28EF                          L$490:
28EF    83 46 EE 08               ADD         word ptr -0x12[BP],0x0008 
28F3                          L$491:
28F3    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
28F6    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
28F9    8A 87 43 0B               MOV         AL,byte ptr 0xb43[BX] 
28FD    30 E4                     XOR         AH,AH 
28FF    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
2902    7E 39                     JLE         L$495 
2904    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
2907    8B 76 CA                  MOV         SI,word ptr -0x36[BP] 
290A    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
290D    8B 46 76                  MOV         AX,word ptr 0x76[BP] 
2910    03 46 EE                  ADD         AX,word ptr -0x12[BP] 
2913    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
2916    29 C2                     SUB         DX,AX 
2918    89 D0                     MOV         AX,DX 
291A    83 FA 08                  CMP         DX,0x0008 
291D    76 03                     JBE         L$492 
291F    B8 08 00                  MOV         AX,0x0008 
2922                          L$492:
2922    89 46 20                  MOV         word ptr 0x20[BP],AX 
2925    8B 56 76                  MOV         DX,word ptr 0x76[BP] 
2928    03 56 EE                  ADD         DX,word ptr -0x12[BP] 
292B    01 C2                     ADD         DX,AX 
292D    89 56 5C                  MOV         word ptr 0x5c[BP],DX 
2930    C7 46 70 00 00            MOV         word ptr 0x70[BP],0x0000 
2935    EB 0D                     JMP         L$497 
2937                          L$493:
2937    E9 9D 04                  JMP         L$531 
293A                          L$494:
293A    E9 B1 01                  JMP         L$507 
293D                          L$495:
293D    E9 B6 08                  JMP         L$567 
2940                          L$496:
2940    83 46 70 08               ADD         word ptr 0x70[BP],0x0008 
2944                          L$497:
2944    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
2947    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
294A    8A 87 42 0B               MOV         AL,byte ptr 0xb42[BX] 
294E    30 E4                     XOR         AH,AH 
2950    3B 46 70                  CMP         AX,word ptr 0x70[BP] 
2953    7E 9A                     JLE         L$490 
2955    B1 03                     MOV         CL,0x03 
2957    8B 56 70                  MOV         DX,word ptr 0x70[BP] 
295A    D3 E2                     SHL         DX,CL 
295C    B1 04                     MOV         CL,0x04 
295E    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
2961    D3 E0                     SHL         AX,CL 
2963    01 D0                     ADD         AX,DX 
2965    8D 97 A8 03               LEA         DX,0x3a8[BX] 
2969    8C 5E 1A                  MOV         word ptr 0x1a[BP],DS 
296C    01 C2                     ADD         DX,AX 
296E    89 56 66                  MOV         word ptr 0x66[BP],DX 
2971    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
2974    8B 76 CA                  MOV         SI,word ptr -0x36[BP] 
2977    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
297A    8B 56 72                  MOV         DX,word ptr 0x72[BP] 
297D    03 56 70                  ADD         DX,word ptr 0x70[BP] 
2980    8B 1F                     MOV         BX,word ptr [BX] 
2982    29 D3                     SUB         BX,DX 
2984    89 DA                     MOV         DX,BX 
2986    83 FB 08                  CMP         BX,0x0008 
2989    76 03                     JBE         L$498 
298B    BA 08 00                  MOV         DX,0x0008 
298E                          L$498:
298E    89 56 2A                  MOV         word ptr 0x2a[BP],DX 
2991    8B 56 CA                  MOV         DX,word ptr -0x36[BP] 
2994    81 C2 A8 05               ADD         DX,0x05a8 
2998    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
299B    89 5E FA                  MOV         word ptr -0x6[BP],BX 
299E    01 C2                     ADD         DX,AX 
29A0    89 56 5E                  MOV         word ptr 0x5e[BP],DX 
29A3    8B 56 CA                  MOV         DX,word ptr -0x36[BP] 
29A6    81 C2 A8 04               ADD         DX,0x04a8 
29AA    89 5E 00                  MOV         word ptr [BP],BX 
29AD    01 C2                     ADD         DX,AX 
29AF    89 56 60                  MOV         word ptr 0x60[BP],DX 
29B2    C7 46 6E 00 00            MOV         word ptr 0x6e[BP],0x0000 
29B7    EB 1C                     JMP         L$500 
29B9                          L$499:
29B9    B8 08 00                  MOV         AX,0x0008 
29BC    2B 46 2A                  SUB         AX,word ptr 0x2a[BP] 
29BF    01 46 66                  ADD         word ptr 0x66[BP],AX 
29C2    01 46 5E                  ADD         word ptr 0x5e[BP],AX 
29C5    01 46 60                  ADD         word ptr 0x60[BP],AX 
29C8    8C D2                     MOV         DX,SS 
29CA    8D 46 E4                  LEA         AX,-0x1c[BP] 
29CD    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
29D2    FF 46 6E                  INC         word ptr 0x6e[BP] 
29D5                          L$500:
29D5    8B 46 6E                  MOV         AX,word ptr 0x6e[BP] 
29D8    3B 46 20                  CMP         AX,word ptr 0x20[BP] 
29DB    7C 03                     JL          L$501 
29DD    E9 60 FF                  JMP         L$496 
29E0                          L$501:
29E0    25 03 00                  AND         AX,0x0003 
29E3    D1 E0                     SHL         AX,0x01 
29E5    D1 E0                     SHL         AX,0x01 
29E7    8C 56 06                  MOV         word ptr 0x6[BP],SS 
29EA    BA 00 00                  MOV         DX,offset char signed const far ImageDecoder::colourDitherMatrix[] 
29ED    01 C2                     ADD         DX,AX 
29EF    89 56 FC                  MOV         word ptr -0x4[BP],DX 
29F2    C7 46 3A 00 00            MOV         word ptr 0x3a[BP],0x0000 
29F7    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
29FA    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
29FD    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
2A00    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
2A03    05 08 00                  ADD         AX,0x0008 
2A06    BB E3 08                  MOV         BX,0x08e3 
2A09    53                        PUSH        BX 
2A0A    BB 32 00                  MOV         BX,offset L$571 
2A0D    B9 00 00                  MOV         CX,Jpeg_DATA2 
2A10    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
2A15    89 C6                     MOV         SI,AX 
2A17    8E DA                     MOV         DS,DX 
2A19    8B 46 76                  MOV         AX,word ptr 0x76[BP] 
2A1C    03 46 6E                  ADD         AX,word ptr 0x6e[BP] 
2A1F    03 46 EE                  ADD         AX,word ptr -0x12[BP] 
2A22    BA 07 00                  MOV         DX,0x0007 
2A25    F7 EA                     IMUL        DX 
2A27    01 C6                     ADD         SI,AX 
2A29    16                        PUSH        SS 
2A2A    07                        POP         ES 
2A2B    8D 7E E4                  LEA         DI,-0x1c[BP] 
2A2E    A5                        MOVSW       
2A2F    A5                        MOVSW       
2A30    A5                        MOVSW       
2A31    A4                        MOVSB       
2A32    B8 E5 08                  MOV         AX,0x08e5 
2A35    50                        PUSH        AX 
2A36    BB 4B 00                  MOV         BX,offset L$572 
2A39    B9 00 00                  MOV         CX,Jpeg_DATA2 
2A3C    8C D2                     MOV         DX,SS 
2A3E    8D 46 E4                  LEA         AX,-0x1c[BP] 
2A41    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
2A46    03 46 72                  ADD         AX,word ptr 0x72[BP] 
2A49    8E C2                     MOV         ES,DX 
2A4B    8B 76 70                  MOV         SI,word ptr 0x70[BP] 
2A4E    01 C6                     ADD         SI,AX 
2A50    31 D2                     XOR         DX,DX 
2A52    EB 45                     JMP         L$504 
2A54                          L$502:
2A54    3D FF 00                  CMP         AX,0x00ff 
2A57    7E 03                     JLE         L$503 
2A59    B8 FF 00                  MOV         AX,0x00ff 
2A5C                          L$503:
2A5C    8A 5E 7E                  MOV         BL,byte ptr 0x7e[BP] 
2A5F    80 E3 E0                  AND         BL,0xe0 
2A62    30 FF                     XOR         BH,BH 
2A64    D1 FB                     SAR         BX,0x01 
2A66    D1 FB                     SAR         BX,0x01 
2A68    30 E4                     XOR         AH,AH 
2A6A    24 E0                     AND         AL,0xe0 
2A6C    D1 E0                     SHL         AX,0x01 
2A6E    09 C3                     OR          BX,AX 
2A70    8A 46 78                  MOV         AL,byte ptr 0x78[BP] 
2A73    30 E4                     XOR         AH,AH 
2A75    B1 05                     MOV         CL,0x05 
2A77    D3 F8                     SAR         AX,CL 
2A79    09 C3                     OR          BX,AX 
2A7B    B8 00 00                  MOV         AX,seg char unsigned far YCbCrToRGB[] 
2A7E    8E D8                     MOV         DS,AX 
2A80    8A 87 00 00               MOV         AL,byte ptr char unsigned far YCbCrToRGB[][BX] 
2A84    30 E4                     XOR         AH,AH 
2A86    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
2A8B    C5 4F 0C                  LDS         CX,dword ptr 0xc[BX] 
2A8E    89 CB                     MOV         BX,CX 
2A90    01 C3                     ADD         BX,AX 
2A92    8A 07                     MOV         AL,byte ptr [BX] 
2A94    26 88 04                  MOV         byte ptr ES:[SI],AL 
2A97    46                        INC         SI 
2A98    42                        INC         DX 
2A99                          L$504:
2A99    3B 56 2A                  CMP         DX,word ptr 0x2a[BP] 
2A9C    7C 03                     JL          L$505 
2A9E    E9 18 FF                  JMP         L$499 
2AA1                          L$505:
2AA1    8E 5E 1A                  MOV         DS,word ptr 0x1a[BP] 
2AA4    8B 5E 66                  MOV         BX,word ptr 0x66[BP] 
2AA7    8A 0F                     MOV         CL,byte ptr [BX] 
2AA9    30 ED                     XOR         CH,CH 
2AAB    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
2AAE    8B 5E 5E                  MOV         BX,word ptr 0x5e[BP] 
2AB1    8A 07                     MOV         AL,byte ptr [BX] 
2AB3    88 46 7E                  MOV         byte ptr 0x7e[BP],AL 
2AB6    8E 5E 00                  MOV         DS,word ptr [BP] 
2AB9    8B 5E 60                  MOV         BX,word ptr 0x60[BP] 
2ABC    8A 07                     MOV         AL,byte ptr [BX] 
2ABE    88 46 78                  MOV         byte ptr 0x78[BP],AL 
2AC1    FF 46 66                  INC         word ptr 0x66[BP] 
2AC4    FF 46 5E                  INC         word ptr 0x5e[BP] 
2AC7    FF 46 60                  INC         word ptr 0x60[BP] 
2ACA    8E 5E 06                  MOV         DS,word ptr 0x6[BP] 
2ACD    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
2AD0    03 5E 3A                  ADD         BX,word ptr 0x3a[BP] 
2AD3    8A 07                     MOV         AL,byte ptr [BX] 
2AD5    8B 5E 3A                  MOV         BX,word ptr 0x3a[BP] 
2AD8    43                        INC         BX 
2AD9    83 E3 03                  AND         BX,0x0003 
2ADC    89 5E 3A                  MOV         word ptr 0x3a[BP],BX 
2ADF    98                        CBW         
2AE0    01 C8                     ADD         AX,CX 
2AE2    85 C0                     TEST        AX,AX 
2AE4    7C 03                     JL          L$506 
2AE6    E9 6B FF                  JMP         L$502 
2AE9                          L$506:
2AE9    31 C0                     XOR         AX,AX 
2AEB    E9 6E FF                  JMP         L$503 
2AEE                          L$507:
2AEE    C7 46 64 00 00            MOV         word ptr 0x64[BP],0x0000 
2AF3    EB 04                     JMP         L$509 
2AF5                          L$508:
2AF5    83 46 64 08               ADD         word ptr 0x64[BP],0x0008 
2AF9                          L$509:
2AF9    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
2AFC    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
2AFF    8A 87 43 0B               MOV         AL,byte ptr 0xb43[BX] 
2B03    30 E4                     XOR         AH,AH 
2B05    3B 46 64                  CMP         AX,word ptr 0x64[BP] 
2B08    7F 03                     JG          L$511 
2B0A                          L$510:
2B0A    E9 E9 06                  JMP         L$567 
2B0D                          L$511:
2B0D    89 DE                     MOV         SI,BX 
2B0F    8B 74 04                  MOV         SI,word ptr 0x4[SI] 
2B12    8E 5F 06                  MOV         DS,word ptr 0x6[BX] 
2B15    8B 7C 02                  MOV         DI,word ptr 0x2[SI] 
2B18    8B 46 76                  MOV         AX,word ptr 0x76[BP] 
2B1B    03 46 64                  ADD         AX,word ptr 0x64[BP] 
2B1E    89 46 F0                  MOV         word ptr -0x10[BP],AX 
2B21    99                        CWD         
2B22    89 FB                     MOV         BX,DI 
2B24    31 C9                     XOR         CX,CX 
2B26    9A 00 00 00 00            CALL        __I4M 
2B2B    8E 46 C8                  MOV         ES,word ptr -0x38[BP] 
2B2E    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
2B31    26 8B 8F 24 0B            MOV         CX,word ptr ES:0xb24[BX] 
2B36    89 4E F2                  MOV         word ptr -0xe[BP],CX 
2B39    89 CB                     MOV         BX,CX 
2B3B    31 C9                     XOR         CX,CX 
2B3D    9A 00 00 00 00            CALL        __I4D 
2B42    89 46 38                  MOV         word ptr 0x38[BP],AX 
2B45    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
2B48    05 08 00                  ADD         AX,0x0008 
2B4B    99                        CWD         
2B4C    89 FB                     MOV         BX,DI 
2B4E    31 C9                     XOR         CX,CX 
2B50    9A 00 00 00 00            CALL        __I4M 
2B55    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
2B58    31 C9                     XOR         CX,CX 
2B5A    9A 00 00 00 00            CALL        __I4D 
2B5F    89 46 56                  MOV         word ptr 0x56[BP],AX 
2B62    3B 44 02                  CMP         AX,word ptr 0x2[SI] 
2B65    76 06                     JBE         L$512 
2B67    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
2B6A    89 46 56                  MOV         word ptr 0x56[BP],AX 
2B6D                          L$512:
2B6D    8B 46 38                  MOV         AX,word ptr 0x38[BP] 
2B70    3B 46 56                  CMP         AX,word ptr 0x56[BP] 
2B73    7D 95                     JGE         L$510 
2B75    8B 46 56                  MOV         AX,word ptr 0x56[BP] 
2B78    89 46 5C                  MOV         word ptr 0x5c[BP],AX 
2B7B    2B 46 38                  SUB         AX,word ptr 0x38[BP] 
2B7E    89 46 30                  MOV         word ptr 0x30[BP],AX 
2B81    C7 46 54 00 00            MOV         word ptr 0x54[BP],0x0000 
2B86    EB 04                     JMP         L$514 
2B88                          L$513:
2B88    83 46 54 08               ADD         word ptr 0x54[BP],0x0008 
2B8C                          L$514:
2B8C    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
2B8F    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
2B92    8A 87 42 0B               MOV         AL,byte ptr 0xb42[BX] 
2B96    30 E4                     XOR         AH,AH 
2B98    3B 46 54                  CMP         AX,word ptr 0x54[BP] 
2B9B    7F 03                     JG          L$516 
2B9D                          L$515:
2B9D    E9 55 FF                  JMP         L$508 
2BA0                          L$516:
2BA0    89 DE                     MOV         SI,BX 
2BA2    8B 74 04                  MOV         SI,word ptr 0x4[SI] 
2BA5    8E 5F 06                  MOV         DS,word ptr 0x6[BX] 
2BA8    8B 3C                     MOV         DI,word ptr [SI] 
2BAA    8B 46 72                  MOV         AX,word ptr 0x72[BP] 
2BAD    03 46 54                  ADD         AX,word ptr 0x54[BP] 
2BB0    89 46 F0                  MOV         word ptr -0x10[BP],AX 
2BB3    99                        CWD         
2BB4    89 FB                     MOV         BX,DI 
2BB6    31 C9                     XOR         CX,CX 
2BB8    9A 00 00 00 00            CALL        __I4M 
2BBD    8E 46 C8                  MOV         ES,word ptr -0x38[BP] 
2BC0    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
2BC3    26 8B 8F 22 0B            MOV         CX,word ptr ES:0xb22[BX] 
2BC8    89 4E F2                  MOV         word ptr -0xe[BP],CX 
2BCB    89 CB                     MOV         BX,CX 
2BCD    31 C9                     XOR         CX,CX 
2BCF    9A 00 00 00 00            CALL        __I4D 
2BD4    89 46 46                  MOV         word ptr 0x46[BP],AX 
2BD7    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
2BDA    05 08 00                  ADD         AX,0x0008 
2BDD    99                        CWD         
2BDE    89 FB                     MOV         BX,DI 
2BE0    31 C9                     XOR         CX,CX 
2BE2    9A 00 00 00 00            CALL        __I4M 
2BE7    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
2BEA    31 C9                     XOR         CX,CX 
2BEC    9A 00 00 00 00            CALL        __I4D 
2BF1    89 46 48                  MOV         word ptr 0x48[BP],AX 
2BF4    3B 04                     CMP         AX,word ptr [SI] 
2BF6    76 05                     JBE         L$517 
2BF8    8B 04                     MOV         AX,word ptr [SI] 
2BFA    89 46 48                  MOV         word ptr 0x48[BP],AX 
2BFD                          L$517:
2BFD    8B 46 46                  MOV         AX,word ptr 0x46[BP] 
2C00    3B 46 48                  CMP         AX,word ptr 0x48[BP] 
2C03    7D 98                     JGE         L$515 
2C05    B1 03                     MOV         CL,0x03 
2C07    8B 56 54                  MOV         DX,word ptr 0x54[BP] 
2C0A    D3 E2                     SHL         DX,CL 
2C0C    B1 04                     MOV         CL,0x04 
2C0E    8B 46 64                  MOV         AX,word ptr 0x64[BP] 
2C11    D3 E0                     SHL         AX,CL 
2C13    01 D0                     ADD         AX,DX 
2C15    8B 56 CA                  MOV         DX,word ptr -0x36[BP] 
2C18    81 C2 A8 03               ADD         DX,0x03a8 
2C1C    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
2C1F    89 5E 14                  MOV         word ptr 0x14[BP],BX 
2C22    01 C2                     ADD         DX,AX 
2C24    89 56 3C                  MOV         word ptr 0x3c[BP],DX 
2C27    8B 56 CA                  MOV         DX,word ptr -0x36[BP] 
2C2A    81 C2 A8 05               ADD         DX,0x05a8 
2C2E    89 5E 04                  MOV         word ptr 0x4[BP],BX 
2C31    01 C2                     ADD         DX,AX 
2C33    89 56 40                  MOV         word ptr 0x40[BP],DX 
2C36    8B 56 CA                  MOV         DX,word ptr -0x36[BP] 
2C39    81 C2 A8 04               ADD         DX,0x04a8 
2C3D    89 5E 02                  MOV         word ptr 0x2[BP],BX 
2C40    01 C2                     ADD         DX,AX 
2C42    89 56 34                  MOV         word ptr 0x34[BP],DX 
2C45    8B 46 48                  MOV         AX,word ptr 0x48[BP] 
2C48    2B 46 46                  SUB         AX,word ptr 0x46[BP] 
2C4B    89 46 28                  MOV         word ptr 0x28[BP],AX 
2C4E    C7 46 F6 10 00            MOV         word ptr -0xa[BP],0x0010 
2C53    8B 46 30                  MOV         AX,word ptr 0x30[BP] 
2C56    D1 E0                     SHL         AX,0x01 
2C58    89 46 0C                  MOV         word ptr 0xc[BP],AX 
2C5B    B8 10 00                  MOV         AX,0x0010 
2C5E    2B 46 30                  SUB         AX,word ptr 0x30[BP] 
2C61    89 46 58                  MOV         word ptr 0x58[BP],AX 
2C64    8B 46 38                  MOV         AX,word ptr 0x38[BP] 
2C67    89 46 50                  MOV         word ptr 0x50[BP],AX 
2C6A    EB 09                     JMP         L$519 
2C6C                          L$518:
2C6C    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2C6F    01 46 58                  ADD         word ptr 0x58[BP],AX 
2C72    FF 46 50                  INC         word ptr 0x50[BP] 
2C75                          L$519:
2C75    8B 46 50                  MOV         AX,word ptr 0x50[BP] 
2C78    3B 46 56                  CMP         AX,word ptr 0x56[BP] 
2C7B    7C 03                     JL          L$520 
2C7D    E9 08 FF                  JMP         L$513 
2C80                          L$520:
2C80    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
2C83    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
2C86    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
2C89    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
2C8C    05 08 00                  ADD         AX,0x0008 
2C8F    BB 2E 09                  MOV         BX,0x092e 
2C92    53                        PUSH        BX 
2C93    BB 64 00                  MOV         BX,offset L$573 
2C96    B9 00 00                  MOV         CX,Jpeg_DATA2 
2C99    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
2C9E    89 C6                     MOV         SI,AX 
2CA0    8E DA                     MOV         DS,DX 
2CA2    8B 46 50                  MOV         AX,word ptr 0x50[BP] 
2CA5    BA 07 00                  MOV         DX,0x0007 
2CA8    F7 EA                     IMUL        DX 
2CAA    01 C6                     ADD         SI,AX 
2CAC    16                        PUSH        SS 
2CAD    07                        POP         ES 
2CAE    8D 7E D4                  LEA         DI,-0x2c[BP] 
2CB1    A5                        MOVSW       
2CB2    A5                        MOVSW       
2CB3    A5                        MOVSW       
2CB4    A4                        MOVSB       
2CB5    B8 30 09                  MOV         AX,0x0930 
2CB8    50                        PUSH        AX 
2CB9    BB 7D 00                  MOV         BX,offset L$574 
2CBC    B9 00 00                  MOV         CX,Jpeg_DATA2 
2CBF    8C D2                     MOV         DX,SS 
2CC1    8D 46 D4                  LEA         AX,-0x2c[BP] 
2CC4    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
2CC9    89 56 F8                  MOV         word ptr -0x8[BP],DX 
2CCC    8B 7E 46                  MOV         DI,word ptr 0x46[BP] 
2CCF    01 C7                     ADD         DI,AX 
2CD1    8B 46 50                  MOV         AX,word ptr 0x50[BP] 
2CD4    30 E4                     XOR         AH,AH 
2CD6    24 03                     AND         AL,0x03 
2CD8    D1 E0                     SHL         AX,0x01 
2CDA    D1 E0                     SHL         AX,0x01 
2CDC    16                        PUSH        SS 
2CDD    07                        POP         ES 
2CDE    BA 00 00                  MOV         DX,offset char signed const far ImageDecoder::colourDitherMatrix[] 
2CE1    01 C2                     ADD         DX,AX 
2CE3    89 56 18                  MOV         word ptr 0x18[BP],DX 
2CE6    C7 46 10 10 00            MOV         word ptr 0x10[BP],0x0010 
2CEB    8B 46 28                  MOV         AX,word ptr 0x28[BP] 
2CEE    D1 E0                     SHL         AX,0x01 
2CF0    89 46 24                  MOV         word ptr 0x24[BP],AX 
2CF3    BA 10 00                  MOV         DX,0x0010 
2CF6    2B 56 28                  SUB         DX,word ptr 0x28[BP] 
2CF9    31 F6                     XOR         SI,SI 
2CFB    8B 46 46                  MOV         AX,word ptr 0x46[BP] 
2CFE    89 46 42                  MOV         word ptr 0x42[BP],AX 
2D01    EB 06                     JMP         L$522 
2D03                          L$521:
2D03    03 56 10                  ADD         DX,word ptr 0x10[BP] 
2D06    FF 46 42                  INC         word ptr 0x42[BP] 
2D09                          L$522:
2D09    8B 46 42                  MOV         AX,word ptr 0x42[BP] 
2D0C    3B 46 48                  CMP         AX,word ptr 0x48[BP] 
2D0F    7D 41                     JGE         L$523 
2D11    8E 5E 14                  MOV         DS,word ptr 0x14[BP] 
2D14    8B 5E 3C                  MOV         BX,word ptr 0x3c[BP] 
2D17    01 F3                     ADD         BX,SI 
2D19    8A 0F                     MOV         CL,byte ptr [BX] 
2D1B    30 ED                     XOR         CH,CH 
2D1D    8E 5E 04                  MOV         DS,word ptr 0x4[BP] 
2D20    8B 5E 40                  MOV         BX,word ptr 0x40[BP] 
2D23    01 F3                     ADD         BX,SI 
2D25    8A 07                     MOV         AL,byte ptr [BX] 
2D27    88 46 7C                  MOV         byte ptr 0x7c[BP],AL 
2D2A    8E 5E 02                  MOV         DS,word ptr 0x2[BP] 
2D2D    8B 5E 34                  MOV         BX,word ptr 0x34[BP] 
2D30    01 F3                     ADD         BX,SI 
2D32    8A 07                     MOV         AL,byte ptr [BX] 
2D34    88 46 7A                  MOV         byte ptr 0x7a[BP],AL 
2D37    8B 46 42                  MOV         AX,word ptr 0x42[BP] 
2D3A    30 E4                     XOR         AH,AH 
2D3C    24 03                     AND         AL,0x03 
2D3E    06                        PUSH        ES 
2D3F    1F                        POP         DS 
2D40    8B 5E 18                  MOV         BX,word ptr 0x18[BP] 
2D43    01 C3                     ADD         BX,AX 
2D45    8A 07                     MOV         AL,byte ptr [BX] 
2D47    98                        CBW         
2D48    01 C8                     ADD         AX,CX 
2D4A    85 C0                     TEST        AX,AX 
2D4C    7D 06                     JGE         L$524 
2D4E    31 C0                     XOR         AX,AX 
2D50    EB 0A                     JMP         L$525 
2D52                          L$523:
2D52    EB 5C                     JMP         L$528 
2D54                          L$524:
2D54    3D FF 00                  CMP         AX,0x00ff 
2D57    7E 03                     JLE         L$525 
2D59    B8 FF 00                  MOV         AX,0x00ff 
2D5C                          L$525:
2D5C    8A 5E 7C                  MOV         BL,byte ptr 0x7c[BP] 
2D5F    80 E3 E0                  AND         BL,0xe0 
2D62    30 FF                     XOR         BH,BH 
2D64    D1 FB                     SAR         BX,0x01 
2D66    D1 FB                     SAR         BX,0x01 
2D68    30 E4                     XOR         AH,AH 
2D6A    24 E0                     AND         AL,0xe0 
2D6C    D1 E0                     SHL         AX,0x01 
2D6E    09 D8                     OR          AX,BX 
2D70    89 46 F0                  MOV         word ptr -0x10[BP],AX 
2D73    8A 46 7A                  MOV         AL,byte ptr 0x7a[BP] 
2D76    30 E4                     XOR         AH,AH 
2D78    B1 05                     MOV         CL,0x05 
2D7A    D3 F8                     SAR         AX,CL 
2D7C    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
2D7F    09 C3                     OR          BX,AX 
2D81    B8 00 00                  MOV         AX,seg char unsigned far YCbCrToRGB[] 
2D84    8E D8                     MOV         DS,AX 
2D86    8A 87 00 00               MOV         AL,byte ptr char unsigned far YCbCrToRGB[][BX] 
2D8A    30 E4                     XOR         AH,AH 
2D8C    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
2D91    8B 4F 0C                  MOV         CX,word ptr 0xc[BX] 
2D94    8E 5F 0E                  MOV         DS,word ptr 0xe[BX] 
2D97    89 CB                     MOV         BX,CX 
2D99    01 C3                     ADD         BX,AX 
2D9B    8A 07                     MOV         AL,byte ptr [BX] 
2D9D    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
2DA0    88 05                     MOV         byte ptr [DI],AL 
2DA2    47                        INC         DI 
2DA3                          L$526:
2DA3    85 D2                     TEST        DX,DX 
2DA5    7F 03                     JG          L$527 
2DA7    E9 59 FF                  JMP         L$521 
2DAA                          L$527:
2DAA    46                        INC         SI 
2DAB    2B 56 24                  SUB         DX,word ptr 0x24[BP] 
2DAE    EB F3                     JMP         L$526 
2DB0                          L$528:
2DB0    8C D2                     MOV         DX,SS 
2DB2    8D 46 D4                  LEA         AX,-0x2c[BP] 
2DB5    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
2DBA    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
2DBD                          L$529:
2DBD    83 7E 58 00               CMP         word ptr 0x58[BP],0x0000 
2DC1    7F 03                     JG          L$530 
2DC3    E9 A6 FE                  JMP         L$518 
2DC6                          L$530:
2DC6    83 46 3C 08               ADD         word ptr 0x3c[BP],0x0008 
2DCA    83 46 34 08               ADD         word ptr 0x34[BP],0x0008 
2DCE    83 46 40 08               ADD         word ptr 0x40[BP],0x0008 
2DD2    29 46 58                  SUB         word ptr 0x58[BP],AX 
2DD5    EB E6                     JMP         L$529 
2DD7                          L$531:
2DD7    8B 07                     MOV         AX,word ptr [BX] 
2DD9    8E 46 C8                  MOV         ES,word ptr -0x38[BP] 
2DDC    26 3B 84 22 0B            CMP         AX,word ptr ES:0xb22[SI] 
2DE1    75 5C                     JNE         L$535 
2DE3    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
2DE6    06                        PUSH        ES 
2DE7    1F                        POP         DS 
2DE8    89 F3                     MOV         BX,SI 
2DEA    3B 87 24 0B               CMP         AX,word ptr 0xb24[BX] 
2DEE    75 4F                     JNE         L$535 
2DF0    C7 46 74 00 00            MOV         word ptr 0x74[BP],0x0000 
2DF5    EB 04                     JMP         L$533 
2DF7                          L$532:
2DF7    83 46 74 08               ADD         word ptr 0x74[BP],0x0008 
2DFB                          L$533:
2DFB    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
2DFE    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
2E01    8A 87 43 0B               MOV         AL,byte ptr 0xb43[BX] 
2E05    30 E4                     XOR         AH,AH 
2E07    3B 46 74                  CMP         AX,word ptr 0x74[BP] 
2E0A    7E 36                     JLE         L$536 
2E0C    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
2E0F    8B 76 CA                  MOV         SI,word ptr -0x36[BP] 
2E12    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
2E15    8B 46 76                  MOV         AX,word ptr 0x76[BP] 
2E18    03 46 74                  ADD         AX,word ptr 0x74[BP] 
2E1B    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
2E1E    29 C2                     SUB         DX,AX 
2E20    89 D0                     MOV         AX,DX 
2E22    83 FA 08                  CMP         DX,0x0008 
2E25    76 03                     JBE         L$534 
2E27    B8 08 00                  MOV         AX,0x0008 
2E2A                          L$534:
2E2A    89 46 26                  MOV         word ptr 0x26[BP],AX 
2E2D    8B 56 76                  MOV         DX,word ptr 0x76[BP] 
2E30    03 56 74                  ADD         DX,word ptr 0x74[BP] 
2E33    01 C2                     ADD         DX,AX 
2E35    89 56 5C                  MOV         word ptr 0x5c[BP],DX 
2E38    C7 46 62 00 00            MOV         word ptr 0x62[BP],0x0000 
2E3D    EB 0A                     JMP         L$538 
2E3F                          L$535:
2E3F    E9 3C 01                  JMP         L$546 
2E42                          L$536:
2E42    E9 B1 03                  JMP         L$567 
2E45                          L$537:
2E45    83 46 62 08               ADD         word ptr 0x62[BP],0x0008 
2E49                          L$538:
2E49    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
2E4C    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
2E4F    8A 87 42 0B               MOV         AL,byte ptr 0xb42[BX] 
2E53    30 E4                     XOR         AH,AH 
2E55    3B 46 62                  CMP         AX,word ptr 0x62[BP] 
2E58    7E 9D                     JLE         L$532 
2E5A    B1 03                     MOV         CL,0x03 
2E5C    8B 56 62                  MOV         DX,word ptr 0x62[BP] 
2E5F    D3 E2                     SHL         DX,CL 
2E61    B1 04                     MOV         CL,0x04 
2E63    8B 46 74                  MOV         AX,word ptr 0x74[BP] 
2E66    D3 E0                     SHL         AX,CL 
2E68    01 D0                     ADD         AX,DX 
2E6A    8D 97 A8 03               LEA         DX,0x3a8[BX] 
2E6E    8C 5E 1E                  MOV         word ptr 0x1e[BP],DS 
2E71    01 C2                     ADD         DX,AX 
2E73    89 56 52                  MOV         word ptr 0x52[BP],DX 
2E76    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
2E79    8B 76 CA                  MOV         SI,word ptr -0x36[BP] 
2E7C    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
2E7F    8B 46 72                  MOV         AX,word ptr 0x72[BP] 
2E82    03 46 62                  ADD         AX,word ptr 0x62[BP] 
2E85    8B 17                     MOV         DX,word ptr [BX] 
2E87    29 C2                     SUB         DX,AX 
2E89    89 D0                     MOV         AX,DX 
2E8B    83 FA 08                  CMP         DX,0x0008 
2E8E    76 03                     JBE         L$539 
2E90    B8 08 00                  MOV         AX,0x0008 
2E93                          L$539:
2E93    89 46 32                  MOV         word ptr 0x32[BP],AX 
2E96    C7 46 68 00 00            MOV         word ptr 0x68[BP],0x0000 
2E9B    EB 18                     JMP         L$541 
2E9D                          L$540:
2E9D    88 17                     MOV         byte ptr [BX],DL 
2E9F    B8 08 00                  MOV         AX,0x0008 
2EA2    2B 46 32                  SUB         AX,word ptr 0x32[BP] 
2EA5    01 46 52                  ADD         word ptr 0x52[BP],AX 
2EA8    8C D2                     MOV         DX,SS 
2EAA    8D 46 CC                  LEA         AX,-0x34[BP] 
2EAD    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
2EB2    FF 46 68                  INC         word ptr 0x68[BP] 
2EB5                          L$541:
2EB5    8B 46 68                  MOV         AX,word ptr 0x68[BP] 
2EB8    3B 46 26                  CMP         AX,word ptr 0x26[BP] 
2EBB    7D 88                     JGE         L$537 
2EBD    30 E4                     XOR         AH,AH 
2EBF    24 0F                     AND         AL,0x0f 
2EC1    B1 04                     MOV         CL,0x04 
2EC3    D3 E0                     SHL         AX,CL 
2EC5    8C 56 FE                  MOV         word ptr -0x2[BP],SS 
2EC8    BA 00 00                  MOV         DX,offset char unsigned const far ImageDecoder::greyDitherMatrix[] 
2ECB    01 C2                     ADD         DX,AX 
2ECD    89 56 16                  MOV         word ptr 0x16[BP],DX 
2ED0    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
2ED3    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
2ED6    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
2ED9    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
2EDC    05 08 00                  ADD         AX,0x0008 
2EDF    BB 76 09                  MOV         BX,0x0976 
2EE2    53                        PUSH        BX 
2EE3    BB 96 00                  MOV         BX,offset L$575 
2EE6    B9 00 00                  MOV         CX,Jpeg_DATA2 
2EE9    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
2EEE    89 C1                     MOV         CX,AX 
2EF0    8E DA                     MOV         DS,DX 
2EF2    8B 46 76                  MOV         AX,word ptr 0x76[BP] 
2EF5    03 46 68                  ADD         AX,word ptr 0x68[BP] 
2EF8    03 46 74                  ADD         AX,word ptr 0x74[BP] 
2EFB    BA 07 00                  MOV         DX,0x0007 
2EFE    F7 EA                     IMUL        DX 
2F00    89 C6                     MOV         SI,AX 
2F02    01 CE                     ADD         SI,CX 
2F04    16                        PUSH        SS 
2F05    07                        POP         ES 
2F06    8D 7E CC                  LEA         DI,-0x34[BP] 
2F09    A5                        MOVSW       
2F0A    A5                        MOVSW       
2F0B    A5                        MOVSW       
2F0C    A4                        MOVSB       
2F0D    B8 78 09                  MOV         AX,0x0978 
2F10    50                        PUSH        AX 
2F11    BB AF 00                  MOV         BX,offset L$576 
2F14    B9 00 00                  MOV         CX,Jpeg_DATA2 
2F17    8C D2                     MOV         DX,SS 
2F19    8D 46 CC                  LEA         AX,-0x34[BP] 
2F1C    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
2F21    B1 03                     MOV         CL,0x03 
2F23    8B 5E 72                  MOV         BX,word ptr 0x72[BP] 
2F26    D3 FB                     SAR         BX,CL 
2F28    8E DA                     MOV         DS,DX 
2F2A    01 C3                     ADD         BX,AX 
2F2C    B6 80                     MOV         DH,0x80 
2F2E    30 D2                     XOR         DL,DL 
2F30    31 C0                     XOR         AX,AX 
2F32    EB 03                     JMP         L$543 
2F34                          L$542:
2F34    D0 EE                     SHR         DH,0x01 
2F36    40                        INC         AX 
2F37                          L$543:
2F37    3B 46 32                  CMP         AX,word ptr 0x32[BP] 
2F3A    7C 03                     JL          L$544 
2F3C    E9 5E FF                  JMP         L$540 
2F3F                          L$544:
2F3F    3D 08 00                  CMP         AX,0x0008 
2F42    75 06                     JNE         L$545 
2F44    88 17                     MOV         byte ptr [BX],DL 
2F46    B6 80                     MOV         DH,0x80 
2F48    30 D2                     XOR         DL,DL 
2F4A                          L$545:
2F4A    8E 46 1E                  MOV         ES,word ptr 0x1e[BP] 
2F4D    8B 76 52                  MOV         SI,word ptr 0x52[BP] 
2F50    26 8A 0C                  MOV         CL,byte ptr ES:[SI] 
2F53    88 4E F2                  MOV         byte ptr -0xe[BP],CL 
2F56    C6 46 F3 00               MOV         byte ptr -0xd[BP],0x00 
2F5A    89 C6                     MOV         SI,AX 
2F5C    83 E6 0F                  AND         SI,0x000f 
2F5F    FF 46 52                  INC         word ptr 0x52[BP] 
2F62    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
2F65    03 76 16                  ADD         SI,word ptr 0x16[BP] 
2F68    26 8A 0C                  MOV         CL,byte ptr ES:[SI] 
2F6B    88 4E F0                  MOV         byte ptr -0x10[BP],CL 
2F6E    C6 46 F1 00               MOV         byte ptr -0xf[BP],0x00 
2F72    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
2F75    3B 4E F0                  CMP         CX,word ptr -0x10[BP] 
2F78    7C BA                     JL          L$542 
2F7A    08 F2                     OR          DL,DH 
2F7C    EB B6                     JMP         L$542 
2F7E                          L$546:
2F7E    C7 46 6A 00 00            MOV         word ptr 0x6a[BP],0x0000 
2F83    EB 04                     JMP         L$548 
2F85                          L$547:
2F85    83 46 6A 08               ADD         word ptr 0x6a[BP],0x0008 
2F89                          L$548:
2F89    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
2F8C    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
2F8F    8A 87 43 0B               MOV         AL,byte ptr 0xb43[BX] 
2F93    30 E4                     XOR         AH,AH 
2F95    3B 46 6A                  CMP         AX,word ptr 0x6a[BP] 
2F98    7F 03                     JG          L$550 
2F9A                          L$549:
2F9A    E9 59 02                  JMP         L$567 
2F9D                          L$550:
2F9D    89 DE                     MOV         SI,BX 
2F9F    8B 74 04                  MOV         SI,word ptr 0x4[SI] 
2FA2    8E 5F 06                  MOV         DS,word ptr 0x6[BX] 
2FA5    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
2FA8    89 46 F0                  MOV         word ptr -0x10[BP],AX 
2FAB    8B 46 76                  MOV         AX,word ptr 0x76[BP] 
2FAE    03 46 6A                  ADD         AX,word ptr 0x6a[BP] 
2FB1    89 46 F2                  MOV         word ptr -0xe[BP],AX 
2FB4    99                        CWD         
2FB5    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
2FB8    31 C9                     XOR         CX,CX 
2FBA    9A 00 00 00 00            CALL        __I4M 
2FBF    8E 46 C8                  MOV         ES,word ptr -0x38[BP] 
2FC2    8B 7E CA                  MOV         DI,word ptr -0x36[BP] 
2FC5    26 8B BD 24 0B            MOV         DI,word ptr ES:0xb24[DI] 
2FCA    89 FB                     MOV         BX,DI 
2FCC    31 C9                     XOR         CX,CX 
2FCE    9A 00 00 00 00            CALL        __I4D 
2FD3    89 46 3E                  MOV         word ptr 0x3e[BP],AX 
2FD6    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
2FD9    05 08 00                  ADD         AX,0x0008 
2FDC    99                        CWD         
2FDD    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
2FE0    31 C9                     XOR         CX,CX 
2FE2    9A 00 00 00 00            CALL        __I4M 
2FE7    89 FB                     MOV         BX,DI 
2FE9    31 C9                     XOR         CX,CX 
2FEB    9A 00 00 00 00            CALL        __I4D 
2FF0    89 46 4C                  MOV         word ptr 0x4c[BP],AX 
2FF3    3B 44 02                  CMP         AX,word ptr 0x2[SI] 
2FF6    76 06                     JBE         L$551 
2FF8    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
2FFB    89 46 4C                  MOV         word ptr 0x4c[BP],AX 
2FFE                          L$551:
2FFE    8B 46 3E                  MOV         AX,word ptr 0x3e[BP] 
3001    3B 46 4C                  CMP         AX,word ptr 0x4c[BP] 
3004    7D 94                     JGE         L$549 
3006    8B 46 4C                  MOV         AX,word ptr 0x4c[BP] 
3009    89 46 5C                  MOV         word ptr 0x5c[BP],AX 
300C    2B 46 3E                  SUB         AX,word ptr 0x3e[BP] 
300F    89 46 2C                  MOV         word ptr 0x2c[BP],AX 
3012    C7 46 6C 00 00            MOV         word ptr 0x6c[BP],0x0000 
3017    EB 04                     JMP         L$553 
3019                          L$552:
3019    83 46 6C 08               ADD         word ptr 0x6c[BP],0x0008 
301D                          L$553:
301D    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
3020    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
3023    8A 87 42 0B               MOV         AL,byte ptr 0xb42[BX] 
3027    30 E4                     XOR         AH,AH 
3029    3B 46 6C                  CMP         AX,word ptr 0x6c[BP] 
302C    7F 03                     JG          L$555 
302E                          L$554:
302E    E9 54 FF                  JMP         L$547 
3031                          L$555:
3031    89 DE                     MOV         SI,BX 
3033    8B 74 04                  MOV         SI,word ptr 0x4[SI] 
3036    8E 5F 06                  MOV         DS,word ptr 0x6[BX] 
3039    8B 04                     MOV         AX,word ptr [SI] 
303B    89 46 F2                  MOV         word ptr -0xe[BP],AX 
303E    8B 46 72                  MOV         AX,word ptr 0x72[BP] 
3041    03 46 6C                  ADD         AX,word ptr 0x6c[BP] 
3044    89 46 F0                  MOV         word ptr -0x10[BP],AX 
3047    99                        CWD         
3048    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
304B    31 C9                     XOR         CX,CX 
304D    9A 00 00 00 00            CALL        __I4M 
3052    8E 46 C8                  MOV         ES,word ptr -0x38[BP] 
3055    8B 7E CA                  MOV         DI,word ptr -0x36[BP] 
3058    26 8B BD 22 0B            MOV         DI,word ptr ES:0xb22[DI] 
305D    89 FB                     MOV         BX,DI 
305F    31 C9                     XOR         CX,CX 
3061    9A 00 00 00 00            CALL        __I4D 
3066    89 46 4A                  MOV         word ptr 0x4a[BP],AX 
3069    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
306C    05 08 00                  ADD         AX,0x0008 
306F    99                        CWD         
3070    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
3073    31 C9                     XOR         CX,CX 
3075    9A 00 00 00 00            CALL        __I4M 
307A    89 FB                     MOV         BX,DI 
307C    31 C9                     XOR         CX,CX 
307E    9A 00 00 00 00            CALL        __I4D 
3083    89 46 44                  MOV         word ptr 0x44[BP],AX 
3086    3B 04                     CMP         AX,word ptr [SI] 
3088    76 05                     JBE         L$556 
308A    8B 04                     MOV         AX,word ptr [SI] 
308C    89 46 44                  MOV         word ptr 0x44[BP],AX 
308F                          L$556:
308F    8B 46 4A                  MOV         AX,word ptr 0x4a[BP] 
3092    3B 46 44                  CMP         AX,word ptr 0x44[BP] 
3095    7D 97                     JGE         L$554 
3097    B1 03                     MOV         CL,0x03 
3099    8B 56 6C                  MOV         DX,word ptr 0x6c[BP] 
309C    D3 E2                     SHL         DX,CL 
309E    B1 04                     MOV         CL,0x04 
30A0    8B 46 6A                  MOV         AX,word ptr 0x6a[BP] 
30A3    D3 E0                     SHL         AX,CL 
30A5    01 D0                     ADD         AX,DX 
30A7    8B 56 CA                  MOV         DX,word ptr -0x36[BP] 
30AA    81 C2 A8 03               ADD         DX,0x03a8 
30AE    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
30B1    89 5E 12                  MOV         word ptr 0x12[BP],BX 
30B4    01 C2                     ADD         DX,AX 
30B6    89 56 36                  MOV         word ptr 0x36[BP],DX 
30B9    8B 46 44                  MOV         AX,word ptr 0x44[BP] 
30BC    2B 46 4A                  SUB         AX,word ptr 0x4a[BP] 
30BF    89 46 2E                  MOV         word ptr 0x2e[BP],AX 
30C2    C7 46 0E 10 00            MOV         word ptr 0xe[BP],0x0010 
30C7    8B 46 2C                  MOV         AX,word ptr 0x2c[BP] 
30CA    D1 E0                     SHL         AX,0x01 
30CC    89 46 22                  MOV         word ptr 0x22[BP],AX 
30CF    B8 10 00                  MOV         AX,0x0010 
30D2    2B 46 2C                  SUB         AX,word ptr 0x2c[BP] 
30D5    89 46 5A                  MOV         word ptr 0x5a[BP],AX 
30D8    8B 46 3E                  MOV         AX,word ptr 0x3e[BP] 
30DB    89 46 4E                  MOV         word ptr 0x4e[BP],AX 
30DE    EB 09                     JMP         L$558 
30E0                          L$557:
30E0    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
30E3    01 46 5A                  ADD         word ptr 0x5a[BP],AX 
30E6    FF 46 4E                  INC         word ptr 0x4e[BP] 
30E9                          L$558:
30E9    8B 46 4E                  MOV         AX,word ptr 0x4e[BP] 
30EC    3B 46 4C                  CMP         AX,word ptr 0x4c[BP] 
30EF    7C 03                     JL          L$559 
30F1    E9 25 FF                  JMP         L$552 
30F4                          L$559:
30F4    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
30F7    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
30FA    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
30FD    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
3100    05 08 00                  ADD         AX,0x0008 
3103    BB BF 09                  MOV         BX,0x09bf 
3106    53                        PUSH        BX 
3107    BB C8 00                  MOV         BX,offset L$577 
310A    B9 00 00                  MOV         CX,Jpeg_DATA2 
310D    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
3112    89 C6                     MOV         SI,AX 
3114    8E DA                     MOV         DS,DX 
3116    8B 46 4E                  MOV         AX,word ptr 0x4e[BP] 
3119    BA 07 00                  MOV         DX,0x0007 
311C    F7 EA                     IMUL        DX 
311E    01 C6                     ADD         SI,AX 
3120    16                        PUSH        SS 
3121    07                        POP         ES 
3122    8D 7E DC                  LEA         DI,-0x24[BP] 
3125    A5                        MOVSW       
3126    A5                        MOVSW       
3127    A5                        MOVSW       
3128    A4                        MOVSB       
3129    B8 C1 09                  MOV         AX,0x09c1 
312C    50                        PUSH        AX 
312D    BB E1 00                  MOV         BX,offset L$578 
3130    B9 00 00                  MOV         CX,Jpeg_DATA2 
3133    8C D2                     MOV         DX,SS 
3135    8D 46 DC                  LEA         AX,-0x24[BP] 
3138    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
313D    89 46 F4                  MOV         word ptr -0xc[BP],AX 
3140    89 56 08                  MOV         word ptr 0x8[BP],DX 
3143    8B 46 4E                  MOV         AX,word ptr 0x4e[BP] 
3146    30 E4                     XOR         AH,AH 
3148    24 0F                     AND         AL,0x0f 
314A    B1 04                     MOV         CL,0x04 
314C    D3 E0                     SHL         AX,CL 
314E    16                        PUSH        SS 
314F    07                        POP         ES 
3150    BA 00 00                  MOV         DX,offset char unsigned const far ImageDecoder::greyDitherMatrix[] 
3153    01 C2                     ADD         DX,AX 
3155    89 56 1C                  MOV         word ptr 0x1c[BP],DX 
3158    C7 46 EC 10 00            MOV         word ptr -0x14[BP],0x0010 
315D    8B 46 2E                  MOV         AX,word ptr 0x2e[BP] 
3160    D1 E0                     SHL         AX,0x01 
3162    89 46 0A                  MOV         word ptr 0xa[BP],AX 
3165    BE 10 00                  MOV         SI,0x0010 
3168    2B 76 2E                  SUB         SI,word ptr 0x2e[BP] 
316B    31 FF                     XOR         DI,DI 
316D    8B 46 4A                  MOV         AX,word ptr 0x4a[BP] 
3170    88 C1                     MOV         CL,AL 
3172    80 E1 07                  AND         CL,0x07 
3175    BA 80 00                  MOV         DX,0x0080 
3178    D3 FA                     SAR         DX,CL 
317A    EB 04                     JMP         L$561 
317C                          L$560:
317C    03 76 EC                  ADD         SI,word ptr -0x14[BP] 
317F    40                        INC         AX 
3180                          L$561:
3180    3B 46 44                  CMP         AX,word ptr 0x44[BP] 
3183    7D 52                     JGE         L$564 
3185    8E 5E 12                  MOV         DS,word ptr 0x12[BP] 
3188    8B 5E 36                  MOV         BX,word ptr 0x36[BP] 
318B    01 FB                     ADD         BX,DI 
318D    8A 0F                     MOV         CL,byte ptr [BX] 
318F    30 ED                     XOR         CH,CH 
3191    89 C3                     MOV         BX,AX 
3193    30 E7                     XOR         BH,AH 
3195    80 E3 0F                  AND         BL,0x0f 
3198    89 5E F0                  MOV         word ptr -0x10[BP],BX 
319B    06                        PUSH        ES 
319C    1F                        POP         DS 
319D    8B 5E 1C                  MOV         BX,word ptr 0x1c[BP] 
31A0    03 5E F0                  ADD         BX,word ptr -0x10[BP] 
31A3    8A 1F                     MOV         BL,byte ptr [BX] 
31A5    30 FF                     XOR         BH,BH 
31A7    39 D9                     CMP         CX,BX 
31A9    7D 1A                     JGE         L$562 
31AB    B1 03                     MOV         CL,0x03 
31AD    89 C3                     MOV         BX,AX 
31AF    D3 FB                     SAR         BX,CL 
31B1    89 D9                     MOV         CX,BX 
31B3    8E 5E 08                  MOV         DS,word ptr 0x8[BP] 
31B6    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
31B9    01 CB                     ADD         BX,CX 
31BB    8A 37                     MOV         DH,byte ptr [BX] 
31BD    88 D1                     MOV         CL,DL 
31BF    F6 D1                     NOT         CL 
31C1    20 CE                     AND         DH,CL 
31C3    88 37                     MOV         byte ptr [BX],DH 
31C5                          L$562:
31C5    D0 EA                     SHR         DL,0x01 
31C7    84 D2                     TEST        DL,DL 
31C9    75 02                     JNE         L$563 
31CB    B2 80                     MOV         DL,0x80 
31CD                          L$563:
31CD    85 F6                     TEST        SI,SI 
31CF    7E AB                     JLE         L$560 
31D1    47                        INC         DI 
31D2    2B 76 0A                  SUB         SI,word ptr 0xa[BP] 
31D5    EB F6                     JMP         L$563 
31D7                          L$564:
31D7    8C D2                     MOV         DX,SS 
31D9    8D 46 DC                  LEA         AX,-0x24[BP] 
31DC    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
31E1    8B 46 22                  MOV         AX,word ptr 0x22[BP] 
31E4                          L$565:
31E4    83 7E 5A 00               CMP         word ptr 0x5a[BP],0x0000 
31E8    7F 03                     JG          L$566 
31EA    E9 F3 FE                  JMP         L$557 
31ED                          L$566:
31ED    83 46 36 08               ADD         word ptr 0x36[BP],0x0008 
31F1    29 46 5A                  SUB         word ptr 0x5a[BP],AX 
31F4    EB EE                     JMP         L$565 
31F6                          L$567:
31F6    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
31F9    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
31FC    FF 87 5A 0C               INC         word ptr 0xc5a[BX] 
3200    8B 87 5A 0C               MOV         AX,word ptr 0xc5a[BX] 
3204    3B 87 44 0B               CMP         AX,word ptr 0xb44[BX] 
3208    75 10                     JNE         L$568 
320A    C7 87 5A 0C 00 00         MOV         word ptr 0xc5a[BX],0x0000 
3210    FF 87 5C 0C               INC         word ptr 0xc5c[BX] 
3214    8B 46 5C                  MOV         AX,word ptr 0x5c[BP] 
3217    89 47 02                  MOV         word ptr 0x2[BX],AX 
321A                          L$568:
321A    8D A6 80 00               LEA         SP,0x80[BP] 
321E    E9 72 E3                  JMP         L$257 

Routine Size: 2458 bytes,    Routine Base: Jpeg_TEXT + 2887

No disassembly errors

List of external references

SYMBOL
-------
__I4D			2B3E 2B5B 2BD0 2BED 2FCF 2FEC 3062 307F 
__I4M			0CB6 17AE 17D3 17F6 1828 1870 1988 19AD 19D0 1A08 1A51 2B27 2B51 2BB9 2BE3 2FBB 2FE3 304E 3076 
bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned )
			00E7 012D 025A 051F 05E3 0685 0723 07E2 088E 0917 09E2 0A05 0A95 
bool far ImageDecoder::SkipBytes( char unsigned far * far *, int unsigned far &, int unsigned )
			0203 0B45 
bool far JpegDecoder::FindIntervalMarker()
			129A 
bool far JpegDecoder::GetBit( char unsigned far & )
			1005 1179 11C2 
bool far JpegDecoder::GetBits( char unsigned, short unsigned far & )
			136A 144C 
bool far JpegDecoder::HuffDecode( JpegDecoder::HuffTableT const far *, char unsigned const far *, char unsigned far & )
			134A 142C 
bool far JpegDecoder::InitFrame()
			05A6 
bool far JpegDecoder::ProcessMCU()
			0C04 
char signed const far ImageDecoder::colourDitherMatrix[]
			29EB 2CDF 
char signed const far ZAG[]
			1496 14D5 1516 155E 
char unsigned const far gWinogradQuant[]
			0CB1 
char unsigned const far ImageDecoder::greyDitherMatrix[]
			2EC9 3151 
char unsigned far JpegDecoder::CheckHuffTables()
			0B62 
char unsigned far JpegDecoder::CheckQuantTables()
			0B72 
char unsigned far YCbCrToRGB[]
			2A7C 2A82 2D82 2D88 
MemBlockAllocator far MemoryManager::pageBlockAllocator
			02F9 037C 
MemBlockHandle far MemBlockAllocator::Allocate( short unsigned )
			0301 0384 
memcpy_			0EA4 0F11 
memset_			03E5 
short far JpegDecoder::HuffExtend( short unsigned, char unsigned )
			1381 14BA 
uint16_be far & far uint16_be::operator =( uint16_be const far & )
			01C5 04DA 0611 06AA 0748 0856 0977 0A2A 0ABB 
VideoDriver far * far Platform::video
			2A89 2D8F 
void (far * const far __vftbl[])()
			001F 0024 
void (far * const far __vftbl[])()
			0040 0045 
void far * far MemBlockHandle::GetPtr()
			0440 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			0355 041D 2A11 2A42 2C9A 2CC5 2EEA 2F1D 310E 3139 
void far ImageDecoder::CalculateImageDimensions( int, int )
			02AE 
void far JpegDecoder::BlitBlock()
			0C2B 
void far JpegDecoder::CopyValues( char unsigned far * )
			2706 
void far JpegDecoder::CreateWinogradQuant( short far * )
			09A6 
void far JpegDecoder::FillBitBuffer( char unsigned far * far *, int unsigned far & )
			0BF0 
void far JpegDecoder::HuffCreate( char unsigned const far *, JpegDecoder::HuffTableT far * )
			07A7 
void far JpegDecoder::idctCols()
			2679 
void far JpegDecoder::idctRows()
			2670 
void far JpegDecoder::RestoreBitBufferState()
			0C7B 
void far JpegDecoder::SaveBitBufferState()
			0BFA 
void far JpegDecoder::TransformBlock( char unsigned )
			157C 
void far JpegDecoder::UpsampleValues( int, char unsigned far * )
			27D7 27E9 27F9 280D 281E 2830 2842 
void far JpegDecoder::UpsampleValuesH( int, char unsigned far * )
			2776 2788 2798 
void far JpegDecoder::UpsampleValuesV( int, char unsigned far * )
			2734 2744 2754 
void far MemBlockHandle::Commit()
			03D1 03EF 29CE 2DB6 2EAE 31DD 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 PARA USE16 00000080 bytes
0000                          char unsigned const far gWinogradQuant[]:
0000    80 B2 B2 A7 F6 A7 97 E8 E8 97 80 D1 DB D1 80 65 ...............e
0010    B2 C5 C5 B2 65 45 8B A7 B1 A7 8B 45 23 60 83 97 ....eE.....E#`..
0020    97 83 60 23 31 5B 76 80 76 5B 31 2E 51 65 65 51 ..`#1[v.v[1.QeeQ
0030    2E 2A 45 4F 45 2A 23 36 36 23 1C 25 1C 13 13 0A .*EOE*#66#.%....
0040                          char signed const far ZAG[]:
0040    00 01 08 10 09 02 03 0A 11 18 20 19 12 0B 04 05 .......... .....
0050    0C 13 1A 21 28 30 29 22 1B 14 0D 06 07 0E 15 1C ...!(0)"........
0060    23 2A 31 38 39 32 2B 24 1D 16 0F 17 1E 25 2C 33 #*1892+$.....%,3
0070    3A 3B 34 2D 26 1F 27 2E 35 3C 3D 36 2F 37 3E 3F :;4-&.'.5<=6/7>?

Segment: _DATA BYTE USE16 00000000 bytes

Segment: _BSS BYTE USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Jpeg_DATA1 PARA USE16 00000000 bytes

Segment: Jpeg_DATA2 BYTE USE16 000000FA bytes
0000                          L$569:
0000    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
0010    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
0019                          L$570:
0019    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
0029    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
0032                          L$571:
0032    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
0042    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
004B                          L$572:
004B    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
005B    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
0064                          L$573:
0064    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
0074    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
007D                          L$574:
007D    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
008D    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
0096                          L$575:
0096    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
00A6    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
00AF                          L$576:
00AF    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
00BF    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
00C8                          L$577:
00C8    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
00D8    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.
00E1                          L$578:
00E1    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
00F1    4A 70 65 67 2E 63 70 70 00                      Jpeg.cpp.

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Jpeg_DATA1' 00000008 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far ImageDecoder::Process( char unsigned far *, int unsigned )

File contains no line numbers.
Comdat: uint16_be far & far uint16_be::operator =( uint16_be const far & ) SEGMENT ANY 'Jpeg_TEXT' 0000000E bytes
0000                          uint16_be far & far uint16_be::operator =( uint16_be const far & ):
0000    56                        PUSH        SI 
0001    89 C6                     MOV         SI,AX 
0003    8E DA                     MOV         DS,DX 
0005    8E C1                     MOV         ES,CX 
0007    26 8B 1F                  MOV         BX,word ptr ES:[BX] 
000A    89 1C                     MOV         word ptr [SI],BX 
000C    5E                        POP         SI 
000D    CB                        RETF        

Routine Size: 14 bytes,    Routine Base: W?$aa:uint16_be$f(rfx$0$)rf$0$ + 0000

No disassembly errors

List of external references

SYMBOL
-------

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Jpeg_DATA1' 00000008 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far JpegDecoder::Process( char unsigned far *, int unsigned )

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
bool far JpegDecoder::FindIntervalMarker()
			Jpeg_TEXT		000011FB
bool far JpegDecoder::GetBit( char unsigned far & )
			Jpeg_TEXT		00000F2B
bool far JpegDecoder::GetBits( char unsigned, short unsigned far & )
			Jpeg_TEXT		00000FD7
bool far JpegDecoder::HuffDecode( JpegDecoder::HuffTableT const far *, char unsigned const far *, char unsigned far & )
			Jpeg_TEXT		0000115C
bool far JpegDecoder::InitFrame()
			Jpeg_TEXT		00001599
bool far JpegDecoder::ProcessMCU()
			Jpeg_TEXT		00001254
char unsigned far * far JpegDecoder::GetHuffVal( char unsigned )
			Jpeg_TEXT		00000D23
char unsigned far JpegDecoder::CheckHuffTables()
			Jpeg_TEXT		00000DAF
char unsigned far JpegDecoder::CheckQuantTables()
			Jpeg_TEXT		00000DFE
far JpegDecoder::JpegDecoder()
			Jpeg_TEXT		00000000
JpegDecoder::HuffTableT far * far JpegDecoder::GetHuffTable( char unsigned )
			Jpeg_TEXT		00000CF7
short far JpegDecoder::GetExtendOffset( char unsigned )
			Jpeg_TEXT		000010DF
short far JpegDecoder::HuffExtend( short unsigned, char unsigned )
			Jpeg_TEXT		0000112C
short unsigned far JpegDecoder::GetExtendTest( char unsigned )
			Jpeg_TEXT		00001072
short unsigned far JpegDecoder::GetMaxHuffCodes( char unsigned )
			Jpeg_TEXT		00000CDA
void far JpegDecoder::BlitBlock()
			Jpeg_TEXT		00002887
void far JpegDecoder::convertCb( char unsigned )
			Jpeg_TEXT		000023F3
void far JpegDecoder::convertCr( char unsigned )
			Jpeg_TEXT		0000249B
void far JpegDecoder::CopyValues( char unsigned far * )
			Jpeg_TEXT		00002548
void far JpegDecoder::copyY( char unsigned )
			Jpeg_TEXT		00002390
void far JpegDecoder::CreateWinogradQuant( short far * )
			Jpeg_TEXT		00000C8E
void far JpegDecoder::FillBitBuffer( char unsigned far * far *, int unsigned far & )
			Jpeg_TEXT		00000E3D
void far JpegDecoder::HuffCreate( char unsigned const far *, JpegDecoder::HuffTableT far * )
			Jpeg_TEXT		00000D3F
void far JpegDecoder::idctCols()
			Jpeg_TEXT		000018DE
void far JpegDecoder::idctRows()
			Jpeg_TEXT		00001729
void far JpegDecoder::Process( char unsigned far *, int unsigned )
			Jpeg_TEXT		000000AE
void far JpegDecoder::RestoreBitBufferState()
			Jpeg_TEXT		0000103B
void far JpegDecoder::SaveBitBufferState()
			Jpeg_TEXT		00001024
void far JpegDecoder::TransformBlock( char unsigned )
			Jpeg_TEXT		0000261E
void far JpegDecoder::upsampleCb( char unsigned, char unsigned )
			Jpeg_TEXT		00001BF4
void far JpegDecoder::upsampleCbH( char unsigned, char unsigned )
			Jpeg_TEXT		00001DB5
void far JpegDecoder::upsampleCbV( char unsigned, char unsigned )
			Jpeg_TEXT		00001EBF
void far JpegDecoder::upsampleCr( char unsigned, char unsigned )
			Jpeg_TEXT		00001FCA
void far JpegDecoder::upsampleCrH( char unsigned, char unsigned )
			Jpeg_TEXT		00002171
void far JpegDecoder::upsampleCrV( char unsigned, char unsigned )
			Jpeg_TEXT		0000227F
void far JpegDecoder::UpsampleValues( int, char unsigned far * )
			Jpeg_TEXT		000025DB
void far JpegDecoder::UpsampleValuesH( int, char unsigned far * )
			Jpeg_TEXT		00002564
void far JpegDecoder::UpsampleValuesV( int, char unsigned far * )
			Jpeg_TEXT		000025A0
