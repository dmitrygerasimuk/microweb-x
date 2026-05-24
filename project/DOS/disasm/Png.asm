Module: F:\DOS\MICROWEB\dev\src\Image\Png.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Png_TEXT BYTE USE16 000015D8 bytes
0000                          char unsigned far PngPaethPredictor( char unsigned, char unsigned, char unsigned ):
0000    51                        PUSH        CX 
0001    56                        PUSH        SI 
0002    57                        PUSH        DI 
0003    55                        PUSH        BP 
0004    89 E5                     MOV         BP,SP 
0006    50                        PUSH        AX 
0007    88 C5                     MOV         CH,AL 
0009    88 56 FE                  MOV         byte ptr -0x2[BP],DL 
000C    88 D9                     MOV         CL,BL 
000E    30 E4                     XOR         AH,AH 
0010    89 C2                     MOV         DX,AX 
0012    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0015    89 C3                     MOV         BX,AX 
0017    89 D7                     MOV         DI,DX 
0019    01 C7                     ADD         DI,AX 
001B    88 C8                     MOV         AL,CL 
001D    89 C6                     MOV         SI,AX 
001F    29 C7                     SUB         DI,AX 
0021    89 F8                     MOV         AX,DI 
0023    29 D7                     SUB         DI,DX 
0025    89 FA                     MOV         DX,DI 
0027    89 C7                     MOV         DI,AX 
0029    29 DF                     SUB         DI,BX 
002B    89 FB                     MOV         BX,DI 
002D    29 F0                     SUB         AX,SI 
002F    85 D2                     TEST        DX,DX 
0031    7D 02                     JGE         L$1 
0033    F7 DA                     NEG         DX 
0035                          L$1:
0035    85 DB                     TEST        BX,BX 
0037    7D 02                     JGE         L$2 
0039    F7 DB                     NEG         BX 
003B                          L$2:
003B    85 C0                     TEST        AX,AX 
003D    7D 02                     JGE         L$3 
003F    F7 D8                     NEG         AX 
0041                          L$3:
0041    39 DA                     CMP         DX,BX 
0043    7F 08                     JG          L$4 
0045    39 C2                     CMP         DX,AX 
0047    7F 04                     JG          L$4 
0049    88 E8                     MOV         AL,CH 
004B    EB 0B                     JMP         L$6 
004D                          L$4:
004D    39 C3                     CMP         BX,AX 
004F    7F 05                     JG          L$5 
0051    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0054    EB 02                     JMP         L$6 
0056                          L$5:
0056    88 C8                     MOV         AL,CL 
0058                          L$6:
0058    89 EC                     MOV         SP,BP 
005A    5D                        POP         BP 
005B    5F                        POP         DI 
005C    5E                        POP         SI 
005D    59                        POP         CX 
005E    C3                        RET         
005F                          int unsigned far PngMinSize( int unsigned, int unsigned ):
005F    39 D0                     CMP         AX,DX 
0061    73 01                     JAE         L$7 
0063    C3                        RET         
0064                          L$7:
0064    89 D0                     MOV         AX,DX 
0066    C3                        RET         
0067                          int unsigned far PngChunkTakeSize( int unsigned, long unsigned ):
0067    85 C9                     TEST        CX,CX 
0069    75 04                     JNE         L$8 
006B    39 C3                     CMP         BX,AX 
006D    72 02                     JB          L$9 
006F                          L$8:
006F    89 C3                     MOV         BX,AX 
0071                          L$9:
0071    89 D8                     MOV         AX,BX 
0073    C3                        RET         

Routine Size: 116 bytes,    Routine Base: Png_TEXT + 0000

0074                          far PngDecoder::PngDecoder():
0074    53                        PUSH        BX 
0075    51                        PUSH        CX 
0076    56                        PUSH        SI 
0077    57                        PUSH        DI 
0078    89 C6                     MOV         SI,AX 
007A    89 D7                     MOV         DI,DX 
007C    8E DA                     MOV         DS,DX 
007E    C7 04 00 00               MOV         word ptr [SI],0x0000 
0082    C7 44 02 00 00            MOV         word ptr 0x2[SI],0x0000 
0087    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
008C    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
0091    C6 44 08 00               MOV         byte ptr 0x8[SI],0x00 
0095    C7 44 0A 04 00            MOV         word ptr 0xa[SI],offset L$237 
009A    C7 44 0C 00 00            MOV         word ptr 0xc[SI],void (far * const far __vftbl[])() 
009F    C7 44 0E 00 00            MOV         word ptr 0xe[SI],0x0000 
00A4    C7 44 2E 00 00            MOV         word ptr 0x2e[SI],0x0000 
00A9    C7 44 30 00 00            MOV         word ptr 0x30[SI],0x0000 
00AE    C7 44 32 00 00            MOV         word ptr 0x32[SI],0x0000 
00B3    C7 44 34 00 00            MOV         word ptr 0x34[SI],0x0000 
00B8    C7 44 36 00 00            MOV         word ptr 0x36[SI],0x0000 
00BD    C7 44 38 00 00            MOV         word ptr 0x38[SI],0x0000 
00C2    C6 44 3A 00               MOV         byte ptr 0x3a[SI],0x00 
00C6    C7 44 3C 00 00            MOV         word ptr 0x3c[SI],0x0000 
00CB    C7 44 3E 00 00            MOV         word ptr 0x3e[SI],0x0000 
00D0    C7 44 40 00 00            MOV         word ptr 0x40[SI],0x0000 
00D5    C7 44 42 00 00            MOV         word ptr 0x42[SI],0x0000 
00DA    C7 44 44 00 00            MOV         word ptr 0x44[SI],0x0000 
00DF    C7 44 46 00 00            MOV         word ptr 0x46[SI],0x0000 
00E4    C7 44 48 00 00            MOV         word ptr 0x48[SI],0x0000 
00E9    C7 84 4A 04 00 00         MOV         word ptr 0x44a[SI],0x0000 
00EF    C7 84 4C 04 00 00         MOV         word ptr 0x44c[SI],0x0000 
00F5    C7 84 4E 04 00 00         MOV         word ptr 0x44e[SI],0x0000 
00FB    C7 84 50 04 00 00         MOV         word ptr 0x450[SI],0x0000 
0101    C7 84 52 04 00 00         MOV         word ptr 0x452[SI],0x0000 
0107    C7 84 54 04 00 00         MOV         word ptr 0x454[SI],0x0000 
010D    C7 84 56 04 00 00         MOV         word ptr 0x456[SI],0x0000 
0113    C7 84 58 04 00 00         MOV         word ptr 0x458[SI],0x0000 
0119    C7 84 5A 04 00 00         MOV         word ptr 0x45a[SI],0x0000 
011F    C7 84 5C 04 00 00         MOV         word ptr 0x45c[SI],0x0000 
0125    C7 84 5E 04 00 00         MOV         word ptr 0x45e[SI],0x0000 
012B    C7 84 60 04 00 00         MOV         word ptr 0x460[SI],0x0000 
0131    C7 84 62 04 00 00         MOV         word ptr 0x462[SI],0x0000 
0137    C7 84 64 04 00 00         MOV         word ptr 0x464[SI],0x0000 
013D    C7 44 0A 04 00            MOV         word ptr 0xa[SI],offset void (far * const far __vftbl[])()+0x4 
0142    C7 44 0C 00 00            MOV         word ptr 0xc[SI],seg void (far * const far __vftbl[])() 
0147    05 4A 00                  ADD         AX,0x004a 
014A    B9 00 03                  MOV         CX,0x0300 
014D    31 DB                     XOR         BX,BX 
014F    9A 00 00 00 00            CALL        memset_ 
0154    8D 84 4A 03               LEA         AX,0x34a[SI] 
0158    B9 00 01                  MOV         CX,0x0100 
015B    BB FF 00                  MOV         BX,0x00ff 
015E    89 FA                     MOV         DX,DI 
0160    9A 00 00 00 00            CALL        memset_ 
0165    89 F0                     MOV         AX,SI 
0167    89 FA                     MOV         DX,DI 
0169    E9 48 06                  JMP         L$86 

Routine Size: 248 bytes,    Routine Base: Png_TEXT + 0074

016C                          void far PngDecoder::SetError():
016C    53                        PUSH        BX 
016D    51                        PUSH        CX 
016E    89 C3                     MOV         BX,AX 
0170    89 D1                     MOV         CX,DX 
0172    0E                        PUSH        CS 
0173    E8 00 00                  CALL        void far PngDecoder::Cleanup() 
0176    8E D9                     MOV         DS,CX 
0178    C6 47 08 03               MOV         byte ptr 0x8[BX],0x03 
017C    59                        POP         CX 
017D    5B                        POP         BX 
017E    CB                        RETF        

Routine Size: 19 bytes,    Routine Base: Png_TEXT + 016C

017F                          void far PngDecoder::FinishSuccess():
017F    53                        PUSH        BX 
0180    51                        PUSH        CX 
0181    89 C3                     MOV         BX,AX 
0183    89 D1                     MOV         CX,DX 
0185    0E                        PUSH        CS 
0186    E8 00 00                  CALL        void far PngDecoder::Cleanup() 
0189    8E D9                     MOV         DS,CX 
018B    C6 47 08 02               MOV         byte ptr 0x8[BX],0x02 
018F    59                        POP         CX 
0190    5B                        POP         BX 
0191    CB                        RETF        

Routine Size: 19 bytes,    Routine Base: Png_TEXT + 017F

0192                          void far PngDecoder::Cleanup():
0192    53                        PUSH        BX 
0193    51                        PUSH        CX 
0194    89 C3                     MOV         BX,AX 
0196    89 D1                     MOV         CX,DX 
0198    8E DA                     MOV         DS,DX 
019A    8B 87 56 04               MOV         AX,word ptr 0x456[BX] 
019E    8B 97 58 04               MOV         DX,word ptr 0x458[BX] 
01A2    85 D2                     TEST        DX,DX 
01A4    75 04                     JNE         L$10 
01A6    85 C0                     TEST        AX,AX 
01A8    74 13                     JE          L$11 
01AA                          L$10:
01AA    9A 00 00 00 00            CALL        free_ 
01AF    8E D9                     MOV         DS,CX 
01B1    C7 87 56 04 00 00         MOV         word ptr 0x456[BX],0x0000 
01B7    C7 87 58 04 00 00         MOV         word ptr 0x458[BX],0x0000 
01BD                          L$11:
01BD    8E D9                     MOV         DS,CX 
01BF    8B 87 5E 04               MOV         AX,word ptr 0x45e[BX] 
01C3    8B 97 60 04               MOV         DX,word ptr 0x460[BX] 
01C7    85 D2                     TEST        DX,DX 
01C9    75 04                     JNE         L$12 
01CB    85 C0                     TEST        AX,AX 
01CD    74 13                     JE          L$13 
01CF                          L$12:
01CF    9A 00 00 00 00            CALL        free_ 
01D4    8E D9                     MOV         DS,CX 
01D6    C7 87 5E 04 00 00         MOV         word ptr 0x45e[BX],0x0000 
01DC    C7 87 60 04 00 00         MOV         word ptr 0x460[BX],0x0000 
01E2                          L$13:
01E2    8E D9                     MOV         DS,CX 
01E4    8B 87 62 04               MOV         AX,word ptr 0x462[BX] 
01E8    8B 97 64 04               MOV         DX,word ptr 0x464[BX] 
01EC    85 D2                     TEST        DX,DX 
01EE    75 04                     JNE         L$14 
01F0    85 C0                     TEST        AX,AX 
01F2    74 13                     JE          L$15 
01F4                          L$14:
01F4    9A 00 00 00 00            CALL        free_ 
01F9    8E D9                     MOV         DS,CX 
01FB    C7 87 62 04 00 00         MOV         word ptr 0x462[BX],0x0000 
0201    C7 87 64 04 00 00         MOV         word ptr 0x464[BX],0x0000 
0207                          L$15:
0207    59                        POP         CX 
0208    5B                        POP         BX 
0209    CB                        RETF        

Routine Size: 120 bytes,    Routine Base: Png_TEXT + 0192

