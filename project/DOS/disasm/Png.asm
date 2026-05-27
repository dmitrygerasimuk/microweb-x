Module: F:\DOS\MICROWEB\dev\src\Image\Png.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Png_TEXT BYTE USE16 00002336 bytes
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
016A    E9 12 07                  JMP         L$98 

Routine Size: 248 bytes,    Routine Base: Png_TEXT + 0075

016D                          void far PngDecoder::SetError():
016D    53                        PUSH        BX 
016E    51                        PUSH        CX 
016F    56                        PUSH        SI 
0170    89 C3                     MOV         BX,AX 
0172    89 D1                     MOV         CX,DX 
0174    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0178    D0 E8                     SHR         AL,0x01 
017A    D0 E8                     SHR         AL,0x01 
017C    24 01                     AND         AL,0x01 
017E    74 5F                     JE          L$10 
0180    8E DA                     MOV         DS,DX 
0182    8A 47 3A                  MOV         AL,byte ptr 0x3a[BX] 
0185    30 E4                     XOR         AH,AH 
0187    50                        PUSH        AX 
0188    FF B7 4C 04               PUSH        word ptr 0x44c[BX] 
018C    FF B7 4A 04               PUSH        word ptr 0x44a[BX] 
0190    8A 47 39                  MOV         AL,byte ptr 0x39[BX] 
0193    50                        PUSH        AX 
0194    8A 47 37                  MOV         AL,byte ptr 0x37[BX] 
0197    50                        PUSH        AX 
0198    8A 47 2C                  MOV         AL,byte ptr 0x2c[BX] 
019B    50                        PUSH        AX 
019C    8A 47 46                  MOV         AL,byte ptr 0x46[BX] 
019F    50                        PUSH        AX 
01A0    8A 47 47                  MOV         AL,byte ptr 0x47[BX] 
01A3    50                        PUSH        AX 
01A4    FF 77 02                  PUSH        word ptr 0x2[BX] 
01A7    FF 77 44                  PUSH        word ptr 0x44[BX] 
01AA    FF 77 42                  PUSH        word ptr 0x42[BX] 
01AD    8B 87 5A 04               MOV         AX,word ptr 0x45a[BX] 
01B1    31 D2                     XOR         DX,DX 
01B3    52                        PUSH        DX 
01B4    50                        PUSH        AX 
01B5    C5 77 04                  LDS         SI,dword ptr 0x4[BX] 
01B8    FF 74 02                  PUSH        word ptr 0x2[SI] 
01BB    FF 34                     PUSH        word ptr [SI] 
01BD    8E D9                     MOV         DS,CX 
01BF    FF 77 3E                  PUSH        word ptr 0x3e[BX] 
01C2    FF 77 3C                  PUSH        word ptr 0x3c[BX] 
01C5    8A 47 0F                  MOV         AL,byte ptr 0xf[BX] 
01C8    98                        CBW         
01C9    50                        PUSH        AX 
01CA    8A 47 0E                  MOV         AL,byte ptr 0xe[BX] 
01CD    98                        CBW         
01CE    50                        PUSH        AX 
01CF    B8 00 00                  MOV         AX,Png_DATA2 
01D2    50                        PUSH        AX 
01D3    B8 E2 00                  MOV         AX,offset L$352 
01D6    50                        PUSH        AX 
01D7    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
01DC    83 C4 2A                  ADD         SP,0x002a 
01DF                          L$10:
01DF    89 D8                     MOV         AX,BX 
01E1    89 CA                     MOV         DX,CX 
01E3    0E                        PUSH        CS 
01E4    E8 00 00                  CALL        void far PngDecoder::Cleanup() 
01E7    8E D9                     MOV         DS,CX 
01E9    C6 47 08 03               MOV         byte ptr 0x8[BX],0x03 
01ED    E9 90 06                  JMP         L$99 

Routine Size: 131 bytes,    Routine Base: Png_TEXT + 016D

01F0                          void far PngDecoder::FinishSuccess():
01F0    53                        PUSH        BX 
01F1    51                        PUSH        CX 
01F2    89 C3                     MOV         BX,AX 
01F4    89 D1                     MOV         CX,DX 
01F6    0E                        PUSH        CS 
01F7    E8 00 00                  CALL        void far PngDecoder::Cleanup() 
01FA    8E D9                     MOV         DS,CX 
01FC    C6 47 08 02               MOV         byte ptr 0x8[BX],0x02 
0200    59                        POP         CX 
0201    5B                        POP         BX 
0202    CB                        RETF        

Routine Size: 19 bytes,    Routine Base: Png_TEXT + 01F0

0203                          void far PngDecoder::Cleanup():
0203    53                        PUSH        BX 
0204    51                        PUSH        CX 
0205    89 C3                     MOV         BX,AX 
0207    89 D1                     MOV         CX,DX 
0209    8E DA                     MOV         DS,DX 
020B    8B 87 56 04               MOV         AX,word ptr 0x456[BX] 
020F    8B 97 58 04               MOV         DX,word ptr 0x458[BX] 
0213    85 D2                     TEST        DX,DX 
0215    75 04                     JNE         L$11 
0217    85 C0                     TEST        AX,AX 
0219    74 13                     JE          L$12 
021B                          L$11:
021B    9A 00 00 00 00            CALL        free_ 
0220    8E D9                     MOV         DS,CX 
0222    C7 87 56 04 00 00         MOV         word ptr 0x456[BX],0x0000 
0228    C7 87 58 04 00 00         MOV         word ptr 0x458[BX],0x0000 
022E                          L$12:
022E    8E D9                     MOV         DS,CX 
0230    8B 87 5E 04               MOV         AX,word ptr 0x45e[BX] 
0234    8B 97 60 04               MOV         DX,word ptr 0x460[BX] 
0238    85 D2                     TEST        DX,DX 
023A    75 04                     JNE         L$13 
023C    85 C0                     TEST        AX,AX 
023E    74 13                     JE          L$14 
0240                          L$13:
0240    9A 00 00 00 00            CALL        free_ 
0245    8E D9                     MOV         DS,CX 
0247    C7 87 5E 04 00 00         MOV         word ptr 0x45e[BX],0x0000 
024D    C7 87 60 04 00 00         MOV         word ptr 0x460[BX],0x0000 
0253                          L$14:
0253    8E D9                     MOV         DS,CX 
0255    8B 87 62 04               MOV         AX,word ptr 0x462[BX] 
0259    8B 97 64 04               MOV         DX,word ptr 0x464[BX] 
025D    85 D2                     TEST        DX,DX 
025F    75 04                     JNE         L$15 
0261    85 C0                     TEST        AX,AX 
0263    74 13                     JE          L$16 
0265                          L$15:
0265    9A 00 00 00 00            CALL        free_ 
026A    8E D9                     MOV         DS,CX 
026C    C7 87 62 04 00 00         MOV         word ptr 0x462[BX],0x0000 
0272    C7 87 64 04 00 00         MOV         word ptr 0x464[BX],0x0000 
0278                          L$16:
0278    59                        POP         CX 
0279    5B                        POP         BX 
027A    CB                        RETF        

Routine Size: 120 bytes,    Routine Base: Png_TEXT + 0203

027B                          void far PngDecoder::Process( char unsigned far *, int unsigned ):
027B    56                        PUSH        SI 
027C    57                        PUSH        DI 
027D    55                        PUSH        BP 
027E    89 E5                     MOV         BP,SP 
0280    83 EC 0A                  SUB         SP,0x000a 
0283    89 C6                     MOV         SI,AX 
0285    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0288    89 5E F6                  MOV         word ptr -0xa[BP],BX 
028B    89 4E F8                  MOV         word ptr -0x8[BP],CX 
028E    8E DA                     MOV         DS,DX 
0290    80 7C 08 01               CMP         byte ptr 0x8[SI],0x01 
0294    75 5A                     JNE         L$23 
0296    EB 49                     JMP         L$22 
0298                          L$17:
0298    B8 08 00                  MOV         AX,0x0008 
029B    50                        PUSH        AX 
029C    8D 7C 10                  LEA         DI,0x10[SI] 
029F    1E                        PUSH        DS 
02A0    57                        PUSH        DI 
02A1    8D 56 0A                  LEA         DX,0xa[BP] 
02A4    16                        PUSH        SS 
02A5    52                        PUSH        DX 
02A6    8C D1                     MOV         CX,SS 
02A8    8D 5E F6                  LEA         BX,-0xa[BP] 
02AB    89 F0                     MOV         AX,SI 
02AD    8C DA                     MOV         DX,DS 
02AF    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
02B4    84 C0                     TEST        AL,AL 
02B6    74 29                     JE          L$22 
02B8    B8 08 00                  MOV         AX,0x0008 
02BB    50                        PUSH        AX 
02BC    BB 00 00                  MOV         BX,offset char unsigned far pngSignature[] 
02BF    8C D1                     MOV         CX,SS 
02C1    89 F8                     MOV         AX,DI 
02C3    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
02C6    9A 00 00 00 00            CALL        memcmp_ 
02CB    85 C0                     TEST        AX,AX 
02CD    74 0B                     JE          L$20 
02CF                          L$18:
02CF    89 F0                     MOV         AX,SI 
02D1    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
02D4                          L$19:
02D4    0E                        PUSH        CS 
02D5    E8 00 00                  CALL        void far PngDecoder::SetError() 
02D8    EB 16                     JMP         L$23 
02DA                          L$20:
02DA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
02DD                          L$21:
02DD    C6 44 0E 01               MOV         byte ptr 0xe[SI],0x01 
02E1                          L$22:
02E1    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
02E5    76 09                     JBE         L$23 
02E7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
02EA    80 7C 08 01               CMP         byte ptr 0x8[SI],0x01 
02EE    74 03                     JE          L$24 
02F0                          L$23:
02F0    E9 0A 03                  JMP         L$67 
02F3                          L$24:
02F3    8A 44 0E                  MOV         AL,byte ptr 0xe[SI] 
02F6    3C 02                     CMP         AL,0x02 
02F8    72 11                     JB          L$25 
02FA    76 12                     JBE         L$26 
02FC    3C 05                     CMP         AL,0x05 
02FE    74 11                     JE          L$27 
0300    3C 04                     CMP         AL,0x04 
0302    74 10                     JE          L$28 
0304    3C 03                     CMP         AL,0x03 
0306    75 D9                     JNE         L$22 
0308    E9 9F 02                  JMP         L$60 
030B                          L$25:
030B    E9 DF 02                  JMP         L$64 
030E                          L$26:
030E    E9 4F 02                  JMP         L$55 
0311                          L$27:
0311    E9 BD 02                  JMP         L$63 
0314                          L$28:
0314    8B 5C 2E                  MOV         BX,word ptr 0x2e[SI] 
0317    8B 4C 30                  MOV         CX,word ptr 0x30[SI] 
031A    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
031D    E8 48 FD                  CALL        int unsigned far PngChunkTakeSize( int unsigned, long unsigned ) 
0320    01 46 F6                  ADD         word ptr -0xa[BP],AX 
0323    29 46 0A                  SUB         word ptr 0xa[BP],AX 
0326    31 D2                     XOR         DX,DX 
0328    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
032B    29 44 2E                  SUB         word ptr 0x2e[SI],AX 
032E    19 54 30                  SBB         word ptr 0x30[SI],DX 
0331    E9 8F 02                  JMP         L$61 
0334                          L$29:
0334    B8 08 00                  MOV         AX,0x0008 
0337    50                        PUSH        AX 
0338    8C 5E FC                  MOV         word ptr -0x4[BP],DS 
033B    8D 7C 18                  LEA         DI,0x18[SI] 
033E    1E                        PUSH        DS 
033F    57                        PUSH        DI 
0340    8D 56 0A                  LEA         DX,0xa[BP] 
0343    16                        PUSH        SS 
0344    52                        PUSH        DX 
0345    8C D1                     MOV         CX,SS 
0347    8D 5E F6                  LEA         BX,-0xa[BP] 
034A    89 F0                     MOV         AX,SI 
034C    8C DA                     MOV         DX,DS 
034E    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
0353    84 C0                     TEST        AL,AL 
0355    74 8A                     JE          L$22 
0357    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
035A    8A 55 01                  MOV         DL,byte ptr 0x1[DI] 
035D    30 E4                     XOR         AH,AH 
035F    8A 35                     MOV         DH,byte ptr [DI] 
0361    31 DB                     XOR         BX,BX 
0363    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0366    8A 45 02                  MOV         AL,byte ptr 0x2[DI] 
0369    31 D2                     XOR         DX,DX 
036B    B9 08 00                  MOV         CX,0x0008 
036E                          L$30:
036E    D1 E0                     SHL         AX,0x01 
0370    D1 D2                     RCL         DX,0x01 
0372    E2 FA                     LOOP        L$30 
0374    09 C3                     OR          BX,AX 
0376    0B 56 FA                  OR          DX,word ptr -0x6[BP] 
0379    8A 45 03                  MOV         AL,byte ptr 0x3[DI] 
037C    30 E4                     XOR         AH,AH 
037E    09 D8                     OR          AX,BX 
0380    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0383    89 44 2E                  MOV         word ptr 0x2e[SI],AX 
0386    89 54 30                  MOV         word ptr 0x30[SI],DX 
0389    C7 44 32 00 00            MOV         word ptr 0x32[SI],0x0000 
038E    C7 44 34 00 00            MOV         word ptr 0x34[SI],0x0000 
0393    C6 44 36 04               MOV         byte ptr 0x36[SI],0x04 
0397    C6 44 0F 00               MOV         byte ptr 0xf[SI],0x00 
039B    B8 04 00                  MOV         AX,0x0004 
039E    50                        PUSH        AX 
039F    8D 7C 1C                  LEA         DI,0x1c[SI] 
03A2    BB 9F 01                  MOV         BX,offset L$353 
03A5    B9 00 00                  MOV         CX,Png_DATA2 
03A8    89 F8                     MOV         AX,DI 
03AA    8C DA                     MOV         DX,DS 
03AC    9A 00 00 00 00            CALL        memcmp_ 
03B1    85 C0                     TEST        AX,AX 
03B3    75 0A                     JNE         L$31 
03B5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
03B8    C6 44 0F 01               MOV         byte ptr 0xf[SI],0x01 
03BC    E9 84 00                  JMP         L$35 
03BF                          L$31:
03BF    B8 04 00                  MOV         AX,0x0004 
03C2    50                        PUSH        AX 
03C3    BB A4 01                  MOV         BX,offset L$354 
03C6    B9 00 00                  MOV         CX,Png_DATA2 
03C9    89 F8                     MOV         AX,DI 
03CB    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
03CE    9A 00 00 00 00            CALL        memcmp_ 
03D3    85 C0                     TEST        AX,AX 
03D5    75 09                     JNE         L$32 
03D7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
03DA    C6 44 0F 02               MOV         byte ptr 0xf[SI],0x02 
03DE    EB 63                     JMP         L$35 
03E0                          L$32:
03E0    B8 04 00                  MOV         AX,0x0004 
03E3    50                        PUSH        AX 
03E4    BB A9 01                  MOV         BX,offset L$355 
03E7    B9 00 00                  MOV         CX,Png_DATA2 
03EA    89 F8                     MOV         AX,DI 
03EC    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
03EF    9A 00 00 00 00            CALL        memcmp_ 
03F4    85 C0                     TEST        AX,AX 
03F6    75 09                     JNE         L$33 
03F8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
03FB    C6 44 0F 03               MOV         byte ptr 0xf[SI],0x03 
03FF    EB 42                     JMP         L$35 
0401                          L$33:
0401    B8 04 00                  MOV         AX,0x0004 
0404    50                        PUSH        AX 
0405    BB AE 01                  MOV         BX,offset L$356 
0408    B9 00 00                  MOV         CX,Png_DATA2 
040B    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
040E    8D 44 1C                  LEA         AX,0x1c[SI] 
0411    9A 00 00 00 00            CALL        memcmp_ 
0416    85 C0                     TEST        AX,AX 
0418    75 09                     JNE         L$34 
041A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
041D    C6 44 0F 04               MOV         byte ptr 0xf[SI],0x04 
0421    EB 20                     JMP         L$35 
0423                          L$34:
0423    B8 04 00                  MOV         AX,0x0004 
0426    50                        PUSH        AX 
0427    BB B3 01                  MOV         BX,offset L$357 
042A    B9 00 00                  MOV         CX,Png_DATA2 
042D    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0430    8D 44 1C                  LEA         AX,0x1c[SI] 
0433    9A 00 00 00 00            CALL        memcmp_ 
0438    85 C0                     TEST        AX,AX 
043A    75 07                     JNE         L$35 
043C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
043F    C6 44 0F 05               MOV         byte ptr 0xf[SI],0x05 
0443                          L$35:
0443    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0446    80 7C 37 00               CMP         byte ptr 0x37[SI],0x00 
044A    75 0D                     JNE         L$37 
044C    80 7C 0F 01               CMP         byte ptr 0xf[SI],0x01 
0450    74 07                     JE          L$37 
0452                          L$36:
0452    89 F0                     MOV         AX,SI 
0454    8C DA                     MOV         DX,DS 
0456    E9 7B FE                  JMP         L$19 
0459                          L$37:
0459    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
045C    8A 44 0F                  MOV         AL,byte ptr 0xf[SI] 
045F    3C 02                     CMP         AL,0x02 
0461    74 04                     JE          L$38 
0463    3C 03                     CMP         AL,0x03 
0465    75 09                     JNE         L$39 
0467                          L$38:
0467    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
046A    80 7C 39 00               CMP         byte ptr 0x39[SI],0x00 
046E    75 E2                     JNE         L$36 
0470                          L$39:
0470    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0473    8A 44 0F                  MOV         AL,byte ptr 0xf[SI] 
0476    3C 05                     CMP         AL,0x05 
0478    75 23                     JNE         L$42 
047A    8B 44 30                  MOV         AX,word ptr 0x30[SI] 
047D    0B 44 2E                  OR          AX,word ptr 0x2e[SI] 
0480    74 03                     JE          L$41 
0482                          L$40:
0482    E9 4A FE                  JMP         L$18 
0485                          L$41:
0485    89 F0                     MOV         AX,SI 
0487    8C DA                     MOV         DX,DS 
0489    0E                        PUSH        CS 
048A    E8 00 00                  CALL        bool far PngDecoder::DecodeImage() 
048D    84 C0                     TEST        AL,AL 
048F    74 F1                     JE          L$40 
0491    89 F0                     MOV         AX,SI 
0493    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0496    0E                        PUSH        CS 
0497    E8 00 00                  CALL        void far PngDecoder::FinishSuccess() 
049A    E9 60 01                  JMP         L$67 
049D                          L$42:
049D    3C 01                     CMP         AL,0x01 
049F    75 19                     JNE         L$43 
04A1    80 7C 37 00               CMP         byte ptr 0x37[SI],0x00 
04A5    75 DB                     JNE         L$40 
04A7    83 7C 30 00               CMP         word ptr 0x30[SI],0x0000 
04AB    75 D5                     JNE         L$40 
04AD    83 7C 2E 0D               CMP         word ptr 0x2e[SI],0x000d 
04B1    75 CF                     JNE         L$40 
04B3    C6 44 0E 02               MOV         byte ptr 0xe[SI],0x02 
04B7    E9 27 FE                  JMP         L$22 
04BA                          L$43:
04BA    3C 02                     CMP         AL,0x02 
04BC    75 38                     JNE         L$47 
04BE    8B 44 2E                  MOV         AX,word ptr 0x2e[SI] 
04C1    8B 54 30                  MOV         DX,word ptr 0x30[SI] 
04C4    BB 03 00                  MOV         BX,0x0003 
04C7    31 C9                     XOR         CX,CX 
04C9    9A 00 00 00 00            CALL        __U4D 
04CE    09 CB                     OR          BX,CX 
04D0    75 B0                     JNE         L$40 
04D2    83 7C 30 00               CMP         word ptr 0x30[SI],0x0000 
04D6    75 AA                     JNE         L$40 
04D8    81 7C 2E 00 03            CMP         word ptr 0x2e[SI],0x0300 
04DD    77 A3                     JA          L$40 
04DF                          L$44:
04DF    8B 44 30                  MOV         AX,word ptr 0x30[SI] 
04E2    0B 44 2E                  OR          AX,word ptr 0x2e[SI] 
04E5    74 0B                     JE          L$46 
04E7    B0 03                     MOV         AL,0x03 
04E9                          L$45:
04E9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04EC    88 44 0E                  MOV         byte ptr 0xe[SI],AL 
04EF    E9 EF FD                  JMP         L$22 
04F2                          L$46:
04F2    B0 05                     MOV         AL,0x05 
04F4    EB F3                     JMP         L$45 
04F6                          L$47:
04F6    3C 03                     CMP         AL,0x03 
04F8    75 50                     JNE         L$53 
04FA    80 7C 47 00               CMP         byte ptr 0x47[SI],0x00 
04FE    75 0F                     JNE         L$50 
0500    83 7C 30 00               CMP         word ptr 0x30[SI],0x0000 
0504    74 03                     JE          L$49 
0506                          L$48:
0506    E9 C6 FD                  JMP         L$18 
0509                          L$49:
0509    83 7C 2E 02               CMP         word ptr 0x2e[SI],0x0002 
050D    75 F7                     JNE         L$48 
050F                          L$50:
050F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0512    80 7C 47 02               CMP         byte ptr 0x47[SI],0x02 
0516    75 0C                     JNE         L$51 
0518    83 7C 30 00               CMP         word ptr 0x30[SI],0x0000 
051C    75 E8                     JNE         L$48 
051E    83 7C 2E 06               CMP         word ptr 0x2e[SI],0x0006 
0522    75 E2                     JNE         L$48 
0524                          L$51:
0524    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0527    80 7C 47 03               CMP         byte ptr 0x47[SI],0x03 
052B    75 0D                     JNE         L$52 
052D    83 7C 30 00               CMP         word ptr 0x30[SI],0x0000 
0531    75 D3                     JNE         L$48 
0533    81 7C 2E 00 01            CMP         word ptr 0x2e[SI],0x0100 
0538    77 CC                     JA          L$48 
053A                          L$52:
053A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
053D    8A 44 47                  MOV         AL,byte ptr 0x47[SI] 
0540    3C 04                     CMP         AL,0x04 
0542    74 C2                     JE          L$48 
0544    3C 06                     CMP         AL,0x06 
0546    75 97                     JNE         L$44 
0548    EB BC                     JMP         L$48 
054A                          L$53:
054A    3C 04                     CMP         AL,0x04 
054C    75 06                     JNE         L$54 
054E    C6 44 39 01               MOV         byte ptr 0x39[SI],0x01 
0552    EB 8B                     JMP         L$44 
0554                          L$54:
0554    8B 44 30                  MOV         AX,word ptr 0x30[SI] 
0557    0B 44 2E                  OR          AX,word ptr 0x2e[SI] 
055A    74 96                     JE          L$46 
055C    B0 04                     MOV         AL,0x04 
055E    EB 89                     JMP         L$45 
0560                          L$55:
0560    B8 0D 00                  MOV         AX,0x000d 
0563    50                        PUSH        AX 
0564    8D 44 20                  LEA         AX,0x20[SI] 
0567    1E                        PUSH        DS 
0568    50                        PUSH        AX 
0569    8D 56 0A                  LEA         DX,0xa[BP] 
056C    16                        PUSH        SS 
056D    52                        PUSH        DX 
056E    8C D1                     MOV         CX,SS 
0570    8D 5E F6                  LEA         BX,-0xa[BP] 
0573    89 F0                     MOV         AX,SI 
0575    8C DA                     MOV         DX,DS 
0577    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
057C    84 C0                     TEST        AL,AL 
057E    75 03                     JNE         L$57 
0580                          L$56:
0580    E9 5E FD                  JMP         L$22 
0583                          L$57:
0583    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0586    C7 44 2E 00 00            MOV         word ptr 0x2e[SI],0x0000 
058B    C7 44 30 00 00            MOV         word ptr 0x30[SI],0x0000 
0590    89 F0                     MOV         AX,SI 
0592    8C DA                     MOV         DX,DS 
0594    0E                        PUSH        CS 
0595    E8 00 00                  CALL        bool far PngDecoder::BeginImage() 
0598    84 C0                     TEST        AL,AL 
059A    75 03                     JNE         L$59 
059C                          L$58:
059C    E9 30 FD                  JMP         L$18 
059F                          L$59:
059F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
05A2    80 7C 08 01               CMP         byte ptr 0x8[SI],0x01 
05A6    75 55                     JNE         L$67 
05A8    EB 21                     JMP         L$62 
05AA                          L$60:
05AA    8D 56 0A                  LEA         DX,0xa[BP] 
05AD    16                        PUSH        SS 
05AE    52                        PUSH        DX 
05AF    8C D1                     MOV         CX,SS 
05B1    8D 5E F6                  LEA         BX,-0xa[BP] 
05B4    89 F0                     MOV         AX,SI 
05B6    8C DA                     MOV         DX,DS 
05B8    0E                        PUSH        CS 
05B9    E8 00 00                  CALL        bool far PngDecoder::ProcessChunkData( char unsigned far * far *, int unsigned far & ) 
05BC    84 C0                     TEST        AL,AL 
05BE    74 DC                     JE          L$58 
05C0    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
05C3                          L$61:
05C3    8B 44 30                  MOV         AX,word ptr 0x30[SI] 
05C6    0B 44 2E                  OR          AX,word ptr 0x2e[SI] 
05C9    75 B5                     JNE         L$56 
05CB                          L$62:
05CB    C6 44 0E 05               MOV         byte ptr 0xe[SI],0x05 
05CF    EB AF                     JMP         L$56 
05D1                          L$63:
05D1    8A 54 36                  MOV         DL,byte ptr 0x36[SI] 
05D4    30 F6                     XOR         DH,DH 
05D6    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
05D9    E8 00 00                  CALL        int unsigned far PngMinSize( int unsigned, int unsigned ) 
05DC    01 46 F6                  ADD         word ptr -0xa[BP],AX 
05DF    29 46 0A                  SUB         word ptr 0xa[BP],AX 
05E2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
05E5    28 44 36                  SUB         byte ptr 0x36[SI],AL 
05E8    75 96                     JNE         L$56 
05EA    E9 F0 FC                  JMP         L$21 
05ED                          L$64:
05ED    3C 01                     CMP         AL,0x01 
05EF    75 03                     JNE         L$65 
05F1    E9 40 FD                  JMP         L$29 
05F4                          L$65:
05F4    84 C0                     TEST        AL,AL 
05F6    75 03                     JNE         L$66 
05F8    E9 9D FC                  JMP         L$17 
05FB                          L$66:
05FB    EB 83                     JMP         L$56 
05FD                          L$67:
05FD    89 EC                     MOV         SP,BP 
05FF    5D                        POP         BP 
0600    5F                        POP         DI 
0601    5E                        POP         SI 
0602    CA 02 00                  RETF        0x0002 

