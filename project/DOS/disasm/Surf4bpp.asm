Module: F:\DOS\MICROWEB\dev\src\DOS\Surf4bpp.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Surf4bpp_TEXT BYTE USE16 00000F91 bytes
0000                          far DrawSurface_4BPP::DrawSurface_4BPP( int, int ):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    89 C6                     MOV         SI,AX 
0004    89 D7                     MOV         DI,DX 
0006    8E DA                     MOV         DS,DX 
0008    89 5C 04                  MOV         word ptr 0x4[SI],BX 
000B    89 4C 06                  MOV         word ptr 0x6[SI],CX 
000E    C7 44 0A 04 00            MOV         word ptr 0xa[SI],offset L$118 
0013    C7 44 0C 00 00            MOV         word ptr 0xc[SI],void (far * const far __vftbl[])() 
0018    C7 44 0A 04 00            MOV         word ptr 0xa[SI],offset L$119 
001D    C7 44 0C 00 00            MOV         word ptr 0xc[SI],void (far * const far __vftbl[])() 
0022    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0025    D1 E0                     SHL         AX,0x01 
0027    D1 E0                     SHL         AX,0x01 
0029    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
002E    8E DF                     MOV         DS,DI 
0030    89 04                     MOV         word ptr [SI],AX 
0032    89 54 02                  MOV         word ptr 0x2[SI],DX 
0035    C6 44 08 03               MOV         byte ptr 0x8[SI],0x03 
0039    89 F0                     MOV         AX,SI 
003B    89 FA                     MOV         DX,DI 
003D    5F                        POP         DI 
003E    5E                        POP         SI 
003F    CB                        RETF        

Routine Size: 64 bytes,    Routine Base: Surf4bpp_TEXT + 0000

0040                          void far DrawSurface_4BPP::HLine( DrawContext far &, int, int, int, char unsigned ):
0040    56                        PUSH        SI 
0041    57                        PUSH        DI 
0042    55                        PUSH        BP 
0043    89 E5                     MOV         BP,SP 
0045    83 EC 06                  SUB         SP,0x0006 
0048    89 C7                     MOV         DI,AX 
004A    89 56 FA                  MOV         word ptr -0x6[BP],DX 
004D    8E D9                     MOV         DS,CX 
004F    8B 76 0E                  MOV         SI,word ptr 0xe[BP] 
0052    8B 57 0C                  MOV         DX,word ptr 0xc[BX] 
0055    01 56 0A                  ADD         word ptr 0xa[BP],DX 
0058    8B 57 0E                  MOV         DX,word ptr 0xe[BX] 
005B    01 56 0C                  ADD         word ptr 0xc[BP],DX 
005E    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0061    3B 57 06                  CMP         DX,word ptr 0x6[BX] 
0064    7D 03                     JGE         L$2 
0066                          L$1:
0066    E9 20 01                  JMP         L$10 
0069                          L$2:
0069    3B 57 0A                  CMP         DX,word ptr 0xa[BX] 
006C    7D F8                     JGE         L$1 
006E    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
0071    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0074    39 C2                     CMP         DX,AX 
0076    7D 0A                     JGE         L$3 
0078    89 C2                     MOV         DX,AX 
007A    2B 56 0A                  SUB         DX,word ptr 0xa[BP] 
007D    29 D6                     SUB         SI,DX 
007F    89 46 0A                  MOV         word ptr 0xa[BP],AX 
0082                          L$3:
0082    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
0085    01 F1                     ADD         CX,SI 
0087    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
008A    39 C1                     CMP         CX,AX 
008C    7C 05                     JL          L$4 
008E    89 C6                     MOV         SI,AX 
0090    2B 76 0A                  SUB         SI,word ptr 0xa[BP] 
0093                          L$4:
0093    85 F6                     TEST        SI,SI 
0095    7E CF                     JLE         L$1 
0097    BA 05 00                  MOV         DX,0x0005 
009A    B8 CE 03                  MOV         AX,0x03ce 
009D    9A 00 00 00 00            CALL        outp_ 
00A2    BA 02 00                  MOV         DX,0x0002 
00A5    B8 CF 03                  MOV         AX,0x03cf 
00A8    9A 00 00 00 00            CALL        outp_ 
00AD    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
00B0    D1 E3                     SHL         BX,0x01 
00B2    D1 E3                     SHL         BX,0x01 
00B4    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
00B7    C5 0D                     LDS         CX,dword ptr [DI] 
00B9    89 CF                     MOV         DI,CX 
00BB    01 DF                     ADD         DI,BX 
00BD    8B 1D                     MOV         BX,word ptr [DI] 
00BF    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
00C2    89 56 FC                  MOV         word ptr -0x4[BP],DX 
00C5    B1 03                     MOV         CL,0x03 
00C7    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
00CA    D3 FA                     SAR         DX,CL 
00CC    89 D1                     MOV         CX,DX 
00CE    01 D3                     ADD         BX,DX 
00D0    30 D1                     XOR         CL,DL 
00D2                          L$5:
00D2    4E                        DEC         SI 
00D3    83 FE FF                  CMP         SI,0xffff 
00D6    74 14                     JE          L$6 
00D8    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
00DB    83 E7 07                  AND         DI,0x0007 
00DE    36 0A 8D 00 00            OR          CL,byte ptr SS:char unsigned far pixelBitmasks[][DI] 
00E3    FF 46 0A                  INC         word ptr 0xa[BP] 
00E6    F6 46 0A 07               TEST        byte ptr 0xa[BP],0x07 
00EA    75 E6                     JNE         L$5 
00EC                          L$6:
00EC    BA 08 00                  MOV         DX,0x0008 
00EF    B8 CE 03                  MOV         AX,0x03ce 
00F2    9A 00 00 00 00            CALL        outp_ 
00F7    30 ED                     XOR         CH,CH 
00F9    89 CA                     MOV         DX,CX 
00FB    B8 CF 03                  MOV         AX,0x03cf 
00FE    9A 00 00 00 00            CALL        outp_ 
0103    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0106    8A 07                     MOV         AL,byte ptr [BX] 
0108    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
010B    8A 46 10                  MOV         AL,byte ptr 0x10[BP] 
010E    88 07                     MOV         byte ptr [BX],AL 
0110    43                        INC         BX 
0111    85 F6                     TEST        SI,SI 
0113    74 74                     JE          L$10 
0115    BA FF 00                  MOV         DX,0x00ff 
0118    B8 CF 03                  MOV         AX,0x03cf 
011B    9A 00 00 00 00            CALL        outp_ 
0120    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0123                          L$7:
0123    8D 57 01                  LEA         DX,0x1[BX] 
0126    83 FE 08                  CMP         SI,0x0008 
0129    7C 11                     JL          L$8 
012B    83 EE 08                  SUB         SI,0x0008 
012E    8A 07                     MOV         AL,byte ptr [BX] 
0130    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0133    8A 46 10                  MOV         AL,byte ptr 0x10[BP] 
0136    88 07                     MOV         byte ptr [BX],AL 
0138    89 D3                     MOV         BX,DX 
013A    EB E7                     JMP         L$7 
013C                          L$8:
013C    85 F6                     TEST        SI,SI 
013E    7E 1E                     JLE         L$9 
0140    36 8A 8C 00 00            MOV         CL,byte ptr SS:char unsigned far pixelEndBitmasks[][SI] 
0145    30 ED                     XOR         CH,CH 
0147    89 CA                     MOV         DX,CX 
0149    B8 CF 03                  MOV         AX,0x03cf 
014C    9A 00 00 00 00            CALL        outp_ 
0151    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0154    8A 07                     MOV         AL,byte ptr [BX] 
0156    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0159    8A 46 10                  MOV         AL,byte ptr 0x10[BP] 
015C    88 07                     MOV         byte ptr [BX],AL 
015E                          L$9:
015E    BA 05 00                  MOV         DX,0x0005 
0161    B8 CE 03                  MOV         AX,0x03ce 
0164    9A 00 00 00 00            CALL        outp_ 
0169    31 D2                     XOR         DX,DX 
016B    B8 CF 03                  MOV         AX,0x03cf 
016E    9A 00 00 00 00            CALL        outp_ 
0173    BA 08 00                  MOV         DX,0x0008 
0176    B8 CE 03                  MOV         AX,0x03ce 
0179    9A 00 00 00 00            CALL        outp_ 
017E    BA FF 00                  MOV         DX,0x00ff 
0181    B8 CF 03                  MOV         AX,0x03cf 
0184    9A 00 00 00 00            CALL        outp_ 
0189                          L$10:
0189    89 EC                     MOV         SP,BP 
018B    5D                        POP         BP 
018C    5F                        POP         DI 
018D    5E                        POP         SI 
018E    CA 08 00                  RETF        0x0008 

Routine Size: 337 bytes,    Routine Base: Surf4bpp_TEXT + 0040

0191                          void far DrawSurface_4BPP::VLine( DrawContext far &, int, int, int, char unsigned ):
0191    56                        PUSH        SI 
0192    57                        PUSH        DI 
0193    55                        PUSH        BP 
0194    89 E5                     MOV         BP,SP 
0196    50                        PUSH        AX 
0197    50                        PUSH        AX 
0198    89 C6                     MOV         SI,AX 
019A    89 56 FC                  MOV         word ptr -0x4[BP],DX 
019D    8E D9                     MOV         DS,CX 
019F    8B 7E 0C                  MOV         DI,word ptr 0xc[BP] 
01A2    8B 57 0C                  MOV         DX,word ptr 0xc[BX] 
01A5    01 56 0A                  ADD         word ptr 0xa[BP],DX 
01A8    03 7F 0E                  ADD         DI,word ptr 0xe[BX] 
01AB    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
01AE    3B 57 08                  CMP         DX,word ptr 0x8[BX] 
01B1    7D D6                     JGE         L$10 
01B3    3B 57 04                  CMP         DX,word ptr 0x4[BX] 
01B6    7C D1                     JL          L$10 
01B8    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
01BB    39 C7                     CMP         DI,AX 
01BD    7D 09                     JGE         L$11 
01BF    89 C2                     MOV         DX,AX 
01C1    29 FA                     SUB         DX,DI 
01C3    29 56 0E                  SUB         word ptr 0xe[BP],DX 
01C6    89 C7                     MOV         DI,AX 
01C8                          L$11:
01C8    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
01CB    39 C7                     CMP         DI,AX 
01CD    7D BA                     JGE         L$10 
01CF    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
01D2    01 FA                     ADD         DX,DI 
01D4    39 C2                     CMP         DX,AX 
01D6    7E 07                     JLE         L$12 
01D8    89 C2                     MOV         DX,AX 
01DA    29 FA                     SUB         DX,DI 
01DC    89 56 0E                  MOV         word ptr 0xe[BP],DX 
01DF                          L$12:
01DF    83 7E 0E 00               CMP         word ptr 0xe[BP],0x0000 
01E3    7E A4                     JLE         L$10 
01E5    BA 05 00                  MOV         DX,0x0005 
01E8    B8 CE 03                  MOV         AX,0x03ce 
01EB    9A 00 00 00 00            CALL        outp_ 
01F0    BA 02 00                  MOV         DX,0x0002 
01F3    B8 CF 03                  MOV         AX,0x03cf 
01F6    9A 00 00 00 00            CALL        outp_ 
01FB    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
01FE    83 E3 07                  AND         BX,0x0007 
0201    36 8A 9F 00 00            MOV         BL,byte ptr SS:char unsigned far pixelBitmasks[][BX] 
0206    B1 03                     MOV         CL,0x03 
0208    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
020B    D3 FA                     SAR         DX,CL 
020D    89 D1                     MOV         CX,DX 
020F    BA 08 00                  MOV         DX,0x0008 
0212    B8 CE 03                  MOV         AX,0x03ce 
0215    9A 00 00 00 00            CALL        outp_ 
021A    88 DA                     MOV         DL,BL 
021C    30 F6                     XOR         DH,DH 
021E    B8 CF 03                  MOV         AX,0x03cf 
0221    9A 00 00 00 00            CALL        outp_ 
0226                          L$13:
0226    FF 4E 0E                  DEC         word ptr 0xe[BP] 
0229    83 7E 0E FF               CMP         word ptr 0xe[BP],0xffff 
022D    75 03                     JNE         L$14 
022F    E9 2C FF                  JMP         L$9 
0232                          L$14:
0232    89 FB                     MOV         BX,DI 
0234    D1 E3                     SHL         BX,0x01 
0236    D1 E3                     SHL         BX,0x01 
0238    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
023B    C5 14                     LDS         DX,dword ptr [SI] 
023D    01 D3                     ADD         BX,DX 
023F    C5 17                     LDS         DX,dword ptr [BX] 
0241    89 D3                     MOV         BX,DX 
0243    01 CB                     ADD         BX,CX 
0245    8A 07                     MOV         AL,byte ptr [BX] 
0247    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
024A    8A 46 10                  MOV         AL,byte ptr 0x10[BP] 
024D    88 07                     MOV         byte ptr [BX],AL 
024F    47                        INC         DI 
0250    EB D4                     JMP         L$13 

