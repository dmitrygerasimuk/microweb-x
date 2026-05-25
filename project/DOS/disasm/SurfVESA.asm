Module: F:\DOS\MICROWEB\dev\src\DOS\SurfVESA.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: SurfVESA_TEXT BYTE USE16 000017C9 bytes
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
0014    C7 44 0A 04 00            MOV         word ptr 0xa[SI],offset L$210 
0019    C7 44 0C 00 00            MOV         word ptr 0xc[SI],void (far * const far __vftbl[])() 
001E    C7 44 0A 04 00            MOV         word ptr 0xa[SI],offset L$211 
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
06DF    83 EC 60                  SUB         SP,0x0060 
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
0709    26 8B 14                  MOV         DX,word ptr ES:[SI] 
070C    26 8B 44 02               MOV         AX,word ptr ES:0x2[SI] 
0710    C7 46 DC 00 00            MOV         word ptr -0x24[BP],0x0000 
0715    C7 46 DE 00 00            MOV         word ptr -0x22[BP],0x0000 
071A    89 56 EE                  MOV         word ptr -0x12[BP],DX 
071D    89 46 EC                  MOV         word ptr -0x14[BP],AX 
0720    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
0723    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
0726    7D 14                     JGE         L$61 
0728    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
072B    2B 46 0E                  SUB         AX,word ptr 0xe[BP] 
072E    89 46 DC                  MOV         word ptr -0x24[BP],AX 
0731    29 C2                     SUB         DX,AX 
0733    89 56 EE                  MOV         word ptr -0x12[BP],DX 
0736    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0739    89 46 0E                  MOV         word ptr 0xe[BP],AX 
073C                          L$61:
073C    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
073F    03 46 EE                  ADD         AX,word ptr -0x12[BP] 
0742    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
0745    7E 09                     JLE         L$62 
0747    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
074A    2B 46 0E                  SUB         AX,word ptr 0xe[BP] 
074D    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0750                          L$62:
0750    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0753    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0756    7D 12                     JGE         L$63 
0758    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
075B    2B 46 10                  SUB         AX,word ptr 0x10[BP] 
075E    01 46 DE                  ADD         word ptr -0x22[BP],AX 
0761    29 46 EC                  SUB         word ptr -0x14[BP],AX 
0764    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0767    89 46 10                  MOV         word ptr 0x10[BP],AX 
076A                          L$63:
076A    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
076D    03 46 EC                  ADD         AX,word ptr -0x14[BP] 
0770    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0773    7E 09                     JLE         L$64 
0775    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
0778    2B 46 10                  SUB         AX,word ptr 0x10[BP] 
077B    89 46 EC                  MOV         word ptr -0x14[BP],AX 
077E                          L$64:
077E    83 7E EE 00               CMP         word ptr -0x12[BP],0x0000 
0782    7F 03                     JG          L$66 
0784                          L$65:
0784    E9 32 FA                  JMP         L$13 
0787                          L$66:
0787    83 7E EC 00               CMP         word ptr -0x14[BP],0x0000 
078B    7E F7                     JLE         L$65 
078D    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0790    8A 47 06                  MOV         AL,byte ptr 0x6[BX] 
0793    3C 08                     CMP         AL,0x08 
0795    75 17                     JNE         L$67 
0797    B8 00 00                  MOV         AX,0x0000 
079A    2B 46 EE                  SUB         AX,word ptr -0x12[BP] 
079D    89 46 C0                  MOV         word ptr -0x40[BP],AX 
07A0    8A 47 14                  MOV         AL,byte ptr 0x14[BX] 
07A3    84 C0                     TEST        AL,AL 
07A5    75 0A                     JNE         L$68 
07A7    30 E4                     XOR         AH,AH 
07A9    89 46 E0                  MOV         word ptr -0x20[BP],AX 
07AC    EB 09                     JMP         L$70 
07AE                          L$67:
07AE    E9 41 02                  JMP         L$86 
07B1                          L$68:
07B1    E9 49 01                  JMP         L$77 
07B4                          L$69:
07B4    FF 46 E0                  INC         word ptr -0x20[BP] 
07B7                          L$70:
07B7    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
07BA    3B 46 EC                  CMP         AX,word ptr -0x14[BP] 
07BD    7D C5                     JGE         L$65 
07BF    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
07C2    05 08 00                  ADD         AX,0x0008 
07C5    BA 5D 01                  MOV         DX,0x015d 
07C8    52                        PUSH        DX 
07C9    BB 00 00                  MOV         BX,offset L$204 
07CC    B9 00 00                  MOV         CX,SurfVESA_DATA2 
07CF    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
07D2    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
07D7    89 C1                     MOV         CX,AX 
07D9    8E DA                     MOV         DS,DX 
07DB    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
07DE    03 46 E0                  ADD         AX,word ptr -0x20[BP] 
07E1    BA 07 00                  MOV         DX,0x0007 
07E4    F7 EA                     IMUL        DX 
07E6    89 C6                     MOV         SI,AX 
07E8    01 CE                     ADD         SI,CX 
07EA    16                        PUSH        SS 
07EB    07                        POP         ES 
07EC    8D 7E B0                  LEA         DI,-0x50[BP] 
07EF    A5                        MOVSW       
07F0    A5                        MOVSW       
07F1    A5                        MOVSW       
07F2    A4                        MOVSB       
07F3    8A 46 B0                  MOV         AL,byte ptr -0x50[BP] 
07F6    84 C0                     TEST        AL,AL 
07F8    76 8A                     JBE         L$65 
07FA    3C 04                     CMP         AL,0x04 
07FC    77 86                     JA          L$65 
07FE    B8 64 01                  MOV         AX,0x0164 
0801    50                        PUSH        AX 
0802    BB 1B 00                  MOV         BX,offset L$205 
0805    B9 00 00                  MOV         CX,SurfVESA_DATA2 
0808    8C D2                     MOV         DX,SS 
080A    8D 46 B0                  LEA         AX,-0x50[BP] 
080D    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0812    89 C3                     MOV         BX,AX 
0814    89 D0                     MOV         AX,DX 
0816    89 56 B8                  MOV         word ptr -0x48[BP],DX 
0819    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
081C    01 DA                     ADD         DX,BX 
081E    89 56 CE                  MOV         word ptr -0x32[BP],DX 
0821    8B 56 10                  MOV         DX,word ptr 0x10[BP] 
0824    03 56 E0                  ADD         DX,word ptr -0x20[BP] 
0827    D1 E2                     SHL         DX,0x01 
0829    D1 E2                     SHL         DX,0x01 
082B    8E 5E 9C                  MOV         DS,word ptr -0x64[BP] 
082E    8B 5E 9E                  MOV         BX,word ptr -0x62[BP] 
0831    8B 5F 0E                  MOV         BX,word ptr 0xe[BX] 
0834    8B 76 9E                  MOV         SI,word ptr -0x62[BP] 
0837    8E 5C 10                  MOV         DS,word ptr 0x10[SI] 
083A    01 D3                     ADD         BX,DX 
083C    31 D2                     XOR         DX,DX 
083E    8B 0F                     MOV         CX,word ptr [BX] 
0840    03 4E 0E                  ADD         CX,word ptr 0xe[BP] 
0843    13 57 02                  ADC         DX,word ptr 0x2[BX] 
0846    89 4E E2                  MOV         word ptr -0x1e[BP],CX 
0849    89 56 E4                  MOV         word ptr -0x1c[BP],DX 
084C    3B 4E C0                  CMP         CX,word ptr -0x40[BP] 
084F    77 03                     JA          L$71 
0851    E9 82 00                  JMP         L$75 
0854                          L$71:
0854    BB 00 00                  MOV         BX,0x0000 
0857    29 CB                     SUB         BX,CX 
0859    89 5E D6                  MOV         word ptr -0x2a[BP],BX 
085C    53                        PUSH        BX 
085D    8B 5E CE                  MOV         BX,word ptr -0x32[BP] 
0860    89 5E C4                  MOV         word ptr -0x3c[BP],BX 
0863    89 46 BE                  MOV         word ptr -0x42[BP],AX 
0866    36 3B 16 00 00            CMP         DX,word ptr SS:short unsigned far CurrentVESABank 
086B    74 0C                     JE          L$72 
086D    36 89 16 00 00            MOV         word ptr SS:short unsigned far CurrentVESABank,DX 
0872    33 DB                     XOR         BX,BX 
0874    B8 05 4F                  MOV         AX,0x4f05 
0877    CD 10                     INT         0x10 
0879                          L$72:
0879    8B 5E C4                  MOV         BX,word ptr -0x3c[BP] 
087C    8B 4E BE                  MOV         CX,word ptr -0x42[BP] 
087F    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
0882    BA 00 A0                  MOV         DX,0xa000 
0885    9A 00 00 00 00            CALL        memcpy_ 
088A    31 C0                     XOR         AX,AX 
088C    8B 56 D6                  MOV         DX,word ptr -0x2a[BP] 
088F    01 56 E2                  ADD         word ptr -0x1e[BP],DX 
0892    11 46 E4                  ADC         word ptr -0x1c[BP],AX 
0895    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
0898    29 D0                     SUB         AX,DX 
089A    50                        PUSH        AX 
089B    8B 46 B8                  MOV         AX,word ptr -0x48[BP] 
089E    89 46 BA                  MOV         word ptr -0x46[BP],AX 
08A1    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
08A4    01 D0                     ADD         AX,DX 
08A6    89 46 C2                  MOV         word ptr -0x3e[BP],AX 
08A9    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
08AD    3B 46 E4                  CMP         AX,word ptr -0x1c[BP] 
08B0    74 10                     JE          L$73 
08B2    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
08B5    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
08B9    89 C2                     MOV         DX,AX 
08BB    33 DB                     XOR         BX,BX 
08BD    B8 05 4F                  MOV         AX,0x4f05 
08C0    CD 10                     INT         0x10 
08C2                          L$73:
08C2    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
08C5    8B 4E BA                  MOV         CX,word ptr -0x46[BP] 
08C8                          L$74:
08C8    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
08CB    BA 00 A0                  MOV         DX,0xa000 
08CE    9A 00 00 00 00            CALL        memcpy_ 
08D3    E9 DE FE                  JMP         L$69 
08D6                          L$75:
08D6    FF 76 EE                  PUSH        word ptr -0x12[BP] 
08D9    8B 5E CE                  MOV         BX,word ptr -0x32[BP] 
08DC    89 5E C6                  MOV         word ptr -0x3a[BP],BX 
08DF    89 46 C8                  MOV         word ptr -0x38[BP],AX 
08E2    36 3B 16 00 00            CMP         DX,word ptr SS:short unsigned far CurrentVESABank 
08E7    74 0C                     JE          L$76 
08E9    36 89 16 00 00            MOV         word ptr SS:short unsigned far CurrentVESABank,DX 
08EE    33 DB                     XOR         BX,BX 
08F0    B8 05 4F                  MOV         AX,0x4f05 
08F3    CD 10                     INT         0x10 
08F5                          L$76:
08F5    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
08F8    8B 4E C8                  MOV         CX,word ptr -0x38[BP] 
08FB    EB CB                     JMP         L$74 
08FD                          L$77:
08FD    C7 46 E6 00 00            MOV         word ptr -0x1a[BP],0x0000 
0902    EB 03                     JMP         L$79 
0904                          L$78:
0904    FF 46 E6                  INC         word ptr -0x1a[BP] 
0907                          L$79:
0907    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
090A    3B 46 EC                  CMP         AX,word ptr -0x14[BP] 
090D    7C 03                     JL          L$81 
090F                          L$80:
090F    E9 A7 F8                  JMP         L$13 
0912                          L$81:
0912    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0915    05 08 00                  ADD         AX,0x0008 
0918    BA 78 01                  MOV         DX,0x0178 
091B    52                        PUSH        DX 
091C    BB 36 00                  MOV         BX,offset L$206 
091F    B9 00 00                  MOV         CX,SurfVESA_DATA2 
0922    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0925    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
092A    89 C1                     MOV         CX,AX 
092C    8E DA                     MOV         DS,DX 
092E    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
0931    03 46 E6                  ADD         AX,word ptr -0x1a[BP] 
0934    BA 07 00                  MOV         DX,0x0007 
0937    F7 EA                     IMUL        DX 
0939    89 C6                     MOV         SI,AX 
093B    01 CE                     ADD         SI,CX 
093D    16                        PUSH        SS 
093E    07                        POP         ES 
093F    8D 7E A0                  LEA         DI,-0x60[BP] 
0942    A5                        MOVSW       
0943    A5                        MOVSW       
0944    A5                        MOVSW       
0945    A4                        MOVSB       
0946    8A 46 A0                  MOV         AL,byte ptr -0x60[BP] 
0949    84 C0                     TEST        AL,AL 
094B    76 C2                     JBE         L$80 
094D    3C 04                     CMP         AL,0x04 
094F    77 BE                     JA          L$80 
0951    B8 7F 01                  MOV         AX,0x017f 
0954    50                        PUSH        AX 
0955    BB 51 00                  MOV         BX,offset L$207 
0958    B9 00 00                  MOV         CX,SurfVESA_DATA2 
095B    8C D2                     MOV         DX,SS 
095D    8D 46 A0                  LEA         AX,-0x60[BP] 
0960    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0965    89 56 D2                  MOV         word ptr -0x2e[BP],DX 
0968    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
096B    01 C3                     ADD         BX,AX 
096D    89 5E BC                  MOV         word ptr -0x44[BP],BX 
0970    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0973    03 46 E6                  ADD         AX,word ptr -0x1a[BP] 
0976    D1 E0                     SHL         AX,0x01 
0978    D1 E0                     SHL         AX,0x01 
097A    8E 5E 9C                  MOV         DS,word ptr -0x64[BP] 
097D    8B 5E 9E                  MOV         BX,word ptr -0x62[BP] 
0980    8B 5F 0E                  MOV         BX,word ptr 0xe[BX] 
0983    8B 76 9E                  MOV         SI,word ptr -0x62[BP] 
0986    8E 5C 10                  MOV         DS,word ptr 0x10[SI] 
0989    01 C3                     ADD         BX,AX 
098B    31 D2                     XOR         DX,DX 
098D    8B 07                     MOV         AX,word ptr [BX] 
098F    03 46 0E                  ADD         AX,word ptr 0xe[BP] 
0992    13 57 02                  ADC         DX,word ptr 0x2[BX] 
0995    89 46 D4                  MOV         word ptr -0x2c[BP],AX 
0998    89 56 DA                  MOV         word ptr -0x26[BP],DX 
099B    C7 46 CC 00 00            MOV         word ptr -0x34[BP],0x0000 
09A0    EB 0B                     JMP         L$83 
09A2                          L$82:
09A2    83 46 D4 01               ADD         word ptr -0x2c[BP],0x0001 
09A6    83 56 DA 00               ADC         word ptr -0x26[BP],0x0000 
09AA    FF 46 CC                  INC         word ptr -0x34[BP] 
09AD                          L$83:
09AD    8B 46 CC                  MOV         AX,word ptr -0x34[BP] 
09B0    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
09B3    7C 03                     JL          L$84 
09B5    E9 4C FF                  JMP         L$78 
09B8                          L$84:
09B8    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
09BB    8B 5E BC                  MOV         BX,word ptr -0x44[BP] 
09BE    8A 07                     MOV         AL,byte ptr [BX] 
09C0    FF 46 BC                  INC         word ptr -0x44[BP] 
09C3    3C FF                     CMP         AL,0xff 
09C5    74 DB                     JE          L$82 
09C7    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
09CA    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
09CE    3B 46 DA                  CMP         AX,word ptr -0x26[BP] 
09D1    74 10                     JE          L$85 
09D3    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
09D6    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
09DA    89 C2                     MOV         DX,AX 
09DC    33 DB                     XOR         BX,BX 
09DE    B8 05 4F                  MOV         AX,0x4f05 
09E1    CD 10                     INT         0x10 
09E3                          L$85:
09E3    B8 00 A0                  MOV         AX,0xa000 
09E6    8E D8                     MOV         DS,AX 
09E8    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
09EB    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
09EE    88 07                     MOV         byte ptr [BX],AL 
09F0    EB B0                     JMP         L$82 
09F2                          L$86:
09F2    3C 01                     CMP         AL,0x01 
09F4    74 03                     JE          L$88 
09F6                          L$87:
09F6    E9 C0 F7                  JMP         L$13 
09F9                          L$88:
09F9    C7 46 D8 00 00            MOV         word ptr -0x28[BP],0x0000 
09FE    EB 03                     JMP         L$90 
0A00                          L$89:
0A00    FF 46 D8                  INC         word ptr -0x28[BP] 
0A03                          L$90:
0A03    8B 46 D8                  MOV         AX,word ptr -0x28[BP] 
0A06    3B 46 EC                  CMP         AX,word ptr -0x14[BP] 
0A09    7D EB                     JGE         L$87 
0A0B    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0A0E    05 08 00                  ADD         AX,0x0008 
0A11    BA 93 01                  MOV         DX,0x0193 
0A14    52                        PUSH        DX 
0A15    BB 6C 00                  MOV         BX,offset L$208 
0A18    B9 00 00                  MOV         CX,SurfVESA_DATA2 
0A1B    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0A1E    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0A23    89 C1                     MOV         CX,AX 
0A25    8E DA                     MOV         DS,DX 
0A27    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
0A2A    03 46 D8                  ADD         AX,word ptr -0x28[BP] 
0A2D    BA 07 00                  MOV         DX,0x0007 
0A30    F7 EA                     IMUL        DX 
0A32    89 C6                     MOV         SI,AX 
0A34    01 CE                     ADD         SI,CX 
0A36    16                        PUSH        SS 
0A37    07                        POP         ES 
0A38    8D 7E A8                  LEA         DI,-0x58[BP] 
0A3B    A5                        MOVSW       
0A3C    A5                        MOVSW       
0A3D    A5                        MOVSW       
0A3E    A4                        MOVSB       
0A3F    B8 95 01                  MOV         AX,0x0195 
0A42    50                        PUSH        AX 
0A43    BB 87 00                  MOV         BX,offset L$209 
0A46    B9 00 00                  MOV         CX,SurfVESA_DATA2 
0A49    8C D2                     MOV         DX,SS 
0A4B    8D 46 A8                  LEA         AX,-0x58[BP] 
0A4E    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0A53    B1 03                     MOV         CL,0x03 
0A55    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
0A58    D3 FB                     SAR         BX,CL 
0A5A    89 56 CA                  MOV         word ptr -0x36[BP],DX 
0A5D    01 D8                     ADD         AX,BX 
0A5F    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0A62    8B 4E DC                  MOV         CX,word ptr -0x24[BP] 
0A65    83 E1 07                  AND         CX,0x0007 
0A68    B8 80 00                  MOV         AX,0x0080 
0A6B    D3 F8                     SAR         AX,CL 
0A6D    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
0A70    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0A73    03 46 D8                  ADD         AX,word ptr -0x28[BP] 
0A76    D1 E0                     SHL         AX,0x01 
0A78    D1 E0                     SHL         AX,0x01 
0A7A    8E 5E 9C                  MOV         DS,word ptr -0x64[BP] 
0A7D    8B 5E 9E                  MOV         BX,word ptr -0x62[BP] 
0A80    8B 5F 0E                  MOV         BX,word ptr 0xe[BX] 
0A83    8B 76 9E                  MOV         SI,word ptr -0x62[BP] 
0A86    8E 5C 10                  MOV         DS,word ptr 0x10[SI] 
0A89    01 C3                     ADD         BX,AX 
0A8B    31 C0                     XOR         AX,AX 
0A8D    8B 17                     MOV         DX,word ptr [BX] 
0A8F    03 56 0E                  ADD         DX,word ptr 0xe[BP] 
0A92    13 47 02                  ADC         AX,word ptr 0x2[BX] 
0A95    89 56 EA                  MOV         word ptr -0x16[BP],DX 
0A98    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0A9B    88 6E FA                  MOV         byte ptr -0x6[BP],CH 
0A9E    C6 46 F2 0F               MOV         byte ptr -0xe[BP],0x0f 
0AA2    8E 5E CA                  MOV         DS,word ptr -0x36[BP] 
0AA5    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
0AA8    8A 07                     MOV         AL,byte ptr [BX] 
0AAA    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
0AAD    C7 46 D0 00 00            MOV         word ptr -0x30[BP],0x0000 
0AB2    FF 46 E8                  INC         word ptr -0x18[BP] 
0AB5    EB 52                     JMP         L$95 
0AB7                          L$91:
0AB7    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
0ABA    88 46 F8                  MOV         byte ptr -0x8[BP],AL 
0ABD    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
0AC1    3B 46 F0                  CMP         AX,word ptr -0x10[BP] 
0AC4    74 10                     JE          L$92 
0AC6    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
0AC9    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0ACD    89 C2                     MOV         DX,AX 
0ACF    33 DB                     XOR         BX,BX 
0AD1    B8 05 4F                  MOV         AX,0x4f05 
0AD4    CD 10                     INT         0x10 
0AD6                          L$92:
0AD6    B8 00 A0                  MOV         AX,0xa000 
0AD9    8E D8                     MOV         DS,AX 
0ADB    8A 46 F8                  MOV         AL,byte ptr -0x8[BP] 
0ADE                          L$93:
0ADE    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
0AE1    88 07                     MOV         byte ptr [BX],AL 
0AE3    83 46 EA 01               ADD         word ptr -0x16[BP],0x0001 
0AE7    83 56 F0 00               ADC         word ptr -0x10[BP],0x0000 
0AEB    D0 6E F4                  SHR         byte ptr -0xc[BP],0x01 
0AEE    80 7E F4 00               CMP         byte ptr -0xc[BP],0x00 
0AF2    75 12                     JNE         L$94 
0AF4    C6 46 F4 80               MOV         byte ptr -0xc[BP],0x80 
0AF8    8E 5E CA                  MOV         DS,word ptr -0x36[BP] 
0AFB    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
0AFE    8A 07                     MOV         AL,byte ptr [BX] 
0B00    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
0B03    FF 46 E8                  INC         word ptr -0x18[BP] 
0B06                          L$94:
0B06    FF 46 D0                  INC         word ptr -0x30[BP] 
0B09                          L$95:
0B09    8B 46 D0                  MOV         AX,word ptr -0x30[BP] 
0B0C    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
0B0F    7C 03                     JL          L$96 
0B11    E9 EC FE                  JMP         L$89 
0B14                          L$96:
0B14    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
0B17    30 E4                     XOR         AH,AH 
0B19    8A 56 F4                  MOV         DL,byte ptr -0xc[BP] 
0B1C    30 F6                     XOR         DH,DH 
0B1E    85 D0                     TEST        AX,DX 
0B20    74 95                     JE          L$91 
0B22    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
0B25    88 46 F6                  MOV         byte ptr -0xa[BP],AL 
0B28    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
0B2C    3B 46 F0                  CMP         AX,word ptr -0x10[BP] 
0B2F    74 10                     JE          L$97 
0B31    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
0B34    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0B38    89 C2                     MOV         DX,AX 
0B3A    33 DB                     XOR         BX,BX 
0B3C    B8 05 4F                  MOV         AX,0x4f05 
0B3F    CD 10                     INT         0x10 
0B41                          L$97:
0B41    B8 00 A0                  MOV         AX,0xa000 
0B44    8E D8                     MOV         DS,AX 
0B46    8A 46 F6                  MOV         AL,byte ptr -0xa[BP] 
0B49    EB 93                     JMP         L$93 