Routine Size: 906 bytes,    Routine Base: Png_TEXT + 027B

0605                          bool far PngDecoder::BeginImage():
0605    53                        PUSH        BX 
0606    51                        PUSH        CX 
0607    56                        PUSH        SI 
0608    57                        PUSH        DI 
0609    55                        PUSH        BP 
060A    89 E5                     MOV         BP,SP 
060C    83 EC 16                  SUB         SP,0x0016 
060F    89 C6                     MOV         SI,AX 
0611    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0614    8E DA                     MOV         DS,DX 
0616    8D 5C 20                  LEA         BX,0x20[SI] 
0619    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
061C    30 F6                     XOR         DH,DH 
061E    8A 27                     MOV         AH,byte ptr [BX] 
0620    31 FF                     XOR         DI,DI 
0622    89 46 EA                  MOV         word ptr -0x16[BP],AX 
0625    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0628    30 E4                     XOR         AH,AH 
062A    30 D2                     XOR         DL,DL 
062C    B9 08 00                  MOV         CX,0x0008 
062F                          L$68:
062F    D1 E0                     SHL         AX,0x01 
0631    D1 D2                     RCL         DX,0x01 
0633    E2 FA                     LOOP        L$68 
0635    09 C7                     OR          DI,AX 
0637    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
063A    09 D0                     OR          AX,DX 
063C    89 46 FC                  MOV         word ptr -0x4[BP],AX 
063F    8A 47 03                  MOV         AL,byte ptr 0x3[BX] 
0642    30 E4                     XOR         AH,AH 
0644    09 C7                     OR          DI,AX 
0646    89 7E F8                  MOV         word ptr -0x8[BP],DI 
0649    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
064C    89 46 FA                  MOV         word ptr -0x6[BP],AX 
064F    8D 5C 24                  LEA         BX,0x24[SI] 
0652    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
0655    30 F6                     XOR         DH,DH 
0657    8A 27                     MOV         AH,byte ptr [BX] 
0659    C7 46 F6 00 00            MOV         word ptr -0xa[BP],0x0000 
065E    89 46 EA                  MOV         word ptr -0x16[BP],AX 
0661    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0664    30 E4                     XOR         AH,AH 
0666    30 D2                     XOR         DL,DL 
0668    B9 08 00                  MOV         CX,0x0008 
066B                          L$69:
066B    D1 E0                     SHL         AX,0x01 
066D    D1 D2                     RCL         DX,0x01 
066F    E2 FA                     LOOP        L$69 
0671    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
0674    09 C1                     OR          CX,AX 
0676    0B 56 EA                  OR          DX,word ptr -0x16[BP] 
0679    8A 47 03                  MOV         AL,byte ptr 0x3[BX] 
067C    30 E4                     XOR         AH,AH 
067E    09 C8                     OR          AX,CX 
0680    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0683    89 56 EC                  MOV         word ptr -0x14[BP],DX 
0686    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0689    09 FB                     OR          BX,DI 
068B    74 10                     JE          L$70 
068D    89 D3                     MOV         BX,DX 
068F    09 C3                     OR          BX,AX 
0691    74 0A                     JE          L$70 
0693    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
0697    75 04                     JNE         L$70 
0699    85 D2                     TEST        DX,DX 
069B    74 05                     JE          L$71 
069D                          L$70:
069D    30 C0                     XOR         AL,AL 
069F    E9 DA 01                  JMP         L$97 
06A2                          L$71:
06A2    80 7C 2A 00               CMP         byte ptr 0x2a[SI],0x00 
06A6    75 F5                     JNE         L$70 
06A8    80 7C 2B 00               CMP         byte ptr 0x2b[SI],0x00 
06AC    75 EF                     JNE         L$70 
06AE    80 7C 2C 00               CMP         byte ptr 0x2c[SI],0x00 
06B2    75 E9                     JNE         L$70 
06B4    8A 44 28                  MOV         AL,byte ptr 0x28[SI] 
06B7    88 44 46                  MOV         byte ptr 0x46[SI],AL 
06BA    8A 44 29                  MOV         AL,byte ptr 0x29[SI] 
06BD    88 44 47                  MOV         byte ptr 0x47[SI],AL 
06C0    3C 03                     CMP         AL,0x03 
06C2    72 38                     JB          L$75 
06C4    76 39                     JBE         L$76 
06C6    3C 06                     CMP         AL,0x06 
06C8    74 63                     JE          L$80 
06CA    3C 04                     CMP         AL,0x04 
06CC    75 CF                     JNE         L$70 
06CE    E9 71 00                  JMP         L$82 
06D1                          L$72:
06D1    8A 44 46                  MOV         AL,byte ptr 0x46[SI] 
06D4    3C 01                     CMP         AL,0x01 
06D6    74 10                     JE          L$74 
06D8    3C 02                     CMP         AL,0x02 
06DA    74 0C                     JE          L$74 
06DC    3C 04                     CMP         AL,0x04 
06DE    74 08                     JE          L$74 
06E0    3C 08                     CMP         AL,0x08 
06E2    74 04                     JE          L$74 
06E4    3C 10                     CMP         AL,0x10 
06E6                          L$73:
06E6    75 B5                     JNE         L$70 
06E8                          L$74:
06E8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
06EB    C6 44 48 01               MOV         byte ptr 0x48[SI],0x01 
06EF    8A 44 46                  MOV         AL,byte ptr 0x46[SI] 
06F2    30 E4                     XOR         AH,AH 
06F4    89 46 EE                  MOV         word ptr -0x12[BP],AX 
06F7    31 FF                     XOR         DI,DI 
06F9    E9 7E 00                  JMP         L$89 
06FC                          L$75:
06FC    E9 6E 00                  JMP         L$87 
06FF                          L$76:
06FF    EB 2E                     JMP         L$81 
0701                          L$77:
0701    8A 44 46                  MOV         AL,byte ptr 0x46[SI] 
0704    3C 08                     CMP         AL,0x08 
0706    74 04                     JE          L$78 
0708    3C 10                     CMP         AL,0x10 
070A    75 91                     JNE         L$70 
070C                          L$78:
070C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
070F    C6 44 48 03               MOV         byte ptr 0x48[SI],0x03 
0713                          L$79:
0713    8A 44 48                  MOV         AL,byte ptr 0x48[SI] 
0716    30 E4                     XOR         AH,AH 
0718    8A 5C 46                  MOV         BL,byte ptr 0x46[SI] 
071B    30 FF                     XOR         BH,BH 
071D    31 D2                     XOR         DX,DX 
071F    31 C9                     XOR         CX,CX 
0721    9A 00 00 00 00            CALL        __U4M 
0726    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0729    89 D7                     MOV         DI,DX 
072B    EB 4D                     JMP         L$89 
072D                          L$80:
072D    EB 2A                     JMP         L$85 
072F                          L$81:
072F    8A 44 46                  MOV         AL,byte ptr 0x46[SI] 
0732    3C 01                     CMP         AL,0x01 
0734    74 B2                     JE          L$74 
0736    3C 02                     CMP         AL,0x02 
0738    74 AE                     JE          L$74 
073A    3C 04                     CMP         AL,0x04 
073C    74 AA                     JE          L$74 
073E    3C 08                     CMP         AL,0x08 
0740    EB A4                     JMP         L$73 
0742                          L$82:
0742    8A 44 46                  MOV         AL,byte ptr 0x46[SI] 
0745    3C 08                     CMP         AL,0x08 
0747    74 07                     JE          L$84 
0749    3C 10                     CMP         AL,0x10 
074B    74 03                     JE          L$84 
074D                          L$83:
074D    E9 4D FF                  JMP         L$70 
0750                          L$84:
0750    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0753    C6 44 48 02               MOV         byte ptr 0x48[SI],0x02 
0757    EB BA                     JMP         L$79 
0759                          L$85:
0759    8A 44 46                  MOV         AL,byte ptr 0x46[SI] 
075C    3C 08                     CMP         AL,0x08 
075E    74 04                     JE          L$86 
0760    3C 10                     CMP         AL,0x10 
0762    75 E9                     JNE         L$83 
0764                          L$86:
0764    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0767    C6 44 48 04               MOV         byte ptr 0x48[SI],0x04 
076B    EB A6                     JMP         L$79 
076D                          L$87:
076D    3C 02                     CMP         AL,0x02 
076F    74 90                     JE          L$77 
0771    84 C0                     TEST        AL,AL 
0773    75 03                     JNE         L$88 
0775    E9 59 FF                  JMP         L$72 
0778                          L$88:
0778    EB D3                     JMP         L$83 
077A                          L$89:
077A    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
077D    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0780    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
0783    89 F9                     MOV         CX,DI 
0785    9A 00 00 00 00            CALL        __U4M 
078A    05 07 00                  ADD         AX,0x0007 
078D    83 D2 00                  ADC         DX,0x0000 
0790    B9 03 00                  MOV         CX,0x0003 
0793                          L$90:
0793    D1 EA                     SHR         DX,0x01 
0795    D1 D8                     RCR         AX,0x01 
0797    E2 FA                     LOOP        L$90 
0799    89 46 F2                  MOV         word ptr -0xe[BP],AX 
079C    89 56 F4                  MOV         word ptr -0xc[BP],DX 
079F    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
07A2    0B 5E F0                  OR          BX,word ptr -0x10[BP] 
07A5    85 DB                     TEST        BX,BX 
07A7    76 2D                     JBE         L$92 
07A9    05 01 00                  ADD         AX,0x0001 
07AC    89 46 F6                  MOV         word ptr -0xa[BP],AX 
07AF    89 D0                     MOV         AX,DX 
07B1    15 00 00                  ADC         AX,0x0000 
07B4    89 46 EA                  MOV         word ptr -0x16[BP],AX 
07B7    B8 FF FF                  MOV         AX,0xffff 
07BA    31 D2                     XOR         DX,DX 
07BC    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
07BF    8B 4E EC                  MOV         CX,word ptr -0x14[BP] 
07C2    9A 00 00 00 00            CALL        __U4D 
07C7    3B 56 EA                  CMP         DX,word ptr -0x16[BP] 
07CA    72 81                     JB          L$83 
07CC    75 08                     JNE         L$92 
07CE    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
07D1    73 03                     JAE         L$92 
07D3                          L$91:
07D3    E9 C7 FE                  JMP         L$70 
07D6                          L$92:
07D6    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
07D9    05 01 00                  ADD         AX,0x0001 
07DC    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
07DF    83 D2 00                  ADC         DX,0x0000 
07E2    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
07E5    8B 4E EC                  MOV         CX,word ptr -0x14[BP] 
07E8    9A 00 00 00 00            CALL        __U4M 
07ED    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
07F0    0B 5E F2                  OR          BX,word ptr -0xe[BP] 
07F3    74 DE                     JE          L$91 
07F5    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
07F9    75 D8                     JNE         L$91 
07FB    83 7E F2 FE               CMP         word ptr -0xe[BP],0xfffe 
07FF    77 D2                     JA          L$91 
0801    89 D3                     MOV         BX,DX 
0803    09 C3                     OR          BX,AX 
0805    74 CC                     JE          L$91 
0807    85 D2                     TEST        DX,DX 
0809    75 C8                     JNE         L$91 
080B    85 D2                     TEST        DX,DX 
080D    75 C4                     JNE         L$91 
080F    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0812    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0815    89 5C 3C                  MOV         word ptr 0x3c[SI],BX 
0818    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
081B    89 5C 3E                  MOV         word ptr 0x3e[SI],BX 
081E    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
0821    89 5C 40                  MOV         word ptr 0x40[SI],BX 
0824    89 44 42                  MOV         word ptr 0x42[SI],AX 
0827    89 54 44                  MOV         word ptr 0x44[SI],DX 
082A    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
082D    05 07 00                  ADD         AX,0x0007 
0830    89 FA                     MOV         DX,DI 
0832    83 D2 00                  ADC         DX,0x0000 
0835    B9 03 00                  MOV         CX,0x0003 
0838                          L$93:
0838    D1 EA                     SHR         DX,0x01 
083A    D1 D8                     RCR         AX,0x01 
083C    E2 FA                     LOOP        L$93 
083E    88 44 49                  MOV         byte ptr 0x49[SI],AL 
0841    84 C0                     TEST        AL,AL 
0843    75 04                     JNE         L$94 
0845    C6 44 49 01               MOV         byte ptr 0x49[SI],0x01 
0849                          L$94:
0849    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
084C    8B 4C 3E                  MOV         CX,word ptr 0x3e[SI] 
084F    8B 5C 3C                  MOV         BX,word ptr 0x3c[SI] 
0852    89 F0                     MOV         AX,SI 
0854    8C DA                     MOV         DX,DS 
0856    9A 00 00 00 00            CALL        void far ImageDecoder::CalculateImageDimensions( int, int ) 
085B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
085E    C6 44 37 01               MOV         byte ptr 0x37[SI],0x01 
0862    80 7C 09 00               CMP         byte ptr 0x9[SI],0x00 
0866    74 06                     JE          L$95 
0868    C6 44 08 02               MOV         byte ptr 0x8[SI],0x02 
086C    EB 0C                     JMP         L$96 
086E                          L$95:
086E    89 F0                     MOV         AX,SI 
0870    8C DA                     MOV         DX,DS 
0872    0E                        PUSH        CS 
0873    E8 00 00                  CALL        bool far PngDecoder::AllocateOutputImage() 
0876    84 C0                     TEST        AL,AL 
0878    74 02                     JE          L$97 
087A                          L$96:
087A    B0 01                     MOV         AL,0x01 
087C                          L$97:
087C    89 EC                     MOV         SP,BP 
087E    5D                        POP         BP 
087F                          L$98:
087F    5F                        POP         DI 
0880                          L$99:
0880    5E                        POP         SI 
0881    59                        POP         CX 
0882    5B                        POP         BX 
0883    CB                        RETF        

Routine Size: 639 bytes,    Routine Base: Png_TEXT + 0605

0884                          bool far PngDecoder::AllocateOutputImage():
0884    53                        PUSH        BX 
0885    51                        PUSH        CX 
0886    56                        PUSH        SI 
0887    57                        PUSH        DI 
0888    55                        PUSH        BP 
0889    89 E5                     MOV         BP,SP 
088B    83 EC 20                  SUB         SP,0x0020 
088E    50                        PUSH        AX 
088F    52                        PUSH        DX 
0890    8E DA                     MOV         DS,DX 
0892    89 C3                     MOV         BX,AX 
0894    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0897    89 C6                     MOV         SI,AX 
0899    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
089C    83 3F 00                  CMP         word ptr [BX],0x0000 
089F    74 06                     JE          L$100 
08A1    83 7F 02 00               CMP         word ptr 0x2[BX],0x0000 
08A5    75 04                     JNE         L$101 
08A7                          L$100:
08A7    30 C0                     XOR         AL,AL 
08A9    EB D1                     JMP         L$97 
08AB                          L$101:
08AB    80 7F 06 01               CMP         byte ptr 0x6[BX],0x01 
08AF    75 0B                     JNE         L$102 
08B1    8B 07                     MOV         AX,word ptr [BX] 
08B3    05 07 00                  ADD         AX,0x0007 
08B6    B1 03                     MOV         CL,0x03 
08B8    D3 E8                     SHR         AX,CL 
08BA    EB 02                     JMP         L$103 
08BC                          L$102:
08BC    8B 07                     MOV         AX,word ptr [BX] 
08BE                          L$103:
08BE    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
08C1    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
08C4    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
08C7    8B 76 DE                  MOV         SI,word ptr -0x22[BP] 
08CA    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
08CD    89 47 04                  MOV         word ptr 0x4[BX],AX 
08D0    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
08D3    89 F3                     MOV         BX,SI 
08D5    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
08D8    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
08DB    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
08DE    31 D2                     XOR         DX,DX 
08E0    BB 07 00                  MOV         BX,0x0007 
08E3    31 C9                     XOR         CX,CX 
08E5    9A 00 00 00 00            CALL        __U4M 
08EA    85 D2                     TEST        DX,DX 
08EC    75 B9                     JNE         L$100 
08EE    89 C3                     MOV         BX,AX 
08F0    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
08F3    8C D2                     MOV         DX,SS 
08F5    8D 76 E0                  LEA         SI,-0x20[BP] 
08F8    9A 00 00 00 00            CALL        MemBlockHandle far MemBlockAllocator::Allocate( short unsigned ) 
08FD    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
0900    8B 7E DE                  MOV         DI,word ptr -0x22[BP] 
0903    8B 7D 04                  MOV         DI,word ptr 0x4[DI] 
0906    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
0909    8E 47 06                  MOV         ES,word ptr 0x6[BX] 
090C    8D 7D 08                  LEA         DI,0x8[DI] 
090F    16                        PUSH        SS 
0910    1F                        POP         DS 
0911    8D 76 E0                  LEA         SI,-0x20[BP] 
0914    A5                        MOVSW       
0915    A5                        MOVSW       
0916    A5                        MOVSW       
0917    A4                        MOVSB       
0918    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
091B    C5 47 04                  LDS         AX,dword ptr 0x4[BX] 
091E    89 C3                     MOV         BX,AX 
0920    83 C3 08                  ADD         BX,0x0008 
0923    8A 07                     MOV         AL,byte ptr [BX] 
0925    84 C0                     TEST        AL,AL 
0927    77 03                     JA          L$105 
0929                          L$104:
0929    E9 7B FF                  JMP         L$100 
092C                          L$105:
092C    3C 04                     CMP         AL,0x04 
092E    77 F9                     JA          L$104 
0930    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
0933    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
0936    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0939    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
093C    05 08 00                  ADD         AX,0x0008 
093F    BB F3 01                  MOV         BX,0x01f3 
0942    53                        PUSH        BX 
0943    BB B8 01                  MOV         BX,offset L$358 
0946    B9 00 00                  MOV         CX,Png_DATA2 
0949    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
094E    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0951    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0954    31 C9                     XOR         CX,CX 
0956    EB 01                     JMP         L$107 
0958                          L$106:
0958    41                        INC         CX 
0959                          L$107:
0959    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
095C    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
095F    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0962    8B 76 DE                  MOV         SI,word ptr -0x22[BP] 
0965    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
0968    3B 4F 02                  CMP         CX,word ptr 0x2[BX] 
096B    73 4E                     JAE         L$109 
096D    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0970    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
0973    8C D2                     MOV         DX,SS 
0975    8D 76 E8                  LEA         SI,-0x18[BP] 
0978    9A 00 00 00 00            CALL        MemBlockHandle far MemBlockAllocator::Allocate( short unsigned ) 
097D    89 C8                     MOV         AX,CX 
097F    BA 07 00                  MOV         DX,0x0007 
0982    F7 EA                     IMUL        DX 
0984    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0987    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
098A    01 C3                     ADD         BX,AX 
098C    8E C2                     MOV         ES,DX 
098E    89 DF                     MOV         DI,BX 
0990    16                        PUSH        SS 
0991    1F                        POP         DS 
0992    8D 76 E8                  LEA         SI,-0x18[BP] 
0995    A5                        MOVSW       
0996    A5                        MOVSW       
0997    A5                        MOVSW       
0998    A4                        MOVSB       
0999    8E DA                     MOV         DS,DX 
099B    8A 07                     MOV         AL,byte ptr [BX] 
099D    84 C0                     TEST        AL,AL 
099F    76 04                     JBE         L$108 
09A1    3C 04                     CMP         AL,0x04 
09A3    76 B3                     JBE         L$106 
09A5                          L$108:
09A5    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
09A8    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
09AB    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
09AE    8B 76 DE                  MOV         SI,word ptr -0x22[BP] 
09B1    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
09B4    C6 47 08 00               MOV         byte ptr 0x8[BX],0x00 
09B8    E9 EC FE                  JMP         L$100 
09BB                          L$109:
09BB    8D 47 08                  LEA         AX,0x8[BX] 
09BE    8C DA                     MOV         DX,DS 
09C0    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
09C5    C7 46 FE 00 00            MOV         word ptr -0x2[BP],0x0000 
09CA    EB 03                     JMP         L$111 
09CC                          L$110:
09CC    FF 46 FE                  INC         word ptr -0x2[BP] 
09CF                          L$111:
09CF    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
09D2    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
09D5    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
09D8    8B 76 DE                  MOV         SI,word ptr -0x22[BP] 
09DB    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
09DE    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
09E1    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
09E4    72 03                     JB          L$112 
09E6    E9 91 FE                  JMP         L$96 
09E9                          L$112:
09E9    8D 47 08                  LEA         AX,0x8[BX] 
09EC    BA 02 02                  MOV         DX,0x0202 
09EF    52                        PUSH        DX 
09F0    BB D0 01                  MOV         BX,offset L$359 
09F3    B9 00 00                  MOV         CX,Png_DATA2 
09F6    8C DA                     MOV         DX,DS 
09F8    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
09FD    89 C1                     MOV         CX,AX 
09FF    8E DA                     MOV         DS,DX 
0A01    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0A04    BA 07 00                  MOV         DX,0x0007 
0A07    F7 EA                     IMUL        DX 
0A09    89 C6                     MOV         SI,AX 
0A0B    01 CE                     ADD         SI,CX 
0A0D    16                        PUSH        SS 
0A0E    07                        POP         ES 
0A0F    8D 7E F0                  LEA         DI,-0x10[BP] 
0A12    A5                        MOVSW       
0A13    A5                        MOVSW       
0A14    A5                        MOVSW       
0A15    A4                        MOVSB       
0A16    B8 04 02                  MOV         AX,0x0204 
0A19    50                        PUSH        AX 
0A1A    BB E8 01                  MOV         BX,offset L$360 
0A1D    B9 00 00                  MOV         CX,Png_DATA2 
0A20    8C D2                     MOV         DX,SS 
0A22    8D 46 F0                  LEA         AX,-0x10[BP] 
0A25    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0A2A    89 C6                     MOV         SI,AX 
0A2C    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0A2F    85 D2                     TEST        DX,DX 
0A31    75 04                     JNE         L$113 
0A33    85 C0                     TEST        AX,AX 
0A35    74 95                     JE          L$110 
0A37                          L$113:
0A37    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
0A3A    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
0A3D    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0A40    8B 7E DE                  MOV         DI,word ptr -0x22[BP] 
0A43    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
0A46    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
0A49    80 7F 06 01               CMP         byte ptr 0x6[BX],0x01 
0A4D    B8 FF 00                  MOV         AX,0x00ff 
0A50    89 D1                     MOV         CX,DX 
0A52    89 C3                     MOV         BX,AX 
0A54    89 F0                     MOV         AX,SI 
0A56    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0A59    9A 00 00 00 00            CALL        memset_ 
0A5E    8C D2                     MOV         DX,SS 
0A60    8D 46 F0                  LEA         AX,-0x10[BP] 
0A63    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
0A68    E9 61 FF                  JMP         L$110 

Routine Size: 487 bytes,    Routine Base: Png_TEXT + 0884

0A6B                          bool far PngDecoder::ProcessChunkData( char unsigned far * far *, int unsigned far & ):
0A6B    56                        PUSH        SI 
0A6C    57                        PUSH        DI 
0A6D    55                        PUSH        BP 
0A6E    89 E5                     MOV         BP,SP 
0A70    83 EC 06                  SUB         SP,0x0006 
0A73    89 C6                     MOV         SI,AX 
0A75    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0A78    89 DF                     MOV         DI,BX 
0A7A    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0A7D    8E DA                     MOV         DS,DX 
0A7F    8A 44 0F                  MOV         AL,byte ptr 0xf[SI] 
0A82    3C 04                     CMP         AL,0x04 
0A84    74 32                     JE          L$117 
0A86    3C 03                     CMP         AL,0x03 
0A88    74 18                     JE          L$114 
0A8A    3C 02                     CMP         AL,0x02 
0A8C    75 28                     JNE         L$116 
0A8E    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0A91    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0A94    89 F0                     MOV         AX,SI 
0A96    0E                        PUSH        CS 
0A97    E8 00 00                  CALL        bool far PngDecoder::ProcessPalette( char unsigned far * far *, int unsigned far & ) 
0A9A    84 C0                     TEST        AL,AL 
0A9C    74 67                     JE          L$119 
0A9E    B0 01                     MOV         AL,0x01 
0AA0    EB 63                     JMP         L$119 
0AA2                          L$114:
0AA2    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0AA5    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0AA8    89 F0                     MOV         AX,SI 
0AAA    0E                        PUSH        CS 
0AAB    E8 00 00                  CALL        bool far PngDecoder::ProcessTransparency( char unsigned far * far *, int unsigned far & ) 
0AAE    84 C0                     TEST        AL,AL 
0AB0    74 53                     JE          L$119 
0AB2                          L$115:
0AB2    B0 01                     MOV         AL,0x01 
0AB4    EB 4F                     JMP         L$119 
0AB6                          L$116:
0AB6    EB 4B                     JMP         L$118 
0AB8                          L$117:
0AB8    8B 44 2E                  MOV         AX,word ptr 0x2e[SI] 
0ABB    8B 4C 30                  MOV         CX,word ptr 0x30[SI] 
0ABE    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0AC1    8B 17                     MOV         DX,word ptr [BX] 
0AC3    89 C3                     MOV         BX,AX 
0AC5    89 D0                     MOV         AX,DX 
0AC7    E8 9E F5                  CALL        int unsigned far PngChunkTakeSize( int unsigned, long unsigned ) 
0ACA    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0ACD    50                        PUSH        AX 
0ACE    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0AD1    8B 1D                     MOV         BX,word ptr [DI] 
0AD3    8B 4D 02                  MOV         CX,word ptr 0x2[DI] 
0AD6    89 F0                     MOV         AX,SI 
0AD8    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0ADB    0E                        PUSH        CS 
0ADC    E8 00 00                  CALL        bool far PngDecoder::AppendIDAT( char unsigned far *, int unsigned ) 
0ADF    84 C0                     TEST        AL,AL 
0AE1    74 22                     JE          L$119 
0AE3    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0AE6    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0AE9    01 05                     ADD         word ptr [DI],AX 
0AEB    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0AEE    29 07                     SUB         word ptr [BX],AX 
0AF0    31 C9                     XOR         CX,CX 
0AF2    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0AF5    29 44 2E                  SUB         word ptr 0x2e[SI],AX 
0AF8    19 4C 30                  SBB         word ptr 0x30[SI],CX 
0AFB    01 44 32                  ADD         word ptr 0x32[SI],AX 
0AFE    11 4C 34                  ADC         word ptr 0x34[SI],CX 
0B01    EB AF                     JMP         L$115 
0B03                          L$118:
0B03    30 C0                     XOR         AL,AL 
0B05                          L$119:
0B05    89 EC                     MOV         SP,BP 
0B07                          L$120:
0B07    5D                        POP         BP 
0B08    5F                        POP         DI 
0B09                          L$121:
0B09    5E                        POP         SI 
0B0A    CA 04 00                  RETF        0x0004 

