Module: F:\DOS\MICROWEB\dev\src\DOS\SurfVESA.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: SurfVESA_TEXT BYTE USE16 00001657 bytes
0000                          far DrawSurface_8BPP_VESA::DrawSurface_8BPP_VESA( int, int ):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    55                        PUSH        BP 
0003    89 E5                     MOV         BP,SP 
0005    50                        PUSH        AX 
0006    50                        PUSH        AX 
0007    89 C6                     MOV         SI,AX 
0009    89 56 FE                  MOV         word ptr -0x2[BP],DX 
000C    8E DA                     MOV         DS,DX 
000E    89 5C 04                  MOV         word ptr 0x4[SI],BX 
0011    89 4C 06                  MOV         word ptr 0x6[SI],CX 
0014    C7 44 0A 04 00            MOV         word ptr 0xa[SI],offset L$196 
0019    C7 44 0C 00 00            MOV         word ptr 0xc[SI],void (far * const far __vftbl[])() 
001E    C7 44 0A 04 00            MOV         word ptr 0xa[SI],offset L$197 
0023    C7 44 0C 00 00            MOV         word ptr 0xc[SI],void (far * const far __vftbl[])() 
0028    C7 04 00 00               MOV         word ptr [SI],0x0000 
002C    C7 44 02 00 00            MOV         word ptr 0x2[SI],0x0000 
0031    C6 44 08 05               MOV         byte ptr 0x8[SI],0x05 
0035    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0038    D1 E0                     SHL         AX,0x01 
003A    D1 E0                     SHL         AX,0x01 
003C    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
0041    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0044    89 44 0E                  MOV         word ptr 0xe[SI],AX 
0047    89 54 10                  MOV         word ptr 0x10[SI],DX 
004A    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
004D    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
0052    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0055    89 44 12                  MOV         word ptr 0x12[SI],AX 
0058    89 54 14                  MOV         word ptr 0x14[SI],DX 
005B    C7 84 16 01 FF FF         MOV         word ptr 0x116[SI],0xffff 
0061    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
0066    31 FF                     XOR         DI,DI 
0068    31 C9                     XOR         CX,CX 
006A    EB 20                     JMP         L$2 
006C                          L$1:
006C    89 CB                     MOV         BX,CX 
006E    D1 E3                     SHL         BX,0x01 
0070    D1 E3                     SHL         BX,0x01 
0072    C5 44 0E                  LDS         AX,dword ptr 0xe[SI] 
0075    01 C3                     ADD         BX,AX 
0077    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
007A    89 07                     MOV         word ptr [BX],AX 
007C    89 7F 02                  MOV         word ptr 0x2[BX],DI 
007F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0082    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
0085    99                        CWD         
0086    01 46 FC                  ADD         word ptr -0x4[BP],AX 
0089    11 D7                     ADC         DI,DX 
008B    41                        INC         CX 
008C                          L$2:
008C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
008F    3B 4C 06                  CMP         CX,word ptr 0x6[SI] 
0092    7C D8                     JL          L$1 
0094    89 F0                     MOV         AX,SI 
0096    8C DA                     MOV         DX,DS 
0098    89 EC                     MOV         SP,BP 
009A    5D                        POP         BP 
009B    5F                        POP         DI 
009C    5E                        POP         SI 
009D    CB                        RETF        

Routine Size: 158 bytes,    Routine Base: SurfVESA_TEXT + 0000

009E                          void far DrawSurface_8BPP_VESA::HLine( DrawContext far &, int, int, int, char unsigned ):
009E    56                        PUSH        SI 
009F    57                        PUSH        DI 
00A0    55                        PUSH        BP 
00A1    89 E5                     MOV         BP,SP 
00A3    83 EC 14                  SUB         SP,0x0014 
00A6    89 C6                     MOV         SI,AX 
00A8    8E C2                     MOV         ES,DX 
00AA    8E D9                     MOV         DS,CX 
00AC    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
00AF    8B 7E 0C                  MOV         DI,word ptr 0xc[BP] 
00B2    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
00B5    03 57 0C                  ADD         DX,word ptr 0xc[BX] 
00B8    03 7F 0E                  ADD         DI,word ptr 0xe[BX] 
00BB    3B 7F 06                  CMP         DI,word ptr 0x6[BX] 
00BE    7D 03                     JGE         L$4 
00C0                          L$3:
00C0    E9 F6 00                  JMP         L$13 
00C3                          L$4:
00C3    3B 7F 0A                  CMP         DI,word ptr 0xa[BX] 
00C6    7D F8                     JGE         L$3 
00C8    3B 57 04                  CMP         DX,word ptr 0x4[BX] 
00CB    7D 0A                     JGE         L$5 
00CD    8B 4F 04                  MOV         CX,word ptr 0x4[BX] 
00D0    29 D1                     SUB         CX,DX 
00D2    29 C8                     SUB         AX,CX 
00D4    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
00D7                          L$5:
00D7    89 D1                     MOV         CX,DX 
00D9    01 C1                     ADD         CX,AX 
00DB    3B 4F 08                  CMP         CX,word ptr 0x8[BX] 
00DE    7C 05                     JL          L$6 
00E0    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
00E3    29 D0                     SUB         AX,DX 
00E5                          L$6:
00E5    85 C0                     TEST        AX,AX 
00E7    7E D7                     JLE         L$3 
00E9    89 FB                     MOV         BX,DI 
00EB    D1 E3                     SHL         BX,0x01 
00ED    D1 E3                     SHL         BX,0x01 
00EF    26 C5 4C 0E               LDS         CX,dword ptr ES:0xe[SI] 
00F3    01 CB                     ADD         BX,CX 
00F5    31 F6                     XOR         SI,SI 
00F7    8B 0F                     MOV         CX,word ptr [BX] 
00F9    01 D1                     ADD         CX,DX 
00FB    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
00FE    11 F2                     ADC         DX,SI 
0100    89 4E EC                  MOV         word ptr -0x14[BP],CX 
0103    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0106    BB 00 00                  MOV         BX,0x0000 
0109    29 C3                     SUB         BX,AX 
010B    39 D9                     CMP         CX,BX 
010D    77 03                     JA          L$7 
010F    E9 78 00                  JMP         L$10 
0112                          L$7:
0112    BB 00 00                  MOV         BX,0x0000 
0115    29 CB                     SUB         BX,CX 
0117    89 5E FC                  MOV         word ptr -0x4[BP],BX 
011A    29 D8                     SUB         AX,BX 
011C    89 46 F4                  MOV         word ptr -0xc[BP],AX 
011F    89 D8                     MOV         AX,BX 
0121    89 5E F2                  MOV         word ptr -0xe[BP],BX 
0124    8A 46 10                  MOV         AL,byte ptr 0x10[BP] 
0127    30 FC                     XOR         AH,BH 
0129    89 46 F6                  MOV         word ptr -0xa[BP],AX 
012C    36 3B 16 00 00            CMP         DX,word ptr SS:short unsigned far CurrentVESABank 
0131    74 0C                     JE          L$8 
0133    36 89 16 00 00            MOV         word ptr SS:short unsigned far CurrentVESABank,DX 
0138    33 DB                     XOR         BX,BX 
013A    B8 05 4F                  MOV         AX,0x4f05 
013D    CD 10                     INT         0x10 
013F                          L$8:
013F    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
0142    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
0145    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
0148    BA 00 A0                  MOV         DX,0xa000 
014B    9A 00 00 00 00            CALL        memset_ 
0150    31 C0                     XOR         AX,AX 
0152    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0155    01 56 EC                  ADD         word ptr -0x14[BP],DX 
0158    11 46 FE                  ADC         word ptr -0x2[BP],AX 
015B    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
015E    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0161    8A 46 10                  MOV         AL,byte ptr 0x10[BP] 
0164    30 E4                     XOR         AH,AH 
0166    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0169    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
016D    3B 46 FE                  CMP         AX,word ptr -0x2[BP] 
0170    74 10                     JE          L$9 
0172    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0175    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0179    89 C2                     MOV         DX,AX 
017B    33 DB                     XOR         BX,BX 
017D    B8 05 4F                  MOV         AX,0x4f05 
0180    CD 10                     INT         0x10 
0182                          L$9:
0182    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
0185    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
0188    EB 24                     JMP         L$12 
018A                          L$10:
018A    89 46 FA                  MOV         word ptr -0x6[BP],AX 
018D    8A 46 10                  MOV         AL,byte ptr 0x10[BP] 
0190    30 E4                     XOR         AH,AH 
0192    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0195    36 3B 16 00 00            CMP         DX,word ptr SS:short unsigned far CurrentVESABank 
019A    74 0C                     JE          L$11 
019C    36 89 16 00 00            MOV         word ptr SS:short unsigned far CurrentVESABank,DX 
01A1    33 DB                     XOR         BX,BX 
01A3    B8 05 4F                  MOV         AX,0x4f05 
01A6    CD 10                     INT         0x10 
01A8                          L$11:
01A8    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
01AB    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
01AE                          L$12:
01AE    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
01B1    BA 00 A0                  MOV         DX,0xa000 
01B4    9A 00 00 00 00            CALL        memset_ 
01B9                          L$13:
01B9    89 EC                     MOV         SP,BP 
01BB    5D                        POP         BP 
01BC    5F                        POP         DI 
01BD    5E                        POP         SI 
01BE    CA 08 00                  RETF        0x0008 

Routine Size: 291 bytes,    Routine Base: SurfVESA_TEXT + 009E

01C1                          void far DrawSurface_8BPP_VESA::VLine( DrawContext far &, int, int, int, char unsigned ):
01C1    56                        PUSH        SI 
01C2    57                        PUSH        DI 
01C3    55                        PUSH        BP 
01C4    89 E5                     MOV         BP,SP 
01C6    50                        PUSH        AX 
01C7    50                        PUSH        AX 
01C8    50                        PUSH        AX 
01C9    52                        PUSH        DX 
01CA    8E D9                     MOV         DS,CX 
01CC    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
01CF    01 46 0A                  ADD         word ptr 0xa[BP],AX 
01D2    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
01D5    01 46 0C                  ADD         word ptr 0xc[BP],AX 
01D8    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
01DB    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
01DE    7D D9                     JGE         L$13 
01E0    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
01E3    7C D4                     JL          L$13 
01E5    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
01E8    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
01EB    7D 0F                     JGE         L$14 
01ED    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
01F0    2B 46 0C                  SUB         AX,word ptr 0xc[BP] 
01F3    29 46 0E                  SUB         word ptr 0xe[BP],AX 
01F6    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
01F9    89 46 0C                  MOV         word ptr 0xc[BP],AX 
01FC                          L$14:
01FC    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
01FF    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0202    7D B5                     JGE         L$13 
0204    03 46 0E                  ADD         AX,word ptr 0xe[BP] 
0207    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
020A    7E 09                     JLE         L$15 
020C    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
020F    2B 46 0C                  SUB         AX,word ptr 0xc[BP] 
0212    89 46 0E                  MOV         word ptr 0xe[BP],AX 
0215                          L$15:
0215    83 7E 0E 00               CMP         word ptr 0xe[BP],0x0000 
0219    7E 9E                     JLE         L$13 
021B                          L$16:
021B    FF 4E 0E                  DEC         word ptr 0xe[BP] 
021E    83 7E 0E FF               CMP         word ptr 0xe[BP],0xffff 
0222    74 95                     JE          L$13 
0224    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
0227    D1 E3                     SHL         BX,0x01 
0229    D1 E3                     SHL         BX,0x01 
022B    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
022E    8B 76 FA                  MOV         SI,word ptr -0x6[BP] 
0231    C5 54 0E                  LDS         DX,dword ptr 0xe[SI] 
0234    01 D3                     ADD         BX,DX 
0236    31 D2                     XOR         DX,DX 
0238    8B 07                     MOV         AX,word ptr [BX] 
023A    03 46 0A                  ADD         AX,word ptr 0xa[BP] 
023D    13 57 02                  ADC         DX,word ptr 0x2[BX] 
0240    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0243    8A 46 10                  MOV         AL,byte ptr 0x10[BP] 
0246    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0249    36 3B 16 00 00            CMP         DX,word ptr SS:short unsigned far CurrentVESABank 
024E    74 0C                     JE          L$17 
0250    36 89 16 00 00            MOV         word ptr SS:short unsigned far CurrentVESABank,DX 
0255    33 DB                     XOR         BX,BX 
0257    B8 05 4F                  MOV         AX,0x4f05 
025A    CD 10                     INT         0x10 
025C                          L$17:
025C    B8 00 A0                  MOV         AX,0xa000 
025F    8E D8                     MOV         DS,AX 
0261    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0264    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0267    88 07                     MOV         byte ptr [BX],AL 
0269    FF 46 0C                  INC         word ptr 0xc[BP] 
026C    EB AD                     JMP         L$16 

Routine Size: 173 bytes,    Routine Base: SurfVESA_TEXT + 01C1