020A                          void far PngDecoder::Process( char unsigned far *, int unsigned ):
020A    56                        PUSH        SI 
020B    57                        PUSH        DI 
020C    55                        PUSH        BP 
020D    89 E5                     MOV         BP,SP 
020F    83 EC 0A                  SUB         SP,0x000a 
0212    89 C6                     MOV         SI,AX 
0214    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0217    89 5E F6                  MOV         word ptr -0xa[BP],BX 
021A    89 4E F8                  MOV         word ptr -0x8[BP],CX 
021D    8E DA                     MOV         DS,DX 
021F    80 7C 08 01               CMP         byte ptr 0x8[SI],0x01 
0223    75 5A                     JNE         L$22 
0225    EB 49                     JMP         L$21 
0227                          L$16:
0227    B8 08 00                  MOV         AX,0x0008 
022A    50                        PUSH        AX 
022B    8D 7C 10                  LEA         DI,0x10[SI] 
022E    1E                        PUSH        DS 
022F    57                        PUSH        DI 
0230    8D 56 0A                  LEA         DX,0xa[BP] 
0233    16                        PUSH        SS 
0234    52                        PUSH        DX 
0235    8C D1                     MOV         CX,SS 
0237    8D 5E F6                  LEA         BX,-0xa[BP] 
023A    89 F0                     MOV         AX,SI 
023C    8C DA                     MOV         DX,DS 
023E    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
0243    84 C0                     TEST        AL,AL 
0245    74 29                     JE          L$21 
0247    B8 08 00                  MOV         AX,0x0008 
024A    50                        PUSH        AX 
024B    BB 00 00                  MOV         BX,offset char unsigned far pngSignature[] 
024E    8C D1                     MOV         CX,SS 
0250    89 F8                     MOV         AX,DI 
0252    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0255    9A 00 00 00 00            CALL        memcmp_ 
025A    85 C0                     TEST        AX,AX 
025C    74 0B                     JE          L$19 
025E                          L$17:
025E    89 F0                     MOV         AX,SI 
0260    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0263                          L$18:
0263    0E                        PUSH        CS 
0264    E8 00 00                  CALL        void far PngDecoder::SetError() 
0267    EB 16                     JMP         L$22 
0269                          L$19:
0269    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
026C                          L$20:
026C    C6 44 0E 01               MOV         byte ptr 0xe[SI],0x01 
0270                          L$21:
0270    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
0274    76 09                     JBE         L$22 
0276    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0279    80 7C 08 01               CMP         byte ptr 0x8[SI],0x01 
027D    74 03                     JE          L$23 
027F                          L$22:
027F    E9 F3 02                  JMP         L$63 
0282                          L$23:
0282    8A 44 0E                  MOV         AL,byte ptr 0xe[SI] 
0285    3C 02                     CMP         AL,0x02 
0287    72 11                     JB          L$24 
0289    76 12                     JBE         L$25 
028B    3C 05                     CMP         AL,0x05 
028D    74 11                     JE          L$26 
028F    3C 04                     CMP         AL,0x04 
0291    74 10                     JE          L$27 
0293    3C 03                     CMP         AL,0x03 
0295    75 D9                     JNE         L$21 
0297    E9 88 02                  JMP         L$56 
029A                          L$24:
029A    E9 C8 02                  JMP         L$60 
029D                          L$25:
029D    E9 38 02                  JMP         L$51 
02A0                          L$26:
02A0    E9 A6 02                  JMP         L$59 
02A3                          L$27:
02A3    8B 5C 2E                  MOV         BX,word ptr 0x2e[SI] 
02A6    8B 4C 30                  MOV         CX,word ptr 0x30[SI] 
02A9    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
02AC    E8 B8 FD                  CALL        int unsigned far PngChunkTakeSize( int unsigned, long unsigned ) 
02AF    01 46 F6                  ADD         word ptr -0xa[BP],AX 
02B2    29 46 0A                  SUB         word ptr 0xa[BP],AX 
02B5    31 D2                     XOR         DX,DX 
02B7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
02BA    29 44 2E                  SUB         word ptr 0x2e[SI],AX 
02BD    19 54 30                  SBB         word ptr 0x30[SI],DX 
02C0    E9 78 02                  JMP         L$57 
02C3                          L$28:
02C3    B8 08 00                  MOV         AX,0x0008 
02C6    50                        PUSH        AX 
02C7    8C 5E FC                  MOV         word ptr -0x4[BP],DS 
02CA    8D 7C 18                  LEA         DI,0x18[SI] 
02CD    1E                        PUSH        DS 
02CE    57                        PUSH        DI 
02CF    8D 56 0A                  LEA         DX,0xa[BP] 
02D2    16                        PUSH        SS 
02D3    52                        PUSH        DX 
02D4    8C D1                     MOV         CX,SS 
02D6    8D 5E F6                  LEA         BX,-0xa[BP] 
02D9    89 F0                     MOV         AX,SI 
02DB    8C DA                     MOV         DX,DS 
02DD    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
02E2    84 C0                     TEST        AL,AL 
02E4    74 8A                     JE          L$21 
02E6    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
02E9    8A 55 01                  MOV         DL,byte ptr 0x1[DI] 
02EC    30 E4                     XOR         AH,AH 
02EE    8A 35                     MOV         DH,byte ptr [DI] 
02F0    31 DB                     XOR         BX,BX 
02F2    89 56 FA                  MOV         word ptr -0x6[BP],DX 
02F5    8A 45 02                  MOV         AL,byte ptr 0x2[DI] 
02F8    31 D2                     XOR         DX,DX 
02FA    B9 08 00                  MOV         CX,0x0008 
02FD                          L$29:
02FD    D1 E0                     SHL         AX,0x01 
02FF    D1 D2                     RCL         DX,0x01 
0301    E2 FA                     LOOP        L$29 
0303    09 C3                     OR          BX,AX 
0305    0B 56 FA                  OR          DX,word ptr -0x6[BP] 
0308    8A 45 03                  MOV         AL,byte ptr 0x3[DI] 
030B    30 E4                     XOR         AH,AH 
030D    09 D8                     OR          AX,BX 
030F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0312    89 44 2E                  MOV         word ptr 0x2e[SI],AX 
0315    89 54 30                  MOV         word ptr 0x30[SI],DX 
0318    C7 44 32 00 00            MOV         word ptr 0x32[SI],0x0000 
031D    C7 44 34 00 00            MOV         word ptr 0x34[SI],0x0000 
0322    C6 44 36 04               MOV         byte ptr 0x36[SI],0x04 
0326    C6 44 0F 00               MOV         byte ptr 0xf[SI],0x00 
032A    B8 04 00                  MOV         AX,0x0004 
032D    50                        PUSH        AX 
032E    8D 7C 1C                  LEA         DI,0x1c[SI] 
0331    BB 00 00                  MOV         BX,offset L$227 
0334    B9 00 00                  MOV         CX,Png_DATA2 
0337    89 F8                     MOV         AX,DI 
0339    8C DA                     MOV         DX,DS 
033B    9A 00 00 00 00            CALL        memcmp_ 
0340    85 C0                     TEST        AX,AX 
0342    75 0A                     JNE         L$30 
0344    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0347    C6 44 0F 01               MOV         byte ptr 0xf[SI],0x01 
034B    E9 84 00                  JMP         L$34 
034E                          L$30:
034E    B8 04 00                  MOV         AX,0x0004 
0351    50                        PUSH        AX 
0352    BB 05 00                  MOV         BX,offset L$228 
0355    B9 00 00                  MOV         CX,Png_DATA2 
0358    89 F8                     MOV         AX,DI 
035A    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
035D    9A 00 00 00 00            CALL        memcmp_ 
0362    85 C0                     TEST        AX,AX 
0364    75 09                     JNE         L$31 
0366    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0369    C6 44 0F 02               MOV         byte ptr 0xf[SI],0x02 
036D    EB 63                     JMP         L$34 
036F                          L$31:
036F    B8 04 00                  MOV         AX,0x0004 
0372    50                        PUSH        AX 
0373    BB 0A 00                  MOV         BX,offset L$229 
0376    B9 00 00                  MOV         CX,Png_DATA2 
0379    89 F8                     MOV         AX,DI 
037B    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
037E    9A 00 00 00 00            CALL        memcmp_ 
0383    85 C0                     TEST        AX,AX 
0385    75 09                     JNE         L$32 
0387    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
038A    C6 44 0F 03               MOV         byte ptr 0xf[SI],0x03 
038E    EB 42                     JMP         L$34 
0390                          L$32:
0390    B8 04 00                  MOV         AX,0x0004 
0393    50                        PUSH        AX 
0394    BB 0F 00                  MOV         BX,offset L$230 
0397    B9 00 00                  MOV         CX,Png_DATA2 
039A    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
039D    8D 44 1C                  LEA         AX,0x1c[SI] 
03A0    9A 00 00 00 00            CALL        memcmp_ 
03A5    85 C0                     TEST        AX,AX 
03A7    75 09                     JNE         L$33 
03A9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
03AC    C6 44 0F 04               MOV         byte ptr 0xf[SI],0x04 
03B0    EB 20                     JMP         L$34 
03B2                          L$33:
03B2    B8 04 00                  MOV         AX,0x0004 
03B5    50                        PUSH        AX 
03B6    BB 14 00                  MOV         BX,offset L$231 
03B9    B9 00 00                  MOV         CX,Png_DATA2 
03BC    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
03BF    8D 44 1C                  LEA         AX,0x1c[SI] 
03C2    9A 00 00 00 00            CALL        memcmp_ 
03C7    85 C0                     TEST        AX,AX 
03C9    75 07                     JNE         L$34 
03CB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
03CE    C6 44 0F 05               MOV         byte ptr 0xf[SI],0x05 
03D2                          L$34:
03D2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
03D5    80 7C 37 00               CMP         byte ptr 0x37[SI],0x00 
03D9    75 0D                     JNE         L$35 
03DB    80 7C 0F 01               CMP         byte ptr 0xf[SI],0x01 
03DF    74 07                     JE          L$35 
03E1    89 F0                     MOV         AX,SI 
03E3    8C DA                     MOV         DX,DS 
03E5    E9 7B FE                  JMP         L$18 
03E8                          L$35:
03E8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
03EB    8A 44 0F                  MOV         AL,byte ptr 0xf[SI] 
03EE    3C 05                     CMP         AL,0x05 
03F0    75 23                     JNE         L$38 
03F2    8B 44 30                  MOV         AX,word ptr 0x30[SI] 
03F5    0B 44 2E                  OR          AX,word ptr 0x2e[SI] 
03F8    74 03                     JE          L$37 
03FA                          L$36:
03FA    E9 61 FE                  JMP         L$17 
03FD                          L$37:
03FD    89 F0                     MOV         AX,SI 
03FF    8C DA                     MOV         DX,DS 
0401    0E                        PUSH        CS 
0402    E8 00 00                  CALL        bool far PngDecoder::DecodeImage() 
0405    84 C0                     TEST        AL,AL 
0407    74 F1                     JE          L$36 
0409    89 F0                     MOV         AX,SI 
040B    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
040E    0E                        PUSH        CS 
040F    E8 00 00                  CALL        void far PngDecoder::FinishSuccess() 
0412    E9 60 01                  JMP         L$63 
0415                          L$38:
0415    3C 01                     CMP         AL,0x01 
0417    75 19                     JNE         L$39 
0419    80 7C 37 00               CMP         byte ptr 0x37[SI],0x00 
041D    75 DB                     JNE         L$36 
041F    83 7C 30 00               CMP         word ptr 0x30[SI],0x0000 
0423    75 D5                     JNE         L$36 
0425    83 7C 2E 0D               CMP         word ptr 0x2e[SI],0x000d 
0429    75 CF                     JNE         L$36 
042B    C6 44 0E 02               MOV         byte ptr 0xe[SI],0x02 
042F    E9 3E FE                  JMP         L$21 
0432                          L$39:
0432    3C 02                     CMP         AL,0x02 
0434    75 38                     JNE         L$43 
0436    8B 44 2E                  MOV         AX,word ptr 0x2e[SI] 
0439    8B 54 30                  MOV         DX,word ptr 0x30[SI] 
043C    BB 03 00                  MOV         BX,0x0003 
043F    31 C9                     XOR         CX,CX 
0441    9A 00 00 00 00            CALL        __U4D 
0446    09 CB                     OR          BX,CX 
0448    75 B0                     JNE         L$36 
044A    83 7C 30 00               CMP         word ptr 0x30[SI],0x0000 
044E    75 AA                     JNE         L$36 
0450    81 7C 2E 00 03            CMP         word ptr 0x2e[SI],0x0300 
0455    77 A3                     JA          L$36 
0457                          L$40:
0457    8B 44 30                  MOV         AX,word ptr 0x30[SI] 
045A    0B 44 2E                  OR          AX,word ptr 0x2e[SI] 
045D    74 0B                     JE          L$42 
045F    B0 03                     MOV         AL,0x03 
0461                          L$41:
0461    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0464    88 44 0E                  MOV         byte ptr 0xe[SI],AL 
0467    E9 06 FE                  JMP         L$21 
046A                          L$42:
046A    B0 05                     MOV         AL,0x05 
046C    EB F3                     JMP         L$41 
046E                          L$43:
046E    3C 03                     CMP         AL,0x03 
0470    75 50                     JNE         L$49 
0472    80 7C 47 00               CMP         byte ptr 0x47[SI],0x00 
0476    75 0F                     JNE         L$46 
0478    83 7C 30 00               CMP         word ptr 0x30[SI],0x0000 
047C    74 03                     JE          L$45 
047E                          L$44:
047E    E9 DD FD                  JMP         L$17 
0481                          L$45:
0481    83 7C 2E 02               CMP         word ptr 0x2e[SI],0x0002 
0485    75 F7                     JNE         L$44 
0487                          L$46:
0487    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
048A    80 7C 47 02               CMP         byte ptr 0x47[SI],0x02 
048E    75 0C                     JNE         L$47 
0490    83 7C 30 00               CMP         word ptr 0x30[SI],0x0000 
0494    75 E8                     JNE         L$44 
0496    83 7C 2E 06               CMP         word ptr 0x2e[SI],0x0006 
049A    75 E2                     JNE         L$44 
049C                          L$47:
049C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
049F    80 7C 47 03               CMP         byte ptr 0x47[SI],0x03 
04A3    75 0D                     JNE         L$48 
04A5    83 7C 30 00               CMP         word ptr 0x30[SI],0x0000 
04A9    75 D3                     JNE         L$44 
04AB    81 7C 2E 00 01            CMP         word ptr 0x2e[SI],0x0100 
04B0    77 CC                     JA          L$44 
04B2                          L$48:
04B2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04B5    8A 44 47                  MOV         AL,byte ptr 0x47[SI] 
04B8    3C 04                     CMP         AL,0x04 
04BA    74 C2                     JE          L$44 
04BC    3C 06                     CMP         AL,0x06 
04BE    75 97                     JNE         L$40 
04C0    EB BC                     JMP         L$44 
04C2                          L$49:
04C2    3C 04                     CMP         AL,0x04 
04C4    75 06                     JNE         L$50 
04C6    C6 44 39 01               MOV         byte ptr 0x39[SI],0x01 
04CA    EB 8B                     JMP         L$40 
04CC                          L$50:
04CC    8B 44 30                  MOV         AX,word ptr 0x30[SI] 
04CF    0B 44 2E                  OR          AX,word ptr 0x2e[SI] 
04D2    74 96                     JE          L$42 
04D4    B0 04                     MOV         AL,0x04 
04D6    EB 89                     JMP         L$41 
04D8                          L$51:
04D8    B8 0D 00                  MOV         AX,0x000d 
04DB    50                        PUSH        AX 
04DC    8D 44 20                  LEA         AX,0x20[SI] 
04DF    1E                        PUSH        DS 
04E0    50                        PUSH        AX 
04E1    8D 56 0A                  LEA         DX,0xa[BP] 
04E4    16                        PUSH        SS 
04E5    52                        PUSH        DX 
04E6    8C D1                     MOV         CX,SS 
04E8    8D 5E F6                  LEA         BX,-0xa[BP] 
04EB    89 F0                     MOV         AX,SI 
04ED    8C DA                     MOV         DX,DS 
04EF    9A 00 00 00 00            CALL        bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned ) 
04F4    84 C0                     TEST        AL,AL 
04F6    75 03                     JNE         L$53 
04F8                          L$52:
04F8    E9 75 FD                  JMP         L$21 
04FB                          L$53:
04FB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04FE    C7 44 2E 00 00            MOV         word ptr 0x2e[SI],0x0000 
0503    C7 44 30 00 00            MOV         word ptr 0x30[SI],0x0000 
0508    89 F0                     MOV         AX,SI 
050A    8C DA                     MOV         DX,DS 
050C    0E                        PUSH        CS 
050D    E8 00 00                  CALL        bool far PngDecoder::BeginImage() 
0510    84 C0                     TEST        AL,AL 
0512    75 03                     JNE         L$55 
0514                          L$54:
0514    E9 47 FD                  JMP         L$17 
0517                          L$55:
0517    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
051A    80 7C 08 01               CMP         byte ptr 0x8[SI],0x01 
051E    75 55                     JNE         L$63 
0520    EB 21                     JMP         L$58 
0522                          L$56:
0522    8D 56 0A                  LEA         DX,0xa[BP] 
0525    16                        PUSH        SS 
0526    52                        PUSH        DX 
0527    8C D1                     MOV         CX,SS 
0529    8D 5E F6                  LEA         BX,-0xa[BP] 
052C    89 F0                     MOV         AX,SI 
052E    8C DA                     MOV         DX,DS 
0530    0E                        PUSH        CS 
0531    E8 00 00                  CALL        bool far PngDecoder::ProcessChunkData( char unsigned far * far *, int unsigned far & ) 
0534    84 C0                     TEST        AL,AL 
0536    74 DC                     JE          L$54 
0538    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
053B                          L$57:
053B    8B 44 30                  MOV         AX,word ptr 0x30[SI] 
053E    0B 44 2E                  OR          AX,word ptr 0x2e[SI] 
0541    75 B5                     JNE         L$52 
0543                          L$58:
0543    C6 44 0E 05               MOV         byte ptr 0xe[SI],0x05 
0547    EB AF                     JMP         L$52 
0549                          L$59:
0549    8A 54 36                  MOV         DL,byte ptr 0x36[SI] 
054C    30 F6                     XOR         DH,DH 
054E    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0551    E8 00 00                  CALL        int unsigned far PngMinSize( int unsigned, int unsigned ) 
0554    01 46 F6                  ADD         word ptr -0xa[BP],AX 
0557    29 46 0A                  SUB         word ptr 0xa[BP],AX 
055A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
055D    28 44 36                  SUB         byte ptr 0x36[SI],AL 
0560    75 96                     JNE         L$52 
0562    E9 07 FD                  JMP         L$20 
0565                          L$60:
0565    3C 01                     CMP         AL,0x01 
0567    75 03                     JNE         L$61 
0569    E9 57 FD                  JMP         L$28 
056C                          L$61:
056C    84 C0                     TEST        AL,AL 
056E    75 03                     JNE         L$62 
0570    E9 B4 FC                  JMP         L$16 
0573                          L$62:
0573    EB 83                     JMP         L$52 
0575                          L$63:
0575    89 EC                     MOV         SP,BP 
0577    5D                        POP         BP 
0578    5F                        POP         DI 
0579    5E                        POP         SI 
057A    CA 02 00                  RETF        0x0002 

Routine Size: 883 bytes,    Routine Base: Png_TEXT + 020A