Routine Size: 162 bytes,    Routine Base: Png_TEXT + 0A6B

0B0D                          bool far PngDecoder::ProcessPalette( char unsigned far * far *, int unsigned far & ):
0B0D    56                        PUSH        SI 
0B0E    57                        PUSH        DI 
0B0F    55                        PUSH        BP 
0B10    89 E5                     MOV         BP,SP 
0B12    83 EC 06                  SUB         SP,0x0006 
0B15    89 C6                     MOV         SI,AX 
0B17    8E DA                     MOV         DS,DX 
0B19    89 DF                     MOV         DI,BX 
0B1B    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0B1E                          L$122:
0B1E    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0B21    26 83 3F 00               CMP         word ptr ES:[BX],0x0000 
0B25    76 8B                     JBE         L$115 
0B27    8B 5C 30                  MOV         BX,word ptr 0x30[SI] 
0B2A    0B 5C 2E                  OR          BX,word ptr 0x2e[SI] 
0B2D    85 DB                     TEST        BX,BX 
0B2F    76 81                     JBE         L$115 
0B31    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
0B34    26 8B 1D                  MOV         BX,word ptr ES:[DI] 
0B37    26 8B 4D 02               MOV         CX,word ptr ES:0x2[DI] 
0B3B    8E C1                     MOV         ES,CX 
0B3D    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
0B40    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0B43    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
0B46    26 89 4D 02               MOV         word ptr ES:0x2[DI],CX 
0B4A    43                        INC         BX 
0B4B    26 89 1D                  MOV         word ptr ES:[DI],BX 
0B4E    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0B51    26 FF 0F                  DEC         word ptr ES:[BX] 
0B54    8B 44 32                  MOV         AX,word ptr 0x32[SI] 
0B57    8B 54 34                  MOV         DX,word ptr 0x34[SI] 
0B5A    BB 03 00                  MOV         BX,0x0003 
0B5D    31 C9                     XOR         CX,CX 
0B5F    9A 00 00 00 00            CALL        __U4D 
0B64    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0B67    8B 44 32                  MOV         AX,word ptr 0x32[SI] 
0B6A    8B 54 34                  MOV         DX,word ptr 0x34[SI] 
0B6D    BB 03 00                  MOV         BX,0x0003 
0B70    31 C9                     XOR         CX,CX 
0B72    9A 00 00 00 00            CALL        __U4D 
0B77    89 D9                     MOV         CX,BX 
0B79    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0B7C    3D 00 01                  CMP         AX,0x0100 
0B7F    72 04                     JB          L$123 
0B81    30 C0                     XOR         AL,AL 
0B83    EB 80                     JMP         L$119 
0B85                          L$123:
0B85    BB 03 00                  MOV         BX,0x0003 
0B88    F7 E3                     MUL         BX 
0B8A    88 CB                     MOV         BL,CL 
0B8C    01 C3                     ADD         BX,AX 
0B8E    01 F3                     ADD         BX,SI 
0B90    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0B93    88 47 4A                  MOV         byte ptr 0x4a[BX],AL 
0B96    80 F9 02                  CMP         CL,0x02 
0B99    75 08                     JNE         L$124 
0B9B    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0B9E    40                        INC         AX 
0B9F    89 84 4A 04               MOV         word ptr 0x44a[SI],AX 
0BA3                          L$124:
0BA3    83 44 32 01               ADD         word ptr 0x32[SI],0x0001 
0BA7    83 54 34 00               ADC         word ptr 0x34[SI],0x0000 
0BAB    83 44 2E FF               ADD         word ptr 0x2e[SI],0xffff 
0BAF    83 54 30 FF               ADC         word ptr 0x30[SI],0xffff 
0BB3    E9 68 FF                  JMP         L$122 

Routine Size: 169 bytes,    Routine Base: Png_TEXT + 0B0D

0BB6                          bool far PngDecoder::ProcessTransparency( char unsigned far * far *, int unsigned far & ):
0BB6    56                        PUSH        SI 
0BB7    57                        PUSH        DI 
0BB8    55                        PUSH        BP 
0BB9    89 E5                     MOV         BP,SP 
0BBB    89 C6                     MOV         SI,AX 
0BBD    8E DA                     MOV         DS,DX 
0BBF                          L$125:
0BBF    C4 7E 0A                  LES         DI,dword ptr 0xa[BP] 
0BC2    26 83 3D 00               CMP         word ptr ES:[DI],0x0000 
0BC6    76 53                     JBE         L$126 
0BC8    8B 44 30                  MOV         AX,word ptr 0x30[SI] 
0BCB    0B 44 2E                  OR          AX,word ptr 0x2e[SI] 
0BCE    85 C0                     TEST        AX,AX 
0BD0    76 49                     JBE         L$126 
0BD2    8E C1                     MOV         ES,CX 
0BD4    26 8B 3F                  MOV         DI,word ptr ES:[BX] 
0BD7    26 8B 57 02               MOV         DX,word ptr ES:0x2[BX] 
0BDB    8E C2                     MOV         ES,DX 
0BDD    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
0BE0    8E C1                     MOV         ES,CX 
0BE2    26 89 57 02               MOV         word ptr ES:0x2[BX],DX 
0BE6    47                        INC         DI 
0BE7    26 89 3F                  MOV         word ptr ES:[BX],DI 
0BEA    C4 7E 0A                  LES         DI,dword ptr 0xa[BP] 
0BED    26 FF 0D                  DEC         word ptr ES:[DI] 
0BF0    80 7C 47 03               CMP         byte ptr 0x47[SI],0x03 
0BF4    75 28                     JNE         L$127 
0BF6    83 7C 34 00               CMP         word ptr 0x34[SI],0x0000 
0BFA    75 62                     JNE         L$129 
0BFC    81 7C 32 00 01            CMP         word ptr 0x32[SI],0x0100 
0C01    73 5B                     JAE         L$129 
0C03    8B 7C 32                  MOV         DI,word ptr 0x32[SI] 
0C06    01 F7                     ADD         DI,SI 
0C08    88 85 4A 03               MOV         byte ptr 0x34a[DI],AL 
0C0C    8B 54 32                  MOV         DX,word ptr 0x32[SI] 
0C0F    42                        INC         DX 
0C10    89 94 4C 04               MOV         word ptr 0x44c[SI],DX 
0C14    3C FF                     CMP         AL,0xff 
0C16    74 46                     JE          L$129 
0C18    E9 77 00                  JMP         L$133 
0C1B                          L$126:
0C1B    E9 8F 00                  JMP         L$135 
0C1E                          L$127:
0C1E    80 7C 47 00               CMP         byte ptr 0x47[SI],0x00 
0C22    75 1C                     JNE         L$128 
0C24    8A B4 4E 04               MOV         DH,byte ptr 0x44e[SI] 
0C28    88 C2                     MOV         DL,AL 
0C2A    89 94 4E 04               MOV         word ptr 0x44e[SI],DX 
0C2E    83 7C 34 00               CMP         word ptr 0x34[SI],0x0000 
0C32    75 2A                     JNE         L$129 
0C34    83 7C 32 01               CMP         word ptr 0x32[SI],0x0001 
0C38    75 60                     JNE         L$134 
0C3A    C6 44 3A 01               MOV         byte ptr 0x3a[SI],0x01 
0C3E    EB 52                     JMP         L$133 
0C40                          L$128:
0C40    80 7C 47 02               CMP         byte ptr 0x47[SI],0x02 
0C44    75 54                     JNE         L$134 
0C46    83 7C 34 00               CMP         word ptr 0x34[SI],0x0000 
0C4A    75 14                     JNE         L$130 
0C4C    83 7C 32 02               CMP         word ptr 0x32[SI],0x0002 
0C50    73 0E                     JAE         L$130 
0C52    8A B4 50 04               MOV         DH,byte ptr 0x450[SI] 
0C56    88 C2                     MOV         DL,AL 
0C58    89 94 50 04               MOV         word ptr 0x450[SI],DX 
0C5C    EB 24                     JMP         L$132 
0C5E                          L$129:
0C5E    EB 3A                     JMP         L$134 
0C60                          L$130:
0C60    83 7C 34 00               CMP         word ptr 0x34[SI],0x0000 
0C64    75 12                     JNE         L$131 
0C66    83 7C 32 04               CMP         word ptr 0x32[SI],0x0004 
0C6A    73 0C                     JAE         L$131 
0C6C    8A B4 52 04               MOV         DH,byte ptr 0x452[SI] 
0C70    88 C2                     MOV         DL,AL 
0C72    89 94 52 04               MOV         word ptr 0x452[SI],DX 
0C76    EB 0A                     JMP         L$132 
0C78                          L$131:
0C78    8A B4 54 04               MOV         DH,byte ptr 0x454[SI] 
0C7C    88 C2                     MOV         DL,AL 
0C7E    89 94 54 04               MOV         word ptr 0x454[SI],DX 
0C82                          L$132:
0C82    83 7C 34 00               CMP         word ptr 0x34[SI],0x0000 
0C86    75 12                     JNE         L$134 
0C88    83 7C 32 05               CMP         word ptr 0x32[SI],0x0005 
0C8C    75 0C                     JNE         L$134 
0C8E    C6 44 3A 01               MOV         byte ptr 0x3a[SI],0x01 
0C92                          L$133:
0C92    C4 7C 04                  LES         DI,dword ptr 0x4[SI] 
0C95    26 C6 45 14 01            MOV         byte ptr ES:0x14[DI],0x01 
0C9A                          L$134:
0C9A    83 44 32 01               ADD         word ptr 0x32[SI],0x0001 
0C9E    83 54 34 00               ADC         word ptr 0x34[SI],0x0000 
0CA2    83 44 2E FF               ADD         word ptr 0x2e[SI],0xffff 
0CA6    83 54 30 FF               ADC         word ptr 0x30[SI],0xffff 
0CAA    E9 12 FF                  JMP         L$125 
0CAD                          L$135:
0CAD    B0 01                     MOV         AL,0x01 
0CAF    E9 55 FE                  JMP         L$120 

Routine Size: 252 bytes,    Routine Base: Png_TEXT + 0BB6

0CB2                          bool far PngDecoder::AppendIDAT( char unsigned far *, int unsigned ):
0CB2    56                        PUSH        SI 
0CB3    57                        PUSH        DI 
0CB4    55                        PUSH        BP 
0CB5    89 E5                     MOV         BP,SP 
0CB7    83 EC 06                  SUB         SP,0x0006 
0CBA    89 C6                     MOV         SI,AX 
0CBC    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0CBF    89 5E FA                  MOV         word ptr -0x6[BP],BX 
0CC2    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0CC5    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
0CC9    74 53                     JE          L$138 
0CCB    8E DA                     MOV         DS,DX 
0CCD    8B 84 5A 04               MOV         AX,word ptr 0x45a[SI] 
0CD1    31 D2                     XOR         DX,DX 
0CD3    31 C9                     XOR         CX,CX 
0CD5    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0CD8    01 C7                     ADD         DI,AX 
0CDA    11 D1                     ADC         CX,DX 
0CDC    75 17                     JNE         L$136 
0CDE    85 C9                     TEST        CX,CX 
0CE0    75 13                     JNE         L$136 
0CE2    83 FF FB                  CMP         DI,0xfffb 
0CE5    77 0E                     JA          L$136 
0CE7    89 FB                     MOV         BX,DI 
0CE9    89 F0                     MOV         AX,SI 
0CEB    8C DA                     MOV         DX,DS 
0CED    0E                        PUSH        CS 
0CEE    E8 00 00                  CALL        bool far PngDecoder::EnsureCompressedCapacity( long unsigned ) 
0CF1    84 C0                     TEST        AL,AL 
0CF3    75 05                     JNE         L$137 
0CF5                          L$136:
0CF5    30 C0                     XOR         AL,AL 
0CF7    E9 03 F9                  JMP         L$67 
0CFA                          L$137:
0CFA    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0CFD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D00    8B 84 56 04               MOV         AX,word ptr 0x456[SI] 
0D04    8B 94 58 04               MOV         DX,word ptr 0x458[SI] 
0D08    03 84 5A 04               ADD         AX,word ptr 0x45a[SI] 
0D0C    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0D0F    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0D12    9A 00 00 00 00            CALL        memcpy_ 
0D17    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D1A    89 BC 5A 04               MOV         word ptr 0x45a[SI],DI 
0D1E                          L$138:
0D1E    B0 01                     MOV         AL,0x01 
0D20    E9 DA F8                  JMP         L$67 

Routine Size: 113 bytes,    Routine Base: Png_TEXT + 0CB2

0D23                          bool far PngDecoder::EnsureCompressedCapacity( long unsigned ):
0D23    56                        PUSH        SI 
0D24    57                        PUSH        DI 
0D25    55                        PUSH        BP 
0D26    89 E5                     MOV         BP,SP 
0D28    50                        PUSH        AX 
0D29    89 C7                     MOV         DI,AX 
0D2B    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0D2E    89 C8                     MOV         AX,CX 
0D30    85 C9                     TEST        CX,CX 
0D32    74 05                     JE          L$139 
0D34    30 C8                     XOR         AL,CL 
0D36    E9 7A 00                  JMP         L$153 
0D39                          L$139:
0D39    8E DA                     MOV         DS,DX 
0D3B    8B 95 5C 04               MOV         DX,word ptr 0x45c[DI] 
0D3F    85 C9                     TEST        CX,CX 
0D41    75 04                     JNE         L$140 
0D43    39 D3                     CMP         BX,DX 
0D45    76 3E                     JBE         L$149 
0D47                          L$140:
0D47    85 D2                     TEST        DX,DX 
0D49    75 03                     JNE         L$141 
0D4B    BA 00 04                  MOV         DX,0x0400 
0D4E                          L$141:
0D4E    89 D6                     MOV         SI,DX 
0D50    31 C9                     XOR         CX,CX 
0D52                          L$142:
0D52    39 C1                     CMP         CX,AX 
0D54    72 06                     JB          L$143 
0D56    75 16                     JNE         L$145 
0D58    39 DE                     CMP         SI,BX 
0D5A    73 12                     JAE         L$145 
0D5C                          L$143:
0D5C    D1 E6                     SHL         SI,0x01 
0D5E    D1 D1                     RCL         CX,0x01 
0D60    85 C9                     TEST        CX,CX 
0D62    75 05                     JNE         L$144 
0D64    83 FE FB                  CMP         SI,0xfffb 
0D67    76 E9                     JBE         L$142 
0D69                          L$144:
0D69    BE FB FF                  MOV         SI,0xfffb 
0D6C    EB 07                     JMP         L$146 
0D6E                          L$145:
0D6E    85 C9                     TEST        CX,CX 
0D70    74 05                     JE          L$147 
0D72    BE FF FF                  MOV         SI,0xffff 
0D75                          L$146:
0D75    31 C9                     XOR         CX,CX 
0D77                          L$147:
0D77    39 C1                     CMP         CX,AX 
0D79    72 06                     JB          L$148 
0D7B    75 0A                     JNE         L$150 
0D7D    39 DE                     CMP         SI,BX 
0D7F    73 06                     JAE         L$150 
0D81                          L$148:
0D81    30 C0                     XOR         AL,AL 
0D83    EB 2E                     JMP         L$153 
0D85                          L$149:
0D85    EB 2A                     JMP         L$152 
0D87                          L$150:
0D87    8D 5C 04                  LEA         BX,0x4[SI] 
0D8A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D8D    8B 85 56 04               MOV         AX,word ptr 0x456[DI] 
0D91    8B 95 58 04               MOV         DX,word ptr 0x458[DI] 
0D95    9A 00 00 00 00            CALL        realloc_ 
0D9A    85 D2                     TEST        DX,DX 
0D9C    75 04                     JNE         L$151 
0D9E    85 C0                     TEST        AX,AX 
0DA0    74 DF                     JE          L$148 
0DA2                          L$151:
0DA2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0DA5    89 85 56 04               MOV         word ptr 0x456[DI],AX 
0DA9    89 95 58 04               MOV         word ptr 0x458[DI],DX 
0DAD    89 B5 5C 04               MOV         word ptr 0x45c[DI],SI 
0DB1                          L$152:
0DB1    B0 01                     MOV         AL,0x01 
0DB3                          L$153:
0DB3    89 EC                     MOV         SP,BP 
0DB5    5D                        POP         BP 
0DB6    5F                        POP         DI 
0DB7    5E                        POP         SI 
0DB8    CB                        RETF        

Routine Size: 150 bytes,    Routine Base: Png_TEXT + 0D23

0DB9                          bool far PngDecoder::DecodeImage():
0DB9    53                        PUSH        BX 
0DBA    51                        PUSH        CX 
0DBB    56                        PUSH        SI 
0DBC    57                        PUSH        DI 
0DBD    55                        PUSH        BP 
0DBE    89 E5                     MOV         BP,SP 
0DC0    83 EC 12                  SUB         SP,0x0012 
0DC3    89 C6                     MOV         SI,AX 
0DC5    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0DC8    8E DA                     MOV         DS,DX 
0DCA    80 7C 38 00               CMP         byte ptr 0x38[SI],0x00 
0DCE    74 05                     JE          L$155 
0DD0                          L$154:
0DD0    B0 01                     MOV         AL,0x01 
0DD2    E9 A7 FA                  JMP         L$97 
0DD5                          L$155:
0DD5    9A 00 00 00 00            CALL        clock_ 
0DDA    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0DDD    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0DE0    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0DE3    80 7C 39 00               CMP         byte ptr 0x39[SI],0x00 
0DE7    74 14                     JE          L$156 
0DE9    83 BC 5A 04 04            CMP         word ptr 0x45a[SI],0x0004 
0DEE    72 0D                     JB          L$156 
0DF0    80 7C 47 03               CMP         byte ptr 0x47[SI],0x03 
0DF4    75 6F                     JNE         L$160 
0DF6    83 BC 4A 04 00            CMP         word ptr 0x44a[SI],0x0000 
0DFB    75 68                     JNE         L$160 
0DFD                          L$156:
0DFD    9A 00 00 00 00            CALL        clock_ 
0E02    2B 46 FA                  SUB         AX,word ptr -0x6[BP] 
0E05    1B 56 FC                  SBB         DX,word ptr -0x4[BP] 
0E08    36 8A 1E 01 00            MOV         BL,byte ptr SS:AppConfig far App::config+0x1 
0E0D    D0 EB                     SHR         BL,0x01 
0E0F    D0 EB                     SHR         BL,0x01 
0E11    80 E3 01                  AND         BL,0x01 
0E14    75 03                     JNE         L$158 
0E16                          L$157:
0E16    E9 8E FA                  JMP         L$100 
0E19                          L$158:
0E19    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E1C    FF B4 4A 04               PUSH        word ptr 0x44a[SI] 
0E20    8A 5C 2C                  MOV         BL,byte ptr 0x2c[SI] 
0E23    30 FF                     XOR         BH,BH 
0E25    53                        PUSH        BX 
0E26    8A 5C 46                  MOV         BL,byte ptr 0x46[SI] 
0E29    53                        PUSH        BX 
0E2A    8A 5C 47                  MOV         BL,byte ptr 0x47[SI] 
0E2D    53                        PUSH        BX 
0E2E    8A 5C 39                  MOV         BL,byte ptr 0x39[SI] 
0E31    53                        PUSH        BX 
0E32    52                        PUSH        DX 
0E33    50                        PUSH        AX 
0E34    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E37    FF 74 02                  PUSH        word ptr 0x2[SI] 
0E3A    8B 94 5A 04               MOV         DX,word ptr 0x45a[SI] 
0E3E    31 C0                     XOR         AX,AX 
0E40    50                        PUSH        AX 
0E41    52                        PUSH        DX 
0E42    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
0E45    FF 77 02                  PUSH        word ptr 0x2[BX] 
0E48    FF 37                     PUSH        word ptr [BX] 
0E4A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E4D    FF 74 3E                  PUSH        word ptr 0x3e[SI] 
0E50    FF 74 3C                  PUSH        word ptr 0x3c[SI] 
0E53    B8 00 00                  MOV         AX,Png_DATA2 
0E56    50                        PUSH        AX 
0E57    B8 8B 02                  MOV         AX,offset L$361 
0E5A                          L$159:
0E5A    50                        PUSH        AX 
0E5B    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
0E60    83 C4 20                  ADD         SP,0x0020 
0E63    EB B1                     JMP         L$157 
0E65                          L$160:
0E65    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E68    8B 44 44                  MOV         AX,word ptr 0x44[SI] 
0E6B    0B 44 42                  OR          AX,word ptr 0x42[SI] 
0E6E    74 06                     JE          L$161 
0E70    83 7C 44 00               CMP         word ptr 0x44[SI],0x0000 
0E74    74 5A                     JE          L$162 
0E76                          L$161:
0E76    9A 00 00 00 00            CALL        clock_ 
0E7B    2B 46 FA                  SUB         AX,word ptr -0x6[BP] 
0E7E    1B 56 FC                  SBB         DX,word ptr -0x4[BP] 
0E81    36 8A 1E 01 00            MOV         BL,byte ptr SS:AppConfig far App::config+0x1 
0E86    D0 EB                     SHR         BL,0x01 
0E88    D0 EB                     SHR         BL,0x01 
0E8A    80 E3 01                  AND         BL,0x01 
0E8D    74 87                     JE          L$157 
0E8F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E92    8A 5C 2C                  MOV         BL,byte ptr 0x2c[SI] 
0E95    30 FF                     XOR         BH,BH 
0E97    53                        PUSH        BX 
0E98    8A 5C 46                  MOV         BL,byte ptr 0x46[SI] 
0E9B    53                        PUSH        BX 
0E9C    8A 5C 47                  MOV         BL,byte ptr 0x47[SI] 
0E9F    53                        PUSH        BX 
0EA0    52                        PUSH        DX 
0EA1    50                        PUSH        AX 
0EA2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0EA5    FF 74 02                  PUSH        word ptr 0x2[SI] 
0EA8    FF 74 44                  PUSH        word ptr 0x44[SI] 
0EAB    FF 74 42                  PUSH        word ptr 0x42[SI] 
0EAE    8B 94 5A 04               MOV         DX,word ptr 0x45a[SI] 
0EB2    31 C0                     XOR         AX,AX 
0EB4    50                        PUSH        AX 
0EB5    52                        PUSH        DX 
0EB6    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
0EB9    FF 77 02                  PUSH        word ptr 0x2[BX] 
0EBC    FF 37                     PUSH        word ptr [BX] 
0EBE    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0EC1    FF 74 3E                  PUSH        word ptr 0x3e[SI] 
0EC4    FF 74 3C                  PUSH        word ptr 0x3c[SI] 
0EC7    B8 00 00                  MOV         AX,Png_DATA2 
0ECA    50                        PUSH        AX 
0ECB    B8 A3 03                  MOV         AX,offset L$362 
0ECE    EB 8A                     JMP         L$159 
0ED0                          L$162:
0ED0    8B 44 42                  MOV         AX,word ptr 0x42[SI] 
0ED3    9A 00 00 00 00            CALL        malloc_ 
0ED8    89 C7                     MOV         DI,AX 
0EDA    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0EDD    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0EE0    89 56 F6                  MOV         word ptr -0xa[BP],DX 
0EE3    85 D2                     TEST        DX,DX 
0EE5    75 62                     JNE         L$164 
0EE7    85 C0                     TEST        AX,AX 
0EE9    75 5E                     JNE         L$164 
0EEB    9A 00 00 00 00            CALL        clock_ 
0EF0    2B 46 FA                  SUB         AX,word ptr -0x6[BP] 
0EF3    1B 56 FC                  SBB         DX,word ptr -0x4[BP] 
0EF6    36 8A 1E 01 00            MOV         BL,byte ptr SS:AppConfig far App::config+0x1 
0EFB    D0 EB                     SHR         BL,0x01 
0EFD    D0 EB                     SHR         BL,0x01 
0EFF    80 E3 01                  AND         BL,0x01 
0F02    75 03                     JNE         L$163 
0F04    E9 A0 F9                  JMP         L$100 
0F07                          L$163:
0F07    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0F0A    8A 5C 2C                  MOV         BL,byte ptr 0x2c[SI] 
0F0D    30 FF                     XOR         BH,BH 
0F0F    53                        PUSH        BX 
0F10    8A 5C 46                  MOV         BL,byte ptr 0x46[SI] 
0F13    53                        PUSH        BX 
0F14    8A 5C 47                  MOV         BL,byte ptr 0x47[SI] 
0F17    53                        PUSH        BX 
0F18    52                        PUSH        DX 
0F19    50                        PUSH        AX 
0F1A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0F1D    FF 74 02                  PUSH        word ptr 0x2[SI] 
0F20    FF 74 44                  PUSH        word ptr 0x44[SI] 
0F23    FF 74 42                  PUSH        word ptr 0x42[SI] 
0F26    8B 94 5A 04               MOV         DX,word ptr 0x45a[SI] 
0F2A    31 C0                     XOR         AX,AX 
0F2C    50                        PUSH        AX 
0F2D    52                        PUSH        DX 
0F2E    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
0F31    FF 77 02                  PUSH        word ptr 0x2[BX] 
0F34    FF 37                     PUSH        word ptr [BX] 
0F36    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0F39    FF 74 3E                  PUSH        word ptr 0x3e[SI] 
0F3C    FF 74 3C                  PUSH        word ptr 0x3c[SI] 
0F3F    B8 00 00                  MOV         AX,Png_DATA2 
0F42    50                        PUSH        AX 
0F43    B8 AF 04                  MOV         AX,offset L$363 
0F46    E9 11 FF                  JMP         L$159 
0F49                          L$164:
0F49    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0F4C    8B 84 56 04               MOV         AX,word ptr 0x456[SI] 
0F50    8B 94 58 04               MOV         DX,word ptr 0x458[SI] 
0F54    03 84 5A 04               ADD         AX,word ptr 0x45a[SI] 
0F58    B9 04 00                  MOV         CX,0x0004 
0F5B    31 DB                     XOR         BX,BX 
0F5D    9A 00 00 00 00            CALL        memset_ 
0F62    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0F65    FF 74 42                  PUSH        word ptr 0x42[SI] 
0F68    FF 76 F8                  PUSH        word ptr -0x8[BP] 
0F6B    57                        PUSH        DI 
0F6C    8B 9C 5A 04               MOV         BX,word ptr 0x45a[SI] 
0F70    8B 84 56 04               MOV         AX,word ptr 0x456[SI] 
0F74    8B 94 58 04               MOV         DX,word ptr 0x458[SI] 
0F78    9A 00 00 00 00            CALL        inflate_zlib_ 
0F7D    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0F80    89 56 F4                  MOV         word ptr -0xc[BP],DX 
0F83    85 D2                     TEST        DX,DX 
0F85    7C 0D                     JL          L$165 
0F87    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0F8A    3B 54 44                  CMP         DX,word ptr 0x44[SI] 
0F8D    75 05                     JNE         L$165 
0F8F    3B 44 42                  CMP         AX,word ptr 0x42[SI] 
0F92    74 75                     JE          L$167 
0F94                          L$165:
0F94    9A 00 00 00 00            CALL        clock_ 
0F99    2B 46 FA                  SUB         AX,word ptr -0x6[BP] 
0F9C    1B 56 FC                  SBB         DX,word ptr -0x4[BP] 
0F9F    36 8A 1E 01 00            MOV         BL,byte ptr SS:AppConfig far App::config+0x1 
0FA4    D0 EB                     SHR         BL,0x01 
0FA6    D0 EB                     SHR         BL,0x01 
0FA8    80 E3 01                  AND         BL,0x01 
0FAB    74 4E                     JE          L$166 
0FAD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0FB0    8A 5C 2C                  MOV         BL,byte ptr 0x2c[SI] 
0FB3    30 FF                     XOR         BH,BH 
0FB5    53                        PUSH        BX 
0FB6    8A 5C 46                  MOV         BL,byte ptr 0x46[SI] 
0FB9    53                        PUSH        BX 
0FBA    8A 5C 47                  MOV         BL,byte ptr 0x47[SI] 
0FBD    53                        PUSH        BX 
0FBE    52                        PUSH        DX 
0FBF    50                        PUSH        AX 
0FC0    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0FC3    FF 74 02                  PUSH        word ptr 0x2[SI] 
0FC6    FF 74 44                  PUSH        word ptr 0x44[SI] 
0FC9    FF 74 42                  PUSH        word ptr 0x42[SI] 
0FCC    8B 94 5A 04               MOV         DX,word ptr 0x45a[SI] 
0FD0    31 C0                     XOR         AX,AX 
0FD2    50                        PUSH        AX 
0FD3    52                        PUSH        DX 
0FD4    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
0FD7    FF 77 02                  PUSH        word ptr 0x2[BX] 
0FDA    FF 37                     PUSH        word ptr [BX] 
0FDC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0FDF    FF 74 3E                  PUSH        word ptr 0x3e[SI] 
0FE2    FF 74 3C                  PUSH        word ptr 0x3c[SI] 
0FE5    FF 76 F4                  PUSH        word ptr -0xc[BP] 
0FE8    FF 76 F2                  PUSH        word ptr -0xe[BP] 
0FEB    B8 00 00                  MOV         AX,Png_DATA2 
0FEE    50                        PUSH        AX 
0FEF    B8 BE 05                  MOV         AX,offset L$364 
0FF2    50                        PUSH        AX 
0FF3    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
0FF8    83 C4 24                  ADD         SP,0x0024 
0FFB                          L$166:
0FFB    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
0FFE    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1001    9A 00 00 00 00            CALL        free_ 
1006    E9 9E F8                  JMP         L$100 
1009                          L$167:
1009    89 FB                     MOV         BX,DI 
100B    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
100E    89 F0                     MOV         AX,SI 
1010    8C DA                     MOV         DX,DS 
1012    0E                        PUSH        CS 
1013    E8 00 00                  CALL        bool far PngDecoder::UnfilterScanlines( char unsigned far * ) 
1016    84 C0                     TEST        AL,AL 
1018    74 04                     JE          L$168 
101A    B3 01                     MOV         BL,0x01 
101C    EB 02                     JMP         L$169 
101E                          L$168:
101E    30 DB                     XOR         BL,BL 
1020                          L$169:
1020    88 D9                     MOV         CL,BL 
1022    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1025    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1028    9A 00 00 00 00            CALL        free_ 
102D    9A 00 00 00 00            CALL        clock_ 
1032    2B 46 FA                  SUB         AX,word ptr -0x6[BP] 
1035    1B 56 FC                  SBB         DX,word ptr -0x4[BP] 
1038    84 DB                     TEST        BL,BL 
103A    74 02                     JE          L$170 
103C    B3 01                     MOV         BL,0x01 
103E                          L$170:
103E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1041    88 5C 38                  MOV         byte ptr 0x38[SI],BL 
1044    36 8A 1E 01 00            MOV         BL,byte ptr SS:AppConfig far App::config+0x1 
1049    D0 EB                     SHR         BL,0x01 
104B    D0 EB                     SHR         BL,0x01 
104D    80 E3 01                  AND         BL,0x01 
1050    84 C9                     TEST        CL,CL 
1052    75 03                     JNE         L$171 
1054    E9 89 00                  JMP         L$173 
1057                          L$171:
1057    84 DB                     TEST        BL,BL 
1059    75 03                     JNE         L$172 
105B    E9 CB 00                  JMP         L$174 
105E                          L$172:
105E    8A 5C 3A                  MOV         BL,byte ptr 0x3a[SI] 
1061    30 FF                     XOR         BH,BH 
1063    53                        PUSH        BX 
1064    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
1067    8A 6F 14                  MOV         CH,byte ptr 0x14[BX] 
106A    88 6E F0                  MOV         byte ptr -0x10[BP],CH 
106D    C6 46 F1 00               MOV         byte ptr -0xf[BP],0x00 
1071    FF 76 F0                  PUSH        word ptr -0x10[BP] 
1074    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
1077    26 8A 6C 2C               MOV         CH,byte ptr ES:0x2c[SI] 
107B    88 6E F0                  MOV         byte ptr -0x10[BP],CH 
107E    C6 46 F1 00               MOV         byte ptr -0xf[BP],0x00 
1082    FF 76 F0                  PUSH        word ptr -0x10[BP] 
1085    26 8A 6C 46               MOV         CH,byte ptr ES:0x46[SI] 
1089    88 6E F0                  MOV         byte ptr -0x10[BP],CH 
108C    C6 46 F1 00               MOV         byte ptr -0xf[BP],0x00 
1090    FF 76 F0                  PUSH        word ptr -0x10[BP] 
1093    26 8A 6C 47               MOV         CH,byte ptr ES:0x47[SI] 
1097    88 6E F0                  MOV         byte ptr -0x10[BP],CH 
109A    C6 46 F1 00               MOV         byte ptr -0xf[BP],0x00 
109E    FF 76 F0                  PUSH        word ptr -0x10[BP] 
10A1    8A 5F 06                  MOV         BL,byte ptr 0x6[BX] 
10A4    30 FF                     XOR         BH,BH 
10A6    53                        PUSH        BX 
10A7    52                        PUSH        DX 
10A8    50                        PUSH        AX 
10A9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
10AC    FF 74 02                  PUSH        word ptr 0x2[SI] 
10AF    FF 74 44                  PUSH        word ptr 0x44[SI] 
10B2    FF 74 42                  PUSH        word ptr 0x42[SI] 
10B5    8B 84 5A 04               MOV         AX,word ptr 0x45a[SI] 
10B9    31 D2                     XOR         DX,DX 
10BB    52                        PUSH        DX 
10BC    50                        PUSH        AX 
10BD    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
10C0    FF 77 02                  PUSH        word ptr 0x2[BX] 
10C3    FF 37                     PUSH        word ptr [BX] 
10C5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
10C8    FF 74 3E                  PUSH        word ptr 0x3e[SI] 
10CB    FF 74 3C                  PUSH        word ptr 0x3c[SI] 
10CE    B8 00 00                  MOV         AX,Png_DATA2 
10D1    50                        PUSH        AX 
10D2    B8 D4 06                  MOV         AX,offset L$365 
10D5    50                        PUSH        AX 
10D6    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
10DB    83 C4 26                  ADD         SP,0x0026 
10DE    EB 49                     JMP         L$174 
10E0                          L$173:
10E0    84 DB                     TEST        BL,BL 
10E2    74 45                     JE          L$174 
10E4    8A 5C 2C                  MOV         BL,byte ptr 0x2c[SI] 
10E7    30 FF                     XOR         BH,BH 
10E9    53                        PUSH        BX 
10EA    8A 5C 46                  MOV         BL,byte ptr 0x46[SI] 
10ED    53                        PUSH        BX 
10EE    8A 5C 47                  MOV         BL,byte ptr 0x47[SI] 
10F1    53                        PUSH        BX 
10F2    52                        PUSH        DX 
10F3    50                        PUSH        AX 
10F4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
10F7    FF 74 02                  PUSH        word ptr 0x2[SI] 
10FA    FF 74 44                  PUSH        word ptr 0x44[SI] 
10FD    FF 74 42                  PUSH        word ptr 0x42[SI] 
1100    8B 94 5A 04               MOV         DX,word ptr 0x45a[SI] 
1104    31 C0                     XOR         AX,AX 
1106    50                        PUSH        AX 
1107    52                        PUSH        DX 
1108    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
110B    FF 77 02                  PUSH        word ptr 0x2[BX] 
110E    FF 37                     PUSH        word ptr [BX] 
1110    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1113    FF 74 3E                  PUSH        word ptr 0x3e[SI] 
1116    FF 74 3C                  PUSH        word ptr 0x3c[SI] 
1119    B8 00 00                  MOV         AX,Png_DATA2 
111C    50                        PUSH        AX 
111D    B8 E0 07                  MOV         AX,offset L$366 
1120    50                        PUSH        AX 
1121    9A 00 00 00 00            CALL        void far App::LogNetworkStats( char const far *, ... ) 
1126    83 C4 20                  ADD         SP,0x0020 
1129                          L$174:
1129    84 C9                     TEST        CL,CL 
112B    75 03                     JNE         L$175 
112D    E9 77 F7                  JMP         L$100 
1130                          L$175:
1130    E9 9D FC                  JMP         L$154 