026E                          void far DrawSurface_8BPP_VESA::FillRect( DrawContext far &, int, int, int, int, char unsigned ):
026E    56                        PUSH        SI 
026F    57                        PUSH        DI 
0270    55                        PUSH        BP 
0271    89 E5                     MOV         BP,SP 
0273    83 EC 16                  SUB         SP,0x0016 
0276    50                        PUSH        AX 
0277    52                        PUSH        DX 
0278    8E D9                     MOV         DS,CX 
027A    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
027D    01 46 0A                  ADD         word ptr 0xa[BP],AX 
0280    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
0283    01 46 0C                  ADD         word ptr 0xc[BP],AX 
0286    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0289    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
028C    7D 0F                     JGE         L$18 
028E    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0291    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
0294    29 46 0E                  SUB         word ptr 0xe[BP],AX 
0297    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
029A    89 46 0A                  MOV         word ptr 0xa[BP],AX 
029D                          L$18:
029D    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
02A0    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
02A3    7D 0F                     JGE         L$19 
02A5    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
02A8    2B 46 0C                  SUB         AX,word ptr 0xc[BP] 
02AB    29 46 10                  SUB         word ptr 0x10[BP],AX 
02AE    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
02B1    89 46 0C                  MOV         word ptr 0xc[BP],AX 
02B4                          L$19:
02B4    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
02B7    03 46 0E                  ADD         AX,word ptr 0xe[BP] 
02BA    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
02BD    7E 09                     JLE         L$20 
02BF    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
02C2    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
02C5    89 46 0E                  MOV         word ptr 0xe[BP],AX 
02C8                          L$20:
02C8    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
02CB    03 46 10                  ADD         AX,word ptr 0x10[BP] 
02CE    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
02D1    7E 09                     JLE         L$21 
02D3    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
02D6    2B 46 0C                  SUB         AX,word ptr 0xc[BP] 
02D9    89 46 10                  MOV         word ptr 0x10[BP],AX 
02DC                          L$21:
02DC    83 7E 0E 00               CMP         word ptr 0xe[BP],0x0000 
02E0    7F 03                     JG          L$23 
02E2                          L$22:
02E2    E9 FB 00                  JMP         L$31 
02E5                          L$23:
02E5    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
02E9    7E F7                     JLE         L$22 
02EB    B8 00 00                  MOV         AX,0x0000 
02EE    2B 46 0E                  SUB         AX,word ptr 0xe[BP] 
02F1    89 46 F0                  MOV         word ptr -0x10[BP],AX 
02F4                          L$24:
02F4    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
02F8    74 E8                     JE          L$22 
02FA    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
02FD    D1 E0                     SHL         AX,0x01 
02FF    D1 E0                     SHL         AX,0x01 
0301    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
0304    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
0307    8B 5F 0E                  MOV         BX,word ptr 0xe[BX] 
030A    8B 76 E8                  MOV         SI,word ptr -0x18[BP] 
030D    8E 5C 10                  MOV         DS,word ptr 0x10[SI] 
0310    01 C3                     ADD         BX,AX 
0312    31 D2                     XOR         DX,DX 
0314    8B 07                     MOV         AX,word ptr [BX] 
0316    03 46 0A                  ADD         AX,word ptr 0xa[BP] 
0319    13 57 02                  ADC         DX,word ptr 0x2[BX] 
031C    89 46 FC                  MOV         word ptr -0x4[BP],AX 
031F    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0322    3B 46 F0                  CMP         AX,word ptr -0x10[BP] 
0325    77 03                     JA          L$25 
0327    E9 7B 00                  JMP         L$28 
032A                          L$25:
032A    BB 00 00                  MOV         BX,0x0000 
032D    29 C3                     SUB         BX,AX 
032F    89 5E FA                  MOV         word ptr -0x6[BP],BX 
0332    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
0335    29 D8                     SUB         AX,BX 
0337    89 46 EC                  MOV         word ptr -0x14[BP],AX 
033A    89 D8                     MOV         AX,BX 
033C    89 5E EE                  MOV         word ptr -0x12[BP],BX 
033F    8A 46 12                  MOV         AL,byte ptr 0x12[BP] 
0342    30 FC                     XOR         AH,BH 
0344    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0347    36 3B 16 00 00            CMP         DX,word ptr SS:short unsigned far CurrentVESABank 
034C    74 0C                     JE          L$26 
034E    36 89 16 00 00            MOV         word ptr SS:short unsigned far CurrentVESABank,DX 
0353    33 DB                     XOR         BX,BX 
0355    B8 05 4F                  MOV         AX,0x4f05 
0358    CD 10                     INT         0x10 
035A                          L$26:
035A    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
035D    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0360    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0363    BA 00 A0                  MOV         DX,0xa000 
0366    9A 00 00 00 00            CALL        memset_ 
036B    31 C0                     XOR         AX,AX 
036D    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0370    01 56 FC                  ADD         word ptr -0x4[BP],DX 
0373    11 46 FE                  ADC         word ptr -0x2[BP],AX 
0376    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
0379    89 46 F2                  MOV         word ptr -0xe[BP],AX 
037C    8A 46 12                  MOV         AL,byte ptr 0x12[BP] 
037F    30 E4                     XOR         AH,AH 
0381    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0384    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
0388    3B 46 FE                  CMP         AX,word ptr -0x2[BP] 
038B    74 10                     JE          L$27 
038D    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0390    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0394    89 C2                     MOV         DX,AX 
0396    33 DB                     XOR         BX,BX 
0398    B8 05 4F                  MOV         AX,0x4f05 
039B    CD 10                     INT         0x10 
039D                          L$27:
039D    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
03A0    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
03A3    EB 27                     JMP         L$30 
03A5                          L$28:
03A5    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
03A8    89 46 F6                  MOV         word ptr -0xa[BP],AX 
03AB    8A 46 12                  MOV         AL,byte ptr 0x12[BP] 
03AE    30 E4                     XOR         AH,AH 
03B0    89 46 EA                  MOV         word ptr -0x16[BP],AX 
03B3    36 3B 16 00 00            CMP         DX,word ptr SS:short unsigned far CurrentVESABank 
03B8    74 0C                     JE          L$29 
03BA    36 89 16 00 00            MOV         word ptr SS:short unsigned far CurrentVESABank,DX 
03BF    33 DB                     XOR         BX,BX 
03C1    B8 05 4F                  MOV         AX,0x4f05 
03C4    CD 10                     INT         0x10 
03C6                          L$29:
03C6    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
03C9    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
03CC                          L$30:
03CC    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
03CF    BA 00 A0                  MOV         DX,0xa000 
03D2    9A 00 00 00 00            CALL        memset_ 
03D7    FF 4E 10                  DEC         word ptr 0x10[BP] 
03DA    FF 46 0C                  INC         word ptr 0xc[BP] 
03DD    E9 14 FF                  JMP         L$24 
03E0                          L$31:
03E0    89 EC                     MOV         SP,BP 
03E2    5D                        POP         BP 
03E3    5F                        POP         DI 
03E4    5E                        POP         SI 
03E5    CA 0A 00                  RETF        0x000a 

Routine Size: 378 bytes,    Routine Base: SurfVESA_TEXT + 026E

03E8                          void far DrawSurface_8BPP_VESA::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type ):
03E8    56                        PUSH        SI 
03E9    57                        PUSH        DI 
03EA    55                        PUSH        BP 
03EB    89 E5                     MOV         BP,SP 
03ED    83 EC 24                  SUB         SP,0x0024 
03F0    50                        PUSH        AX 
03F1    52                        PUSH        DX 
03F2    53                        PUSH        BX 
03F3    51                        PUSH        CX 
03F4    8E D9                     MOV         DS,CX 
03F6    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
03F9    01 46 12                  ADD         word ptr 0x12[BP],AX 
03FC    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
03FF    01 46 14                  ADD         word ptr 0x14[BP],AX 
0402    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
0405    89 46 DE                  MOV         word ptr -0x22[BP],AX 
0408    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
040B    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
040F    88 46 F2                  MOV         byte ptr -0xe[BP],AL 
0412    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
0415    8E D9                     MOV         DS,CX 
0417    8B 5E D6                  MOV         BX,word ptr -0x2a[BP] 
041A    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
041D    7D 5A                     JGE         L$34 
041F    8B 46 14                  MOV         AX,word ptr 0x14[BP] 
0422    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0425    7D 52                     JGE         L$34 
0427    8A 5E F2                  MOV         BL,byte ptr -0xe[BP] 
042A    30 FF                     XOR         BH,BH 
042C    01 C3                     ADD         BX,AX 
042E    8B 76 D6                  MOV         SI,word ptr -0x2a[BP] 
0431    3B 5C 0A                  CMP         BX,word ptr 0xa[SI] 
0434    7E 0B                     JLE         L$32 
0436    89 F3                     MOV         BX,SI 
0438    8A 47 0A                  MOV         AL,byte ptr 0xa[BX] 
043B    2A 46 14                  SUB         AL,byte ptr 0x14[BP] 
043E    88 46 F2                  MOV         byte ptr -0xe[BP],AL 
0441                          L$32:
0441    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
0444    30 E4                     XOR         AH,AH 
0446    03 46 14                  ADD         AX,word ptr 0x14[BP] 
0449    8E 5E D4                  MOV         DS,word ptr -0x2c[BP] 
044C    8B 5E D6                  MOV         BX,word ptr -0x2a[BP] 
044F    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0452    7C 25                     JL          L$34 
0454    C6 46 F6 00               MOV         byte ptr -0xa[BP],0x00 
0458    8B 46 14                  MOV         AX,word ptr 0x14[BP] 
045B    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
045E    7D 0E                     JGE         L$33 
0460    8A 47 06                  MOV         AL,byte ptr 0x6[BX] 
0463    2A 46 14                  SUB         AL,byte ptr 0x14[BP] 
0466    88 46 F6                  MOV         byte ptr -0xa[BP],AL 
0469    30 E4                     XOR         AH,AH 
046B    01 46 14                  ADD         word ptr 0x14[BP],AX 
046E                          L$33:
046E    F6 46 18 01               TEST        byte ptr 0x18[BP],0x01 
0472    74 08                     JE          L$35 
0474    B8 01 00                  MOV         AX,0x0001 
0477    EB 05                     JMP         L$36 
0479                          L$34:
0479    E9 56 02                  JMP         L$58 
047C                          L$35:
047C    31 C0                     XOR         AX,AX 
047E                          L$36:
047E    88 46 E8                  MOV         byte ptr -0x18[BP],AL 
0481                          L$37:
0481    C5 5E 0E                  LDS         BX,dword ptr 0xe[BP] 
0484    8A 07                     MOV         AL,byte ptr [BX] 
0486    84 C0                     TEST        AL,AL 
0488    75 03                     JNE         L$38 
048A    E9 EC 01                  JMP         L$57 
048D                          L$38:
048D    FF 46 0E                  INC         word ptr 0xe[BP] 
0490    3C 20                     CMP         AL,0x20 
0492    72 ED                     JB          L$37 
0494    30 E4                     XOR         AH,AH 
0496    2D 20 00                  SUB         AX,0x0020 
0499    BA 05 00                  MOV         DX,0x0005 
049C    F7 EA                     IMUL        DX 
049E    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
04A1    01 C3                     ADD         BX,AX 
04A3    8A 07                     MOV         AL,byte ptr [BX] 
04A5    88 46 EC                  MOV         byte ptr -0x14[BP],AL 
04A8    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
04AB    8A 67 02                  MOV         AH,byte ptr 0x2[BX] 
04AE    88 66 FA                  MOV         byte ptr -0x6[BP],AH 
04B1    8A 56 EC                  MOV         DL,byte ptr -0x14[BP] 
04B4    30 F6                     XOR         DH,DH 
04B6    83 C2 07                  ADD         DX,0x0007 
04B9    B1 03                     MOV         CL,0x03 
04BB    D3 FA                     SAR         DX,CL 
04BD    88 56 F8                  MOV         byte ptr -0x8[BP],DL 
04C0    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
04C3    81 C2 61 04               ADD         DX,0x0461 
04C7    8C 5E E2                  MOV         word ptr -0x1e[BP],DS 
04CA    8B 5F 03                  MOV         BX,word ptr 0x3[BX] 
04CD    01 D3                     ADD         BX,DX 
04CF    89 5E DC                  MOV         word ptr -0x24[BP],BX 
04D2    8B 56 14                  MOV         DX,word ptr 0x14[BP] 
04D5    89 56 E4                  MOV         word ptr -0x1c[BP],DX 
04D8    8A 5E F2                  MOV         BL,byte ptr -0xe[BP] 
04DB    30 FF                     XOR         BH,BH 
04DD    88 E2                     MOV         DL,AH 
04DF    30 F6                     XOR         DH,DH 
04E1    4B                        DEC         BX 
04E2    39 DA                     CMP         DX,BX 
04E4    7E 08                     JLE         L$39 
04E6    8A 66 F2                  MOV         AH,byte ptr -0xe[BP] 
04E9    FE CC                     DEC         AH 
04EB    88 66 FA                  MOV         byte ptr -0x6[BP],AH 
04EE                          L$39:
04EE    3A 46 F6                  CMP         AL,byte ptr -0xa[BP] 
04F1    76 10                     JBE         L$40 
04F3    88 C3                     MOV         BL,AL 
04F5    30 FF                     XOR         BH,BH 
04F7    8A 56 F6                  MOV         DL,byte ptr -0xa[BP] 
04FA    30 F6                     XOR         DH,DH 
04FC    29 D3                     SUB         BX,DX 
04FE    01 5E E4                  ADD         word ptr -0x1c[BP],BX 
0501    EB 1A                     JMP         L$41 
0503                          L$40:
0503    73 18                     JAE         L$41 
0505    8A 56 F6                  MOV         DL,byte ptr -0xa[BP] 
0508    30 F6                     XOR         DH,DH 
050A    30 E4                     XOR         AH,AH 
050C    29 C2                     SUB         DX,AX 
050E    89 D0                     MOV         AX,DX 
0510    8A 56 F8                  MOV         DL,byte ptr -0x8[BP] 
0513    30 F6                     XOR         DH,DH 
0515    F7 EA                     IMUL        DX 
0517    01 46 DC                  ADD         word ptr -0x24[BP],AX 
051A    8A 46 F6                  MOV         AL,byte ptr -0xa[BP] 
051D                          L$41:
051D    80 7E EC 00               CMP         byte ptr -0x14[BP],0x00 
0521    75 03                     JNE         L$42 
0523    E9 5B FF                  JMP         L$37 
0526                          L$42:
0526    8A 66 E8                  MOV         AH,byte ptr -0x18[BP] 
0529    00 66 EC                  ADD         byte ptr -0x14[BP],AH 
052C    8A 5E EC                  MOV         BL,byte ptr -0x14[BP] 
052F    30 FF                     XOR         BH,BH 
0531    03 5E 12                  ADD         BX,word ptr 0x12[BP] 
0534    8E 5E D4                  MOV         DS,word ptr -0x2c[BP] 
0537    8B 76 D6                  MOV         SI,word ptr -0x2a[BP] 
053A    3B 5C 08                  CMP         BX,word ptr 0x8[SI] 
053D    7F 2D                     JG          L$43 
053F    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
0542    D1 E3                     SHL         BX,0x01 
0544    D1 E3                     SHL         BX,0x01 
0546    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
0549    8B 76 DA                  MOV         SI,word ptr -0x26[BP] 
054C    C5 54 0E                  LDS         DX,dword ptr 0xe[SI] 
054F    01 D3                     ADD         BX,DX 
0551    31 D2                     XOR         DX,DX 
0553    8B 0F                     MOV         CX,word ptr [BX] 
0555    03 4E 12                  ADD         CX,word ptr 0x12[BP] 
0558    13 57 02                  ADC         DX,word ptr 0x2[BX] 
055B    89 4E E0                  MOV         word ptr -0x20[BP],CX 
055E    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
0561    83 7E 12 00               CMP         word ptr 0x12[BP],0x0000 
0565    7C 64                     JL          L$47 
0567    88 46 F0                  MOV         byte ptr -0x10[BP],AL 
056A    EB 2B                     JMP         L$45 
056C                          L$43:
056C    E9 0A 01                  JMP         L$57 
056F                          L$44:
056F    FF 46 E4                  INC         word ptr -0x1c[BP] 
0572    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
0575    D1 E3                     SHL         BX,0x01 
0577    D1 E3                     SHL         BX,0x01 
0579    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
057C    8B 76 DA                  MOV         SI,word ptr -0x26[BP] 
057F    C5 44 0E                  LDS         AX,dword ptr 0xe[SI] 
0582    01 C3                     ADD         BX,AX 
0584    31 C0                     XOR         AX,AX 
0586    8B 17                     MOV         DX,word ptr [BX] 
0588    03 56 12                  ADD         DX,word ptr 0x12[BP] 
058B    13 47 02                  ADC         AX,word ptr 0x2[BX] 
058E    89 56 E0                  MOV         word ptr -0x20[BP],DX 
0591    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
0594    FE 46 F0                  INC         byte ptr -0x10[BP] 
0597                          L$45:
0597    8A 46 F0                  MOV         AL,byte ptr -0x10[BP] 
059A    3A 46 FA                  CMP         AL,byte ptr -0x6[BP] 
059D    77 2C                     JA          L$47 
059F    F6 46 18 02               TEST        byte ptr 0x18[BP],0x02 
05A3    74 1C                     JE          L$46 
05A5    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
05A8    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
05AC    30 E4                     XOR         AH,AH 
05AE    89 C2                     MOV         DX,AX 
05B0    D1 FA                     SAR         DX,0x01 
05B2    8A 46 F0                  MOV         AL,byte ptr -0x10[BP] 
05B5    39 D0                     CMP         AX,DX 
05B7    7D 08                     JGE         L$46 
05B9    83 46 E0 01               ADD         word ptr -0x20[BP],0x0001 
05BD    83 56 E6 00               ADC         word ptr -0x1a[BP],0x0000 
05C1                          L$46:
05C1    30 C0                     XOR         AL,AL 
05C3    88 46 EE                  MOV         byte ptr -0x12[BP],AL 
05C6    88 46 EA                  MOV         byte ptr -0x16[BP],AL 
05C9    EB 06                     JMP         L$49 
05CB                          L$47:
05CB    E9 A0 00                  JMP         L$56 
05CE                          L$48:
05CE    FE 46 EA                  INC         byte ptr -0x16[BP] 
05D1                          L$49:
05D1    8A 46 EA                  MOV         AL,byte ptr -0x16[BP] 
05D4    3A 46 F8                  CMP         AL,byte ptr -0x8[BP] 
05D7    73 96                     JAE         L$44 
05D9    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
05DC    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
05DF    8A 07                     MOV         AL,byte ptr [BX] 
05E1    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
05E4    FF 46 DC                  INC         word ptr -0x24[BP] 
05E7    80 7E E8 00               CMP         byte ptr -0x18[BP],0x00 
05EB    74 29                     JE          L$52 
05ED    24 01                     AND         AL,0x01 
05EF    80 7E EE 00               CMP         byte ptr -0x12[BP],0x00 
05F3    74 10                     JE          L$50 
05F5    88 46 EE                  MOV         byte ptr -0x12[BP],AL 
05F8    8A 5E F4                  MOV         BL,byte ptr -0xc[BP] 
05FB    30 FF                     XOR         BH,BH 
05FD    89 D8                     MOV         AX,BX 
05FF    D1 F8                     SAR         AX,0x01 
0601    0C 80                     OR          AL,0x80 
0603    EB 0C                     JMP         L$51 
0605                          L$50:
0605    88 46 EE                  MOV         byte ptr -0x12[BP],AL 
0608    8A 5E F4                  MOV         BL,byte ptr -0xc[BP] 
060B    30 FF                     XOR         BH,BH 
060D    89 D8                     MOV         AX,BX 
060F    D1 F8                     SAR         AX,0x01 
0611                          L$51:
0611    09 C3                     OR          BX,AX 
0613    88 5E F4                  MOV         byte ptr -0xc[BP],BL 
0616                          L$52:
0616    C6 46 FC 00               MOV         byte ptr -0x4[BP],0x00 
061A    EB 11                     JMP         L$54 
061C                          L$53:
061C    83 46 E0 01               ADD         word ptr -0x20[BP],0x0001 
0620    83 56 E6 00               ADC         word ptr -0x1a[BP],0x0000 
0624    FE 46 FC                  INC         byte ptr -0x4[BP] 
0627    80 7E FC 08               CMP         byte ptr -0x4[BP],0x08 
062B    73 A1                     JAE         L$48 
062D                          L$54:
062D    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
0630    30 E4                     XOR         AH,AH 
0632    89 C1                     MOV         CX,AX 
0634    BA 80 00                  MOV         DX,0x0080 
0637    D3 FA                     SAR         DX,CL 
0639    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
063C    85 D0                     TEST        AX,DX 
063E    74 DC                     JE          L$53 
0640    8A 46 16                  MOV         AL,byte ptr 0x16[BP] 
0643    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0646    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
064A    3B 46 E6                  CMP         AX,word ptr -0x1a[BP] 
064D    74 10                     JE          L$55 
064F    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
0652    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0656    89 C2                     MOV         DX,AX 
0658    33 DB                     XOR         BX,BX 
065A    B8 05 4F                  MOV         AX,0x4f05 
065D    CD 10                     INT         0x10 
065F                          L$55:
065F    B8 00 A0                  MOV         AX,0xa000 
0662    8E D8                     MOV         DS,AX 
0664    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0667    8B 5E E0                  MOV         BX,word ptr -0x20[BP] 
066A    88 07                     MOV         byte ptr [BX],AL 
066C    EB AE                     JMP         L$53 
066E                          L$56:
066E    8A 5E EC                  MOV         BL,byte ptr -0x14[BP] 
0671    30 FF                     XOR         BH,BH 
0673    01 5E 12                  ADD         word ptr 0x12[BP],BX 
0676    E9 08 FE                  JMP         L$37 
0679                          L$57:
0679    F6 46 18 04               TEST        byte ptr 0x18[BP],0x04 
067D    74 53                     JE          L$58 
067F    8A 46 F6                  MOV         AL,byte ptr -0xa[BP] 
0682    30 E4                     XOR         AH,AH 
0684    8B 56 14                  MOV         DX,word ptr 0x14[BP] 
0687    29 C2                     SUB         DX,AX 
0689    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
068C    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
0690    01 D0                     ADD         AX,DX 
0692    48                        DEC         AX 
0693    8E 5E D4                  MOV         DS,word ptr -0x2c[BP] 
0696    8B 5E D6                  MOV         BX,word ptr -0x2a[BP] 
0699    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
069C    7D 34                     JGE         L$58 
069E    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
06A1    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
06A4    C5 77 0A                  LDS         SI,dword ptr 0xa[BX] 
06A7    8A 56 16                  MOV         DL,byte ptr 0x16[BP] 
06AA    30 F6                     XOR         DH,DH 
06AC    52                        PUSH        DX 
06AD    8B 56 12                  MOV         DX,word ptr 0x12[BP] 
06B0    2B 56 DE                  SUB         DX,word ptr -0x22[BP] 
06B3    52                        PUSH        DX 
06B4    8E 46 D4                  MOV         ES,word ptr -0x2c[BP] 
06B7    8B 5E D6                  MOV         BX,word ptr -0x2a[BP] 
06BA    26 2B 47 0E               SUB         AX,word ptr ES:0xe[BX] 
06BE    50                        PUSH        AX 
06BF    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
06C2    26 2B 47 0C               SUB         AX,word ptr ES:0xc[BX] 
06C6    50                        PUSH        AX 
06C7    8C C1                     MOV         CX,ES 
06C9    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
06CC    8B 56 D8                  MOV         DX,word ptr -0x28[BP] 
06CF    FF 5C 04                  CALL        dword ptr 0x4[SI] 
06D2                          L$58:
06D2    89 EC                     MOV         SP,BP 
06D4    5D                        POP         BP 
06D5    5F                        POP         DI 
06D6    5E                        POP         SI 
06D7    CA 10 00                  RETF        0x0010 