057D                          bool far PngDecoder::BeginImage():
057D    53                        PUSH        BX 
057E    51                        PUSH        CX 
057F    56                        PUSH        SI 
0580    57                        PUSH        DI 
0581    55                        PUSH        BP 
0582    89 E5                     MOV         BP,SP 
0584    83 EC 16                  SUB         SP,0x0016 
0587    89 C6                     MOV         SI,AX 
0589    89 56 F6                  MOV         word ptr -0xa[BP],DX 
058C    8E DA                     MOV         DS,DX 
058E    8D 5C 20                  LEA         BX,0x20[SI] 
0591    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
0594    30 F6                     XOR         DH,DH 
0596    8A 27                     MOV         AH,byte ptr [BX] 
0598    31 FF                     XOR         DI,DI 
059A    89 46 EA                  MOV         word ptr -0x16[BP],AX 
059D    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
05A0    30 E4                     XOR         AH,AH 
05A2    30 D2                     XOR         DL,DL 
05A4    B9 08 00                  MOV         CX,0x0008 
05A7                          L$64:
05A7    D1 E0                     SHL         AX,0x01 
05A9    D1 D2                     RCL         DX,0x01 
05AB    E2 FA                     LOOP        L$64 
05AD    89 F9                     MOV         CX,DI 
05AF    09 C1                     OR          CX,AX 
05B1    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
05B4    09 D7                     OR          DI,DX 
05B6    8A 47 03                  MOV         AL,byte ptr 0x3[BX] 
05B9    30 E4                     XOR         AH,AH 
05BB    09 C1                     OR          CX,AX 
05BD    89 4E F8                  MOV         word ptr -0x8[BP],CX 
05C0    89 C8                     MOV         AX,CX 
05C2    89 4E F2                  MOV         word ptr -0xe[BP],CX 
05C5    89 7E F4                  MOV         word ptr -0xc[BP],DI 
05C8    8D 5C 24                  LEA         BX,0x24[SI] 
05CB    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
05CE    30 EC                     XOR         AH,CH 
05D0    8A 37                     MOV         DH,byte ptr [BX] 
05D2    30 D2                     XOR         DL,DL 
05D4    C7 46 EE 00 00            MOV         word ptr -0x12[BP],0x0000 
05D9    09 C2                     OR          DX,AX 
05DB    89 56 EA                  MOV         word ptr -0x16[BP],DX 
05DE    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
05E1    30 E4                     XOR         AH,AH 
05E3    31 D2                     XOR         DX,DX 
05E5    B9 08 00                  MOV         CX,0x0008 
05E8                          L$65:
05E8    D1 E0                     SHL         AX,0x01 
05EA    D1 D2                     RCL         DX,0x01 
05EC    E2 FA                     LOOP        L$65 
05EE    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
05F1    09 C1                     OR          CX,AX 
05F3    0B 56 EA                  OR          DX,word ptr -0x16[BP] 
05F6    8A 47 03                  MOV         AL,byte ptr 0x3[BX] 
05F9    30 E4                     XOR         AH,AH 
05FB    09 C8                     OR          AX,CX 
05FD    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0600    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0603    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0606    09 FB                     OR          BX,DI 
0608    74 0E                     JE          L$66 
060A    89 D3                     MOV         BX,DX 
060C    09 C3                     OR          BX,AX 
060E    74 08                     JE          L$66 
0610    85 FF                     TEST        DI,DI 
0612    75 04                     JNE         L$66 
0614    85 D2                     TEST        DX,DX 
0616    74 05                     JE          L$67 
0618                          L$66:
0618    30 C0                     XOR         AL,AL 
061A    E9 94 01                  JMP         L$85 
061D                          L$67:
061D    80 7C 2A 00               CMP         byte ptr 0x2a[SI],0x00 
0621    75 F5                     JNE         L$66 
0623    80 7C 2B 00               CMP         byte ptr 0x2b[SI],0x00 
0627    75 EF                     JNE         L$66 
0629    80 7C 2C 00               CMP         byte ptr 0x2c[SI],0x00 
062D    74 5C                     JE          L$74 
062F    EB E7                     JMP         L$66 
0631                          L$68:
0631    8A 44 46                  MOV         AL,byte ptr 0x46[SI] 
0634    3C 01                     CMP         AL,0x01 
0636    74 0C                     JE          L$69 
0638    3C 02                     CMP         AL,0x02 
063A    74 08                     JE          L$69 
063C    3C 04                     CMP         AL,0x04 
063E    74 04                     JE          L$69 
0640    3C 08                     CMP         AL,0x08 
0642    75 D4                     JNE         L$66 
0644                          L$69:
0644    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0647    C6 44 48 01               MOV         byte ptr 0x48[SI],0x01 
064B    8A 44 46                  MOV         AL,byte ptr 0x46[SI] 
064E    30 E4                     XOR         AH,AH 
0650    89 C7                     MOV         DI,AX 
0652    30 C0                     XOR         AL,AL 
0654    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0657    EB 5A                     JMP         L$76 
0659                          L$70:
0659    80 7C 46 08               CMP         byte ptr 0x46[SI],0x08 
065D    75 B9                     JNE         L$66 
065F    C6 44 48 03               MOV         byte ptr 0x48[SI],0x03 
0663    BF 18 00                  MOV         DI,0x0018 
0666                          L$71:
0666    C7 46 F0 00 00            MOV         word ptr -0x10[BP],0x0000 
066B    EB 46                     JMP         L$76 
066D                          L$72:
066D    80 7C 46 08               CMP         byte ptr 0x46[SI],0x08 
0671    75 A5                     JNE         L$66 
0673    C6 44 48 02               MOV         byte ptr 0x48[SI],0x02 
0677    BF 10 00                  MOV         DI,0x0010 
067A    EB EA                     JMP         L$71 
067C                          L$73:
067C    80 7C 46 08               CMP         byte ptr 0x46[SI],0x08 
0680    75 96                     JNE         L$66 
0682    C6 44 48 04               MOV         byte ptr 0x48[SI],0x04 
0686    BF 20 00                  MOV         DI,0x0020 
0689    EB DB                     JMP         L$71 
068B                          L$74:
068B    8A 44 28                  MOV         AL,byte ptr 0x28[SI] 
068E    88 44 46                  MOV         byte ptr 0x46[SI],AL 
0691    8A 44 29                  MOV         AL,byte ptr 0x29[SI] 
0694    88 44 47                  MOV         byte ptr 0x47[SI],AL 
0697    3C 03                     CMP         AL,0x03 
0699    72 0D                     JB          L$75 
069B    76 94                     JBE         L$68 
069D    3C 06                     CMP         AL,0x06 
069F    74 DB                     JE          L$73 
06A1    3C 04                     CMP         AL,0x04 
06A3    74 C8                     JE          L$72 
06A5    E9 70 FF                  JMP         L$66 
06A8                          L$75:
06A8    3C 02                     CMP         AL,0x02 
06AA    74 AD                     JE          L$70 
06AC    84 C0                     TEST        AL,AL 
06AE    74 81                     JE          L$68 
06B0    E9 65 FF                  JMP         L$66 
06B3                          L$76:
06B3    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
06B6    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
06B9    89 FB                     MOV         BX,DI 
06BB    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
06BE    9A 00 00 00 00            CALL        __U4M 
06C3    05 07 00                  ADD         AX,0x0007 
06C6    83 D2 00                  ADC         DX,0x0000 
06C9    B9 03 00                  MOV         CX,0x0003 
06CC                          L$77:
06CC    D1 EA                     SHR         DX,0x01 
06CE    D1 D8                     RCR         AX,0x01 
06D0    E2 FA                     LOOP        L$77 
06D2    89 46 EC                  MOV         word ptr -0x14[BP],AX 
06D5    89 56 FE                  MOV         word ptr -0x2[BP],DX 
06D8    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
06DB    0B 5E FA                  OR          BX,word ptr -0x6[BP] 
06DE    85 DB                     TEST        BX,BX 
06E0    76 2D                     JBE         L$80 
06E2    05 01 00                  ADD         AX,0x0001 
06E5    89 46 EE                  MOV         word ptr -0x12[BP],AX 
06E8    89 D0                     MOV         AX,DX 
06EA    15 00 00                  ADC         AX,0x0000 
06ED    89 46 EA                  MOV         word ptr -0x16[BP],AX 
06F0    B8 FF FF                  MOV         AX,0xffff 
06F3    31 D2                     XOR         DX,DX 
06F5    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
06F8    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
06FB    9A 00 00 00 00            CALL        __U4D 
0700    3B 56 EA                  CMP         DX,word ptr -0x16[BP] 
0703    73 03                     JAE         L$79 
0705                          L$78:
0705    E9 10 FF                  JMP         L$66 
0708                          L$79:
0708    75 05                     JNE         L$80 
070A    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
070D    72 F6                     JB          L$78 
070F                          L$80:
070F    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
0712    05 01 00                  ADD         AX,0x0001 
0715    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0718    83 D2 00                  ADC         DX,0x0000 
071B    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
071E    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0721    9A 00 00 00 00            CALL        __U4M 
0726    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
0729    0B 5E EC                  OR          BX,word ptr -0x14[BP] 
072C    74 D7                     JE          L$78 
072E    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
0732    75 D1                     JNE         L$78 
0734    83 7E EC FE               CMP         word ptr -0x14[BP],0xfffe 
0738    77 CB                     JA          L$78 
073A    89 D3                     MOV         BX,DX 
073C    09 C3                     OR          BX,AX 
073E    74 C5                     JE          L$78 
0740    85 D2                     TEST        DX,DX 
0742    75 C1                     JNE         L$78 
0744    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
0747    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
074A    89 5C 3C                  MOV         word ptr 0x3c[SI],BX 
074D    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0750    89 5C 3E                  MOV         word ptr 0x3e[SI],BX 
0753    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
0756    89 5C 40                  MOV         word ptr 0x40[SI],BX 
0759    89 44 42                  MOV         word ptr 0x42[SI],AX 
075C    89 54 44                  MOV         word ptr 0x44[SI],DX 
075F    89 F8                     MOV         AX,DI 
0761    05 07 00                  ADD         AX,0x0007 
0764    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
0767    83 D2 00                  ADC         DX,0x0000 
076A    B9 03 00                  MOV         CX,0x0003 
076D                          L$81:
076D    D1 EA                     SHR         DX,0x01 
076F    D1 D8                     RCR         AX,0x01 
0771    E2 FA                     LOOP        L$81 
0773    88 44 49                  MOV         byte ptr 0x49[SI],AL 
0776    84 C0                     TEST        AL,AL 
0778    75 04                     JNE         L$82 
077A    C6 44 49 01               MOV         byte ptr 0x49[SI],0x01 
077E                          L$82:
077E    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0781    8B 4C 3E                  MOV         CX,word ptr 0x3e[SI] 
0784    8B 5C 3C                  MOV         BX,word ptr 0x3c[SI] 
0787    89 F0                     MOV         AX,SI 
0789    8C DA                     MOV         DX,DS 
078B    9A 00 00 00 00            CALL        void far ImageDecoder::CalculateImageDimensions( int, int ) 
0790    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0793    C6 44 37 01               MOV         byte ptr 0x37[SI],0x01 
0797    80 7C 09 00               CMP         byte ptr 0x9[SI],0x00 
079B    74 06                     JE          L$83 
079D    C6 44 08 02               MOV         byte ptr 0x8[SI],0x02 
07A1    EB 0C                     JMP         L$84 
07A3                          L$83:
07A3    89 F0                     MOV         AX,SI 
07A5    8C DA                     MOV         DX,DS 
07A7    0E                        PUSH        CS 
07A8    E8 00 00                  CALL        bool far PngDecoder::AllocateOutputImage() 
07AB    84 C0                     TEST        AL,AL 
07AD    74 02                     JE          L$85 
07AF                          L$84:
07AF    B0 01                     MOV         AL,0x01 
07B1                          L$85:
07B1    89 EC                     MOV         SP,BP 
07B3    5D                        POP         BP 
07B4                          L$86:
07B4    5F                        POP         DI 
07B5    5E                        POP         SI 
07B6    59                        POP         CX 
07B7    5B                        POP         BX 
07B8    CB                        RETF        

Routine Size: 572 bytes,    Routine Base: Png_TEXT + 057D

07B9                          bool far PngDecoder::AllocateOutputImage():
07B9    53                        PUSH        BX 
07BA    51                        PUSH        CX 
07BB    56                        PUSH        SI 
07BC    57                        PUSH        DI 
07BD    55                        PUSH        BP 
07BE    89 E5                     MOV         BP,SP 
07C0    83 EC 20                  SUB         SP,0x0020 
07C3    50                        PUSH        AX 
07C4    52                        PUSH        DX 
07C5    8E DA                     MOV         DS,DX 
07C7    89 C3                     MOV         BX,AX 
07C9    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
07CC    89 C6                     MOV         SI,AX 
07CE    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
07D1    83 3F 00                  CMP         word ptr [BX],0x0000 
07D4    74 06                     JE          L$87 
07D6    83 7F 02 00               CMP         word ptr 0x2[BX],0x0000 
07DA    75 04                     JNE         L$88 
07DC                          L$87:
07DC    30 C0                     XOR         AL,AL 
07DE    EB D1                     JMP         L$85 
07E0                          L$88:
07E0    80 7F 06 01               CMP         byte ptr 0x6[BX],0x01 
07E4    75 0B                     JNE         L$89 
07E6    8B 07                     MOV         AX,word ptr [BX] 
07E8    05 07 00                  ADD         AX,0x0007 
07EB    B1 03                     MOV         CL,0x03 
07ED    D3 E8                     SHR         AX,CL 
07EF    EB 02                     JMP         L$90 
07F1                          L$89:
07F1    8B 07                     MOV         AX,word ptr [BX] 
07F3                          L$90:
07F3    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
07F6    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
07F9    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
07FC    8B 76 DE                  MOV         SI,word ptr -0x22[BP] 
07FF    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
0802    89 47 04                  MOV         word ptr 0x4[BX],AX 
0805    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
0808    89 F3                     MOV         BX,SI 
080A    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
080D    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
0810    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0813    31 D2                     XOR         DX,DX 
0815    BB 07 00                  MOV         BX,0x0007 
0818    31 C9                     XOR         CX,CX 
081A    9A 00 00 00 00            CALL        __U4M 
081F    85 D2                     TEST        DX,DX 
0821    75 B9                     JNE         L$87 
0823    89 C3                     MOV         BX,AX 
0825    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
0828    8C D2                     MOV         DX,SS 
082A    8D 76 E0                  LEA         SI,-0x20[BP] 
082D    9A 00 00 00 00            CALL        MemBlockHandle far MemBlockAllocator::Allocate( short unsigned ) 
0832    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
0835    8B 7E DE                  MOV         DI,word ptr -0x22[BP] 
0838    8B 7D 04                  MOV         DI,word ptr 0x4[DI] 
083B    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
083E    8E 47 06                  MOV         ES,word ptr 0x6[BX] 
0841    8D 7D 08                  LEA         DI,0x8[DI] 
0844    16                        PUSH        SS 
0845    1F                        POP         DS 
0846    8D 76 E0                  LEA         SI,-0x20[BP] 
0849    A5                        MOVSW       
084A    A5                        MOVSW       
084B    A5                        MOVSW       
084C    A4                        MOVSB       
084D    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
0850    C5 47 04                  LDS         AX,dword ptr 0x4[BX] 
0853    89 C3                     MOV         BX,AX 
0855    83 C3 08                  ADD         BX,0x0008 
0858    8A 07                     MOV         AL,byte ptr [BX] 
085A    84 C0                     TEST        AL,AL 
085C    77 03                     JA          L$92 
085E                          L$91:
085E    E9 7B FF                  JMP         L$87 
0861                          L$92:
0861    3C 04                     CMP         AL,0x04 
0863    77 F9                     JA          L$91 
0865    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
0868    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
086B    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
086E    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
0871    05 08 00                  ADD         AX,0x0008 
0874    BB A4 01                  MOV         BX,0x01a4 
0877    53                        PUSH        BX 
0878    BB 19 00                  MOV         BX,offset L$232 
087B    B9 00 00                  MOV         CX,Png_DATA2 
087E    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0883    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0886    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0889    31 C9                     XOR         CX,CX 
088B    EB 01                     JMP         L$94 
088D                          L$93:
088D    41                        INC         CX 
088E                          L$94:
088E    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
0891    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
0894    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0897    8B 76 DE                  MOV         SI,word ptr -0x22[BP] 
089A    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
089D    3B 4F 02                  CMP         CX,word ptr 0x2[BX] 
08A0    73 4E                     JAE         L$96 
08A2    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
08A5    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
08A8    8C D2                     MOV         DX,SS 
08AA    8D 76 E8                  LEA         SI,-0x18[BP] 
08AD    9A 00 00 00 00            CALL        MemBlockHandle far MemBlockAllocator::Allocate( short unsigned ) 
08B2    89 C8                     MOV         AX,CX 
08B4    BA 07 00                  MOV         DX,0x0007 
08B7    F7 EA                     IMUL        DX 
08B9    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
08BC    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
08BF    01 C3                     ADD         BX,AX 
08C1    8E C2                     MOV         ES,DX 
08C3    89 DF                     MOV         DI,BX 
08C5    16                        PUSH        SS 
08C6    1F                        POP         DS 
08C7    8D 76 E8                  LEA         SI,-0x18[BP] 
08CA    A5                        MOVSW       
08CB    A5                        MOVSW       
08CC    A5                        MOVSW       
08CD    A4                        MOVSB       
08CE    8E DA                     MOV         DS,DX 
08D0    8A 07                     MOV         AL,byte ptr [BX] 
08D2    84 C0                     TEST        AL,AL 
08D4    76 04                     JBE         L$95 
08D6    3C 04                     CMP         AL,0x04 
08D8    76 B3                     JBE         L$93 
08DA                          L$95:
08DA    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
08DD    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
08E0    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
08E3    8B 76 DE                  MOV         SI,word ptr -0x22[BP] 
08E6    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
08E9    C6 47 08 00               MOV         byte ptr 0x8[BX],0x00 
08ED    E9 EC FE                  JMP         L$87 
08F0                          L$96:
08F0    8D 47 08                  LEA         AX,0x8[BX] 
08F3    8C DA                     MOV         DX,DS 
08F5    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
08FA    C7 46 FE 00 00            MOV         word ptr -0x2[BP],0x0000 
08FF    EB 03                     JMP         L$98 
0901                          L$97:
0901    FF 46 FE                  INC         word ptr -0x2[BP] 
0904                          L$98:
0904    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
0907    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
090A    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
090D    8B 76 DE                  MOV         SI,word ptr -0x22[BP] 
0910    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
0913    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0916    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
0919    72 03                     JB          L$99 
091B    E9 91 FE                  JMP         L$84 
091E                          L$99:
091E    8D 47 08                  LEA         AX,0x8[BX] 
0921    BA B2 01                  MOV         DX,0x01b2 
0924    52                        PUSH        DX 
0925    BB 31 00                  MOV         BX,offset L$233 
0928    B9 00 00                  MOV         CX,Png_DATA2 
092B    8C DA                     MOV         DX,DS 
092D    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0932    89 C1                     MOV         CX,AX 
0934    8E DA                     MOV         DS,DX 
0936    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0939    BA 07 00                  MOV         DX,0x0007 
093C    F7 EA                     IMUL        DX 
093E    89 C6                     MOV         SI,AX 
0940    01 CE                     ADD         SI,CX 
0942    16                        PUSH        SS 
0943    07                        POP         ES 
0944    8D 7E F0                  LEA         DI,-0x10[BP] 
0947    A5                        MOVSW       
0948    A5                        MOVSW       
0949    A5                        MOVSW       
094A    A4                        MOVSB       
094B    B8 B4 01                  MOV         AX,0x01b4 
094E    50                        PUSH        AX 
094F    BB 49 00                  MOV         BX,offset L$234 
0952    B9 00 00                  MOV         CX,Png_DATA2 
0955    8C D2                     MOV         DX,SS 
0957    8D 46 F0                  LEA         AX,-0x10[BP] 
095A    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
095F    89 C6                     MOV         SI,AX 
0961    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0964    85 D2                     TEST        DX,DX 
0966    75 04                     JNE         L$100 
0968    85 C0                     TEST        AX,AX 
096A    74 95                     JE          L$97 
096C                          L$100:
096C    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
096F    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
0972    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
0975    8B 7E DE                  MOV         DI,word ptr -0x22[BP] 
0978    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
097B    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
097E    80 7F 06 01               CMP         byte ptr 0x6[BX],0x01 
0982    B8 FF 00                  MOV         AX,0x00ff 
0985    89 D1                     MOV         CX,DX 
0987    89 C3                     MOV         BX,AX 
0989    89 F0                     MOV         AX,SI 
098B    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
098E    9A 00 00 00 00            CALL        memset_ 
0993    8C D2                     MOV         DX,SS 
0995    8D 46 F0                  LEA         AX,-0x10[BP] 
0998    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
099D    E9 61 FF                  JMP         L$97 

