Module: F:\DOS\MICROWEB\dev\src\Draw\Surf2bpp.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Surf2bpp_TEXT BYTE USE16 00000FE0 bytes
0000                          char unsigned far PackCgaColour( char unsigned ):
0000    51                        PUSH        CX 
0001    24 0F                     AND         AL,0x0f 
0003    B1 04                     MOV         CL,0x04 
0005    88 C4                     MOV         AH,AL 
0007    D2 E4                     SHL         AH,CL 
0009    08 E0                     OR          AL,AH 
000B    59                        POP         CX 
000C    C3                        RET         
000D                          char unsigned far ExpandCgaColour( char unsigned ):
000D    3C 03                     CMP         AL,0x03 
000F    77 04                     JA          L$1 
0011    B4 05                     MOV         AH,0x05 
0013    F6 E4                     MUL         AH 
0015                          L$1:
0015    30 E4                     XOR         AH,AH 
0017    EB E7                     JMP         char unsigned far PackCgaColour( char unsigned ) 
0019                          void far BuildCgaPackTables():
0019    53                        PUSH        BX 
001A    51                        PUSH        CX 
001B    52                        PUSH        DX 
001C    36 80 3E 00 00 00         CMP         byte ptr SS:bool far cgaPackTablesBuilt,0x00 
0022    75 5B                     JNE         L$4 
0024    31 DB                     XOR         BX,BX 
0026    B1 04                     MOV         CL,0x04 
0028                          L$2:
0028    89 D8                     MOV         AX,BX 
002A    D3 F8                     SAR         AX,CL 
002C    88 DE                     MOV         DH,BL 
002E    80 E6 0F                  AND         DH,0x0f 
0031    30 E4                     XOR         AH,AH 
0033    E8 00 00                  CALL        char unsigned far PackCgaColour( char unsigned ) 
0036    88 C2                     MOV         DL,AL 
0038    88 F0                     MOV         AL,DH 
003A    30 E4                     XOR         AH,AH 
003C    E8 00 00                  CALL        char unsigned far PackCgaColour( char unsigned ) 
003F    88 D6                     MOV         DH,DL 
0041    80 E6 C0                  AND         DH,0xc0 
0044    88 C4                     MOV         AH,AL 
0046    80 E4 30                  AND         AH,0x30 
0049    08 E6                     OR          DH,AH 
004B    36 88 B7 00 00            MOV         byte ptr SS:char unsigned far cgaPackLeft[][BX],DH 
0050    88 D4                     MOV         AH,DL 
0052    80 E4 0C                  AND         AH,0x0c 
0055    24 03                     AND         AL,0x03 
0057    08 C4                     OR          AH,AL 
0059    36 88 A7 00 00            MOV         byte ptr SS:char unsigned far cgaPackRight[][BX],AH 
005E    43                        INC         BX 
005F    81 FB 00 01               CMP         BX,0x0100 
0063    7C C3                     JL          L$2 
0065    31 DB                     XOR         BX,BX 
0067                          L$3:
0067    88 D8                     MOV         AL,BL 
0069    30 E4                     XOR         AH,AH 
006B    E8 00 00                  CALL        char unsigned far PackCgaColour( char unsigned ) 
006E    36 88 87 00 00            MOV         byte ptr SS:char unsigned far cgaExpandedPixel[][BX],AL 
0073    43                        INC         BX 
0074    83 FB 10                  CMP         BX,0x0010 
0077    7C EE                     JL          L$3 
0079    36 C6 06 00 00 01         MOV         byte ptr SS:bool far cgaPackTablesBuilt,0x01 
007F                          L$4:
007F    5A                        POP         DX 
0080    59                        POP         CX 
0081    5B                        POP         BX 
0082    C3                        RET         

Routine Size: 131 bytes,    Routine Base: Surf2bpp_TEXT + 0000

0083                          far DrawSurface_2BPP::DrawSurface_2BPP( int, int ):
0083    56                        PUSH        SI 
0084    57                        PUSH        DI 
0085    89 C6                     MOV         SI,AX 
0087    89 D7                     MOV         DI,DX 
0089    8E DA                     MOV         DS,DX 
008B    89 5C 04                  MOV         word ptr 0x4[SI],BX 
008E    89 4C 06                  MOV         word ptr 0x6[SI],CX 
0091    C7 44 0A 04 00            MOV         word ptr 0xa[SI],offset L$161 
0096    C7 44 0C 00 00            MOV         word ptr 0xc[SI],void (far * const far __vftbl[])() 
009B    C7 44 0A 04 00            MOV         word ptr 0xa[SI],offset L$162 
00A0    C7 44 0C 00 00            MOV         word ptr 0xc[SI],void (far * const far __vftbl[])() 
00A5    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
00A8    D1 E0                     SHL         AX,0x01 
00AA    D1 E0                     SHL         AX,0x01 
00AC    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
00B1    8E DF                     MOV         DS,DI 
00B3    89 04                     MOV         word ptr [SI],AX 
00B5    89 54 02                  MOV         word ptr 0x2[SI],DX 
00B8    C6 44 08 01               MOV         byte ptr 0x8[SI],0x01 
00BC    C7 44 5E FF FF            MOV         word ptr 0x5e[SI],0xffff 
00C1    E8 00 00                  CALL        void far BuildCgaPackTables() 
00C4    89 F0                     MOV         AX,SI 
00C6    89 FA                     MOV         DX,DI 
00C8    5F                        POP         DI 
00C9    5E                        POP         SI 
00CA    CB                        RETF        

Routine Size: 72 bytes,    Routine Base: Surf2bpp_TEXT + 0083

00CB                          void far DrawSurface_2BPP::HLine( DrawContext far &, int, int, int, char unsigned ):
00CB    56                        PUSH        SI 
00CC    57                        PUSH        DI 
00CD    55                        PUSH        BP 
00CE    89 E5                     MOV         BP,SP 
00D0    50                        PUSH        AX 
00D1    89 C6                     MOV         SI,AX 
00D3    89 56 FE                  MOV         word ptr -0x2[BP],DX 
00D6    8E D9                     MOV         DS,CX 
00D8    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
00DB    8B 7E 0C                  MOV         DI,word ptr 0xc[BP] 
00DE    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
00E1    03 4F 0C                  ADD         CX,word ptr 0xc[BX] 
00E4    03 7F 0E                  ADD         DI,word ptr 0xe[BX] 
00E7    3B 7F 06                  CMP         DI,word ptr 0x6[BX] 
00EA    7D 03                     JGE         L$6 
00EC                          L$5:
00EC    E9 93 00                  JMP         L$13 
00EF                          L$6:
00EF    3B 7F 0A                  CMP         DI,word ptr 0xa[BX] 
00F2    7D F8                     JGE         L$5 
00F4    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
00F7    39 C1                     CMP         CX,AX 
00F9    7D 07                     JGE         L$7 
00FB    29 C8                     SUB         AX,CX 
00FD    29 C2                     SUB         DX,AX 
00FF    8B 4F 04                  MOV         CX,word ptr 0x4[BX] 
0102                          L$7:
0102    89 C8                     MOV         AX,CX 
0104    01 D0                     ADD         AX,DX 
0106    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
0109    7C 05                     JL          L$8 
010B    8B 57 08                  MOV         DX,word ptr 0x8[BX] 
010E    29 CA                     SUB         DX,CX 
0110                          L$8:
0110    85 D2                     TEST        DX,DX 
0112    7E D8                     JLE         L$5 
0114    8A 46 10                  MOV         AL,byte ptr 0x10[BP] 
0117    30 E4                     XOR         AH,AH 
0119    E8 00 00                  CALL        char unsigned far ExpandCgaColour( char unsigned ) 
011C    88 46 10                  MOV         byte ptr 0x10[BP],AL 
011F    89 F8                     MOV         AX,DI 
0121    D1 E0                     SHL         AX,0x01 
0123    D1 E0                     SHL         AX,0x01 
0125    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0128    C5 1C                     LDS         BX,dword ptr [SI] 
012A    89 DE                     MOV         SI,BX 
012C    01 C6                     ADD         SI,AX 
012E    C5 1C                     LDS         BX,dword ptr [SI] 
0130    89 C8                     MOV         AX,CX 
0132    D1 F8                     SAR         AX,0x01 
0134    D1 F8                     SAR         AX,0x01 
0136    01 C3                     ADD         BX,AX 
0138    8A 27                     MOV         AH,byte ptr [BX] 
013A    89 CE                     MOV         SI,CX 
013C    83 E6 03                  AND         SI,0x0003 
013F    36 8A 84 00 00            MOV         AL,byte ptr SS:char unsigned far bitmaskTable[][SI] 
0144                          L$9:
0144    4A                        DEC         DX 
0145    83 FA FF                  CMP         DX,0xffff 
0148    74 32                     JE          L$12 
014A    88 C1                     MOV         CL,AL 
014C    F6 D1                     NOT         CL 
014E    20 CC                     AND         AH,CL 
0150    8A 4E 10                  MOV         CL,byte ptr 0x10[BP] 
0153    20 C1                     AND         CL,AL 
0155    08 CC                     OR          AH,CL 
0157    D0 E8                     SHR         AL,0x01 
0159    D0 E8                     SHR         AL,0x01 
015B    84 C0                     TEST        AL,AL 
015D    75 E5                     JNE         L$9 
015F    88 27                     MOV         byte ptr [BX],AH 
0161    43                        INC         BX 
0162    8A 4E 10                  MOV         CL,byte ptr 0x10[BP] 
0165                          L$10:
0165    83 FA 04                  CMP         DX,0x0004 
0168    7C 08                     JL          L$11 
016A    88 0F                     MOV         byte ptr [BX],CL 
016C    43                        INC         BX 
016D    83 EA 04                  SUB         DX,0x0004 
0170    EB F3                     JMP         L$10 
0172                          L$11:
0172    85 D2                     TEST        DX,DX 
0174    7E CE                     JLE         L$9 
0176    B0 C0                     MOV         AL,0xc0 
0178    8A 27                     MOV         AH,byte ptr [BX] 
017A    EB C8                     JMP         L$9 
017C                          L$12:
017C    84 C0                     TEST        AL,AL 
017E    74 02                     JE          L$13 
0180    88 27                     MOV         byte ptr [BX],AH 
0182                          L$13:
0182    89 EC                     MOV         SP,BP 
0184    5D                        POP         BP 
0185    5F                        POP         DI 
0186    5E                        POP         SI 
0187    CA 08 00                  RETF        0x0008 

Routine Size: 191 bytes,    Routine Base: Surf2bpp_TEXT + 00CB

018A                          void far DrawSurface_2BPP::VLine( DrawContext far &, int, int, int, char unsigned ):
018A    56                        PUSH        SI 
018B    57                        PUSH        DI 
018C    55                        PUSH        BP 
018D    89 E5                     MOV         BP,SP 
018F    83 EC 08                  SUB         SP,0x0008 
0192    89 C6                     MOV         SI,AX 
0194    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0197    8E D9                     MOV         DS,CX 
0199    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
019C    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
019F    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
01A2    03 7F 0C                  ADD         DI,word ptr 0xc[BX] 
01A5    03 57 0E                  ADD         DX,word ptr 0xe[BX] 
01A8    3B 7F 08                  CMP         DI,word ptr 0x8[BX] 
01AB    7D D5                     JGE         L$13 
01AD    3B 7F 04                  CMP         DI,word ptr 0x4[BX] 
01B0    7C D0                     JL          L$13 
01B2    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
01B5    39 C2                     CMP         DX,AX 
01B7    7D 07                     JGE         L$14 
01B9    29 D0                     SUB         AX,DX 
01BB    29 C1                     SUB         CX,AX 
01BD    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
01C0                          L$14:
01C0    3B 57 0A                  CMP         DX,word ptr 0xa[BX] 
01C3    7D BD                     JGE         L$13 
01C5    89 D0                     MOV         AX,DX 
01C7    01 C8                     ADD         AX,CX 
01C9    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
01CC    7E 05                     JLE         L$15 
01CE    8B 4F 0A                  MOV         CX,word ptr 0xa[BX] 
01D1    29 D1                     SUB         CX,DX 
01D3                          L$15:
01D3    85 C9                     TEST        CX,CX 
01D5    7E AB                     JLE         L$13 
01D7    8A 46 10                  MOV         AL,byte ptr 0x10[BP] 
01DA    30 E4                     XOR         AH,AH 
01DC    E8 00 00                  CALL        char unsigned far ExpandCgaColour( char unsigned ) 
01DF    88 C4                     MOV         AH,AL 
01E1    89 FB                     MOV         BX,DI 
01E3    83 E3 03                  AND         BX,0x0003 
01E6    36 8A 87 00 00            MOV         AL,byte ptr SS:char unsigned far bitmaskTable[][BX] 
01EB    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
01EE    F6 56 FC                  NOT         byte ptr -0x4[BP] 
01F1    20 E0                     AND         AL,AH 
01F3    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
01F6    89 F8                     MOV         AX,DI 
01F8    D1 F8                     SAR         AX,0x01 
01FA    D1 F8                     SAR         AX,0x01 
01FC    89 46 F8                  MOV         word ptr -0x8[BP],AX 
01FF                          L$16:
01FF    49                        DEC         CX 
0200    83 F9 FF                  CMP         CX,0xffff 
0203    75 03                     JNE         L$17 
0205    E9 7A FF                  JMP         L$13 
0208                          L$17:
0208    89 D3                     MOV         BX,DX 
020A    D1 E3                     SHL         BX,0x01 
020C    D1 E3                     SHL         BX,0x01 
020E    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0211    C5 04                     LDS         AX,dword ptr [SI] 
0213    01 C3                     ADD         BX,AX 
0215    C5 07                     LDS         AX,dword ptr [BX] 
0217    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
021A    01 C3                     ADD         BX,AX 
021C    8A 07                     MOV         AL,byte ptr [BX] 
021E    22 46 FC                  AND         AL,byte ptr -0x4[BP] 
0221    0A 46 FE                  OR          AL,byte ptr -0x2[BP] 
0224    88 07                     MOV         byte ptr [BX],AL 
0226    42                        INC         DX 
0227    EB D6                     JMP         L$16 