Routine Size: 754 bytes,    Routine Base: SurfVESA_TEXT + 03E8

06DA                          void far DrawSurface_8BPP_VESA::BlitImage( DrawContext far &, Image far *, int, int ):
06DA    56                        PUSH        SI 
06DB    57                        PUSH        DI 
06DC    55                        PUSH        BP 
06DD    89 E5                     MOV         BP,SP 
06DF    83 EC 3E                  SUB         SP,0x003e 
06E2    50                        PUSH        AX 
06E3    52                        PUSH        DX 
06E4    8E D9                     MOV         DS,CX 
06E6    C4 76 0A                  LES         SI,dword ptr 0xa[BP] 
06E9    83 C6 08                  ADD         SI,0x0008 
06EC    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
06EF    84 C0                     TEST        AL,AL 
06F1    77 03                     JA          L$60 
06F3                          L$59:
06F3    E9 C3 FA                  JMP         L$13 
06F6                          L$60:
06F6    3C 04                     CMP         AL,0x04 
06F8    77 F9                     JA          L$59 
06FA    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
06FD    01 46 0E                  ADD         word ptr 0xe[BP],AX 
0700    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
0703    01 46 10                  ADD         word ptr 0x10[BP],AX 
0706    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
0709    26 8B 04                  MOV         AX,word ptr ES:[SI] 
070C    26 8B 54 02               MOV         DX,word ptr ES:0x2[SI] 
0710    C7 46 DE 00 00            MOV         word ptr -0x22[BP],0x0000 
0715    C7 46 E0 00 00            MOV         word ptr -0x20[BP],0x0000 
071A    89 46 E8                  MOV         word ptr -0x18[BP],AX 
071D    89 56 EE                  MOV         word ptr -0x12[BP],DX 
0720    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
0723    3B 57 04                  CMP         DX,word ptr 0x4[BX] 
0726    7D 14                     JGE         L$61 
0728    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
072B    2B 56 0E                  SUB         DX,word ptr 0xe[BP] 
072E    89 56 DE                  MOV         word ptr -0x22[BP],DX 
0731    29 D0                     SUB         AX,DX 
0733    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0736    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0739    89 46 0E                  MOV         word ptr 0xe[BP],AX 
073C                          L$61:
073C    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
073F    03 46 E8                  ADD         AX,word ptr -0x18[BP] 
0742    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
0745    7E 09                     JLE         L$62 
0747    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
074A    2B 46 0E                  SUB         AX,word ptr 0xe[BP] 
074D    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0750                          L$62:
0750    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0753    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0756    7D 11                     JGE         L$63 
0758    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
075B    29 C2                     SUB         DX,AX 
075D    01 56 E0                  ADD         word ptr -0x20[BP],DX 
0760    29 56 EE                  SUB         word ptr -0x12[BP],DX 
0763    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0766    89 46 10                  MOV         word ptr 0x10[BP],AX 
0769                          L$63:
0769    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
076C    03 46 EE                  ADD         AX,word ptr -0x12[BP] 
076F    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0772    7E 09                     JLE         L$64 
0774    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
0777    2B 46 10                  SUB         AX,word ptr 0x10[BP] 
077A    89 46 EE                  MOV         word ptr -0x12[BP],AX 
077D                          L$64:
077D    83 7E E8 00               CMP         word ptr -0x18[BP],0x0000 
0781    7F 03                     JG          L$66 
0783                          L$65:
0783    E9 33 FA                  JMP         L$13 
0786                          L$66:
0786    83 7E EE 00               CMP         word ptr -0x12[BP],0x0000 
078A    7E F7                     JLE         L$65 
078C    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
078F    8A 47 06                  MOV         AL,byte ptr 0x6[BX] 
0792    3C 08                     CMP         AL,0x08 
0794    75 07                     JNE         L$67 
0796    C7 46 E2 00 00            MOV         word ptr -0x1e[BP],0x0000 
079B    EB 06                     JMP         L$69 
079D                          L$67:
079D    E9 E0 00                  JMP         L$74 
07A0                          L$68:
07A0    FF 46 E2                  INC         word ptr -0x1e[BP] 
07A3                          L$69:
07A3    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
07A6    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
07A9    7D D8                     JGE         L$65 
07AB    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
07AE    05 08 00                  ADD         AX,0x0008 
07B1    BA 5A 01                  MOV         DX,0x015a 
07B4    52                        PUSH        DX 
07B5    BB 00 00                  MOV         BX,offset L$192 
07B8    B9 00 00                  MOV         CX,SurfVESA_DATA2 
07BB    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
07BE    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
07C3    89 C1                     MOV         CX,AX 
07C5    8E DA                     MOV         DS,DX 
07C7    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
07CA    03 46 E2                  ADD         AX,word ptr -0x1e[BP] 
07CD    BA 07 00                  MOV         DX,0x0007 
07D0    F7 EA                     IMUL        DX 
07D2    89 C6                     MOV         SI,AX 
07D4    01 CE                     ADD         SI,CX 
07D6    16                        PUSH        SS 
07D7    07                        POP         ES 
07D8    8D 7E C2                  LEA         DI,-0x3e[BP] 
07DB    A5                        MOVSW       
07DC    A5                        MOVSW       
07DD    A5                        MOVSW       
07DE    A4                        MOVSB       
07DF    B8 5C 01                  MOV         AX,0x015c 
07E2    50                        PUSH        AX 
07E3    BB 1B 00                  MOV         BX,offset L$193 
07E6    B9 00 00                  MOV         CX,SurfVESA_DATA2 
07E9    8C D2                     MOV         DX,SS 
07EB    8D 46 C2                  LEA         AX,-0x3e[BP] 
07EE    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
07F3    89 56 D2                  MOV         word ptr -0x2e[BP],DX 
07F6    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
07F9    01 C3                     ADD         BX,AX 
07FB    89 5E D8                  MOV         word ptr -0x28[BP],BX 
07FE    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0801    03 46 E2                  ADD         AX,word ptr -0x1e[BP] 
0804    D1 E0                     SHL         AX,0x01 
0806    D1 E0                     SHL         AX,0x01 
0808    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
080B    8B 5E C0                  MOV         BX,word ptr -0x40[BP] 
080E    8B 5F 0E                  MOV         BX,word ptr 0xe[BX] 
0811    8B 76 C0                  MOV         SI,word ptr -0x40[BP] 
0814    8E 5C 10                  MOV         DS,word ptr 0x10[SI] 
0817    01 C3                     ADD         BX,AX 
0819    31 C0                     XOR         AX,AX 
081B    8B 17                     MOV         DX,word ptr [BX] 
081D    03 56 0E                  ADD         DX,word ptr 0xe[BP] 
0820    13 47 02                  ADC         AX,word ptr 0x2[BX] 
0823    89 56 DC                  MOV         word ptr -0x24[BP],DX 
0826    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
0829    C7 46 DA 00 00            MOV         word ptr -0x26[BP],0x0000 
082E    EB 0B                     JMP         L$71 
0830                          L$70:
0830    83 46 DC 01               ADD         word ptr -0x24[BP],0x0001 
0834    83 56 E6 00               ADC         word ptr -0x1a[BP],0x0000 
0838    FF 46 DA                  INC         word ptr -0x26[BP] 
083B                          L$71:
083B    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
083E    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
0841    7C 03                     JL          L$72 
0843    E9 5A FF                  JMP         L$68 
0846                          L$72:
0846    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
0849    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
084C    8A 07                     MOV         AL,byte ptr [BX] 
084E    FF 46 D8                  INC         word ptr -0x28[BP] 
0851    3C FF                     CMP         AL,0xff 
0853    74 DB                     JE          L$70 
0855    88 46 F2                  MOV         byte ptr -0xe[BP],AL 
0858    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
085C    3B 46 E6                  CMP         AX,word ptr -0x1a[BP] 
085F    74 10                     JE          L$73 
0861    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
0864    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0868    89 C2                     MOV         DX,AX 
086A    33 DB                     XOR         BX,BX 
086C    B8 05 4F                  MOV         AX,0x4f05 
086F    CD 10                     INT         0x10 
0871                          L$73:
0871    B8 00 A0                  MOV         AX,0xa000 
0874    8E D8                     MOV         DS,AX 
0876    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
0879    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
087C    88 07                     MOV         byte ptr [BX],AL 
087E    EB B0                     JMP         L$70 
0880                          L$74:
0880    3C 01                     CMP         AL,0x01 
0882    74 03                     JE          L$76 
0884                          L$75:
0884    E9 32 F9                  JMP         L$13 
0887                          L$76:
0887    C7 46 E4 00 00            MOV         word ptr -0x1c[BP],0x0000 
088C    EB 03                     JMP         L$78 
088E                          L$77:
088E    FF 46 E4                  INC         word ptr -0x1c[BP] 
0891                          L$78:
0891    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
0894    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
0897    7D EB                     JGE         L$75 
0899    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
089C    05 08 00                  ADD         AX,0x0008 
089F    BA 70 01                  MOV         DX,0x0170 
08A2    52                        PUSH        DX 
08A3    BB 36 00                  MOV         BX,offset L$194 
08A6    B9 00 00                  MOV         CX,SurfVESA_DATA2 
08A9    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
08AC    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
08B1    89 C1                     MOV         CX,AX 
08B3    8E DA                     MOV         DS,DX 
08B5    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
08B8    03 46 E4                  ADD         AX,word ptr -0x1c[BP] 
08BB    BA 07 00                  MOV         DX,0x0007 
08BE    F7 EA                     IMUL        DX 
08C0    89 C6                     MOV         SI,AX 
08C2    01 CE                     ADD         SI,CX 
08C4    16                        PUSH        SS 
08C5    07                        POP         ES 
08C6    8D 7E CA                  LEA         DI,-0x36[BP] 
08C9    A5                        MOVSW       
08CA    A5                        MOVSW       
08CB    A5                        MOVSW       
08CC    A4                        MOVSB       
08CD    B8 72 01                  MOV         AX,0x0172 
08D0    50                        PUSH        AX 
08D1    BB 51 00                  MOV         BX,offset L$195 
08D4    B9 00 00                  MOV         CX,SurfVESA_DATA2 
08D7    8C D2                     MOV         DX,SS 
08D9    8D 46 CA                  LEA         AX,-0x36[BP] 
08DC    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
08E1    B1 03                     MOV         CL,0x03 
08E3    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
08E6    D3 FB                     SAR         BX,CL 
08E8    89 56 D4                  MOV         word ptr -0x2c[BP],DX 
08EB    01 D8                     ADD         AX,BX 
08ED    89 46 EA                  MOV         word ptr -0x16[BP],AX 
08F0    8B 4E DE                  MOV         CX,word ptr -0x22[BP] 
08F3    83 E1 07                  AND         CX,0x0007 
08F6    B8 80 00                  MOV         AX,0x0080 
08F9    D3 F8                     SAR         AX,CL 
08FB    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
08FE    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0901    03 46 E4                  ADD         AX,word ptr -0x1c[BP] 
0904    D1 E0                     SHL         AX,0x01 
0906    D1 E0                     SHL         AX,0x01 
0908    8E 5E BE                  MOV         DS,word ptr -0x42[BP] 
090B    8B 5E C0                  MOV         BX,word ptr -0x40[BP] 
090E    8B 5F 0E                  MOV         BX,word ptr 0xe[BX] 
0911    8B 76 C0                  MOV         SI,word ptr -0x40[BP] 
0914    8E 5C 10                  MOV         DS,word ptr 0x10[SI] 
0917    01 C3                     ADD         BX,AX 
0919    31 C0                     XOR         AX,AX 
091B    8B 17                     MOV         DX,word ptr [BX] 
091D    03 56 0E                  ADD         DX,word ptr 0xe[BP] 
0920    13 47 02                  ADC         AX,word ptr 0x2[BX] 
0923    89 56 EC                  MOV         word ptr -0x14[BP],DX 
0926    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0929    88 6E FA                  MOV         byte ptr -0x6[BP],CH 
092C    C6 46 F8 0F               MOV         byte ptr -0x8[BP],0x0f 
0930    8E 5E D4                  MOV         DS,word ptr -0x2c[BP] 
0933    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
0936    8A 07                     MOV         AL,byte ptr [BX] 
0938    88 46 F6                  MOV         byte ptr -0xa[BP],AL 
093B    C7 46 D6 00 00            MOV         word ptr -0x2a[BP],0x0000 
0940    FF 46 EA                  INC         word ptr -0x16[BP] 
0943    EB 52                     JMP         L$83 
0945                          L$79:
0945    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
0948    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
094B    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
094F    3B 46 F0                  CMP         AX,word ptr -0x10[BP] 
0952    74 10                     JE          L$80 
0954    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
0957    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
095B    89 C2                     MOV         DX,AX 
095D    33 DB                     XOR         BX,BX 
095F    B8 05 4F                  MOV         AX,0x4f05 
0962    CD 10                     INT         0x10 
0964                          L$80:
0964    B8 00 A0                  MOV         AX,0xa000 
0967    8E D8                     MOV         DS,AX 
0969    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
096C                          L$81:
096C    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
096F    88 07                     MOV         byte ptr [BX],AL 
0971    83 46 EC 01               ADD         word ptr -0x14[BP],0x0001 
0975    83 56 F0 00               ADC         word ptr -0x10[BP],0x0000 
0979    D0 6E FE                  SHR         byte ptr -0x2[BP],0x01 
097C    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
0980    75 12                     JNE         L$82 
0982    C6 46 FE 80               MOV         byte ptr -0x2[BP],0x80 
0986    8E 5E D4                  MOV         DS,word ptr -0x2c[BP] 
0989    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
098C    8A 07                     MOV         AL,byte ptr [BX] 
098E    88 46 F6                  MOV         byte ptr -0xa[BP],AL 
0991    FF 46 EA                  INC         word ptr -0x16[BP] 
0994                          L$82:
0994    FF 46 D6                  INC         word ptr -0x2a[BP] 
0997                          L$83:
0997    8B 46 D6                  MOV         AX,word ptr -0x2a[BP] 
099A    3B 46 E8                  CMP         AX,word ptr -0x18[BP] 
099D    7C 03                     JL          L$84 
099F    E9 EC FE                  JMP         L$77 
09A2                          L$84:
09A2    8A 56 F6                  MOV         DL,byte ptr -0xa[BP] 
09A5    30 F6                     XOR         DH,DH 
09A7    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
09AA    30 E4                     XOR         AH,AH 
09AC    85 C2                     TEST        DX,AX 
09AE    74 95                     JE          L$79 
09B0    8A 46 F8                  MOV         AL,byte ptr -0x8[BP] 
09B3    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
09B6    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
09BA    3B 46 F0                  CMP         AX,word ptr -0x10[BP] 
09BD    74 10                     JE          L$85 
09BF    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
09C2    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
09C6    89 C2                     MOV         DX,AX 
09C8    33 DB                     XOR         BX,BX 
09CA    B8 05 4F                  MOV         AX,0x4f05 
09CD    CD 10                     INT         0x10 
09CF                          L$85:
09CF    B8 00 A0                  MOV         AX,0xa000 
09D2    8E D8                     MOV         DS,AX 
09D4    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
09D7    EB 93                     JMP         L$81 