Routine Size: 487 bytes,    Routine Base: Png_TEXT + 07B9

09A0                          bool far PngDecoder::ProcessChunkData( char unsigned far * far *, int unsigned far & ):
09A0    56                        PUSH        SI 
09A1    57                        PUSH        DI 
09A2    55                        PUSH        BP 
09A3    89 E5                     MOV         BP,SP 
09A5    83 EC 06                  SUB         SP,0x0006 
09A8    89 C6                     MOV         SI,AX 
09AA    89 56 FA                  MOV         word ptr -0x6[BP],DX 
09AD    89 DF                     MOV         DI,BX 
09AF    89 4E FC                  MOV         word ptr -0x4[BP],CX 
09B2    8E DA                     MOV         DS,DX 
09B4    8A 44 0F                  MOV         AL,byte ptr 0xf[SI] 
09B7    3C 04                     CMP         AL,0x04 
09B9    74 32                     JE          L$104 
09BB    3C 03                     CMP         AL,0x03 
09BD    74 18                     JE          L$101 
09BF    3C 02                     CMP         AL,0x02 
09C1    75 28                     JNE         L$103 
09C3    FF 76 0C                  PUSH        word ptr 0xc[BP] 
09C6    FF 76 0A                  PUSH        word ptr 0xa[BP] 
09C9    89 F0                     MOV         AX,SI 
09CB    0E                        PUSH        CS 
09CC    E8 00 00                  CALL        bool far PngDecoder::ProcessPalette( char unsigned far * far *, int unsigned far & ) 
09CF    84 C0                     TEST        AL,AL 
09D1    74 67                     JE          L$106 
09D3    B0 01                     MOV         AL,0x01 
09D5    EB 63                     JMP         L$106 
09D7                          L$101:
09D7    FF 76 0C                  PUSH        word ptr 0xc[BP] 
09DA    FF 76 0A                  PUSH        word ptr 0xa[BP] 
09DD    89 F0                     MOV         AX,SI 
09DF    0E                        PUSH        CS 
09E0    E8 00 00                  CALL        bool far PngDecoder::ProcessTransparency( char unsigned far * far *, int unsigned far & ) 
09E3    84 C0                     TEST        AL,AL 
09E5    74 53                     JE          L$106 
09E7                          L$102:
09E7    B0 01                     MOV         AL,0x01 
09E9    EB 4F                     JMP         L$106 
09EB                          L$103:
09EB    EB 4B                     JMP         L$105 
09ED                          L$104:
09ED    8B 44 2E                  MOV         AX,word ptr 0x2e[SI] 
09F0    8B 4C 30                  MOV         CX,word ptr 0x30[SI] 
09F3    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
09F6    8B 17                     MOV         DX,word ptr [BX] 
09F8    89 C3                     MOV         BX,AX 
09FA    89 D0                     MOV         AX,DX 
09FC    E8 68 F6                  CALL        int unsigned far PngChunkTakeSize( int unsigned, long unsigned ) 
09FF    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0A02    50                        PUSH        AX 
0A03    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0A06    8B 1D                     MOV         BX,word ptr [DI] 
0A08    8B 4D 02                  MOV         CX,word ptr 0x2[DI] 
0A0B    89 F0                     MOV         AX,SI 
0A0D    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0A10    0E                        PUSH        CS 
0A11    E8 00 00                  CALL        bool far PngDecoder::AppendIDAT( char unsigned far *, int unsigned ) 
0A14    84 C0                     TEST        AL,AL 
0A16    74 22                     JE          L$106 
0A18    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0A1B    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0A1E    01 05                     ADD         word ptr [DI],AX 
0A20    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0A23    29 07                     SUB         word ptr [BX],AX 
0A25    31 C9                     XOR         CX,CX 
0A27    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0A2A    29 44 2E                  SUB         word ptr 0x2e[SI],AX 
0A2D    19 4C 30                  SBB         word ptr 0x30[SI],CX 
0A30    01 44 32                  ADD         word ptr 0x32[SI],AX 
0A33    11 4C 34                  ADC         word ptr 0x34[SI],CX 
0A36    EB AF                     JMP         L$102 
0A38                          L$105:
0A38    30 C0                     XOR         AL,AL 
0A3A                          L$106:
0A3A    89 EC                     MOV         SP,BP 
0A3C                          L$107:
0A3C    5D                        POP         BP 
0A3D    5F                        POP         DI 
0A3E                          L$108:
0A3E    5E                        POP         SI 
0A3F    CA 04 00                  RETF        0x0004 

Routine Size: 162 bytes,    Routine Base: Png_TEXT + 09A0

0A42                          bool far PngDecoder::ProcessPalette( char unsigned far * far *, int unsigned far & ):
0A42    56                        PUSH        SI 
0A43    57                        PUSH        DI 
0A44    55                        PUSH        BP 
0A45    89 E5                     MOV         BP,SP 
0A47    83 EC 06                  SUB         SP,0x0006 
0A4A    89 C6                     MOV         SI,AX 
0A4C    8E DA                     MOV         DS,DX 
0A4E    89 DF                     MOV         DI,BX 
0A50    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0A53                          L$109:
0A53    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0A56    26 83 3F 00               CMP         word ptr ES:[BX],0x0000 
0A5A    76 8B                     JBE         L$102 
0A5C    8B 5C 30                  MOV         BX,word ptr 0x30[SI] 
0A5F    0B 5C 2E                  OR          BX,word ptr 0x2e[SI] 
0A62    85 DB                     TEST        BX,BX 
0A64    76 81                     JBE         L$102 
0A66    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
0A69    26 8B 1D                  MOV         BX,word ptr ES:[DI] 
0A6C    26 8B 4D 02               MOV         CX,word ptr ES:0x2[DI] 
0A70    8E C1                     MOV         ES,CX 
0A72    26 8A 07                  MOV         AL,byte ptr ES:[BX] 
0A75    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0A78    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
0A7B    26 89 4D 02               MOV         word ptr ES:0x2[DI],CX 
0A7F    43                        INC         BX 
0A80    26 89 1D                  MOV         word ptr ES:[DI],BX 
0A83    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0A86    26 FF 0F                  DEC         word ptr ES:[BX] 
0A89    8B 44 32                  MOV         AX,word ptr 0x32[SI] 
0A8C    8B 54 34                  MOV         DX,word ptr 0x34[SI] 
0A8F    BB 03 00                  MOV         BX,0x0003 
0A92    31 C9                     XOR         CX,CX 
0A94    9A 00 00 00 00            CALL        __U4D 
0A99    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0A9C    8B 44 32                  MOV         AX,word ptr 0x32[SI] 
0A9F    8B 54 34                  MOV         DX,word ptr 0x34[SI] 
0AA2    BB 03 00                  MOV         BX,0x0003 
0AA5    31 C9                     XOR         CX,CX 
0AA7    9A 00 00 00 00            CALL        __U4D 
0AAC    89 D9                     MOV         CX,BX 
0AAE    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0AB1    3D 00 01                  CMP         AX,0x0100 
0AB4    72 04                     JB          L$110 
0AB6    30 C0                     XOR         AL,AL 
0AB8    EB 80                     JMP         L$106 
0ABA                          L$110:
0ABA    BB 03 00                  MOV         BX,0x0003 
0ABD    F7 E3                     MUL         BX 
0ABF    88 CB                     MOV         BL,CL 
0AC1    01 C3                     ADD         BX,AX 
0AC3    01 F3                     ADD         BX,SI 
0AC5    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0AC8    88 47 4A                  MOV         byte ptr 0x4a[BX],AL 
0ACB    80 F9 02                  CMP         CL,0x02 
0ACE    75 08                     JNE         L$111 
0AD0    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0AD3    40                        INC         AX 
0AD4    89 84 4A 04               MOV         word ptr 0x44a[SI],AX 
0AD8                          L$111:
0AD8    83 44 32 01               ADD         word ptr 0x32[SI],0x0001 
0ADC    83 54 34 00               ADC         word ptr 0x34[SI],0x0000 
0AE0    83 44 2E FF               ADD         word ptr 0x2e[SI],0xffff 
0AE4    83 54 30 FF               ADC         word ptr 0x30[SI],0xffff 
0AE8    E9 68 FF                  JMP         L$109 

Routine Size: 169 bytes,    Routine Base: Png_TEXT + 0A42

0AEB                          bool far PngDecoder::ProcessTransparency( char unsigned far * far *, int unsigned far & ):
0AEB    56                        PUSH        SI 
0AEC    57                        PUSH        DI 
0AED    55                        PUSH        BP 
0AEE    89 E5                     MOV         BP,SP 
0AF0    89 C6                     MOV         SI,AX 
0AF2    8E DA                     MOV         DS,DX 
0AF4                          L$112:
0AF4    C4 7E 0A                  LES         DI,dword ptr 0xa[BP] 
0AF7    26 83 3D 00               CMP         word ptr ES:[DI],0x0000 
0AFB    76 53                     JBE         L$113 
0AFD    8B 44 30                  MOV         AX,word ptr 0x30[SI] 
0B00    0B 44 2E                  OR          AX,word ptr 0x2e[SI] 
0B03    85 C0                     TEST        AX,AX 
0B05    76 49                     JBE         L$113 
0B07    8E C1                     MOV         ES,CX 
0B09    26 8B 3F                  MOV         DI,word ptr ES:[BX] 
0B0C    26 8B 57 02               MOV         DX,word ptr ES:0x2[BX] 
0B10    8E C2                     MOV         ES,DX 
0B12    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
0B15    8E C1                     MOV         ES,CX 
0B17    26 89 57 02               MOV         word ptr ES:0x2[BX],DX 
0B1B    47                        INC         DI 
0B1C    26 89 3F                  MOV         word ptr ES:[BX],DI 
0B1F    C4 7E 0A                  LES         DI,dword ptr 0xa[BP] 
0B22    26 FF 0D                  DEC         word ptr ES:[DI] 
0B25    80 7C 47 03               CMP         byte ptr 0x47[SI],0x03 
0B29    75 28                     JNE         L$114 
0B2B    83 7C 34 00               CMP         word ptr 0x34[SI],0x0000 
0B2F    75 62                     JNE         L$116 
0B31    81 7C 32 00 01            CMP         word ptr 0x32[SI],0x0100 
0B36    73 5B                     JAE         L$116 
0B38    8B 7C 32                  MOV         DI,word ptr 0x32[SI] 
0B3B    01 F7                     ADD         DI,SI 
0B3D    88 85 4A 03               MOV         byte ptr 0x34a[DI],AL 
0B41    8B 54 32                  MOV         DX,word ptr 0x32[SI] 
0B44    42                        INC         DX 
0B45    89 94 4C 04               MOV         word ptr 0x44c[SI],DX 
0B49    3C FF                     CMP         AL,0xff 
0B4B    74 46                     JE          L$116 
0B4D    E9 77 00                  JMP         L$120 
0B50                          L$113:
0B50    E9 8F 00                  JMP         L$122 
0B53                          L$114:
0B53    80 7C 47 00               CMP         byte ptr 0x47[SI],0x00 
0B57    75 1C                     JNE         L$115 
0B59    8A B4 4E 04               MOV         DH,byte ptr 0x44e[SI] 
0B5D    88 C2                     MOV         DL,AL 
0B5F    89 94 4E 04               MOV         word ptr 0x44e[SI],DX 
0B63    83 7C 34 00               CMP         word ptr 0x34[SI],0x0000 
0B67    75 2A                     JNE         L$116 
0B69    83 7C 32 01               CMP         word ptr 0x32[SI],0x0001 
0B6D    75 60                     JNE         L$121 
0B6F    C6 44 3A 01               MOV         byte ptr 0x3a[SI],0x01 
0B73    EB 52                     JMP         L$120 
0B75                          L$115:
0B75    80 7C 47 02               CMP         byte ptr 0x47[SI],0x02 
0B79    75 54                     JNE         L$121 
0B7B    83 7C 34 00               CMP         word ptr 0x34[SI],0x0000 
0B7F    75 14                     JNE         L$117 
0B81    83 7C 32 02               CMP         word ptr 0x32[SI],0x0002 
0B85    73 0E                     JAE         L$117 
0B87    8A B4 50 04               MOV         DH,byte ptr 0x450[SI] 
0B8B    88 C2                     MOV         DL,AL 
0B8D    89 94 50 04               MOV         word ptr 0x450[SI],DX 
0B91    EB 24                     JMP         L$119 
0B93                          L$116:
0B93    EB 3A                     JMP         L$121 
0B95                          L$117:
0B95    83 7C 34 00               CMP         word ptr 0x34[SI],0x0000 
0B99    75 12                     JNE         L$118 
0B9B    83 7C 32 04               CMP         word ptr 0x32[SI],0x0004 
0B9F    73 0C                     JAE         L$118 
0BA1    8A B4 52 04               MOV         DH,byte ptr 0x452[SI] 
0BA5    88 C2                     MOV         DL,AL 
0BA7    89 94 52 04               MOV         word ptr 0x452[SI],DX 
0BAB    EB 0A                     JMP         L$119 
0BAD                          L$118:
0BAD    8A B4 54 04               MOV         DH,byte ptr 0x454[SI] 
0BB1    88 C2                     MOV         DL,AL 
0BB3    89 94 54 04               MOV         word ptr 0x454[SI],DX 
0BB7                          L$119:
0BB7    83 7C 34 00               CMP         word ptr 0x34[SI],0x0000 
0BBB    75 12                     JNE         L$121 
0BBD    83 7C 32 05               CMP         word ptr 0x32[SI],0x0005 
0BC1    75 0C                     JNE         L$121 
0BC3    C6 44 3A 01               MOV         byte ptr 0x3a[SI],0x01 
0BC7                          L$120:
0BC7    C4 7C 04                  LES         DI,dword ptr 0x4[SI] 
0BCA    26 C6 45 14 01            MOV         byte ptr ES:0x14[DI],0x01 
0BCF                          L$121:
0BCF    83 44 32 01               ADD         word ptr 0x32[SI],0x0001 
0BD3    83 54 34 00               ADC         word ptr 0x34[SI],0x0000 
0BD7    83 44 2E FF               ADD         word ptr 0x2e[SI],0xffff 
0BDB    83 54 30 FF               ADC         word ptr 0x30[SI],0xffff 
0BDF    E9 12 FF                  JMP         L$112 
0BE2                          L$122:
0BE2    B0 01                     MOV         AL,0x01 
0BE4    E9 55 FE                  JMP         L$107 