Routine Size: 193 bytes,    Routine Base: Surf4bpp_TEXT + 0191

0252                          void far DrawSurface_4BPP::FillRect( DrawContext far &, int, int, int, int, char unsigned ):
0252    56                        PUSH        SI 
0253    57                        PUSH        DI 
0254    55                        PUSH        BP 
0255    89 E5                     MOV         BP,SP 
0257    50                        PUSH        AX 
0258    50                        PUSH        AX 
0259    50                        PUSH        AX 
025A    52                        PUSH        DX 
025B    8E D9                     MOV         DS,CX 
025D    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
0260    01 46 0A                  ADD         word ptr 0xa[BP],AX 
0263    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
0266    01 46 0C                  ADD         word ptr 0xc[BP],AX 
0269    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
026C    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
026F    7D 0F                     JGE         L$15 
0271    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0274    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
0277    29 46 0E                  SUB         word ptr 0xe[BP],AX 
027A    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
027D    89 46 0A                  MOV         word ptr 0xa[BP],AX 
0280                          L$15:
0280    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0283    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0286    7D 0F                     JGE         L$16 
0288    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
028B    2B 46 0C                  SUB         AX,word ptr 0xc[BP] 
028E    29 46 10                  SUB         word ptr 0x10[BP],AX 
0291    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0294    89 46 0C                  MOV         word ptr 0xc[BP],AX 
0297                          L$16:
0297    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
029A    03 46 0E                  ADD         AX,word ptr 0xe[BP] 
029D    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
02A0    7E 09                     JLE         L$17 
02A2    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
02A5    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
02A8    89 46 0E                  MOV         word ptr 0xe[BP],AX 
02AB                          L$17:
02AB    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
02AE    03 46 10                  ADD         AX,word ptr 0x10[BP] 
02B1    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
02B4    7E 09                     JLE         L$18 
02B6    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
02B9    2B 46 0C                  SUB         AX,word ptr 0xc[BP] 
02BC    89 46 10                  MOV         word ptr 0x10[BP],AX 
02BF                          L$18:
02BF    83 7E 0E 00               CMP         word ptr 0xe[BP],0x0000 
02C3    7F 03                     JG          L$20 
02C5                          L$19:
02C5    E9 12 01                  JMP         L$29 
02C8                          L$20:
02C8    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
02CC    7E F7                     JLE         L$19 
02CE    BA 05 00                  MOV         DX,0x0005 
02D1    B8 CE 03                  MOV         AX,0x03ce 
02D4    9A 00 00 00 00            CALL        outp_ 
02D9    BA 02 00                  MOV         DX,0x0002 
02DC    B8 CF 03                  MOV         AX,0x03cf 
02DF    9A 00 00 00 00            CALL        outp_ 
02E4                          L$21:
02E4    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
02E8    75 03                     JNE         L$22 
02EA    E9 C2 00                  JMP         L$28 
02ED                          L$22:
02ED    8B 76 0E                  MOV         SI,word ptr 0xe[BP] 
02F0    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
02F3    D1 E0                     SHL         AX,0x01 
02F5    D1 E0                     SHL         AX,0x01 
02F7    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
02FA    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
02FD    8B 1F                     MOV         BX,word ptr [BX] 
02FF    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
0302    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
0305    89 DF                     MOV         DI,BX 
0307    01 C7                     ADD         DI,AX 
0309    8B 1D                     MOV         BX,word ptr [DI] 
030B    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
030E    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0311    B1 03                     MOV         CL,0x03 
0313    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0316    D3 F8                     SAR         AX,CL 
0318    01 C3                     ADD         BX,AX 
031A    30 C9                     XOR         CL,CL 
031C    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
031F                          L$23:
031F    4E                        DEC         SI 
0320    83 FE FF                  CMP         SI,0xffff 
0323    74 0F                     JE          L$24 
0325    89 C7                     MOV         DI,AX 
0327    83 E7 07                  AND         DI,0x0007 
032A    36 0A 8D 00 00            OR          CL,byte ptr SS:char unsigned far pixelBitmasks[][DI] 
032F    40                        INC         AX 
0330    A8 07                     TEST        AL,0x07 
0332    75 EB                     JNE         L$23 
0334                          L$24:
0334    BA 08 00                  MOV         DX,0x0008 
0337    B8 CE 03                  MOV         AX,0x03ce 
033A    9A 00 00 00 00            CALL        outp_ 
033F    30 ED                     XOR         CH,CH 
0341    89 CA                     MOV         DX,CX 
0343    B8 CF 03                  MOV         AX,0x03cf 
0346    9A 00 00 00 00            CALL        outp_ 
034B    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
034E    8A 07                     MOV         AL,byte ptr [BX] 
0350    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0353    8A 46 12                  MOV         AL,byte ptr 0x12[BP] 
0356    88 07                     MOV         byte ptr [BX],AL 
0358    43                        INC         BX 
0359    85 F6                     TEST        SI,SI 
035B    74 49                     JE          L$27 
035D    BA FF 00                  MOV         DX,0x00ff 
0360    B8 CF 03                  MOV         AX,0x03cf 
0363    9A 00 00 00 00            CALL        outp_ 
0368    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
036B                          L$25:
036B    8D 4F 01                  LEA         CX,0x1[BX] 
036E    83 FE 08                  CMP         SI,0x0008 
0371    7C 11                     JL          L$26 
0373    83 EE 08                  SUB         SI,0x0008 
0376    8A 07                     MOV         AL,byte ptr [BX] 
0378    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
037B    8A 46 12                  MOV         AL,byte ptr 0x12[BP] 
037E    88 07                     MOV         byte ptr [BX],AL 
0380    89 CB                     MOV         BX,CX 
0382    EB E7                     JMP         L$25 
0384                          L$26:
0384    85 F6                     TEST        SI,SI 
0386    7E 1E                     JLE         L$27 
0388    36 8A 8C 00 00            MOV         CL,byte ptr SS:char unsigned far pixelEndBitmasks[][SI] 
038D    30 ED                     XOR         CH,CH 
038F    89 CA                     MOV         DX,CX 
0391    B8 CF 03                  MOV         AX,0x03cf 
0394    9A 00 00 00 00            CALL        outp_ 
0399    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
039C    8A 07                     MOV         AL,byte ptr [BX] 
039E    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
03A1    8A 46 12                  MOV         AL,byte ptr 0x12[BP] 
03A4    88 07                     MOV         byte ptr [BX],AL 
03A6                          L$27:
03A6    FF 4E 10                  DEC         word ptr 0x10[BP] 
03A9    FF 46 0C                  INC         word ptr 0xc[BP] 
03AC    E9 35 FF                  JMP         L$21 
03AF                          L$28:
03AF    BA 05 00                  MOV         DX,0x0005 
03B2    B8 CE 03                  MOV         AX,0x03ce 
03B5    9A 00 00 00 00            CALL        outp_ 
03BA    31 D2                     XOR         DX,DX 
03BC    B8 CF 03                  MOV         AX,0x03cf 
03BF    9A 00 00 00 00            CALL        outp_ 
03C4    BA 08 00                  MOV         DX,0x0008 
03C7    B8 CE 03                  MOV         AX,0x03ce 
03CA    9A 00 00 00 00            CALL        outp_ 
03CF    BA FF 00                  MOV         DX,0x00ff 
03D2    B8 CF 03                  MOV         AX,0x03cf 
03D5    9A 00 00 00 00            CALL        outp_ 
03DA                          L$29:
03DA    89 EC                     MOV         SP,BP 
03DC    5D                        POP         BP 
03DD    5F                        POP         DI 
03DE    5E                        POP         SI 
03DF    CA 0A 00                  RETF        0x000a 

Routine Size: 400 bytes,    Routine Base: Surf4bpp_TEXT + 0252