Routine Size: 1137 bytes,    Routine Base: SurfVESA_TEXT + 06DA

0B4B                          void far DrawSurface_8BPP_VESA::InvertRect( DrawContext far &, int, int, int, int ):
0B4B    56                        PUSH        SI 
0B4C    57                        PUSH        DI 
0B4D    55                        PUSH        BP 
0B4E    89 E5                     MOV         BP,SP 
0B50    83 EC 06                  SUB         SP,0x0006 
0B53    50                        PUSH        AX 
0B54    52                        PUSH        DX 
0B55    8E D9                     MOV         DS,CX 
0B57    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
0B5A    01 46 0A                  ADD         word ptr 0xa[BP],AX 
0B5D    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
0B60    01 46 0C                  ADD         word ptr 0xc[BP],AX 
0B63    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0B66    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
0B69    7D 0F                     JGE         L$98 
0B6B    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0B6E    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
0B71    29 46 0E                  SUB         word ptr 0xe[BP],AX 
0B74    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0B77    89 46 0A                  MOV         word ptr 0xa[BP],AX 
0B7A                          L$98:
0B7A    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0B7D    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0B80    7D 0F                     JGE         L$99 
0B82    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0B85    2B 46 0C                  SUB         AX,word ptr 0xc[BP] 
0B88    29 46 10                  SUB         word ptr 0x10[BP],AX 
0B8B    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0B8E    89 46 0C                  MOV         word ptr 0xc[BP],AX 
0B91                          L$99:
0B91    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0B94    03 46 0E                  ADD         AX,word ptr 0xe[BP] 
0B97    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
0B9A    7E 09                     JLE         L$100 
0B9C    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
0B9F    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
0BA2    89 46 0E                  MOV         word ptr 0xe[BP],AX 
0BA5                          L$100:
0BA5    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0BA8    03 46 10                  ADD         AX,word ptr 0x10[BP] 
0BAB    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0BAE    7E 09                     JLE         L$101 
0BB0    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
0BB3    2B 46 0C                  SUB         AX,word ptr 0xc[BP] 
0BB6    89 46 10                  MOV         word ptr 0x10[BP],AX 
0BB9                          L$101:
0BB9    83 7E 0E 00               CMP         word ptr 0xe[BP],0x0000 
0BBD    7F 03                     JG          L$103 
0BBF                          L$102:
0BBF    E9 F7 F5                  JMP         L$13 
0BC2                          L$103:
0BC2    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
0BC6    7E F7                     JLE         L$102 
0BC8                          L$104:
0BC8    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
0BCC    74 F1                     JE          L$102 
0BCE    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
0BD1    D1 E3                     SHL         BX,0x01 
0BD3    D1 E3                     SHL         BX,0x01 
0BD5    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0BD8    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
0BDB    C5 44 0E                  LDS         AX,dword ptr 0xe[SI] 
0BDE    01 C3                     ADD         BX,AX 
0BE0    31 C0                     XOR         AX,AX 
0BE2    8B 17                     MOV         DX,word ptr [BX] 
0BE4    03 56 0A                  ADD         DX,word ptr 0xa[BP] 
0BE7    13 47 02                  ADC         AX,word ptr 0x2[BX] 
0BEA    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0BED    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0BF0    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
0BF3    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0BF6                          L$105:
0BF6    FF 4E FA                  DEC         word ptr -0x6[BP] 
0BF9    83 7E FA FF               CMP         word ptr -0x6[BP],0xffff 
0BFD    74 2E                     JE          L$107 
0BFF    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
0C03    3B 46 FE                  CMP         AX,word ptr -0x2[BP] 
0C06    74 10                     JE          L$106 
0C08    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0C0B    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0C0F    89 C2                     MOV         DX,AX 
0C11    33 DB                     XOR         BX,BX 
0C13    B8 05 4F                  MOV         AX,0x4f05 
0C16    CD 10                     INT         0x10 
0C18                          L$106:
0C18    B8 00 A0                  MOV         AX,0xa000 
0C1B    8E D8                     MOV         DS,AX 
0C1D    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0C20    80 37 FF                  XOR         byte ptr [BX],0xff 
0C23    83 46 FC 01               ADD         word ptr -0x4[BP],0x0001 
0C27    83 56 FE 00               ADC         word ptr -0x2[BP],0x0000 
0C2B    EB C9                     JMP         L$105 
0C2D                          L$107:
0C2D    FF 4E 10                  DEC         word ptr 0x10[BP] 
0C30    FF 46 0C                  INC         word ptr 0xc[BP] 
0C33    EB 93                     JMP         L$104 

