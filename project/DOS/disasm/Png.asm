Module: F:\DOS\MICROWEB\dev\src\Image\Png.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Png_TEXT BYTE USE16 00002591 bytes
0000                          long far PngTicksToMs( long unsigned ):
0000    C3                        RET         
0001                          char unsigned far PngPaethPredictor( char unsigned, char unsigned, char unsigned ):
0001    51                        PUSH        CX 
0002    56                        PUSH        SI 
0003    57                        PUSH        DI 
0004    55                        PUSH        BP 
0005    89 E5                     MOV         BP,SP 
0007    50                        PUSH        AX 
0008    88 C5                     MOV         CH,AL 
000A    88 56 FE                  MOV         byte ptr -0x2[BP],DL 
000D    88 D9                     MOV         CL,BL 
000F    30 E4                     XOR         AH,AH 
0011    89 C2                     MOV         DX,AX 
0013    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0016    89 C3                     MOV         BX,AX 
0018    89 D7                     MOV         DI,DX 
001A    01 C7                     ADD         DI,AX 
001C    88 C8                     MOV         AL,CL 
001E    89 C6                     MOV         SI,AX 
0020    29 C7                     SUB         DI,AX 
0022    89 F8                     MOV         AX,DI 
0024    29 D7                     SUB         DI,DX 
0026    89 FA                     MOV         DX,DI 
0028    89 C7                     MOV         DI,AX 
002A    29 DF                     SUB         DI,BX 
002C    89 FB                     MOV         BX,DI 
002E    29 F0                     SUB         AX,SI 
0030    85 D2                     TEST        DX,DX 
0032    7D 02                     JGE         L$1 
0034    F7 DA                     NEG         DX 
0036                          L$1:
0036    85 DB                     TEST        BX,BX 
0038    7D 02                     JGE         L$2 
003A    F7 DB                     NEG         BX 
003C                          L$2:
003C    85 C0                     TEST        AX,AX 
003E    7D 02                     JGE         L$3 
0040    F7 D8                     NEG         AX 
0042                          L$3:
0042    39 DA                     CMP         DX,BX 
0044    7F 08                     JG          L$4 
0046    39 C2                     CMP         DX,AX 
0048    7F 04                     JG          L$4 
004A    88 E8                     MOV         AL,CH 
004C    EB 0B                     JMP         L$6 
004E                          L$4:
004E    39 C3                     CMP         BX,AX 
0050    7F 05                     JG          L$5 
0052    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0055    EB 02                     JMP         L$6 
0057                          L$5:
0057    88 C8                     MOV         AL,CL 
0059                          L$6:
0059    89 EC                     MOV         SP,BP 
005B    5D                        POP         BP 
005C    5F                        POP         DI 
005D    5E                        POP         SI 
005E    59                        POP         CX 
005F    C3                        RET         
0060                          int unsigned far PngMinSize( int unsigned, int unsigned ):
0060    39 D0                     CMP         AX,DX 
0062    73 01                     JAE         L$7 
0064    C3                        RET         
0065                          L$7:
0065    89 D0                     MOV         AX,DX 
0067    C3                        RET         
0068                          int unsigned far PngChunkTakeSize( int unsigned, long unsigned ):
0068    85 C9                     TEST        CX,CX 
006A    75 04                     JNE         L$8 
006C    39 C3                     CMP         BX,AX 
006E    72 02                     JB          L$9 
0070                          L$8:
0070    89 C3                     MOV         BX,AX 
0072                          L$9:
0072    89 D8                     MOV         AX,BX 
0074    C3                        RET         

Routine Size: 117 bytes,    Routine Base: Png_TEXT + 0000

0075                          far PngDecoder::PngDecoder():
0075    53                        PUSH        BX 
0076    51                        PUSH        CX 
0077    56                        PUSH        SI 
0078    57                        PUSH        DI 
0079    89 C6                     MOV         SI,AX 
007B    89 D7                     MOV         DI,DX 
007D    8E DA                     MOV         DS,DX 
007F    C7 04 00 00               MOV         word ptr [SI],0x0000 
0083    C7 44 02 00 00            MOV         word ptr 0x2[SI],0x0000 
0088    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
008D    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
0092    C6 44 08 00               MOV         byte ptr 0x8[SI],0x00 
0096    C7 44 0A 04 00            MOV         word ptr 0xa[SI],offset void (far * const far __vftbl[])()+0x4 
009B    C7 44 0C 00 00            MOV         word ptr 0xc[SI],seg void (far * const far __vftbl[])() 
00A0    C7 44 0E 00 00            MOV         word ptr 0xe[SI],0x0000 
00A5    C7 44 2E 00 00            MOV         word ptr 0x2e[SI],0x0000 
00AA    C7 44 30 00 00            MOV         word ptr 0x30[SI],0x0000 
00AF    C7 44 32 00 00            MOV         word ptr 0x32[SI],0x0000 
00B4    C7 44 34 00 00            MOV         word ptr 0x34[SI],0x0000 
00B9    C7 44 36 00 00            MOV         word ptr 0x36[SI],0x0000 
00BE    C7 44 38 00 00            MOV         word ptr 0x38[SI],0x0000 
00C3    C6 44 3A 00               MOV         byte ptr 0x3a[SI],0x00 
00C7    C7 44 3C 00 00            MOV         word ptr 0x3c[SI],0x0000 
00CC    C7 44 3E 00 00            MOV         word ptr 0x3e[SI],0x0000 
00D1    C7 44 40 00 00            MOV         word ptr 0x40[SI],0x0000 
00D6    C7 44 42 00 00            MOV         word ptr 0x42[SI],0x0000 
00DB    C7 44 44 00 00            MOV         word ptr 0x44[SI],0x0000 
00E0    C7 44 46 00 00            MOV         word ptr 0x46[SI],0x0000 
00E5    C7 44 48 00 00            MOV         word ptr 0x48[SI],0x0000 
00EA    C7 84 4A 04 00 00         MOV         word ptr 0x44a[SI],0x0000 
00F0    C7 84 4C 04 00 00         MOV         word ptr 0x44c[SI],0x0000 
00F6    C7 84 4E 04 00 00         MOV         word ptr 0x44e[SI],0x0000 
00FC    C7 84 50 04 00 00         MOV         word ptr 0x450[SI],0x0000 
0102    C7 84 52 04 00 00         MOV         word ptr 0x452[SI],0x0000 
0108    C7 84 54 04 00 00         MOV         word ptr 0x454[SI],0x0000 
010E    C7 84 56 04 00 00         MOV         word ptr 0x456[SI],0x0000 
0114    C7 84 58 04 00 00         MOV         word ptr 0x458[SI],0x0000 
011A    C7 84 5A 04 00 00         MOV         word ptr 0x45a[SI],0x0000 
0120    C7 84 5C 04 00 00         MOV         word ptr 0x45c[SI],0x0000 
0126    C7 84 5E 04 00 00         MOV         word ptr 0x45e[SI],0x0000 
012C    C7 84 60 04 00 00         MOV         word ptr 0x460[SI],0x0000 
0132    C7 84 62 04 00 00         MOV         word ptr 0x462[SI],0x0000 
0138    C7 84 64 04 00 00         MOV         word ptr 0x464[SI],0x0000 
013E    C7 44 0A 04 00            MOV         word ptr 0xa[SI],offset void (far * const far __vftbl[])()+0x4 
0143    C7 44 0C 00 00            MOV         word ptr 0xc[SI],seg void (far * const far __vftbl[])() 
0148    05 4A 00                  ADD         AX,0x004a 
014B    B9 00 03                  MOV         CX,0x0300 
014E    31 DB                     XOR         BX,BX 
0150    9A 00 00 00 00            CALL        memset_ 
0155    8D 84 4A 03               LEA         AX,0x34a[SI] 
0159    B9 00 01                  MOV         CX,0x0100 
015C    BB FF 00                  MOV         BX,0x00ff 
015F    89 FA                     MOV         DX,DI 
0161    9A 00 00 00 00            CALL        memset_ 
0166    89 F0                     MOV         AX,SI 
0168    89 FA                     MOV         DX,DI 
016A    E9 85 07                  JMP         L$99 

Routine Size: 248 bytes,    Routine Base: Png_TEXT + 0075

016D                          void far PngDecoder::SetError():
016D    53                        PUSH        BX 
016E    51                        PUSH        CX 
016F    56                        PUSH        SI 
0170    89 C3                     MOV         BX,AX 
0172    89 D1                     MOV         CX,DX 
0174    8E DA                     MOV         DS,DX 
0176    8A 47 3A                  MOV         AL,byte ptr 0x3a[BX] 
0179    30 E4                     XOR         AH,AH 
017B    50                        PUSH        AX 
017C    FF B7 4C 04               PUSH        word ptr 0x44c[BX] 
0180    FF B7 4A 04               PUSH        word ptr 0x44a[BX] 
0184    8A 47 2C                  MOV         AL,byte ptr 0x2c[BX] 
0187    50                        PUSH        AX 
0188    8A 47 46                  MOV         AL,byte ptr 0x46[BX] 
018B    50                        PUSH        AX 
018C    8A 47 47                  MOV         AL,byte ptr 0x47[BX] 
018F    50                        PUSH        AX 
0190    FF 77 02                  PUSH        word ptr 0x2[BX] 
0193    FF 77 44                  PUSH        word ptr 0x44[BX] 
0196    FF 77 42                  PUSH        word ptr 0x42[BX] 
0199    8B 97 5A 04               MOV         DX,word ptr 0x45a[BX] 
019D    30 C0                     XOR         AL,AL 
019F    50                        PUSH        AX 
01A0    52                        PUSH        DX 
01A1    C5 77 04                  LDS         SI,dword ptr 0x4[BX] 
01A4    FF 74 02                  PUSH        word ptr 0x2[SI] 
01A7    FF 34                     PUSH        word ptr [SI] 
01A9    8E D9                     MOV         DS,CX 
01AB    FF 77 3E                  PUSH        word ptr 0x3e[BX] 
01AE    FF 77 3C                  PUSH        word ptr 0x3c[BX] 
01B1    8A 47 38                  MOV         AL,byte ptr 0x38[BX] 
01B4    50                        PUSH        AX 
01B5    8A 47 39                  MOV         AL,byte ptr 0x39[BX] 
01B8    50                        PUSH        AX 
01B9    8A 47 37                  MOV         AL,byte ptr 0x37[BX] 
01BC    50                        PUSH        AX 
01BD    8A 47 36                  MOV         AL,byte ptr 0x36[BX] 
01C0    50                        PUSH        AX 
01C1    FF 77 34                  PUSH        word ptr 0x34[BX] 
01C4    FF 77 32                  PUSH        word ptr 0x32[BX] 
01C7    FF 77 30                  PUSH        word ptr 0x30[BX] 
01CA    FF 77 2E                  PUSH        word ptr 0x2e[BX] 
01CD    8A 47 0F                  MOV         AL,byte ptr 0xf[BX] 
01D0    98                        CBW         
01D1    50                        PUSH        AX 
01D2    8A 47 0E                  MOV         AL,byte ptr 0xe[BX] 
01D5    98                        CBW         
01D6    50                        PUSH        AX 
01D7    B8 00 00                  MOV         AX,Png_DATA2 
01DA    50                        PUSH        AX 
01DB    B8 00 00                  MOV         AX,offset L$351 
01DE    50                        PUSH        AX 
01DF    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
01E4    83 C4 36                  ADD         SP,0x0036 
01E7    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
01EB    D0 E8                     SHR         AL,0x01 
01ED    D0 E8                     SHR         AL,0x01 
01EF    24 01                     AND         AL,0x01 
01F1    74 5F                     JE          L$10 
01F3    8E D9                     MOV         DS,CX 
01F5    8A 47 3A                  MOV         AL,byte ptr 0x3a[BX] 
01F8    30 E4                     XOR         AH,AH 
01FA    50                        PUSH        AX 
01FB    FF B7 4C 04               PUSH        word ptr 0x44c[BX] 
01FF    FF B7 4A 04               PUSH        word ptr 0x44a[BX] 
0203    8A 47 39                  MOV         AL,byte ptr 0x39[BX] 
0206    50                        PUSH        AX 
0207    8A 47 37                  MOV         AL,byte ptr 0x37[BX] 
020A    50                        PUSH        AX 
020B    8A 47 2C                  MOV         AL,byte ptr 0x2c[BX] 
020E    50                        PUSH        AX 
020F    8A 47 46                  MOV         AL,byte ptr 0x46[BX] 
0212    50                        PUSH        AX 
0213    8A 47 47                  MOV         AL,byte ptr 0x47[BX] 
0216    50                        PUSH        AX 
0217    FF 77 02                  PUSH        word ptr 0x2[BX] 
021A    FF 77 44                  PUSH        word ptr 0x44[BX] 
021D    FF 77 42                  PUSH        word ptr 0x42[BX] 
0220    8B 97 5A 04               MOV         DX,word ptr 0x45a[BX] 
0224    30 C0                     XOR         AL,AL 
0226    50                        PUSH        AX 
0227    52                        PUSH        DX 
0228    C5 77 04                  LDS         SI,dword ptr 0x4[BX] 
022B    FF 74 02                  PUSH        word ptr 0x2[SI] 
022E    FF 34                     PUSH        word ptr [SI] 
0230    8E D9                     MOV         DS,CX 
0232    FF 77 3E                  PUSH        word ptr 0x3e[BX] 
0235    FF 77 3C                  PUSH        word ptr 0x3c[BX] 
0238    8A 47 0F                  MOV         AL,byte ptr 0xf[BX] 
023B    98                        CBW         
023C    50                        PUSH        AX 
023D    8A 47 0E                  MOV         AL,byte ptr 0xe[BX] 
0240    98                        CBW         
0241    50                        PUSH        AX 
0242    B8 00 00                  MOV         AX,Png_DATA2 
0245    50                        PUSH        AX 
0246    B8 E2 00                  MOV         AX,offset L$352 
0249    50                        PUSH        AX 
024A    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
024F    83 C4 2A                  ADD         SP,0x002a 
0252                          L$10:
0252    89 D8                     MOV         AX,BX 
0254    89 CA                     MOV         DX,CX 
0256    0E                        PUSH        CS 
0257    E8 00 00                  CALL        void far PngDecoder::Cleanup() 
025A    8E D9                     MOV         DS,CX 
025C    C6 47 08 03               MOV         byte ptr 0x8[BX],0x03 
0260    E9 90 06                  JMP         L$100 

Routine Size: 246 bytes,    Routine Base: Png_TEXT + 016D

0263                          void far PngDecoder::FinishSuccess():
0263    53                        PUSH        BX 
0264    51                        PUSH        CX 
0265    89 C3                     MOV         BX,AX 
0267    89 D1                     MOV         CX,DX 
0269    0E                        PUSH        CS 
026A    E8 00 00                  CALL        void far PngDecoder::Cleanup() 
026D    8E D9                     MOV         DS,CX 
026F    C6 47 08 02               MOV         byte ptr 0x8[BX],0x02 
0273    59                        POP         CX 
0274    5B                        POP         BX 
0275    CB                        RETF        

Routine Size: 19 bytes,    Routine Base: Png_TEXT + 0263

0276                          void far PngDecoder::Cleanup():
0276    53                        PUSH        BX 
0277    51                        PUSH        CX 
0278    89 C3                     MOV         BX,AX 
027A    89 D1                     MOV         CX,DX 
027C    8E DA                     MOV         DS,DX 
027E    8B 87 56 04               MOV         AX,word ptr 0x456[BX] 
0282    8B 97 58 04               MOV         DX,word ptr 0x458[BX] 
0286    85 D2                     TEST        DX,DX 
0288    75 04                     JNE         L$11 
028A    85 C0                     TEST        AX,AX 
028C    74 13                     JE          L$12 
028E                          L$11:
028E    9A 00 00 00 00            CALL        free_ 
0293    8E D9                     MOV         DS,CX 
0295    C7 87 56 04 00 00         MOV         word ptr 0x456[BX],0x0000 
029B    C7 87 58 04 00 00         MOV         word ptr 0x458[BX],0x0000 
02A1                          L$12:
02A1    8E D9                     MOV         DS,CX 
02A3    8B 87 5E 04               MOV         AX,word ptr 0x45e[BX] 
02A7    8B 97 60 04               MOV         DX,word ptr 0x460[BX] 
02AB    85 D2                     TEST        DX,DX 
02AD    75 04                     JNE         L$13 
02AF    85 C0                     TEST        AX,AX 
02B1    74 13                     JE          L$14 
02B3                          L$13:
02B3    9A 00 00 00 00            CALL        free_ 
02B8    8E D9                     MOV         DS,CX 
02BA    C7 87 5E 04 00 00         MOV         word ptr 0x45e[BX],0x0000 
02C0    C7 87 60 04 00 00         MOV         word ptr 0x460[BX],0x0000 
02C6                          L$14:
02C6    8E D9                     MOV         DS,CX 
02C8    8B 87 62 04               MOV         AX,word ptr 0x462[BX] 
02CC    8B 97 64 04               MOV         DX,word ptr 0x464[BX] 
02D0    85 D2                     TEST        DX,DX 
02D2    75 04                     JNE         L$15 
02D4    85 C0                     TEST        AX,AX 
02D6    74 13                     JE          L$16 
02D8                          L$15:
02D8    9A 00 00 00 00            CALL        free_ 
02DD    8E D9                     MOV         DS,CX 
02DF    C7 87 62 04 00 00         MOV         word ptr 0x462[BX],0x0000 
02E5    C7 87 64 04 00 00         MOV         word ptr 0x464[BX],0x0000 
02EB                          L$16:
02EB    59                        POP         CX 
02EC    5B                        POP         BX 
02ED    CB                        RETF        

Routine Size: 120 bytes,    Routine Base: Png_TEXT + 0276

02EE                          void far PngDecoder::Process( char unsigned far *, int unsigned ):
02EE    56                        PUSH        SI 
02EF    57                        PUSH        DI 
02F0    55                        PUSH        BP 
02F1    89 E5                     MOV         BP,SP 
02F3    83 EC 0A                  SUB         SP,0x000a 
02F6    89 C6                     MOV         SI,AX 
02F8    89 56 FE                  MOV         word ptr -0x2[BP],DX 
02FB    89 5E F6                  MOV         word ptr -0xa[BP],BX 
02FE    89 4E F8                  MOV         word ptr -0x8[BP],CX 
0301    8E DA                     MOV         DS,DX 
0303    80 7C 08 01               CMP         byte ptr 0x8[SI],0x01 
0307    75 5A                     JNE         L$23 
0309    EB 49                     JMP         L$22 
030B                          L$17:
030B    B8 08 00                  MOV         AX,0x0008 
030E    50                        PUSH        AX 
030F    8D 7C 10                  LEA         DI,0x10[SI] 
0312    1E                        PUSH        DS 
0313    57                        PUSH        DI 
0314    8D 56 0A                  LEA         DX,0xa[BP] 
0317    16                        PUSH        SS 
0318    52                        PUSH        DX 
0319    8C D1                     MOV         CX,SS 
031B    8D 5E F6                  LEA         BX,-0xa[BP] 
031E    89 F0                     MOV         AX,SI 
0320    8C DA                     MOV         DX,DS 
0322    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
0327    84 C0                     TEST        AL,AL 
0329    74 29                     JE          L$22 
032B    B8 08 00                  MOV         AX,0x0008 
032E    50                        PUSH        AX 
032F    BB 00 00                  MOV         BX,offset char unsigned far pngSignature[] 
0332    8C D1                     MOV         CX,SS 
0334    89 F8                     MOV         AX,DI 
0336    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0339    9A 00 00 00 00            CALL        memcmp_ 
033E    85 C0                     TEST        AX,AX 
0340    74 0B                     JE          L$20 
0342                          L$18:
0342    89 F0                     MOV         AX,SI 
0344    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0347                          L$19:
0347    0E                        PUSH        CS 
0348    E8 00 00                  CALL        void far PngDecoder::SetError() 
034B    EB 16                     JMP         L$23 
034D                          L$20:
034D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0350                          L$21:
0350    C6 44 0E 01               MOV         byte ptr 0xe[SI],0x01 
0354                          L$22:
0354    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
0358    76 09                     JBE         L$23 
035A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
035D    80 7C 08 01               CMP         byte ptr 0x8[SI],0x01 
0361    74 03                     JE          L$24 
0363                          L$23:
0363    E9 0A 03                  JMP         L$67 
0366                          L$24:
0366    8A 44 0E                  MOV         AL,byte ptr 0xe[SI] 
0369    3C 02                     CMP         AL,0x02 
036B    72 11                     JB          L$25 
036D    76 12                     JBE         L$26 
036F    3C 05                     CMP         AL,0x05 
0371    74 11                     JE          L$27 
0373    3C 04                     CMP         AL,0x04 
0375    74 10                     JE          L$28 
0377    3C 03                     CMP         AL,0x03 
0379    75 D9                     JNE         L$22 
037B    E9 9F 02                  JMP         L$60 
037E                          L$25:
037E    E9 DF 02                  JMP         L$64 
0381                          L$26:
0381    E9 4F 02                  JMP         L$55 
0384                          L$27:
0384    E9 BD 02                  JMP         L$63 
0387                          L$28:
0387    8B 5C 2E                  MOV         BX,word ptr 0x2e[SI] 
038A    8B 4C 30                  MOV         CX,word ptr 0x30[SI] 
038D    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0390    E8 D5 FC                  CALL        int unsigned far PngChunkTakeSize( int unsigned, long unsigned ) 
0393    01 46 F6                  ADD         word ptr -0xa[BP],AX 
0396    29 46 0A                  SUB         word ptr 0xa[BP],AX 
0399    31 D2                     XOR         DX,DX 
039B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
039E    29 44 2E                  SUB         word ptr 0x2e[SI],AX 
03A1    19 54 30                  SBB         word ptr 0x30[SI],DX 
03A4    E9 8F 02                  JMP         L$61 
03A7                          L$29:
03A7    B8 08 00                  MOV         AX,0x0008 
03AA    50                        PUSH        AX 
03AB    8C 5E FC                  MOV         word ptr -0x4[BP],DS 
03AE    8D 7C 18                  LEA         DI,0x18[SI] 
03B1    1E                        PUSH        DS 
03B2    57                        PUSH        DI 
03B3    8D 56 0A                  LEA         DX,0xa[BP] 
03B6    16                        PUSH        SS 
03B7    52                        PUSH        DX 
03B8    8C D1                     MOV         CX,SS 
03BA    8D 5E F6                  LEA         BX,-0xa[BP] 
03BD    89 F0                     MOV         AX,SI 
03BF    8C DA                     MOV         DX,DS 
03C1    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
03C6    84 C0                     TEST        AL,AL 
03C8    74 8A                     JE          L$22 
03CA    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
03CD    8A 55 01                  MOV         DL,byte ptr 0x1[DI] 
03D0    30 E4                     XOR         AH,AH 
03D2    8A 35                     MOV         DH,byte ptr [DI] 
03D4    31 DB                     XOR         BX,BX 
03D6    89 56 FA                  MOV         word ptr -0x6[BP],DX 
03D9    8A 45 02                  MOV         AL,byte ptr 0x2[DI] 
03DC    31 D2                     XOR         DX,DX 
03DE    B9 08 00                  MOV         CX,0x0008 
03E1                          L$30:
03E1    D1 E0                     SHL         AX,0x01 
03E3    D1 D2                     RCL         DX,0x01 
03E5    E2 FA                     LOOP        L$30 
03E7    09 C3                     OR          BX,AX 
03E9    0B 56 FA                  OR          DX,word ptr -0x6[BP] 
03EC    8A 45 03                  MOV         AL,byte ptr 0x3[DI] 
03EF    30 E4                     XOR         AH,AH 
03F1    09 D8                     OR          AX,BX 
03F3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
03F6    89 44 2E                  MOV         word ptr 0x2e[SI],AX 
03F9    89 54 30                  MOV         word ptr 0x30[SI],DX 
03FC    C7 44 32 00 00            MOV         word ptr 0x32[SI],0x0000 
0401    C7 44 34 00 00            MOV         word ptr 0x34[SI],0x0000 
0406    C6 44 36 04               MOV         byte ptr 0x36[SI],0x04 
040A    C6 44 0F 00               MOV         byte ptr 0xf[SI],0x00 
040E    B8 04 00                  MOV         AX,0x0004 
0411    50                        PUSH        AX 
0412    8D 7C 1C                  LEA         DI,0x1c[SI] 
0415    BB 9F 01                  MOV         BX,offset L$353 
0418    B9 00 00                  MOV         CX,Png_DATA2 
041B    89 F8                     MOV         AX,DI 
041D    8C DA                     MOV         DX,DS 
041F    9A 00 00 00 00            CALL        memcmp_ 
0424    85 C0                     TEST        AX,AX 
0426    75 0A                     JNE         L$31 
0428    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
042B    C6 44 0F 01               MOV         byte ptr 0xf[SI],0x01 
042F    E9 84 00                  JMP         L$35 
0432                          L$31:
0432    B8 04 00                  MOV         AX,0x0004 
0435    50                        PUSH        AX 
0436    BB A4 01                  MOV         BX,offset L$354 
0439    B9 00 00                  MOV         CX,Png_DATA2 
043C    89 F8                     MOV         AX,DI 
043E    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0441    9A 00 00 00 00            CALL        memcmp_ 
0446    85 C0                     TEST        AX,AX 
0448    75 09                     JNE         L$32 
044A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
044D    C6 44 0F 02               MOV         byte ptr 0xf[SI],0x02 
0451    EB 63                     JMP         L$35 
0453                          L$32:
0453    B8 04 00                  MOV         AX,0x0004 
0456    50                        PUSH        AX 
0457    BB A9 01                  MOV         BX,offset L$355 
045A    B9 00 00                  MOV         CX,Png_DATA2 
045D    89 F8                     MOV         AX,DI 
045F    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0462    9A 00 00 00 00            CALL        memcmp_ 
0467    85 C0                     TEST        AX,AX 
0469    75 09                     JNE         L$33 
046B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
046E    C6 44 0F 03               MOV         byte ptr 0xf[SI],0x03 
0472    EB 42                     JMP         L$35 
0474                          L$33:
0474    B8 04 00                  MOV         AX,0x0004 
0477    50                        PUSH        AX 
0478    BB AE 01                  MOV         BX,offset L$356 
047B    B9 00 00                  MOV         CX,Png_DATA2 
047E    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0481    8D 44 1C                  LEA         AX,0x1c[SI] 
0484    9A 00 00 00 00            CALL        memcmp_ 
0489    85 C0                     TEST        AX,AX 
048B    75 09                     JNE         L$34 
048D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0490    C6 44 0F 04               MOV         byte ptr 0xf[SI],0x04 
0494    EB 20                     JMP         L$35 
0496                          L$34:
0496    B8 04 00                  MOV         AX,0x0004 
0499    50                        PUSH        AX 
049A    BB B3 01                  MOV         BX,offset L$357 
049D    B9 00 00                  MOV         CX,Png_DATA2 
04A0    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
04A3    8D 44 1C                  LEA         AX,0x1c[SI] 
04A6    9A 00 00 00 00            CALL        memcmp_ 
04AB    85 C0                     TEST        AX,AX 
04AD    75 07                     JNE         L$35 
04AF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04B2    C6 44 0F 05               MOV         byte ptr 0xf[SI],0x05 
04B6                          L$35:
04B6    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04B9    80 7C 37 00               CMP         byte ptr 0x37[SI],0x00 
04BD    75 0D                     JNE         L$37 
04BF    80 7C 0F 01               CMP         byte ptr 0xf[SI],0x01 
04C3    74 07                     JE          L$37 
04C5                          L$36:
04C5    89 F0                     MOV         AX,SI 
04C7    8C DA                     MOV         DX,DS 
04C9    E9 7B FE                  JMP         L$19 
04CC                          L$37:
04CC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04CF    8A 44 0F                  MOV         AL,byte ptr 0xf[SI] 
04D2    3C 02                     CMP         AL,0x02 
04D4    74 04                     JE          L$38 
04D6    3C 03                     CMP         AL,0x03 
04D8    75 09                     JNE         L$39 
04DA                          L$38:
04DA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04DD    80 7C 39 00               CMP         byte ptr 0x39[SI],0x00 
04E1    75 E2                     JNE         L$36 
04E3                          L$39:
04E3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04E6    8A 44 0F                  MOV         AL,byte ptr 0xf[SI] 
04E9    3C 05                     CMP         AL,0x05 
04EB    75 23                     JNE         L$42 
04ED    8B 44 30                  MOV         AX,word ptr 0x30[SI] 
04F0    0B 44 2E                  OR          AX,word ptr 0x2e[SI] 
04F3    74 03                     JE          L$41 
04F5                          L$40:
04F5    E9 4A FE                  JMP         L$18 
04F8                          L$41:
04F8    89 F0                     MOV         AX,SI 
04FA    8C DA                     MOV         DX,DS 
04FC    0E                        PUSH        CS 
04FD    E8 00 00                  CALL        bool far PngDecoder::DecodeImage() 
0500    84 C0                     TEST        AL,AL 
0502    74 F1                     JE          L$40 
0504    89 F0                     MOV         AX,SI 
0506    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0509    0E                        PUSH        CS 
050A    E8 00 00                  CALL        void far PngDecoder::FinishSuccess() 
050D    E9 60 01                  JMP         L$67 
0510                          L$42:
0510    3C 01                     CMP         AL,0x01 
0512    75 19                     JNE         L$43 
0514    80 7C 37 00               CMP         byte ptr 0x37[SI],0x00 
0518    75 DB                     JNE         L$40 
051A    83 7C 30 00               CMP         word ptr 0x30[SI],0x0000 
051E    75 D5                     JNE         L$40 
0520    83 7C 2E 0D               CMP         word ptr 0x2e[SI],0x000d 
0524    75 CF                     JNE         L$40 
0526    C6 44 0E 02               MOV         byte ptr 0xe[SI],0x02 
052A    E9 27 FE                  JMP         L$22 
052D                          L$43:
052D    3C 02                     CMP         AL,0x02 
052F    75 38                     JNE         L$47 
0531    8B 44 2E                  MOV         AX,word ptr 0x2e[SI] 
0534    8B 54 30                  MOV         DX,word ptr 0x30[SI] 
0537    BB 03 00                  MOV         BX,0x0003 
053A    31 C9                     XOR         CX,CX 
053C    9A 00 00 00 00            CALL        __U4D 
0541    09 CB                     OR          BX,CX 
0543    75 B0                     JNE         L$40 
0545    83 7C 30 00               CMP         word ptr 0x30[SI],0x0000 
0549    75 AA                     JNE         L$40 
054B    81 7C 2E 00 03            CMP         word ptr 0x2e[SI],0x0300 
0550    77 A3                     JA          L$40 
0552                          L$44:
0552    8B 44 30                  MOV         AX,word ptr 0x30[SI] 
0555    0B 44 2E                  OR          AX,word ptr 0x2e[SI] 
0558    74 0B                     JE          L$46 
055A    B0 03                     MOV         AL,0x03 
055C                          L$45:
055C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
055F    88 44 0E                  MOV         byte ptr 0xe[SI],AL 
0562    E9 EF FD                  JMP         L$22 
0565                          L$46:
0565    B0 05                     MOV         AL,0x05 
0567    EB F3                     JMP         L$45 
0569                          L$47:
0569    3C 03                     CMP         AL,0x03 
056B    75 50                     JNE         L$53 
056D    80 7C 47 00               CMP         byte ptr 0x47[SI],0x00 
0571    75 0F                     JNE         L$50 
0573    83 7C 30 00               CMP         word ptr 0x30[SI],0x0000 
0577    74 03                     JE          L$49 
0579                          L$48:
0579    E9 C6 FD                  JMP         L$18 
057C                          L$49:
057C    83 7C 2E 02               CMP         word ptr 0x2e[SI],0x0002 
0580    75 F7                     JNE         L$48 
0582                          L$50:
0582    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0585    80 7C 47 02               CMP         byte ptr 0x47[SI],0x02 
0589    75 0C                     JNE         L$51 
058B    83 7C 30 00               CMP         word ptr 0x30[SI],0x0000 
058F    75 E8                     JNE         L$48 
0591    83 7C 2E 06               CMP         word ptr 0x2e[SI],0x0006 
0595    75 E2                     JNE         L$48 
0597                          L$51:
0597    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
059A    80 7C 47 03               CMP         byte ptr 0x47[SI],0x03 
059E    75 0D                     JNE         L$52 
05A0    83 7C 30 00               CMP         word ptr 0x30[SI],0x0000 
05A4    75 D3                     JNE         L$48 
05A6    81 7C 2E 00 01            CMP         word ptr 0x2e[SI],0x0100 
05AB    77 CC                     JA          L$48 
05AD                          L$52:
05AD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
05B0    8A 44 47                  MOV         AL,byte ptr 0x47[SI] 
05B3    3C 04                     CMP         AL,0x04 
05B5    74 C2                     JE          L$48 
05B7    3C 06                     CMP         AL,0x06 
05B9    75 97                     JNE         L$44 
05BB    EB BC                     JMP         L$48 
05BD                          L$53:
05BD    3C 04                     CMP         AL,0x04 
05BF    75 06                     JNE         L$54 
05C1    C6 44 39 01               MOV         byte ptr 0x39[SI],0x01 
05C5    EB 8B                     JMP         L$44 
05C7                          L$54:
05C7    8B 44 30                  MOV         AX,word ptr 0x30[SI] 
05CA    0B 44 2E                  OR          AX,word ptr 0x2e[SI] 
05CD    74 96                     JE          L$46 
05CF    B0 04                     MOV         AL,0x04 
05D1    EB 89                     JMP         L$45 
05D3                          L$55:
05D3    B8 0D 00                  MOV         AX,0x000d 
05D6    50                        PUSH        AX 
05D7    8D 44 20                  LEA         AX,0x20[SI] 
05DA    1E                        PUSH        DS 
05DB    50                        PUSH        AX 
05DC    8D 56 0A                  LEA         DX,0xa[BP] 
05DF    16                        PUSH        SS 
05E0    52                        PUSH        DX 
05E1    8C D1                     MOV         CX,SS 
05E3    8D 5E F6                  LEA         BX,-0xa[BP] 
05E6    89 F0                     MOV         AX,SI 
05E8    8C DA                     MOV         DX,DS 
05EA    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
05EF    84 C0                     TEST        AL,AL 
05F1    75 03                     JNE         L$57 
05F3                          L$56:
05F3    E9 5E FD                  JMP         L$22 
05F6                          L$57:
05F6    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
05F9    C7 44 2E 00 00            MOV         word ptr 0x2e[SI],0x0000 
05FE    C7 44 30 00 00            MOV         word ptr 0x30[SI],0x0000 
0603    89 F0                     MOV         AX,SI 
0605    8C DA                     MOV         DX,DS 
0607    0E                        PUSH        CS 
0608    E8 00 00                  CALL        bool far PngDecoder::BeginImage() 
060B    84 C0                     TEST        AL,AL 
060D    75 03                     JNE         L$59 
060F                          L$58:
060F    E9 30 FD                  JMP         L$18 
0612                          L$59:
0612    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0615    80 7C 08 01               CMP         byte ptr 0x8[SI],0x01 
0619    75 55                     JNE         L$67 
061B    EB 21                     JMP         L$62 
061D                          L$60:
061D    8D 56 0A                  LEA         DX,0xa[BP] 
0620    16                        PUSH        SS 
0621    52                        PUSH        DX 
0622    8C D1                     MOV         CX,SS 
0624    8D 5E F6                  LEA         BX,-0xa[BP] 
0627    89 F0                     MOV         AX,SI 
0629    8C DA                     MOV         DX,DS 
062B    0E                        PUSH        CS 
062C    E8 00 00                  CALL        bool far PngDecoder::ProcessChunkData( char unsigned far * far *, int unsigned far & ) 
062F    84 C0                     TEST        AL,AL 
0631    74 DC                     JE          L$58 
0633    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0636                          L$61:
0636    8B 44 30                  MOV         AX,word ptr 0x30[SI] 
0639    0B 44 2E                  OR          AX,word ptr 0x2e[SI] 
063C    75 B5                     JNE         L$56 
063E                          L$62:
063E    C6 44 0E 05               MOV         byte ptr 0xe[SI],0x05 
0642    EB AF                     JMP         L$56 
0644                          L$63:
0644    8A 54 36                  MOV         DL,byte ptr 0x36[SI] 
0647    30 F6                     XOR         DH,DH 
0649    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
064C    E8 00 00                  CALL        int unsigned far PngMinSize( int unsigned, int unsigned ) 
064F    01 46 F6                  ADD         word ptr -0xa[BP],AX 
0652    29 46 0A                  SUB         word ptr 0xa[BP],AX 
0655    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0658    28 44 36                  SUB         byte ptr 0x36[SI],AL 
065B    75 96                     JNE         L$56 
065D    E9 F0 FC                  JMP         L$21 
0660                          L$64:
0660    3C 01                     CMP         AL,0x01 
0662    75 03                     JNE         L$65 
0664    E9 40 FD                  JMP         L$29 
0667                          L$65:
0667    84 C0                     TEST        AL,AL 
0669    75 03                     JNE         L$66 
066B    E9 9D FC                  JMP         L$17 
066E                          L$66:
066E    EB 83                     JMP         L$56 
0670                          L$67:
0670    89 EC                     MOV         SP,BP 
0672    5D                        POP         BP 
0673    5F                        POP         DI 
0674    5E                        POP         SI 
0675    CA 02 00                  RETF        0x0002 

