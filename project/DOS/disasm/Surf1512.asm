Module: F:\DOS\MICROWEB\dev\src\DOS\Surf1512.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Surf1512_TEXT BYTE USE16 00001432 bytes
0000                          far DrawSurface_4BPP_PC1512::DrawSurface_4BPP_PC1512( int, int ):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    89 C6                     MOV         SI,AX 
0004    89 D7                     MOV         DI,DX 
0006    8E DA                     MOV         DS,DX 
0008    89 5C 04                  MOV         word ptr 0x4[SI],BX 
000B    89 4C 06                  MOV         word ptr 0x6[SI],CX 
000E    C7 44 0A 04 00            MOV         word ptr 0xa[SI],offset void (far * const far __vftbl[])()+0x4 
0013    C7 44 0C 00 00            MOV         word ptr 0xc[SI],seg void (far * const far __vftbl[])() 
0018    C7 44 0A 04 00            MOV         word ptr 0xa[SI],offset void (far * const far __vftbl[])()+0x4 
001D    C7 44 0C 00 00            MOV         word ptr 0xc[SI],seg void (far * const far __vftbl[])() 
0022    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0025    D1 E0                     SHL         AX,0x01 
0027    D1 E0                     SHL         AX,0x01 
0029    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
002E    8E DF                     MOV         DS,DI 
0030    89 04                     MOV         word ptr [SI],AX 
0032    89 54 02                  MOV         word ptr 0x2[SI],DX 
0035    C6 44 08 04               MOV         byte ptr 0x8[SI],0x04 
0039    C7 84 CE 00 FF FF         MOV         word ptr 0xce[SI],0xffff 
003F    89 F0                     MOV         AX,SI 
0041    89 FA                     MOV         DX,DI 
0043    5F                        POP         DI 
0044    5E                        POP         SI 
0045    CB                        RETF        

Routine Size: 70 bytes,    Routine Base: Surf1512_TEXT + 0000

0046                          void far DrawSurface_4BPP_PC1512::HLine( DrawContext far &, int, int, int, char unsigned ):
0046    56                        PUSH        SI 
0047    57                        PUSH        DI 
0048    55                        PUSH        BP 
0049    89 E5                     MOV         BP,SP 
004B    83 EC 08                  SUB         SP,0x0008 
004E    89 C6                     MOV         SI,AX 
0050    8E C2                     MOV         ES,DX 
0052    8E D9                     MOV         DS,CX 
0054    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0057    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
005A    01 46 0A                  ADD         word ptr 0xa[BP],AX 
005D    03 57 0E                  ADD         DX,word ptr 0xe[BX] 
0060    3B 57 06                  CMP         DX,word ptr 0x6[BX] 
0063    7C 59                     JL          L$3 
0065    3B 57 0A                  CMP         DX,word ptr 0xa[BX] 
0068    7D 54                     JGE         L$3 
006A    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
006D    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
0070    7D 0F                     JGE         L$1 
0072    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0075    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
0078    29 46 0E                  SUB         word ptr 0xe[BP],AX 
007B    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
007E    89 46 0A                  MOV         word ptr 0xa[BP],AX 
0081                          L$1:
0081    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0084    03 46 0E                  ADD         AX,word ptr 0xe[BP] 
0087    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
008A    7C 09                     JL          L$2 
008C    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
008F    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
0092    89 46 0E                  MOV         word ptr 0xe[BP],AX 
0095                          L$2:
0095    83 7E 0E 00               CMP         word ptr 0xe[BP],0x0000 
0099    7E 23                     JLE         L$3 
009B    89 D3                     MOV         BX,DX 
009D    D1 E3                     SHL         BX,0x01 
009F    D1 E3                     SHL         BX,0x01 
00A1    26 C5 04                  LDS         AX,dword ptr ES:[SI] 
00A4    01 C3                     ADD         BX,AX 
00A6    8B 37                     MOV         SI,word ptr [BX] 
00A8    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
00AB    89 46 FC                  MOV         word ptr -0x4[BP],AX 
00AE    B1 03                     MOV         CL,0x03 
00B0    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
00B3    D3 F8                     SAR         AX,CL 
00B5    01 C6                     ADD         SI,AX 
00B7    C7 46 FE 00 00            MOV         word ptr -0x2[BP],0x0000 
00BC    EB 0C                     JMP         L$5 
00BE                          L$3:
00BE    E9 AC 00                  JMP         L$14 
00C1                          L$4:
00C1    FF 46 FE                  INC         word ptr -0x2[BP] 
00C4    83 7E FE 04               CMP         word ptr -0x2[BP],0x0004 
00C8    7D F4                     JGE         L$3 
00CA                          L$5:
00CA    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
00CD    BA DE 03                  MOV         DX,0x03de 
00D0    EE                        OUT         DX,AL 
00D1    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
00D4    36 8A 8F 00 00            MOV         CL,byte ptr SS:char unsigned far planeBits[][BX] 
00D9    88 C8                     MOV         AL,CL 
00DB    BA DD 03                  MOV         DX,0x03dd 
00DE    EE                        OUT         DX,AL 
00DF    89 F3                     MOV         BX,SI 
00E1    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
00E4    8A 14                     MOV         DL,byte ptr [SI] 
00E6    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
00E9    8A 76 10                  MOV         DH,byte ptr 0x10[BP] 
00EC    88 76 F8                  MOV         byte ptr -0x8[BP],DH 
00EF    C6 46 F9 00               MOV         byte ptr -0x7[BP],0x00 
00F3    88 4E FA                  MOV         byte ptr -0x6[BP],CL 
00F6    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
00FA    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
00FD    80 E1 07                  AND         CL,0x07 
0100    BF 80 00                  MOV         DI,0x0080 
0103    D3 FF                     SAR         DI,CL 
0105    89 F9                     MOV         CX,DI 
0107    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
010A    85 7E FA                  TEST        word ptr -0x6[BP],DI 
010D    74 2B                     JE          L$10 
010F    88 CE                     MOV         DH,CL 
0111                          L$6:
0111    48                        DEC         AX 
0112    3D FF FF                  CMP         AX,0xffff 
0115    74 1F                     JE          L$9 
0117    08 F2                     OR          DL,DH 
0119    D0 EE                     SHR         DH,0x01 
011B    84 F6                     TEST        DH,DH 
011D    75 F2                     JNE         L$6 
011F    88 17                     MOV         byte ptr [BX],DL 
0121    43                        INC         BX 
0122                          L$7:
0122    3D 08 00                  CMP         AX,0x0008 
0125    7E 09                     JLE         L$8 
0127    C6 07 FF                  MOV         byte ptr [BX],0xff 
012A    43                        INC         BX 
012B    2D 08 00                  SUB         AX,0x0008 
012E    EB F2                     JMP         L$7 
0130                          L$8:
0130    B6 80                     MOV         DH,0x80 
0132    8A 17                     MOV         DL,byte ptr [BX] 
0134    EB DB                     JMP         L$6 
0136                          L$9:
0136    88 17                     MOV         byte ptr [BX],DL 
0138    EB 87                     JMP         L$4 
013A                          L$10:
013A    F7 D1                     NOT         CX 
013C    88 CE                     MOV         DH,CL 
013E                          L$11:
013E    48                        DEC         AX 
013F    3D FF FF                  CMP         AX,0xffff 
0142    74 F2                     JE          L$9 
0144    20 F2                     AND         DL,DH 
0146    88 F1                     MOV         CL,DH 
0148    30 ED                     XOR         CH,CH 
014A    D1 F9                     SAR         CX,0x01 
014C    80 C9 80                  OR          CL,0x80 
014F    88 CE                     MOV         DH,CL 
0151    80 F9 FF                  CMP         CL,0xff 
0154    75 E8                     JNE         L$11 
0156    88 17                     MOV         byte ptr [BX],DL 
0158    43                        INC         BX 
0159                          L$12:
0159    3D 08 00                  CMP         AX,0x0008 
015C    7E 09                     JLE         L$13 
015E    C6 07 00                  MOV         byte ptr [BX],0x00 
0161    43                        INC         BX 
0162    2D 08 00                  SUB         AX,0x0008 
0165    EB F2                     JMP         L$12 
0167                          L$13:
0167    B6 7F                     MOV         DH,0x7f 
0169    8A 17                     MOV         DL,byte ptr [BX] 
016B    EB D1                     JMP         L$11 
016D                          L$14:
016D    89 EC                     MOV         SP,BP 
016F    5D                        POP         BP 
0170    5F                        POP         DI 
0171    5E                        POP         SI 
0172    CA 08 00                  RETF        0x0008 

Routine Size: 303 bytes,    Routine Base: Surf1512_TEXT + 0046

0175                          void far DrawSurface_4BPP_PC1512::VLine( DrawContext far &, int, int, int, char unsigned ):
0175    56                        PUSH        SI 
0176    57                        PUSH        DI 
0177    55                        PUSH        BP 
0178    89 E5                     MOV         BP,SP 
017A    83 EC 0A                  SUB         SP,0x000a 
017D    89 C6                     MOV         SI,AX 
017F    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0182    8E D9                     MOV         DS,CX 
0184    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0187    03 47 0C                  ADD         AX,word ptr 0xc[BX] 
018A    8B 57 0E                  MOV         DX,word ptr 0xe[BX] 
018D    01 56 0C                  ADD         word ptr 0xc[BP],DX 
0190    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
0193    7D D8                     JGE         L$14 
0195    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
0198    7C D3                     JL          L$14 
019A    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
019D    3B 57 06                  CMP         DX,word ptr 0x6[BX] 
01A0    7D 0F                     JGE         L$15 
01A2    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
01A5    2B 56 0C                  SUB         DX,word ptr 0xc[BP] 
01A8    29 56 0E                  SUB         word ptr 0xe[BP],DX 
01AB    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
01AE    89 56 0C                  MOV         word ptr 0xc[BP],DX 
01B1                          L$15:
01B1    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
01B4    3B 57 0A                  CMP         DX,word ptr 0xa[BX] 
01B7    7D B4                     JGE         L$14 
01B9    03 56 0E                  ADD         DX,word ptr 0xe[BP] 
01BC    3B 57 0A                  CMP         DX,word ptr 0xa[BX] 
01BF    7E 09                     JLE         L$16 
01C1    8B 57 0A                  MOV         DX,word ptr 0xa[BX] 
01C4    2B 56 0C                  SUB         DX,word ptr 0xc[BP] 
01C7    89 56 0E                  MOV         word ptr 0xe[BP],DX 
01CA                          L$16:
01CA    83 7E 0E 00               CMP         word ptr 0xe[BP],0x0000 
01CE    7E 9D                     JLE         L$14 
01D0    89 C1                     MOV         CX,AX 
01D2    80 E1 07                  AND         CL,0x07 
01D5    BA 80 00                  MOV         DX,0x0080 
01D8    D3 FA                     SAR         DX,CL 
01DA    88 56 FC                  MOV         byte ptr -0x4[BP],DL 
01DD    B1 03                     MOV         CL,0x03 
01DF    D3 F8                     SAR         AX,CL 
01E1    89 46 F6                  MOV         word ptr -0xa[BP],AX 
01E4    31 DB                     XOR         BX,BX 
01E6    EB 09                     JMP         L$18 
01E8                          L$17:
01E8    43                        INC         BX 
01E9    83 FB 04                  CMP         BX,0x0004 
01EC    7C 03                     JL          L$18 
01EE    E9 7C FF                  JMP         L$14 
01F1                          L$18:
01F1    88 D8                     MOV         AL,BL 
01F3    BA DE 03                  MOV         DX,0x03de 
01F6    EE                        OUT         DX,AL 
01F7    36 8A 8F 00 00            MOV         CL,byte ptr SS:char unsigned far planeBits[][BX] 
01FC    88 C8                     MOV         AL,CL 
01FE    BA DD 03                  MOV         DX,0x03dd 
0201    EE                        OUT         DX,AL 
0202    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
0205    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0208    8A 6E 10                  MOV         CH,byte ptr 0x10[BP] 
020B    88 6E F8                  MOV         byte ptr -0x8[BP],CH 
020E    C6 46 F9 00               MOV         byte ptr -0x7[BP],0x00 
0212    30 ED                     XOR         CH,CH 
0214    85 4E F8                  TEST        word ptr -0x8[BP],CX 
0217    74 28                     JE          L$20 
0219                          L$19:
0219    4A                        DEC         DX 
021A    83 FA FF                  CMP         DX,0xffff 
021D    74 C9                     JE          L$17 
021F    89 C1                     MOV         CX,AX 
0221    D1 E1                     SHL         CX,0x01 
0223    D1 E1                     SHL         CX,0x01 
0225    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0228    8B 3C                     MOV         DI,word ptr [SI] 
022A    8E 5C 02                  MOV         DS,word ptr 0x2[SI] 
022D    01 CF                     ADD         DI,CX 
022F    8B 0D                     MOV         CX,word ptr [DI] 
0231    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
0234    89 CF                     MOV         DI,CX 
0236    03 7E F6                  ADD         DI,word ptr -0xa[BP] 
0239    8A 4E FC                  MOV         CL,byte ptr -0x4[BP] 
023C    08 0D                     OR          byte ptr [DI],CL 
023E    40                        INC         AX 
023F    EB D8                     JMP         L$19 
0241                          L$20:
0241    8A 4E FC                  MOV         CL,byte ptr -0x4[BP] 
0244    80 F1 FF                  XOR         CL,0xff 
0247    88 4E FE                  MOV         byte ptr -0x2[BP],CL 
024A                          L$21:
024A    4A                        DEC         DX 
024B    83 FA FF                  CMP         DX,0xffff 
024E    74 98                     JE          L$17 
0250    89 C1                     MOV         CX,AX 
0252    D1 E1                     SHL         CX,0x01 
0254    D1 E1                     SHL         CX,0x01 
0256    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0259    8B 3C                     MOV         DI,word ptr [SI] 
025B    8E 5C 02                  MOV         DS,word ptr 0x2[SI] 
025E    01 CF                     ADD         DI,CX 
0260    8B 0D                     MOV         CX,word ptr [DI] 
0262    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
0265    89 CF                     MOV         DI,CX 
0267    03 7E F6                  ADD         DI,word ptr -0xa[BP] 
026A    8A 4E FE                  MOV         CL,byte ptr -0x2[BP] 
026D    20 0D                     AND         byte ptr [DI],CL 
026F    40                        INC         AX 
0270    EB D8                     JMP         L$21 

Routine Size: 253 bytes,    Routine Base: Surf1512_TEXT + 0175