Routine Size: 234 bytes,    Routine Base: SurfVESA_TEXT + 0B4B

0C35                          void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ):
0C35    56                        PUSH        SI 
0C36    57                        PUSH        DI 
0C37    55                        PUSH        BP 
0C38    89 E5                     MOV         BP,SP 
0C3A    83 EC 10                  SUB         SP,0x0010 
0C3D    89 C6                     MOV         SI,AX 
0C3F    8E DA                     MOV         DS,DX 
0C41    89 5E F4                  MOV         word ptr -0xc[BP],BX 
0C44    89 4E F8                  MOV         word ptr -0x8[BP],CX 
0C47    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0C4A    85 C0                     TEST        AX,AX 
0C4C    7C 67                     JL          L$109 
0C4E    3B 44 06                  CMP         AX,word ptr 0x6[SI] 
0C51    7D 62                     JGE         L$109 
0C53    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0C56    85 C0                     TEST        AX,AX 
0C58    7C 5B                     JL          L$109 
0C5A    89 C2                     MOV         DX,AX 
0C5C    83 C2 10                  ADD         DX,0x0010 
0C5F    3B 54 04                  CMP         DX,word ptr 0x4[SI] 
0C62    7F 51                     JG          L$109 
0C64    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
0C67    D1 E3                     SHL         BX,0x01 
0C69    D1 E3                     SHL         BX,0x01 
0C6B    C5 54 0E                  LDS         DX,dword ptr 0xe[SI] 
0C6E    01 D3                     ADD         BX,DX 
0C70    31 D2                     XOR         DX,DX 
0C72    8B 37                     MOV         SI,word ptr [BX] 
0C74    01 C6                     ADD         SI,AX 
0C76    13 57 02                  ADC         DX,word ptr 0x2[BX] 
0C79    89 76 FA                  MOV         word ptr -0x6[BP],SI 
0C7C    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0C7F    83 FE F0                  CMP         SI,0xfff0 
0C82    77 33                     JA          L$110 
0C84    BB 10 00                  MOV         BX,0x0010 
0C87    53                        PUSH        BX 
0C88    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
0C8B    89 5E F0                  MOV         word ptr -0x10[BP],BX 
0C8E    89 4E F2                  MOV         word ptr -0xe[BP],CX 
0C91    36 3B 16 00 00            CMP         DX,word ptr SS:short unsigned far CurrentVESABank 
0C96    74 0C                     JE          L$108 
0C98    36 89 16 00 00            MOV         word ptr SS:short unsigned far CurrentVESABank,DX 
0C9D    33 DB                     XOR         BX,BX 
0C9F    B8 05 4F                  MOV         AX,0x4f05 
0CA2    CD 10                     INT         0x10 
0CA4                          L$108:
0CA4    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
0CA7    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
0CAA    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0CAD    BA 00 A0                  MOV         DX,0xa000 
0CB0    9A 00 00 00 00            CALL        memcpy_ 
0CB5                          L$109:
0CB5    EB 4E                     JMP         L$113 
0CB7                          L$110:
0CB7    C7 46 F6 00 00            MOV         word ptr -0xa[BP],0x0000 
0CBC    EB 1E                     JMP         L$112 
0CBE                          L$111:
0CBE    BA 00 A0                  MOV         DX,0xa000 
0CC1    8E DA                     MOV         DS,DX 
0CC3    8A 56 FE                  MOV         DL,byte ptr -0x2[BP] 
0CC6    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0CC9    88 17                     MOV         byte ptr [BX],DL 
0CCB    83 46 FA 01               ADD         word ptr -0x6[BP],0x0001 
0CCF    83 56 FC 00               ADC         word ptr -0x4[BP],0x0000 
0CD3    FF 46 F6                  INC         word ptr -0xa[BP] 
0CD6    83 7E F6 10               CMP         word ptr -0xa[BP],0x0010 
0CDA    7D 29                     JGE         L$113 
0CDC                          L$112:
0CDC    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0CDF    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
0CE2    8A 17                     MOV         DL,byte ptr [BX] 
0CE4    88 56 FE                  MOV         byte ptr -0x2[BP],DL 
0CE7    FF 46 F4                  INC         word ptr -0xc[BP] 
0CEA    36 8B 16 00 00            MOV         DX,word ptr SS:short unsigned far CurrentVESABank 
0CEF    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0CF2    39 C2                     CMP         DX,AX 
0CF4    74 C8                     JE          L$111 
0CF6    89 C2                     MOV         DX,AX 
0CF8    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0CFC    33 DB                     XOR         BX,BX 
0CFE    B8 05 4F                  MOV         AX,0x4f05 
0D01    CD 10                     INT         0x10 
0D03    EB B9                     JMP         L$111 
0D05                          L$113:
0D05    89 EC                     MOV         SP,BP 
0D07    5D                        POP         BP 
0D08    5F                        POP         DI 
0D09    5E                        POP         SI 
0D0A    CA 04 00                  RETF        0x0004 

Routine Size: 216 bytes,    Routine Base: SurfVESA_TEXT + 0C35

