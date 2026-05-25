Module: F:\DOS\MICROWEB\dev\src\Draw\Surf2bpp.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Surf2bpp_TEXT BYTE USE16 00000FF6 bytes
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
0091    C7 44 0A 04 00            MOV         word ptr 0xa[SI],offset L$163 
0096    C7 44 0C 00 00            MOV         word ptr 0xc[SI],void (far * const far __vftbl[])() 
009B    C7 44 0A 04 00            MOV         word ptr 0xa[SI],offset L$164 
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
05C2    83 EC 2A                  SUB         SP,0x002a 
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
05F3    C7 46 F8 00 00            MOV         word ptr -0x8[BP],0x0000 
05F8    C7 46 FA 00 00            MOV         word ptr -0x6[BP],0x0000 
05FD    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0600    89 56 F6                  MOV         word ptr -0xa[BP],DX 
0603    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
0606    3B 57 04                  CMP         DX,word ptr 0x4[BX] 
0609    7D 14                     JGE         L$54 
060B    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
060E    2B 56 0E                  SUB         DX,word ptr 0xe[BP] 
0611    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0614    29 D0                     SUB         AX,DX 
0616    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0619    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
061C    89 46 0E                  MOV         word ptr 0xe[BP],AX 
061F                          L$54:
061F    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
0622    03 46 F0                  ADD         AX,word ptr -0x10[BP] 
0625    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
0628    7E 09                     JLE         L$55 
062A    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
062D    2B 46 0E                  SUB         AX,word ptr 0xe[BP] 
0630    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0633                          L$55:
0633    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0636    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0639    7D 12                     JGE         L$56 
063B    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
063E    2B 46 10                  SUB         AX,word ptr 0x10[BP] 
0641    01 46 FA                  ADD         word ptr -0x6[BP],AX 
0644    29 46 F6                  SUB         word ptr -0xa[BP],AX 
0647    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
064A    89 46 10                  MOV         word ptr 0x10[BP],AX 
064D                          L$56:
064D    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0650    03 46 F6                  ADD         AX,word ptr -0xa[BP] 
0653    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0656    7E 09                     JLE         L$57 
0658    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
065B    2B 46 10                  SUB         AX,word ptr 0x10[BP] 
065E    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0661                          L$57:
0661    83 7E F0 00               CMP         word ptr -0x10[BP],0x0000 
0665    7F 03                     JG          L$59 
0667                          L$58:
0667    E9 18 FB                  JMP         L$13 
066A                          L$59:
066A    83 7E F6 00               CMP         word ptr -0xa[BP],0x0000 
066E    7E F7                     JLE         L$58 
0670    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0673    8A 47 06                  MOV         AL,byte ptr 0x6[BX] 
0676    3C 08                     CMP         AL,0x08 
0678    75 07                     JNE         L$60 
067A    C7 46 E6 00 00            MOV         word ptr -0x1a[BP],0x0000 
067F    EB 06                     JMP         L$62 
0681                          L$60:
0681    E9 83 02                  JMP         L$85 
0684                          L$61:
0684    FF 46 E6                  INC         word ptr -0x1a[BP] 
0687                          L$62:
0687    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
068A    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
068D    7D D8                     JGE         L$58 
068F    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0692    05 08 00                  ADD         AX,0x0008 
0695    BA 9E 01                  MOV         DX,0x019e 
0698    52                        PUSH        DX 
0699    BB 00 00                  MOV         BX,offset L$159 
069C    B9 00 00                  MOV         CX,Surf2bpp_DATA2 
069F    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
06A2    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
06A7    89 C1                     MOV         CX,AX 
06A9    8E DA                     MOV         DS,DX 
06AB    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
06AE    03 46 FA                  ADD         AX,word ptr -0x6[BP] 
06B1    BA 07 00                  MOV         DX,0x0007 
06B4    F7 EA                     IMUL        DX 
06B6    89 C6                     MOV         SI,AX 
06B8    01 CE                     ADD         SI,CX 
06BA    16                        PUSH        SS 
06BB    07                        POP         ES 
06BC    8D 7E D6                  LEA         DI,-0x2a[BP] 
06BF    A5                        MOVSW       
06C0    A5                        MOVSW       
06C1    A5                        MOVSW       
06C2    A4                        MOVSB       
06C3    8A 46 D6                  MOV         AL,byte ptr -0x2a[BP] 
06C6    84 C0                     TEST        AL,AL 
06C8    76 9D                     JBE         L$58 
06CA    3C 04                     CMP         AL,0x04 
06CC    77 99                     JA          L$58 
06CE    B8 A5 01                  MOV         AX,0x01a5 
06D1    50                        PUSH        AX 
06D2    BB 1C 00                  MOV         BX,offset L$160 
06D5    B9 00 00                  MOV         CX,Surf2bpp_DATA2 
06D8    8C D2                     MOV         DX,SS 
06DA    8D 46 D6                  LEA         AX,-0x2a[BP] 
06DD    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
06E2    89 56 E8                  MOV         word ptr -0x18[BP],DX 
06E5    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
06E8    01 C6                     ADD         SI,AX 
06EA    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
06ED    03 46 E6                  ADD         AX,word ptr -0x1a[BP] 
06F0    D1 E0                     SHL         AX,0x01 
06F2    D1 E0                     SHL         AX,0x01 
06F4    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
06F7    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
06FA    8B 1F                     MOV         BX,word ptr [BX] 
06FC    8B 7E D4                  MOV         DI,word ptr -0x2c[BP] 
06FF    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
0702    01 C3                     ADD         BX,AX 
0704    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
0707    D1 FA                     SAR         DX,0x01 
0709    D1 FA                     SAR         DX,0x01 
070B    8B 0F                     MOV         CX,word ptr [BX] 
070D    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0710    89 46 EA                  MOV         word ptr -0x16[BP],AX 
0713    89 CB                     MOV         BX,CX 
0715    01 D3                     ADD         BX,DX 
0717    8B 7E 0E                  MOV         DI,word ptr 0xe[BP] 
071A    83 E7 03                  AND         DI,0x0003 
071D    36 8A B5 00 00            MOV         DH,byte ptr SS:char unsigned far bitmaskTable[][DI] 
0722    8E D8                     MOV         DS,AX 
0724    8A 17                     MOV         DL,byte ptr [BX] 
0726    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
0729    89 46 EC                  MOV         word ptr -0x14[BP],AX 
072C    F6 46 0E 03               TEST        byte ptr 0xe[BP],0x03 
0730    75 66                     JNE         L$66 
0732    C5 7E 0A                  LDS         DI,dword ptr 0xa[BP] 
0735    80 7D 14 00               CMP         byte ptr 0x14[DI],0x00 
0739    75 5D                     JNE         L$66 
073B                          L$63:
073B    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
073E    3D 04 00                  CMP         AX,0x0004 
0741    7C 49                     JL          L$64 
0743    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
0746    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
0749    24 0F                     AND         AL,0x0f 
074B    30 E4                     XOR         AH,AH 
074D    B1 04                     MOV         CL,0x04 
074F    D3 E0                     SHL         AX,CL 
0751    89 C1                     MOV         CX,AX 
0753    8A 44 03                  MOV         AL,byte ptr 0x3[SI] 
0756    24 0F                     AND         AL,0x0f 
0758    30 E4                     XOR         AH,AH 
075A    09 C1                     OR          CX,AX 
075C    89 4E F4                  MOV         word ptr -0xc[BP],CX 
075F    8A 04                     MOV         AL,byte ptr [SI] 
0761    24 0F                     AND         AL,0x0f 
0763    B1 04                     MOV         CL,0x04 
0765    89 C7                     MOV         DI,AX 
0767    D3 E7                     SHL         DI,CL 
0769    8A 44 01                  MOV         AL,byte ptr 0x1[SI] 
076C    24 0F                     AND         AL,0x0f 
076E    09 C7                     OR          DI,AX 
0770    36 8A 85 00 00            MOV         AL,byte ptr SS:char unsigned far cgaPackLeft[][DI] 
0775    8B 7E F4                  MOV         DI,word ptr -0xc[BP] 
0778    36 0A 85 00 00            OR          AL,byte ptr SS:char unsigned far cgaPackRight[][DI] 
077D    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
0780    88 07                     MOV         byte ptr [BX],AL 
0782    43                        INC         BX 
0783    83 C6 04                  ADD         SI,0x0004 
0786    83 6E EC 04               SUB         word ptr -0x14[BP],0x0004 
078A    EB AF                     JMP         L$63 
078C                          L$64:
078C    B6 C0                     MOV         DH,0xc0 
078E    85 C0                     TEST        AX,AX 
0790    74 03                     JE          L$65 
0792    E9 08 01                  JMP         L$76 
0795                          L$65:
0795    E9 0A 01                  JMP         L$77 
0798                          L$66:
0798    F6 46 0E 03               TEST        byte ptr 0xe[BP],0x03 
079C    75 F7                     JNE         L$65 
079E                          L$67:
079E    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
07A1    3D 04 00                  CMP         AX,0x0004 
07A4    7C 69                     JL          L$68 
07A6    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
07A9    8A 04                     MOV         AL,byte ptr [SI] 
07AB    8A 74 01                  MOV         DH,byte ptr 0x1[SI] 
07AE    8A 64 02                  MOV         AH,byte ptr 0x2[SI] 
07B1    8A 6C 03                  MOV         CH,byte ptr 0x3[SI] 
07B4    3C FF                     CMP         AL,0xff 
07B6    74 5A                     JE          L$69 
07B8    80 FE FF                  CMP         DH,0xff 
07BB    74 55                     JE          L$69 
07BD    80 FC FF                  CMP         AH,0xff 
07C0    74 50                     JE          L$69 
07C2    80 FD FF                  CMP         CH,0xff 
07C5    74 4B                     JE          L$69 
07C7    24 0F                     AND         AL,0x0f 
07C9    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
07CC    C6 46 F5 00               MOV         byte ptr -0xb[BP],0x00 
07D0    B1 04                     MOV         CL,0x04 
07D2    8B 7E F4                  MOV         DI,word ptr -0xc[BP] 
07D5    D3 E7                     SHL         DI,CL 
07D7    88 F0                     MOV         AL,DH 
07D9    24 0F                     AND         AL,0x0f 
07DB    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
07DE    C6 46 F5 00               MOV         byte ptr -0xb[BP],0x00 
07E2    0B 7E F4                  OR          DI,word ptr -0xc[BP] 
07E5    88 E0                     MOV         AL,AH 
07E7    24 0F                     AND         AL,0x0f 
07E9    30 E4                     XOR         AH,AH 
07EB    D3 E0                     SHL         AX,CL 
07ED    89 46 F4                  MOV         word ptr -0xc[BP],AX 
07F0    88 E8                     MOV         AL,CH 
07F2    24 0F                     AND         AL,0x0f 
07F4    30 E4                     XOR         AH,AH 
07F6    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
07F9    09 C1                     OR          CX,AX 
07FB    36 8A 85 00 00            MOV         AL,byte ptr SS:char unsigned far cgaPackLeft[][DI] 
0800    89 CF                     MOV         DI,CX 
0802    36 0A 85 00 00            OR          AL,byte ptr SS:char unsigned far cgaPackRight[][DI] 
0807    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
080A    88 07                     MOV         byte ptr [BX],AL 
080C    E9 7D 00                  JMP         L$74 
080F                          L$68:
080F    E9 85 00                  JMP         L$75 
0812                          L$69:
0812    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
0815    8A 17                     MOV         DL,byte ptr [BX] 
0817    3C FF                     CMP         AL,0xff 
0819    74 19                     JE          L$70 
081B    24 0F                     AND         AL,0x0f 
081D    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
0820    C6 46 F5 00               MOV         byte ptr -0xb[BP],0x00 
0824    8B 7E F4                  MOV         DI,word ptr -0xc[BP] 
0827    36 8A 8D 00 00            MOV         CL,byte ptr SS:char unsigned far cgaExpandedPixel[][DI] 
082C    80 E1 C0                  AND         CL,0xc0 
082F    80 E2 3F                  AND         DL,0x3f 
0832    08 CA                     OR          DL,CL 
0834                          L$70:
0834    80 FE FF                  CMP         DH,0xff 
0837    74 1B                     JE          L$71 
0839    88 F0                     MOV         AL,DH 
083B    24 0F                     AND         AL,0x0f 
083D    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
0840    C6 46 F5 00               MOV         byte ptr -0xb[BP],0x00 
0844    8B 7E F4                  MOV         DI,word ptr -0xc[BP] 
0847    36 8A B5 00 00            MOV         DH,byte ptr SS:char unsigned far cgaExpandedPixel[][DI] 
084C    80 E6 30                  AND         DH,0x30 
084F    80 E2 CF                  AND         DL,0xcf 
0852    08 F2                     OR          DL,DH 
0854                          L$71:
0854    80 FC FF                  CMP         AH,0xff 
0857    74 14                     JE          L$72 
0859    88 E0                     MOV         AL,AH 
085B    24 0F                     AND         AL,0x0f 
085D    30 E4                     XOR         AH,AH 
085F    89 C7                     MOV         DI,AX 
0861    36 8A 85 00 00            MOV         AL,byte ptr SS:char unsigned far cgaExpandedPixel[][DI] 
0866    24 0C                     AND         AL,0x0c 
0868    80 E2 F3                  AND         DL,0xf3 
086B    08 C2                     OR          DL,AL 
086D                          L$72:
086D    80 FD FF                  CMP         CH,0xff 
0870    74 15                     JE          L$73 
0872    88 E8                     MOV         AL,CH 
0874    24 0F                     AND         AL,0x0f 
0876    30 E4                     XOR         AH,AH 
0878    89 C7                     MOV         DI,AX 
087A    36 8A A5 00 00            MOV         AH,byte ptr SS:char unsigned far cgaExpandedPixel[][DI] 
087F    80 E4 03                  AND         AH,0x03 
0882    80 E2 FC                  AND         DL,0xfc 
0885    08 E2                     OR          DL,AH 
0887                          L$73:
0887    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
088A    88 17                     MOV         byte ptr [BX],DL 
088C                          L$74:
088C    43                        INC         BX 
088D    83 C6 04                  ADD         SI,0x0004 
0890    83 6E EC 04               SUB         word ptr -0x14[BP],0x0004 
0894    E9 07 FF                  JMP         L$67 
0897                          L$75:
0897    B6 C0                     MOV         DH,0xc0 
0899    85 C0                     TEST        AX,AX 
089B    74 05                     JE          L$77 
089D                          L$76:
089D    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
08A0    8A 17                     MOV         DL,byte ptr [BX] 
08A2                          L$77:
08A2    31 C9                     XOR         CX,CX 
08A4    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
08A7    EB 01                     JMP         L$79 
08A9                          L$78:
08A9    41                        INC         CX 
08AA                          L$79:
08AA    3B 4E EC                  CMP         CX,word ptr -0x14[BP] 
08AD    7D 49                     JGE         L$82 
08AF    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
08B2    8A 04                     MOV         AL,byte ptr [SI] 
08B4    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
08B7    80 7D 14 00               CMP         byte ptr 0x14[DI],0x00 
08BB    74 04                     JE          L$80 
08BD    3C FF                     CMP         AL,0xff 
08BF    74 1A                     JE          L$81 
08C1                          L$80:
08C1    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
08C4    C6 46 F5 00               MOV         byte ptr -0xb[BP],0x00 
08C8    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
08CB    E8 00 00                  CALL        char unsigned far PackCgaColour( char unsigned ) 
08CE    88 76 FC                  MOV         byte ptr -0x4[BP],DH 
08D1    F6 56 FC                  NOT         byte ptr -0x4[BP] 
08D4    22 56 FC                  AND         DL,byte ptr -0x4[BP] 
08D7    20 F0                     AND         AL,DH 
08D9    08 C2                     OR          DL,AL 
08DB                          L$81:
08DB    D0 EE                     SHR         DH,0x01 
08DD    D0 EE                     SHR         DH,0x01 
08DF    46                        INC         SI 
08E0    84 F6                     TEST        DH,DH 
08E2    75 C5                     JNE         L$78 
08E4    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
08E7    88 17                     MOV         byte ptr [BX],DL 
08E9    B6 C0                     MOV         DH,0xc0 
08EB    43                        INC         BX 
08EC    89 C8                     MOV         AX,CX 
08EE    40                        INC         AX 
08EF    3B 46 EC                  CMP         AX,word ptr -0x14[BP] 
08F2    7D B5                     JGE         L$78 
08F4    8A 17                     MOV         DL,byte ptr [BX] 
08F6    EB B1                     JMP         L$78 
08F8                          L$82:
08F8    80 FE C0                  CMP         DH,0xc0 
08FB    75 03                     JNE         L$84 
08FD                          L$83:
08FD    E9 84 FD                  JMP         L$61 
0900                          L$84:
0900    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
0903    88 17                     MOV         byte ptr [BX],DL 
0905    EB F6                     JMP         L$83 
0907                          L$85:
0907    3C 01                     CMP         AL,0x01 
0909    74 03                     JE          L$87 
090B                          L$86:
090B    E9 74 F8                  JMP         L$13 
090E                          L$87:
090E    C7 46 F2 00 00            MOV         word ptr -0xe[BP],0x0000 
0913    EB 5C                     JMP         L$95 
0915                          L$88:
0915    88 76 FC                  MOV         byte ptr -0x4[BP],DH 
0918    F6 56 FC                  NOT         byte ptr -0x4[BP] 
091B    22 56 FC                  AND         DL,byte ptr -0x4[BP] 
091E                          L$89:
091E    D0 E8                     SHR         AL,0x01 
0920    84 C0                     TEST        AL,AL 
0922    75 09                     JNE         L$90 
0924    B0 80                     MOV         AL,0x80 
0926    26 8A 24                  MOV         AH,byte ptr ES:[SI] 
0929    88 66 FE                  MOV         byte ptr -0x2[BP],AH 
092C    46                        INC         SI 
092D                          L$90:
092D    D0 EE                     SHR         DH,0x01 
092F    D0 EE                     SHR         DH,0x01 
0931    84 F6                     TEST        DH,DH 
0933    75 0F                     JNE         L$91 
0935    88 17                     MOV         byte ptr [BX],DL 
0937    B6 C0                     MOV         DH,0xc0 
0939    43                        INC         BX 
093A    89 CF                     MOV         DI,CX 
093C    47                        INC         DI 
093D    3B 7E F0                  CMP         DI,word ptr -0x10[BP] 
0940    7D 02                     JGE         L$91 
0942    8A 17                     MOV         DL,byte ptr [BX] 
0944                          L$91:
0944    41                        INC         CX 
0945                          L$92:
0945    3B 4E F0                  CMP         CX,word ptr -0x10[BP] 
0948    7D 1D                     JGE         L$93 
094A    8A 66 FE                  MOV         AH,byte ptr -0x2[BP] 
094D    88 66 F4                  MOV         byte ptr -0xc[BP],AH 
0950    C6 46 F5 00               MOV         byte ptr -0xb[BP],0x00 
0954    88 46 EE                  MOV         byte ptr -0x12[BP],AL 
0957    C6 46 EF 00               MOV         byte ptr -0x11[BP],0x00 
095B    8B 7E F4                  MOV         DI,word ptr -0xc[BP] 
095E    85 7E EE                  TEST        word ptr -0x12[BP],DI 
0961    74 B2                     JE          L$88 
0963    08 F2                     OR          DL,DH 
0965    EB B7                     JMP         L$89 
0967                          L$93:
0967    80 FE C0                  CMP         DH,0xc0 
096A    74 02                     JE          L$94 
096C    88 17                     MOV         byte ptr [BX],DL 
096E                          L$94:
096E    FF 46 F2                  INC         word ptr -0xe[BP] 
0971                          L$95:
0971    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
0974    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
0977    7D 92                     JGE         L$86 
0979    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
097C    05 08 00                  ADD         AX,0x0008 
097F    BA 03 02                  MOV         DX,0x0203 
0982    52                        PUSH        DX 
0983    BB 38 00                  MOV         BX,offset L$161 
0986    B9 00 00                  MOV         CX,Surf2bpp_DATA2 
0989    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
098C    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0991    89 C1                     MOV         CX,AX 
0993    8E DA                     MOV         DS,DX 
0995    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
0998    03 46 FA                  ADD         AX,word ptr -0x6[BP] 
099B    BA 07 00                  MOV         DX,0x0007 
099E    F7 EA                     IMUL        DX 
09A0    89 C6                     MOV         SI,AX 
09A2    01 CE                     ADD         SI,CX 
09A4    16                        PUSH        SS 
09A5    07                        POP         ES 
09A6    8D 7E DE                  LEA         DI,-0x22[BP] 
09A9    A5                        MOVSW       
09AA    A5                        MOVSW       
09AB    A5                        MOVSW       
09AC    A4                        MOVSB       
09AD    8A 46 DE                  MOV         AL,byte ptr -0x22[BP] 
09B0    84 C0                     TEST        AL,AL 
09B2    77 03                     JA          L$97 
09B4                          L$96:
09B4    E9 CB F7                  JMP         L$13 
09B7                          L$97:
09B7    3C 04                     CMP         AL,0x04 
09B9    77 F9                     JA          L$96 
09BB    B8 0A 02                  MOV         AX,0x020a 
09BE    50                        PUSH        AX 
09BF    BB 54 00                  MOV         BX,offset L$162 
09C2    B9 00 00                  MOV         CX,Surf2bpp_DATA2 
09C5    8C D2                     MOV         DX,SS 
09C7    8D 46 DE                  LEA         AX,-0x22[BP] 
09CA    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
09CF    B1 03                     MOV         CL,0x03 
09D1    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
09D4    D3 FB                     SAR         BX,CL 
09D6    8E C2                     MOV         ES,DX 
09D8    89 C6                     MOV         SI,AX 
09DA    01 DE                     ADD         SI,BX 
09DC    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
09DF    03 46 F2                  ADD         AX,word ptr -0xe[BP] 
09E2    D1 E0                     SHL         AX,0x01 
09E4    D1 E0                     SHL         AX,0x01 
09E6    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
09E9    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
09EC    8B 1F                     MOV         BX,word ptr [BX] 
09EE    8B 7E D4                  MOV         DI,word ptr -0x2c[BP] 
09F1    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
09F4    01 C3                     ADD         BX,AX 
09F6    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
09F9    D1 F8                     SAR         AX,0x01 
09FB    D1 F8                     SAR         AX,0x01 
09FD    C5 17                     LDS         DX,dword ptr [BX] 
09FF    89 D3                     MOV         BX,DX 
0A01    01 C3                     ADD         BX,AX 
0A03    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
0A06    83 E1 07                  AND         CX,0x0007 
0A09    B8 80 00                  MOV         AX,0x0080 
0A0C    D3 F8                     SAR         AX,CL 
0A0E    8B 7E 0E                  MOV         DI,word ptr 0xe[BP] 
0A11    83 E7 03                  AND         DI,0x0003 
0A14    36 8A B5 00 00            MOV         DH,byte ptr SS:char unsigned far bitmaskTable[][DI] 
0A19    8A 17                     MOV         DL,byte ptr [BX] 
0A1B    26 8A 24                  MOV         AH,byte ptr ES:[SI] 
0A1E    88 66 FE                  MOV         byte ptr -0x2[BP],AH 
0A21    30 C9                     XOR         CL,CL 
0A23    46                        INC         SI 
0A24    E9 1E FF                  JMP         L$92 