Routine Size: 906 bytes,    Routine Base: Png_TEXT + 02EE

0678                          bool far PngDecoder::BeginImage():
0678    53                        PUSH        BX 
0679    51                        PUSH        CX 
067A    56                        PUSH        SI 
067B    57                        PUSH        DI 
067C    55                        PUSH        BP 
067D    89 E5                     MOV         BP,SP 
067F    83 EC 16                  SUB         SP,0x0016 
0682    89 C6                     MOV         SI,AX 
0684    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0687    8E DA                     MOV         DS,DX 
0689    8D 5C 20                  LEA         BX,0x20[SI] 
068C    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
068F    30 F6                     XOR         DH,DH 
0691    8A 27                     MOV         AH,byte ptr [BX] 
0693    31 FF                     XOR         DI,DI 
0695    89 46 EA                  MOV         word ptr -0x16[BP],AX 
0698    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
069B    30 E4                     XOR         AH,AH 
069D    30 D2                     XOR         DL,DL 
069F    B9 08 00                  MOV         CX,0x0008 
06A2                          L$68:
06A2    D1 E0                     SHL         AX,0x01 
06A4    D1 D2                     RCL         DX,0x01 
06A6    E2 FA                     LOOP        L$68 
06A8    09 C7                     OR          DI,AX 
06AA    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
06AD    09 D0                     OR          AX,DX 
06AF    89 46 FC                  MOV         word ptr -0x4[BP],AX 
06B2    8A 47 03                  MOV         AL,byte ptr 0x3[BX] 
06B5    30 E4                     XOR         AH,AH 
06B7    09 C7                     OR          DI,AX 
06B9    89 7E F8                  MOV         word ptr -0x8[BP],DI 
06BC    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
06BF    89 46 FA                  MOV         word ptr -0x6[BP],AX 
06C2    8D 5C 24                  LEA         BX,0x24[SI] 
06C5    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
06C8    30 F6                     XOR         DH,DH 
06CA    8A 27                     MOV         AH,byte ptr [BX] 
06CC    C7 46 F6 00 00            MOV         word ptr -0xa[BP],0x0000 
06D1    89 46 EA                  MOV         word ptr -0x16[BP],AX 
06D4    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
06D7    30 E4                     XOR         AH,AH 
06D9    30 D2                     XOR         DL,DL 
06DB    B9 08 00                  MOV         CX,0x0008 
06DE                          L$69:
06DE    D1 E0                     SHL         AX,0x01 
06E0    D1 D2                     RCL         DX,0x01 
06E2    E2 FA                     LOOP        L$69 
06E4    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
06E7    09 C1                     OR          CX,AX 
06E9    0B 56 EA                  OR          DX,word ptr -0x16[BP] 
06EC    8A 47 03                  MOV         AL,byte ptr 0x3[BX] 
06EF    30 E4                     XOR         AH,AH 
06F1    09 C8                     OR          AX,CX 
06F3    89 46 F0                  MOV         word ptr -0x10[BP],AX 
06F6    89 56 EC                  MOV         word ptr -0x14[BP],DX 
06F9    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
06FC    09 FB                     OR          BX,DI 
06FE    74 10                     JE          L$70 
0700    89 D3                     MOV         BX,DX 
0702    09 C3                     OR          BX,AX 
0704    74 0A                     JE          L$70 
0706    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
070A    75 04                     JNE         L$70 
070C    85 D2                     TEST        DX,DX 
070E    74 05                     JE          L$71 
0710                          L$70:
0710    30 C0                     XOR         AL,AL 
0712    E9 DA 01                  JMP         L$98 
0715                          L$71:
0715    80 7C 2A 00               CMP         byte ptr 0x2a[SI],0x00 
0719    75 F5                     JNE         L$70 
071B    80 7C 2B 00               CMP         byte ptr 0x2b[SI],0x00 
071F    75 EF                     JNE         L$70 
0721    80 7C 2C 00               CMP         byte ptr 0x2c[SI],0x00 
0725    75 E9                     JNE         L$70 
0727    8A 44 28                  MOV         AL,byte ptr 0x28[SI] 
072A    88 44 46                  MOV         byte ptr 0x46[SI],AL 
072D    8A 44 29                  MOV         AL,byte ptr 0x29[SI] 
0730    88 44 47                  MOV         byte ptr 0x47[SI],AL 
0733    3C 03                     CMP         AL,0x03 
0735    72 38                     JB          L$75 
0737    76 39                     JBE         L$76 
0739    3C 06                     CMP         AL,0x06 
073B    74 63                     JE          L$80 
073D    3C 04                     CMP         AL,0x04 
073F    75 CF                     JNE         L$70 
0741    E9 71 00                  JMP         L$82 
0744                          L$72:
0744    8A 44 46                  MOV         AL,byte ptr 0x46[SI] 
0747    3C 01                     CMP         AL,0x01 
0749    74 10                     JE          L$74 
074B    3C 02                     CMP         AL,0x02 
074D    74 0C                     JE          L$74 
074F    3C 04                     CMP         AL,0x04 
0751    74 08                     JE          L$74 
0753    3C 08                     CMP         AL,0x08 
0755    74 04                     JE          L$74 
0757    3C 10                     CMP         AL,0x10 
0759                          L$73:
0759    75 B5                     JNE         L$70 
075B                          L$74:
075B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
075E    C6 44 48 01               MOV         byte ptr 0x48[SI],0x01 
0762    8A 44 46                  MOV         AL,byte ptr 0x46[SI] 
0765    30 E4                     XOR         AH,AH 
0767    89 46 EE                  MOV         word ptr -0x12[BP],AX 
076A    31 FF                     XOR         DI,DI 
076C    E9 7E 00                  JMP         L$89 
076F                          L$75:
076F    E9 6E 00                  JMP         L$87 
0772                          L$76:
0772    EB 2E                     JMP         L$81 
0774                          L$77:
0774    8A 44 46                  MOV         AL,byte ptr 0x46[SI] 
0777    3C 08                     CMP         AL,0x08 
0779    74 04                     JE          L$78 
077B    3C 10                     CMP         AL,0x10 
077D    75 91                     JNE         L$70 
077F                          L$78:
077F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0782    C6 44 48 03               MOV         byte ptr 0x48[SI],0x03 
0786                          L$79:
0786    8A 44 48                  MOV         AL,byte ptr 0x48[SI] 
0789    30 E4                     XOR         AH,AH 
078B    8A 5C 46                  MOV         BL,byte ptr 0x46[SI] 
078E    30 FF                     XOR         BH,BH 
0790    31 D2                     XOR         DX,DX 
0792    31 C9                     XOR         CX,CX 
0794    9A 00 00 00 00            CALL        __U4M 
0799    89 46 EE                  MOV         word ptr -0x12[BP],AX 
079C    89 D7                     MOV         DI,DX 
079E    EB 4D                     JMP         L$89 
07A0                          L$80:
07A0    EB 2A                     JMP         L$85 
07A2                          L$81:
07A2    8A 44 46                  MOV         AL,byte ptr 0x46[SI] 
07A5    3C 01                     CMP         AL,0x01 
07A7    74 B2                     JE          L$74 
07A9    3C 02                     CMP         AL,0x02 
07AB    74 AE                     JE          L$74 
07AD    3C 04                     CMP         AL,0x04 
07AF    74 AA                     JE          L$74 
07B1    3C 08                     CMP         AL,0x08 
07B3    EB A4                     JMP         L$73 
07B5                          L$82:
07B5    8A 44 46                  MOV         AL,byte ptr 0x46[SI] 
07B8    3C 08                     CMP         AL,0x08 
07BA    74 07                     JE          L$84 
07BC    3C 10                     CMP         AL,0x10 
07BE    74 03                     JE          L$84 
07C0                          L$83:
07C0    E9 4D FF                  JMP         L$70 
07C3                          L$84:
07C3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
07C6    C6 44 48 02               MOV         byte ptr 0x48[SI],0x02 
07CA    EB BA                     JMP         L$79 
07CC                          L$85:
07CC    8A 44 46                  MOV         AL,byte ptr 0x46[SI] 
07CF    3C 08                     CMP         AL,0x08 
07D1    74 04                     JE          L$86 
07D3    3C 10                     CMP         AL,0x10 
07D5    75 E9                     JNE         L$83 
07D7                          L$86:
07D7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
07DA    C6 44 48 04               MOV         byte ptr 0x48[SI],0x04 
07DE    EB A6                     JMP         L$79 
07E0                          L$87:
07E0    3C 02                     CMP         AL,0x02 
07E2    74 90                     JE          L$77 
07E4    84 C0                     TEST        AL,AL 
07E6    75 03                     JNE         L$88 
07E8    E9 59 FF                  JMP         L$72 
07EB                          L$88:
07EB    EB D3                     JMP         L$83 
07ED                          L$89:
07ED    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
07F0    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
07F3    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
07F6    89 F9                     MOV         CX,DI 
07F8    9A 00 00 00 00            CALL        __U4M 
07FD    05 07 00                  ADD         AX,0x0007 
0800    83 D2 00                  ADC         DX,0x0000 
0803    B9 03 00                  MOV         CX,0x0003 
0806                          L$90:
0806    D1 EA                     SHR         DX,0x01 
0808    D1 D8                     RCR         AX,0x01 
080A    E2 FA                     LOOP        L$90 
080C    89 46 F2                  MOV         word ptr -0xe[BP],AX 
080F    89 56 F4                  MOV         word ptr -0xc[BP],DX 
0812    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
0815    0B 5E F0                  OR          BX,word ptr -0x10[BP] 
0818    85 DB                     TEST        BX,BX 
081A    76 2D                     JBE         L$92 
081C    05 01 00                  ADD         AX,0x0001 
081F    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0822    89 D0                     MOV         AX,DX 
0824    15 00 00                  ADC         AX,0x0000 
0827    89 46 EA                  MOV         word ptr -0x16[BP],AX 
082A    B8 FF FF                  MOV         AX,0xffff 
082D    31 D2                     XOR         DX,DX 
082F    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
0832    8B 4E EC                  MOV         CX,word ptr -0x14[BP] 
0835    9A 00 00 00 00            CALL        __U4D 
083A    3B 56 EA                  CMP         DX,word ptr -0x16[BP] 
083D    72 81                     JB          L$83 
083F    75 08                     JNE         L$92 
0841    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
0844    73 03                     JAE         L$92 
0846                          L$91:
0846    E9 C7 FE                  JMP         L$70 
0849                          L$92:
0849    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
084C    05 01 00                  ADD         AX,0x0001 
084F    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
0852    83 D2 00                  ADC         DX,0x0000 
0855    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
0858    8B 4E EC                  MOV         CX,word ptr -0x14[BP] 
085B    9A 00 00 00 00            CALL        __U4M 
0860    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
0863    0B 5E F2                  OR          BX,word ptr -0xe[BP] 
0866    74 DE                     JE          L$91 
0868    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
086C    75 D8                     JNE         L$91 
086E    83 7E F2 FE               CMP         word ptr -0xe[BP],0xfffe 
0872    77 D2                     JA          L$91 
0874    89 D3                     MOV         BX,DX 
0876    09 C3                     OR          BX,AX 
0878    74 CC                     JE          L$91 
087A    85 D2                     TEST        DX,DX 
087C    75 C8                     JNE         L$91 
087E    85 D2                     TEST        DX,DX 
0880    75 C4                     JNE         L$91 
0882    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0885    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0888    89 5C 3C                  MOV         word ptr 0x3c[SI],BX 
088B    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
088E    89 5C 3E                  MOV         word ptr 0x3e[SI],BX 
0891    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
0894    89 5C 40                  MOV         word ptr 0x40[SI],BX 
0897    89 44 42                  MOV         word ptr 0x42[SI],AX 
089A    89 54 44                  MOV         word ptr 0x44[SI],DX 
089D    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
08A0    05 07 00                  ADD         AX,0x0007 
08A3    89 FA                     MOV         DX,DI 
08A5    83 D2 00                  ADC         DX,0x0000 
08A8    B9 03 00                  MOV         CX,0x0003 
08AB                          L$93:
08AB    D1 EA                     SHR         DX,0x01 
08AD    D1 D8                     RCR         AX,0x01 
08AF    E2 FA                     LOOP        L$93 
08B1    88 44 49                  MOV         byte ptr 0x49[SI],AL 
08B4    84 C0                     TEST        AL,AL 
08B6    75 04                     JNE         L$94 
08B8    C6 44 49 01               MOV         byte ptr 0x49[SI],0x01 
08BC                          L$94:
08BC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
08BF    8B 4C 3E                  MOV         CX,word ptr 0x3e[SI] 
08C2    8B 5C 3C                  MOV         BX,word ptr 0x3c[SI] 
08C5    89 F0                     MOV         AX,SI 
08C7    8C DA                     MOV         DX,DS 
08C9    9A 00 00 00 00            CALL        void far ImageDecoder::CalculateImageDimensions( int, int ) 
08CE    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
08D1    C6 44 37 01               MOV         byte ptr 0x37[SI],0x01 
08D5    80 7C 09 00               CMP         byte ptr 0x9[SI],0x00 
08D9    74 06                     JE          L$95 
08DB    C6 44 08 02               MOV         byte ptr 0x8[SI],0x02 
08DF    EB 0C                     JMP         L$97 
08E1                          L$95:
08E1    89 F0                     MOV         AX,SI 
08E3    8C DA                     MOV         DX,DS 
08E5    0E                        PUSH        CS 
08E6    E8 00 00                  CALL        bool far PngDecoder::AllocateOutputImage() 
08E9                          L$96:
08E9    84 C0                     TEST        AL,AL 
08EB    74 02                     JE          L$98 
08ED                          L$97:
08ED    B0 01                     MOV         AL,0x01 
08EF                          L$98:
08EF    89 EC                     MOV         SP,BP 
08F1    5D                        POP         BP 
08F2                          L$99:
08F2    5F                        POP         DI 
08F3                          L$100:
08F3    5E                        POP         SI 
08F4    59                        POP         CX 
08F5    5B                        POP         BX 
08F6    CB                        RETF        

Routine Size: 639 bytes,    Routine Base: Png_TEXT + 0678

08F7                          bool far PngDecoder::AllocateOutputImage():
08F7    53                        PUSH        BX 
08F8    51                        PUSH        CX 
08F9    56                        PUSH        SI 
08FA    57                        PUSH        DI 
08FB    55                        PUSH        BP 
08FC    89 E5                     MOV         BP,SP 
08FE    83 EC 20                  SUB         SP,0x0020 
0901    50                        PUSH        AX 
0902    52                        PUSH        DX 
0903    8E DA                     MOV         DS,DX 
0905    89 C3                     MOV         BX,AX 
0907    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
090A    89 C6                     MOV         SI,AX 
090C    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
090F    83 3F 00                  CMP         word ptr [BX],0x0000 
0912    74 06                     JE          L$101 
0914    83 7F 02 00               CMP         word ptr 0x2[BX],0x0000 
0918    75 04                     JNE         L$102 
091A                          L$101:
091A    30 C0                     XOR         AL,AL 
091C    EB D1                     JMP         L$98 
091E                          L$102:
091E    80 7F 06 01               CMP         byte ptr 0x6[BX],0x01 
0922    75 0B                     JNE         L$103 
0924    8B 07                     MOV         AX,word ptr [BX] 
0926    05 07 00                  ADD         AX,0x0007 
0929    B1 03                     MOV         CL,0x03 
092B    D3 E8                     SHR         AX,CL 
092D    EB 02                     JMP         L$104 
092F                          L$103:
092F    8B 07                     MOV         AX,word ptr [BX] 
0931                          L$104:
0931    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
0934    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
0937    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
093A    8B 76 DE                  MOV         SI,word ptr -0x22[BP] 
093D    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
0940    89 47 04                  MOV         word ptr 0x4[BX],AX 
0943    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
0946    89 F3                     MOV         BX,SI 
0948    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
094B    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
094E    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0951    31 D2                     XOR         DX,DX 
0953    BB 07 00                  MOV         BX,0x0007 
0956    31 C9                     XOR         CX,CX 
0958    9A 00 00 00 00            CALL        __U4M 
095D    85 D2                     TEST        DX,DX 
095F    75 B9                     JNE         L$101 
0961    89 C3                     MOV         BX,AX 
0963    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
0966    8C D2                     MOV         DX,SS 
0968    8D 76 E0                  LEA         SI,-0x20[BP] 
096B    9A 00 00 00 00            CALL        MemBlockHandle far MemBlockAllocator::Allocate( short unsigned ) 
0970    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
0973    8B 7E DE                  MOV         DI,word ptr -0x22[BP] 
0976    8B 7D 04                  MOV         DI,word ptr 0x4[DI] 
0979    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
097C    8E 47 06                  MOV         ES,word ptr 0x6[BX] 
097F    8D 7D 08                  LEA         DI,0x8[DI] 
0982    16                        PUSH        SS 
0983    1F                        POP         DS 
0984    8D 76 E0                  LEA         SI,-0x20[BP] 
0987    A5                        MOVSW       
0988    A5                        MOVSW       
0989    A5                        MOVSW       
098A    A4                        MOVSB       
098B    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
098E    C5 47 04                  LDS         AX,dword ptr 0x4[BX] 
0991    89 C3                     MOV         BX,AX 
0993    83 C3 08                  ADD         BX,0x0008 
0996    8A 07                     MOV         AL,byte ptr [BX] 
0998    84 C0                     TEST        AL,AL 
099A    77 03                     JA          L$106 
099C                          L$105:
099C    E9 7B FF                  JMP         L$101 
099F                          L$106:
099F    3C 04                     CMP         AL,0x04 
09A1    77 F9                     JA          L$105 
09A3    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
09A6    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
09A9    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
09AC    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
09AF    05 08 00                  ADD         AX,0x0008 
09B2    BB F3 01                  MOV         BX,0x01f3 
09B5    53                        PUSH        BX 
09B6    BB B8 01                  MOV         BX,offset L$358 
09B9    B9 00 00                  MOV         CX,Png_DATA2 
09BC    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
09C1    89 46 FA                  MOV         word ptr -0x6[BP],AX 
09C4    89 56 FC                  MOV         word ptr -0x4[BP],DX 
09C7    31 C9                     XOR         CX,CX 
09C9    EB 01                     JMP         L$108 
09CB                          L$107:
09CB    41                        INC         CX 
09CC                          L$108:
09CC    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
09CF    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
09D2    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
09D5    8B 76 DE                  MOV         SI,word ptr -0x22[BP] 
09D8    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
09DB    3B 4F 02                  CMP         CX,word ptr 0x2[BX] 
09DE    73 4E                     JAE         L$110 
09E0    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
09E3    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
09E6    8C D2                     MOV         DX,SS 
09E8    8D 76 E8                  LEA         SI,-0x18[BP] 
09EB    9A 00 00 00 00            CALL        MemBlockHandle far MemBlockAllocator::Allocate( short unsigned ) 
09F0    89 C8                     MOV         AX,CX 
09F2    BA 07 00                  MOV         DX,0x0007 
09F5    F7 EA                     IMUL        DX 
09F7    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
09FA    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
09FD    01 C3                     ADD         BX,AX 
09FF    8E C2                     MOV         ES,DX 
0A01    89 DF                     MOV         DI,BX 
0A03    16                        PUSH        SS 
0A04    1F                        POP         DS 
0A05    8D 76 E8                  LEA         SI,-0x18[BP] 
0A08    A5                        MOVSW       
0A09    A5                        MOVSW       
0A0A    A5                        MOVSW       
0A0B    A4                        MOVSB       
0A0C    8E DA                     MOV         DS,DX 
0A0E    8A 07                     MOV         AL,byte ptr [BX] 
0A10    84 C0                     TEST        AL,AL 
0A12    76 04                     JBE         L$109 
0A14    3C 04                     CMP         AL,0x04 
0A16    76 B3                     JBE         L$107 
0A18                          L$109:
0A18    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
0A1B    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
0A1E    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0A21    8B 76 DE                  MOV         SI,word ptr -0x22[BP] 
0A24    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
0A27    C6 47 08 00               MOV         byte ptr 0x8[BX],0x00 
0A2B    E9 EC FE                  JMP         L$101 
0A2E                          L$110:
0A2E    8D 47 08                  LEA         AX,0x8[BX] 
0A31    8C DA                     MOV         DX,DS 
0A33    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
0A38    C7 46 FE 00 00            MOV         word ptr -0x2[BP],0x0000 
0A3D    EB 03                     JMP         L$112 
0A3F                          L$111:
0A3F    FF 46 FE                  INC         word ptr -0x2[BP] 
0A42                          L$112:
0A42    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
0A45    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
0A48    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0A4B    8B 76 DE                  MOV         SI,word ptr -0x22[BP] 
0A4E    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
0A51    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0A54    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
0A57    72 03                     JB          L$113 
0A59    E9 91 FE                  JMP         L$97 
0A5C                          L$113:
0A5C    8D 47 08                  LEA         AX,0x8[BX] 
0A5F    BA 02 02                  MOV         DX,0x0202 
0A62    52                        PUSH        DX 
0A63    BB D0 01                  MOV         BX,offset L$359 
0A66    B9 00 00                  MOV         CX,Png_DATA2 
0A69    8C DA                     MOV         DX,DS 
0A6B    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0A70    89 C1                     MOV         CX,AX 
0A72    8E DA                     MOV         DS,DX 
0A74    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0A77    BA 07 00                  MOV         DX,0x0007 
0A7A    F7 EA                     IMUL        DX 
0A7C    89 C6                     MOV         SI,AX 
0A7E    01 CE                     ADD         SI,CX 
0A80    16                        PUSH        SS 
0A81    07                        POP         ES 
0A82    8D 7E F0                  LEA         DI,-0x10[BP] 
0A85    A5                        MOVSW       
0A86    A5                        MOVSW       
0A87    A5                        MOVSW       
0A88    A4                        MOVSB       
0A89    B8 04 02                  MOV         AX,0x0204 
0A8C    50                        PUSH        AX 
0A8D    BB E8 01                  MOV         BX,offset L$360 
0A90    B9 00 00                  MOV         CX,Png_DATA2 
0A93    8C D2                     MOV         DX,SS 
0A95    8D 46 F0                  LEA         AX,-0x10[BP] 
0A98    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0A9D    89 C6                     MOV         SI,AX 
0A9F    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0AA2    85 D2                     TEST        DX,DX 
0AA4    75 04                     JNE         L$114 
0AA6    85 C0                     TEST        AX,AX 
0AA8    74 95                     JE          L$111 
0AAA                          L$114:
0AAA    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
0AAD    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
0AB0    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0AB3    8B 7E DE                  MOV         DI,word ptr -0x22[BP] 
0AB6    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
0AB9    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
0ABC    80 7F 06 01               CMP         byte ptr 0x6[BX],0x01 
0AC0    B8 FF 00                  MOV         AX,0x00ff 
0AC3    89 D1                     MOV         CX,DX 
0AC5    89 C3                     MOV         BX,AX 
0AC7    89 F0                     MOV         AX,SI 
0AC9    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0ACC    9A 00 00 00 00            CALL        memset_ 
0AD1    8C D2                     MOV         DX,SS 
0AD3    8D 46 F0                  LEA         AX,-0x10[BP] 
0AD6    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
0ADB    E9 61 FF                  JMP         L$111 