0D0D                          void far DrawSurface_8BPP_VESA::VerticalScrollBar( DrawContext far &, int, int, int, int, int ):
0D0D    56                        PUSH        SI 
0D0E    57                        PUSH        DI 
0D0F    55                        PUSH        BP 
0D10    89 E5                     MOV         BP,SP 
0D12    83 EC 0C                  SUB         SP,0x000c 
0D15    89 C6                     MOV         SI,AX 
0D17    89 D7                     MOV         DI,DX 
0D19    8E D9                     MOV         DS,CX 
0D1B    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
0D1E    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
0D21    8B 4F 0C                  MOV         CX,word ptr 0xc[BX] 
0D24    01 4E 0A                  ADD         word ptr 0xa[BP],CX 
0D27    8B 5F 0E                  MOV         BX,word ptr 0xe[BX] 
0D2A    01 5E 0C                  ADD         word ptr 0xc[BP],BX 
0D2D    85 D2                     TEST        DX,DX 
0D2F    7F 03                     JG          L$114 
0D31    E9 AC F6                  JMP         L$31 
0D34                          L$114:
0D34    3D 0B 00                  CMP         AX,0x000b 
0D37    7D 03                     JGE         L$115 
0D39    B8 0B 00                  MOV         AX,0x000b 
0D3C                          L$115:
0D3C    39 D0                     CMP         AX,DX 
0D3E    7E 02                     JLE         L$116 
0D40    89 D0                     MOV         AX,DX 
0D42                          L$116:
0D42    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
0D46    7D 05                     JGE         L$117 
0D48    C7 46 10 00 00            MOV         word ptr 0x10[BP],0x0000 
0D4D                          L$117:
0D4D    89 D3                     MOV         BX,DX 
0D4F    29 C3                     SUB         BX,AX 
0D51    3B 5E 10                  CMP         BX,word ptr 0x10[BP] 
0D54    7D 03                     JGE         L$118 
0D56    89 5E 10                  MOV         word ptr 0x10[BP],BX 
0D59                          L$118:
0D59    89 C3                     MOV         BX,AX 
0D5B    83 EB 0B                  SUB         BX,0x000b 
0D5E    89 D9                     MOV         CX,BX 
0D60    D1 F9                     SAR         CX,0x01 
0D62    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0D65    29 CB                     SUB         BX,CX 
0D67    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0D6A    2B 56 10                  SUB         DX,word ptr 0x10[BP] 
0D6D    29 C2                     SUB         DX,AX 
0D6F    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0D72                          L$119:
0D72    FF 4E 10                  DEC         word ptr 0x10[BP] 
0D75    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0D78    40                        INC         AX 
0D79    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0D7C    83 7E 10 FF               CMP         word ptr 0x10[BP],0xffff 
0D80    74 18                     JE          L$120 
0D82    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0D85    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0D88    89 46 0C                  MOV         word ptr 0xc[BP],AX 
0D8B    BB 00 00                  MOV         BX,offset char unsigned far inner[] 
0D8E    8C D1                     MOV         CX,SS 
0D90    89 F0                     MOV         AX,SI 
0D92    89 FA                     MOV         DX,DI 
0D94    0E                        PUSH        CS 
0D95    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0D98    EB D8                     JMP         L$119 
0D9A                          L$120:
0D9A    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0D9D    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0DA0    BB 00 00                  MOV         BX,offset char unsigned far inner[] 
0DA3    8C D1                     MOV         CX,SS 
0DA5    89 F0                     MOV         AX,SI 
0DA7    89 FA                     MOV         DX,DI 
0DA9    0E                        PUSH        CS 
0DAA    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0DAD    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0DB0    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0DB3    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0DB6    40                        INC         AX 
0DB7    89 46 0C                  MOV         word ptr 0xc[BP],AX 
0DBA    BB 00 00                  MOV         BX,offset char unsigned far widgetEdge[] 
0DBD                          L$121:
0DBD    8C D1                     MOV         CX,SS 
0DBF    89 F0                     MOV         AX,SI 
0DC1    89 FA                     MOV         DX,DI 
0DC3    0E                        PUSH        CS 
0DC4    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0DC7    FF 4E FE                  DEC         word ptr -0x2[BP] 
0DCA    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0DCD    40                        INC         AX 
0DCE    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0DD1    83 7E FE FF               CMP         word ptr -0x2[BP],0xffff 
0DD5    74 0E                     JE          L$122 
0DD7    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0DDA    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0DDD    89 46 0C                  MOV         word ptr 0xc[BP],AX 
0DE0    BB 00 00                  MOV         BX,offset char unsigned far widgetInner[] 
0DE3    EB D8                     JMP         L$121 
0DE5                          L$122:
0DE5    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0DE8    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0DEB    BB 00 00                  MOV         BX,offset char unsigned far widgetInner[] 
0DEE    8C D1                     MOV         CX,SS 
0DF0    89 F0                     MOV         AX,SI 
0DF2    89 FA                     MOV         DX,DI 
0DF4    0E                        PUSH        CS 
0DF5    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0DF8    FF 76 F6                  PUSH        word ptr -0xa[BP] 
0DFB    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0DFE    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0E01    40                        INC         AX 
0E02    89 46 0C                  MOV         word ptr 0xc[BP],AX 
0E05    BB 00 00                  MOV         BX,offset char unsigned far grab[] 
0E08    8C D1                     MOV         CX,SS 
0E0A    89 F0                     MOV         AX,SI 
0E0C    89 FA                     MOV         DX,DI 
0E0E    0E                        PUSH        CS 
0E0F    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0E12    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0E15    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0E18    FF 46 0C                  INC         word ptr 0xc[BP] 
0E1B    BB 00 00                  MOV         BX,offset char unsigned far widgetInner[] 
0E1E    8C D1                     MOV         CX,SS 
0E20    89 F0                     MOV         AX,SI 
0E22    89 FA                     MOV         DX,DI 
0E24    0E                        PUSH        CS 
0E25    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0E28    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0E2B    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0E2E    FF 46 0C                  INC         word ptr 0xc[BP] 
0E31    BB 00 00                  MOV         BX,offset char unsigned far grab[] 
0E34    8C D1                     MOV         CX,SS 
0E36    89 F0                     MOV         AX,SI 
0E38    89 FA                     MOV         DX,DI 
0E3A    0E                        PUSH        CS 
0E3B    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0E3E    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0E41    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0E44    FF 46 0C                  INC         word ptr 0xc[BP] 
0E47    BB 00 00                  MOV         BX,offset char unsigned far widgetInner[] 
0E4A    8C D1                     MOV         CX,SS 
0E4C    89 F0                     MOV         AX,SI 
0E4E    89 FA                     MOV         DX,DI 
0E50    0E                        PUSH        CS 
0E51    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0E54    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0E57    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0E5A    FF 46 0C                  INC         word ptr 0xc[BP] 
0E5D    BB 00 00                  MOV         BX,offset char unsigned far grab[] 
0E60    8C D1                     MOV         CX,SS 
0E62    89 F0                     MOV         AX,SI 
0E64    89 FA                     MOV         DX,DI 
0E66    0E                        PUSH        CS 
0E67    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0E6A    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0E6D    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0E70    FF 46 0C                  INC         word ptr 0xc[BP] 
0E73                          L$123:
0E73    BB 00 00                  MOV         BX,offset char unsigned far widgetInner[] 
0E76    8C D1                     MOV         CX,SS 
0E78    89 F0                     MOV         AX,SI 
0E7A    89 FA                     MOV         DX,DI 
0E7C    0E                        PUSH        CS 
0E7D    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0E80    FF 4E F8                  DEC         word ptr -0x8[BP] 
0E83    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0E86    40                        INC         AX 
0E87    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0E8A    83 7E F8 FF               CMP         word ptr -0x8[BP],0xffff 
0E8E    74 0B                     JE          L$124 
0E90    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0E93    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0E96    89 46 0C                  MOV         word ptr 0xc[BP],AX 
0E99    EB D8                     JMP         L$123 
0E9B                          L$124:
0E9B    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0E9E    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0EA1    BB 00 00                  MOV         BX,offset char unsigned far widgetEdge[] 
0EA4    8C D1                     MOV         CX,SS 
0EA6    89 F0                     MOV         AX,SI 
0EA8    89 FA                     MOV         DX,DI 
0EAA    0E                        PUSH        CS 
0EAB    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0EAE    FF 76 F4                  PUSH        word ptr -0xc[BP] 
0EB1    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0EB4    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0EB7    40                        INC         AX 
0EB8    89 46 0C                  MOV         word ptr 0xc[BP],AX 
0EBB                          L$125:
0EBB    BB 00 00                  MOV         BX,offset char unsigned far inner[] 
0EBE    8C D1                     MOV         CX,SS 
0EC0    89 F0                     MOV         AX,SI 
0EC2    89 FA                     MOV         DX,DI 
0EC4    0E                        PUSH        CS 
0EC5    E8 00 00                  CALL        void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int ) 
0EC8    FF 4E FA                  DEC         word ptr -0x6[BP] 
0ECB    83 7E FA FF               CMP         word ptr -0x6[BP],0xffff 
0ECF    75 03                     JNE         L$126 
0ED1    E9 0C F5                  JMP         L$31 
0ED4                          L$126:
0ED4    FF 76 0C                  PUSH        word ptr 0xc[BP] 
0ED7    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0EDA    FF 46 0C                  INC         word ptr 0xc[BP] 
0EDD    EB DC                     JMP         L$125 

Routine Size: 466 bytes,    Routine Base: SurfVESA_TEXT + 0D0D