Routine Size: 1130 bytes,    Routine Base: Surf2bpp_TEXT + 05BD

0A27                          void far DrawSurface_2BPP::InvertRect( DrawContext far &, int, int, int, int ):
0A27    56                        PUSH        SI 
0A28    57                        PUSH        DI 
0A29    55                        PUSH        BP 
0A2A    89 E5                     MOV         BP,SP 
0A2C    50                        PUSH        AX 
0A2D    89 C6                     MOV         SI,AX 
0A2F    8E C2                     MOV         ES,DX 
0A31    8E D9                     MOV         DS,CX 
0A33    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0A36    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
0A39    01 46 0A                  ADD         word ptr 0xa[BP],AX 
0A3C    03 57 0E                  ADD         DX,word ptr 0xe[BX] 
0A3F    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0A42    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
0A45    7D 0F                     JGE         L$98 
0A47    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0A4A    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
0A4D    29 46 0E                  SUB         word ptr 0xe[BP],AX 
0A50    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0A53    89 46 0A                  MOV         word ptr 0xa[BP],AX 
0A56                          L$98:
0A56    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0A59    39 C2                     CMP         DX,AX 
0A5B    7D 08                     JGE         L$99 
0A5D    29 D0                     SUB         AX,DX 
0A5F    29 46 10                  SUB         word ptr 0x10[BP],AX 
0A62    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
0A65                          L$99:
0A65    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0A68    03 46 0E                  ADD         AX,word ptr 0xe[BP] 
0A6B    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
0A6E    7E 09                     JLE         L$100 
0A70    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
0A73    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
0A76    89 46 0E                  MOV         word ptr 0xe[BP],AX 
0A79                          L$100:
0A79    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0A7C    01 D0                     ADD         AX,DX 
0A7E    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0A81    7E 08                     JLE         L$101 
0A83    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
0A86    29 D0                     SUB         AX,DX 
0A88    89 46 10                  MOV         word ptr 0x10[BP],AX 
0A8B                          L$101:
0A8B    83 7E 0E 00               CMP         word ptr 0xe[BP],0x0000 
0A8F    7F 03                     JG          L$103 
0A91                          L$102:
0A91    E9 EE F6                  JMP         L$13 
0A94                          L$103:
0A94    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
0A98    7E F7                     JLE         L$102 
0A9A                          L$104:
0A9A    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
0A9E    74 F1                     JE          L$102 
0AA0    89 D0                     MOV         AX,DX 
0AA2    D1 E0                     SHL         AX,0x01 
0AA4    D1 E0                     SHL         AX,0x01 
0AA6    26 C5 3C                  LDS         DI,dword ptr ES:[SI] 
0AA9    01 C7                     ADD         DI,AX 
0AAB    C5 1D                     LDS         BX,dword ptr [DI] 
0AAD    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0AB0    D1 F8                     SAR         AX,0x01 
0AB2    D1 F8                     SAR         AX,0x01 
0AB4    01 C3                     ADD         BX,AX 
0AB6    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
0AB9    8A 0F                     MOV         CL,byte ptr [BX] 
0ABB    88 4E FE                  MOV         byte ptr -0x2[BP],CL 
0ABE    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0AC1    83 E7 03                  AND         DI,0x0003 
0AC4    36 8A 8D 00 00            MOV         CL,byte ptr SS:char unsigned far bitmaskTable[][DI] 
0AC9                          L$105:
0AC9    48                        DEC         AX 
0ACA    3D FF FF                  CMP         AX,0xffff 
0ACD    74 2C                     JE          L$108 
0ACF    30 4E FE                  XOR         byte ptr -0x2[BP],CL 
0AD2    D0 E9                     SHR         CL,0x01 
0AD4    D0 E9                     SHR         CL,0x01 
0AD6    84 C9                     TEST        CL,CL 
0AD8    75 EF                     JNE         L$105 
0ADA    8A 6E FE                  MOV         CH,byte ptr -0x2[BP] 
0ADD    88 2F                     MOV         byte ptr [BX],CH 
0ADF    43                        INC         BX 
0AE0                          L$106:
0AE0    3D 04 00                  CMP         AX,0x0004 
0AE3    7C 09                     JL          L$107 
0AE5    80 37 FF                  XOR         byte ptr [BX],0xff 
0AE8    43                        INC         BX 
0AE9    2D 04 00                  SUB         AX,0x0004 
0AEC    EB F2                     JMP         L$106 
0AEE                          L$107:
0AEE    85 C0                     TEST        AX,AX 
0AF0    7E D7                     JLE         L$105 
0AF2    B1 C0                     MOV         CL,0xc0 
0AF4    8A 2F                     MOV         CH,byte ptr [BX] 
0AF6    88 6E FE                  MOV         byte ptr -0x2[BP],CH 
0AF9    EB CE                     JMP         L$105 
0AFB                          L$108:
0AFB    84 C9                     TEST        CL,CL 
0AFD    74 05                     JE          L$109 
0AFF    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0B02    88 07                     MOV         byte ptr [BX],AL 
0B04                          L$109:
0B04    FF 4E 10                  DEC         word ptr 0x10[BP] 
0B07    42                        INC         DX 
0B08    EB 90                     JMP         L$104 
0B0A                          void far DrawCgaScrollPattern( DrawSurface_2BPP far *, DrawContext far &, int, int, char unsigned const far * ):
0B0A    56                        PUSH        SI 
0B0B    57                        PUSH        DI 
0B0C    55                        PUSH        BP 
0B0D    89 E5                     MOV         BP,SP 
0B0F    50                        PUSH        AX 
0B10    50                        PUSH        AX 
0B11    50                        PUSH        AX 
0B12    52                        PUSH        DX 
0B13    89 DE                     MOV         SI,BX 
0B15    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0B18    8B 46 08                  MOV         AX,word ptr 0x8[BP] 
0B1B    8E D9                     MOV         DS,CX 
0B1D    03 44 0C                  ADD         AX,word ptr 0xc[SI] 
0B20    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0B23    03 5C 0E                  ADD         BX,word ptr 0xe[SI] 
0B26    3B 5C 06                  CMP         BX,word ptr 0x6[SI] 
0B29    7C 4A                     JL          L$110 
0B2B    3B 5C 0A                  CMP         BX,word ptr 0xa[SI] 
0B2E    7D 45                     JGE         L$110 
0B30    A8 03                     TEST        AL,0x03 
0B32    75 43                     JNE         L$111 
0B34    3B 44 04                  CMP         AX,word ptr 0x4[SI] 
0B37    7C 3E                     JL          L$111 
0B39    89 C2                     MOV         DX,AX 
0B3B    83 C2 10                  ADD         DX,0x0010 
0B3E    3B 54 08                  CMP         DX,word ptr 0x8[SI] 
0B41    7F 34                     JG          L$111 
0B43    BA 04 00                  MOV         DX,0x0004 
0B46    52                        PUSH        DX 
0B47    89 DA                     MOV         DX,BX 
0B49    D1 E2                     SHL         DX,0x01 
0B4B    D1 E2                     SHL         DX,0x01 
0B4D    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0B50    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0B53    8B 1F                     MOV         BX,word ptr [BX] 
0B55    8B 76 FA                  MOV         SI,word ptr -0x6[BP] 
0B58    8E 5C 02                  MOV         DS,word ptr 0x2[SI] 
0B5B    01 D3                     ADD         BX,DX 
0B5D    89 C1                     MOV         CX,AX 
0B5F    D1 F9                     SAR         CX,0x01 
0B61    D1 F9                     SAR         CX,0x01 
0B63    8B 07                     MOV         AX,word ptr [BX] 
0B65    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0B68    01 C8                     ADD         AX,CX 
0B6A    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
0B6D    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
0B70    9A 00 00 00 00            CALL        memcpy_ 
0B75                          L$110:
0B75    EB 5E                     JMP         L$113 
0B77                          L$111:
0B77    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
0B7C                          L$112:
0B7C    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0B7F    D1 FB                     SAR         BX,0x01 
0B81    D1 FB                     SAR         BX,0x01 
0B83    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
0B86    03 5E 0C                  ADD         BX,word ptr 0xc[BP] 
0B89    8A 07                     MOV         AL,byte ptr [BX] 
0B8B    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0B8E    83 E2 03                  AND         DX,0x0003 
0B91    D1 E2                     SHL         DX,0x01 
0B93    B9 06 00                  MOV         CX,0x0006 
0B96    29 D1                     SUB         CX,DX 
0B98    30 E4                     XOR         AH,AH 
0B9A    D3 F8                     SAR         AX,CL 
0B9C    25 03 00                  AND         AX,0x0003 
0B9F    BA 05 00                  MOV         DX,0x0005 
0BA2    F7 EA                     IMUL        DX 
0BA4    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0BA7    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0BAA    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
0BAD    30 E4                     XOR         AH,AH 
0BAF    50                        PUSH        AX 
0BB0    B8 01 00                  MOV         AX,0x0001 
0BB3    50                        PUSH        AX 
0BB4    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0BB7    8B 46 08                  MOV         AX,word ptr 0x8[BP] 
0BBA    03 46 FC                  ADD         AX,word ptr -0x4[BP] 
0BBD    50                        PUSH        AX 
0BBE    89 F3                     MOV         BX,SI 
0BC0    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
0BC3    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0BC6    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0BC9    FF 5D 04                  CALL        dword ptr 0x4[DI] 
0BCC    FF 46 FC                  INC         word ptr -0x4[BP] 
0BCF    83 7E FC 10               CMP         word ptr -0x4[BP],0x0010 
0BD3    7C A7                     JL          L$112 
0BD5                          L$113:
0BD5    89 EC                     MOV         SP,BP 
0BD7    5D                        POP         BP 
0BD8    5F                        POP         DI 
0BD9    5E                        POP         SI 
0BDA    C2 08 00                  RET         0x0008 