Routine Size: 159 bytes,    Routine Base: Surf2bpp_TEXT + 018A

0229                          void far DrawSurface_2BPP::FillRect( DrawContext far &, int, int, int, int, char unsigned ):
0229    56                        PUSH        SI 
022A    57                        PUSH        DI 
022B    55                        PUSH        BP 
022C    89 E5                     MOV         BP,SP 
022E    83 EC 08                  SUB         SP,0x0008 
0231    89 C6                     MOV         SI,AX 
0233    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0236    8E D9                     MOV         DS,CX 
0238    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
023B    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
023E    01 46 0A                  ADD         word ptr 0xa[BP],AX 
0241    03 4F 0E                  ADD         CX,word ptr 0xe[BX] 
0244    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0247    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
024A    7D 0F                     JGE         L$18 
024C    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
024F    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
0252    29 46 0E                  SUB         word ptr 0xe[BP],AX 
0255    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0258    89 46 0A                  MOV         word ptr 0xa[BP],AX 
025B                          L$18:
025B    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
025E    39 C1                     CMP         CX,AX 
0260    7D 08                     JGE         L$19 
0262    29 C8                     SUB         AX,CX 
0264    29 46 10                  SUB         word ptr 0x10[BP],AX 
0267    8B 4F 06                  MOV         CX,word ptr 0x6[BX] 
026A                          L$19:
026A    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
026D    03 46 0E                  ADD         AX,word ptr 0xe[BP] 
0270    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
0273    7E 09                     JLE         L$20 
0275    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
0278    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
027B    89 46 0E                  MOV         word ptr 0xe[BP],AX 
027E                          L$20:
027E    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0281    01 C8                     ADD         AX,CX 
0283    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0286    7E 08                     JLE         L$21 
0288    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
028B    29 C8                     SUB         AX,CX 
028D    89 46 10                  MOV         word ptr 0x10[BP],AX 
0290                          L$21:
0290    83 7E 0E 00               CMP         word ptr 0xe[BP],0x0000 
0294    7F 03                     JG          L$23 
0296                          L$22:
0296    E9 A0 00                  JMP         L$30 
0299                          L$23:
0299    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
029D    7E F7                     JLE         L$22 
029F    8A 46 12                  MOV         AL,byte ptr 0x12[BP] 
02A2    30 E4                     XOR         AH,AH 
02A4    E8 00 00                  CALL        char unsigned far ExpandCgaColour( char unsigned ) 
02A7    88 46 12                  MOV         byte ptr 0x12[BP],AL 
02AA                          L$24:
02AA    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
02AE    74 E6                     JE          L$22 
02B0    89 CB                     MOV         BX,CX 
02B2    D1 E3                     SHL         BX,0x01 
02B4    D1 E3                     SHL         BX,0x01 
02B6    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
02B9    C5 3C                     LDS         DI,dword ptr [SI] 
02BB    01 DF                     ADD         DI,BX 
02BD    C5 1D                     LDS         BX,dword ptr [DI] 
02BF    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
02C2    D1 F8                     SAR         AX,0x01 
02C4    D1 F8                     SAR         AX,0x01 
02C6    01 C3                     ADD         BX,AX 
02C8    8A 07                     MOV         AL,byte ptr [BX] 
02CA    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
02CD    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
02D0    83 E7 03                  AND         DI,0x0003 
02D3    36 8A 95 00 00            MOV         DL,byte ptr SS:char unsigned far bitmaskTable[][DI] 
02D8    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
02DB                          L$25:
02DB    48                        DEC         AX 
02DC    3D FF FF                  CMP         AX,0xffff 
02DF    74 48                     JE          L$28 
02E1    88 56 FA                  MOV         byte ptr -0x6[BP],DL 
02E4    F6 56 FA                  NOT         byte ptr -0x6[BP] 
02E7    8A 76 FC                  MOV         DH,byte ptr -0x4[BP] 
02EA    22 76 FA                  AND         DH,byte ptr -0x6[BP] 
02ED    88 76 FE                  MOV         byte ptr -0x2[BP],DH 
02F0    8A 76 12                  MOV         DH,byte ptr 0x12[BP] 
02F3    20 D6                     AND         DH,DL 
02F5    88 76 FA                  MOV         byte ptr -0x6[BP],DH 
02F8    8A 76 FE                  MOV         DH,byte ptr -0x2[BP] 
02FB    0A 76 FA                  OR          DH,byte ptr -0x6[BP] 
02FE    88 76 FC                  MOV         byte ptr -0x4[BP],DH 
0301    D0 EA                     SHR         DL,0x01 
0303    D0 EA                     SHR         DL,0x01 
0305    84 D2                     TEST        DL,DL 
0307    75 D2                     JNE         L$25 
0309    88 37                     MOV         byte ptr [BX],DH 
030B    43                        INC         BX 
030C    8A 76 12                  MOV         DH,byte ptr 0x12[BP] 
030F                          L$26:
030F    3D 04 00                  CMP         AX,0x0004 
0312    7C 08                     JL          L$27 
0314    88 37                     MOV         byte ptr [BX],DH 
0316    43                        INC         BX 
0317    2D 04 00                  SUB         AX,0x0004 
031A    EB F3                     JMP         L$26 
031C                          L$27:
031C    85 C0                     TEST        AX,AX 
031E    7E BB                     JLE         L$25 
0320    B2 C0                     MOV         DL,0xc0 
0322    8A 37                     MOV         DH,byte ptr [BX] 
0324    88 76 FC                  MOV         byte ptr -0x4[BP],DH 
0327    EB B2                     JMP         L$25 
0329                          L$28:
0329    84 D2                     TEST        DL,DL 
032B    74 05                     JE          L$29 
032D    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
0330    88 07                     MOV         byte ptr [BX],AL 
0332                          L$29:
0332    FF 4E 10                  DEC         word ptr 0x10[BP] 
0335    41                        INC         CX 
0336    E9 71 FF                  JMP         L$24 
0339                          L$30:
0339    89 EC                     MOV         SP,BP 
033B    5D                        POP         BP 
033C    5F                        POP         DI 
033D    5E                        POP         SI 
033E    CA 0A 00                  RETF        0x000a 

Routine Size: 280 bytes,    Routine Base: Surf2bpp_TEXT + 0229