0EDF                          void far DrawSurface_8BPP_VESA::Clear():
0EDF    53                        PUSH        BX 
0EE0    51                        PUSH        CX 
0EE1    56                        PUSH        SI 
0EE2    57                        PUSH        DI 
0EE3    55                        PUSH        BP 
0EE4    89 E5                     MOV         BP,SP 
0EE6    83 EC 18                  SUB         SP,0x0018 
0EE9    50                        PUSH        AX 
0EEA    52                        PUSH        DX 
0EEB    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0EF0    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
0EF3    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0EF6    C7 46 F8 00 00            MOV         word ptr -0x8[BP],0x0000 
0EFB    EB 03                     JMP         L$128 
0EFD                          L$127:
0EFD    FF 46 F8                  INC         word ptr -0x8[BP] 
0F00                          L$128:
0F00    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0F03    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
0F06    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
0F09    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0F0C    7C 03                     JL          L$129 
0F0E    E9 B0 08                  JMP         L$200 
0F11                          L$129:
0F11    89 C2                     MOV         DX,AX 
0F13    D1 E2                     SHL         DX,0x01 
0F15    D1 E2                     SHL         DX,0x01 
0F17    C5 47 0E                  LDS         AX,dword ptr 0xe[BX] 
0F1A    89 C3                     MOV         BX,AX 
0F1C    01 D3                     ADD         BX,DX 
0F1E    8B 07                     MOV         AX,word ptr [BX] 
0F20    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0F23    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0F26    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0F29    B8 00 00                  MOV         AX,0x0000 
0F2C    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
0F2F    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
0F32    2B 47 04                  SUB         AX,word ptr 0x4[BX] 
0F35    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
0F38    72 03                     JB          L$130 
0F3A    E9 90 00                  JMP         L$134 
0F3D                          L$130:
0F3D    B8 00 00                  MOV         AX,0x0000 
0F40    2B 46 FA                  SUB         AX,word ptr -0x6[BP] 
0F43    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0F46    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0F49    2B 46 F6                  SUB         AX,word ptr -0xa[BP] 
0F4C    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0F4F    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0F52    89 46 EA                  MOV         word ptr -0x16[BP],AX 
0F55    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0F58    30 E4                     XOR         AH,AH 
0F5A    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0F5D    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
0F61    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
0F64    74 10                     JE          L$131 
0F66    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0F69    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0F6D    89 C2                     MOV         DX,AX 
0F6F    33 DB                     XOR         BX,BX 
0F71    B8 05 4F                  MOV         AX,0x4f05 
0F74    CD 10                     INT         0x10 
0F76                          L$131:
0F76    8B 4E EA                  MOV         CX,word ptr -0x16[BP] 
0F79    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
0F7C    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0F7F    BA 00 A0                  MOV         DX,0xa000 
0F82    9A 00 00 00 00            CALL        memset_ 
0F87    31 C0                     XOR         AX,AX 
0F89    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
0F8C    01 56 FA                  ADD         word ptr -0x6[BP],DX 
0F8F    11 46 FC                  ADC         word ptr -0x4[BP],AX 
0F92    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
0F95    89 46 EC                  MOV         word ptr -0x14[BP],AX 
0F98    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0F9B    30 E4                     XOR         AH,AH 
0F9D    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0FA0    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
0FA4    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
0FA7    74 10                     JE          L$132 
0FA9    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0FAC    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0FB0    89 C2                     MOV         DX,AX 
0FB2    33 DB                     XOR         BX,BX 
0FB4    B8 05 4F                  MOV         AX,0x4f05 
0FB7    CD 10                     INT         0x10 
0FB9                          L$132:
0FB9    8B 4E EC                  MOV         CX,word ptr -0x14[BP] 
0FBC    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
0FBF                          L$133:
0FBF    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0FC2    BA 00 A0                  MOV         DX,0xa000 
0FC5    9A 00 00 00 00            CALL        memset_ 
0FCA    E9 30 FF                  JMP         L$127 
0FCD                          L$134:
0FCD    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0FD0    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0FD3    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0FD6    30 E4                     XOR         AH,AH 
0FD8    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0FDB    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
0FDF    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
0FE2    74 10                     JE          L$135 
0FE4    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0FE7    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
0FEB    89 C2                     MOV         DX,AX 
0FED    33 DB                     XOR         BX,BX 
0FEF    B8 05 4F                  MOV         AX,0x4f05 
0FF2    CD 10                     INT         0x10 
0FF4                          L$135:
0FF4    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
0FF7    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
0FFA    EB C3                     JMP         L$133 

Routine Size: 285 bytes,    Routine Base: SurfVESA_TEXT + 0EDF

0FFC                          void far DrawSurface_8BPP_VESA::ScrollScreen( int, int, int, int ):
0FFC    56                        PUSH        SI 
0FFD    57                        PUSH        DI 
0FFE    55                        PUSH        BP 
0FFF    89 E5                     MOV         BP,SP 
1001    83 EC 36                  SUB         SP,0x0036 
1004    50                        PUSH        AX 
1005    52                        PUSH        DX 
1006    53                        PUSH        BX 
1007    51                        PUSH        CX 
1008    B8 00 00                  MOV         AX,0x0000 
100B    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
100E    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
1011    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
1014    85 C0                     TEST        AX,AX 
1016    7E 06                     JLE         L$136 
1018    89 5E EC                  MOV         word ptr -0x14[BP],BX 
101B    E9 E7 00                  JMP         L$145 
101E                          L$136:
101E    7C 03                     JL          L$137 
1020    E9 E2 FC                  JMP         L$113 
1023                          L$137:
1023    89 C8                     MOV         AX,CX 
1025    48                        DEC         AX 
1026    89 46 EE                  MOV         word ptr -0x12[BP],AX 
1029    E9 9E 02                  JMP         L$159 
102C                          L$138:
102C    FF 76 0A                  PUSH        word ptr 0xa[BP] 
102F    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
1033    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
1036    74 10                     JE          L$139 
1038    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
103B    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
103F    89 C2                     MOV         DX,AX 
1041    33 DB                     XOR         BX,BX 
1043    B8 05 4F                  MOV         AX,0x4f05 
1046    CD 10                     INT         0x10 
1048                          L$139:
1048    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
104B    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
104E    8B 47 12                  MOV         AX,word ptr 0x12[BX] 
1051    8B 57 14                  MOV         DX,word ptr 0x14[BX] 
1054                          L$140:
1054    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
1057    B9 00 A0                  MOV         CX,0xa000 
105A    9A 00 00 00 00            CALL        memcpy_ 
105F    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1062    3B 46 E2                  CMP         AX,word ptr -0x1e[BP] 
1065    77 03                     JA          L$141 
1067    E9 55 01                  JMP         L$150 
106A                          L$141:
106A    B8 00 00                  MOV         AX,0x0000 
106D    2B 46 F0                  SUB         AX,word ptr -0x10[BP] 
1070    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
1073    50                        PUSH        AX 
1074    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
1077    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
107A    8B 47 12                  MOV         AX,word ptr 0x12[BX] 
107D    89 46 D6                  MOV         word ptr -0x2a[BP],AX 
1080    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
1083    89 46 CE                  MOV         word ptr -0x32[BP],AX 
1086    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
108A    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
108D    74 10                     JE          L$142 
108F    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
1092    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
1096    89 C2                     MOV         DX,AX 
1098    33 DB                     XOR         BX,BX 
109A    B8 05 4F                  MOV         AX,0x4f05 
109D    CD 10                     INT         0x10 
109F                          L$142:
109F    8B 5E D6                  MOV         BX,word ptr -0x2a[BP] 
10A2    8B 4E CE                  MOV         CX,word ptr -0x32[BP] 
10A5    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
10A8    BA 00 A0                  MOV         DX,0xa000 
10AB    9A 00 00 00 00            CALL        memcpy_ 
10B0    31 C0                     XOR         AX,AX 
10B2    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
10B5    01 56 F0                  ADD         word ptr -0x10[BP],DX 
10B8    11 46 FC                  ADC         word ptr -0x4[BP],AX 
10BB    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
10BE    29 D0                     SUB         AX,DX 
10C0    50                        PUSH        AX 
10C1    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
10C4    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
10C7    8B 57 12                  MOV         DX,word ptr 0x12[BX] 
10CA    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
10CD    89 46 D8                  MOV         word ptr -0x28[BP],AX 
10D0    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
10D3    01 D0                     ADD         AX,DX 
10D5    89 46 CA                  MOV         word ptr -0x36[BP],AX 
10D8    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
10DC    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
10DF    74 10                     JE          L$143 
10E1    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
10E4    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
10E8    89 C2                     MOV         DX,AX 
10EA    33 DB                     XOR         BX,BX 
10EC    B8 05 4F                  MOV         AX,0x4f05 
10EF    CD 10                     INT         0x10 
10F1                          L$143:
10F1    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
10F4    8B 4E D8                  MOV         CX,word ptr -0x28[BP] 
10F7                          L$144:
10F7    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
10FA    BA 00 A0                  MOV         DX,0xa000 
10FD    9A 00 00 00 00            CALL        memcpy_ 
1102    FF 46 EC                  INC         word ptr -0x14[BP] 
1105                          L$145:
1105    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1108    3B 46 C2                  CMP         AX,word ptr -0x3e[BP] 
110B    7C 03                     JL          L$146 
110D    E9 F5 FB                  JMP         L$113 
1110                          L$146:
1110    89 C3                     MOV         BX,AX 
1112    03 5E 0C                  ADD         BX,word ptr 0xc[BP] 
1115    D1 E3                     SHL         BX,0x01 
1117    D1 E3                     SHL         BX,0x01 
1119    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
111C    8B 76 C8                  MOV         SI,word ptr -0x38[BP] 
111F    C5 54 0E                  LDS         DX,dword ptr 0xe[SI] 
1122    01 D3                     ADD         BX,DX 
1124    8B 0F                     MOV         CX,word ptr [BX] 
1126    89 4E F2                  MOV         word ptr -0xe[BP],CX 
1129    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
112C    89 5E FA                  MOV         word ptr -0x6[BP],BX 
112F    89 C3                     MOV         BX,AX 
1131    D1 E3                     SHL         BX,0x01 
1133    D1 E3                     SHL         BX,0x01 
1135    01 D3                     ADD         BX,DX 
1137    8B 07                     MOV         AX,word ptr [BX] 
1139    89 46 F0                  MOV         word ptr -0x10[BP],AX 
113C    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
113F    89 46 FC                  MOV         word ptr -0x4[BP],AX 
1142    3B 4E E2                  CMP         CX,word ptr -0x1e[BP] 
1145    77 03                     JA          L$147 
1147    E9 E2 FE                  JMP         L$138 
114A                          L$147:
114A    B8 00 00                  MOV         AX,0x0000 
114D    29 C8                     SUB         AX,CX 
114F    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
1152    50                        PUSH        AX 
1153    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
1157    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
115A    74 10                     JE          L$148 
115C    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
115F    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
1163    89 C2                     MOV         DX,AX 
1165    33 DB                     XOR         BX,BX 
1167    B8 05 4F                  MOV         AX,0x4f05 
116A    CD 10                     INT         0x10 
116C                          L$148:
116C    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
116F    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
1172    8B 47 12                  MOV         AX,word ptr 0x12[BX] 
1175    8B 57 14                  MOV         DX,word ptr 0x14[BX] 
1178    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
117B    B9 00 A0                  MOV         CX,0xa000 
117E    9A 00 00 00 00            CALL        memcpy_ 
1183    31 C0                     XOR         AX,AX 
1185    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1188    01 56 F2                  ADD         word ptr -0xe[BP],DX 
118B    11 46 FA                  ADC         word ptr -0x6[BP],AX 
118E    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1191    29 D0                     SUB         AX,DX 
1193    50                        PUSH        AX 
1194    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
1198    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
119B    74 10                     JE          L$149 
119D    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
11A0    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
11A4    89 C2                     MOV         DX,AX 
11A6    33 DB                     XOR         BX,BX 
11A8    B8 05 4F                  MOV         AX,0x4f05 
11AB    CD 10                     INT         0x10 
11AD                          L$149:
11AD    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
11B0    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
11B3    8B 47 12                  MOV         AX,word ptr 0x12[BX] 
11B6    8B 57 14                  MOV         DX,word ptr 0x14[BX] 
11B9    03 46 E6                  ADD         AX,word ptr -0x1a[BP] 
11BC    E9 95 FE                  JMP         L$140 
11BF                          L$150:
11BF    FF 76 0A                  PUSH        word ptr 0xa[BP] 
11C2    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
11C5    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
11C8    8B 47 12                  MOV         AX,word ptr 0x12[BX] 
11CB    89 46 DA                  MOV         word ptr -0x26[BP],AX 
11CE    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
11D1    89 46 DC                  MOV         word ptr -0x24[BP],AX 
11D4    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
11D8    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
11DB    74 10                     JE          L$151 
11DD    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
11E0    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
11E4    89 C2                     MOV         DX,AX 
11E6    33 DB                     XOR         BX,BX 
11E8    B8 05 4F                  MOV         AX,0x4f05 
11EB    CD 10                     INT         0x10 
11ED                          L$151:
11ED    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
11F0    8B 4E DC                  MOV         CX,word ptr -0x24[BP] 
11F3    E9 01 FF                  JMP         L$144 
11F6                          L$152:
11F6    FF 76 0A                  PUSH        word ptr 0xa[BP] 
11F9    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
11FD    39 D0                     CMP         AX,DX 
11FF    74 0C                     JE          L$153 
1201    36 89 16 00 00            MOV         word ptr SS:short unsigned far CurrentVESABank,DX 
1206    33 DB                     XOR         BX,BX 
1208    B8 05 4F                  MOV         AX,0x4f05 
120B    CD 10                     INT         0x10 
120D                          L$153:
120D    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
1210    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
1213    8B 47 12                  MOV         AX,word ptr 0x12[BX] 
1216    8B 57 14                  MOV         DX,word ptr 0x14[BX] 
1219                          L$154:
1219    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
121C    B9 00 A0                  MOV         CX,0xa000 
121F    9A 00 00 00 00            CALL        memcpy_ 
1224    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1227    3B 46 E2                  CMP         AX,word ptr -0x1e[BP] 
122A    77 03                     JA          L$155 
122C    E9 55 01                  JMP         L$164 
122F                          L$155:
122F    B8 00 00                  MOV         AX,0x0000 
1232    2B 46 F4                  SUB         AX,word ptr -0xc[BP] 
1235    89 46 E8                  MOV         word ptr -0x18[BP],AX 
1238    50                        PUSH        AX 
1239    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
123C    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
123F    8B 47 12                  MOV         AX,word ptr 0x12[BX] 
1242    89 46 D2                  MOV         word ptr -0x2e[BP],AX 
1245    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
1248    89 46 E0                  MOV         word ptr -0x20[BP],AX 
124B    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
124F    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
1252    74 10                     JE          L$156 
1254    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1257    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
125B    89 C2                     MOV         DX,AX 
125D    33 DB                     XOR         BX,BX 
125F    B8 05 4F                  MOV         AX,0x4f05 
1262    CD 10                     INT         0x10 
1264                          L$156:
1264    8B 5E D2                  MOV         BX,word ptr -0x2e[BP] 
1267    8B 4E E0                  MOV         CX,word ptr -0x20[BP] 
126A    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
126D    BA 00 A0                  MOV         DX,0xa000 
1270    9A 00 00 00 00            CALL        memcpy_ 
1275    31 C0                     XOR         AX,AX 
1277    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
127A    01 56 F4                  ADD         word ptr -0xc[BP],DX 
127D    11 46 F8                  ADC         word ptr -0x8[BP],AX 
1280    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1283    29 D0                     SUB         AX,DX 
1285    50                        PUSH        AX 
1286    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
1289    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
128C    8B 57 12                  MOV         DX,word ptr 0x12[BX] 
128F    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
1292    89 46 D4                  MOV         word ptr -0x2c[BP],AX 
1295    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
1298    01 D0                     ADD         AX,DX 
129A    89 46 CC                  MOV         word ptr -0x34[BP],AX 
129D    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
12A1    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
12A4    74 10                     JE          L$157 
12A6    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
12A9    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
12AD    89 C2                     MOV         DX,AX 
12AF    33 DB                     XOR         BX,BX 
12B1    B8 05 4F                  MOV         AX,0x4f05 
12B4    CD 10                     INT         0x10 
12B6                          L$157:
12B6    8B 5E CC                  MOV         BX,word ptr -0x34[BP] 
12B9    8B 4E D4                  MOV         CX,word ptr -0x2c[BP] 
12BC                          L$158:
12BC    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
12BF    BA 00 A0                  MOV         DX,0xa000 
12C2    9A 00 00 00 00            CALL        memcpy_ 
12C7    FF 4E EE                  DEC         word ptr -0x12[BP] 
12CA                          L$159:
12CA    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
12CD    3B 46 C4                  CMP         AX,word ptr -0x3c[BP] 
12D0    7D 03                     JGE         L$160 
12D2    E9 30 FA                  JMP         L$113 
12D5                          L$160:
12D5    89 C3                     MOV         BX,AX 
12D7    03 5E 0C                  ADD         BX,word ptr 0xc[BP] 
12DA    D1 E3                     SHL         BX,0x01 
12DC    D1 E3                     SHL         BX,0x01 
12DE    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
12E1    8B 76 C8                  MOV         SI,word ptr -0x38[BP] 
12E4    C5 44 0E                  LDS         AX,dword ptr 0xe[SI] 
12E7    01 C3                     ADD         BX,AX 
12E9    8B 17                     MOV         DX,word ptr [BX] 
12EB    89 56 F6                  MOV         word ptr -0xa[BP],DX 
12EE    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
12F1    89 56 FE                  MOV         word ptr -0x2[BP],DX 
12F4    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
12F7    D1 E3                     SHL         BX,0x01 
12F9    D1 E3                     SHL         BX,0x01 
12FB    01 C3                     ADD         BX,AX 
12FD    8B 07                     MOV         AX,word ptr [BX] 
12FF    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1302    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1305    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1308    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
130B    3B 46 E2                  CMP         AX,word ptr -0x1e[BP] 
130E    77 03                     JA          L$161 
1310    E9 E3 FE                  JMP         L$152 
1313                          L$161:
1313    B8 00 00                  MOV         AX,0x0000 
1316    2B 46 F6                  SUB         AX,word ptr -0xa[BP] 
1319    89 46 EA                  MOV         word ptr -0x16[BP],AX 
131C    50                        PUSH        AX 
131D    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
1321    39 D0                     CMP         AX,DX 
1323    74 0C                     JE          L$162 
1325    36 89 16 00 00            MOV         word ptr SS:short unsigned far CurrentVESABank,DX 
132A    33 DB                     XOR         BX,BX 
132C    B8 05 4F                  MOV         AX,0x4f05 
132F    CD 10                     INT         0x10 
1331                          L$162:
1331    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
1334    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
1337    8B 47 12                  MOV         AX,word ptr 0x12[BX] 
133A    8B 57 14                  MOV         DX,word ptr 0x14[BX] 
133D    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
1340    B9 00 A0                  MOV         CX,0xa000 
1343    9A 00 00 00 00            CALL        memcpy_ 
1348    31 C0                     XOR         AX,AX 
134A    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
134D    01 56 F6                  ADD         word ptr -0xa[BP],DX 
1350    11 46 FE                  ADC         word ptr -0x2[BP],AX 
1353    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1356    29 D0                     SUB         AX,DX 
1358    50                        PUSH        AX 
1359    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
135D    3B 46 FE                  CMP         AX,word ptr -0x2[BP] 
1360    74 10                     JE          L$163 
1362    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
1365    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
1369    89 C2                     MOV         DX,AX 
136B    33 DB                     XOR         BX,BX 
136D    B8 05 4F                  MOV         AX,0x4f05 
1370    CD 10                     INT         0x10 
1372                          L$163:
1372    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
1375    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
1378    8B 47 12                  MOV         AX,word ptr 0x12[BX] 
137B    8B 57 14                  MOV         DX,word ptr 0x14[BX] 
137E    03 46 EA                  ADD         AX,word ptr -0x16[BP] 
1381    E9 95 FE                  JMP         L$154 
1384                          L$164:
1384    FF 76 0A                  PUSH        word ptr 0xa[BP] 
1387    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
138A    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
138D    8B 47 12                  MOV         AX,word ptr 0x12[BX] 
1390    89 46 DE                  MOV         word ptr -0x22[BP],AX 
1393    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
1396    89 46 D0                  MOV         word ptr -0x30[BP],AX 
1399    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
139D    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
13A0    74 10                     JE          L$165 
13A2    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
13A5    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
13A9    89 C2                     MOV         DX,AX 
13AB    33 DB                     XOR         BX,BX 
13AD    B8 05 4F                  MOV         AX,0x4f05 
13B0    CD 10                     INT         0x10 
13B2                          L$165:
13B2    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
13B5    8B 4E D0                  MOV         CX,word ptr -0x30[BP] 
13B8    E9 01 FF                  JMP         L$158 