0272                          void far DrawSurface_4BPP_PC1512::FillRect( DrawContext far &, int, int, int, int, char unsigned ):
0272    56                        PUSH        SI 
0273    57                        PUSH        DI 
0274    55                        PUSH        BP 
0275    89 E5                     MOV         BP,SP 
0277    83 EC 08                  SUB         SP,0x0008 
027A    89 C6                     MOV         SI,AX 
027C    89 56 FE                  MOV         word ptr -0x2[BP],DX 
027F    8E D9                     MOV         DS,CX 
0281    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
0284    01 46 0A                  ADD         word ptr 0xa[BP],AX 
0287    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
028A    01 46 0C                  ADD         word ptr 0xc[BP],AX 
028D    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0290    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
0293    7D 0F                     JGE         L$22 
0295    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0298    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
029B    29 46 0E                  SUB         word ptr 0xe[BP],AX 
029E    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
02A1    89 46 0A                  MOV         word ptr 0xa[BP],AX 
02A4                          L$22:
02A4    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
02A7    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
02AA    7D 0F                     JGE         L$23 
02AC    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
02AF    2B 46 0C                  SUB         AX,word ptr 0xc[BP] 
02B2    29 46 10                  SUB         word ptr 0x10[BP],AX 
02B5    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
02B8    89 46 0C                  MOV         word ptr 0xc[BP],AX 
02BB                          L$23:
02BB    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
02BE    03 46 0E                  ADD         AX,word ptr 0xe[BP] 
02C1    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
02C4    7E 09                     JLE         L$24 
02C6    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
02C9    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
02CC    89 46 0E                  MOV         word ptr 0xe[BP],AX 
02CF                          L$24:
02CF    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
02D2    03 46 10                  ADD         AX,word ptr 0x10[BP] 
02D5    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
02D8    7E 09                     JLE         L$25 
02DA    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
02DD    2B 46 0C                  SUB         AX,word ptr 0xc[BP] 
02E0    89 46 10                  MOV         word ptr 0x10[BP],AX 
02E3                          L$25:
02E3    83 7E 0E 00               CMP         word ptr 0xe[BP],0x0000 
02E7    7E 16                     JLE         L$27 
02E9    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
02ED    7E 10                     JLE         L$27 
02EF                          L$26:
02EF    FF 4E 10                  DEC         word ptr 0x10[BP] 
02F2    83 7E 10 FF               CMP         word ptr 0x10[BP],0xffff 
02F6    74 07                     JE          L$27 
02F8    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
02FD    EB 0F                     JMP         L$29 
02FF                          L$27:
02FF    E9 CA 00                  JMP         L$39 
0302                          L$28:
0302    FF 46 FC                  INC         word ptr -0x4[BP] 
0305    83 7E FC 04               CMP         word ptr -0x4[BP],0x0004 
0309    7C 03                     JL          L$29 
030B    E9 B8 00                  JMP         L$38 
030E                          L$29:
030E    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
0311    BA DE 03                  MOV         DX,0x03de 
0314    EE                        OUT         DX,AL 
0315    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0318    36 8A AF 00 00            MOV         CH,byte ptr SS:char unsigned far planeBits[][BX] 
031D    88 E8                     MOV         AL,CH 
031F    BA DD 03                  MOV         DX,0x03dd 
0322    EE                        OUT         DX,AL 
0323    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
0326    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
0329    D1 E3                     SHL         BX,0x01 
032B    D1 E3                     SHL         BX,0x01 
032D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0330    C5 3C                     LDS         DI,dword ptr [SI] 
0332    01 DF                     ADD         DI,BX 
0334    C5 1D                     LDS         BX,dword ptr [DI] 
0336    B1 03                     MOV         CL,0x03 
0338    8B 56 0A                  MOV         DX,word ptr 0xa[BP] 
033B    D3 FA                     SAR         DX,CL 
033D    01 D3                     ADD         BX,DX 
033F    8A 17                     MOV         DL,byte ptr [BX] 
0341    8A 76 12                  MOV         DH,byte ptr 0x12[BP] 
0344    88 76 F8                  MOV         byte ptr -0x8[BP],DH 
0347    C6 46 F9 00               MOV         byte ptr -0x7[BP],0x00 
034B    88 6E FA                  MOV         byte ptr -0x6[BP],CH 
034E    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
0352    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
0355    80 E1 07                  AND         CL,0x07 
0358    BF 80 00                  MOV         DI,0x0080 
035B    D3 FF                     SAR         DI,CL 
035D    89 F9                     MOV         CX,DI 
035F    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
0362    85 7E FA                  TEST        word ptr -0x6[BP],DI 
0365    74 2C                     JE          L$34 
0367    88 CE                     MOV         DH,CL 
0369                          L$30:
0369    48                        DEC         AX 
036A    3D FF FF                  CMP         AX,0xffff 
036D    74 1F                     JE          L$33 
036F    08 F2                     OR          DL,DH 
0371    D0 EE                     SHR         DH,0x01 
0373    84 F6                     TEST        DH,DH 
0375    75 F2                     JNE         L$30 
0377    88 17                     MOV         byte ptr [BX],DL 
0379    43                        INC         BX 
037A                          L$31:
037A    3D 08 00                  CMP         AX,0x0008 
037D    7E 09                     JLE         L$32 
037F    C6 07 FF                  MOV         byte ptr [BX],0xff 
0382    43                        INC         BX 
0383    2D 08 00                  SUB         AX,0x0008 
0386    EB F2                     JMP         L$31 
0388                          L$32:
0388    B6 80                     MOV         DH,0x80 
038A    8A 17                     MOV         DL,byte ptr [BX] 
038C    EB DB                     JMP         L$30 
038E                          L$33:
038E    88 17                     MOV         byte ptr [BX],DL 
0390    E9 6F FF                  JMP         L$28 
0393                          L$34:
0393    F7 D1                     NOT         CX 
0395    88 CE                     MOV         DH,CL 
0397                          L$35:
0397    48                        DEC         AX 
0398    3D FF FF                  CMP         AX,0xffff 
039B    74 F1                     JE          L$33 
039D    20 F2                     AND         DL,DH 
039F    88 F1                     MOV         CL,DH 
03A1    30 ED                     XOR         CH,CH 
03A3    D1 F9                     SAR         CX,0x01 
03A5    80 C9 80                  OR          CL,0x80 
03A8    88 CE                     MOV         DH,CL 
03AA    80 F9 FF                  CMP         CL,0xff 
03AD    75 E8                     JNE         L$35 
03AF    88 17                     MOV         byte ptr [BX],DL 
03B1    43                        INC         BX 
03B2                          L$36:
03B2    3D 08 00                  CMP         AX,0x0008 
03B5    7E 09                     JLE         L$37 
03B7    C6 07 00                  MOV         byte ptr [BX],0x00 
03BA    43                        INC         BX 
03BB    2D 08 00                  SUB         AX,0x0008 
03BE    EB F2                     JMP         L$36 
03C0                          L$37:
03C0    B6 7F                     MOV         DH,0x7f 
03C2    8A 17                     MOV         DL,byte ptr [BX] 
03C4    EB D1                     JMP         L$35 
03C6                          L$38:
03C6    FF 46 0C                  INC         word ptr 0xc[BP] 
03C9    E9 23 FF                  JMP         L$26 
03CC                          L$39:
03CC    89 EC                     MOV         SP,BP 
03CE    5D                        POP         BP 
03CF    5F                        POP         DI 
03D0    5E                        POP         SI 
03D1    CA 0A 00                  RETF        0x000a 

Routine Size: 354 bytes,    Routine Base: Surf1512_TEXT + 0272