Routine Size: 890 bytes,    Routine Base: Png_TEXT + 0DB9

1133                          bool far PngDecoder::UnfilterScanlines( char unsigned far * ):
1133    56                        PUSH        SI 
1134    57                        PUSH        DI 
1135    55                        PUSH        BP 
1136    89 E5                     MOV         BP,SP 
1138    83 EC 14                  SUB         SP,0x0014 
113B    89 C6                     MOV         SI,AX 
113D    89 56 EC                  MOV         word ptr -0x14[BP],DX 
1140    89 DF                     MOV         DI,BX 
1142    89 4E F4                  MOV         word ptr -0xc[BP],CX 
1145    8E DA                     MOV         DS,DX 
1147    8B 44 40                  MOV         AX,word ptr 0x40[SI] 
114A    9A 00 00 00 00            CALL        malloc_ 
114F    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
1152    89 84 5E 04               MOV         word ptr 0x45e[SI],AX 
1156    89 94 60 04               MOV         word ptr 0x460[SI],DX 
115A    8B 44 40                  MOV         AX,word ptr 0x40[SI] 
115D    9A 00 00 00 00            CALL        malloc_ 
1162    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
1165    89 84 62 04               MOV         word ptr 0x462[SI],AX 
1169    89 94 64 04               MOV         word ptr 0x464[SI],DX 
116D    8B 94 5E 04               MOV         DX,word ptr 0x45e[SI] 
1171    8B 84 60 04               MOV         AX,word ptr 0x460[SI] 
1175    85 C0                     TEST        AX,AX 
1177    75 04                     JNE         L$176 
1179    85 D2                     TEST        DX,DX 
117B    74 10                     JE          L$177 
117D                          L$176:
117D    8B 94 62 04               MOV         DX,word ptr 0x462[SI] 
1181    8B 84 64 04               MOV         AX,word ptr 0x464[SI] 
1185    85 C0                     TEST        AX,AX 
1187    75 09                     JNE         L$178 
1189    85 D2                     TEST        DX,DX 
118B    75 05                     JNE         L$178 
118D                          L$177:
118D    30 C0                     XOR         AL,AL 
118F    E9 21 FC                  JMP         L$153 
1192                          L$178:
1192    8B 4C 40                  MOV         CX,word ptr 0x40[SI] 
1195    89 D0                     MOV         AX,DX 
1197    8B 94 64 04               MOV         DX,word ptr 0x464[SI] 
119B    31 DB                     XOR         BX,BX 
119D    9A 00 00 00 00            CALL        memset_ 
11A2    C7 46 F6 00 00            MOV         word ptr -0xa[BP],0x0000 
11A7    E9 19 02                  JMP         L$199 
11AA                          L$179:
11AA    8A 54 49                  MOV         DL,byte ptr 0x49[SI] 
11AD    30 F6                     XOR         DH,DH 
11AF    89 D0                     MOV         AX,DX 
11B1    3B 54 40                  CMP         DX,word ptr 0x40[SI] 
11B4    76 03                     JBE         L$180 
11B6    8B 44 40                  MOV         AX,word ptr 0x40[SI] 
11B9                          L$180:
11B9    89 C1                     MOV         CX,AX 
11BB    EB 27                     JMP         L$182 
11BD                          L$181:
11BD    89 CA                     MOV         DX,CX 
11BF    29 C2                     SUB         DX,AX 
11C1    89 56 EE                  MOV         word ptr -0x12[BP],DX 
11C4    C5 94 5E 04               LDS         DX,dword ptr 0x45e[SI] 
11C8    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
11CB    01 D3                     ADD         BX,DX 
11CD    89 5E F0                  MOV         word ptr -0x10[BP],BX 
11D0    01 CA                     ADD         DX,CX 
11D2    89 56 EE                  MOV         word ptr -0x12[BP],DX 
11D5    89 D3                     MOV         BX,DX 
11D7    8A 17                     MOV         DL,byte ptr [BX] 
11D9    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
11DC    02 17                     ADD         DL,byte ptr [BX] 
11DE    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
11E1    88 17                     MOV         byte ptr [BX],DL 
11E3    41                        INC         CX 
11E4                          L$182:
11E4    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
11E7    3B 4C 40                  CMP         CX,word ptr 0x40[SI] 
11EA    72 D1                     JB          L$181 
11EC    E9 98 01                  JMP         L$198 
11EF                          L$183:
11EF    31 C9                     XOR         CX,CX 
11F1    EB 22                     JMP         L$185 
11F3                          L$184:
11F3    C5 84 5E 04               LDS         AX,dword ptr 0x45e[SI] 
11F7    01 C8                     ADD         AX,CX 
11F9    89 46 EE                  MOV         word ptr -0x12[BP],AX 
11FC    8E 46 EC                  MOV         ES,word ptr -0x14[BP] 
11FF    26 C4 94 62 04            LES         DX,dword ptr ES:0x462[SI] 
1204    01 CA                     ADD         DX,CX 
1206    89 C3                     MOV         BX,AX 
1208    8A 07                     MOV         AL,byte ptr [BX] 
120A    89 D3                     MOV         BX,DX 
120C    26 02 07                  ADD         AL,byte ptr ES:[BX] 
120F    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
1212    88 07                     MOV         byte ptr [BX],AL 
1214    41                        INC         CX 
1215                          L$185:
1215    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
1218    3B 4C 40                  CMP         CX,word ptr 0x40[SI] 
121B    72 D6                     JB          L$184 
121D    E9 67 01                  JMP         L$198 
1220                          L$186:
1220    8A 54 49                  MOV         DL,byte ptr 0x49[SI] 
1223    30 F6                     XOR         DH,DH 
1225    89 D0                     MOV         AX,DX 
1227    3B 54 40                  CMP         DX,word ptr 0x40[SI] 
122A    76 03                     JBE         L$187 
122C    8B 44 40                  MOV         AX,word ptr 0x40[SI] 
122F                          L$187:
122F    31 C9                     XOR         CX,CX 
1231    EB 2D                     JMP         L$189 
1233                          L$188:
1233    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
1236    C5 9C 62 04               LDS         BX,dword ptr 0x462[SI] 
123A    01 CB                     ADD         BX,CX 
123C    8A 1F                     MOV         BL,byte ptr [BX] 
123E    30 FF                     XOR         BH,BH 
1240    D1 FB                     SAR         BX,0x01 
1242    89 5E F0                  MOV         word ptr -0x10[BP],BX 
1245    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
1248    C5 9C 5E 04               LDS         BX,dword ptr 0x45e[SI] 
124C    01 CB                     ADD         BX,CX 
124E    8A 17                     MOV         DL,byte ptr [BX] 
1250    88 56 EE                  MOV         byte ptr -0x12[BP],DL 
1253    C6 46 EF 00               MOV         byte ptr -0x11[BP],0x00 
1257    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
125A    03 56 F0                  ADD         DX,word ptr -0x10[BP] 
125D    88 17                     MOV         byte ptr [BX],DL 
125F    41                        INC         CX 
1260                          L$189:
1260    39 C1                     CMP         CX,AX 
1262    72 CF                     JB          L$188 
1264    89 C1                     MOV         CX,AX 
1266    EB 5B                     JMP         L$191 
1268                          L$190:
1268    89 CB                     MOV         BX,CX 
126A    29 C3                     SUB         BX,AX 
126C    8B 94 5E 04               MOV         DX,word ptr 0x45e[SI] 
1270    89 56 EE                  MOV         word ptr -0x12[BP],DX 
1273    8E 9C 60 04               MOV         DS,word ptr 0x460[SI] 
1277    01 D3                     ADD         BX,DX 
1279    8A 17                     MOV         DL,byte ptr [BX] 
127B    8E 46 EC                  MOV         ES,word ptr -0x14[BP] 
127E    26 8B 9C 62 04            MOV         BX,word ptr ES:0x462[SI] 
1283    26 8E 84 64 04            MOV         ES,word ptr ES:0x464[SI] 
1288    01 CB                     ADD         BX,CX 
128A    26 8A 37                  MOV         DH,byte ptr ES:[BX] 
128D    88 76 FE                  MOV         byte ptr -0x2[BP],DH 
1290    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
1293    01 CB                     ADD         BX,CX 
1295    8A 37                     MOV         DH,byte ptr [BX] 
1297    88 76 EE                  MOV         byte ptr -0x12[BP],DH 
129A    C6 46 EF 00               MOV         byte ptr -0x11[BP],0x00 
129E    88 56 F0                  MOV         byte ptr -0x10[BP],DL 
12A1    C6 46 F1 00               MOV         byte ptr -0xf[BP],0x00 
12A5    8A 56 FE                  MOV         DL,byte ptr -0x2[BP] 
12A8    88 56 F2                  MOV         byte ptr -0xe[BP],DL 
12AB    C6 46 F3 00               MOV         byte ptr -0xd[BP],0x00 
12AF    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
12B2    03 56 F2                  ADD         DX,word ptr -0xe[BP] 
12B5    D1 FA                     SAR         DX,0x01 
12B7    89 56 F0                  MOV         word ptr -0x10[BP],DX 
12BA    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
12BD    03 56 F0                  ADD         DX,word ptr -0x10[BP] 
12C0    88 17                     MOV         byte ptr [BX],DL 
12C2    41                        INC         CX 
12C3                          L$191:
12C3    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
12C6    3B 4C 40                  CMP         CX,word ptr 0x40[SI] 
12C9    72 9D                     JB          L$190 
12CB    E9 B9 00                  JMP         L$198 
12CE                          L$192:
12CE    8A 44 49                  MOV         AL,byte ptr 0x49[SI] 
12D1    30 E4                     XOR         AH,AH 
12D3    89 46 F8                  MOV         word ptr -0x8[BP],AX 
12D6    3B 44 40                  CMP         AX,word ptr 0x40[SI] 
12D9    76 06                     JBE         L$193 
12DB    8B 44 40                  MOV         AX,word ptr 0x40[SI] 
12DE    89 46 F8                  MOV         word ptr -0x8[BP],AX 
12E1                          L$193:
12E1    31 C9                     XOR         CX,CX 
12E3    EB 25                     JMP         L$195 
12E5                          L$194:
12E5    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
12E8    C5 84 5E 04               LDS         AX,dword ptr 0x45e[SI] 
12EC    01 C8                     ADD         AX,CX 
12EE    89 46 EE                  MOV         word ptr -0x12[BP],AX 
12F1    8E 46 EC                  MOV         ES,word ptr -0x14[BP] 
12F4    26 C4 94 62 04            LES         DX,dword ptr ES:0x462[SI] 
12F9    01 CA                     ADD         DX,CX 
12FB    89 C3                     MOV         BX,AX 
12FD    8A 07                     MOV         AL,byte ptr [BX] 
12FF    89 D3                     MOV         BX,DX 
1301    26 02 07                  ADD         AL,byte ptr ES:[BX] 
1304    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
1307    88 07                     MOV         byte ptr [BX],AL 
1309    41                        INC         CX 
130A                          L$195:
130A    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
130D    39 C1                     CMP         CX,AX 
130F    72 D4                     JB          L$194 
1311    89 C1                     MOV         CX,AX 
1313    EB 6A                     JMP         L$197 
1315                          L$196:
1315    89 C8                     MOV         AX,CX 
1317    2B 46 F8                  SUB         AX,word ptr -0x8[BP] 
131A    89 46 F0                  MOV         word ptr -0x10[BP],AX 
131D    C5 84 5E 04               LDS         AX,dword ptr 0x45e[SI] 
1321    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
1324    01 C3                     ADD         BX,AX 
1326    8A 17                     MOV         DL,byte ptr [BX] 
1328    88 56 FA                  MOV         byte ptr -0x6[BP],DL 
132B    8E 46 EC                  MOV         ES,word ptr -0x14[BP] 
132E    26 8B 94 62 04            MOV         DX,word ptr ES:0x462[SI] 
1333    89 56 EE                  MOV         word ptr -0x12[BP],DX 
1336    26 8B 94 64 04            MOV         DX,word ptr ES:0x464[SI] 
133B    8E C2                     MOV         ES,DX 
133D    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
1340    01 CB                     ADD         BX,CX 
1342    26 8A 17                  MOV         DL,byte ptr ES:[BX] 
1345    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
1348    03 5E F0                  ADD         BX,word ptr -0x10[BP] 
134B    26 8A 1F                  MOV         BL,byte ptr ES:[BX] 
134E    8C 5E EE                  MOV         word ptr -0x12[BP],DS 
1351    01 C8                     ADD         AX,CX 
1353    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1356    30 FF                     XOR         BH,BH 
1358    30 F6                     XOR         DH,DH 
135A    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
135D    88 46 F2                  MOV         byte ptr -0xe[BP],AL 
1360    88 7E F3                  MOV         byte ptr -0xd[BP],BH 
1363    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1366    E8 00 00                  CALL        char unsigned far PngPaethPredictor( char unsigned, char unsigned, char unsigned ) 
1369    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
136C    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
136F    8A 17                     MOV         DL,byte ptr [BX] 
1371    00 C2                     ADD         DL,AL 
1373    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
1376    C5 9C 5E 04               LDS         BX,dword ptr 0x45e[SI] 
137A    01 CB                     ADD         BX,CX 
137C    88 17                     MOV         byte ptr [BX],DL 
137E    41                        INC         CX 
137F                          L$197:
137F    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
1382    3B 4C 40                  CMP         CX,word ptr 0x40[SI] 
1385    72 8E                     JB          L$196 
1387                          L$198:
1387    FF 76 F6                  PUSH        word ptr -0xa[BP] 
138A    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
138D    8B 9C 5E 04               MOV         BX,word ptr 0x45e[SI] 
1391    8B 8C 60 04               MOV         CX,word ptr 0x460[SI] 
1395    89 F0                     MOV         AX,SI 
1397    8C DA                     MOV         DX,DS 
1399    0E                        PUSH        CS 
139A    E8 00 00                  CALL        void far PngDecoder::EmitSourceRow( char unsigned far *, short unsigned ) 
139D    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
13A0    8B 9C 62 04               MOV         BX,word ptr 0x462[SI] 
13A4    8B 84 64 04               MOV         AX,word ptr 0x464[SI] 
13A8    8B 8C 5E 04               MOV         CX,word ptr 0x45e[SI] 
13AC    8B 94 60 04               MOV         DX,word ptr 0x460[SI] 
13B0    89 8C 62 04               MOV         word ptr 0x462[SI],CX 
13B4    89 94 64 04               MOV         word ptr 0x464[SI],DX 
13B8    89 9C 5E 04               MOV         word ptr 0x45e[SI],BX 
13BC    89 84 60 04               MOV         word ptr 0x460[SI],AX 
13C0    FF 46 F6                  INC         word ptr -0xa[BP] 
13C3                          L$199:
13C3    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
13C6    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
13C9    3B 44 3E                  CMP         AX,word ptr 0x3e[SI] 
13CC    72 03                     JB          L$200 
13CE    E9 E0 F9                  JMP         L$152 
13D1                          L$200:
13D1    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
13D4    8A 05                     MOV         AL,byte ptr [DI] 
13D6    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
13D9    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
13DC    FF 74 40                  PUSH        word ptr 0x40[SI] 
13DF    47                        INC         DI 
13E0    8B 84 5E 04               MOV         AX,word ptr 0x45e[SI] 
13E4    8B 94 60 04               MOV         DX,word ptr 0x460[SI] 
13E8    89 FB                     MOV         BX,DI 
13EA    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
13ED    9A 00 00 00 00            CALL        memcpy_ 
13F2    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
13F5    03 7C 40                  ADD         DI,word ptr 0x40[SI] 
13F8    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
13FB    3C 02                     CMP         AL,0x02 
13FD    72 16                     JB          L$204 
13FF    77 03                     JA          L$201 
1401    E9 EB FD                  JMP         L$183 
1404                          L$201:
1404    3C 04                     CMP         AL,0x04 
1406    75 03                     JNE         L$202 
1408    E9 C3 FE                  JMP         L$192 
140B                          L$202:
140B    3C 03                     CMP         AL,0x03 
140D    75 03                     JNE         L$203 
140F    E9 0E FE                  JMP         L$186 
1412                          L$203:
1412    E9 78 FD                  JMP         L$177 
1415                          L$204:
1415    3C 01                     CMP         AL,0x01 
1417    75 03                     JNE         L$205 
1419    E9 8E FD                  JMP         L$179 
141C                          L$205:
141C    84 C0                     TEST        AL,AL 
141E    75 03                     JNE         L$206 
1420    E9 64 FF                  JMP         L$198 
1423                          L$206:
1423    E9 67 FD                  JMP         L$177 

Routine Size: 755 bytes,    Routine Base: Png_TEXT + 1133