Routine Size: 959 bytes,    Routine Base: SurfVESA_TEXT + 0FFC

13BB                          void far DrawSurface_8BPP_VESA::DrawCursor( MouseCursorData far *, int, int ):
13BB    56                        PUSH        SI 
13BC    57                        PUSH        DI 
13BD    55                        PUSH        BP 
13BE    89 E5                     MOV         BP,SP 
13C0    83 EC 2A                  SUB         SP,0x002a 
13C3    50                        PUSH        AX 
13C4    52                        PUSH        DX 
13C5    53                        PUSH        BX 
13C6    51                        PUSH        CX 
13C7    8E DA                     MOV         DS,DX 
13C9    89 C3                     MOV         BX,AX 
13CB    8B 5F 0A                  MOV         BX,word ptr 0xa[BX] 
13CE    89 C6                     MOV         SI,AX 
13D0    8E 5C 0C                  MOV         DS,word ptr 0xc[SI] 
13D3    FF 5F 28                  CALL        dword ptr 0x28[BX] 
13D6    8E D9                     MOV         DS,CX 
13D8    8B 5E D0                  MOV         BX,word ptr -0x30[BP] 
13DB    8B 47 40                  MOV         AX,word ptr 0x40[BX] 
13DE    29 46 0A                  SUB         word ptr 0xa[BP],AX 
13E1    8B 47 42                  MOV         AX,word ptr 0x42[BX] 
13E4    29 46 0C                  SUB         word ptr 0xc[BP],AX 
13E7    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
13EA    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
13ED    89 F3                     MOV         BX,SI 
13EF    89 87 16 01               MOV         word ptr 0x116[BX],AX 
13F3    85 C0                     TEST        AX,AX 
13F5    7D 06                     JGE         L$166 
13F7    C7 87 16 01 00 00         MOV         word ptr 0x116[BX],0x0000 
13FD                          L$166:
13FD    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
1400    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
1403    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
1406    2D 10 00                  SUB         AX,0x0010 
1409    3B 87 16 01               CMP         AX,word ptr 0x116[BX] 
140D    7D 04                     JGE         L$167 
140F    89 87 16 01               MOV         word ptr 0x116[BX],AX 
1413                          L$167:
1413    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
1416    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
1419    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
141C    89 87 18 01               MOV         word ptr 0x118[BX],AX 
1420    85 C0                     TEST        AX,AX 
1422    7D 06                     JGE         L$168 
1424    C7 87 18 01 00 00         MOV         word ptr 0x118[BX],0x0000 
142A                          L$168:
142A    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
142D    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
1430    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
1433    2D 10 00                  SUB         AX,0x0010 
1436    3B 87 18 01               CMP         AX,word ptr 0x118[BX] 
143A    7D 04                     JGE         L$169 
143C    89 87 18 01               MOV         word ptr 0x118[BX],AX 
1440                          L$169:
1440    C7 46 D6 F0 FF            MOV         word ptr -0x2a[BP],0xfff0 
1445    8B 46 D2                  MOV         AX,word ptr -0x2e[BP] 
1448    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
144B    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
144E    83 C3 16                  ADD         BX,0x0016 
1451    89 5E FA                  MOV         word ptr -0x6[BP],BX 
1454    C7 46 E8 00 00            MOV         word ptr -0x18[BP],0x0000 
1459    EB 38                     JMP         L$173 
145B                          L$170:
145B    B8 10 00                  MOV         AX,0x0010 
145E    50                        PUSH        AX 
145F    36 3B 16 00 00            CMP         DX,word ptr SS:short unsigned far CurrentVESABank 
1464    74 0C                     JE          L$171 
1466    36 89 16 00 00            MOV         word ptr SS:short unsigned far CurrentVESABank,DX 
146B    33 DB                     XOR         BX,BX 
146D    B8 05 4F                  MOV         AX,0x4f05 
1470    CD 10                     INT         0x10 
1472                          L$171:
1472    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
1475    B9 00 A0                  MOV         CX,0xa000 
1478    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
147B    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
147E    9A 00 00 00 00            CALL        memcpy_ 
1483    83 46 FA 10               ADD         word ptr -0x6[BP],0x0010 
1487                          L$172:
1487    FF 46 E8                  INC         word ptr -0x18[BP] 
148A    83 7E E8 10               CMP         word ptr -0x18[BP],0x0010 
148E    7C 03                     JL          L$173 
1490    E9 B0 00                  JMP         L$176 
1493                          L$173:
1493    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
1496    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
1499    8B 87 18 01               MOV         AX,word ptr 0x118[BX] 
149D    03 46 E8                  ADD         AX,word ptr -0x18[BP] 
14A0    D1 E0                     SHL         AX,0x01 
14A2    D1 E0                     SHL         AX,0x01 
14A4    8B 5F 0E                  MOV         BX,word ptr 0xe[BX] 
14A7    8B 76 D4                  MOV         SI,word ptr -0x2c[BP] 
14AA    8E 5C 10                  MOV         DS,word ptr 0x10[SI] 
14AD    01 C3                     ADD         BX,AX 
14AF    8E 46 D2                  MOV         ES,word ptr -0x2e[BP] 
14B2    26 8B 84 16 01            MOV         AX,word ptr ES:0x116[SI] 
14B7    31 D2                     XOR         DX,DX 
14B9    03 07                     ADD         AX,word ptr [BX] 
14BB    13 57 02                  ADC         DX,word ptr 0x2[BX] 
14BE    89 46 F2                  MOV         word ptr -0xe[BP],AX 
14C1    89 56 F6                  MOV         word ptr -0xa[BP],DX 
14C4    3B 46 D6                  CMP         AX,word ptr -0x2a[BP] 
14C7    76 92                     JBE         L$170 
14C9    BB 00 00                  MOV         BX,0x0000 
14CC    29 C3                     SUB         BX,AX 
14CE    89 5E F4                  MOV         word ptr -0xc[BP],BX 
14D1    53                        PUSH        BX 
14D2    36 3B 16 00 00            CMP         DX,word ptr SS:short unsigned far CurrentVESABank 
14D7    74 0C                     JE          L$174 
14D9    36 89 16 00 00            MOV         word ptr SS:short unsigned far CurrentVESABank,DX 
14DE    33 DB                     XOR         BX,BX 
14E0    B8 05 4F                  MOV         AX,0x4f05 
14E3    CD 10                     INT         0x10 
14E5                          L$174:
14E5    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
14E8    B9 00 A0                  MOV         CX,0xa000 
14EB    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
14EE    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
14F1    9A 00 00 00 00            CALL        memcpy_ 
14F6    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
14F9    01 46 FA                  ADD         word ptr -0x6[BP],AX 
14FC    31 C0                     XOR         AX,AX 
14FE    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1501    01 56 F2                  ADD         word ptr -0xe[BP],DX 
1504    11 46 F6                  ADC         word ptr -0xa[BP],AX 
1507    B8 10 00                  MOV         AX,0x0010 
150A    29 D0                     SUB         AX,DX 
150C    50                        PUSH        AX 
150D    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
1511    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
1514    74 10                     JE          L$175 
1516    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1519    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
151D    89 C2                     MOV         DX,AX 
151F    33 DB                     XOR         BX,BX 
1521    B8 05 4F                  MOV         AX,0x4f05 
1524    CD 10                     INT         0x10 
1526                          L$175:
1526    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
1529    B9 00 A0                  MOV         CX,0xa000 
152C    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
152F    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1532    9A 00 00 00 00            CALL        memcpy_ 
1537    B8 10 00                  MOV         AX,0x0010 
153A    2B 46 F4                  SUB         AX,word ptr -0xc[BP] 
153D    01 46 FA                  ADD         word ptr -0x6[BP],AX 
1540    E9 44 FF                  JMP         L$172 
1543                          L$176:
1543    C7 46 E0 10 00            MOV         word ptr -0x20[BP],0x0010 
1548    8B 5E D0                  MOV         BX,word ptr -0x30[BP] 
154B    89 5E EC                  MOV         word ptr -0x14[BP],BX 
154E    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
1551    89 46 DE                  MOV         word ptr -0x22[BP],AX 
1554    C7 46 DC 00 00            MOV         word ptr -0x24[BP],0x0000 
1559    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
155C    85 C0                     TEST        AX,AX 
155E    7D 0B                     JGE         L$177 
1560    89 46 DC                  MOV         word ptr -0x24[BP],AX 
1563    F7 5E DC                  NEG         word ptr -0x24[BP] 
1566    C7 46 0A 00 00            MOV         word ptr 0xa[BP],0x0000 
156B                          L$177:
156B    FF 4E E0                  DEC         word ptr -0x20[BP] 
156E    83 7E E0 FF               CMP         word ptr -0x20[BP],0xffff 
1572    75 03                     JNE         L$179 
1574                          L$178:
1574    E9 8E F7                  JMP         L$113 
1577                          L$179:
1577    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
157A    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
157D    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
1580    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
1583    7D EF                     JGE         L$178 
1585    85 C0                     TEST        AX,AX 
1587    7C 48                     JL          L$180 
1589    89 C3                     MOV         BX,AX 
158B    D1 E3                     SHL         BX,0x01 
158D    D1 E3                     SHL         BX,0x01 
158F    8B 76 D4                  MOV         SI,word ptr -0x2c[BP] 
1592    C5 44 0E                  LDS         AX,dword ptr 0xe[SI] 
1595    01 C3                     ADD         BX,AX 
1597    31 C0                     XOR         AX,AX 
1599    8B 17                     MOV         DX,word ptr [BX] 
159B    03 56 0A                  ADD         DX,word ptr 0xa[BP] 
159E    13 47 02                  ADC         AX,word ptr 0x2[BX] 
15A1    89 56 F0                  MOV         word ptr -0x10[BP],DX 
15A4    89 46 F8                  MOV         word ptr -0x8[BP],AX 
15A7    C7 46 EA 00 80            MOV         word ptr -0x16[BP],0x8000 
15AC    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
15AF    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
15B2    8B 07                     MOV         AX,word ptr [BX] 
15B4    89 46 DA                  MOV         word ptr -0x26[BP],AX 
15B7    8B 47 20                  MOV         AX,word ptr 0x20[BX] 
15BA    89 46 D8                  MOV         word ptr -0x28[BP],AX 
15BD    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
15C0    89 46 EE                  MOV         word ptr -0x12[BP],AX 
15C3    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
15C6    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
15C9    C7 46 E6 00 00            MOV         word ptr -0x1a[BP],0x0000 
15CE    E9 88 00                  JMP         L$189 
15D1                          L$180:
15D1    83 46 EC 02               ADD         word ptr -0x14[BP],0x0002 
15D5    FF 46 0C                  INC         word ptr 0xc[BP] 
15D8    EB 91                     JMP         L$177 
15DA                          L$181:
15DA    85 C0                     TEST        AX,AX 
15DC    7C 61                     JL          L$186 
15DE    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
15E1    85 46 EA                  TEST        word ptr -0x16[BP],AX 
15E4    75 59                     JNE         L$186 
15E6    8B 46 D8                  MOV         AX,word ptr -0x28[BP] 
15E9    85 46 EA                  TEST        word ptr -0x16[BP],AX 
15EC    74 27                     JE          L$183 
15EE    C6 46 FE 0F               MOV         byte ptr -0x2[BP],0x0f 
15F2    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
15F6    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
15F9    74 10                     JE          L$182 
15FB    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
15FE    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
1602    89 C2                     MOV         DX,AX 
1604    33 DB                     XOR         BX,BX 
1606    B8 05 4F                  MOV         AX,0x4f05 
1609    CD 10                     INT         0x10 
160B                          L$182:
160B    B8 00 A0                  MOV         AX,0xa000 
160E    8E D8                     MOV         DS,AX 
1610    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1613    EB 25                     JMP         L$185 
1615                          L$183:
1615    C6 46 FC 00               MOV         byte ptr -0x4[BP],0x00 
1619    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
161D    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
1620    74 10                     JE          L$184 
1622    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1625    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
1629    89 C2                     MOV         DX,AX 
162B    33 DB                     XOR         BX,BX 
162D    B8 05 4F                  MOV         AX,0x4f05 
1630    CD 10                     INT         0x10 
1632                          L$184:
1632    B8 00 A0                  MOV         AX,0xa000 
1635    8E D8                     MOV         DS,AX 
1637    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
163A                          L$185:
163A    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
163D    88 07                     MOV         byte ptr [BX],AL 
163F                          L$186:
163F    FF 46 EE                  INC         word ptr -0x12[BP] 
1642    83 46 F0 01               ADD         word ptr -0x10[BP],0x0001 
1646    83 56 F8 00               ADC         word ptr -0x8[BP],0x0000 
164A                          L$187:
164A    D1 6E EA                  SHR         word ptr -0x16[BP],0x01 
164D    FF 46 E6                  INC         word ptr -0x1a[BP] 
1650    83 7E E6 10               CMP         word ptr -0x1a[BP],0x0010 
1654    7C 03                     JL          L$189 
1656                          L$188:
1656    E9 78 FF                  JMP         L$180 
1659                          L$189:
1659    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
165C    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
165F    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
1662    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
1665    7D EF                     JGE         L$188 
1667    83 7E E2 00               CMP         word ptr -0x1e[BP],0x0000 
166B    75 03                     JNE         L$190 
166D    E9 6A FF                  JMP         L$181 
1670                          L$190:
1670    FF 4E E2                  DEC         word ptr -0x1e[BP] 
1673    EB D5                     JMP         L$187 