Routine Size: 767 bytes,    Routine Base: SurfVESA_TEXT + 06DA

09D9                          void far DrawSurface_8BPP_VESA::InvertRect( DrawContext far &, int, int, int, int ):
09D9    56                        PUSH        SI 
09DA    57                        PUSH        DI 
09DB    55                        PUSH        BP 
09DC    89 E5                     MOV         BP,SP 
09DE    83 EC 06                  SUB         SP,0x0006 
09E1    50                        PUSH        AX 
09E2    52                        PUSH        DX 
09E3    8E D9                     MOV         DS,CX 
09E5    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
09E8    01 46 0A                  ADD         word ptr 0xa[BP],AX 
09EB    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
09EE    01 46 0C                  ADD         word ptr 0xc[BP],AX 
09F1    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
09F4    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
09F7    7D 0F                     JGE         L$86 
09F9    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
09FC    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
09FF    29 46 0E                  SUB         word ptr 0xe[BP],AX 
0A02    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0A05    89 46 0A                  MOV         word ptr 0xa[BP],AX 
0A08                          L$86:
0A08    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0A0B    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0A0E    7D 0F                     JGE         L$87 
0A10    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0A13    2B 46 0C                  SUB         AX,word ptr 0xc[BP] 
0A16    29 46 10                  SUB         word ptr 0x10[BP],AX 
0A19    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0A1C    89 46 0C                  MOV         word ptr 0xc[BP],AX 
0A1F                          L$87:
0A1F    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0A22    03 46 0E                  ADD         AX,word ptr 0xe[BP] 
0A25    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
0A28    7E 09                     JLE         L$88 
0A2A    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
0A2D    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
0A30    89 46 0E                  MOV         word ptr 0xe[BP],AX 
0A33                          L$88:
0A33    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0A36    03 46 10                  ADD         AX,word ptr 0x10[BP] 
0A39    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0A3C    7E 09                     JLE         L$89 
0A3E    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
0A41    2B 46 0C                  SUB         AX,word ptr 0xc[BP] 
0A44    89 46 10                  MOV         word ptr 0x10[BP],AX 
0A47                          L$89:
0A47    83 7E 0E 00               CMP         word ptr 0xe[BP],0x0000 
0A4B    7F 03                     JG          L$91 
0A4D                          L$90:
0A4D    E9 69 F7                  JMP         L$13 
0A50                          L$91:
0A50    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
0A54    7E F7                     JLE         L$90 
0A56                          L$92:
0A56    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
0A5A    74 F1                     JE          L$90 
0A5C    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
0A5F    D1 E3                     SHL         BX,0x01 
0A61    D1 E3                     SHL         BX,0x01 
0A63    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0A66    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
0A69    C5 44 0E                  LDS         AX,dword ptr 0xe[SI] 
0A6C    01 C3                     ADD         BX,AX 
0A6E    31 C0                     XOR         AX,AX 
0A70    8B 17                     MOV         DX,word ptr [BX] 
0A72    03 56 0A                  ADD         DX,word ptr 0xa[BP] 
0A75    13 47 02                  ADC         AX,word ptr 0x2[BX] 
0A78    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0A7B    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0A7E    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
0A81    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0A84                          L$93:
0A84    FF 4E FA                  DEC         word ptr -0x6[BP] 
0A87    83 7E FA FF               CMP         word ptr -0x6[BP],0xffff 
0A8B    74 2E                     JE          L$95 
0A8D    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
0A91    3B 46 FE                  CMP         AX,word ptr -0x2[BP] 
0A94    74 10                     JE          L$94 
0A96    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0A99    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0A9D    89 C2                     MOV         DX,AX 
0A9F    33 DB                     XOR         BX,BX 
0AA1    B8 05 4F                  MOV         AX,0x4f05 
0AA4    CD 10                     INT         0x10 
0AA6                          L$94:
0AA6    B8 00 A0                  MOV         AX,0xa000 
0AA9    8E D8                     MOV         DS,AX 
0AAB    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0AAE    80 37 FF                  XOR         byte ptr [BX],0xff 
0AB1    83 46 FC 01               ADD         word ptr -0x4[BP],0x0001 
0AB5    83 56 FE 00               ADC         word ptr -0x2[BP],0x0000 
0AB9    EB C9                     JMP         L$93 
0ABB                          L$95:
0ABB    FF 4E 10                  DEC         word ptr 0x10[BP] 
0ABE    FF 46 0C                  INC         word ptr 0xc[BP] 
0AC1    EB 93                     JMP         L$92 

Routine Size: 234 bytes,    Routine Base: SurfVESA_TEXT + 09D9

0AC3                          void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ):
0AC3    56                        PUSH        SI 
0AC4    57                        PUSH        DI 
0AC5    55                        PUSH        BP 
0AC6    89 E5                     MOV         BP,SP 
0AC8    83 EC 10                  SUB         SP,0x0010 
0ACB    89 C6                     MOV         SI,AX 
0ACD    8E DA                     MOV         DS,DX 
0ACF    89 5E F4                  MOV         word ptr -0xc[BP],BX 
0AD2    89 4E F8                  MOV         word ptr -0x8[BP],CX 
0AD5    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0AD8    85 C0                     TEST        AX,AX 
0ADA    7C 67                     JL          L$97 
0ADC    3B 44 06                  CMP         AX,word ptr 0x6[SI] 
0ADF    7D 62                     JGE         L$97 
0AE1    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0AE4    85 C0                     TEST        AX,AX 
0AE6    7C 5B                     JL          L$97 
0AE8    89 C2                     MOV         DX,AX 
0AEA    83 C2 10                  ADD         DX,0x0010 
0AED    3B 54 04                  CMP         DX,word ptr 0x4[SI] 
0AF0    7F 51                     JG          L$97 
0AF2    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
0AF5    D1 E3                     SHL         BX,0x01 
0AF7    D1 E3                     SHL         BX,0x01 
0AF9    C5 54 0E                  LDS         DX,dword ptr 0xe[SI] 
0AFC    01 D3                     ADD         BX,DX 
0AFE    31 D2                     XOR         DX,DX 
0B00    8B 37                     MOV         SI,word ptr [BX] 
0B02    01 C6                     ADD         SI,AX 
0B04    13 57 02                  ADC         DX,word ptr 0x2[BX] 
0B07    89 76 FA                  MOV         word ptr -0x6[BP],SI 
0B0A    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0B0D    83 FE F0                  CMP         SI,0xfff0 
0B10    77 33                     JA          L$98 
0B12    BB 10 00                  MOV         BX,0x0010 
0B15    53                        PUSH        BX 
0B16    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
0B19    89 5E F0                  MOV         word ptr -0x10[BP],BX 
0B1C    89 4E F2                  MOV         word ptr -0xe[BP],CX 
0B1F    36 3B 16 00 00            CMP         DX,word ptr SS:short unsigned far CurrentVESABank 
0B24    74 0C                     JE          L$96 
0B26    36 89 16 00 00            MOV         word ptr SS:short unsigned far CurrentVESABank,DX 
0B2B    33 DB                     XOR         BX,BX 
0B2D    B8 05 4F                  MOV         AX,0x4f05 
0B30    CD 10                     INT         0x10 
0B32                          L$96:
0B32    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
0B35    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
0B38    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0B3B    BA 00 A0                  MOV         DX,0xa000 
0B3E    9A 00 00 00 00            CALL        memcpy_ 
0B43                          L$97:
0B43    EB 4E                     JMP         L$101 
0B45                          L$98:
0B45    C7 46 F6 00 00            MOV         word ptr -0xa[BP],0x0000 
0B4A    EB 1E                     JMP         L$100 
0B4C                          L$99:
0B4C    BA 00 A0                  MOV         DX,0xa000 
0B4F    8E DA                     MOV         DS,DX 
0B51    8A 56 FE                  MOV         DL,byte ptr -0x2[BP] 
0B54    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0B57    88 17                     MOV         byte ptr [BX],DL 
0B59    83 46 FA 01               ADD         word ptr -0x6[BP],0x0001 
0B5D    83 56 FC 00               ADC         word ptr -0x4[BP],0x0000 
0B61    FF 46 F6                  INC         word ptr -0xa[BP] 
0B64    83 7E F6 10               CMP         word ptr -0xa[BP],0x0010 
0B68    7D 29                     JGE         L$101 
0B6A                          L$100:
0B6A    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0B6D    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
0B70    8A 17                     MOV         DL,byte ptr [BX] 
0B72    88 56 FE                  MOV         byte ptr -0x2[BP],DL 
0B75    FF 46 F4                  INC         word ptr -0xc[BP] 
0B78    36 8B 16 00 00            MOV         DX,word ptr SS:short unsigned far CurrentVESABank 
0B7D    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0B80    39 C2                     CMP         DX,AX 
0B82    74 C8                     JE          L$99 
0B84    89 C2                     MOV         DX,AX 
0B86    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0B8A    33 DB                     XOR         BX,BX 
0B8C    B8 05 4F                  MOV         AX,0x4f05 
0B8F    CD 10                     INT         0x10 
0B91    EB B9                     JMP         L$99 
0B93                          L$101:
0B93    89 EC                     MOV         SP,BP 
0B95    5D                        POP         BP 
0B96    5F                        POP         DI 
0B97    5E                        POP         SI 
0B98    CA 04 00                  RETF        0x0004 

