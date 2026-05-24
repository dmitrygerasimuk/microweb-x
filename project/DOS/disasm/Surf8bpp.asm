Module: F:\DOS\MICROWEB\dev\src\Draw\Surf8bpp.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Surf8bpp_TEXT BYTE USE16 00000ABE bytes
0000                          far DrawSurface_8BPP::DrawSurface_8BPP( int, int ):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    89 C6                     MOV         SI,AX 
0004    89 D7                     MOV         DI,DX 
0006    8E DA                     MOV         DS,DX 
0008    89 5C 04                  MOV         word ptr 0x4[SI],BX 
000B    89 4C 06                  MOV         word ptr 0x6[SI],CX 
000E    C7 44 0A 04 00            MOV         word ptr 0xa[SI],offset L$99 
0013    C7 44 0C 00 00            MOV         word ptr 0xc[SI],void (far * const far __vftbl[])() 
0018    C7 44 0A 04 00            MOV         word ptr 0xa[SI],offset L$100 
001D    C7 44 0C 00 00            MOV         word ptr 0xc[SI],void (far * const far __vftbl[])() 
0022    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0025    D1 E0                     SHL         AX,0x01 
0027    D1 E0                     SHL         AX,0x01 
0029    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
002E    8E DF                     MOV         DS,DI 
0030    89 04                     MOV         word ptr [SI],AX 
0032    89 54 02                  MOV         word ptr 0x2[SI],DX 
0035    C6 44 08 02               MOV         byte ptr 0x8[SI],0x02 
0039    89 F0                     MOV         AX,SI 
003B    89 FA                     MOV         DX,DI 
003D    5F                        POP         DI 
003E    5E                        POP         SI 
003F    CB                        RETF        

Routine Size: 64 bytes,    Routine Base: Surf8bpp_TEXT + 0000

0040                          void far DrawSurface_8BPP::HLine( DrawContext far &, int, int, int, char unsigned ):
0040    56                        PUSH        SI 
0041    57                        PUSH        DI 
0042    55                        PUSH        BP 
0043    89 E5                     MOV         BP,SP 
0045    89 C6                     MOV         SI,AX 
0047    8E C2                     MOV         ES,DX 
0049    8E D9                     MOV         DS,CX 
004B    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
004E    8B 7E 0C                  MOV         DI,word ptr 0xc[BP] 
0051    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
0054    03 57 0C                  ADD         DX,word ptr 0xc[BX] 
0057    03 7F 0E                  ADD         DI,word ptr 0xe[BX] 
005A    3B 7F 06                  CMP         DI,word ptr 0x6[BX] 
005D    7C 45                     JL          L$4 
005F    3B 7F 0A                  CMP         DI,word ptr 0xa[BX] 
0062    7D 40                     JGE         L$4 
0064    3B 57 04                  CMP         DX,word ptr 0x4[BX] 
0067    7D 0A                     JGE         L$1 
0069    8B 4F 04                  MOV         CX,word ptr 0x4[BX] 
006C    29 D1                     SUB         CX,DX 
006E    29 C8                     SUB         AX,CX 
0070    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
0073                          L$1:
0073    89 D1                     MOV         CX,DX 
0075    01 C1                     ADD         CX,AX 
0077    3B 4F 08                  CMP         CX,word ptr 0x8[BX] 
007A    7C 05                     JL          L$2 
007C    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
007F    29 D0                     SUB         AX,DX 
0081                          L$2:
0081    85 C0                     TEST        AX,AX 
0083    7E 1F                     JLE         L$4 
0085    89 FB                     MOV         BX,DI 
0087    D1 E3                     SHL         BX,0x01 
0089    D1 E3                     SHL         BX,0x01 
008B    26 C5 0C                  LDS         CX,dword ptr ES:[SI] 
008E    89 CE                     MOV         SI,CX 
0090    01 DE                     ADD         SI,BX 
0092    C5 1C                     LDS         BX,dword ptr [SI] 
0094    01 D3                     ADD         BX,DX 
0096    8A 56 10                  MOV         DL,byte ptr 0x10[BP] 
0099                          L$3:
0099    48                        DEC         AX 
009A    3D FF FF                  CMP         AX,0xffff 
009D    74 05                     JE          L$4 
009F    88 17                     MOV         byte ptr [BX],DL 
00A1    43                        INC         BX 
00A2    EB F5                     JMP         L$3 
00A4                          L$4:
00A4    5D                        POP         BP 
00A5    5F                        POP         DI 
00A6                          L$5:
00A6    5E                        POP         SI 
00A7    CA 08 00                  RETF        0x0008 

Routine Size: 106 bytes,    Routine Base: Surf8bpp_TEXT + 0040

00AA                          void far DrawSurface_8BPP::VLine( DrawContext far &, int, int, int, char unsigned ):
00AA    56                        PUSH        SI 
00AB    55                        PUSH        BP 
00AC    89 E5                     MOV         BP,SP 
00AE    89 C6                     MOV         SI,AX 
00B0    8E C2                     MOV         ES,DX 
00B2    8E D9                     MOV         DS,CX 
00B4    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
00B7    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
00BA    8B 4F 0C                  MOV         CX,word ptr 0xc[BX] 
00BD    01 4E 08                  ADD         word ptr 0x8[BP],CX 
00C0    03 47 0E                  ADD         AX,word ptr 0xe[BX] 
00C3    8B 4E 08                  MOV         CX,word ptr 0x8[BP] 
00C6    3B 4F 08                  CMP         CX,word ptr 0x8[BX] 
00C9    7D 4B                     JGE         L$9 
00CB    3B 4F 04                  CMP         CX,word ptr 0x4[BX] 
00CE    7C 46                     JL          L$9 
00D0    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
00D3    7D 0A                     JGE         L$6 
00D5    8B 4F 06                  MOV         CX,word ptr 0x6[BX] 
00D8    29 C1                     SUB         CX,AX 
00DA    29 CA                     SUB         DX,CX 
00DC    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
00DF                          L$6:
00DF    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
00E2    7D 32                     JGE         L$9 
00E4    89 C1                     MOV         CX,AX 
00E6    01 D1                     ADD         CX,DX 
00E8    3B 4F 0A                  CMP         CX,word ptr 0xa[BX] 
00EB    7E 05                     JLE         L$7 
00ED    8B 57 0A                  MOV         DX,word ptr 0xa[BX] 
00F0    29 C2                     SUB         DX,AX 
00F2                          L$7:
00F2    85 D2                     TEST        DX,DX 
00F4    7E 20                     JLE         L$9 
00F6                          L$8:
00F6    4A                        DEC         DX 
00F7    83 FA FF                  CMP         DX,0xffff 
00FA    74 1A                     JE          L$9 
00FC    89 C3                     MOV         BX,AX 
00FE    D1 E3                     SHL         BX,0x01 
0100    D1 E3                     SHL         BX,0x01 
0102    26 C5 0C                  LDS         CX,dword ptr ES:[SI] 
0105    01 CB                     ADD         BX,CX 
0107    C5 0F                     LDS         CX,dword ptr [BX] 
0109    8B 5E 08                  MOV         BX,word ptr 0x8[BP] 
010C    01 CB                     ADD         BX,CX 
010E    8A 4E 0E                  MOV         CL,byte ptr 0xe[BP] 
0111    88 0F                     MOV         byte ptr [BX],CL 
0113    40                        INC         AX 
0114    EB E0                     JMP         L$8 
0116                          L$9:
0116    5D                        POP         BP 
0117    EB 8D                     JMP         L$5 

Routine Size: 111 bytes,    Routine Base: Surf8bpp_TEXT + 00AA