Routine Size: 487 bytes,    Routine Base: Png_TEXT + 08F7

0ADE                          bool far PngDecoder::ProcessChunkData( char unsigned far * far *, int unsigned far & ):
0ADE    56                        PUSH        SI 
0ADF    57                        PUSH        DI 
0AE0    55                        PUSH        BP 
0AE1    89 E5                     MOV         BP,SP 
0AE3    83 EC 06                  SUB         SP,0x0006 
0AE6    89 C6                     MOV         SI,AX 
0AE8    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0AEB    89 DF                     MOV         DI,BX 
0AED    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0AF0    8E DA                     MOV         DS,DX 
0AF2    8A 44 0F                  MOV         AL,byte ptr 0xf[SI] 
0AF5    3C 04                     CMP         AL,0x04 
0AF7    74 32                     JE          L$118 
0AF9    3C 03                     CMP         AL,0x03 
0AFB    74 18                     JE          L$115 
0AFD    3C 02                     CMP         AL,0x02 
0AFF    75 28                     JNE         L$117 
0B01    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0B04    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0B07    89 F0                     MOV         AX,SI 
0B09    0E                        PUSH        CS 
0B0A    E8 00 00                  CALL        bool far PngDecoder::ProcessPalette( char unsigned far * far *, int unsigned far & ) 
0B0D    84 C0                     TEST        AL,AL 
0B0F    74 67                     JE          L$120 
0B11    B0 01                     MOV         AL,0x01 
0B13    EB 63                     JMP         L$120 
0B15                          L$115:
0B15    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0B18    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0B1B    89 F0                     MOV         AX,SI 
0B1D    0E                        PUSH        CS 
0B1E    E8 00 00                  CALL        bool far PngDecoder::ProcessTransparency( char unsigned far * far *, int unsigned far & ) 
0B21    84 C0                     TEST        AL,AL 
0B23    74 53                     JE          L$120 
0B25                          L$116:
0B25    B0 01                     MOV         AL,0x01 
0B27    EB 4F                     JMP         L$120 
0B29                          L$117:
0B29    EB 4B                     JMP         L$119 
0B2B                          L$118:
0B2B    8B 44 2E                  MOV         AX,word ptr 0x2e[SI] 
0B2E    8B 4C 30                  MOV         CX,word ptr 0x30[SI] 
0B31    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0B34    8B 17                     MOV         DX,word ptr [BX] 
0B36    89 C3                     MOV         BX,AX 
0B38    89 D0                     MOV         AX,DX 
0B3A    E8 2B F5                  CALL        int unsigned far PngChunkTakeSize( int unsigned, long unsigned ) 
0B3D    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0B40    50                        PUSH        AX 
0B41    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0B44    8B 1D                     MOV         BX,word ptr [DI] 
0B46    8B 4D 02                  MOV         CX,word ptr 0x2[DI] 
0B49    89 F0                     MOV         AX,SI 
0B4B    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0B4E    0E                        PUSH        CS 
0B4F    E8 00 00                  CALL        bool far PngDecoder::AppendIDAT( char unsigned far *, int unsigned ) 
0B52    84 C0                     TEST        AL,AL 
0B54    74 22                     JE          L$120 
0B56    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0B59    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0B5C    01 05                     ADD         word ptr [DI],AX 
0B5E    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0B61    29 07                     SUB         word ptr [BX],AX 
0B63    31 C9                     XOR         CX,CX 
0B65    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0B68    29 44 2E                  SUB         word ptr 0x2e[SI],AX 
0B6B    19 4C 30                  SBB         word ptr 0x30[SI],CX 
0B6E    01 44 32                  ADD         word ptr 0x32[SI],AX 
0B71    11 4C 34                  ADC         word ptr 0x34[SI],CX 
0B74    EB AF                     JMP         L$116 
0B76                          L$119:
0B76    30 C0                     XOR         AL,AL 
0B78                          L$120:
0B78    89 EC                     MOV         SP,BP 
0B7A                          L$121:
0B7A    5D                        POP         BP 
0B7B    5F                        POP         DI 
0B7C                          L$122:
0B7C    5E                        POP         SI 
0B7D    CA 04 00                  RETF        0x0004 

Routine Size: 162 bytes,    Routine Base: Png_TEXT + 0ADE

0B80                          bool far PngDecoder::ProcessPalette( char unsigned far * far *, int unsigned far & ):
0B80    56                        PUSH        SI 
0B81    57                        PUSH        DI 
0B82    55                        PUSH        BP 
0B83    89 E5                     MOV         BP,SP 
0B85    83 EC 06                  SUB         SP,0x0006 
0B88    89 C6                     MOV         SI,AX 
0B8A    8E DA                     MOV         DS,DX 
0B8C    89 DF                     MOV         DI,BX 
0B8E    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0B91                          L$123:
0B91    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0B94    26 83 3F 00               CMP         word ptr ES:[BX],0x0000 
0B98    76 8B                     JBE         L$116 
0B9A    8B 5C 30                  MOV         BX,word ptr 0x30[SI] 
0B9D    0B 5C 2E                  OR          BX,word ptr 0x2e[SI] 
0BA0    85 DB                     TEST        BX,BX 
0BA2    76 81                     JBE         L$116 
0BA4    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
0BA7    26 8B 1D                  MOV         BX,word ptr ES:[DI] 
0BAA    26 8B 4D 02               MOV         CX,word ptr ES:0x2[DI] 
0BAE    8E C1                     MOV         ES,CX 
0BB0    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
0BB3    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0BB6    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
0BB9    26 89 4D 02               MOV         word ptr ES:0x2[DI],CX 
0BBD    43                        INC         BX 
0BBE    26 89 1D                  MOV         word ptr ES:[DI],BX 
0BC1    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0BC4    26 FF 0F                  DEC         word ptr ES:[BX] 
0BC7    8B 44 32                  MOV         AX,word ptr 0x32[SI] 
0BCA    8B 54 34                  MOV         DX,word ptr 0x34[SI] 
0BCD    BB 03 00                  MOV         BX,0x0003 
0BD0    31 C9                     XOR         CX,CX 
0BD2    9A 00 00 00 00            CALL        __U4D 
0BD7    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0BDA    8B 44 32                  MOV         AX,word ptr 0x32[SI] 
0BDD    8B 54 34                  MOV         DX,word ptr 0x34[SI] 
0BE0    BB 03 00                  MOV         BX,0x0003 
0BE3    31 C9                     XOR         CX,CX 
0BE5    9A 00 00 00 00            CALL        __U4D 
0BEA    89 D9                     MOV         CX,BX 
0BEC    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0BEF    3D 00 01                  CMP         AX,0x0100 
0BF2    72 04                     JB          L$124 
0BF4    30 C0                     XOR         AL,AL 
0BF6    EB 80                     JMP         L$120 
0BF8                          L$124:
0BF8    BB 03 00                  MOV         BX,0x0003 
0BFB    F7 E3                     MUL         BX 
0BFD    88 CB                     MOV         BL,CL 
0BFF    01 C3                     ADD         BX,AX 
0C01    01 F3                     ADD         BX,SI 
0C03    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0C06    88 47 4A                  MOV         byte ptr 0x4a[BX],AL 
0C09    80 F9 02                  CMP         CL,0x02 
0C0C    75 08                     JNE         L$125 
0C0E    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0C11    40                        INC         AX 
0C12    89 84 4A 04               MOV         word ptr 0x44a[SI],AX 
0C16                          L$125:
0C16    83 44 32 01               ADD         word ptr 0x32[SI],0x0001 
0C1A    83 54 34 00               ADC         word ptr 0x34[SI],0x0000 
0C1E    83 44 2E FF               ADD         word ptr 0x2e[SI],0xffff 
0C22    83 54 30 FF               ADC         word ptr 0x30[SI],0xffff 
0C26    E9 68 FF                  JMP         L$123 

Routine Size: 169 bytes,    Routine Base: Png_TEXT + 0B80

0C29                          bool far PngDecoder::ProcessTransparency( char unsigned far * far *, int unsigned far & ):
0C29    56                        PUSH        SI 
0C2A    57                        PUSH        DI 
0C2B    55                        PUSH        BP 
0C2C    89 E5                     MOV         BP,SP 
0C2E    89 C6                     MOV         SI,AX 
0C30    8E DA                     MOV         DS,DX 
0C32                          L$126:
0C32    C4 7E 0A                  LES         DI,dword ptr 0xa[BP] 
0C35    26 83 3D 00               CMP         word ptr ES:[DI],0x0000 
0C39    76 53                     JBE         L$127 
0C3B    8B 44 30                  MOV         AX,word ptr 0x30[SI] 
0C3E    0B 44 2E                  OR          AX,word ptr 0x2e[SI] 
0C41    85 C0                     TEST        AX,AX 
0C43    76 49                     JBE         L$127 
0C45    8E C1                     MOV         ES,CX 
0C47    26 8B 3F                  MOV         DI,word ptr ES:[BX] 
0C4A    26 8B 57 02               MOV         DX,word ptr ES:0x2[BX] 
0C4E    8E C2                     MOV         ES,DX 
0C50    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
0C53    8E C1                     MOV         ES,CX 
0C55    26 89 57 02               MOV         word ptr ES:0x2[BX],DX 
0C59    47                        INC         DI 
0C5A    26 89 3F                  MOV         word ptr ES:[BX],DI 
0C5D    C4 7E 0A                  LES         DI,dword ptr 0xa[BP] 
0C60    26 FF 0D                  DEC         word ptr ES:[DI] 
0C63    80 7C 47 03               CMP         byte ptr 0x47[SI],0x03 
0C67    75 28                     JNE         L$128 
0C69    83 7C 34 00               CMP         word ptr 0x34[SI],0x0000 
0C6D    75 62                     JNE         L$130 
0C6F    81 7C 32 00 01            CMP         word ptr 0x32[SI],0x0100 
0C74    73 5B                     JAE         L$130 
0C76    8B 7C 32                  MOV         DI,word ptr 0x32[SI] 
0C79    01 F7                     ADD         DI,SI 
0C7B    88 85 4A 03               MOV         byte ptr 0x34a[DI],AL 
0C7F    8B 54 32                  MOV         DX,word ptr 0x32[SI] 
0C82    42                        INC         DX 
0C83    89 94 4C 04               MOV         word ptr 0x44c[SI],DX 
0C87    3C FF                     CMP         AL,0xff 
0C89    74 46                     JE          L$130 
0C8B    E9 77 00                  JMP         L$134 
0C8E                          L$127:
0C8E    E9 8F 00                  JMP         L$136 
0C91                          L$128:
0C91    80 7C 47 00               CMP         byte ptr 0x47[SI],0x00 
0C95    75 1C                     JNE         L$129 
0C97    8A B4 4E 04               MOV         DH,byte ptr 0x44e[SI] 
0C9B    88 C2                     MOV         DL,AL 
0C9D    89 94 4E 04               MOV         word ptr 0x44e[SI],DX 
0CA1    83 7C 34 00               CMP         word ptr 0x34[SI],0x0000 
0CA5    75 2A                     JNE         L$130 
0CA7    83 7C 32 01               CMP         word ptr 0x32[SI],0x0001 
0CAB    75 60                     JNE         L$135 
0CAD    C6 44 3A 01               MOV         byte ptr 0x3a[SI],0x01 
0CB1    EB 52                     JMP         L$134 
0CB3                          L$129:
0CB3    80 7C 47 02               CMP         byte ptr 0x47[SI],0x02 
0CB7    75 54                     JNE         L$135 
0CB9    83 7C 34 00               CMP         word ptr 0x34[SI],0x0000 
0CBD    75 14                     JNE         L$131 
0CBF    83 7C 32 02               CMP         word ptr 0x32[SI],0x0002 
0CC3    73 0E                     JAE         L$131 
0CC5    8A B4 50 04               MOV         DH,byte ptr 0x450[SI] 
0CC9    88 C2                     MOV         DL,AL 
0CCB    89 94 50 04               MOV         word ptr 0x450[SI],DX 
0CCF    EB 24                     JMP         L$133 
0CD1                          L$130:
0CD1    EB 3A                     JMP         L$135 
0CD3                          L$131:
0CD3    83 7C 34 00               CMP         word ptr 0x34[SI],0x0000 
0CD7    75 12                     JNE         L$132 
0CD9    83 7C 32 04               CMP         word ptr 0x32[SI],0x0004 
0CDD    73 0C                     JAE         L$132 
0CDF    8A B4 52 04               MOV         DH,byte ptr 0x452[SI] 
0CE3    88 C2                     MOV         DL,AL 
0CE5    89 94 52 04               MOV         word ptr 0x452[SI],DX 
0CE9    EB 0A                     JMP         L$133 
0CEB                          L$132:
0CEB    8A B4 54 04               MOV         DH,byte ptr 0x454[SI] 
0CEF    88 C2                     MOV         DL,AL 
0CF1    89 94 54 04               MOV         word ptr 0x454[SI],DX 
0CF5                          L$133:
0CF5    83 7C 34 00               CMP         word ptr 0x34[SI],0x0000 
0CF9    75 12                     JNE         L$135 
0CFB    83 7C 32 05               CMP         word ptr 0x32[SI],0x0005 
0CFF    75 0C                     JNE         L$135 
0D01    C6 44 3A 01               MOV         byte ptr 0x3a[SI],0x01 
0D05                          L$134:
0D05    C4 7C 04                  LES         DI,dword ptr 0x4[SI] 
0D08    26 C6 45 14 01            MOV         byte ptr ES:0x14[DI],0x01 
0D0D                          L$135:
0D0D    83 44 32 01               ADD         word ptr 0x32[SI],0x0001 
0D11    83 54 34 00               ADC         word ptr 0x34[SI],0x0000 
0D15    83 44 2E FF               ADD         word ptr 0x2e[SI],0xffff 
0D19    83 54 30 FF               ADC         word ptr 0x30[SI],0xffff 
0D1D    E9 12 FF                  JMP         L$126 
0D20                          L$136:
0D20    B0 01                     MOV         AL,0x01 
0D22    E9 55 FE                  JMP         L$121 

Routine Size: 252 bytes,    Routine Base: Png_TEXT + 0C29

0D25                          bool far PngDecoder::AppendIDAT( char unsigned far *, int unsigned ):
0D25    56                        PUSH        SI 
0D26    57                        PUSH        DI 
0D27    55                        PUSH        BP 
0D28    89 E5                     MOV         BP,SP 
0D2A    83 EC 06                  SUB         SP,0x0006 
0D2D    89 C6                     MOV         SI,AX 
0D2F    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0D32    89 5E FA                  MOV         word ptr -0x6[BP],BX 
0D35    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0D38    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
0D3C    74 53                     JE          L$139 
0D3E    8E DA                     MOV         DS,DX 
0D40    8B 84 5A 04               MOV         AX,word ptr 0x45a[SI] 
0D44    31 D2                     XOR         DX,DX 
0D46    31 C9                     XOR         CX,CX 
0D48    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0D4B    01 C7                     ADD         DI,AX 
0D4D    11 D1                     ADC         CX,DX 
0D4F    75 17                     JNE         L$137 
0D51    85 C9                     TEST        CX,CX 
0D53    75 13                     JNE         L$137 
0D55    83 FF FB                  CMP         DI,0xfffb 
0D58    77 0E                     JA          L$137 
0D5A    89 FB                     MOV         BX,DI 
0D5C    89 F0                     MOV         AX,SI 
0D5E    8C DA                     MOV         DX,DS 
0D60    0E                        PUSH        CS 
0D61    E8 00 00                  CALL        bool far PngDecoder::EnsureCompressedCapacity( long unsigned ) 
0D64    84 C0                     TEST        AL,AL 
0D66    75 05                     JNE         L$138 
0D68                          L$137:
0D68    30 C0                     XOR         AL,AL 
0D6A    E9 03 F9                  JMP         L$67 
0D6D                          L$138:
0D6D    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0D70    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D73    8B 84 56 04               MOV         AX,word ptr 0x456[SI] 
0D77    8B 94 58 04               MOV         DX,word ptr 0x458[SI] 
0D7B    03 84 5A 04               ADD         AX,word ptr 0x45a[SI] 
0D7F    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0D82    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0D85    9A 00 00 00 00            CALL        memcpy_ 
0D8A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D8D    89 BC 5A 04               MOV         word ptr 0x45a[SI],DI 
0D91                          L$139:
0D91    B0 01                     MOV         AL,0x01 
0D93    E9 DA F8                  JMP         L$67 

Routine Size: 113 bytes,    Routine Base: Png_TEXT + 0D25

0D96                          bool far PngDecoder::EnsureCompressedCapacity( long unsigned ):
0D96    56                        PUSH        SI 
0D97    57                        PUSH        DI 
0D98    55                        PUSH        BP 
0D99    89 E5                     MOV         BP,SP 
0D9B    50                        PUSH        AX 
0D9C    89 C7                     MOV         DI,AX 
0D9E    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0DA1    89 C8                     MOV         AX,CX 
0DA3    85 C9                     TEST        CX,CX 
0DA5    74 05                     JE          L$140 
0DA7    30 C8                     XOR         AL,CL 
0DA9    E9 7A 00                  JMP         L$154 
0DAC                          L$140:
0DAC    8E DA                     MOV         DS,DX 
0DAE    8B 95 5C 04               MOV         DX,word ptr 0x45c[DI] 
0DB2    85 C9                     TEST        CX,CX 
0DB4    75 04                     JNE         L$141 
0DB6    39 D3                     CMP         BX,DX 
0DB8    76 3E                     JBE         L$150 
0DBA                          L$141:
0DBA    85 D2                     TEST        DX,DX 
0DBC    75 03                     JNE         L$142 
0DBE    BA 00 04                  MOV         DX,0x0400 
0DC1                          L$142:
0DC1    89 D6                     MOV         SI,DX 
0DC3    31 C9                     XOR         CX,CX 
0DC5                          L$143:
0DC5    39 C1                     CMP         CX,AX 
0DC7    72 06                     JB          L$144 
0DC9    75 16                     JNE         L$146 
0DCB    39 DE                     CMP         SI,BX 
0DCD    73 12                     JAE         L$146 
0DCF                          L$144:
0DCF    D1 E6                     SHL         SI,0x01 
0DD1    D1 D1                     RCL         CX,0x01 
0DD3    85 C9                     TEST        CX,CX 
0DD5    75 05                     JNE         L$145 
0DD7    83 FE FB                  CMP         SI,0xfffb 
0DDA    76 E9                     JBE         L$143 
0DDC                          L$145:
0DDC    BE FB FF                  MOV         SI,0xfffb 
0DDF    EB 07                     JMP         L$147 
0DE1                          L$146:
0DE1    85 C9                     TEST        CX,CX 
0DE3    74 05                     JE          L$148 
0DE5    BE FF FF                  MOV         SI,0xffff 
0DE8                          L$147:
0DE8    31 C9                     XOR         CX,CX 
0DEA                          L$148:
0DEA    39 C1                     CMP         CX,AX 
0DEC    72 06                     JB          L$149 
0DEE    75 0A                     JNE         L$151 
0DF0    39 DE                     CMP         SI,BX 
0DF2    73 06                     JAE         L$151 
0DF4                          L$149:
0DF4    30 C0                     XOR         AL,AL 
0DF6    EB 2E                     JMP         L$154 
0DF8                          L$150:
0DF8    EB 2A                     JMP         L$153 
0DFA                          L$151:
0DFA    8D 5C 04                  LEA         BX,0x4[SI] 
0DFD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E00    8B 85 56 04               MOV         AX,word ptr 0x456[DI] 
0E04    8B 95 58 04               MOV         DX,word ptr 0x458[DI] 
0E08    9A 00 00 00 00            CALL        realloc_ 
0E0D    85 D2                     TEST        DX,DX 
0E0F    75 04                     JNE         L$152 
0E11    85 C0                     TEST        AX,AX 
0E13    74 DF                     JE          L$149 
0E15                          L$152:
0E15    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E18    89 85 56 04               MOV         word ptr 0x456[DI],AX 
0E1C    89 95 58 04               MOV         word ptr 0x458[DI],DX 
0E20    89 B5 5C 04               MOV         word ptr 0x45c[DI],SI 
0E24                          L$153:
0E24    B0 01                     MOV         AL,0x01 
0E26                          L$154:
0E26    89 EC                     MOV         SP,BP 
0E28    5D                        POP         BP 
0E29    5F                        POP         DI 
0E2A    5E                        POP         SI 
0E2B    CB                        RETF        

Routine Size: 150 bytes,    Routine Base: Png_TEXT + 0D96