Routine Size: 438 bytes,    Routine Base: Surf2bpp_TEXT + 0A27

0BDD                          void far DrawSurface_2BPP::VerticalScrollBar( DrawContext far &, int, int, int, int, int ):
0BDD    56                        PUSH        SI 
0BDE    57                        PUSH        DI 
0BDF    55                        PUSH        BP 
0BE0    89 E5                     MOV         BP,SP 
0BE2    83 EC 08                  SUB         SP,0x0008 
0BE5    50                        PUSH        AX 
0BE6    52                        PUSH        DX 
0BE7    53                        PUSH        BX 
0BE8    89 CF                     MOV         DI,CX 
0BEA    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0BED    8B 76 12                  MOV         SI,word ptr 0x12[BP] 
0BF0    83 7E 0E 00               CMP         word ptr 0xe[BP],0x0000 
0BF4    7F 03                     JG          L$115 
0BF6                          L$114:
0BF6    E9 40 F7                  JMP         L$30 
0BF9                          L$115:
0BF9    83 FE 01                  CMP         SI,0x0001 
0BFC    7D 03                     JGE         L$116 
0BFE    BE 01 00                  MOV         SI,0x0001 
0C01                          L$116:
0C01    3B 76 0E                  CMP         SI,word ptr 0xe[BP] 
0C04    7E 03                     JLE         L$117 
0C06    8B 76 0E                  MOV         SI,word ptr 0xe[BP] 
0C09                          L$117:
0C09    85 C0                     TEST        AX,AX 
0C0B    7D 02                     JGE         L$118 
0C0D    31 C0                     XOR         AX,AX 
0C0F                          L$118:
0C0F    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
0C12    29 F2                     SUB         DX,SI 
0C14    39 D0                     CMP         AX,DX 
0C16    7E 02                     JLE         L$119 
0C18    89 D0                     MOV         AX,DX 
0C1A                          L$119:
0C1A    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0C1D    89 C2                     MOV         DX,AX 
0C1F    01 F2                     ADD         DX,SI 
0C21    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0C24    8D 54 F9                  LEA         DX,-0x7[SI] 
0C27    D1 FA                     SAR         DX,0x01 
0C29    01 D0                     ADD         AX,DX 
0C2B    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0C2E    05 07 00                  ADD         AX,0x0007 
0C31    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0C34    31 F6                     XOR         SI,SI 
0C36    EB 1A                     JMP         L$121 
0C38                          L$120:
0C38    50                        PUSH        AX 
0C39    52                        PUSH        DX 
0C3A    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0C3D    01 F0                     ADD         AX,SI 
0C3F    50                        PUSH        AX 
0C40    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0C43    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
0C46    89 F9                     MOV         CX,DI 
0C48    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0C4B    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
0C4E    E8 00 00                  CALL        void far DrawCgaScrollPattern( DrawSurface_2BPP far *, DrawContext far &, int, int, char unsigned const far * ) 
0C51    46                        INC         SI 
0C52                          L$121:
0C52    3B 76 0E                  CMP         SI,word ptr 0xe[BP] 
0C55    7D 9F                     JGE         L$114 
0C57    BA 00 00                  MOV         DX,offset char unsigned const far DrawSurface_2BPP::void far VerticalScrollBar( DrawContext far &, int, int, int, int, int )::.0::inner[] 
0C5A    8C D0                     MOV         AX,SS 
0C5C    3B 76 FC                  CMP         SI,word ptr -0x4[BP] 
0C5F    74 08                     JE          L$122 
0C61    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0C64    4B                        DEC         BX 
0C65    39 DE                     CMP         SI,BX 
0C67    75 07                     JNE         L$124 
0C69                          L$122:
0C69    BA 00 00                  MOV         DX,offset char unsigned const far DrawSurface_2BPP::void far VerticalScrollBar( DrawContext far &, int, int, int, int, int )::.0::widgetEdge[] 
0C6C                          L$123:
0C6C    8C D0                     MOV         AX,SS 
0C6E    EB C8                     JMP         L$120 
0C70                          L$124:
0C70    3B 76 FC                  CMP         SI,word ptr -0x4[BP] 
0C73    7E C3                     JLE         L$120 
0C75    39 DE                     CMP         SI,BX 
0C77    7D BF                     JGE         L$120 
0C79    3B 76 FE                  CMP         SI,word ptr -0x2[BP] 
0C7C    7C 13                     JL          L$125 
0C7E    3B 76 FA                  CMP         SI,word ptr -0x6[BP] 
0C81    7D 0E                     JGE         L$125 
0C83    89 F0                     MOV         AX,SI 
0C85    2B 46 FE                  SUB         AX,word ptr -0x2[BP] 
0C88    A8 01                     TEST        AL,0x01 
0C8A    74 05                     JE          L$125 
0C8C    BA 00 00                  MOV         DX,offset char unsigned const far DrawSurface_2BPP::void far VerticalScrollBar( DrawContext far &, int, int, int, int, int )::.0::grab[] 
0C8F    EB DB                     JMP         L$123 
0C91                          L$125:
0C91    BA 00 00                  MOV         DX,offset char unsigned const far DrawSurface_2BPP::void far VerticalScrollBar( DrawContext far &, int, int, int, int, int )::.0::widgetInner[] 
0C94    EB D6                     JMP         L$123 