0119                          void far DrawSurface_8BPP::FillRect( DrawContext far &, int, int, int, int, char unsigned ):
0119    56                        PUSH        SI 
011A    57                        PUSH        DI 
011B    55                        PUSH        BP 
011C    89 E5                     MOV         BP,SP 
011E    89 C6                     MOV         SI,AX 
0120    8E C2                     MOV         ES,DX 
0122    8E D9                     MOV         DS,CX 
0124    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0127    8B 56 10                  MOV         DX,word ptr 0x10[BP] 
012A    8B 4F 0C                  MOV         CX,word ptr 0xc[BX] 
012D    01 4E 0A                  ADD         word ptr 0xa[BP],CX 
0130    03 47 0E                  ADD         AX,word ptr 0xe[BX] 
0133    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
0136    3B 4F 04                  CMP         CX,word ptr 0x4[BX] 
0139    7D 0F                     JGE         L$10 
013B    8B 4F 04                  MOV         CX,word ptr 0x4[BX] 
013E    2B 4E 0A                  SUB         CX,word ptr 0xa[BP] 
0141    29 4E 0E                  SUB         word ptr 0xe[BP],CX 
0144    8B 4F 04                  MOV         CX,word ptr 0x4[BX] 
0147    89 4E 0A                  MOV         word ptr 0xa[BP],CX 
014A                          L$10:
014A    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
014D    7D 0A                     JGE         L$11 
014F    8B 4F 06                  MOV         CX,word ptr 0x6[BX] 
0152    29 C1                     SUB         CX,AX 
0154    29 CA                     SUB         DX,CX 
0156    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0159                          L$11:
0159    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
015C    03 4E 0E                  ADD         CX,word ptr 0xe[BP] 
015F    3B 4F 08                  CMP         CX,word ptr 0x8[BX] 
0162    7E 09                     JLE         L$12 
0164    8B 4F 08                  MOV         CX,word ptr 0x8[BX] 
0167    2B 4E 0A                  SUB         CX,word ptr 0xa[BP] 
016A    89 4E 0E                  MOV         word ptr 0xe[BP],CX 
016D                          L$12:
016D    89 C1                     MOV         CX,AX 
016F    01 D1                     ADD         CX,DX 
0171    3B 4F 0A                  CMP         CX,word ptr 0xa[BX] 
0174    7E 05                     JLE         L$13 
0176    8B 57 0A                  MOV         DX,word ptr 0xa[BX] 
0179    29 C2                     SUB         DX,AX 
017B                          L$13:
017B    83 7E 0E 00               CMP         word ptr 0xe[BP],0x0000 
017F    7E 2D                     JLE         L$17 
0181    85 D2                     TEST        DX,DX 
0183    7E 29                     JLE         L$17 
0185                          L$14:
0185    85 D2                     TEST        DX,DX 
0187    74 25                     JE          L$17 
0189    89 C1                     MOV         CX,AX 
018B    D1 E1                     SHL         CX,0x01 
018D    D1 E1                     SHL         CX,0x01 
018F    26 C5 3C                  LDS         DI,dword ptr ES:[SI] 
0192    01 CF                     ADD         DI,CX 
0194    C5 1D                     LDS         BX,dword ptr [DI] 
0196    03 5E 0A                  ADD         BX,word ptr 0xa[BP] 
0199    8B 7E 0E                  MOV         DI,word ptr 0xe[BP] 
019C    8A 4E 12                  MOV         CL,byte ptr 0x12[BP] 
019F                          L$15:
019F    4F                        DEC         DI 
01A0    83 FF FF                  CMP         DI,0xffff 
01A3    74 05                     JE          L$16 
01A5    88 0F                     MOV         byte ptr [BX],CL 
01A7    43                        INC         BX 
01A8    EB F5                     JMP         L$15 
01AA                          L$16:
01AA    4A                        DEC         DX 
01AB    40                        INC         AX 
01AC    EB D7                     JMP         L$14 
01AE                          L$17:
01AE    5D                        POP         BP 
01AF    5F                        POP         DI 
01B0    5E                        POP         SI 
01B1    CA 0A 00                  RETF        0x000a 

Routine Size: 155 bytes,    Routine Base: Surf8bpp_TEXT + 0119

