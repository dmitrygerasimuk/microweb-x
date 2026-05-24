Module: F:\DOS\MICROWEB\dev\src\Draw\Surf1bpp.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Surf1bpp_TEXT BYTE USE16 00001371 bytes
0000                          void far BlitMonoBitsSlow( char unsigned far *, char unsigned far *, int, int, int, char unsigned ):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    55                        PUSH        BP 
0003    89 E5                     MOV         BP,SP 
0005    83 EC 08                  SUB         SP,0x0008 
0008    8E C2                     MOV         ES,DX 
000A    8E D9                     MOV         DS,CX 
000C    B1 03                     MOV         CL,0x03 
000E    8B 56 08                  MOV         DX,word ptr 0x8[BP] 
0011    D3 FA                     SAR         DX,CL 
0013    89 C6                     MOV         SI,AX 
0015    01 D6                     ADD         SI,DX 
0017    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
001A    D3 F8                     SAR         AX,CL 
001C    01 C3                     ADD         BX,AX 
001E    8B 4E 08                  MOV         CX,word ptr 0x8[BP] 
0021    80 E1 07                  AND         CL,0x07 
0024    BA 80 00                  MOV         DX,0x0080 
0027    D3 FA                     SAR         DX,CL 
0029    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
002C    83 E1 07                  AND         CX,0x0007 
002F    B8 80 00                  MOV         AX,0x0080 
0032    D3 F8                     SAR         AX,CL 
0034    88 C4                     MOV         AH,AL 
0036    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
0039    32 46 0E                  XOR         AL,byte ptr 0xe[BP] 
003C    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
003F    8A 07                     MOV         AL,byte ptr [BX] 
0041    30 C9                     XOR         CL,CL 
0043    46                        INC         SI 
0044    EB 29                     JMP         L$5 
0046                          L$1:
0046    88 66 FE                  MOV         byte ptr -0x2[BP],AH 
0049    F6 56 FE                  NOT         byte ptr -0x2[BP] 
004C    22 46 FE                  AND         AL,byte ptr -0x2[BP] 
004F                          L$2:
004F    D0 EA                     SHR         DL,0x01 
0051    84 D2                     TEST        DL,DL 
0053    75 0C                     JNE         L$3 
0055    B2 80                     MOV         DL,0x80 
0057    26 8A 34                  MOV         DH,byte ptr ES:[SI] 
005A    32 76 0E                  XOR         DH,byte ptr 0xe[BP] 
005D    88 76 FC                  MOV         byte ptr -0x4[BP],DH 
0060    46                        INC         SI 
0061                          L$3:
0061    D0 EC                     SHR         AH,0x01 
0063    84 E4                     TEST        AH,AH 
0065    75 07                     JNE         L$4 
0067    88 07                     MOV         byte ptr [BX],AL 
0069    43                        INC         BX 
006A    8A 07                     MOV         AL,byte ptr [BX] 
006C    B4 80                     MOV         AH,0x80 
006E                          L$4:
006E    41                        INC         CX 
006F                          L$5:
006F    3B 4E 0C                  CMP         CX,word ptr 0xc[BP] 
0072    7D 1D                     JGE         L$6 
0074    8A 76 FC                  MOV         DH,byte ptr -0x4[BP] 
0077    88 76 F8                  MOV         byte ptr -0x8[BP],DH 
007A    C6 46 F9 00               MOV         byte ptr -0x7[BP],0x00 
007E    88 56 FA                  MOV         byte ptr -0x6[BP],DL 
0081    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
0085    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
0088    85 7E FA                  TEST        word ptr -0x6[BP],DI 
008B    74 B9                     JE          L$1 
008D    08 E0                     OR          AL,AH 
008F    EB BE                     JMP         L$2 
0091                          L$6:
0091    80 FC 80                  CMP         AH,0x80 
0094    74 02                     JE          L$7 
0096    88 07                     MOV         byte ptr [BX],AL 
0098                          L$7:
0098    89 EC                     MOV         SP,BP 
009A    5D                        POP         BP 
009B    5F                        POP         DI 
009C    5E                        POP         SI 
009D    C2 08 00                  RET         0x0008 
00A0                          void far BlitMonoBits( char unsigned far *, char unsigned far *, int, int, int, char unsigned ):
00A0    56                        PUSH        SI 
00A1    57                        PUSH        DI 
00A2    55                        PUSH        BP 
00A3    89 E5                     MOV         BP,SP 
00A5    83 EC 14                  SUB         SP,0x0014 
00A8    50                        PUSH        AX 
00A9    52                        PUSH        DX 
00AA    53                        PUSH        BX 
00AB    51                        PUSH        CX 
00AC    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
00AF    8B 5E 08                  MOV         BX,word ptr 0x8[BP] 
00B2    83 E3 07                  AND         BX,0x0007 
00B5    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
00B8    25 07 00                  AND         AX,0x0007 
00BB    B9 08 00                  MOV         CX,0x0008 
00BE    29 C1                     SUB         CX,AX 
00C0    89 4E F0                  MOV         word ptr -0x10[BP],CX 
00C3    39 C3                     CMP         BX,AX 
00C5    74 03                     JE          L$8 
00C7    E9 B5 00                  JMP         L$18 
00CA                          L$8:
00CA    89 56 FC                  MOV         word ptr -0x4[BP],DX 
00CD    85 C0                     TEST        AX,AX 
00CF    74 2D                     JE          L$10 
00D1    89 CE                     MOV         SI,CX 
00D3    39 CA                     CMP         DX,CX 
00D5    7D 02                     JGE         L$9 
00D7    89 D6                     MOV         SI,DX 
00D9                          L$9:
00D9    8A 46 0E                  MOV         AL,byte ptr 0xe[BP] 
00DC    30 E4                     XOR         AH,AH 
00DE    50                        PUSH        AX 
00DF    56                        PUSH        SI 
00E0    FF 76 0A                  PUSH        word ptr 0xa[BP] 
00E3    FF 76 08                  PUSH        word ptr 0x8[BP] 
00E6    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
00E9    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
00EC    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
00EF    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
00F2    E8 00 00                  CALL        void far BlitMonoBitsSlow( char unsigned far *, char unsigned far *, int, int, int, char unsigned ) 
00F5    01 76 08                  ADD         word ptr 0x8[BP],SI 
00F8    01 76 0A                  ADD         word ptr 0xa[BP],SI 
00FB    29 76 FC                  SUB         word ptr -0x4[BP],SI 
00FE                          L$10:
00FE    B1 03                     MOV         CL,0x03 
0100    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0103    D3 FB                     SAR         BX,CL 
0105    85 DB                     TEST        BX,BX 
0107    74 5B                     JE          L$16 
0109    8B 46 08                  MOV         AX,word ptr 0x8[BP] 
010C    D3 F8                     SAR         AX,CL 
010E    8B 76 EA                  MOV         SI,word ptr -0x16[BP] 
0111    01 C6                     ADD         SI,AX 
0113    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0116    D3 F8                     SAR         AX,CL 
0118    8B 7E E6                  MOV         DI,word ptr -0x1a[BP] 
011B    01 C7                     ADD         DI,AX 
011D    80 7E 0E 00               CMP         byte ptr 0xe[BP],0x00 
0121    74 20                     JE          L$14 
0123    89 D9                     MOV         CX,BX 
0125    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
0128    8E 46 E4                  MOV         ES,word ptr -0x1c[BP] 
012B    1E                        PUSH        DS 
012C    8E DA                     MOV         DS,DX 
012E    D1 E9                     SHR         CX,0x01 
0130    74 06                     JE          L$12 
0132                          L$11:
0132    AD                        LODSW       
0133    F7 D0                     NOT         AX 
0135    AB                        STOSW       
0136    E2 FA                     LOOP        L$11 
0138                          L$12:
0138    13 C9                     ADC         CX,CX 
013A    74 04                     JE          L$13 
013C    AC                        LODSB       
013D    F6 D0                     NOT         AL 
013F    AA                        STOSB       
0140                          L$13:
0140    1F                        POP         DS 
0141    EB 14                     JMP         L$15 
0143                          L$14:
0143    89 D9                     MOV         CX,BX 
0145    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
0148    8E 46 E4                  MOV         ES,word ptr -0x1c[BP] 
014B    1E                        PUSH        DS 
014C    8E DA                     MOV         DS,DX 
014E    D1 E9                     SHR         CX,0x01 
0150    F3 A5                     REP MOVSW   
0152    13 C9                     ADC         CX,CX 
0154    F3 A4                     REP MOVSB   
0156    1F                        POP         DS 
0157                          L$15:
0157    B1 03                     MOV         CL,0x03 
0159    D3 E3                     SHL         BX,CL 
015B    01 5E 08                  ADD         word ptr 0x8[BP],BX 
015E    01 5E 0A                  ADD         word ptr 0xa[BP],BX 
0161    29 5E FC                  SUB         word ptr -0x4[BP],BX 
0164                          L$16:
0164    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
0168    75 03                     JNE         L$17 
016A    E9 2B FF                  JMP         L$7 
016D                          L$17:
016D    8A 46 0E                  MOV         AL,byte ptr 0xe[BP] 
0170    30 E4                     XOR         AH,AH 
0172    50                        PUSH        AX 
0173    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0176    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0179    FF 76 08                  PUSH        word ptr 0x8[BP] 
017C    E9 1B 01                  JMP         L$26 
017F                          L$18:
017F    85 DB                     TEST        BX,BX 
0181    74 03                     JE          L$20 
0183                          L$19:
0183    E9 07 01                  JMP         L$25 
0186                          L$20:
0186    83 FA 08                  CMP         DX,0x0008 
0189    7C F8                     JL          L$19 
018B    B1 03                     MOV         CL,0x03 
018D    89 D3                     MOV         BX,DX 
018F    D3 FB                     SAR         BX,CL 
0191    89 5E EC                  MOV         word ptr -0x14[BP],BX 
0194    8B 5E 08                  MOV         BX,word ptr 0x8[BP] 
0197    D3 FB                     SAR         BX,CL 
0199    8B 4E E8                  MOV         CX,word ptr -0x18[BP] 
019C    89 4E FA                  MOV         word ptr -0x6[BP],CX 
019F    03 5E EA                  ADD         BX,word ptr -0x16[BP] 
01A2    B1 03                     MOV         CL,0x03 
01A4    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
01A7    D3 FE                     SAR         SI,CL 
01A9    89 F1                     MOV         CX,SI 
01AB    8E 46 E4                  MOV         ES,word ptr -0x1c[BP] 
01AE    8B 76 E6                  MOV         SI,word ptr -0x1a[BP] 
01B1    01 CE                     ADD         SI,CX 
01B3    89 46 F6                  MOV         word ptr -0xa[BP],AX 
01B6    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
01B9    89 4E F8                  MOV         word ptr -0x8[BP],CX 
01BC    88 C1                     MOV         CL,AL 
01BE    BF FF 00                  MOV         DI,0x00ff 
01C1    D3 FF                     SAR         DI,CL 
01C3    89 7E F4                  MOV         word ptr -0xc[BP],DI 
01C6    B1 08                     MOV         CL,0x08 
01C8    28 C1                     SUB         CL,AL 
01CA    B4 FF                     MOV         AH,0xff 
01CC    D2 E4                     SHL         AH,CL 
01CE    88 66 FE                  MOV         byte ptr -0x2[BP],AH 
01D1    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
01D4    8A 27                     MOV         AH,byte ptr [BX] 
01D6    32 66 0E                  XOR         AH,byte ptr 0xe[BP] 
01D9    26 8A 0C                  MOV         CL,byte ptr ES:[SI] 
01DC    88 4E F2                  MOV         byte ptr -0xe[BP],CL 
01DF    C6 46 F3 00               MOV         byte ptr -0xd[BP],0x00 
01E3    8A 4E F4                  MOV         CL,byte ptr -0xc[BP] 
01E6    88 4E F4                  MOV         byte ptr -0xc[BP],CL 
01E9    C6 46 F5 00               MOV         byte ptr -0xb[BP],0x00 
01ED    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
01F0    F7 D1                     NOT         CX 
01F2    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
01F5    21 CF                     AND         DI,CX 
01F7    89 7E F2                  MOV         word ptr -0xe[BP],DI 
01FA    88 66 F4                  MOV         byte ptr -0xc[BP],AH 
01FD    C6 46 F5 00               MOV         byte ptr -0xb[BP],0x00 
0201    88 C1                     MOV         CL,AL 
0203    8B 7E F4                  MOV         DI,word ptr -0xc[BP] 
0206    D3 FF                     SAR         DI,CL 
0208    89 F9                     MOV         CX,DI 
020A    0B 4E F2                  OR          CX,word ptr -0xe[BP] 
020D    26 88 0C                  MOV         byte ptr ES:[SI],CL 
0210    C7 46 EE 01 00            MOV         word ptr -0x12[BP],0x0001 
0215    43                        INC         BX 
0216    EB 2F                     JMP         L$22 
0218                          L$21:
0218    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
021B    8A 2F                     MOV         CH,byte ptr [BX] 
021D    32 6E 0E                  XOR         CH,byte ptr 0xe[BP] 
0220    88 E0                     MOV         AL,AH 
0222    30 E4                     XOR         AH,AH 
0224    8A 4E F8                  MOV         CL,byte ptr -0x8[BP] 
0227    D3 E0                     SHL         AX,CL 
0229    89 46 F2                  MOV         word ptr -0xe[BP],AX 
022C    88 E8                     MOV         AL,CH 
022E    30 E4                     XOR         AH,AH 
0230    8A 4E F6                  MOV         CL,byte ptr -0xa[BP] 
0233    D3 F8                     SAR         AX,CL 
0235    0B 46 F2                  OR          AX,word ptr -0xe[BP] 
0238    43                        INC         BX 
0239    06                        PUSH        ES 
023A    1F                        POP         DS 
023B    8B 7E EE                  MOV         DI,word ptr -0x12[BP] 
023E    01 F7                     ADD         DI,SI 
0240    88 05                     MOV         byte ptr [DI],AL 
0242    88 EC                     MOV         AH,CH 
0244    FF 46 EE                  INC         word ptr -0x12[BP] 
0247                          L$22:
0247    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
024A    3B 4E EC                  CMP         CX,word ptr -0x14[BP] 
024D    7C C9                     JL          L$21 
024F    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
0252    01 F3                     ADD         BX,SI 
0254    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0257    F6 D0                     NOT         AL 
0259    26 8A 2F                  MOV         CH,byte ptr ES:[BX] 
025C    20 C5                     AND         CH,AL 
025E    8A 4E F8                  MOV         CL,byte ptr -0x8[BP] 
0261    88 E0                     MOV         AL,AH 
0263    D2 E0                     SHL         AL,CL 
0265    08 E8                     OR          AL,CH 
0267    26 88 07                  MOV         byte ptr ES:[BX],AL 
026A    B1 03                     MOV         CL,0x03 
026C    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
026F    D3 E0                     SHL         AX,CL 
0271    39 C2                     CMP         DX,AX 
0273    7F 03                     JG          L$24 
0275                          L$23:
0275    E9 20 FE                  JMP         L$7 
0278                          L$24:
0278    8A 5E 0E                  MOV         BL,byte ptr 0xe[BP] 
027B    30 FF                     XOR         BH,BH 
027D    53                        PUSH        BX 
027E    29 C2                     SUB         DX,AX 
0280    52                        PUSH        DX 
0281    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
0284    01 C2                     ADD         DX,AX 
0286    52                        PUSH        DX 
0287    03 46 08                  ADD         AX,word ptr 0x8[BP] 
028A    50                        PUSH        AX 
028B    EB 0D                     JMP         L$26 
028D                          L$25:
028D    8A 46 0E                  MOV         AL,byte ptr 0xe[BP] 
0290    30 E4                     XOR         AH,AH 
0292    50                        PUSH        AX 
0293    52                        PUSH        DX 
0294    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0297    FF 76 08                  PUSH        word ptr 0x8[BP] 
029A                          L$26:
029A    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
029D    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
02A0    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
02A3    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
02A6    E8 00 00                  CALL        void far BlitMonoBitsSlow( char unsigned far *, char unsigned far *, int, int, int, char unsigned ) 
02A9    EB CA                     JMP         L$23 