Routine Size: 216 bytes,    Routine Base: SurfVESA_TEXT + 0AC3

0B9B                          void far DrawSurface_8BPP_VESA::VerticalScrollBar( DrawContext far &, int, int, int, int, int ):
0B9B    56                        PUSH        SI 
0B9C    57                        PUSH        DI 
0B9D    55                        PUSH        BP 
0B9E    89 E5                     MOV         BP,SP 
0BA0    83 EC 0C                  SUB         SP,0x000c 
0BA3    89 C6                     MOV         SI,AX 
0BA5    89 D7                     MOV         DI,DX 
0BA7    8E D9                     MOV         DS,CX 
0BA9    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
0BAC    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
0BAF    8B 4F 0C                  MOV         CX,word ptr 0xc[BX] 
0BB2    01 4E 0A                  ADD         word ptr 0xa[BP],CX 
0BB5    8B 5F 0E                  MOV         BX,word ptr 0xe[BX] 
0BB8    01 5E 0C                  ADD         word ptr 0xc[BP],BX 
0BBB    85 D2                     TEST        DX,DX 
0BBD    7F 03                     JG          L$102 
0BBF    E9 1E F8                  JMP         L$31 
0BC2                          L$102:
0BC2    3D 0B 00                  CMP         AX,0x000b 
0BC5    7D 03                     JGE         L$103 
0BC7    B8 0B 00                  MOV         AX,0x000b 
0BCA                          L$103:
0BCA    39 D0                     CMP         AX,DX 
0BCC    7E 02                     JLE         L$104 
0BCE    89 D0                     MOV         AX,DX 
0BD0                          L$104:
0BD0    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
0BD4    7D 05                     JGE         L$105 
0BD6    C7 46 10 00 00            MOV         word ptr 0x10[BP],0x0000 
0BDB                          L$105:
0BDB    89 D3                     MOV         BX,DX 
0BDD    29 C3                     SUB         BX,AX 
0BDF    3B 5E 10                  CMP         BX,word ptr 0x10[BP] 
0BE2    7D 03                     JGE         L$106 
0BE4    89 5E 10                  MOV         word ptr 0x10[BP],BX 
0BE7                          L$106:
0BE7    89 C3                     MOV         BX,AX 
0BE9    83 EB 0B                  SUB         BX,0x000b 
0BEC    89 D9                     MOV         CX,BX 
0BEE    D1 F9                     SAR         CX,0x01 
0BF0    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0BF3    29 CB                     SUB         BX,CX 
0BF5    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0BF8    2B 56 10                  SUB         DX,word ptr 0x10[BP] 
0BFB    29 C2                     SUB         DX,AX 
0BFD    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0C00                          L$107:
0C00    FF 4E 10                  DEC         word ptr 0x10[BP] 
0C03    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0C06    40                        INC         AX 
0C07    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0C0A    83 7E 10 FF               CMP         word ptr 0x10[BP],0xffff 
0C0E    74 18                     JE          L$108 
0C10    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0C13    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0C16    89 46 0C                  MOV         word ptr 0xc[BP],AX 
0C19    BB 00 00                  MOV         BX,offset char unsigned far inner[] 
0C1C    8C D1                     MOV         CX,SS 
0C1E    89 F0                     MOV         AX,SI 
0C20    89 FA                     MOV         DX,DI 
0C22    0E                        PUSH        CS 
0C23    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0C26    EB D8                     JMP         L$107 
0C28                          L$108:
0C28    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0C2B    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0C2E    BB 00 00                  MOV         BX,offset char unsigned far inner[] 
0C31    8C D1                     MOV         CX,SS 
0C33    89 F0                     MOV         AX,SI 
0C35    89 FA                     MOV         DX,DI 
0C37    0E                        PUSH        CS 
0C38    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0C3B    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0C3E    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0C41    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0C44    40                        INC         AX 
0C45    89 46 0C                  MOV         word ptr 0xc[BP],AX 
0C48    BB 00 00                  MOV         BX,offset char unsigned far widgetEdge[] 
0C4B                          L$109:
0C4B    8C D1                     MOV         CX,SS 
0C4D    89 F0                     MOV         AX,SI 
0C4F    89 FA                     MOV         DX,DI 
0C51    0E                        PUSH        CS 
0C52    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0C55    FF 4E FE                  DEC         word ptr -0x2[BP] 
0C58    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0C5B    40                        INC         AX 
0C5C    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0C5F    83 7E FE FF               CMP         word ptr -0x2[BP],0xffff 
0C63    74 0E                     JE          L$110 
0C65    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0C68    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0C6B    89 46 0C                  MOV         word ptr 0xc[BP],AX 
0C6E    BB 00 00                  MOV         BX,offset char unsigned far widgetInner[] 
0C71    EB D8                     JMP         L$109 
0C73                          L$110:
0C73    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0C76    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0C79    BB 00 00                  MOV         BX,offset char unsigned far widgetInner[] 
0C7C    8C D1                     MOV         CX,SS 
0C7E    89 F0                     MOV         AX,SI 
0C80    89 FA                     MOV         DX,DI 
0C82    0E                        PUSH        CS 
0C83    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0C86    FF 76 F6                  PUSH        word ptr -0xa[BP] 
0C89    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0C8C    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0C8F    40                        INC         AX 
0C90    89 46 0C                  MOV         word ptr 0xc[BP],AX 
0C93    BB 00 00                  MOV         BX,offset char unsigned far grab[] 
0C96    8C D1                     MOV         CX,SS 
0C98    89 F0                     MOV         AX,SI 
0C9A    89 FA                     MOV         DX,DI 
0C9C    0E                        PUSH        CS 
0C9D    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0CA0    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0CA3    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0CA6    FF 46 0C                  INC         word ptr 0xc[BP] 
0CA9    BB 00 00                  MOV         BX,offset char unsigned far widgetInner[] 
0CAC    8C D1                     MOV         CX,SS 
0CAE    89 F0                     MOV         AX,SI 
0CB0    89 FA                     MOV         DX,DI 
0CB2    0E                        PUSH        CS 
0CB3    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0CB6    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0CB9    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0CBC    FF 46 0C                  INC         word ptr 0xc[BP] 
0CBF    BB 00 00                  MOV         BX,offset char unsigned far grab[] 
0CC2    8C D1                     MOV         CX,SS 
0CC4    89 F0                     MOV         AX,SI 
0CC6    89 FA                     MOV         DX,DI 
0CC8    0E                        PUSH        CS 
0CC9    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0CCC    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0CCF    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0CD2    FF 46 0C                  INC         word ptr 0xc[BP] 
0CD5    BB 00 00                  MOV         BX,offset char unsigned far widgetInner[] 
0CD8    8C D1                     MOV         CX,SS 
0CDA    89 F0                     MOV         AX,SI 
0CDC    89 FA                     MOV         DX,DI 
0CDE    0E                        PUSH        CS 
0CDF    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0CE2    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0CE5    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0CE8    FF 46 0C                  INC         word ptr 0xc[BP] 
0CEB    BB 00 00                  MOV         BX,offset char unsigned far grab[] 
0CEE    8C D1                     MOV         CX,SS 
0CF0    89 F0                     MOV         AX,SI 
0CF2    89 FA                     MOV         DX,DI 
0CF4    0E                        PUSH        CS 
0CF5    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0CF8    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0CFB    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0CFE    FF 46 0C                  INC         word ptr 0xc[BP] 
0D01                          L$111:
0D01    BB 00 00                  MOV         BX,offset char unsigned far widgetInner[] 
0D04    8C D1                     MOV         CX,SS 
0D06    89 F0                     MOV         AX,SI 
0D08    89 FA                     MOV         DX,DI 
0D0A    0E                        PUSH        CS 
0D0B    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0D0E    FF 4E F8                  DEC         word ptr -0x8[BP] 
0D11    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0D14    40                        INC         AX 
0D15    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0D18    83 7E F8 FF               CMP         word ptr -0x8[BP],0xffff 
0D1C    74 0B                     JE          L$112 
0D1E    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0D21    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0D24    89 46 0C                  MOV         word ptr 0xc[BP],AX 
0D27    EB D8                     JMP         L$111 
0D29                          L$112:
0D29    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0D2C    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0D2F    BB 00 00                  MOV         BX,offset char unsigned far widgetEdge[] 
0D32    8C D1                     MOV         CX,SS 
0D34    89 F0                     MOV         AX,SI 
0D36    89 FA                     MOV         DX,DI 
0D38    0E                        PUSH        CS 
0D39    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0D3C    FF 76 F4                  PUSH        word ptr -0xc[BP] 
0D3F    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0D42    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0D45    40                        INC         AX 
0D46    89 46 0C                  MOV         word ptr 0xc[BP],AX 
0D49                          L$113:
0D49    BB 00 00                  MOV         BX,offset char unsigned far inner[] 
0D4C    8C D1                     MOV         CX,SS 
0D4E    89 F0                     MOV         AX,SI 
0D50    89 FA                     MOV         DX,DI 
0D52    0E                        PUSH        CS 
0D53    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0D56    FF 4E FA                  DEC         word ptr -0x6[BP] 
0D59    83 7E FA FF               CMP         word ptr -0x6[BP],0xffff 
0D5D    75 03                     JNE         L$114 
0D5F    E9 7E F6                  JMP         L$31 
0D62                          L$114:
0D62    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0D65    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0D68    FF 46 0C                  INC         word ptr 0xc[BP] 
0D6B    EB DC                     JMP         L$113 

Routine Size: 466 bytes,    Routine Base: SurfVESA_TEXT + 0B9B

0D6D                          void far DrawSurface_8BPP_VESA::Clear():
0D6D    53                        PUSH        BX 
0D6E    51                        PUSH        CX 
0D6F    56                        PUSH        SI 
0D70    57                        PUSH        DI 
0D71    55                        PUSH        BP 
0D72    89 E5                     MOV         BP,SP 
0D74    83 EC 18                  SUB         SP,0x0018 
0D77    50                        PUSH        AX 
0D78    52                        PUSH        DX 
0D79    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0D7E    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
0D81    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0D84    C7 46 F8 00 00            MOV         word ptr -0x8[BP],0x0000 
0D89    EB 03                     JMP         L$116 
0D8B                          L$115:
0D8B    FF 46 F8                  INC         word ptr -0x8[BP] 
0D8E                          L$116:
0D8E    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0D91    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
0D94    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
0D97    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0D9A    7C 03                     JL          L$117 
0D9C    E9 B0 08                  JMP         L$188 
0D9F                          L$117:
0D9F    89 C2                     MOV         DX,AX 
0DA1    D1 E2                     SHL         DX,0x01 
0DA3    D1 E2                     SHL         DX,0x01 
0DA5    C5 47 0E                  LDS         AX,dword ptr 0xe[BX] 
0DA8    89 C3                     MOV         BX,AX 
0DAA    01 D3                     ADD         BX,DX 
0DAC    8B 07                     MOV         AX,word ptr [BX] 
0DAE    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0DB1    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0DB4    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0DB7    B8 00 00                  MOV         AX,0x0000 
0DBA    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
0DBD    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
0DC0    2B 47 04                  SUB         AX,word ptr 0x4[BX] 
0DC3    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
0DC6    72 03                     JB          L$118 
0DC8    E9 90 00                  JMP         L$122 
0DCB                          L$118:
0DCB    B8 00 00                  MOV         AX,0x0000 
0DCE    2B 46 FA                  SUB         AX,word ptr -0x6[BP] 
0DD1    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0DD4    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0DD7    2B 46 F6                  SUB         AX,word ptr -0xa[BP] 
0DDA    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0DDD    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0DE0    89 46 EA                  MOV         word ptr -0x16[BP],AX 
0DE3    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0DE6    30 E4                     XOR         AH,AH 
0DE8    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0DEB    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
0DEF    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
0DF2    74 10                     JE          L$119 
0DF4    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0DF7    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0DFB    89 C2                     MOV         DX,AX 
0DFD    33 DB                     XOR         BX,BX 
0DFF    B8 05 4F                  MOV         AX,0x4f05 
0E02    CD 10                     INT         0x10 
0E04                          L$119:
0E04    8B 4E EA                  MOV         CX,word ptr -0x16[BP] 
0E07    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
0E0A    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0E0D    BA 00 A0                  MOV         DX,0xa000 
0E10    9A 00 00 00 00            CALL        memset_ 
0E15    31 C0                     XOR         AX,AX 
0E17    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
0E1A    01 56 FA                  ADD         word ptr -0x6[BP],DX 
0E1D    11 46 FC                  ADC         word ptr -0x4[BP],AX 
0E20    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
0E23    89 46 EC                  MOV         word ptr -0x14[BP],AX 
0E26    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0E29    30 E4                     XOR         AH,AH 
0E2B    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0E2E    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
0E32    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
0E35    74 10                     JE          L$120 
0E37    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0E3A    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0E3E    89 C2                     MOV         DX,AX 
0E40    33 DB                     XOR         BX,BX 
0E42    B8 05 4F                  MOV         AX,0x4f05 
0E45    CD 10                     INT         0x10 
0E47                          L$120:
0E47    8B 4E EC                  MOV         CX,word ptr -0x14[BP] 
0E4A    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
0E4D                          L$121:
0E4D    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0E50    BA 00 A0                  MOV         DX,0xa000 
0E53    9A 00 00 00 00            CALL        memset_ 
0E58    E9 30 FF                  JMP         L$115 
0E5B                          L$122:
0E5B    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0E5E    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0E61    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0E64    30 E4                     XOR         AH,AH 
0E66    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0E69    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
0E6D    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
0E70    74 10                     JE          L$123 
0E72    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0E75    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0E79    89 C2                     MOV         DX,AX 
0E7B    33 DB                     XOR         BX,BX 
0E7D    B8 05 4F                  MOV         AX,0x4f05 
0E80    CD 10                     INT         0x10 
0E82                          L$123:
0E82    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
0E85    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
0E88    EB C3                     JMP         L$121 