01B4                          void far DrawSurface_8BPP::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type ):
01B4    56                        PUSH        SI 
01B5    57                        PUSH        DI 
01B6    55                        PUSH        BP 
01B7    89 E5                     MOV         BP,SP 
01B9    83 EC 20                  SUB         SP,0x0020 
01BC    89 C6                     MOV         SI,AX 
01BE    89 56 F0                  MOV         word ptr -0x10[BP],DX 
01C1    8E D9                     MOV         DS,CX 
01C3    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
01C6    01 46 12                  ADD         word ptr 0x12[BP],AX 
01C9    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
01CC    01 46 14                  ADD         word ptr 0x14[BP],AX 
01CF    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
01D2    89 46 EC                  MOV         word ptr -0x14[BP],AX 
01D5    C4 7E 0A                  LES         DI,dword ptr 0xa[BP] 
01D8    26 8A 85 60 04            MOV         AL,byte ptr ES:0x460[DI] 
01DD    88 46 F2                  MOV         byte ptr -0xe[BP],AL 
01E0    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
01E3    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
01E6    7D 4D                     JGE         L$20 
01E8    8B 46 14                  MOV         AX,word ptr 0x14[BP] 
01EB    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
01EE    7D 45                     JGE         L$20 
01F0    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
01F3    30 E4                     XOR         AH,AH 
01F5    03 46 14                  ADD         AX,word ptr 0x14[BP] 
01F8    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
01FB    7E 09                     JLE         L$18 
01FD    8A 47 0A                  MOV         AL,byte ptr 0xa[BX] 
0200    2A 46 14                  SUB         AL,byte ptr 0x14[BP] 
0203    88 46 F2                  MOV         byte ptr -0xe[BP],AL 
0206                          L$18:
0206    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
0209    30 E4                     XOR         AH,AH 
020B    03 46 14                  ADD         AX,word ptr 0x14[BP] 
020E    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0211    7C 22                     JL          L$20 
0213    30 ED                     XOR         CH,CH 
0215    8B 46 14                  MOV         AX,word ptr 0x14[BP] 
0218    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
021B    7D 0D                     JGE         L$19 
021D    8A 47 06                  MOV         AL,byte ptr 0x6[BX] 
0220    2A 46 14                  SUB         AL,byte ptr 0x14[BP] 
0223    88 C5                     MOV         CH,AL 
0225    30 E4                     XOR         AH,AH 
0227    01 46 14                  ADD         word ptr 0x14[BP],AX 
022A                          L$19:
022A    F6 46 18 01               TEST        byte ptr 0x18[BP],0x01 
022E    74 08                     JE          L$21 
0230    B8 01 00                  MOV         AX,0x0001 
0233    EB 05                     JMP         L$22 
0235                          L$20:
0235    E9 47 02                  JMP         L$43 
0238                          L$21:
0238    31 C0                     XOR         AX,AX 
023A                          L$22:
023A    88 46 F6                  MOV         byte ptr -0xa[BP],AL 
023D                          L$23:
023D    C4 7E 0E                  LES         DI,dword ptr 0xe[BP] 
0240    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
0243    84 C0                     TEST        AL,AL 
0245    75 03                     JNE         L$24 
0247    E9 EB 01                  JMP         L$42 
024A                          L$24:
024A    FF 46 0E                  INC         word ptr 0xe[BP] 
024D    3C 20                     CMP         AL,0x20 
024F    72 EC                     JB          L$23 
0251    30 E4                     XOR         AH,AH 
0253    2D 20 00                  SUB         AX,0x0020 
0256    BA 05 00                  MOV         DX,0x0005 
0259    F7 EA                     IMUL        DX 
025B    C4 7E 0A                  LES         DI,dword ptr 0xa[BP] 
025E    01 C7                     ADD         DI,AX 
0260    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
0263    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0266    26 8A 45 01               MOV         AL,byte ptr ES:0x1[DI] 
026A    26 8A 65 02               MOV         AH,byte ptr ES:0x2[DI] 
026E    88 66 F4                  MOV         byte ptr -0xc[BP],AH 
0271    8A 66 FE                  MOV         AH,byte ptr -0x2[BP] 
0274    88 66 EA                  MOV         byte ptr -0x16[BP],AH 
0277    C6 46 EB 00               MOV         byte ptr -0x15[BP],0x00 
027B    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
027E    83 C2 07                  ADD         DX,0x0007 
0281    B1 03                     MOV         CL,0x03 
0283    D3 FA                     SAR         DX,CL 
0285    88 56 F8                  MOV         byte ptr -0x8[BP],DL 
0288    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
028B    81 C2 61 04               ADD         DX,0x0461 
028F    8C 46 E0                  MOV         word ptr -0x20[BP],ES 
0292    26 03 55 03               ADD         DX,word ptr ES:0x3[DI] 
0296    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
0299    8B 56 14                  MOV         DX,word ptr 0x14[BP] 
029C    89 56 E4                  MOV         word ptr -0x1c[BP],DX 
029F    8A 56 F2                  MOV         DL,byte ptr -0xe[BP] 
02A2    30 F6                     XOR         DH,DH 
02A4    8A 66 F4                  MOV         AH,byte ptr -0xc[BP] 
02A7    88 66 EA                  MOV         byte ptr -0x16[BP],AH 
02AA    88 76 EB                  MOV         byte ptr -0x15[BP],DH 
02AD    4A                        DEC         DX 
02AE    3B 56 EA                  CMP         DX,word ptr -0x16[BP] 
02B1    7D 08                     JGE         L$25 
02B3    8A 66 F2                  MOV         AH,byte ptr -0xe[BP] 
02B6    FE CC                     DEC         AH 
02B8    88 66 F4                  MOV         byte ptr -0xc[BP],AH 
02BB                          L$25:
02BB    38 C5                     CMP         CH,AL 
02BD    73 15                     JAE         L$26 
02BF    88 46 EA                  MOV         byte ptr -0x16[BP],AL 
02C2    C6 46 EB 00               MOV         byte ptr -0x15[BP],0x00 
02C6    88 EA                     MOV         DL,CH 
02C8    30 F6                     XOR         DH,DH 
02CA    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
02CD    29 D7                     SUB         DI,DX 
02CF    01 7E E4                  ADD         word ptr -0x1c[BP],DI 
02D2    EB 18                     JMP         L$27 
02D4                          L$26:
02D4    76 16                     JBE         L$27 
02D6    88 EA                     MOV         DL,CH 
02D8    30 F6                     XOR         DH,DH 
02DA    30 E4                     XOR         AH,AH 
02DC    29 C2                     SUB         DX,AX 
02DE    89 D0                     MOV         AX,DX 
02E0    8A 56 F8                  MOV         DL,byte ptr -0x8[BP] 
02E3    30 F6                     XOR         DH,DH 
02E5    F7 EA                     IMUL        DX 
02E7    01 46 E6                  ADD         word ptr -0x1a[BP],AX 
02EA    88 E8                     MOV         AL,CH 
02EC                          L$27:
02EC    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
02F0    75 03                     JNE         L$28 
02F2    E9 48 FF                  JMP         L$23 
02F5                          L$28:
02F5    8A 66 F6                  MOV         AH,byte ptr -0xa[BP] 
02F8    00 66 FE                  ADD         byte ptr -0x2[BP],AH 
02FB    8A 56 FE                  MOV         DL,byte ptr -0x2[BP] 
02FE    30 F6                     XOR         DH,DH 
0300    03 56 12                  ADD         DX,word ptr 0x12[BP] 
0303    3B 57 08                  CMP         DX,word ptr 0x8[BX] 
0306    7F 33                     JG          L$29 
0308    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
030B    D1 E7                     SHL         DI,0x01 
030D    D1 E7                     SHL         DI,0x01 
030F    8E 46 F0                  MOV         ES,word ptr -0x10[BP] 
0312    26 8B 14                  MOV         DX,word ptr ES:[SI] 
0315    26 8E 44 02               MOV         ES,word ptr ES:0x2[SI] 
0319    01 D7                     ADD         DI,DX 
031B    26 8B 15                  MOV         DX,word ptr ES:[DI] 
031E    89 56 E2                  MOV         word ptr -0x1e[BP],DX 
0321    26 8B 55 02               MOV         DX,word ptr ES:0x2[DI] 
0325    89 56 E8                  MOV         word ptr -0x18[BP],DX 
0328    8B 56 E2                  MOV         DX,word ptr -0x1e[BP] 
032B    03 56 12                  ADD         DX,word ptr 0x12[BP] 
032E    89 56 EE                  MOV         word ptr -0x12[BP],DX 
0331    83 7E 12 00               CMP         word ptr 0x12[BP],0x0000 
0335    7C 65                     JL          L$33 
0337    88 C4                     MOV         AH,AL 
0339    EB 31                     JMP         L$31 
033B                          L$29:
033B    E9 F7 00                  JMP         L$42 
033E                          L$30:
033E    FF 46 E4                  INC         word ptr -0x1c[BP] 
0341    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
0344    D1 E7                     SHL         DI,0x01 
0346    D1 E7                     SHL         DI,0x01 
0348    8E 46 F0                  MOV         ES,word ptr -0x10[BP] 
034B    26 8B 14                  MOV         DX,word ptr ES:[SI] 
034E    26 8E 44 02               MOV         ES,word ptr ES:0x2[SI] 
0352    01 D7                     ADD         DI,DX 
0354    26 8B 15                  MOV         DX,word ptr ES:[DI] 
0357    89 56 EA                  MOV         word ptr -0x16[BP],DX 
035A    26 8B 55 02               MOV         DX,word ptr ES:0x2[DI] 
035E    89 56 E8                  MOV         word ptr -0x18[BP],DX 
0361    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
0364    03 56 12                  ADD         DX,word ptr 0x12[BP] 
0367    89 56 EE                  MOV         word ptr -0x12[BP],DX 
036A    FE C4                     INC         AH 
036C                          L$31:
036C    3A 66 F4                  CMP         AH,byte ptr -0xc[BP] 
036F    77 2B                     JA          L$33 
0371    F6 46 18 02               TEST        byte ptr 0x18[BP],0x02 
0375    74 1B                     JE          L$32 
0377    C4 7E 0A                  LES         DI,dword ptr 0xa[BP] 
037A    26 8A 95 60 04            MOV         DL,byte ptr ES:0x460[DI] 
037F    30 F6                     XOR         DH,DH 
0381    D1 FA                     SAR         DX,0x01 
0383    89 56 E2                  MOV         word ptr -0x1e[BP],DX 
0386    88 E2                     MOV         DL,AH 
0388    30 F6                     XOR         DH,DH 
038A    3B 56 E2                  CMP         DX,word ptr -0x1e[BP] 
038D    7D 03                     JGE         L$32 
038F    FF 46 EE                  INC         word ptr -0x12[BP] 
0392                          L$32:
0392    30 C0                     XOR         AL,AL 
0394    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
0397    88 46 FA                  MOV         byte ptr -0x6[BP],AL 
039A    EB 06                     JMP         L$35 
039C                          L$33:
039C    E9 8B 00                  JMP         L$41 
039F                          L$34:
039F    FE 46 FA                  INC         byte ptr -0x6[BP] 
03A2                          L$35:
03A2    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
03A5    3A 46 F8                  CMP         AL,byte ptr -0x8[BP] 
03A8    73 94                     JAE         L$30 
03AA    8E 46 E0                  MOV         ES,word ptr -0x20[BP] 
03AD    8B 7E E6                  MOV         DI,word ptr -0x1a[BP] 
03B0    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
03B3    FF 46 E6                  INC         word ptr -0x1a[BP] 
03B6    80 7E F6 00               CMP         byte ptr -0xa[BP],0x00 
03BA    74 2B                     JE          L$38 
03BC    88 C2                     MOV         DL,AL 
03BE    80 E2 01                  AND         DL,0x01 
03C1    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
03C5    74 11                     JE          L$36 
03C7    88 56 FC                  MOV         byte ptr -0x4[BP],DL 
03CA    88 C2                     MOV         DL,AL 
03CC    30 F6                     XOR         DH,DH 
03CE    89 D7                     MOV         DI,DX 
03D0    D1 FF                     SAR         DI,0x01 
03D2    81 CF 80 00               OR          DI,0x0080 
03D6    EB 0B                     JMP         L$37 
03D8                          L$36:
03D8    88 56 FC                  MOV         byte ptr -0x4[BP],DL 
03DB    88 C2                     MOV         DL,AL 
03DD    30 F6                     XOR         DH,DH 
03DF    89 D7                     MOV         DI,DX 
03E1    D1 FF                     SAR         DI,0x01 
03E3                          L$37:
03E3    09 FA                     OR          DX,DI 
03E5    88 D0                     MOV         AL,DL 
03E7                          L$38:
03E7    30 D2                     XOR         DL,DL 
03E9    8A 76 16                  MOV         DH,byte ptr 0x16[BP] 
03EC    8E 46 E8                  MOV         ES,word ptr -0x18[BP] 
03EF    EB 0A                     JMP         L$40 
03F1                          L$39:
03F1    FF 46 EE                  INC         word ptr -0x12[BP] 
03F4    FE C2                     INC         DL 
03F6    80 FA 08                  CMP         DL,0x08 
03F9    73 A4                     JAE         L$34 
03FB                          L$40:
03FB    88 56 EA                  MOV         byte ptr -0x16[BP],DL 
03FE    C6 46 EB 00               MOV         byte ptr -0x15[BP],0x00 
0402    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
0405    89 7E E2                  MOV         word ptr -0x1e[BP],DI 
0408    8A 4E E2                  MOV         CL,byte ptr -0x1e[BP] 
040B    BF 80 00                  MOV         DI,0x0080 
040E    D3 FF                     SAR         DI,CL 
0410    89 7E E2                  MOV         word ptr -0x1e[BP],DI 
0413    88 46 EA                  MOV         byte ptr -0x16[BP],AL 
0416    C6 46 EB 00               MOV         byte ptr -0x15[BP],0x00 
041A    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
041D    85 7E E2                  TEST        word ptr -0x1e[BP],DI 
0420    74 CF                     JE          L$39 
0422    8B 7E EE                  MOV         DI,word ptr -0x12[BP] 
0425    26 88 35                  MOV         byte ptr ES:[DI],DH 
0428    EB C7                     JMP         L$39 
042A                          L$41:
042A    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
042D    30 E4                     XOR         AH,AH 
042F    01 46 12                  ADD         word ptr 0x12[BP],AX 
0432    E9 08 FE                  JMP         L$23 
0435                          L$42:
0435    F6 46 18 04               TEST        byte ptr 0x18[BP],0x04 
0439    74 44                     JE          L$43 
043B    88 E8                     MOV         AL,CH 
043D    30 E4                     XOR         AH,AH 
043F    8B 56 14                  MOV         DX,word ptr 0x14[BP] 
0442    29 C2                     SUB         DX,AX 
0444    C4 7E 0A                  LES         DI,dword ptr 0xa[BP] 
0447    26 8A 85 60 04            MOV         AL,byte ptr ES:0x460[DI] 
044C    01 D0                     ADD         AX,DX 
044E    48                        DEC         AX 
044F    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0452    7D 2B                     JGE         L$43 
0454    8E 46 F0                  MOV         ES,word ptr -0x10[BP] 
0457    26 C4 7C 0A               LES         DI,dword ptr ES:0xa[SI] 
045B    8A 56 16                  MOV         DL,byte ptr 0x16[BP] 
045E    30 F6                     XOR         DH,DH 
0460    52                        PUSH        DX 
0461    8B 56 12                  MOV         DX,word ptr 0x12[BP] 
0464    2B 56 EC                  SUB         DX,word ptr -0x14[BP] 
0467    52                        PUSH        DX 
0468    2B 47 0E                  SUB         AX,word ptr 0xe[BX] 
046B    50                        PUSH        AX 
046C    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
046F    2B 47 0C                  SUB         AX,word ptr 0xc[BX] 
0472    50                        PUSH        AX 
0473    8C D9                     MOV         CX,DS 
0475    89 F0                     MOV         AX,SI 
0477    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
047A    06                        PUSH        ES 
047B    1F                        POP         DS 
047C    FF 5D 04                  CALL        dword ptr 0x4[DI] 
047F                          L$43:
047F    89 EC                     MOV         SP,BP 
0481    5D                        POP         BP 
0482    5F                        POP         DI 
0483    5E                        POP         SI 
0484    CA 10 00                  RETF        0x0010 