03E2                          void far DrawSurface_4BPP::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type ):
03E2    56                        PUSH        SI 
03E3    57                        PUSH        DI 
03E4    55                        PUSH        BP 
03E5    89 E5                     MOV         BP,SP 
03E7    83 EC 28                  SUB         SP,0x0028 
03EA    89 C6                     MOV         SI,AX 
03EC    89 56 E8                  MOV         word ptr -0x18[BP],DX 
03EF    89 4E DA                  MOV         word ptr -0x26[BP],CX 
03F2    8E D9                     MOV         DS,CX 
03F4    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
03F7    01 46 12                  ADD         word ptr 0x12[BP],AX 
03FA    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
03FD    01 46 14                  ADD         word ptr 0x14[BP],AX 
0400    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
0403    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
0406    C5 7E 0A                  LDS         DI,dword ptr 0xa[BP] 
0409    8A 85 60 04               MOV         AL,byte ptr 0x460[DI] 
040D    88 46 EC                  MOV         byte ptr -0x14[BP],AL 
0410    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
0413    8E D9                     MOV         DS,CX 
0415    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
0418    7C 03                     JL          L$31 
041A                          L$30:
041A    E9 FF 02                  JMP         L$54 
041D                          L$31:
041D    8B 46 14                  MOV         AX,word ptr 0x14[BP] 
0420    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0423    7D F5                     JGE         L$30 
0425    8A 46 EC                  MOV         AL,byte ptr -0x14[BP] 
0428    30 E4                     XOR         AH,AH 
042A    03 46 14                  ADD         AX,word ptr 0x14[BP] 
042D    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0430    7E 09                     JLE         L$32 
0432    8A 47 0A                  MOV         AL,byte ptr 0xa[BX] 
0435    2A 46 14                  SUB         AL,byte ptr 0x14[BP] 
0438    88 46 EC                  MOV         byte ptr -0x14[BP],AL 
043B                          L$32:
043B    8A 46 EC                  MOV         AL,byte ptr -0x14[BP] 
043E    30 E4                     XOR         AH,AH 
0440    03 46 14                  ADD         AX,word ptr 0x14[BP] 
0443    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0446    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0449    7C CF                     JL          L$30 
044B    30 ED                     XOR         CH,CH 
044D    8B 46 14                  MOV         AX,word ptr 0x14[BP] 
0450    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0453    7D 0D                     JGE         L$33 
0455    8A 47 06                  MOV         AL,byte ptr 0x6[BX] 
0458    2A 46 14                  SUB         AL,byte ptr 0x14[BP] 
045B    88 C5                     MOV         CH,AL 
045D    30 E4                     XOR         AH,AH 
045F    01 46 14                  ADD         word ptr 0x14[BP],AX 
0462                          L$33:
0462    BA 05 00                  MOV         DX,0x0005 
0465    B8 CE 03                  MOV         AX,0x03ce 
0468    9A 00 00 00 00            CALL        outp_ 
046D    BA 02 00                  MOV         DX,0x0002 
0470    B8 CF 03                  MOV         AX,0x03cf 
0473    9A 00 00 00 00            CALL        outp_ 
0478    BA 08 00                  MOV         DX,0x0008 
047B    B8 CE 03                  MOV         AX,0x03ce 
047E    9A 00 00 00 00            CALL        outp_ 
0483    F6 46 18 01               TEST        byte ptr 0x18[BP],0x01 
0487    74 05                     JE          L$34 
0489    B8 01 00                  MOV         AX,0x0001 
048C    EB 02                     JMP         L$35 
048E                          L$34:
048E    31 C0                     XOR         AX,AX 
0490                          L$35:
0490    88 46 F6                  MOV         byte ptr -0xa[BP],AL 
0493                          L$36:
0493    C5 7E 0E                  LDS         DI,dword ptr 0xe[BP] 
0496    8A 05                     MOV         AL,byte ptr [DI] 
0498    84 C0                     TEST        AL,AL 
049A    75 03                     JNE         L$37 
049C    E9 06 02                  JMP         L$52 
049F                          L$37:
049F    FF 46 0E                  INC         word ptr 0xe[BP] 
04A2    3C 20                     CMP         AL,0x20 
04A4    72 ED                     JB          L$36 
04A6    30 E4                     XOR         AH,AH 
04A8    2D 20 00                  SUB         AX,0x0020 
04AB    BA 05 00                  MOV         DX,0x0005 
04AE    F7 EA                     IMUL        DX 
04B0    C5 7E 0A                  LDS         DI,dword ptr 0xa[BP] 
04B3    01 C7                     ADD         DI,AX 
04B5    8A 05                     MOV         AL,byte ptr [DI] 
04B7    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
04BA    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
04BD    8A 65 02                  MOV         AH,byte ptr 0x2[DI] 
04C0    88 66 F0                  MOV         byte ptr -0x10[BP],AH 
04C3    8A 66 F4                  MOV         AH,byte ptr -0xc[BP] 
04C6    88 66 E0                  MOV         byte ptr -0x20[BP],AH 
04C9    C6 46 E1 00               MOV         byte ptr -0x1f[BP],0x00 
04CD    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
04D0    83 C2 07                  ADD         DX,0x0007 
04D3    B1 03                     MOV         CL,0x03 
04D5    D3 FA                     SAR         DX,CL 
04D7    88 56 EE                  MOV         byte ptr -0x12[BP],DL 
04DA    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
04DD    81 C2 61 04               ADD         DX,0x0461 
04E1    8C 5E D8                  MOV         word ptr -0x28[BP],DS 
04E4    03 55 03                  ADD         DX,word ptr 0x3[DI] 
04E7    89 56 DE                  MOV         word ptr -0x22[BP],DX 
04EA    8B 56 14                  MOV         DX,word ptr 0x14[BP] 
04ED    89 56 EA                  MOV         word ptr -0x16[BP],DX 
04F0    84 E4                     TEST        AH,AH 
04F2    74 9F                     JE          L$36 
04F4    8A 66 EC                  MOV         AH,byte ptr -0x14[BP] 
04F7    88 66 E0                  MOV         byte ptr -0x20[BP],AH 
04FA    C6 46 E1 00               MOV         byte ptr -0x1f[BP],0x00 
04FE    8A 56 F0                  MOV         DL,byte ptr -0x10[BP] 
0501    30 F6                     XOR         DH,DH 
0503    8B 7E E0                  MOV         DI,word ptr -0x20[BP] 
0506    4F                        DEC         DI 
0507    39 FA                     CMP         DX,DI 
0509    7E 05                     JLE         L$38 
050B    FE CC                     DEC         AH 
050D    88 66 F0                  MOV         byte ptr -0x10[BP],AH 
0510                          L$38:
0510    38 C5                     CMP         CH,AL 
0512    73 15                     JAE         L$39 
0514    88 46 E0                  MOV         byte ptr -0x20[BP],AL 
0517    C6 46 E1 00               MOV         byte ptr -0x1f[BP],0x00 
051B    88 EA                     MOV         DL,CH 
051D    30 F6                     XOR         DH,DH 
051F    8B 7E E0                  MOV         DI,word ptr -0x20[BP] 
0522    29 D7                     SUB         DI,DX 
0524    01 7E EA                  ADD         word ptr -0x16[BP],DI 
0527    EB 18                     JMP         L$40 
0529                          L$39:
0529    76 16                     JBE         L$40 
052B    88 EA                     MOV         DL,CH 
052D    30 F6                     XOR         DH,DH 
052F    30 E4                     XOR         AH,AH 
0531    29 C2                     SUB         DX,AX 
0533    89 D0                     MOV         AX,DX 
0535    8A 56 EE                  MOV         DL,byte ptr -0x12[BP] 
0538    30 F6                     XOR         DH,DH 
053A    F7 EA                     IMUL        DX 
053C    01 46 DE                  ADD         word ptr -0x22[BP],AX 
053F    88 E8                     MOV         AL,CH 
0541                          L$40:
0541    8A 66 F6                  MOV         AH,byte ptr -0xa[BP] 
0544    00 66 F4                  ADD         byte ptr -0xc[BP],AH 
0547    8A 56 F4                  MOV         DL,byte ptr -0xc[BP] 
054A    30 F6                     XOR         DH,DH 
054C    03 56 12                  ADD         DX,word ptr 0x12[BP] 
054F    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
0552    3B 57 08                  CMP         DX,word ptr 0x8[BX] 
0555    7F 3A                     JG          L$41 
0557    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
055A    D1 E2                     SHL         DX,0x01 
055C    D1 E2                     SHL         DX,0x01 
055E    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
0561    8B 3C                     MOV         DI,word ptr [SI] 
0563    8E 5C 02                  MOV         DS,word ptr 0x2[SI] 
0566    01 D7                     ADD         DI,DX 
0568    B1 03                     MOV         CL,0x03 
056A    8B 56 12                  MOV         DX,word ptr 0x12[BP] 
056D    D3 FA                     SAR         DX,CL 
056F    89 56 E0                  MOV         word ptr -0x20[BP],DX 
0572    8B 15                     MOV         DX,word ptr [DI] 
0574    89 56 DC                  MOV         word ptr -0x24[BP],DX 
0577    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
057A    89 56 E4                  MOV         word ptr -0x1c[BP],DX 
057D    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
0580    03 56 E0                  ADD         DX,word ptr -0x20[BP] 
0583    89 56 E2                  MOV         word ptr -0x1e[BP],DX 
0586    83 7E 12 00               CMP         word ptr 0x12[BP],0x0000 
058A    7C 6D                     JL          L$45 
058C    88 46 F2                  MOV         byte ptr -0xe[BP],AL 
058F    EB 31                     JMP         L$43 
0591                          L$41:
0591    E9 11 01                  JMP         L$52 
0594                          L$42:
0594    FF 46 EA                  INC         word ptr -0x16[BP] 
0597    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
059A    D1 E2                     SHL         DX,0x01 
059C    D1 E2                     SHL         DX,0x01 
059E    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
05A1    C5 3C                     LDS         DI,dword ptr [SI] 
05A3    01 D7                     ADD         DI,DX 
05A5    B1 03                     MOV         CL,0x03 
05A7    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
05AA    D3 F8                     SAR         AX,CL 
05AC    89 46 E0                  MOV         word ptr -0x20[BP],AX 
05AF    8B 15                     MOV         DX,word ptr [DI] 
05B1    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
05B4    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
05B7    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
05BA    01 D0                     ADD         AX,DX 
05BC    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
05BF    FE 46 F2                  INC         byte ptr -0xe[BP] 
05C2                          L$43:
05C2    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
05C5    3A 46 F0                  CMP         AL,byte ptr -0x10[BP] 
05C8    77 2F                     JA          L$45 
05CA    8A 46 12                  MOV         AL,byte ptr 0x12[BP] 
05CD    24 07                     AND         AL,0x07 
05CF    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
05D2    F6 46 18 02               TEST        byte ptr 0x18[BP],0x02 
05D6    74 17                     JE          L$44 
05D8    C5 7E 0A                  LDS         DI,dword ptr 0xa[BP] 
05DB    8A 85 60 04               MOV         AL,byte ptr 0x460[DI] 
05DF    30 E4                     XOR         AH,AH 
05E1    89 C2                     MOV         DX,AX 
05E3    D1 FA                     SAR         DX,0x01 
05E5    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
05E8    39 D0                     CMP         AX,DX 
05EA    7D 03                     JGE         L$44 
05EC    FE 46 FE                  INC         byte ptr -0x2[BP] 
05EF                          L$44:
05EF    30 C0                     XOR         AL,AL 
05F1    88 46 F8                  MOV         byte ptr -0x8[BP],AL 
05F4    88 46 FA                  MOV         byte ptr -0x6[BP],AL 
05F7    EB 5E                     JMP         L$47 
05F9                          L$45:
05F9    E9 9E 00                  JMP         L$51 
05FC                          L$46:
05FC    88 46 E0                  MOV         byte ptr -0x20[BP],AL 
05FF    C6 46 E1 00               MOV         byte ptr -0x1f[BP],0x00 
0603    8A 4E FE                  MOV         CL,byte ptr -0x2[BP] 
0606    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
0609    D3 FA                     SAR         DX,CL 
060B    B8 CF 03                  MOV         AX,0x03cf 
060E    9A 00 00 00 00            CALL        outp_ 
0613    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
0616    30 E4                     XOR         AH,AH 
0618    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
061B    89 56 DC                  MOV         word ptr -0x24[BP],DX 
061E    8B 7E E2                  MOV         DI,word ptr -0x1e[BP] 
0621    01 C7                     ADD         DI,AX 
0623    8E DA                     MOV         DS,DX 
0625    8A 05                     MOV         AL,byte ptr [DI] 
0627    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
062A    8A 46 16                  MOV         AL,byte ptr 0x16[BP] 
062D    88 05                     MOV         byte ptr [DI],AL 
062F    88 C8                     MOV         AL,CL 
0631    BA 08 00                  MOV         DX,0x0008 
0634    29 C2                     SUB         DX,AX 
0636    88 D1                     MOV         CL,DL 
0638    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
063B    D3 E2                     SHL         DX,CL 
063D    B8 CF 03                  MOV         AX,0x03cf 
0640    9A 00 00 00 00            CALL        outp_ 
0645    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
0648    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
064B    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
064E    8A 46 16                  MOV         AL,byte ptr 0x16[BP] 
0651    88 45 01                  MOV         byte ptr 0x1[DI],AL 
0654    FE 46 FA                  INC         byte ptr -0x6[BP] 
0657                          L$47:
0657    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
065A    3A 46 EE                  CMP         AL,byte ptr -0x12[BP] 
065D    72 03                     JB          L$48 
065F    E9 32 FF                  JMP         L$42 
0662                          L$48:
0662    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
0665    8B 7E DE                  MOV         DI,word ptr -0x22[BP] 
0668    8A 05                     MOV         AL,byte ptr [DI] 
066A    FF 46 DE                  INC         word ptr -0x22[BP] 
066D    80 7E F6 00               CMP         byte ptr -0xa[BP],0x00 
0671    74 89                     JE          L$46 
0673    88 C4                     MOV         AH,AL 
0675    80 E4 01                  AND         AH,0x01 
0678    80 7E F8 00               CMP         byte ptr -0x8[BP],0x00 
067C    74 11                     JE          L$50 
067E    88 66 F8                  MOV         byte ptr -0x8[BP],AH 
0681    30 E4                     XOR         AH,AH 
0683    89 C2                     MOV         DX,AX 
0685    D1 FA                     SAR         DX,0x01 
0687    80 CA 80                  OR          DL,0x80 
068A                          L$49:
068A    09 D0                     OR          AX,DX 
068C    E9 6D FF                  JMP         L$46 
068F                          L$50:
068F    88 66 F8                  MOV         byte ptr -0x8[BP],AH 
0692    30 E4                     XOR         AH,AH 
0694    89 C2                     MOV         DX,AX 
0696    D1 FA                     SAR         DX,0x01 
0698    EB F0                     JMP         L$49 
069A                          L$51:
069A    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
069D    30 E4                     XOR         AH,AH 
069F    01 46 12                  ADD         word ptr 0x12[BP],AX 
06A2    E9 EE FD                  JMP         L$36 
06A5                          L$52:
06A5    F6 46 18 04               TEST        byte ptr 0x18[BP],0x04 
06A9    74 46                     JE          L$53 
06AB    88 E8                     MOV         AL,CH 
06AD    30 E4                     XOR         AH,AH 
06AF    8B 56 14                  MOV         DX,word ptr 0x14[BP] 
06B2    29 C2                     SUB         DX,AX 
06B4    C5 7E 0A                  LDS         DI,dword ptr 0xa[BP] 
06B7    8A 85 60 04               MOV         AL,byte ptr 0x460[DI] 
06BB    01 C2                     ADD         DX,AX 
06BD    4A                        DEC         DX 
06BE    8E 5E DA                  MOV         DS,word ptr -0x26[BP] 
06C1    3B 57 0A                  CMP         DX,word ptr 0xa[BX] 
06C4    7D 2B                     JGE         L$53 
06C6    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
06C9    C5 7C 0A                  LDS         DI,dword ptr 0xa[SI] 
06CC    8A 46 16                  MOV         AL,byte ptr 0x16[BP] 
06CF    50                        PUSH        AX 
06D0    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
06D3    2B 46 E6                  SUB         AX,word ptr -0x1a[BP] 
06D6    50                        PUSH        AX 
06D7    8E 46 DA                  MOV         ES,word ptr -0x26[BP] 
06DA    26 2B 57 0E               SUB         DX,word ptr ES:0xe[BX] 
06DE    52                        PUSH        DX 
06DF    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
06E2    26 2B 47 0C               SUB         AX,word ptr ES:0xc[BX] 
06E6    50                        PUSH        AX 
06E7    8C C1                     MOV         CX,ES 
06E9    89 F0                     MOV         AX,SI 
06EB    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
06EE    FF 5D 04                  CALL        dword ptr 0x4[DI] 
06F1                          L$53:
06F1    BA 05 00                  MOV         DX,0x0005 
06F4    B8 CE 03                  MOV         AX,0x03ce 
06F7    9A 00 00 00 00            CALL        outp_ 
06FC    31 D2                     XOR         DX,DX 
06FE    B8 CF 03                  MOV         AX,0x03cf 
0701    9A 00 00 00 00            CALL        outp_ 
0706    BA 08 00                  MOV         DX,0x0008 
0709    B8 CE 03                  MOV         AX,0x03ce 
070C    9A 00 00 00 00            CALL        outp_ 
0711    BA FF 00                  MOV         DX,0x00ff 
0714    B8 CF 03                  MOV         AX,0x03cf 
0717    9A 00 00 00 00            CALL        outp_ 
071C                          L$54:
071C    89 EC                     MOV         SP,BP 
071E    5D                        POP         BP 
071F    5F                        POP         DI 
0720    5E                        POP         SI 
0721    CA 10 00                  RETF        0x0010 