Routine Size: 185 bytes,    Routine Base: Surf2bpp_TEXT + 0BDD

0C96                          void far DrawSurface_2BPP::Clear():
0C96    53                        PUSH        BX 
0C97    51                        PUSH        CX 
0C98    56                        PUSH        SI 
0C99    57                        PUSH        DI 
0C9A    55                        PUSH        BP 
0C9B    89 E5                     MOV         BP,SP 
0C9D    50                        PUSH        AX 
0C9E    50                        PUSH        AX 
0C9F    89 C6                     MOV         SI,AX 
0CA1    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0CA4    8E DA                     MOV         DS,DX 
0CA6    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
0CA9    D1 F8                     SAR         AX,0x01 
0CAB    D1 F8                     SAR         AX,0x01 
0CAD    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0CB0    31 FF                     XOR         DI,DI 
0CB2    EB 1B                     JMP         L$127 
0CB4                          L$126:
0CB4    89 FA                     MOV         DX,DI 
0CB6    D1 E2                     SHL         DX,0x01 
0CB8    D1 E2                     SHL         DX,0x01 
0CBA    C5 1C                     LDS         BX,dword ptr [SI] 
0CBC    01 D3                     ADD         BX,DX 
0CBE    8B 07                     MOV         AX,word ptr [BX] 
0CC0    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0CC3    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0CC6    BB FF 00                  MOV         BX,0x00ff 
0CC9    9A 00 00 00 00            CALL        memset_ 
0CCE    47                        INC         DI 
0CCF                          L$127:
0CCF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0CD2    3B 7C 06                  CMP         DI,word ptr 0x6[SI] 
0CD5    7C DD                     JL          L$126 
0CD7                          L$128:
0CD7    89 EC                     MOV         SP,BP 
0CD9    5D                        POP         BP 
0CDA    5F                        POP         DI 
0CDB    5E                        POP         SI 
0CDC    59                        POP         CX 
0CDD    5B                        POP         BX 
0CDE    CB                        RETF        