Routine Size: 723 bytes,    Routine Base: Surf8bpp_TEXT + 01B4

0487                          void far DrawSurface_8BPP::BlitImage( DrawContext far &, Image far *, int, int ):
0487    56                        PUSH        SI 
0488    57                        PUSH        DI 
0489    55                        PUSH        BP 
048A    89 E5                     MOV         BP,SP 
048C    83 EC 22                  SUB         SP,0x0022 
048F    50                        PUSH        AX 
0490    52                        PUSH        DX 
0491    8E D9                     MOV         DS,CX 
0493    C4 76 0A                  LES         SI,dword ptr 0xa[BP] 
0496    83 C6 08                  ADD         SI,0x0008 
0499    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
049C    84 C0                     TEST        AL,AL 
049E    77 03                     JA          L$45 
04A0                          L$44:
04A0    E9 1C 02                  JMP         L$66 
04A3                          L$45:
04A3    3C 04                     CMP         AL,0x04 
04A5    77 F9                     JA          L$44 
04A7    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
04AA    01 46 0E                  ADD         word ptr 0xe[BP],AX 
04AD    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
04B0    01 46 10                  ADD         word ptr 0x10[BP],AX 
04B3    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
04B6    26 8B 14                  MOV         DX,word ptr ES:[SI] 
04B9    26 8B 44 02               MOV         AX,word ptr ES:0x2[SI] 
04BD    C7 46 F2 00 00            MOV         word ptr -0xe[BP],0x0000 
04C2    C7 46 F0 00 00            MOV         word ptr -0x10[BP],0x0000 
04C7    89 56 F8                  MOV         word ptr -0x8[BP],DX 
04CA    89 46 FA                  MOV         word ptr -0x6[BP],AX 
04CD    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
04D0    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
04D3    7D 14                     JGE         L$46 
04D5    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
04D8    2B 46 0E                  SUB         AX,word ptr 0xe[BP] 
04DB    89 46 F2                  MOV         word ptr -0xe[BP],AX 
04DE    29 C2                     SUB         DX,AX 
04E0    89 56 F8                  MOV         word ptr -0x8[BP],DX 
04E3    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
04E6    89 46 0E                  MOV         word ptr 0xe[BP],AX 
04E9                          L$46:
04E9    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
04EC    03 46 F8                  ADD         AX,word ptr -0x8[BP] 
04EF    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
04F2    7E 09                     JLE         L$47 
04F4    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
04F7    2B 46 0E                  SUB         AX,word ptr 0xe[BP] 
04FA    89 46 F8                  MOV         word ptr -0x8[BP],AX 
04FD                          L$47:
04FD    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0500    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0503    7D 12                     JGE         L$48 
0505    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0508    2B 46 10                  SUB         AX,word ptr 0x10[BP] 
050B    01 46 F0                  ADD         word ptr -0x10[BP],AX 
050E    29 46 FA                  SUB         word ptr -0x6[BP],AX 
0511    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0514    89 46 10                  MOV         word ptr 0x10[BP],AX 
0517                          L$48:
0517    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
051A    03 46 FA                  ADD         AX,word ptr -0x6[BP] 
051D    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0520    7E 09                     JLE         L$49 
0522    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
0525    2B 46 10                  SUB         AX,word ptr 0x10[BP] 
0528    89 46 FA                  MOV         word ptr -0x6[BP],AX 
052B                          L$49:
052B    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
052F    7E 17                     JLE         L$50 
0531    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
0535    7E 11                     JLE         L$50 
0537    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
053A    8A 47 06                  MOV         AL,byte ptr 0x6[BX] 
053D    3C 08                     CMP         AL,0x08 
053F    75 0A                     JNE         L$51 
0541    C7 46 F4 00 00            MOV         word ptr -0xc[BP],0x0000 
0546    EB 09                     JMP         L$53 
0548                          L$50:
0548    E9 74 01                  JMP         L$66 
054B                          L$51:
054B    E9 95 00                  JMP         L$57 
054E                          L$52:
054E    FF 46 F4                  INC         word ptr -0xc[BP] 
0551                          L$53:
0551    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0554    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
0557    7D EF                     JGE         L$50 
0559    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
055C    05 08 00                  ADD         AX,0x0008 
055F    BA 3C 01                  MOV         DX,0x013c 
0562    52                        PUSH        DX 
0563    BB 00 00                  MOV         BX,offset L$95 
0566    B9 00 00                  MOV         CX,Surf8bpp_DATA2 
0569    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
056C    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0571    89 C1                     MOV         CX,AX 
0573    8E DA                     MOV         DS,DX 
0575    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
0578    03 46 F4                  ADD         AX,word ptr -0xc[BP] 
057B    BA 07 00                  MOV         DX,0x0007 
057E    F7 EA                     IMUL        DX 
0580    89 C6                     MOV         SI,AX 
0582    01 CE                     ADD         SI,CX 
0584    16                        PUSH        SS 
0585    07                        POP         ES 
0586    8D 7E DE                  LEA         DI,-0x22[BP] 
0589    A5                        MOVSW       
058A    A5                        MOVSW       
058B    A5                        MOVSW       
058C    A4                        MOVSB       
058D    B8 3E 01                  MOV         AX,0x013e 
0590    50                        PUSH        AX 
0591    BB 1C 00                  MOV         BX,offset L$96 
0594    B9 00 00                  MOV         CX,Surf8bpp_DATA2 
0597    8C D2                     MOV         DX,SS 
0599    8D 46 DE                  LEA         AX,-0x22[BP] 
059C    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
05A1    8E C2                     MOV         ES,DX 
05A3    8B 76 F2                  MOV         SI,word ptr -0xe[BP] 
05A6    01 C6                     ADD         SI,AX 
05A8    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
05AB    03 46 F4                  ADD         AX,word ptr -0xc[BP] 
05AE    D1 E0                     SHL         AX,0x01 
05B0    D1 E0                     SHL         AX,0x01 
05B2    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
05B5    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
05B8    8B 1F                     MOV         BX,word ptr [BX] 
05BA    8B 7E DC                  MOV         DI,word ptr -0x24[BP] 
05BD    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
05C0    01 C3                     ADD         BX,AX 
05C2    C5 17                     LDS         DX,dword ptr [BX] 
05C4    8B 5E 0E                  MOV         BX,word ptr 0xe[BP] 
05C7    01 D3                     ADD         BX,DX 
05C9    31 D2                     XOR         DX,DX 
05CB    EB 02                     JMP         L$55 
05CD                          L$54:
05CD    43                        INC         BX 
05CE    42                        INC         DX 
05CF                          L$55:
05CF    3B 56 F8                  CMP         DX,word ptr -0x8[BP] 
05D2    7C 03                     JL          L$56 
05D4    E9 77 FF                  JMP         L$52 
05D7                          L$56:
05D7    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
05DA    46                        INC         SI 
05DB    3C FF                     CMP         AL,0xff 
05DD    74 EE                     JE          L$54 
05DF    88 07                     MOV         byte ptr [BX],AL 
05E1    EB EA                     JMP         L$54 
05E3                          L$57:
05E3    3C 01                     CMP         AL,0x01 
05E5    75 07                     JNE         L$58 
05E7    C7 46 F6 00 00            MOV         word ptr -0xa[BP],0x0000 
05EC    EB 06                     JMP         L$60 
05EE                          L$58:
05EE    E9 CE 00                  JMP         L$66 
05F1                          L$59:
05F1    FF 46 F6                  INC         word ptr -0xa[BP] 
05F4                          L$60:
05F4    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
05F7    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
05FA    7D F2                     JGE         L$58 
05FC    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
05FF    05 08 00                  ADD         AX,0x0008 
0602    BA 52 01                  MOV         DX,0x0152 
0605    52                        PUSH        DX 
0606    BB 38 00                  MOV         BX,offset L$97 
0609    B9 00 00                  MOV         CX,Surf8bpp_DATA2 
060C    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
060F    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0614    89 C1                     MOV         CX,AX 
0616    8E DA                     MOV         DS,DX 
0618    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
061B    03 46 F6                  ADD         AX,word ptr -0xa[BP] 
061E    BA 07 00                  MOV         DX,0x0007 
0621    F7 EA                     IMUL        DX 
0623    89 C6                     MOV         SI,AX 
0625    01 CE                     ADD         SI,CX 
0627    16                        PUSH        SS 
0628    07                        POP         ES 
0629    8D 7E E6                  LEA         DI,-0x1a[BP] 
062C    A5                        MOVSW       
062D    A5                        MOVSW       
062E    A5                        MOVSW       
062F    A4                        MOVSB       
0630    B8 54 01                  MOV         AX,0x0154 
0633    50                        PUSH        AX 
0634    BB 54 00                  MOV         BX,offset L$98 
0637    B9 00 00                  MOV         CX,Surf8bpp_DATA2 
063A    8C D2                     MOV         DX,SS 
063C    8D 46 E6                  LEA         AX,-0x1a[BP] 
063F    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0644    B1 03                     MOV         CL,0x03 
0646    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
0649    D3 FB                     SAR         BX,CL 
064B    8E C2                     MOV         ES,DX 
064D    01 C3                     ADD         BX,AX 
064F    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
0652    80 E1 07                  AND         CL,0x07 
0655    B8 80 00                  MOV         AX,0x0080 
0658    D3 F8                     SAR         AX,CL 
065A    8B 4E 10                  MOV         CX,word ptr 0x10[BP] 
065D    03 4E F6                  ADD         CX,word ptr -0xa[BP] 
0660    D1 E1                     SHL         CX,0x01 
0662    D1 E1                     SHL         CX,0x01 
0664    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0667    8B 76 DC                  MOV         SI,word ptr -0x24[BP] 
066A    8B 34                     MOV         SI,word ptr [SI] 
066C    8B 7E DC                  MOV         DI,word ptr -0x24[BP] 
066F    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
0672    01 CE                     ADD         SI,CX 
0674    C5 14                     LDS         DX,dword ptr [SI] 
0676    8B 76 0E                  MOV         SI,word ptr 0xe[BP] 
0679    01 D6                     ADD         SI,DX 
067B    C6 46 FC 00               MOV         byte ptr -0x4[BP],0x00 
067F    C6 46 FE 0F               MOV         byte ptr -0x2[BP],0x0f 
0683    26 8A 27                  MOV         AH,byte ptr ES:[BX] 
0686    31 D2                     XOR         DX,DX 
0688    43                        INC         BX 
0689    EB 14                     JMP         L$64 
068B                          L$61:
068B    8A 4E FC                  MOV         CL,byte ptr -0x4[BP] 
068E                          L$62:
068E    88 0C                     MOV         byte ptr [SI],CL 
0690    89 FE                     MOV         SI,DI 
0692    D0 E8                     SHR         AL,0x01 
0694    84 C0                     TEST        AL,AL 
0696    75 06                     JNE         L$63 
0698    B0 80                     MOV         AL,0x80 
069A    26 8A 27                  MOV         AH,byte ptr ES:[BX] 
069D    43                        INC         BX 
069E                          L$63:
069E    42                        INC         DX 
069F                          L$64:
069F    3B 56 F8                  CMP         DX,word ptr -0x8[BP] 
06A2    7C 03                     JL          L$65 
06A4    E9 4A FF                  JMP         L$59 
06A7                          L$65:
06A7    88 66 EE                  MOV         byte ptr -0x12[BP],AH 
06AA    C6 46 EF 00               MOV         byte ptr -0x11[BP],0x00 
06AE    88 C1                     MOV         CL,AL 
06B0    30 ED                     XOR         CH,CH 
06B2    8D 7C 01                  LEA         DI,0x1[SI] 
06B5    85 4E EE                  TEST        word ptr -0x12[BP],CX 
06B8    74 D1                     JE          L$61 
06BA    8A 4E FE                  MOV         CL,byte ptr -0x2[BP] 
06BD    EB CF                     JMP         L$62 
06BF                          L$66:
06BF    89 EC                     MOV         SP,BP 
06C1    E9 E0 F9                  JMP         L$4 