Routine Size: 834 bytes,    Routine Base: Surf4bpp_TEXT + 03E2

0724                          void far DrawSurface_4BPP::BlitImage( DrawContext far &, Image far *, int, int ):
0724    56                        PUSH        SI 
0725    57                        PUSH        DI 
0726    55                        PUSH        BP 
0727    89 E5                     MOV         BP,SP 
0729    83 EC 2A                  SUB         SP,0x002a 
072C    50                        PUSH        AX 
072D    52                        PUSH        DX 
072E    8E D9                     MOV         DS,CX 
0730    C4 76 0A                  LES         SI,dword ptr 0xa[BP] 
0733    83 C6 08                  ADD         SI,0x0008 
0736    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
0739    84 C0                     TEST        AL,AL 
073B    77 03                     JA          L$56 
073D                          L$55:
073D    E9 49 FA                  JMP         L$10 
0740                          L$56:
0740    3C 04                     CMP         AL,0x04 
0742    77 F9                     JA          L$55 
0744    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
0747    01 46 0E                  ADD         word ptr 0xe[BP],AX 
074A    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
074D    01 46 10                  ADD         word ptr 0x10[BP],AX 
0750    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
0753    26 8B 04                  MOV         AX,word ptr ES:[SI] 
0756    26 8B 54 02               MOV         DX,word ptr ES:0x2[SI] 
075A    C7 46 F2 00 00            MOV         word ptr -0xe[BP],0x0000 
075F    C7 46 EC 00 00            MOV         word ptr -0x14[BP],0x0000 
0764    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0767    89 56 F6                  MOV         word ptr -0xa[BP],DX 
076A    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
076D    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
0770    7D 2B                     JGE         L$59 
0772    26 80 7C 06 01            CMP         byte ptr ES:0x6[SI],0x01 
0777    75 0C                     JNE         L$57 
0779    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
077C    2B 46 0E                  SUB         AX,word ptr 0xe[BP] 
077F    B1 03                     MOV         CL,0x03 
0781    D3 F8                     SAR         AX,CL 
0783    EB 06                     JMP         L$58 
0785                          L$57:
0785    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0788    2B 46 0E                  SUB         AX,word ptr 0xe[BP] 
078B                          L$58:
078B    89 46 F2                  MOV         word ptr -0xe[BP],AX 
078E    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0791    2B 46 0E                  SUB         AX,word ptr 0xe[BP] 
0794    29 46 F4                  SUB         word ptr -0xc[BP],AX 
0797    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
079A    89 46 0E                  MOV         word ptr 0xe[BP],AX 
079D                          L$59:
079D    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
07A0    03 46 F4                  ADD         AX,word ptr -0xc[BP] 
07A3    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
07A6    7E 09                     JLE         L$60 
07A8    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
07AB    2B 46 0E                  SUB         AX,word ptr 0xe[BP] 
07AE    89 46 F4                  MOV         word ptr -0xc[BP],AX 
07B1                          L$60:
07B1    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
07B4    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
07B7    7D 12                     JGE         L$61 
07B9    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
07BC    2B 46 10                  SUB         AX,word ptr 0x10[BP] 
07BF    01 46 EC                  ADD         word ptr -0x14[BP],AX 
07C2    29 46 F6                  SUB         word ptr -0xa[BP],AX 
07C5    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
07C8    89 46 10                  MOV         word ptr 0x10[BP],AX 
07CB                          L$61:
07CB    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
07CE    03 46 F6                  ADD         AX,word ptr -0xa[BP] 
07D1    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
07D4    7E 09                     JLE         L$62 
07D6    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
07D9    2B 46 10                  SUB         AX,word ptr 0x10[BP] 
07DC    89 46 F6                  MOV         word ptr -0xa[BP],AX 
07DF                          L$62:
07DF    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
07E3    7F 03                     JG          L$64 
07E5                          L$63:
07E5    E9 A1 F9                  JMP         L$10 
07E8                          L$64:
07E8    83 7E F6 00               CMP         word ptr -0xa[BP],0x0000 
07EC    7E F7                     JLE         L$63 
07EE    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
07F1    80 7F 06 08               CMP         byte ptr 0x6[BX],0x08 
07F5    75 36                     JNE         L$65 
07F7    BA 05 00                  MOV         DX,0x0005 
07FA    B8 CE 03                  MOV         AX,0x03ce 
07FD    9A 00 00 00 00            CALL        outp_ 
0802    BA 02 00                  MOV         DX,0x0002 
0805    B8 CF 03                  MOV         AX,0x03cf 
0808    9A 00 00 00 00            CALL        outp_ 
080D    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
0810    80 E1 07                  AND         CL,0x07 
0813    B8 80 00                  MOV         AX,0x0080 
0816    D3 F8                     SAR         AX,CL 
0818    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
081B    B1 03                     MOV         CL,0x03 
081D    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
0820    D3 F8                     SAR         AX,CL 
0822    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
0825    C7 46 F0 00 00            MOV         word ptr -0x10[BP],0x0000 
082A    E9 EE 00                  JMP         L$70 
082D                          L$65:
082D    BA 05 00                  MOV         DX,0x0005 
0830    B8 CE 03                  MOV         AX,0x03ce 
0833    9A 00 00 00 00            CALL        outp_ 
0838    31 D2                     XOR         DX,DX 
083A    B8 CF 03                  MOV         AX,0x03cf 
083D    9A 00 00 00 00            CALL        outp_ 
0842    BA 03 00                  MOV         DX,0x0003 
0845    B8 CE 03                  MOV         AX,0x03ce 
0848    9A 00 00 00 00            CALL        outp_ 
084D    31 D2                     XOR         DX,DX 
084F    B8 CF 03                  MOV         AX,0x03cf 
0852    9A 00 00 00 00            CALL        outp_ 
0857    31 D2                     XOR         DX,DX 
0859    B8 CE 03                  MOV         AX,0x03ce 
085C    9A 00 00 00 00            CALL        outp_ 
0861    31 D2                     XOR         DX,DX 
0863    B8 CF 03                  MOV         AX,0x03cf 
0866    9A 00 00 00 00            CALL        outp_ 
086B    BA 08 00                  MOV         DX,0x0008 
086E    B8 CE 03                  MOV         AX,0x03ce 
0871    9A 00 00 00 00            CALL        outp_ 
0876    C7 46 EE 00 00            MOV         word ptr -0x12[BP],0x0000 
087B    E9 1E 01                  JMP         L$79 
087E                          L$66:
087E    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0881    05 08 00                  ADD         AX,0x0008 
0884    BA 08 02                  MOV         DX,0x0208 
0887    52                        PUSH        DX 
0888    BB 00 00                  MOV         BX,offset L$114 
088B    B9 00 00                  MOV         CX,Surf4bpp_DATA2 
088E    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0891    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0896    89 C1                     MOV         CX,AX 
0898    8E DA                     MOV         DS,DX 
089A    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
089D    03 46 F0                  ADD         AX,word ptr -0x10[BP] 
08A0    BA 07 00                  MOV         DX,0x0007 
08A3    F7 EA                     IMUL        DX 
08A5    89 C6                     MOV         SI,AX 
08A7    01 CE                     ADD         SI,CX 
08A9    16                        PUSH        SS 
08AA    07                        POP         ES 
08AB    8D 7E DE                  LEA         DI,-0x22[BP] 
08AE    A5                        MOVSW       
08AF    A5                        MOVSW       
08B0    A5                        MOVSW       
08B1    A4                        MOVSB       
08B2    B8 0A 02                  MOV         AX,0x020a 
08B5    50                        PUSH        AX 
08B6    BB 1B 00                  MOV         BX,offset L$115 
08B9    B9 00 00                  MOV         CX,Surf4bpp_DATA2 
08BC    8C D2                     MOV         DX,SS 
08BE    8D 46 DE                  LEA         AX,-0x22[BP] 
08C1    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
08C6    8B 76 F2                  MOV         SI,word ptr -0xe[BP] 
08C9    01 C6                     ADD         SI,AX 
08CB    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
08CE    03 46 F0                  ADD         AX,word ptr -0x10[BP] 
08D1    D1 E0                     SHL         AX,0x01 
08D3    D1 E0                     SHL         AX,0x01 
08D5    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
08D8    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
08DB    8B 1F                     MOV         BX,word ptr [BX] 
08DD    8B 7E D4                  MOV         DI,word ptr -0x2c[BP] 
08E0    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
08E3    01 C3                     ADD         BX,AX 
08E5    C4 0F                     LES         CX,dword ptr [BX] 
08E7    8B 7E E6                  MOV         DI,word ptr -0x1a[BP] 
08EA    01 CF                     ADD         DI,CX 
08EC    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
08EF    8A 5E FE                  MOV         BL,byte ptr -0x2[BP] 
08F2    1E                        PUSH        DS 
08F3    8E DA                     MOV         DS,DX 
08F5                          L$67:
08F5    AC                        LODSB       
08F6    3C FF                     CMP         AL,0xff 
08F8    74 12                     JE          L$68 
08FA    8A E0                     MOV         AH,AL 
08FC    BA CE 03                  MOV         DX,0x03ce 
08FF    B0 08                     MOV         AL,0x08 
0901    EE                        OUT         DX,AL 
0902    42                        INC         DX 
0903    8A C3                     MOV         AL,BL 
0905    EE                        OUT         DX,AL 
0906    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
0909    26 88 25                  MOV         byte ptr ES:[DI],AH 
090C                          L$68:
090C    D0 CB                     ROR         BL,0x01 
090E    80 FB 80                  CMP         BL,0x80 
0911    75 01                     JNE         L$69 
0913    47                        INC         DI 
0914                          L$69:
0914    49                        DEC         CX 
0915    75 DE                     JNE         L$67 
0917    1F                        POP         DS 
0918    FF 46 F0                  INC         word ptr -0x10[BP] 
091B                          L$70:
091B    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
091E    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
0921    7D 03                     JGE         L$71 
0923    E9 58 FF                  JMP         L$66 
0926                          L$71:
0926    E9 35 F8                  JMP         L$9 
0929                          L$72:
0929    88 C8                     MOV         AL,CL 
092B    F6 D0                     NOT         AL 
092D    20 C5                     AND         CH,AL 
092F                          L$73:
092F    D0 6E F8                  SHR         byte ptr -0x8[BP],0x01 
0932    80 7E F8 00               CMP         byte ptr -0x8[BP],0x00 
0936    75 0D                     JNE         L$74 
0938    C6 46 F8 80               MOV         byte ptr -0x8[BP],0x80 
093C    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
093F    8A 04                     MOV         AL,byte ptr [SI] 
0941    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
0944    46                        INC         SI 
0945                          L$74:
0945    D0 E9                     SHR         CL,0x01 
0947    84 C9                     TEST        CL,CL 
0949    75 1B                     JNE         L$75 
094B    8A 56 FA                  MOV         DL,byte ptr -0x6[BP] 
094E    30 F6                     XOR         DH,DH 
0950    B8 CF 03                  MOV         AX,0x03cf 
0953    9A 00 00 00 00            CALL        outp_ 
0958    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
095B    88 2F                     MOV         byte ptr [BX],CH 
095D    43                        INC         BX 
095E    8A 2F                     MOV         CH,byte ptr [BX] 
0960    B1 80                     MOV         CL,0x80 
0962    C6 46 FA 00               MOV         byte ptr -0x6[BP],0x00 
0966                          L$75:
0966    47                        INC         DI 
0967                          L$76:
0967    3B 7E F4                  CMP         DI,word ptr -0xc[BP] 
096A    7D 15                     JGE         L$77 
096C    08 4E FA                  OR          byte ptr -0x6[BP],CL 
096F    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
0972    30 E4                     XOR         AH,AH 
0974    8A 56 F8                  MOV         DL,byte ptr -0x8[BP] 
0977    30 F6                     XOR         DH,DH 
0979    85 D0                     TEST        AX,DX 
097B    74 AC                     JE          L$72 
097D    08 CD                     OR          CH,CL 
097F    EB AE                     JMP         L$73 
0981                          L$77:
0981    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
0984    84 C0                     TEST        AL,AL 
0986    74 11                     JE          L$78 
0988    88 C2                     MOV         DL,AL 
098A    30 F6                     XOR         DH,DH 
098C    B8 CF 03                  MOV         AX,0x03cf 
098F    9A 00 00 00 00            CALL        outp_ 
0994    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
0997    88 2F                     MOV         byte ptr [BX],CH 
0999                          L$78:
0999    FF 46 EE                  INC         word ptr -0x12[BP] 
099C                          L$79:
099C    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
099F    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
09A2    7C 03                     JL          L$80 
09A4    E9 B7 F7                  JMP         L$9 
09A7                          L$80:
09A7    BA FF 00                  MOV         DX,0x00ff 
09AA    B8 CF 03                  MOV         AX,0x03cf 
09AD    9A 00 00 00 00            CALL        outp_ 
09B2    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
09B5    05 08 00                  ADD         AX,0x0008 
09B8    BA 3F 02                  MOV         DX,0x023f 
09BB    52                        PUSH        DX 
09BC    BB 36 00                  MOV         BX,offset L$116 
09BF    B9 00 00                  MOV         CX,Surf4bpp_DATA2 
09C2    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
09C5    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
09CA    89 C1                     MOV         CX,AX 
09CC    8E DA                     MOV         DS,DX 
09CE    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
09D1    03 46 EC                  ADD         AX,word ptr -0x14[BP] 
09D4    BA 07 00                  MOV         DX,0x0007 
09D7    F7 EA                     IMUL        DX 
09D9    89 C6                     MOV         SI,AX 
09DB    01 CE                     ADD         SI,CX 
09DD    16                        PUSH        SS 
09DE    07                        POP         ES 
09DF    8D 7E D6                  LEA         DI,-0x2a[BP] 
09E2    A5                        MOVSW       
09E3    A5                        MOVSW       
09E4    A5                        MOVSW       
09E5    A4                        MOVSB       
09E6    B8 41 02                  MOV         AX,0x0241 
09E9    50                        PUSH        AX 
09EA    BB 51 00                  MOV         BX,offset L$117 
09ED    B9 00 00                  MOV         CX,Surf4bpp_DATA2 
09F0    8C D2                     MOV         DX,SS 
09F2    8D 46 D6                  LEA         AX,-0x2a[BP] 
09F5    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
09FA    B1 03                     MOV         CL,0x03 
09FC    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
09FF    D3 FB                     SAR         BX,CL 
0A01    89 56 E8                  MOV         word ptr -0x18[BP],DX 
0A04    89 C6                     MOV         SI,AX 
0A06    01 DE                     ADD         SI,BX 
0A08    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0A0B    03 46 EE                  ADD         AX,word ptr -0x12[BP] 
0A0E    D1 E0                     SHL         AX,0x01 
0A10    D1 E0                     SHL         AX,0x01 
0A12    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
0A15    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
0A18    8B 1F                     MOV         BX,word ptr [BX] 
0A1A    8B 7E D4                  MOV         DI,word ptr -0x2c[BP] 
0A1D    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
0A20    01 C3                     ADD         BX,AX 
0A22    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
0A25    D3 FA                     SAR         DX,CL 
0A27    8B 0F                     MOV         CX,word ptr [BX] 
0A29    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0A2C    89 46 EA                  MOV         word ptr -0x16[BP],AX 
0A2F    89 CB                     MOV         BX,CX 
0A31    01 D3                     ADD         BX,DX 
0A33    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
0A36    80 E1 07                  AND         CL,0x07 
0A39    B8 80 00                  MOV         AX,0x0080 
0A3C    D3 F8                     SAR         AX,CL 
0A3E    88 46 F8                  MOV         byte ptr -0x8[BP],AL 
0A41    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
0A44    80 E1 07                  AND         CL,0x07 
0A47    B8 80 00                  MOV         AX,0x0080 
0A4A    D3 F8                     SAR         AX,CL 
0A4C    89 C1                     MOV         CX,AX 
0A4E    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
0A51    8A 04                     MOV         AL,byte ptr [SI] 
0A53    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
0A56    C6 46 FA 00               MOV         byte ptr -0x6[BP],0x00 
0A5A    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
0A5D    8A 2F                     MOV         CH,byte ptr [BX] 
0A5F    46                        INC         SI 
0A60    31 D2                     XOR         DX,DX 
0A62    B8 CF 03                  MOV         AX,0x03cf 
0A65    9A 00 00 00 00            CALL        outp_ 
0A6A    31 FF                     XOR         DI,DI 
0A6C    E9 F8 FE                  JMP         L$76 