Routine Size: 683 bytes,    Routine Base: Surf1bpp_TEXT + 0000

02AB                          far DrawSurface_1BPP::DrawSurface_1BPP( int, int ):
02AB    56                        PUSH        SI 
02AC    57                        PUSH        DI 
02AD    89 C6                     MOV         SI,AX 
02AF    89 D7                     MOV         DI,DX 
02B1    8E DA                     MOV         DS,DX 
02B3    89 5C 04                  MOV         word ptr 0x4[SI],BX 
02B6    89 4C 06                  MOV         word ptr 0x6[SI],CX 
02B9    C7 44 0A 04 00            MOV         word ptr 0xa[SI],offset void (far * const far __vftbl[])()+0x4 
02BE    C7 44 0C 00 00            MOV         word ptr 0xc[SI],seg void (far * const far __vftbl[])() 
02C3    C7 44 0A 04 00            MOV         word ptr 0xa[SI],offset void (far * const far __vftbl[])()+0x4 
02C8    C7 44 0C 00 00            MOV         word ptr 0xc[SI],seg void (far * const far __vftbl[])() 
02CD    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
02D0    D1 E0                     SHL         AX,0x01 
02D2    D1 E0                     SHL         AX,0x01 
02D4    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
02D9    8E DF                     MOV         DS,DI 
02DB    89 04                     MOV         word ptr [SI],AX 
02DD    89 54 02                  MOV         word ptr 0x2[SI],DX 
02E0    C6 44 08 00               MOV         byte ptr 0x8[SI],0x00 
02E4    C7 44 3E FF FF            MOV         word ptr 0x3e[SI],0xffff 
02E9    89 F0                     MOV         AX,SI 
02EB    89 FA                     MOV         DX,DI 
02ED    5F                        POP         DI 
02EE    5E                        POP         SI 
02EF    CB                        RETF        

Routine Size: 69 bytes,    Routine Base: Surf1bpp_TEXT + 02AB

02F0                          void far DrawSurface_1BPP::HLine( DrawContext far &, int, int, int, char unsigned ):
02F0    56                        PUSH        SI 
02F1    57                        PUSH        DI 
02F2    55                        PUSH        BP 
02F3    89 E5                     MOV         BP,SP 
02F5    83 EC 0A                  SUB         SP,0x000a 
02F8    89 C6                     MOV         SI,AX 
02FA    8E C2                     MOV         ES,DX 
02FC    8E D9                     MOV         DS,CX 
02FE    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
0301    8B 7E 0C                  MOV         DI,word ptr 0xc[BP] 
0304    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
0307    03 57 0C                  ADD         DX,word ptr 0xc[BX] 
030A    03 7F 0E                  ADD         DI,word ptr 0xe[BX] 
030D    3B 7F 06                  CMP         DI,word ptr 0x6[BX] 
0310    7C 57                     JL          L$29 
0312    3B 7F 0A                  CMP         DI,word ptr 0xa[BX] 
0315    7D 52                     JGE         L$29 
0317    3B 57 04                  CMP         DX,word ptr 0x4[BX] 
031A    7D 0A                     JGE         L$27 
031C    8B 4F 04                  MOV         CX,word ptr 0x4[BX] 
031F    29 D1                     SUB         CX,DX 
0321    29 C8                     SUB         AX,CX 
0323    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
0326                          L$27:
0326    89 D1                     MOV         CX,DX 
0328    01 C1                     ADD         CX,AX 
032A    3B 4F 08                  CMP         CX,word ptr 0x8[BX] 
032D    7C 05                     JL          L$28 
032F    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
0332    29 D0                     SUB         AX,DX 
0334                          L$28:
0334    85 C0                     TEST        AX,AX 
0336    7E 31                     JLE         L$29 
0338    89 FB                     MOV         BX,DI 
033A    D1 E3                     SHL         BX,0x01 
033C    D1 E3                     SHL         BX,0x01 
033E    26 C5 0C                  LDS         CX,dword ptr ES:[SI] 
0341    89 CE                     MOV         SI,CX 
0343    01 DE                     ADD         SI,BX 
0345    C5 1C                     LDS         BX,dword ptr [SI] 
0347    B1 03                     MOV         CL,0x03 
0349    89 D6                     MOV         SI,DX 
034B    D3 FE                     SAR         SI,CL 
034D    01 F3                     ADD         BX,SI 
034F    8A 2F                     MOV         CH,byte ptr [BX] 
0351    36 8A 0E 00 00            MOV         CL,byte ptr SS:AppConfig far App::config 
0356    D0 E9                     SHR         CL,0x01 
0358    D0 E9                     SHR         CL,0x01 
035A    80 E1 01                  AND         CL,0x01 
035D    74 12                     JE          L$32 
035F    80 7E 10 00               CMP         byte ptr 0x10[BP],0x00 
0363    75 07                     JNE         L$30 
0365    B1 01                     MOV         CL,0x01 
0367    EB 05                     JMP         L$31 
0369                          L$29:
0369    E9 A4 00                  JMP         L$42 
036C                          L$30:
036C    30 C9                     XOR         CL,CL 
036E                          L$31:
036E    88 4E 10                  MOV         byte ptr 0x10[BP],CL 
0371                          L$32:
0371    89 D6                     MOV         SI,DX 
0373    83 E6 07                  AND         SI,0x0007 
0376    89 76 F8                  MOV         word ptr -0x8[BP],SI 
0379    8A 4E F8                  MOV         CL,byte ptr -0x8[BP] 
037C    BE 80 00                  MOV         SI,0x0080 
037F    D3 FE                     SAR         SI,CL 
0381    89 76 FA                  MOV         word ptr -0x6[BP],SI 
0384    80 7E 10 00               CMP         byte ptr 0x10[BP],0x00 
0388    74 34                     JE          L$37 
038A    8A 4E FA                  MOV         CL,byte ptr -0x6[BP] 
038D    88 4E FC                  MOV         byte ptr -0x4[BP],CL 
0390                          L$33:
0390    48                        DEC         AX 
0391    3D FF FF                  CMP         AX,0xffff 
0394    74 26                     JE          L$36 
0396    0A 6E FC                  OR          CH,byte ptr -0x4[BP] 
0399    D0 6E FC                  SHR         byte ptr -0x4[BP],0x01 
039C    42                        INC         DX 
039D    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
03A1    75 ED                     JNE         L$33 
03A3    88 2F                     MOV         byte ptr [BX],CH 
03A5    43                        INC         BX 
03A6                          L$34:
03A6    3D 08 00                  CMP         AX,0x0008 
03A9    7C 09                     JL          L$35 
03AB    C6 07 FF                  MOV         byte ptr [BX],0xff 
03AE    43                        INC         BX 
03AF    2D 08 00                  SUB         AX,0x0008 
03B2    EB F2                     JMP         L$34 
03B4                          L$35:
03B4    C6 46 FC 80               MOV         byte ptr -0x4[BP],0x80 
03B8    8A 2F                     MOV         CH,byte ptr [BX] 
03BA    EB D4                     JMP         L$33 
03BC                          L$36:
03BC    EB 50                     JMP         L$41 
03BE                          L$37:
03BE    89 76 F6                  MOV         word ptr -0xa[BP],SI 
03C1    F7 56 F6                  NOT         word ptr -0xa[BP] 
03C4    8A 4E F6                  MOV         CL,byte ptr -0xa[BP] 
03C7    88 4E FE                  MOV         byte ptr -0x2[BP],CL 
03CA                          L$38:
03CA    48                        DEC         AX 
03CB    3D FF FF                  CMP         AX,0xffff 
03CE    74 3E                     JE          L$41 
03D0    22 6E FE                  AND         CH,byte ptr -0x2[BP] 
03D3    8A 4E FE                  MOV         CL,byte ptr -0x2[BP] 
03D6    88 4E F6                  MOV         byte ptr -0xa[BP],CL 
03D9    C6 46 F7 00               MOV         byte ptr -0x9[BP],0x00 
03DD    8B 76 F6                  MOV         SI,word ptr -0xa[BP] 
03E0    D1 FE                     SAR         SI,0x01 
03E2    81 CE 80 00               OR          SI,0x0080 
03E6    89 76 F6                  MOV         word ptr -0xa[BP],SI 
03E9    8A 4E F6                  MOV         CL,byte ptr -0xa[BP] 
03EC    88 4E FE                  MOV         byte ptr -0x2[BP],CL 
03EF    42                        INC         DX 
03F0    F6 C2 07                  TEST        DL,0x07 
03F3    75 D5                     JNE         L$38 
03F5    88 2F                     MOV         byte ptr [BX],CH 
03F7    43                        INC         BX 
03F8                          L$39:
03F8    3D 08 00                  CMP         AX,0x0008 
03FB    7C 09                     JL          L$40 
03FD    C6 07 00                  MOV         byte ptr [BX],0x00 
0400    43                        INC         BX 
0401    2D 08 00                  SUB         AX,0x0008 
0404    EB F2                     JMP         L$39 
0406                          L$40:
0406    C6 46 FE 7F               MOV         byte ptr -0x2[BP],0x7f 
040A    8A 2F                     MOV         CH,byte ptr [BX] 
040C    EB BC                     JMP         L$38 
040E                          L$41:
040E    88 2F                     MOV         byte ptr [BX],CH 
0410                          L$42:
0410    89 EC                     MOV         SP,BP 
0412    5D                        POP         BP 
0413    5F                        POP         DI 
0414    5E                        POP         SI 
0415    CA 08 00                  RETF        0x0008 

Routine Size: 296 bytes,    Routine Base: Surf1bpp_TEXT + 02F0

0418                          void far DrawSurface_1BPP::VLine( DrawContext far &, int, int, int, char unsigned ):
0418    56                        PUSH        SI 
0419    57                        PUSH        DI 
041A    55                        PUSH        BP 
041B    89 E5                     MOV         BP,SP 
041D    50                        PUSH        AX 
041E    50                        PUSH        AX 
041F    89 C6                     MOV         SI,AX 
0421    8E C2                     MOV         ES,DX 
0423    8E D9                     MOV         DS,CX 
0425    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0428    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
042B    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
042E    03 7F 0C                  ADD         DI,word ptr 0xc[BX] 
0431    03 47 0E                  ADD         AX,word ptr 0xe[BX] 
0434    3B 7F 08                  CMP         DI,word ptr 0x8[BX] 
0437    7D D7                     JGE         L$42 
0439    3B 7F 04                  CMP         DI,word ptr 0x4[BX] 
043C    7C D2                     JL          L$42 
043E    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0441    7D 0A                     JGE         L$43 
0443    8B 4F 06                  MOV         CX,word ptr 0x6[BX] 
0446    29 C1                     SUB         CX,AX 
0448    29 CA                     SUB         DX,CX 
044A    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
044D                          L$43:
044D    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0450    7D BE                     JGE         L$42 
0452    89 C1                     MOV         CX,AX 
0454    01 D1                     ADD         CX,DX 
0456    3B 4F 0A                  CMP         CX,word ptr 0xa[BX] 
0459    7E 05                     JLE         L$44 
045B    8B 57 0A                  MOV         DX,word ptr 0xa[BX] 
045E    29 C2                     SUB         DX,AX 
0460                          L$44:
0460    85 D2                     TEST        DX,DX 
0462    7E AC                     JLE         L$42 
0464    89 F9                     MOV         CX,DI 
0466    80 E1 07                  AND         CL,0x07 
0469    BB 80 00                  MOV         BX,0x0080 
046C    D3 FB                     SAR         BX,CL 
046E    88 DD                     MOV         CH,BL 
0470    B1 03                     MOV         CL,0x03 
0472    89 FB                     MOV         BX,DI 
0474    D3 FB                     SAR         BX,CL 
0476    89 5E FE                  MOV         word ptr -0x2[BP],BX 
0479    36 8A 1E 00 00            MOV         BL,byte ptr SS:AppConfig far App::config 
047E    D0 EB                     SHR         BL,0x01 
0480    D0 EB                     SHR         BL,0x01 
0482    80 E3 01                  AND         BL,0x01 
0485    74 0F                     JE          L$47 
0487    80 7E 10 00               CMP         byte ptr 0x10[BP],0x00 
048B    75 04                     JNE         L$45 
048D    B3 01                     MOV         BL,0x01 
048F    EB 02                     JMP         L$46 
0491                          L$45:
0491    30 DB                     XOR         BL,BL 
0493                          L$46:
0493    88 5E 10                  MOV         byte ptr 0x10[BP],BL 
0496                          L$47:
0496    80 7E 10 00               CMP         byte ptr 0x10[BP],0x00 
049A    74 24                     JE          L$51 
049C                          L$48:
049C    4A                        DEC         DX 
049D    83 FA FF                  CMP         DX,0xffff 
04A0    75 03                     JNE         L$50 
04A2                          L$49:
04A2    E9 6B FF                  JMP         L$42 
04A5                          L$50:
04A5    89 C3                     MOV         BX,AX 
04A7    D1 E3                     SHL         BX,0x01 
04A9    D1 E3                     SHL         BX,0x01 
04AB    89 5E FC                  MOV         word ptr -0x4[BP],BX 
04AE    26 C5 1C                  LDS         BX,dword ptr ES:[SI] 
04B1    03 5E FC                  ADD         BX,word ptr -0x4[BP] 
04B4    C5 3F                     LDS         DI,dword ptr [BX] 
04B6    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
04B9    01 FB                     ADD         BX,DI 
04BB    08 2F                     OR          byte ptr [BX],CH 
04BD    40                        INC         AX 
04BE    EB DC                     JMP         L$48 
04C0                          L$51:
04C0    80 F5 FF                  XOR         CH,0xff 
04C3                          L$52:
04C3    4A                        DEC         DX 
04C4    83 FA FF                  CMP         DX,0xffff 
04C7    74 D9                     JE          L$49 
04C9    89 C3                     MOV         BX,AX 
04CB    D1 E3                     SHL         BX,0x01 
04CD    D1 E3                     SHL         BX,0x01 
04CF    26 8B 3C                  MOV         DI,word ptr ES:[SI] 
04D2    26 8E 5C 02               MOV         DS,word ptr ES:0x2[SI] 
04D6    01 FB                     ADD         BX,DI 
04D8    C5 3F                     LDS         DI,dword ptr [BX] 
04DA    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
04DD    01 FB                     ADD         BX,DI 
04DF    20 2F                     AND         byte ptr [BX],CH 
04E1    40                        INC         AX 
04E2    EB DF                     JMP         L$52 