03D4                          void far DrawSurface_4BPP_PC1512::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type ):
03D4    56                        PUSH        SI 
03D5    57                        PUSH        DI 
03D6    55                        PUSH        BP 
03D7    89 E5                     MOV         BP,SP 
03D9    83 EC 30                  SUB         SP,0x0030 
03DC    89 C6                     MOV         SI,AX 
03DE    89 56 DE                  MOV         word ptr -0x22[BP],DX 
03E1    89 4E E2                  MOV         word ptr -0x1e[BP],CX 
03E4    8E D9                     MOV         DS,CX 
03E6    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
03E9    01 46 12                  ADD         word ptr 0x12[BP],AX 
03EC    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
03EF    01 46 14                  ADD         word ptr 0x14[BP],AX 
03F2    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
03F5    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
03F8    C5 7E 0A                  LDS         DI,dword ptr 0xa[BP] 
03FB    8A 85 60 04               MOV         AL,byte ptr 0x460[DI] 
03FF    88 46 F8                  MOV         byte ptr -0x8[BP],AL 
0402    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
0405    8E D9                     MOV         DS,CX 
0407    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
040A    7D 53                     JGE         L$42 
040C    8B 46 14                  MOV         AX,word ptr 0x14[BP] 
040F    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0412    7D 4B                     JGE         L$42 
0414    8A 46 F8                  MOV         AL,byte ptr -0x8[BP] 
0417    30 E4                     XOR         AH,AH 
0419    03 46 14                  ADD         AX,word ptr 0x14[BP] 
041C    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
041F    7E 09                     JLE         L$40 
0421    8A 47 0A                  MOV         AL,byte ptr 0xa[BX] 
0424    2A 46 14                  SUB         AL,byte ptr 0x14[BP] 
0427    88 46 F8                  MOV         byte ptr -0x8[BP],AL 
042A                          L$40:
042A    8A 46 F8                  MOV         AL,byte ptr -0x8[BP] 
042D    30 E4                     XOR         AH,AH 
042F    03 46 14                  ADD         AX,word ptr 0x14[BP] 
0432    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
0435    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0438    7C 25                     JL          L$42 
043A    C6 46 F4 00               MOV         byte ptr -0xc[BP],0x00 
043E    8B 46 14                  MOV         AX,word ptr 0x14[BP] 
0441    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0444    7D 0E                     JGE         L$41 
0446    8A 47 06                  MOV         AL,byte ptr 0x6[BX] 
0449    2A 46 14                  SUB         AL,byte ptr 0x14[BP] 
044C    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
044F    30 E4                     XOR         AH,AH 
0451    01 46 14                  ADD         word ptr 0x14[BP],AX 
0454                          L$41:
0454    F6 46 18 01               TEST        byte ptr 0x18[BP],0x01 
0458    74 08                     JE          L$43 
045A    B8 01 00                  MOV         AX,0x0001 
045D    EB 05                     JMP         L$44 
045F                          L$42:
045F    E9 72 03                  JMP         L$75 
0462                          L$43:
0462    31 C0                     XOR         AX,AX 
0464                          L$44:
0464    88 46 F0                  MOV         byte ptr -0x10[BP],AL 
0467                          L$45:
0467    C5 7E 0E                  LDS         DI,dword ptr 0xe[BP] 
046A    8A 05                     MOV         AL,byte ptr [DI] 
046C    84 C0                     TEST        AL,AL 
046E    75 03                     JNE         L$47 
0470                          L$46:
0470    E9 13 03                  JMP         L$74 
0473                          L$47:
0473    FF 46 0E                  INC         word ptr 0xe[BP] 
0476    3C 20                     CMP         AL,0x20 
0478    72 ED                     JB          L$45 
047A    30 E4                     XOR         AH,AH 
047C    2D 20 00                  SUB         AX,0x0020 
047F    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0482    BA 05 00                  MOV         DX,0x0005 
0485    F7 EA                     IMUL        DX 
0487    C5 7E 0A                  LDS         DI,dword ptr 0xa[BP] 
048A    01 C7                     ADD         DI,AX 
048C    8A 05                     MOV         AL,byte ptr [DI] 
048E    88 46 FA                  MOV         byte ptr -0x6[BP],AL 
0491    30 E4                     XOR         AH,AH 
0493    05 07 00                  ADD         AX,0x0007 
0496    B1 03                     MOV         CL,0x03 
0498    D3 F8                     SAR         AX,CL 
049A    88 46 EE                  MOV         byte ptr -0x12[BP],AL 
049D    8A 45 02                  MOV         AL,byte ptr 0x2[DI] 
04A0    88 46 F2                  MOV         byte ptr -0xe[BP],AL 
04A3    8A 56 F8                  MOV         DL,byte ptr -0x8[BP] 
04A6    30 F6                     XOR         DH,DH 
04A8    30 E4                     XOR         AH,AH 
04AA    4A                        DEC         DX 
04AB    39 D0                     CMP         AX,DX 
04AD    7E 08                     JLE         L$48 
04AF    8A 46 F8                  MOV         AL,byte ptr -0x8[BP] 
04B2    FE C8                     DEC         AL 
04B4    88 46 F2                  MOV         byte ptr -0xe[BP],AL 
04B7                          L$48:
04B7    80 7E FA 00               CMP         byte ptr -0x6[BP],0x00 
04BB    74 AA                     JE          L$45 
04BD    8A 46 F0                  MOV         AL,byte ptr -0x10[BP] 
04C0    00 46 FA                  ADD         byte ptr -0x6[BP],AL 
04C3    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
04C6    30 E4                     XOR         AH,AH 
04C8    03 46 12                  ADD         AX,word ptr 0x12[BP] 
04CB    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
04CE    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
04D1    7F 9D                     JG          L$46 
04D3    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
04D6    BA 05 00                  MOV         DX,0x0005 
04D9    F7 EA                     IMUL        DX 
04DB    C5 7E 0A                  LDS         DI,dword ptr 0xa[BP] 
04DE    01 C7                     ADD         DI,AX 
04E0    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
04E3    05 61 04                  ADD         AX,0x0461 
04E6    8C 5E DA                  MOV         word ptr -0x26[BP],DS 
04E9    8B 55 03                  MOV         DX,word ptr 0x3[DI] 
04EC    01 C2                     ADD         DX,AX 
04EE    89 56 E4                  MOV         word ptr -0x1c[BP],DX 
04F1    C7 46 E0 00 00            MOV         word ptr -0x20[BP],0x0000 
04F6    EB 09                     JMP         L$50 
04F8                          L$49:
04F8    FF 46 E0                  INC         word ptr -0x20[BP] 
04FB    83 7E E0 04               CMP         word ptr -0x20[BP],0x0004 
04FF    7D 3B                     JGE         L$51 
0501                          L$50:
0501    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
0504    BA 05 00                  MOV         DX,0x0005 
0507    F7 EA                     IMUL        DX 
0509    C5 7E 0A                  LDS         DI,dword ptr 0xa[BP] 
050C    01 C7                     ADD         DI,AX 
050E    8A 6D 01                  MOV         CH,byte ptr 0x1[DI] 
0511    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
0514    89 46 EA                  MOV         word ptr -0x16[BP],AX 
0517    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
051A    89 46 D4                  MOV         word ptr -0x2c[BP],AX 
051D    8B 46 14                  MOV         AX,word ptr 0x14[BP] 
0520    89 46 D8                  MOV         word ptr -0x28[BP],AX 
0523    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
0526    38 C5                     CMP         CH,AL 
0528    76 15                     JBE         L$52 
052A    88 EA                     MOV         DL,CH 
052C    30 F6                     XOR         DH,DH 
052E    30 E4                     XOR         AH,AH 
0530    29 C2                     SUB         DX,AX 
0532    8B 46 14                  MOV         AX,word ptr 0x14[BP] 
0535    01 D0                     ADD         AX,DX 
0537    89 46 D8                  MOV         word ptr -0x28[BP],AX 
053A    EB 23                     JMP         L$53 
053C                          L$51:
053C    E9 3C 02                  JMP         L$73 
053F                          L$52:
053F    73 1E                     JAE         L$53 
0541    30 E4                     XOR         AH,AH 
0543    88 EA                     MOV         DL,CH 
0545    30 F6                     XOR         DH,DH 
0547    29 D0                     SUB         AX,DX 
0549    8A 56 EE                  MOV         DL,byte ptr -0x12[BP] 
054C    F7 EA                     IMUL        DX 
054E    8B 56 DA                  MOV         DX,word ptr -0x26[BP] 
0551    89 56 D4                  MOV         word ptr -0x2c[BP],DX 
0554    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
0557    01 C2                     ADD         DX,AX 
0559    89 56 EA                  MOV         word ptr -0x16[BP],DX 
055C    8A 6E F4                  MOV         CH,byte ptr -0xc[BP] 
055F                          L$53:
055F    8B 46 D8                  MOV         AX,word ptr -0x28[BP] 
0562    D1 E0                     SHL         AX,0x01 
0564    D1 E0                     SHL         AX,0x01 
0566    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
0569    C5 3C                     LDS         DI,dword ptr [SI] 
056B    01 C7                     ADD         DI,AX 
056D    B1 03                     MOV         CL,0x03 
056F    8B 56 12                  MOV         DX,word ptr 0x12[BP] 
0572    D3 FA                     SAR         DX,CL 
0574    8B 05                     MOV         AX,word ptr [DI] 
0576    89 46 D2                  MOV         word ptr -0x2e[BP],AX 
0579    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
057C    89 46 D0                  MOV         word ptr -0x30[BP],AX 
057F    8B 46 D2                  MOV         AX,word ptr -0x2e[BP] 
0582    01 D0                     ADD         AX,DX 
0584    89 46 D6                  MOV         word ptr -0x2a[BP],AX 
0587    8A 46 E0                  MOV         AL,byte ptr -0x20[BP] 
058A    BA DE 03                  MOV         DX,0x03de 
058D    EE                        OUT         DX,AL 
058E    8B 7E E0                  MOV         DI,word ptr -0x20[BP] 
0591    36 8A 8D 00 00            MOV         CL,byte ptr SS:char unsigned far planeBits[][DI] 
0596    88 C8                     MOV         AL,CL 
0598    BA DD 03                  MOV         DX,0x03dd 
059B    EE                        OUT         DX,AL 
059C    88 CA                     MOV         DL,CL 
059E    30 F6                     XOR         DH,DH 
05A0    8A 46 16                  MOV         AL,byte ptr 0x16[BP] 
05A3    30 E4                     XOR         AH,AH 
05A5    85 C2                     TEST        DX,AX 
05A7    75 63                     JNE         L$58 
05A9    EB 2D                     JMP         L$55 
05AB                          L$54:
05AB    FF 46 D8                  INC         word ptr -0x28[BP] 
05AE    8B 56 D8                  MOV         DX,word ptr -0x28[BP] 
05B1    D1 E2                     SHL         DX,0x01 
05B3    D1 E2                     SHL         DX,0x01 
05B5    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
05B8    C5 3C                     LDS         DI,dword ptr [SI] 
05BA    01 D7                     ADD         DI,DX 
05BC    B1 03                     MOV         CL,0x03 
05BE    8B 56 12                  MOV         DX,word ptr 0x12[BP] 
05C1    D3 FA                     SAR         DX,CL 
05C3    8B 05                     MOV         AX,word ptr [DI] 
05C5    89 46 D2                  MOV         word ptr -0x2e[BP],AX 
05C8    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
05CB    89 46 D0                  MOV         word ptr -0x30[BP],AX 
05CE    8B 46 D2                  MOV         AX,word ptr -0x2e[BP] 
05D1    01 D0                     ADD         AX,DX 
05D3    89 46 D6                  MOV         word ptr -0x2a[BP],AX 
05D6    FE C5                     INC         CH 
05D8                          L$55:
05D8    3A 6E F2                  CMP         CH,byte ptr -0xe[BP] 
05DB    76 03                     JBE         L$56 
05DD    E9 18 FF                  JMP         L$49 
05E0                          L$56:
05E0    8A 46 12                  MOV         AL,byte ptr 0x12[BP] 
05E3    24 07                     AND         AL,0x07 
05E5    88 46 F6                  MOV         byte ptr -0xa[BP],AL 
05E8    F6 46 18 02               TEST        byte ptr 0x18[BP],0x02 
05EC    74 16                     JE          L$57 
05EE    C5 7E 0A                  LDS         DI,dword ptr 0xa[BP] 
05F1    8A 85 60 04               MOV         AL,byte ptr 0x460[DI] 
05F5    30 E4                     XOR         AH,AH 
05F7    89 C2                     MOV         DX,AX 
05F9    D1 FA                     SAR         DX,0x01 
05FB    88 E8                     MOV         AL,CH 
05FD    39 D0                     CMP         AX,DX 
05FF    7D 03                     JGE         L$57 
0601    FE 46 F6                  INC         byte ptr -0xa[BP] 
0604                          L$57:
0604    C6 46 EC 00               MOV         byte ptr -0x14[BP],0x00 
0608    30 E4                     XOR         AH,AH 
060A    EB 42                     JMP         L$60 
060C                          L$58:
060C    E9 B2 00                  JMP         L$65 
060F                          L$59:
060F    88 E2                     MOV         DL,AH 
0611    30 F6                     XOR         DH,DH 
0613    8E 5E D0                  MOV         DS,word ptr -0x30[BP] 
0616    8B 7E D6                  MOV         DI,word ptr -0x2a[BP] 
0619    01 D7                     ADD         DI,DX 
061B    88 46 DC                  MOV         byte ptr -0x24[BP],AL 
061E    88 76 DD                  MOV         byte ptr -0x23[BP],DH 
0621    8A 4E F6                  MOV         CL,byte ptr -0xa[BP] 
0624    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
0627    D3 FA                     SAR         DX,CL 
0629    89 56 DC                  MOV         word ptr -0x24[BP],DX 
062C    F7 56 DC                  NOT         word ptr -0x24[BP] 
062F    8A 15                     MOV         DL,byte ptr [DI] 
0631    88 56 D2                  MOV         byte ptr -0x2e[BP],DL 
0634    C6 46 D3 00               MOV         byte ptr -0x2d[BP],0x00 
0638    8B 56 D2                  MOV         DX,word ptr -0x2e[BP] 
063B    23 56 DC                  AND         DX,word ptr -0x24[BP] 
063E    88 15                     MOV         byte ptr [DI],DL 
0640    B1 08                     MOV         CL,0x08 
0642    2A 4E F6                  SUB         CL,byte ptr -0xa[BP] 
0645    D2 E0                     SHL         AL,CL 
0647    F6 D0                     NOT         AL 
0649    20 45 01                  AND         byte ptr 0x1[DI],AL 
064C    FE C4                     INC         AH 
064E                          L$60:
064E    3A 66 EE                  CMP         AH,byte ptr -0x12[BP] 
0651    72 03                     JB          L$61 
0653    E9 55 FF                  JMP         L$54 
0656                          L$61:
0656    8E 5E D4                  MOV         DS,word ptr -0x2c[BP] 
0659    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
065C    8A 05                     MOV         AL,byte ptr [DI] 
065E    FF 46 EA                  INC         word ptr -0x16[BP] 
0661    80 7E F0 00               CMP         byte ptr -0x10[BP],0x00 
0665    74 A8                     JE          L$59 
0667    88 C2                     MOV         DL,AL 
0669    80 E2 01                  AND         DL,0x01 
066C    80 7E EC 00               CMP         byte ptr -0x14[BP],0x00 
0670    74 15                     JE          L$63 
0672    88 56 EC                  MOV         byte ptr -0x14[BP],DL 
0675    88 C2                     MOV         DL,AL 
0677    30 F6                     XOR         DH,DH 
0679    89 D7                     MOV         DI,DX 
067B    D1 FF                     SAR         DI,0x01 
067D    81 CF 80 00               OR          DI,0x0080 
0681                          L$62:
0681    09 FA                     OR          DX,DI 
0683    88 D0                     MOV         AL,DL 
0685    EB 88                     JMP         L$59 
0687                          L$63:
0687    88 56 EC                  MOV         byte ptr -0x14[BP],DL 
068A    88 C2                     MOV         DL,AL 
068C    30 F6                     XOR         DH,DH 
068E    89 D7                     MOV         DI,DX 
0690    D1 FF                     SAR         DI,0x01 
0692    EB ED                     JMP         L$62 
0694                          L$64:
0694    FF 46 D8                  INC         word ptr -0x28[BP] 
0697    8B 46 D8                  MOV         AX,word ptr -0x28[BP] 
069A    D1 E0                     SHL         AX,0x01 
069C    D1 E0                     SHL         AX,0x01 
069E    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
06A1    C5 3C                     LDS         DI,dword ptr [SI] 
06A3    01 C7                     ADD         DI,AX 
06A5    B1 03                     MOV         CL,0x03 
06A7    8B 46 12                  MOV         AX,word ptr 0x12[BP] 
06AA    D3 F8                     SAR         AX,CL 
06AC    8B 15                     MOV         DX,word ptr [DI] 
06AE    89 56 DC                  MOV         word ptr -0x24[BP],DX 
06B1    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
06B4    89 56 D0                  MOV         word ptr -0x30[BP],DX 
06B7    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
06BA    01 C2                     ADD         DX,AX 
06BC    89 56 D6                  MOV         word ptr -0x2a[BP],DX 
06BF    FE C5                     INC         CH 
06C1                          L$65:
06C1    3A 6E F2                  CMP         CH,byte ptr -0xe[BP] 
06C4    76 03                     JBE         L$66 
06C6    E9 2F FE                  JMP         L$49 
06C9                          L$66:
06C9    8A 66 12                  MOV         AH,byte ptr 0x12[BP] 
06CC    80 E4 07                  AND         AH,0x07 
06CF    F6 46 18 02               TEST        byte ptr 0x18[BP],0x02 
06D3    74 19                     JE          L$67 
06D5    C5 7E 0A                  LDS         DI,dword ptr 0xa[BP] 
06D8    8A 95 60 04               MOV         DL,byte ptr 0x460[DI] 
06DC    30 F6                     XOR         DH,DH 
06DE    D1 FA                     SAR         DX,0x01 
06E0    89 56 D2                  MOV         word ptr -0x2e[BP],DX 
06E3    88 EA                     MOV         DL,CH 
06E5    30 F6                     XOR         DH,DH 
06E7    3B 56 D2                  CMP         DX,word ptr -0x2e[BP] 
06EA    7D 02                     JGE         L$67 
06EC    FE C4                     INC         AH 
06EE                          L$67:
06EE    30 C0                     XOR         AL,AL 
06F0    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
06F3    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
06F6    EB 3A                     JMP         L$69 
06F8                          L$68:
06F8    8A 56 FE                  MOV         DL,byte ptr -0x2[BP] 
06FB    30 F6                     XOR         DH,DH 
06FD    8E 5E D0                  MOV         DS,word ptr -0x30[BP] 
0700    8B 7E D6                  MOV         DI,word ptr -0x2a[BP] 
0703    01 D7                     ADD         DI,DX 
0705    88 46 DC                  MOV         byte ptr -0x24[BP],AL 
0708    88 76 DD                  MOV         byte ptr -0x23[BP],DH 
070B    88 E1                     MOV         CL,AH 
070D    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
0710    D3 FA                     SAR         DX,CL 
0712    89 56 D2                  MOV         word ptr -0x2e[BP],DX 
0715    8A 15                     MOV         DL,byte ptr [DI] 
0717    88 56 DC                  MOV         byte ptr -0x24[BP],DL 
071A    C6 46 DD 00               MOV         byte ptr -0x23[BP],0x00 
071E    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
0721    0B 56 D2                  OR          DX,word ptr -0x2e[BP] 
0724    88 15                     MOV         byte ptr [DI],DL 
0726    B1 08                     MOV         CL,0x08 
0728    28 E1                     SUB         CL,AH 
072A    D2 E0                     SHL         AL,CL 
072C    08 45 01                  OR          byte ptr 0x1[DI],AL 
072F    FE 46 FE                  INC         byte ptr -0x2[BP] 
0732                          L$69:
0732    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0735    3A 46 EE                  CMP         AL,byte ptr -0x12[BP] 
0738    72 03                     JB          L$70 
073A    E9 57 FF                  JMP         L$64 
073D                          L$70:
073D    8E 5E D4                  MOV         DS,word ptr -0x2c[BP] 
0740    8B 7E EA                  MOV         DI,word ptr -0x16[BP] 
0743    8A 05                     MOV         AL,byte ptr [DI] 
0745    FF 46 EA                  INC         word ptr -0x16[BP] 
0748    80 7E F0 00               CMP         byte ptr -0x10[BP],0x00 
074C    74 AA                     JE          L$68 
074E    88 C2                     MOV         DL,AL 
0750    80 E2 01                  AND         DL,0x01 
0753    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
0757    74 15                     JE          L$72 
0759    88 56 FC                  MOV         byte ptr -0x4[BP],DL 
075C    88 C2                     MOV         DL,AL 
075E    30 F6                     XOR         DH,DH 
0760    89 D7                     MOV         DI,DX 
0762    D1 FF                     SAR         DI,0x01 
0764    81 CF 80 00               OR          DI,0x0080 
0768                          L$71:
0768    09 FA                     OR          DX,DI 
076A    88 D0                     MOV         AL,DL 
076C    EB 8A                     JMP         L$68 
076E                          L$72:
076E    88 56 FC                  MOV         byte ptr -0x4[BP],DL 
0771    88 C2                     MOV         DL,AL 
0773    30 F6                     XOR         DH,DH 
0775    89 D7                     MOV         DI,DX 
0777    D1 FF                     SAR         DI,0x01 
0779    EB ED                     JMP         L$71 
077B                          L$73:
077B    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
077E    30 E4                     XOR         AH,AH 
0780    01 46 12                  ADD         word ptr 0x12[BP],AX 
0783    E9 E1 FC                  JMP         L$45 
0786                          L$74:
0786    F6 46 18 04               TEST        byte ptr 0x18[BP],0x04 
078A    74 48                     JE          L$75 
078C    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
078F    30 E4                     XOR         AH,AH 
0791    8B 56 14                  MOV         DX,word ptr 0x14[BP] 
0794    29 C2                     SUB         DX,AX 
0796    C5 7E 0A                  LDS         DI,dword ptr 0xa[BP] 
0799    8A 85 60 04               MOV         AL,byte ptr 0x460[DI] 
079D    01 D0                     ADD         AX,DX 
079F    48                        DEC         AX 
07A0    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
07A3    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
07A6    7D 2C                     JGE         L$75 
07A8    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
07AB    C5 7C 0A                  LDS         DI,dword ptr 0xa[SI] 
07AE    8A 56 16                  MOV         DL,byte ptr 0x16[BP] 
07B1    30 F6                     XOR         DH,DH 
07B3    52                        PUSH        DX 
07B4    8B 56 12                  MOV         DX,word ptr 0x12[BP] 
07B7    2B 56 E6                  SUB         DX,word ptr -0x1a[BP] 
07BA    8E 46 E2                  MOV         ES,word ptr -0x1e[BP] 
07BD    26 2B 57 0C               SUB         DX,word ptr ES:0xc[BX] 
07C1    52                        PUSH        DX 
07C2    26 2B 47 0E               SUB         AX,word ptr ES:0xe[BX] 
07C6    50                        PUSH        AX 
07C7    FF 76 E6                  PUSH        word ptr -0x1a[BP] 
07CA    8C C1                     MOV         CX,ES 
07CC    89 F0                     MOV         AX,SI 
07CE    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
07D1    FF 5D 04                  CALL        dword ptr 0x4[DI] 
07D4                          L$75:
07D4    89 EC                     MOV         SP,BP 
07D6    5D                        POP         BP 
07D7    5F                        POP         DI 
07D8    5E                        POP         SI 
07D9    CA 10 00                  RETF        0x0010 

Routine Size: 1032 bytes,    Routine Base: Surf1512_TEXT + 03D4