Routine Size: 843 bytes,    Routine Base: Surf4bpp_TEXT + 0724

0A6F                          void far DrawSurface_4BPP::InvertRect( DrawContext far &, int, int, int, int ):
0A6F    56                        PUSH        SI 
0A70    57                        PUSH        DI 
0A71    55                        PUSH        BP 
0A72    89 E5                     MOV         BP,SP 
0A74    50                        PUSH        AX 
0A75    50                        PUSH        AX 
0A76    52                        PUSH        DX 
0A77    8E D9                     MOV         DS,CX 
0A79    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
0A7C    01 46 0A                  ADD         word ptr 0xa[BP],AX 
0A7F    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
0A82    01 46 0C                  ADD         word ptr 0xc[BP],AX 
0A85    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0A88    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
0A8B    7D 0F                     JGE         L$81 
0A8D    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0A90    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
0A93    29 46 0E                  SUB         word ptr 0xe[BP],AX 
0A96    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0A99    89 46 0A                  MOV         word ptr 0xa[BP],AX 
0A9C                          L$81:
0A9C    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0A9F    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0AA2    7D 0F                     JGE         L$82 
0AA4    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0AA7    2B 46 0C                  SUB         AX,word ptr 0xc[BP] 
0AAA    29 46 10                  SUB         word ptr 0x10[BP],AX 
0AAD    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0AB0    89 46 0C                  MOV         word ptr 0xc[BP],AX 
0AB3                          L$82:
0AB3    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0AB6    03 46 0E                  ADD         AX,word ptr 0xe[BP] 
0AB9    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
0ABC    7E 09                     JLE         L$83 
0ABE    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
0AC1    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
0AC4    89 46 0E                  MOV         word ptr 0xe[BP],AX 
0AC7                          L$83:
0AC7    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0ACA    03 46 10                  ADD         AX,word ptr 0x10[BP] 
0ACD    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0AD0    7E 09                     JLE         L$84 
0AD2    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
0AD5    2B 46 0C                  SUB         AX,word ptr 0xc[BP] 
0AD8    89 46 10                  MOV         word ptr 0x10[BP],AX 
0ADB                          L$84:
0ADB    83 7E 0E 00               CMP         word ptr 0xe[BP],0x0000 
0ADF    7F 03                     JG          L$86 
0AE1                          L$85:
0AE1    E9 A5 F6                  JMP         L$10 
0AE4                          L$86:
0AE4    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
0AE8    7E F7                     JLE         L$85 
0AEA    BA 05 00                  MOV         DX,0x0005 
0AED    B8 CE 03                  MOV         AX,0x03ce 
0AF0    9A 00 00 00 00            CALL        outp_ 
0AF5    BA 02 00                  MOV         DX,0x0002 
0AF8    B8 CF 03                  MOV         AX,0x03cf 
0AFB    9A 00 00 00 00            CALL        outp_ 
0B00    BA 03 00                  MOV         DX,0x0003 
0B03    B8 CE 03                  MOV         AX,0x03ce 
0B06    9A 00 00 00 00            CALL        outp_ 
0B0B    BA 18 00                  MOV         DX,0x0018 
0B0E    B8 CF 03                  MOV         AX,0x03cf 
0B11    9A 00 00 00 00            CALL        outp_ 
0B16                          L$87:
0B16    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
0B1A    75 03                     JNE         L$88 
0B1C    E9 A7 00                  JMP         L$94 
0B1F                          L$88:
0B1F    8B 76 0E                  MOV         SI,word ptr 0xe[BP] 
0B22    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
0B25    D1 E3                     SHL         BX,0x01 
0B27    D1 E3                     SHL         BX,0x01 
0B29    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0B2C    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
0B2F    C5 05                     LDS         AX,dword ptr [DI] 
0B31    89 C7                     MOV         DI,AX 
0B33    01 DF                     ADD         DI,BX 
0B35    8B 1D                     MOV         BX,word ptr [DI] 
0B37    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
0B3A    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0B3D    B1 03                     MOV         CL,0x03 
0B3F    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0B42    D3 F8                     SAR         AX,CL 
0B44    01 C3                     ADD         BX,AX 
0B46    30 C9                     XOR         CL,CL 
0B48    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0B4B                          L$89:
0B4B    4E                        DEC         SI 
0B4C    83 FE FF                  CMP         SI,0xffff 
0B4F    74 0F                     JE          L$90 
0B51    89 C7                     MOV         DI,AX 
0B53    83 E7 07                  AND         DI,0x0007 
0B56    36 0A 8D 00 00            OR          CL,byte ptr SS:char unsigned far pixelBitmasks[][DI] 
0B5B    40                        INC         AX 
0B5C    A8 07                     TEST        AL,0x07 
0B5E    75 EB                     JNE         L$89 
0B60                          L$90:
0B60    BA 08 00                  MOV         DX,0x0008 
0B63    B8 CE 03                  MOV         AX,0x03ce 
0B66    9A 00 00 00 00            CALL        outp_ 
0B6B    30 ED                     XOR         CH,CH 
0B6D    89 CA                     MOV         DX,CX 
0B6F    B8 CF 03                  MOV         AX,0x03cf 
0B72    9A 00 00 00 00            CALL        outp_ 
0B77    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0B7A    80 0F FF                  OR          byte ptr [BX],0xff 
0B7D    43                        INC         BX 
0B7E    85 F6                     TEST        SI,SI 
0B80    74 3B                     JE          L$93 
0B82    BA FF 00                  MOV         DX,0x00ff 
0B85    B8 CF 03                  MOV         AX,0x03cf 
0B88    9A 00 00 00 00            CALL        outp_ 
0B8D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0B90                          L$91:
0B90    8D 4F 01                  LEA         CX,0x1[BX] 
0B93    83 FE 08                  CMP         SI,0x0008 
0B96    7C 0A                     JL          L$92 
0B98    80 0F FF                  OR          byte ptr [BX],0xff 
0B9B    83 EE 08                  SUB         SI,0x0008 
0B9E    89 CB                     MOV         BX,CX 
0BA0    EB EE                     JMP         L$91 
0BA2                          L$92:
0BA2    85 F6                     TEST        SI,SI 
0BA4    7E 17                     JLE         L$93 
0BA6    36 8A 8C 00 00            MOV         CL,byte ptr SS:char unsigned far pixelEndBitmasks[][SI] 
0BAB    30 ED                     XOR         CH,CH 
0BAD    89 CA                     MOV         DX,CX 
0BAF    B8 CF 03                  MOV         AX,0x03cf 
0BB2    9A 00 00 00 00            CALL        outp_ 
0BB7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0BBA    80 0F FF                  OR          byte ptr [BX],0xff 
0BBD                          L$93:
0BBD    FF 4E 10                  DEC         word ptr 0x10[BP] 
0BC0    FF 46 0C                  INC         word ptr 0xc[BP] 
0BC3    E9 50 FF                  JMP         L$87 
0BC6                          L$94:
0BC6    BA 03 00                  MOV         DX,0x0003 
0BC9    B8 CE 03                  MOV         AX,0x03ce 
0BCC    9A 00 00 00 00            CALL        outp_ 
0BD1    31 D2                     XOR         DX,DX 
0BD3    B8 CF 03                  MOV         AX,0x03cf 
0BD6    9A 00 00 00 00            CALL        outp_ 
0BDB    E9 80 F5                  JMP         L$9 