Routine Size: 252 bytes,    Routine Base: Png_TEXT + 0AEB

0BE7                          bool far PngDecoder::AppendIDAT( char unsigned far *, int unsigned ):
0BE7    56                        PUSH        SI 
0BE8    57                        PUSH        DI 
0BE9    55                        PUSH        BP 
0BEA    89 E5                     MOV         BP,SP 
0BEC    83 EC 06                  SUB         SP,0x0006 
0BEF    89 C6                     MOV         SI,AX 
0BF1    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0BF4    89 5E FA                  MOV         word ptr -0x6[BP],BX 
0BF7    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0BFA    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
0BFE    74 4F                     JE          L$125 
0C00    8E DA                     MOV         DS,DX 
0C02    8B 84 5A 04               MOV         AX,word ptr 0x45a[SI] 
0C06    31 D2                     XOR         DX,DX 
0C08    31 C9                     XOR         CX,CX 
0C0A    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0C0D    01 C7                     ADD         DI,AX 
0C0F    11 D1                     ADC         CX,DX 
0C11    75 13                     JNE         L$123 
0C13    83 FF FB                  CMP         DI,0xfffb 
0C16    77 0E                     JA          L$123 
0C18    89 FB                     MOV         BX,DI 
0C1A    89 F0                     MOV         AX,SI 
0C1C    8C DA                     MOV         DX,DS 
0C1E    0E                        PUSH        CS 
0C1F    E8 00 00                  CALL        bool far PngDecoder::EnsureCompressedCapacity( long unsigned ) 
0C22    84 C0                     TEST        AL,AL 
0C24    75 05                     JNE         L$124 
0C26                          L$123:
0C26    30 C0                     XOR         AL,AL 
0C28    E9 4A F9                  JMP         L$63 
0C2B                          L$124:
0C2B    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0C2E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C31    8B 84 56 04               MOV         AX,word ptr 0x456[SI] 
0C35    8B 94 58 04               MOV         DX,word ptr 0x458[SI] 
0C39    03 84 5A 04               ADD         AX,word ptr 0x45a[SI] 
0C3D    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0C40    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0C43    9A 00 00 00 00            CALL        memcpy_ 
0C48    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C4B    89 BC 5A 04               MOV         word ptr 0x45a[SI],DI 
0C4F                          L$125:
0C4F    B0 01                     MOV         AL,0x01 
0C51    E9 21 F9                  JMP         L$63 

Routine Size: 109 bytes,    Routine Base: Png_TEXT + 0BE7

0C54                          bool far PngDecoder::EnsureCompressedCapacity( long unsigned ):
0C54    56                        PUSH        SI 
0C55    57                        PUSH        DI 
0C56    55                        PUSH        BP 
0C57    89 E5                     MOV         BP,SP 
0C59    50                        PUSH        AX 
0C5A    89 C7                     MOV         DI,AX 
0C5C    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0C5F    89 C8                     MOV         AX,CX 
0C61    8E DA                     MOV         DS,DX 
0C63    8B 95 5C 04               MOV         DX,word ptr 0x45c[DI] 
0C67    85 C9                     TEST        CX,CX 
0C69    75 04                     JNE         L$126 
0C6B    39 D3                     CMP         BX,DX 
0C6D    76 55                     JBE         L$133 
0C6F                          L$126:
0C6F    85 D2                     TEST        DX,DX 
0C71    75 03                     JNE         L$127 
0C73    BA 00 04                  MOV         DX,0x0400 
0C76                          L$127:
0C76    89 D6                     MOV         SI,DX 
0C78    31 C9                     XOR         CX,CX 
0C7A                          L$128:
0C7A    39 C1                     CMP         CX,AX 
0C7C    72 06                     JB          L$129 
0C7E    75 16                     JNE         L$131 
0C80    39 DE                     CMP         SI,BX 
0C82    73 12                     JAE         L$131 
0C84                          L$129:
0C84    D1 E6                     SHL         SI,0x01 
0C86    D1 D1                     RCL         CX,0x01 
0C88    85 C9                     TEST        CX,CX 
0C8A    75 05                     JNE         L$130 
0C8C    83 FE FB                  CMP         SI,0xfffb 
0C8F    76 E9                     JBE         L$128 
0C91                          L$130:
0C91    BE FB FF                  MOV         SI,0xfffb 
0C94    31 C9                     XOR         CX,CX 
0C96                          L$131:
0C96    8D 5C 04                  LEA         BX,0x4[SI] 
0C99    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C9C    8B 85 56 04               MOV         AX,word ptr 0x456[DI] 
0CA0    8B 95 58 04               MOV         DX,word ptr 0x458[DI] 
0CA4    9A 00 00 00 00            CALL        realloc_ 
0CA9    85 D2                     TEST        DX,DX 
0CAB    75 08                     JNE         L$132 
0CAD    85 C0                     TEST        AX,AX 
0CAF    75 04                     JNE         L$132 
0CB1    30 C0                     XOR         AL,AL 
0CB3    EB 11                     JMP         L$134 
0CB5                          L$132:
0CB5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0CB8    89 85 56 04               MOV         word ptr 0x456[DI],AX 
0CBC    89 95 58 04               MOV         word ptr 0x458[DI],DX 
0CC0    89 B5 5C 04               MOV         word ptr 0x45c[DI],SI 
0CC4                          L$133:
0CC4    B0 01                     MOV         AL,0x01 
0CC6                          L$134:
0CC6    89 EC                     MOV         SP,BP 
0CC8    5D                        POP         BP 
0CC9    5F                        POP         DI 
0CCA    5E                        POP         SI 
0CCB    CB                        RETF        

Routine Size: 120 bytes,    Routine Base: Png_TEXT + 0C54

0CCC                          bool far PngDecoder::DecodeImage():
0CCC    53                        PUSH        BX 
0CCD    51                        PUSH        CX 
0CCE    56                        PUSH        SI 
0CCF    57                        PUSH        DI 
0CD0    55                        PUSH        BP 
0CD1    89 E5                     MOV         BP,SP 
0CD3    83 EC 08                  SUB         SP,0x0008 
0CD6    89 C6                     MOV         SI,AX 
0CD8    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0CDB    8E DA                     MOV         DS,DX 
0CDD    80 7C 38 00               CMP         byte ptr 0x38[SI],0x00 
0CE1    74 05                     JE          L$136 
0CE3                          L$135:
0CE3    B0 01                     MOV         AL,0x01 
0CE5    E9 C9 FA                  JMP         L$85 
0CE8                          L$136:
0CE8    80 7C 39 00               CMP         byte ptr 0x39[SI],0x00 
0CEC    75 03                     JNE         L$138 
0CEE                          L$137:
0CEE    E9 EB FA                  JMP         L$87 
0CF1                          L$138:
0CF1    83 BC 5A 04 04            CMP         word ptr 0x45a[SI],0x0004 
0CF6    72 F6                     JB          L$137 
0CF8    80 7C 47 03               CMP         byte ptr 0x47[SI],0x03 
0CFC    75 07                     JNE         L$139 
0CFE    83 BC 4A 04 00            CMP         word ptr 0x44a[SI],0x0000 
0D03    74 E9                     JE          L$137 
0D05                          L$139:
0D05    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D08    8B 44 42                  MOV         AX,word ptr 0x42[SI] 
0D0B    9A 00 00 00 00            CALL        malloc_ 
0D10    89 C7                     MOV         DI,AX 
0D12    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0D15    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0D18    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0D1B    85 D2                     TEST        DX,DX 
0D1D    75 04                     JNE         L$140 
0D1F    85 C0                     TEST        AX,AX 
0D21    74 CB                     JE          L$137 
0D23                          L$140:
0D23    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D26    8B 84 56 04               MOV         AX,word ptr 0x456[SI] 
0D2A    8B 94 58 04               MOV         DX,word ptr 0x458[SI] 
0D2E    03 84 5A 04               ADD         AX,word ptr 0x45a[SI] 
0D32    B9 04 00                  MOV         CX,0x0004 
0D35    31 DB                     XOR         BX,BX 
0D37    9A 00 00 00 00            CALL        memset_ 
0D3C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D3F    FF 74 42                  PUSH        word ptr 0x42[SI] 
0D42    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0D45    57                        PUSH        DI 
0D46    8B 9C 5A 04               MOV         BX,word ptr 0x45a[SI] 
0D4A    8B 84 56 04               MOV         AX,word ptr 0x456[SI] 
0D4E    8B 94 58 04               MOV         DX,word ptr 0x458[SI] 
0D52    9A 00 00 00 00            CALL        inflate_zlib_ 
0D57    85 D2                     TEST        DX,DX 
0D59    7C 0D                     JL          L$141 
0D5B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D5E    3B 54 44                  CMP         DX,word ptr 0x44[SI] 
0D61    75 05                     JNE         L$141 
0D63    3B 44 42                  CMP         AX,word ptr 0x42[SI] 
0D66    74 0E                     JE          L$142 
0D68                          L$141:
0D68    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0D6B    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0D6E    9A 00 00 00 00            CALL        free_ 
0D73    E9 66 FA                  JMP         L$87 
0D76                          L$142:
0D76    89 FB                     MOV         BX,DI 
0D78    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0D7B    89 F0                     MOV         AX,SI 
0D7D    8C DA                     MOV         DX,DS 
0D7F    0E                        PUSH        CS 
0D80    E8 00 00                  CALL        bool far PngDecoder::UnfilterScanlines( char unsigned far * ) 
0D83    84 C0                     TEST        AL,AL 
0D85    74 04                     JE          L$143 
0D87    B3 01                     MOV         BL,0x01 
0D89    EB 02                     JMP         L$144 
0D8B                          L$143:
0D8B    30 DB                     XOR         BL,BL 
0D8D                          L$144:
0D8D    88 D9                     MOV         CL,BL 
0D8F    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0D92    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0D95    9A 00 00 00 00            CALL        free_ 
0D9A    84 DB                     TEST        BL,BL 
0D9C    74 04                     JE          L$145 
0D9E    B0 01                     MOV         AL,0x01 
0DA0    EB 02                     JMP         L$146 
0DA2                          L$145:
0DA2    30 C0                     XOR         AL,AL 
0DA4                          L$146:
0DA4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0DA7    88 44 38                  MOV         byte ptr 0x38[SI],AL 
0DAA    84 C9                     TEST        CL,CL 
0DAC    75 03                     JNE         L$147 
0DAE    E9 2B FA                  JMP         L$87 
0DB1                          L$147:
0DB1    E9 2F FF                  JMP         L$135 

Routine Size: 232 bytes,    Routine Base: Png_TEXT + 0CCC