1426                          void far PngDecoder::EmitSourceRow( char unsigned far *, short unsigned ):
1426    56                        PUSH        SI 
1427    57                        PUSH        DI 
1428    55                        PUSH        BP 
1429    89 E5                     MOV         BP,SP 
142B    83 EC 0E                  SUB         SP,0x000e 
142E    89 C6                     MOV         SI,AX 
1430    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1433    89 5E FA                  MOV         word ptr -0x6[BP],BX 
1436    89 4E FC                  MOV         word ptr -0x4[BP],CX 
1439    8E DA                     MOV         DS,DX 
143B    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
143E    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1441    8E C2                     MOV         ES,DX 
1443    26 3B 44 3E               CMP         AX,word ptr ES:0x3e[SI] 
1447    75 21                     JNE         L$209 
1449    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
144C    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
144F    72 03                     JB          L$208 
1451                          L$207:
1451    E9 A9 F1                  JMP         L$67 
1454                          L$208:
1454    50                        PUSH        AX 
1455    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
1458    89 F0                     MOV         AX,SI 
145A    0E                        PUSH        CS 
145B    E8 00 00                  CALL        void far PngDecoder::EmitRow( char unsigned far *, int ) 
145E    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1461    40                        INC         AX 
1462    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1465    89 44 02                  MOV         word ptr 0x2[SI],AX 
1468    EB E7                     JMP         L$207 
146A                          L$209:
146A    89 46 F4                  MOV         word ptr -0xc[BP],AX 
146D    C7 46 F6 00 00            MOV         word ptr -0xa[BP],0x0000 
1472    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1475    31 D2                     XOR         DX,DX 
1477    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
147A    31 C9                     XOR         CX,CX 
147C    9A 00 00 00 00            CALL        __U4M 
1481    06                        PUSH        ES 
1482    1F                        POP         DS 
1483    8B 7C 3E                  MOV         DI,word ptr 0x3e[SI] 
1486    89 FB                     MOV         BX,DI 
1488    31 C9                     XOR         CX,CX 
148A    9A 00 00 00 00            CALL        __U4D 
148F    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1492    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1495    05 01 00                  ADD         AX,0x0001 
1498    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
149B    83 D2 00                  ADC         DX,0x0000 
149E    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
14A1    31 C9                     XOR         CX,CX 
14A3    9A 00 00 00 00            CALL        __U4M 
14A8    89 FB                     MOV         BX,DI 
14AA    31 C9                     XOR         CX,CX 
14AC    9A 00 00 00 00            CALL        __U4D 
14B1    89 46 F8                  MOV         word ptr -0x8[BP],AX 
14B4    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
14B7    EB 17                     JMP         L$211 
14B9                          L$210:
14B9    57                        PUSH        DI 
14BA    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
14BD    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
14C0    89 F0                     MOV         AX,SI 
14C2    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
14C5    0E                        PUSH        CS 
14C6    E8 00 00                  CALL        void far PngDecoder::EmitRow( char unsigned far *, int ) 
14C9    47                        INC         DI 
14CA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
14CD    89 7C 02                  MOV         word ptr 0x2[SI],DI 
14D0                          L$211:
14D0    3B 7E F8                  CMP         DI,word ptr -0x8[BP] 
14D3    7C 03                     JL          L$213 
14D5                          L$212:
14D5    E9 25 F1                  JMP         L$67 
14D8                          L$213:
14D8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
14DB    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
14DE    3B 7F 02                  CMP         DI,word ptr 0x2[BX] 
14E1    72 D6                     JB          L$210 
14E3    EB F0                     JMP         L$212 

Routine Size: 191 bytes,    Routine Base: Png_TEXT + 1426