0341                          void far DrawSurface_2BPP::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type ):
0341    56                        PUSH        SI 
0342    57                        PUSH        DI 
0343    55                        PUSH        BP 
0344    89 E5                     MOV         BP,SP 
0346    83 EC 22                  SUB         SP,0x0022 
0349    89 C7                     MOV         DI,AX 
034B    89 56 E2                  MOV         word ptr -0x1e[BP],DX 
034E    89 DE                     MOV         SI,BX 
0350    89 4E EC                  MOV         word ptr -0x14[BP],CX 
0353    8E D9                     MOV         DS,CX 
0355    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
0358    01 46 12                  ADD         word ptr 0x12[BP],AX 
035B    8B 44 0E                  MOV         AX,word ptr 0xe[SI] 
035E    01 46 14                  ADD         word ptr 0x14[BP],AX 
0361    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
0364    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0367    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
036A    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
036E    88 46 F8                  MOV         byte ptr -0x8[BP],AL 
0371    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
0374    8E D9                     MOV         DS,CX 
0376    3B 44 08                  CMP         AX,word ptr 0x8[SI] 
0379    7C 03                     JL          L$32 
037B                          L$31:
037B    E9 37 02                  JMP         L$51 
037E                          L$32:
037E    8B 46 14                  MOV         AX,word ptr 0x14[BP] 
0381    3B 44 0A                  CMP         AX,word ptr 0xa[SI] 
0384    7D F5                     JGE         L$31 
0386    8A 46 F8                  MOV         AL,byte ptr -0x8[BP] 
0389    30 E4                     XOR         AH,AH 
038B    03 46 14                  ADD         AX,word ptr 0x14[BP] 
038E    3B 44 0A                  CMP         AX,word ptr 0xa[SI] 
0391    7E 09                     JLE         L$33 
0393    8A 44 0A                  MOV         AL,byte ptr 0xa[SI] 
0396    2A 46 14                  SUB         AL,byte ptr 0x14[BP] 
0399    88 46 F8                  MOV         byte ptr -0x8[BP],AL 
039C                          L$33:
039C    8A 46 F8                  MOV         AL,byte ptr -0x8[BP] 
039F    30 E4                     XOR         AH,AH 
03A1    03 46 14                  ADD         AX,word ptr 0x14[BP] 
03A4    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
03A7    3B 44 06                  CMP         AX,word ptr 0x6[SI] 
03AA    7C CF                     JL          L$31 
03AC    8A 46 16                  MOV         AL,byte ptr 0x16[BP] 
03AF    30 E4                     XOR         AH,AH 
03B1    E8 00 00                  CALL        char unsigned far ExpandCgaColour( char unsigned ) 
03B4    88 46 16                  MOV         byte ptr 0x16[BP],AL 
03B7    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
03BB    8B 46 14                  MOV         AX,word ptr 0x14[BP] 
03BE    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
03C1    3B 44 06                  CMP         AX,word ptr 0x6[SI] 
03C4    7D 0E                     JGE         L$34 
03C6    8A 44 06                  MOV         AL,byte ptr 0x6[SI] 
03C9    2A 46 14                  SUB         AL,byte ptr 0x14[BP] 
03CC    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
03CF    30 E4                     XOR         AH,AH 
03D1    01 46 14                  ADD         word ptr 0x14[BP],AX 
03D4                          L$34:
03D4    C5 5E 0E                  LDS         BX,dword ptr 0xe[BP] 
03D7    8A 07                     MOV         AL,byte ptr [BX] 
03D9    84 C0                     TEST        AL,AL 
03DB    75 03                     JNE         L$35 
03DD    E9 7E 01                  JMP         L$50 
03E0                          L$35:
03E0    FF 46 0E                  INC         word ptr 0xe[BP] 
03E3    3C 20                     CMP         AL,0x20 
03E5    72 ED                     JB          L$34 
03E7    30 E4                     XOR         AH,AH 
03E9    2D 20 00                  SUB         AX,0x0020 
03EC    BA 05 00                  MOV         DX,0x0005 
03EF    F7 EA                     IMUL        DX 
03F1    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
03F4    01 C3                     ADD         BX,AX 
03F6    8A 07                     MOV         AL,byte ptr [BX] 
03F8    88 46 FA                  MOV         byte ptr -0x6[BP],AL 
03FB    8A 47 01                  MOV         AL,byte ptr 0x1[BX] 
03FE    8A 67 02                  MOV         AH,byte ptr 0x2[BX] 
0401    88 66 F2                  MOV         byte ptr -0xe[BP],AH 
0404    8A 56 FA                  MOV         DL,byte ptr -0x6[BP] 
0407    30 F6                     XOR         DH,DH 
0409    83 C2 07                  ADD         DX,0x0007 
040C    B1 03                     MOV         CL,0x03 
040E    D3 FA                     SAR         DX,CL 
0410    88 56 F0                  MOV         byte ptr -0x10[BP],DL 
0413    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
0416    81 C2 61 04               ADD         DX,0x0461 
041A    8C 5E E4                  MOV         word ptr -0x1c[BP],DS 
041D    8B 5F 03                  MOV         BX,word ptr 0x3[BX] 
0420    01 D3                     ADD         BX,DX 
0422    89 5E E0                  MOV         word ptr -0x20[BP],BX 
0425    8B 56 14                  MOV         DX,word ptr 0x14[BP] 
0428    89 56 EA                  MOV         word ptr -0x16[BP],DX 
042B    8A 5E F8                  MOV         BL,byte ptr -0x8[BP] 
042E    30 FF                     XOR         BH,BH 
0430    88 E2                     MOV         DL,AH 
0432    30 F6                     XOR         DH,DH 
0434    4B                        DEC         BX 
0435    39 DA                     CMP         DX,BX 
0437    7E 08                     JLE         L$36 
0439    8A 66 F8                  MOV         AH,byte ptr -0x8[BP] 
043C    FE CC                     DEC         AH 
043E    88 66 F2                  MOV         byte ptr -0xe[BP],AH 
0441                          L$36:
0441    3A 46 FE                  CMP         AL,byte ptr -0x2[BP] 
0444    76 10                     JBE         L$37 
0446    88 C3                     MOV         BL,AL 
0448    30 FF                     XOR         BH,BH 
044A    8A 56 FE                  MOV         DL,byte ptr -0x2[BP] 
044D    30 F6                     XOR         DH,DH 
044F    29 D3                     SUB         BX,DX 
0451    01 5E EA                  ADD         word ptr -0x16[BP],BX 
0454    EB 1A                     JMP         L$38 
0456                          L$37:
0456    73 18                     JAE         L$38 
0458    8A 56 FE                  MOV         DL,byte ptr -0x2[BP] 
045B    30 F6                     XOR         DH,DH 
045D    30 E4                     XOR         AH,AH 
045F    29 C2                     SUB         DX,AX 
0461    89 D0                     MOV         AX,DX 
0463    8A 56 F0                  MOV         DL,byte ptr -0x10[BP] 
0466    30 F6                     XOR         DH,DH 
0468    F7 EA                     IMUL        DX 
046A    01 46 E0                  ADD         word ptr -0x20[BP],AX 
046D    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0470                          L$38:
0470    80 7E FA 00               CMP         byte ptr -0x6[BP],0x00 
0474    75 03                     JNE         L$39 
0476    E9 5B FF                  JMP         L$34 
0479                          L$39:
0479    8A 56 FA                  MOV         DL,byte ptr -0x6[BP] 
047C    30 F6                     XOR         DH,DH 
047E    03 56 12                  ADD         DX,word ptr 0x12[BP] 
0481    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
0484    3B 54 08                  CMP         DX,word ptr 0x8[SI] 
0487    7F 5F                     JG          L$45 
0489    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
048C    EB 06                     JMP         L$41 
048E                          L$40:
048E    FF 46 EA                  INC         word ptr -0x16[BP] 
0491    FE 46 F4                  INC         byte ptr -0xc[BP] 
0494                          L$41:
0494    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
0497    3A 46 F2                  CMP         AL,byte ptr -0xe[BP] 
049A    77 4F                     JA          L$46 
049C    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
049F    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
04A2    F6 46 18 02               TEST        byte ptr 0x18[BP],0x02 
04A6    74 1B                     JE          L$42 
04A8    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
04AB    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
04AF    30 E4                     XOR         AH,AH 
04B1    89 C2                     MOV         DX,AX 
04B3    D1 FA                     SAR         DX,0x01 
04B5    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
04B8    39 D0                     CMP         AX,DX 
04BA    7D 07                     JGE         L$42 
04BC    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
04BF    40                        INC         AX 
04C0    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
04C3                          L$42:
04C3    C6 46 F6 00               MOV         byte ptr -0xa[BP],0x00 
04C7    EB 03                     JMP         L$44 
04C9                          L$43:
04C9    FE 46 F6                  INC         byte ptr -0xa[BP] 
04CC                          L$44:
04CC    8A 46 F6                  MOV         AL,byte ptr -0xa[BP] 
04CF    3A 46 F0                  CMP         AL,byte ptr -0x10[BP] 
04D2    73 BA                     JAE         L$40 
04D4    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
04D7    8B 5E E0                  MOV         BX,word ptr -0x20[BP] 
04DA    8A 07                     MOV         AL,byte ptr [BX] 
04DC    88 46 EE                  MOV         byte ptr -0x12[BP],AL 
04DF    C6 46 FC 00               MOV         byte ptr -0x4[BP],0x00 
04E3    FF 46 E0                  INC         word ptr -0x20[BP] 
04E6    EB 0E                     JMP         L$48 
04E8                          L$45:
04E8    E9 73 00                  JMP         L$50 
04EB                          L$46:
04EB    EB 66                     JMP         L$49 
04ED                          L$47:
04ED    FE 46 FC                  INC         byte ptr -0x4[BP] 
04F0    80 7E FC 08               CMP         byte ptr -0x4[BP],0x08 
04F4    73 D3                     JAE         L$43 
04F6                          L$48:
04F6    8A 46 F6                  MOV         AL,byte ptr -0xa[BP] 
04F9    30 E4                     XOR         AH,AH 
04FB    B1 03                     MOV         CL,0x03 
04FD    89 C2                     MOV         DX,AX 
04FF    D3 E2                     SHL         DX,CL 
0501    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
0504    01 D0                     ADD         AX,DX 
0506    8A 56 FA                  MOV         DL,byte ptr -0x6[BP] 
0509    30 F6                     XOR         DH,DH 
050B    39 D0                     CMP         AX,DX 
050D    7D BA                     JGE         L$43 
050F    03 46 E6                  ADD         AX,word ptr -0x1a[BP] 
0512    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
0515    3B 44 08                  CMP         AX,word ptr 0x8[SI] 
0518    7D AF                     JGE         L$43 
051A    3B 44 04                  CMP         AX,word ptr 0x4[SI] 
051D    7C CE                     JL          L$47 
051F    8A 56 FC                  MOV         DL,byte ptr -0x4[BP] 
0522    89 D1                     MOV         CX,DX 
0524    BB 80 00                  MOV         BX,0x0080 
0527    D3 FB                     SAR         BX,CL 
0529    8A 56 EE                  MOV         DL,byte ptr -0x12[BP] 
052C    85 DA                     TEST        DX,BX 
052E    74 BD                     JE          L$47 
0530    8A 4E 16                  MOV         CL,byte ptr 0x16[BP] 
0533    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
0536    D1 E2                     SHL         DX,0x01 
0538    D1 E2                     SHL         DX,0x01 
053A    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
053D    C5 1D                     LDS         BX,dword ptr [DI] 
053F    01 D3                     ADD         BX,DX 
0541    8B 17                     MOV         DX,word ptr [BX] 
0543    89 56 DE                  MOV         word ptr -0x22[BP],DX 
0546    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0549    89 C3                     MOV         BX,AX 
054B    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
054E    E8 00 00                  CALL        void far SetCgaPixel( char unsigned far *, int, char unsigned ) 
0551    EB 9A                     JMP         L$47 
0553                          L$49:
0553    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
0556    30 E4                     XOR         AH,AH 
0558    01 46 12                  ADD         word ptr 0x12[BP],AX 
055B    E9 76 FE                  JMP         L$34 
055E                          L$50:
055E    F6 46 18 04               TEST        byte ptr 0x18[BP],0x04 
0562    74 51                     JE          L$51 
0564    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0567    30 E4                     XOR         AH,AH 
0569    8B 56 14                  MOV         DX,word ptr 0x14[BP] 
056C    29 C2                     SUB         DX,AX 
056E    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0571    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
0575    01 C2                     ADD         DX,AX 
0577    4A                        DEC         DX 
0578    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
057B    3B 54 0A                  CMP         DX,word ptr 0xa[SI] 
057E    7D 35                     JGE         L$51 
0580    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
0583    8B 5D 0A                  MOV         BX,word ptr 0xa[DI] 
0586    89 5E DE                  MOV         word ptr -0x22[BP],BX 
0589    8E 5D 0C                  MOV         DS,word ptr 0xc[DI] 
058C    8A 46 16                  MOV         AL,byte ptr 0x16[BP] 
058F    50                        PUSH        AX 
0590    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
0593    2B 46 E8                  SUB         AX,word ptr -0x18[BP] 
0596    8E 46 EC                  MOV         ES,word ptr -0x14[BP] 
0599    26 2B 44 0C               SUB         AX,word ptr ES:0xc[SI] 
059D    50                        PUSH        AX 
059E    26 2B 54 0E               SUB         DX,word ptr ES:0xe[SI] 
05A2    52                        PUSH        DX 
05A3    FF 76 E8                  PUSH        word ptr -0x18[BP] 
05A6    89 F3                     MOV         BX,SI 
05A8    8C C1                     MOV         CX,ES 
05AA    89 F8                     MOV         AX,DI 
05AC    8B 56 E2                  MOV         DX,word ptr -0x1e[BP] 
05AF    8B 76 DE                  MOV         SI,word ptr -0x22[BP] 
05B2    FF 5C 04                  CALL        dword ptr 0x4[SI] 
05B5                          L$51:
05B5    89 EC                     MOV         SP,BP 
05B7    5D                        POP         BP 
05B8    5F                        POP         DI 
05B9    5E                        POP         SI 
05BA    CA 10 00                  RETF        0x0010 

Routine Size: 636 bytes,    Routine Base: Surf2bpp_TEXT + 0341