0DB4                          bool far PngDecoder::UnfilterScanlines( char unsigned far * ):
0DB4    56                        PUSH        SI 
0DB5    57                        PUSH        DI 
0DB6    55                        PUSH        BP 
0DB7    89 E5                     MOV         BP,SP 
0DB9    83 EC 16                  SUB         SP,0x0016 
0DBC    89 C6                     MOV         SI,AX 
0DBE    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0DC1    89 DF                     MOV         DI,BX 
0DC3    89 4E F0                  MOV         word ptr -0x10[BP],CX 
0DC6    8E DA                     MOV         DS,DX 
0DC8    8B 44 40                  MOV         AX,word ptr 0x40[SI] 
0DCB    9A 00 00 00 00            CALL        malloc_ 
0DD0    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0DD3    89 84 5E 04               MOV         word ptr 0x45e[SI],AX 
0DD7    89 94 60 04               MOV         word ptr 0x460[SI],DX 
0DDB    8B 44 40                  MOV         AX,word ptr 0x40[SI] 
0DDE    9A 00 00 00 00            CALL        malloc_ 
0DE3    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0DE6    89 84 62 04               MOV         word ptr 0x462[SI],AX 
0DEA    89 94 64 04               MOV         word ptr 0x464[SI],DX 
0DEE    8B 94 5E 04               MOV         DX,word ptr 0x45e[SI] 
0DF2    8B 84 60 04               MOV         AX,word ptr 0x460[SI] 
0DF6    85 C0                     TEST        AX,AX 
0DF8    75 04                     JNE         L$148 
0DFA    85 D2                     TEST        DX,DX 
0DFC    74 10                     JE          L$149 
0DFE                          L$148:
0DFE    8B 84 62 04               MOV         AX,word ptr 0x462[SI] 
0E02    8B 94 64 04               MOV         DX,word ptr 0x464[SI] 
0E06    85 D2                     TEST        DX,DX 
0E08    75 09                     JNE         L$150 
0E0A    85 C0                     TEST        AX,AX 
0E0C    75 05                     JNE         L$150 
0E0E                          L$149:
0E0E    30 C0                     XOR         AL,AL 
0E10    E9 B3 FE                  JMP         L$134 
0E13                          L$150:
0E13    8B 4C 40                  MOV         CX,word ptr 0x40[SI] 
0E16    31 DB                     XOR         BX,BX 
0E18    9A 00 00 00 00            CALL        memset_ 
0E1D    C7 46 F6 00 00            MOV         word ptr -0xa[BP],0x0000 
0E22    E9 A8 00                  JMP         L$159 
0E25                          L$151:
0E25    31 C9                     XOR         CX,CX 
0E27    EB 16                     JMP         L$154 
0E29                          L$152:
0E29    C7 46 EA 00 00            MOV         word ptr -0x16[BP],0x0000 
0E2E                          L$153:
0E2E    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0E31    C5 9C 5E 04               LDS         BX,dword ptr 0x45e[SI] 
0E35    01 CB                     ADD         BX,CX 
0E37    8A 07                     MOV         AL,byte ptr [BX] 
0E39    02 46 EA                  ADD         AL,byte ptr -0x16[BP] 
0E3C    88 07                     MOV         byte ptr [BX],AL 
0E3E    41                        INC         CX 
0E3F                          L$154:
0E3F    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0E42    3B 4C 40                  CMP         CX,word ptr 0x40[SI] 
0E45    73 4A                     JAE         L$158 
0E47    8A 54 49                  MOV         DL,byte ptr 0x49[SI] 
0E4A    30 F6                     XOR         DH,DH 
0E4C    39 D1                     CMP         CX,DX 
0E4E    72 D9                     JB          L$152 
0E50    89 CB                     MOV         BX,CX 
0E52    29 D3                     SUB         BX,DX 
0E54    C5 94 5E 04               LDS         DX,dword ptr 0x45e[SI] 
0E58    01 D3                     ADD         BX,DX 
0E5A    8A 07                     MOV         AL,byte ptr [BX] 
0E5C    30 E4                     XOR         AH,AH 
0E5E    89 46 EA                  MOV         word ptr -0x16[BP],AX 
0E61    EB CB                     JMP         L$153 
0E63                          L$155:
0E63    31 C9                     XOR         CX,CX 
0E65    EB 22                     JMP         L$157 
0E67                          L$156:
0E67    C5 84 5E 04               LDS         AX,dword ptr 0x45e[SI] 
0E6B    01 C8                     ADD         AX,CX 
0E6D    89 46 EC                  MOV         word ptr -0x14[BP],AX 
0E70    8E 46 F8                  MOV         ES,word ptr -0x8[BP] 
0E73    26 C4 94 62 04            LES         DX,dword ptr ES:0x462[SI] 
0E78    01 CA                     ADD         DX,CX 
0E7A    89 C3                     MOV         BX,AX 
0E7C    8A 07                     MOV         AL,byte ptr [BX] 
0E7E    89 D3                     MOV         BX,DX 
0E80    26 02 07                  ADD         AL,byte ptr ES:[BX] 
0E83    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
0E86    88 07                     MOV         byte ptr [BX],AL 
0E88    41                        INC         CX 
0E89                          L$157:
0E89    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0E8C    3B 4C 40                  CMP         CX,word ptr 0x40[SI] 
0E8F    72 D6                     JB          L$156 
0E91                          L$158:
0E91    FF 76 F6                  PUSH        word ptr -0xa[BP] 
0E94    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0E97    8B 9C 5E 04               MOV         BX,word ptr 0x45e[SI] 
0E9B    8B 8C 60 04               MOV         CX,word ptr 0x460[SI] 
0E9F    89 F0                     MOV         AX,SI 
0EA1    8C DA                     MOV         DX,DS 
0EA3    0E                        PUSH        CS 
0EA4    E8 00 00                  CALL        void far PngDecoder::EmitSourceRow( char unsigned far *, short unsigned ) 
0EA7    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0EAA    8B 84 62 04               MOV         AX,word ptr 0x462[SI] 
0EAE    8B 9C 64 04               MOV         BX,word ptr 0x464[SI] 
0EB2    8B 8C 5E 04               MOV         CX,word ptr 0x45e[SI] 
0EB6    8B 94 60 04               MOV         DX,word ptr 0x460[SI] 
0EBA    89 8C 62 04               MOV         word ptr 0x462[SI],CX 
0EBE    89 94 64 04               MOV         word ptr 0x464[SI],DX 
0EC2    89 84 5E 04               MOV         word ptr 0x45e[SI],AX 
0EC6    89 9C 60 04               MOV         word ptr 0x460[SI],BX 
0ECA    FF 46 F6                  INC         word ptr -0xa[BP] 
0ECD                          L$159:
0ECD    C5 46 F6                  LDS         AX,dword ptr -0xa[BP] 
0ED0    3B 44 3E                  CMP         AX,word ptr 0x3e[SI] 
0ED3    72 63                     JB          L$167 
0ED5    E9 EC FD                  JMP         L$133 
0ED8                          L$160:
0ED8    31 C9                     XOR         CX,CX 
0EDA    EB 34                     JMP         L$163 
0EDC                          L$161:
0EDC    31 D2                     XOR         DX,DX 
0EDE                          L$162:
0EDE    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0EE1    C5 9C 62 04               LDS         BX,dword ptr 0x462[SI] 
0EE5    01 CB                     ADD         BX,CX 
0EE7    8A 37                     MOV         DH,byte ptr [BX] 
0EE9    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0EEC    C5 9C 5E 04               LDS         BX,dword ptr 0x45e[SI] 
0EF0    01 CB                     ADD         BX,CX 
0EF2    8A 07                     MOV         AL,byte ptr [BX] 
0EF4    88 46 EC                  MOV         byte ptr -0x14[BP],AL 
0EF7    C6 46 ED 00               MOV         byte ptr -0x13[BP],0x00 
0EFB    88 D0                     MOV         AL,DL 
0EFD    30 E4                     XOR         AH,AH 
0EFF    88 76 EE                  MOV         byte ptr -0x12[BP],DH 
0F02    88 66 EF                  MOV         byte ptr -0x11[BP],AH 
0F05    03 46 EE                  ADD         AX,word ptr -0x12[BP] 
0F08    D1 F8                     SAR         AX,0x01 
0F0A    03 46 EC                  ADD         AX,word ptr -0x14[BP] 
0F0D    88 07                     MOV         byte ptr [BX],AL 
0F0F    41                        INC         CX 
0F10                          L$163:
0F10    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0F13    3B 4C 40                  CMP         CX,word ptr 0x40[SI] 
0F16    72 03                     JB          L$165 
0F18                          L$164:
0F18    E9 76 FF                  JMP         L$158 
0F1B                          L$165:
0F1B    8A 44 49                  MOV         AL,byte ptr 0x49[SI] 
0F1E    30 E4                     XOR         AH,AH 
0F20    39 C1                     CMP         CX,AX 
0F22    72 B8                     JB          L$161 
0F24    89 CB                     MOV         BX,CX 
0F26    29 C3                     SUB         BX,AX 
0F28    C5 94 5E 04               LDS         DX,dword ptr 0x45e[SI] 
0F2C    01 D3                     ADD         BX,DX 
0F2E    8A 17                     MOV         DL,byte ptr [BX] 
0F30    30 F6                     XOR         DH,DH 
0F32    EB AA                     JMP         L$162 
0F34                          L$166:
0F34    31 C9                     XOR         CX,CX 
0F36    EB 3E                     JMP         L$169 
0F38                          L$167:
0F38    E9 A4 00                  JMP         L$173 
0F3B                          L$168:
0F3B    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0F3E    8B 84 5E 04               MOV         AX,word ptr 0x45e[SI] 
0F42    8B 94 60 04               MOV         DX,word ptr 0x460[SI] 
0F46    89 56 EC                  MOV         word ptr -0x14[BP],DX 
0F49    01 C8                     ADD         AX,CX 
0F4B    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0F4E    8A 5E F4                  MOV         BL,byte ptr -0xc[BP] 
0F51    30 FF                     XOR         BH,BH 
0F53    8A 56 FA                  MOV         DL,byte ptr -0x6[BP] 
0F56    30 F6                     XOR         DH,DH 
0F58    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0F5B    30 E4                     XOR         AH,AH 
0F5D    E8 00 00                  CALL        char unsigned far PngPaethPredictor( char unsigned, char unsigned, char unsigned ) 
0F60    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
0F63    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
0F66    8A 17                     MOV         DL,byte ptr [BX] 
0F68    00 C2                     ADD         DL,AL 
0F6A    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0F6D    C5 9C 5E 04               LDS         BX,dword ptr 0x45e[SI] 
0F71    01 CB                     ADD         BX,CX 
0F73    88 17                     MOV         byte ptr [BX],DL 
0F75    41                        INC         CX 
0F76                          L$169:
0F76    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0F79    3B 4C 40                  CMP         CX,word ptr 0x40[SI] 
0F7C    73 9A                     JAE         L$164 
0F7E    8A 44 49                  MOV         AL,byte ptr 0x49[SI] 
0F81    30 E4                     XOR         AH,AH 
0F83    39 C1                     CMP         CX,AX 
0F85    72 10                     JB          L$170 
0F87    89 CB                     MOV         BX,CX 
0F89    29 C3                     SUB         BX,AX 
0F8B    C5 94 5E 04               LDS         DX,dword ptr 0x45e[SI] 
0F8F    01 D3                     ADD         BX,DX 
0F91    8A 17                     MOV         DL,byte ptr [BX] 
0F93    30 F6                     XOR         DH,DH 
0F95    EB 02                     JMP         L$171 
0F97                          L$170:
0F97    31 D2                     XOR         DX,DX 
0F99                          L$171:
0F99    88 56 FE                  MOV         byte ptr -0x2[BP],DL 
0F9C    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0F9F    8B 84 62 04               MOV         AX,word ptr 0x462[SI] 
0FA3    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0FA6    8B 84 64 04               MOV         AX,word ptr 0x464[SI] 
0FAA    8E D8                     MOV         DS,AX 
0FAC    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
0FAF    01 CB                     ADD         BX,CX 
0FB1    8A 17                     MOV         DL,byte ptr [BX] 
0FB3    88 56 FA                  MOV         byte ptr -0x6[BP],DL 
0FB6    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0FB9    8A 5C 49                  MOV         BL,byte ptr 0x49[SI] 
0FBC    30 FF                     XOR         BH,BH 
0FBE    39 D9                     CMP         CX,BX 
0FC0    72 15                     JB          L$172 
0FC2    89 CA                     MOV         DX,CX 
0FC4    29 DA                     SUB         DX,BX 
0FC6    89 D3                     MOV         BX,DX 
0FC8    8E D8                     MOV         DS,AX 
0FCA    03 5E F2                  ADD         BX,word ptr -0xe[BP] 
0FCD    8A 07                     MOV         AL,byte ptr [BX] 
0FCF    30 E4                     XOR         AH,AH 
0FD1    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0FD4    E9 64 FF                  JMP         L$168 
0FD7                          L$172:
0FD7    C7 46 F4 00 00            MOV         word ptr -0xc[BP],0x0000 
0FDC    E9 5C FF                  JMP         L$168 
0FDF                          L$173:
0FDF    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0FE2    8A 05                     MOV         AL,byte ptr [DI] 
0FE4    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
0FE7    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0FEA    FF 74 40                  PUSH        word ptr 0x40[SI] 
0FED    47                        INC         DI 
0FEE    8B 84 5E 04               MOV         AX,word ptr 0x45e[SI] 
0FF2    8B 94 60 04               MOV         DX,word ptr 0x460[SI] 
0FF6    89 FB                     MOV         BX,DI 
0FF8    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
0FFB    9A 00 00 00 00            CALL        memcpy_ 
1000    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1003    03 7C 40                  ADD         DI,word ptr 0x40[SI] 
1006    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1009    3C 02                     CMP         AL,0x02 
100B    72 16                     JB          L$177 
100D    77 03                     JA          L$174 
100F    E9 51 FE                  JMP         L$155 
1012                          L$174:
1012    3C 04                     CMP         AL,0x04 
1014    75 03                     JNE         L$175 
1016    E9 1B FF                  JMP         L$166 
1019                          L$175:
1019    3C 03                     CMP         AL,0x03 
101B    75 03                     JNE         L$176 
101D    E9 B8 FE                  JMP         L$160 
1020                          L$176:
1020    E9 EB FD                  JMP         L$149 
1023                          L$177:
1023    3C 01                     CMP         AL,0x01 
1025    75 03                     JNE         L$178 
1027    E9 FB FD                  JMP         L$151 
102A                          L$178:
102A    84 C0                     TEST        AL,AL 
102C    75 03                     JNE         L$179 
102E    E9 60 FE                  JMP         L$158 
1031                          L$179:
1031    E9 DA FD                  JMP         L$149 

Routine Size: 640 bytes,    Routine Base: Png_TEXT + 0DB4

1034                          void far PngDecoder::EmitSourceRow( char unsigned far *, short unsigned ):
1034    56                        PUSH        SI 
1035    57                        PUSH        DI 
1036    55                        PUSH        BP 
1037    89 E5                     MOV         BP,SP 
1039    83 EC 0E                  SUB         SP,0x000e 
103C    89 C6                     MOV         SI,AX 
103E    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1041    89 5E F8                  MOV         word ptr -0x8[BP],BX 
1044    89 4E FC                  MOV         word ptr -0x4[BP],CX 
1047    8E DA                     MOV         DS,DX 
1049    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
104C    8B 7F 02                  MOV         DI,word ptr 0x2[BX] 
104F    C7 46 F4 00 00            MOV         word ptr -0xc[BP],0x0000 
1054    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1057    31 D2                     XOR         DX,DX 
1059    89 FB                     MOV         BX,DI 
105B    31 C9                     XOR         CX,CX 
105D    9A 00 00 00 00            CALL        __U4M 
1062    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1065    8B 5C 3E                  MOV         BX,word ptr 0x3e[SI] 
1068    89 5E F6                  MOV         word ptr -0xa[BP],BX 
106B    31 C9                     XOR         CX,CX 
106D    9A 00 00 00 00            CALL        __U4D 
1072    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1075    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1078    05 01 00                  ADD         AX,0x0001 
107B    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
107E    83 D2 00                  ADC         DX,0x0000 
1081    89 FB                     MOV         BX,DI 
1083    31 C9                     XOR         CX,CX 
1085    9A 00 00 00 00            CALL        __U4M 
108A    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
108D    31 C9                     XOR         CX,CX 
108F    9A 00 00 00 00            CALL        __U4D 
1094    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1097    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
109A    EB 17                     JMP         L$181 
109C                          L$180:
109C    57                        PUSH        DI 
109D    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
10A0    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
10A3    89 F0                     MOV         AX,SI 
10A5    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
10A8    0E                        PUSH        CS 
10A9    E8 00 00                  CALL        void far PngDecoder::EmitRow( char unsigned far *, int ) 
10AC    47                        INC         DI 
10AD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
10B0    89 7C 02                  MOV         word ptr 0x2[SI],DI 
10B3                          L$181:
10B3    3B 7E FA                  CMP         DI,word ptr -0x6[BP] 
10B6    7C 03                     JL          L$183 
10B8                          L$182:
10B8    E9 BA F4                  JMP         L$63 
10BB                          L$183:
10BB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
10BE    C5 5C 04                  LDS         BX,dword ptr 0x4[SI] 
10C1    3B 7F 02                  CMP         DI,word ptr 0x2[BX] 
10C4    72 D6                     JB          L$180 
10C6    EB F0                     JMP         L$182 

Routine Size: 148 bytes,    Routine Base: Png_TEXT + 1034