Routine Size: 73 bytes,    Routine Base: Surf2bpp_TEXT + 0C96

0CDF                          void far DrawSurface_2BPP::ScrollScreen( int, int, int, int ):
0CDF    56                        PUSH        SI 
0CE0    57                        PUSH        DI 
0CE1    55                        PUSH        BP 
0CE2    89 E5                     MOV         BP,SP 
0CE4    83 EC 0A                  SUB         SP,0x000a 
0CE7    89 C6                     MOV         SI,AX 
0CE9    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0CEC    89 5E FC                  MOV         word ptr -0x4[BP],BX 
0CEF    89 CF                     MOV         DI,CX 
0CF1    D1 7E 0A                  SAR         word ptr 0xa[BP],0x01 
0CF4    D1 7E 0A                  SAR         word ptr 0xa[BP],0x01 
0CF7    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
0CFB    7E 5F                     JLE         L$133 
0CFD    83 7E 0C 00               CMP         word ptr 0xc[BP],0x0000 
0D01    74 59                     JE          L$133 
0D03    8E DA                     MOV         DS,DX 
0D05    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
0D08    D1 F8                     SAR         AX,0x01 
0D0A    D1 F8                     SAR         AX,0x01 
0D0C    3B 46 0A                  CMP         AX,word ptr 0xa[BP] 
0D0F    7D 03                     JGE         L$129 
0D11    89 46 0A                  MOV         word ptr 0xa[BP],AX 
0D14                          L$129:
0D14    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
0D18    7D 05                     JGE         L$130 
0D1A    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
0D1F                          L$130:
0D1F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D22    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0D25    39 C7                     CMP         DI,AX 
0D27    7E 02                     JLE         L$131 
0D29    89 C7                     MOV         DI,AX 
0D2B                          L$131:
0D2B    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0D2E    39 C7                     CMP         DI,AX 
0D30    7E 69                     JLE         L$136 
0D32    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0D35    01 FA                     ADD         DX,DI 
0D37    03 46 0C                  ADD         AX,word ptr 0xc[BP] 
0D3A    83 7E 0C 00               CMP         word ptr 0xc[BP],0x0000 
0D3E    7E 5D                     JLE         L$137 
0D40    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D43    3B 44 06                  CMP         AX,word ptr 0x6[SI] 
0D46    7D 53                     JGE         L$136 
0D48    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0D4B    39 C2                     CMP         DX,AX 
0D4D    7E 05                     JLE         L$132 
0D4F    89 C7                     MOV         DI,AX 
0D51    2B 7E 0C                  SUB         DI,word ptr 0xc[BP] 
0D54                          L$132:
0D54    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0D57    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0D5A    EB 38                     JMP         L$135 
0D5C                          L$133:
0D5C    EB 3D                     JMP         L$136 
0D5E                          L$134:
0D5E    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0D61    03 46 0C                  ADD         AX,word ptr 0xc[BP] 
0D64    D1 E0                     SHL         AX,0x01 
0D66    D1 E0                     SHL         AX,0x01 
0D68    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D6B    C5 14                     LDS         DX,dword ptr [SI] 
0D6D    89 D3                     MOV         BX,DX 
0D6F    01 C3                     ADD         BX,AX 
0D71    8B 07                     MOV         AX,word ptr [BX] 
0D73    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
0D76    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0D79    D1 E3                     SHL         BX,0x01 
0D7B    D1 E3                     SHL         BX,0x01 
0D7D    01 D3                     ADD         BX,DX 
0D7F    8B 17                     MOV         DX,word ptr [BX] 
0D81    89 56 F6                  MOV         word ptr -0xa[BP],DX 
0D84    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0D87    89 C3                     MOV         BX,AX 
0D89    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0D8C    9A 00 00 00 00            CALL        memcpy_ 
0D91    FF 46 FA                  INC         word ptr -0x6[BP] 
0D94                          L$135:
0D94    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0D97    39 C7                     CMP         DI,AX 
0D99    7F C3                     JG          L$134 
0D9B                          L$136:
0D9B    EB 53                     JMP         L$140 
0D9D                          L$137:
0D9D    7D 51                     JGE         L$140 
0D9F    85 D2                     TEST        DX,DX 
0DA1    7E 4D                     JLE         L$140 
0DA3    85 C0                     TEST        AX,AX 
0DA5    7D 43                     JGE         L$139 
0DA7    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0DAA    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0DAD    F7 5E FC                  NEG         word ptr -0x4[BP] 
0DB0    EB 38                     JMP         L$139 
0DB2                          L$138:
0DB2    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0DB5    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
0DB8    01 FB                     ADD         BX,DI 
0DBA    D1 E3                     SHL         BX,0x01 
0DBC    D1 E3                     SHL         BX,0x01 
0DBE    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0DC1    C5 04                     LDS         AX,dword ptr [SI] 
0DC3    01 C3                     ADD         BX,AX 
0DC5    8B 17                     MOV         DX,word ptr [BX] 
0DC7    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
0DCA    89 FB                     MOV         BX,DI 
0DCC    D1 E3                     SHL         BX,0x01 
0DCE    D1 E3                     SHL         BX,0x01 
0DD0    01 C3                     ADD         BX,AX 
0DD2    8B 07                     MOV         AX,word ptr [BX] 
0DD4    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0DD7    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0DDA    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0DDD    89 D3                     MOV         BX,DX 
0DDF    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0DE2    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0DE5    9A 00 00 00 00            CALL        memcpy_ 
0DEA                          L$139:
0DEA    4F                        DEC         DI 
0DEB    3B 7E FC                  CMP         DI,word ptr -0x4[BP] 
0DEE    7D C2                     JGE         L$138 
0DF0                          L$140:
0DF0    89 EC                     MOV         SP,BP 
0DF2    5D                        POP         BP 
0DF3    5F                        POP         DI 
0DF4    5E                        POP         SI 
0DF5    CA 04 00                  RETF        0x0004 
0DF8                          void far SetCgaPixel( char unsigned far *, int, char unsigned ):
0DF8    56                        PUSH        SI 
0DF9    57                        PUSH        DI 
0DFA    89 C6                     MOV         SI,AX 
0DFC    89 D7                     MOV         DI,DX 
0DFE    89 DA                     MOV         DX,BX 
0E00    88 C8                     MOV         AL,CL 
0E02    83 E3 03                  AND         BX,0x0003 
0E05    36 8A 8F 00 00            MOV         CL,byte ptr SS:char unsigned far bitmaskTable[][BX] 
0E0A    30 E4                     XOR         AH,AH 
0E0C    E8 00 00                  CALL        char unsigned far ExpandCgaColour( char unsigned ) 
0E0F    D1 FA                     SAR         DX,0x01 
0E11    D1 FA                     SAR         DX,0x01 
0E13    8E DF                     MOV         DS,DI 
0E15    89 F3                     MOV         BX,SI 
0E17    01 D3                     ADD         BX,DX 
0E19    88 CC                     MOV         AH,CL 
0E1B    F6 D4                     NOT         AH 
0E1D    22 27                     AND         AH,byte ptr [BX] 
0E1F    20 C8                     AND         AL,CL 
0E21    08 C4                     OR          AH,AL 
0E23    88 27                     MOV         byte ptr [BX],AH 
0E25    5F                        POP         DI 
0E26    5E                        POP         SI 
0E27    C3                        RET         