Routine Size: 204 bytes,    Routine Base: Surf1bpp_TEXT + 0418

04E4                          void far DrawSurface_1BPP::FillRect( DrawContext far &, int, int, int, int, char unsigned ):
04E4    56                        PUSH        SI 
04E5    57                        PUSH        DI 
04E6    55                        PUSH        BP 
04E7    89 E5                     MOV         BP,SP 
04E9    50                        PUSH        AX 
04EA    89 C6                     MOV         SI,AX 
04EC    8E C2                     MOV         ES,DX 
04EE    8E D9                     MOV         DS,CX 
04F0    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
04F3    01 46 0A                  ADD         word ptr 0xa[BP],AX 
04F6    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
04F9    01 46 0C                  ADD         word ptr 0xc[BP],AX 
04FC    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
04FF    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
0502    7D 0F                     JGE         L$53 
0504    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0507    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
050A    29 46 0E                  SUB         word ptr 0xe[BP],AX 
050D    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0510    89 46 0A                  MOV         word ptr 0xa[BP],AX 
0513                          L$53:
0513    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0516    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0519    7D 0F                     JGE         L$54 
051B    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
051E    2B 46 0C                  SUB         AX,word ptr 0xc[BP] 
0521    29 46 10                  SUB         word ptr 0x10[BP],AX 
0524    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0527    89 46 0C                  MOV         word ptr 0xc[BP],AX 
052A                          L$54:
052A    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
052D    03 46 0E                  ADD         AX,word ptr 0xe[BP] 
0530    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
0533    7E 09                     JLE         L$55 
0535    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
0538    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
053B    89 46 0E                  MOV         word ptr 0xe[BP],AX 
053E                          L$55:
053E    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0541    03 46 10                  ADD         AX,word ptr 0x10[BP] 
0544    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0547    7E 09                     JLE         L$56 
0549    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
054C    2B 46 0C                  SUB         AX,word ptr 0xc[BP] 
054F    89 46 10                  MOV         word ptr 0x10[BP],AX 
0552                          L$56:
0552    83 7E 0E 00               CMP         word ptr 0xe[BP],0x0000 
0556    7E 1C                     JLE         L$57 
0558    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
055C    7E 16                     JLE         L$57 
055E    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0562    D0 E8                     SHR         AL,0x01 
0564    D0 E8                     SHR         AL,0x01 
0566    24 01                     AND         AL,0x01 
0568    74 12                     JE          L$60 
056A    80 7E 12 00               CMP         byte ptr 0x12[BP],0x00 
056E    75 07                     JNE         L$58 
0570    B0 01                     MOV         AL,0x01 
0572    EB 05                     JMP         L$59 
0574                          L$57:
0574    E9 A9 00                  JMP         L$69 
0577                          L$58:
0577    30 C0                     XOR         AL,AL 
0579                          L$59:
0579    88 46 12                  MOV         byte ptr 0x12[BP],AL 
057C                          L$60:
057C    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
0580    74 F2                     JE          L$57 
0582    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0585    D1 E2                     SHL         DX,0x01 
0587    D1 E2                     SHL         DX,0x01 
0589    26 C5 3C                  LDS         DI,dword ptr ES:[SI] 
058C    01 D7                     ADD         DI,DX 
058E    C5 1D                     LDS         BX,dword ptr [DI] 
0590    B1 03                     MOV         CL,0x03 
0592    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0595    D3 F8                     SAR         AX,CL 
0597    01 C3                     ADD         BX,AX 
0599    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
059C    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
059F    89 56 FE                  MOV         word ptr -0x2[BP],DX 
05A2    8A 17                     MOV         DL,byte ptr [BX] 
05A4    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
05A7    80 E1 07                  AND         CL,0x07 
05AA    BF 80 00                  MOV         DI,0x0080 
05AD    D3 FF                     SAR         DI,CL 
05AF    89 F9                     MOV         CX,DI 
05B1    80 7E 12 00               CMP         byte ptr 0x12[BP],0x00 
05B5    74 27                     JE          L$64 
05B7    88 CE                     MOV         DH,CL 
05B9                          L$61:
05B9    48                        DEC         AX 
05BA    3D FF FF                  CMP         AX,0xffff 
05BD    74 56                     JE          L$68 
05BF    08 F2                     OR          DL,DH 
05C1    D0 EE                     SHR         DH,0x01 
05C3    84 F6                     TEST        DH,DH 
05C5    75 F2                     JNE         L$61 
05C7    88 17                     MOV         byte ptr [BX],DL 
05C9    43                        INC         BX 
05CA                          L$62:
05CA    3D 08 00                  CMP         AX,0x0008 
05CD    7C 09                     JL          L$63 
05CF    C6 07 FF                  MOV         byte ptr [BX],0xff 
05D2    43                        INC         BX 
05D3    2D 08 00                  SUB         AX,0x0008 
05D6    EB F2                     JMP         L$62 
05D8                          L$63:
05D8    B6 80                     MOV         DH,0x80 
05DA    8A 17                     MOV         DL,byte ptr [BX] 
05DC    EB DB                     JMP         L$61 
05DE                          L$64:
05DE    F7 D1                     NOT         CX 
05E0    88 CE                     MOV         DH,CL 
05E2                          L$65:
05E2    48                        DEC         AX 
05E3    3D FF FF                  CMP         AX,0xffff 
05E6    74 2D                     JE          L$68 
05E8    20 F2                     AND         DL,DH 
05EA    88 F1                     MOV         CL,DH 
05EC    30 ED                     XOR         CH,CH 
05EE    D1 F9                     SAR         CX,0x01 
05F0    88 CE                     MOV         DH,CL 
05F2    80 CE 80                  OR          DH,0x80 
05F5    FF 46 FE                  INC         word ptr -0x2[BP] 
05F8    F6 46 FE 07               TEST        byte ptr -0x2[BP],0x07 
05FC    75 E4                     JNE         L$65 
05FE    88 17                     MOV         byte ptr [BX],DL 
0600    43                        INC         BX 
0601                          L$66:
0601    3D 08 00                  CMP         AX,0x0008 
0604    7C 09                     JL          L$67 
0606    C6 07 00                  MOV         byte ptr [BX],0x00 
0609    43                        INC         BX 
060A    2D 08 00                  SUB         AX,0x0008 
060D    EB F2                     JMP         L$66 
060F                          L$67:
060F    B6 7F                     MOV         DH,0x7f 
0611    8A 17                     MOV         DL,byte ptr [BX] 
0613    EB CD                     JMP         L$65 
0615                          L$68:
0615    88 17                     MOV         byte ptr [BX],DL 
0617    FF 4E 10                  DEC         word ptr 0x10[BP] 
061A    FF 46 0C                  INC         word ptr 0xc[BP] 
061D    E9 5C FF                  JMP         L$60 
0620                          L$69:
0620    89 EC                     MOV         SP,BP 
0622    5D                        POP         BP 
0623    5F                        POP         DI 
0624    5E                        POP         SI 
0625    CA 0A 00                  RETF        0x000a 

Routine Size: 324 bytes,    Routine Base: Surf1bpp_TEXT + 04E4