14E5                          void far PngDecoder::EmitRow( char unsigned far *, int ):
14E5    56                        PUSH        SI 
14E6    57                        PUSH        DI 
14E7    55                        PUSH        BP 
14E8    89 E5                     MOV         BP,SP 
14EA    83 EC 5E                  SUB         SP,0x005e 
14ED    50                        PUSH        AX 
14EE    52                        PUSH        DX 
14EF    53                        PUSH        BX 
14F0    51                        PUSH        CX 
14F1    8E DA                     MOV         DS,DX 
14F3    89 C3                     MOV         BX,AX 
14F5    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
14F8    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
14FB    05 08 00                  ADD         AX,0x0008 
14FE    BB 3C 04                  MOV         BX,0x043c 
1501    53                        PUSH        BX 
1502    BB 66 08                  MOV         BX,offset L$367 
1505    B9 00 00                  MOV         CX,Png_DATA2 
1508    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
150D    89 C1                     MOV         CX,AX 
150F    8E DA                     MOV         DS,DX 
1511    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1514    BA 07 00                  MOV         DX,0x0007 
1517    F7 EA                     IMUL        DX 
1519    89 C6                     MOV         SI,AX 
151B    01 CE                     ADD         SI,CX 
151D    16                        PUSH        SS 
151E    07                        POP         ES 
151F    8D 7E A2                  LEA         DI,-0x5e[BP] 
1522    A5                        MOVSW       
1523    A5                        MOVSW       
1524    A5                        MOVSW       
1525    A4                        MOVSB       
1526    B8 3E 04                  MOV         AX,0x043e 
1529    50                        PUSH        AX 
152A    BB 7E 08                  MOV         BX,offset L$368 
152D    B9 00 00                  MOV         CX,Png_DATA2 
1530    8C D2                     MOV         DX,SS 
1532    8D 46 A2                  LEA         AX,-0x5e[BP] 
1535    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
153A    89 46 DC                  MOV         word ptr -0x24[BP],AX 
153D    89 56 DE                  MOV         word ptr -0x22[BP],DX 
1540    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1543    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1546    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
1549    8B 76 A0                  MOV         SI,word ptr -0x60[BP] 
154C    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
154F    8B 07                     MOV         AX,word ptr [BX] 
1551    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1554    89 F3                     MOV         BX,SI 
1556    3B 47 3C                  CMP         AX,word ptr 0x3c[BX] 
1559    75 04                     JNE         L$214 
155B    B7 01                     MOV         BH,0x01 
155D    EB 02                     JMP         L$215 
155F                          L$214:
155F    30 FF                     XOR         BH,BH 
1561                          L$215:
1561    88 FB                     MOV         BL,BH 
1563    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1566    8B 76 A0                  MOV         SI,word ptr -0x60[BP] 
1569    8B 74 04                  MOV         SI,word ptr 0x4[SI] 
156C    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
156F    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
1572    80 7C 06 08               CMP         byte ptr 0x6[SI],0x08 
1576    75 22                     JNE         L$216 
1578    84 FF                     TEST        BH,BH 
157A    74 6E                     JE          L$219 
157C    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
157F    89 FE                     MOV         SI,DI 
1581    80 7C 47 00               CMP         byte ptr 0x47[SI],0x00 
1585    75 63                     JNE         L$219 
1587    80 7C 46 08               CMP         byte ptr 0x46[SI],0x08 
158B    75 5D                     JNE         L$219 
158D    80 7C 3A 00               CMP         byte ptr 0x3a[SI],0x00 
1591    75 57                     JNE         L$219 
1593    31 FE                     XOR         SI,DI 
1595    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
1598    EB 3D                     JMP         L$218 
159A                          L$216:
159A    E9 A6 04                  JMP         L$256 
159D                          L$217:
159D    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
15A0    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
15A3    01 F3                     ADD         BX,SI 
15A5    8A 17                     MOV         DL,byte ptr [BX] 
15A7    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
15AA    83 E3 03                  AND         BX,0x0003 
15AD    D1 E3                     SHL         BX,0x01 
15AF    D1 E3                     SHL         BX,0x01 
15B1    89 F0                     MOV         AX,SI 
15B3    25 03 00                  AND         AX,0x0003 
15B6    01 C3                     ADD         BX,AX 
15B8    36 8A 87 00 00            MOV         AL,byte ptr SS:char signed const far ImageDecoder::colourDitherMatrix[][BX] 
15BD    98                        CBW         
15BE    50                        PUSH        AX 
15BF    88 D3                     MOV         BL,DL 
15C1    30 FF                     XOR         BH,BH 
15C3    53                        PUSH        BX 
15C4    89 D9                     MOV         CX,BX 
15C6    89 F8                     MOV         AX,DI 
15C8    8B 56 9E                  MOV         DX,word ptr -0x62[BP] 
15CB    0E                        PUSH        CS 
15CC    E8 00 00                  CALL        char unsigned far PngDecoder::MapColour( char unsigned, char unsigned, char unsigned, int ) 
15CF    C5 5E DC                  LDS         BX,dword ptr -0x24[BP] 
15D2    01 F3                     ADD         BX,SI 
15D4    88 07                     MOV         byte ptr [BX],AL 
15D6    46                        INC         SI 
15D7                          L$218:
15D7    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
15DA    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
15DD    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
15E0    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
15E3    3B 37                     CMP         SI,word ptr [BX] 
15E5    72 B6                     JB          L$217 
15E7    E9 2E 09                  JMP         L$311 
15EA                          L$219:
15EA    84 DB                     TEST        BL,BL 
15EC    74 2B                     JE          L$220 
15EE    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
15F1    8B 76 A0                  MOV         SI,word ptr -0x60[BP] 
15F4    80 7C 47 02               CMP         byte ptr 0x47[SI],0x02 
15F8    75 1F                     JNE         L$220 
15FA    80 7C 46 08               CMP         byte ptr 0x46[SI],0x08 
15FE    75 19                     JNE         L$220 
1600    80 7C 3A 00               CMP         byte ptr 0x3a[SI],0x00 
1604    75 72                     JNE         L$223 
1606    8B 76 9C                  MOV         SI,word ptr -0x64[BP] 
1609    8B 46 9A                  MOV         AX,word ptr -0x66[BP] 
160C    89 46 E0                  MOV         word ptr -0x20[BP],AX 
160F    C7 46 CC 00 00            MOV         word ptr -0x34[BP],0x0000 
1614    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
1617    EB 49                     JMP         L$222 
1619                          L$220:
1619    EB 5D                     JMP         L$223 
161B                          L$221:
161B    8E 5E E0                  MOV         DS,word ptr -0x20[BP] 
161E    8A 34                     MOV         DH,byte ptr [SI] 
1620    46                        INC         SI 
1621    8A 0C                     MOV         CL,byte ptr [SI] 
1623    46                        INC         SI 
1624    8A 14                     MOV         DL,byte ptr [SI] 
1626    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1629    30 E4                     XOR         AH,AH 
162B    24 03                     AND         AL,0x03 
162D    D1 E0                     SHL         AX,0x01 
162F    D1 E0                     SHL         AX,0x01 
1631    8B 5E CC                  MOV         BX,word ptr -0x34[BP] 
1634    30 FF                     XOR         BH,BH 
1636    80 E3 03                  AND         BL,0x03 
1639    46                        INC         SI 
163A    01 C3                     ADD         BX,AX 
163C    36 8A 87 00 00            MOV         AL,byte ptr SS:char signed const far ImageDecoder::colourDitherMatrix[][BX] 
1641    98                        CBW         
1642    50                        PUSH        AX 
1643    88 D0                     MOV         AL,DL 
1645    30 E4                     XOR         AH,AH 
1647    50                        PUSH        AX 
1648    30 ED                     XOR         CH,CH 
164A    88 F3                     MOV         BL,DH 
164C    30 FF                     XOR         BH,BH 
164E    89 F8                     MOV         AX,DI 
1650    8B 56 9E                  MOV         DX,word ptr -0x62[BP] 
1653    0E                        PUSH        CS 
1654    E8 00 00                  CALL        char unsigned far PngDecoder::MapColour( char unsigned, char unsigned, char unsigned, int ) 
1657    C5 5E DC                  LDS         BX,dword ptr -0x24[BP] 
165A    03 5E CC                  ADD         BX,word ptr -0x34[BP] 
165D    88 07                     MOV         byte ptr [BX],AL 
165F    FF 46 CC                  INC         word ptr -0x34[BP] 
1662                          L$222:
1662    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1665    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1668    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
166B    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
166E    8B 46 CC                  MOV         AX,word ptr -0x34[BP] 
1671    3B 07                     CMP         AX,word ptr [BX] 
1673    72 A6                     JB          L$221 
1675    E9 A0 08                  JMP         L$311 
1678                          L$223:
1678    84 DB                     TEST        BL,BL 
167A    74 22                     JE          L$224 
167C    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
167F    8B 76 A0                  MOV         SI,word ptr -0x60[BP] 
1682    80 7C 47 06               CMP         byte ptr 0x47[SI],0x06 
1686    75 16                     JNE         L$224 
1688    80 7C 46 08               CMP         byte ptr 0x46[SI],0x08 
168C    75 10                     JNE         L$224 
168E    8B 7E 9C                  MOV         DI,word ptr -0x64[BP] 
1691    8B 46 9A                  MOV         AX,word ptr -0x66[BP] 
1694    89 46 C8                  MOV         word ptr -0x38[BP],AX 
1697    C7 46 CE 00 00            MOV         word ptr -0x32[BP],0x0000 
169C    EB 06                     JMP         L$226 
169E                          L$224:
169E    E9 94 00                  JMP         L$229 
16A1                          L$225:
16A1    FF 46 CE                  INC         word ptr -0x32[BP] 
16A4                          L$226:
16A4    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
16A7    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
16AA    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
16AD    8B 76 A0                  MOV         SI,word ptr -0x60[BP] 
16B0    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
16B3    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
16B6    3B 07                     CMP         AX,word ptr [BX] 
16B8    73 78                     JAE         L$228 
16BA    8E 5E C8                  MOV         DS,word ptr -0x38[BP] 
16BD    8A 35                     MOV         DH,byte ptr [DI] 
16BF    47                        INC         DI 
16C0    8A 05                     MOV         AL,byte ptr [DI] 
16C2    88 46 EE                  MOV         byte ptr -0x12[BP],AL 
16C5    47                        INC         DI 
16C6    8A 15                     MOV         DL,byte ptr [DI] 
16C8    47                        INC         DI 
16C9    8A 05                     MOV         AL,byte ptr [DI] 
16CB    47                        INC         DI 
16CC    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
16CF    89 5E BC                  MOV         word ptr -0x44[BP],BX 
16D2    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
16D5    03 76 CE                  ADD         SI,word ptr -0x32[BP] 
16D8    3C 80                     CMP         AL,0x80 
16DA    73 1A                     JAE         L$227 
16DC    8E DB                     MOV         DS,BX 
16DE    C6 04 FF                  MOV         byte ptr [SI],0xff 
16E1    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
16E4    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
16E7    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
16EA    8B 76 A0                  MOV         SI,word ptr -0x60[BP] 
16ED    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
16F0    C6 47 14 01               MOV         byte ptr 0x14[BX],0x01 
16F4    EB AB                     JMP         L$225 
16F6                          L$227:
16F6    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
16F9    30 E4                     XOR         AH,AH 
16FB    24 03                     AND         AL,0x03 
16FD    D1 E0                     SHL         AX,0x01 
16FF    D1 E0                     SHL         AX,0x01 
1701    8B 5E CE                  MOV         BX,word ptr -0x32[BP] 
1704    30 FF                     XOR         BH,BH 
1706    80 E3 03                  AND         BL,0x03 
1709    01 C3                     ADD         BX,AX 
170B    36 8A 87 00 00            MOV         AL,byte ptr SS:char signed const far ImageDecoder::colourDitherMatrix[][BX] 
1710    98                        CBW         
1711    50                        PUSH        AX 
1712    88 D0                     MOV         AL,DL 
1714    30 E4                     XOR         AH,AH 
1716    50                        PUSH        AX 
1717    8A 4E EE                  MOV         CL,byte ptr -0x12[BP] 
171A    30 ED                     XOR         CH,CH 
171C    88 F3                     MOV         BL,DH 
171E    30 FF                     XOR         BH,BH 
1720    8B 46 A0                  MOV         AX,word ptr -0x60[BP] 
1723    8B 56 9E                  MOV         DX,word ptr -0x62[BP] 
1726    0E                        PUSH        CS 
1727    E8 00 00                  CALL        char unsigned far PngDecoder::MapColour( char unsigned, char unsigned, char unsigned, int ) 
172A    8E 5E BC                  MOV         DS,word ptr -0x44[BP] 
172D    88 04                     MOV         byte ptr [SI],AL 
172F    E9 6F FF                  JMP         L$225 
1732                          L$228:
1732    E9 E3 07                  JMP         L$311 
1735                          L$229:
1735    84 DB                     TEST        BL,BL 
1737    74 22                     JE          L$230 
1739    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
173C    8B 76 A0                  MOV         SI,word ptr -0x60[BP] 
173F    80 7C 47 04               CMP         byte ptr 0x47[SI],0x04 
1743    75 16                     JNE         L$230 
1745    80 7C 46 08               CMP         byte ptr 0x46[SI],0x08 
1749    75 10                     JNE         L$230 
174B    8B 76 9C                  MOV         SI,word ptr -0x64[BP] 
174E    8B 46 9A                  MOV         AX,word ptr -0x66[BP] 
1751    89 46 BA                  MOV         word ptr -0x46[BP],AX 
1754    C7 46 D4 00 00            MOV         word ptr -0x2c[BP],0x0000 
1759    EB 38                     JMP         L$233 
175B                          L$230:
175B    E9 7E 00                  JMP         L$234 
175E                          L$231:
175E    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1761    30 E4                     XOR         AH,AH 
1763    24 03                     AND         AL,0x03 
1765    D1 E0                     SHL         AX,0x01 
1767    D1 E0                     SHL         AX,0x01 
1769    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
176C    30 FF                     XOR         BH,BH 
176E    80 E3 03                  AND         BL,0x03 
1771    01 C3                     ADD         BX,AX 
1773    36 8A 87 00 00            MOV         AL,byte ptr SS:char signed const far ImageDecoder::colourDitherMatrix[][BX] 
1778    98                        CBW         
1779    50                        PUSH        AX 
177A    88 D3                     MOV         BL,DL 
177C    30 FF                     XOR         BH,BH 
177E    53                        PUSH        BX 
177F    89 D9                     MOV         CX,BX 
1781    8B 46 A0                  MOV         AX,word ptr -0x60[BP] 
1784    8B 56 9E                  MOV         DX,word ptr -0x62[BP] 
1787    0E                        PUSH        CS 
1788    E8 00 00                  CALL        char unsigned far PngDecoder::MapColour( char unsigned, char unsigned, char unsigned, int ) 
178B    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
178E    88 05                     MOV         byte ptr [DI],AL 
1790                          L$232:
1790    FF 46 D4                  INC         word ptr -0x2c[BP] 
1793                          L$233:
1793    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1796    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1799    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
179C    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
179F    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
17A2    8B 46 D4                  MOV         AX,word ptr -0x2c[BP] 
17A5    3B 07                     CMP         AX,word ptr [BX] 
17A7    73 89                     JAE         L$228 
17A9    8E 5E BA                  MOV         DS,word ptr -0x46[BP] 
17AC    8A 14                     MOV         DL,byte ptr [SI] 
17AE    46                        INC         SI 
17AF    8A 04                     MOV         AL,byte ptr [SI] 
17B1    46                        INC         SI 
17B2    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
17B5    89 5E BE                  MOV         word ptr -0x42[BP],BX 
17B8    8B 7E DC                  MOV         DI,word ptr -0x24[BP] 
17BB    03 7E D4                  ADD         DI,word ptr -0x2c[BP] 
17BE    3C 80                     CMP         AL,0x80 
17C0    73 9C                     JAE         L$231 
17C2    8E DB                     MOV         DS,BX 
17C4    C6 05 FF                  MOV         byte ptr [DI],0xff 
17C7    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
17CA    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
17CD    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
17D0    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
17D3    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
17D6    C6 47 14 01               MOV         byte ptr 0x14[BX],0x01 
17DA    EB B4                     JMP         L$232 
17DC                          L$234:
17DC    84 DB                     TEST        BL,BL 
17DE    74 25                     JE          L$235 
17E0    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
17E3    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
17E6    80 7F 47 03               CMP         byte ptr 0x47[BX],0x03 
17EA    75 19                     JNE         L$235 
17EC    80 7F 46 08               CMP         byte ptr 0x46[BX],0x08 
17F0    75 13                     JNE         L$235 
17F2    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
17F5    8B 76 A0                  MOV         SI,word ptr -0x60[BP] 
17F8    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
17FB    80 7F 14 00               CMP         byte ptr 0x14[BX],0x00 
17FF    75 07                     JNE         L$236 
1801    31 F6                     XOR         SI,SI 
1803    EB 07                     JMP         L$238 
1805                          L$235:
1805    E9 46 01                  JMP         L$249 
1808                          L$236:
1808    E9 93 00                  JMP         L$242 
180B                          L$237:
180B    46                        INC         SI 
180C                          L$238:
180C    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
180F    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1812    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
1815    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
1818    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
181B    3B 37                     CMP         SI,word ptr [BX] 
181D    73 6E                     JAE         L$240 
181F    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
1822    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
1825    01 F3                     ADD         BX,SI 
1827    8A 07                     MOV         AL,byte ptr [BX] 
1829    88 C2                     MOV         DL,AL 
182B    30 F6                     XOR         DH,DH 
182D    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
1830    89 5E AA                  MOV         word ptr -0x56[BP],BX 
1833    8B 7E DC                  MOV         DI,word ptr -0x24[BP] 
1836    01 F7                     ADD         DI,SI 
1838    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
183B    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
183E    3B 97 4A 04               CMP         DX,word ptr 0x44a[BX] 
1842    73 4C                     JAE         L$241 
1844    30 E4                     XOR         AH,AH 
1846    BA 03 00                  MOV         DX,0x0003 
1849    F7 EA                     IMUL        DX 
184B    01 C3                     ADD         BX,AX 
184D    8A 77 4A                  MOV         DH,byte ptr 0x4a[BX] 
1850    8A 4F 4B                  MOV         CL,byte ptr 0x4b[BX] 
1853    8A 57 4C                  MOV         DL,byte ptr 0x4c[BX] 
1856    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1859    30 FF                     XOR         BH,BH 
185B    80 E3 03                  AND         BL,0x03 
185E    D1 E3                     SHL         BX,0x01 
1860    D1 E3                     SHL         BX,0x01 
1862    89 F0                     MOV         AX,SI 
1864    30 E4                     XOR         AH,AH 
1866    24 03                     AND         AL,0x03 
1868    01 C3                     ADD         BX,AX 
186A    36 8A 87 00 00            MOV         AL,byte ptr SS:char signed const far ImageDecoder::colourDitherMatrix[][BX] 
186F    98                        CBW         
1870    50                        PUSH        AX 
1871    88 D0                     MOV         AL,DL 
1873    30 E4                     XOR         AH,AH 
1875    50                        PUSH        AX 
1876    30 ED                     XOR         CH,CH 
1878    88 F3                     MOV         BL,DH 
187A    30 FF                     XOR         BH,BH 
187C    8B 46 A0                  MOV         AX,word ptr -0x60[BP] 
187F    8C DA                     MOV         DX,DS 
1881    0E                        PUSH        CS 
1882    E8 00 00                  CALL        char unsigned far PngDecoder::MapColour( char unsigned, char unsigned, char unsigned, int ) 
1885                          L$239:
1885    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
1888    88 05                     MOV         byte ptr [DI],AL 
188A    E9 7E FF                  JMP         L$237 
188D                          L$240:
188D    E9 88 06                  JMP         L$311 
1890                          L$241:
1890    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
1895    C5 47 0C                  LDS         AX,dword ptr 0xc[BX] 
1898    89 C3                     MOV         BX,AX 
189A    8A 07                     MOV         AL,byte ptr [BX] 
189C    EB E7                     JMP         L$239 
189E                          L$242:
189E    C7 46 B2 00 00            MOV         word ptr -0x4e[BP],0x0000 
18A3    EB 4B                     JMP         L$246 
18A5                          L$243:
18A5    BA 03 00                  MOV         DX,0x0003 
18A8    F7 EA                     IMUL        DX 
18AA    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
18AD    01 C3                     ADD         BX,AX 
18AF    8A 57 4A                  MOV         DL,byte ptr 0x4a[BX] 
18B2    8A 4F 4B                  MOV         CL,byte ptr 0x4b[BX] 
18B5    8A 77 4C                  MOV         DH,byte ptr 0x4c[BX] 
18B8    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
18BB    30 FF                     XOR         BH,BH 
18BD    80 E3 03                  AND         BL,0x03 
18C0    D1 E3                     SHL         BX,0x01 
18C2    D1 E3                     SHL         BX,0x01 
18C4    8B 46 B2                  MOV         AX,word ptr -0x4e[BP] 
18C7    30 E4                     XOR         AH,AH 
18C9    24 03                     AND         AL,0x03 
18CB    01 C3                     ADD         BX,AX 
18CD    36 8A 87 00 00            MOV         AL,byte ptr SS:char signed const far ImageDecoder::colourDitherMatrix[][BX] 
18D2    98                        CBW         
18D3    50                        PUSH        AX 
18D4    88 F0                     MOV         AL,DH 
18D6    30 E4                     XOR         AH,AH 
18D8    50                        PUSH        AX 
18D9    30 ED                     XOR         CH,CH 
18DB    88 D3                     MOV         BL,DL 
18DD    30 FF                     XOR         BH,BH 
18DF    8B 46 A0                  MOV         AX,word ptr -0x60[BP] 
18E2    8C DA                     MOV         DX,DS 
18E4    0E                        PUSH        CS 
18E5    E8 00 00                  CALL        char unsigned far PngDecoder::MapColour( char unsigned, char unsigned, char unsigned, int ) 
18E8                          L$244:
18E8    8E 5E C4                  MOV         DS,word ptr -0x3c[BP] 
18EB    88 04                     MOV         byte ptr [SI],AL 
18ED                          L$245:
18ED    FF 46 B2                  INC         word ptr -0x4e[BP] 
18F0                          L$246:
18F0    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
18F3    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
18F6    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
18F9    8B 76 A0                  MOV         SI,word ptr -0x60[BP] 
18FC    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
18FF    8B 46 B2                  MOV         AX,word ptr -0x4e[BP] 
1902    3B 07                     CMP         AX,word ptr [BX] 
1904    73 87                     JAE         L$240 
1906    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
1909    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
190C    01 C3                     ADD         BX,AX 
190E    8A 17                     MOV         DL,byte ptr [BX] 
1910    88 D0                     MOV         AL,DL 
1912    30 E4                     XOR         AH,AH 
1914    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
1917    89 5E C4                  MOV         word ptr -0x3c[BP],BX 
191A    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
191D    03 76 B2                  ADD         SI,word ptr -0x4e[BP] 
1920    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1923    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1926    3B 87 4A 04               CMP         AX,word ptr 0x44a[BX] 
192A    73 16                     JAE         L$248 
192C    01 C3                     ADD         BX,AX 
192E    8A 97 4A 03               MOV         DL,byte ptr 0x34a[BX] 
1932    80 FA 80                  CMP         DL,0x80 
1935    72 03                     JB          L$247 
1937    E9 6B FF                  JMP         L$243 
193A                          L$247:
193A    8E 5E C4                  MOV         DS,word ptr -0x3c[BP] 
193D    C6 04 FF                  MOV         byte ptr [SI],0xff 
1940    EB AB                     JMP         L$245 
1942                          L$248:
1942    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
1947    C5 7F 0C                  LDS         DI,dword ptr 0xc[BX] 
194A    8A 05                     MOV         AL,byte ptr [DI] 
194C    EB 9A                     JMP         L$244 
194E                          L$249:
194E    31 C0                     XOR         AX,AX 
1950    89 46 C2                  MOV         word ptr -0x3e[BP],AX 
1953    89 46 AE                  MOV         word ptr -0x52[BP],AX 
1956    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1959    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
195C    8B 57 3C                  MOV         DX,word ptr 0x3c[BX] 
195F    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
1962    8B 76 A0                  MOV         SI,word ptr -0x60[BP] 
1965    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
1968    8B 1F                     MOV         BX,word ptr [BX] 
196A    31 C9                     XOR         CX,CX 
196C    9A 00 00 00 00            CALL        __U4D 
1971    89 46 B4                  MOV         word ptr -0x4c[BP],AX 
1974    89 56 B8                  MOV         word ptr -0x48[BP],DX 
1977    C7 46 D0 00 00            MOV         word ptr -0x30[BP],0x0000 
197C    8B 7E DE                  MOV         DI,word ptr -0x22[BP] 
197F    EB 49                     JMP         L$252 
1981                          L$250:
1981    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1984    30 FF                     XOR         BH,BH 
1986    80 E3 03                  AND         BL,0x03 
1989    D1 E3                     SHL         BX,0x01 
198B    D1 E3                     SHL         BX,0x01 
198D    8B 46 D0                  MOV         AX,word ptr -0x30[BP] 
1990    30 E4                     XOR         AH,AH 
1992    24 03                     AND         AL,0x03 
1994    01 C3                     ADD         BX,AX 
1996    36 8A 87 00 00            MOV         AL,byte ptr SS:char signed const far ImageDecoder::colourDitherMatrix[][BX] 
199B    98                        CBW         
199C    50                        PUSH        AX 
199D    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
19A0    30 E4                     XOR         AH,AH 
19A2    50                        PUSH        AX 
19A3    8A 4E F8                  MOV         CL,byte ptr -0x8[BP] 
19A6    30 ED                     XOR         CH,CH 
19A8    8A 5E F6                  MOV         BL,byte ptr -0xa[BP] 
19AB    30 FF                     XOR         BH,BH 
19AD    8B 46 A0                  MOV         AX,word ptr -0x60[BP] 
19B0    8B 56 9E                  MOV         DX,word ptr -0x62[BP] 
19B3    0E                        PUSH        CS 
19B4    E8 00 00                  CALL        char unsigned far PngDecoder::MapColour( char unsigned, char unsigned, char unsigned, int ) 
19B7    8E DF                     MOV         DS,DI 
19B9    88 04                     MOV         byte ptr [SI],AL 
19BB                          L$251:
19BB    8B 46 B4                  MOV         AX,word ptr -0x4c[BP] 
19BE    01 46 C2                  ADD         word ptr -0x3e[BP],AX 
19C1    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
19C4    11 46 AE                  ADC         word ptr -0x52[BP],AX 
19C7    FF 46 D0                  INC         word ptr -0x30[BP] 
19CA                          L$252:
19CA    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
19CD    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
19D0    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
19D3    8B 76 A0                  MOV         SI,word ptr -0x60[BP] 
19D6    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
19D9    8B 46 D0                  MOV         AX,word ptr -0x30[BP] 
19DC    3B 07                     CMP         AX,word ptr [BX] 
19DE    73 60                     JAE         L$255 
19E0    8B 56 AE                  MOV         DX,word ptr -0x52[BP] 
19E3    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
19E6    89 F3                     MOV         BX,SI 
19E8    3B 57 3C                  CMP         DX,word ptr 0x3c[BX] 
19EB    72 04                     JB          L$253 
19ED    8B 57 3C                  MOV         DX,word ptr 0x3c[BX] 
19F0    4A                        DEC         DX 
19F1                          L$253:
19F1    8D 5E FC                  LEA         BX,-0x4[BP] 
19F4    16                        PUSH        SS 
19F5    53                        PUSH        BX 
19F6    8D 5E FA                  LEA         BX,-0x6[BP] 
19F9    16                        PUSH        SS 
19FA    53                        PUSH        BX 
19FB    8D 5E F8                  LEA         BX,-0x8[BP] 
19FE    16                        PUSH        SS 
19FF    53                        PUSH        BX 
1A00    8D 5E F6                  LEA         BX,-0xa[BP] 
1A03    16                        PUSH        SS 
1A04    53                        PUSH        BX 
1A05    52                        PUSH        DX 
1A06    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
1A09    8B 4E 9A                  MOV         CX,word ptr -0x66[BP] 
1A0C    8B 46 A0                  MOV         AX,word ptr -0x60[BP] 
1A0F    8B 56 9E                  MOV         DX,word ptr -0x62[BP] 
1A12    0E                        PUSH        CS 
1A13    E8 00 00                  CALL        void far PngDecoder::GetSourcePixel( char unsigned far *, short unsigned, char unsigned far &, char unsigned far &, char unsigned far &, char unsigned far & ) 
1A16    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
1A19    03 76 D0                  ADD         SI,word ptr -0x30[BP] 
1A1C    80 7E FC 80               CMP         byte ptr -0x4[BP],0x80 
1A20    72 03                     JB          L$254 
1A22    E9 5C FF                  JMP         L$250 
1A25                          L$254:
1A25    8E DF                     MOV         DS,DI 
1A27    C6 04 FF                  MOV         byte ptr [SI],0xff 
1A2A    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1A2D    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1A30    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
1A33    8B 76 A0                  MOV         SI,word ptr -0x60[BP] 
1A36    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
1A39    C6 47 14 01               MOV         byte ptr 0x14[BX],0x01 
1A3D    E9 7B FF                  JMP         L$251 
1A40                          L$255:
1A40    E9 D5 04                  JMP         L$311 
1A43                          L$256:
1A43    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
1A46    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
1A49    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
1A4C    C6 46 F2 00               MOV         byte ptr -0xe[BP],0x00 
1A50    C6 46 F4 80               MOV         byte ptr -0xc[BP],0x80 
1A54    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1A57    30 E4                     XOR         AH,AH 
1A59    24 0F                     AND         AL,0x0f 
1A5B    B1 04                     MOV         CL,0x04 
1A5D    D3 E0                     SHL         AX,CL 
1A5F    8C 56 DA                  MOV         word ptr -0x26[BP],SS 
1A62    BA 00 00                  MOV         DX,offset char unsigned const far ImageDecoder::greyDitherMatrix[] 
1A65    01 C2                     ADD         DX,AX 
1A67    89 56 D8                  MOV         word ptr -0x28[BP],DX 
1A6A    84 FF                     TEST        BH,BH 
1A6C    74 65                     JE          L$260 
1A6E    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1A71    80 7D 47 00               CMP         byte ptr 0x47[DI],0x00 
1A75    75 5C                     JNE         L$260 
1A77    80 7D 46 08               CMP         byte ptr 0x46[DI],0x08 
1A7B    75 69                     JNE         L$263 
1A7D    80 7D 3A 00               CMP         byte ptr 0x3a[DI],0x00 
1A81    75 63                     JNE         L$263 
1A83    31 DB                     XOR         BX,BX 
1A85    EB 01                     JMP         L$258 
1A87                          L$257:
1A87    43                        INC         BX 
1A88                          L$258:
1A88    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1A8B    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
1A8E    C5 45 04                  LDS         AX,dword ptr 0x4[DI] 
1A91    89 C7                     MOV         DI,AX 
1A93    3B 1D                     CMP         BX,word ptr [DI] 
1A95    73 3E                     JAE         L$261 
1A97    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
1A9A    8B 7E 9C                  MOV         DI,word ptr -0x64[BP] 
1A9D    01 DF                     ADD         DI,BX 
1A9F    8A 05                     MOV         AL,byte ptr [DI] 
1AA1    89 DA                     MOV         DX,BX 
1AA3    30 FE                     XOR         DH,BH 
1AA5    80 E2 0F                  AND         DL,0x0f 
1AA8    C5 7E D8                  LDS         DI,dword ptr -0x28[BP] 
1AAB    01 D7                     ADD         DI,DX 
1AAD    3A 05                     CMP         AL,byte ptr [DI] 
1AAF    76 06                     JBE         L$259 
1AB1    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
1AB4    08 46 F2                  OR          byte ptr -0xe[BP],AL 
1AB7                          L$259:
1AB7    D0 6E F4                  SHR         byte ptr -0xc[BP],0x01 
1ABA    80 7E F4 00               CMP         byte ptr -0xc[BP],0x00 
1ABE    75 C7                     JNE         L$257 
1AC0    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
1AC3    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
1AC6    88 04                     MOV         byte ptr [SI],AL 
1AC8    C6 46 F2 00               MOV         byte ptr -0xe[BP],0x00 
1ACC    C6 46 F4 80               MOV         byte ptr -0xc[BP],0x80 
1AD0    46                        INC         SI 
1AD1    EB B4                     JMP         L$257 
1AD3                          L$260:
1AD3    EB 11                     JMP         L$263 
1AD5                          L$261:
1AD5    80 7E F4 80               CMP         byte ptr -0xc[BP],0x80 
1AD9    74 08                     JE          L$262 
1ADB    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
1ADE    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
1AE1    88 04                     MOV         byte ptr [SI],AL 
1AE3                          L$262:
1AE3    E9 32 04                  JMP         L$311 
1AE6                          L$263:
1AE6    84 DB                     TEST        BL,BL 
1AE8    74 23                     JE          L$264 
1AEA    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1AED    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
1AF0    80 7D 47 02               CMP         byte ptr 0x47[DI],0x02 
1AF4    75 17                     JNE         L$264 
1AF6    80 7D 46 08               CMP         byte ptr 0x46[DI],0x08 
1AFA    75 11                     JNE         L$264 
1AFC    8A 45 3A                  MOV         AL,byte ptr 0x3a[DI] 
1AFF    84 C0                     TEST        AL,AL 
1B01    75 0A                     JNE         L$264 
1B03    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
1B06    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
1B09    30 E4                     XOR         AH,AH 
1B0B    EB 03                     JMP         L$266 
1B0D                          L$264:
1B0D    EB 71                     JMP         L$268 
1B0F                          L$265:
1B0F    40                        INC         AX 
1B10                          L$266:
1B10    8E 46 9E                  MOV         ES,word ptr -0x62[BP] 
1B13    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
1B16    26 C4 55 04               LES         DX,dword ptr ES:0x4[DI] 
1B1A    89 D7                     MOV         DI,DX 
1B1C    26 3B 05                  CMP         AX,word ptr ES:[DI] 
1B1F    73 B4                     JAE         L$261 
1B21    8A 17                     MOV         DL,byte ptr [BX] 
1B23    43                        INC         BX 
1B24    8A 0F                     MOV         CL,byte ptr [BX] 
1B26    43                        INC         BX 
1B27    8A 37                     MOV         DH,byte ptr [BX] 
1B29    88 76 E8                  MOV         byte ptr -0x18[BP],DH 
1B2C    30 F6                     XOR         DH,DH 
1B2E    D1 E2                     SHL         DX,0x01 
1B30    89 56 B0                  MOV         word ptr -0x50[BP],DX 
1B33    88 CA                     MOV         DL,CL 
1B35    30 F6                     XOR         DH,DH 
1B37    89 D1                     MOV         CX,DX 
1B39    D1 E1                     SHL         CX,0x01 
1B3B    D1 E1                     SHL         CX,0x01 
1B3D    43                        INC         BX 
1B3E    03 4E B0                  ADD         CX,word ptr -0x50[BP] 
1B41    01 D1                     ADD         CX,DX 
1B43    8A 56 E8                  MOV         DL,byte ptr -0x18[BP] 
1B46    01 CA                     ADD         DX,CX 
1B48    B1 03                     MOV         CL,0x03 
1B4A    D3 EA                     SHR         DX,CL 
1B4C    89 C1                     MOV         CX,AX 
1B4E    30 E5                     XOR         CH,AH 
1B50    80 E1 0F                  AND         CL,0x0f 
1B53    C4 7E D8                  LES         DI,dword ptr -0x28[BP] 
1B56    01 CF                     ADD         DI,CX 
1B58    26 3A 15                  CMP         DL,byte ptr ES:[DI] 
1B5B    76 06                     JBE         L$267 
1B5D    8A 56 F4                  MOV         DL,byte ptr -0xc[BP] 
1B60    08 56 F2                  OR          byte ptr -0xe[BP],DL 
1B63                          L$267:
1B63    D0 6E F4                  SHR         byte ptr -0xc[BP],0x01 
1B66    80 7E F4 00               CMP         byte ptr -0xc[BP],0x00 
1B6A    75 A3                     JNE         L$265 
1B6C    8A 56 F2                  MOV         DL,byte ptr -0xe[BP] 
1B6F    8E 46 E2                  MOV         ES,word ptr -0x1e[BP] 
1B72    26 88 14                  MOV         byte ptr ES:[SI],DL 
1B75    C6 46 F2 00               MOV         byte ptr -0xe[BP],0x00 
1B79    C6 46 F4 80               MOV         byte ptr -0xc[BP],0x80 
1B7D    46                        INC         SI 
1B7E    EB 8F                     JMP         L$265 
1B80                          L$268:
1B80    84 DB                     TEST        BL,BL 
1B82    74 1E                     JE          L$269 
1B84    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1B87    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
1B8A    80 7D 47 06               CMP         byte ptr 0x47[DI],0x06 
1B8E    75 12                     JNE         L$269 
1B90    80 7D 46 08               CMP         byte ptr 0x46[DI],0x08 
1B94    75 0C                     JNE         L$269 
1B96    8B 7E 9C                  MOV         DI,word ptr -0x64[BP] 
1B99    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
1B9C    31 C0                     XOR         AX,AX 
1B9E    B1 03                     MOV         CL,0x03 
1BA0    EB 04                     JMP         L$271 
1BA2                          L$269:
1BA2    E9 7F 00                  JMP         L$275 
1BA5                          L$270:
1BA5    40                        INC         AX 
1BA6                          L$271:
1BA6    8E 46 9E                  MOV         ES,word ptr -0x62[BP] 
1BA9    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1BAC    26 C4 57 04               LES         DX,dword ptr ES:0x4[BX] 
1BB0    89 D3                     MOV         BX,DX 
1BB2    26 3B 07                  CMP         AX,word ptr ES:[BX] 
1BB5    72 03                     JB          L$272 
1BB7    E9 1B FF                  JMP         L$261 
1BBA                          L$272:
1BBA    8A 15                     MOV         DL,byte ptr [DI] 
1BBC    47                        INC         DI 
1BBD    8A 1D                     MOV         BL,byte ptr [DI] 
1BBF    47                        INC         DI 
1BC0    8A 35                     MOV         DH,byte ptr [DI] 
1BC2    88 76 EA                  MOV         byte ptr -0x16[BP],DH 
1BC5    47                        INC         DI 
1BC6    8A 35                     MOV         DH,byte ptr [DI] 
1BC8    88 76 E4                  MOV         byte ptr -0x1c[BP],DH 
1BCB    30 F6                     XOR         DH,DH 
1BCD    D1 E2                     SHL         DX,0x01 
1BCF    89 56 B0                  MOV         word ptr -0x50[BP],DX 
1BD2    88 DA                     MOV         DL,BL 
1BD4    30 F6                     XOR         DH,DH 
1BD6    89 D3                     MOV         BX,DX 
1BD8    D1 E3                     SHL         BX,0x01 
1BDA    D1 E3                     SHL         BX,0x01 
1BDC    47                        INC         DI 
1BDD    03 5E B0                  ADD         BX,word ptr -0x50[BP] 
1BE0    01 D3                     ADD         BX,DX 
1BE2    8A 56 EA                  MOV         DL,byte ptr -0x16[BP] 
1BE5    01 DA                     ADD         DX,BX 
1BE7    D3 EA                     SHR         DX,CL 
1BE9    80 7E E4 80               CMP         byte ptr -0x1c[BP],0x80 
1BED    72 12                     JB          L$273 
1BEF    89 C3                     MOV         BX,AX 
1BF1    30 E7                     XOR         BH,AH 
1BF3    80 E3 0F                  AND         BL,0x0f 
1BF6    8E 46 DA                  MOV         ES,word ptr -0x26[BP] 
1BF9    03 5E D8                  ADD         BX,word ptr -0x28[BP] 
1BFC    26 3A 17                  CMP         DL,byte ptr ES:[BX] 
1BFF    76 06                     JBE         L$274 
1C01                          L$273:
1C01    8A 56 F4                  MOV         DL,byte ptr -0xc[BP] 
1C04    08 56 F2                  OR          byte ptr -0xe[BP],DL 
1C07                          L$274:
1C07    D0 6E F4                  SHR         byte ptr -0xc[BP],0x01 
1C0A    80 7E F4 00               CMP         byte ptr -0xc[BP],0x00 
1C0E    75 95                     JNE         L$270 
1C10    8A 56 F2                  MOV         DL,byte ptr -0xe[BP] 
1C13    8E 46 E2                  MOV         ES,word ptr -0x1e[BP] 
1C16    26 88 14                  MOV         byte ptr ES:[SI],DL 
1C19    C6 46 F2 00               MOV         byte ptr -0xe[BP],0x00 
1C1D    C6 46 F4 80               MOV         byte ptr -0xc[BP],0x80 
1C21    46                        INC         SI 
1C22    EB 81                     JMP         L$270 
1C24                          L$275:
1C24    84 DB                     TEST        BL,BL 
1C26    74 1C                     JE          L$276 
1C28    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1C2B    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
1C2E    80 7D 47 04               CMP         byte ptr 0x47[DI],0x04 
1C32    75 66                     JNE         L$282 
1C34    80 7D 46 08               CMP         byte ptr 0x46[DI],0x08 
1C38    75 60                     JNE         L$282 
1C3A    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
1C3D    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
1C40    31 C0                     XOR         AX,AX 
1C42    EB 03                     JMP         L$278 
1C44                          L$276:
1C44    EB 54                     JMP         L$282 
1C46                          L$277:
1C46    40                        INC         AX 
1C47                          L$278:
1C47    8E 46 9E                  MOV         ES,word ptr -0x62[BP] 
1C4A    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
1C4D    26 C4 55 04               LES         DX,dword ptr ES:0x4[DI] 
1C51    89 D7                     MOV         DI,DX 
1C53    26 3B 05                  CMP         AX,word ptr ES:[DI] 
1C56    72 03                     JB          L$279 
1C58    E9 7A FE                  JMP         L$261 
1C5B                          L$279:
1C5B    8A 17                     MOV         DL,byte ptr [BX] 
1C5D    43                        INC         BX 
1C5E    8A 37                     MOV         DH,byte ptr [BX] 
1C60    43                        INC         BX 
1C61    80 FE 80                  CMP         DH,0x80 
1C64    72 11                     JB          L$280 
1C66    89 C1                     MOV         CX,AX 
1C68    30 E5                     XOR         CH,AH 
1C6A    80 E1 0F                  AND         CL,0x0f 
1C6D    C4 7E D8                  LES         DI,dword ptr -0x28[BP] 
1C70    01 CF                     ADD         DI,CX 
1C72    26 3A 15                  CMP         DL,byte ptr ES:[DI] 
1C75    76 06                     JBE         L$281 
1C77                          L$280:
1C77    8A 56 F4                  MOV         DL,byte ptr -0xc[BP] 
1C7A    08 56 F2                  OR          byte ptr -0xe[BP],DL 
1C7D                          L$281:
1C7D    D0 6E F4                  SHR         byte ptr -0xc[BP],0x01 
1C80    80 7E F4 00               CMP         byte ptr -0xc[BP],0x00 
1C84    75 C0                     JNE         L$277 
1C86    8A 56 F2                  MOV         DL,byte ptr -0xe[BP] 
1C89    8E 46 E2                  MOV         ES,word ptr -0x1e[BP] 
1C8C    26 88 14                  MOV         byte ptr ES:[SI],DL 
1C8F    C6 46 F2 00               MOV         byte ptr -0xe[BP],0x00 
1C93    C6 46 F4 80               MOV         byte ptr -0xc[BP],0x80 
1C97    46                        INC         SI 
1C98    EB AC                     JMP         L$277 
1C9A                          L$282:
1C9A    84 DB                     TEST        BL,BL 
1C9C    74 2C                     JE          L$283 
1C9E    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1CA1    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1CA4    80 7F 47 03               CMP         byte ptr 0x47[BX],0x03 
1CA8    75 20                     JNE         L$283 
1CAA    80 7F 46 08               CMP         byte ptr 0x46[BX],0x08 
1CAE    75 1A                     JNE         L$283 
1CB0    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
1CB3    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
1CB6    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
1CB9    8A 47 14                  MOV         AL,byte ptr 0x14[BX] 
1CBC    84 C0                     TEST        AL,AL 
1CBE    75 0D                     JNE         L$284 
1CC0    30 E4                     XOR         AH,AH 
1CC2    89 46 D2                  MOV         word ptr -0x2e[BP],AX 
1CC5    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
1CC8    EB 09                     JMP         L$286 
1CCA                          L$283:
1CCA    E9 53 01                  JMP         L$301 
1CCD                          L$284:
1CCD    E9 99 00                  JMP         L$292 
1CD0                          L$285:
1CD0    FF 46 D2                  INC         word ptr -0x2e[BP] 
1CD3                          L$286:
1CD3    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1CD6    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1CD9    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
1CDC    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
1CDF    8B 46 D2                  MOV         AX,word ptr -0x2e[BP] 
1CE2    3B 07                     CMP         AX,word ptr [BX] 
1CE4    72 03                     JB          L$287 
1CE6    E9 EC FD                  JMP         L$261 
1CE9                          L$287:
1CE9    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
1CEC    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
1CEF    01 C3                     ADD         BX,AX 
1CF1    8A 27                     MOV         AH,byte ptr [BX] 
1CF3    30 C0                     XOR         AL,AL 
1CF5    88 E2                     MOV         DL,AH 
1CF7    30 F6                     XOR         DH,DH 
1CF9    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1CFC    89 FB                     MOV         BX,DI 
1CFE    3B 97 4A 04               CMP         DX,word ptr 0x44a[BX] 
1D02    73 2E                     JAE         L$288 
1D04    88 E0                     MOV         AL,AH 
1D06    30 E4                     XOR         AH,AH 
1D08    BA 03 00                  MOV         DX,0x0003 
1D0B    F7 EA                     IMUL        DX 
1D0D    01 C3                     ADD         BX,AX 
1D0F    8A 47 4A                  MOV         AL,byte ptr 0x4a[BX] 
1D12    8A 77 4B                  MOV         DH,byte ptr 0x4b[BX] 
1D15    8A 57 4C                  MOV         DL,byte ptr 0x4c[BX] 
1D18    30 E4                     XOR         AH,AH 
1D1A    89 C3                     MOV         BX,AX 
1D1C    D1 E3                     SHL         BX,0x01 
1D1E    88 F0                     MOV         AL,DH 
1D20    89 C1                     MOV         CX,AX 
1D22    D1 E1                     SHL         CX,0x01 
1D24    D1 E1                     SHL         CX,0x01 
1D26    01 CB                     ADD         BX,CX 
1D28    01 C3                     ADD         BX,AX 
1D2A    88 D0                     MOV         AL,DL 
1D2C    01 D8                     ADD         AX,BX 
1D2E    B1 03                     MOV         CL,0x03 
1D30    D3 E8                     SHR         AX,CL 
1D32                          L$288:
1D32    8B 5E D2                  MOV         BX,word ptr -0x2e[BP] 
1D35    30 FF                     XOR         BH,BH 
1D37    80 E3 0F                  AND         BL,0x0f 
1D3A    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
1D3D    03 5E D8                  ADD         BX,word ptr -0x28[BP] 
1D40    3A 07                     CMP         AL,byte ptr [BX] 
1D42    76 06                     JBE         L$289 
1D44    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
1D47    08 46 F2                  OR          byte ptr -0xe[BP],AL 
1D4A                          L$289:
1D4A    D0 6E F4                  SHR         byte ptr -0xc[BP],0x01 
1D4D    80 7E F4 00               CMP         byte ptr -0xc[BP],0x00 
1D51    74 03                     JE          L$291 
1D53                          L$290:
1D53    E9 7A FF                  JMP         L$285 
1D56                          L$291:
1D56    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
1D59    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
1D5C    88 04                     MOV         byte ptr [SI],AL 
1D5E    C6 46 F2 00               MOV         byte ptr -0xe[BP],0x00 
1D62    C6 46 F4 80               MOV         byte ptr -0xc[BP],0x80 
1D66    46                        INC         SI 
1D67    EB EA                     JMP         L$290 
1D69                          L$292:
1D69    C7 46 D6 00 00            MOV         word ptr -0x2a[BP],0x0000 
1D6E    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
1D71    EB 03                     JMP         L$294 
1D73                          L$293:
1D73    FF 46 D6                  INC         word ptr -0x2a[BP] 
1D76                          L$294:
1D76    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1D79    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1D7C    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
1D7F    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
1D82    8B 46 D6                  MOV         AX,word ptr -0x2a[BP] 
1D85    3B 07                     CMP         AX,word ptr [BX] 
1D87    72 03                     JB          L$295 
1D89    E9 49 FD                  JMP         L$261 
1D8C                          L$295:
1D8C    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
1D8F    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
1D92    01 C3                     ADD         BX,AX 
1D94    8A 1F                     MOV         BL,byte ptr [BX] 
1D96    30 C0                     XOR         AL,AL 
1D98    B4 FF                     MOV         AH,0xff 
1D9A    88 DA                     MOV         DL,BL 
1D9C    30 F6                     XOR         DH,DH 
1D9E    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1DA1    3B 95 4A 04               CMP         DX,word ptr 0x44a[DI] 
1DA5    73 3D                     JAE         L$296 
1DA7    88 5E B0                  MOV         byte ptr -0x50[BP],BL 
1DAA    88 46 B1                  MOV         byte ptr -0x4f[BP],AL 
1DAD    89 D0                     MOV         AX,DX 
1DAF    BA 03 00                  MOV         DX,0x0003 
1DB2    F7 EA                     IMUL        DX 
1DB4    89 FB                     MOV         BX,DI 
1DB6    01 C3                     ADD         BX,AX 
1DB8    8A 47 4A                  MOV         AL,byte ptr 0x4a[BX] 
1DBB    8A 57 4B                  MOV         DL,byte ptr 0x4b[BX] 
1DBE    8A 4F 4C                  MOV         CL,byte ptr 0x4c[BX] 
1DC1    30 E4                     XOR         AH,AH 
1DC3    89 C3                     MOV         BX,AX 
1DC5    D1 E3                     SHL         BX,0x01 
1DC7    88 D0                     MOV         AL,DL 
1DC9    89 C2                     MOV         DX,AX 
1DCB    D1 E2                     SHL         DX,0x01 
1DCD    D1 E2                     SHL         DX,0x01 
1DCF    01 DA                     ADD         DX,BX 
1DD1    01 C2                     ADD         DX,AX 
1DD3    88 C8                     MOV         AL,CL 
1DD5    01 D0                     ADD         AX,DX 
1DD7    B1 03                     MOV         CL,0x03 
1DD9    D3 E8                     SHR         AX,CL 
1DDB    89 FB                     MOV         BX,DI 
1DDD    03 5E B0                  ADD         BX,word ptr -0x50[BP] 
1DE0    8A A7 4A 03               MOV         AH,byte ptr 0x34a[BX] 
1DE4                          L$296:
1DE4    80 FC 80                  CMP         AH,0x80 
1DE7    72 12                     JB          L$297 
1DE9    8B 5E D6                  MOV         BX,word ptr -0x2a[BP] 
1DEC    30 FF                     XOR         BH,BH 
1DEE    80 E3 0F                  AND         BL,0x0f 
1DF1    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
1DF4    03 5E D8                  ADD         BX,word ptr -0x28[BP] 
1DF7    3A 07                     CMP         AL,byte ptr [BX] 
1DF9    76 06                     JBE         L$298 
1DFB                          L$297:
1DFB    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
1DFE    08 46 F2                  OR          byte ptr -0xe[BP],AL 
1E01                          L$298:
1E01    D0 6E F4                  SHR         byte ptr -0xc[BP],0x01 
1E04    80 7E F4 00               CMP         byte ptr -0xc[BP],0x00 
1E08    74 03                     JE          L$300 
1E0A                          L$299:
1E0A    E9 66 FF                  JMP         L$293 
1E0D                          L$300:
1E0D    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
1E10    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
1E13    88 04                     MOV         byte ptr [SI],AL 
1E15    C6 46 F2 00               MOV         byte ptr -0xe[BP],0x00 
1E19    C6 46 F4 80               MOV         byte ptr -0xc[BP],0x80 
1E1D    46                        INC         SI 
1E1E    EB EA                     JMP         L$299 
1E20                          L$301:
1E20    31 C0                     XOR         AX,AX 
1E22    89 46 C0                  MOV         word ptr -0x40[BP],AX 
1E25    89 46 CA                  MOV         word ptr -0x36[BP],AX 
1E28    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1E2B    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1E2E    8B 57 3C                  MOV         DX,word ptr 0x3c[BX] 
1E31    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
1E34    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
1E37    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
1E3A    8B 1F                     MOV         BX,word ptr [BX] 
1E3C    31 C9                     XOR         CX,CX 
1E3E    9A 00 00 00 00            CALL        __U4D 
1E43    89 46 AC                  MOV         word ptr -0x54[BP],AX 
1E46    89 56 B6                  MOV         word ptr -0x4a[BP],DX 
1E49    C7 46 C6 00 00            MOV         word ptr -0x3a[BP],0x0000 
1E4E    8B 7E A0                  MOV         DI,word ptr -0x60[BP] 
1E51    EB 0F                     JMP         L$303 
1E53                          L$302:
1E53    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
1E56    01 46 C0                  ADD         word ptr -0x40[BP],AX 
1E59    8B 46 B6                  MOV         AX,word ptr -0x4a[BP] 
1E5C    11 46 CA                  ADC         word ptr -0x36[BP],AX 
1E5F    FF 46 C6                  INC         word ptr -0x3a[BP] 
1E62                          L$303:
1E62    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1E65    8B 5E A0                  MOV         BX,word ptr -0x60[BP] 
1E68    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
1E6B    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
1E6E    8B 46 C6                  MOV         AX,word ptr -0x3a[BP] 
1E71    3B 07                     CMP         AX,word ptr [BX] 
1E73    72 03                     JB          L$304 
1E75    E9 92 00                  JMP         L$310 
1E78                          L$304:
1E78    8B 56 CA                  MOV         DX,word ptr -0x36[BP] 
1E7B    8E 5E 9E                  MOV         DS,word ptr -0x62[BP] 
1E7E    89 FB                     MOV         BX,DI 
1E80    3B 57 3C                  CMP         DX,word ptr 0x3c[BX] 
1E83    72 04                     JB          L$305 
1E85    8B 57 3C                  MOV         DX,word ptr 0x3c[BX] 
1E88    4A                        DEC         DX 
1E89                          L$305:
1E89    8D 5E FE                  LEA         BX,-0x2[BP] 
1E8C    16                        PUSH        SS 
1E8D    53                        PUSH        BX 
1E8E    8D 5E EC                  LEA         BX,-0x14[BP] 
1E91    16                        PUSH        SS 
1E92    53                        PUSH        BX 
1E93    8D 5E E6                  LEA         BX,-0x1a[BP] 
1E96    16                        PUSH        SS 
1E97    53                        PUSH        BX 
1E98    8D 5E F0                  LEA         BX,-0x10[BP] 
1E9B    16                        PUSH        SS 
1E9C    53                        PUSH        BX 
1E9D    52                        PUSH        DX 
1E9E    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
1EA1    8B 4E 9A                  MOV         CX,word ptr -0x66[BP] 
1EA4    8B 46 A0                  MOV         AX,word ptr -0x60[BP] 
1EA7    8B 56 9E                  MOV         DX,word ptr -0x62[BP] 
1EAA    0E                        PUSH        CS 
1EAB    E8 00 00                  CALL        void far PngDecoder::GetSourcePixel( char unsigned far *, short unsigned, char unsigned far &, char unsigned far &, char unsigned far &, char unsigned far & ) 
1EAE    8A 46 F0                  MOV         AL,byte ptr -0x10[BP] 
1EB1    30 E4                     XOR         AH,AH 
1EB3    89 C3                     MOV         BX,AX 
1EB5    D1 E3                     SHL         BX,0x01 
1EB7    8A 46 E6                  MOV         AL,byte ptr -0x1a[BP] 
1EBA    89 C2                     MOV         DX,AX 
1EBC    D1 E2                     SHL         DX,0x01 
1EBE    D1 E2                     SHL         DX,0x01 
1EC0    01 DA                     ADD         DX,BX 
1EC2    01 C2                     ADD         DX,AX 
1EC4    8A 46 EC                  MOV         AL,byte ptr -0x14[BP] 
1EC7    01 D0                     ADD         AX,DX 
1EC9    B1 03                     MOV         CL,0x03 
1ECB    D3 E8                     SHR         AX,CL 
1ECD    80 7E FE 80               CMP         byte ptr -0x2[BP],0x80 
1ED1    72 12                     JB          L$306 
1ED3    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
1ED6    30 FF                     XOR         BH,BH 
1ED8    80 E3 0F                  AND         BL,0x0f 
1EDB    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
1EDE    03 5E D8                  ADD         BX,word ptr -0x28[BP] 
1EE1    3A 07                     CMP         AL,byte ptr [BX] 
1EE3    76 06                     JBE         L$307 
1EE5                          L$306:
1EE5    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
1EE8    08 46 F2                  OR          byte ptr -0xe[BP],AL 
1EEB                          L$307:
1EEB    D0 6E F4                  SHR         byte ptr -0xc[BP],0x01 
1EEE    80 7E F4 00               CMP         byte ptr -0xc[BP],0x00 
1EF2    74 03                     JE          L$309 
1EF4                          L$308:
1EF4    E9 5C FF                  JMP         L$302 
1EF7                          L$309:
1EF7    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
1EFA    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
1EFD    88 04                     MOV         byte ptr [SI],AL 
1EFF    C6 46 F2 00               MOV         byte ptr -0xe[BP],0x00 
1F03    C6 46 F4 80               MOV         byte ptr -0xc[BP],0x80 
1F07    46                        INC         SI 
1F08    EB EA                     JMP         L$308 
1F0A                          L$310:
1F0A    80 7E F4 80               CMP         byte ptr -0xc[BP],0x80 
1F0E    74 08                     JE          L$311 
1F10    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
1F13    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
1F16    88 04                     MOV         byte ptr [SI],AL 
1F18                          L$311:
1F18    8C D2                     MOV         DX,SS 
1F1A    8D 46 A2                  LEA         AX,-0x5e[BP] 
1F1D    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
1F22    E9 D8 E6                  JMP         L$67 