Routine Size: 285 bytes,    Routine Base: SurfVESA_TEXT + 0D6D

0E8A                          void far DrawSurface_8BPP_VESA::ScrollScreen( int, int, int, int ):
0E8A    56                        PUSH        SI 
0E8B    57                        PUSH        DI 
0E8C    55                        PUSH        BP 
0E8D    89 E5                     MOV         BP,SP 
0E8F    83 EC 36                  SUB         SP,0x0036 
0E92    50                        PUSH        AX 
0E93    52                        PUSH        DX 
0E94    53                        PUSH        BX 
0E95    51                        PUSH        CX 
0E96    B8 00 00                  MOV         AX,0x0000 
0E99    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
0E9C    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
0E9F    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0EA2    85 C0                     TEST        AX,AX 
0EA4    7E 06                     JLE         L$124 
0EA6    89 5E EC                  MOV         word ptr -0x14[BP],BX 
0EA9    E9 E7 00                  JMP         L$133 
0EAC                          L$124:
0EAC    7C 03                     JL          L$125 
0EAE    E9 E2 FC                  JMP         L$101 
0EB1                          L$125:
0EB1    89 C8                     MOV         AX,CX 
0EB3    48                        DEC         AX 
0EB4    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0EB7    E9 9E 02                  JMP         L$147 
0EBA                          L$126:
0EBA    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0EBD    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
0EC1    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
0EC4    74 10                     JE          L$127 
0EC6    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0EC9    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0ECD    89 C2                     MOV         DX,AX 
0ECF    33 DB                     XOR         BX,BX 
0ED1    B8 05 4F                  MOV         AX,0x4f05 
0ED4    CD 10                     INT         0x10 
0ED6                          L$127:
0ED6    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
0ED9    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
0EDC    8B 47 12                  MOV         AX,word ptr 0x12[BX] 
0EDF    8B 57 14                  MOV         DX,word ptr 0x14[BX] 
0EE2                          L$128:
0EE2    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
0EE5    B9 00 A0                  MOV         CX,0xa000 
0EE8    9A 00 00 00 00            CALL        memcpy_ 
0EED    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
0EF0    3B 46 E2                  CMP         AX,word ptr -0x1e[BP] 
0EF3    77 03                     JA          L$129 
0EF5    E9 55 01                  JMP         L$138 
0EF8                          L$129:
0EF8    B8 00 00                  MOV         AX,0x0000 
0EFB    2B 46 F0                  SUB         AX,word ptr -0x10[BP] 
0EFE    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
0F01    50                        PUSH        AX 
0F02    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
0F05    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
0F08    8B 47 12                  MOV         AX,word ptr 0x12[BX] 
0F0B    89 46 D6                  MOV         word ptr -0x2a[BP],AX 
0F0E    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
0F11    89 46 CE                  MOV         word ptr -0x32[BP],AX 
0F14    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
0F18    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
0F1B    74 10                     JE          L$130 
0F1D    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0F20    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0F24    89 C2                     MOV         DX,AX 
0F26    33 DB                     XOR         BX,BX 
0F28    B8 05 4F                  MOV         AX,0x4f05 
0F2B    CD 10                     INT         0x10 
0F2D                          L$130:
0F2D    8B 5E D6                  MOV         BX,word ptr -0x2a[BP] 
0F30    8B 4E CE                  MOV         CX,word ptr -0x32[BP] 
0F33    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
0F36    BA 00 A0                  MOV         DX,0xa000 
0F39    9A 00 00 00 00            CALL        memcpy_ 
0F3E    31 C0                     XOR         AX,AX 
0F40    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
0F43    01 56 F0                  ADD         word ptr -0x10[BP],DX 
0F46    11 46 FC                  ADC         word ptr -0x4[BP],AX 
0F49    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0F4C    29 D0                     SUB         AX,DX 
0F4E    50                        PUSH        AX 
0F4F    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
0F52    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
0F55    8B 57 12                  MOV         DX,word ptr 0x12[BX] 
0F58    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
0F5B    89 46 D8                  MOV         word ptr -0x28[BP],AX 
0F5E    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
0F61    01 D0                     ADD         AX,DX 
0F63    89 46 CA                  MOV         word ptr -0x36[BP],AX 
0F66    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
0F6A    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
0F6D    74 10                     JE          L$131 
0F6F    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0F72    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0F76    89 C2                     MOV         DX,AX 
0F78    33 DB                     XOR         BX,BX 
0F7A    B8 05 4F                  MOV         AX,0x4f05 
0F7D    CD 10                     INT         0x10 
0F7F                          L$131:
0F7F    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
0F82    8B 4E D8                  MOV         CX,word ptr -0x28[BP] 
0F85                          L$132:
0F85    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
0F88    BA 00 A0                  MOV         DX,0xa000 
0F8B    9A 00 00 00 00            CALL        memcpy_ 
0F90    FF 46 EC                  INC         word ptr -0x14[BP] 
0F93                          L$133:
0F93    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
0F96    3B 46 C2                  CMP         AX,word ptr -0x3e[BP] 
0F99    7C 03                     JL          L$134 
0F9B    E9 F5 FB                  JMP         L$101 
0F9E                          L$134:
0F9E    89 C3                     MOV         BX,AX 
0FA0    03 5E 0C                  ADD         BX,word ptr 0xc[BP] 
0FA3    D1 E3                     SHL         BX,0x01 
0FA5    D1 E3                     SHL         BX,0x01 
0FA7    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
0FAA    8B 76 C8                  MOV         SI,word ptr -0x38[BP] 
0FAD    C5 54 0E                  LDS         DX,dword ptr 0xe[SI] 
0FB0    01 D3                     ADD         BX,DX 
0FB2    8B 0F                     MOV         CX,word ptr [BX] 
0FB4    89 4E F2                  MOV         word ptr -0xe[BP],CX 
0FB7    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
0FBA    89 5E FA                  MOV         word ptr -0x6[BP],BX 
0FBD    89 C3                     MOV         BX,AX 
0FBF    D1 E3                     SHL         BX,0x01 
0FC1    D1 E3                     SHL         BX,0x01 
0FC3    01 D3                     ADD         BX,DX 
0FC5    8B 07                     MOV         AX,word ptr [BX] 
0FC7    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0FCA    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0FCD    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0FD0    3B 4E E2                  CMP         CX,word ptr -0x1e[BP] 
0FD3    77 03                     JA          L$135 
0FD5    E9 E2 FE                  JMP         L$126 
0FD8                          L$135:
0FD8    B8 00 00                  MOV         AX,0x0000 
0FDB    29 C8                     SUB         AX,CX 
0FDD    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
0FE0    50                        PUSH        AX 
0FE1    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
0FE5    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
0FE8    74 10                     JE          L$136 
0FEA    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0FED    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0FF1    89 C2                     MOV         DX,AX 
0FF3    33 DB                     XOR         BX,BX 
0FF5    B8 05 4F                  MOV         AX,0x4f05 
0FF8    CD 10                     INT         0x10 
0FFA                          L$136:
0FFA    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
0FFD    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
1000    8B 47 12                  MOV         AX,word ptr 0x12[BX] 
1003    8B 57 14                  MOV         DX,word ptr 0x14[BX] 
1006    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
1009    B9 00 A0                  MOV         CX,0xa000 
100C    9A 00 00 00 00            CALL        memcpy_ 
1011    31 C0                     XOR         AX,AX 
1013    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1016    01 56 F2                  ADD         word ptr -0xe[BP],DX 
1019    11 46 FA                  ADC         word ptr -0x6[BP],AX 
101C    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
101F    29 D0                     SUB         AX,DX 
1021    50                        PUSH        AX 
1022    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
1026    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
1029    74 10                     JE          L$137 
102B    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
102E    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
1032    89 C2                     MOV         DX,AX 
1034    33 DB                     XOR         BX,BX 
1036    B8 05 4F                  MOV         AX,0x4f05 
1039    CD 10                     INT         0x10 
103B                          L$137:
103B    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
103E    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
1041    8B 47 12                  MOV         AX,word ptr 0x12[BX] 
1044    8B 57 14                  MOV         DX,word ptr 0x14[BX] 
1047    03 46 E6                  ADD         AX,word ptr -0x1a[BP] 
104A    E9 95 FE                  JMP         L$128 
104D                          L$138:
104D    FF 76 0A                  PUSH        word ptr 0xa[BP] 
1050    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
1053    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
1056    8B 47 12                  MOV         AX,word ptr 0x12[BX] 
1059    89 46 DA                  MOV         word ptr -0x26[BP],AX 
105C    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
105F    89 46 DC                  MOV         word ptr -0x24[BP],AX 
1062    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
1066    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
1069    74 10                     JE          L$139 
106B    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
106E    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
1072    89 C2                     MOV         DX,AX 
1074    33 DB                     XOR         BX,BX 
1076    B8 05 4F                  MOV         AX,0x4f05 
1079    CD 10                     INT         0x10 
107B                          L$139:
107B    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
107E    8B 4E DC                  MOV         CX,word ptr -0x24[BP] 
1081    E9 01 FF                  JMP         L$132 
1084                          L$140:
1084    FF 76 0A                  PUSH        word ptr 0xa[BP] 
1087    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
108B    39 D0                     CMP         AX,DX 
108D    74 0C                     JE          L$141 
108F    36 89 16 00 00            MOV         word ptr SS:short unsigned far CurrentVESABank,DX 
1094    33 DB                     XOR         BX,BX 
1096    B8 05 4F                  MOV         AX,0x4f05 
1099    CD 10                     INT         0x10 
109B                          L$141:
109B    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
109E    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
10A1    8B 47 12                  MOV         AX,word ptr 0x12[BX] 
10A4    8B 57 14                  MOV         DX,word ptr 0x14[BX] 
10A7                          L$142:
10A7    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
10AA    B9 00 A0                  MOV         CX,0xa000 
10AD    9A 00 00 00 00            CALL        memcpy_ 
10B2    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
10B5    3B 46 E2                  CMP         AX,word ptr -0x1e[BP] 
10B8    77 03                     JA          L$143 
10BA    E9 55 01                  JMP         L$152 
10BD                          L$143:
10BD    B8 00 00                  MOV         AX,0x0000 
10C0    2B 46 F4                  SUB         AX,word ptr -0xc[BP] 
10C3    89 46 E8                  MOV         word ptr -0x18[BP],AX 
10C6    50                        PUSH        AX 
10C7    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
10CA    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
10CD    8B 47 12                  MOV         AX,word ptr 0x12[BX] 
10D0    89 46 D2                  MOV         word ptr -0x2e[BP],AX 
10D3    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
10D6    89 46 E0                  MOV         word ptr -0x20[BP],AX 
10D9    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
10DD    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
10E0    74 10                     JE          L$144 
10E2    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
10E5    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
10E9    89 C2                     MOV         DX,AX 
10EB    33 DB                     XOR         BX,BX 
10ED    B8 05 4F                  MOV         AX,0x4f05 
10F0    CD 10                     INT         0x10 
10F2                          L$144:
10F2    8B 5E D2                  MOV         BX,word ptr -0x2e[BP] 
10F5    8B 4E E0                  MOV         CX,word ptr -0x20[BP] 
10F8    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
10FB    BA 00 A0                  MOV         DX,0xa000 
10FE    9A 00 00 00 00            CALL        memcpy_ 
1103    31 C0                     XOR         AX,AX 
1105    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
1108    01 56 F4                  ADD         word ptr -0xc[BP],DX 
110B    11 46 F8                  ADC         word ptr -0x8[BP],AX 
110E    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1111    29 D0                     SUB         AX,DX 
1113    50                        PUSH        AX 
1114    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
1117    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
111A    8B 57 12                  MOV         DX,word ptr 0x12[BX] 
111D    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
1120    89 46 D4                  MOV         word ptr -0x2c[BP],AX 
1123    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1126    01 D0                     ADD         AX,DX 
1128    89 46 CC                  MOV         word ptr -0x34[BP],AX 
112B    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
112F    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
1132    74 10                     JE          L$145 
1134    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1137    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
113B    89 C2                     MOV         DX,AX 
113D    33 DB                     XOR         BX,BX 
113F    B8 05 4F                  MOV         AX,0x4f05 
1142    CD 10                     INT         0x10 
1144                          L$145:
1144    8B 5E CC                  MOV         BX,word ptr -0x34[BP] 
1147    8B 4E D4                  MOV         CX,word ptr -0x2c[BP] 
114A                          L$146:
114A    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
114D    BA 00 A0                  MOV         DX,0xa000 
1150    9A 00 00 00 00            CALL        memcpy_ 
1155    FF 4E EE                  DEC         word ptr -0x12[BP] 
1158                          L$147:
1158    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
115B    3B 46 C4                  CMP         AX,word ptr -0x3c[BP] 
115E    7D 03                     JGE         L$148 
1160    E9 30 FA                  JMP         L$101 
1163                          L$148:
1163    89 C3                     MOV         BX,AX 
1165    03 5E 0C                  ADD         BX,word ptr 0xc[BP] 
1168    D1 E3                     SHL         BX,0x01 
116A    D1 E3                     SHL         BX,0x01 
116C    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
116F    8B 76 C8                  MOV         SI,word ptr -0x38[BP] 
1172    C5 44 0E                  LDS         AX,dword ptr 0xe[SI] 
1175    01 C3                     ADD         BX,AX 
1177    8B 17                     MOV         DX,word ptr [BX] 
1179    89 56 F6                  MOV         word ptr -0xa[BP],DX 
117C    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
117F    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1182    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
1185    D1 E3                     SHL         BX,0x01 
1187    D1 E3                     SHL         BX,0x01 
1189    01 C3                     ADD         BX,AX 
118B    8B 07                     MOV         AX,word ptr [BX] 
118D    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1190    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1193    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1196    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1199    3B 46 E2                  CMP         AX,word ptr -0x1e[BP] 
119C    77 03                     JA          L$149 
119E    E9 E3 FE                  JMP         L$140 
11A1                          L$149:
11A1    B8 00 00                  MOV         AX,0x0000 
11A4    2B 46 F6                  SUB         AX,word ptr -0xa[BP] 
11A7    89 46 EA                  MOV         word ptr -0x16[BP],AX 
11AA    50                        PUSH        AX 
11AB    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
11AF    39 D0                     CMP         AX,DX 
11B1    74 0C                     JE          L$150 
11B3    36 89 16 00 00            MOV         word ptr SS:short unsigned far CurrentVESABank,DX 
11B8    33 DB                     XOR         BX,BX 
11BA    B8 05 4F                  MOV         AX,0x4f05 
11BD    CD 10                     INT         0x10 
11BF                          L$150:
11BF    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
11C2    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
11C5    8B 47 12                  MOV         AX,word ptr 0x12[BX] 
11C8    8B 57 14                  MOV         DX,word ptr 0x14[BX] 
11CB    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
11CE    B9 00 A0                  MOV         CX,0xa000 
11D1    9A 00 00 00 00            CALL        memcpy_ 
11D6    31 C0                     XOR         AX,AX 
11D8    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
11DB    01 56 F6                  ADD         word ptr -0xa[BP],DX 
11DE    11 46 FE                  ADC         word ptr -0x2[BP],AX 
11E1    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
11E4    29 D0                     SUB         AX,DX 
11E6    50                        PUSH        AX 
11E7    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
11EB    3B 46 FE                  CMP         AX,word ptr -0x2[BP] 
11EE    74 10                     JE          L$151 
11F0    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
11F3    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
11F7    89 C2                     MOV         DX,AX 
11F9    33 DB                     XOR         BX,BX 
11FB    B8 05 4F                  MOV         AX,0x4f05 
11FE    CD 10                     INT         0x10 
1200                          L$151:
1200    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
1203    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
1206    8B 47 12                  MOV         AX,word ptr 0x12[BX] 
1209    8B 57 14                  MOV         DX,word ptr 0x14[BX] 
120C    03 46 EA                  ADD         AX,word ptr -0x16[BP] 
120F    E9 95 FE                  JMP         L$142 
1212                          L$152:
1212    FF 76 0A                  PUSH        word ptr 0xa[BP] 
1215    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
1218    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
121B    8B 47 12                  MOV         AX,word ptr 0x12[BX] 
121E    89 46 DE                  MOV         word ptr -0x22[BP],AX 
1221    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
1224    89 46 D0                  MOV         word ptr -0x30[BP],AX 
1227    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
122B    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
122E    74 10                     JE          L$153 
1230    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1233    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
1237    89 C2                     MOV         DX,AX 
1239    33 DB                     XOR         BX,BX 
123B    B8 05 4F                  MOV         AX,0x4f05 
123E    CD 10                     INT         0x10 
1240                          L$153:
1240    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
1243    8B 4E D0                  MOV         CX,word ptr -0x30[BP] 
1246    E9 01 FF                  JMP         L$146 