0E2C                          bool far PngDecoder::DecodeImage():
0E2C    53                        PUSH        BX 
0E2D    51                        PUSH        CX 
0E2E    56                        PUSH        SI 
0E2F    57                        PUSH        DI 
0E30    55                        PUSH        BP 
0E31    89 E5                     MOV         BP,SP 
0E33    83 EC 14                  SUB         SP,0x0014 
0E36    89 C6                     MOV         SI,AX 
0E38    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0E3B    8E DA                     MOV         DS,DX 
0E3D    80 7C 38 00               CMP         byte ptr 0x38[SI],0x00 
0E41    74 03                     JE          L$155 
0E43    E9 A7 FA                  JMP         L$97 
0E46                          L$155:
0E46    9A 00 00 00 00            CALL        clock_ 
0E4B    89 C7                     MOV         DI,AX 
0E4D    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0E50    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0E53    80 7C 39 00               CMP         byte ptr 0x39[SI],0x00 
0E57    74 17                     JE          L$158 
0E59    83 BC 5A 04 04            CMP         word ptr 0x45a[SI],0x0004 
0E5E    72 10                     JB          L$158 
0E60    80 7C 47 03               CMP         byte ptr 0x47[SI],0x03 
0E64    74 03                     JE          L$157 
0E66                          L$156:
0E66    E9 C2 00                  JMP         L$161 
0E69                          L$157:
0E69    83 BC 4A 04 00            CMP         word ptr 0x44a[SI],0x0000 
0E6E    75 F6                     JNE         L$156 
0E70                          L$158:
0E70    9A 00 00 00 00            CALL        clock_ 
0E75    89 C1                     MOV         CX,AX 
0E77    29 F9                     SUB         CX,DI 
0E79    89 D3                     MOV         BX,DX 
0E7B    1B 5E F8                  SBB         BX,word ptr -0x8[BP] 
0E7E    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0E81    FF B4 4A 04               PUSH        word ptr 0x44a[SI] 
0E85    8A 44 2C                  MOV         AL,byte ptr 0x2c[SI] 
0E88    30 E4                     XOR         AH,AH 
0E8A    50                        PUSH        AX 
0E8B    8A 44 46                  MOV         AL,byte ptr 0x46[SI] 
0E8E    50                        PUSH        AX 
0E8F    8A 44 47                  MOV         AL,byte ptr 0x47[SI] 
0E92    50                        PUSH        AX 
0E93    8A 44 39                  MOV         AL,byte ptr 0x39[SI] 
0E96    50                        PUSH        AX 
0E97    89 C8                     MOV         AX,CX 
0E99    89 DA                     MOV         DX,BX 
0E9B    52                        PUSH        DX 
0E9C    50                        PUSH        AX 
0E9D    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0EA0    FF 74 02                  PUSH        word ptr 0x2[SI] 
0EA3    8B 84 5A 04               MOV         AX,word ptr 0x45a[SI] 
0EA7    31 D2                     XOR         DX,DX 
0EA9    52                        PUSH        DX 
0EAA    50                        PUSH        AX 
0EAB    C5 7C 04                  LDS         DI,dword ptr 0x4[SI] 
0EAE    FF 75 02                  PUSH        word ptr 0x2[DI] 
0EB1    FF 35                     PUSH        word ptr [DI] 
0EB3    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0EB6    FF 74 3E                  PUSH        word ptr 0x3e[SI] 
0EB9    FF 74 3C                  PUSH        word ptr 0x3c[SI] 
0EBC    B8 00 00                  MOV         AX,Png_DATA2 
0EBF    50                        PUSH        AX 
0EC0    B8 00 02                  MOV         AX,offset L$361 
0EC3    50                        PUSH        AX 
0EC4    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0EC9    83 C4 20                  ADD         SP,0x0020 
0ECC    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0ED0    D0 E8                     SHR         AL,0x01 
0ED2    D0 E8                     SHR         AL,0x01 
0ED4    24 01                     AND         AL,0x01 
0ED6    74 4E                     JE          L$160 
0ED8    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0EDB    FF B4 4A 04               PUSH        word ptr 0x44a[SI] 
0EDF    8A 44 2C                  MOV         AL,byte ptr 0x2c[SI] 
0EE2    30 E4                     XOR         AH,AH 
0EE4    50                        PUSH        AX 
0EE5    8A 44 46                  MOV         AL,byte ptr 0x46[SI] 
0EE8    50                        PUSH        AX 
0EE9    8A 44 47                  MOV         AL,byte ptr 0x47[SI] 
0EEC    50                        PUSH        AX 
0EED    8A 44 39                  MOV         AL,byte ptr 0x39[SI] 
0EF0    50                        PUSH        AX 
0EF1    89 C8                     MOV         AX,CX 
0EF3    89 DA                     MOV         DX,BX 
0EF5    52                        PUSH        DX 
0EF6    50                        PUSH        AX 
0EF7    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0EFA    FF 74 02                  PUSH        word ptr 0x2[SI] 
0EFD    8B 94 5A 04               MOV         DX,word ptr 0x45a[SI] 
0F01    31 C0                     XOR         AX,AX 
0F03    50                        PUSH        AX 
0F04    52                        PUSH        DX 
0F05    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
0F08    FF 77 02                  PUSH        word ptr 0x2[BX] 
0F0B    FF 37                     PUSH        word ptr [BX] 
0F0D    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0F10    FF 74 3E                  PUSH        word ptr 0x3e[SI] 
0F13    FF 74 3C                  PUSH        word ptr 0x3c[SI] 
0F16    B8 00 00                  MOV         AX,Png_DATA2 
0F19    50                        PUSH        AX 
0F1A    B8 8B 02                  MOV         AX,offset L$362 
0F1D                          L$159:
0F1D    50                        PUSH        AX 
0F1E    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
0F23    83 C4 20                  ADD         SP,0x0020 
0F26                          L$160:
0F26    30 C0                     XOR         AL,AL 
0F28    E9 C4 F9                  JMP         L$98 
0F2B                          L$161:
0F2B    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0F2E    8B 44 44                  MOV         AX,word ptr 0x44[SI] 
0F31    0B 44 42                  OR          AX,word ptr 0x42[SI] 
0F34    74 09                     JE          L$162 
0F36    83 7C 44 00               CMP         word ptr 0x44[SI],0x0000 
0F3A    75 03                     JNE         L$162 
0F3C    E9 AC 00                  JMP         L$163 
0F3F                          L$162:
0F3F    9A 00 00 00 00            CALL        clock_ 
0F44    89 C1                     MOV         CX,AX 
0F46    29 F9                     SUB         CX,DI 
0F48    89 D3                     MOV         BX,DX 
0F4A    1B 5E F8                  SBB         BX,word ptr -0x8[BP] 
0F4D    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0F50    8A 44 2C                  MOV         AL,byte ptr 0x2c[SI] 
0F53    30 E4                     XOR         AH,AH 
0F55    50                        PUSH        AX 
0F56    8A 44 46                  MOV         AL,byte ptr 0x46[SI] 
0F59    50                        PUSH        AX 
0F5A    8A 44 47                  MOV         AL,byte ptr 0x47[SI] 
0F5D    50                        PUSH        AX 
0F5E    89 C8                     MOV         AX,CX 
0F60    89 DA                     MOV         DX,BX 
0F62    52                        PUSH        DX 
0F63    50                        PUSH        AX 
0F64    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0F67    FF 74 02                  PUSH        word ptr 0x2[SI] 
0F6A    FF 74 44                  PUSH        word ptr 0x44[SI] 
0F6D    FF 74 42                  PUSH        word ptr 0x42[SI] 
0F70    8B 84 5A 04               MOV         AX,word ptr 0x45a[SI] 
0F74    31 D2                     XOR         DX,DX 
0F76    52                        PUSH        DX 
0F77    50                        PUSH        AX 
0F78    C5 7C 04                  LDS         DI,dword ptr 0x4[SI] 
0F7B    FF 75 02                  PUSH        word ptr 0x2[DI] 
0F7E    FF 35                     PUSH        word ptr [DI] 
0F80    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0F83    FF 74 3E                  PUSH        word ptr 0x3e[SI] 
0F86    FF 74 3C                  PUSH        word ptr 0x3c[SI] 
0F89    B8 00 00                  MOV         AX,Png_DATA2 
0F8C    50                        PUSH        AX 
0F8D    B8 1D 03                  MOV         AX,offset L$363 
0F90    50                        PUSH        AX 
0F91    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0F96    83 C4 20                  ADD         SP,0x0020 
0F99    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0F9D    D0 E8                     SHR         AL,0x01 
0F9F    D0 E8                     SHR         AL,0x01 
0FA1    24 01                     AND         AL,0x01 
0FA3    74 81                     JE          L$160 
0FA5    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0FA8    8A 44 2C                  MOV         AL,byte ptr 0x2c[SI] 
0FAB    30 E4                     XOR         AH,AH 
0FAD    50                        PUSH        AX 
0FAE    8A 44 46                  MOV         AL,byte ptr 0x46[SI] 
0FB1    50                        PUSH        AX 
0FB2    8A 44 47                  MOV         AL,byte ptr 0x47[SI] 
0FB5    50                        PUSH        AX 
0FB6    89 C8                     MOV         AX,CX 
0FB8    89 DA                     MOV         DX,BX 
0FBA    52                        PUSH        DX 
0FBB    50                        PUSH        AX 
0FBC    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0FBF    FF 74 02                  PUSH        word ptr 0x2[SI] 
0FC2    FF 74 44                  PUSH        word ptr 0x44[SI] 
0FC5    FF 74 42                  PUSH        word ptr 0x42[SI] 
0FC8    8B 94 5A 04               MOV         DX,word ptr 0x45a[SI] 
0FCC    31 C0                     XOR         AX,AX 
0FCE    50                        PUSH        AX 
0FCF    52                        PUSH        DX 
0FD0    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
0FD3    FF 77 02                  PUSH        word ptr 0x2[BX] 
0FD6    FF 37                     PUSH        word ptr [BX] 
0FD8    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0FDB    FF 74 3E                  PUSH        word ptr 0x3e[SI] 
0FDE    FF 74 3C                  PUSH        word ptr 0x3c[SI] 
0FE1    B8 00 00                  MOV         AX,Png_DATA2 
0FE4    50                        PUSH        AX 
0FE5    B8 A3 03                  MOV         AX,offset L$364 
0FE8    E9 32 FF                  JMP         L$159 
0FEB                          L$163:
0FEB    8B 44 42                  MOV         AX,word ptr 0x42[SI] 
0FEE    9A 00 00 00 00            CALL        malloc_ 
0FF3    89 46 EC                  MOV         word ptr -0x14[BP],AX 
0FF6    89 56 F6                  MOV         word ptr -0xa[BP],DX 
0FF9    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0FFC    89 56 F4                  MOV         word ptr -0xc[BP],DX 
0FFF    85 D2                     TEST        DX,DX 
1001    74 03                     JE          L$165 
1003                          L$164:
1003    E9 B3 00                  JMP         L$167 
1006                          L$165:
1006    85 C0                     TEST        AX,AX 
1008    75 F9                     JNE         L$164 
100A    9A 00 00 00 00            CALL        clock_ 
100F    89 C1                     MOV         CX,AX 
1011    29 F9                     SUB         CX,DI 
1013    89 D3                     MOV         BX,DX 
1015    1B 5E F8                  SBB         BX,word ptr -0x8[BP] 
1018    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
101B    8A 44 2C                  MOV         AL,byte ptr 0x2c[SI] 
101E    30 E4                     XOR         AH,AH 
1020    50                        PUSH        AX 
1021    8A 44 46                  MOV         AL,byte ptr 0x46[SI] 
1024    50                        PUSH        AX 
1025    8A 44 47                  MOV         AL,byte ptr 0x47[SI] 
1028    50                        PUSH        AX 
1029    89 C8                     MOV         AX,CX 
102B    89 DA                     MOV         DX,BX 
102D    52                        PUSH        DX 
102E    50                        PUSH        AX 
102F    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1032    FF 74 02                  PUSH        word ptr 0x2[SI] 
1035    FF 74 44                  PUSH        word ptr 0x44[SI] 
1038    FF 74 42                  PUSH        word ptr 0x42[SI] 
103B    8B 84 5A 04               MOV         AX,word ptr 0x45a[SI] 
103F    31 D2                     XOR         DX,DX 
1041    52                        PUSH        DX 
1042    50                        PUSH        AX 
1043    C5 7C 04                  LDS         DI,dword ptr 0x4[SI] 
1046    FF 75 02                  PUSH        word ptr 0x2[DI] 
1049    FF 35                     PUSH        word ptr [DI] 
104B    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
104E    FF 74 3E                  PUSH        word ptr 0x3e[SI] 
1051    FF 74 3C                  PUSH        word ptr 0x3c[SI] 
1054    B8 00 00                  MOV         AX,Png_DATA2 
1057    50                        PUSH        AX 
1058    B8 30 04                  MOV         AX,offset L$365 
105B    50                        PUSH        AX 
105C    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1061    83 C4 20                  ADD         SP,0x0020 
1064    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
1068    D0 E8                     SHR         AL,0x01 
106A    D0 E8                     SHR         AL,0x01 
106C    24 01                     AND         AL,0x01 
106E    75 03                     JNE         L$166 
1070    E9 B3 FE                  JMP         L$160 
1073                          L$166:
1073    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1076    8A 44 2C                  MOV         AL,byte ptr 0x2c[SI] 
1079    30 E4                     XOR         AH,AH 
107B    50                        PUSH        AX 
107C    8A 44 46                  MOV         AL,byte ptr 0x46[SI] 
107F    50                        PUSH        AX 
1080    8A 44 47                  MOV         AL,byte ptr 0x47[SI] 
1083    50                        PUSH        AX 
1084    89 C8                     MOV         AX,CX 
1086    89 DA                     MOV         DX,BX 
1088    52                        PUSH        DX 
1089    50                        PUSH        AX 
108A    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
108D    FF 74 02                  PUSH        word ptr 0x2[SI] 
1090    FF 74 44                  PUSH        word ptr 0x44[SI] 
1093    FF 74 42                  PUSH        word ptr 0x42[SI] 
1096    8B 84 5A 04               MOV         AX,word ptr 0x45a[SI] 
109A    31 D2                     XOR         DX,DX 
109C    52                        PUSH        DX 
109D    50                        PUSH        AX 
109E    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
10A1    FF 77 02                  PUSH        word ptr 0x2[BX] 
10A4    FF 37                     PUSH        word ptr [BX] 
10A6    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
10A9    FF 74 3E                  PUSH        word ptr 0x3e[SI] 
10AC    FF 74 3C                  PUSH        word ptr 0x3c[SI] 
10AF    B8 00 00                  MOV         AX,Png_DATA2 
10B2    50                        PUSH        AX 
10B3    B8 AF 04                  MOV         AX,offset L$366 
10B6    E9 64 FE                  JMP         L$159 
10B9                          L$167:
10B9    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
10BC    8B 84 56 04               MOV         AX,word ptr 0x456[SI] 
10C0    8B 94 58 04               MOV         DX,word ptr 0x458[SI] 
10C4    03 84 5A 04               ADD         AX,word ptr 0x45a[SI] 
10C8    B9 04 00                  MOV         CX,0x0004 
10CB    31 DB                     XOR         BX,BX 
10CD    9A 00 00 00 00            CALL        memset_ 
10D2    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
10D5    FF 74 42                  PUSH        word ptr 0x42[SI] 
10D8    FF 76 F6                  PUSH        word ptr -0xa[BP] 
10DB    FF 76 EC                  PUSH        word ptr -0x14[BP] 
10DE    8B 9C 5A 04               MOV         BX,word ptr 0x45a[SI] 
10E2    8B 84 56 04               MOV         AX,word ptr 0x456[SI] 
10E6    8B 94 58 04               MOV         DX,word ptr 0x458[SI] 
10EA    9A 00 00 00 00            CALL        inflate_zlib_ 
10EF    89 46 EE                  MOV         word ptr -0x12[BP],AX 
10F2    89 56 F2                  MOV         word ptr -0xe[BP],DX 
10F5    85 D2                     TEST        DX,DX 
10F7    7C 10                     JL          L$168 
10F9    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
10FC    3B 54 44                  CMP         DX,word ptr 0x44[SI] 
10FF    75 08                     JNE         L$168 
1101    3B 44 42                  CMP         AX,word ptr 0x42[SI] 
1104    75 03                     JNE         L$168 
1106    E9 CC 00                  JMP         L$170 
1109                          L$168:
1109    9A 00 00 00 00            CALL        clock_ 
110E    89 C1                     MOV         CX,AX 
1110    29 F9                     SUB         CX,DI 
1112    89 D3                     MOV         BX,DX 
1114    1B 5E F8                  SBB         BX,word ptr -0x8[BP] 
1117    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
111A    8A 44 2C                  MOV         AL,byte ptr 0x2c[SI] 
111D    30 E4                     XOR         AH,AH 
111F    50                        PUSH        AX 
1120    8A 44 46                  MOV         AL,byte ptr 0x46[SI] 
1123    50                        PUSH        AX 
1124    8A 44 47                  MOV         AL,byte ptr 0x47[SI] 
1127    50                        PUSH        AX 
1128    89 C8                     MOV         AX,CX 
112A    89 DA                     MOV         DX,BX 
112C    52                        PUSH        DX 
112D    50                        PUSH        AX 
112E    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1131    FF 74 02                  PUSH        word ptr 0x2[SI] 
1134    FF 74 44                  PUSH        word ptr 0x44[SI] 
1137    FF 74 42                  PUSH        word ptr 0x42[SI] 
113A    8B 94 5A 04               MOV         DX,word ptr 0x45a[SI] 
113E    31 C0                     XOR         AX,AX 
1140    50                        PUSH        AX 
1141    52                        PUSH        DX 
1142    C5 7C 04                  LDS         DI,dword ptr 0x4[SI] 
1145    FF 75 02                  PUSH        word ptr 0x2[DI] 
1148    FF 35                     PUSH        word ptr [DI] 
114A    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
114D    FF 74 3E                  PUSH        word ptr 0x3e[SI] 
1150    FF 74 3C                  PUSH        word ptr 0x3c[SI] 
1153    FF 76 F2                  PUSH        word ptr -0xe[BP] 
1156    FF 76 EE                  PUSH        word ptr -0x12[BP] 
1159    B8 00 00                  MOV         AX,Png_DATA2 
115C    50                        PUSH        AX 
115D    B8 35 05                  MOV         AX,offset L$367 
1160    50                        PUSH        AX 
1161    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1166    83 C4 24                  ADD         SP,0x0024 
1169    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
116D    D0 E8                     SHR         AL,0x01 
116F    D0 E8                     SHR         AL,0x01 
1171    24 01                     AND         AL,0x01 
1173    74 52                     JE          L$169 
1175    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1178    8A 44 2C                  MOV         AL,byte ptr 0x2c[SI] 
117B    30 E4                     XOR         AH,AH 
117D    50                        PUSH        AX 
117E    8A 44 46                  MOV         AL,byte ptr 0x46[SI] 
1181    50                        PUSH        AX 
1182    8A 44 47                  MOV         AL,byte ptr 0x47[SI] 
1185    50                        PUSH        AX 
1186    89 C8                     MOV         AX,CX 
1188    89 DA                     MOV         DX,BX 
118A    52                        PUSH        DX 
118B    50                        PUSH        AX 
118C    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
118F    FF 74 02                  PUSH        word ptr 0x2[SI] 
1192    FF 74 44                  PUSH        word ptr 0x44[SI] 
1195    FF 74 42                  PUSH        word ptr 0x42[SI] 
1198    8B 84 5A 04               MOV         AX,word ptr 0x45a[SI] 
119C    31 D2                     XOR         DX,DX 
119E    52                        PUSH        DX 
119F    50                        PUSH        AX 
11A0    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
11A3    FF 77 02                  PUSH        word ptr 0x2[BX] 
11A6    FF 37                     PUSH        word ptr [BX] 
11A8    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
11AB    FF 74 3E                  PUSH        word ptr 0x3e[SI] 
11AE    FF 74 3C                  PUSH        word ptr 0x3c[SI] 
11B1    FF 76 F2                  PUSH        word ptr -0xe[BP] 
11B4    FF 76 EE                  PUSH        word ptr -0x12[BP] 
11B7    B8 00 00                  MOV         AX,Png_DATA2 
11BA    50                        PUSH        AX 
11BB    B8 BE 05                  MOV         AX,offset L$368 
11BE    50                        PUSH        AX 
11BF    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
11C4    83 C4 24                  ADD         SP,0x0024 
11C7                          L$169:
11C7    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
11CA    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
11CD    9A 00 00 00 00            CALL        free_ 
11D2    E9 51 FD                  JMP         L$160 
11D5                          L$170:
11D5    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
11D8    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
11DB    89 F0                     MOV         AX,SI 
11DD    8C DA                     MOV         DX,DS 
11DF    0E                        PUSH        CS 
11E0    E8 00 00                  CALL        bool far PngDecoder::UnfilterScanlines( char unsigned far * ) 
11E3    84 C0                     TEST        AL,AL 
11E5    74 06                     JE          L$171 
11E7    C6 46 FC 01               MOV         byte ptr -0x4[BP],0x01 
11EB    EB 03                     JMP         L$172 
11ED                          L$171:
11ED    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
11F0                          L$172:
11F0    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
11F3    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
11F6    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
11F9    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
11FC    9A 00 00 00 00            CALL        free_ 
1201    9A 00 00 00 00            CALL        clock_ 
1206    89 C1                     MOV         CX,AX 
1208    29 F9                     SUB         CX,DI 
120A    89 D3                     MOV         BX,DX 
120C    1B 5E F8                  SBB         BX,word ptr -0x8[BP] 
120F    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1212    84 C0                     TEST        AL,AL 
1214    74 02                     JE          L$173 
1216    B0 01                     MOV         AL,0x01 
1218                          L$173:
1218    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
121B    88 44 38                  MOV         byte ptr 0x38[SI],AL 
121E    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
1222    75 03                     JNE         L$174 
1224    E9 CE 00                  JMP         L$176 
1227                          L$174:
1227    8A 44 3A                  MOV         AL,byte ptr 0x3a[SI] 
122A    30 E4                     XOR         AH,AH 
122C    50                        PUSH        AX 
122D    C5 7C 04                  LDS         DI,dword ptr 0x4[SI] 
1230    8A 45 14                  MOV         AL,byte ptr 0x14[DI] 
1233    50                        PUSH        AX 
1234    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1237    26 8A 44 2C               MOV         AL,byte ptr ES:0x2c[SI] 
123B    50                        PUSH        AX 
123C    26 8A 44 46               MOV         AL,byte ptr ES:0x46[SI] 
1240    50                        PUSH        AX 
1241    26 8A 44 47               MOV         AL,byte ptr ES:0x47[SI] 
1245    50                        PUSH        AX 
1246    8A 45 06                  MOV         AL,byte ptr 0x6[DI] 
1249    50                        PUSH        AX 
124A    89 C8                     MOV         AX,CX 
124C    89 DA                     MOV         DX,BX 
124E    52                        PUSH        DX 
124F    50                        PUSH        AX 
1250    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1253    FF 74 02                  PUSH        word ptr 0x2[SI] 
1256    FF 74 44                  PUSH        word ptr 0x44[SI] 
1259    FF 74 42                  PUSH        word ptr 0x42[SI] 
125C    8B 94 5A 04               MOV         DX,word ptr 0x45a[SI] 
1260    31 C0                     XOR         AX,AX 
1262    50                        PUSH        AX 
1263    52                        PUSH        DX 
1264    C5 7C 04                  LDS         DI,dword ptr 0x4[SI] 
1267    FF 75 02                  PUSH        word ptr 0x2[DI] 
126A    FF 35                     PUSH        word ptr [DI] 
126C    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
126F    FF 74 3E                  PUSH        word ptr 0x3e[SI] 
1272    FF 74 3C                  PUSH        word ptr 0x3c[SI] 
1275    B8 00 00                  MOV         AX,Png_DATA2 
1278    50                        PUSH        AX 
1279    B8 4E 06                  MOV         AX,offset L$369 
127C    50                        PUSH        AX 
127D    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1282    83 C4 26                  ADD         SP,0x0026 
1285    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
1289    D0 E8                     SHR         AL,0x01 
128B    D0 E8                     SHR         AL,0x01 
128D    24 01                     AND         AL,0x01 
128F    74 61                     JE          L$175 
1291    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1294    8A 44 3A                  MOV         AL,byte ptr 0x3a[SI] 
1297    30 E4                     XOR         AH,AH 
1299    50                        PUSH        AX 
129A    C5 7C 04                  LDS         DI,dword ptr 0x4[SI] 
129D    8A 45 14                  MOV         AL,byte ptr 0x14[DI] 
12A0    50                        PUSH        AX 
12A1    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
12A4    26 8A 44 2C               MOV         AL,byte ptr ES:0x2c[SI] 
12A8    50                        PUSH        AX 
12A9    26 8A 44 46               MOV         AL,byte ptr ES:0x46[SI] 
12AD    50                        PUSH        AX 
12AE    26 8A 44 47               MOV         AL,byte ptr ES:0x47[SI] 
12B2    50                        PUSH        AX 
12B3    8A 45 06                  MOV         AL,byte ptr 0x6[DI] 
12B6    50                        PUSH        AX 
12B7    89 C8                     MOV         AX,CX 
12B9    89 DA                     MOV         DX,BX 
12BB    52                        PUSH        DX 
12BC    50                        PUSH        AX 
12BD    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
12C0    FF 74 02                  PUSH        word ptr 0x2[SI] 
12C3    FF 74 44                  PUSH        word ptr 0x44[SI] 
12C6    FF 74 42                  PUSH        word ptr 0x42[SI] 
12C9    8B 84 5A 04               MOV         AX,word ptr 0x45a[SI] 
12CD    31 D2                     XOR         DX,DX 
12CF    52                        PUSH        DX 
12D0    50                        PUSH        AX 
12D1    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
12D4    FF 77 02                  PUSH        word ptr 0x2[BX] 
12D7    FF 37                     PUSH        word ptr [BX] 
12D9    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
12DC    FF 74 3E                  PUSH        word ptr 0x3e[SI] 
12DF    FF 74 3C                  PUSH        word ptr 0x3c[SI] 
12E2    B8 00 00                  MOV         AX,Png_DATA2 
12E5    50                        PUSH        AX 
12E6    B8 D4 06                  MOV         AX,offset L$370 
12E9    50                        PUSH        AX 
12EA    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
12EF    83 C4 26                  ADD         SP,0x0026 
12F2                          L$175:
12F2    E9 A1 00                  JMP         L$177 
12F5                          L$176:
12F5    8A 44 2C                  MOV         AL,byte ptr 0x2c[SI] 
12F8    30 E4                     XOR         AH,AH 
12FA    50                        PUSH        AX 
12FB    8A 44 46                  MOV         AL,byte ptr 0x46[SI] 
12FE    50                        PUSH        AX 
12FF    8A 44 47                  MOV         AL,byte ptr 0x47[SI] 
1302    50                        PUSH        AX 
1303    89 C8                     MOV         AX,CX 
1305    89 DA                     MOV         DX,BX 
1307    52                        PUSH        DX 
1308    50                        PUSH        AX 
1309    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
130C    FF 74 02                  PUSH        word ptr 0x2[SI] 
130F    FF 74 44                  PUSH        word ptr 0x44[SI] 
1312    FF 74 42                  PUSH        word ptr 0x42[SI] 
1315    8B 94 5A 04               MOV         DX,word ptr 0x45a[SI] 
1319    31 C0                     XOR         AX,AX 
131B    50                        PUSH        AX 
131C    52                        PUSH        DX 
131D    C5 7C 04                  LDS         DI,dword ptr 0x4[SI] 
1320    FF 75 02                  PUSH        word ptr 0x2[DI] 
1323    FF 35                     PUSH        word ptr [DI] 
1325    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1328    FF 74 3E                  PUSH        word ptr 0x3e[SI] 
132B    FF 74 3C                  PUSH        word ptr 0x3c[SI] 
132E    B8 00 00                  MOV         AX,Png_DATA2 
1331    50                        PUSH        AX 
1332    B8 61 07                  MOV         AX,offset L$371 
1335    50                        PUSH        AX 
1336    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
133B    83 C4 20                  ADD         SP,0x0020 
133E    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
1342    D0 E8                     SHR         AL,0x01 
1344    D0 E8                     SHR         AL,0x01 
1346    24 01                     AND         AL,0x01 
1348    74 4C                     JE          L$177 
134A    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
134D    8A 44 2C                  MOV         AL,byte ptr 0x2c[SI] 
1350    30 E4                     XOR         AH,AH 
1352    50                        PUSH        AX 
1353    8A 44 46                  MOV         AL,byte ptr 0x46[SI] 
1356    50                        PUSH        AX 
1357    8A 44 47                  MOV         AL,byte ptr 0x47[SI] 
135A    50                        PUSH        AX 
135B    89 C8                     MOV         AX,CX 
135D    89 DA                     MOV         DX,BX 
135F    52                        PUSH        DX 
1360    50                        PUSH        AX 
1361    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1364    FF 74 02                  PUSH        word ptr 0x2[SI] 
1367    FF 74 44                  PUSH        word ptr 0x44[SI] 
136A    FF 74 42                  PUSH        word ptr 0x42[SI] 
136D    8B 84 5A 04               MOV         AX,word ptr 0x45a[SI] 
1371    31 D2                     XOR         DX,DX 
1373    52                        PUSH        DX 
1374    50                        PUSH        AX 
1375    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
1378    FF 77 02                  PUSH        word ptr 0x2[BX] 
137B    FF 37                     PUSH        word ptr [BX] 
137D    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1380    FF 74 3E                  PUSH        word ptr 0x3e[SI] 
1383    FF 74 3C                  PUSH        word ptr 0x3c[SI] 
1386    B8 00 00                  MOV         AX,Png_DATA2 
1389    50                        PUSH        AX 
138A    B8 E0 07                  MOV         AX,offset L$372 
138D    50                        PUSH        AX 
138E    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
1393    83 C4 20                  ADD         SP,0x0020 
1396                          L$177:
1396    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1399    E9 4D F5                  JMP         L$96 

Routine Size: 1392 bytes,    Routine Base: Png_TEXT + 0E2C