Routine Size: 698 bytes,    Routine Base: SurfVESA_TEXT + 13BB

1675                          void far DrawSurface_8BPP_VESA::HideCursor():
1675    53                        PUSH        BX 
1676    51                        PUSH        CX 
1677    56                        PUSH        SI 
1678    57                        PUSH        DI 
1679    55                        PUSH        BP 
167A    89 E5                     MOV         BP,SP 
167C    83 EC 1A                  SUB         SP,0x001a 
167F    50                        PUSH        AX 
1680    52                        PUSH        DX 
1681    8E DA                     MOV         DS,DX 
1683    89 C3                     MOV         BX,AX 
1685    83 BF 16 01 00            CMP         word ptr 0x116[BX],0x0000 
168A    7C 15                     JL          L$191 
168C    C7 46 EE F0 FF            MOV         word ptr -0x12[BP],0xfff0 
1691    89 56 F4                  MOV         word ptr -0xc[BP],DX 
1694    05 16 00                  ADD         AX,0x0016 
1697    89 46 FE                  MOV         word ptr -0x2[BP],AX 
169A    C7 46 F6 00 00            MOV         word ptr -0xa[BP],0x0000 
169F    EB 0F                     JMP         L$193 
16A1                          L$191:
16A1    E9 1D 01                  JMP         L$200 
16A4                          L$192:
16A4    FF 46 F6                  INC         word ptr -0xa[BP] 
16A7    83 7E F6 10               CMP         word ptr -0xa[BP],0x0010 
16AB    7C 03                     JL          L$193 
16AD    E9 05 01                  JMP         L$199 
16B0                          L$193:
16B0    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
16B3    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
16B6    8B 87 18 01               MOV         AX,word ptr 0x118[BX] 
16BA    03 46 F6                  ADD         AX,word ptr -0xa[BP] 
16BD    D1 E0                     SHL         AX,0x01 
16BF    D1 E0                     SHL         AX,0x01 
16C1    C5 57 0E                  LDS         DX,dword ptr 0xe[BX] 
16C4    89 D3                     MOV         BX,DX 
16C6    01 C3                     ADD         BX,AX 
16C8    8E 46 E2                  MOV         ES,word ptr -0x1e[BP] 
16CB    8B 76 E4                  MOV         SI,word ptr -0x1c[BP] 
16CE    26 8B 84 16 01            MOV         AX,word ptr ES:0x116[SI] 
16D3    31 D2                     XOR         DX,DX 
16D5    03 07                     ADD         AX,word ptr [BX] 
16D7    13 57 02                  ADC         DX,word ptr 0x2[BX] 
16DA    89 46 F8                  MOV         word ptr -0x8[BP],AX 
16DD    89 56 FA                  MOV         word ptr -0x6[BP],DX 
16E0    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
16E3    77 03                     JA          L$194 
16E5    E9 92 00                  JMP         L$197 
16E8                          L$194:
16E8    BB 00 00                  MOV         BX,0x0000 
16EB    29 C3                     SUB         BX,AX 
16ED    89 5E FC                  MOV         word ptr -0x4[BP],BX 
16F0    53                        PUSH        BX 
16F1    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
16F4    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
16F7    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
16FA    89 46 E8                  MOV         word ptr -0x18[BP],AX 
16FD    36 3B 16 00 00            CMP         DX,word ptr SS:short unsigned far CurrentVESABank 
1702    74 0C                     JE          L$195 
1704    36 89 16 00 00            MOV         word ptr SS:short unsigned far CurrentVESABank,DX 
1709    33 DB                     XOR         BX,BX 
170B    B8 05 4F                  MOV         AX,0x4f05 
170E    CD 10                     INT         0x10 
1710                          L$195:
1710    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
1713    8B 4E E8                  MOV         CX,word ptr -0x18[BP] 
1716    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1719    BA 00 A0                  MOV         DX,0xa000 
171C    9A 00 00 00 00            CALL        memcpy_ 
1721    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
1724    01 46 FE                  ADD         word ptr -0x2[BP],AX 
1727    31 C0                     XOR         AX,AX 
1729    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
172C    01 56 F8                  ADD         word ptr -0x8[BP],DX 
172F    11 46 FA                  ADC         word ptr -0x6[BP],AX 
1732    B8 10 00                  MOV         AX,0x0010 
1735    29 D0                     SUB         AX,DX 
1737    50                        PUSH        AX 
1738    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
173B    89 46 EC                  MOV         word ptr -0x14[BP],AX 
173E    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1741    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1744    36 A1 00 00               MOV         AX,word ptr SS:short unsigned far CurrentVESABank 
1748    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
174B    74 10                     JE          L$196 
174D    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1750    36 A3 00 00               MOV         word ptr SS:short unsigned far CurrentVESABank,AX 
1754    89 C2                     MOV         DX,AX 
1756    33 DB                     XOR         BX,BX 
1758    B8 05 4F                  MOV         AX,0x4f05 
175B    CD 10                     INT         0x10 
175D                          L$196:
175D    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
1760    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
1763    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1766    BA 00 A0                  MOV         DX,0xa000 
1769    9A 00 00 00 00            CALL        memcpy_ 
176E    B8 10 00                  MOV         AX,0x0010 
1771    2B 46 FC                  SUB         AX,word ptr -0x4[BP] 
1774    01 46 FE                  ADD         word ptr -0x2[BP],AX 
1777    E9 2A FF                  JMP         L$192 
177A                          L$197:
177A    B8 10 00                  MOV         AX,0x0010 
177D    50                        PUSH        AX 
177E    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
1781    89 46 EA                  MOV         word ptr -0x16[BP],AX 
1784    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1787    89 46 F2                  MOV         word ptr -0xe[BP],AX 
178A    36 3B 16 00 00            CMP         DX,word ptr SS:short unsigned far CurrentVESABank 
178F    74 0C                     JE          L$198 
1791    36 89 16 00 00            MOV         word ptr SS:short unsigned far CurrentVESABank,DX 
1796    33 DB                     XOR         BX,BX 
1798    B8 05 4F                  MOV         AX,0x4f05 
179B    CD 10                     INT         0x10 
179D                          L$198:
179D    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
17A0    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
17A3    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
17A6    BA 00 A0                  MOV         DX,0xa000 
17A9    9A 00 00 00 00            CALL        memcpy_ 
17AE    83 46 FE 10               ADD         word ptr -0x2[BP],0x0010 
17B2    E9 EF FE                  JMP         L$192 
17B5                          L$199:
17B5    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
17B8    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
17BB    C7 87 16 01 FF FF         MOV         word ptr 0x116[BX],0xffff 
17C1                          L$200:
17C1    89 EC                     MOV         SP,BP 
17C3    5D                        POP         BP 
17C4    5F                        POP         DI 
17C5    5E                        POP         SI 
17C6    59                        POP         CX 
17C7    5B                        POP         BX 
17C8    CB                        RETF        