07DC                          void far DrawSurface_4BPP_PC1512::BlitImage( DrawContext far &, Image far *, int, int ):
07DC    56                        PUSH        SI 
07DD    57                        PUSH        DI 
07DE    55                        PUSH        BP 
07DF    89 E5                     MOV         BP,SP 
07E1    83 EC 2A                  SUB         SP,0x002a 
07E4    50                        PUSH        AX 
07E5    52                        PUSH        DX 
07E6    8E D9                     MOV         DS,CX 
07E8    C4 76 0A                  LES         SI,dword ptr 0xa[BP] 
07EB    83 C6 08                  ADD         SI,0x0008 
07EE    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
07F1    84 C0                     TEST        AL,AL 
07F3    77 03                     JA          L$77 
07F5                          L$76:
07F5    E9 75 F9                  JMP         L$14 
07F8                          L$77:
07F8    3C 04                     CMP         AL,0x04 
07FA    77 F9                     JA          L$76 
07FC    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
07FF    01 46 0E                  ADD         word ptr 0xe[BP],AX 
0802    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
0805    01 46 10                  ADD         word ptr 0x10[BP],AX 
0808    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
080B    26 8B 04                  MOV         AX,word ptr ES:[SI] 
080E    26 8B 54 02               MOV         DX,word ptr ES:0x2[SI] 
0812    C7 46 EC 00 00            MOV         word ptr -0x14[BP],0x0000 
0817    C7 46 EA 00 00            MOV         word ptr -0x16[BP],0x0000 
081C    89 46 F4                  MOV         word ptr -0xc[BP],AX 
081F    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0822    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
0825    3B 57 04                  CMP         DX,word ptr 0x4[BX] 
0828    7D 14                     JGE         L$78 
082A    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
082D    2B 56 0E                  SUB         DX,word ptr 0xe[BP] 
0830    89 56 EC                  MOV         word ptr -0x14[BP],DX 
0833    29 D0                     SUB         AX,DX 
0835    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0838    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
083B    89 46 0E                  MOV         word ptr 0xe[BP],AX 
083E                          L$78:
083E    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
0841    03 46 F4                  ADD         AX,word ptr -0xc[BP] 
0844    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
0847    7E 09                     JLE         L$79 
0849    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
084C    2B 46 0E                  SUB         AX,word ptr 0xe[BP] 
084F    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0852                          L$79:
0852    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0855    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0858    7D 12                     JGE         L$80 
085A    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
085D    2B 46 10                  SUB         AX,word ptr 0x10[BP] 
0860    01 46 EA                  ADD         word ptr -0x16[BP],AX 
0863    29 46 F8                  SUB         word ptr -0x8[BP],AX 
0866    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0869    89 46 10                  MOV         word ptr 0x10[BP],AX 
086C                          L$80:
086C    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
086F    03 46 F8                  ADD         AX,word ptr -0x8[BP] 
0872    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0875    7E 09                     JLE         L$81 
0877    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
087A    2B 46 10                  SUB         AX,word ptr 0x10[BP] 
087D    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0880                          L$81:
0880    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
0884    7F 03                     JG          L$83 
0886                          L$82:
0886    E9 E4 F8                  JMP         L$14 
0889                          L$83:
0889    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
088D    7E F7                     JLE         L$82 
088F    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0892    80 7F 06 01               CMP         byte ptr 0x6[BX],0x01 
0896    75 4D                     JNE         L$86 
0898    C7 46 E6 00 00            MOV         word ptr -0x1a[BP],0x0000 
089D    EB 03                     JMP         L$85 
089F                          L$84:
089F    FF 46 E6                  INC         word ptr -0x1a[BP] 
08A2                          L$85:
08A2    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
08A5    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
08A8    7D DC                     JGE         L$82 
08AA    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
08AD    05 08 00                  ADD         AX,0x0008 
08B0    BA 05 02                  MOV         DX,0x0205 
08B3    52                        PUSH        DX 
08B4    BB 00 00                  MOV         BX,offset L$185 
08B7    B9 00 00                  MOV         CX,Surf1512_DATA2 
08BA    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
08BD    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
08C2    89 C1                     MOV         CX,AX 
08C4    8E DA                     MOV         DS,DX 
08C6    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
08C9    03 46 EA                  ADD         AX,word ptr -0x16[BP] 
08CC    BA 07 00                  MOV         DX,0x0007 
08CF    F7 EA                     IMUL        DX 
08D1    89 C6                     MOV         SI,AX 
08D3    01 CE                     ADD         SI,CX 
08D5    16                        PUSH        SS 
08D6    07                        POP         ES 
08D7    8D 7E D6                  LEA         DI,-0x2a[BP] 
08DA    A5                        MOVSW       
08DB    A5                        MOVSW       
08DC    A5                        MOVSW       
08DD    A4                        MOVSB       
08DE    C7 46 F6 00 00            MOV         word ptr -0xa[BP],0x0000 
08E3    EB 0E                     JMP         L$88 
08E5                          L$86:
08E5    E9 D4 00                  JMP         L$95 
08E8                          L$87:
08E8    88 07                     MOV         byte ptr [BX],AL 
08EA    FF 46 F6                  INC         word ptr -0xa[BP] 
08ED    83 7E F6 04               CMP         word ptr -0xa[BP],0x0004 
08F1    7D AC                     JGE         L$84 
08F3                          L$88:
08F3    8A 46 F6                  MOV         AL,byte ptr -0xa[BP] 
08F6    BA DE 03                  MOV         DX,0x03de 
08F9    EE                        OUT         DX,AL 
08FA    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
08FD    36 8A 87 00 00            MOV         AL,byte ptr SS:char unsigned far planeBits[][BX] 
0902    BA DD 03                  MOV         DX,0x03dd 
0905    EE                        OUT         DX,AL 
0906    B8 0D 02                  MOV         AX,0x020d 
0909    50                        PUSH        AX 
090A    BB 1B 00                  MOV         BX,offset L$186 
090D    B9 00 00                  MOV         CX,Surf1512_DATA2 
0910    8C D2                     MOV         DX,SS 
0912    8D 46 D6                  LEA         AX,-0x2a[BP] 
0915    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
091A    B1 03                     MOV         CL,0x03 
091C    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
091F    D3 FB                     SAR         BX,CL 
0921    8E C2                     MOV         ES,DX 
0923    89 C6                     MOV         SI,AX 
0925    01 DE                     ADD         SI,BX 
0927    8B 56 10                  MOV         DX,word ptr 0x10[BP] 
092A    03 56 E6                  ADD         DX,word ptr -0x1a[BP] 
092D    D1 E2                     SHL         DX,0x01 
092F    D1 E2                     SHL         DX,0x01 
0931    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
0934    8B 5E D4                  MOV         BX,word ptr -0x2c[BP] 
0937    8B 1F                     MOV         BX,word ptr [BX] 
0939    8B 7E D4                  MOV         DI,word ptr -0x2c[BP] 
093C    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
093F    01 D3                     ADD         BX,DX 
0941    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
0944    D3 FA                     SAR         DX,CL 
0946    C5 07                     LDS         AX,dword ptr [BX] 
0948    89 C3                     MOV         BX,AX 
094A    01 D3                     ADD         BX,DX 
094C    8B 4E EC                  MOV         CX,word ptr -0x14[BP] 
094F    80 E1 07                  AND         CL,0x07 
0952    BA 80 00                  MOV         DX,0x0080 
0955    D3 FA                     SAR         DX,CL 
0957    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
095A    83 E1 07                  AND         CX,0x0007 
095D    B8 80 00                  MOV         AX,0x0080 
0960    D3 F8                     SAR         AX,CL 
0962    88 C4                     MOV         AH,AL 
0964    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
0967    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
096A    8A 07                     MOV         AL,byte ptr [BX] 
096C    30 C9                     XOR         CL,CL 
096E    46                        INC         SI 
096F    EB 26                     JMP         L$93 
0971                          L$89:
0971    88 66 FE                  MOV         byte ptr -0x2[BP],AH 
0974    F6 56 FE                  NOT         byte ptr -0x2[BP] 
0977    22 46 FE                  AND         AL,byte ptr -0x2[BP] 
097A                          L$90:
097A    D0 EA                     SHR         DL,0x01 
097C    84 D2                     TEST        DL,DL 
097E    75 09                     JNE         L$91 
0980    B2 80                     MOV         DL,0x80 
0982    26 8A 34                  MOV         DH,byte ptr ES:[SI] 
0985    88 76 FC                  MOV         byte ptr -0x4[BP],DH 
0988    46                        INC         SI 
0989                          L$91:
0989    D0 EC                     SHR         AH,0x01 
098B    84 E4                     TEST        AH,AH 
098D    75 07                     JNE         L$92 
098F    88 07                     MOV         byte ptr [BX],AL 
0991    43                        INC         BX 
0992    8A 07                     MOV         AL,byte ptr [BX] 
0994    B4 80                     MOV         AH,0x80 
0996                          L$92:
0996    41                        INC         CX 
0997                          L$93:
0997    3B 4E F4                  CMP         CX,word ptr -0xc[BP] 
099A    7C 03                     JL          L$94 
099C    E9 49 FF                  JMP         L$87 
099F                          L$94:
099F    8A 76 FC                  MOV         DH,byte ptr -0x4[BP] 
09A2    88 76 F0                  MOV         byte ptr -0x10[BP],DH 
09A5    C6 46 F1 00               MOV         byte ptr -0xf[BP],0x00 
09A9    88 56 EE                  MOV         byte ptr -0x12[BP],DL 
09AC    C6 46 EF 00               MOV         byte ptr -0x11[BP],0x00 
09B0    8B 7E F0                  MOV         DI,word ptr -0x10[BP] 
09B3    85 7E EE                  TEST        word ptr -0x12[BP],DI 
09B6    74 B9                     JE          L$89 
09B8    08 E0                     OR          AL,AH 
09BA    EB BE                     JMP         L$90 
09BC                          L$95:
09BC    C7 46 E8 00 00            MOV         word ptr -0x18[BP],0x0000 
09C1    EB 03                     JMP         L$97 
09C3                          L$96:
09C3    FF 46 E8                  INC         word ptr -0x18[BP] 
09C6                          L$97:
09C6    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
09C9    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
09CC    7C 03                     JL          L$98 
09CE    E9 9C F7                  JMP         L$14 
09D1                          L$98:
09D1    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
09D4    05 08 00                  ADD         AX,0x0008 
09D7    BA 35 02                  MOV         DX,0x0235 
09DA    52                        PUSH        DX 
09DB    BB 36 00                  MOV         BX,offset L$187 
09DE    B9 00 00                  MOV         CX,Surf1512_DATA2 
09E1    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
09E4    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
09E9    89 C1                     MOV         CX,AX 
09EB    8E DA                     MOV         DS,DX 
09ED    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
09F0    03 46 EA                  ADD         AX,word ptr -0x16[BP] 
09F3    BA 07 00                  MOV         DX,0x0007 
09F6    F7 EA                     IMUL        DX 
09F8    89 C6                     MOV         SI,AX 
09FA    01 CE                     ADD         SI,CX 
09FC    16                        PUSH        SS 
09FD    07                        POP         ES 
09FE    8D 7E DE                  LEA         DI,-0x22[BP] 
0A01    A5                        MOVSW       
0A02    A5                        MOVSW       
0A03    A5                        MOVSW       
0A04    A4                        MOVSB       
0A05    C7 46 F2 00 00            MOV         word ptr -0xe[BP],0x0000 
0A0A    EB 0C                     JMP         L$100 
0A0C                          L$99:
0A0C    26 88 04                  MOV         byte ptr ES:[SI],AL 
0A0F    FF 46 F2                  INC         word ptr -0xe[BP] 
0A12    83 7E F2 04               CMP         word ptr -0xe[BP],0x0004 
0A16    7D AB                     JGE         L$96 
0A18                          L$100:
0A18    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
0A1B    BA DE 03                  MOV         DX,0x03de 
0A1E    EE                        OUT         DX,AL 
0A1F    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
0A22    36 8A 87 00 00            MOV         AL,byte ptr SS:char unsigned far planeBits[][BX] 
0A27    88 46 FA                  MOV         byte ptr -0x6[BP],AL 
0A2A    BA DD 03                  MOV         DX,0x03dd 
0A2D    EE                        OUT         DX,AL 
0A2E    B8 3E 02                  MOV         AX,0x023e 
0A31    50                        PUSH        AX 
0A32    BB 51 00                  MOV         BX,offset L$188 
0A35    B9 00 00                  MOV         CX,Surf1512_DATA2 
0A38    8C D2                     MOV         DX,SS 
0A3A    8D 46 DE                  LEA         AX,-0x22[BP] 
0A3D    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0A42    B1 03                     MOV         CL,0x03 
0A44    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
0A47    D3 FB                     SAR         BX,CL 
0A49    8E DA                     MOV         DS,DX 
0A4B    01 C3                     ADD         BX,AX 
0A4D    8B 46 10                  MOV         AX,word ptr 0x10[BP] 
0A50    03 46 E8                  ADD         AX,word ptr -0x18[BP] 
0A53    D1 E0                     SHL         AX,0x01 
0A55    D1 E0                     SHL         AX,0x01 
0A57    8E 46 D2                  MOV         ES,word ptr -0x2e[BP] 
0A5A    8B 76 D4                  MOV         SI,word ptr -0x2c[BP] 
0A5D    26 C4 0C                  LES         CX,dword ptr ES:[SI] 
0A60    89 CE                     MOV         SI,CX 
0A62    01 C6                     ADD         SI,AX 
0A64    B1 03                     MOV         CL,0x03 
0A66    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
0A69    D3 F8                     SAR         AX,CL 
0A6B    26 C4 14                  LES         DX,dword ptr ES:[SI] 
0A6E    89 D6                     MOV         SI,DX 
0A70    01 C6                     ADD         SI,AX 
0A72    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
0A75    80 E1 07                  AND         CL,0x07 
0A78    B8 80 00                  MOV         AX,0x0080 
0A7B    D3 F8                     SAR         AX,CL 
0A7D    89 C1                     MOV         CX,AX 
0A7F    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
0A82    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
0A85    43                        INC         BX 
0A86                          L$101:
0A86    4A                        DEC         DX 
0A87    83 FA FF                  CMP         DX,0xffff 
0A8A    74 80                     JE          L$99 
0A8C    8A 27                     MOV         AH,byte ptr [BX] 
0A8E    43                        INC         BX 
0A8F    80 FC FF                  CMP         AH,0xff 
0A92    74 23                     JE          L$103 
0A94    88 66 EE                  MOV         byte ptr -0x12[BP],AH 
0A97    C6 46 EF 00               MOV         byte ptr -0x11[BP],0x00 
0A9B    8A 66 FA                  MOV         AH,byte ptr -0x6[BP] 
0A9E    88 66 F0                  MOV         byte ptr -0x10[BP],AH 
0AA1    C6 46 F1 00               MOV         byte ptr -0xf[BP],0x00 
0AA5    8B 7E EE                  MOV         DI,word ptr -0x12[BP] 
0AA8    85 7E F0                  TEST        word ptr -0x10[BP],DI 
0AAB    74 04                     JE          L$102 
0AAD    08 C8                     OR          AL,CL 
0AAF    EB 06                     JMP         L$103 
0AB1                          L$102:
0AB1    88 CC                     MOV         AH,CL 
0AB3    F6 D4                     NOT         AH 
0AB5    20 E0                     AND         AL,AH 
0AB7                          L$103:
0AB7    D0 E9                     SHR         CL,0x01 
0AB9    84 C9                     TEST        CL,CL 
0ABB    75 C9                     JNE         L$101 
0ABD    26 88 04                  MOV         byte ptr ES:[SI],AL 
0AC0    46                        INC         SI 
0AC1    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
0AC4                          L$104:
0AC4    83 FA 08                  CMP         DX,0x0008 
0AC7    7C 5D                     JL          L$109 
0AC9    8A 27                     MOV         AH,byte ptr [BX] 
0ACB    43                        INC         BX 
0ACC    80 FC FF                  CMP         AH,0xff 
0ACF    74 18                     JE          L$106 
0AD1    88 E1                     MOV         CL,AH 
0AD3    30 ED                     XOR         CH,CH 
0AD5    8A 66 FA                  MOV         AH,byte ptr -0x6[BP] 
0AD8    88 66 F0                  MOV         byte ptr -0x10[BP],AH 
0ADB    88 6E F1                  MOV         byte ptr -0xf[BP],CH 
0ADE    85 4E F0                  TEST        word ptr -0x10[BP],CX 
0AE1    74 04                     JE          L$105 
0AE3    0C 80                     OR          AL,0x80 
0AE5    EB 02                     JMP         L$106 
0AE7                          L$105:
0AE7    24 7F                     AND         AL,0x7f 
0AE9                          L$106:
0AE9    8A 27                     MOV         AH,byte ptr [BX] 
0AEB    43                        INC         BX 
0AEC    80 FC FF                  CMP         AH,0xff 
0AEF    74 18                     JE          L$108 
0AF1    88 E1                     MOV         CL,AH 
0AF3    30 ED                     XOR         CH,CH 
0AF5    8A 66 FA                  MOV         AH,byte ptr -0x6[BP] 
0AF8    88 66 F0                  MOV         byte ptr -0x10[BP],AH 
0AFB    88 6E F1                  MOV         byte ptr -0xf[BP],CH 
0AFE    85 4E F0                  TEST        word ptr -0x10[BP],CX 
0B01    74 04                     JE          L$107 
0B03    0C 40                     OR          AL,0x40 
0B05    EB 02                     JMP         L$108 
0B07                          L$107:
0B07    24 BF                     AND         AL,0xbf 
0B09                          L$108:
0B09    8A 27                     MOV         AH,byte ptr [BX] 
0B0B    43                        INC         BX 
0B0C    80 FC FF                  CMP         AH,0xff 
0B0F    74 1A                     JE          L$111 
0B11    88 66 F0                  MOV         byte ptr -0x10[BP],AH 
0B14    C6 46 F1 00               MOV         byte ptr -0xf[BP],0x00 
0B18    8A 4E FA                  MOV         CL,byte ptr -0x6[BP] 
0B1B    30 ED                     XOR         CH,CH 
0B1D    85 4E F0                  TEST        word ptr -0x10[BP],CX 
0B20    74 07                     JE          L$110 
0B22    0C 20                     OR          AL,0x20 
0B24    EB 05                     JMP         L$111 
0B26                          L$109:
0B26    E9 AA 00                  JMP         L$122 
0B29                          L$110:
0B29    24 DF                     AND         AL,0xdf 
0B2B                          L$111:
0B2B    8A 27                     MOV         AH,byte ptr [BX] 
0B2D    43                        INC         BX 
0B2E    80 FC FF                  CMP         AH,0xff 
0B31    74 17                     JE          L$113 
0B33    88 66 F0                  MOV         byte ptr -0x10[BP],AH 
0B36    C6 46 F1 00               MOV         byte ptr -0xf[BP],0x00 
0B3A    8A 4E FA                  MOV         CL,byte ptr -0x6[BP] 
0B3D    30 ED                     XOR         CH,CH 
0B3F    85 4E F0                  TEST        word ptr -0x10[BP],CX 
0B42    74 04                     JE          L$112 
0B44    0C 10                     OR          AL,0x10 
0B46    EB 02                     JMP         L$113 
0B48                          L$112:
0B48    24 EF                     AND         AL,0xef 
0B4A                          L$113:
0B4A    8A 27                     MOV         AH,byte ptr [BX] 
0B4C    43                        INC         BX 
0B4D    80 FC FF                  CMP         AH,0xff 
0B50    74 17                     JE          L$115 
0B52    88 66 F0                  MOV         byte ptr -0x10[BP],AH 
0B55    C6 46 F1 00               MOV         byte ptr -0xf[BP],0x00 
0B59    8A 4E FA                  MOV         CL,byte ptr -0x6[BP] 
0B5C    30 ED                     XOR         CH,CH 
0B5E    85 4E F0                  TEST        word ptr -0x10[BP],CX 
0B61    74 04                     JE          L$114 
0B63    0C 08                     OR          AL,0x08 
0B65    EB 02                     JMP         L$115 
0B67                          L$114:
0B67    24 F7                     AND         AL,0xf7 
0B69                          L$115:
0B69    8A 27                     MOV         AH,byte ptr [BX] 
0B6B    43                        INC         BX 
0B6C    80 FC FF                  CMP         AH,0xff 
0B6F    74 17                     JE          L$117 
0B71    88 66 F0                  MOV         byte ptr -0x10[BP],AH 
0B74    C6 46 F1 00               MOV         byte ptr -0xf[BP],0x00 
0B78    8A 4E FA                  MOV         CL,byte ptr -0x6[BP] 
0B7B    30 ED                     XOR         CH,CH 
0B7D    85 4E F0                  TEST        word ptr -0x10[BP],CX 
0B80    74 04                     JE          L$116 
0B82    0C 04                     OR          AL,0x04 
0B84    EB 02                     JMP         L$117 
0B86                          L$116:
0B86    24 FB                     AND         AL,0xfb 
0B88                          L$117:
0B88    8A 27                     MOV         AH,byte ptr [BX] 
0B8A    43                        INC         BX 
0B8B    80 FC FF                  CMP         AH,0xff 
0B8E    74 17                     JE          L$119 
0B90    88 66 EE                  MOV         byte ptr -0x12[BP],AH 
0B93    C6 46 EF 00               MOV         byte ptr -0x11[BP],0x00 
0B97    8A 4E FA                  MOV         CL,byte ptr -0x6[BP] 
0B9A    30 ED                     XOR         CH,CH 
0B9C    85 4E EE                  TEST        word ptr -0x12[BP],CX 
0B9F    74 04                     JE          L$118 
0BA1    0C 02                     OR          AL,0x02 
0BA3    EB 02                     JMP         L$119 
0BA5                          L$118:
0BA5    24 FD                     AND         AL,0xfd 
0BA7                          L$119:
0BA7    8A 27                     MOV         AH,byte ptr [BX] 
0BA9    43                        INC         BX 
0BAA    80 FC FF                  CMP         AH,0xff 
0BAD    74 17                     JE          L$121 
0BAF    88 66 F0                  MOV         byte ptr -0x10[BP],AH 
0BB2    C6 46 F1 00               MOV         byte ptr -0xf[BP],0x00 
0BB6    8A 4E FA                  MOV         CL,byte ptr -0x6[BP] 
0BB9    30 ED                     XOR         CH,CH 
0BBB    85 4E F0                  TEST        word ptr -0x10[BP],CX 
0BBE    74 04                     JE          L$120 
0BC0    0C 01                     OR          AL,0x01 
0BC2    EB 02                     JMP         L$121 
0BC4                          L$120:
0BC4    24 FE                     AND         AL,0xfe 
0BC6                          L$121:
0BC6    26 88 04                  MOV         byte ptr ES:[SI],AL 
0BC9    46                        INC         SI 
0BCA    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
0BCD    83 EA 08                  SUB         DX,0x0008 
0BD0    E9 F1 FE                  JMP         L$104 
0BD3                          L$122:
0BD3    B1 80                     MOV         CL,0x80 
0BD5    E9 AE FE                  JMP         L$101 