139C                          bool far PngDecoder::UnfilterScanlines( char unsigned far * ):
139C    56                        PUSH        SI 
139D    57                        PUSH        DI 
139E    55                        PUSH        BP 
139F    89 E5                     MOV         BP,SP 
13A1    83 EC 14                  SUB         SP,0x0014 
13A4    89 C6                     MOV         SI,AX 
13A6    89 56 EC                  MOV         word ptr -0x14[BP],DX 
13A9    89 DF                     MOV         DI,BX 
13AB    89 4E F4                  MOV         word ptr -0xc[BP],CX 
13AE    8E DA                     MOV         DS,DX 
13B0    8B 44 40                  MOV         AX,word ptr 0x40[SI] 
13B3    9A 00 00 00 00            CALL        malloc_ 
13B8    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
13BB    89 84 5E 04               MOV         word ptr 0x45e[SI],AX 
13BF    89 94 60 04               MOV         word ptr 0x460[SI],DX 
13C3    8B 44 40                  MOV         AX,word ptr 0x40[SI] 
13C6    9A 00 00 00 00            CALL        malloc_ 
13CB    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
13CE    89 84 62 04               MOV         word ptr 0x462[SI],AX 
13D2    89 94 64 04               MOV         word ptr 0x464[SI],DX 
13D6    8B 94 5E 04               MOV         DX,word ptr 0x45e[SI] 
13DA    8B 84 60 04               MOV         AX,word ptr 0x460[SI] 
13DE    85 C0                     TEST        AX,AX 
13E0    75 04                     JNE         L$178 
13E2    85 D2                     TEST        DX,DX 
13E4    74 10                     JE          L$179 
13E6                          L$178:
13E6    8B 94 62 04               MOV         DX,word ptr 0x462[SI] 
13EA    8B 84 64 04               MOV         AX,word ptr 0x464[SI] 
13EE    85 C0                     TEST        AX,AX 
13F0    75 09                     JNE         L$180 
13F2    85 D2                     TEST        DX,DX 
13F4    75 05                     JNE         L$180 
13F6                          L$179:
13F6    30 C0                     XOR         AL,AL 
13F8    E9 2B FA                  JMP         L$154 
13FB                          L$180:
13FB    8B 4C 40                  MOV         CX,word ptr 0x40[SI] 
13FE    89 D0                     MOV         AX,DX 
1400    8B 94 64 04               MOV         DX,word ptr 0x464[SI] 
1404    31 DB                     XOR         BX,BX 
1406    9A 00 00 00 00            CALL        memset_ 
140B    C7 46 F6 00 00            MOV         word ptr -0xa[BP],0x0000 
1410    E9 19 02                  JMP         L$201 
1413                          L$181:
1413    8A 54 49                  MOV         DL,byte ptr 0x49[SI] 
1416    30 F6                     XOR         DH,DH 
1418    89 D0                     MOV         AX,DX 
141A    3B 54 40                  CMP         DX,word ptr 0x40[SI] 
141D    76 03                     JBE         L$182 
141F    8B 44 40                  MOV         AX,word ptr 0x40[SI] 
1422                          L$182:
1422    89 C1                     MOV         CX,AX 
1424    EB 27                     JMP         L$184 
1426                          L$183:
1426    89 CA                     MOV         DX,CX 
1428    29 C2                     SUB         DX,AX 
142A    89 56 EE                  MOV         word ptr -0x12[BP],DX 
142D    C5 94 5E 04               LDS         DX,dword ptr 0x45e[SI] 
1431    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
1434    01 D3                     ADD         BX,DX 
1436    89 5E F0                  MOV         word ptr -0x10[BP],BX 
1439    01 CA                     ADD         DX,CX 
143B    89 56 EE                  MOV         word ptr -0x12[BP],DX 
143E    89 D3                     MOV         BX,DX 
1440    8A 17                     MOV         DL,byte ptr [BX] 
1442    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
1445    02 17                     ADD         DL,byte ptr [BX] 
1447    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
144A    88 17                     MOV         byte ptr [BX],DL 
144C    41                        INC         CX 
144D                          L$184:
144D    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
1450    3B 4C 40                  CMP         CX,word ptr 0x40[SI] 
1453    72 D1                     JB          L$183 
1455    E9 98 01                  JMP         L$200 
1458                          L$185:
1458    31 C9                     XOR         CX,CX 
145A    EB 22                     JMP         L$187 
145C                          L$186:
145C    C5 84 5E 04               LDS         AX,dword ptr 0x45e[SI] 
1460    01 C8                     ADD         AX,CX 
1462    89 46 EE                  MOV         word ptr -0x12[BP],AX 
1465    8E 46 EC                  MOV         ES,word ptr -0x14[BP] 
1468    26 C4 94 62 04            LES         DX,dword ptr ES:0x462[SI] 
146D    01 CA                     ADD         DX,CX 
146F    89 C3                     MOV         BX,AX 
1471    8A 07                     MOV         AL,byte ptr [BX] 
1473    89 D3                     MOV         BX,DX 
1475    26 02 07                  ADD         AL,byte ptr ES:[BX] 
1478    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
147B    88 07                     MOV         byte ptr [BX],AL 
147D    41                        INC         CX 
147E                          L$187:
147E    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
1481    3B 4C 40                  CMP         CX,word ptr 0x40[SI] 
1484    72 D6                     JB          L$186 
1486    E9 67 01                  JMP         L$200 
1489                          L$188:
1489    8A 54 49                  MOV         DL,byte ptr 0x49[SI] 
148C    30 F6                     XOR         DH,DH 
148E    89 D0                     MOV         AX,DX 
1490    3B 54 40                  CMP         DX,word ptr 0x40[SI] 
1493    76 03                     JBE         L$189 
1495    8B 44 40                  MOV         AX,word ptr 0x40[SI] 
1498                          L$189:
1498    31 C9                     XOR         CX,CX 
149A    EB 2D                     JMP         L$191 
149C                          L$190:
149C    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
149F    C5 9C 62 04               LDS         BX,dword ptr 0x462[SI] 
14A3    01 CB                     ADD         BX,CX 
14A5    8A 1F                     MOV         BL,byte ptr [BX] 
14A7    30 FF                     XOR         BH,BH 
14A9    D1 FB                     SAR         BX,0x01 
14AB    89 5E F0                  MOV         word ptr -0x10[BP],BX 
14AE    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
14B1    C5 9C 5E 04               LDS         BX,dword ptr 0x45e[SI] 
14B5    01 CB                     ADD         BX,CX 
14B7    8A 17                     MOV         DL,byte ptr [BX] 
14B9    88 56 EE                  MOV         byte ptr -0x12[BP],DL 
14BC    C6 46 EF 00               MOV         byte ptr -0x11[BP],0x00 
14C0    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
14C3    03 56 F0                  ADD         DX,word ptr -0x10[BP] 
14C6    88 17                     MOV         byte ptr [BX],DL 
14C8    41                        INC         CX 
14C9                          L$191:
14C9    39 C1                     CMP         CX,AX 
14CB    72 CF                     JB          L$190 
14CD    89 C1                     MOV         CX,AX 
14CF    EB 5B                     JMP         L$193 
14D1                          L$192:
14D1    89 CB                     MOV         BX,CX 
14D3    29 C3                     SUB         BX,AX 
14D5    8B 94 5E 04               MOV         DX,word ptr 0x45e[SI] 
14D9    89 56 EE                  MOV         word ptr -0x12[BP],DX 
14DC    8E 9C 60 04               MOV         DS,word ptr 0x460[SI] 
14E0    01 D3                     ADD         BX,DX 
14E2    8A 17                     MOV         DL,byte ptr [BX] 
14E4    8E 46 EC                  MOV         ES,word ptr -0x14[BP] 
14E7    26 8B 9C 62 04            MOV         BX,word ptr ES:0x462[SI] 
14EC    26 8E 84 64 04            MOV         ES,word ptr ES:0x464[SI] 
14F1    01 CB                     ADD         BX,CX 
14F3    26 8A 37                  MOV         DH,byte ptr ES:[BX] 
14F6    88 76 FE                  MOV         byte ptr -0x2[BP],DH 
14F9    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
14FC    01 CB                     ADD         BX,CX 
14FE    8A 37                     MOV         DH,byte ptr [BX] 
1500    88 76 EE                  MOV         byte ptr -0x12[BP],DH 
1503    C6 46 EF 00               MOV         byte ptr -0x11[BP],0x00 
1507    88 56 F0                  MOV         byte ptr -0x10[BP],DL 
150A    C6 46 F1 00               MOV         byte ptr -0xf[BP],0x00 
150E    8A 56 FE                  MOV         DL,byte ptr -0x2[BP] 
1511    88 56 F2                  MOV         byte ptr -0xe[BP],DL 
1514    C6 46 F3 00               MOV         byte ptr -0xd[BP],0x00 
1518    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
151B    03 56 F2                  ADD         DX,word ptr -0xe[BP] 
151E    D1 FA                     SAR         DX,0x01 
1520    89 56 F0                  MOV         word ptr -0x10[BP],DX 
1523    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
1526    03 56 F0                  ADD         DX,word ptr -0x10[BP] 
1529    88 17                     MOV         byte ptr [BX],DL 
152B    41                        INC         CX 
152C                          L$193:
152C    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
152F    3B 4C 40                  CMP         CX,word ptr 0x40[SI] 
1532    72 9D                     JB          L$192 
1534    E9 B9 00                  JMP         L$200 
1537                          L$194:
1537    8A 44 49                  MOV         AL,byte ptr 0x49[SI] 
153A    30 E4                     XOR         AH,AH 
153C    89 46 F8                  MOV         word ptr -0x8[BP],AX 
153F    3B 44 40                  CMP         AX,word ptr 0x40[SI] 
1542    76 06                     JBE         L$195 
1544    8B 44 40                  MOV         AX,word ptr 0x40[SI] 
1547    89 46 F8                  MOV         word ptr -0x8[BP],AX 
154A                          L$195:
154A    31 C9                     XOR         CX,CX 
154C    EB 25                     JMP         L$197 
154E                          L$196:
154E    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
1551    C5 84 5E 04               LDS         AX,dword ptr 0x45e[SI] 
1555    01 C8                     ADD         AX,CX 
1557    89 46 EE                  MOV         word ptr -0x12[BP],AX 
155A    8E 46 EC                  MOV         ES,word ptr -0x14[BP] 
155D    26 C4 94 62 04            LES         DX,dword ptr ES:0x462[SI] 
1562    01 CA                     ADD         DX,CX 
1564    89 C3                     MOV         BX,AX 
1566    8A 07                     MOV         AL,byte ptr [BX] 
1568    89 D3                     MOV         BX,DX 
156A    26 02 07                  ADD         AL,byte ptr ES:[BX] 
156D    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
1570    88 07                     MOV         byte ptr [BX],AL 
1572    41                        INC         CX 
1573                          L$197:
1573    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1576    39 C1                     CMP         CX,AX 
1578    72 D4                     JB          L$196 
157A    89 C1                     MOV         CX,AX 
157C    EB 6A                     JMP         L$199 
157E                          L$198:
157E    89 C8                     MOV         AX,CX 
1580    2B 46 F8                  SUB         AX,word ptr -0x8[BP] 
1583    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1586    C5 84 5E 04               LDS         AX,dword ptr 0x45e[SI] 
158A    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
158D    01 C3                     ADD         BX,AX 
158F    8A 17                     MOV         DL,byte ptr [BX] 
1591    88 56 FA                  MOV         byte ptr -0x6[BP],DL 
1594    8E 46 EC                  MOV         ES,word ptr -0x14[BP] 
1597    26 8B 94 62 04            MOV         DX,word ptr ES:0x462[SI] 
159C    89 56 EE                  MOV         word ptr -0x12[BP],DX 
159F    26 8B 94 64 04            MOV         DX,word ptr ES:0x464[SI] 
15A4    8E C2                     MOV         ES,DX 
15A6    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
15A9    01 CB                     ADD         BX,CX 
15AB    26 8A 17                  MOV         DL,byte ptr ES:[BX] 
15AE    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
15B1    03 5E F0                  ADD         BX,word ptr -0x10[BP] 
15B4    26 8A 1F                  MOV         BL,byte ptr ES:[BX] 
15B7    8C 5E EE                  MOV         word ptr -0x12[BP],DS 
15BA    01 C8                     ADD         AX,CX 
15BC    89 46 F0                  MOV         word ptr -0x10[BP],AX 
15BF    30 FF                     XOR         BH,BH 
15C1    30 F6                     XOR         DH,DH 
15C3    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
15C6    88 46 F2                  MOV         byte ptr -0xe[BP],AL 
15C9    88 7E F3                  MOV         byte ptr -0xd[BP],BH 
15CC    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
15CF    E8 00 00                  CALL        char unsigned far PngPaethPredictor( char unsigned, char unsigned, char unsigned ) 
15D2    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
15D5    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
15D8    8A 17                     MOV         DL,byte ptr [BX] 
15DA    00 C2                     ADD         DL,AL 
15DC    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
15DF    C5 9C 5E 04               LDS         BX,dword ptr 0x45e[SI] 
15E3    01 CB                     ADD         BX,CX 
15E5    88 17                     MOV         byte ptr [BX],DL 
15E7    41                        INC         CX 
15E8                          L$199:
15E8    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
15EB    3B 4C 40                  CMP         CX,word ptr 0x40[SI] 
15EE    72 8E                     JB          L$198 
15F0                          L$200:
15F0    FF 76 F6                  PUSH        word ptr -0xa[BP] 
15F3    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
15F6    8B 9C 5E 04               MOV         BX,word ptr 0x45e[SI] 
15FA    8B 8C 60 04               MOV         CX,word ptr 0x460[SI] 
15FE    89 F0                     MOV         AX,SI 
1600    8C DA                     MOV         DX,DS 
1602    0E                        PUSH        CS 
1603    E8 00 00                  CALL        void far PngDecoder::EmitSourceRow( char unsigned far *, short unsigned ) 
1606    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
1609    8B 9C 62 04               MOV         BX,word ptr 0x462[SI] 
160D    8B 84 64 04               MOV         AX,word ptr 0x464[SI] 
1611    8B 8C 5E 04               MOV         CX,word ptr 0x45e[SI] 
1615    8B 94 60 04               MOV         DX,word ptr 0x460[SI] 
1619    89 8C 62 04               MOV         word ptr 0x462[SI],CX 
161D    89 94 64 04               MOV         word ptr 0x464[SI],DX 
1621    89 9C 5E 04               MOV         word ptr 0x45e[SI],BX 
1625    89 84 60 04               MOV         word ptr 0x460[SI],AX 
1629    FF 46 F6                  INC         word ptr -0xa[BP] 
162C                          L$201:
162C    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
162F    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
1632    3B 44 3E                  CMP         AX,word ptr 0x3e[SI] 
1635    72 03                     JB          L$202 
1637    E9 EA F7                  JMP         L$153 
163A                          L$202:
163A    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
163D    8A 05                     MOV         AL,byte ptr [DI] 
163F    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
1642    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
1645    FF 74 40                  PUSH        word ptr 0x40[SI] 
1648    47                        INC         DI 
1649    8B 84 5E 04               MOV         AX,word ptr 0x45e[SI] 
164D    8B 94 60 04               MOV         DX,word ptr 0x460[SI] 
1651    89 FB                     MOV         BX,DI 
1653    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
1656    9A 00 00 00 00            CALL        memcpy_ 
165B    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
165E    03 7C 40                  ADD         DI,word ptr 0x40[SI] 
1661    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1664    3C 02                     CMP         AL,0x02 
1666    72 16                     JB          L$206 
1668    77 03                     JA          L$203 
166A    E9 EB FD                  JMP         L$185 
166D                          L$203:
166D    3C 04                     CMP         AL,0x04 
166F    75 03                     JNE         L$204 
1671    E9 C3 FE                  JMP         L$194 
1674                          L$204:
1674    3C 03                     CMP         AL,0x03 
1676    75 03                     JNE         L$205 
1678    E9 0E FE                  JMP         L$188 
167B                          L$205:
167B    E9 78 FD                  JMP         L$179 
167E                          L$206:
167E    3C 01                     CMP         AL,0x01 
1680    75 03                     JNE         L$207 
1682    E9 8E FD                  JMP         L$181 
1685                          L$207:
1685    84 C0                     TEST        AL,AL 
1687    75 03                     JNE         L$208 
1689    E9 64 FF                  JMP         L$200 
168C                          L$208:
168C    E9 67 FD                  JMP         L$179 

Routine Size: 755 bytes,    Routine Base: Png_TEXT + 139C

168F                          void far PngDecoder::EmitSourceRow( char unsigned far *, short unsigned ):
168F    56                        PUSH        SI 
1690    57                        PUSH        DI 
1691    55                        PUSH        BP 
1692    89 E5                     MOV         BP,SP 
1694    83 EC 0E                  SUB         SP,0x000e 
1697    89 C6                     MOV         SI,AX 
1699    89 56 FE                  MOV         word ptr -0x2[BP],DX 
169C    89 5E FA                  MOV         word ptr -0x6[BP],BX 
169F    89 4E FC                  MOV         word ptr -0x4[BP],CX 
16A2    8E DA                     MOV         DS,DX 
16A4    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
16A7    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
16AA    8E C2                     MOV         ES,DX 
16AC    26 3B 44 3E               CMP         AX,word ptr ES:0x3e[SI] 
16B0    75 21                     JNE         L$211 
16B2    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
16B5    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
16B8    72 03                     JB          L$210 
16BA                          L$209:
16BA    E9 B3 EF                  JMP         L$67 
16BD                          L$210:
16BD    50                        PUSH        AX 
16BE    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
16C1    89 F0                     MOV         AX,SI 
16C3    0E                        PUSH        CS 
16C4    E8 00 00                  CALL        void far PngDecoder::EmitRow( char unsigned far *, int ) 
16C7    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
16CA    40                        INC         AX 
16CB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
16CE    89 44 02                  MOV         word ptr 0x2[SI],AX 
16D1    EB E7                     JMP         L$209 
16D3                          L$211:
16D3    89 46 F4                  MOV         word ptr -0xc[BP],AX 
16D6    C7 46 F6 00 00            MOV         word ptr -0xa[BP],0x0000 
16DB    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
16DE    31 D2                     XOR         DX,DX 
16E0    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
16E3    31 C9                     XOR         CX,CX 
16E5    9A 00 00 00 00            CALL        __U4M 
16EA    06                        PUSH        ES 
16EB    1F                        POP         DS 
16EC    8B 7C 3E                  MOV         DI,word ptr 0x3e[SI] 
16EF    89 FB                     MOV         BX,DI 
16F1    31 C9                     XOR         CX,CX 
16F3    9A 00 00 00 00            CALL        __U4D 
16F8    89 46 F2                  MOV         word ptr -0xe[BP],AX 
16FB    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
16FE    05 01 00                  ADD         AX,0x0001 
1701    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1704    83 D2 00                  ADC         DX,0x0000 
1707    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
170A    31 C9                     XOR         CX,CX 
170C    9A 00 00 00 00            CALL        __U4M 
1711    89 FB                     MOV         BX,DI 
1713    31 C9                     XOR         CX,CX 
1715    9A 00 00 00 00            CALL        __U4D 
171A    89 46 F8                  MOV         word ptr -0x8[BP],AX 
171D    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
1720    EB 17                     JMP         L$213 
1722                          L$212:
1722    57                        PUSH        DI 
1723    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
1726    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
1729    89 F0                     MOV         AX,SI 
172B    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
172E    0E                        PUSH        CS 
172F    E8 00 00                  CALL        void far PngDecoder::EmitRow( char unsigned far *, int ) 
1732    47                        INC         DI 
1733    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1736    89 7C 02                  MOV         word ptr 0x2[SI],DI 
1739                          L$213:
1739    3B 7E F8                  CMP         DI,word ptr -0x8[BP] 
173C    7C 03                     JL          L$215 
173E                          L$214:
173E    E9 2F EF                  JMP         L$67 
1741                          L$215:
1741    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1744    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
1747    3B 7F 02                  CMP         DI,word ptr 0x2[BX] 
174A    72 D6                     JB          L$212 
174C    EB F0                     JMP         L$214 

Routine Size: 191 bytes,    Routine Base: Png_TEXT + 168F