Routine Size: 959 bytes,    Routine Base: SurfVESA_TEXT + 0E8A

1249                          void far DrawSurface_8BPP_VESA::DrawCursor( MouseCursorData far *, int, int ):
1249    56                        PUSH        SI 
124A    57                        PUSH        DI 
124B    55                        PUSH        BP 
124C    89 E5                     MOV         BP,SP 
124E    83 EC 2A                  SUB         SP,0x002a 
1251    50                        PUSH        AX 
1252    52                        PUSH        DX 
1253    53                        PUSH        BX 
1254    51                        PUSH        CX 
1255    8E DA                     MOV         DS,DX 
1257    89 C3                     MOV         BX,AX 
1259    8B 5F 0A                  MOV         BX,word ptr 0xa[BX] 
125C    89 C6                     MOV         SI,AX 
125E    8E 5C 0C                  MOV         DS,word ptr 0xc[SI] 
1261    FF 5F 28                  CALL        dword ptr 0x28[BX] 
1264    8E D9                     MOV         DS,CX 
1266    8B 5E D0                  MOV         BX,word ptr -0x30[BP] 
1269    8B 47 40                  MOV         AX,word ptr 0x40[BX] 
126C    29 46 0A                  SUB         word ptr 0xa[BP],AX 
126F    8B 47 42                  MOV         AX,word ptr 0x42[BX] 
1272    29 46 0C                  SUB         word ptr 0xc[BP],AX 
1275    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1278    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
127B    89 F3                     MOV         BX,SI 
127D    89 87 16 01               MOV         word ptr 0x116[BX],AX 
1281    85 C0                     TEST        AX,AX 
1283    7D 06                     JGE         L$154 
1285    C7 87 16 01 00 00         MOV         word ptr 0x116[BX],0x0000 
128B                          L$154:
128B    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
128E    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
1291    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
1294    2D 10 00                  SUB         AX,0x0010 
1297    3B 87 16 01               CMP         AX,word ptr 0x116[BX] 
129B    7D 04                     JGE         L$155 
129D    89 87 16 01               MOV         word ptr 0x116[BX],AX 
12A1                          L$155:
12A1    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
12A4    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
12A7    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
12AA    89 87 18 01               MOV         word ptr 0x118[BX],AX 
12AE    85 C0                     TEST        AX,AX 
12B0    7D 06                     JGE         L$156 
12B2    C7 87 18 01 00 00         MOV         word ptr 0x118[BX],0x0000 
12B8                          L$156:
12B8    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
12BB    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
12BE    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
12C1    2D 10 00                  SUB         AX,0x0010 
12C4    3B 87 18 01               CMP         AX,word ptr 0x118[BX] 
12C8    7D 04                     JGE         L$157 
12CA    89 87 18 01               MOV         word ptr 0x118[BX],AX 
12CE                          L$157:
12CE    C7 46 D6 F0 FF            MOV         word ptr -0x2a[BP],0xfff0 
12D3    8B 46 D2                  MOV         AX,word ptr -0x2e[BP] 
12D6    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
12D9    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
12DC    83 C3 16                  ADD         BX,0x0016 
12DF    89 5E FA                  MOV         word ptr -0x6[BP],BX 
12E2    C7 46 E8 00 00            MOV         word ptr -0x18[BP],0x0000 
12E7    EB 38                     JMP         L$161 
12E9                          L$158:
12E9    B8 10 00                  MOV         AX,0x0010 
12EC    50                        PUSH        AX 
12ED    36 3B 16 00 00            CMP         DX,word ptr SS:short unsigned far CurrentVESABank 
12F2    74 0C                     JE          L$159 
12F4    36 89 16 00 00            MOV         word ptr SS:short unsigned far CurrentVESABank,DX 
12F9    33 DB                     XOR         BX,BX 
12FB    B8 05 4F                  MOV         AX,0x4f05 
12FE    CD 10                     INT         0x10 
1300                          L$159:
1300    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
1303    B9 00 A0                  MOV         CX,0xa000 
1306    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1309    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
130C    9A 00 00 00 00            CALL        memcpy_ 
1311    83 46 FA 10               ADD         word ptr -0x6[BP],0x0010 
1315                          L$160:
1315    FF 46 E8                  INC         word ptr -0x18[BP] 
1318    83 7E E8 10               CMP         word ptr -0x18[BP],0x0010 
131C    7C 03                     JL          L$161 
131E    E9 B0 00                  JMP         L$164 
1321                          L$161:
1321    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
1324    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
1327    8B 87 18 01               MOV         AX,word ptr 0x118[BX] 
132B    03 46 E8                  ADD         AX,word ptr -0x18[BP] 
132E    D1 E0                     SHL         AX,0x01 
1330    D1 E0                     SHL         AX,0x01 
1332    8B 5F 0E                  MOV         BX,word ptr 0xe[BX] 
1335    8B 76 D4                  MOV         SI,word ptr -0x2c[BP] 
1338    8E 5C 10                  MOV         DS,word ptr 0x10[SI] 
133B    01 C3                     ADD         BX,AX 
133D    8E 46 D2                  MOV         ES,word ptr -0x2e[BP] 
1340    26 8B 84 16 01            MOV         AX,word ptr ES:0x116[SI] 
1345    31 D2                     XOR         DX,DX 
1347    03 07                     ADD         AX,word ptr [BX] 
1349    13 57 02                  ADC         DX,word ptr 0x2[BX] 
134C    89 46 F2                  MOV         word ptr -0xe[BP],AX 
134F    89 56 F6                  MOV         word ptr -0xa[BP],DX 
1352    3B 46 D6                  CMP         AX,word ptr -0x2a[BP] 
1355    76 92                     JBE         L$158 
1357    BB 00 00                  MOV         BX,0x0000 
135A    29 C3                     SUB         BX,AX 
135C    89 5E F4                  MOV         word ptr -0xc[BP],BX 
135F    53                        PUSH        BX 
1360    36 3B 16 00 00            CMP         DX,word ptr SS:short unsigned far CurrentVESABank 
1365    74 0C                     JE          L$162 
1367    36 89 16 00 00            MOV         word ptr SS:short unsigned far CurrentVESABank,DX 
136C    33 DB                     XOR         BX,BX 
136E    B8 05 4F                  MOV         AX,0x4f05 
1371    CD 10                     INT         0x10 
1373                          L$162:
1373    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
1376    B9 00 A0                  MOV         CX,0xa000 
1379    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
137C    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
137F    9A 00 00 00 00            CALL        memcpy_ 
1384    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1387    01 46 FA                  ADD         word ptr -0x6[BP],AX 
138A    31 C0                     XOR         AX,AX 
138C    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
138F    01 56 F2                  ADD         word ptr -0xe[BP],DX 
1392    11 46 F6                  ADC         word ptr -0xa[BP],AX 
1395    B8 10 00                  MOV         AX,0x0010 
1398    29 D0                     SUB         AX,DX 
139A    50                        PUSH        AX 
139B    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
139F    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
13A2    74 10                     JE          L$163 
13A4    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
13A7    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
13AB    89 C2                     MOV         DX,AX 
13AD    33 DB                     XOR         BX,BX 
13AF    B8 05 4F                  MOV         AX,0x4f05 
13B2    CD 10                     INT         0x10 
13B4                          L$163:
13B4    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
13B7    B9 00 A0                  MOV         CX,0xa000 
13BA    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
13BD    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
13C0    9A 00 00 00 00            CALL        memcpy_ 
13C5    B8 10 00                  MOV         AX,0x0010 
13C8    2B 46 F4                  SUB         AX,word ptr -0xc[BP] 
13CB    01 46 FA                  ADD         word ptr -0x6[BP],AX 
13CE    E9 44 FF                  JMP         L$160 
13D1                          L$164:
13D1    C7 46 E0 10 00            MOV         word ptr -0x20[BP],0x0010 
13D6    8B 5E D0                  MOV         BX,word ptr -0x30[BP] 
13D9    89 5E EC                  MOV         word ptr -0x14[BP],BX 
13DC    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
13DF    89 46 DE                  MOV         word ptr -0x22[BP],AX 
13E2    C7 46 DC 00 00            MOV         word ptr -0x24[BP],0x0000 
13E7    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
13EA    85 C0                     TEST        AX,AX 
13EC    7D 0B                     JGE         L$165 
13EE    89 46 DC                  MOV         word ptr -0x24[BP],AX 
13F1    F7 5E DC                  NEG         word ptr -0x24[BP] 
13F4    C7 46 0A 00 00            MOV         word ptr 0xa[BP],0x0000 
13F9                          L$165:
13F9    FF 4E E0                  DEC         word ptr -0x20[BP] 
13FC    83 7E E0 FF               CMP         word ptr -0x20[BP],0xffff 
1400    75 03                     JNE         L$167 
1402                          L$166:
1402    E9 8E F7                  JMP         L$101 
1405                          L$167:
1405    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
1408    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
140B    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
140E    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
1411    7D EF                     JGE         L$166 
1413    85 C0                     TEST        AX,AX 
1415    7C 48                     JL          L$168 
1417    89 C3                     MOV         BX,AX 
1419    D1 E3                     SHL         BX,0x01 
141B    D1 E3                     SHL         BX,0x01 
141D    8B 76 D4                  MOV         SI,word ptr -0x2c[BP] 
1420    C5 44 0E                  LDS         AX,dword ptr 0xe[SI] 
1423    01 C3                     ADD         BX,AX 
1425    31 C0                     XOR         AX,AX 
1427    8B 17                     MOV         DX,word ptr [BX] 
1429    03 56 0A                  ADD         DX,word ptr 0xa[BP] 
142C    13 47 02                  ADC         AX,word ptr 0x2[BX] 
142F    89 56 F0                  MOV         word ptr -0x10[BP],DX 
1432    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1435    C7 46 EA 00 80            MOV         word ptr -0x16[BP],0x8000 
143A    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
143D    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
1440    8B 07                     MOV         AX,word ptr [BX] 
1442    89 46 DA                  MOV         word ptr -0x26[BP],AX 
1445    8B 47 20                  MOV         AX,word ptr 0x20[BX] 
1448    89 46 D8                  MOV         word ptr -0x28[BP],AX 
144B    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
144E    89 46 EE                  MOV         word ptr -0x12[BP],AX 
1451    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
1454    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
1457    C7 46 E6 00 00            MOV         word ptr -0x1a[BP],0x0000 
145C    E9 88 00                  JMP         L$177 
145F                          L$168:
145F    83 46 EC 02               ADD         word ptr -0x14[BP],0x0002 
1463    FF 46 0C                  INC         word ptr 0xc[BP] 
1466    EB 91                     JMP         L$165 
1468                          L$169:
1468    85 C0                     TEST        AX,AX 
146A    7C 61                     JL          L$174 
146C    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
146F    85 46 EA                  TEST        word ptr -0x16[BP],AX 
1472    75 59                     JNE         L$174 
1474    8B 46 D8                  MOV         AX,word ptr -0x28[BP] 
1477    85 46 EA                  TEST        word ptr -0x16[BP],AX 
147A    74 27                     JE          L$171 
147C    C6 46 FE 0F               MOV         byte ptr -0x2[BP],0x0f 
1480    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
1484    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
1487    74 10                     JE          L$170 
1489    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
148C    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
1490    89 C2                     MOV         DX,AX 
1492    33 DB                     XOR         BX,BX 
1494    B8 05 4F                  MOV         AX,0x4f05 
1497    CD 10                     INT         0x10 
1499                          L$170:
1499    B8 00 A0                  MOV         AX,0xa000 
149C    8E D8                     MOV         DS,AX 
149E    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
14A1    EB 25                     JMP         L$173 
14A3                          L$171:
14A3    C6 46 FC 00               MOV         byte ptr -0x4[BP],0x00 
14A7    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
14AB    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
14AE    74 10                     JE          L$172 
14B0    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
14B3    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
14B7    89 C2                     MOV         DX,AX 
14B9    33 DB                     XOR         BX,BX 
14BB    B8 05 4F                  MOV         AX,0x4f05 
14BE    CD 10                     INT         0x10 
14C0                          L$172:
14C0    B8 00 A0                  MOV         AX,0xa000 
14C3    8E D8                     MOV         DS,AX 
14C5    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
14C8                          L$173:
14C8    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
14CB    88 07                     MOV         byte ptr [BX],AL 
14CD                          L$174:
14CD    FF 46 EE                  INC         word ptr -0x12[BP] 
14D0    83 46 F0 01               ADD         word ptr -0x10[BP],0x0001 
14D4    83 56 F8 00               ADC         word ptr -0x8[BP],0x0000 
14D8                          L$175:
14D8    D1 6E EA                  SHR         word ptr -0x16[BP],0x01 
14DB    FF 46 E6                  INC         word ptr -0x1a[BP] 
14DE    83 7E E6 10               CMP         word ptr -0x1a[BP],0x0010 
14E2    7C 03                     JL          L$177 
14E4                          L$176:
14E4    E9 78 FF                  JMP         L$168 
14E7                          L$177:
14E7    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
14EA    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
14ED    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
14F0    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
14F3    7D EF                     JGE         L$176 
14F5    83 7E E2 00               CMP         word ptr -0x1e[BP],0x0000 
14F9    75 03                     JNE         L$178 
14FB    E9 6A FF                  JMP         L$169 
14FE                          L$178:
14FE    FF 4E E2                  DEC         word ptr -0x1e[BP] 
1501    EB D5                     JMP         L$175 