05BD                          void far DrawSurface_2BPP::BlitImage( DrawContext far &, Image far *, int, int ):
05BD    56                        PUSH        SI 
05BE    57                        PUSH        DI 
05BF    55                        PUSH        BP 
05C0    89 E5                     MOV         BP,SP 
05C2    83 EC 32                  SUB         SP,0x0032 
05C5    50                        PUSH        AX 
05C6    52                        PUSH        DX 
05C7    8E D9                     MOV         DS,CX 
05C9    C4 76 0A                  LES         SI,dword ptr 0xa[BP] 
05CC    83 C6 08                  ADD         SI,0x0008 
05CF    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
05D2    84 C0                     TEST        AL,AL 
05D4    77 03                     JA          L$53 
05D6                          L$52:
05D6    E9 A9 FB                  JMP         L$13 
05D9                          L$53:
05D9    3C 04                     CMP         AL,0x04 
05DB    77 F9                     JA          L$52 
05DD    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
05E0    01 46 0E                  ADD         word ptr 0xe[BP],AX 
05E3    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
05E6    01 46 10                  ADD         word ptr 0x10[BP],AX 
05E9    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
05EC    26 8B 04                  MOV         AX,word ptr ES:[SI] 
05EF    26 8B 54 02               MOV         DX,word ptr ES:0x2[SI] 
05F3    C7 46 F6 00 00            MOV         word ptr -0xa[BP],0x0000 
05F8    C7 46 F8 00 00            MOV         word ptr -0x8[BP],0x0000 
05FD    89 46 EC                  MOV         word ptr -0x14[BP],AX 
0600    89 56 E0                  MOV         word ptr -0x20[BP],DX 
0603    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
0606    3B 57 04                  CMP         DX,word ptr 0x4[BX] 
0609    7D 14                     JGE         L$54 
060B    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
060E    2B 56 0E                  SUB         DX,word ptr 0xe[BP] 
0611    89 56 F6                  MOV         word ptr -0xa[BP],DX 
0614    29 D0                     SUB         AX,DX 
0616    89 46 EC                  MOV         word ptr -0x14[BP],AX 
0619    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
061C    89 46 0E                  MOV         word ptr 0xe[BP],AX 
061F                          L$54:
061F    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
0622    03 46 EC                  ADD         AX,word ptr -0x14[BP] 
0625    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
0628    7E 09                     JLE         L$55 
062A    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
062D    2B 46 0E                  SUB         AX,word ptr 0xe[BP] 
0630    89 46 EC                  MOV         word ptr -0x14[BP],AX 
0633                          L$55:
0633    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0636    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0639    7D 12                     JGE         L$56 
063B    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
063E    2B 46 10                  SUB         AX,word ptr 0x10[BP] 
0641    01 46 F8                  ADD         word ptr -0x8[BP],AX 
0644    29 46 E0                  SUB         word ptr -0x20[BP],AX 
0647    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
064A    89 46 10                  MOV         word ptr 0x10[BP],AX 
064D                          L$56:
064D    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0650    03 46 E0                  ADD         AX,word ptr -0x20[BP] 
0653    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0656    7E 09                     JLE         L$57 
0658    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
065B    2B 46 10                  SUB         AX,word ptr 0x10[BP] 
065E    89 46 E0                  MOV         word ptr -0x20[BP],AX 
0661                          L$57:
0661    83 7E EC 00               CMP         word ptr -0x14[BP],0x0000 
0665    7F 03                     JG          L$59 
0667                          L$58:
0667    E9 18 FB                  JMP         L$13 
066A                          L$59:
066A    83 7E E0 00               CMP         word ptr -0x20[BP],0x0000 
066E    7E F7                     JLE         L$58 
0670    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0673    05 08 00                  ADD         AX,0x0008 
0676    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0679    80 7F 06 08               CMP         byte ptr 0x6[BX],0x08 
067D    75 1E                     JNE         L$60 
067F    BA 9C 01                  MOV         DX,0x019c 
0682    52                        PUSH        DX 
0683    BB 00 00                  MOV         BX,offset L$157 
0686    B9 00 00                  MOV         CX,Surf2bpp_DATA2 
0689    8C DA                     MOV         DX,DS 
068B    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0690    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0693    89 56 F4                  MOV         word ptr -0xc[BP],DX 
0696    C7 46 EA 00 00            MOV         word ptr -0x16[BP],0x0000 
069B    EB 06                     JMP         L$62 
069D                          L$60:
069D    E9 5E 02                  JMP         L$85 
06A0                          L$61:
06A0    FF 46 EA                  INC         word ptr -0x16[BP] 
06A3                          L$62:
06A3    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
06A6    3B 46 E0                  CMP         AX,word ptr -0x20[BP] 
06A9    7D BC                     JGE         L$58 
06AB    03 46 F8                  ADD         AX,word ptr -0x8[BP] 
06AE    BA 07 00                  MOV         DX,0x0007 
06B1    F7 EA                     IMUL        DX 
06B3    89 C6                     MOV         SI,AX 
06B5    03 76 F0                  ADD         SI,word ptr -0x10[BP] 
06B8    16                        PUSH        SS 
06B9    07                        POP         ES 
06BA    8D 7E D6                  LEA         DI,-0x2a[BP] 
06BD    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
06C0    A5                        MOVSW       
06C1    A5                        MOVSW       
06C2    A5                        MOVSW       
06C3    A4                        MOVSB       
06C4    B8 A0 01                  MOV         AX,0x01a0 
06C7    50                        PUSH        AX 
06C8    BB 1C 00                  MOV         BX,offset L$158 
06CB    B9 00 00                  MOV         CX,Surf2bpp_DATA2 
06CE    8C D2                     MOV         DX,SS 
06D0    8D 46 D6                  LEA         AX,-0x2a[BP] 
06D3    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
06D8    89 56 E2                  MOV         word ptr -0x1e[BP],DX 
06DB    8B 76 F6                  MOV         SI,word ptr -0xa[BP] 
06DE    01 C6                     ADD         SI,AX 
06E0    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
06E3    03 46 EA                  ADD         AX,word ptr -0x16[BP] 
06E6    D1 E0                     SHL         AX,0x01 
06E8    D1 E0                     SHL         AX,0x01 
06EA    8E 5E CA                  MOV         DS,word ptr -0x36[BP] 
06ED    8B 5E CC                  MOV         BX,word ptr -0x34[BP] 
06F0    8B 1F                     MOV         BX,word ptr [BX] 
06F2    8B 7E CC                  MOV         DI,word ptr -0x34[BP] 
06F5    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
06F8    01 C3                     ADD         BX,AX 
06FA    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
06FD    D1 FA                     SAR         DX,0x01 
06FF    D1 FA                     SAR         DX,0x01 
0701    8B 0F                     MOV         CX,word ptr [BX] 
0703    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0706    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
0709    89 CB                     MOV         BX,CX 
070B    01 D3                     ADD         BX,DX 
070D    8B 7E 0E                  MOV         DI,word ptr 0xe[BP] 
0710    83 E7 03                  AND         DI,0x0003 
0713    36 8A B5 00 00            MOV         DH,byte ptr SS:char unsigned far bitmaskTable[][DI] 
0718    8E D8                     MOV         DS,AX 
071A    8A 17                     MOV         DL,byte ptr [BX] 
071C    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
071F    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0722    F6 46 0E 03               TEST        byte ptr 0xe[BP],0x03 
0726    75 66                     JNE         L$66 
0728    C5 7E 0A                  LDS         DI,dword ptr 0xa[BP] 
072B    80 7D 14 00               CMP         byte ptr 0x14[DI],0x00 
072F    75 5D                     JNE         L$66 
0731                          L$63:
0731    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0734    3D 04 00                  CMP         AX,0x0004 
0737    7C 49                     JL          L$64 
0739    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
073C    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
073F    24 0F                     AND         AL,0x0f 
0741    30 E4                     XOR         AH,AH 
0743    B1 04                     MOV         CL,0x04 
0745    D3 E0                     SHL         AX,CL 
0747    89 C1                     MOV         CX,AX 
0749    8A 44 03                  MOV         AL,byte ptr 0x3[SI] 
074C    24 0F                     AND         AL,0x0f 
074E    30 E4                     XOR         AH,AH 
0750    09 C1                     OR          CX,AX 
0752    89 4E E4                  MOV         word ptr -0x1c[BP],CX 
0755    8A 04                     MOV         AL,byte ptr [SI] 
0757    24 0F                     AND         AL,0x0f 
0759    B1 04                     MOV         CL,0x04 
075B    89 C7                     MOV         DI,AX 
075D    D3 E7                     SHL         DI,CL 
075F    8A 44 01                  MOV         AL,byte ptr 0x1[SI] 
0762    24 0F                     AND         AL,0x0f 
0764    09 C7                     OR          DI,AX 
0766    36 8A 85 00 00            MOV         AL,byte ptr SS:char unsigned far cgaPackLeft[][DI] 
076B    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
076E    36 0A 85 00 00            OR          AL,byte ptr SS:char unsigned far cgaPackRight[][DI] 
0773    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
0776    88 07                     MOV         byte ptr [BX],AL 
0778    43                        INC         BX 
0779    83 C6 04                  ADD         SI,0x0004 
077C    83 6E FA 04               SUB         word ptr -0x6[BP],0x0004 
0780    EB AF                     JMP         L$63 
0782                          L$64:
0782    B6 C0                     MOV         DH,0xc0 
0784    85 C0                     TEST        AX,AX 
0786    74 03                     JE          L$65 
0788    E9 09 01                  JMP         L$76 
078B                          L$65:
078B    E9 0B 01                  JMP         L$77 
078E                          L$66:
078E    F6 46 0E 03               TEST        byte ptr 0xe[BP],0x03 
0792    75 F7                     JNE         L$65 
0794                          L$67:
0794    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0797    3D 04 00                  CMP         AX,0x0004 
079A    7C 6F                     JL          L$68 
079C    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
079F    8A 24                     MOV         AH,byte ptr [SI] 
07A1    8A 6C 01                  MOV         CH,byte ptr 0x1[SI] 
07A4    8A 74 02                  MOV         DH,byte ptr 0x2[SI] 
07A7    8A 44 03                  MOV         AL,byte ptr 0x3[SI] 
07AA    80 FC FF                  CMP         AH,0xff 
07AD    74 5F                     JE          L$69 
07AF    80 FD FF                  CMP         CH,0xff 
07B2    74 5A                     JE          L$69 
07B4    80 FE FF                  CMP         DH,0xff 
07B7    74 55                     JE          L$69 
07B9    3C FF                     CMP         AL,0xff 
07BB    74 51                     JE          L$69 
07BD    80 E4 0F                  AND         AH,0x0f 
07C0    88 66 EE                  MOV         byte ptr -0x12[BP],AH 
07C3    C6 46 EF 00               MOV         byte ptr -0x11[BP],0x00 
07C7    B1 04                     MOV         CL,0x04 
07C9    8B 7E EE                  MOV         DI,word ptr -0x12[BP] 
07CC    D3 E7                     SHL         DI,CL 
07CE    88 E9                     MOV         CL,CH 
07D0    80 E1 0F                  AND         CL,0x0f 
07D3    30 ED                     XOR         CH,CH 
07D5    09 CF                     OR          DI,CX 
07D7    89 7E E4                  MOV         word ptr -0x1c[BP],DI 
07DA    88 F4                     MOV         AH,DH 
07DC    80 E4 0F                  AND         AH,0x0f 
07DF    88 66 EE                  MOV         byte ptr -0x12[BP],AH 
07E2    88 6E EF                  MOV         byte ptr -0x11[BP],CH 
07E5    B1 04                     MOV         CL,0x04 
07E7    8B 7E EE                  MOV         DI,word ptr -0x12[BP] 
07EA    D3 E7                     SHL         DI,CL 
07EC    89 F9                     MOV         CX,DI 
07EE    24 0F                     AND         AL,0x0f 
07F0    30 E4                     XOR         AH,AH 
07F2    09 C1                     OR          CX,AX 
07F4    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
07F7    36 8A 85 00 00            MOV         AL,byte ptr SS:char unsigned far cgaPackLeft[][DI] 
07FC    89 CF                     MOV         DI,CX 
07FE    36 0A 85 00 00            OR          AL,byte ptr SS:char unsigned far cgaPackRight[][DI] 
0803    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
0806    88 07                     MOV         byte ptr [BX],AL 
0808    E9 78 00                  JMP         L$74 
080B                          L$68:
080B    E9 80 00                  JMP         L$75 
080E                          L$69:
080E    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
0811    8A 17                     MOV         DL,byte ptr [BX] 
0813    80 FC FF                  CMP         AH,0xff 
0816    74 1A                     JE          L$70 
0818    80 E4 0F                  AND         AH,0x0f 
081B    88 66 EE                  MOV         byte ptr -0x12[BP],AH 
081E    C6 46 EF 00               MOV         byte ptr -0x11[BP],0x00 
0822    8B 7E EE                  MOV         DI,word ptr -0x12[BP] 
0825    36 8A 8D 00 00            MOV         CL,byte ptr SS:char unsigned far cgaExpandedPixel[][DI] 
082A    80 E1 C0                  AND         CL,0xc0 
082D    80 E2 3F                  AND         DL,0x3f 
0830    08 CA                     OR          DL,CL 
0832                          L$70:
0832    80 FD FF                  CMP         CH,0xff 
0835    74 16                     JE          L$71 
0837    88 E9                     MOV         CL,CH 
0839    80 E1 0F                  AND         CL,0x0f 
083C    30 ED                     XOR         CH,CH 
083E    89 CF                     MOV         DI,CX 
0840    36 8A 8D 00 00            MOV         CL,byte ptr SS:char unsigned far cgaExpandedPixel[][DI] 
0845    80 E1 30                  AND         CL,0x30 
0848    80 E2 CF                  AND         DL,0xcf 
084B    08 CA                     OR          DL,CL 
084D                          L$71:
084D    80 FE FF                  CMP         DH,0xff 
0850    74 16                     JE          L$72 
0852    88 F1                     MOV         CL,DH 
0854    80 E1 0F                  AND         CL,0x0f 
0857    30 ED                     XOR         CH,CH 
0859    89 CF                     MOV         DI,CX 
085B    36 8A A5 00 00            MOV         AH,byte ptr SS:char unsigned far cgaExpandedPixel[][DI] 
0860    80 E4 0C                  AND         AH,0x0c 
0863    80 E2 F3                  AND         DL,0xf3 
0866    08 E2                     OR          DL,AH 
0868                          L$72:
0868    3C FF                     CMP         AL,0xff 
086A    74 12                     JE          L$73 
086C    24 0F                     AND         AL,0x0f 
086E    30 E4                     XOR         AH,AH 
0870    89 C7                     MOV         DI,AX 
0872    36 8A 85 00 00            MOV         AL,byte ptr SS:char unsigned far cgaExpandedPixel[][DI] 
0877    24 03                     AND         AL,0x03 
0879    80 E2 FC                  AND         DL,0xfc 
087C    08 C2                     OR          DL,AL 
087E                          L$73:
087E    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
0881    88 17                     MOV         byte ptr [BX],DL 
0883                          L$74:
0883    43                        INC         BX 
0884    83 C6 04                  ADD         SI,0x0004 
0887    83 6E FA 04               SUB         word ptr -0x6[BP],0x0004 
088B    E9 06 FF                  JMP         L$67 
088E                          L$75:
088E    B6 C0                     MOV         DH,0xc0 
0890    85 C0                     TEST        AX,AX 
0892    74 05                     JE          L$77 
0894                          L$76:
0894    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
0897    8A 17                     MOV         DL,byte ptr [BX] 
0899                          L$77:
0899    31 C9                     XOR         CX,CX 
089B    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
089E    EB 01                     JMP         L$79 
08A0                          L$78:
08A0    41                        INC         CX 
08A1                          L$79:
08A1    3B 4E FA                  CMP         CX,word ptr -0x6[BP] 
08A4    7D 49                     JGE         L$82 
08A6    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
08A9    8A 04                     MOV         AL,byte ptr [SI] 
08AB    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
08AE    80 7D 14 00               CMP         byte ptr 0x14[DI],0x00 
08B2    74 04                     JE          L$80 
08B4    3C FF                     CMP         AL,0xff 
08B6    74 1A                     JE          L$81 
08B8                          L$80:
08B8    88 46 EE                  MOV         byte ptr -0x12[BP],AL 
08BB    C6 46 EF 00               MOV         byte ptr -0x11[BP],0x00 
08BF    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
08C2    E8 00 00                  CALL        char unsigned far PackCgaColour( char unsigned ) 
08C5    88 76 FE                  MOV         byte ptr -0x2[BP],DH 
08C8    F6 56 FE                  NOT         byte ptr -0x2[BP] 
08CB    22 56 FE                  AND         DL,byte ptr -0x2[BP] 
08CE    20 F0                     AND         AL,DH 
08D0    08 C2                     OR          DL,AL 
08D2                          L$81:
08D2    D0 EE                     SHR         DH,0x01 
08D4    D0 EE                     SHR         DH,0x01 
08D6    46                        INC         SI 
08D7    84 F6                     TEST        DH,DH 
08D9    75 C5                     JNE         L$78 
08DB    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
08DE    88 17                     MOV         byte ptr [BX],DL 
08E0    B6 C0                     MOV         DH,0xc0 
08E2    43                        INC         BX 
08E3    89 C8                     MOV         AX,CX 
08E5    40                        INC         AX 
08E6    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
08E9    7D B5                     JGE         L$78 
08EB    8A 17                     MOV         DL,byte ptr [BX] 
08ED    EB B1                     JMP         L$78 
08EF                          L$82:
08EF    80 FE C0                  CMP         DH,0xc0 
08F2    75 03                     JNE         L$84 
08F4                          L$83:
08F4    E9 A9 FD                  JMP         L$61 
08F7                          L$84:
08F7    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
08FA    88 17                     MOV         byte ptr [BX],DL 
08FC    EB F6                     JMP         L$83 
08FE                          L$85:
08FE    80 7F 06 01               CMP         byte ptr 0x6[BX],0x01 
0902    74 03                     JE          L$86 
0904    E9 7B F8                  JMP         L$13 
0907                          L$86:
0907    BA FC 01                  MOV         DX,0x01fc 
090A    52                        PUSH        DX 
090B    BB 38 00                  MOV         BX,offset L$159 
090E    B9 00 00                  MOV         CX,Surf2bpp_DATA2 
0911    8C DA                     MOV         DX,DS 
0913    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0918    89 46 F2                  MOV         word ptr -0xe[BP],AX 
091B    89 56 E8                  MOV         word ptr -0x18[BP],DX 
091E    C7 46 DE 00 00            MOV         word ptr -0x22[BP],0x0000 
0923    EB 5C                     JMP         L$94 
0925                          L$87:
0925    88 76 FE                  MOV         byte ptr -0x2[BP],DH 
0928    F6 56 FE                  NOT         byte ptr -0x2[BP] 
092B    22 56 FE                  AND         DL,byte ptr -0x2[BP] 
092E                          L$88:
092E    D0 E8                     SHR         AL,0x01 
0930    84 C0                     TEST        AL,AL 
0932    75 09                     JNE         L$89 
0934    B0 80                     MOV         AL,0x80 
0936    26 8A 24                  MOV         AH,byte ptr ES:[SI] 
0939    88 66 FC                  MOV         byte ptr -0x4[BP],AH 
093C    46                        INC         SI 
093D                          L$89:
093D    D0 EE                     SHR         DH,0x01 
093F    D0 EE                     SHR         DH,0x01 
0941    84 F6                     TEST        DH,DH 
0943    75 0F                     JNE         L$90 
0945    88 17                     MOV         byte ptr [BX],DL 
0947    B6 C0                     MOV         DH,0xc0 
0949    43                        INC         BX 
094A    89 CF                     MOV         DI,CX 
094C    47                        INC         DI 
094D    3B 7E EC                  CMP         DI,word ptr -0x14[BP] 
0950    7D 02                     JGE         L$90 
0952    8A 17                     MOV         DL,byte ptr [BX] 
0954                          L$90:
0954    41                        INC         CX 
0955                          L$91:
0955    3B 4E EC                  CMP         CX,word ptr -0x14[BP] 
0958    7D 1D                     JGE         L$92 
095A    8A 66 FC                  MOV         AH,byte ptr -0x4[BP] 
095D    88 66 E4                  MOV         byte ptr -0x1c[BP],AH 
0960    C6 46 E5 00               MOV         byte ptr -0x1b[BP],0x00 
0964    88 46 EE                  MOV         byte ptr -0x12[BP],AL 
0967    C6 46 EF 00               MOV         byte ptr -0x11[BP],0x00 
096B    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
096E    85 7E EE                  TEST        word ptr -0x12[BP],DI 
0971    74 B2                     JE          L$87 
0973    08 F2                     OR          DL,DH 
0975    EB B7                     JMP         L$88 
0977                          L$92:
0977    80 FE C0                  CMP         DH,0xc0 
097A    74 02                     JE          L$93 
097C    88 17                     MOV         byte ptr [BX],DL 
097E                          L$93:
097E    FF 46 DE                  INC         word ptr -0x22[BP] 
0981                          L$94:
0981    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
0984    3B 46 E0                  CMP         AX,word ptr -0x20[BP] 
0987    7C 03                     JL          L$95 
0989    E9 F6 F7                  JMP         L$13 
098C                          L$95:
098C    03 46 F8                  ADD         AX,word ptr -0x8[BP] 
098F    BA 07 00                  MOV         DX,0x0007 
0992    F7 EA                     IMUL        DX 
0994    89 C6                     MOV         SI,AX 
0996    03 76 F2                  ADD         SI,word ptr -0xe[BP] 
0999    16                        PUSH        SS 
099A    07                        POP         ES 
099B    8D 7E CE                  LEA         DI,-0x32[BP] 
099E    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
09A1    A5                        MOVSW       
09A2    A5                        MOVSW       
09A3    A5                        MOVSW       
09A4    A4                        MOVSB       
09A5    B8 00 02                  MOV         AX,0x0200 
09A8    50                        PUSH        AX 
09A9    BB 54 00                  MOV         BX,offset L$160 
09AC    B9 00 00                  MOV         CX,Surf2bpp_DATA2 
09AF    8C D2                     MOV         DX,SS 
09B1    8D 46 CE                  LEA         AX,-0x32[BP] 
09B4    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
09B9    B1 03                     MOV         CL,0x03 
09BB    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
09BE    D3 FB                     SAR         BX,CL 
09C0    8E C2                     MOV         ES,DX 
09C2    89 C6                     MOV         SI,AX 
09C4    01 DE                     ADD         SI,BX 
09C6    8B 56 10                  MOV         DX,word ptr 0x10[BP] 
09C9    03 56 DE                  ADD         DX,word ptr -0x22[BP] 
09CC    D1 E2                     SHL         DX,0x01 
09CE    D1 E2                     SHL         DX,0x01 
09D0    8E 5E CA                  MOV         DS,word ptr -0x36[BP] 
09D3    8B 5E CC                  MOV         BX,word ptr -0x34[BP] 
09D6    8B 1F                     MOV         BX,word ptr [BX] 
09D8    8B 7E CC                  MOV         DI,word ptr -0x34[BP] 
09DB    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
09DE    01 D3                     ADD         BX,DX 
09E0    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
09E3    D1 F8                     SAR         AX,0x01 
09E5    D1 F8                     SAR         AX,0x01 
09E7    C5 17                     LDS         DX,dword ptr [BX] 
09E9    89 D3                     MOV         BX,DX 
09EB    01 C3                     ADD         BX,AX 
09ED    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
09F0    83 E1 07                  AND         CX,0x0007 
09F3    B8 80 00                  MOV         AX,0x0080 
09F6    D3 F8                     SAR         AX,CL 
09F8    8B 7E 0E                  MOV         DI,word ptr 0xe[BP] 
09FB    83 E7 03                  AND         DI,0x0003 
09FE    36 8A B5 00 00            MOV         DH,byte ptr SS:char unsigned far bitmaskTable[][DI] 
0A03    8A 17                     MOV         DL,byte ptr [BX] 
0A05    26 8A 24                  MOV         AH,byte ptr ES:[SI] 
0A08    88 66 FC                  MOV         byte ptr -0x4[BP],AH 
0A0B    30 C9                     XOR         CL,CL 
0A0D    46                        INC         SI 
0A0E    E9 44 FF                  JMP         L$91 