Routine Size: 573 bytes,    Routine Base: Surf8bpp_TEXT + 0487

06C4                          void far DrawSurface_8BPP::InvertRect( DrawContext far &, int, int, int, int ):
06C4    56                        PUSH        SI 
06C5    57                        PUSH        DI 
06C6    55                        PUSH        BP 
06C7    89 E5                     MOV         BP,SP 
06C9    89 C6                     MOV         SI,AX 
06CB    8E C2                     MOV         ES,DX 
06CD    8E D9                     MOV         DS,CX 
06CF    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
06D2    8B 56 10                  MOV         DX,word ptr 0x10[BP] 
06D5    8B 4F 0C                  MOV         CX,word ptr 0xc[BX] 
06D8    01 4E 0A                  ADD         word ptr 0xa[BP],CX 
06DB    03 47 0E                  ADD         AX,word ptr 0xe[BX] 
06DE    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
06E1    3B 4F 04                  CMP         CX,word ptr 0x4[BX] 
06E4    7D 0F                     JGE         L$67 
06E6    8B 4F 04                  MOV         CX,word ptr 0x4[BX] 
06E9    2B 4E 0A                  SUB         CX,word ptr 0xa[BP] 
06EC    29 4E 0E                  SUB         word ptr 0xe[BP],CX 
06EF    8B 4F 04                  MOV         CX,word ptr 0x4[BX] 
06F2    89 4E 0A                  MOV         word ptr 0xa[BP],CX 
06F5                          L$67:
06F5    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
06F8    7D 0A                     JGE         L$68 
06FA    8B 4F 06                  MOV         CX,word ptr 0x6[BX] 
06FD    29 C1                     SUB         CX,AX 
06FF    29 CA                     SUB         DX,CX 
0701    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0704                          L$68:
0704    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
0707    03 4E 0E                  ADD         CX,word ptr 0xe[BP] 
070A    3B 4F 08                  CMP         CX,word ptr 0x8[BX] 
070D    7E 09                     JLE         L$69 
070F    8B 4F 08                  MOV         CX,word ptr 0x8[BX] 
0712    2B 4E 0A                  SUB         CX,word ptr 0xa[BP] 
0715    89 4E 0E                  MOV         word ptr 0xe[BP],CX 
0718                          L$69:
0718    89 C1                     MOV         CX,AX 
071A    01 D1                     ADD         CX,DX 
071C    3B 4F 0A                  CMP         CX,word ptr 0xa[BX] 
071F    7E 05                     JLE         L$70 
0721    8B 57 0A                  MOV         DX,word ptr 0xa[BX] 
0724    29 C2                     SUB         DX,AX 
0726                          L$70:
0726    83 7E 0E 00               CMP         word ptr 0xe[BP],0x0000 
072A    7F 03                     JG          L$72 
072C                          L$71:
072C    E9 75 F9                  JMP         L$4 
072F                          L$72:
072F    85 D2                     TEST        DX,DX 
0731    7E F9                     JLE         L$71 
0733                          L$73:
0733    85 D2                     TEST        DX,DX 
0735    74 F5                     JE          L$71 
0737    89 C1                     MOV         CX,AX 
0739    D1 E1                     SHL         CX,0x01 
073B    D1 E1                     SHL         CX,0x01 
073D    26 C5 3C                  LDS         DI,dword ptr ES:[SI] 
0740    01 CF                     ADD         DI,CX 
0742    C5 1D                     LDS         BX,dword ptr [DI] 
0744    03 5E 0A                  ADD         BX,word ptr 0xa[BP] 
0747    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
074A                          L$74:
074A    49                        DEC         CX 
074B    83 F9 FF                  CMP         CX,0xffff 
074E    74 06                     JE          L$75 
0750    80 37 0F                  XOR         byte ptr [BX],0x0f 
0753    43                        INC         BX 
0754    EB F4                     JMP         L$74 
0756                          L$75:
0756    4A                        DEC         DX 
0757    40                        INC         AX 
0758    EB D9                     JMP         L$73 