Routine Size: 2624 bytes,    Routine Base: Png_TEXT + 14E5

1F25                          void far PngDecoder::GetSourcePixel( char unsigned far *, short unsigned, char unsigned far &, char unsigned far &, char unsigned far &, char unsigned far & ):
1F25    56                        PUSH        SI 
1F26    57                        PUSH        DI 
1F27    55                        PUSH        BP 
1F28    89 E5                     MOV         BP,SP 
1F2A    83 EC 0E                  SUB         SP,0x000e 
1F2D    89 C6                     MOV         SI,AX 
1F2F    89 56 F2                  MOV         word ptr -0xe[BP],DX 
1F32    89 5E FE                  MOV         word ptr -0x2[BP],BX 
1F35    8E D9                     MOV         DS,CX 
1F37    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1F3A    8B 7E 14                  MOV         DI,word ptr 0x14[BP] 
1F3D    C4 5E 18                  LES         BX,dword ptr 0x18[BP] 
1F40    26 C6 07 FF               MOV         byte ptr ES:[BX],0xff 
1F44    8E C2                     MOV         ES,DX 
1F46    26 8A 54 47               MOV         DL,byte ptr ES:0x47[SI] 
1F4A    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
1F4D    01 C3                     ADD         BX,AX 
1F4F    89 5E F8                  MOV         word ptr -0x8[BP],BX 
1F52    89 C3                     MOV         BX,AX 
1F54    D1 E3                     SHL         BX,0x01 
1F56    89 4E FC                  MOV         word ptr -0x4[BP],CX 
1F59    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
1F5C    01 D9                     ADD         CX,BX 
1F5E    80 FA 03                  CMP         DL,0x03 
1F61    72 3F                     JB          L$315 
1F63    76 40                     JBE         L$316 
1F65    80 FA 06                  CMP         DL,0x06 
1F68    74 05                     JE          L$312 
1F6A    80 FA 04                  CMP         DL,0x04 
1F6D    74 39                     JE          L$317 
1F6F                          L$312:
1F6F    E9 89 02                  JMP         L$337 
1F72                          L$313:
1F72    26 80 7C 46 10            CMP         byte ptr ES:0x46[SI],0x10 
1F77    75 1B                     JNE         L$314 
1F79    89 CB                     MOV         BX,CX 
1F7B    8A 27                     MOV         AH,byte ptr [BX] 
1F7D    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
1F80    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1F83    8E 5E 16                  MOV         DS,word ptr 0x16[BP] 
1F86    88 25                     MOV         byte ptr [DI],AH 
1F88    C5 5E 10                  LDS         BX,dword ptr 0x10[BP] 
1F8B    88 27                     MOV         byte ptr [BX],AH 
1F8D    C5 5E 0C                  LDS         BX,dword ptr 0xc[BP] 
1F90    88 27                     MOV         byte ptr [BX],AH 
1F92    EB 54                     JMP         L$320 
1F94                          L$314:
1F94    26 80 7C 46 08            CMP         byte ptr ES:0x46[SI],0x08 
1F99    75 10                     JNE         L$318 
1F9B    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
1F9E    8A 07                     MOV         AL,byte ptr [BX] 
1FA0    EB 1E                     JMP         L$319 
1FA2                          L$315:
1FA2    E9 47 02                  JMP         L$335 
1FA5                          L$316:
1FA5    E9 4D 01                  JMP         L$327 
1FA8                          L$317:
1FA8    E9 D2 01                  JMP         L$332 
1FAB                          L$318:
1FAB    26 8A 5C 46               MOV         BL,byte ptr ES:0x46[SI] 
1FAF    30 FF                     XOR         BH,BH 
1FB1    53                        PUSH        BX 
1FB2    50                        PUSH        AX 
1FB3    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
1FB6    8C D9                     MOV         CX,DS 
1FB8    89 F0                     MOV         AX,SI 
1FBA    8C C2                     MOV         DX,ES 
1FBC    0E                        PUSH        CS 
1FBD    E8 00 00                  CALL        char unsigned far PngDecoder::GetPackedSample( char unsigned far *, short unsigned, char unsigned ) 
1FC0                          L$319:
1FC0    30 E4                     XOR         AH,AH 
1FC2    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1FC5    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
1FC8    8A 4C 46                  MOV         CL,byte ptr 0x46[SI] 
1FCB    30 ED                     XOR         CH,CH 
1FCD    88 C3                     MOV         BL,AL 
1FCF    30 FF                     XOR         BH,BH 
1FD1    89 F0                     MOV         AX,SI 
1FD3    8C DA                     MOV         DX,DS 
1FD5    0E                        PUSH        CS 
1FD6    E8 CE 02                  CALL        char unsigned far PngDecoder::ScaleSample( char unsigned, char unsigned ) 
1FD9    8E 5E 16                  MOV         DS,word ptr 0x16[BP] 
1FDC    88 05                     MOV         byte ptr [DI],AL 
1FDE    C5 5E 10                  LDS         BX,dword ptr 0x10[BP] 
1FE1    88 07                     MOV         byte ptr [BX],AL 
1FE3    C5 5E 0C                  LDS         BX,dword ptr 0xc[BP] 
1FE6    88 07                     MOV         byte ptr [BX],AL 
1FE8                          L$320:
1FE8    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
1FEB    80 7C 3A 00               CMP         byte ptr 0x3a[SI],0x00 
1FEF    74 0F                     JE          L$322 
1FF1    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1FF4    3B 84 4E 04               CMP         AX,word ptr 0x44e[SI] 
1FF8                          L$321:
1FF8    75 06                     JNE         L$322 
1FFA    C5 5E 18                  LDS         BX,dword ptr 0x18[BP] 
1FFD    C6 07 00                  MOV         byte ptr [BX],0x00 
2000                          L$322:
2000    89 EC                     MOV         SP,BP 
2002    5D                        POP         BP 
2003    5F                        POP         DI 
2004    5E                        POP         SI 
2005    CA 12 00                  RETF        0x0012 
2008                          L$323:
2008    26 80 7C 46 10            CMP         byte ptr ES:0x46[SI],0x10 
200D    75 64                     JNE         L$324 
200F    BB 06 00                  MOV         BX,0x0006 
2012    F7 E3                     MUL         BX 
2014    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
2017    01 C3                     ADD         BX,AX 
2019    89 5E F4                  MOV         word ptr -0xc[BP],BX 
201C    8A 2F                     MOV         CH,byte ptr [BX] 
201E    8A 4F 01                  MOV         CL,byte ptr 0x1[BX] 
2021    89 4E F6                  MOV         word ptr -0xa[BP],CX 
2024    8A 67 02                  MOV         AH,byte ptr 0x2[BX] 
2027    30 C0                     XOR         AL,AL 
2029    8A 4F 03                  MOV         CL,byte ptr 0x3[BX] 
202C    89 C2                     MOV         DX,AX 
202E    88 CA                     MOV         DL,CL 
2030    8A 6F 04                  MOV         CH,byte ptr 0x4[BX] 
2033    8A 4F 05                  MOV         CL,byte ptr 0x5[BX] 
2036    8A 07                     MOV         AL,byte ptr [BX] 
2038    C4 5E 0C                  LES         BX,dword ptr 0xc[BP] 
203B    26 88 07                  MOV         byte ptr ES:[BX],AL 
203E    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
2041    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
2044    C4 5E 10                  LES         BX,dword ptr 0x10[BP] 
2047    26 88 07                  MOV         byte ptr ES:[BX],AL 
204A    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
204D    8A 47 04                  MOV         AL,byte ptr 0x4[BX] 
2050    8E 5E 16                  MOV         DS,word ptr 0x16[BP] 
2053    88 05                     MOV         byte ptr [DI],AL 
2055    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
2058    80 7C 3A 00               CMP         byte ptr 0x3a[SI],0x00 
205C    74 A2                     JE          L$322 
205E    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2061    3B 84 50 04               CMP         AX,word ptr 0x450[SI] 
2065    75 99                     JNE         L$322 
2067    3B 94 52 04               CMP         DX,word ptr 0x452[SI] 
206B    75 93                     JNE         L$322 
206D    3B 8C 54 04               CMP         CX,word ptr 0x454[SI] 
2071    EB 85                     JMP         L$321 
2073                          L$324:
2073    BB 03 00                  MOV         BX,0x0003 
2076    F7 E3                     MUL         BX 
2078    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
207B    01 C2                     ADD         DX,AX 
207D    89 D3                     MOV         BX,DX 
207F    8A 07                     MOV         AL,byte ptr [BX] 
2081    C4 5E 0C                  LES         BX,dword ptr 0xc[BP] 
2084    26 88 07                  MOV         byte ptr ES:[BX],AL 
2087    89 D3                     MOV         BX,DX 
2089    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
208C    C4 5E 10                  LES         BX,dword ptr 0x10[BP] 
208F    26 88 07                  MOV         byte ptr ES:[BX],AL 
2092    89 D3                     MOV         BX,DX 
2094    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
2097    8E 5E 16                  MOV         DS,word ptr 0x16[BP] 
209A    88 05                     MOV         byte ptr [DI],AL 
209C    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
209F    80 7C 3A 00               CMP         byte ptr 0x3a[SI],0x00 
20A3    75 03                     JNE         L$326 
20A5                          L$325:
20A5    E9 58 FF                  JMP         L$322 
20A8                          L$326:
20A8    81 BC 50 04 FF 00         CMP         word ptr 0x450[SI],0x00ff 
20AE    77 F5                     JA          L$325 
20B0    81 BC 52 04 FF 00         CMP         word ptr 0x452[SI],0x00ff 
20B6    77 ED                     JA          L$325 
20B8    81 BC 54 04 FF 00         CMP         word ptr 0x454[SI],0x00ff 
20BE    77 E5                     JA          L$325 
20C0    C5 5E 0C                  LDS         BX,dword ptr 0xc[BP] 
20C3    8A 07                     MOV         AL,byte ptr [BX] 
20C5    30 E4                     XOR         AH,AH 
20C7    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
20CA    3B 84 50 04               CMP         AX,word ptr 0x450[SI] 
20CE    75 D5                     JNE         L$325 
20D0    06                        PUSH        ES 
20D1    1F                        POP         DS 
20D2    8B 5E 10                  MOV         BX,word ptr 0x10[BP] 
20D5    8A 07                     MOV         AL,byte ptr [BX] 
20D7    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
20DA    3B 84 52 04               CMP         AX,word ptr 0x452[SI] 
20DE    75 C5                     JNE         L$325 
20E0    8E 5E 16                  MOV         DS,word ptr 0x16[BP] 
20E3    8A 05                     MOV         AL,byte ptr [DI] 
20E5    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
20E8    3B 84 54 04               CMP         AX,word ptr 0x454[SI] 
20EC    75 B7                     JNE         L$325 
20EE    C5 5E 18                  LDS         BX,dword ptr 0x18[BP] 
20F1    88 27                     MOV         byte ptr [BX],AH 
20F3    EB B0                     JMP         L$325 
20F5                          L$327:
20F5    26 80 7C 46 08            CMP         byte ptr ES:0x46[SI],0x08 
20FA    75 07                     JNE         L$328 
20FC    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
20FF    8A 0F                     MOV         CL,byte ptr [BX] 
2101    EB 17                     JMP         L$329 
2103                          L$328:
2103    26 8A 5C 46               MOV         BL,byte ptr ES:0x46[SI] 
2107    30 FF                     XOR         BH,BH 
2109    53                        PUSH        BX 
210A    50                        PUSH        AX 
210B    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
210E    8C D9                     MOV         CX,DS 
2110    89 F0                     MOV         AX,SI 
2112    8C C2                     MOV         DX,ES 
2114    0E                        PUSH        CS 
2115    E8 00 00                  CALL        char unsigned far PngDecoder::GetPackedSample( char unsigned far *, short unsigned, char unsigned ) 
2118    88 C1                     MOV         CL,AL 
211A                          L$329:
211A    88 C8                     MOV         AL,CL 
211C    30 E4                     XOR         AH,AH 
211E    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
2121    3B 84 4A 04               CMP         AX,word ptr 0x44a[SI] 
2125    73 3E                     JAE         L$331 
2127    30 ED                     XOR         CH,CH 
2129    BB 03 00                  MOV         BX,0x0003 
212C    F7 EB                     IMUL        BX 
212E    89 F2                     MOV         DX,SI 
2130    01 C2                     ADD         DX,AX 
2132    89 D3                     MOV         BX,DX 
2134    8A 47 4A                  MOV         AL,byte ptr 0x4a[BX] 
2137    C4 5E 0C                  LES         BX,dword ptr 0xc[BP] 
213A    26 88 07                  MOV         byte ptr ES:[BX],AL 
213D    89 D3                     MOV         BX,DX 
213F    8A 47 4B                  MOV         AL,byte ptr 0x4b[BX] 
2142    C4 5E 10                  LES         BX,dword ptr 0x10[BP] 
2145    26 88 07                  MOV         byte ptr ES:[BX],AL 
2148    89 D3                     MOV         BX,DX 
214A    8A 47 4C                  MOV         AL,byte ptr 0x4c[BX] 
214D    8E 5E 16                  MOV         DS,word ptr 0x16[BP] 
2150    88 05                     MOV         byte ptr [DI],AL 
2152    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
2155    89 F3                     MOV         BX,SI 
2157    01 CB                     ADD         BX,CX 
2159    8A 87 4A 03               MOV         AL,byte ptr 0x34a[BX] 
215D                          L$330:
215D    C5 5E 18                  LDS         BX,dword ptr 0x18[BP] 
2160    88 07                     MOV         byte ptr [BX],AL 
2162    E9 9B FE                  JMP         L$322 
2165                          L$331:
2165    8E 5E 16                  MOV         DS,word ptr 0x16[BP] 
2168    88 25                     MOV         byte ptr [DI],AH 
216A    C5 5E 10                  LDS         BX,dword ptr 0x10[BP] 
216D    88 27                     MOV         byte ptr [BX],AH 
216F    C5 5E 0C                  LDS         BX,dword ptr 0xc[BP] 
2172    88 27                     MOV         byte ptr [BX],AH 
2174    C5 5E 18                  LDS         BX,dword ptr 0x18[BP] 
2177    C6 07 FF                  MOV         byte ptr [BX],0xff 
217A    E9 83 FE                  JMP         L$322 
217D                          L$332:
217D    26 80 7C 46 10            CMP         byte ptr ES:0x46[SI],0x10 
2182    75 22                     JNE         L$333 
2184    D1 E0                     SHL         AX,0x01 
2186    D1 E0                     SHL         AX,0x01 
2188    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
218B    01 C3                     ADD         BX,AX 
218D    8A 07                     MOV         AL,byte ptr [BX] 
218F    8E 46 16                  MOV         ES,word ptr 0x16[BP] 
2192    26 88 05                  MOV         byte ptr ES:[DI],AL 
2195    C4 76 10                  LES         SI,dword ptr 0x10[BP] 
2198    26 88 04                  MOV         byte ptr ES:[SI],AL 
219B    C4 76 0C                  LES         SI,dword ptr 0xc[BP] 
219E    26 88 04                  MOV         byte ptr ES:[SI],AL 
21A1    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
21A4    EB B7                     JMP         L$330 
21A6                          L$333:
21A6    89 CB                     MOV         BX,CX 
21A8    8A 07                     MOV         AL,byte ptr [BX] 
21AA    8E 5E 16                  MOV         DS,word ptr 0x16[BP] 
21AD    88 05                     MOV         byte ptr [DI],AL 
21AF    C5 5E 10                  LDS         BX,dword ptr 0x10[BP] 
21B2    88 07                     MOV         byte ptr [BX],AL 
21B4    C5 5E 0C                  LDS         BX,dword ptr 0xc[BP] 
21B7    88 07                     MOV         byte ptr [BX],AL 
21B9    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
21BC    89 CB                     MOV         BX,CX 
21BE    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
21C1    EB 9A                     JMP         L$330 
21C3                          L$334:
21C3    D1 E0                     SHL         AX,0x01 
21C5    D1 E0                     SHL         AX,0x01 
21C7    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
21CA    01 C3                     ADD         BX,AX 
21CC    8A 07                     MOV         AL,byte ptr [BX] 
21CE    C4 76 0C                  LES         SI,dword ptr 0xc[BP] 
21D1    26 88 04                  MOV         byte ptr ES:[SI],AL 
21D4    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
21D7    C4 76 10                  LES         SI,dword ptr 0x10[BP] 
21DA    26 88 04                  MOV         byte ptr ES:[SI],AL 
21DD    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
21E0    8E 46 16                  MOV         ES,word ptr 0x16[BP] 
21E3    26 88 05                  MOV         byte ptr ES:[DI],AL 
21E6    8A 47 03                  MOV         AL,byte ptr 0x3[BX] 
21E9    E9 71 FF                  JMP         L$330 
21EC                          L$335:
21EC    80 FA 02                  CMP         DL,0x02 
21EF    75 03                     JNE         L$336 
21F1    E9 14 FE                  JMP         L$323 
21F4                          L$336:
21F4    84 D2                     TEST        DL,DL 
21F6    75 03                     JNE         L$337 
21F8    E9 77 FD                  JMP         L$313 
21FB                          L$337:
21FB    8E 46 F2                  MOV         ES,word ptr -0xe[BP] 
21FE    26 80 7C 46 10            CMP         byte ptr ES:0x46[SI],0x10 
2203    75 BE                     JNE         L$334 
2205    B1 03                     MOV         CL,0x03 
2207    D3 E0                     SHL         AX,CL 
2209    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
220C    01 C3                     ADD         BX,AX 
220E    8A 07                     MOV         AL,byte ptr [BX] 
2210    C4 76 0C                  LES         SI,dword ptr 0xc[BP] 
2213    26 88 04                  MOV         byte ptr ES:[SI],AL 
2216    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
2219    C4 76 10                  LES         SI,dword ptr 0x10[BP] 
221C    26 88 04                  MOV         byte ptr ES:[SI],AL 
221F    8A 47 04                  MOV         AL,byte ptr 0x4[BX] 
2222    8E 46 16                  MOV         ES,word ptr 0x16[BP] 
2225    26 88 05                  MOV         byte ptr ES:[DI],AL 
2228    8A 47 06                  MOV         AL,byte ptr 0x6[BX] 
222B    E9 2F FF                  JMP         L$330 