Routine Size: 1020 bytes,    Routine Base: Surf1512_TEXT + 07DC

0BD8                          void far DrawSurface_4BPP_PC1512::InvertRect( DrawContext far &, int, int, int, int ):
0BD8    56                        PUSH        SI 
0BD9    57                        PUSH        DI 
0BDA    55                        PUSH        BP 
0BDB    89 E5                     MOV         BP,SP 
0BDD    50                        PUSH        AX 
0BDE    50                        PUSH        AX 
0BDF    89 C6                     MOV         SI,AX 
0BE1    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0BE4    8E D9                     MOV         DS,CX 
0BE6    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
0BE9    01 46 0A                  ADD         word ptr 0xa[BP],AX 
0BEC    8B 47 0E                  MOV         AX,word ptr 0xe[BX] 
0BEF    01 46 0C                  ADD         word ptr 0xc[BP],AX 
0BF2    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0BF5    3B 47 04                  CMP         AX,word ptr 0x4[BX] 
0BF8    7D 0F                     JGE         L$123 
0BFA    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0BFD    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
0C00    29 46 0E                  SUB         word ptr 0xe[BP],AX 
0C03    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
0C06    89 46 0A                  MOV         word ptr 0xa[BP],AX 
0C09                          L$123:
0C09    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0C0C    3B 47 06                  CMP         AX,word ptr 0x6[BX] 
0C0F    7D 0F                     JGE         L$124 
0C11    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0C14    2B 46 0C                  SUB         AX,word ptr 0xc[BP] 
0C17    29 46 10                  SUB         word ptr 0x10[BP],AX 
0C1A    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0C1D    89 46 0C                  MOV         word ptr 0xc[BP],AX 
0C20                          L$124:
0C20    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0C23    03 46 0E                  ADD         AX,word ptr 0xe[BP] 
0C26    3B 47 08                  CMP         AX,word ptr 0x8[BX] 
0C29    7E 09                     JLE         L$125 
0C2B    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
0C2E    2B 46 0A                  SUB         AX,word ptr 0xa[BP] 
0C31    89 46 0E                  MOV         word ptr 0xe[BP],AX 
0C34                          L$125:
0C34    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0C37    03 46 10                  ADD         AX,word ptr 0x10[BP] 
0C3A    3B 47 0A                  CMP         AX,word ptr 0xa[BX] 
0C3D    7E 09                     JLE         L$126 
0C3F    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
0C42    2B 46 0C                  SUB         AX,word ptr 0xc[BP] 
0C45    89 46 10                  MOV         word ptr 0x10[BP],AX 
0C48                          L$126:
0C48    83 7E 0E 00               CMP         word ptr 0xe[BP],0x0000 
0C4C    7F 03                     JG          L$128 
0C4E                          L$127:
0C4E    E9 1C F5                  JMP         L$14 
0C51                          L$128:
0C51    83 7E 10 00               CMP         word ptr 0x10[BP],0x0000 
0C55    7E F7                     JLE         L$127 
0C57                          L$129:
0C57    FF 4E 10                  DEC         word ptr 0x10[BP] 
0C5A    83 7E 10 FF               CMP         word ptr 0x10[BP],0xffff 
0C5E    74 EE                     JE          L$127 
0C60    C7 46 FE 00 00            MOV         word ptr -0x2[BP],0x0000 
0C65    EB 0B                     JMP         L$131 
0C67                          L$130:
0C67    88 17                     MOV         byte ptr [BX],DL 
0C69    FF 46 FE                  INC         word ptr -0x2[BP] 
0C6C    83 7E FE 04               CMP         word ptr -0x2[BP],0x0004 
0C70    7D 65                     JGE         L$135 
0C72                          L$131:
0C72    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0C75    BA DE 03                  MOV         DX,0x03de 
0C78    EE                        OUT         DX,AL 
0C79    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
0C7C    36 8A 87 00 00            MOV         AL,byte ptr SS:char unsigned far planeBits[][BX] 
0C81    BA DD 03                  MOV         DX,0x03dd 
0C84    EE                        OUT         DX,AL 
0C85    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0C88    D1 E0                     SHL         AX,0x01 
0C8A    D1 E0                     SHL         AX,0x01 
0C8C    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0C8F    C5 3C                     LDS         DI,dword ptr [SI] 
0C91    01 C7                     ADD         DI,AX 
0C93    C5 1D                     LDS         BX,dword ptr [DI] 
0C95    B1 03                     MOV         CL,0x03 
0C97    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0C9A    D3 F8                     SAR         AX,CL 
0C9C    01 C3                     ADD         BX,AX 
0C9E    8B 46 0E                  MOV         AX,word ptr 0xe[BP] 
0CA1    8A 17                     MOV         DL,byte ptr [BX] 
0CA3    8B 4E 0A                  MOV         CX,word ptr 0xa[BP] 
0CA6    80 E1 07                  AND         CL,0x07 
0CA9    BF 80 00                  MOV         DI,0x0080 
0CAC    D3 FF                     SAR         DI,CL 
0CAE    89 F9                     MOV         CX,DI 
0CB0    88 CE                     MOV         DH,CL 
0CB2                          L$132:
0CB2    48                        DEC         AX 
0CB3    3D FF FF                  CMP         AX,0xffff 
0CB6    74 AF                     JE          L$130 
0CB8    30 F2                     XOR         DL,DH 
0CBA    D0 EE                     SHR         DH,0x01 
0CBC    84 F6                     TEST        DH,DH 
0CBE    75 F2                     JNE         L$132 
0CC0    88 17                     MOV         byte ptr [BX],DL 
0CC2    43                        INC         BX 
0CC3                          L$133:
0CC3    3D 08 00                  CMP         AX,0x0008 
0CC6    7E 09                     JLE         L$134 
0CC8    80 37 FF                  XOR         byte ptr [BX],0xff 
0CCB    43                        INC         BX 
0CCC    2D 08 00                  SUB         AX,0x0008 
0CCF    EB F2                     JMP         L$133 
0CD1                          L$134:
0CD1    B6 80                     MOV         DH,0x80 
0CD3    8A 17                     MOV         DL,byte ptr [BX] 
0CD5    EB DB                     JMP         L$132 
0CD7                          L$135:
0CD7    FF 46 0C                  INC         word ptr 0xc[BP] 
0CDA    E9 7A FF                  JMP         L$129 

Routine Size: 261 bytes,    Routine Base: Surf1512_TEXT + 0BD8