Routine Size: 1108 bytes,    Routine Base: Surf2bpp_TEXT + 05BD

0A11                          void far DrawSurface_2BPP::InvertRect( DrawContext far &, int, int, int, int ):
0A11    56                        PUSH        SI 
0A12    57                        PUSH        DI 
0A13    55                        PUSH        BP 
0A14    89 E5                     MOV         BP,SP 
0A16    50                        PUSH        AX 
0A17    89 C6                     MOV         SI,AX 
0A19    8E C2                     MOV         ES,DX 
0A1B    8E D9                     MOV         DS,CX 
0A1D    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0A20    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
0A23    01 46 0A                  ADD         word ptr 0xa[BP],AX 
0A26    03 57 0E                  ADD         DX,word ptr 0xe[BX] 
0A29    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0A2C    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
0A2F    7D 0F                     JGE         L$96 
0A31    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0A34    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
0A37    29 46 0E                  SUB         word ptr 0xe[BP],AX 
0A3A    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0A3D    89 46 0A                  MOV         word ptr 0xa[BP],AX 
0A40                          L$96:
0A40    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0A43    39 C2                     CMP         DX,AX 
0A45    7D 08                     JGE         L$97 
0A47    29 D0                     SUB         AX,DX 
0A49    29 46 10                  SUB         word ptr 0x10[BP],AX 
0A4C    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
0A4F                          L$97:
0A4F    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0A52    03 46 0E                  ADD         AX,word ptr 0xe[BP] 
0A55    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
0A58    7E 09                     JLE         L$98 
0A5A    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
0A5D    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
0A60    89 46 0E                  MOV         word ptr 0xe[BP],AX 
0A63                          L$98:
0A63    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0A66    01 D0                     ADD         AX,DX 
0A68    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0A6B    7E 08                     JLE         L$99 
0A6D    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
0A70    29 D0                     SUB         AX,DX 
0A72    89 46 10                  MOV         word ptr 0x10[BP],AX 
0A75                          L$99:
0A75    83 7E 0E 00               CMP         word ptr 0xe[BP],0x0000 
0A79    7F 03                     JG          L$101 
0A7B                          L$100:
0A7B    E9 04 F7                  JMP         L$13 
0A7E                          L$101:
0A7E    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
0A82    7E F7                     JLE         L$100 
0A84                          L$102:
0A84    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
0A88    74 F1                     JE          L$100 
0A8A    89 D0                     MOV         AX,DX 
0A8C    D1 E0                     SHL         AX,0x01 
0A8E    D1 E0                     SHL         AX,0x01 
0A90    26 C5 3C                  LDS         DI,dword ptr ES:[SI] 
0A93    01 C7                     ADD         DI,AX 
0A95    C5 1D                     LDS         BX,dword ptr [DI] 
0A97    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0A9A    D1 F8                     SAR         AX,0x01 
0A9C    D1 F8                     SAR         AX,0x01 
0A9E    01 C3                     ADD         BX,AX 
0AA0    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
0AA3    8A 0F                     MOV         CL,byte ptr [BX] 
0AA5    88 4E FE                  MOV         byte ptr -0x2[BP],CL 
0AA8    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0AAB    83 E7 03                  AND         DI,0x0003 
0AAE    36 8A 8D 00 00            MOV         CL,byte ptr SS:char unsigned far bitmaskTable[][DI] 
0AB3                          L$103:
0AB3    48                        DEC         AX 
0AB4    3D FF FF                  CMP         AX,0xffff 
0AB7    74 2C                     JE          L$106 
0AB9    30 4E FE                  XOR         byte ptr -0x2[BP],CL 
0ABC    D0 E9                     SHR         CL,0x01 
0ABE    D0 E9                     SHR         CL,0x01 
0AC0    84 C9                     TEST        CL,CL 
0AC2    75 EF                     JNE         L$103 
0AC4    8A 6E FE                  MOV         CH,byte ptr -0x2[BP] 
0AC7    88 2F                     MOV         byte ptr [BX],CH 
0AC9    43                        INC         BX 
0ACA                          L$104:
0ACA    3D 04 00                  CMP         AX,0x0004 
0ACD    7C 09                     JL          L$105 
0ACF    80 37 FF                  XOR         byte ptr [BX],0xff 
0AD2    43                        INC         BX 
0AD3    2D 04 00                  SUB         AX,0x0004 
0AD6    EB F2                     JMP         L$104 
0AD8                          L$105:
0AD8    85 C0                     TEST        AX,AX 
0ADA    7E D7                     JLE         L$103 
0ADC    B1 C0                     MOV         CL,0xc0 
0ADE    8A 2F                     MOV         CH,byte ptr [BX] 
0AE0    88 6E FE                  MOV         byte ptr -0x2[BP],CH 
0AE3    EB CE                     JMP         L$103 
0AE5                          L$106:
0AE5    84 C9                     TEST        CL,CL 
0AE7    74 05                     JE          L$107 
0AE9    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0AEC    88 07                     MOV         byte ptr [BX],AL 
0AEE                          L$107:
0AEE    FF 4E 10                  DEC         word ptr 0x10[BP] 
0AF1    42                        INC         DX 
0AF2    EB 90                     JMP         L$102 
0AF4                          void far DrawCgaScrollPattern( DrawSurface_2BPP far *, DrawContext far &, int, int, char unsigned const far * ):
0AF4    56                        PUSH        SI 
0AF5    57                        PUSH        DI 
0AF6    55                        PUSH        BP 
0AF7    89 E5                     MOV         BP,SP 
0AF9    50                        PUSH        AX 
0AFA    50                        PUSH        AX 
0AFB    50                        PUSH        AX 
0AFC    52                        PUSH        DX 
0AFD    89 DE                     MOV         SI,BX 
0AFF    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0B02    8B 46 08                  MOV         AX,word ptr 0x8[BP] 
0B05    8E D9                     MOV         DS,CX 
0B07    03 44 0C                  ADD         AX,word ptr 0xc[SI] 
0B0A    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0B0D    03 5C 0E                  ADD         BX,word ptr 0xe[SI] 
0B10    3B 5C 06                  CMP         BX,word ptr 0x6[SI] 
0B13    7C 4A                     JL          L$108 
0B15    3B 5C 0A                  CMP         BX,word ptr 0xa[SI] 
0B18    7D 45                     JGE         L$108 
0B1A    A8 03                     TEST        AL,0x03 
0B1C    75 43                     JNE         L$109 
0B1E    3B 44 04                  CMP         AX,word ptr 0x4[SI] 
0B21    7C 3E                     JL          L$109 
0B23    89 C2                     MOV         DX,AX 
0B25    83 C2 10                  ADD         DX,0x0010 
0B28    3B 54 08                  CMP         DX,word ptr 0x8[SI] 
0B2B    7F 34                     JG          L$109 
0B2D    BA 04 00                  MOV         DX,0x0004 
0B30    52                        PUSH        DX 
0B31    89 DA                     MOV         DX,BX 
0B33    D1 E2                     SHL         DX,0x01 
0B35    D1 E2                     SHL         DX,0x01 
0B37    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0B3A    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0B3D    8B 1F                     MOV         BX,word ptr [BX] 
0B3F    8B 76 FA                  MOV         SI,word ptr -0x6[BP] 
0B42    8E 5C 02                  MOV         DS,word ptr 0x2[SI] 
0B45    01 D3                     ADD         BX,DX 
0B47    89 C1                     MOV         CX,AX 
0B49    D1 F9                     SAR         CX,0x01 
0B4B    D1 F9                     SAR         CX,0x01 
0B4D    8B 07                     MOV         AX,word ptr [BX] 
0B4F    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0B52    01 C8                     ADD         AX,CX 
0B54    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
0B57    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
0B5A    9A 00 00 00 00            CALL        memcpy_ 
0B5F                          L$108:
0B5F    EB 5E                     JMP         L$111 
0B61                          L$109:
0B61    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
0B66                          L$110:
0B66    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0B69    D1 FB                     SAR         BX,0x01 
0B6B    D1 FB                     SAR         BX,0x01 
0B6D    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
0B70    03 5E 0C                  ADD         BX,word ptr 0xc[BP] 
0B73    8A 07                     MOV         AL,byte ptr [BX] 
0B75    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0B78    83 E2 03                  AND         DX,0x0003 
0B7B    D1 E2                     SHL         DX,0x01 
0B7D    B9 06 00                  MOV         CX,0x0006 
0B80    29 D1                     SUB         CX,DX 
0B82    30 E4                     XOR         AH,AH 
0B84    D3 F8                     SAR         AX,CL 
0B86    25 03 00                  AND         AX,0x0003 
0B89    BA 05 00                  MOV         DX,0x0005 
0B8C    F7 EA                     IMUL        DX 
0B8E    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0B91    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0B94    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
0B97    30 E4                     XOR         AH,AH 
0B99    50                        PUSH        AX 
0B9A    B8 01 00                  MOV         AX,0x0001 
0B9D    50                        PUSH        AX 
0B9E    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0BA1    8B 46 08                  MOV         AX,word ptr 0x8[BP] 
0BA4    03 46 FC                  ADD         AX,word ptr -0x4[BP] 
0BA7    50                        PUSH        AX 
0BA8    89 F3                     MOV         BX,SI 
0BAA    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
0BAD    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0BB0    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0BB3    FF 5D 04                  CALL        dword ptr 0x4[DI] 
0BB6    FF 46 FC                  INC         word ptr -0x4[BP] 
0BB9    83 7E FC 10               CMP         word ptr -0x4[BP],0x0010 
0BBD    7C A7                     JL          L$110 
0BBF                          L$111:
0BBF    89 EC                     MOV         SP,BP 
0BC1    5D                        POP         BP 
0BC2    5F                        POP         DI 
0BC3    5E                        POP         SI 
0BC4    C2 08 00                  RET         0x0008 