Routine Size: 367 bytes,    Routine Base: Surf4bpp_TEXT + 0A6F

0BDE                          void far DrawSurface_4BPP::VerticalScrollBar( DrawContext far &, int, int, int, int, int ):
0BDE    56                        PUSH        SI 
0BDF    57                        PUSH        DI 
0BE0    55                        PUSH        BP 
0BE1    89 E5                     MOV         BP,SP 
0BE3    83 EC 06                  SUB         SP,0x0006 
0BE6    89 C6                     MOV         SI,AX 
0BE8    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0BEB    89 DF                     MOV         DI,BX 
0BED    8E D9                     MOV         DS,CX 
0BEF    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
0BF2    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
0BF5    01 46 0A                  ADD         word ptr 0xa[BP],AX 
0BF8    03 5D 0E                  ADD         BX,word ptr 0xe[DI] 
0BFB    B1 03                     MOV         CL,0x03 
0BFD    D3 7E 0A                  SAR         word ptr 0xa[BP],CL 
0C00    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
0C03    2D 0B 00                  SUB         AX,0x000b 
0C06    89 C1                     MOV         CX,AX 
0C08    D1 F9                     SAR         CX,0x01 
0C0A    29 C8                     SUB         AX,CX 
0C0C    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0C0F    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
0C12    2B 46 10                  SUB         AX,word ptr 0x10[BP] 
0C15    2B 46 12                  SUB         AX,word ptr 0x12[BP] 
0C18    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0C1B    BA 05 00                  MOV         DX,0x0005 
0C1E    B8 CE 03                  MOV         AX,0x03ce 
0C21    9A 00 00 00 00            CALL        outp_ 
0C26    31 D2                     XOR         DX,DX 
0C28    B8 CF 03                  MOV         AX,0x03cf 
0C2B    9A 00 00 00 00            CALL        outp_ 
0C30    31 D2                     XOR         DX,DX 
0C32    B8 CE 03                  MOV         AX,0x03ce 
0C35    9A 00 00 00 00            CALL        outp_ 
0C3A    B8 CF 03                  MOV         AX,0x03cf 
0C3D    9A 00 00 00 00            CALL        inp_ 
0C42    88 C2                     MOV         DL,AL 
0C44    80 E2 F0                  AND         DL,0xf0 
0C47    80 CA FF                  OR          DL,0xff 
0C4A    30 F6                     XOR         DH,DH 
0C4C    B8 CF 03                  MOV         AX,0x03cf 
0C4F    9A 00 00 00 00            CALL        outp_ 
0C54    BA 08 00                  MOV         DX,0x0008 
0C57    B8 CE 03                  MOV         AX,0x03ce 
0C5A    9A 00 00 00 00            CALL        outp_ 
0C5F    BA FF 00                  MOV         DX,0x00ff 
0C62    B8 CF 03                  MOV         AX,0x03cf 
0C65    9A 00 00 00 00            CALL        outp_ 
0C6A                          L$95:
0C6A    FF 4E 10                  DEC         word ptr 0x10[BP] 
0C6D    8D 57 01                  LEA         DX,0x1[BX] 
0C70    89 D8                     MOV         AX,BX 
0C72    D1 E0                     SHL         AX,0x01 
0C74    D1 E0                     SHL         AX,0x01 
0C76    83 7E 10 FF               CMP         word ptr 0x10[BP],0xffff 
0C7A    74 16                     JE          L$96 
0C7C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C7F    C5 3C                     LDS         DI,dword ptr [SI] 
0C81    89 D3                     MOV         BX,DX 
0C83    01 C7                     ADD         DI,AX 
0C85    C5 05                     LDS         AX,dword ptr [DI] 
0C87    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0C8A    01 C7                     ADD         DI,AX 
0C8C    C7 05 7F FE               MOV         word ptr [DI],0xfe7f 
0C90    EB D8                     JMP         L$95 
0C92                          L$96:
0C92    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C95    C5 1C                     LDS         BX,dword ptr [SI] 
0C97    01 C3                     ADD         BX,AX 
0C99    C5 07                     LDS         AX,dword ptr [BX] 
0C9B    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0C9E    01 C3                     ADD         BX,AX 
0CA0    C7 07 7F FE               MOV         word ptr [BX],0xfe7f 
0CA4    89 D0                     MOV         AX,DX 
0CA6    D1 E0                     SHL         AX,0x01 
0CA8    D1 E0                     SHL         AX,0x01 
0CAA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0CAD    C5 3C                     LDS         DI,dword ptr [SI] 
0CAF    89 D3                     MOV         BX,DX 
0CB1    43                        INC         BX 
0CB2    01 C7                     ADD         DI,AX 
0CB4    C5 15                     LDS         DX,dword ptr [DI] 
0CB6    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0CB9    01 D7                     ADD         DI,DX 
0CBB    C7 05 60 06               MOV         word ptr [DI],0x0660 
0CBF                          L$97:
0CBF    49                        DEC         CX 
0CC0    8D 57 01                  LEA         DX,0x1[BX] 
0CC3    89 D8                     MOV         AX,BX 
0CC5    D1 E0                     SHL         AX,0x01 
0CC7    D1 E0                     SHL         AX,0x01 
0CC9    83 F9 FF                  CMP         CX,0xffff 
0CCC    74 16                     JE          L$98 
0CCE    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0CD1    C5 3C                     LDS         DI,dword ptr [SI] 
0CD3    89 D3                     MOV         BX,DX 
0CD5    01 C7                     ADD         DI,AX 
0CD7    C5 05                     LDS         AX,dword ptr [DI] 
0CD9    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0CDC    01 C7                     ADD         DI,AX 
0CDE    C7 05 5F FA               MOV         word ptr [DI],0xfa5f 
0CE2    EB DB                     JMP         L$97 
0CE4                          L$98:
0CE4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0CE7    C5 1C                     LDS         BX,dword ptr [SI] 
0CE9    01 C3                     ADD         BX,AX 
0CEB    C5 07                     LDS         AX,dword ptr [BX] 
0CED    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0CF0    01 C3                     ADD         BX,AX 
0CF2    C7 07 5F FA               MOV         word ptr [BX],0xfa5f 
0CF6    89 D0                     MOV         AX,DX 
0CF8    D1 E0                     SHL         AX,0x01 
0CFA    D1 E0                     SHL         AX,0x01 
0CFC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0CFF    C5 3C                     LDS         DI,dword ptr [SI] 
0D01    89 D3                     MOV         BX,DX 
0D03    43                        INC         BX 
0D04    01 C7                     ADD         DI,AX 
0D06    C5 05                     LDS         AX,dword ptr [DI] 
0D08    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0D0B    01 C7                     ADD         DI,AX 
0D0D    C7 05 50 0A               MOV         word ptr [DI],0x0a50 
0D11    89 D8                     MOV         AX,BX 
0D13    D1 E0                     SHL         AX,0x01 
0D15    D1 E0                     SHL         AX,0x01 
0D17    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D1A    C5 3C                     LDS         DI,dword ptr [SI] 
0D1C    43                        INC         BX 
0D1D    01 C7                     ADD         DI,AX 
0D1F    C5 05                     LDS         AX,dword ptr [DI] 
0D21    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0D24    01 C7                     ADD         DI,AX 
0D26    C7 05 5F FA               MOV         word ptr [DI],0xfa5f 
0D2A    89 D8                     MOV         AX,BX 
0D2C    D1 E0                     SHL         AX,0x01 
0D2E    D1 E0                     SHL         AX,0x01 
0D30    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D33    C5 3C                     LDS         DI,dword ptr [SI] 
0D35    43                        INC         BX 
0D36    01 C7                     ADD         DI,AX 
0D38    C5 15                     LDS         DX,dword ptr [DI] 
0D3A    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0D3D    01 D7                     ADD         DI,DX 
0D3F    C7 05 50 0A               MOV         word ptr [DI],0x0a50 
0D43    89 D8                     MOV         AX,BX 
0D45    D1 E0                     SHL         AX,0x01 
0D47    D1 E0                     SHL         AX,0x01 
0D49    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D4C    C5 3C                     LDS         DI,dword ptr [SI] 
0D4E    43                        INC         BX 
0D4F    01 C7                     ADD         DI,AX 
0D51    C5 15                     LDS         DX,dword ptr [DI] 
0D53    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0D56    01 D7                     ADD         DI,DX 
0D58    C7 05 5F FA               MOV         word ptr [DI],0xfa5f 
0D5C    89 D8                     MOV         AX,BX 
0D5E    D1 E0                     SHL         AX,0x01 
0D60    D1 E0                     SHL         AX,0x01 
0D62    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D65    C5 3C                     LDS         DI,dword ptr [SI] 
0D67    43                        INC         BX 
0D68    01 C7                     ADD         DI,AX 
0D6A    C5 15                     LDS         DX,dword ptr [DI] 
0D6C    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0D6F    01 D7                     ADD         DI,DX 
0D71    C7 05 50 0A               MOV         word ptr [DI],0x0a50 
0D75    89 DA                     MOV         DX,BX 
0D77    D1 E2                     SHL         DX,0x01 
0D79    D1 E2                     SHL         DX,0x01 
0D7B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D7E    C5 3C                     LDS         DI,dword ptr [SI] 
0D80    43                        INC         BX 
0D81    01 D7                     ADD         DI,DX 
0D83    C5 15                     LDS         DX,dword ptr [DI] 
0D85    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0D88    01 D7                     ADD         DI,DX 
0D8A                          L$99:
0D8A    C7 05 5F FA               MOV         word ptr [DI],0xfa5f 
0D8E    FF 4E FA                  DEC         word ptr -0x6[BP] 
0D91    8D 57 01                  LEA         DX,0x1[BX] 
0D94    89 D8                     MOV         AX,BX 
0D96    D1 E0                     SHL         AX,0x01 
0D98    D1 E0                     SHL         AX,0x01 
0D9A    83 7E FA FF               CMP         word ptr -0x6[BP],0xffff 
0D9E    74 12                     JE          L$100 
0DA0    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0DA3    C5 3C                     LDS         DI,dword ptr [SI] 
0DA5    89 D3                     MOV         BX,DX 
0DA7    01 C7                     ADD         DI,AX 
0DA9    C5 05                     LDS         AX,dword ptr [DI] 
0DAB    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0DAE    01 C7                     ADD         DI,AX 
0DB0    EB D8                     JMP         L$99 
0DB2                          L$100:
0DB2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0DB5    C5 1C                     LDS         BX,dword ptr [SI] 
0DB7    01 C3                     ADD         BX,AX 
0DB9    C5 0F                     LDS         CX,dword ptr [BX] 
0DBB    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0DBE    01 CB                     ADD         BX,CX 
0DC0    C7 07 60 06               MOV         word ptr [BX],0x0660 
0DC4    89 D0                     MOV         AX,DX 
0DC6    D1 E0                     SHL         AX,0x01 
0DC8    D1 E0                     SHL         AX,0x01 
0DCA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0DCD    C5 3C                     LDS         DI,dword ptr [SI] 
0DCF    89 D3                     MOV         BX,DX 
0DD1                          L$101:
0DD1    43                        INC         BX 
0DD2    01 C7                     ADD         DI,AX 
0DD4    C5 05                     LDS         AX,dword ptr [DI] 
0DD6    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0DD9    01 C7                     ADD         DI,AX 
0DDB    C7 05 7F FE               MOV         word ptr [DI],0xfe7f 
0DDF    FF 4E FC                  DEC         word ptr -0x4[BP] 
0DE2    83 7E FC FF               CMP         word ptr -0x4[BP],0xffff 
0DE6    75 03                     JNE         L$102 
0DE8    E9 C4 F5                  JMP         L$28 
0DEB                          L$102:
0DEB    89 D8                     MOV         AX,BX 
0DED    D1 E0                     SHL         AX,0x01 
0DEF    D1 E0                     SHL         AX,0x01 
0DF1    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0DF4    C5 3C                     LDS         DI,dword ptr [SI] 
0DF6    EB D9                     JMP         L$101 