Routine Size: 150 bytes,    Routine Base: Surf8bpp_TEXT + 06C4

075A                          void far DrawSurface_8BPP::VerticalScrollBar( DrawContext far &, int, int, int, int, int ):
075A    56                        PUSH        SI 
075B    57                        PUSH        DI 
075C    55                        PUSH        BP 
075D    89 E5                     MOV         BP,SP 
075F    83 EC 0E                  SUB         SP,0x000e 
0762    89 C6                     MOV         SI,AX 
0764    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0767    8E D9                     MOV         DS,CX 
0769    8B 7E 0C                  MOV         DI,word ptr 0xc[BP] 
076C    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
076F    01 46 0A                  ADD         word ptr 0xa[BP],AX 
0772    03 7F 0E                  ADD         DI,word ptr 0xe[BX] 
0775    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
0778    2D 0B 00                  SUB         AX,0x000b 
077B    89 C2                     MOV         DX,AX 
077D    D1 FA                     SAR         DX,0x01 
077F    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0782    29 D0                     SUB         AX,DX 
0784    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0787    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
078A    2B 46 10                  SUB         AX,word ptr 0x10[BP] 
078D    2B 46 12                  SUB         AX,word ptr 0x12[BP] 
0790    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0793                          L$76:
0793    FF 4E 10                  DEC         word ptr 0x10[BP] 
0796    8D 45 01                  LEA         AX,0x1[DI] 
0799    89 46 F4                  MOV         word ptr -0xc[BP],AX 
079C    89 FB                     MOV         BX,DI 
079E    D1 E3                     SHL         BX,0x01 
07A0    D1 E3                     SHL         BX,0x01 
07A2    83 7E 10 FF               CMP         word ptr 0x10[BP],0xffff 
07A6    74 22                     JE          L$77 
07A8    B8 10 00                  MOV         AX,0x0010 
07AB    50                        PUSH        AX 
07AC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
07AF    C5 04                     LDS         AX,dword ptr [SI] 
07B1    8B 7E F4                  MOV         DI,word ptr -0xc[BP] 
07B4    01 C3                     ADD         BX,AX 
07B6    8B 07                     MOV         AX,word ptr [BX] 
07B8    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
07BB    03 46 0A                  ADD         AX,word ptr 0xa[BP] 
07BE    BB 00 00                  MOV         BX,offset char unsigned far inner[] 
07C1    8C D1                     MOV         CX,SS 
07C3    9A 00 00 00 00            CALL        memcpy_ 
07C8    EB C9                     JMP         L$76 
07CA                          L$77:
07CA    B8 10 00                  MOV         AX,0x0010 
07CD    50                        PUSH        AX 
07CE    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
07D1    C5 04                     LDS         AX,dword ptr [SI] 
07D3    01 C3                     ADD         BX,AX 
07D5    8B 07                     MOV         AX,word ptr [BX] 
07D7    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
07DA    03 46 0A                  ADD         AX,word ptr 0xa[BP] 
07DD    BB 00 00                  MOV         BX,offset char unsigned far inner[] 
07E0    8C D1                     MOV         CX,SS 
07E2    9A 00 00 00 00            CALL        memcpy_ 
07E7    B8 10 00                  MOV         AX,0x0010 
07EA    50                        PUSH        AX 
07EB    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
07EE    D1 E0                     SHL         AX,0x01 
07F0    D1 E0                     SHL         AX,0x01 
07F2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
07F5    C5 1C                     LDS         BX,dword ptr [SI] 
07F7    8B 7E F4                  MOV         DI,word ptr -0xc[BP] 
07FA    47                        INC         DI 
07FB    01 C3                     ADD         BX,AX 
07FD    8B 07                     MOV         AX,word ptr [BX] 
07FF    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0802    03 46 0A                  ADD         AX,word ptr 0xa[BP] 
0805    BB 00 00                  MOV         BX,offset char unsigned far widgetEdge[] 
0808                          L$78:
0808    8C D1                     MOV         CX,SS 
080A    9A 00 00 00 00            CALL        memcpy_ 
080F    FF 4E FC                  DEC         word ptr -0x4[BP] 
0812    8D 45 01                  LEA         AX,0x1[DI] 
0815    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0818    89 FA                     MOV         DX,DI 
081A    D1 E2                     SHL         DX,0x01 
081C    D1 E2                     SHL         DX,0x01 
081E    83 7E FC FF               CMP         word ptr -0x4[BP],0xffff 
0822    74 1B                     JE          L$79 
0824    B8 10 00                  MOV         AX,0x0010 
0827    50                        PUSH        AX 
0828    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
082B    C5 1C                     LDS         BX,dword ptr [SI] 
082D    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
0830    01 D3                     ADD         BX,DX 
0832    8B 07                     MOV         AX,word ptr [BX] 
0834    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0837    03 46 0A                  ADD         AX,word ptr 0xa[BP] 
083A    BB 00 00                  MOV         BX,offset char unsigned far widgetInner[] 
083D    EB C9                     JMP         L$78 
083F                          L$79:
083F    B8 10 00                  MOV         AX,0x0010 
0842    50                        PUSH        AX 
0843    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0846    C5 1C                     LDS         BX,dword ptr [SI] 
0848    01 D3                     ADD         BX,DX 
084A    8B 07                     MOV         AX,word ptr [BX] 
084C    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
084F    03 46 0A                  ADD         AX,word ptr 0xa[BP] 
0852    BB 00 00                  MOV         BX,offset char unsigned far widgetInner[] 
0855    8C D1                     MOV         CX,SS 
0857    9A 00 00 00 00            CALL        memcpy_ 
085C    B8 10 00                  MOV         AX,0x0010 
085F    50                        PUSH        AX 
0860    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0863    D1 E3                     SHL         BX,0x01 
0865    D1 E3                     SHL         BX,0x01 
0867    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
086A    C5 14                     LDS         DX,dword ptr [SI] 
086C    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
086F    47                        INC         DI 
0870    01 D3                     ADD         BX,DX 
0872    8B 07                     MOV         AX,word ptr [BX] 
0874    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0877    03 46 0A                  ADD         AX,word ptr 0xa[BP] 
087A    BB 00 00                  MOV         BX,offset char unsigned far grab[] 
087D    8C D1                     MOV         CX,SS 
087F    9A 00 00 00 00            CALL        memcpy_ 
0884    B8 10 00                  MOV         AX,0x0010 
0887    50                        PUSH        AX 
0888    89 FB                     MOV         BX,DI 
088A    D1 E3                     SHL         BX,0x01 
088C    D1 E3                     SHL         BX,0x01 
088E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0891    C5 04                     LDS         AX,dword ptr [SI] 
0893    47                        INC         DI 
0894    01 C3                     ADD         BX,AX 
0896    8B 07                     MOV         AX,word ptr [BX] 
0898    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
089B    03 46 0A                  ADD         AX,word ptr 0xa[BP] 
089E    BB 00 00                  MOV         BX,offset char unsigned far widgetInner[] 
08A1    8C D1                     MOV         CX,SS 
08A3    9A 00 00 00 00            CALL        memcpy_ 
08A8    B8 10 00                  MOV         AX,0x0010 
08AB    50                        PUSH        AX 
08AC    89 FB                     MOV         BX,DI 
08AE    D1 E3                     SHL         BX,0x01 
08B0    D1 E3                     SHL         BX,0x01 
08B2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
08B5    C5 04                     LDS         AX,dword ptr [SI] 
08B7    47                        INC         DI 
08B8    01 C3                     ADD         BX,AX 
08BA    8B 07                     MOV         AX,word ptr [BX] 
08BC    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
08BF    03 46 0A                  ADD         AX,word ptr 0xa[BP] 
08C2    BB 00 00                  MOV         BX,offset char unsigned far grab[] 
08C5    8C D1                     MOV         CX,SS 
08C7    9A 00 00 00 00            CALL        memcpy_ 
08CC    B8 10 00                  MOV         AX,0x0010 
08CF    50                        PUSH        AX 
08D0    89 FB                     MOV         BX,DI 
08D2    D1 E3                     SHL         BX,0x01 
08D4    D1 E3                     SHL         BX,0x01 
08D6    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
08D9    C5 04                     LDS         AX,dword ptr [SI] 
08DB    47                        INC         DI 
08DC    01 C3                     ADD         BX,AX 
08DE    8B 07                     MOV         AX,word ptr [BX] 
08E0    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
08E3    03 46 0A                  ADD         AX,word ptr 0xa[BP] 
08E6    BB 00 00                  MOV         BX,offset char unsigned far widgetInner[] 
08E9    8C D1                     MOV         CX,SS 
08EB    9A 00 00 00 00            CALL        memcpy_ 
08F0    B8 10 00                  MOV         AX,0x0010 
08F3    50                        PUSH        AX 
08F4    89 F8                     MOV         AX,DI 
08F6    D1 E0                     SHL         AX,0x01 
08F8    D1 E0                     SHL         AX,0x01 
08FA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
08FD    C5 1C                     LDS         BX,dword ptr [SI] 
08FF    47                        INC         DI 
0900    01 C3                     ADD         BX,AX 
0902    8B 07                     MOV         AX,word ptr [BX] 
0904    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0907    03 46 0A                  ADD         AX,word ptr 0xa[BP] 
090A    BB 00 00                  MOV         BX,offset char unsigned far grab[] 
090D    8C D1                     MOV         CX,SS 
090F    9A 00 00 00 00            CALL        memcpy_ 
0914    B8 10 00                  MOV         AX,0x0010 
0917    50                        PUSH        AX 
0918    89 FB                     MOV         BX,DI 
091A    D1 E3                     SHL         BX,0x01 
091C    D1 E3                     SHL         BX,0x01 
091E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0921    C5 04                     LDS         AX,dword ptr [SI] 
0923    47                        INC         DI 
0924                          L$80:
0924    01 C3                     ADD         BX,AX 
0926    8B 07                     MOV         AX,word ptr [BX] 
0928    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
092B    03 46 0A                  ADD         AX,word ptr 0xa[BP] 
092E    BB 00 00                  MOV         BX,offset char unsigned far widgetInner[] 
0931    8C D1                     MOV         CX,SS 
0933    9A 00 00 00 00            CALL        memcpy_ 
0938    FF 4E F6                  DEC         word ptr -0xa[BP] 
093B    8D 45 01                  LEA         AX,0x1[DI] 
093E    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0941    89 FB                     MOV         BX,DI 
0943    D1 E3                     SHL         BX,0x01 
0945    D1 E3                     SHL         BX,0x01 
0947    83 7E F6 FF               CMP         word ptr -0xa[BP],0xffff 
094B    74 0E                     JE          L$81 
094D    B8 10 00                  MOV         AX,0x0010 
0950    50                        PUSH        AX 
0951    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0954    C5 04                     LDS         AX,dword ptr [SI] 
0956    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
0959    EB C9                     JMP         L$80 
095B                          L$81:
095B    B8 10 00                  MOV         AX,0x0010 
095E    50                        PUSH        AX 
095F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0962    C5 04                     LDS         AX,dword ptr [SI] 
0964    01 C3                     ADD         BX,AX 
0966    8B 07                     MOV         AX,word ptr [BX] 
0968    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
096B    03 46 0A                  ADD         AX,word ptr 0xa[BP] 
096E    BB 00 00                  MOV         BX,offset char unsigned far widgetEdge[] 
0971    8C D1                     MOV         CX,SS 
0973    9A 00 00 00 00            CALL        memcpy_ 
0978    B8 10 00                  MOV         AX,0x0010 
097B    50                        PUSH        AX 
097C    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
097F    D1 E3                     SHL         BX,0x01 
0981    D1 E3                     SHL         BX,0x01 
0983    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0986    C5 04                     LDS         AX,dword ptr [SI] 
0988    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
098B                          L$82:
098B    47                        INC         DI 
098C    01 C3                     ADD         BX,AX 
098E    8B 07                     MOV         AX,word ptr [BX] 
0990    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0993    03 46 0A                  ADD         AX,word ptr 0xa[BP] 
0996    BB 00 00                  MOV         BX,offset char unsigned far inner[] 
0999    8C D1                     MOV         CX,SS 
099B    9A 00 00 00 00            CALL        memcpy_ 
09A0    FF 4E F2                  DEC         word ptr -0xe[BP] 
09A3    83 7E F2 FF               CMP         word ptr -0xe[BP],0xffff 
09A7    74 11                     JE          L$83 
09A9    B8 10 00                  MOV         AX,0x0010 
09AC    50                        PUSH        AX 
09AD    89 FB                     MOV         BX,DI 
09AF    D1 E3                     SHL         BX,0x01 
09B1    D1 E3                     SHL         BX,0x01 
09B3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
09B6    C5 04                     LDS         AX,dword ptr [SI] 
09B8    EB D1                     JMP         L$82 
09BA                          L$83:
09BA    89 EC                     MOV         SP,BP 
09BC    E9 EF F7                  JMP         L$17 