0628                          void far DrawSurface_1BPP::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type ):
0628    56                        PUSH        SI 
0629    57                        PUSH        DI 
062A    55                        PUSH        BP 
062B    89 E5                     MOV         BP,SP 
062D    83 EC 2A                  SUB         SP,0x002a 
0630    89 C6                     MOV         SI,AX 
0632    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
0635    8E D9                     MOV         DS,CX 
0637    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
063A    01 46 12                  ADD         word ptr 0x12[BP],AX 
063D    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
0640    01 46 14                  ADD         word ptr 0x14[BP],AX 
0643    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
0646    89 46 DA                  MOV         word ptr -0x26[BP],AX 
0649    C4 7E 0A                  LES         DI,dword ptr 0xa[BP] 
064C    26 8A 85 60 04            MOV         AL,byte ptr ES:0x460[DI] 
0651    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0654    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
0657    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
065A    7D 4D                     JGE         L$72 
065C    8B 46 14                  MOV         AX,word ptr 0x14[BP] 
065F    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0662    7D 45                     JGE         L$72 
0664    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0667    30 E4                     XOR         AH,AH 
0669    03 46 14                  ADD         AX,word ptr 0x14[BP] 
066C    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
066F    7E 09                     JLE         L$70 
0671    8A 47 0A                  MOV         AL,byte ptr 0xa[BX] 
0674    2A 46 14                  SUB         AL,byte ptr 0x14[BP] 
0677    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
067A                          L$70:
067A    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
067D    30 E4                     XOR         AH,AH 
067F    03 46 14                  ADD         AX,word ptr 0x14[BP] 
0682    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0685    7C 22                     JL          L$72 
0687    30 ED                     XOR         CH,CH 
0689    8B 46 14                  MOV         AX,word ptr 0x14[BP] 
068C    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
068F    7D 0D                     JGE         L$71 
0691    8A 47 06                  MOV         AL,byte ptr 0x6[BX] 
0694    2A 46 14                  SUB         AL,byte ptr 0x14[BP] 
0697    88 C5                     MOV         CH,AL 
0699    30 E4                     XOR         AH,AH 
069B    01 46 14                  ADD         word ptr 0x14[BP],AX 
069E                          L$71:
069E    F6 46 18 01               TEST        byte ptr 0x18[BP],0x01 
06A2    74 08                     JE          L$73 
06A4    B8 01 00                  MOV         AX,0x0001 
06A7    EB 05                     JMP         L$74 
06A9                          L$72:
06A9    E9 7D 03                  JMP         L$106 
06AC                          L$73:
06AC    31 C0                     XOR         AX,AX 
06AE                          L$74:
06AE    88 46 FA                  MOV         byte ptr -0x6[BP],AL 
06B1    8A 46 16                  MOV         AL,byte ptr 0x16[BP] 
06B4    88 46 EE                  MOV         byte ptr -0x12[BP],AL 
06B7    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
06BB    D0 E8                     SHR         AL,0x01 
06BD    D0 E8                     SHR         AL,0x01 
06BF    24 01                     AND         AL,0x01 
06C1    74 0F                     JE          L$77 
06C3    80 7E 16 00               CMP         byte ptr 0x16[BP],0x00 
06C7    75 04                     JNE         L$75 
06C9    B0 01                     MOV         AL,0x01 
06CB    EB 02                     JMP         L$76 
06CD                          L$75:
06CD    30 C0                     XOR         AL,AL 
06CF                          L$76:
06CF    88 46 16                  MOV         byte ptr 0x16[BP],AL 
06D2                          L$77:
06D2    C4 7E 0E                  LES         DI,dword ptr 0xe[BP] 
06D5    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
06D8    84 C0                     TEST        AL,AL 
06DA    75 03                     JNE         L$78 
06DC    E9 00 03                  JMP         L$105 
06DF                          L$78:
06DF    FF 46 0E                  INC         word ptr 0xe[BP] 
06E2    3C 20                     CMP         AL,0x20 
06E4    72 EC                     JB          L$77 
06E6    30 E4                     XOR         AH,AH 
06E8    2D 20 00                  SUB         AX,0x0020 
06EB    BA 05 00                  MOV         DX,0x0005 
06EE    F7 EA                     IMUL        DX 
06F0    C4 7E 0A                  LES         DI,dword ptr 0xa[BP] 
06F3    01 C7                     ADD         DI,AX 
06F5    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
06F8    88 46 F8                  MOV         byte ptr -0x8[BP],AL 
06FB    26 8A 45 01               MOV         AL,byte ptr ES:0x1[DI] 
06FF    26 8A 65 02               MOV         AH,byte ptr ES:0x2[DI] 
0703    88 66 F4                  MOV         byte ptr -0xc[BP],AH 
0706    8A 66 F8                  MOV         AH,byte ptr -0x8[BP] 
0709    88 66 DE                  MOV         byte ptr -0x22[BP],AH 
070C    C6 46 DF 00               MOV         byte ptr -0x21[BP],0x00 
0710    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
0713    83 C2 07                  ADD         DX,0x0007 
0716    B1 03                     MOV         CL,0x03 
0718    D3 FA                     SAR         DX,CL 
071A    88 56 F2                  MOV         byte ptr -0xe[BP],DL 
071D    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
0720    81 C2 61 04               ADD         DX,0x0461 
0724    8C 46 E0                  MOV         word ptr -0x20[BP],ES 
0727    26 03 55 03               ADD         DX,word ptr ES:0x3[DI] 
072B    89 56 D8                  MOV         word ptr -0x28[BP],DX 
072E    8B 56 14                  MOV         DX,word ptr 0x14[BP] 
0731    89 56 E2                  MOV         word ptr -0x1e[BP],DX 
0734    8A 56 FE                  MOV         DL,byte ptr -0x2[BP] 
0737    30 F6                     XOR         DH,DH 
0739    8A 66 F4                  MOV         AH,byte ptr -0xc[BP] 
073C    88 66 DE                  MOV         byte ptr -0x22[BP],AH 
073F    88 76 DF                  MOV         byte ptr -0x21[BP],DH 
0742    4A                        DEC         DX 
0743    3B 56 DE                  CMP         DX,word ptr -0x22[BP] 
0746    7D 08                     JGE         L$79 
0748    8A 66 FE                  MOV         AH,byte ptr -0x2[BP] 
074B    FE CC                     DEC         AH 
074D    88 66 F4                  MOV         byte ptr -0xc[BP],AH 
0750                          L$79:
0750    38 C5                     CMP         CH,AL 
0752    73 15                     JAE         L$80 
0754    88 46 DE                  MOV         byte ptr -0x22[BP],AL 
0757    C6 46 DF 00               MOV         byte ptr -0x21[BP],0x00 
075B    88 EA                     MOV         DL,CH 
075D    30 F6                     XOR         DH,DH 
075F    8B 7E DE                  MOV         DI,word ptr -0x22[BP] 
0762    29 D7                     SUB         DI,DX 
0764    01 7E E2                  ADD         word ptr -0x1e[BP],DI 
0767    EB 18                     JMP         L$81 
0769                          L$80:
0769    76 16                     JBE         L$81 
076B    88 EA                     MOV         DL,CH 
076D    30 F6                     XOR         DH,DH 
076F    30 E4                     XOR         AH,AH 
0771    29 C2                     SUB         DX,AX 
0773    89 D0                     MOV         AX,DX 
0775    8A 56 F2                  MOV         DL,byte ptr -0xe[BP] 
0778    30 F6                     XOR         DH,DH 
077A    F7 EA                     IMUL        DX 
077C    01 46 D8                  ADD         word ptr -0x28[BP],AX 
077F    88 E8                     MOV         AL,CH 
0781                          L$81:
0781    80 7E F8 00               CMP         byte ptr -0x8[BP],0x00 
0785    75 03                     JNE         L$82 
0787    E9 48 FF                  JMP         L$77 
078A                          L$82:
078A    8A 66 FA                  MOV         AH,byte ptr -0x6[BP] 
078D    00 66 F8                  ADD         byte ptr -0x8[BP],AH 
0790    8A 56 F8                  MOV         DL,byte ptr -0x8[BP] 
0793    30 F6                     XOR         DH,DH 
0795    03 56 12                  ADD         DX,word ptr 0x12[BP] 
0798    3B 57 08                  CMP         DX,word ptr 0x8[BX] 
079B    7F 46                     JG          L$83 
079D    8B 56 E2                  MOV         DX,word ptr -0x1e[BP] 
07A0    D1 E2                     SHL         DX,0x01 
07A2    D1 E2                     SHL         DX,0x01 
07A4    89 56 D6                  MOV         word ptr -0x2a[BP],DX 
07A7    8E 46 E6                  MOV         ES,word ptr -0x1a[BP] 
07AA    26 C4 14                  LES         DX,dword ptr ES:[SI] 
07AD    8B 7E D6                  MOV         DI,word ptr -0x2a[BP] 
07B0    01 D7                     ADD         DI,DX 
07B2    B1 03                     MOV         CL,0x03 
07B4    8B 56 12                  MOV         DX,word ptr 0x12[BP] 
07B7    D3 FA                     SAR         DX,CL 
07B9    89 56 DE                  MOV         word ptr -0x22[BP],DX 
07BC    26 8B 15                  MOV         DX,word ptr ES:[DI] 
07BF    89 56 D6                  MOV         word ptr -0x2a[BP],DX 
07C2    26 8B 55 02               MOV         DX,word ptr ES:0x2[DI] 
07C6    89 56 E4                  MOV         word ptr -0x1c[BP],DX 
07C9    8B 56 D6                  MOV         DX,word ptr -0x2a[BP] 
07CC    03 56 DE                  ADD         DX,word ptr -0x22[BP] 
07CF    89 56 DC                  MOV         word ptr -0x24[BP],DX 
07D2    83 7E 12 00               CMP         word ptr 0x12[BP],0x0000 
07D6    7C 0E                     JL          L$84 
07D8    80 7E 16 00               CMP         byte ptr 0x16[BP],0x00 
07DC    75 0B                     JNE         L$85 
07DE    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
07E1    EB 3A                     JMP         L$87 
07E3                          L$83:
07E3    E9 F9 01                  JMP         L$105 
07E6                          L$84:
07E6    E9 EB 01                  JMP         L$104 
07E9                          L$85:
07E9    E9 F5 00                  JMP         L$94 
07EC                          L$86:
07EC    FF 46 E2                  INC         word ptr -0x1e[BP] 
07EF    8B 56 E2                  MOV         DX,word ptr -0x1e[BP] 
07F2    D1 E2                     SHL         DX,0x01 
07F4    D1 E2                     SHL         DX,0x01 
07F6    8E 46 E6                  MOV         ES,word ptr -0x1a[BP] 
07F9    26 C4 3C                  LES         DI,dword ptr ES:[SI] 
07FC    01 D7                     ADD         DI,DX 
07FE    B1 03                     MOV         CL,0x03 
0800    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
0803    D3 F8                     SAR         AX,CL 
0805    26 8B 15                  MOV         DX,word ptr ES:[DI] 
0808    89 56 DE                  MOV         word ptr -0x22[BP],DX 
080B    26 8B 55 02               MOV         DX,word ptr ES:0x2[DI] 
080F    89 56 E4                  MOV         word ptr -0x1c[BP],DX 
0812    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
0815    01 C2                     ADD         DX,AX 
0817    89 56 DC                  MOV         word ptr -0x24[BP],DX 
081A    FE 46 FC                  INC         byte ptr -0x4[BP] 
081D                          L$87:
081D    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
0820    3A 46 F4                  CMP         AL,byte ptr -0xc[BP] 
0823    77 C1                     JA          L$84 
0825    8A 66 12                  MOV         AH,byte ptr 0x12[BP] 
0828    80 E4 07                  AND         AH,0x07 
082B    F6 46 18 02               TEST        byte ptr 0x18[BP],0x02 
082F    74 1A                     JE          L$88 
0831    C4 7E 0A                  LES         DI,dword ptr 0xa[BP] 
0834    26 8A 95 60 04            MOV         DL,byte ptr ES:0x460[DI] 
0839    30 F6                     XOR         DH,DH 
083B    D1 FA                     SAR         DX,0x01 
083D    89 56 D6                  MOV         word ptr -0x2a[BP],DX 
0840    88 C2                     MOV         DL,AL 
0842    30 F6                     XOR         DH,DH 
0844    3B 56 D6                  CMP         DX,word ptr -0x2a[BP] 
0847    7D 02                     JGE         L$88 
0849    FE C4                     INC         AH 
084B                          L$88:
084B    30 C0                     XOR         AL,AL 
084D    88 46 E8                  MOV         byte ptr -0x18[BP],AL 
0850    88 46 F6                  MOV         byte ptr -0xa[BP],AL 
0853    EB 42                     JMP         L$90 
0855                          L$89:
0855    8A 56 F6                  MOV         DL,byte ptr -0xa[BP] 
0858    30 F6                     XOR         DH,DH 
085A    8E 46 E4                  MOV         ES,word ptr -0x1c[BP] 
085D    8B 7E DC                  MOV         DI,word ptr -0x24[BP] 
0860    01 D7                     ADD         DI,DX 
0862    88 46 D6                  MOV         byte ptr -0x2a[BP],AL 
0865    88 76 D7                  MOV         byte ptr -0x29[BP],DH 
0868    88 E1                     MOV         CL,AH 
086A    8B 56 D6                  MOV         DX,word ptr -0x2a[BP] 
086D    D3 FA                     SAR         DX,CL 
086F    89 56 D6                  MOV         word ptr -0x2a[BP],DX 
0872    F7 56 D6                  NOT         word ptr -0x2a[BP] 
0875    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
0878    88 56 DE                  MOV         byte ptr -0x22[BP],DL 
087B    C6 46 DF 00               MOV         byte ptr -0x21[BP],0x00 
087F    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
0882    23 56 D6                  AND         DX,word ptr -0x2a[BP] 
0885    26 88 15                  MOV         byte ptr ES:[DI],DL 
0888    B1 08                     MOV         CL,0x08 
088A    28 E1                     SUB         CL,AH 
088C    D2 E0                     SHL         AL,CL 
088E    F6 D0                     NOT         AL 
0890    26 20 45 01               AND         byte ptr ES:0x1[DI],AL 
0894    FE 46 F6                  INC         byte ptr -0xa[BP] 
0897                          L$90:
0897    8A 46 F6                  MOV         AL,byte ptr -0xa[BP] 
089A    3A 46 F2                  CMP         AL,byte ptr -0xe[BP] 
089D    72 03                     JB          L$91 
089F    E9 4A FF                  JMP         L$86 
08A2                          L$91:
08A2    8E 46 E0                  MOV         ES,word ptr -0x20[BP] 
08A5    8B 7E D8                  MOV         DI,word ptr -0x28[BP] 
08A8    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
08AB    FF 46 D8                  INC         word ptr -0x28[BP] 
08AE    80 7E FA 00               CMP         byte ptr -0x6[BP],0x00 
08B2    74 A1                     JE          L$89 
08B4    88 C2                     MOV         DL,AL 
08B6    80 E2 01                  AND         DL,0x01 
08B9    80 7E E8 00               CMP         byte ptr -0x18[BP],0x00 
08BD    74 15                     JE          L$93 
08BF    88 56 E8                  MOV         byte ptr -0x18[BP],DL 
08C2    88 C2                     MOV         DL,AL 
08C4    30 F6                     XOR         DH,DH 
08C6    89 D7                     MOV         DI,DX 
08C8    D1 FF                     SAR         DI,0x01 
08CA    81 CF 80 00               OR          DI,0x0080 
08CE                          L$92:
08CE    09 FA                     OR          DX,DI 
08D0    88 D0                     MOV         AL,DL 
08D2    EB 81                     JMP         L$89 
08D4                          L$93:
08D4    88 56 E8                  MOV         byte ptr -0x18[BP],DL 
08D7    88 C2                     MOV         DL,AL 
08D9    30 F6                     XOR         DH,DH 
08DB    89 D7                     MOV         DI,DX 
08DD    D1 FF                     SAR         DI,0x01 
08DF    EB ED                     JMP         L$92 
08E1                          L$94:
08E1    88 46 F0                  MOV         byte ptr -0x10[BP],AL 
08E4    EB 31                     JMP         L$96 
08E6                          L$95:
08E6    FF 46 E2                  INC         word ptr -0x1e[BP] 
08E9    8B 7E E2                  MOV         DI,word ptr -0x1e[BP] 
08EC    D1 E7                     SHL         DI,0x01 
08EE    D1 E7                     SHL         DI,0x01 
08F0    8E 46 E6                  MOV         ES,word ptr -0x1a[BP] 
08F3    26 C4 14                  LES         DX,dword ptr ES:[SI] 
08F6    01 D7                     ADD         DI,DX 
08F8    B1 03                     MOV         CL,0x03 
08FA    8B 56 12                  MOV         DX,word ptr 0x12[BP] 
08FD    D3 FA                     SAR         DX,CL 
08FF    26 8B 05                  MOV         AX,word ptr ES:[DI] 
0902    89 46 DE                  MOV         word ptr -0x22[BP],AX 
0905    26 8B 45 02               MOV         AX,word ptr ES:0x2[DI] 
0909    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
090C    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
090F    01 D0                     ADD         AX,DX 
0911    89 46 DC                  MOV         word ptr -0x24[BP],AX 
0914    FE 46 F0                  INC         byte ptr -0x10[BP] 
0917                          L$96:
0917    8A 46 F0                  MOV         AL,byte ptr -0x10[BP] 
091A    3A 46 F4                  CMP         AL,byte ptr -0xc[BP] 
091D    77 2E                     JA          L$98 
091F    8A 46 12                  MOV         AL,byte ptr 0x12[BP] 
0922    24 07                     AND         AL,0x07 
0924    88 46 EA                  MOV         byte ptr -0x16[BP],AL 
0927    F6 46 18 02               TEST        byte ptr 0x18[BP],0x02 
092B    74 18                     JE          L$97 
092D    C4 7E 0A                  LES         DI,dword ptr 0xa[BP] 
0930    26 8A 85 60 04            MOV         AL,byte ptr ES:0x460[DI] 
0935    30 E4                     XOR         AH,AH 
0937    89 C2                     MOV         DX,AX 
0939    D1 FA                     SAR         DX,0x01 
093B    8A 46 F0                  MOV         AL,byte ptr -0x10[BP] 
093E    39 D0                     CMP         AX,DX 
0940    7D 03                     JGE         L$97 
0942    FE 46 EA                  INC         byte ptr -0x16[BP] 
0945                          L$97:
0945    C6 46 EC 00               MOV         byte ptr -0x14[BP],0x00 
0949    30 E4                     XOR         AH,AH 
094B    EB 40                     JMP         L$100 
094D                          L$98:
094D    E9 84 00                  JMP         L$104 
0950                          L$99:
0950    88 E2                     MOV         DL,AH 
0952    30 F6                     XOR         DH,DH 
0954    8E 46 E4                  MOV         ES,word ptr -0x1c[BP] 
0957    8B 7E DC                  MOV         DI,word ptr -0x24[BP] 
095A    01 D7                     ADD         DI,DX 
095C    88 46 DE                  MOV         byte ptr -0x22[BP],AL 
095F    88 76 DF                  MOV         byte ptr -0x21[BP],DH 
0962    8A 4E EA                  MOV         CL,byte ptr -0x16[BP] 
0965    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
0968    D3 FA                     SAR         DX,CL 
096A    89 56 D6                  MOV         word ptr -0x2a[BP],DX 
096D    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
0970    88 56 DE                  MOV         byte ptr -0x22[BP],DL 
0973    C6 46 DF 00               MOV         byte ptr -0x21[BP],0x00 
0977    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
097A    0B 56 D6                  OR          DX,word ptr -0x2a[BP] 
097D    26 88 15                  MOV         byte ptr ES:[DI],DL 
0980    B1 08                     MOV         CL,0x08 
0982    2A 4E EA                  SUB         CL,byte ptr -0x16[BP] 
0985    D2 E0                     SHL         AL,CL 
0987    26 08 45 01               OR          byte ptr ES:0x1[DI],AL 
098B    FE C4                     INC         AH 
098D                          L$100:
098D    3A 66 F2                  CMP         AH,byte ptr -0xe[BP] 
0990    72 03                     JB          L$101 
0992    E9 51 FF                  JMP         L$95 
0995                          L$101:
0995    8E 46 E0                  MOV         ES,word ptr -0x20[BP] 
0998    8B 7E D8                  MOV         DI,word ptr -0x28[BP] 
099B    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
099E    FF 46 D8                  INC         word ptr -0x28[BP] 
09A1    80 7E FA 00               CMP         byte ptr -0x6[BP],0x00 
09A5    74 A9                     JE          L$99 
09A7    88 C2                     MOV         DL,AL 
09A9    80 E2 01                  AND         DL,0x01 
09AC    80 7E EC 00               CMP         byte ptr -0x14[BP],0x00 
09B0    74 15                     JE          L$103 
09B2    88 56 EC                  MOV         byte ptr -0x14[BP],DL 
09B5    88 C2                     MOV         DL,AL 
09B7    30 F6                     XOR         DH,DH 
09B9    89 D7                     MOV         DI,DX 
09BB    D1 FF                     SAR         DI,0x01 
09BD    81 CF 80 00               OR          DI,0x0080 
09C1                          L$102:
09C1    09 FA                     OR          DX,DI 
09C3    88 D0                     MOV         AL,DL 
09C5    EB 89                     JMP         L$99 
09C7                          L$103:
09C7    88 56 EC                  MOV         byte ptr -0x14[BP],DL 
09CA    88 C2                     MOV         DL,AL 
09CC    30 F6                     XOR         DH,DH 
09CE    89 D7                     MOV         DI,DX 
09D0    D1 FF                     SAR         DI,0x01 
09D2    EB ED                     JMP         L$102 
09D4                          L$104:
09D4    8A 46 F8                  MOV         AL,byte ptr -0x8[BP] 
09D7    30 E4                     XOR         AH,AH 
09D9    01 46 12                  ADD         word ptr 0x12[BP],AX 
09DC    E9 F3 FC                  JMP         L$77 
09DF                          L$105:
09DF    F6 46 18 04               TEST        byte ptr 0x18[BP],0x04 
09E3    74 44                     JE          L$106 
09E5    88 E8                     MOV         AL,CH 
09E7    30 E4                     XOR         AH,AH 
09E9    8B 56 14                  MOV         DX,word ptr 0x14[BP] 
09EC    29 C2                     SUB         DX,AX 
09EE    C4 7E 0A                  LES         DI,dword ptr 0xa[BP] 
09F1    26 8A 85 60 04            MOV         AL,byte ptr ES:0x460[DI] 
09F6    01 D0                     ADD         AX,DX 
09F8    48                        DEC         AX 
09F9    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
09FC    7D 2B                     JGE         L$106 
09FE    8E 46 E6                  MOV         ES,word ptr -0x1a[BP] 
0A01    26 C4 7C 0A               LES         DI,dword ptr ES:0xa[SI] 
0A05    8A 56 EE                  MOV         DL,byte ptr -0x12[BP] 
0A08    30 F6                     XOR         DH,DH 
0A0A    52                        PUSH        DX 
0A0B    8B 56 12                  MOV         DX,word ptr 0x12[BP] 
0A0E    2B 56 DA                  SUB         DX,word ptr -0x26[BP] 
0A11    52                        PUSH        DX 
0A12    2B 47 0E                  SUB         AX,word ptr 0xe[BX] 
0A15    50                        PUSH        AX 
0A16    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
0A19    2B 47 0C                  SUB         AX,word ptr 0xc[BX] 
0A1C    50                        PUSH        AX 
0A1D    8C D9                     MOV         CX,DS 
0A1F    89 F0                     MOV         AX,SI 
0A21    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
0A24    06                        PUSH        ES 
0A25    1F                        POP         DS 
0A26    FF 5D 04                  CALL        dword ptr 0x4[DI] 
0A29                          L$106:
0A29    89 EC                     MOV         SP,BP 
0A2B    5D                        POP         BP 
0A2C    5F                        POP         DI 
0A2D    5E                        POP         SI 
0A2E    CA 10 00                  RETF        0x0010 