174E                          void far PngDecoder::EmitRow( char unsigned far *, int ):
174E    56                        PUSH        SI 
174F    57                        PUSH        DI 
1750    55                        PUSH        BP 
1751    89 E5                     MOV         BP,SP 
1753    83 EC 5E                  SUB         SP,0x005e 
1756    50                        PUSH        AX 
1757    52                        PUSH        DX 
1758    53                        PUSH        BX 
1759    51                        PUSH        CX 
175A    8E DA                     MOV         DS,DX 
175C    89 C3                     MOV         BX,AX 
175E    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
1761    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
1764    05 08 00                  ADD         AX,0x0008 
1767    BB 3C 04                  MOV         BX,0x043c 
176A    53                        PUSH        BX 
176B    BB 66 08                  MOV         BX,offset L$373 
176E    B9 00 00                  MOV         CX,Png_DATA2 
1771    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
1776    89 C1                     MOV         CX,AX 
1778    8E DA                     MOV         DS,DX 
177A    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
177D    BA 07 00                  MOV         DX,0x0007 
1780    F7 EA                     IMUL        DX 
1782    89 C6                     MOV         SI,AX 
1784    01 CE                     ADD         SI,CX 
1786    16                        PUSH        SS 
1787    07                        POP         ES 
1788    8D 7E A2                  LEA         DI,-0x5e[BP] 
178B    A5                        MOVSW       
178C    A5                        MOVSW       
178D    A5                        MOVSW       
178E    A4                        MOVSB       
178F    B8 3E 04                  MOV         AX,0x043e 
1792    50                        PUSH        AX 
1793    BB 7E 08                  MOV         BX,offset L$374 
1796    B9 00 00                  MOV         CX,Png_DATA2 
1799    8C D2                     MOV         DX,SS 
179B    8D 46 A2                  LEA         AX,-0x5e[BP] 
179E    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
17A3    89 46 DC                  MOV         word ptr -0x24[BP],AX 
17A6    89 56 DE                  MOV         word ptr -0x22[BP],DX 
17A9    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
17AC    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
17AF    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
17B2    8B 76 A0                  MOV         SI,word ptr -0x60[BP] 
17B5    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
17B8    8B 07                     MOV         AX,word ptr [BX] 
17BA    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
17BD    89 F3                     MOV         BX,SI 
17BF    3B 47 3C                  CMP         AX,word ptr 0x3c[BX] 
17C2    75 04                     JNE         L$216 
17C4    B7 01                     MOV         BH,0x01 
17C6    EB 02                     JMP         L$217 
17C8                          L$216:
17C8    30 FF                     XOR         BH,BH 
17CA                          L$217:
17CA    88 FB                     MOV         BL,BH 
17CC    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
17CF    8B 76 A0                  MOV         SI,word ptr -0x60[BP] 
17D2    8B 74 04                  MOV         SI,word ptr 0x4[SI] 
17D5    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
17D8    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
17DB    80 7C 06 08               CMP         byte ptr 0x6[SI],0x08 
17DF    75 22                     JNE         L$218 
17E1    84 FF                     TEST        BH,BH 
17E3    74 6E                     JE          L$221 
17E5    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
17E8    89 FE                     MOV         SI,DI 
17EA    80 7C 47 00               CMP         byte ptr 0x47[SI],0x00 
17EE    75 63                     JNE         L$221 
17F0    80 7C 46 08               CMP         byte ptr 0x46[SI],0x08 
17F4    75 5D                     JNE         L$221 
17F6    80 7C 3A 00               CMP         byte ptr 0x3a[SI],0x00 
17FA    75 57                     JNE         L$221 
17FC    31 FE                     XOR         SI,DI 
17FE    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
1801    EB 3D                     JMP         L$220 
1803                          L$218:
1803    E9 A6 04                  JMP         L$258 
1806                          L$219:
1806    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
1809    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
180C    01 F3                     ADD         BX,SI 
180E    8A 17                     MOV         DL,byte ptr [BX] 
1810    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1813    83 E3 03                  AND         BX,0x0003 
1816    D1 E3                     SHL         BX,0x01 
1818    D1 E3                     SHL         BX,0x01 
181A    89 F0                     MOV         AX,SI 
181C    25 03 00                  AND         AX,0x0003 
181F    01 C3                     ADD         BX,AX 
1821    36 8A 87 00 00            MOV         AL,byte ptr SS:char signed const far ImageDecoder::colourDitherMatrix[][BX] 
1826    98                        CBW         
1827    50                        PUSH        AX 
1828    88 D3                     MOV         BL,DL 
182A    30 FF                     XOR         BH,BH 
182C    53                        PUSH        BX 
182D    89 D9                     MOV         CX,BX 
182F    89 F8                     MOV         AX,DI 
1831    8B 56 9E                  MOV         DX,word ptr -0x62[BP] 
1834    0E                        PUSH        CS 
1835    E8 00 00                  CALL        char unsigned far PngDecoder::MapColour( char unsigned, char unsigned, char unsigned, int ) 
1838    C5 5E DC                  LDS         BX,dword ptr -0x24[BP] 
183B    01 F3                     ADD         BX,SI 
183D    88 07                     MOV         byte ptr [BX],AL 
183F    46                        INC         SI 
1840                          L$220:
1840    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1843    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1846    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
1849    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
184C    3B 37                     CMP         SI,word ptr [BX] 
184E    72 B6                     JB          L$219 
1850    E9 2E 09                  JMP         L$313 
1853                          L$221:
1853    84 DB                     TEST        BL,BL 
1855    74 2B                     JE          L$222 
1857    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
185A    8B 76 A0                  MOV         SI,word ptr -0x60[BP] 
185D    80 7C 47 02               CMP         byte ptr 0x47[SI],0x02 
1861    75 1F                     JNE         L$222 
1863    80 7C 46 08               CMP         byte ptr 0x46[SI],0x08 
1867    75 19                     JNE         L$222 
1869    80 7C 3A 00               CMP         byte ptr 0x3a[SI],0x00 
186D    75 72                     JNE         L$225 
186F    8B 76 9C                  MOV         SI,word ptr -0x64[BP] 
1872    8B 46 9A                  MOV         AX,word ptr -0x66[BP] 
1875    89 46 E0                  MOV         word ptr -0x20[BP],AX 
1878    C7 46 CC 00 00            MOV         word ptr -0x34[BP],0x0000 
187D    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
1880    EB 49                     JMP         L$224 
1882                          L$222:
1882    EB 5D                     JMP         L$225 
1884                          L$223:
1884    8E 5E E0                  MOV         DS,word ptr -0x20[BP] 
1887    8A 34                     MOV         DH,byte ptr [SI] 
1889    46                        INC         SI 
188A    8A 0C                     MOV         CL,byte ptr [SI] 
188C    46                        INC         SI 
188D    8A 14                     MOV         DL,byte ptr [SI] 
188F    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1892    30 E4                     XOR         AH,AH 
1894    24 03                     AND         AL,0x03 
1896    D1 E0                     SHL         AX,0x01 
1898    D1 E0                     SHL         AX,0x01 
189A    8B 5E CC                  MOV         BX,word ptr -0x34[BP] 
189D    30 FF                     XOR         BH,BH 
189F    80 E3 03                  AND         BL,0x03 
18A2    46                        INC         SI 
18A3    01 C3                     ADD         BX,AX 
18A5    36 8A 87 00 00            MOV         AL,byte ptr SS:char signed const far ImageDecoder::colourDitherMatrix[][BX] 
18AA    98                        CBW         
18AB    50                        PUSH        AX 
18AC    88 D0                     MOV         AL,DL 
18AE    30 E4                     XOR         AH,AH 
18B0    50                        PUSH        AX 
18B1    30 ED                     XOR         CH,CH 
18B3    88 F3                     MOV         BL,DH 
18B5    30 FF                     XOR         BH,BH 
18B7    89 F8                     MOV         AX,DI 
18B9    8B 56 9E                  MOV         DX,word ptr -0x62[BP] 
18BC    0E                        PUSH        CS 
18BD    E8 00 00                  CALL        char unsigned far PngDecoder::MapColour( char unsigned, char unsigned, char unsigned, int ) 
18C0    C5 5E DC                  LDS         BX,dword ptr -0x24[BP] 
18C3    03 5E CC                  ADD         BX,word ptr -0x34[BP] 
18C6    88 07                     MOV         byte ptr [BX],AL 
18C8    FF 46 CC                  INC         word ptr -0x34[BP] 
18CB                          L$224:
18CB    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
18CE    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
18D1    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
18D4    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
18D7    8B 46 CC                  MOV         AX,word ptr -0x34[BP] 
18DA    3B 07                     CMP         AX,word ptr [BX] 
18DC    72 A6                     JB          L$223 
18DE    E9 A0 08                  JMP         L$313 
18E1                          L$225:
18E1    84 DB                     TEST        BL,BL 
18E3    74 22                     JE          L$226 
18E5    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
18E8    8B 76 A0                  MOV         SI,word ptr -0x60[BP] 
18EB    80 7C 47 06               CMP         byte ptr 0x47[SI],0x06 
18EF    75 16                     JNE         L$226 
18F1    80 7C 46 08               CMP         byte ptr 0x46[SI],0x08 
18F5    75 10                     JNE         L$226 
18F7    8B 7E 9C                  MOV         DI,word ptr -0x64[BP] 
18FA    8B 46 9A                  MOV         AX,word ptr -0x66[BP] 
18FD    89 46 C8                  MOV         word ptr -0x38[BP],AX 
1900    C7 46 CE 00 00            MOV         word ptr -0x32[BP],0x0000 
1905    EB 06                     JMP         L$228 
1907                          L$226:
1907    E9 94 00                  JMP         L$231 
190A                          L$227:
190A    FF 46 CE                  INC         word ptr -0x32[BP] 
190D                          L$228:
190D    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1910    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1913    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
1916    8B 76 A0                  MOV         SI,word ptr -0x60[BP] 
1919    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
191C    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
191F    3B 07                     CMP         AX,word ptr [BX] 
1921    73 78                     JAE         L$230 
1923    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
1926    8A 35                     MOV         DH,byte ptr [DI] 
1928    47                        INC         DI 
1929    8A 05                     MOV         AL,byte ptr [DI] 
192B    88 46 EE                  MOV         byte ptr -0x12[BP],AL 
192E    47                        INC         DI 
192F    8A 15                     MOV         DL,byte ptr [DI] 
1931    47                        INC         DI 
1932    8A 05                     MOV         AL,byte ptr [DI] 
1934    47                        INC         DI 
1935    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
1938    89 5E BC                  MOV         word ptr -0x44[BP],BX 
193B    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
193E    03 76 CE                  ADD         SI,word ptr -0x32[BP] 
1941    3C 80                     CMP         AL,0x80 
1943    73 1A                     JAE         L$229 
1945    8E DB                     MOV         DS,BX 
1947    C6 04 FF                  MOV         byte ptr [SI],0xff 
194A    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
194D    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1950    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
1953    8B 76 A0                  MOV         SI,word ptr -0x60[BP] 
1956    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
1959    C6 47 14 01               MOV         byte ptr 0x14[BX],0x01 
195D    EB AB                     JMP         L$227 
195F                          L$229:
195F    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1962    30 E4                     XOR         AH,AH 
1964    24 03                     AND         AL,0x03 
1966    D1 E0                     SHL         AX,0x01 
1968    D1 E0                     SHL         AX,0x01 
196A    8B 5E CE                  MOV         BX,word ptr -0x32[BP] 
196D    30 FF                     XOR         BH,BH 
196F    80 E3 03                  AND         BL,0x03 
1972    01 C3                     ADD         BX,AX 
1974    36 8A 87 00 00            MOV         AL,byte ptr SS:char signed const far ImageDecoder::colourDitherMatrix[][BX] 
1979    98                        CBW         
197A    50                        PUSH        AX 
197B    88 D0                     MOV         AL,DL 
197D    30 E4                     XOR         AH,AH 
197F    50                        PUSH        AX 
1980    8A 4E EE                  MOV         CL,byte ptr -0x12[BP] 
1983    30 ED                     XOR         CH,CH 
1985    88 F3                     MOV         BL,DH 
1987    30 FF                     XOR         BH,BH 
1989    8B 46 A0                  MOV         AX,word ptr -0x60[BP] 
198C    8B 56 9E                  MOV         DX,word ptr -0x62[BP] 
198F    0E                        PUSH        CS 
1990    E8 00 00                  CALL        char unsigned far PngDecoder::MapColour( char unsigned, char unsigned, char unsigned, int ) 
1993    8E 5E BC                  MOV         DS,word ptr -0x44[BP] 
1996    88 04                     MOV         byte ptr [SI],AL 
1998    E9 6F FF                  JMP         L$227 
199B                          L$230:
199B    E9 E3 07                  JMP         L$313 
199E                          L$231:
199E    84 DB                     TEST        BL,BL 
19A0    74 22                     JE          L$232 
19A2    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
19A5    8B 76 A0                  MOV         SI,word ptr -0x60[BP] 
19A8    80 7C 47 04               CMP         byte ptr 0x47[SI],0x04 
19AC    75 16                     JNE         L$232 
19AE    80 7C 46 08               CMP         byte ptr 0x46[SI],0x08 
19B2    75 10                     JNE         L$232 
19B4    8B 76 9C                  MOV         SI,word ptr -0x64[BP] 
19B7    8B 46 9A                  MOV         AX,word ptr -0x66[BP] 
19BA    89 46 BA                  MOV         word ptr -0x46[BP],AX 
19BD    C7 46 D4 00 00            MOV         word ptr -0x2c[BP],0x0000 
19C2    EB 38                     JMP         L$235 
19C4                          L$232:
19C4    E9 7E 00                  JMP         L$236 
19C7                          L$233:
19C7    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
19CA    30 E4                     XOR         AH,AH 
19CC    24 03                     AND         AL,0x03 
19CE    D1 E0                     SHL         AX,0x01 
19D0    D1 E0                     SHL         AX,0x01 
19D2    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
19D5    30 FF                     XOR         BH,BH 
19D7    80 E3 03                  AND         BL,0x03 
19DA    01 C3                     ADD         BX,AX 
19DC    36 8A 87 00 00            MOV         AL,byte ptr SS:char signed const far ImageDecoder::colourDitherMatrix[][BX] 
19E1    98                        CBW         
19E2    50                        PUSH        AX 
19E3    88 D3                     MOV         BL,DL 
19E5    30 FF                     XOR         BH,BH 
19E7    53                        PUSH        BX 
19E8    89 D9                     MOV         CX,BX 
19EA    8B 46 A0                  MOV         AX,word ptr -0x60[BP] 
19ED    8B 56 9E                  MOV         DX,word ptr -0x62[BP] 
19F0    0E                        PUSH        CS 
19F1    E8 00 00                  CALL        char unsigned far PngDecoder::MapColour( char unsigned, char unsigned, char unsigned, int ) 
19F4    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
19F7    88 05                     MOV         byte ptr [DI],AL 
19F9                          L$234:
19F9    FF 46 D4                  INC         word ptr -0x2c[BP] 
19FC                          L$235:
19FC    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
19FF    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1A02    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
1A05    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
1A08    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
1A0B    8B 46 D4                  MOV         AX,word ptr -0x2c[BP] 
1A0E    3B 07                     CMP         AX,word ptr [BX] 
1A10    73 89                     JAE         L$230 
1A12    8E 5E BA                  MOV         DS,word ptr -0x46[BP] 
1A15    8A 14                     MOV         DL,byte ptr [SI] 
1A17    46                        INC         SI 
1A18    8A 04                     MOV         AL,byte ptr [SI] 
1A1A    46                        INC         SI 
1A1B    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
1A1E    89 5E BE                  MOV         word ptr -0x42[BP],BX 
1A21    8B 7E DC                  MOV         DI,word ptr -0x24[BP] 
1A24    03 7E D4                  ADD         DI,word ptr -0x2c[BP] 
1A27    3C 80                     CMP         AL,0x80 
1A29    73 9C                     JAE         L$233 
1A2B    8E DB                     MOV         DS,BX 
1A2D    C6 05 FF                  MOV         byte ptr [DI],0xff 
1A30    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1A33    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1A36    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
1A39    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
1A3C    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
1A3F    C6 47 14 01               MOV         byte ptr 0x14[BX],0x01 
1A43    EB B4                     JMP         L$234 
1A45                          L$236:
1A45    84 DB                     TEST        BL,BL 
1A47    74 25                     JE          L$237 
1A49    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1A4C    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1A4F    80 7F 47 03               CMP         byte ptr 0x47[BX],0x03 
1A53    75 19                     JNE         L$237 
1A55    80 7F 46 08               CMP         byte ptr 0x46[BX],0x08 
1A59    75 13                     JNE         L$237 
1A5B    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
1A5E    8B 76 A0                  MOV         SI,word ptr -0x60[BP] 
1A61    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
1A64    80 7F 14 00               CMP         byte ptr 0x14[BX],0x00 
1A68    75 07                     JNE         L$238 
1A6A    31 F6                     XOR         SI,SI 
1A6C    EB 07                     JMP         L$240 
1A6E                          L$237:
1A6E    E9 46 01                  JMP         L$251 
1A71                          L$238:
1A71    E9 93 00                  JMP         L$244 
1A74                          L$239:
1A74    46                        INC         SI 
1A75                          L$240:
1A75    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1A78    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1A7B    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
1A7E    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
1A81    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
1A84    3B 37                     CMP         SI,word ptr [BX] 
1A86    73 6E                     JAE         L$242 
1A88    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
1A8B    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
1A8E    01 F3                     ADD         BX,SI 
1A90    8A 07                     MOV         AL,byte ptr [BX] 
1A92    88 C2                     MOV         DL,AL 
1A94    30 F6                     XOR         DH,DH 
1A96    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
1A99    89 5E AA                  MOV         word ptr -0x56[BP],BX 
1A9C    8B 7E DC                  MOV         DI,word ptr -0x24[BP] 
1A9F    01 F7                     ADD         DI,SI 
1AA1    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1AA4    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1AA7    3B 97 4A 04               CMP         DX,word ptr 0x44a[BX] 
1AAB    73 4C                     JAE         L$243 
1AAD    30 E4                     XOR         AH,AH 
1AAF    BA 03 00                  MOV         DX,0x0003 
1AB2    F7 EA                     IMUL        DX 
1AB4    01 C3                     ADD         BX,AX 
1AB6    8A 77 4A                  MOV         DH,byte ptr 0x4a[BX] 
1AB9    8A 4F 4B                  MOV         CL,byte ptr 0x4b[BX] 
1ABC    8A 57 4C                  MOV         DL,byte ptr 0x4c[BX] 
1ABF    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1AC2    30 FF                     XOR         BH,BH 
1AC4    80 E3 03                  AND         BL,0x03 
1AC7    D1 E3                     SHL         BX,0x01 
1AC9    D1 E3                     SHL         BX,0x01 
1ACB    89 F0                     MOV         AX,SI 
1ACD    30 E4                     XOR         AH,AH 
1ACF    24 03                     AND         AL,0x03 
1AD1    01 C3                     ADD         BX,AX 
1AD3    36 8A 87 00 00            MOV         AL,byte ptr SS:char signed const far ImageDecoder::colourDitherMatrix[][BX] 
1AD8    98                        CBW         
1AD9    50                        PUSH        AX 
1ADA    88 D0                     MOV         AL,DL 
1ADC    30 E4                     XOR         AH,AH 
1ADE    50                        PUSH        AX 
1ADF    30 ED                     XOR         CH,CH 
1AE1    88 F3                     MOV         BL,DH 
1AE3    30 FF                     XOR         BH,BH 
1AE5    8B 46 A0                  MOV         AX,word ptr -0x60[BP] 
1AE8    8C DA                     MOV         DX,DS 
1AEA    0E                        PUSH        CS 
1AEB    E8 00 00                  CALL        char unsigned far PngDecoder::MapColour( char unsigned, char unsigned, char unsigned, int ) 
1AEE                          L$241:
1AEE    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
1AF1    88 05                     MOV         byte ptr [DI],AL 
1AF3    E9 7E FF                  JMP         L$239 
1AF6                          L$242:
1AF6    E9 88 06                  JMP         L$313 
1AF9                          L$243:
1AF9    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
1AFE    C5 47 0C                  LDS         AX,dword ptr 0xc[BX] 
1B01    89 C3                     MOV         BX,AX 
1B03    8A 07                     MOV         AL,byte ptr [BX] 
1B05    EB E7                     JMP         L$241 
1B07                          L$244:
1B07    C7 46 B2 00 00            MOV         word ptr -0x4e[BP],0x0000 
1B0C    EB 4B                     JMP         L$248 
1B0E                          L$245:
1B0E    BA 03 00                  MOV         DX,0x0003 
1B11    F7 EA                     IMUL        DX 
1B13    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1B16    01 C3                     ADD         BX,AX 
1B18    8A 57 4A                  MOV         DL,byte ptr 0x4a[BX] 
1B1B    8A 4F 4B                  MOV         CL,byte ptr 0x4b[BX] 
1B1E    8A 77 4C                  MOV         DH,byte ptr 0x4c[BX] 
1B21    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1B24    30 FF                     XOR         BH,BH 
1B26    80 E3 03                  AND         BL,0x03 
1B29    D1 E3                     SHL         BX,0x01 
1B2B    D1 E3                     SHL         BX,0x01 
1B2D    8B 46 B2                  MOV         AX,word ptr -0x4e[BP] 
1B30    30 E4                     XOR         AH,AH 
1B32    24 03                     AND         AL,0x03 
1B34    01 C3                     ADD         BX,AX 
1B36    36 8A 87 00 00            MOV         AL,byte ptr SS:char signed const far ImageDecoder::colourDitherMatrix[][BX] 
1B3B    98                        CBW         
1B3C    50                        PUSH        AX 
1B3D    88 F0                     MOV         AL,DH 
1B3F    30 E4                     XOR         AH,AH 
1B41    50                        PUSH        AX 
1B42    30 ED                     XOR         CH,CH 
1B44    88 D3                     MOV         BL,DL 
1B46    30 FF                     XOR         BH,BH 
1B48    8B 46 A0                  MOV         AX,word ptr -0x60[BP] 
1B4B    8C DA                     MOV         DX,DS 
1B4D    0E                        PUSH        CS 
1B4E    E8 00 00                  CALL        char unsigned far PngDecoder::MapColour( char unsigned, char unsigned, char unsigned, int ) 
1B51                          L$246:
1B51    8E 5E C4                  MOV         DS,word ptr -0x3c[BP] 
1B54    88 04                     MOV         byte ptr [SI],AL 
1B56                          L$247:
1B56    FF 46 B2                  INC         word ptr -0x4e[BP] 
1B59                          L$248:
1B59    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1B5C    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1B5F    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
1B62    8B 76 A0                  MOV         SI,word ptr -0x60[BP] 
1B65    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
1B68    8B 46 B2                  MOV         AX,word ptr -0x4e[BP] 
1B6B    3B 07                     CMP         AX,word ptr [BX] 
1B6D    73 87                     JAE         L$242 
1B6F    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
1B72    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
1B75    01 C3                     ADD         BX,AX 
1B77    8A 17                     MOV         DL,byte ptr [BX] 
1B79    88 D0                     MOV         AL,DL 
1B7B    30 E4                     XOR         AH,AH 
1B7D    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
1B80    89 5E C4                  MOV         word ptr -0x3c[BP],BX 
1B83    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
1B86    03 76 B2                  ADD         SI,word ptr -0x4e[BP] 
1B89    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1B8C    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1B8F    3B 87 4A 04               CMP         AX,word ptr 0x44a[BX] 
1B93    73 16                     JAE         L$250 
1B95    01 C3                     ADD         BX,AX 
1B97    8A 97 4A 03               MOV         DL,byte ptr 0x34a[BX] 
1B9B    80 FA 80                  CMP         DL,0x80 
1B9E    72 03                     JB          L$249 
1BA0    E9 6B FF                  JMP         L$245 
1BA3                          L$249:
1BA3    8E 5E C4                  MOV         DS,word ptr -0x3c[BP] 
1BA6    C6 04 FF                  MOV         byte ptr [SI],0xff 
1BA9    EB AB                     JMP         L$247 
1BAB                          L$250:
1BAB    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
1BB0    C5 7F 0C                  LDS         DI,dword ptr 0xc[BX] 
1BB3    8A 05                     MOV         AL,byte ptr [DI] 
1BB5    EB 9A                     JMP         L$246 
1BB7                          L$251:
1BB7    31 C0                     XOR         AX,AX 
1BB9    89 46 C2                  MOV         word ptr -0x3e[BP],AX 
1BBC    89 46 AE                  MOV         word ptr -0x52[BP],AX 
1BBF    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1BC2    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1BC5    8B 57 3C                  MOV         DX,word ptr 0x3c[BX] 
1BC8    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
1BCB    8B 76 A0                  MOV         SI,word ptr -0x60[BP] 
1BCE    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
1BD1    8B 1F                     MOV         BX,word ptr [BX] 
1BD3    31 C9                     XOR         CX,CX 
1BD5    9A 00 00 00 00            CALL        __U4D 
1BDA    89 46 B4                  MOV         word ptr -0x4c[BP],AX 
1BDD    89 56 B8                  MOV         word ptr -0x48[BP],DX 
1BE0    C7 46 D0 00 00            MOV         word ptr -0x30[BP],0x0000 
1BE5    8B 7E DE                  MOV         DI,word ptr -0x22[BP] 
1BE8    EB 49                     JMP         L$254 
1BEA                          L$252:
1BEA    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1BED    30 FF                     XOR         BH,BH 
1BEF    80 E3 03                  AND         BL,0x03 
1BF2    D1 E3                     SHL         BX,0x01 
1BF4    D1 E3                     SHL         BX,0x01 
1BF6    8B 46 D0                  MOV         AX,word ptr -0x30[BP] 
1BF9    30 E4                     XOR         AH,AH 
1BFB    24 03                     AND         AL,0x03 
1BFD    01 C3                     ADD         BX,AX 
1BFF    36 8A 87 00 00            MOV         AL,byte ptr SS:char signed const far ImageDecoder::colourDitherMatrix[][BX] 
1C04    98                        CBW         
1C05    50                        PUSH        AX 
1C06    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
1C09    30 E4                     XOR         AH,AH 
1C0B    50                        PUSH        AX 
1C0C    8A 4E F8                  MOV         CL,byte ptr -0x8[BP] 
1C0F    30 ED                     XOR         CH,CH 
1C11    8A 5E F6                  MOV         BL,byte ptr -0xa[BP] 
1C14    30 FF                     XOR         BH,BH 
1C16    8B 46 A0                  MOV         AX,word ptr -0x60[BP] 
1C19    8B 56 9E                  MOV         DX,word ptr -0x62[BP] 
1C1C    0E                        PUSH        CS 
1C1D    E8 00 00                  CALL        char unsigned far PngDecoder::MapColour( char unsigned, char unsigned, char unsigned, int ) 
1C20    8E DF                     MOV         DS,DI 
1C22    88 04                     MOV         byte ptr [SI],AL 
1C24                          L$253:
1C24    8B 46 B4                  MOV         AX,word ptr -0x4c[BP] 
1C27    01 46 C2                  ADD         word ptr -0x3e[BP],AX 
1C2A    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
1C2D    11 46 AE                  ADC         word ptr -0x52[BP],AX 
1C30    FF 46 D0                  INC         word ptr -0x30[BP] 
1C33                          L$254:
1C33    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1C36    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1C39    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
1C3C    8B 76 A0                  MOV         SI,word ptr -0x60[BP] 
1C3F    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
1C42    8B 46 D0                  MOV         AX,word ptr -0x30[BP] 
1C45    3B 07                     CMP         AX,word ptr [BX] 
1C47    73 60                     JAE         L$257 
1C49    8B 56 AE                  MOV         DX,word ptr -0x52[BP] 
1C4C    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1C4F    89 F3                     MOV         BX,SI 
1C51    3B 57 3C                  CMP         DX,word ptr 0x3c[BX] 
1C54    72 04                     JB          L$255 
1C56    8B 57 3C                  MOV         DX,word ptr 0x3c[BX] 
1C59    4A                        DEC         DX 
1C5A                          L$255:
1C5A    8D 5E FC                  LEA         BX,-0x4[BP] 
1C5D    16                        PUSH        SS 
1C5E    53                        PUSH        BX 
1C5F    8D 5E FA                  LEA         BX,-0x6[BP] 
1C62    16                        PUSH        SS 
1C63    53                        PUSH        BX 
1C64    8D 5E F8                  LEA         BX,-0x8[BP] 
1C67    16                        PUSH        SS 
1C68    53                        PUSH        BX 
1C69    8D 5E F6                  LEA         BX,-0xa[BP] 
1C6C    16                        PUSH        SS 
1C6D    53                        PUSH        BX 
1C6E    52                        PUSH        DX 
1C6F    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
1C72    8B 4E 9A                  MOV         CX,word ptr -0x66[BP] 
1C75    8B 46 A0                  MOV         AX,word ptr -0x60[BP] 
1C78    8B 56 9E                  MOV         DX,word ptr -0x62[BP] 
1C7B    0E                        PUSH        CS 
1C7C    E8 00 00                  CALL        void far PngDecoder::GetSourcePixel( char unsigned far *, short unsigned, char unsigned far &, char unsigned far &, char unsigned far &, char unsigned far & ) 
1C7F    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
1C82    03 76 D0                  ADD         SI,word ptr -0x30[BP] 
1C85    80 7E FC 80               CMP         byte ptr -0x4[BP],0x80 
1C89    72 03                     JB          L$256 
1C8B    E9 5C FF                  JMP         L$252 
1C8E                          L$256:
1C8E    8E DF                     MOV         DS,DI 
1C90    C6 04 FF                  MOV         byte ptr [SI],0xff 
1C93    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1C96    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1C99    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
1C9C    8B 76 A0                  MOV         SI,word ptr -0x60[BP] 
1C9F    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
1CA2    C6 47 14 01               MOV         byte ptr 0x14[BX],0x01 
1CA6    E9 7B FF                  JMP         L$253 
1CA9                          L$257:
1CA9    E9 D5 04                  JMP         L$313 
1CAC                          L$258:
1CAC    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
1CAF    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
1CB2    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
1CB5    C6 46 F2 00               MOV         byte ptr -0xe[BP],0x00 
1CB9    C6 46 F4 80               MOV         byte ptr -0xc[BP],0x80 
1CBD    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1CC0    30 E4                     XOR         AH,AH 
1CC2    24 0F                     AND         AL,0x0f 
1CC4    B1 04                     MOV         CL,0x04 
1CC6    D3 E0                     SHL         AX,CL 
1CC8    8C 56 DA                  MOV         word ptr -0x26[BP],SS 
1CCB    BA 00 00                  MOV         DX,offset char unsigned const far ImageDecoder::greyDitherMatrix[] 
1CCE    01 C2                     ADD         DX,AX 
1CD0    89 56 D8                  MOV         word ptr -0x28[BP],DX 
1CD3    84 FF                     TEST        BH,BH 
1CD5    74 65                     JE          L$262 
1CD7    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1CDA    80 7D 47 00               CMP         byte ptr 0x47[DI],0x00 
1CDE    75 5C                     JNE         L$262 
1CE0    80 7D 46 08               CMP         byte ptr 0x46[DI],0x08 
1CE4    75 69                     JNE         L$265 
1CE6    80 7D 3A 00               CMP         byte ptr 0x3a[DI],0x00 
1CEA    75 63                     JNE         L$265 
1CEC    31 DB                     XOR         BX,BX 
1CEE    EB 01                     JMP         L$260 
1CF0                          L$259:
1CF0    43                        INC         BX 
1CF1                          L$260:
1CF1    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1CF4    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
1CF7    C5 45 04                  LDS         AX,dword ptr 0x4[DI] 
1CFA    89 C7                     MOV         DI,AX 
1CFC    3B 1D                     CMP         BX,word ptr [DI] 
1CFE    73 3E                     JAE         L$263 
1D00    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
1D03    8B 7E 9C                  MOV         DI,word ptr -0x64[BP] 
1D06    01 DF                     ADD         DI,BX 
1D08    8A 05                     MOV         AL,byte ptr [DI] 
1D0A    89 DA                     MOV         DX,BX 
1D0C    30 FE                     XOR         DH,BH 
1D0E    80 E2 0F                  AND         DL,0x0f 
1D11    C5 7E D8                  LDS         DI,dword ptr -0x28[BP] 
1D14    01 D7                     ADD         DI,DX 
1D16    3A 05                     CMP         AL,byte ptr [DI] 
1D18    76 06                     JBE         L$261 
1D1A    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
1D1D    08 46 F2                  OR          byte ptr -0xe[BP],AL 
1D20                          L$261:
1D20    D0 6E F4                  SHR         byte ptr -0xc[BP],0x01 
1D23    80 7E F4 00               CMP         byte ptr -0xc[BP],0x00 
1D27    75 C7                     JNE         L$259 
1D29    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
1D2C    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
1D2F    88 04                     MOV         byte ptr [SI],AL 
1D31    C6 46 F2 00               MOV         byte ptr -0xe[BP],0x00 
1D35    C6 46 F4 80               MOV         byte ptr -0xc[BP],0x80 
1D39    46                        INC         SI 
1D3A    EB B4                     JMP         L$259 
1D3C                          L$262:
1D3C    EB 11                     JMP         L$265 
1D3E                          L$263:
1D3E    80 7E F4 80               CMP         byte ptr -0xc[BP],0x80 
1D42    74 08                     JE          L$264 
1D44    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
1D47    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
1D4A    88 04                     MOV         byte ptr [SI],AL 
1D4C                          L$264:
1D4C    E9 32 04                  JMP         L$313 
1D4F                          L$265:
1D4F    84 DB                     TEST        BL,BL 
1D51    74 23                     JE          L$266 
1D53    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1D56    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
1D59    80 7D 47 02               CMP         byte ptr 0x47[DI],0x02 
1D5D    75 17                     JNE         L$266 
1D5F    80 7D 46 08               CMP         byte ptr 0x46[DI],0x08 
1D63    75 11                     JNE         L$266 
1D65    8A 45 3A                  MOV         AL,byte ptr 0x3a[DI] 
1D68    84 C0                     TEST        AL,AL 
1D6A    75 0A                     JNE         L$266 
1D6C    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
1D6F    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
1D72    30 E4                     XOR         AH,AH 
1D74    EB 03                     JMP         L$268 
1D76                          L$266:
1D76    EB 71                     JMP         L$270 
1D78                          L$267:
1D78    40                        INC         AX 
1D79                          L$268:
1D79    8E 46 9E                  MOV         ES,word ptr -0x62[BP] 
1D7C    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
1D7F    26 C4 55 04               LES         DX,dword ptr ES:0x4[DI] 
1D83    89 D7                     MOV         DI,DX 
1D85    26 3B 05                  CMP         AX,word ptr ES:[DI] 
1D88    73 B4                     JAE         L$263 
1D8A    8A 17                     MOV         DL,byte ptr [BX] 
1D8C    43                        INC         BX 
1D8D    8A 0F                     MOV         CL,byte ptr [BX] 
1D8F    43                        INC         BX 
1D90    8A 37                     MOV         DH,byte ptr [BX] 
1D92    88 76 E8                  MOV         byte ptr -0x18[BP],DH 
1D95    30 F6                     XOR         DH,DH 
1D97    D1 E2                     SHL         DX,0x01 
1D99    89 56 B0                  MOV         word ptr -0x50[BP],DX 
1D9C    88 CA                     MOV         DL,CL 
1D9E    30 F6                     XOR         DH,DH 
1DA0    89 D1                     MOV         CX,DX 
1DA2    D1 E1                     SHL         CX,0x01 
1DA4    D1 E1                     SHL         CX,0x01 
1DA6    43                        INC         BX 
1DA7    03 4E B0                  ADD         CX,word ptr -0x50[BP] 
1DAA    01 D1                     ADD         CX,DX 
1DAC    8A 56 E8                  MOV         DL,byte ptr -0x18[BP] 
1DAF    01 CA                     ADD         DX,CX 
1DB1    B1 03                     MOV         CL,0x03 
1DB3    D3 EA                     SHR         DX,CL 
1DB5    89 C1                     MOV         CX,AX 
1DB7    30 E5                     XOR         CH,AH 
1DB9    80 E1 0F                  AND         CL,0x0f 
1DBC    C4 7E D8                  LES         DI,dword ptr -0x28[BP] 
1DBF    01 CF                     ADD         DI,CX 
1DC1    26 3A 15                  CMP         DL,byte ptr ES:[DI] 
1DC4    76 06                     JBE         L$269 
1DC6    8A 56 F4                  MOV         DL,byte ptr -0xc[BP] 
1DC9    08 56 F2                  OR          byte ptr -0xe[BP],DL 
1DCC                          L$269:
1DCC    D0 6E F4                  SHR         byte ptr -0xc[BP],0x01 
1DCF    80 7E F4 00               CMP         byte ptr -0xc[BP],0x00 
1DD3    75 A3                     JNE         L$267 
1DD5    8A 56 F2                  MOV         DL,byte ptr -0xe[BP] 
1DD8    8E 46 E2                  MOV         ES,word ptr -0x1e[BP] 
1DDB    26 88 14                  MOV         byte ptr ES:[SI],DL 
1DDE    C6 46 F2 00               MOV         byte ptr -0xe[BP],0x00 
1DE2    C6 46 F4 80               MOV         byte ptr -0xc[BP],0x80 
1DE6    46                        INC         SI 
1DE7    EB 8F                     JMP         L$267 
1DE9                          L$270:
1DE9    84 DB                     TEST        BL,BL 
1DEB    74 1E                     JE          L$271 
1DED    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1DF0    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
1DF3    80 7D 47 06               CMP         byte ptr 0x47[DI],0x06 
1DF7    75 12                     JNE         L$271 
1DF9    80 7D 46 08               CMP         byte ptr 0x46[DI],0x08 
1DFD    75 0C                     JNE         L$271 
1DFF    8B 7E 9C                  MOV         DI,word ptr -0x64[BP] 
1E02    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
1E05    31 C0                     XOR         AX,AX 
1E07    B1 03                     MOV         CL,0x03 
1E09    EB 04                     JMP         L$273 
1E0B                          L$271:
1E0B    E9 7F 00                  JMP         L$277 
1E0E                          L$272:
1E0E    40                        INC         AX 
1E0F                          L$273:
1E0F    8E 46 9E                  MOV         ES,word ptr -0x62[BP] 
1E12    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1E15    26 C4 57 04               LES         DX,dword ptr ES:0x4[BX] 
1E19    89 D3                     MOV         BX,DX 
1E1B    26 3B 07                  CMP         AX,word ptr ES:[BX] 
1E1E    72 03                     JB          L$274 
1E20    E9 1B FF                  JMP         L$263 
1E23                          L$274:
1E23    8A 15                     MOV         DL,byte ptr [DI] 
1E25    47                        INC         DI 
1E26    8A 1D                     MOV         BL,byte ptr [DI] 
1E28    47                        INC         DI 
1E29    8A 35                     MOV         DH,byte ptr [DI] 
1E2B    88 76 EA                  MOV         byte ptr -0x16[BP],DH 
1E2E    47                        INC         DI 
1E2F    8A 35                     MOV         DH,byte ptr [DI] 
1E31    88 76 E4                  MOV         byte ptr -0x1c[BP],DH 
1E34    30 F6                     XOR         DH,DH 
1E36    D1 E2                     SHL         DX,0x01 
1E38    89 56 B0                  MOV         word ptr -0x50[BP],DX 
1E3B    88 DA                     MOV         DL,BL 
1E3D    30 F6                     XOR         DH,DH 
1E3F    89 D3                     MOV         BX,DX 
1E41    D1 E3                     SHL         BX,0x01 
1E43    D1 E3                     SHL         BX,0x01 
1E45    47                        INC         DI 
1E46    03 5E B0                  ADD         BX,word ptr -0x50[BP] 
1E49    01 D3                     ADD         BX,DX 
1E4B    8A 56 EA                  MOV         DL,byte ptr -0x16[BP] 
1E4E    01 DA                     ADD         DX,BX 
1E50    D3 EA                     SHR         DX,CL 
1E52    80 7E E4 80               CMP         byte ptr -0x1c[BP],0x80 
1E56    72 12                     JB          L$275 
1E58    89 C3                     MOV         BX,AX 
1E5A    30 E7                     XOR         BH,AH 
1E5C    80 E3 0F                  AND         BL,0x0f 
1E5F    8E 46 DA                  MOV         ES,word ptr -0x26[BP] 
1E62    03 5E D8                  ADD         BX,word ptr -0x28[BP] 
1E65    26 3A 17                  CMP         DL,byte ptr ES:[BX] 
1E68    76 06                     JBE         L$276 
1E6A                          L$275:
1E6A    8A 56 F4                  MOV         DL,byte ptr -0xc[BP] 
1E6D    08 56 F2                  OR          byte ptr -0xe[BP],DL 
1E70                          L$276:
1E70    D0 6E F4                  SHR         byte ptr -0xc[BP],0x01 
1E73    80 7E F4 00               CMP         byte ptr -0xc[BP],0x00 
1E77    75 95                     JNE         L$272 
1E79    8A 56 F2                  MOV         DL,byte ptr -0xe[BP] 
1E7C    8E 46 E2                  MOV         ES,word ptr -0x1e[BP] 
1E7F    26 88 14                  MOV         byte ptr ES:[SI],DL 
1E82    C6 46 F2 00               MOV         byte ptr -0xe[BP],0x00 
1E86    C6 46 F4 80               MOV         byte ptr -0xc[BP],0x80 
1E8A    46                        INC         SI 
1E8B    EB 81                     JMP         L$272 
1E8D                          L$277:
1E8D    84 DB                     TEST        BL,BL 
1E8F    74 1C                     JE          L$278 
1E91    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1E94    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
1E97    80 7D 47 04               CMP         byte ptr 0x47[DI],0x04 
1E9B    75 66                     JNE         L$284 
1E9D    80 7D 46 08               CMP         byte ptr 0x46[DI],0x08 
1EA1    75 60                     JNE         L$284 
1EA3    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
1EA6    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
1EA9    31 C0                     XOR         AX,AX 
1EAB    EB 03                     JMP         L$280 
1EAD                          L$278:
1EAD    EB 54                     JMP         L$284 
1EAF                          L$279:
1EAF    40                        INC         AX 
1EB0                          L$280:
1EB0    8E 46 9E                  MOV         ES,word ptr -0x62[BP] 
1EB3    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
1EB6    26 C4 55 04               LES         DX,dword ptr ES:0x4[DI] 
1EBA    89 D7                     MOV         DI,DX 
1EBC    26 3B 05                  CMP         AX,word ptr ES:[DI] 
1EBF    72 03                     JB          L$281 
1EC1    E9 7A FE                  JMP         L$263 
1EC4                          L$281:
1EC4    8A 17                     MOV         DL,byte ptr [BX] 
1EC6    43                        INC         BX 
1EC7    8A 37                     MOV         DH,byte ptr [BX] 
1EC9    43                        INC         BX 
1ECA    80 FE 80                  CMP         DH,0x80 
1ECD    72 11                     JB          L$282 
1ECF    89 C1                     MOV         CX,AX 
1ED1    30 E5                     XOR         CH,AH 
1ED3    80 E1 0F                  AND         CL,0x0f 
1ED6    C4 7E D8                  LES         DI,dword ptr -0x28[BP] 
1ED9    01 CF                     ADD         DI,CX 
1EDB    26 3A 15                  CMP         DL,byte ptr ES:[DI] 
1EDE    76 06                     JBE         L$283 
1EE0                          L$282:
1EE0    8A 56 F4                  MOV         DL,byte ptr -0xc[BP] 
1EE3    08 56 F2                  OR          byte ptr -0xe[BP],DL 
1EE6                          L$283:
1EE6    D0 6E F4                  SHR         byte ptr -0xc[BP],0x01 
1EE9    80 7E F4 00               CMP         byte ptr -0xc[BP],0x00 
1EED    75 C0                     JNE         L$279 
1EEF    8A 56 F2                  MOV         DL,byte ptr -0xe[BP] 
1EF2    8E 46 E2                  MOV         ES,word ptr -0x1e[BP] 
1EF5    26 88 14                  MOV         byte ptr ES:[SI],DL 
1EF8    C6 46 F2 00               MOV         byte ptr -0xe[BP],0x00 
1EFC    C6 46 F4 80               MOV         byte ptr -0xc[BP],0x80 
1F00    46                        INC         SI 
1F01    EB AC                     JMP         L$279 
1F03                          L$284:
1F03    84 DB                     TEST        BL,BL 
1F05    74 2C                     JE          L$285 
1F07    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1F0A    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1F0D    80 7F 47 03               CMP         byte ptr 0x47[BX],0x03 
1F11    75 20                     JNE         L$285 
1F13    80 7F 46 08               CMP         byte ptr 0x46[BX],0x08 
1F17    75 1A                     JNE         L$285 
1F19    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
1F1C    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
1F1F    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
1F22    8A 47 14                  MOV         AL,byte ptr 0x14[BX] 
1F25    84 C0                     TEST        AL,AL 
1F27    75 0D                     JNE         L$286 
1F29    30 E4                     XOR         AH,AH 
1F2B    89 46 D2                  MOV         word ptr -0x2e[BP],AX 
1F2E    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
1F31    EB 09                     JMP         L$288 
1F33                          L$285:
1F33    E9 53 01                  JMP         L$303 
1F36                          L$286:
1F36    E9 99 00                  JMP         L$294 
1F39                          L$287:
1F39    FF 46 D2                  INC         word ptr -0x2e[BP] 
1F3C                          L$288:
1F3C    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1F3F    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1F42    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
1F45    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
1F48    8B 46 D2                  MOV         AX,word ptr -0x2e[BP] 
1F4B    3B 07                     CMP         AX,word ptr [BX] 
1F4D    72 03                     JB          L$289 
1F4F    E9 EC FD                  JMP         L$263 
1F52                          L$289:
1F52    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
1F55    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
1F58    01 C3                     ADD         BX,AX 
1F5A    8A 27                     MOV         AH,byte ptr [BX] 
1F5C    30 C0                     XOR         AL,AL 
1F5E    88 E2                     MOV         DL,AH 
1F60    30 F6                     XOR         DH,DH 
1F62    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1F65    89 FB                     MOV         BX,DI 
1F67    3B 97 4A 04               CMP         DX,word ptr 0x44a[BX] 
1F6B    73 2E                     JAE         L$290 
1F6D    88 E0                     MOV         AL,AH 
1F6F    30 E4                     XOR         AH,AH 
1F71    BA 03 00                  MOV         DX,0x0003 
1F74    F7 EA                     IMUL        DX 
1F76    01 C3                     ADD         BX,AX 
1F78    8A 47 4A                  MOV         AL,byte ptr 0x4a[BX] 
1F7B    8A 77 4B                  MOV         DH,byte ptr 0x4b[BX] 
1F7E    8A 57 4C                  MOV         DL,byte ptr 0x4c[BX] 
1F81    30 E4                     XOR         AH,AH 
1F83    89 C3                     MOV         BX,AX 
1F85    D1 E3                     SHL         BX,0x01 
1F87    88 F0                     MOV         AL,DH 
1F89    89 C1                     MOV         CX,AX 
1F8B    D1 E1                     SHL         CX,0x01 
1F8D    D1 E1                     SHL         CX,0x01 
1F8F    01 CB                     ADD         BX,CX 
1F91    01 C3                     ADD         BX,AX 
1F93    88 D0                     MOV         AL,DL 
1F95    01 D8                     ADD         AX,BX 
1F97    B1 03                     MOV         CL,0x03 
1F99    D3 E8                     SHR         AX,CL 
1F9B                          L$290:
1F9B    8B 5E D2                  MOV         BX,word ptr -0x2e[BP] 
1F9E    30 FF                     XOR         BH,BH 
1FA0    80 E3 0F                  AND         BL,0x0f 
1FA3    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
1FA6    03 5E D8                  ADD         BX,word ptr -0x28[BP] 
1FA9    3A 07                     CMP         AL,byte ptr [BX] 
1FAB    76 06                     JBE         L$291 
1FAD    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
1FB0    08 46 F2                  OR          byte ptr -0xe[BP],AL 
1FB3                          L$291:
1FB3    D0 6E F4                  SHR         byte ptr -0xc[BP],0x01 
1FB6    80 7E F4 00               CMP         byte ptr -0xc[BP],0x00 
1FBA    74 03                     JE          L$293 
1FBC                          L$292:
1FBC    E9 7A FF                  JMP         L$287 
1FBF                          L$293:
1FBF    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
1FC2    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
1FC5    88 04                     MOV         byte ptr [SI],AL 
1FC7    C6 46 F2 00               MOV         byte ptr -0xe[BP],0x00 
1FCB    C6 46 F4 80               MOV         byte ptr -0xc[BP],0x80 
1FCF    46                        INC         SI 
1FD0    EB EA                     JMP         L$292 
1FD2                          L$294:
1FD2    C7 46 D6 00 00            MOV         word ptr -0x2a[BP],0x0000 
1FD7    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
1FDA    EB 03                     JMP         L$296 
1FDC                          L$295:
1FDC    FF 46 D6                  INC         word ptr -0x2a[BP] 
1FDF                          L$296:
1FDF    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1FE2    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1FE5    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
1FE8    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
1FEB    8B 46 D6                  MOV         AX,word ptr -0x2a[BP] 
1FEE    3B 07                     CMP         AX,word ptr [BX] 
1FF0    72 03                     JB          L$297 
1FF2    E9 49 FD                  JMP         L$263 
1FF5                          L$297:
1FF5    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
1FF8    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
1FFB    01 C3                     ADD         BX,AX 
1FFD    8A 1F                     MOV         BL,byte ptr [BX] 
1FFF    30 C0                     XOR         AL,AL 
2001    B4 FF                     MOV         AH,0xff 
2003    88 DA                     MOV         DL,BL 
2005    30 F6                     XOR         DH,DH 
2007    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
200A    3B 95 4A 04               CMP         DX,word ptr 0x44a[DI] 
200E    73 3D                     JAE         L$298 
2010    88 5E B0                  MOV         byte ptr -0x50[BP],BL 
2013    88 46 B1                  MOV         byte ptr -0x4f[BP],AL 
2016    89 D0                     MOV         AX,DX 
2018    BA 03 00                  MOV         DX,0x0003 
201B    F7 EA                     IMUL        DX 
201D    89 FB                     MOV         BX,DI 
201F    01 C3                     ADD         BX,AX 
2021    8A 47 4A                  MOV         AL,byte ptr 0x4a[BX] 
2024    8A 57 4B                  MOV         DL,byte ptr 0x4b[BX] 
2027    8A 4F 4C                  MOV         CL,byte ptr 0x4c[BX] 
202A    30 E4                     XOR         AH,AH 
202C    89 C3                     MOV         BX,AX 
202E    D1 E3                     SHL         BX,0x01 
2030    88 D0                     MOV         AL,DL 
2032    89 C2                     MOV         DX,AX 
2034    D1 E2                     SHL         DX,0x01 
2036    D1 E2                     SHL         DX,0x01 
2038    01 DA                     ADD         DX,BX 
203A    01 C2                     ADD         DX,AX 
203C    88 C8                     MOV         AL,CL 
203E    01 D0                     ADD         AX,DX 
2040    B1 03                     MOV         CL,0x03 
2042    D3 E8                     SHR         AX,CL 
2044    89 FB                     MOV         BX,DI 
2046    03 5E B0                  ADD         BX,word ptr -0x50[BP] 
2049    8A A7 4A 03               MOV         AH,byte ptr 0x34a[BX] 
204D                          L$298:
204D    80 FC 80                  CMP         AH,0x80 
2050    72 12                     JB          L$299 
2052    8B 5E D6                  MOV         BX,word ptr -0x2a[BP] 
2055    30 FF                     XOR         BH,BH 
2057    80 E3 0F                  AND         BL,0x0f 
205A    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
205D    03 5E D8                  ADD         BX,word ptr -0x28[BP] 
2060    3A 07                     CMP         AL,byte ptr [BX] 
2062    76 06                     JBE         L$300 
2064                          L$299:
2064    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
2067    08 46 F2                  OR          byte ptr -0xe[BP],AL 
206A                          L$300:
206A    D0 6E F4                  SHR         byte ptr -0xc[BP],0x01 
206D    80 7E F4 00               CMP         byte ptr -0xc[BP],0x00 
2071    74 03                     JE          L$302 
2073                          L$301:
2073    E9 66 FF                  JMP         L$295 
2076                          L$302:
2076    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
2079    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
207C    88 04                     MOV         byte ptr [SI],AL 
207E    C6 46 F2 00               MOV         byte ptr -0xe[BP],0x00 
2082    C6 46 F4 80               MOV         byte ptr -0xc[BP],0x80 
2086    46                        INC         SI 
2087    EB EA                     JMP         L$301 
2089                          L$303:
2089    31 C0                     XOR         AX,AX 
208B    89 46 C0                  MOV         word ptr -0x40[BP],AX 
208E    89 46 CA                  MOV         word ptr -0x36[BP],AX 
2091    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
2094    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
2097    8B 57 3C                  MOV         DX,word ptr 0x3c[BX] 
209A    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
209D    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
20A0    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
20A3    8B 1F                     MOV         BX,word ptr [BX] 
20A5    31 C9                     XOR         CX,CX 
20A7    9A 00 00 00 00            CALL        __U4D 
20AC    89 46 AC                  MOV         word ptr -0x54[BP],AX 
20AF    89 56 B6                  MOV         word ptr -0x4a[BP],DX 
20B2    C7 46 C6 00 00            MOV         word ptr -0x3a[BP],0x0000 
20B7    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
20BA    EB 0F                     JMP         L$305 
20BC                          L$304:
20BC    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
20BF    01 46 C0                  ADD         word ptr -0x40[BP],AX 
20C2    8B 46 B6                  MOV         AX,word ptr -0x4a[BP] 
20C5    11 46 CA                  ADC         word ptr -0x36[BP],AX 
20C8    FF 46 C6                  INC         word ptr -0x3a[BP] 
20CB                          L$305:
20CB    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
20CE    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
20D1    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
20D4    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
20D7    8B 46 C6                  MOV         AX,word ptr -0x3a[BP] 
20DA    3B 07                     CMP         AX,word ptr [BX] 
20DC    72 03                     JB          L$306 
20DE    E9 92 00                  JMP         L$312 
20E1                          L$306:
20E1    8B 56 CA                  MOV         DX,word ptr -0x36[BP] 
20E4    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
20E7    89 FB                     MOV         BX,DI 
20E9    3B 57 3C                  CMP         DX,word ptr 0x3c[BX] 
20EC    72 04                     JB          L$307 
20EE    8B 57 3C                  MOV         DX,word ptr 0x3c[BX] 
20F1    4A                        DEC         DX 
20F2                          L$307:
20F2    8D 5E FE                  LEA         BX,-0x2[BP] 
20F5    16                        PUSH        SS 
20F6    53                        PUSH        BX 
20F7    8D 5E EC                  LEA         BX,-0x14[BP] 
20FA    16                        PUSH        SS 
20FB    53                        PUSH        BX 
20FC    8D 5E E6                  LEA         BX,-0x1a[BP] 
20FF    16                        PUSH        SS 
2100    53                        PUSH        BX 
2101    8D 5E F0                  LEA         BX,-0x10[BP] 
2104    16                        PUSH        SS 
2105    53                        PUSH        BX 
2106    52                        PUSH        DX 
2107    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
210A    8B 4E 9A                  MOV         CX,word ptr -0x66[BP] 
210D    8B 46 A0                  MOV         AX,word ptr -0x60[BP] 
2110    8B 56 9E                  MOV         DX,word ptr -0x62[BP] 
2113    0E                        PUSH        CS 
2114    E8 00 00                  CALL        void far PngDecoder::GetSourcePixel( char unsigned far *, short unsigned, char unsigned far &, char unsigned far &, char unsigned far &, char unsigned far & ) 
2117    8A 46 F0                  MOV         AL,byte ptr -0x10[BP] 
211A    30 E4                     XOR         AH,AH 
211C    89 C3                     MOV         BX,AX 
211E    D1 E3                     SHL         BX,0x01 
2120    8A 46 E6                  MOV         AL,byte ptr -0x1a[BP] 
2123    89 C2                     MOV         DX,AX 
2125    D1 E2                     SHL         DX,0x01 
2127    D1 E2                     SHL         DX,0x01 
2129    01 DA                     ADD         DX,BX 
212B    01 C2                     ADD         DX,AX 
212D    8A 46 EC                  MOV         AL,byte ptr -0x14[BP] 
2130    01 D0                     ADD         AX,DX 
2132    B1 03                     MOV         CL,0x03 
2134    D3 E8                     SHR         AX,CL 
2136    80 7E FE 80               CMP         byte ptr -0x2[BP],0x80 
213A    72 12                     JB          L$308 
213C    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
213F    30 FF                     XOR         BH,BH 
2141    80 E3 0F                  AND         BL,0x0f 
2144    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
2147    03 5E D8                  ADD         BX,word ptr -0x28[BP] 
214A    3A 07                     CMP         AL,byte ptr [BX] 
214C    76 06                     JBE         L$309 
214E                          L$308:
214E    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
2151    08 46 F2                  OR          byte ptr -0xe[BP],AL 
2154                          L$309:
2154    D0 6E F4                  SHR         byte ptr -0xc[BP],0x01 
2157    80 7E F4 00               CMP         byte ptr -0xc[BP],0x00 
215B    74 03                     JE          L$311 
215D                          L$310:
215D    E9 5C FF                  JMP         L$304 
2160                          L$311:
2160    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
2163    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
2166    88 04                     MOV         byte ptr [SI],AL 
2168    C6 46 F2 00               MOV         byte ptr -0xe[BP],0x00 
216C    C6 46 F4 80               MOV         byte ptr -0xc[BP],0x80 
2170    46                        INC         SI 
2171    EB EA                     JMP         L$310 
2173                          L$312:
2173    80 7E F4 80               CMP         byte ptr -0xc[BP],0x80 
2177    74 08                     JE          L$313 
2179    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
217C    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
217F    88 04                     MOV         byte ptr [SI],AL 
2181                          L$313:
2181    8C D2                     MOV         DX,SS 
2183    8D 46 A2                  LEA         AX,-0x5e[BP] 
2186    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
218B    E9 E2 E4                  JMP         L$67 