Routine Size: 613 bytes,    Routine Base: Surf8bpp_TEXT + 075A

09BF                          void far DrawSurface_8BPP::Clear():
09BF    53                        PUSH        BX 
09C0    51                        PUSH        CX 
09C1    56                        PUSH        SI 
09C2    57                        PUSH        DI 
09C3    55                        PUSH        BP 
09C4    89 E5                     MOV         BP,SP 
09C6    83 EC 06                  SUB         SP,0x0006 
09C9    89 C6                     MOV         SI,AX 
09CB    89 56 FE                  MOV         word ptr -0x2[BP],DX 
09CE    8E DA                     MOV         DS,DX 
09D0    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
09D3    89 46 FC                  MOV         word ptr -0x4[BP],AX 
09D6    31 FF                     XOR         DI,DI 
09D8    EB 2D                     JMP         L$85 
09DA                          L$84:
09DA    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
09DF    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
09E2    30 E4                     XOR         AH,AH 
09E4    89 FB                     MOV         BX,DI 
09E6    D1 E3                     SHL         BX,0x01 
09E8    D1 E3                     SHL         BX,0x01 
09EA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
09ED    C5 14                     LDS         DX,dword ptr [SI] 
09EF    01 D3                     ADD         BX,DX 
09F1    8B 17                     MOV         DX,word ptr [BX] 
09F3    89 56 FA                  MOV         word ptr -0x6[BP],DX 
09F6    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
09F9    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
09FC    89 C3                     MOV         BX,AX 
09FE    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0A01    9A 00 00 00 00            CALL        memset_ 
0A06    47                        INC         DI 
0A07                          L$85:
0A07    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0A0A    3B 7C 06                  CMP         DI,word ptr 0x6[SI] 
0A0D    7C CB                     JL          L$84 
0A0F    89 EC                     MOV         SP,BP 
0A11    5D                        POP         BP 
0A12    5F                        POP         DI 
0A13    5E                        POP         SI 
0A14    59                        POP         CX 
0A15    5B                        POP         BX 
0A16    CB                        RETF        

Routine Size: 88 bytes,    Routine Base: Surf8bpp_TEXT + 09BF

0A17                          void far DrawSurface_8BPP::ScrollScreen( int, int, int, int ):
0A17    56                        PUSH        SI 
0A18    57                        PUSH        DI 
0A19    55                        PUSH        BP 
0A1A    89 E5                     MOV         BP,SP 
0A1C    83 EC 08                  SUB         SP,0x0008 
0A1F    89 C6                     MOV         SI,AX 
0A21    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0A24    89 5E FC                  MOV         word ptr -0x4[BP],BX 
0A27    89 4E FA                  MOV         word ptr -0x6[BP],CX 
0A2A    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0A2D    85 C0                     TEST        AX,AX 
0A2F    7E 49                     JLE         L$88 
0A31    89 DF                     MOV         DI,BX 
0A33    EB 3E                     JMP         L$87 
0A35                          L$86:
0A35    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0A38    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0A3B    01 F8                     ADD         AX,DI 
0A3D    D1 E0                     SHL         AX,0x01 
0A3F    D1 E0                     SHL         AX,0x01 
0A41    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0A44    8B 14                     MOV         DX,word ptr [SI] 
0A46    8E 5C 02                  MOV         DS,word ptr 0x2[SI] 
0A49    89 D3                     MOV         BX,DX 
0A4B    01 C3                     ADD         BX,AX 
0A4D    8B 07                     MOV         AX,word ptr [BX] 
0A4F    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
0A52    89 FB                     MOV         BX,DI 
0A54    D1 E3                     SHL         BX,0x01 
0A56    D1 E3                     SHL         BX,0x01 
0A58    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0A5B    89 D3                     MOV         BX,DX 
0A5D    03 5E F8                  ADD         BX,word ptr -0x8[BP] 
0A60    8B 17                     MOV         DX,word ptr [BX] 
0A62    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0A65    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0A68    89 C3                     MOV         BX,AX 
0A6A    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0A6D    9A 00 00 00 00            CALL        memcpy_ 
0A72    47                        INC         DI 
0A73                          L$87:
0A73    3B 7E FA                  CMP         DI,word ptr -0x6[BP] 
0A76    7C BD                     JL          L$86 
0A78    EB 3C                     JMP         L$91 
0A7A                          L$88:
0A7A    7D 3A                     JGE         L$91 
0A7C    89 CF                     MOV         DI,CX 
0A7E    EB 30                     JMP         L$90 
0A80                          L$89:
0A80    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0A83    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
0A86    01 FB                     ADD         BX,DI 
0A88    D1 E3                     SHL         BX,0x01 
0A8A    D1 E3                     SHL         BX,0x01 
0A8C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0A8F    C5 04                     LDS         AX,dword ptr [SI] 
0A91    01 C3                     ADD         BX,AX 
0A93    8B 0F                     MOV         CX,word ptr [BX] 
0A95    89 4E F8                  MOV         word ptr -0x8[BP],CX 
0A98    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
0A9B    89 FB                     MOV         BX,DI 
0A9D    D1 E3                     SHL         BX,0x01 
0A9F    D1 E3                     SHL         BX,0x01 
0AA1    01 C3                     ADD         BX,AX 
0AA3    8B 07                     MOV         AX,word ptr [BX] 
0AA5    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0AA8    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0AAB    9A 00 00 00 00            CALL        memcpy_ 
0AB0                          L$90:
0AB0    4F                        DEC         DI 
0AB1    3B 7E FC                  CMP         DI,word ptr -0x4[BP] 
0AB4    7D CA                     JGE         L$89 
0AB6                          L$91:
0AB6    89 EC                     MOV         SP,BP 
0AB8    5D                        POP         BP 
0AB9    5F                        POP         DI 
0ABA    5E                        POP         SI 
0ABB    CA 04 00                  RETF        0x0004 