Routine Size: 1033 bytes,    Routine Base: Surf1bpp_TEXT + 0628

0A31                          void far DrawSurface_1BPP::BlitImage( DrawContext far &, Image far *, int, int ):
0A31    56                        PUSH        SI 
0A32    57                        PUSH        DI 
0A33    55                        PUSH        BP 
0A34    89 E5                     MOV         BP,SP 
0A36    83 EC 14                  SUB         SP,0x0014 
0A39    50                        PUSH        AX 
0A3A    52                        PUSH        DX 
0A3B    8E D9                     MOV         DS,CX 
0A3D    C4 76 0A                  LES         SI,dword ptr 0xa[BP] 
0A40    83 C6 08                  ADD         SI,0x0008 
0A43    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
0A46    84 C0                     TEST        AL,AL 
0A48    77 03                     JA          L$108 
0A4A                          L$107:
0A4A    E9 C3 F9                  JMP         L$42 
0A4D                          L$108:
0A4D    3C 04                     CMP         AL,0x04 
0A4F    77 F9                     JA          L$107 
0A51    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
0A54    26 80 7C 06 01            CMP         byte ptr ES:0x6[SI],0x01 
0A59    75 EF                     JNE         L$107 
0A5B    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
0A5E    01 46 0E                  ADD         word ptr 0xe[BP],AX 
0A61    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
0A64    01 46 10                  ADD         word ptr 0x10[BP],AX 
0A67    26 8B 04                  MOV         AX,word ptr ES:[SI] 
0A6A    26 8B 54 02               MOV         DX,word ptr ES:0x2[SI] 
0A6E    C7 46 F6 00 00            MOV         word ptr -0xa[BP],0x0000 
0A73    C7 46 F8 00 00            MOV         word ptr -0x8[BP],0x0000 
0A78    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0A7B    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0A7E    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
0A81    3B 57 04                  CMP         DX,word ptr 0x4[BX] 
0A84    7D 14                     JGE         L$109 
0A86    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
0A89    2B 56 0E                  SUB         DX,word ptr 0xe[BP] 
0A8C    89 56 F6                  MOV         word ptr -0xa[BP],DX 
0A8F    29 D0                     SUB         AX,DX 
0A91    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0A94    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0A97    89 46 0E                  MOV         word ptr 0xe[BP],AX 
0A9A                          L$109:
0A9A    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
0A9D    03 46 FA                  ADD         AX,word ptr -0x6[BP] 
0AA0    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
0AA3    7E 09                     JLE         L$110 
0AA5    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
0AA8    2B 46 0E                  SUB         AX,word ptr 0xe[BP] 
0AAB    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0AAE                          L$110:
0AAE    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0AB1    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0AB4    7D 12                     JGE         L$111 
0AB6    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0AB9    2B 46 10                  SUB         AX,word ptr 0x10[BP] 
0ABC    01 46 F8                  ADD         word ptr -0x8[BP],AX 
0ABF    29 46 FC                  SUB         word ptr -0x4[BP],AX 
0AC2    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0AC5    89 46 10                  MOV         word ptr 0x10[BP],AX 
0AC8                          L$111:
0AC8    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0ACB    03 46 FC                  ADD         AX,word ptr -0x4[BP] 
0ACE    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0AD1    7E 09                     JLE         L$112 
0AD3    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
0AD6    2B 46 10                  SUB         AX,word ptr 0x10[BP] 
0AD9    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0ADC                          L$112:
0ADC    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
0AE0    7F 03                     JG          L$114 
0AE2                          L$113:
0AE2    E9 2B F9                  JMP         L$42 
0AE5                          L$114:
0AE5    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
0AE9    7E F7                     JLE         L$113 
0AEB    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0AEF    D0 E8                     SHR         AL,0x01 
0AF1    D0 E8                     SHR         AL,0x01 
0AF3    24 01                     AND         AL,0x01 
0AF5    74 05                     JE          L$115 
0AF7    B8 FF 00                  MOV         AX,0x00ff 
0AFA    EB 02                     JMP         L$116 
0AFC                          L$115:
0AFC    30 E4                     XOR         AH,AH 
0AFE                          L$116:
0AFE    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0B01    C7 46 F4 00 00            MOV         word ptr -0xc[BP],0x0000 
0B06    EB 7A                     JMP         L$118 
0B08                          L$117:
0B08    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0B0B    05 08 00                  ADD         AX,0x0008 
0B0E    BA 88 02                  MOV         DX,0x0288 
0B11    52                        PUSH        DX 
0B12    BB 00 00                  MOV         BX,offset L$176 
0B15    B9 00 00                  MOV         CX,Surf1bpp_DATA2 
0B18    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0B1B    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0B20    89 C1                     MOV         CX,AX 
0B22    8E DA                     MOV         DS,DX 
0B24    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0B27    03 46 F8                  ADD         AX,word ptr -0x8[BP] 
0B2A    BA 07 00                  MOV         DX,0x0007 
0B2D    F7 EA                     IMUL        DX 
0B2F    89 C6                     MOV         SI,AX 
0B31    01 CE                     ADD         SI,CX 
0B33    16                        PUSH        SS 
0B34    07                        POP         ES 
0B35    8D 7E EC                  LEA         DI,-0x14[BP] 
0B38    A5                        MOVSW       
0B39    A5                        MOVSW       
0B3A    A5                        MOVSW       
0B3B    A4                        MOVSB       
0B3C    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0B3F    30 E4                     XOR         AH,AH 
0B41    50                        PUSH        AX 
0B42    FF 76 FA                  PUSH        word ptr -0x6[BP] 
0B45    FF 76 0E                  PUSH        word ptr 0xe[BP] 
0B48    FF 76 F6                  PUSH        word ptr -0xa[BP] 
0B4B    8B 5E 10                  MOV         BX,word ptr 0x10[BP] 
0B4E    03 5E F4                  ADD         BX,word ptr -0xc[BP] 
0B51    D1 E3                     SHL         BX,0x01 
0B53    D1 E3                     SHL         BX,0x01 
0B55    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
0B58    8B 76 EA                  MOV         SI,word ptr -0x16[BP] 
0B5B    C5 04                     LDS         AX,dword ptr [SI] 
0B5D    01 C3                     ADD         BX,AX 
0B5F    8B 37                     MOV         SI,word ptr [BX] 
0B61    8B 7F 02                  MOV         DI,word ptr 0x2[BX] 
0B64    B8 8A 02                  MOV         AX,0x028a 
0B67    50                        PUSH        AX 
0B68    BB 1C 00                  MOV         BX,offset L$177 
0B6B    B9 00 00                  MOV         CX,Surf1bpp_DATA2 
0B6E    8C D2                     MOV         DX,SS 
0B70    8D 46 EC                  LEA         AX,-0x14[BP] 
0B73    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0B78    89 F3                     MOV         BX,SI 
0B7A    89 F9                     MOV         CX,DI 
0B7C    E8 00 00                  CALL        void far BlitMonoBits( char unsigned far *, char unsigned far *, int, int, int, char unsigned ) 
0B7F    FF 46 F4                  INC         word ptr -0xc[BP] 
0B82                          L$118:
0B82    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0B85    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
0B88    7D 03                     JGE         L$119 
0B8A    E9 7B FF                  JMP         L$117 
0B8D                          L$119:
0B8D    E9 80 F8                  JMP         L$42 

Routine Size: 351 bytes,    Routine Base: Surf1bpp_TEXT + 0A31

0B90                          void far DrawSurface_1BPP::InvertRect( DrawContext far &, int, int, int, int ):
0B90    56                        PUSH        SI 
0B91    57                        PUSH        DI 
0B92    55                        PUSH        BP 
0B93    89 E5                     MOV         BP,SP 
0B95    50                        PUSH        AX 
0B96    50                        PUSH        AX 
0B97    89 C6                     MOV         SI,AX 
0B99    8E C2                     MOV         ES,DX 
0B9B    8E D9                     MOV         DS,CX 
0B9D    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0BA0    8B 57 0C                  MOV         DX,word ptr 0xc[BX] 
0BA3    01 56 0A                  ADD         word ptr 0xa[BP],DX 
0BA6    03 47 0E                  ADD         AX,word ptr 0xe[BX] 
0BA9    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
0BAC    3B 57 04                  CMP         DX,word ptr 0x4[BX] 
0BAF    7D 0F                     JGE         L$120 
0BB1    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
0BB4    2B 56 0A                  SUB         DX,word ptr 0xa[BP] 
0BB7    29 56 0E                  SUB         word ptr 0xe[BP],DX 
0BBA    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
0BBD    89 56 0A                  MOV         word ptr 0xa[BP],DX 
0BC0                          L$120:
0BC0    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0BC3    7D 0B                     JGE         L$121 
0BC5    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
0BC8    29 C2                     SUB         DX,AX 
0BCA    29 56 10                  SUB         word ptr 0x10[BP],DX 
0BCD    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0BD0                          L$121:
0BD0    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
0BD3    03 56 0E                  ADD         DX,word ptr 0xe[BP] 
0BD6    3B 57 08                  CMP         DX,word ptr 0x8[BX] 
0BD9    7E 09                     JLE         L$122 
0BDB    8B 57 08                  MOV         DX,word ptr 0x8[BX] 
0BDE    2B 56 0A                  SUB         DX,word ptr 0xa[BP] 
0BE1    89 56 0E                  MOV         word ptr 0xe[BP],DX 
0BE4                          L$122:
0BE4    8B 56 10                  MOV         DX,word ptr 0x10[BP] 
0BE7    01 C2                     ADD         DX,AX 
0BE9    3B 57 0A                  CMP         DX,word ptr 0xa[BX] 
0BEC    7E 08                     JLE         L$123 
0BEE    8B 57 0A                  MOV         DX,word ptr 0xa[BX] 
0BF1    29 C2                     SUB         DX,AX 
0BF3    89 56 10                  MOV         word ptr 0x10[BP],DX 
0BF6                          L$123:
0BF6    83 7E 0E 00               CMP         word ptr 0xe[BP],0x0000 
0BFA    7F 03                     JG          L$125 
0BFC                          L$124:
0BFC    E9 11 F8                  JMP         L$42 
0BFF                          L$125:
0BFF    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
0C03    7E F7                     JLE         L$124 
0C05                          L$126:
0C05    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
0C09    74 F1                     JE          L$124 
0C0B    89 C3                     MOV         BX,AX 
0C0D    D1 E3                     SHL         BX,0x01 
0C0F    D1 E3                     SHL         BX,0x01 
0C11    26 C5 3C                  LDS         DI,dword ptr ES:[SI] 
0C14    01 DF                     ADD         DI,BX 
0C16    C5 1D                     LDS         BX,dword ptr [DI] 
0C18    B1 03                     MOV         CL,0x03 
0C1A    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
0C1D    D3 FA                     SAR         DX,CL 
0C1F    01 D3                     ADD         BX,DX 
0C21    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
0C24    8A 2F                     MOV         CH,byte ptr [BX] 
0C26    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0C29    83 E7 07                  AND         DI,0x0007 
0C2C    89 7E FC                  MOV         word ptr -0x4[BP],DI 
0C2F    8A 4E FC                  MOV         CL,byte ptr -0x4[BP] 
0C32    BF 80 00                  MOV         DI,0x0080 
0C35    D3 FF                     SAR         DI,CL 
0C37    89 7E FC                  MOV         word ptr -0x4[BP],DI 
0C3A    8A 4E FC                  MOV         CL,byte ptr -0x4[BP] 
0C3D    88 4E FE                  MOV         byte ptr -0x2[BP],CL 
0C40                          L$127:
0C40    4A                        DEC         DX 
0C41    83 FA FF                  CMP         DX,0xffff 
0C44    74 25                     JE          L$130 
0C46    32 6E FE                  XOR         CH,byte ptr -0x2[BP] 
0C49    D0 6E FE                  SHR         byte ptr -0x2[BP],0x01 
0C4C    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
0C50    75 EE                     JNE         L$127 
0C52    88 2F                     MOV         byte ptr [BX],CH 
0C54    43                        INC         BX 
0C55                          L$128:
0C55    83 FA 08                  CMP         DX,0x0008 
0C58    7C 09                     JL          L$129 
0C5A    80 37 FF                  XOR         byte ptr [BX],0xff 
0C5D    43                        INC         BX 
0C5E    83 EA 08                  SUB         DX,0x0008 
0C61    EB F2                     JMP         L$128 
0C63                          L$129:
0C63    C6 46 FE 80               MOV         byte ptr -0x2[BP],0x80 
0C67    8A 2F                     MOV         CH,byte ptr [BX] 
0C69    EB D5                     JMP         L$127 
0C6B                          L$130:
0C6B    88 2F                     MOV         byte ptr [BX],CH 
0C6D    FF 4E 10                  DEC         word ptr 0x10[BP] 
0C70    40                        INC         AX 
0C71    EB 92                     JMP         L$126 

Routine Size: 227 bytes,    Routine Base: Surf1bpp_TEXT + 0B90