Routine Size: 538 bytes,    Routine Base: Surf4bpp_TEXT + 0BDE

0DF8                          void far DrawSurface_4BPP::Clear():
0DF8    53                        PUSH        BX 
0DF9    51                        PUSH        CX 
0DFA    56                        PUSH        SI 
0DFB    57                        PUSH        DI 
0DFC    55                        PUSH        BP 
0DFD    89 E5                     MOV         BP,SP 
0DFF    50                        PUSH        AX 
0E00    50                        PUSH        AX 
0E01    89 C6                     MOV         SI,AX 
0E03    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0E06    BA 05 00                  MOV         DX,0x0005 
0E09    B8 CE 03                  MOV         AX,0x03ce 
0E0C    9A 00 00 00 00            CALL        outp_ 
0E11    31 D2                     XOR         DX,DX 
0E13    B8 CF 03                  MOV         AX,0x03cf 
0E16    9A 00 00 00 00            CALL        outp_ 
0E1B    31 D2                     XOR         DX,DX 
0E1D    B8 CE 03                  MOV         AX,0x03ce 
0E20    9A 00 00 00 00            CALL        outp_ 
0E25    B8 CF 03                  MOV         AX,0x03cf 
0E28    9A 00 00 00 00            CALL        inp_ 
0E2D    88 C2                     MOV         DL,AL 
0E2F    80 E2 F0                  AND         DL,0xf0 
0E32    80 CA 0F                  OR          DL,0x0f 
0E35    30 F6                     XOR         DH,DH 
0E37    B8 CF 03                  MOV         AX,0x03cf 
0E3A    9A 00 00 00 00            CALL        outp_ 
0E3F    BA 08 00                  MOV         DX,0x0008 
0E42    B8 CE 03                  MOV         AX,0x03ce 
0E45    9A 00 00 00 00            CALL        outp_ 
0E4A    BA FF 00                  MOV         DX,0x00ff 
0E4D    B8 CF 03                  MOV         AX,0x03cf 
0E50    9A 00 00 00 00            CALL        outp_ 
0E55    B1 03                     MOV         CL,0x03 
0E57    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E5A    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
0E5D    D3 F8                     SAR         AX,CL 
0E5F    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0E62    31 FF                     XOR         DI,DI 
0E64    EB 1B                     JMP         L$104 
0E66                          L$103:
0E66    89 F8                     MOV         AX,DI 
0E68    D1 E0                     SHL         AX,0x01 
0E6A    D1 E0                     SHL         AX,0x01 
0E6C    C5 1C                     LDS         BX,dword ptr [SI] 
0E6E    01 C3                     ADD         BX,AX 
0E70    8B 07                     MOV         AX,word ptr [BX] 
0E72    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0E75    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0E78    BB FF 00                  MOV         BX,0x00ff 
0E7B    9A 00 00 00 00            CALL        memset_ 
0E80    47                        INC         DI 
0E81                          L$104:
0E81    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E84    3B 7C 06                  CMP         DI,word ptr 0x6[SI] 
0E87    7C DD                     JL          L$103 
0E89    89 EC                     MOV         SP,BP 
0E8B    5D                        POP         BP 
0E8C    5F                        POP         DI 
0E8D    5E                        POP         SI 
0E8E    59                        POP         CX 
0E8F    5B                        POP         BX 
0E90    CB                        RETF        

Routine Size: 153 bytes,    Routine Base: Surf4bpp_TEXT + 0DF8