Routine Size: 438 bytes,    Routine Base: Surf2bpp_TEXT + 0A11

0BC7                          void far DrawSurface_2BPP::VerticalScrollBar( DrawContext far &, int, int, int, int, int ):
0BC7    56                        PUSH        SI 
0BC8    57                        PUSH        DI 
0BC9    55                        PUSH        BP 
0BCA    89 E5                     MOV         BP,SP 
0BCC    83 EC 08                  SUB         SP,0x0008 
0BCF    50                        PUSH        AX 
0BD0    52                        PUSH        DX 
0BD1    53                        PUSH        BX 
0BD2    89 CF                     MOV         DI,CX 
0BD4    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0BD7    8B 76 12                  MOV         SI,word ptr 0x12[BP] 
0BDA    83 7E 0E 00               CMP         word ptr 0xe[BP],0x0000 
0BDE    7F 03                     JG          L$113 
0BE0                          L$112:
0BE0    E9 56 F7                  JMP         L$30 
0BE3                          L$113:
0BE3    83 FE 01                  CMP         SI,0x0001 
0BE6    7D 03                     JGE         L$114 
0BE8    BE 01 00                  MOV         SI,0x0001 
0BEB                          L$114:
0BEB    3B 76 0E                  CMP         SI,word ptr 0xe[BP] 
0BEE    7E 03                     JLE         L$115 
0BF0    8B 76 0E                  MOV         SI,word ptr 0xe[BP] 
0BF3                          L$115:
0BF3    85 C0                     TEST        AX,AX 
0BF5    7D 02                     JGE         L$116 
0BF7    31 C0                     XOR         AX,AX 
0BF9                          L$116:
0BF9    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
0BFC    29 F2                     SUB         DX,SI 
0BFE    39 D0                     CMP         AX,DX 
0C00    7E 02                     JLE         L$117 
0C02    89 D0                     MOV         AX,DX 
0C04                          L$117:
0C04    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0C07    89 C2                     MOV         DX,AX 
0C09    01 F2                     ADD         DX,SI 
0C0B    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0C0E    8D 54 F9                  LEA         DX,-0x7[SI] 
0C11    D1 FA                     SAR         DX,0x01 
0C13    01 D0                     ADD         AX,DX 
0C15    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0C18    05 07 00                  ADD         AX,0x0007 
0C1B    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0C1E    31 F6                     XOR         SI,SI 
0C20    EB 1A                     JMP         L$119 
0C22                          L$118:
0C22    50                        PUSH        AX 
0C23    52                        PUSH        DX 
0C24    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0C27    01 F0                     ADD         AX,SI 
0C29    50                        PUSH        AX 
0C2A    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0C2D    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
0C30    89 F9                     MOV         CX,DI 
0C32    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0C35    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
0C38    E8 00 00                  CALL        void far DrawCgaScrollPattern( DrawSurface_2BPP far *, DrawContext far &, int, int, char unsigned const far * ) 
0C3B    46                        INC         SI 
0C3C                          L$119:
0C3C    3B 76 0E                  CMP         SI,word ptr 0xe[BP] 
0C3F    7D 9F                     JGE         L$112 
0C41    BA 00 00                  MOV         DX,offset char unsigned const far DrawSurface_2BPP::void far VerticalScrollBar( DrawContext far &, int, int, int, int, int )::.0::inner[] 
0C44    8C D0                     MOV         AX,SS 
0C46    3B 76 FC                  CMP         SI,word ptr -0x4[BP] 
0C49    74 08                     JE          L$120 
0C4B    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0C4E    4B                        DEC         BX 
0C4F    39 DE                     CMP         SI,BX 
0C51    75 07                     JNE         L$122 
0C53                          L$120:
0C53    BA 00 00                  MOV         DX,offset char unsigned const far DrawSurface_2BPP::void far VerticalScrollBar( DrawContext far &, int, int, int, int, int )::.0::widgetEdge[] 
0C56                          L$121:
0C56    8C D0                     MOV         AX,SS 
0C58    EB C8                     JMP         L$118 
0C5A                          L$122:
0C5A    3B 76 FC                  CMP         SI,word ptr -0x4[BP] 
0C5D    7E C3                     JLE         L$118 
0C5F    39 DE                     CMP         SI,BX 
0C61    7D BF                     JGE         L$118 
0C63    3B 76 FE                  CMP         SI,word ptr -0x2[BP] 
0C66    7C 13                     JL          L$123 
0C68    3B 76 FA                  CMP         SI,word ptr -0x6[BP] 
0C6B    7D 0E                     JGE         L$123 
0C6D    89 F0                     MOV         AX,SI 
0C6F    2B 46 FE                  SUB         AX,word ptr -0x2[BP] 
0C72    A8 01                     TEST        AL,0x01 
0C74    74 05                     JE          L$123 
0C76    BA 00 00                  MOV         DX,offset char unsigned const far DrawSurface_2BPP::void far VerticalScrollBar( DrawContext far &, int, int, int, int, int )::.0::grab[] 
0C79    EB DB                     JMP         L$121 
0C7B                          L$123:
0C7B    BA 00 00                  MOV         DX,offset char unsigned const far DrawSurface_2BPP::void far VerticalScrollBar( DrawContext far &, int, int, int, int, int )::.0::widgetInner[] 
0C7E    EB D6                     JMP         L$121 

Routine Size: 185 bytes,    Routine Base: Surf2bpp_TEXT + 0BC7

0C80                          void far DrawSurface_2BPP::Clear():
0C80    53                        PUSH        BX 
0C81    51                        PUSH        CX 
0C82    56                        PUSH        SI 
0C83    57                        PUSH        DI 
0C84    55                        PUSH        BP 
0C85    89 E5                     MOV         BP,SP 
0C87    50                        PUSH        AX 
0C88    50                        PUSH        AX 
0C89    89 C6                     MOV         SI,AX 
0C8B    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0C8E    8E DA                     MOV         DS,DX 
0C90    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
0C93    D1 F8                     SAR         AX,0x01 
0C95    D1 F8                     SAR         AX,0x01 
0C97    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0C9A    31 FF                     XOR         DI,DI 
0C9C    EB 1B                     JMP         L$125 
0C9E                          L$124:
0C9E    89 FA                     MOV         DX,DI 
0CA0    D1 E2                     SHL         DX,0x01 
0CA2    D1 E2                     SHL         DX,0x01 
0CA4    C5 1C                     LDS         BX,dword ptr [SI] 
0CA6    01 D3                     ADD         BX,DX 
0CA8    8B 07                     MOV         AX,word ptr [BX] 
0CAA    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0CAD    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0CB0    BB FF 00                  MOV         BX,0x00ff 
0CB3    9A 00 00 00 00            CALL        memset_ 
0CB8    47                        INC         DI 
0CB9                          L$125:
0CB9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0CBC    3B 7C 06                  CMP         DI,word ptr 0x6[SI] 
0CBF    7C DD                     JL          L$124 
0CC1                          L$126:
0CC1    89 EC                     MOV         SP,BP 
0CC3    5D                        POP         BP 
0CC4    5F                        POP         DI 
0CC5    5E                        POP         SI 
0CC6    59                        POP         CX 
0CC7    5B                        POP         BX 
0CC8    CB                        RETF        

Routine Size: 73 bytes,    Routine Base: Surf2bpp_TEXT + 0C80