0CDD                          void far DrawSurface_4BPP_PC1512::VerticalScrollBar( DrawContext far &, int, int, int, int, int ):
0CDD    56                        PUSH        SI 
0CDE    57                        PUSH        DI 
0CDF    55                        PUSH        BP 
0CE0    89 E5                     MOV         BP,SP 
0CE2    83 EC 0A                  SUB         SP,0x000a 
0CE5    89 C6                     MOV         SI,AX 
0CE7    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0CEA    89 DF                     MOV         DI,BX 
0CEC    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
0CEF    B0 0F                     MOV         AL,0x0f 
0CF1    BA DD 03                  MOV         DX,0x03dd 
0CF4    EE                        OUT         DX,AL 
0CF5    8E D9                     MOV         DS,CX 
0CF7    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
0CFA    01 46 0A                  ADD         word ptr 0xa[BP],AX 
0CFD    03 5D 0E                  ADD         BX,word ptr 0xe[DI] 
0D00    B1 03                     MOV         CL,0x03 
0D02    D3 7E 0A                  SAR         word ptr 0xa[BP],CL 
0D05    8B 4E 12                  MOV         CX,word ptr 0x12[BP] 
0D08    83 E9 0B                  SUB         CX,0x000b 
0D0B    89 C8                     MOV         AX,CX 
0D0D    D1 F8                     SAR         AX,0x01 
0D0F    29 C1                     SUB         CX,AX 
0D11    8B 56 0E                  MOV         DX,word ptr 0xe[BP] 
0D14    2B 56 10                  SUB         DX,word ptr 0x10[BP] 
0D17    2B 56 12                  SUB         DX,word ptr 0x12[BP] 
0D1A    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0D1D                          L$136:
0D1D    FF 4E 10                  DEC         word ptr 0x10[BP] 
0D20    8D 57 01                  LEA         DX,0x1[BX] 
0D23    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0D26    89 DF                     MOV         DI,BX 
0D28    D1 E7                     SHL         DI,0x01 
0D2A    D1 E7                     SHL         DI,0x01 
0D2C    83 7E 10 FF               CMP         word ptr 0x10[BP],0xffff 
0D30    74 1D                     JE          L$137 
0D32    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D35    8B 14                     MOV         DX,word ptr [SI] 
0D37    8E 5C 02                  MOV         DS,word ptr 0x2[SI] 
0D3A    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0D3D    01 D7                     ADD         DI,DX 
0D3F    8B 15                     MOV         DX,word ptr [DI] 
0D41    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
0D44    89 D7                     MOV         DI,DX 
0D46    03 7E 0A                  ADD         DI,word ptr 0xa[BP] 
0D49    C7 05 7F FE               MOV         word ptr [DI],0xfe7f 
0D4D    EB CE                     JMP         L$136 
0D4F                          L$137:
0D4F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D52    C5 1C                     LDS         BX,dword ptr [SI] 
0D54    01 FB                     ADD         BX,DI 
0D56    C5 3F                     LDS         DI,dword ptr [BX] 
0D58    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0D5B    01 FB                     ADD         BX,DI 
0D5D    C7 07 7F FE               MOV         word ptr [BX],0xfe7f 
0D61    D1 E2                     SHL         DX,0x01 
0D63    D1 E2                     SHL         DX,0x01 
0D65    89 56 F6                  MOV         word ptr -0xa[BP],DX 
0D68    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D6B    C5 14                     LDS         DX,dword ptr [SI] 
0D6D    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0D70    43                        INC         BX 
0D71    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
0D74    01 D7                     ADD         DI,DX 
0D76    C5 15                     LDS         DX,dword ptr [DI] 
0D78    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0D7B    01 D7                     ADD         DI,DX 
0D7D    C7 05 60 06               MOV         word ptr [DI],0x0660 
0D81                          L$138:
0D81    48                        DEC         AX 
0D82    8D 57 01                  LEA         DX,0x1[BX] 
0D85    D1 E3                     SHL         BX,0x01 
0D87    D1 E3                     SHL         BX,0x01 
0D89    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0D8C    3D FF FF                  CMP         AX,0xffff 
0D8F    74 1A                     JE          L$139 
0D91    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D94    C5 3C                     LDS         DI,dword ptr [SI] 
0D96    89 D3                     MOV         BX,DX 
0D98    03 7E F8                  ADD         DI,word ptr -0x8[BP] 
0D9B    8B 15                     MOV         DX,word ptr [DI] 
0D9D    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
0DA0    89 D7                     MOV         DI,DX 
0DA2    03 7E 0A                  ADD         DI,word ptr 0xa[BP] 
0DA5    C7 05 5F FA               MOV         word ptr [DI],0xfa5f 
0DA9    EB D6                     JMP         L$138 
0DAB                          L$139:
0DAB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0DAE    C5 1C                     LDS         BX,dword ptr [SI] 
0DB0    03 5E F8                  ADD         BX,word ptr -0x8[BP] 
0DB3    C5 07                     LDS         AX,dword ptr [BX] 
0DB5    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0DB8    01 C3                     ADD         BX,AX 
0DBA    C7 07 5F FA               MOV         word ptr [BX],0xfa5f 
0DBE    89 D0                     MOV         AX,DX 
0DC0    D1 E0                     SHL         AX,0x01 
0DC2    D1 E0                     SHL         AX,0x01 
0DC4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0DC7    C5 3C                     LDS         DI,dword ptr [SI] 
0DC9    89 D3                     MOV         BX,DX 
0DCB    43                        INC         BX 
0DCC    01 C7                     ADD         DI,AX 
0DCE    C5 05                     LDS         AX,dword ptr [DI] 
0DD0    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0DD3    01 C7                     ADD         DI,AX 
0DD5    C7 05 50 0A               MOV         word ptr [DI],0x0a50 
0DD9    89 D8                     MOV         AX,BX 
0DDB    D1 E0                     SHL         AX,0x01 
0DDD    D1 E0                     SHL         AX,0x01 
0DDF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0DE2    C5 3C                     LDS         DI,dword ptr [SI] 
0DE4    43                        INC         BX 
0DE5    01 C7                     ADD         DI,AX 
0DE7    C5 05                     LDS         AX,dword ptr [DI] 
0DE9    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0DEC    01 C7                     ADD         DI,AX 
0DEE    C7 05 5F FA               MOV         word ptr [DI],0xfa5f 
0DF2    89 D8                     MOV         AX,BX 
0DF4    D1 E0                     SHL         AX,0x01 
0DF6    D1 E0                     SHL         AX,0x01 
0DF8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0DFB    C5 3C                     LDS         DI,dword ptr [SI] 
0DFD    43                        INC         BX 
0DFE    01 C7                     ADD         DI,AX 
0E00    C5 05                     LDS         AX,dword ptr [DI] 
0E02    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0E05    01 C7                     ADD         DI,AX 
0E07    C7 05 50 0A               MOV         word ptr [DI],0x0a50 
0E0B    89 D8                     MOV         AX,BX 
0E0D    D1 E0                     SHL         AX,0x01 
0E0F    D1 E0                     SHL         AX,0x01 
0E11    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E14    C5 3C                     LDS         DI,dword ptr [SI] 
0E16    43                        INC         BX 
0E17    01 C7                     ADD         DI,AX 
0E19    C5 15                     LDS         DX,dword ptr [DI] 
0E1B    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0E1E    01 D7                     ADD         DI,DX 
0E20    C7 05 5F FA               MOV         word ptr [DI],0xfa5f 
0E24    89 D8                     MOV         AX,BX 
0E26    D1 E0                     SHL         AX,0x01 
0E28    D1 E0                     SHL         AX,0x01 
0E2A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E2D    C5 3C                     LDS         DI,dword ptr [SI] 
0E2F    43                        INC         BX 
0E30    01 C7                     ADD         DI,AX 
0E32    C5 15                     LDS         DX,dword ptr [DI] 
0E34    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0E37    01 D7                     ADD         DI,DX 
0E39    C7 05 50 0A               MOV         word ptr [DI],0x0a50 
0E3D    89 D8                     MOV         AX,BX 
0E3F    D1 E0                     SHL         AX,0x01 
0E41    D1 E0                     SHL         AX,0x01 
0E43    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E46    C5 3C                     LDS         DI,dword ptr [SI] 
0E48    43                        INC         BX 
0E49    01 C7                     ADD         DI,AX 
0E4B                          L$140:
0E4B    C5 15                     LDS         DX,dword ptr [DI] 
0E4D    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0E50    01 D7                     ADD         DI,DX 
0E52    C7 05 5F FA               MOV         word ptr [DI],0xfa5f 
0E56    49                        DEC         CX 
0E57    8D 47 01                  LEA         AX,0x1[BX] 
0E5A    89 DA                     MOV         DX,BX 
0E5C    D1 E2                     SHL         DX,0x01 
0E5E    D1 E2                     SHL         DX,0x01 
0E60    83 F9 FF                  CMP         CX,0xffff 
0E63    74 0B                     JE          L$141 
0E65    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E68    C5 3C                     LDS         DI,dword ptr [SI] 
0E6A    89 C3                     MOV         BX,AX 
0E6C    01 D7                     ADD         DI,DX 
0E6E    EB DB                     JMP         L$140 
0E70                          L$141:
0E70    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E73    C5 1C                     LDS         BX,dword ptr [SI] 
0E75    01 D3                     ADD         BX,DX 
0E77    C5 17                     LDS         DX,dword ptr [BX] 
0E79    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0E7C    01 D3                     ADD         BX,DX 
0E7E    C7 07 60 06               MOV         word ptr [BX],0x0660 
0E82    89 C2                     MOV         DX,AX 
0E84    D1 E2                     SHL         DX,0x01 
0E86    D1 E2                     SHL         DX,0x01 
0E88    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0E8B    C5 3C                     LDS         DI,dword ptr [SI] 
0E8D    89 C3                     MOV         BX,AX 
0E8F    43                        INC         BX 
0E90    01 D7                     ADD         DI,DX 
0E92                          L$142:
0E92    C5 15                     LDS         DX,dword ptr [DI] 
0E94    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0E97    01 D7                     ADD         DI,DX 
0E99    C7 05 7F FE               MOV         word ptr [DI],0xfe7f 
0E9D    FF 4E FA                  DEC         word ptr -0x6[BP] 
0EA0    83 7E FA FF               CMP         word ptr -0x6[BP],0xffff 
0EA4    75 03                     JNE         L$143 
0EA6    E9 23 F5                  JMP         L$39 
0EA9                          L$143:
0EA9    89 D8                     MOV         AX,BX 
0EAB    D1 E0                     SHL         AX,0x01 
0EAD    D1 E0                     SHL         AX,0x01 
0EAF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0EB2    C5 3C                     LDS         DI,dword ptr [SI] 
0EB4    43                        INC         BX 
0EB5    01 C7                     ADD         DI,AX 
0EB7    EB D9                     JMP         L$142 

Routine Size: 476 bytes,    Routine Base: Surf1512_TEXT + 0CDD

0EB9                          void far DrawSurface_4BPP_PC1512::Clear():
0EB9    53                        PUSH        BX 
0EBA    51                        PUSH        CX 
0EBB    56                        PUSH        SI 
0EBC    57                        PUSH        DI 
0EBD    55                        PUSH        BP 
0EBE    89 E5                     MOV         BP,SP 
0EC0    83 EC 08                  SUB         SP,0x0008 
0EC3    89 C6                     MOV         SI,AX 
0EC5    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0EC8    B1 03                     MOV         CL,0x03 
0ECA    8E DA                     MOV         DS,DX 
0ECC    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
0ECF    D3 F8                     SAR         AX,CL 
0ED1    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0ED4    C6 46 FE FF               MOV         byte ptr -0x2[BP],0xff 
0ED8    B0 0F                     MOV         AL,0x0f 
0EDA    BA D9 03                  MOV         DX,0x03d9 
0EDD    EE                        OUT         DX,AL 
0EDE    B0 0F                     MOV         AL,0x0f 
0EE0    BA DD 03                  MOV         DX,0x03dd 
0EE3    EE                        OUT         DX,AL 
0EE4    31 FF                     XOR         DI,DI 
0EE6    EB 25                     JMP         L$145 
0EE8                          L$144:
0EE8    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0EEB    30 E4                     XOR         AH,AH 
0EED    89 FB                     MOV         BX,DI 
0EEF    D1 E3                     SHL         BX,0x01 
0EF1    D1 E3                     SHL         BX,0x01 
0EF3    C5 14                     LDS         DX,dword ptr [SI] 
0EF5    01 D3                     ADD         BX,DX 
0EF7    8B 17                     MOV         DX,word ptr [BX] 
0EF9    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0EFC    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0EFF    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
0F02    89 C3                     MOV         BX,AX 
0F04    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0F07    9A 00 00 00 00            CALL        memset_ 
0F0C    47                        INC         DI 
0F0D                          L$145:
0F0D    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0F10    3B 7C 06                  CMP         DI,word ptr 0x6[SI] 
0F13    7C D3                     JL          L$144 
0F15                          L$146:
0F15    89 EC                     MOV         SP,BP 
0F17    5D                        POP         BP 
0F18    5F                        POP         DI 
0F19    5E                        POP         SI 
0F1A    59                        POP         CX 
0F1B    5B                        POP         BX 
0F1C    CB                        RETF        

Routine Size: 100 bytes,    Routine Base: Surf1512_TEXT + 0EB9

0F1D                          void far DrawSurface_4BPP_PC1512::ScrollScreen( int, int, int, int ):
0F1D    56                        PUSH        SI 
0F1E    57                        PUSH        DI 
0F1F    55                        PUSH        BP 
0F20    89 E5                     MOV         BP,SP 
0F22    83 EC 0C                  SUB         SP,0x000c 
0F25    89 C6                     MOV         SI,AX 
0F27    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0F2A    89 5E F6                  MOV         word ptr -0xa[BP],BX 
0F2D    89 4E F8                  MOV         word ptr -0x8[BP],CX 
0F30    B1 03                     MOV         CL,0x03 
0F32    D3 7E 0A                  SAR         word ptr 0xa[BP],CL 
0F35    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0F38    85 C0                     TEST        AX,AX 
0F3A    7E 5F                     JLE         L$151 
0F3C    89 DF                     MOV         DI,BX 
0F3E    EB 01                     JMP         L$148 
0F40                          L$147:
0F40    47                        INC         DI 
0F41                          L$148:
0F41    3B 7E F8                  CMP         DI,word ptr -0x8[BP] 
0F44    7D 53                     JGE         L$150 
0F46    C7 46 FE 00 00            MOV         word ptr -0x2[BP],0x0000 
0F4B                          L$149:
0F4B    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0F4E    BA DE 03                  MOV         DX,0x03de 
0F51    EE                        OUT         DX,AL 
0F52    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
0F55    36 8A 87 00 00            MOV         AL,byte ptr SS:char unsigned far planeBits[][BX] 
0F5A    BA DD 03                  MOV         DX,0x03dd 
0F5D    EE                        OUT         DX,AL 
0F5E    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0F61    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
0F64    01 FB                     ADD         BX,DI 
0F66    D1 E3                     SHL         BX,0x01 
0F68    D1 E3                     SHL         BX,0x01 
0F6A    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0F6D    C5 14                     LDS         DX,dword ptr [SI] 
0F6F    01 D3                     ADD         BX,DX 
0F71    8B 0F                     MOV         CX,word ptr [BX] 
0F73    89 4E F4                  MOV         word ptr -0xc[BP],CX 
0F76    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
0F79    89 FB                     MOV         BX,DI 
0F7B    D1 E3                     SHL         BX,0x01 
0F7D    D1 E3                     SHL         BX,0x01 
0F7F    01 D3                     ADD         BX,DX 
0F81    8B 07                     MOV         AX,word ptr [BX] 
0F83    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0F86    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
0F89    9A 00 00 00 00            CALL        memcpy_ 
0F8E    FF 46 FE                  INC         word ptr -0x2[BP] 
0F91    83 7E FE 04               CMP         word ptr -0x2[BP],0x0004 
0F95    7C B4                     JL          L$149 
0F97    EB A7                     JMP         L$147 
0F99                          L$150:
0F99    EB 5E                     JMP         L$154 
0F9B                          L$151:
0F9B    7D 5C                     JGE         L$154 
0F9D    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
0FA0                          L$152:
0FA0    4F                        DEC         DI 
0FA1    3B 7E F6                  CMP         DI,word ptr -0xa[BP] 
0FA4    7C 53                     JL          L$154 
0FA6    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
0FAB                          L$153:
0FAB    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
0FAE    BA DE 03                  MOV         DX,0x03de 
0FB1    EE                        OUT         DX,AL 
0FB2    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0FB5    36 8A 87 00 00            MOV         AL,byte ptr SS:char unsigned far planeBits[][BX] 
0FBA    BA DD 03                  MOV         DX,0x03dd 
0FBD    EE                        OUT         DX,AL 
0FBE    FF 76 0A                  PUSH        word ptr 0xa[BP] 
0FC1    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
0FC4    01 FB                     ADD         BX,DI 
0FC6    D1 E3                     SHL         BX,0x01 
0FC8    D1 E3                     SHL         BX,0x01 
0FCA    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0FCD    C5 04                     LDS         AX,dword ptr [SI] 
0FCF    01 C3                     ADD         BX,AX 
0FD1    8B 0F                     MOV         CX,word ptr [BX] 
0FD3    89 4E F4                  MOV         word ptr -0xc[BP],CX 
0FD6    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
0FD9    89 FB                     MOV         BX,DI 
0FDB    D1 E3                     SHL         BX,0x01 
0FDD    D1 E3                     SHL         BX,0x01 
0FDF    01 C3                     ADD         BX,AX 
0FE1    8B 07                     MOV         AX,word ptr [BX] 
0FE3    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0FE6    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
0FE9    9A 00 00 00 00            CALL        memcpy_ 
0FEE    FF 46 FC                  INC         word ptr -0x4[BP] 
0FF1    83 7E FC 04               CMP         word ptr -0x4[BP],0x0004 
0FF5    7C B4                     JL          L$153 
0FF7    EB A7                     JMP         L$152 
0FF9                          L$154:
0FF9    89 EC                     MOV         SP,BP 
0FFB    5D                        POP         BP 
0FFC    5F                        POP         DI 
0FFD    5E                        POP         SI 
0FFE    CA 04 00                  RETF        0x0004 