Routine Size: 167 bytes,    Routine Base: Surf8bpp_TEXT + 0A17

No disassembly errors

List of external references

SYMBOL
-------
char unsigned far grab[]087B 08C3 090B 
char unsigned far inner[]
			07BF 07DE 0997 
char unsigned far widgetEdge[]
			0806 096F 
char unsigned far widgetInner[]
			083B 0853 089F 08E7 092F 
memcpy_			07C4 07E3 080B 0858 0880 08A4 08C8 08EC 0910 0934 0974 099C 0A6E 0AAC 
memset_			0A02 
VideoDriver far * far Platform::video
			09DD 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			056D 059D 0610 0640 
void far * far operator new []( int unsigned )
			002A 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000040 bytes
0000                          char unsigned far widgetEdge[]:
0000    00 0F 0F 00 00 00 00 00 00 00 00 00 00 0F 0F 00 ................
0010                          char unsigned far inner[]:
0010    00 0F 0F 0F 0F 0F 0F 0F 0F 0F 0F 0F 0F 0F 0F 00 ................
0020                          char unsigned far widgetInner[]:
0020    00 0F 00 0F 0F 0F 0F 0F 0F 0F 0F 0F 0F 00 0F 00 ................
0030                          char unsigned far grab[]:
0030    00 0F 00 0F 00 00 00 00 00 00 00 00 0F 00 0F 00 ................

Segment: _BSS PARA USE16 00000010 bytes
0000                          char unsigned far edge[]:

BSS Size: 16 bytes

Segment: Surf8bpp_DATA1 WORD USE16 00000000 bytes

File contains no line numbers.
Comdat: void far DrawSurface::ScrollScreen( int, int, int, int ) SEGMENT ANY 'Surf8bpp_TEXT' 00000007 bytes
0000                          L$92:
0000                          void far DrawSurface::ScrollScreen( int, int, int, int ):
0000    55                        PUSH        BP 
0001    89 E5                     MOV         BP,SP 
0003    5D                        POP         BP 
0004    CA 04 00                  RETF        0x0004 

Routine Size: 7 bytes,    Routine Base: W?ScrollScreen$:DrawSurface$f(iiii)v + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: void far DrawSurface::DrawCursor( MouseCursorData far *, int, int ) SEGMENT ANY 'Surf8bpp_TEXT' 00000007 bytes
0000                          L$93:
0000                          void far DrawSurface::DrawCursor( MouseCursorData far *, int, int ):
0000    55                        PUSH        BP 
0001    89 E5                     MOV         BP,SP 
0003    5D                        POP         BP 
0004    CA 04 00                  RETF        0x0004 

Routine Size: 7 bytes,    Routine Base: W?DrawCursor$:DrawSurface$f(pf$MouseCursorData$$ii)v + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: void far DrawSurface::HideCursor() SEGMENT ANY 'Surf8bpp_TEXT' 00000001 bytes
0000                          L$94:
0000                          void far DrawSurface::HideCursor():
0000    CB                        RETF        

Routine Size: 1 bytes,    Routine Base: W?HideCursor$:DrawSurface$f()v + 0000

No disassembly errors

List of external references

SYMBOL
-------

Segment: Surf8bpp_DATA2 BYTE USE16 00000070 bytes
0000                          L$95:
0000    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 72 61 77 5C 53 ..\..\src\Draw\S
0010    75 72 66 38 62 70 70 2E 63 70 70 00             urf8bpp.cpp.
001C                          L$96:
001C    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 72 61 77 5C 53 ..\..\src\Draw\S
002C    75 72 66 38 62 70 70 2E 63 70 70 00             urf8bpp.cpp.
0038                          L$97:
0038    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 72 61 77 5C 53 ..\..\src\Draw\S
0048    75 72 66 38 62 70 70 2E 63 70 70 00             urf8bpp.cpp.
0054                          L$98:
0054    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 72 61 77 5C 53 ..\..\src\Draw\S
0064    75 72 66 38 62 70 70 2E 63 70 70 00             urf8bpp.cpp.

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Surf8bpp_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004                          L$99:
0004    00 00 00 00                                     DD	void far DrawSurface::Clear()
0008    00 00 00 00                                     DD	void far DrawSurface::HLine( DrawContext far &, int, int, int, char unsigned )
000C    00 00 00 00                                     DD	void far DrawSurface::VLine( DrawContext far &, int, int, int, char unsigned )
0010    00 00 00 00                                     DD	void far DrawSurface::FillRect( DrawContext far &, int, int, int, int, char unsigned )
0014    00 00 00 00                                     DD	void far DrawSurface::InvertRect( DrawContext far &, int, int, int, int )
0018    00 00 00 00                                     DD	void far DrawSurface::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type )
001C    00 00 00 00                                     DD	void far DrawSurface::BlitImage( DrawContext far &, Image far *, int, int )
0020    00 00 00 00                                     DD	void far DrawSurface::VerticalScrollBar( DrawContext far &, int, int, int, int, int )
0024    00 00 00 00                                     DD	L$92
0028    00 00 00 00                                     DD	L$93
002C    00 00 00 00                                     DD	L$94

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Surf8bpp_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004                          L$100:
0004    00 00 00 00                                     DD	void far DrawSurface_8BPP::Clear()
0008    00 00 00 00                                     DD	void far DrawSurface_8BPP::HLine( DrawContext far &, int, int, int, char unsigned )
000C    00 00 00 00                                     DD	void far DrawSurface_8BPP::VLine( DrawContext far &, int, int, int, char unsigned )
0010    00 00 00 00                                     DD	void far DrawSurface_8BPP::FillRect( DrawContext far &, int, int, int, int, char unsigned )
0014    00 00 00 00                                     DD	void far DrawSurface_8BPP::InvertRect( DrawContext far &, int, int, int, int )
0018    00 00 00 00                                     DD	void far DrawSurface_8BPP::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type )
001C    00 00 00 00                                     DD	void far DrawSurface_8BPP::BlitImage( DrawContext far &, Image far *, int, int )
0020    00 00 00 00                                     DD	void far DrawSurface_8BPP::VerticalScrollBar( DrawContext far &, int, int, int, int, int )
0024    00 00 00 00                                     DD	void far DrawSurface_8BPP::ScrollScreen( int, int, int, int )
0028    00 00 00 00                                     DD	L$93
002C    00 00 00 00                                     DD	L$94

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
far DrawSurface_8BPP::DrawSurface_8BPP( int, int )
			Surf8bpp_TEXT		00000000
void far DrawSurface_8BPP::BlitImage( DrawContext far &, Image far *, int, int )
			Surf8bpp_TEXT		00000487
void far DrawSurface_8BPP::Clear()
			Surf8bpp_TEXT		000009BF
void far DrawSurface_8BPP::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type )
			Surf8bpp_TEXT		000001B4
void far DrawSurface_8BPP::FillRect( DrawContext far &, int, int, int, int, char unsigned )
			Surf8bpp_TEXT		00000119
void far DrawSurface_8BPP::HLine( DrawContext far &, int, int, int, char unsigned )
			Surf8bpp_TEXT		00000040
void far DrawSurface_8BPP::InvertRect( DrawContext far &, int, int, int, int )
			Surf8bpp_TEXT		000006C4
void far DrawSurface_8BPP::ScrollScreen( int, int, int, int )
			Surf8bpp_TEXT		00000A17
void far DrawSurface_8BPP::VerticalScrollBar( DrawContext far &, int, int, int, int, int )
			Surf8bpp_TEXT		0000075A
void far DrawSurface_8BPP::VLine( DrawContext far &, int, int, int, char unsigned )
			Surf8bpp_TEXT		000000AA