0CC9                          void far DrawSurface_2BPP::ScrollScreen( int, int, int, int ):
0CC9    56                        PUSH        SI 
0CCA    57                        PUSH        DI 
0CCB    55                        PUSH        BP 
0CCC    89 E5                     MOV         BP,SP 
0CCE    83 EC 0A                  SUB         SP,0x000a 
0CD1    89 C6                     MOV         SI,AX 
0CD3    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0CD6    89 5E FC                  MOV         word ptr -0x4[BP],BX 
0CD9    89 CF                     MOV         DI,CX 
0CDB    D1 7E 0A                  SAR         word ptr 0xa[BP],0x01 
0CDE    D1 7E 0A                  SAR         word ptr 0xa[BP],0x01 
0CE1    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
0CE5    7E 5F                     JLE         L$131 
0CE7    83 7E 0C 00               CMP         word ptr 0xc[BP],0x0000 
0CEB    74 59                     JE          L$131 
0CED    8E DA                     MOV         DS,DX 
0CEF    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
0CF2    D1 F8                     SAR         AX,0x01 
0CF4    D1 F8                     SAR         AX,0x01 
0CF6    3B 46 0A                  CMP         AX,word ptr 0xa[BP] 
0CF9    7D 03                     JGE         L$127 
0CFB    89 46 0A                  MOV         word ptr 0xa[BP],AX 
0CFE                          L$127:
0CFE    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
0D02    7D 05                     JGE         L$128 
0D04    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
0D09                          L$128:
0D09    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D0C    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0D0F    39 C7                     CMP         DI,AX 
0D11    7E 02                     JLE         L$129 
0D13    89 C7                     MOV         DI,AX 
0D15                          L$129:
0D15    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0D18    39 C7                     CMP         DI,AX 
0D1A    7E 69                     JLE         L$134 
0D1C    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0D1F    01 FA                     ADD         DX,DI 
0D21    03 46 0C                  ADD         AX,word ptr 0xc[BP] 
0D24    83 7E 0C 00               CMP         word ptr 0xc[BP],0x0000 
0D28    7E 5D                     JLE         L$135 
0D2A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D2D    3B 44 06                  CMP         AX,word ptr 0x6[SI] 
0D30    7D 53                     JGE         L$134 
0D32    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0D35    39 C2                     CMP         DX,AX 
0D37    7E 05                     JLE         L$130 
0D39    89 C7                     MOV         DI,AX 
0D3B    2B 7E 0C                  SUB         DI,word ptr 0xc[BP] 
0D3E                          L$130:
0D3E    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0D41    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0D44    EB 38                     JMP         L$133 
0D46                          L$131:
0D46    EB 3D                     JMP         L$134 
0D48                          L$132:
0D48    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0D4B    03 46 0C                  ADD         AX,word ptr 0xc[BP] 
0D4E    D1 E0                     SHL         AX,0x01 
0D50    D1 E0                     SHL         AX,0x01 
0D52    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D55    C5 14                     LDS         DX,dword ptr [SI] 
0D57    89 D3                     MOV         BX,DX 
0D59    01 C3                     ADD         BX,AX 
0D5B    8B 07                     MOV         AX,word ptr [BX] 
0D5D    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
0D60    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0D63    D1 E3                     SHL         BX,0x01 
0D65    D1 E3                     SHL         BX,0x01 
0D67    01 D3                     ADD         BX,DX 
0D69    8B 17                     MOV         DX,word ptr [BX] 
0D6B    89 56 F6                  MOV         word ptr -0xa[BP],DX 
0D6E    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0D71    89 C3                     MOV         BX,AX 
0D73    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0D76    9A 00 00 00 00            CALL        memcpy_ 
0D7B    FF 46 FA                  INC         word ptr -0x6[BP] 
0D7E                          L$133:
0D7E    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0D81    39 C7                     CMP         DI,AX 
0D83    7F C3                     JG          L$132 
0D85                          L$134:
0D85    EB 53                     JMP         L$138 
0D87                          L$135:
0D87    7D 51                     JGE         L$138 
0D89    85 D2                     TEST        DX,DX 
0D8B    7E 4D                     JLE         L$138 
0D8D    85 C0                     TEST        AX,AX 
0D8F    7D 43                     JGE         L$137 
0D91    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0D94    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0D97    F7 5E FC                  NEG         word ptr -0x4[BP] 
0D9A    EB 38                     JMP         L$137 
0D9C                          L$136:
0D9C    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0D9F    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
0DA2    01 FB                     ADD         BX,DI 
0DA4    D1 E3                     SHL         BX,0x01 
0DA6    D1 E3                     SHL         BX,0x01 
0DA8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0DAB    C5 04                     LDS         AX,dword ptr [SI] 
0DAD    01 C3                     ADD         BX,AX 
0DAF    8B 17                     MOV         DX,word ptr [BX] 
0DB1    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
0DB4    89 FB                     MOV         BX,DI 
0DB6    D1 E3                     SHL         BX,0x01 
0DB8    D1 E3                     SHL         BX,0x01 
0DBA    01 C3                     ADD         BX,AX 
0DBC    8B 07                     MOV         AX,word ptr [BX] 
0DBE    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0DC1    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0DC4    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0DC7    89 D3                     MOV         BX,DX 
0DC9    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0DCC    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0DCF    9A 00 00 00 00            CALL        memcpy_ 
0DD4                          L$137:
0DD4    4F                        DEC         DI 
0DD5    3B 7E FC                  CMP         DI,word ptr -0x4[BP] 
0DD8    7D C2                     JGE         L$136 
0DDA                          L$138:
0DDA    89 EC                     MOV         SP,BP 
0DDC    5D                        POP         BP 
0DDD    5F                        POP         DI 
0DDE    5E                        POP         SI 
0DDF    CA 04 00                  RETF        0x0004 
0DE2                          void far SetCgaPixel( char unsigned far *, int, char unsigned ):
0DE2    56                        PUSH        SI 
0DE3    57                        PUSH        DI 
0DE4    89 C6                     MOV         SI,AX 
0DE6    89 D7                     MOV         DI,DX 
0DE8    89 DA                     MOV         DX,BX 
0DEA    88 C8                     MOV         AL,CL 
0DEC    83 E3 03                  AND         BX,0x0003 
0DEF    36 8A 8F 00 00            MOV         CL,byte ptr SS:char unsigned far bitmaskTable[][BX] 
0DF4    30 E4                     XOR         AH,AH 
0DF6    E8 00 00                  CALL        char unsigned far ExpandCgaColour( char unsigned ) 
0DF9    D1 FA                     SAR         DX,0x01 
0DFB    D1 FA                     SAR         DX,0x01 
0DFD    8E DF                     MOV         DS,DI 
0DFF    89 F3                     MOV         BX,SI 
0E01    01 D3                     ADD         BX,DX 
0E03    88 CC                     MOV         AH,CL 
0E05    F6 D4                     NOT         AH 
0E07    22 27                     AND         AH,byte ptr [BX] 
0E09    20 C8                     AND         AL,CL 
0E0B    08 C4                     OR          AH,AL 
0E0D    88 27                     MOV         byte ptr [BX],AH 
0E0F    5F                        POP         DI 
0E10    5E                        POP         SI 
0E11    C3                        RET         

Routine Size: 329 bytes,    Routine Base: Surf2bpp_TEXT + 0CC9

0E12                          void far DrawSurface_2BPP::DrawCursor( MouseCursorData far *, int, int ):
0E12    56                        PUSH        SI 
0E13    57                        PUSH        DI 
0E14    55                        PUSH        BP 
0E15    89 E5                     MOV         BP,SP 
0E17    83 EC 18                  SUB         SP,0x0018 
0E1A    89 C6                     MOV         SI,AX 
0E1C    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0E1F    89 DF                     MOV         DI,BX 
0E21    89 4E FA                  MOV         word ptr -0x6[BP],CX 
0E24    85 C9                     TEST        CX,CX 
0E26    75 04                     JNE         L$139 
0E28    85 DB                     TEST        BX,BX 
0E2A    74 AE                     JE          L$138 
0E2C                          L$139:
0E2C    8E DA                     MOV         DS,DX 
0E2E    C5 5C 0A                  LDS         BX,dword ptr 0xa[SI] 
0E31    FF 5F 28                  CALL        dword ptr 0x28[BX] 
0E34    8E D9                     MOV         DS,CX 
0E36    8B 45 40                  MOV         AX,word ptr 0x40[DI] 
0E39    29 46 0A                  SUB         word ptr 0xa[BP],AX 
0E3C    8B 45 42                  MOV         AX,word ptr 0x42[DI] 
0E3F    29 46 0C                  SUB         word ptr 0xc[BP],AX 
0E42    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E45    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
0E48    D1 F8                     SAR         AX,0x01 
0E4A    D1 F8                     SAR         AX,0x01 
0E4C    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
0E4F    D1 FA                     SAR         DX,0x01 
0E51    D1 FA                     SAR         DX,0x01 
0E53    89 54 5E                  MOV         word ptr 0x5e[SI],DX 
0E56    85 D2                     TEST        DX,DX 
0E58    7D 05                     JGE         L$140 
0E5A    C7 44 5E 00 00            MOV         word ptr 0x5e[SI],0x0000 
0E5F                          L$140:
0E5F    2D 05 00                  SUB         AX,0x0005 
0E62    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E65    3B 44 5E                  CMP         AX,word ptr 0x5e[SI] 
0E68    7D 03                     JGE         L$141 
0E6A    89 44 5E                  MOV         word ptr 0x5e[SI],AX 
0E6D                          L$141:
0E6D    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0E70    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E73    89 44 60                  MOV         word ptr 0x60[SI],AX 
0E76    85 C0                     TEST        AX,AX 
0E78    7D 05                     JGE         L$142 
0E7A    C7 44 60 00 00            MOV         word ptr 0x60[SI],0x0000 
0E7F                          L$142:
0E7F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E82    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0E85    2D 10 00                  SUB         AX,0x0010 
0E88    3B 44 60                  CMP         AX,word ptr 0x60[SI] 
0E8B    7D 03                     JGE         L$143 
0E8D    89 44 60                  MOV         word ptr 0x60[SI],AX 
0E90                          L$143:
0E90    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0E93    89 46 EC                  MOV         word ptr -0x14[BP],AX 
0E96    8D 44 0E                  LEA         AX,0xe[SI] 
0E99    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0E9C    C7 46 F4 00 00            MOV         word ptr -0xc[BP],0x0000 
0EA1                          L$144:
0EA1    B8 05 00                  MOV         AX,0x0005 
0EA4    50                        PUSH        AX 
0EA5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0EA8    8B 44 60                  MOV         AX,word ptr 0x60[SI] 
0EAB    03 46 F4                  ADD         AX,word ptr -0xc[BP] 
0EAE    D1 E0                     SHL         AX,0x01 
0EB0    D1 E0                     SHL         AX,0x01 
0EB2    C5 1C                     LDS         BX,dword ptr [SI] 
0EB4    01 C3                     ADD         BX,AX 
0EB6    8B 07                     MOV         AX,word ptr [BX] 
0EB8    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
0EBB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0EBE    8B 5C 5E                  MOV         BX,word ptr 0x5e[SI] 
0EC1    01 C3                     ADD         BX,AX 
0EC3    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
0EC6    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
0EC9    9A 00 00 00 00            CALL        memcpy_ 
0ECE    83 46 F0 05               ADD         word ptr -0x10[BP],0x0005 
0ED2    FF 46 F4                  INC         word ptr -0xc[BP] 
0ED5    83 7E F4 10               CMP         word ptr -0xc[BP],0x0010 
0ED9    7C C6                     JL          L$144 
0EDB    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
0EE0    EB 0C                     JMP         L$146 
0EE2                          L$145:
0EE2    FF 46 FC                  INC         word ptr -0x4[BP] 
0EE5    83 7E FC 10               CMP         word ptr -0x4[BP],0x0010 
0EE9    7C 03                     JL          L$146 
0EEB    E9 EC FE                  JMP         L$138 
0EEE                          L$146:
0EEE    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0EF1    03 46 FC                  ADD         AX,word ptr -0x4[BP] 
0EF4    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0EF7    85 C0                     TEST        AX,AX 
0EF9    7C E7                     JL          L$145 
0EFB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0EFE    3B 44 06                  CMP         AX,word ptr 0x6[SI] 
0F01    7D DF                     JGE         L$145 
0F03    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0F06    D1 E3                     SHL         BX,0x01 
0F08    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0F0B    01 FB                     ADD         BX,DI 
0F0D    8B 07                     MOV         AX,word ptr [BX] 
0F0F    89 46 EA                  MOV         word ptr -0x16[BP],AX 
0F12    8B 47 20                  MOV         AX,word ptr 0x20[BX] 
0F15    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0F18    B8 00 80                  MOV         AX,0x8000 
0F1B    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0F1E    30 E4                     XOR         AH,AH 
0F20    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0F23    EB 31                     JMP         L$150 
0F25                          L$147:
0F25    31 C9                     XOR         CX,CX 
0F27                          L$148:
0F27    30 ED                     XOR         CH,CH 
0F29    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
0F2C    D1 E3                     SHL         BX,0x01 
0F2E    D1 E3                     SHL         BX,0x01 
0F30    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0F33    8B 14                     MOV         DX,word ptr [SI] 
0F35    8E 5C 02                  MOV         DS,word ptr 0x2[SI] 
0F38    01 D3                     ADD         BX,DX 
0F3A    8B 17                     MOV         DX,word ptr [BX] 
0F3C    89 56 E8                  MOV         word ptr -0x18[BP],DX 
0F3F    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0F42    89 C3                     MOV         BX,AX 
0F44    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
0F47    E8 00 00                  CALL        void far SetCgaPixel( char unsigned far *, int, char unsigned ) 
0F4A                          L$149:
0F4A    D1 6E F6                  SHR         word ptr -0xa[BP],0x01 
0F4D    FF 46 F8                  INC         word ptr -0x8[BP] 
0F50    83 7E F8 10               CMP         word ptr -0x8[BP],0x0010 
0F54    7D 8C                     JGE         L$145 
0F56                          L$150:
0F56    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0F59    03 46 F8                  ADD         AX,word ptr -0x8[BP] 
0F5C    85 C0                     TEST        AX,AX 
0F5E    7C EA                     JL          L$149 
0F60    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0F63    3B 44 04                  CMP         AX,word ptr 0x4[SI] 
0F66    7D E2                     JGE         L$149 
0F68    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
0F6B    85 56 F6                  TEST        word ptr -0xa[BP],DX 
0F6E    75 DA                     JNE         L$149 
0F70    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
0F73    85 56 F6                  TEST        word ptr -0xa[BP],DX 
0F76    74 AD                     JE          L$147 
0F78    B9 03 00                  MOV         CX,0x0003 
0F7B    EB AA                     JMP         L$148 