0C73                          void far DrawSurface_1BPP::VerticalScrollBar( DrawContext far &, int, int, int, int, int ):
0C73    56                        PUSH        SI 
0C74    57                        PUSH        DI 
0C75    55                        PUSH        BP 
0C76    89 E5                     MOV         BP,SP 
0C78    83 EC 18                  SUB         SP,0x0018 
0C7B    89 C6                     MOV         SI,AX 
0C7D    8E DA                     MOV         DS,DX 
0C7F    8E C1                     MOV         ES,CX 
0C81    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
0C84    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0C87    36 8A 0E 00 00            MOV         CL,byte ptr SS:AppConfig far App::config 
0C8C    D0 E9                     SHR         CL,0x01 
0C8E    D0 E9                     SHR         CL,0x01 
0C90    80 E1 01                  AND         CL,0x01 
0C93    74 07                     JE          L$131 
0C95    C7 46 FE FF FF            MOV         word ptr -0x2[BP],0xffff 
0C9A    EB 05                     JMP         L$132 
0C9C                          L$131:
0C9C    C7 46 FE 00 00            MOV         word ptr -0x2[BP],0x0000 
0CA1                          L$132:
0CA1    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
0CA4    81 F1 60 06               XOR         CX,0x0660 
0CA8    89 4E EE                  MOV         word ptr -0x12[BP],CX 
0CAB    8B 7E FE                  MOV         DI,word ptr -0x2[BP] 
0CAE    81 F7 5F FA               XOR         DI,0xfa5f 
0CB2    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
0CB5    81 F1 50 0A               XOR         CX,0x0a50 
0CB9    89 4E F2                  MOV         word ptr -0xe[BP],CX 
0CBC    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
0CBF    81 F1 7F FE               XOR         CX,0xfe7f 
0CC3    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0CC6    26 03 57 0C               ADD         DX,word ptr ES:0xc[BX] 
0CCA    26 03 47 0E               ADD         AX,word ptr ES:0xe[BX] 
0CCE    B1 03                     MOV         CL,0x03 
0CD0    D3 FA                     SAR         DX,CL 
0CD2    8B 5E 12                  MOV         BX,word ptr 0x12[BP] 
0CD5    83 EB 0B                  SUB         BX,0x000b 
0CD8    89 D9                     MOV         CX,BX 
0CDA    D1 F9                     SAR         CX,0x01 
0CDC    89 4E FA                  MOV         word ptr -0x6[BP],CX 
0CDF    29 CB                     SUB         BX,CX 
0CE1    89 5E E8                  MOV         word ptr -0x18[BP],BX 
0CE4    8B 5E 0E                  MOV         BX,word ptr 0xe[BP] 
0CE7    2B 5E 10                  SUB         BX,word ptr 0x10[BP] 
0CEA    2B 5E 12                  SUB         BX,word ptr 0x12[BP] 
0CED    89 5E F4                  MOV         word ptr -0xc[BP],BX 
0CF0                          L$133:
0CF0    FF 4E 10                  DEC         word ptr 0x10[BP] 
0CF3    89 C3                     MOV         BX,AX 
0CF5    43                        INC         BX 
0CF6    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0CF9    89 C3                     MOV         BX,AX 
0CFB    D1 E3                     SHL         BX,0x01 
0CFD    D1 E3                     SHL         BX,0x01 
0CFF    83 7E 10 FF               CMP         word ptr 0x10[BP],0xffff 
0D03    74 1D                     JE          L$134 
0D05    8B 04                     MOV         AX,word ptr [SI] 
0D07    89 46 EA                  MOV         word ptr -0x16[BP],AX 
0D0A    8E 44 02                  MOV         ES,word ptr 0x2[SI] 
0D0D    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0D10    03 5E EA                  ADD         BX,word ptr -0x16[BP] 
0D13    26 C4 0F                  LES         CX,dword ptr ES:[BX] 
0D16    89 CB                     MOV         BX,CX 
0D18    01 D3                     ADD         BX,DX 
0D1A    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0D1D    26 89 0F                  MOV         word ptr ES:[BX],CX 
0D20    EB CE                     JMP         L$133 
0D22                          L$134:
0D22    C4 04                     LES         AX,dword ptr [SI] 
0D24    01 C3                     ADD         BX,AX 
0D26    26 C4 07                  LES         AX,dword ptr ES:[BX] 
0D29    89 C3                     MOV         BX,AX 
0D2B    01 D3                     ADD         BX,DX 
0D2D    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0D30    26 89 07                  MOV         word ptr ES:[BX],AX 
0D33    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0D36    D1 E0                     SHL         AX,0x01 
0D38    D1 E0                     SHL         AX,0x01 
0D3A    89 46 EA                  MOV         word ptr -0x16[BP],AX 
0D3D    C4 1C                     LES         BX,dword ptr [SI] 
0D3F    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0D42    40                        INC         AX 
0D43    03 5E EA                  ADD         BX,word ptr -0x16[BP] 
0D46    26 C4 0F                  LES         CX,dword ptr ES:[BX] 
0D49    89 CB                     MOV         BX,CX 
0D4B    01 D3                     ADD         BX,DX 
0D4D    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
0D50    26 89 0F                  MOV         word ptr ES:[BX],CX 
0D53                          L$135:
0D53    FF 4E FA                  DEC         word ptr -0x6[BP] 
0D56    89 C3                     MOV         BX,AX 
0D58    43                        INC         BX 
0D59    89 5E F6                  MOV         word ptr -0xa[BP],BX 
0D5C    D1 E0                     SHL         AX,0x01 
0D5E    D1 E0                     SHL         AX,0x01 
0D60    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0D63    83 7E FA FF               CMP         word ptr -0x6[BP],0xffff 
0D67    74 14                     JE          L$136 
0D69    C4 1C                     LES         BX,dword ptr [SI] 
0D6B    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0D6E    03 5E F0                  ADD         BX,word ptr -0x10[BP] 
0D71    26 C4 0F                  LES         CX,dword ptr ES:[BX] 
0D74    89 CB                     MOV         BX,CX 
0D76    01 D3                     ADD         BX,DX 
0D78    26 89 3F                  MOV         word ptr ES:[BX],DI 
0D7B    EB D6                     JMP         L$135 
0D7D                          L$136:
0D7D    C4 1C                     LES         BX,dword ptr [SI] 
0D7F    01 C3                     ADD         BX,AX 
0D81    26 C4 0F                  LES         CX,dword ptr ES:[BX] 
0D84    89 CB                     MOV         BX,CX 
0D86    01 D3                     ADD         BX,DX 
0D88    26 89 3F                  MOV         word ptr ES:[BX],DI 
0D8B    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
0D8E    D1 E3                     SHL         BX,0x01 
0D90    D1 E3                     SHL         BX,0x01 
0D92    8B 04                     MOV         AX,word ptr [SI] 
0D94    89 46 EA                  MOV         word ptr -0x16[BP],AX 
0D97    8E 44 02                  MOV         ES,word ptr 0x2[SI] 
0D9A    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0D9D    40                        INC         AX 
0D9E    03 5E EA                  ADD         BX,word ptr -0x16[BP] 
0DA1    26 C4 0F                  LES         CX,dword ptr ES:[BX] 
0DA4    89 CB                     MOV         BX,CX 
0DA6    01 D3                     ADD         BX,DX 
0DA8    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
0DAB    26 89 0F                  MOV         word ptr ES:[BX],CX 
0DAE    89 C3                     MOV         BX,AX 
0DB0    D1 E3                     SHL         BX,0x01 
0DB2    D1 E3                     SHL         BX,0x01 
0DB4    8B 0C                     MOV         CX,word ptr [SI] 
0DB6    8E 44 02                  MOV         ES,word ptr 0x2[SI] 
0DB9    40                        INC         AX 
0DBA    01 CB                     ADD         BX,CX 
0DBC    26 C4 0F                  LES         CX,dword ptr ES:[BX] 
0DBF    89 CB                     MOV         BX,CX 
0DC1    01 D3                     ADD         BX,DX 
0DC3    26 89 3F                  MOV         word ptr ES:[BX],DI 
0DC6    89 C3                     MOV         BX,AX 
0DC8    D1 E3                     SHL         BX,0x01 
0DCA    D1 E3                     SHL         BX,0x01 
0DCC    8B 0C                     MOV         CX,word ptr [SI] 
0DCE    8E 44 02                  MOV         ES,word ptr 0x2[SI] 
0DD1    40                        INC         AX 
0DD2    01 CB                     ADD         BX,CX 
0DD4    26 C4 0F                  LES         CX,dword ptr ES:[BX] 
0DD7    89 CB                     MOV         BX,CX 
0DD9    01 D3                     ADD         BX,DX 
0DDB    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
0DDE    26 89 0F                  MOV         word ptr ES:[BX],CX 
0DE1    89 C3                     MOV         BX,AX 
0DE3    D1 E3                     SHL         BX,0x01 
0DE5    D1 E3                     SHL         BX,0x01 
0DE7    8B 0C                     MOV         CX,word ptr [SI] 
0DE9    8E 44 02                  MOV         ES,word ptr 0x2[SI] 
0DEC    40                        INC         AX 
0DED    01 CB                     ADD         BX,CX 
0DEF    26 C4 0F                  LES         CX,dword ptr ES:[BX] 
0DF2    89 CB                     MOV         BX,CX 
0DF4    01 D3                     ADD         BX,DX 
0DF6    26 89 3F                  MOV         word ptr ES:[BX],DI 
0DF9    89 C3                     MOV         BX,AX 
0DFB    D1 E3                     SHL         BX,0x01 
0DFD    D1 E3                     SHL         BX,0x01 
0DFF    8B 0C                     MOV         CX,word ptr [SI] 
0E01    8E 44 02                  MOV         ES,word ptr 0x2[SI] 
0E04    40                        INC         AX 
0E05    01 CB                     ADD         BX,CX 
0E07    26 C4 0F                  LES         CX,dword ptr ES:[BX] 
0E0A    89 CB                     MOV         BX,CX 
0E0C    01 D3                     ADD         BX,DX 
0E0E    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
0E11    26 89 0F                  MOV         word ptr ES:[BX],CX 
0E14    89 C3                     MOV         BX,AX 
0E16    D1 E3                     SHL         BX,0x01 
0E18    D1 E3                     SHL         BX,0x01 
0E1A    8B 0C                     MOV         CX,word ptr [SI] 
0E1C    8E 44 02                  MOV         ES,word ptr 0x2[SI] 
0E1F    40                        INC         AX 
0E20    01 CB                     ADD         BX,CX 
0E22                          L$137:
0E22    26 C4 0F                  LES         CX,dword ptr ES:[BX] 
0E25    89 CB                     MOV         BX,CX 
0E27    01 D3                     ADD         BX,DX 
0E29    26 89 3F                  MOV         word ptr ES:[BX],DI 
0E2C    FF 4E E8                  DEC         word ptr -0x18[BP] 
0E2F    89 C1                     MOV         CX,AX 
0E31    41                        INC         CX 
0E32    D1 E0                     SHL         AX,0x01 
0E34    D1 E0                     SHL         AX,0x01 
0E36    89 46 EC                  MOV         word ptr -0x14[BP],AX 
0E39    83 7E E8 FF               CMP         word ptr -0x18[BP],0xffff 
0E3D    74 09                     JE          L$138 
0E3F    C4 1C                     LES         BX,dword ptr [SI] 
0E41    89 C8                     MOV         AX,CX 
0E43    03 5E EC                  ADD         BX,word ptr -0x14[BP] 
0E46    EB DA                     JMP         L$137 
0E48                          L$138:
0E48    C4 1C                     LES         BX,dword ptr [SI] 
0E4A    01 C3                     ADD         BX,AX 
0E4C    26 C4 07                  LES         AX,dword ptr ES:[BX] 
0E4F    89 C3                     MOV         BX,AX 
0E51    01 D3                     ADD         BX,DX 
0E53    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
0E56    26 89 07                  MOV         word ptr ES:[BX],AX 
0E59    89 CF                     MOV         DI,CX 
0E5B    D1 E7                     SHL         DI,0x01 
0E5D    D1 E7                     SHL         DI,0x01 
0E5F    C4 1C                     LES         BX,dword ptr [SI] 
0E61    89 C8                     MOV         AX,CX 
0E63    40                        INC         AX 
0E64    01 FB                     ADD         BX,DI 
0E66                          L$139:
0E66    26 C4 0F                  LES         CX,dword ptr ES:[BX] 
0E69    89 CB                     MOV         BX,CX 
0E6B    01 D3                     ADD         BX,DX 
0E6D    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0E70    26 89 0F                  MOV         word ptr ES:[BX],CX 
0E73    FF 4E F4                  DEC         word ptr -0xc[BP] 
0E76    83 7E F4 FF               CMP         word ptr -0xc[BP],0xffff 
0E7A    75 03                     JNE         L$140 
0E7C    E9 A1 F7                  JMP         L$69 
0E7F                          L$140:
0E7F    89 C1                     MOV         CX,AX 
0E81    D1 E1                     SHL         CX,0x01 
0E83    D1 E1                     SHL         CX,0x01 
0E85    C4 1C                     LES         BX,dword ptr [SI] 
0E87    40                        INC         AX 
0E88    01 CB                     ADD         BX,CX 
0E8A    EB DA                     JMP         L$139 

Routine Size: 537 bytes,    Routine Base: Surf1bpp_TEXT + 0C73

0E8C                          void far DrawSurface_1BPP::Clear():
0E8C    53                        PUSH        BX 
0E8D    51                        PUSH        CX 
0E8E    56                        PUSH        SI 
0E8F    57                        PUSH        DI 
0E90    55                        PUSH        BP 
0E91    89 E5                     MOV         BP,SP 
0E93    83 EC 08                  SUB         SP,0x0008 
0E96    89 C6                     MOV         SI,AX 
0E98    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0E9B    B1 03                     MOV         CL,0x03 
0E9D    8E DA                     MOV         DS,DX 
0E9F    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
0EA2    D3 F8                     SAR         AX,CL 
0EA4    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0EA7    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0EAB    D0 E8                     SHR         AL,0x01 
0EAD    D0 E8                     SHR         AL,0x01 
0EAF    24 01                     AND         AL,0x01 
0EB1    74 04                     JE          L$141 
0EB3    31 C0                     XOR         AX,AX 
0EB5    EB 03                     JMP         L$142 
0EB7                          L$141:
0EB7    B8 FF 00                  MOV         AX,0x00ff 
0EBA                          L$142:
0EBA    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0EBD    31 FF                     XOR         DI,DI 
0EBF    EB 25                     JMP         L$144 
0EC1                          L$143:
0EC1    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0EC4    30 E4                     XOR         AH,AH 
0EC6    89 FA                     MOV         DX,DI 
0EC8    D1 E2                     SHL         DX,0x01 
0ECA    D1 E2                     SHL         DX,0x01 
0ECC    C5 1C                     LDS         BX,dword ptr [SI] 
0ECE    01 D3                     ADD         BX,DX 
0ED0    8B 17                     MOV         DX,word ptr [BX] 
0ED2    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0ED5    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0ED8    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
0EDB    89 C3                     MOV         BX,AX 
0EDD    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0EE0    9A 00 00 00 00            CALL        memset_ 
0EE5    47                        INC         DI 
0EE6                          L$144:
0EE6    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0EE9    3B 7C 06                  CMP         DI,word ptr 0x6[SI] 
0EEC    7C D3                     JL          L$143 
0EEE                          L$145:
0EEE    89 EC                     MOV         SP,BP 
0EF0    5D                        POP         BP 
0EF1    5F                        POP         DI 
0EF2    5E                        POP         SI 
0EF3    59                        POP         CX 
0EF4    5B                        POP         BX 
0EF5    CB                        RETF        

Routine Size: 106 bytes,    Routine Base: Surf1bpp_TEXT + 0E8C