Routine Size: 2624 bytes,    Routine Base: Png_TEXT + 174E

218E                          void far PngDecoder::GetSourcePixel( char unsigned far *, short unsigned, char unsigned far &, char unsigned far &, char unsigned far &, char unsigned far & ):
218E    56                        PUSH        SI 
218F    57                        PUSH        DI 
2190    55                        PUSH        BP 
2191    89 E5                     MOV         BP,SP 
2193    83 EC 0C                  SUB         SP,0x000c 
2196    89 C6                     MOV         SI,AX 
2198    89 56 FE                  MOV         word ptr -0x2[BP],DX 
219B    89 5E FC                  MOV         word ptr -0x4[BP],BX 
219E    8E D9                     MOV         DS,CX 
21A0    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
21A3    8B 7E 10                  MOV         DI,word ptr 0x10[BP] 
21A6    C4 5E 18                  LES         BX,dword ptr 0x18[BP] 
21A9    26 C6 07 FF               MOV         byte ptr ES:[BX],0xff 
21AD    8E C2                     MOV         ES,DX 
21AF    26 8A 54 47               MOV         DL,byte ptr ES:0x47[SI] 
21B3    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
21B6    01 C3                     ADD         BX,AX 
21B8    89 5E F8                  MOV         word ptr -0x8[BP],BX 
21BB    89 C3                     MOV         BX,AX 
21BD    D1 E3                     SHL         BX,0x01 
21BF    89 4E FA                  MOV         word ptr -0x6[BP],CX 
21C2    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
21C5    01 D9                     ADD         CX,BX 
21C7    80 FA 03                  CMP         DL,0x03 
21CA    72 4F                     JB          L$317 
21CC    76 50                     JBE         L$318 
21CE    80 FA 06                  CMP         DL,0x06 
21D1    74 05                     JE          L$314 
21D3    80 FA 04                  CMP         DL,0x04 
21D6    74 49                     JE          L$319 
21D8                          L$314:
21D8    E9 BD 02                  JMP         L$343 
21DB                          L$315:
21DB    26 80 7C 46 08            CMP         byte ptr ES:0x46[SI],0x08 
21E0    75 19                     JNE         L$316 
21E2    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
21E5    8A 07                     MOV         AL,byte ptr [BX] 
21E7    30 E4                     XOR         AH,AH 
21E9    C5 5E 14                  LDS         BX,dword ptr 0x14[BP] 
21EC    88 07                     MOV         byte ptr [BX],AL 
21EE    8E 5E 12                  MOV         DS,word ptr 0x12[BP] 
21F1    88 05                     MOV         byte ptr [DI],AL 
21F3    C5 5E 0C                  LDS         BX,dword ptr 0xc[BP] 
21F6    88 07                     MOV         byte ptr [BX],AL 
21F8    E9 97 00                  JMP         L$326 
21FB                          L$316:
21FB    26 80 7C 46 10            CMP         byte ptr ES:0x46[SI],0x10 
2200    75 22                     JNE         L$320 
2202    89 CB                     MOV         BX,CX 
2204    8A 27                     MOV         AH,byte ptr [BX] 
2206    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
2209    C5 5E 14                  LDS         BX,dword ptr 0x14[BP] 
220C    88 27                     MOV         byte ptr [BX],AH 
220E    8E 5E 12                  MOV         DS,word ptr 0x12[BP] 
2211    88 25                     MOV         byte ptr [DI],AH 
2213    C5 5E 0C                  LDS         BX,dword ptr 0xc[BP] 
2216    88 27                     MOV         byte ptr [BX],AH 
2218    E9 77 00                  JMP         L$326 
221B                          L$317:
221B    E9 6B 02                  JMP         L$341 
221E                          L$318:
221E    E9 73 01                  JMP         L$333 
2221                          L$319:
2221    E9 F6 01                  JMP         L$338 
2224                          L$320:
2224    26 8A 5C 46               MOV         BL,byte ptr ES:0x46[SI] 
2228    30 FF                     XOR         BH,BH 
222A    53                        PUSH        BX 
222B    50                        PUSH        AX 
222C    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
222F    8C D9                     MOV         CX,DS 
2231    89 F0                     MOV         AX,SI 
2233    8C C2                     MOV         DX,ES 
2235    0E                        PUSH        CS 
2236    E8 00 00                  CALL        char unsigned far PngDecoder::GetPackedSample( char unsigned far *, short unsigned, char unsigned ) 
2239    88 C3                     MOV         BL,AL 
223B    30 FF                     XOR         BH,BH 
223D    89 D8                     MOV         AX,BX 
223F    B1 04                     MOV         CL,0x04 
2241    88 C2                     MOV         DL,AL 
2243    D2 E2                     SHL         DL,CL 
2245    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2248    3A 4C 46                  CMP         CL,byte ptr 0x46[SI] 
224B    75 13                     JNE         L$322 
224D                          L$321:
224D    08 C2                     OR          DL,AL 
224F    C5 5E 14                  LDS         BX,dword ptr 0x14[BP] 
2252    88 17                     MOV         byte ptr [BX],DL 
2254    8E 5E 12                  MOV         DS,word ptr 0x12[BP] 
2257    88 15                     MOV         byte ptr [DI],DL 
2259    C5 5E 0C                  LDS         BX,dword ptr 0xc[BP] 
225C    88 17                     MOV         byte ptr [BX],DL 
225E    EB 32                     JMP         L$326 
2260                          L$322:
2260    80 7C 46 02               CMP         byte ptr 0x46[SI],0x02 
2264    75 12                     JNE         L$323 
2266    B1 06                     MOV         CL,0x06 
2268    88 C6                     MOV         DH,AL 
226A    D2 E6                     SHL         DH,CL 
226C    08 D6                     OR          DH,DL 
226E    88 C2                     MOV         DL,AL 
2270    D0 E2                     SHL         DL,0x01 
2272    D0 E2                     SHL         DL,0x01 
2274    08 F2                     OR          DL,DH 
2276    EB D5                     JMP         L$321 
2278                          L$323:
2278    85 DB                     TEST        BX,BX 
227A    74 05                     JE          L$324 
227C    B9 FF 00                  MOV         CX,0x00ff 
227F    EB 02                     JMP         L$325 
2281                          L$324:
2281    31 C9                     XOR         CX,CX 
2283                          L$325:
2283    C5 5E 14                  LDS         BX,dword ptr 0x14[BP] 
2286    88 0F                     MOV         byte ptr [BX],CL 
2288    8E 5E 12                  MOV         DS,word ptr 0x12[BP] 
228B    88 0D                     MOV         byte ptr [DI],CL 
228D    C5 5E 0C                  LDS         BX,dword ptr 0xc[BP] 
2290    88 0F                     MOV         byte ptr [BX],CL 
2292                          L$326:
2292    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2295    80 7C 3A 00               CMP         byte ptr 0x3a[SI],0x00 
2299    74 0C                     JE          L$328 
229B    3B 84 4E 04               CMP         AX,word ptr 0x44e[SI] 
229F                          L$327:
229F    75 06                     JNE         L$328 
22A1    C5 5E 18                  LDS         BX,dword ptr 0x18[BP] 
22A4    C6 07 00                  MOV         byte ptr [BX],0x00 
22A7                          L$328:
22A7    89 EC                     MOV         SP,BP 
22A9    5D                        POP         BP 
22AA    5F                        POP         DI 
22AB    5E                        POP         SI 
22AC    CA 12 00                  RETF        0x0012 
22AF                          L$329:
22AF    26 80 7C 46 10            CMP         byte ptr ES:0x46[SI],0x10 
22B4    75 61                     JNE         L$330 
22B6    BB 06 00                  MOV         BX,0x0006 
22B9    F7 E3                     MUL         BX 
22BB    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
22BE    01 C3                     ADD         BX,AX 
22C0    89 5E F4                  MOV         word ptr -0xc[BP],BX 
22C3    8A 2F                     MOV         CH,byte ptr [BX] 
22C5    8A 4F 01                  MOV         CL,byte ptr 0x1[BX] 
22C8    89 4E F6                  MOV         word ptr -0xa[BP],CX 
22CB    8A 67 02                  MOV         AH,byte ptr 0x2[BX] 
22CE    30 C0                     XOR         AL,AL 
22D0    8A 4F 03                  MOV         CL,byte ptr 0x3[BX] 
22D3    89 C2                     MOV         DX,AX 
22D5    88 CA                     MOV         DL,CL 
22D7    8A 6F 04                  MOV         CH,byte ptr 0x4[BX] 
22DA    8A 4F 05                  MOV         CL,byte ptr 0x5[BX] 
22DD    8A 07                     MOV         AL,byte ptr [BX] 
22DF    C4 5E 0C                  LES         BX,dword ptr 0xc[BP] 
22E2    26 88 07                  MOV         byte ptr ES:[BX],AL 
22E5    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
22E8    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
22EB    8E 46 12                  MOV         ES,word ptr 0x12[BP] 
22EE    26 88 05                  MOV         byte ptr ES:[DI],AL 
22F1    8A 47 04                  MOV         AL,byte ptr 0x4[BX] 
22F4    C5 5E 14                  LDS         BX,dword ptr 0x14[BP] 
22F7    88 07                     MOV         byte ptr [BX],AL 
22F9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
22FC    80 7C 3A 00               CMP         byte ptr 0x3a[SI],0x00 
2300    74 A5                     JE          L$328 
2302    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2305    3B 84 50 04               CMP         AX,word ptr 0x450[SI] 
2309    75 9C                     JNE         L$328 
230B    3B 94 52 04               CMP         DX,word ptr 0x452[SI] 
230F    75 96                     JNE         L$328 
2311    3B 8C 54 04               CMP         CX,word ptr 0x454[SI] 
2315    EB 88                     JMP         L$327 
2317                          L$330:
2317    BA 03 00                  MOV         DX,0x0003 
231A    F7 E2                     MUL         DX 
231C    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
231F    01 C2                     ADD         DX,AX 
2321    89 D3                     MOV         BX,DX 
2323    8A 07                     MOV         AL,byte ptr [BX] 
2325    C4 5E 0C                  LES         BX,dword ptr 0xc[BP] 
2328    26 88 07                  MOV         byte ptr ES:[BX],AL 
232B    89 D3                     MOV         BX,DX 
232D    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
2330    8E 46 12                  MOV         ES,word ptr 0x12[BP] 
2333    26 88 05                  MOV         byte ptr ES:[DI],AL 
2336    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
2339    C5 5E 14                  LDS         BX,dword ptr 0x14[BP] 
233C    88 07                     MOV         byte ptr [BX],AL 
233E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2341    80 7C 3A 00               CMP         byte ptr 0x3a[SI],0x00 
2345    75 03                     JNE         L$332 
2347                          L$331:
2347    E9 5D FF                  JMP         L$328 
234A                          L$332:
234A    81 BC 50 04 FF 00         CMP         word ptr 0x450[SI],0x00ff 
2350    77 F5                     JA          L$331 
2352    81 BC 52 04 FF 00         CMP         word ptr 0x452[SI],0x00ff 
2358    77 ED                     JA          L$331 
235A    81 BC 54 04 FF 00         CMP         word ptr 0x454[SI],0x00ff 
2360    77 E5                     JA          L$331 
2362    C5 5E 0C                  LDS         BX,dword ptr 0xc[BP] 
2365    8A 07                     MOV         AL,byte ptr [BX] 
2367    30 E4                     XOR         AH,AH 
2369    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
236C    3B 84 50 04               CMP         AX,word ptr 0x450[SI] 
2370    75 D5                     JNE         L$331 
2372    06                        PUSH        ES 
2373    1F                        POP         DS 
2374    8A 05                     MOV         AL,byte ptr [DI] 
2376    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2379    3B 84 52 04               CMP         AX,word ptr 0x452[SI] 
237D    75 C8                     JNE         L$331 
237F    C5 5E 14                  LDS         BX,dword ptr 0x14[BP] 
2382    8A 07                     MOV         AL,byte ptr [BX] 
2384    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2387    3B 84 54 04               CMP         AX,word ptr 0x454[SI] 
238B    75 BA                     JNE         L$331 
238D    C5 5E 18                  LDS         BX,dword ptr 0x18[BP] 
2390    88 27                     MOV         byte ptr [BX],AH 
2392    EB B3                     JMP         L$331 
2394                          L$333:
2394    26 80 7C 46 08            CMP         byte ptr ES:0x46[SI],0x08 
2399    75 07                     JNE         L$334 
239B    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
239E    8A 0F                     MOV         CL,byte ptr [BX] 
23A0    EB 17                     JMP         L$335 
23A2                          L$334:
23A2    26 8A 5C 46               MOV         BL,byte ptr ES:0x46[SI] 
23A6    30 FF                     XOR         BH,BH 
23A8    53                        PUSH        BX 
23A9    50                        PUSH        AX 
23AA    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
23AD    8C D9                     MOV         CX,DS 
23AF    89 F0                     MOV         AX,SI 
23B1    8C C2                     MOV         DX,ES 
23B3    0E                        PUSH        CS 
23B4    E8 00 00                  CALL        char unsigned far PngDecoder::GetPackedSample( char unsigned far *, short unsigned, char unsigned ) 
23B7    88 C1                     MOV         CL,AL 
23B9                          L$335:
23B9    88 C8                     MOV         AL,CL 
23BB    30 E4                     XOR         AH,AH 
23BD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
23C0    3B 84 4A 04               CMP         AX,word ptr 0x44a[SI] 
23C4    73 3C                     JAE         L$337 
23C6    30 ED                     XOR         CH,CH 
23C8    BB 03 00                  MOV         BX,0x0003 
23CB    F7 EB                     IMUL        BX 
23CD    89 F2                     MOV         DX,SI 
23CF    01 C2                     ADD         DX,AX 
23D1    89 D3                     MOV         BX,DX 
23D3    8A 47 4A                  MOV         AL,byte ptr 0x4a[BX] 
23D6    C4 5E 0C                  LES         BX,dword ptr 0xc[BP] 
23D9    26 88 07                  MOV         byte ptr ES:[BX],AL 
23DC    89 D3                     MOV         BX,DX 
23DE    8A 47 4B                  MOV         AL,byte ptr 0x4b[BX] 
23E1    8E 46 12                  MOV         ES,word ptr 0x12[BP] 
23E4    26 88 05                  MOV         byte ptr ES:[DI],AL 
23E7    8A 47 4C                  MOV         AL,byte ptr 0x4c[BX] 
23EA    C5 5E 14                  LDS         BX,dword ptr 0x14[BP] 
23ED    88 07                     MOV         byte ptr [BX],AL 
23EF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
23F2    89 F3                     MOV         BX,SI 
23F4    01 CB                     ADD         BX,CX 
23F6    8A 87 4A 03               MOV         AL,byte ptr 0x34a[BX] 
23FA                          L$336:
23FA    C5 5E 18                  LDS         BX,dword ptr 0x18[BP] 
23FD    88 07                     MOV         byte ptr [BX],AL 
23FF    E9 A5 FE                  JMP         L$328 
2402                          L$337:
2402    C5 5E 14                  LDS         BX,dword ptr 0x14[BP] 
2405    88 27                     MOV         byte ptr [BX],AH 
2407    8E 5E 12                  MOV         DS,word ptr 0x12[BP] 
240A    88 25                     MOV         byte ptr [DI],AH 
240C    C5 5E 0C                  LDS         BX,dword ptr 0xc[BP] 
240F    88 27                     MOV         byte ptr [BX],AH 
2411    C5 5E 18                  LDS         BX,dword ptr 0x18[BP] 
2414    C6 07 FF                  MOV         byte ptr [BX],0xff 
2417    E9 8D FE                  JMP         L$328 
241A                          L$338:
241A    26 80 7C 46 10            CMP         byte ptr ES:0x46[SI],0x10 
241F    75 22                     JNE         L$339 
2421    D1 E0                     SHL         AX,0x01 
2423    D1 E0                     SHL         AX,0x01 
2425    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
2428    01 C3                     ADD         BX,AX 
242A    8A 07                     MOV         AL,byte ptr [BX] 
242C    C4 76 14                  LES         SI,dword ptr 0x14[BP] 
242F    26 88 04                  MOV         byte ptr ES:[SI],AL 
2432    8E 46 12                  MOV         ES,word ptr 0x12[BP] 
2435    26 88 05                  MOV         byte ptr ES:[DI],AL 
2438    C4 76 0C                  LES         SI,dword ptr 0xc[BP] 
243B    26 88 04                  MOV         byte ptr ES:[SI],AL 
243E    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
2441    EB B7                     JMP         L$336 
2443                          L$339:
2443    89 CB                     MOV         BX,CX 
2445    8A 07                     MOV         AL,byte ptr [BX] 
2447    C5 5E 14                  LDS         BX,dword ptr 0x14[BP] 
244A    88 07                     MOV         byte ptr [BX],AL 
244C    8E 5E 12                  MOV         DS,word ptr 0x12[BP] 
244F    88 05                     MOV         byte ptr [DI],AL 
2451    C5 5E 0C                  LDS         BX,dword ptr 0xc[BP] 
2454    88 07                     MOV         byte ptr [BX],AL 
2456    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
2459    89 CB                     MOV         BX,CX 
245B    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
245E    EB 9A                     JMP         L$336 
2460                          L$340:
2460    D1 E0                     SHL         AX,0x01 
2462    D1 E0                     SHL         AX,0x01 
2464    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
2467    01 C3                     ADD         BX,AX 
2469    8A 07                     MOV         AL,byte ptr [BX] 
246B    C4 76 0C                  LES         SI,dword ptr 0xc[BP] 
246E    26 88 04                  MOV         byte ptr ES:[SI],AL 
2471    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
2474    8E 46 12                  MOV         ES,word ptr 0x12[BP] 
2477    26 88 05                  MOV         byte ptr ES:[DI],AL 
247A    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
247D    C4 76 14                  LES         SI,dword ptr 0x14[BP] 
2480    26 88 04                  MOV         byte ptr ES:[SI],AL 
2483    8A 47 03                  MOV         AL,byte ptr 0x3[BX] 
2486    E9 71 FF                  JMP         L$336 
2489                          L$341:
2489    80 FA 02                  CMP         DL,0x02 
248C    75 03                     JNE         L$342 
248E    E9 1E FE                  JMP         L$329 
2491                          L$342:
2491    84 D2                     TEST        DL,DL 
2493    75 03                     JNE         L$343 
2495    E9 43 FD                  JMP         L$315 
2498                          L$343:
2498    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
249B    26 80 7C 46 10            CMP         byte ptr ES:0x46[SI],0x10 
24A0    75 BE                     JNE         L$340 
24A2    B1 03                     MOV         CL,0x03 
24A4    D3 E0                     SHL         AX,CL 
24A6    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
24A9    01 C3                     ADD         BX,AX 
24AB    8A 07                     MOV         AL,byte ptr [BX] 
24AD    C4 76 0C                  LES         SI,dword ptr 0xc[BP] 
24B0    26 88 04                  MOV         byte ptr ES:[SI],AL 
24B3    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
24B6    8E 46 12                  MOV         ES,word ptr 0x12[BP] 
24B9    26 88 05                  MOV         byte ptr ES:[DI],AL 
24BC    8A 47 04                  MOV         AL,byte ptr 0x4[BX] 
24BF    C4 76 14                  LES         SI,dword ptr 0x14[BP] 
24C2    26 88 04                  MOV         byte ptr ES:[SI],AL 
24C5    8A 47 06                  MOV         AL,byte ptr 0x6[BX] 
24C8    E9 2F FF                  JMP         L$336 