0E91                          void far DrawSurface_4BPP::ScrollScreen( int, int, int, int ):
0E91    56                        PUSH        SI 
0E92    57                        PUSH        DI 
0E93    55                        PUSH        BP 
0E94    89 E5                     MOV         BP,SP 
0E96    83 EC 06                  SUB         SP,0x0006 
0E99    50                        PUSH        AX 
0E9A    52                        PUSH        DX 
0E9B    53                        PUSH        BX 
0E9C    51                        PUSH        CX 
0E9D    B1 03                     MOV         CL,0x03 
0E9F    D3 7E 0A                  SAR         word ptr 0xa[BP],CL 
0EA2    BA 05 00                  MOV         DX,0x0005 
0EA5    B8 CE 03                  MOV         AX,0x03ce 
0EA8    9A 00 00 00 00            CALL        outp_ 
0EAD    BA 01 00                  MOV         DX,0x0001 
0EB0    B8 CF 03                  MOV         AX,0x03cf 
0EB3    9A 00 00 00 00            CALL        outp_ 
0EB8    BA 03 00                  MOV         DX,0x0003 
0EBB    B8 CE 03                  MOV         AX,0x03ce 
0EBE    9A 00 00 00 00            CALL        outp_ 
0EC3    31 D2                     XOR         DX,DX 
0EC5    B8 CF 03                  MOV         AX,0x03cf 
0EC8    9A 00 00 00 00            CALL        outp_ 
0ECD    BA 08 00                  MOV         DX,0x0008 
0ED0    B8 CE 03                  MOV         AX,0x03ce 
0ED3    9A 00 00 00 00            CALL        outp_ 
0ED8    BA FF 00                  MOV         DX,0x00ff 
0EDB    B8 CF 03                  MOV         AX,0x03cf 
0EDE    9A 00 00 00 00            CALL        outp_ 
0EE3    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0EE6    85 C0                     TEST        AX,AX 
0EE8    7E 43                     JLE         L$107 
0EEA    89 5E FC                  MOV         word ptr -0x4[BP],BX 
0EED    EB 34                     JMP         L$106 
0EEF                          L$105:
0EEF    89 C3                     MOV         BX,AX 
0EF1    03 5E 0C                  ADD         BX,word ptr 0xc[BP] 
0EF4    D1 E3                     SHL         BX,0x01 
0EF6    D1 E3                     SHL         BX,0x01 
0EF8    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0EFB    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
0EFE    C5 0D                     LDS         CX,dword ptr [DI] 
0F00    01 CB                     ADD         BX,CX 
0F02    8B 37                     MOV         SI,word ptr [BX] 
0F04    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
0F07    89 5E FA                  MOV         word ptr -0x6[BP],BX 
0F0A    89 C3                     MOV         BX,AX 
0F0C    D1 E3                     SHL         BX,0x01 
0F0E    D1 E3                     SHL         BX,0x01 
0F10    01 CB                     ADD         BX,CX 
0F12    C4 3F                     LES         DI,dword ptr [BX] 
0F14    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
0F17    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0F1A    1E                        PUSH        DS 
0F1B    8E DA                     MOV         DS,DX 
0F1D    F3 A4                     REP MOVSB   
0F1F    5A                        POP         DX 
0F20    FF 46 FC                  INC         word ptr -0x4[BP] 
0F23                          L$106:
0F23    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0F26    3B 46 F2                  CMP         AX,word ptr -0xe[BP] 
0F29    7C C4                     JL          L$105 
0F2B    EB 47                     JMP         L$110 
0F2D                          L$107:
0F2D    7D 45                     JGE         L$110 
0F2F    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
0F32    48                        DEC         AX 
0F33    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0F36    EB 34                     JMP         L$109 
0F38                          L$108:
0F38    89 C3                     MOV         BX,AX 
0F3A    03 5E 0C                  ADD         BX,word ptr 0xc[BP] 
0F3D    D1 E3                     SHL         BX,0x01 
0F3F    D1 E3                     SHL         BX,0x01 
0F41    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0F44    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
0F47    C5 05                     LDS         AX,dword ptr [DI] 
0F49    01 C3                     ADD         BX,AX 
0F4B    8B 37                     MOV         SI,word ptr [BX] 
0F4D    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0F50    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
0F53    D1 E3                     SHL         BX,0x01 
0F55    D1 E3                     SHL         BX,0x01 
0F57    01 C3                     ADD         BX,AX 
0F59    8B 07                     MOV         AX,word ptr [BX] 
0F5B    8E 47 02                  MOV         ES,word ptr 0x2[BX] 
0F5E    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
0F61    89 C7                     MOV         DI,AX 
0F63    1E                        PUSH        DS 
0F64    8E DA                     MOV         DS,DX 
0F66    F3 A4                     REP MOVSB   
0F68    5A                        POP         DX 
0F69    FF 4E FE                  DEC         word ptr -0x2[BP] 
0F6C                          L$109:
0F6C    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0F6F    3B 46 F4                  CMP         AX,word ptr -0xc[BP] 
0F72    7D C4                     JGE         L$108 
0F74                          L$110:
0F74    BA 05 00                  MOV         DX,0x0005 
0F77    B8 CE 03                  MOV         AX,0x03ce 
0F7A    9A 00 00 00 00            CALL        outp_ 
0F7F    31 D2                     XOR         DX,DX 
0F81    B8 CF 03                  MOV         AX,0x03cf 
0F84    9A 00 00 00 00            CALL        outp_ 
0F89    89 EC                     MOV         SP,BP 
0F8B    5D                        POP         BP 
0F8C    5F                        POP         DI 
0F8D    5E                        POP         SI 
0F8E    CA 04 00                  RETF        0x0004 

Routine Size: 256 bytes,    Routine Base: Surf4bpp_TEXT + 0E91

No disassembly errors

List of external references

SYMBOL
-------
char unsigned far pixelBitmasks[]
			00E1 0204 032D 0B59 
char unsigned far pixelEndBitmasks[]
			0143 038B 0BA9 
inp_			0C3E 0E29 
memset_			0E7C 
outp_			009E 00A9 00F3 00FF 011C 014D 0165 016F 017A 0185 01EC 01F7 0216 0222 02D5 02E0 033B 0347 0364 0395 03B6 03C0 03CB 03D6 0469 0474 047F 060F 0641 06F8 0702 070D 0718 07FE 0809 0834 083E 0849 0853 085D 0867 0872 0954 0990 09AE 0A66 0AF1 0AFC 0B07 0B12 0B67 0B73 0B89 0BB3 0BCD 0BD7 0C22 0C2C 0C36 0C50 0C5B 0C66 0E0D 0E17 0E21 0E3B 0E46 0E51 0EA9 0EB4 0EBF 0EC9 0ED4 0EDF 0F7B 0F85 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			0892 08C2 09C6 09F6 
void far * far operator new []( int unsigned )
			002A 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000010 bytes
0000                          char unsigned far pixelBitmasks[]:
0000    80 40 20 10 08 04 02 01                         .@ .....
0008                          char unsigned far pixelEndBitmasks[]:
0008    00 80 C0 E0 F0 F8 FC FE                         ........

Segment: _BSS BYTE USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Surf4bpp_DATA1 WORD USE16 00000000 bytes

File contains no line numbers.
Comdat: void far DrawSurface::ScrollScreen( int, int, int, int ) SEGMENT ANY 'Surf4bpp_TEXT' 00000007 bytes
0000                          L$111:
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
Comdat: void far DrawSurface::DrawCursor( MouseCursorData far *, int, int ) SEGMENT ANY 'Surf4bpp_TEXT' 00000007 bytes
0000                          L$112:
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
Comdat: void far DrawSurface::HideCursor() SEGMENT ANY 'Surf4bpp_TEXT' 00000001 bytes
0000                          L$113:
0000                          void far DrawSurface::HideCursor():
0000    CB                        RETF        

Routine Size: 1 bytes,    Routine Base: W?HideCursor$:DrawSurface$f()v + 0000

No disassembly errors

List of external references

SYMBOL
-------

Segment: Surf4bpp_DATA2 BYTE USE16 0000006C bytes
0000                          L$114:
0000    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
0010    72 66 34 62 70 70 2E 63 70 70 00                rf4bpp.cpp.
001B                          L$115:
001B    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
002B    72 66 34 62 70 70 2E 63 70 70 00                rf4bpp.cpp.
0036                          L$116:
0036    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
0046    72 66 34 62 70 70 2E 63 70 70 00                rf4bpp.cpp.
0051                          L$117:
0051    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
0061    72 66 34 62 70 70 2E 63 70 70 00                rf4bpp.cpp.

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Surf4bpp_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004                          L$118:
0004    00 00 00 00                                     DD	void far DrawSurface::Clear()
0008    00 00 00 00                                     DD	void far DrawSurface::HLine( DrawContext far &, int, int, int, char unsigned )
000C    00 00 00 00                                     DD	void far DrawSurface::VLine( DrawContext far &, int, int, int, char unsigned )
0010    00 00 00 00                                     DD	void far DrawSurface::FillRect( DrawContext far &, int, int, int, int, char unsigned )
0014    00 00 00 00                                     DD	void far DrawSurface::InvertRect( DrawContext far &, int, int, int, int )
0018    00 00 00 00                                     DD	void far DrawSurface::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type )
001C    00 00 00 00                                     DD	void far DrawSurface::BlitImage( DrawContext far &, Image far *, int, int )
0020    00 00 00 00                                     DD	void far DrawSurface::VerticalScrollBar( DrawContext far &, int, int, int, int, int )
0024    00 00 00 00                                     DD	L$111
0028    00 00 00 00                                     DD	L$112
002C    00 00 00 00                                     DD	L$113

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Surf4bpp_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004                          L$119:
0004    00 00 00 00                                     DD	void far DrawSurface_4BPP::Clear()
0008    00 00 00 00                                     DD	void far DrawSurface_4BPP::HLine( DrawContext far &, int, int, int, char unsigned )
000C    00 00 00 00                                     DD	void far DrawSurface_4BPP::VLine( DrawContext far &, int, int, int, char unsigned )
0010    00 00 00 00                                     DD	void far DrawSurface_4BPP::FillRect( DrawContext far &, int, int, int, int, char unsigned )
0014    00 00 00 00                                     DD	void far DrawSurface_4BPP::InvertRect( DrawContext far &, int, int, int, int )
0018    00 00 00 00                                     DD	void far DrawSurface_4BPP::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type )
001C    00 00 00 00                                     DD	void far DrawSurface_4BPP::BlitImage( DrawContext far &, Image far *, int, int )
0020    00 00 00 00                                     DD	void far DrawSurface_4BPP::VerticalScrollBar( DrawContext far &, int, int, int, int, int )
0024    00 00 00 00                                     DD	void far DrawSurface_4BPP::ScrollScreen( int, int, int, int )
0028    00 00 00 00                                     DD	L$112
002C    00 00 00 00                                     DD	L$113

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
far DrawSurface_4BPP::DrawSurface_4BPP( int, int )
			Surf4bpp_TEXT		00000000
void far DrawSurface_4BPP::BlitImage( DrawContext far &, Image far *, int, int )
			Surf4bpp_TEXT		00000724
void far DrawSurface_4BPP::Clear()
			Surf4bpp_TEXT		00000DF8
void far DrawSurface_4BPP::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type )
			Surf4bpp_TEXT		000003E2
void far DrawSurface_4BPP::FillRect( DrawContext far &, int, int, int, int, char unsigned )
			Surf4bpp_TEXT		00000252
void far DrawSurface_4BPP::HLine( DrawContext far &, int, int, int, char unsigned )
			Surf4bpp_TEXT		00000040
void far DrawSurface_4BPP::InvertRect( DrawContext far &, int, int, int, int )
			Surf4bpp_TEXT		00000A6F
void far DrawSurface_4BPP::ScrollScreen( int, int, int, int )
			Surf4bpp_TEXT		00000E91
void far DrawSurface_4BPP::VerticalScrollBar( DrawContext far &, int, int, int, int, int )
			Surf4bpp_TEXT		00000BDE
void far DrawSurface_4BPP::VLine( DrawContext far &, int, int, int, char unsigned )
			Surf4bpp_TEXT		00000191