0EF6                          void far DrawSurface_1BPP::ScrollScreen( int, int, int, int ):
0EF6    56                        PUSH        SI 
0EF7    57                        PUSH        DI 
0EF8    55                        PUSH        BP 
0EF9    89 E5                     MOV         BP,SP 
0EFB    83 EC 08                  SUB         SP,0x0008 
0EFE    89 C6                     MOV         SI,AX 
0F00    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0F03    89 5E FC                  MOV         word ptr -0x4[BP],BX 
0F06    89 4E FA                  MOV         word ptr -0x6[BP],CX 
0F09    B1 03                     MOV         CL,0x03 
0F0B    D3 7E 0A                  SAR         word ptr 0xa[BP],CL 
0F0E    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0F11    85 C0                     TEST        AX,AX 
0F13    7E 41                     JLE         L$148 
0F15    89 DF                     MOV         DI,BX 
0F17    EB 36                     JMP         L$147 
0F19                          L$146:
0F19    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0F1C    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
0F1F    01 FB                     ADD         BX,DI 
0F21    D1 E3                     SHL         BX,0x01 
0F23    D1 E3                     SHL         BX,0x01 
0F25    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0F28    8B 04                     MOV         AX,word ptr [SI] 
0F2A    8E 5C 02                  MOV         DS,word ptr 0x2[SI] 
0F2D    01 C3                     ADD         BX,AX 
0F2F    8B 0F                     MOV         CX,word ptr [BX] 
0F31    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0F34    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0F37    89 FB                     MOV         BX,DI 
0F39    D1 E3                     SHL         BX,0x01 
0F3B    D1 E3                     SHL         BX,0x01 
0F3D    01 C3                     ADD         BX,AX 
0F3F    8B 07                     MOV         AX,word ptr [BX] 
0F41    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0F44    89 CB                     MOV         BX,CX 
0F46    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
0F49    9A 00 00 00 00            CALL        memcpy_ 
0F4E    47                        INC         DI 
0F4F                          L$147:
0F4F    3B 7E FA                  CMP         DI,word ptr -0x6[BP] 
0F52    7C C5                     JL          L$146 
0F54    EB 3D                     JMP         L$151 
0F56                          L$148:
0F56    7D 3B                     JGE         L$151 
0F58    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
0F5B    EB 30                     JMP         L$150 
0F5D                          L$149:
0F5D    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0F60    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
0F63    01 FB                     ADD         BX,DI 
0F65    D1 E3                     SHL         BX,0x01 
0F67    D1 E3                     SHL         BX,0x01 
0F69    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0F6C    C5 04                     LDS         AX,dword ptr [SI] 
0F6E    01 C3                     ADD         BX,AX 
0F70    8B 0F                     MOV         CX,word ptr [BX] 
0F72    89 4E F8                  MOV         word ptr -0x8[BP],CX 
0F75    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
0F78    89 FB                     MOV         BX,DI 
0F7A    D1 E3                     SHL         BX,0x01 
0F7C    D1 E3                     SHL         BX,0x01 
0F7E    01 C3                     ADD         BX,AX 
0F80    8B 07                     MOV         AX,word ptr [BX] 
0F82    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0F85    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0F88    9A 00 00 00 00            CALL        memcpy_ 
0F8D                          L$150:
0F8D    4F                        DEC         DI 
0F8E    3B 7E FC                  CMP         DI,word ptr -0x4[BP] 
0F91    7D CA                     JGE         L$149 
0F93                          L$151:
0F93    89 EC                     MOV         SP,BP 
0F95    5D                        POP         BP 
0F96    5F                        POP         DI 
0F97    5E                        POP         SI 
0F98    CA 04 00                  RETF        0x0004 

Routine Size: 165 bytes,    Routine Base: Surf1bpp_TEXT + 0EF6

0F9B                          void far DrawSurface_1BPP::DrawCursor( MouseCursorData far *, int, int ):
0F9B    56                        PUSH        SI 
0F9C    57                        PUSH        DI 
0F9D    55                        PUSH        BP 
0F9E    89 E5                     MOV         BP,SP 
0FA0    83 EC 1A                  SUB         SP,0x001a 
0FA3    89 C6                     MOV         SI,AX 
0FA5    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0FA8    89 5E EE                  MOV         word ptr -0x12[BP],BX 
0FAB    89 4E F0                  MOV         word ptr -0x10[BP],CX 
0FAE    8E DA                     MOV         DS,DX 
0FB0    C5 5C 0A                  LDS         BX,dword ptr 0xa[SI] 
0FB3    FF 5F 28                  CALL        dword ptr 0x28[BX] 
0FB6    8E D9                     MOV         DS,CX 
0FB8    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
0FBB    8B 47 40                  MOV         AX,word ptr 0x40[BX] 
0FBE    29 46 0A                  SUB         word ptr 0xa[BP],AX 
0FC1    8B 47 42                  MOV         AX,word ptr 0x42[BX] 
0FC4    29 46 0C                  SUB         word ptr 0xc[BP],AX 
0FC7    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0FCA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0FCD    89 44 3E                  MOV         word ptr 0x3e[SI],AX 
0FD0    85 C0                     TEST        AX,AX 
0FD2    7D 05                     JGE         L$152 
0FD4    C7 44 3E 00 00            MOV         word ptr 0x3e[SI],0x0000 
0FD9                          L$152:
0FD9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0FDC    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
0FDF    2D 18 00                  SUB         AX,0x0018 
0FE2    3B 44 3E                  CMP         AX,word ptr 0x3e[SI] 
0FE5    7D 03                     JGE         L$153 
0FE7    89 44 3E                  MOV         word ptr 0x3e[SI],AX 
0FEA                          L$153:
0FEA    B1 03                     MOV         CL,0x03 
0FEC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0FEF    D3 7C 3E                  SAR         word ptr 0x3e[SI],CL 
0FF2    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0FF5    89 44 40                  MOV         word ptr 0x40[SI],AX 
0FF8    85 C0                     TEST        AX,AX 
0FFA    7D 05                     JGE         L$154 
0FFC    C7 44 40 00 00            MOV         word ptr 0x40[SI],0x0000 
1001                          L$154:
1001    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1004    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
1007    2D 10 00                  SUB         AX,0x0010 
100A    3B 44 40                  CMP         AX,word ptr 0x40[SI] 
100D    7D 03                     JGE         L$155 
100F    89 44 40                  MOV         word ptr 0x40[SI],AX 
1012                          L$155:
1012    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1015    8D 5C 0E                  LEA         BX,0xe[SI] 
1018    31 C0                     XOR         AX,AX 
101A                          L$156:
101A    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
101D    26 8B 4C 40               MOV         CX,word ptr ES:0x40[SI] 
1021    01 C1                     ADD         CX,AX 
1023    D1 E1                     SHL         CX,0x01 
1025    D1 E1                     SHL         CX,0x01 
1027    26 C4 3C                  LES         DI,dword ptr ES:[SI] 
102A    01 CF                     ADD         DI,CX 
102C    26 8B 0D                  MOV         CX,word ptr ES:[DI] 
102F    26 8B 55 02               MOV         DX,word ptr ES:0x2[DI] 
1033    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
1036    26 8B 7C 3E               MOV         DI,word ptr ES:0x3e[SI] 
103A    01 CF                     ADD         DI,CX 
103C    8E C2                     MOV         ES,DX 
103E    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
1041    88 17                     MOV         byte ptr [BX],DL 
1043    47                        INC         DI 
1044    43                        INC         BX 
1045    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
1048    88 17                     MOV         byte ptr [BX],DL 
104A    47                        INC         DI 
104B    43                        INC         BX 
104C    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
104F    88 17                     MOV         byte ptr [BX],DL 
1051    43                        INC         BX 
1052    40                        INC         AX 
1053    3D 10 00                  CMP         AX,0x0010 
1056    7C C2                     JL          L$156 
1058    C7 46 EC 10 00            MOV         word ptr -0x14[BP],0x0010 
105D    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
1060    89 5E FA                  MOV         word ptr -0x6[BP],BX 
1063    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1066    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1069    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
106C    25 07 00                  AND         AX,0x0007 
106F    BA 08 00                  MOV         DX,0x0008 
1072    29 C2                     SUB         DX,AX 
1074    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
1078    7D 07                     JGE         L$157 
107A    C7 46 E6 00 00            MOV         word ptr -0x1a[BP],0x0000 
107F    EB 0A                     JMP         L$158 
1081                          L$157:
1081    B1 03                     MOV         CL,0x03 
1083    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1086    D3 FB                     SAR         BX,CL 
1088    89 5E E6                  MOV         word ptr -0x1a[BP],BX 
108B                          L$158:
108B    FF 4E EC                  DEC         word ptr -0x14[BP] 
108E    83 7E EC FF               CMP         word ptr -0x14[BP],0xffff 
1092    75 03                     JNE         L$160 
1094                          L$159:
1094    E9 FC FE                  JMP         L$151 
1097                          L$160:
1097    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
109A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
109D    3B 5C 06                  CMP         BX,word ptr 0x6[SI] 
10A0    7D F2                     JGE         L$159 
10A2    85 DB                     TEST        BX,BX 
10A4    7D 03                     JGE         L$161 
10A6    E9 4E 02                  JMP         L$169 
10A9                          L$161:
10A9    D1 E3                     SHL         BX,0x01 
10AB    D1 E3                     SHL         BX,0x01 
10AD    C5 0C                     LDS         CX,dword ptr [SI] 
10AF    01 CB                     ADD         BX,CX 
10B1    C5 0F                     LDS         CX,dword ptr [BX] 
10B3    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
10B6    01 CB                     ADD         BX,CX 
10B8    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
10BB    89 7E F2                  MOV         word ptr -0xe[BP],DI 
10BE    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
10C1    89 4E F6                  MOV         word ptr -0xa[BP],CX 
10C4    89 4E FC                  MOV         word ptr -0x4[BP],CX 
10C7    83 C7 20                  ADD         DI,0x0020 
10CA    89 7E F8                  MOV         word ptr -0x8[BP],DI 
10CD    85 C0                     TEST        AX,AX 
10CF    75 03                     JNE         L$162 
10D1    E9 7C 01                  JMP         L$167 
10D4                          L$162:
10D4    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
10D8    7C 5E                     JL          L$163 
10DA    8E C1                     MOV         ES,CX 
10DC    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
10DF    26 8A 4D 01               MOV         CL,byte ptr ES:0x1[DI] 
10E3    88 4E EA                  MOV         byte ptr -0x16[BP],CL 
10E6    C6 46 EB 00               MOV         byte ptr -0x15[BP],0x00 
10EA    88 C1                     MOV         CL,AL 
10EC    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
10EF    D3 FF                     SAR         DI,CL 
10F1    89 7E E8                  MOV         word ptr -0x18[BP],DI 
10F4    88 D1                     MOV         CL,DL 
10F6    BF FF 00                  MOV         DI,0x00ff 
10F9    D3 E7                     SHL         DI,CL 
10FB    89 F9                     MOV         CX,DI 
10FD    8B 7E E8                  MOV         DI,word ptr -0x18[BP] 
1100    09 CF                     OR          DI,CX 
1102    8A 0F                     MOV         CL,byte ptr [BX] 
1104    88 4E EA                  MOV         byte ptr -0x16[BP],CL 
1107    C6 46 EB 00               MOV         byte ptr -0x15[BP],0x00 
110B    8B 4E EA                  MOV         CX,word ptr -0x16[BP] 
110E    21 F9                     AND         CX,DI 
1110    88 0F                     MOV         byte ptr [BX],CL 
1112    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
1115    26 8A 4D 01               MOV         CL,byte ptr ES:0x1[DI] 
1119    88 4E EA                  MOV         byte ptr -0x16[BP],CL 
111C    C6 46 EB 00               MOV         byte ptr -0x15[BP],0x00 
1120    88 C1                     MOV         CL,AL 
1122    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
1125    D3 FF                     SAR         DI,CL 
1127    8A 0F                     MOV         CL,byte ptr [BX] 
1129    88 4E EA                  MOV         byte ptr -0x16[BP],CL 
112C    C6 46 EB 00               MOV         byte ptr -0x15[BP],0x00 
1130    8B 4E EA                  MOV         CX,word ptr -0x16[BP] 
1133    09 F9                     OR          CX,DI 
1135    88 0F                     MOV         byte ptr [BX],CL 
1137    43                        INC         BX 
1138                          L$163:
1138    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
113B    26 8B 4C 04               MOV         CX,word ptr ES:0x4[SI] 
113F    83 E9 08                  SUB         CX,0x0008 
1142    3B 4E 0A                  CMP         CX,word ptr 0xa[BP] 
1145    7F 03                     JG          L$164 
1147    E9 AA 00                  JMP         L$165 
114A                          L$164:
114A    8E 46 F6                  MOV         ES,word ptr -0xa[BP] 
114D    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
1150    26 8A 4D 01               MOV         CL,byte ptr ES:0x1[DI] 
1154    88 4E EA                  MOV         byte ptr -0x16[BP],CL 
1157    C6 46 EB 00               MOV         byte ptr -0x15[BP],0x00 
115B    88 D1                     MOV         CL,DL 
115D    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
1160    D3 E7                     SHL         DI,CL 
1162    89 7E E8                  MOV         word ptr -0x18[BP],DI 
1165    88 C1                     MOV         CL,AL 
1167    BF FF 00                  MOV         DI,0x00ff 
116A    D3 FF                     SAR         DI,CL 
116C    89 F9                     MOV         CX,DI 
116E    8B 7E E8                  MOV         DI,word ptr -0x18[BP] 
1171    09 CF                     OR          DI,CX 
1173    8A 0F                     MOV         CL,byte ptr [BX] 
1175    88 4E EA                  MOV         byte ptr -0x16[BP],CL 
1178    C6 46 EB 00               MOV         byte ptr -0x15[BP],0x00 
117C    8B 4E EA                  MOV         CX,word ptr -0x16[BP] 
117F    21 F9                     AND         CX,DI 
1181    88 0F                     MOV         byte ptr [BX],CL 
1183    B1 08                     MOV         CL,0x08 
1185    28 C1                     SUB         CL,AL 
1187    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
118A    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
118D    26 8A 6D 01               MOV         CH,byte ptr ES:0x1[DI] 
1191    D2 E5                     SHL         CH,CL 
1193    08 2F                     OR          byte ptr [BX],CH 
1195    8E 46 F6                  MOV         ES,word ptr -0xa[BP] 
1198    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
119B    26 8A 0D                  MOV         CL,byte ptr ES:[DI] 
119E    88 4E EA                  MOV         byte ptr -0x16[BP],CL 
11A1    C6 46 EB 00               MOV         byte ptr -0x15[BP],0x00 
11A5    88 C1                     MOV         CL,AL 
11A7    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
11AA    D3 FF                     SAR         DI,CL 
11AC    89 7E E8                  MOV         word ptr -0x18[BP],DI 
11AF    88 D1                     MOV         CL,DL 
11B1    BF FF 00                  MOV         DI,0x00ff 
11B4    D3 E7                     SHL         DI,CL 
11B6    89 F9                     MOV         CX,DI 
11B8    8B 7E E8                  MOV         DI,word ptr -0x18[BP] 
11BB    09 CF                     OR          DI,CX 
11BD    8A 0F                     MOV         CL,byte ptr [BX] 
11BF    88 4E EA                  MOV         byte ptr -0x16[BP],CL 
11C2    C6 46 EB 00               MOV         byte ptr -0x15[BP],0x00 
11C6    8B 4E EA                  MOV         CX,word ptr -0x16[BP] 
11C9    21 F9                     AND         CX,DI 
11CB    88 0F                     MOV         byte ptr [BX],CL 
11CD    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
11D0    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
11D3    26 8A 0D                  MOV         CL,byte ptr ES:[DI] 
11D6    88 4E EA                  MOV         byte ptr -0x16[BP],CL 
11D9    C6 46 EB 00               MOV         byte ptr -0x15[BP],0x00 
11DD    88 C1                     MOV         CL,AL 
11DF    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
11E2    D3 FF                     SAR         DI,CL 
11E4    8A 0F                     MOV         CL,byte ptr [BX] 
11E6    88 4E EA                  MOV         byte ptr -0x16[BP],CL 
11E9    C6 46 EB 00               MOV         byte ptr -0x15[BP],0x00 
11ED    8B 4E EA                  MOV         CX,word ptr -0x16[BP] 
11F0    09 F9                     OR          CX,DI 
11F2    88 0F                     MOV         byte ptr [BX],CL 
11F4                          L$165:
11F4    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
11F7    26 8B 4C 04               MOV         CX,word ptr ES:0x4[SI] 
11FB    83 E9 10                  SUB         CX,0x0010 
11FE    3B 4E 0A                  CMP         CX,word ptr 0xa[BP] 
1201    7E 4A                     JLE         L$166 
1203    8E 46 F6                  MOV         ES,word ptr -0xa[BP] 
1206    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
1209    26 8A 0D                  MOV         CL,byte ptr ES:[DI] 
120C    88 4E EA                  MOV         byte ptr -0x16[BP],CL 
120F    C6 46 EB 00               MOV         byte ptr -0x15[BP],0x00 
1213    88 D1                     MOV         CL,DL 
1215    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
1218    D3 E7                     SHL         DI,CL 
121A    89 7E E8                  MOV         word ptr -0x18[BP],DI 
121D    88 C1                     MOV         CL,AL 
121F    BF FF 00                  MOV         DI,0x00ff 
1222    D3 FF                     SAR         DI,CL 
1224    89 F9                     MOV         CX,DI 
1226    8B 7E E8                  MOV         DI,word ptr -0x18[BP] 
1229    09 CF                     OR          DI,CX 
122B    43                        INC         BX 
122C    8A 0F                     MOV         CL,byte ptr [BX] 
122E    88 4E EA                  MOV         byte ptr -0x16[BP],CL 
1231    C6 46 EB 00               MOV         byte ptr -0x15[BP],0x00 
1235    8B 4E EA                  MOV         CX,word ptr -0x16[BP] 
1238    21 F9                     AND         CX,DI 
123A    88 0F                     MOV         byte ptr [BX],CL 
123C    B1 08                     MOV         CL,0x08 
123E    28 C1                     SUB         CL,AL 
1240    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
1243    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
1246    26 8A 2D                  MOV         CH,byte ptr ES:[DI] 
1249    D2 E5                     SHL         CH,CL 
124B    08 2F                     OR          byte ptr [BX],CH 
124D                          L$166:
124D    E9 A7 00                  JMP         L$169 
1250                          L$167:
1250    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
1254    7C 43                     JL          L$168 
1256    8E C1                     MOV         ES,CX 
1258    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
125B    26 8A 4D 01               MOV         CL,byte ptr ES:0x1[DI] 
125F    88 4E EA                  MOV         byte ptr -0x16[BP],CL 
1262    88 46 EB                  MOV         byte ptr -0x15[BP],AL 
1265    88 C1                     MOV         CL,AL 
1267    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
126A    D3 FF                     SAR         DI,CL 
126C    89 7E E8                  MOV         word ptr -0x18[BP],DI 
126F    8A 0F                     MOV         CL,byte ptr [BX] 
1271    88 4E EA                  MOV         byte ptr -0x16[BP],CL 
1274    88 46 EB                  MOV         byte ptr -0x15[BP],AL 
1277    8B 4E EA                  MOV         CX,word ptr -0x16[BP] 
127A    22 4E E8                  AND         CL,byte ptr -0x18[BP] 
127D    88 0F                     MOV         byte ptr [BX],CL 
127F    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
1282    26 8A 4D 01               MOV         CL,byte ptr ES:0x1[DI] 
1286    88 4E EA                  MOV         byte ptr -0x16[BP],CL 
1289    88 46 EB                  MOV         byte ptr -0x15[BP],AL 
128C    88 C1                     MOV         CL,AL 
128E    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
1291    D3 FF                     SAR         DI,CL 
1293    8A 0F                     MOV         CL,byte ptr [BX] 
1295    09 F9                     OR          CX,DI 
1297    88 0F                     MOV         byte ptr [BX],CL 
1299                          L$168:
1299    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
129C    26 8B 4C 04               MOV         CX,word ptr ES:0x4[SI] 
12A0    83 E9 08                  SUB         CX,0x0008 
12A3    3B 4E 0A                  CMP         CX,word ptr 0xa[BP] 
12A6    7E 4F                     JLE         L$169 
12A8    8E 46 F6                  MOV         ES,word ptr -0xa[BP] 
12AB    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
12AE    26 8A 0D                  MOV         CL,byte ptr ES:[DI] 
12B1    88 4E EA                  MOV         byte ptr -0x16[BP],CL 
12B4    C6 46 EB 00               MOV         byte ptr -0x15[BP],0x00 
12B8    88 C1                     MOV         CL,AL 
12BA    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
12BD    D3 FF                     SAR         DI,CL 
12BF    43                        INC         BX 
12C0    8A 0F                     MOV         CL,byte ptr [BX] 
12C2    88 4E EA                  MOV         byte ptr -0x16[BP],CL 
12C5    C6 46 EB 00               MOV         byte ptr -0x15[BP],0x00 
12C9    8B 4E EA                  MOV         CX,word ptr -0x16[BP] 
12CC    21 F9                     AND         CX,DI 
12CE    88 0F                     MOV         byte ptr [BX],CL 
12D0    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
12D3    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
12D6    26 8A 0D                  MOV         CL,byte ptr ES:[DI] 
12D9    88 4E EA                  MOV         byte ptr -0x16[BP],CL 
12DC    C6 46 EB 00               MOV         byte ptr -0x15[BP],0x00 
12E0    88 C1                     MOV         CL,AL 
12E2    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
12E5    D3 FF                     SAR         DI,CL 
12E7    8A 0F                     MOV         CL,byte ptr [BX] 
12E9    88 4E EA                  MOV         byte ptr -0x16[BP],CL 
12EC    C6 46 EB 00               MOV         byte ptr -0x15[BP],0x00 
12F0    8B 4E EA                  MOV         CX,word ptr -0x16[BP] 
12F3    09 F9                     OR          CX,DI 
12F5    88 0F                     MOV         byte ptr [BX],CL 
12F7                          L$169:
12F7    83 46 FA 02               ADD         word ptr -0x6[BP],0x0002 
12FB    FF 46 0C                  INC         word ptr 0xc[BP] 
12FE    E9 8A FD                  JMP         L$158 