10C8                          void far PngDecoder::EmitRow( char unsigned far *, int ):
10C8    56                        PUSH        SI 
10C9    57                        PUSH        DI 
10CA    55                        PUSH        BP 
10CB    89 E5                     MOV         BP,SP 
10CD    83 EC 2A                  SUB         SP,0x002a 
10D0    50                        PUSH        AX 
10D1    52                        PUSH        DX 
10D2    53                        PUSH        BX 
10D3    51                        PUSH        CX 
10D4    8E DA                     MOV         DS,DX 
10D6    89 C3                     MOV         BX,AX 
10D8    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
10DB    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
10DE    05 08 00                  ADD         AX,0x0008 
10E1    BB CF 02                  MOV         BX,0x02cf 
10E4    53                        PUSH        BX 
10E5    BB 61 00                  MOV         BX,offset L$235 
10E8    B9 00 00                  MOV         CX,Png_DATA2 
10EB    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
10F0    89 C1                     MOV         CX,AX 
10F2    8E DA                     MOV         DS,DX 
10F4    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
10F7    BA 07 00                  MOV         DX,0x0007 
10FA    F7 EA                     IMUL        DX 
10FC    89 C6                     MOV         SI,AX 
10FE    01 CE                     ADD         SI,CX 
1100    16                        PUSH        SS 
1101    07                        POP         ES 
1102    8D 7E D6                  LEA         DI,-0x2a[BP] 
1105    A5                        MOVSW       
1106    A5                        MOVSW       
1107    A5                        MOVSW       
1108    A4                        MOVSB       
1109    B8 D1 02                  MOV         AX,0x02d1 
110C    50                        PUSH        AX 
110D    BB 79 00                  MOV         BX,offset L$236 
1110    B9 00 00                  MOV         CX,Png_DATA2 
1113    8C D2                     MOV         DX,SS 
1115    8D 46 D6                  LEA         AX,-0x2a[BP] 
1118    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
111D    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
1120    89 56 E0                  MOV         word ptr -0x20[BP],DX 
1123    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
1126    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
1129    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
112C    8B 76 D4                  MOV         SI,word ptr -0x2c[BP] 
112F    8E 5C 06                  MOV         DS,word ptr 0x6[SI] 
1132    80 7F 06 08               CMP         byte ptr 0x6[BX],0x08 
1136    75 04                     JNE         L$184 
1138    31 F6                     XOR         SI,SI 
113A    EB 04                     JMP         L$186 
113C                          L$184:
113C    E9 B4 00                  JMP         L$189 
113F                          L$185:
113F    46                        INC         SI 
1140                          L$186:
1140    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
1143    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
1146    C5 7F 04                  LDS         DI,dword ptr 0x4[BX] 
1149    3B 35                     CMP         SI,word ptr [DI] 
114B    73 69                     JAE         L$187 
114D    8E 46 D2                  MOV         ES,word ptr -0x2e[BP] 
1150    26 8B 5F 3C               MOV         BX,word ptr ES:0x3c[BX] 
1154    89 F0                     MOV         AX,SI 
1156    99                        CWD         
1157    31 C9                     XOR         CX,CX 
1159    9A 00 00 00 00            CALL        __U4M 
115E    8B 1D                     MOV         BX,word ptr [DI] 
1160    31 C9                     XOR         CX,CX 
1162    9A 00 00 00 00            CALL        __U4D 
1167    8D 5E FE                  LEA         BX,-0x2[BP] 
116A    16                        PUSH        SS 
116B    53                        PUSH        BX 
116C    8D 5E FC                  LEA         BX,-0x4[BP] 
116F    16                        PUSH        SS 
1170    53                        PUSH        BX 
1171    8D 5E EC                  LEA         BX,-0x14[BP] 
1174    16                        PUSH        SS 
1175    53                        PUSH        BX 
1176    8D 5E F0                  LEA         BX,-0x10[BP] 
1179    16                        PUSH        SS 
117A    53                        PUSH        BX 
117B    50                        PUSH        AX 
117C    8B 5E D0                  MOV         BX,word ptr -0x30[BP] 
117F    8B 4E CE                  MOV         CX,word ptr -0x32[BP] 
1182    8B 46 D4                  MOV         AX,word ptr -0x2c[BP] 
1185    8C C2                     MOV         DX,ES 
1187    0E                        PUSH        CS 
1188    E8 00 00                  CALL        void far PngDecoder::GetSourcePixel( char unsigned far *, short unsigned, char unsigned far &, char unsigned far &, char unsigned far &, char unsigned far & ) 
118B    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
118E    89 46 E8                  MOV         word ptr -0x18[BP],AX 
1191    8B 7E E6                  MOV         DI,word ptr -0x1a[BP] 
1194    01 F7                     ADD         DI,SI 
1196    80 7E FE 80               CMP         byte ptr -0x2[BP],0x80 
119A    73 1D                     JAE         L$188 
119C    8E D8                     MOV         DS,AX 
119E    C6 05 FF                  MOV         byte ptr [DI],0xff 
11A1    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
11A4    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
11A7    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
11AA    8B 7E D4                  MOV         DI,word ptr -0x2c[BP] 
11AD    8E 5D 06                  MOV         DS,word ptr 0x6[DI] 
11B0    C6 47 14 01               MOV         byte ptr 0x14[BX],0x01 
11B4    EB 89                     JMP         L$185 
11B6                          L$187:
11B6    E9 33 01                  JMP         L$198 
11B9                          L$188:
11B9    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
11BC    83 E3 03                  AND         BX,0x0003 
11BF    D1 E3                     SHL         BX,0x01 
11C1    D1 E3                     SHL         BX,0x01 
11C3    89 F0                     MOV         AX,SI 
11C5    25 03 00                  AND         AX,0x0003 
11C8    01 C3                     ADD         BX,AX 
11CA    36 8A 87 00 00            MOV         AL,byte ptr SS:char signed const far ImageDecoder::colourDitherMatrix[][BX] 
11CF    98                        CBW         
11D0    50                        PUSH        AX 
11D1    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
11D4    30 E4                     XOR         AH,AH 
11D6    50                        PUSH        AX 
11D7    8A 4E EC                  MOV         CL,byte ptr -0x14[BP] 
11DA    30 ED                     XOR         CH,CH 
11DC    8A 5E F0                  MOV         BL,byte ptr -0x10[BP] 
11DF    30 FF                     XOR         BH,BH 
11E1    8B 46 D4                  MOV         AX,word ptr -0x2c[BP] 
11E4    8B 56 D2                  MOV         DX,word ptr -0x2e[BP] 
11E7    0E                        PUSH        CS 
11E8    E8 00 00                  CALL        char unsigned far PngDecoder::MapColour( char unsigned, char unsigned, char unsigned, int ) 
11EB    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
11EE    88 05                     MOV         byte ptr [DI],AL 
11F0    E9 4C FF                  JMP         L$185 
11F3                          L$189:
11F3    89 C6                     MOV         SI,AX 
11F5    89 56 DE                  MOV         word ptr -0x22[BP],DX 
11F8    C6 46 F4 00               MOV         byte ptr -0xc[BP],0x00 
11FC    C6 46 EE 80               MOV         byte ptr -0x12[BP],0x80 
1200    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1203    30 E4                     XOR         AH,AH 
1205    24 0F                     AND         AL,0x0f 
1207    B1 04                     MOV         CL,0x04 
1209    D3 E0                     SHL         AX,CL 
120B    8C 56 E4                  MOV         word ptr -0x1c[BP],SS 
120E    BA 00 00                  MOV         DX,offset char unsigned const far ImageDecoder::greyDitherMatrix[] 
1211    01 C2                     ADD         DX,AX 
1213    89 56 E2                  MOV         word ptr -0x1e[BP],DX 
1216    31 FF                     XOR         DI,DI 
1218    EB 01                     JMP         L$191 
121A                          L$190:
121A    47                        INC         DI 
121B                          L$191:
121B    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
121E    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
1221    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
1224    89 5E EA                  MOV         word ptr -0x16[BP],BX 
1227    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
122A    8E 5F 06                  MOV         DS,word ptr 0x6[BX] 
122D    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
1230    3B 3F                     CMP         DI,word ptr [BX] 
1232    72 03                     JB          L$192 
1234    E9 A7 00                  JMP         L$197 
1237                          L$192:
1237    8E 46 D2                  MOV         ES,word ptr -0x2e[BP] 
123A    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
123D    26 8B 5F 3C               MOV         BX,word ptr ES:0x3c[BX] 
1241    89 F8                     MOV         AX,DI 
1243    99                        CWD         
1244    31 C9                     XOR         CX,CX 
1246    9A 00 00 00 00            CALL        __U4M 
124B    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
124E    8B 1F                     MOV         BX,word ptr [BX] 
1250    31 C9                     XOR         CX,CX 
1252    9A 00 00 00 00            CALL        __U4D 
1257    8D 5E FA                  LEA         BX,-0x6[BP] 
125A    16                        PUSH        SS 
125B    53                        PUSH        BX 
125C    8D 5E F8                  LEA         BX,-0x8[BP] 
125F    16                        PUSH        SS 
1260    53                        PUSH        BX 
1261    8D 5E F2                  LEA         BX,-0xe[BP] 
1264    16                        PUSH        SS 
1265    53                        PUSH        BX 
1266    8D 5E F6                  LEA         BX,-0xa[BP] 
1269    16                        PUSH        SS 
126A    53                        PUSH        BX 
126B    50                        PUSH        AX 
126C    8B 5E D0                  MOV         BX,word ptr -0x30[BP] 
126F    8B 4E CE                  MOV         CX,word ptr -0x32[BP] 
1272    8B 46 D4                  MOV         AX,word ptr -0x2c[BP] 
1275    8C C2                     MOV         DX,ES 
1277    0E                        PUSH        CS 
1278    E8 00 00                  CALL        void far PngDecoder::GetSourcePixel( char unsigned far *, short unsigned, char unsigned far &, char unsigned far &, char unsigned far &, char unsigned far & ) 
127B    8A 46 F6                  MOV         AL,byte ptr -0xa[BP] 
127E    30 E4                     XOR         AH,AH 
1280    BA 4C 00                  MOV         DX,0x004c 
1283    F7 EA                     IMUL        DX 
1285    89 C3                     MOV         BX,AX 
1287    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
128A    30 E4                     XOR         AH,AH 
128C    BA 96 00                  MOV         DX,0x0096 
128F    F7 EA                     IMUL        DX 
1291    01 C3                     ADD         BX,AX 
1293    8A 46 F8                  MOV         AL,byte ptr -0x8[BP] 
1296    30 E4                     XOR         AH,AH 
1298    BA 1E 00                  MOV         DX,0x001e 
129B    F7 EA                     IMUL        DX 
129D    01 D8                     ADD         AX,BX 
129F    88 E0                     MOV         AL,AH 
12A1    98                        CBW         
12A2    80 7E FA 80               CMP         byte ptr -0x6[BP],0x80 
12A6    72 11                     JB          L$193 
12A8    89 FB                     MOV         BX,DI 
12AA    30 FF                     XOR         BH,BH 
12AC    80 E3 0F                  AND         BL,0x0f 
12AF    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
12B2    03 5E E2                  ADD         BX,word ptr -0x1e[BP] 
12B5    3A 07                     CMP         AL,byte ptr [BX] 
12B7    76 06                     JBE         L$194 
12B9                          L$193:
12B9    8A 46 EE                  MOV         AL,byte ptr -0x12[BP] 
12BC    08 46 F4                  OR          byte ptr -0xc[BP],AL 
12BF                          L$194:
12BF    D0 6E EE                  SHR         byte ptr -0x12[BP],0x01 
12C2    80 7E EE 00               CMP         byte ptr -0x12[BP],0x00 
12C6    74 03                     JE          L$196 
12C8                          L$195:
12C8    E9 4F FF                  JMP         L$190 
12CB                          L$196:
12CB    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
12CE    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
12D1    88 04                     MOV         byte ptr [SI],AL 
12D3    C6 46 F4 00               MOV         byte ptr -0xc[BP],0x00 
12D7    C6 46 EE 80               MOV         byte ptr -0x12[BP],0x80 
12DB    46                        INC         SI 
12DC    EB EA                     JMP         L$195 
12DE                          L$197:
12DE    80 7E EE 80               CMP         byte ptr -0x12[BP],0x80 
12E2    74 08                     JE          L$198 
12E4    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
12E7    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
12EA    88 04                     MOV         byte ptr [SI],AL 
12EC                          L$198:
12EC    8C D2                     MOV         DX,SS 
12EE    8D 46 D6                  LEA         AX,-0x2a[BP] 
12F1    9A 00 00 00 00            CALL        void far MemBlockHandle::Commit() 
12F6    E9 7C F2                  JMP         L$63 

Routine Size: 561 bytes,    Routine Base: Png_TEXT + 10C8

12F9                          void far PngDecoder::GetSourcePixel( char unsigned far *, short unsigned, char unsigned far &, char unsigned far &, char unsigned far &, char unsigned far & ):
12F9    56                        PUSH        SI 
12FA    57                        PUSH        DI 
12FB    55                        PUSH        BP 
12FC    89 E5                     MOV         BP,SP 
12FE    83 EC 06                  SUB         SP,0x0006 
1301    89 C6                     MOV         SI,AX 
1303    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1306    89 5E FC                  MOV         word ptr -0x4[BP],BX 
1309    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
130C    8B 7E 10                  MOV         DI,word ptr 0x10[BP] 
130F    C5 5E 18                  LDS         BX,dword ptr 0x18[BP] 
1312    C6 07 FF                  MOV         byte ptr [BX],0xff 
1315    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1318    8A 44 47                  MOV         AL,byte ptr 0x47[SI] 
131B    8E D9                     MOV         DS,CX 
131D    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
1320    01 D3                     ADD         BX,DX 
1322    3C 02                     CMP         AL,0x02 
1324    72 1B                     JB          L$200 
1326    76 1C                     JBE         L$201 
1328    3C 04                     CMP         AL,0x04 
132A    74 1A                     JE          L$202 
132C    3C 03                     CMP         AL,0x03 
132E    74 71                     JE          L$206 
1330    E9 99 01                  JMP         L$218 
1333                          L$199:
1333    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
1336    26 80 7C 46 08            CMP         byte ptr ES:0x46[SI],0x08 
133B    75 0C                     JNE         L$203 
133D    8A 07                     MOV         AL,byte ptr [BX] 
133F    EB 1C                     JMP         L$204 
1341                          L$200:
1341    E9 81 01                  JMP         L$217 
1344                          L$201:
1344    EB 5E                     JMP         L$207 
1346                          L$202:
1346    E9 5C 01                  JMP         L$216 
1349                          L$203:
1349    06                        PUSH        ES 
134A    1F                        POP         DS 
134B    8A 44 46                  MOV         AL,byte ptr 0x46[SI] 
134E    30 E4                     XOR         AH,AH 
1350    50                        PUSH        AX 
1351    52                        PUSH        DX 
1352    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
1355    89 F0                     MOV         AX,SI 
1357    8C C2                     MOV         DX,ES 
1359    0E                        PUSH        CS 
135A    E8 00 00                  CALL        char unsigned far PngDecoder::GetPackedSample( char unsigned far *, short unsigned, char unsigned ) 
135D                          L$204:
135D    88 46 FA                  MOV         byte ptr -0x6[BP],AL 
1360    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
1364    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
1367    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
136A    8A 4C 46                  MOV         CL,byte ptr 0x46[SI] 
136D    30 ED                     XOR         CH,CH 
136F    89 F0                     MOV         AX,SI 
1371    8C DA                     MOV         DX,DS 
1373    0E                        PUSH        CS 
1374    E8 00 00                  CALL        char unsigned far PngDecoder::ScaleSample( char unsigned, char unsigned ) 
1377    C5 5E 14                  LDS         BX,dword ptr 0x14[BP] 
137A    88 07                     MOV         byte ptr [BX],AL 
137C    8E 5E 12                  MOV         DS,word ptr 0x12[BP] 
137F    88 05                     MOV         byte ptr [DI],AL 
1381    C5 5E 0C                  LDS         BX,dword ptr 0xc[BP] 
1384    88 07                     MOV         byte ptr [BX],AL 
1386    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1389    80 7C 3A 00               CMP         byte ptr 0x3a[SI],0x00 
138D    74 0F                     JE          L$205 
138F    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1392    3B 84 4E 04               CMP         AX,word ptr 0x44e[SI] 
1396    75 06                     JNE         L$205 
1398    C5 5E 18                  LDS         BX,dword ptr 0x18[BP] 
139B    C6 07 00                  MOV         byte ptr [BX],0x00 
139E                          L$205:
139E    E9 FC 00                  JMP         L$215 
13A1                          L$206:
13A1    E9 78 00                  JMP         L$209 
13A4                          L$207:
13A4    89 D0                     MOV         AX,DX 
13A6    BA 03 00                  MOV         DX,0x0003 
13A9    F7 E2                     MUL         DX 
13AB    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
13AE    01 C2                     ADD         DX,AX 
13B0    89 D3                     MOV         BX,DX 
13B2    8A 07                     MOV         AL,byte ptr [BX] 
13B4    C4 5E 0C                  LES         BX,dword ptr 0xc[BP] 
13B7    26 88 07                  MOV         byte ptr ES:[BX],AL 
13BA    89 D3                     MOV         BX,DX 
13BC    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
13BF    8E 46 12                  MOV         ES,word ptr 0x12[BP] 
13C2    26 88 05                  MOV         byte ptr ES:[DI],AL 
13C5    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
13C8    C5 5E 14                  LDS         BX,dword ptr 0x14[BP] 
13CB    88 07                     MOV         byte ptr [BX],AL 
13CD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
13D0    80 7C 3A 00               CMP         byte ptr 0x3a[SI],0x00 
13D4    74 44                     JE          L$208 
13D6    81 BC 50 04 FF 00         CMP         word ptr 0x450[SI],0x00ff 
13DC    77 3C                     JA          L$208 
13DE    81 BC 52 04 FF 00         CMP         word ptr 0x452[SI],0x00ff 
13E4    77 34                     JA          L$208 
13E6    81 BC 54 04 FF 00         CMP         word ptr 0x454[SI],0x00ff 
13EC    77 2C                     JA          L$208 
13EE    C5 5E 0C                  LDS         BX,dword ptr 0xc[BP] 
13F1    8A 07                     MOV         AL,byte ptr [BX] 
13F3    30 E4                     XOR         AH,AH 
13F5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
13F8    3B 84 50 04               CMP         AX,word ptr 0x450[SI] 
13FC    75 1C                     JNE         L$208 
13FE    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
1401    3B 84 52 04               CMP         AX,word ptr 0x452[SI] 
1405    75 13                     JNE         L$208 
1407    C5 5E 14                  LDS         BX,dword ptr 0x14[BP] 
140A    8A 07                     MOV         AL,byte ptr [BX] 
140C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
140F    3B 84 54 04               CMP         AX,word ptr 0x454[SI] 
1413    75 71                     JNE         L$213 
1415    C5 5E 18                  LDS         BX,dword ptr 0x18[BP] 
1418    88 27                     MOV         byte ptr [BX],AH 
141A                          L$208:
141A    EB 6A                     JMP         L$213 
141C                          L$209:
141C    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
141F    26 80 7C 46 08            CMP         byte ptr ES:0x46[SI],0x08 
1424    75 04                     JNE         L$210 
1426    8A 0F                     MOV         CL,byte ptr [BX] 
1428    EB 16                     JMP         L$211 
142A                          L$210:
142A    06                        PUSH        ES 
142B    1F                        POP         DS 
142C    8A 44 46                  MOV         AL,byte ptr 0x46[SI] 
142F    30 E4                     XOR         AH,AH 
1431    50                        PUSH        AX 
1432    52                        PUSH        DX 
1433    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
1436    89 F0                     MOV         AX,SI 
1438    8C C2                     MOV         DX,ES 
143A    0E                        PUSH        CS 
143B    E8 00 00                  CALL        char unsigned far PngDecoder::GetPackedSample( char unsigned far *, short unsigned, char unsigned ) 
143E    88 C1                     MOV         CL,AL 
1440                          L$211:
1440    88 C8                     MOV         AL,CL 
1442    30 E4                     XOR         AH,AH 
1444    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1447    3B 84 4A 04               CMP         AX,word ptr 0x44a[SI] 
144B    73 3B                     JAE         L$214 
144D    30 ED                     XOR         CH,CH 
144F    BA 03 00                  MOV         DX,0x0003 
1452    F7 EA                     IMUL        DX 
1454    89 F2                     MOV         DX,SI 
1456    01 C2                     ADD         DX,AX 
1458    89 D3                     MOV         BX,DX 
145A    8A 47 4A                  MOV         AL,byte ptr 0x4a[BX] 
145D    C4 5E 0C                  LES         BX,dword ptr 0xc[BP] 
1460    26 88 07                  MOV         byte ptr ES:[BX],AL 
1463    89 D3                     MOV         BX,DX 
1465    8A 47 4B                  MOV         AL,byte ptr 0x4b[BX] 
1468    8E 46 12                  MOV         ES,word ptr 0x12[BP] 
146B    26 88 05                  MOV         byte ptr ES:[DI],AL 
146E    8A 47 4C                  MOV         AL,byte ptr 0x4c[BX] 
1471    C5 5E 14                  LDS         BX,dword ptr 0x14[BP] 
1474    88 07                     MOV         byte ptr [BX],AL 
1476    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1479    89 F3                     MOV         BX,SI 
147B    01 CB                     ADD         BX,CX 
147D    8A 87 4A 03               MOV         AL,byte ptr 0x34a[BX] 
1481                          L$212:
1481    C5 5E 18                  LDS         BX,dword ptr 0x18[BP] 
1484    88 07                     MOV         byte ptr [BX],AL 
1486                          L$213:
1486    EB 15                     JMP         L$215 
1488                          L$214:
1488    C5 5E 14                  LDS         BX,dword ptr 0x14[BP] 
148B    88 27                     MOV         byte ptr [BX],AH 
148D    8E 5E 12                  MOV         DS,word ptr 0x12[BP] 
1490    88 25                     MOV         byte ptr [DI],AH 
1492    C5 5E 0C                  LDS         BX,dword ptr 0xc[BP] 
1495    88 27                     MOV         byte ptr [BX],AH 
1497    C5 5E 18                  LDS         BX,dword ptr 0x18[BP] 
149A    C6 07 FF                  MOV         byte ptr [BX],0xff 
149D                          L$215:
149D    89 EC                     MOV         SP,BP 
149F    5D                        POP         BP 
14A0    5F                        POP         DI 
14A1    5E                        POP         SI 
14A2    CA 12 00                  RETF        0x0012 
14A5                          L$216:
14A5    D1 E2                     SHL         DX,0x01 
14A7    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
14AA    01 D3                     ADD         BX,DX 
14AC    8A 07                     MOV         AL,byte ptr [BX] 
14AE    C4 76 14                  LES         SI,dword ptr 0x14[BP] 
14B1    26 88 04                  MOV         byte ptr ES:[SI],AL 
14B4    8E 46 12                  MOV         ES,word ptr 0x12[BP] 
14B7    26 88 05                  MOV         byte ptr ES:[DI],AL 
14BA    C4 76 0C                  LES         SI,dword ptr 0xc[BP] 
14BD    26 88 04                  MOV         byte ptr ES:[SI],AL 
14C0    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
14C3    EB BC                     JMP         L$212 
14C5                          L$217:
14C5    84 C0                     TEST        AL,AL 
14C7    75 03                     JNE         L$218 
14C9    E9 67 FE                  JMP         L$199 
14CC                          L$218:
14CC    D1 E2                     SHL         DX,0x01 
14CE    D1 E2                     SHL         DX,0x01 
14D0    8E D9                     MOV         DS,CX 
14D2    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
14D5    01 D3                     ADD         BX,DX 
14D7    8A 07                     MOV         AL,byte ptr [BX] 
14D9    C4 76 0C                  LES         SI,dword ptr 0xc[BP] 
14DC    26 88 04                  MOV         byte ptr ES:[SI],AL 
14DF    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
14E2    8E 46 12                  MOV         ES,word ptr 0x12[BP] 
14E5    26 88 05                  MOV         byte ptr ES:[DI],AL 
14E8    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
14EB    C4 76 14                  LES         SI,dword ptr 0x14[BP] 
14EE    26 88 04                  MOV         byte ptr ES:[SI],AL 
14F1    8A 47 03                  MOV         AL,byte ptr 0x3[BX] 
14F4    EB 8B                     JMP         L$212 