Routine Size: 363 bytes,    Routine Base: Surf2bpp_TEXT + 0E12

0F7D                          void far DrawSurface_2BPP::HideCursor():
0F7D    53                        PUSH        BX 
0F7E    51                        PUSH        CX 
0F7F    56                        PUSH        SI 
0F80    57                        PUSH        DI 
0F81    55                        PUSH        BP 
0F82    89 E5                     MOV         BP,SP 
0F84    83 EC 06                  SUB         SP,0x0006 
0F87    89 C6                     MOV         SI,AX 
0F89    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0F8C    8E DA                     MOV         DS,DX 
0F8E    83 7C 5E 00               CMP         word ptr 0x5e[SI],0x0000 
0F92    7D 03                     JGE         L$152 
0F94                          L$151:
0F94    E9 2A FD                  JMP         L$126 
0F97                          L$152:
0F97    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0F9A    05 0E 00                  ADD         AX,0x000e 
0F9D    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0FA0    31 FF                     XOR         DI,DI 
0FA2                          L$153:
0FA2    B8 05 00                  MOV         AX,0x0005 
0FA5    50                        PUSH        AX 
0FA6    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0FA9    8B 44 60                  MOV         AX,word ptr 0x60[SI] 
0FAC    01 F8                     ADD         AX,DI 
0FAE    D1 E0                     SHL         AX,0x01 
0FB0    D1 E0                     SHL         AX,0x01 
0FB2    C5 1C                     LDS         BX,dword ptr [SI] 
0FB4    01 C3                     ADD         BX,AX 
0FB6    8B 07                     MOV         AX,word ptr [BX] 
0FB8    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0FBB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0FBE    03 44 5E                  ADD         AX,word ptr 0x5e[SI] 
0FC1    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0FC4    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0FC7    9A 00 00 00 00            CALL        memcpy_ 
0FCC    83 46 FA 05               ADD         word ptr -0x6[BP],0x0005 
0FD0    47                        INC         DI 
0FD1    83 FF 10                  CMP         DI,0x0010 
0FD4    7C CC                     JL          L$153 
0FD6    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0FD9    C7 44 5E FF FF            MOV         word ptr 0x5e[SI],0xffff 
0FDE    EB B4                     JMP         L$151 

Routine Size: 99 bytes,    Routine Base: Surf2bpp_TEXT + 0F7D

No disassembly errors

List of external references

SYMBOL
-------
bool far cgaPackTablesBuilt
			001F 007C 
char unsigned const far DrawSurface_2BPP::void far VerticalScrollBar( DrawContext far &, int, int, int, int, int )::.0::grab[]
			0C77 
char unsigned const far DrawSurface_2BPP::void far VerticalScrollBar( DrawContext far &, int, int, int, int, int )::.0::inner[]
			0C42 
char unsigned const far DrawSurface_2BPP::void far VerticalScrollBar( DrawContext far &, int, int, int, int, int )::.0::widgetEdge[]
			0C54 
char unsigned const far DrawSurface_2BPP::void far VerticalScrollBar( DrawContext far &, int, int, int, int, int )::.0::widgetInner[]
			0C7C 
char unsigned far bitmaskTable[]
			0142 01E9 02D6 0716 0A01 0AB1 0DF2 
char unsigned far cgaExpandedPixel[]
			0071 0828 0843 085E 0875 
char unsigned far cgaPackLeft[]
			004E 0769 07FA 
char unsigned far cgaPackRight[]
			005C 0771 0801 
char unsigned far ExpandCgaColour( char unsigned )
			011A 01DD 02A5 03B2 0DF7 
char unsigned far PackCgaColour( char unsigned )
			0034 003D 006C 08C3 
memcpy_			0B5B 0D77 0DD0 0ECA 0FC8 
memset_			0CB4 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			068C 06D4 0914 09B5 
void far * far operator new []( int unsigned )
			00AD 
void far BuildCgaPackTables()
			00C2 
void far DrawCgaScrollPattern( DrawSurface_2BPP far *, DrawContext far &, int, int, char unsigned const far * )
			0C39 
void far SetCgaPixel( char unsigned far *, int, char unsigned )
			054F 0F48 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 PARA USE16 00000010 bytes
0000                          char unsigned const far DrawSurface_2BPP::void far VerticalScrollBar( DrawContext far &, int, int, int, int, int )::.0::inner[]:
0000    3F FF FF FC                                     ?...
0004                          char unsigned const far DrawSurface_2BPP::void far VerticalScrollBar( DrawContext far &, int, int, int, int, int )::.0::widgetEdge[]:
0004    3F 00 00 FC                                     ?...
0008                          char unsigned const far DrawSurface_2BPP::void far VerticalScrollBar( DrawContext far &, int, int, int, int, int )::.0::widgetInner[]:
0008    3C FF FF 3C                                     <..<
000C                          char unsigned const far DrawSurface_2BPP::void far VerticalScrollBar( DrawContext far &, int, int, int, int, int )::.0::grab[]:
000C    3C C0 03 3C                                     <..<

Segment: _DATA PARA USE16 00000004 bytes
0000                          char unsigned far bitmaskTable[]:
0000    C0 30 0C 03                                     .0..

Segment: _BSS PARA USE16 00000211 bytes
0000                          char unsigned far cgaPackLeft[]:
0100                          char unsigned far cgaPackRight[]:
0200                          char unsigned far cgaExpandedPixel[]:
0210                          bool far cgaPackTablesBuilt:

BSS Size: 529 bytes

Segment: Surf2bpp_DATA1 WORD USE16 00000000 bytes

File contains no line numbers.
Comdat: void far DrawSurface::ScrollScreen( int, int, int, int ) SEGMENT ANY 'Surf2bpp_TEXT' 00000007 bytes
0000                          L$154:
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
Comdat: void far DrawSurface::DrawCursor( MouseCursorData far *, int, int ) SEGMENT ANY 'Surf2bpp_TEXT' 00000007 bytes
0000                          L$155:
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
Comdat: void far DrawSurface::HideCursor() SEGMENT ANY 'Surf2bpp_TEXT' 00000001 bytes
0000                          L$156:
0000                          void far DrawSurface::HideCursor():
0000    CB                        RETF        

Routine Size: 1 bytes,    Routine Base: W?HideCursor$:DrawSurface$f()v + 0000

No disassembly errors

List of external references

SYMBOL
-------

Segment: Surf2bpp_DATA2 BYTE USE16 00000070 bytes
0000                          L$157:
0000    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 72 61 77 5C 53 ..\..\src\Draw\S
0010    75 72 66 32 62 70 70 2E 63 70 70 00             urf2bpp.cpp.
001C                          L$158:
001C    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 72 61 77 5C 53 ..\..\src\Draw\S
002C    75 72 66 32 62 70 70 2E 63 70 70 00             urf2bpp.cpp.
0038                          L$159:
0038    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 72 61 77 5C 53 ..\..\src\Draw\S
0048    75 72 66 32 62 70 70 2E 63 70 70 00             urf2bpp.cpp.
0054                          L$160:
0054    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 72 61 77 5C 53 ..\..\src\Draw\S
0064    75 72 66 32 62 70 70 2E 63 70 70 00             urf2bpp.cpp.

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Surf2bpp_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004                          L$161:
0004    00 00 00 00                                     DD	void far DrawSurface::Clear()
0008    00 00 00 00                                     DD	void far DrawSurface::HLine( DrawContext far &, int, int, int, char unsigned )
000C    00 00 00 00                                     DD	void far DrawSurface::VLine( DrawContext far &, int, int, int, char unsigned )
0010    00 00 00 00                                     DD	void far DrawSurface::FillRect( DrawContext far &, int, int, int, int, char unsigned )
0014    00 00 00 00                                     DD	void far DrawSurface::InvertRect( DrawContext far &, int, int, int, int )
0018    00 00 00 00                                     DD	void far DrawSurface::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type )
001C    00 00 00 00                                     DD	void far DrawSurface::BlitImage( DrawContext far &, Image far *, int, int )
0020    00 00 00 00                                     DD	void far DrawSurface::VerticalScrollBar( DrawContext far &, int, int, int, int, int )
0024    00 00 00 00                                     DD	L$154
0028    00 00 00 00                                     DD	L$155
002C    00 00 00 00                                     DD	L$156

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Surf2bpp_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004                          L$162:
0004    00 00 00 00                                     DD	void far DrawSurface_2BPP::Clear()
0008    00 00 00 00                                     DD	void far DrawSurface_2BPP::HLine( DrawContext far &, int, int, int, char unsigned )
000C    00 00 00 00                                     DD	void far DrawSurface_2BPP::VLine( DrawContext far &, int, int, int, char unsigned )
0010    00 00 00 00                                     DD	void far DrawSurface_2BPP::FillRect( DrawContext far &, int, int, int, int, char unsigned )
0014    00 00 00 00                                     DD	void far DrawSurface_2BPP::InvertRect( DrawContext far &, int, int, int, int )
0018    00 00 00 00                                     DD	void far DrawSurface_2BPP::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type )
001C    00 00 00 00                                     DD	void far DrawSurface_2BPP::BlitImage( DrawContext far &, Image far *, int, int )
0020    00 00 00 00                                     DD	void far DrawSurface_2BPP::VerticalScrollBar( DrawContext far &, int, int, int, int, int )
0024    00 00 00 00                                     DD	void far DrawSurface_2BPP::ScrollScreen( int, int, int, int )
0028    00 00 00 00                                     DD	void far DrawSurface_2BPP::DrawCursor( MouseCursorData far *, int, int )
002C    00 00 00 00                                     DD	void far DrawSurface_2BPP::HideCursor()

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
far DrawSurface_2BPP::DrawSurface_2BPP( int, int )
			Surf2bpp_TEXT		00000083
void far DrawSurface_2BPP::BlitImage( DrawContext far &, Image far *, int, int )
			Surf2bpp_TEXT		000005BD
void far DrawSurface_2BPP::Clear()
			Surf2bpp_TEXT		00000C80
void far DrawSurface_2BPP::DrawCursor( MouseCursorData far *, int, int )
			Surf2bpp_TEXT		00000E12
void far DrawSurface_2BPP::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type )
			Surf2bpp_TEXT		00000341
void far DrawSurface_2BPP::FillRect( DrawContext far &, int, int, int, int, char unsigned )
			Surf2bpp_TEXT		00000229
void far DrawSurface_2BPP::HideCursor()
			Surf2bpp_TEXT		00000F7D
void far DrawSurface_2BPP::HLine( DrawContext far &, int, int, int, char unsigned )
			Surf2bpp_TEXT		000000CB
void far DrawSurface_2BPP::InvertRect( DrawContext far &, int, int, int, int )
			Surf2bpp_TEXT		00000A11
void far DrawSurface_2BPP::ScrollScreen( int, int, int, int )
			Surf2bpp_TEXT		00000CC9
void far DrawSurface_2BPP::VerticalScrollBar( DrawContext far &, int, int, int, int, int )
			Surf2bpp_TEXT		00000BC7
void far DrawSurface_2BPP::VLine( DrawContext far &, int, int, int, char unsigned )
			Surf2bpp_TEXT		0000018A