Routine Size: 870 bytes,    Routine Base: Surf1bpp_TEXT + 0F9B

1301                          void far DrawSurface_1BPP::HideCursor():
1301    53                        PUSH        BX 
1302    51                        PUSH        CX 
1303    56                        PUSH        SI 
1304    57                        PUSH        DI 
1305    55                        PUSH        BP 
1306    89 E5                     MOV         BP,SP 
1308    50                        PUSH        AX 
1309    50                        PUSH        AX 
130A    89 C3                     MOV         BX,AX 
130C    8E DA                     MOV         DS,DX 
130E    83 7F 3E 00               CMP         word ptr 0x3e[BX],0x0000 
1312    7D 03                     JGE         L$171 
1314                          L$170:
1314    E9 D7 FB                  JMP         L$145 
1317                          L$171:
1317    89 56 FE                  MOV         word ptr -0x2[BP],DX 
131A    8D 77 0E                  LEA         SI,0xe[BX] 
131D    31 C0                     XOR         AX,AX 
131F                          L$172:
131F    8B 57 40                  MOV         DX,word ptr 0x40[BX] 
1322    01 C2                     ADD         DX,AX 
1324    D1 E2                     SHL         DX,0x01 
1326    D1 E2                     SHL         DX,0x01 
1328    C4 3F                     LES         DI,dword ptr [BX] 
132A    01 D7                     ADD         DI,DX 
132C    26 8B 0D                  MOV         CX,word ptr ES:[DI] 
132F    26 8B 55 02               MOV         DX,word ptr ES:0x2[DI] 
1333    89 56 FC                  MOV         word ptr -0x4[BP],DX 
1336    8B 7F 3E                  MOV         DI,word ptr 0x3e[BX] 
1339    01 CF                     ADD         DI,CX 
133B    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
133E    26 8A 14                  MOV         DL,byte ptr ES:[SI] 
1341    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
1344    26 88 15                  MOV         byte ptr ES:[DI],DL 
1347    46                        INC         SI 
1348    47                        INC         DI 
1349    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
134C    26 8A 14                  MOV         DL,byte ptr ES:[SI] 
134F    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
1352    26 88 15                  MOV         byte ptr ES:[DI],DL 
1355    46                        INC         SI 
1356    47                        INC         DI 
1357    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
135A    26 8A 14                  MOV         DL,byte ptr ES:[SI] 
135D    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
1360    26 88 15                  MOV         byte ptr ES:[DI],DL 
1363    46                        INC         SI 
1364    40                        INC         AX 
1365    3D 10 00                  CMP         AX,0x0010 
1368    7C B5                     JL          L$172 
136A    C7 47 3E FF FF            MOV         word ptr 0x3e[BX],0xffff 
136F    EB A3                     JMP         L$170 

Routine Size: 112 bytes,    Routine Base: Surf1bpp_TEXT + 1301

No disassembly errors

List of external references

SYMBOL
-------
AppConfig far App::config
			0354 047C 0560 06B9 0AED 0C8A 0EA9 
memcpy_			0F4A 0F89 
memset_			0EE1 
void (far * const far __vftbl[])()
			02BC 02C1 
void (far * const far __vftbl[])()
			02C6 02CB 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			0B1C 0B74 
void far * far operator new []( int unsigned )
			02D5 
void far BlitMonoBits( char unsigned far *, char unsigned far *, int, int, int, char unsigned )
			0B7D 
void far BlitMonoBitsSlow( char unsigned far *, char unsigned far *, int, int, int, char unsigned )
			00F3 02A7 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Surf1bpp_DATA1 PARA USE16 00000000 bytes

File contains no line numbers.
Comdat: void far DrawSurface::ScrollScreen( int, int, int, int ) SEGMENT ANY 'Surf1bpp_TEXT' 00000007 bytes
0000                          L$173:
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
Comdat: void far DrawSurface::DrawCursor( MouseCursorData far *, int, int ) SEGMENT ANY 'Surf1bpp_TEXT' 00000007 bytes
0000                          L$174:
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
Comdat: void far DrawSurface::HideCursor() SEGMENT ANY 'Surf1bpp_TEXT' 00000001 bytes
0000                          L$175:
0000                          void far DrawSurface::HideCursor():
0000    CB                        RETF        

Routine Size: 1 bytes,    Routine Base: W?HideCursor$:DrawSurface$f()v + 0000

No disassembly errors

List of external references

SYMBOL
-------

Segment: Surf1bpp_DATA2 BYTE USE16 00000038 bytes
0000                          L$176:
0000    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 72 61 77 5C 53 ..\..\src\Draw\S
0010    75 72 66 31 62 70 70 2E 63 70 70 00             urf1bpp.cpp.
001C                          L$177:
001C    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 72 61 77 5C 53 ..\..\src\Draw\S
002C    75 72 66 31 62 70 70 2E 63 70 70 00             urf1bpp.cpp.

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Surf1bpp_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far DrawSurface::Clear()
0008    00 00 00 00                                     DD	void far DrawSurface::HLine( DrawContext far &, int, int, int, char unsigned )
000C    00 00 00 00                                     DD	void far DrawSurface::VLine( DrawContext far &, int, int, int, char unsigned )
0010    00 00 00 00                                     DD	void far DrawSurface::FillRect( DrawContext far &, int, int, int, int, char unsigned )
0014    00 00 00 00                                     DD	void far DrawSurface::InvertRect( DrawContext far &, int, int, int, int )
0018    00 00 00 00                                     DD	void far DrawSurface::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type )
001C    00 00 00 00                                     DD	void far DrawSurface::BlitImage( DrawContext far &, Image far *, int, int )
0020    00 00 00 00                                     DD	void far DrawSurface::VerticalScrollBar( DrawContext far &, int, int, int, int, int )
0024    00 00 00 00                                     DD	L$173
0028    00 00 00 00                                     DD	L$174
002C    00 00 00 00                                     DD	L$175

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Surf1bpp_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far DrawSurface_1BPP::Clear()
0008    00 00 00 00                                     DD	void far DrawSurface_1BPP::HLine( DrawContext far &, int, int, int, char unsigned )
000C    00 00 00 00                                     DD	void far DrawSurface_1BPP::VLine( DrawContext far &, int, int, int, char unsigned )
0010    00 00 00 00                                     DD	void far DrawSurface_1BPP::FillRect( DrawContext far &, int, int, int, int, char unsigned )
0014    00 00 00 00                                     DD	void far DrawSurface_1BPP::InvertRect( DrawContext far &, int, int, int, int )
0018    00 00 00 00                                     DD	void far DrawSurface_1BPP::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type )
001C    00 00 00 00                                     DD	void far DrawSurface_1BPP::BlitImage( DrawContext far &, Image far *, int, int )
0020    00 00 00 00                                     DD	void far DrawSurface_1BPP::VerticalScrollBar( DrawContext far &, int, int, int, int, int )
0024    00 00 00 00                                     DD	void far DrawSurface_1BPP::ScrollScreen( int, int, int, int )
0028    00 00 00 00                                     DD	void far DrawSurface_1BPP::DrawCursor( MouseCursorData far *, int, int )
002C    00 00 00 00                                     DD	void far DrawSurface_1BPP::HideCursor()

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'Surf1bpp_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$178 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$179 
0018                          L$178:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$180 
0026                          L$179:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$180:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'Surf1bpp_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$181 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$182 
0018                          L$181:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$183 
0026                          L$182:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$183:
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
far DrawSurface_1BPP::DrawSurface_1BPP( int, int )
			Surf1bpp_TEXT		000002AB
void far DrawSurface_1BPP::BlitImage( DrawContext far &, Image far *, int, int )
			Surf1bpp_TEXT		00000A31
void far DrawSurface_1BPP::Clear()
			Surf1bpp_TEXT		00000E8C
void far DrawSurface_1BPP::DrawCursor( MouseCursorData far *, int, int )
			Surf1bpp_TEXT		00000F9B
void far DrawSurface_1BPP::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type )
			Surf1bpp_TEXT		00000628
void far DrawSurface_1BPP::FillRect( DrawContext far &, int, int, int, int, char unsigned )
			Surf1bpp_TEXT		000004E4
void far DrawSurface_1BPP::HideCursor()
			Surf1bpp_TEXT		00001301
void far DrawSurface_1BPP::HLine( DrawContext far &, int, int, int, char unsigned )
			Surf1bpp_TEXT		000002F0
void far DrawSurface_1BPP::InvertRect( DrawContext far &, int, int, int, int )
			Surf1bpp_TEXT		00000B90
void far DrawSurface_1BPP::ScrollScreen( int, int, int, int )
			Surf1bpp_TEXT		00000EF6
void far DrawSurface_1BPP::VerticalScrollBar( DrawContext far &, int, int, int, int, int )
			Surf1bpp_TEXT		00000C73
void far DrawSurface_1BPP::VLine( DrawContext far &, int, int, int, char unsigned )
			Surf1bpp_TEXT		00000418