Routine Size: 340 bytes,    Routine Base: SurfVESA_TEXT + 1675

No disassembly errors

List of external references

SYMBOL
-------
char unsigned far grab[]0E06 0E32 0E5E 
char unsigned far inner[]
			0D8C 0DA1 0EBC 
char unsigned far widgetEdge[]
			0DBB 0EA2 
char unsigned far widgetInner[]
			0DE1 0DEC 0E1C 0E48 0E74 
memcpy_			0886 08CF 0CB1 105B 10AC 10FE 117F 1220 1271 12C3 1344 147F 14F2 1533 171D 176A 17AA 
memset_			014C 01B5 0367 03D3 0F83 0FC6 
short unsigned far CurrentVESABank
			012F 0136 016B 0177 0198 019F 024C 0253 034A 0351 0386 0392 03B6 03BD 0648 0654 0869 0870 08AB 08B7 08E5 08EC 09CC 09D8 0ABF 0ACB 0B2A 0B36 0C01 0C0D 0C94 0C9B 0CED 0CFA 0F5F 0F6B 0FA2 0FAE 0FDD 0FE9 1031 103D 1088 1094 10DA 10E6 1155 1161 1196 11A2 11D6 11E2 11FB 1204 124D 1259 129F 12AB 131F 1328 135B 1367 139B 13A7 1462 1469 14D5 14DC 150F 151B 15F4 1600 161B 1627 1700 1707 1746 1752 178D 1794 
VideoDriver far * far Platform::video
			0EEE 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			07D3 080E 0926 0961 0A1F 0A4F 
void far * far operator new []( int unsigned )
			003D 004E 
void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int )
			0D96 0DAB 0DC5 0DF6 0E10 0E26 0E3C 0E52 0E68 0E7E 0EAC 0EC6 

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
0000                          L$201:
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
0000                          L$202:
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
0000                          L$203:
0000                          void far DrawSurface::HideCursor():
0000    CB                        RETF        

Routine Size: 1 bytes,    Routine Base: W?HideCursor$:DrawSurface$f()v + 0000

No disassembly errors

List of external references

SYMBOL
-------

Segment: SurfVESA_DATA2 BYTE USE16 000000A2 bytes
0000                          L$204:
0000    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
0010    72 66 56 45 53 41 2E 63 70 70 00                rfVESA.cpp.
001B                          L$205:
001B    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
002B    72 66 56 45 53 41 2E 63 70 70 00                rfVESA.cpp.
0036                          L$206:
0036    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
0046    72 66 56 45 53 41 2E 63 70 70 00                rfVESA.cpp.
0051                          L$207:
0051    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
0061    72 66 56 45 53 41 2E 63 70 70 00                rfVESA.cpp.
006C                          L$208:
006C    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
007C    72 66 56 45 53 41 2E 63 70 70 00                rfVESA.cpp.
0087                          L$209:
0087    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
0097    72 66 56 45 53 41 2E 63 70 70 00                rfVESA.cpp.

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'SurfVESA_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004                          L$210:
0004    00 00 00 00                                     DD	void far DrawSurface::Clear()
0008    00 00 00 00                                     DD	void far DrawSurface::HLine( DrawContext far &, int, int, int, char unsigned )
000C    00 00 00 00                                     DD	void far DrawSurface::VLine( DrawContext far &, int, int, int, char unsigned )
0010    00 00 00 00                                     DD	void far DrawSurface::FillRect( DrawContext far &, int, int, int, int, char unsigned )
0014    00 00 00 00                                     DD	void far DrawSurface::InvertRect( DrawContext far &, int, int, int, int )
0018    00 00 00 00                                     DD	void far DrawSurface::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type )
001C    00 00 00 00                                     DD	void far DrawSurface::BlitImage( DrawContext far &, Image far *, int, int )
0020    00 00 00 00                                     DD	void far DrawSurface::VerticalScrollBar( DrawContext far &, int, int, int, int, int )
0024    00 00 00 00                                     DD	L$201
0028    00 00 00 00                                     DD	L$202
002C    00 00 00 00                                     DD	L$203

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'SurfVESA_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004                          L$211:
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
			SurfVESA_TEXT		00000EDF
void far DrawSurface_8BPP_VESA::DrawCursor( MouseCursorData far *, int, int )
			SurfVESA_TEXT		000013BB
void far DrawSurface_8BPP_VESA::DrawScrollWidgetPart( char unsigned far *, int, int )
			SurfVESA_TEXT		00000C35
void far DrawSurface_8BPP_VESA::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type )
			SurfVESA_TEXT		000003E8
void far DrawSurface_8BPP_VESA::FillRect( DrawContext far &, int, int, int, int, char unsigned )
			SurfVESA_TEXT		0000026E
void far DrawSurface_8BPP_VESA::HideCursor()
			SurfVESA_TEXT		00001675
void far DrawSurface_8BPP_VESA::HLine( DrawContext far &, int, int, int, char unsigned )
			SurfVESA_TEXT		0000009E
void far DrawSurface_8BPP_VESA::InvertRect( DrawContext far &, int, int, int, int )
			SurfVESA_TEXT		00000B4B
void far DrawSurface_8BPP_VESA::ScrollScreen( int, int, int, int )
			SurfVESA_TEXT		00000FFC
void far DrawSurface_8BPP_VESA::VerticalScrollBar( DrawContext far &, int, int, int, int, int )
			SurfVESA_TEXT		00000D0D
void far DrawSurface_8BPP_VESA::VLine( DrawContext far &, int, int, int, char unsigned )
			SurfVESA_TEXT		000001C1