Routine Size: 329 bytes,    Routine Base: Surf2bpp_TEXT + 0CDF

0E28                          void far DrawSurface_2BPP::DrawCursor( MouseCursorData far *, int, int ):
0E28    56                        PUSH        SI 
0E29    57                        PUSH        DI 
0E2A    55                        PUSH        BP 
0E2B    89 E5                     MOV         BP,SP 
0E2D    83 EC 18                  SUB         SP,0x0018 
0E30    89 C6                     MOV         SI,AX 
0E32    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0E35    89 DF                     MOV         DI,BX 
0E37    89 4E FA                  MOV         word ptr -0x6[BP],CX 
0E3A    85 C9                     TEST        CX,CX 
0E3C    75 04                     JNE         L$141 
0E3E    85 DB                     TEST        BX,BX 
0E40    74 AE                     JE          L$140 
0E42                          L$141:
0E42    8E DA                     MOV         DS,DX 
0E44    C5 5C 0A                  LDS         BX,dword ptr 0xa[SI] 
0E47    FF 5F 28                  CALL        dword ptr 0x28[BX] 
0E4A    8E D9                     MOV         DS,CX 
0E4C    8B 45 40                  MOV         AX,word ptr 0x40[DI] 
0E4F    29 46 0A                  SUB         word ptr 0xa[BP],AX 
0E52    8B 45 42                  MOV         AX,word ptr 0x42[DI] 
0E55    29 46 0C                  SUB         word ptr 0xc[BP],AX 
0E58    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E5B    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
0E5E    D1 F8                     SAR         AX,0x01 
0E60    D1 F8                     SAR         AX,0x01 
0E62    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
0E65    D1 FA                     SAR         DX,0x01 
0E67    D1 FA                     SAR         DX,0x01 
0E69    89 54 5E                  MOV         word ptr 0x5e[SI],DX 
0E6C    85 D2                     TEST        DX,DX 
0E6E    7D 05                     JGE         L$142 
0E70    C7 44 5E 00 00            MOV         word ptr 0x5e[SI],0x0000 
0E75                          L$142:
0E75    2D 05 00                  SUB         AX,0x0005 
0E78    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E7B    3B 44 5E                  CMP         AX,word ptr 0x5e[SI] 
0E7E    7D 03                     JGE         L$143 
0E80    89 44 5E                  MOV         word ptr 0x5e[SI],AX 
0E83                          L$143:
0E83    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0E86    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E89    89 44 60                  MOV         word ptr 0x60[SI],AX 
0E8C    85 C0                     TEST        AX,AX 
0E8E    7D 05                     JGE         L$144 
0E90    C7 44 60 00 00            MOV         word ptr 0x60[SI],0x0000 
0E95                          L$144:
0E95    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E98    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0E9B    2D 10 00                  SUB         AX,0x0010 
0E9E    3B 44 60                  CMP         AX,word ptr 0x60[SI] 
0EA1    7D 03                     JGE         L$145 
0EA3    89 44 60                  MOV         word ptr 0x60[SI],AX 
0EA6                          L$145:
0EA6    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0EA9    89 46 EC                  MOV         word ptr -0x14[BP],AX 
0EAC    8D 44 0E                  LEA         AX,0xe[SI] 
0EAF    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0EB2    C7 46 F4 00 00            MOV         word ptr -0xc[BP],0x0000 
0EB7                          L$146:
0EB7    B8 05 00                  MOV         AX,0x0005 
0EBA    50                        PUSH        AX 
0EBB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0EBE    8B 44 60                  MOV         AX,word ptr 0x60[SI] 
0EC1    03 46 F4                  ADD         AX,word ptr -0xc[BP] 
0EC4    D1 E0                     SHL         AX,0x01 
0EC6    D1 E0                     SHL         AX,0x01 
0EC8    C5 1C                     LDS         BX,dword ptr [SI] 
0ECA    01 C3                     ADD         BX,AX 
0ECC    8B 07                     MOV         AX,word ptr [BX] 
0ECE    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
0ED1    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0ED4    8B 5C 5E                  MOV         BX,word ptr 0x5e[SI] 
0ED7    01 C3                     ADD         BX,AX 
0ED9    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
0EDC    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
0EDF    9A 00 00 00 00            CALL        memcpy_ 
0EE4    83 46 F0 05               ADD         word ptr -0x10[BP],0x0005 
0EE8    FF 46 F4                  INC         word ptr -0xc[BP] 
0EEB    83 7E F4 10               CMP         word ptr -0xc[BP],0x0010 
0EEF    7C C6                     JL          L$146 
0EF1    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
0EF6    EB 0C                     JMP         L$148 
0EF8                          L$147:
0EF8    FF 46 FC                  INC         word ptr -0x4[BP] 
0EFB    83 7E FC 10               CMP         word ptr -0x4[BP],0x0010 
0EFF    7C 03                     JL          L$148 
0F01    E9 EC FE                  JMP         L$140 
0F04                          L$148:
0F04    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0F07    03 46 FC                  ADD         AX,word ptr -0x4[BP] 
0F0A    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0F0D    85 C0                     TEST        AX,AX 
0F0F    7C E7                     JL          L$147 
0F11    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0F14    3B 44 06                  CMP         AX,word ptr 0x6[SI] 
0F17    7D DF                     JGE         L$147 
0F19    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0F1C    D1 E3                     SHL         BX,0x01 
0F1E    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0F21    01 FB                     ADD         BX,DI 
0F23    8B 07                     MOV         AX,word ptr [BX] 
0F25    89 46 EA                  MOV         word ptr -0x16[BP],AX 
0F28    8B 47 20                  MOV         AX,word ptr 0x20[BX] 
0F2B    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0F2E    B8 00 80                  MOV         AX,0x8000 
0F31    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0F34    30 E4                     XOR         AH,AH 
0F36    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0F39    EB 31                     JMP         L$152 
0F3B                          L$149:
0F3B    31 C9                     XOR         CX,CX 
0F3D                          L$150:
0F3D    30 ED                     XOR         CH,CH 
0F3F    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
0F42    D1 E3                     SHL         BX,0x01 
0F44    D1 E3                     SHL         BX,0x01 
0F46    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0F49    8B 14                     MOV         DX,word ptr [SI] 
0F4B    8E 5C 02                  MOV         DS,word ptr 0x2[SI] 
0F4E    01 D3                     ADD         BX,DX 
0F50    8B 17                     MOV         DX,word ptr [BX] 
0F52    89 56 E8                  MOV         word ptr -0x18[BP],DX 
0F55    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0F58    89 C3                     MOV         BX,AX 
0F5A    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
0F5D    E8 00 00                  CALL        void far SetCgaPixel( char unsigned far *, int, char unsigned ) 
0F60                          L$151:
0F60    D1 6E F6                  SHR         word ptr -0xa[BP],0x01 
0F63    FF 46 F8                  INC         word ptr -0x8[BP] 
0F66    83 7E F8 10               CMP         word ptr -0x8[BP],0x0010 
0F6A    7D 8C                     JGE         L$147 
0F6C                          L$152:
0F6C    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0F6F    03 46 F8                  ADD         AX,word ptr -0x8[BP] 
0F72    85 C0                     TEST        AX,AX 
0F74    7C EA                     JL          L$151 
0F76    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0F79    3B 44 04                  CMP         AX,word ptr 0x4[SI] 
0F7C    7D E2                     JGE         L$151 
0F7E    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
0F81    85 56 F6                  TEST        word ptr -0xa[BP],DX 
0F84    75 DA                     JNE         L$151 
0F86    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
0F89    85 56 F6                  TEST        word ptr -0xa[BP],DX 
0F8C    74 AD                     JE          L$149 
0F8E    B9 03 00                  MOV         CX,0x0003 
0F91    EB AA                     JMP         L$150 