Routine Size: 777 bytes,    Routine Base: Png_TEXT + 1F25

222E                          char unsigned far PngDecoder::GetPackedSample( char unsigned far *, short unsigned, char unsigned ):
222E    56                        PUSH        SI 
222F    55                        PUSH        BP 
2230    89 E5                     MOV         BP,SP 
2232    50                        PUSH        AX 
2233    89 DE                     MOV         SI,BX 
2235    8E D9                     MOV         DS,CX 
2237    8A 5E 0A                  MOV         BL,byte ptr 0xa[BP] 
223A    30 FF                     XOR         BH,BH 
223C    8B 46 08                  MOV         AX,word ptr 0x8[BP] 
223F    31 D2                     XOR         DX,DX 
2241    31 C9                     XOR         CX,CX 
2243    9A 00 00 00 00            CALL        __U4M 
2248    89 46 FE                  MOV         word ptr -0x2[BP],AX 
224B    B9 03 00                  MOV         CX,0x0003 
224E                          L$338:
224E    D1 EA                     SHR         DX,0x01 
2250    D1 D8                     RCR         AX,0x01 
2252    E2 FA                     LOOP        L$338 
2254    89 F3                     MOV         BX,SI 
2256    01 C3                     ADD         BX,AX 
2258    8A 07                     MOV         AL,byte ptr [BX] 
225A    B2 08                     MOV         DL,0x08 
225C    2A 56 0A                  SUB         DL,byte ptr 0xa[BP] 
225F    8A 66 FE                  MOV         AH,byte ptr -0x2[BP] 
2262    80 E4 07                  AND         AH,0x07 
2265    28 E2                     SUB         DL,AH 
2267    8A 4E 0A                  MOV         CL,byte ptr 0xa[BP] 
226A    B6 01                     MOV         DH,0x01 
226C    D2 E6                     SHL         DH,CL 
226E    FE CE                     DEC         DH 
2270    30 E4                     XOR         AH,AH 
2272    88 D1                     MOV         CL,DL 
2274    89 C3                     MOV         BX,AX 
2276    D3 FB                     SAR         BX,CL 
2278    88 F0                     MOV         AL,DH 
227A    20 D8                     AND         AL,BL 
227C    89 EC                     MOV         SP,BP 
227E    5D                        POP         BP 
227F    E9 87 E8                  JMP         L$121 
2282                          L$339:
2282    88 DF                     MOV         BH,BL 
2284    D2 E7                     SHL         BH,CL 
2286    08 FB                     OR          BL,BH 
2288                          L$340:
2288    88 D8                     MOV         AL,BL 
228A    CB                        RETF        
228B                          L$341:
228B    80 E3 03                  AND         BL,0x03 
228E    30 FF                     XOR         BH,BH 
2290    36 8A 9F 00 00            MOV         BL,byte ptr SS:char unsigned const far PngDecoder::char unsigned far ScaleSample( char unsigned, char unsigned )::.0::scale2[][BX] 
2295    88 D8                     MOV         AL,BL 
2297    CB                        RETF        
2298                          L$342:
2298    84 DB                     TEST        BL,BL 
229A    74 06                     JE          L$343 
229C    BB FF 00                  MOV         BX,0x00ff 
229F    88 D8                     MOV         AL,BL 
22A1    CB                        RETF        
22A2                          L$343:
22A2    30 FF                     XOR         BH,BH 
22A4    88 D8                     MOV         AL,BL 
22A6    CB                        RETF        

Routine Size: 121 bytes,    Routine Base: Png_TEXT + 222E

22A7                          char unsigned far PngDecoder::ScaleSample( char unsigned, char unsigned ):
22A7    80 F9 02                  CMP         CL,0x02 
22AA    72 0E                     JB          L$344 
22AC    76 DD                     JBE         L$341 
22AE    80 F9 08                  CMP         CL,0x08 
22B1    74 D5                     JE          L$340 
22B3    80 F9 04                  CMP         CL,0x04 
22B6    74 CA                     JE          L$339 
22B8    EB 05                     JMP         L$345 
22BA                          L$344:
22BA    80 F9 01                  CMP         CL,0x01 
22BD    74 D9                     JE          L$342 
22BF                          L$345:
22BF    30 DB                     XOR         BL,BL 
22C1    88 D8                     MOV         AL,BL 
22C3    CB                        RETF        

Routine Size: 29 bytes,    Routine Base: Png_TEXT + 22A7

22C4                          char unsigned far PngDecoder::MapColour( char unsigned, char unsigned, char unsigned, int ):
22C4    55                        PUSH        BP 
22C5    89 E5                     MOV         BP,SP 
22C7    88 CA                     MOV         DL,CL 
22C9    30 FF                     XOR         BH,BH 
22CB    8B 46 08                  MOV         AX,word ptr 0x8[BP] 
22CE    01 D8                     ADD         AX,BX 
22D0    30 F6                     XOR         DH,DH 
22D2    03 56 08                  ADD         DX,word ptr 0x8[BP] 
22D5    8A 5E 06                  MOV         BL,byte ptr 0x6[BP] 
22D8    03 5E 08                  ADD         BX,word ptr 0x8[BP] 
22DB    85 C0                     TEST        AX,AX 
22DD    7D 04                     JGE         L$346 
22DF    31 C0                     XOR         AX,AX 
22E1    EB 08                     JMP         L$347 
22E3                          L$346:
22E3    3D FF 00                  CMP         AX,0x00ff 
22E6    7E 03                     JLE         L$347 
22E8    B8 FF 00                  MOV         AX,0x00ff 
22EB                          L$347:
22EB    85 D2                     TEST        DX,DX 
22ED    7D 04                     JGE         L$348 
22EF    31 D2                     XOR         DX,DX 
22F1    EB 09                     JMP         L$349 
22F3                          L$348:
22F3    81 FA FF 00               CMP         DX,0x00ff 
22F7    7E 03                     JLE         L$349 
22F9    BA FF 00                  MOV         DX,0x00ff 
22FC                          L$349:
22FC    85 DB                     TEST        BX,BX 
22FE    7D 04                     JGE         L$350 
2300    31 DB                     XOR         BX,BX 
2302    EB 09                     JMP         L$351 
2304                          L$350:
2304    81 FB FF 00               CMP         BX,0x00ff 
2308    7E 03                     JLE         L$351 
230A    BB FF 00                  MOV         BX,0x00ff 
230D                          L$351:
230D    81 E2 E0 00               AND         DX,0x00e0 
2311    B1 03                     MOV         CL,0x03 
2313    D3 FA                     SAR         DX,CL 
2315    25 E0 00                  AND         AX,0x00e0 
2318    09 C2                     OR          DX,AX 
231A    81 E3 C0 00               AND         BX,0x00c0 
231E    B1 06                     MOV         CL,0x06 
2320    D3 FB                     SAR         BX,CL 
2322    09 DA                     OR          DX,BX 
2324    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
2329    C5 4F 0C                  LDS         CX,dword ptr 0xc[BX] 
232C    89 CB                     MOV         BX,CX 
232E    01 D3                     ADD         BX,DX 
2330    8A 07                     MOV         AL,byte ptr [BX] 
2332    5D                        POP         BP 
2333    CA 04 00                  RETF        0x0004 

Routine Size: 114 bytes,    Routine Base: Png_TEXT + 22C4

No disassembly errors

List of external references

SYMBOL
-------
__U4D			04CA 07C3 0B60 0B73 148B 14AD 196D 1E3F 
__U4M			0722 0786 07E9 08E6 147D 14A4 2244 
AppConfig far App::config
			0176 0E0B 0E84 0EF9 0FA2 1047 
bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned )
			02B0 034F 0578 
bool far PngDecoder::AllocateOutputImage()
			0874 
bool far PngDecoder::AppendIDAT( char unsigned far *, int unsigned )
			0ADD 
bool far PngDecoder::BeginImage()
			0596 
bool far PngDecoder::DecodeImage()
			048B 
bool far PngDecoder::EnsureCompressedCapacity( long unsigned )
			0CEF 
bool far PngDecoder::ProcessChunkData( char unsigned far * far *, int unsigned far & )
			05BA 
bool far PngDecoder::ProcessPalette( char unsigned far * far *, int unsigned far & )
			0A98 
bool far PngDecoder::ProcessTransparency( char unsigned far * far *, int unsigned far & )
			0AAC 
bool far PngDecoder::UnfilterScanlines( char unsigned far * )
			1014 
char signed const far ImageDecoder::colourDitherMatrix[]
			15BB 163F 170E 1776 186D 18D0 1999 
char unsigned const far ImageDecoder::greyDitherMatrix[]
			1A63 
char unsigned const far PngDecoder::char unsigned far ScaleSample( char unsigned, char unsigned )::.0::scale2[]
			2293 
char unsigned far PngDecoder::GetPackedSample( char unsigned far *, short unsigned, char unsigned )
			1FBE 2116 
char unsigned far PngDecoder::MapColour( char unsigned, char unsigned, char unsigned, int )
			15CD 1655 1728 1789 1883 18E6 19B5 
char unsigned far PngPaethPredictor( char unsigned, char unsigned, char unsigned )
			1367 
char unsigned far pngSignature[]
			02BD 
clock_			0DD6 0DFE 0E77 0EEC 0F95 102E 
free_			021C 0241 0266 1002 1029 
inflate_zlib_		0F79 
int unsigned far PngMinSize( int unsigned, int unsigned )
			05DA 
malloc_			0ED4 114B 115E 
MemBlockAllocator far MemoryManager::pageBlockAllocator
			08F1 0971 
MemBlockHandle far MemBlockAllocator::Allocate( short unsigned )
			08F9 0979 
memcmp_			02C7 03AD 03CF 03F0 0412 0434 
memcpy_			0D13 13EE 
memset_			0151 0162 0A5A 0F5E 119E 
realloc_		0D96 
VideoDriver far * far Platform::video
			1893 1945 2327 
void (far * const far __vftbl[])()
			0099 009E 
void (far * const far __vftbl[])()
			0141 0146 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			094A 09F9 0A26 1509 1536 
void far App::LogNetworkStats( char const far *, ... )
			01D8 0E5C 0FF4 10D7 1122 
void far ImageDecoder::CalculateImageDimensions( int, int )
			0857 
void far MemBlockHandle::Commit()
			09C1 0A64 1F1E 
void far PngDecoder::Cleanup()
			01E5 01F8 
void far PngDecoder::EmitRow( char unsigned far *, int )
			145C 14C7 
void far PngDecoder::EmitSourceRow( char unsigned far *, short unsigned )
			139B 
void far PngDecoder::FinishSuccess()
			0498 
void far PngDecoder::GetSourcePixel( char unsigned far *, short unsigned, char unsigned far &, char unsigned far &, char unsigned far &, char unsigned far & )
			1A14 1EAC 
void far PngDecoder::SetError()
			02D6 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 PARA USE16 00000004 bytes
0000                          char unsigned const far PngDecoder::char unsigned far ScaleSample( char unsigned, char unsigned )::.0::scale2[]:
0000    00 55 AA FF                                     .U..

Segment: _DATA PARA USE16 00000008 bytes
0000                          char unsigned far pngSignature[]:
0000    89 50 4E 47 0D 0A 1A 0A                         .PNG....

Segment: _BSS PARA USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Png_DATA1 PARA USE16 00000000 bytes

Segment: Png_DATA2 BYTE USE16 00000896 bytes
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
01F8    50 6E 67 2E 63 70 70 00 50 4E 47 20 64 65 63 6F Png.cpp.PNG deco
0208    64 65 20 65 72 72 6F 72 20 72 65 61 73 6F 6E 3D de error reason=
0218    62 61 64 2D 64 61 74 61 20 73 72 63 3D 25 75 78 bad-data src=%ux
0228    25 75 20 6F 75 74 3D 25 75 78 25 75 20 62 79 74 %u out=%ux%u byt
0238    65 73 3D 25 6C 75 20 6C 69 6E 65 73 3D 25 75 20 es=%lu lines=%u 
0248    74 6F 74 61 6C 4D 73 3D 25 6C 64 20 73 65 65 6E totalMs=%ld seen
0258    49 44 41 54 3D 25 64 20 63 6F 6C 6F 75 72 3D 25 IDAT=%d colour=%
0268    75 20 64 65 70 74 68 3D 25 75 20 69 6E 74 65 72 u depth=%u inter
0278    6C 61 63 65 3D 25 75 20 70 61 6C 65 74 74 65 3D lace=%u palette=
0288    25 75 00                                        %u.
028B                          L$361:
028B    70 6E 67 2D 64 65 63 6F 64 65 20 72 65 73 75 6C png-decode resul
029B    74 3D 65 72 72 6F 72 20 72 65 61 73 6F 6E 3D 62 t=error reason=b
02AB    61 64 2D 64 61 74 61 20 73 72 63 3D 25 75 78 25 ad-data src=%ux%
02BB    75 20 6F 75 74 3D 25 75 78 25 75 20 62 79 74 65 u out=%ux%u byte
02CB    73 3D 25 6C 75 20 6C 69 6E 65 73 3D 25 75 20 74 s=%lu lines=%u t
02DB    6F 74 61 6C 4D 73 3D 25 6C 64 20 73 65 65 6E 49 otalMs=%ld seenI
02EB    44 41 54 3D 25 64 20 63 6F 6C 6F 75 72 3D 25 75 DAT=%d colour=%u
02FB    20 64 65 70 74 68 3D 25 75 20 69 6E 74 65 72 6C  depth=%u interl
030B    61 63 65 3D 25 75 20 70 61 6C 65 74 74 65 3D 25 ace=%u palette=%
031B    75 00 50 4E 47 20 64 65 63 6F 64 65 20 65 72 72 u.PNG decode err
032B    6F 72 20 72 65 61 73 6F 6E 3D 69 6E 66 6C 61 74 or reason=inflat
033B    65 64 2D 73 69 7A 65 20 73 72 63 3D 25 75 78 25 ed-size src=%ux%
034B    75 20 6F 75 74 3D 25 75 78 25 75 20 62 79 74 65 u out=%ux%u byte
035B    73 3D 25 6C 75 20 69 6E 66 6C 61 74 65 64 3D 25 s=%lu inflated=%
036B    6C 75 20 6C 69 6E 65 73 3D 25 75 20 74 6F 74 61 lu lines=%u tota
037B    6C 4D 73 3D 25 6C 64 20 63 6F 6C 6F 75 72 3D 25 lMs=%ld colour=%
038B    75 20 64 65 70 74 68 3D 25 75 20 69 6E 74 65 72 u depth=%u inter
039B    6C 61 63 65 3D 25 75 00                         lace=%u.
03A3                          L$362:
03A3    70 6E 67 2D 64 65 63 6F 64 65 20 72 65 73 75 6C png-decode resul
03B3    74 3D 65 72 72 6F 72 20 72 65 61 73 6F 6E 3D 69 t=error reason=i
03C3    6E 66 6C 61 74 65 64 2D 73 69 7A 65 20 73 72 63 nflated-size src
03D3    3D 25 75 78 25 75 20 6F 75 74 3D 25 75 78 25 75 =%ux%u out=%ux%u
03E3    20 62 79 74 65 73 3D 25 6C 75 20 69 6E 66 6C 61  bytes=%lu infla
03F3    74 65 64 3D 25 6C 75 20 6C 69 6E 65 73 3D 25 75 ted=%lu lines=%u
0403    20 74 6F 74 61 6C 4D 73 3D 25 6C 64 20 63 6F 6C  totalMs=%ld col
0413    6F 75 72 3D 25 75 20 64 65 70 74 68 3D 25 75 20 our=%u depth=%u 
0423    69 6E 74 65 72 6C 61 63 65 3D 25 75 00 50 4E 47 interlace=%u.PNG
0433    20 64 65 63 6F 64 65 20 65 72 72 6F 72 20 72 65  decode error re
0443    61 73 6F 6E 3D 6D 61 6C 6C 6F 63 20 73 72 63 3D ason=malloc src=
0453    25 75 78 25 75 20 6F 75 74 3D 25 75 78 25 75 20 %ux%u out=%ux%u 
0463    62 79 74 65 73 3D 25 6C 75 20 69 6E 66 6C 61 74 bytes=%lu inflat
0473    65 64 3D 25 6C 75 20 6C 69 6E 65 73 3D 25 75 20 ed=%lu lines=%u 
0483    74 6F 74 61 6C 4D 73 3D 25 6C 64 20 63 6F 6C 6F totalMs=%ld colo
0493    75 72 3D 25 75 20 64 65 70 74 68 3D 25 75 20 69 ur=%u depth=%u i
04A3    6E 74 65 72 6C 61 63 65 3D 25 75 00             nterlace=%u.
04AF                          L$363:
04AF    70 6E 67 2D 64 65 63 6F 64 65 20 72 65 73 75 6C png-decode resul
04BF    74 3D 65 72 72 6F 72 20 72 65 61 73 6F 6E 3D 6D t=error reason=m
04CF    61 6C 6C 6F 63 20 73 72 63 3D 25 75 78 25 75 20 alloc src=%ux%u 
04DF    6F 75 74 3D 25 75 78 25 75 20 62 79 74 65 73 3D out=%ux%u bytes=
04EF    25 6C 75 20 69 6E 66 6C 61 74 65 64 3D 25 6C 75 %lu inflated=%lu
04FF    20 6C 69 6E 65 73 3D 25 75 20 74 6F 74 61 6C 4D  lines=%u totalM
050F    73 3D 25 6C 64 20 63 6F 6C 6F 75 72 3D 25 75 20 s=%ld colour=%u 
051F    64 65 70 74 68 3D 25 75 20 69 6E 74 65 72 6C 61 depth=%u interla
052F    63 65 3D 25 75 00 50 4E 47 20 64 65 63 6F 64 65 ce=%u.PNG decode
053F    20 65 72 72 6F 72 20 72 65 61 73 6F 6E 3D 69 6E  error reason=in
054F    66 6C 61 74 65 20 63 6F 64 65 3D 25 6C 64 20 73 flate code=%ld s
055F    72 63 3D 25 75 78 25 75 20 6F 75 74 3D 25 75 78 rc=%ux%u out=%ux
056F    25 75 20 62 79 74 65 73 3D 25 6C 75 20 69 6E 66 %u bytes=%lu inf
057F    6C 61 74 65 64 3D 25 6C 75 20 6C 69 6E 65 73 3D lated=%lu lines=
058F    25 75 20 74 6F 74 61 6C 4D 73 3D 25 6C 64 20 63 %u totalMs=%ld c
059F    6F 6C 6F 75 72 3D 25 75 20 64 65 70 74 68 3D 25 olour=%u depth=%
05AF    75 20 69 6E 74 65 72 6C 61 63 65 3D 25 75 00    u interlace=%u.
05BE                          L$364:
05BE    70 6E 67 2D 64 65 63 6F 64 65 20 72 65 73 75 6C png-decode resul
05CE    74 3D 65 72 72 6F 72 20 72 65 61 73 6F 6E 3D 69 t=error reason=i
05DE    6E 66 6C 61 74 65 20 63 6F 64 65 3D 25 6C 64 20 nflate code=%ld 
05EE    73 72 63 3D 25 75 78 25 75 20 6F 75 74 3D 25 75 src=%ux%u out=%u
05FE    78 25 75 20 62 79 74 65 73 3D 25 6C 75 20 69 6E x%u bytes=%lu in
060E    66 6C 61 74 65 64 3D 25 6C 75 20 6C 69 6E 65 73 flated=%lu lines
061E    3D 25 75 20 74 6F 74 61 6C 4D 73 3D 25 6C 64 20 =%u totalMs=%ld 
062E    63 6F 6C 6F 75 72 3D 25 75 20 64 65 70 74 68 3D colour=%u depth=
063E    25 75 20 69 6E 74 65 72 6C 61 63 65 3D 25 75 00 %u interlace=%u.
064E    50 4E 47 20 64 65 63 6F 64 65 20 6F 6B 20 73 72 PNG decode ok sr
065E    63 3D 25 75 78 25 75 20 6F 75 74 3D 25 75 78 25 c=%ux%u out=%ux%
066E    75 20 62 79 74 65 73 3D 25 6C 75 20 69 6E 66 6C u bytes=%lu infl
067E    61 74 65 64 3D 25 6C 75 20 6C 69 6E 65 73 3D 25 ated=%lu lines=%
068E    75 20 74 6F 74 61 6C 4D 73 3D 25 6C 64 20 62 70 u totalMs=%ld bp
069E    70 3D 25 75 20 63 6F 6C 6F 75 72 3D 25 75 20 64 p=%u colour=%u d
06AE    65 70 74 68 3D 25 75 20 69 6E 74 65 72 6C 61 63 epth=%u interlac
06BE    65 3D 25 75 20 61 6C 70 68 61 3D 25 64 20 74 72 e=%u alpha=%d tr
06CE    6E 73 3D 25 64 00                               ns=%d.
06D4                          L$365:
06D4    70 6E 67 2D 64 65 63 6F 64 65 20 72 65 73 75 6C png-decode resul
06E4    74 3D 6F 6B 20 73 72 63 3D 25 75 78 25 75 20 6F t=ok src=%ux%u o
06F4    75 74 3D 25 75 78 25 75 20 62 79 74 65 73 3D 25 ut=%ux%u bytes=%
0704    6C 75 20 69 6E 66 6C 61 74 65 64 3D 25 6C 75 20 lu inflated=%lu 
0714    6C 69 6E 65 73 3D 25 75 20 74 6F 74 61 6C 4D 73 lines=%u totalMs
0724    3D 25 6C 64 20 62 70 70 3D 25 75 20 63 6F 6C 6F =%ld bpp=%u colo
0734    75 72 3D 25 75 20 64 65 70 74 68 3D 25 75 20 69 ur=%u depth=%u i
0744    6E 74 65 72 6C 61 63 65 3D 25 75 20 61 6C 70 68 nterlace=%u alph
0754    61 3D 25 64 20 74 72 6E 73 3D 25 64 00 50 4E 47 a=%d trns=%d.PNG
0764    20 64 65 63 6F 64 65 20 65 72 72 6F 72 20 72 65  decode error re
0774    61 73 6F 6E 3D 72 65 6E 64 65 72 20 73 72 63 3D ason=render src=
0784    25 75 78 25 75 20 6F 75 74 3D 25 75 78 25 75 20 %ux%u out=%ux%u 
0794    62 79 74 65 73 3D 25 6C 75 20 69 6E 66 6C 61 74 bytes=%lu inflat
07A4    65 64 3D 25 6C 75 20 6C 69 6E 65 73 3D 25 75 20 ed=%lu lines=%u 
07B4    74 6F 74 61 6C 4D 73 3D 25 6C 64 20 63 6F 6C 6F totalMs=%ld colo
07C4    75 72 3D 25 75 20 64 65 70 74 68 3D 25 75 20 69 ur=%u depth=%u i
07D4    6E 74 65 72 6C 61 63 65 3D 25 75 00             nterlace=%u.
07E0                          L$366:
07E0    70 6E 67 2D 64 65 63 6F 64 65 20 72 65 73 75 6C png-decode resul
07F0    74 3D 65 72 72 6F 72 20 72 65 61 73 6F 6E 3D 72 t=error reason=r
0800    65 6E 64 65 72 20 73 72 63 3D 25 75 78 25 75 20 ender src=%ux%u 
0810    6F 75 74 3D 25 75 78 25 75 20 62 79 74 65 73 3D out=%ux%u bytes=
0820    25 6C 75 20 69 6E 66 6C 61 74 65 64 3D 25 6C 75 %lu inflated=%lu
0830    20 6C 69 6E 65 73 3D 25 75 20 74 6F 74 61 6C 4D  lines=%u totalM
0840    73 3D 25 6C 64 20 63 6F 6C 6F 75 72 3D 25 75 20 s=%ld colour=%u 
0850    64 65 70 74 68 3D 25 75 20 69 6E 74 65 72 6C 61 depth=%u interla
0860    63 65 3D 25 75 00                               ce=%u.
0866                          L$367:
0866    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
0876    50 6E 67 2E 63 70 70 00                         Png.cpp.
087E                          L$368:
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
0012    75 04                     JNE         L$369 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$370 
0018                          L$369:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$371 
0026                          L$370:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$371:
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
0012    75 04                     JNE         L$372 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$373 
0018                          L$372:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$374 
0026                          L$373:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$374:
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
			Png_TEXT		00000884
bool far PngDecoder::AppendIDAT( char unsigned far *, int unsigned )
			Png_TEXT		00000CB2
bool far PngDecoder::BeginImage()
			Png_TEXT		00000605
bool far PngDecoder::DecodeImage()
			Png_TEXT		00000DB9
bool far PngDecoder::EnsureCompressedCapacity( long unsigned )
			Png_TEXT		00000D23
bool far PngDecoder::ProcessChunkData( char unsigned far * far *, int unsigned far & )
			Png_TEXT		00000A6B
bool far PngDecoder::ProcessPalette( char unsigned far * far *, int unsigned far & )
			Png_TEXT		00000B0D
bool far PngDecoder::ProcessTransparency( char unsigned far * far *, int unsigned far & )
			Png_TEXT		00000BB6
bool far PngDecoder::UnfilterScanlines( char unsigned far * )
			Png_TEXT		00001133
char unsigned far PngDecoder::GetPackedSample( char unsigned far *, short unsigned, char unsigned )
			Png_TEXT		0000222E
char unsigned far PngDecoder::MapColour( char unsigned, char unsigned, char unsigned, int )
			Png_TEXT		000022C4
char unsigned far PngDecoder::ScaleSample( char unsigned, char unsigned )
			Png_TEXT		000022A7
far PngDecoder::PngDecoder()
			Png_TEXT		00000075
void far PngDecoder::Cleanup()
			Png_TEXT		00000203
void far PngDecoder::EmitRow( char unsigned far *, int )
			Png_TEXT		000014E5
void far PngDecoder::EmitSourceRow( char unsigned far *, short unsigned )
			Png_TEXT		00001426
void far PngDecoder::FinishSuccess()
			Png_TEXT		000001F0
void far PngDecoder::GetSourcePixel( char unsigned far *, short unsigned, char unsigned far &, char unsigned far &, char unsigned far &, char unsigned far & )
			Png_TEXT		00001F25
void far PngDecoder::Process( char unsigned far *, int unsigned )
			Png_TEXT		0000027B
void far PngDecoder::SetError()
			Png_TEXT		0000016D