Routine Size: 698 bytes,    Routine Base: SurfVESA_TEXT + 1249

1503                          void far DrawSurface_8BPP_VESA::HideCursor():
1503    53                        PUSH        BX 
1504    51                        PUSH        CX 
1505    56                        PUSH        SI 
1506    57                        PUSH        DI 
1507    55                        PUSH        BP 
1508    89 E5                     MOV         BP,SP 
150A    83 EC 1A                  SUB         SP,0x001a 
150D    50                        PUSH        AX 
150E    52                        PUSH        DX 
150F    8E DA                     MOV         DS,DX 
1511    89 C3                     MOV         BX,AX 
1513    83 BF 16 01 00            CMP         word ptr 0x116[BX],0x0000 
1518    7C 15                     JL          L$179 
151A    C7 46 EE F0 FF            MOV         word ptr -0x12[BP],0xfff0 
151F    89 56 F4                  MOV         word ptr -0xc[BP],DX 
1522    05 16 00                  ADD         AX,0x0016 
1525    89 46 FE                  MOV         word ptr -0x2[BP],AX 
1528    C7 46 F6 00 00            MOV         word ptr -0xa[BP],0x0000 
152D    EB 0F                     JMP         L$181 
152F                          L$179:
152F    E9 1D 01                  JMP         L$188 
1532                          L$180:
1532    FF 46 F6                  INC         word ptr -0xa[BP] 
1535    83 7E F6 10               CMP         word ptr -0xa[BP],0x0010 
1539    7C 03                     JL          L$181 
153B    E9 05 01                  JMP         L$187 
153E                          L$181:
153E    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
1541    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
1544    8B 87 18 01               MOV         AX,word ptr 0x118[BX] 
1548    03 46 F6                  ADD         AX,word ptr -0xa[BP] 
154B    D1 E0                     SHL         AX,0x01 
154D    D1 E0                     SHL         AX,0x01 
154F    C5 57 0E                  LDS         DX,dword ptr 0xe[BX] 
1552    89 D3                     MOV         BX,DX 
1554    01 C3                     ADD         BX,AX 
1556    8E 46 E2                  MOV         ES,word ptr -0x1e[BP] 
1559    8B 76 E4                  MOV         SI,word ptr -0x1c[BP] 
155C    26 8B 84 16 01            MOV         AX,word ptr ES:0x116[SI] 
1561    31 D2                     XOR         DX,DX 
1563    03 07                     ADD         AX,word ptr [BX] 
1565    13 57 02                  ADC         DX,word ptr 0x2[BX] 
1568    89 46 F8                  MOV         word ptr -0x8[BP],AX 
156B    89 56 FA                  MOV         word ptr -0x6[BP],DX 
156E    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
1571    77 03                     JA          L$182 
1573    E9 92 00                  JMP         L$185 
1576                          L$182:
1576    BB 00 00                  MOV         BX,0x0000 
1579    29 C3                     SUB         BX,AX 
157B    89 5E FC                  MOV         word ptr -0x4[BP],BX 
157E    53                        PUSH        BX 
157F    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
1582    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
1585    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1588    89 46 E8                  MOV         word ptr -0x18[BP],AX 
158B    36 3B 16 00 00            CMP         DX,word ptr SS:short unsigned far CurrentVESABank 
1590    74 0C                     JE          L$183 
1592    36 89 16 00 00            MOV         word ptr SS:short unsigned far CurrentVESABank,DX 
1597    33 DB                     XOR         BX,BX 
1599    B8 05 4F                  MOV         AX,0x4f05 
159C    CD 10                     INT         0x10 
159E                          L$183:
159E    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
15A1    8B 4E E8                  MOV         CX,word ptr -0x18[BP] 
15A4    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
15A7    BA 00 A0                  MOV         DX,0xa000 
15AA    9A 00 00 00 00            CALL        memcpy_ 
15AF    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
15B2    01 46 FE                  ADD         word ptr -0x2[BP],AX 
15B5    31 C0                     XOR         AX,AX 
15B7    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
15BA    01 56 F8                  ADD         word ptr -0x8[BP],DX 
15BD    11 46 FA                  ADC         word ptr -0x6[BP],AX 
15C0    B8 10 00                  MOV         AX,0x0010 
15C3    29 D0                     SUB         AX,DX 
15C5    50                        PUSH        AX 
15C6    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
15C9    89 46 EC                  MOV         word ptr -0x14[BP],AX 
15CC    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
15CF    89 46 F0                  MOV         word ptr -0x10[BP],AX 
15D2    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
15D6    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
15D9    74 10                     JE          L$184 
15DB    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
15DE    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
15E2    89 C2                     MOV         DX,AX 
15E4    33 DB                     XOR         BX,BX 
15E6    B8 05 4F                  MOV         AX,0x4f05 
15E9    CD 10                     INT         0x10 
15EB                          L$184:
15EB    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
15EE    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
15F1    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
15F4    BA 00 A0                  MOV         DX,0xa000 
15F7    9A 00 00 00 00            CALL        memcpy_ 
15FC    B8 10 00                  MOV         AX,0x0010 
15FF    2B 46 FC                  SUB         AX,word ptr -0x4[BP] 
1602    01 46 FE                  ADD         word ptr -0x2[BP],AX 
1605    E9 2A FF                  JMP         L$180 
1608                          L$185:
1608    B8 10 00                  MOV         AX,0x0010 
160B    50                        PUSH        AX 
160C    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
160F    89 46 EA                  MOV         word ptr -0x16[BP],AX 
1612    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1615    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1618    36 3B 16 00 00            CMP         DX,word ptr SS:short unsigned far CurrentVESABank 
161D    74 0C                     JE          L$186 
161F    36 89 16 00 00            MOV         word ptr SS:short unsigned far CurrentVESABank,DX 
1624    33 DB                     XOR         BX,BX 
1626    B8 05 4F                  MOV         AX,0x4f05 
1629    CD 10                     INT         0x10 
162B                          L$186:
162B    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
162E    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
1631    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1634    BA 00 A0                  MOV         DX,0xa000 
1637    9A 00 00 00 00            CALL        memcpy_ 
163C    83 46 FE 10               ADD         word ptr -0x2[BP],0x0010 
1640    E9 EF FE                  JMP         L$180 
1643                          L$187:
1643    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
1646    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
1649    C7 87 16 01 FF FF         MOV         word ptr 0x116[BX],0xffff 
164F                          L$188:
164F    89 EC                     MOV         SP,BP 
1651    5D                        POP         BP 
1652    5F                        POP         DI 
1653    5E                        POP         SI 
1654    59                        POP         CX 
1655    5B                        POP         BX 
1656    CB                        RETF        

Routine Size: 340 bytes,    Routine Base: SurfVESA_TEXT + 1503

No disassembly errors

List of external references

SYMBOL
-------
char unsigned far grab[]0C94 0CC0 0CEC 
char unsigned far inner[]
			0C1A 0C2F 0D4A 
char unsigned far widgetEdge[]
			0C49 0D30 
char unsigned far widgetInner[]
			0C6F 0C7A 0CAA 0CD6 0D02 
memcpy_			0B3F 0EE9 0F3A 0F8C 100D 10AE 10FF 1151 11D2 130D 1380 13C1 15AB 15F8 1638 
memset_			014C 01B5 0367 03D3 0E11 0E54 
short unsigned far CurrentVESABank
			012F 0136 016B 0177 0198 019F 024C 0253 034A 0351 0386 0392 03B6 03BD 0648 0654 085A 0866 094D 0959 09B8 09C4 0A8F 0A9B 0B22 0B29 0B7B 0B88 0DED 0DF9 0E30 0E3C 0E6B 0E77 0EBF 0ECB 0F16 0F22 0F68 0F74 0FE3 0FEF 1024 1030 1064 1070 1089 1092 10DB 10E7 112D 1139 11AD 11B6 11E9 11F5 1229 1235 12F0 12F7 1363 136A 139D 13A9 1482 148E 14A9 14B5 158E 1595 15D4 15E0 161B 1622 
VideoDriver far * far Platform::video
			0D7C 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			07BF 07EF 08AD 08DD 
void far * far operator new []( int unsigned )
			003D 004E 
void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int )
			0C24 0C39 0C53 0C84 0C9E 0CB4 0CCA 0CE0 0CF6 0D0C 0D3A 0D54 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000048 bytes
0000                          short unsigned far CurrentVESABank:
0000    FF FF 00 00 00 00 00 00                         ........
0008                          char unsigned far widgetEdge[]:
0008    00 0F 0F 00 00 00 00 00 00 00 00 00 00 0F 0F 00 ................
0018                          char unsigned far inner[]:
0018    00 0F 0F 0F 0F 0F 0F 0F 0F 0F 0F 0F 0F 0F 0F 00 ................
0028                          char unsigned far widgetInner[]:
0028    00 0F 00 0F 0F 0F 0F 0F 0F 0F 0F 0F 0F 00 0F 00 ................
0038                          char unsigned far grab[]:
0038    00 0F 00 0F 00 00 00 00 00 00 00 00 0F 00 0F 00 ................

Segment: _BSS PARA USE16 00000010 bytes
0000                          char unsigned far edge[]:

BSS Size: 16 bytes

Segment: SurfVESA_DATA1 WORD USE16 00000000 bytes

File contains no line numbers.
Comdat: void far DrawSurface::ScrollScreen( int, int, int, int ) SEGMENT ANY 'SurfVESA_TEXT' 00000007 bytes
0000                          L$189:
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
Comdat: void far DrawSurface::DrawCursor( MouseCursorData far *, int, int ) SEGMENT ANY 'SurfVESA_TEXT' 00000007 bytes
0000                          L$190:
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
Comdat: void far DrawSurface::HideCursor() SEGMENT ANY 'SurfVESA_TEXT' 00000001 bytes
0000                          L$191:
0000                          void far DrawSurface::HideCursor():
0000    CB                        RETF        

Routine Size: 1 bytes,    Routine Base: W?HideCursor$:DrawSurface$f()v + 0000

No disassembly errors

List of external references

SYMBOL
-------

Segment: SurfVESA_DATA2 BYTE USE16 0000006C bytes
0000                          L$192:
0000    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
0010    72 66 56 45 53 41 2E 63 70 70 00                rfVESA.cpp.
001B                          L$193:
001B    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
002B    72 66 56 45 53 41 2E 63 70 70 00                rfVESA.cpp.
0036                          L$194:
0036    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
0046    72 66 56 45 53 41 2E 63 70 70 00                rfVESA.cpp.
0051                          L$195:
0051    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
0061    72 66 56 45 53 41 2E 63 70 70 00                rfVESA.cpp.

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'SurfVESA_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004                          L$196:
0004    00 00 00 00                                     DD	void far DrawSurface::Clear()
0008    00 00 00 00                                     DD	void far DrawSurface::HLine( DrawContext far &, int, int, int, char unsigned )
000C    00 00 00 00                                     DD	void far DrawSurface::VLine( DrawContext far &, int, int, int, char unsigned )
0010    00 00 00 00                                     DD	void far DrawSurface::FillRect( DrawContext far &, int, int, int, int, char unsigned )
0014    00 00 00 00                                     DD	void far DrawSurface::InvertRect( DrawContext far &, int, int, int, int )
0018    00 00 00 00                                     DD	void far DrawSurface::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type )
001C    00 00 00 00                                     DD	void far DrawSurface::BlitImage( DrawContext far &, Image far *, int, int )
0020    00 00 00 00                                     DD	void far DrawSurface::VerticalScrollBar( DrawContext far &, int, int, int, int, int )
0024    00 00 00 00                                     DD	L$189
0028    00 00 00 00                                     DD	L$190
002C    00 00 00 00                                     DD	L$191

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'SurfVESA_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004                          L$197:
0004    00 00 00 00                                     DD	void far DrawSurface_8BPP_VESA::Clear()
0008    00 00 00 00                                     DD	void far DrawSurface_8BPP_VESA::HLine( DrawContext far &, int, int, int, char unsigned )
000C    00 00 00 00                                     DD	void far DrawSurface_8BPP_VESA::VLine( DrawContext far &, int, int, int, char unsigned )
0010    00 00 00 00                                     DD	void far DrawSurface_8BPP_VESA::FillRect( DrawContext far &, int, int, int, int, char unsigned )
0014    00 00 00 00                                     DD	void far DrawSurface_8BPP_VESA::InvertRect( DrawContext far &, int, int, int, int )
0018    00 00 00 00                                     DD	void far DrawSurface_8BPP_VESA::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type )
001C    00 00 00 00                                     DD	void far DrawSurface_8BPP_VESA::BlitImage( DrawContext far &, Image far *, int, int )
0020    00 00 00 00                                     DD	void far DrawSurface_8BPP_VESA::VerticalScrollBar( DrawContext far &, int, int, int, int, int )
0024    00 00 00 00                                     DD	void far DrawSurface_8BPP_VESA::ScrollScreen( int, int, int, int )
0028    00 00 00 00                                     DD	void far DrawSurface_8BPP_VESA::DrawCursor( MouseCursorData far *, int, int )
002C    00 00 00 00                                     DD	void far DrawSurface_8BPP_VESA::HideCursor()

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
far DrawSurface_8BPP_VESA::DrawSurface_8BPP_VESA( int, int )
			SurfVESA_TEXT		00000000
short unsigned far CurrentVESABank
			_DATA			00000000
void far DrawSurface_8BPP_VESA::BlitImage( DrawContext far &, Image far *, int, int )
			SurfVESA_TEXT		000006DA
void far DrawSurface_8BPP_VESA::Clear()
			SurfVESA_TEXT		00000D6D
void far DrawSurface_8BPP_VESA::DrawCursor( MouseCursorData far *, int, int )
			SurfVESA_TEXT		00001249
void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int )
			SurfVESA_TEXT		00000AC3
void far DrawSurface_8BPP_VESA::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type )
			SurfVESA_TEXT		000003E8
void far DrawSurface_8BPP_VESA::FillRect( DrawContext far &, int, int, int, int, char unsigned )
			SurfVESA_TEXT		0000026E
void far DrawSurface_8BPP_VESA::HideCursor()
			SurfVESA_TEXT		00001503
void far DrawSurface_8BPP_VESA::HLine( DrawContext far &, int, int, int, char unsigned )
			SurfVESA_TEXT		0000009E
void far DrawSurface_8BPP_VESA::InvertRect( DrawContext far &, int, int, int, int )
			SurfVESA_TEXT		000009D9
void far DrawSurface_8BPP_VESA::ScrollScreen( int, int, int, int )
			SurfVESA_TEXT		00000E8A
void far DrawSurface_8BPP_VESA::VerticalScrollBar( DrawContext far &, int, int, int, int, int )
			SurfVESA_TEXT		00000B9B
void far DrawSurface_8BPP_VESA::VLine( DrawContext far &, int, int, int, char unsigned )
			SurfVESA_TEXT		000001C1