Routine Size: 363 bytes,    Routine Base: Surf2bpp_TEXT + 0E28

0F93                          void far DrawSurface_2BPP::HideCursor():
0F93    53                        PUSH        BX 
0F94    51                        PUSH        CX 
0F95    56                        PUSH        SI 
0F96    57                        PUSH        DI 
0F97    55                        PUSH        BP 
0F98    89 E5                     MOV         BP,SP 
0F9A    83 EC 06                  SUB         SP,0x0006 
0F9D    89 C6                     MOV         SI,AX 
0F9F    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0FA2    8E DA                     MOV         DS,DX 
0FA4    83 7C 5E 00               CMP         word ptr 0x5e[SI],0x0000 
0FA8    7D 03                     JGE         L$154 
0FAA                          L$153:
0FAA    E9 2A FD                  JMP         L$128 
0FAD                          L$154:
0FAD    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0FB0    05 0E 00                  ADD         AX,0x000e 
0FB3    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0FB6    31 FF                     XOR         DI,DI 
0FB8                          L$155:
0FB8    B8 05 00                  MOV         AX,0x0005 
0FBB    50                        PUSH        AX 
0FBC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0FBF    8B 44 60                  MOV         AX,word ptr 0x60[SI] 
0FC2    01 F8                     ADD         AX,DI 
0FC4    D1 E0                     SHL         AX,0x01 
0FC6    D1 E0                     SHL         AX,0x01 
0FC8    C5 1C                     LDS         BX,dword ptr [SI] 
0FCA    01 C3                     ADD         BX,AX 
0FCC    8B 07                     MOV         AX,word ptr [BX] 
0FCE    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0FD1    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0FD4    03 44 5E                  ADD         AX,word ptr 0x5e[SI] 
0FD7    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0FDA    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0FDD    9A 00 00 00 00            CALL        memcpy_ 
0FE2    83 46 FA 05               ADD         word ptr -0x6[BP],0x0005 
0FE6    47                        INC         DI 
0FE7    83 FF 10                  CMP         DI,0x0010 
0FEA    7C CC                     JL          L$155 
0FEC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0FEF    C7 44 5E FF FF            MOV         word ptr 0x5e[SI],0xffff 
0FF4    EB B4                     JMP         L$153 