Routine Size: 228 bytes,    Routine Base: Surf1512_TEXT + 0F1D

1001                          void far DrawSurface_4BPP_PC1512::DrawCursor( MouseCursorData far *, int, int ):
1001    56                        PUSH        SI 
1002    57                        PUSH        DI 
1003    55                        PUSH        BP 
1004    89 E5                     MOV         BP,SP 
1006    83 EC 22                  SUB         SP,0x0022 
1009    89 C6                     MOV         SI,AX 
100B    89 56 FE                  MOV         word ptr -0x2[BP],DX 
100E    89 5E E2                  MOV         word ptr -0x1e[BP],BX 
1011    89 4E EC                  MOV         word ptr -0x14[BP],CX 
1014    8E DA                     MOV         DS,DX 
1016    C5 5C 0A                  LDS         BX,dword ptr 0xa[SI] 
1019    FF 5F 28                  CALL        dword ptr 0x28[BX] 
101C    8E D9                     MOV         DS,CX 
101E    8B 5E E2                  MOV         BX,word ptr -0x1e[BP] 
1021    8B 47 40                  MOV         AX,word ptr 0x40[BX] 
1024    29 46 0A                  SUB         word ptr 0xa[BP],AX 
1027    8B 47 42                  MOV         AX,word ptr 0x42[BX] 
102A    29 46 0C                  SUB         word ptr 0xc[BP],AX 
102D    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1030    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1033    89 84 CE 00               MOV         word ptr 0xce[SI],AX 
1037    85 C0                     TEST        AX,AX 
1039    7D 06                     JGE         L$155 
103B    C7 84 CE 00 00 00         MOV         word ptr 0xce[SI],0x0000 
1041                          L$155:
1041    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1044    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
1047    2D 18 00                  SUB         AX,0x0018 
104A    3B 84 CE 00               CMP         AX,word ptr 0xce[SI] 
104E    7D 04                     JGE         L$156 
1050    89 84 CE 00               MOV         word ptr 0xce[SI],AX 
1054                          L$156:
1054    B1 03                     MOV         CL,0x03 
1056    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1059    D3 BC CE 00               SAR         word ptr 0xce[SI],CL 
105D    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
1060    89 84 D0 00               MOV         word ptr 0xd0[SI],AX 
1064    85 C0                     TEST        AX,AX 
1066    7D 06                     JGE         L$157 
1068    C7 84 D0 00 00 00         MOV         word ptr 0xd0[SI],0x0000 
106E                          L$157:
106E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1071    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
1074    2D 10 00                  SUB         AX,0x0010 
1077    3B 84 D0 00               CMP         AX,word ptr 0xd0[SI] 
107B    7D 04                     JGE         L$158 
107D    89 84 D0 00               MOV         word ptr 0xd0[SI],AX 
1081                          L$158:
1081    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
1084    89 46 EA                  MOV         word ptr -0x16[BP],AX 
1087    8D 5C 0E                  LEA         BX,0xe[SI] 
108A    C7 46 F6 00 00            MOV         word ptr -0xa[BP],0x0000 
108F    EB 09                     JMP         L$160 
1091                          L$159:
1091    FF 46 F6                  INC         word ptr -0xa[BP] 
1094    83 7E F6 04               CMP         word ptr -0xa[BP],0x0004 
1098    7D 51                     JGE         L$162 
109A                          L$160:
109A    8A 46 F6                  MOV         AL,byte ptr -0xa[BP] 
109D    BA DE 03                  MOV         DX,0x03de 
10A0    EE                        OUT         DX,AL 
10A1    8A 4E F6                  MOV         CL,byte ptr -0xa[BP] 
10A4    B0 01                     MOV         AL,0x01 
10A6    D2 E0                     SHL         AL,CL 
10A8    BA DD 03                  MOV         DX,0x03dd 
10AB    EE                        OUT         DX,AL 
10AC    31 C0                     XOR         AX,AX 
10AE                          L$161:
10AE    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
10B1    8B 94 D0 00               MOV         DX,word ptr 0xd0[SI] 
10B5    01 C2                     ADD         DX,AX 
10B7    D1 E2                     SHL         DX,0x01 
10B9    D1 E2                     SHL         DX,0x01 
10BB    C5 3C                     LDS         DI,dword ptr [SI] 
10BD    01 D7                     ADD         DI,DX 
10BF    C5 15                     LDS         DX,dword ptr [DI] 
10C1    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
10C4    26 8B BC CE 00            MOV         DI,word ptr ES:0xce[SI] 
10C9    01 D7                     ADD         DI,DX 
10CB    8A 15                     MOV         DL,byte ptr [DI] 
10CD    8E 46 EA                  MOV         ES,word ptr -0x16[BP] 
10D0    26 88 17                  MOV         byte ptr ES:[BX],DL 
10D3    47                        INC         DI 
10D4    43                        INC         BX 
10D5    8A 15                     MOV         DL,byte ptr [DI] 
10D7    26 88 17                  MOV         byte ptr ES:[BX],DL 
10DA    47                        INC         DI 
10DB    43                        INC         BX 
10DC    8A 15                     MOV         DL,byte ptr [DI] 
10DE    06                        PUSH        ES 
10DF    1F                        POP         DS 
10E0    88 17                     MOV         byte ptr [BX],DL 
10E2    43                        INC         BX 
10E3    40                        INC         AX 
10E4    3D 10 00                  CMP         AX,0x0010 
10E7    7C C5                     JL          L$161 
10E9    EB A6                     JMP         L$159 
10EB                          L$162:
10EB    C7 46 F4 00 00            MOV         word ptr -0xc[BP],0x0000 
10F0    EB 0C                     JMP         L$164 
10F2                          L$163:
10F2    FF 46 F4                  INC         word ptr -0xc[BP] 
10F5    83 7E F4 04               CMP         word ptr -0xc[BP],0x0004 
10F9    7C 03                     JL          L$164 
10FB    E9 FB FE                  JMP         L$154 
10FE                          L$164:
10FE    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
1101    BA DE 03                  MOV         DX,0x03de 
1104    EE                        OUT         DX,AL 
1105    8A 4E F4                  MOV         CL,byte ptr -0xc[BP] 
1108    B0 01                     MOV         AL,0x01 
110A    D2 E0                     SHL         AL,CL 
110C    BA DD 03                  MOV         DX,0x03dd 
110F    EE                        OUT         DX,AL 
1110    C7 46 E8 10 00            MOV         word ptr -0x18[BP],0x0010 
1115    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
1118    89 46 E0                  MOV         word ptr -0x20[BP],AX 
111B    8B 5E E2                  MOV         BX,word ptr -0x1e[BP] 
111E    89 5E FC                  MOV         word ptr -0x4[BP],BX 
1121    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1124    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1127    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
112A    25 07 00                  AND         AX,0x0007 
112D    BA 08 00                  MOV         DX,0x0008 
1130    29 C2                     SUB         DX,AX 
1132    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
1136    7D 07                     JGE         L$165 
1138    C7 46 E6 00 00            MOV         word ptr -0x1a[BP],0x0000 
113D    EB 0A                     JMP         L$166 
113F                          L$165:
113F    B1 03                     MOV         CL,0x03 
1141    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1144    D3 FB                     SAR         BX,CL 
1146    89 5E E6                  MOV         word ptr -0x1a[BP],BX 
1149                          L$166:
1149    FF 4E E8                  DEC         word ptr -0x18[BP] 
114C    83 7E E8 FF               CMP         word ptr -0x18[BP],0xffff 
1150    74 A0                     JE          L$163 
1152    8B 5E E0                  MOV         BX,word ptr -0x20[BP] 
1155    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1158    3B 5C 06                  CMP         BX,word ptr 0x6[SI] 
115B    7D 95                     JGE         L$163 
115D    85 DB                     TEST        BX,BX 
115F    7D 03                     JGE         L$167 
1161    E9 36 02                  JMP         L$175 
1164                          L$167:
1164    D1 E3                     SHL         BX,0x01 
1166    D1 E3                     SHL         BX,0x01 
1168    C5 0C                     LDS         CX,dword ptr [SI] 
116A    01 CB                     ADD         BX,CX 
116C    C5 0F                     LDS         CX,dword ptr [BX] 
116E    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
1171    01 CB                     ADD         BX,CX 
1173    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
1176    89 7E EE                  MOV         word ptr -0x12[BP],DI 
1179    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
117C    89 4E F0                  MOV         word ptr -0x10[BP],CX 
117F    89 4E FA                  MOV         word ptr -0x6[BP],CX 
1182    83 C7 20                  ADD         DI,0x0020 
1185    89 7E F8                  MOV         word ptr -0x8[BP],DI 
1188    85 C0                     TEST        AX,AX 
118A    75 03                     JNE         L$168 
118C    E9 6A 01                  JMP         L$173 
118F                          L$168:
118F    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
1193    7C 5E                     JL          L$169 
1195    8E C1                     MOV         ES,CX 
1197    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
119A    26 8A 4D 01               MOV         CL,byte ptr ES:0x1[DI] 
119E    88 4E E4                  MOV         byte ptr -0x1c[BP],CL 
11A1    C6 46 E5 00               MOV         byte ptr -0x1b[BP],0x00 
11A5    88 C1                     MOV         CL,AL 
11A7    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
11AA    D3 FF                     SAR         DI,CL 
11AC    89 7E DE                  MOV         word ptr -0x22[BP],DI 
11AF    88 D1                     MOV         CL,DL 
11B1    BF FF 00                  MOV         DI,0x00ff 
11B4    D3 E7                     SHL         DI,CL 
11B6    89 F9                     MOV         CX,DI 
11B8    8B 7E DE                  MOV         DI,word ptr -0x22[BP] 
11BB    09 CF                     OR          DI,CX 
11BD    8A 0F                     MOV         CL,byte ptr [BX] 
11BF    88 4E E4                  MOV         byte ptr -0x1c[BP],CL 
11C2    C6 46 E5 00               MOV         byte ptr -0x1b[BP],0x00 
11C6    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
11C9    21 F9                     AND         CX,DI 
11CB    88 0F                     MOV         byte ptr [BX],CL 
11CD    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
11D0    26 8A 4D 01               MOV         CL,byte ptr ES:0x1[DI] 
11D4    88 4E E4                  MOV         byte ptr -0x1c[BP],CL 
11D7    C6 46 E5 00               MOV         byte ptr -0x1b[BP],0x00 
11DB    88 C1                     MOV         CL,AL 
11DD    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
11E0    D3 FF                     SAR         DI,CL 
11E2    8A 0F                     MOV         CL,byte ptr [BX] 
11E4    88 4E E4                  MOV         byte ptr -0x1c[BP],CL 
11E7    C6 46 E5 00               MOV         byte ptr -0x1b[BP],0x00 
11EB    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
11EE    09 F9                     OR          CX,DI 
11F0    88 0F                     MOV         byte ptr [BX],CL 
11F2    43                        INC         BX 
11F3                          L$169:
11F3    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
11F6    26 8B 4C 04               MOV         CX,word ptr ES:0x4[SI] 
11FA    83 E9 08                  SUB         CX,0x0008 
11FD    3B 4E 0A                  CMP         CX,word ptr 0xa[BP] 
1200    7F 03                     JG          L$170 
1202    E9 9E 00                  JMP         L$171 
1205                          L$170:
1205    C4 7E EE                  LES         DI,dword ptr -0x12[BP] 
1208    26 8A 4D 01               MOV         CL,byte ptr ES:0x1[DI] 
120C    88 4E E4                  MOV         byte ptr -0x1c[BP],CL 
120F    C6 46 E5 00               MOV         byte ptr -0x1b[BP],0x00 
1213    88 D1                     MOV         CL,DL 
1215    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
1218    D3 E7                     SHL         DI,CL 
121A    89 7E DE                  MOV         word ptr -0x22[BP],DI 
121D    88 C1                     MOV         CL,AL 
121F    BF FF 00                  MOV         DI,0x00ff 
1222    D3 FF                     SAR         DI,CL 
1224    89 F9                     MOV         CX,DI 
1226    8B 7E DE                  MOV         DI,word ptr -0x22[BP] 
1229    09 CF                     OR          DI,CX 
122B    8A 0F                     MOV         CL,byte ptr [BX] 
122D    88 4E E4                  MOV         byte ptr -0x1c[BP],CL 
1230    C6 46 E5 00               MOV         byte ptr -0x1b[BP],0x00 
1234    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
1237    21 F9                     AND         CX,DI 
1239    88 0F                     MOV         byte ptr [BX],CL 
123B    B1 08                     MOV         CL,0x08 
123D    28 C1                     SUB         CL,AL 
123F    C4 7E F8                  LES         DI,dword ptr -0x8[BP] 
1242    26 8A 6D 01               MOV         CH,byte ptr ES:0x1[DI] 
1246    D2 E5                     SHL         CH,CL 
1248    08 2F                     OR          byte ptr [BX],CH 
124A    C4 7E EE                  LES         DI,dword ptr -0x12[BP] 
124D    26 8A 0D                  MOV         CL,byte ptr ES:[DI] 
1250    88 4E E4                  MOV         byte ptr -0x1c[BP],CL 
1253    C6 46 E5 00               MOV         byte ptr -0x1b[BP],0x00 
1257    88 C1                     MOV         CL,AL 
1259    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
125C    D3 FF                     SAR         DI,CL 
125E    89 7E DE                  MOV         word ptr -0x22[BP],DI 
1261    88 D1                     MOV         CL,DL 
1263    BF FF 00                  MOV         DI,0x00ff 
1266    D3 E7                     SHL         DI,CL 
1268    89 F9                     MOV         CX,DI 
126A    8B 7E DE                  MOV         DI,word ptr -0x22[BP] 
126D    09 CF                     OR          DI,CX 
126F    8A 0F                     MOV         CL,byte ptr [BX] 
1271    88 4E E4                  MOV         byte ptr -0x1c[BP],CL 
1274    C6 46 E5 00               MOV         byte ptr -0x1b[BP],0x00 
1278    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
127B    21 F9                     AND         CX,DI 
127D    88 0F                     MOV         byte ptr [BX],CL 
127F    C4 7E F8                  LES         DI,dword ptr -0x8[BP] 
1282    26 8A 0D                  MOV         CL,byte ptr ES:[DI] 
1285    88 4E E4                  MOV         byte ptr -0x1c[BP],CL 
1288    C6 46 E5 00               MOV         byte ptr -0x1b[BP],0x00 
128C    88 C1                     MOV         CL,AL 
128E    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
1291    D3 FF                     SAR         DI,CL 
1293    8A 0F                     MOV         CL,byte ptr [BX] 
1295    88 4E E4                  MOV         byte ptr -0x1c[BP],CL 
1298    C6 46 E5 00               MOV         byte ptr -0x1b[BP],0x00 
129C    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
129F    09 F9                     OR          CX,DI 
12A1    88 0F                     MOV         byte ptr [BX],CL 
12A3                          L$171:
12A3    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
12A6    26 8B 4C 04               MOV         CX,word ptr ES:0x4[SI] 
12AA    83 E9 10                  SUB         CX,0x0010 
12AD    3B 4E 0A                  CMP         CX,word ptr 0xa[BP] 
12B0    7E 44                     JLE         L$172 
12B2    C4 7E EE                  LES         DI,dword ptr -0x12[BP] 
12B5    26 8A 0D                  MOV         CL,byte ptr ES:[DI] 
12B8    88 4E E4                  MOV         byte ptr -0x1c[BP],CL 
12BB    C6 46 E5 00               MOV         byte ptr -0x1b[BP],0x00 
12BF    88 D1                     MOV         CL,DL 
12C1    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
12C4    D3 E7                     SHL         DI,CL 
12C6    89 7E DE                  MOV         word ptr -0x22[BP],DI 
12C9    88 C1                     MOV         CL,AL 
12CB    BF FF 00                  MOV         DI,0x00ff 
12CE    D3 FF                     SAR         DI,CL 
12D0    89 F9                     MOV         CX,DI 
12D2    8B 7E DE                  MOV         DI,word ptr -0x22[BP] 
12D5    09 CF                     OR          DI,CX 
12D7    43                        INC         BX 
12D8    8A 0F                     MOV         CL,byte ptr [BX] 
12DA    88 4E E4                  MOV         byte ptr -0x1c[BP],CL 
12DD    C6 46 E5 00               MOV         byte ptr -0x1b[BP],0x00 
12E1    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
12E4    21 F9                     AND         CX,DI 
12E6    88 0F                     MOV         byte ptr [BX],CL 
12E8    B1 08                     MOV         CL,0x08 
12EA    28 C1                     SUB         CL,AL 
12EC    C4 7E F8                  LES         DI,dword ptr -0x8[BP] 
12EF    26 8A 2D                  MOV         CH,byte ptr ES:[DI] 
12F2    D2 E5                     SHL         CH,CL 
12F4    08 2F                     OR          byte ptr [BX],CH 
12F6                          L$172:
12F6    E9 A1 00                  JMP         L$175 
12F9                          L$173:
12F9    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
12FD    7C 43                     JL          L$174 
12FF    8E C1                     MOV         ES,CX 
1301    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
1304    26 8A 4D 01               MOV         CL,byte ptr ES:0x1[DI] 
1308    88 4E E4                  MOV         byte ptr -0x1c[BP],CL 
130B    88 46 E5                  MOV         byte ptr -0x1b[BP],AL 
130E    88 C1                     MOV         CL,AL 
1310    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
1313    D3 FF                     SAR         DI,CL 
1315    89 7E DE                  MOV         word ptr -0x22[BP],DI 
1318    8A 0F                     MOV         CL,byte ptr [BX] 
131A    88 4E E4                  MOV         byte ptr -0x1c[BP],CL 
131D    88 46 E5                  MOV         byte ptr -0x1b[BP],AL 
1320    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
1323    22 4E DE                  AND         CL,byte ptr -0x22[BP] 
1326    88 0F                     MOV         byte ptr [BX],CL 
1328    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
132B    26 8A 4D 01               MOV         CL,byte ptr ES:0x1[DI] 
132F    88 4E E4                  MOV         byte ptr -0x1c[BP],CL 
1332    88 46 E5                  MOV         byte ptr -0x1b[BP],AL 
1335    88 C1                     MOV         CL,AL 
1337    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
133A    D3 FF                     SAR         DI,CL 
133C    8A 0F                     MOV         CL,byte ptr [BX] 
133E    09 F9                     OR          CX,DI 
1340    88 0F                     MOV         byte ptr [BX],CL 
1342                          L$174:
1342    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
1345    26 8B 4C 04               MOV         CX,word ptr ES:0x4[SI] 
1349    83 E9 08                  SUB         CX,0x0008 
134C    3B 4E 0A                  CMP         CX,word ptr 0xa[BP] 
134F    7E 49                     JLE         L$175 
1351    C4 7E EE                  LES         DI,dword ptr -0x12[BP] 
1354    26 8A 0D                  MOV         CL,byte ptr ES:[DI] 
1357    88 4E E4                  MOV         byte ptr -0x1c[BP],CL 
135A    C6 46 E5 00               MOV         byte ptr -0x1b[BP],0x00 
135E    88 C1                     MOV         CL,AL 
1360    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
1363    D3 FF                     SAR         DI,CL 
1365    43                        INC         BX 
1366    8A 0F                     MOV         CL,byte ptr [BX] 
1368    88 4E E4                  MOV         byte ptr -0x1c[BP],CL 
136B    C6 46 E5 00               MOV         byte ptr -0x1b[BP],0x00 
136F    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
1372    21 F9                     AND         CX,DI 
1374    88 0F                     MOV         byte ptr [BX],CL 
1376    C4 7E F8                  LES         DI,dword ptr -0x8[BP] 
1379    26 8A 0D                  MOV         CL,byte ptr ES:[DI] 
137C    88 4E E4                  MOV         byte ptr -0x1c[BP],CL 
137F    C6 46 E5 00               MOV         byte ptr -0x1b[BP],0x00 
1383    88 C1                     MOV         CL,AL 
1385    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
1388    D3 FF                     SAR         DI,CL 
138A    8A 0F                     MOV         CL,byte ptr [BX] 
138C    88 4E E4                  MOV         byte ptr -0x1c[BP],CL 
138F    C6 46 E5 00               MOV         byte ptr -0x1b[BP],0x00 
1393    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
1396    09 F9                     OR          CX,DI 
1398    88 0F                     MOV         byte ptr [BX],CL 
139A                          L$175:
139A    83 46 FC 02               ADD         word ptr -0x4[BP],0x0002 
139E    FF 46 E0                  INC         word ptr -0x20[BP] 
13A1    E9 A5 FD                  JMP         L$166 