Routine Size: 509 bytes,    Routine Base: Png_TEXT + 12F9

14F6                          char unsigned far PngDecoder::GetPackedSample( char unsigned far *, short unsigned, char unsigned ):
14F6    56                        PUSH        SI 
14F7    55                        PUSH        BP 
14F8    89 E5                     MOV         BP,SP 
14FA    50                        PUSH        AX 
14FB    89 DE                     MOV         SI,BX 
14FD    8E D9                     MOV         DS,CX 
14FF    8A 5E 0A                  MOV         BL,byte ptr 0xa[BP] 
1502    30 FF                     XOR         BH,BH 
1504    8B 46 08                  MOV         AX,word ptr 0x8[BP] 
1507    31 D2                     XOR         DX,DX 
1509    31 C9                     XOR         CX,CX 
150B    9A 00 00 00 00            CALL        __U4M 
1510    89 46 FE                  MOV         word ptr -0x2[BP],AX 
1513    B9 03 00                  MOV         CX,0x0003 
1516                          L$219:
1516    D1 EA                     SHR         DX,0x01 
1518    D1 D8                     RCR         AX,0x01 
151A    E2 FA                     LOOP        L$219 
151C    89 F3                     MOV         BX,SI 
151E    01 C3                     ADD         BX,AX 
1520    8A 07                     MOV         AL,byte ptr [BX] 
1522    B2 08                     MOV         DL,0x08 
1524    2A 56 0A                  SUB         DL,byte ptr 0xa[BP] 
1527    8A 66 FE                  MOV         AH,byte ptr -0x2[BP] 
152A    80 E4 07                  AND         AH,0x07 
152D    28 E2                     SUB         DL,AH 
152F    8A 4E 0A                  MOV         CL,byte ptr 0xa[BP] 
1532    B6 01                     MOV         DH,0x01 
1534    D2 E6                     SHL         DH,CL 
1536    FE CE                     DEC         DH 
1538    30 E4                     XOR         AH,AH 
153A    88 D1                     MOV         CL,DL 
153C    89 C3                     MOV         BX,AX 
153E    D3 FB                     SAR         BX,CL 
1540    88 F0                     MOV         AL,DH 
1542    20 D8                     AND         AL,BL 
1544    89 EC                     MOV         SP,BP 
1546    5D                        POP         BP 
1547    E9 F4 F4                  JMP         L$108 

Routine Size: 84 bytes,    Routine Base: Png_TEXT + 14F6

154A                          char unsigned far PngDecoder::ScaleSample( char unsigned, char unsigned ):
154A    88 D8                     MOV         AL,BL 
154C    80 F9 08                  CMP         CL,0x08 
154F    75 01                     JNE         L$220 
1551    CB                        RETF        
1552                          L$220:
1552    BA 01 00                  MOV         DX,0x0001 
1555    D3 E2                     SHL         DX,CL 
1557    89 D1                     MOV         CX,DX 
1559    30 E4                     XOR         AH,AH 
155B    BA FF 00                  MOV         DX,0x00ff 
155E    F7 E2                     MUL         DX 
1560    49                        DEC         CX 
1561    31 D2                     XOR         DX,DX 
1563    F7 F1                     DIV         CX 
1565    CB                        RETF        

Routine Size: 28 bytes,    Routine Base: Png_TEXT + 154A

1566                          char unsigned far PngDecoder::MapColour( char unsigned, char unsigned, char unsigned, int ):
1566    55                        PUSH        BP 
1567    89 E5                     MOV         BP,SP 
1569    88 CA                     MOV         DL,CL 
156B    30 FF                     XOR         BH,BH 
156D    8B 46 08                  MOV         AX,word ptr 0x8[BP] 
1570    01 D8                     ADD         AX,BX 
1572    30 F6                     XOR         DH,DH 
1574    03 56 08                  ADD         DX,word ptr 0x8[BP] 
1577    8A 5E 06                  MOV         BL,byte ptr 0x6[BP] 
157A    03 5E 08                  ADD         BX,word ptr 0x8[BP] 
157D    85 C0                     TEST        AX,AX 
157F    7D 04                     JGE         L$221 
1581    31 C0                     XOR         AX,AX 
1583    EB 08                     JMP         L$222 
1585                          L$221:
1585    3D FF 00                  CMP         AX,0x00ff 
1588    7E 03                     JLE         L$222 
158A    B8 FF 00                  MOV         AX,0x00ff 
158D                          L$222:
158D    85 D2                     TEST        DX,DX 
158F    7D 04                     JGE         L$223 
1591    31 D2                     XOR         DX,DX 
1593    EB 09                     JMP         L$224 
1595                          L$223:
1595    81 FA FF 00               CMP         DX,0x00ff 
1599    7E 03                     JLE         L$224 
159B    BA FF 00                  MOV         DX,0x00ff 
159E                          L$224:
159E    85 DB                     TEST        BX,BX 
15A0    7D 04                     JGE         L$225 
15A2    31 DB                     XOR         BX,BX 
15A4    EB 09                     JMP         L$226 
15A6                          L$225:
15A6    81 FB FF 00               CMP         BX,0x00ff 
15AA    7E 03                     JLE         L$226 
15AC    BB FF 00                  MOV         BX,0x00ff 
15AF                          L$226:
15AF    81 E2 E0 00               AND         DX,0x00e0 
15B3    B1 03                     MOV         CL,0x03 
15B5    D3 FA                     SAR         DX,CL 
15B7    25 E0 00                  AND         AX,0x00e0 
15BA    09 C2                     OR          DX,AX 
15BC    81 E3 C0 00               AND         BX,0x00c0 
15C0    B1 06                     MOV         CL,0x06 
15C2    D3 FB                     SAR         BX,CL 
15C4    09 DA                     OR          DX,BX 
15C6    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
15CB    C5 4F 0C                  LDS         CX,dword ptr 0xc[BX] 
15CE    89 CB                     MOV         BX,CX 
15D0    01 D3                     ADD         BX,DX 
15D2    8A 07                     MOV         AL,byte ptr [BX] 
15D4    5D                        POP         BP 
15D5    CA 04 00                  RETF        0x0004 

Routine Size: 114 bytes,    Routine Base: Png_TEXT + 1566

No disassembly errors

List of external references

SYMBOL
-------
__U4D			0442 06FC 0A95 0AA8 106E 1090 1163 1253 
__U4M			06BF 0722 081B 105E 1086 115A 1247 150C 
bool far ImageDecoder::FillStruct( char unsigned far * far *, int unsigned far &, void far *, int unsigned )
			023F 02DE 04F0 
bool far PngDecoder::AllocateOutputImage()
			07A9 
bool far PngDecoder::AppendIDAT( char unsigned far *, int unsigned )
			0A12 
bool far PngDecoder::BeginImage()
			050E 
bool far PngDecoder::DecodeImage()
			0403 
bool far PngDecoder::EnsureCompressedCapacity( long unsigned )
			0C20 
bool far PngDecoder::ProcessChunkData( char unsigned far * far *, int unsigned far & )
			0532 
bool far PngDecoder::ProcessPalette( char unsigned far * far *, int unsigned far & )
			09CD 
bool far PngDecoder::ProcessTransparency( char unsigned far * far *, int unsigned far & )
			09E1 
bool far PngDecoder::UnfilterScanlines( char unsigned far * )
			0D81 
char signed const far ImageDecoder::colourDitherMatrix[]
			11CD 
char unsigned const far ImageDecoder::greyDitherMatrix[]
			120F 
char unsigned far PngDecoder::GetPackedSample( char unsigned far *, short unsigned, char unsigned )
			135B 143C 
char unsigned far PngDecoder::MapColour( char unsigned, char unsigned, char unsigned, int )
			11E9 
char unsigned far PngDecoder::ScaleSample( char unsigned, char unsigned )
			1375 
char unsigned far PngPaethPredictor( char unsigned, char unsigned, char unsigned )
			0F5E 
char unsigned far pngSignature[]
			024C 
free_			01AB 01D0 01F5 0D6F 0D96 
inflate_zlib_		0D53 
int unsigned far PngMinSize( int unsigned, int unsigned )
			0552 
malloc_			0D0C 0DCC 0DDF 
MemBlockAllocator far MemoryManager::pageBlockAllocator
			0826 08A6 
MemBlockHandle far MemBlockAllocator::Allocate( short unsigned )
			082E 08AE 
memcmp_			0256 033C 035E 037F 03A1 03C3 
memcpy_			0C44 0FFC 
memset_			0150 0161 098F 0D38 0E19 
realloc_		0CA5 
VideoDriver far * far Platform::video
			15C9 
void (far * const far __vftbl[])()
			0140 0145 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			087F 092E 095B 10EC 1119 
void far ImageDecoder::CalculateImageDimensions( int, int )
			078C 
void far MemBlockHandle::Commit()
			08F6 0999 12F2 
void far PngDecoder::Cleanup()
			0174 0187 
void far PngDecoder::EmitRow( char unsigned far *, int )
			10AA 
void far PngDecoder::EmitSourceRow( char unsigned far *, short unsigned )
			0EA5 
void far PngDecoder::FinishSuccess()
			0410 
void far PngDecoder::GetSourcePixel( char unsigned far *, short unsigned, char unsigned far &, char unsigned far &, char unsigned far &, char unsigned far & )
			1189 1279 
void far PngDecoder::SetError()
			0265 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000008 bytes
0000                          char unsigned far pngSignature[]:
0000    89 50 4E 47 0D 0A 1A 0A                         .PNG....

Segment: _BSS BYTE USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Png_DATA1 PARA USE16 00000000 bytes

Segment: Png_DATA2 BYTE USE16 00000091 bytes
0000                          L$227:
0000    49 48 44 52 00                                  IHDR.
0005                          L$228:
0005    50 4C 54 45 00                                  PLTE.
000A                          L$229:
000A    74 52 4E 53 00                                  tRNS.
000F                          L$230:
000F    49 44 41 54 00                                  IDAT.
0014                          L$231:
0014    49 45 4E 44 00                                  IEND.
0019                          L$232:
0019    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
0029    50 6E 67 2E 63 70 70 00                         Png.cpp.
0031                          L$233:
0031    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
0041    50 6E 67 2E 63 70 70 00                         Png.cpp.
0049                          L$234:
0049    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
0059    50 6E 67 2E 63 70 70 00                         Png.cpp.
0061                          L$235:
0061    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
0071    50 6E 67 2E 63 70 70 00                         Png.cpp.
0079                          L$236:
0079    2E 2E 5C 2E 2E 5C 73 72 63 5C 49 6D 61 67 65 5C ..\..\src\Image\
0089    50 6E 67 2E 63 70 70 00                         Png.cpp.

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Png_DATA1' 00000008 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004                          L$237:
0004    00 00 00 00                                     DD	void far ImageDecoder::Process( char unsigned far *, int unsigned )

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Png_DATA1' 00000008 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far PngDecoder::Process( char unsigned far *, int unsigned )

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
bool far PngDecoder::AllocateOutputImage()
			Png_TEXT		000007B9
bool far PngDecoder::AppendIDAT( char unsigned far *, int unsigned )
			Png_TEXT		00000BE7
bool far PngDecoder::BeginImage()
			Png_TEXT		0000057D
bool far PngDecoder::DecodeImage()
			Png_TEXT		00000CCC
bool far PngDecoder::EnsureCompressedCapacity( long unsigned )
			Png_TEXT		00000C54
bool far PngDecoder::ProcessChunkData( char unsigned far * far *, int unsigned far & )
			Png_TEXT		000009A0
bool far PngDecoder::ProcessPalette( char unsigned far * far *, int unsigned far & )
			Png_TEXT		00000A42
bool far PngDecoder::ProcessTransparency( char unsigned far * far *, int unsigned far & )
			Png_TEXT		00000AEB
bool far PngDecoder::UnfilterScanlines( char unsigned far * )
			Png_TEXT		00000DB4
char unsigned far PngDecoder::GetPackedSample( char unsigned far *, short unsigned, char unsigned )
			Png_TEXT		000014F6
char unsigned far PngDecoder::MapColour( char unsigned, char unsigned, char unsigned, int )
			Png_TEXT		00001566
char unsigned far PngDecoder::ScaleSample( char unsigned, char unsigned )
			Png_TEXT		0000154A
far PngDecoder::PngDecoder()
			Png_TEXT		00000074
void far PngDecoder::Cleanup()
			Png_TEXT		00000192
void far PngDecoder::EmitRow( char unsigned far *, int )
			Png_TEXT		000010C8
void far PngDecoder::EmitSourceRow( char unsigned far *, short unsigned )
			Png_TEXT		00001034
void far PngDecoder::FinishSuccess()
			Png_TEXT		0000017F
void far PngDecoder::GetSourcePixel( char unsigned far *, short unsigned, char unsigned far &, char unsigned far &, char unsigned far &, char unsigned far & )
			Png_TEXT		000012F9
void far PngDecoder::Process( char unsigned far *, int unsigned )
			Png_TEXT		0000020A
void far PngDecoder::SetError()
			Png_TEXT		0000016C