Routine Size: 99 bytes,    Routine Base: Surf2bpp_TEXT + 0F93

No disassembly errors

List of external references

SYMBOL
-------
bool far cgaPackTablesBuilt
			001F 007C 
char unsigned const far DrawSurface_2BPP::void far VerticalScrollBar( DrawContext far &, int, int, int, int, int )::.0::grab[]
			0C8D 
char unsigned const far DrawSurface_2BPP::void far VerticalScrollBar( DrawContext far &, int, int, int, int, int )::.0::inner[]
			0C58 
char unsigned const far DrawSurface_2BPP::void far VerticalScrollBar( DrawContext far &, int, int, int, int, int )::.0::widgetEdge[]
			0C6A 
char unsigned const far DrawSurface_2BPP::void far VerticalScrollBar( DrawContext far &, int, int, int, int, int )::.0::widgetInner[]
			0C92 
char unsigned far bitmaskTable[]
			0142 01E9 02D6 0720 0A17 0AC7 0E08 
char unsigned far cgaExpandedPixel[]
			0071 082A 084A 0864 087D 
char unsigned far cgaPackLeft[]
			004E 0773 07FE 
char unsigned far cgaPackRight[]
			005C 077B 0805 
char unsigned far ExpandCgaColour( char unsigned )
			011A 01DD 02A5 03B2 0E0D 
char unsigned far PackCgaColour( char unsigned )
			0034 003D 006C 08CC 
memcpy_			0B71 0D8D 0DE6 0EE0 0FDE 
memset_			0CCA 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			06A3 06DE 098D 09CB 
void far * far operator new []( int unsigned )
			00AD 
void far BuildCgaPackTables()
			00C2 
void far DrawCgaScrollPattern( DrawSurface_2BPP far *, DrawContext far &, int, int, char unsigned const far * )
			0C4F 
void far SetCgaPixel( char unsigned far *, int, char unsigned )
			054F 0F5E 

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
0000                          L$156:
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
0000                          L$157:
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
0000                          L$158:
0000                          void far DrawSurface::HideCursor():
0000    CB                        RETF        

Routine Size: 1 bytes,    Routine Base: W?HideCursor$:DrawSurface$f()v + 0000

No disassembly errors

List of external references

SYMBOL
-------

Segment: Surf2bpp_DATA2 BYTE USE16 00000070 bytes
0000                          L$159:
0000    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 72 61 77 5C 53 ..\..\src\Draw\S
0010    75 72 66 32 62 70 70 2E 63 70 70 00             urf2bpp.cpp.
001C                          L$160:
001C    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 72 61 77 5C 53 ..\..\src\Draw\S
002C    75 72 66 32 62 70 70 2E 63 70 70 00             urf2bpp.cpp.
0038                          L$161:
0038    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 72 61 77 5C 53 ..\..\src\Draw\S
0048    75 72 66 32 62 70 70 2E 63 70 70 00             urf2bpp.cpp.
0054                          L$162:
0054    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 72 61 77 5C 53 ..\..\src\Draw\S
0064    75 72 66 32 62 70 70 2E 63 70 70 00             urf2bpp.cpp.

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Surf2bpp_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004                          L$163:
0004    00 00 00 00                                     DD	void far DrawSurface::Clear()
0008    00 00 00 00                                     DD	void far DrawSurface::HLine( DrawContext far &, int, int, int, char unsigned )
000C    00 00 00 00                                     DD	void far DrawSurface::VLine( DrawContext far &, int, int, int, char unsigned )
0010    00 00 00 00                                     DD	void far DrawSurface::FillRect( DrawContext far &, int, int, int, int, char unsigned )
0014    00 00 00 00                                     DD	void far DrawSurface::InvertRect( DrawContext far &, int, int, int, int )
0018    00 00 00 00                                     DD	void far DrawSurface::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type )
001C    00 00 00 00                                     DD	void far DrawSurface::BlitImage( DrawContext far &, Image far *, int, int )
0020    00 00 00 00                                     DD	void far DrawSurface::VerticalScrollBar( DrawContext far &, int, int, int, int, int )
0024    00 00 00 00                                     DD	L$156
0028    00 00 00 00                                     DD	L$157
002C    00 00 00 00                                     DD	L$158

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Surf2bpp_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004                          L$164:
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
			Surf2bpp_TEXT		00000C96
void far DrawSurface_2BPP::DrawCursor( MouseCursorData far *, int, int )
			Surf2bpp_TEXT		00000E28
void far DrawSurface_2BPP::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type )
			Surf2bpp_TEXT		00000341
void far DrawSurface_2BPP::FillRect( DrawContext far &, int, int, int, int, char unsigned )
			Surf2bpp_TEXT		00000229
void far DrawSurface_2BPP::HideCursor()
			Surf2bpp_TEXT		00000F93
void far DrawSurface_2BPP::HLine( DrawContext far &, int, int, int, char unsigned )
			Surf2bpp_TEXT		000000CB
void far DrawSurface_2BPP::InvertRect( DrawContext far &, int, int, int, int )
			Surf2bpp_TEXT		00000A27
void far DrawSurface_2BPP::ScrollScreen( int, int, int, int )
			Surf2bpp_TEXT		00000CDF
void far DrawSurface_2BPP::VerticalScrollBar( DrawContext far &, int, int, int, int, int )
			Surf2bpp_TEXT		00000BDD
void far DrawSurface_2BPP::VLine( DrawContext far &, int, int, int, char unsigned )
			Surf2bpp_TEXT		0000018A