Routine Size: 931 bytes,    Routine Base: Surf1512_TEXT + 1001

13A4                          void far DrawSurface_4BPP_PC1512::HideCursor():
13A4    53                        PUSH        BX 
13A5    51                        PUSH        CX 
13A6    56                        PUSH        SI 
13A7    57                        PUSH        DI 
13A8    55                        PUSH        BP 
13A9    89 E5                     MOV         BP,SP 
13AB    83 EC 06                  SUB         SP,0x0006 
13AE    89 C3                     MOV         BX,AX 
13B0    89 56 FA                  MOV         word ptr -0x6[BP],DX 
13B3    8E DA                     MOV         DS,DX 
13B5    83 BF CE 00 00            CMP         word ptr 0xce[BX],0x0000 
13BA    7D 03                     JGE         L$177 
13BC                          L$176:
13BC    E9 56 FB                  JMP         L$146 
13BF                          L$177:
13BF    89 D0                     MOV         AX,DX 
13C1    89 56 FC                  MOV         word ptr -0x4[BP],DX 
13C4    8D 77 0E                  LEA         SI,0xe[BX] 
13C7    31 D0                     XOR         AX,DX 
13C9    89 46 FE                  MOV         word ptr -0x2[BP],AX 
13CC    EB 09                     JMP         L$179 
13CE                          L$178:
13CE    FF 46 FE                  INC         word ptr -0x2[BP] 
13D1    83 7E FE 04               CMP         word ptr -0x2[BP],0x0004 
13D5    7D 50                     JGE         L$181 
13D7                          L$179:
13D7    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
13DA    BA DE 03                  MOV         DX,0x03de 
13DD    EE                        OUT         DX,AL 
13DE    8A 4E FE                  MOV         CL,byte ptr -0x2[BP] 
13E1    B0 01                     MOV         AL,0x01 
13E3    D2 E0                     SHL         AL,CL 
13E5    BA DD 03                  MOV         DX,0x03dd 
13E8    EE                        OUT         DX,AL 
13E9    31 C0                     XOR         AX,AX 
13EB                          L$180:
13EB    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
13EE    8B BF D0 00               MOV         DI,word ptr 0xd0[BX] 
13F2    01 C7                     ADD         DI,AX 
13F4    D1 E7                     SHL         DI,0x01 
13F6    D1 E7                     SHL         DI,0x01 
13F8    C5 17                     LDS         DX,dword ptr [BX] 
13FA    01 D7                     ADD         DI,DX 
13FC    C5 15                     LDS         DX,dword ptr [DI] 
13FE    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1401    26 8B BF CE 00            MOV         DI,word ptr ES:0xce[BX] 
1406    01 D7                     ADD         DI,DX 
1408    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
140B    26 8A 14                  MOV         DL,byte ptr ES:[SI] 
140E    88 15                     MOV         byte ptr [DI],DL 
1410    46                        INC         SI 
1411    47                        INC         DI 
1412    26 8A 14                  MOV         DL,byte ptr ES:[SI] 
1415    88 15                     MOV         byte ptr [DI],DL 
1417    46                        INC         SI 
1418    47                        INC         DI 
1419    26 8A 14                  MOV         DL,byte ptr ES:[SI] 
141C    88 15                     MOV         byte ptr [DI],DL 
141E    46                        INC         SI 
141F    40                        INC         AX 
1420    3D 10 00                  CMP         AX,0x0010 
1423    7C C6                     JL          L$180 
1425    EB A7                     JMP         L$178 
1427                          L$181:
1427    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
142A    C7 87 CE 00 FF FF         MOV         word ptr 0xce[BX],0xffff 
1430    EB 8A                     JMP         L$176 

Routine Size: 142 bytes,    Routine Base: Surf1512_TEXT + 13A4

No disassembly errors

List of external references

SYMBOL
-------
char unsigned far planeBits[]
			00D7 01FA 031B 0594 0900 0A25 0C7F 0F58 0FB8 
memcpy_			0F8A 0FEA 
memset_			0F08 
void (far * const far __vftbl[])()
			0011 0016 
void (far * const far __vftbl[])()
			001B 0020 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			08BE 0916 09E5 0A3E 
void far * far operator new []( int unsigned )
			002A 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000004 bytes
0000                          char unsigned far planeBits[]:
0000    01 02 04 08                                     ....

Segment: _BSS PARA USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Surf1512_DATA1 PARA USE16 00000000 bytes

File contains no line numbers.
Comdat: void far DrawSurface::ScrollScreen( int, int, int, int ) SEGMENT ANY 'Surf1512_TEXT' 00000007 bytes
0000                          L$182:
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
Comdat: void far DrawSurface::DrawCursor( MouseCursorData far *, int, int ) SEGMENT ANY 'Surf1512_TEXT' 00000007 bytes
0000                          L$183:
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
Comdat: void far DrawSurface::HideCursor() SEGMENT ANY 'Surf1512_TEXT' 00000001 bytes
0000                          L$184:
0000                          void far DrawSurface::HideCursor():
0000    CB                        RETF        

Routine Size: 1 bytes,    Routine Base: W?HideCursor$:DrawSurface$f()v + 0000

No disassembly errors

List of external references

SYMBOL
-------

Segment: Surf1512_DATA2 BYTE USE16 0000006C bytes
0000                          L$185:
0000    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
0010    72 66 31 35 31 32 2E 63 70 70 00                rf1512.cpp.
001B                          L$186:
001B    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
002B    72 66 31 35 31 32 2E 63 70 70 00                rf1512.cpp.
0036                          L$187:
0036    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
0046    72 66 31 35 31 32 2E 63 70 70 00                rf1512.cpp.
0051                          L$188:
0051    2E 2E 5C 2E 2E 5C 73 72 63 5C 44 4F 53 5C 53 75 ..\..\src\DOS\Su
0061    72 66 31 35 31 32 2E 63 70 70 00                rf1512.cpp.

Comdat: char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] SEGMENT ANY 'DGROUP:_DATA' 00000008 bytes
0000                          char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]:
0000    61 6D 70 3B 00 00 00 00                         amp;....

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Surf1512_DATA1' 00000030 bytes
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
0024    00 00 00 00                                     DD	L$182
0028    00 00 00 00                                     DD	L$183
002C    00 00 00 00                                     DD	L$184

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Surf1512_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far DrawSurface_4BPP_PC1512::Clear()
0008    00 00 00 00                                     DD	void far DrawSurface_4BPP_PC1512::HLine( DrawContext far &, int, int, int, char unsigned )
000C    00 00 00 00                                     DD	void far DrawSurface_4BPP_PC1512::VLine( DrawContext far &, int, int, int, char unsigned )
0010    00 00 00 00                                     DD	void far DrawSurface_4BPP_PC1512::FillRect( DrawContext far &, int, int, int, int, char unsigned )
0014    00 00 00 00                                     DD	void far DrawSurface_4BPP_PC1512::InvertRect( DrawContext far &, int, int, int, int )
0018    00 00 00 00                                     DD	void far DrawSurface_4BPP_PC1512::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type )
001C    00 00 00 00                                     DD	void far DrawSurface_4BPP_PC1512::BlitImage( DrawContext far &, Image far *, int, int )
0020    00 00 00 00                                     DD	void far DrawSurface_4BPP_PC1512::VerticalScrollBar( DrawContext far &, int, int, int, int, int )
0024    00 00 00 00                                     DD	void far DrawSurface_4BPP_PC1512::ScrollScreen( int, int, int, int )
0028    00 00 00 00                                     DD	void far DrawSurface_4BPP_PC1512::DrawCursor( MouseCursorData far *, int, int )
002C    00 00 00 00                                     DD	void far DrawSurface_4BPP_PC1512::HideCursor()

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'Surf1512_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$189 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$190 
0018                          L$189:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$191 
0026                          L$190:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$191:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'Surf1512_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$192 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$193 
0018                          L$192:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$194 
0026                          L$193:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$194:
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

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
far DrawSurface_4BPP_PC1512::DrawSurface_4BPP_PC1512( int, int )
			Surf1512_TEXT		00000000
void far DrawSurface_4BPP_PC1512::BlitImage( DrawContext far &, Image far *, int, int )
			Surf1512_TEXT		000007DC
void far DrawSurface_4BPP_PC1512::Clear()
			Surf1512_TEXT		00000EB9
void far DrawSurface_4BPP_PC1512::DrawCursor( MouseCursorData far *, int, int )
			Surf1512_TEXT		00001001
void far DrawSurface_4BPP_PC1512::DrawString( DrawContext far &, Font far *, char const far *, int, int, char unsigned, FontStyle::Type )
			Surf1512_TEXT		000003D4
void far DrawSurface_4BPP_PC1512::FillRect( DrawContext far &, int, int, int, int, char unsigned )
			Surf1512_TEXT		00000272
void far DrawSurface_4BPP_PC1512::HideCursor()
			Surf1512_TEXT		000013A4
void far DrawSurface_4BPP_PC1512::HLine( DrawContext far &, int, int, int, char unsigned )
			Surf1512_TEXT		00000046
void far DrawSurface_4BPP_PC1512::InvertRect( DrawContext far &, int, int, int, int )
			Surf1512_TEXT		00000BD8
void far DrawSurface_4BPP_PC1512::ScrollScreen( int, int, int, int )
			Surf1512_TEXT		00000F1D
void far DrawSurface_4BPP_PC1512::VerticalScrollBar( DrawContext far &, int, int, int, int, int )
			Surf1512_TEXT		00000CDD
void far DrawSurface_4BPP_PC1512::VLine( DrawContext far &, int, int, int, char unsigned )
			Surf1512_TEXT		00000175