Routine Size: 829 bytes,    Routine Base: Png_TEXT + 218E

24CB                          char unsigned far PngDecoder::GetPackedSample( char unsigned far *, short unsigned, char unsigned ):
24CB    56                        PUSH        SI 
24CC    55                        PUSH        BP 
24CD    89 E5                     MOV         BP,SP 
24CF    50                        PUSH        AX 
24D0    89 DE                     MOV         SI,BX 
24D2    8E D9                     MOV         DS,CX 
24D4    8A 5E 0A                  MOV         BL,byte ptr 0xa[BP] 
24D7    30 FF                     XOR         BH,BH 
24D9    8B 46 08                  MOV         AX,word ptr 0x8[BP] 
24DC    31 D2                     XOR         DX,DX 
24DE    31 C9                     XOR         CX,CX 
24E0    9A 00 00 00 00            CALL        __U4M 
24E5    89 46 FE                  MOV         word ptr -0x2[BP],AX 
24E8    B9 03 00                  MOV         CX,0x0003 
24EB                          L$344:
24EB    D1 EA                     SHR         DX,0x01 
24ED    D1 D8                     RCR         AX,0x01 
24EF    E2 FA                     LOOP        L$344 
24F1    89 F3                     MOV         BX,SI 
24F3    01 C3                     ADD         BX,AX 
24F5    8A 07                     MOV         AL,byte ptr [BX] 
24F7    B2 08                     MOV         DL,0x08 
24F9    2A 56 0A                  SUB         DL,byte ptr 0xa[BP] 
24FC    8A 66 FE                  MOV         AH,byte ptr -0x2[BP] 
24FF    80 E4 07                  AND         AH,0x07 
2502    28 E2                     SUB         DL,AH 
2504    8A 4E 0A                  MOV         CL,byte ptr 0xa[BP] 
2507    B6 01                     MOV         DH,0x01 
2509    D2 E6                     SHL         DH,CL 
250B    FE CE                     DEC         DH 
250D    30 E4                     XOR         AH,AH 
250F    88 D1                     MOV         CL,DL 
2511    89 C3                     MOV         BX,AX 
2513    D3 FB                     SAR         BX,CL 
2515    88 F0                     MOV         AL,DH 
2517    20 D8                     AND         AL,BL 
2519    89 EC                     MOV         SP,BP 
251B    5D                        POP         BP 
251C    E9 5D E6                  JMP         L$122 

Routine Size: 84 bytes,    Routine Base: Png_TEXT + 24CB

251F                          char unsigned far PngDecoder::MapColour( char unsigned, char unsigned, char unsigned, int ):
251F    55                        PUSH        BP 
2520    89 E5                     MOV         BP,SP 
2522    88 CA                     MOV         DL,CL 
2524    30 FF                     XOR         BH,BH 
2526    8B 46 08                  MOV         AX,word ptr 0x8[BP] 
2529    01 D8                     ADD         AX,BX 
252B    30 F6                     XOR         DH,DH 
252D    03 56 08                  ADD         DX,word ptr 0x8[BP] 
2530    8A 5E 06                  MOV         BL,byte ptr 0x6[BP] 
2533    03 5E 08                  ADD         BX,word ptr 0x8[BP] 
2536    85 C0                     TEST        AX,AX 
2538    7D 04                     JGE         L$345 
253A    31 C0                     XOR         AX,AX 
253C    EB 08                     JMP         L$346 
253E                          L$345:
253E    3D FF 00                  CMP         AX,0x00ff 
2541    7E 03                     JLE         L$346 
2543    B8 FF 00                  MOV         AX,0x00ff 
2546                          L$346:
2546    85 D2                     TEST        DX,DX 
2548    7D 04                     JGE         L$347 
254A    31 D2                     XOR         DX,DX 
254C    EB 09                     JMP         L$348 
254E                          L$347:
254E    81 FA FF 00               CMP         DX,0x00ff 
2552    7E 03                     JLE         L$348 
2554    BA FF 00                  MOV         DX,0x00ff 
2557                          L$348:
2557    85 DB                     TEST        BX,BX 
2559    7D 04                     JGE         L$349 
255B    31 DB                     XOR         BX,BX 
255D    EB 09                     JMP         L$350 
255F                          L$349:
255F    81 FB FF 00               CMP         BX,0x00ff 
2563    7E 03                     JLE         L$350 
2565    BB FF 00                  MOV         BX,0x00ff 
2568                          L$350:
2568    81 E2 E0 00               AND         DX,0x00e0 
256C    B1 03                     MOV         CL,0x03 
256E    D3 FA                     SAR         DX,CL 
2570    25 E0 00                  AND         AX,0x00e0 
2573    09 C2                     OR          DX,AX 
2575    81 E3 C0 00               AND         BX,0x00c0 
2579    B1 06                     MOV         CL,0x06 
257B    D3 FB                     SAR         BX,CL 
257D    09 DA                     OR          DX,BX 
257F    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
2584    C5 4F 0C                  LDS         CX,dword ptr 0xc[BX] 
2587    89 CB                     MOV         BX,CX 
2589    01 D3                     ADD         BX,DX 
258B    8A 07                     MOV         AL,byte ptr [BX] 
258D    5D                        POP         BP 
258E    CA 04 00                  RETF        0x0004 

Routine Size: 114 bytes,    Routine Base: Png_TEXT + 251F

No disassembly errors

List of external references

SYMBOL
-------
__U4D			053D 0836 0BD3 0BE6 16F4 1716 1BD6 20A8 
__U4M			0795 07F9 085C 0959 16E6 170D 24E1 
AppConfig far App::config
			01E9 0ECE 0F9B 1066 116B 1287 1340 
bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned )
			0323 03C2 05EB 
bool far PngDecoder::AllocateOutputImage()
			08E7 
bool far PngDecoder::AppendIDAT( char unsigned far *, int unsigned )
			0B50 
bool far PngDecoder::BeginImage()
			0609 
bool far PngDecoder::DecodeImage()
			04FE 
bool far PngDecoder::EnsureCompressedCapacity( long unsigned )
			0D62 
bool far PngDecoder::ProcessChunkData( char unsigned far * far *, int unsigned far & )
			062D 
bool far PngDecoder::ProcessPalette( char unsigned far * far *, int unsigned far & )
			0B0B 
bool far PngDecoder::ProcessTransparency( char unsigned far * far *, int unsigned far & )
			0B1F 
bool far PngDecoder::UnfilterScanlines( char unsigned far * )
			11E1 
char signed const far ImageDecoder::colourDitherMatrix[]
			1824 18A8 1977 19DF 1AD6 1B39 1C02 
char unsigned const far ImageDecoder::greyDitherMatrix[]
			1CCC 
char unsigned far PngDecoder::GetPackedSample( char unsigned far *, short unsigned, char unsigned )
			2237 23B5 
char unsigned far PngDecoder::MapColour( char unsigned, char unsigned, char unsigned, int )
			1836 18BE 1991 19F2 1AEC 1B4F 1C1E 
char unsigned far PngPaethPredictor( char unsigned, char unsigned, char unsigned )
			15D0 
char unsigned far pngSignature[]
			0330 
clock_			0E47 0E71 0F40 100B 110A 1202 
free_			028F 02B4 02D9 11CE 11FD 
inflate_zlib_		10EB 
int unsigned far PngMinSize( int unsigned, int unsigned )
			064D 
malloc_			0FEF 13B4 13C7 
MemBlockAllocator far MemoryManager::pageBlockAllocator
			0964 09E4 
MemBlockHandle far MemBlockAllocator::Allocate( short unsigned )
			096C 09EC 
memcmp_			033A 0420 0442 0463 0485 04A7 
memcpy_			0D86 1657 
memset_			0151 0162 0ACD 10CE 1407 
realloc_		0E09 
VideoDriver far * far Platform::video
			1AFC 1BAE 2582 
void (far * const far __vftbl[])()
			0099 009E 
void (far * const far __vftbl[])()
			0141 0146 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			09BD 0A6C 0A99 1772 179F 
void far App::LogNetworkStats( char const far *, ... )
			024B 0F1F 11C0 12EB 138F 
void far ImageDecoder::CalculateImageDimensions( int, int )
			08CA 
void far MemBlockHandle::Commit()
			0A34 0AD7 2187 
void far MemoryDebugLog( char const far *, ... )
			01E0 0EC5 0F92 105D 1162 127E 1337 
void far PngDecoder::Cleanup()
			0258 026B 
void far PngDecoder::EmitRow( char unsigned far *, int )
			16C5 1730 
void far PngDecoder::EmitSourceRow( char unsigned far *, short unsigned )
			1604 
void far PngDecoder::FinishSuccess()
			050B 
void far PngDecoder::GetSourcePixel( char unsigned far *, short unsigned, char unsigned far &, char unsigned far &, char unsigned far &, char unsigned far & )
			1C7D 2115 
void far PngDecoder::SetError()
			0349 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000008 bytes
0000                          char unsigned far pngSignature[]:
0000    89 50 4E 47 0D 0A 1A 0A                         .PNG....

Segment: _BSS PARA USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Png_DATA1 PARA USE16 00000000 bytes

Segment: Png_DATA2 BYTE USE16 00000896 bytes
0000                          L$351:
0000    50 4E 47 20 65 72 72 6F 72 20 73 74 61 74 65 3D PNG error state=
0010    25 75 20 63 68 75 6E 6B 3D 25 75 20 63 68 75 6E %u chunk=%u chun
0020    6B 52 65 6D 61 69 6E 69 6E 67 3D 25 6C 75 20 63 kRemaining=%lu c
0030    68 75 6E 6B 50 6F 73 69 74 69 6F 6E 3D 25 6C 75 hunkPosition=%lu
0040    20 63 72 63 52 65 6D 61 69 6E 69 6E 67 3D 25 75  crcRemaining=%u
0050    20 68 65 61 64 65 72 3D 25 64 20 73 65 65 6E 49  header=%d seenI
0060    44 41 54 3D 25 64 20 64 65 63 6F 64 65 64 3D 25 DAT=%d decoded=%
0070    64 20 73 72 63 3D 25 75 78 25 75 20 6F 75 74 3D d src=%ux%u out=
0080    25 75 78 25 75 20 62 79 74 65 73 3D 25 6C 75 20 %ux%u bytes=%lu 
0090    69 6E 66 6C 61 74 65 64 3D 25 6C 75 20 6C 69 6E inflated=%lu lin
00A0    65 73 3D 25 75 20 63 6F 6C 6F 75 72 3D 25 75 20 es=%u colour=%u 
00B0    64 65 70 74 68 3D 25 75 20 69 6E 74 65 72 6C 61 depth=%u interla
00C0    63 65 3D 25 75 20 70 61 6C 65 74 74 65 3D 25 75 ce=%u palette=%u
00D0    20 61 6C 70 68 61 3D 25 75 20 74 72 6E 73 3D 25  alpha=%u trns=%
00E0    64 00                                           d.
00E2                          L$352:
00E2    70 6E 67 2D 64 65 63 6F 64 65 20 72 65 73 75 6C png-decode resul
00F2    74 3D 65 72 72 6F 72 20 72 65 61 73 6F 6E 3D 70 t=error reason=p
0102    61 72 73 65 20 73 74 61 74 65 3D 25 75 20 63 68 arse state=%u ch
0112    75 6E 6B 3D 25 75 20 73 72 63 3D 25 75 78 25 75 unk=%u src=%ux%u
0122    20 6F 75 74 3D 25 75 78 25 75 20 62 79 74 65 73  out=%ux%u bytes
0132    3D 25 6C 75 20 69 6E 66 6C 61 74 65 64 3D 25 6C =%lu inflated=%l
0142    75 20 6C 69 6E 65 73 3D 25 75 20 63 6F 6C 6F 75 u lines=%u colou
0152    72 3D 25 75 20 64 65 70 74 68 3D 25 75 20 69 6E r=%u depth=%u in
0162    74 65 72 6C 61 63 65 3D 25 75 20 68 65 61 64 65 terlace=%u heade
0172    72 3D 25 64 20 73 65 65 6E 49 44 41 54 3D 25 64 r=%d seenIDAT=%d
0182    20 70 61 6C 65 74 74 65 3D 25 75 20 61 6C 70 68  palette=%u alph
0192    61 3D 25 75 20 74 72 6E 73 3D 25 64 00          a=%u trns=%d.
019F                          L$353:
019F    49 48 44 52 00                                  IHDR.
01A4                          L$354:
01A4    50 4C 54 45 00                                  PLTE.
01A9                          L$355:
01A9    74 52 4E 53 00                                  tRNS.
01AE                          L$356:
01AE    49 44 41 54 00                                  IDAT.
01B3                          L$357:
01B3    49 45 4E 44 00                                  IEND.
01B8                          L$358:
01B8    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
01C8    50 6E 67 2E 63 70 70 00                         Png.cpp.
01D0                          L$359:
01D0    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
01E0    50 6E 67 2E 63 70 70 00                         Png.cpp.
01E8                          L$360:
01E8    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
01F8    50 6E 67 2E 63 70 70 00                         Png.cpp.
0200                          L$361:
0200    50 4E 47 20 64 65 63 6F 64 65 20 65 72 72 6F 72 PNG decode error
0210    20 72 65 61 73 6F 6E 3D 62 61 64 2D 64 61 74 61  reason=bad-data
0220    20 73 72 63 3D 25 75 78 25 75 20 6F 75 74 3D 25  src=%ux%u out=%
0230    75 78 25 75 20 62 79 74 65 73 3D 25 6C 75 20 6C ux%u bytes=%lu l
0240    69 6E 65 73 3D 25 75 20 74 6F 74 61 6C 4D 73 3D ines=%u totalMs=
0250    25 6C 64 20 73 65 65 6E 49 44 41 54 3D 25 64 20 %ld seenIDAT=%d 
0260    63 6F 6C 6F 75 72 3D 25 75 20 64 65 70 74 68 3D colour=%u depth=
0270    25 75 20 69 6E 74 65 72 6C 61 63 65 3D 25 75 20 %u interlace=%u 
0280    70 61 6C 65 74 74 65 3D 25 75 00                palette=%u.
028B                          L$362:
028B    70 6E 67 2D 64 65 63 6F 64 65 20 72 65 73 75 6C png-decode resul
029B    74 3D 65 72 72 6F 72 20 72 65 61 73 6F 6E 3D 62 t=error reason=b
02AB    61 64 2D 64 61 74 61 20 73 72 63 3D 25 75 78 25 ad-data src=%ux%
02BB    75 20 6F 75 74 3D 25 75 78 25 75 20 62 79 74 65 u out=%ux%u byte
02CB    73 3D 25 6C 75 20 6C 69 6E 65 73 3D 25 75 20 74 s=%lu lines=%u t
02DB    6F 74 61 6C 4D 73 3D 25 6C 64 20 73 65 65 6E 49 otalMs=%ld seenI
02EB    44 41 54 3D 25 64 20 63 6F 6C 6F 75 72 3D 25 75 DAT=%d colour=%u
02FB    20 64 65 70 74 68 3D 25 75 20 69 6E 74 65 72 6C  depth=%u interl
030B    61 63 65 3D 25 75 20 70 61 6C 65 74 74 65 3D 25 ace=%u palette=%
031B    75 00                                           u.
031D                          L$363:
031D    50 4E 47 20 64 65 63 6F 64 65 20 65 72 72 6F 72 PNG decode error
032D    20 72 65 61 73 6F 6E 3D 69 6E 66 6C 61 74 65 64  reason=inflated
033D    2D 73 69 7A 65 20 73 72 63 3D 25 75 78 25 75 20 -size src=%ux%u 
034D    6F 75 74 3D 25 75 78 25 75 20 62 79 74 65 73 3D out=%ux%u bytes=
035D    25 6C 75 20 69 6E 66 6C 61 74 65 64 3D 25 6C 75 %lu inflated=%lu
036D    20 6C 69 6E 65 73 3D 25 75 20 74 6F 74 61 6C 4D  lines=%u totalM
037D    73 3D 25 6C 64 20 63 6F 6C 6F 75 72 3D 25 75 20 s=%ld colour=%u 
038D    64 65 70 74 68 3D 25 75 20 69 6E 74 65 72 6C 61 depth=%u interla
039D    63 65 3D 25 75 00                               ce=%u.
03A3                          L$364:
03A3    70 6E 67 2D 64 65 63 6F 64 65 20 72 65 73 75 6C png-decode resul
03B3    74 3D 65 72 72 6F 72 20 72 65 61 73 6F 6E 3D 69 t=error reason=i
03C3    6E 66 6C 61 74 65 64 2D 73 69 7A 65 20 73 72 63 nflated-size src
03D3    3D 25 75 78 25 75 20 6F 75 74 3D 25 75 78 25 75 =%ux%u out=%ux%u
03E3    20 62 79 74 65 73 3D 25 6C 75 20 69 6E 66 6C 61  bytes=%lu infla
03F3    74 65 64 3D 25 6C 75 20 6C 69 6E 65 73 3D 25 75 ted=%lu lines=%u
0403    20 74 6F 74 61 6C 4D 73 3D 25 6C 64 20 63 6F 6C  totalMs=%ld col
0413    6F 75 72 3D 25 75 20 64 65 70 74 68 3D 25 75 20 our=%u depth=%u 
0423    69 6E 74 65 72 6C 61 63 65 3D 25 75 00          interlace=%u.
0430                          L$365:
0430    50 4E 47 20 64 65 63 6F 64 65 20 65 72 72 6F 72 PNG decode error
0440    20 72 65 61 73 6F 6E 3D 6D 61 6C 6C 6F 63 20 73  reason=malloc s
0450    72 63 3D 25 75 78 25 75 20 6F 75 74 3D 25 75 78 rc=%ux%u out=%ux
0460    25 75 20 62 79 74 65 73 3D 25 6C 75 20 69 6E 66 %u bytes=%lu inf
0470    6C 61 74 65 64 3D 25 6C 75 20 6C 69 6E 65 73 3D lated=%lu lines=
0480    25 75 20 74 6F 74 61 6C 4D 73 3D 25 6C 64 20 63 %u totalMs=%ld c
0490    6F 6C 6F 75 72 3D 25 75 20 64 65 70 74 68 3D 25 olour=%u depth=%
04A0    75 20 69 6E 74 65 72 6C 61 63 65 3D 25 75 00    u interlace=%u.
04AF                          L$366:
04AF    70 6E 67 2D 64 65 63 6F 64 65 20 72 65 73 75 6C png-decode resul
04BF    74 3D 65 72 72 6F 72 20 72 65 61 73 6F 6E 3D 6D t=error reason=m
04CF    61 6C 6C 6F 63 20 73 72 63 3D 25 75 78 25 75 20 alloc src=%ux%u 
04DF    6F 75 74 3D 25 75 78 25 75 20 62 79 74 65 73 3D out=%ux%u bytes=
04EF    25 6C 75 20 69 6E 66 6C 61 74 65 64 3D 25 6C 75 %lu inflated=%lu
04FF    20 6C 69 6E 65 73 3D 25 75 20 74 6F 74 61 6C 4D  lines=%u totalM
050F    73 3D 25 6C 64 20 63 6F 6C 6F 75 72 3D 25 75 20 s=%ld colour=%u 
051F    64 65 70 74 68 3D 25 75 20 69 6E 74 65 72 6C 61 depth=%u interla
052F    63 65 3D 25 75 00                               ce=%u.
0535                          L$367:
0535    50 4E 47 20 64 65 63 6F 64 65 20 65 72 72 6F 72 PNG decode error
0545    20 72 65 61 73 6F 6E 3D 69 6E 66 6C 61 74 65 20  reason=inflate 
0555    63 6F 64 65 3D 25 6C 64 20 73 72 63 3D 25 75 78 code=%ld src=%ux
0565    25 75 20 6F 75 74 3D 25 75 78 25 75 20 62 79 74 %u out=%ux%u byt
0575    65 73 3D 25 6C 75 20 69 6E 66 6C 61 74 65 64 3D es=%lu inflated=
0585    25 6C 75 20 6C 69 6E 65 73 3D 25 75 20 74 6F 74 %lu lines=%u tot
0595    61 6C 4D 73 3D 25 6C 64 20 63 6F 6C 6F 75 72 3D alMs=%ld colour=
05A5    25 75 20 64 65 70 74 68 3D 25 75 20 69 6E 74 65 %u depth=%u inte
05B5    72 6C 61 63 65 3D 25 75 00                      rlace=%u.
05BE                          L$368:
05BE    70 6E 67 2D 64 65 63 6F 64 65 20 72 65 73 75 6C png-decode resul
05CE    74 3D 65 72 72 6F 72 20 72 65 61 73 6F 6E 3D 69 t=error reason=i
05DE    6E 66 6C 61 74 65 20 63 6F 64 65 3D 25 6C 64 20 nflate code=%ld 
05EE    73 72 63 3D 25 75 78 25 75 20 6F 75 74 3D 25 75 src=%ux%u out=%u
05FE    78 25 75 20 62 79 74 65 73 3D 25 6C 75 20 69 6E x%u bytes=%lu in
060E    66 6C 61 74 65 64 3D 25 6C 75 20 6C 69 6E 65 73 flated=%lu lines
061E    3D 25 75 20 74 6F 74 61 6C 4D 73 3D 25 6C 64 20 =%u totalMs=%ld 
062E    63 6F 6C 6F 75 72 3D 25 75 20 64 65 70 74 68 3D colour=%u depth=
063E    25 75 20 69 6E 74 65 72 6C 61 63 65 3D 25 75 00 %u interlace=%u.
064E                          L$369:
064E    50 4E 47 20 64 65 63 6F 64 65 20 6F 6B 20 73 72 PNG decode ok sr
065E    63 3D 25 75 78 25 75 20 6F 75 74 3D 25 75 78 25 c=%ux%u out=%ux%
066E    75 20 62 79 74 65 73 3D 25 6C 75 20 69 6E 66 6C u bytes=%lu infl
067E    61 74 65 64 3D 25 6C 75 20 6C 69 6E 65 73 3D 25 ated=%lu lines=%
068E    75 20 74 6F 74 61 6C 4D 73 3D 25 6C 64 20 62 70 u totalMs=%ld bp
069E    70 3D 25 75 20 63 6F 6C 6F 75 72 3D 25 75 20 64 p=%u colour=%u d
06AE    65 70 74 68 3D 25 75 20 69 6E 74 65 72 6C 61 63 epth=%u interlac
06BE    65 3D 25 75 20 61 6C 70 68 61 3D 25 64 20 74 72 e=%u alpha=%d tr
06CE    6E 73 3D 25 64 00                               ns=%d.
06D4                          L$370:
06D4    70 6E 67 2D 64 65 63 6F 64 65 20 72 65 73 75 6C png-decode resul
06E4    74 3D 6F 6B 20 73 72 63 3D 25 75 78 25 75 20 6F t=ok src=%ux%u o
06F4    75 74 3D 25 75 78 25 75 20 62 79 74 65 73 3D 25 ut=%ux%u bytes=%
0704    6C 75 20 69 6E 66 6C 61 74 65 64 3D 25 6C 75 20 lu inflated=%lu 
0714    6C 69 6E 65 73 3D 25 75 20 74 6F 74 61 6C 4D 73 lines=%u totalMs
0724    3D 25 6C 64 20 62 70 70 3D 25 75 20 63 6F 6C 6F =%ld bpp=%u colo
0734    75 72 3D 25 75 20 64 65 70 74 68 3D 25 75 20 69 ur=%u depth=%u i
0744    6E 74 65 72 6C 61 63 65 3D 25 75 20 61 6C 70 68 nterlace=%u alph
0754    61 3D 25 64 20 74 72 6E 73 3D 25 64 00          a=%d trns=%d.
0761                          L$371:
0761    50 4E 47 20 64 65 63 6F 64 65 20 65 72 72 6F 72 PNG decode error
0771    20 72 65 61 73 6F 6E 3D 72 65 6E 64 65 72 20 73  reason=render s
0781    72 63 3D 25 75 78 25 75 20 6F 75 74 3D 25 75 78 rc=%ux%u out=%ux
0791    25 75 20 62 79 74 65 73 3D 25 6C 75 20 69 6E 66 %u bytes=%lu inf
07A1    6C 61 74 65 64 3D 25 6C 75 20 6C 69 6E 65 73 3D lated=%lu lines=
07B1    25 75 20 74 6F 74 61 6C 4D 73 3D 25 6C 64 20 63 %u totalMs=%ld c
07C1    6F 6C 6F 75 72 3D 25 75 20 64 65 70 74 68 3D 25 olour=%u depth=%
07D1    75 20 69 6E 74 65 72 6C 61 63 65 3D 25 75 00    u interlace=%u.
07E0                          L$372:
07E0    70 6E 67 2D 64 65 63 6F 64 65 20 72 65 73 75 6C png-decode resul
07F0    74 3D 65 72 72 6F 72 20 72 65 61 73 6F 6E 3D 72 t=error reason=r
0800    65 6E 64 65 72 20 73 72 63 3D 25 75 78 25 75 20 ender src=%ux%u 
0810    6F 75 74 3D 25 75 78 25 75 20 62 79 74 65 73 3D out=%ux%u bytes=
0820    25 6C 75 20 69 6E 66 6C 61 74 65 64 3D 25 6C 75 %lu inflated=%lu
0830    20 6C 69 6E 65 73 3D 25 75 20 74 6F 74 61 6C 4D  lines=%u totalM
0840    73 3D 25 6C 64 20 63 6F 6C 6F 75 72 3D 25 75 20 s=%ld colour=%u 
0850    64 65 70 74 68 3D 25 75 20 69 6E 74 65 72 6C 61 depth=%u interla
0860    63 65 3D 25 75 00                               ce=%u.
0866                          L$373:
0866    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
0876    50 6E 67 2E 63 70 70 00                         Png.cpp.
087E                          L$374:
087E    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
088E    50 6E 67 2E 63 70 70 00                         Png.cpp.

Comdat: char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] SEGMENT ANY 'DGROUP:_DATA' 00000008 bytes
0000                          char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]:
0000    61 6D 70 3B 00 00 00 00                         amp;....

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Png_DATA1' 00000008 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far ImageDecoder::Process( char unsigned far *, int unsigned )

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'Png_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$375 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$376 
0018                          L$375:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$377 
0026                          L$376:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$377:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'Png_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$378 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$379 
0018                          L$378:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$380 
0026                          L$379:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$380:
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

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Png_DATA1' 00000008 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far PngDecoder::Process( char unsigned far *, int unsigned )

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
bool far PngDecoder::AllocateOutputImage()
			Png_TEXT		000008F7
bool far PngDecoder::AppendIDAT( char unsigned far *, int unsigned )
			Png_TEXT		00000D25
bool far PngDecoder::BeginImage()
			Png_TEXT		00000678
bool far PngDecoder::DecodeImage()
			Png_TEXT		00000E2C
bool far PngDecoder::EnsureCompressedCapacity( long unsigned )
			Png_TEXT		00000D96
bool far PngDecoder::ProcessChunkData( char unsigned far * far *, int unsigned far & )
			Png_TEXT		00000ADE
bool far PngDecoder::ProcessPalette( char unsigned far * far *, int unsigned far & )
			Png_TEXT		00000B80
bool far PngDecoder::ProcessTransparency( char unsigned far * far *, int unsigned far & )
			Png_TEXT		00000C29
bool far PngDecoder::UnfilterScanlines( char unsigned far * )
			Png_TEXT		0000139C
char unsigned far PngDecoder::GetPackedSample( char unsigned far *, short unsigned, char unsigned )
			Png_TEXT		000024CB
char unsigned far PngDecoder::MapColour( char unsigned, char unsigned, char unsigned, int )
			Png_TEXT		0000251F
far PngDecoder::PngDecoder()
			Png_TEXT		00000075
void far PngDecoder::Cleanup()
			Png_TEXT		00000276
void far PngDecoder::EmitRow( char unsigned far *, int )
			Png_TEXT		0000174E
void far PngDecoder::EmitSourceRow( char unsigned far *, short unsigned )
			Png_TEXT		0000168F
void far PngDecoder::FinishSuccess()
			Png_TEXT		00000263
void far PngDecoder::GetSourcePixel( char unsigned far *, short unsigned, char unsigned far &, char unsigned far &, char unsigned far &, char unsigned far & )
			Png_TEXT		0000218E
void far PngDecoder::Process( char unsigned far *, int unsigned )
			Png_TEXT		000002EE
void far PngDecoder::SetError()
			Png_TEXT		0000016D
