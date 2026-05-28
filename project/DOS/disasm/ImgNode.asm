Module: F:\DOS\MICROWEB\dev\src\Nodes\ImgNode.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: ImgNode_TEXT BYTE USE16 00001ABA bytes
0000                          bool far CanReuseImageState( ImageNode::Data far * ):
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    8A 47 32                  MOV         AL,byte ptr 0x32[BX] 
0008    3C 03                     CMP         AL,0x03 
000A    74 04                     JE          L$1 
000C    3C 05                     CMP         AL,0x05 
000E    75 04                     JNE         L$2 
0010                          L$1:
0010    B0 01                     MOV         AL,0x01 
0012    5B                        POP         BX 
0013    C3                        RET         
0014                          L$2:
0014    30 C0                     XOR         AL,AL 
0016    5B                        POP         BX 
0017    C3                        RET         
0018                          bool far IsJpegSource( char const far * ):
0018    53                        PUSH        BX 
0019    51                        PUSH        CX 
001A    56                        PUSH        SI 
001B    57                        PUSH        DI 
001C    55                        PUSH        BP 
001D    89 E5                     MOV         BP,SP 
001F    50                        PUSH        AX 
0020    89 C3                     MOV         BX,AX 
0022    89 D1                     MOV         CX,DX 
0024    85 D2                     TEST        DX,DX 
0026    75 04                     JNE         L$3 
0028    85 C0                     TEST        AX,AX 
002A    74 11                     JE          L$4 
002C                          L$3:
002C    9A 00 00 00 00            CALL        strlen_ 
0031    89 CA                     MOV         DX,CX 
0033    89 DF                     MOV         DI,BX 
0035    01 C7                     ADD         DI,AX 
0037    89 DE                     MOV         SI,BX 
0039    8E D9                     MOV         DS,CX 
003B    EB 04                     JMP         L$6 
003D                          L$4:
003D    E9 78 00                  JMP         L$15 
0040                          L$5:
0040    46                        INC         SI 
0041                          L$6:
0041    39 FE                     CMP         SI,DI 
0043    73 0E                     JAE         L$8 
0045    8A 04                     MOV         AL,byte ptr [SI] 
0047    3C 3F                     CMP         AL,0x3f 
0049    74 04                     JE          L$7 
004B    3C 23                     CMP         AL,0x23 
004D    75 F1                     JNE         L$5 
004F                          L$7:
004F    89 F7                     MOV         DI,SI 
0051    8C DA                     MOV         DX,DS 
0053                          L$8:
0053    89 FE                     MOV         SI,DI 
0055    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0058    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
005B                          L$9:
005B    39 DE                     CMP         SI,BX 
005D    76 59                     JBE         L$15 
005F    4E                        DEC         SI 
0060    8A 04                     MOV         AL,byte ptr [SI] 
0062    3C 2E                     CMP         AL,0x2e 
0064    75 4A                     JNE         L$14 
0066    46                        INC         SI 
0067    89 F8                     MOV         AX,DI 
0069    29 F0                     SUB         AX,SI 
006B    3D 03 00                  CMP         AX,0x0003 
006E    75 14                     JNE         L$10 
0070    50                        PUSH        AX 
0071    BB 00 00                  MOV         BX,offset L$304 
0074    B9 00 00                  MOV         CX,ImgNode_DATA2 
0077    89 F0                     MOV         AX,SI 
0079    8C DA                     MOV         DX,DS 
007B    9A 00 00 00 00            CALL        strnicmp_ 
0080    85 C0                     TEST        AX,AX 
0082    74 1E                     JE          L$11 
0084                          L$10:
0084    89 F8                     MOV         AX,DI 
0086    29 F0                     SUB         AX,SI 
0088    3D 04 00                  CMP         AX,0x0004 
008B    75 1F                     JNE         L$13 
008D    50                        PUSH        AX 
008E    BB 04 00                  MOV         BX,offset L$305 
0091    B9 00 00                  MOV         CX,ImgNode_DATA2 
0094    89 F0                     MOV         AX,SI 
0096    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0099    9A 00 00 00 00            CALL        strnicmp_ 
009E    85 C0                     TEST        AX,AX 
00A0    75 0A                     JNE         L$13 
00A2                          L$11:
00A2    B0 01                     MOV         AL,0x01 
00A4                          L$12:
00A4    89 EC                     MOV         SP,BP 
00A6    5D                        POP         BP 
00A7    5F                        POP         DI 
00A8    5E                        POP         SI 
00A9    59                        POP         CX 
00AA    5B                        POP         BX 
00AB    C3                        RET         
00AC                          L$13:
00AC    30 C0                     XOR         AL,AL 
00AE    EB F4                     JMP         L$12 
00B0                          L$14:
00B0    3C 2F                     CMP         AL,0x2f 
00B2    74 04                     JE          L$15 
00B4    3C 5C                     CMP         AL,0x5c 
00B6    75 A3                     JNE         L$9 
00B8                          L$15:
00B8    30 C0                     XOR         AL,AL 
00BA    EB E8                     JMP         L$12 
00BC                          bool far IsJpegStartOfFrameMarker( char unsigned ):
00BC    3C C0                     CMP         AL,0xc0 
00BE    72 04                     JB          L$16 
00C0    3C C3                     CMP         AL,0xc3 
00C2    76 18                     JBE         L$19 
00C4                          L$16:
00C4    3C C5                     CMP         AL,0xc5 
00C6    72 04                     JB          L$17 
00C8    3C C7                     CMP         AL,0xc7 
00CA    76 10                     JBE         L$19 
00CC                          L$17:
00CC    3C C9                     CMP         AL,0xc9 
00CE    72 04                     JB          L$18 
00D0    3C CB                     CMP         AL,0xcb 
00D2    76 08                     JBE         L$19 
00D4                          L$18:
00D4    3C CD                     CMP         AL,0xcd 
00D6    72 07                     JB          L$20 
00D8    3C CF                     CMP         AL,0xcf 
00DA    77 03                     JA          L$20 
00DC                          L$19:
00DC    B0 01                     MOV         AL,0x01 
00DE    C3                        RET         
00DF                          L$20:
00DF    30 C0                     XOR         AL,AL 
00E1    C3                        RET         
00E2                          bool far IsJpegLoad( ImageNode::Data far *, LoadTask far & ):
00E2    56                        PUSH        SI 
00E3    57                        PUSH        DI 
00E4    89 C6                     MOV         SI,AX 
00E6    89 D7                     MOV         DI,DX 
00E8    8E D9                     MOV         DS,CX 
00EA    80 BF 00 02 01            CMP         byte ptr 0x200[BX],0x01 
00EF    75 34                     JNE         L$23 
00F1    8B 97 02 02               MOV         DX,word ptr 0x202[BX] 
00F5    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
00F9    85 C0                     TEST        AX,AX 
00FB    75 04                     JNE         L$21 
00FD    85 D2                     TEST        DX,DX 
00FF    74 24                     JE          L$23 
0101                          L$21:
0101    89 D0                     MOV         AX,DX 
0103    8B 97 04 02               MOV         DX,word ptr 0x204[BX] 
0107    05 5F 06                  ADD         AX,0x065f 
010A    85 D2                     TEST        DX,DX 
010C    75 04                     JNE         L$22 
010E    85 C0                     TEST        AX,AX 
0110    74 13                     JE          L$23 
0112                          L$22:
0112    BB 0A 00                  MOV         BX,0x000a 
0115    53                        PUSH        BX 
0116    BB 09 00                  MOV         BX,offset L$306 
0119    B9 00 00                  MOV         CX,ImgNode_DATA2 
011C    9A 00 00 00 00            CALL        strnicmp_ 
0121    85 C0                     TEST        AX,AX 
0123    74 0F                     JE          L$24 
0125                          L$23:
0125    8E DF                     MOV         DS,DI 
0127    8B 44 2A                  MOV         AX,word ptr 0x2a[SI] 
012A    8B 54 2C                  MOV         DX,word ptr 0x2c[SI] 
012D    E8 00 00                  CALL        bool far IsJpegSource( char const far * ) 
0130    84 C0                     TEST        AL,AL 
0132    74 02                     JE          L$25 
0134                          L$24:
0134    B0 01                     MOV         AL,0x01 
0136                          L$25:
0136    5F                        POP         DI 
0137    5E                        POP         SI 
0138    C3                        RET         

Routine Size: 313 bytes,    Routine Base: ImgNode_TEXT + 0000

0139                          far ImageNode::ImageNode():
0139    53                        PUSH        BX 
013A    89 C3                     MOV         BX,AX 
013C    8E DA                     MOV         DS,DX 
013E    C7 47 04 00 00            MOV         word ptr 0x4[BX],0x0000 
0143    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
0148    C7 47 08 00 00            MOV         word ptr 0x8[BX],0x0000 
014D    C7 47 0A 00 00            MOV         word ptr 0xa[BX],0x0000 
0152    C7 47 0C 00 00            MOV         word ptr 0xc[BX],0x0000 
0157    C7 07 04 00               MOV         word ptr [BX],offset void (far * const far __vftbl[])()+0x4 
015B    C7 47 02 00 00            MOV         word ptr 0x2[BX],seg void (far * const far __vftbl[])() 
0160    5B                        POP         BX 
0161    CB                        RETF        

Routine Size: 41 bytes,    Routine Base: ImgNode_TEXT + 0139

0162                          void far ImageNode::ResetJpegDimensionScanner():
0162    53                        PUSH        BX 
0163    89 C3                     MOV         BX,AX 
0165    8E DA                     MOV         DS,DX 
0167    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
016C    C7 47 08 00 00            MOV         word ptr 0x8[BX],0x0000 
0171    C7 47 0A 00 00            MOV         word ptr 0xa[BX],0x0000 
0176    C7 47 0C 00 00            MOV         word ptr 0xc[BX],0x0000 
017B    5B                        POP         BX 
017C    CB                        RETF        
017D                          L$26:
017D    AE 01                                           DW	offset L$27
017F    C1 01                                           DW	offset L$30
0181    C9 01                                           DW	offset L$31
0183    D3 01                                           DW	offset L$32
0185    1B 02                                           DW	offset L$42
0187    48 02                                           DW	offset L$45
0189    7E 02                                           DW	offset L$49
018B    92 02                                           DW	offset L$51
018D    A5 02                                           DW	offset L$53
018F    B6 02                                           DW	offset L$54
0191    C5 02                                           DW	offset L$55
0193    D6 02                                           DW	offset L$56
0195    25 03                                           DW	offset L$59
0197    35 03                                           DW	offset L$61

Routine Size: 55 bytes,    Routine Base: ImgNode_TEXT + 0162

0199                          char unsigned far ImageNode::ScanJpegDimensions( Image far *, char unsigned far *, int unsigned ):
0199    56                        PUSH        SI 
019A    57                        PUSH        DI 
019B    55                        PUSH        BP 
019C    89 E5                     MOV         BP,SP 
019E    50                        PUSH        AX 
019F    50                        PUSH        AX 
01A0    89 C6                     MOV         SI,AX 
01A2    89 56 FE                  MOV         word ptr -0x2[BP],DX 
01A5    89 DF                     MOV         DI,BX 
01A7    89 4E FC                  MOV         word ptr -0x4[BP],CX 
01AA    31 D2                     XOR         DX,DX 
01AC    EB 32                     JMP         L$35 
01AE                          L$27:
01AE    3C FF                     CMP         AL,0xff 
01B0    75 04                     JNE         L$28 
01B2    B0 01                     MOV         AL,0x01 
01B4    EB 02                     JMP         L$29 
01B6                          L$28:
01B6    B0 0D                     MOV         AL,0x0d 
01B8                          L$29:
01B8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01BB    88 44 06                  MOV         byte ptr 0x6[SI],AL 
01BE    E9 68 01                  JMP         L$60 
01C1                          L$30:
01C1    3C D8                     CMP         AL,0xd8 
01C3    75 F1                     JNE         L$28 
01C5    B0 02                     MOV         AL,0x02 
01C7    EB EF                     JMP         L$29 
01C9                          L$31:
01C9    3C FF                     CMP         AL,0xff 
01CB    75 5B                     JNE         L$43 
01CD    C6 44 06 03               MOV         byte ptr 0x6[SI],0x03 
01D1    EB 0C                     JMP         L$34 
01D3                          L$32:
01D3    3C FF                     CMP         AL,0xff 
01D5    74 51                     JE          L$43 
01D7    84 C0                     TEST        AL,AL 
01D9    75 0D                     JNE         L$36 
01DB                          L$33:
01DB    C6 44 06 02               MOV         byte ptr 0x6[SI],0x02 
01DF                          L$34:
01DF    42                        INC         DX 
01E0                          L$35:
01E0    3B 56 0E                  CMP         DX,word ptr 0xe[BP] 
01E3    72 46                     JB          L$44 
01E5    E9 51 01                  JMP         L$62 
01E8                          L$36:
01E8    88 44 07                  MOV         byte ptr 0x7[SI],AL 
01EB    3C D9                     CMP         AL,0xd9 
01ED    74 04                     JE          L$37 
01EF    3C DA                     CMP         AL,0xda 
01F1    75 0A                     JNE         L$39 
01F3                          L$37:
01F3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01F6                          L$38:
01F6    C6 44 06 0D               MOV         byte ptr 0x6[SI],0x0d 
01FA    E9 38 01                  JMP         L$61 
01FD                          L$39:
01FD    3C D8                     CMP         AL,0xd8 
01FF    74 0C                     JE          L$40 
0201    3C 01                     CMP         AL,0x01 
0203    74 08                     JE          L$40 
0205    3C D0                     CMP         AL,0xd0 
0207    72 09                     JB          L$41 
0209    3C D7                     CMP         AL,0xd7 
020B    77 05                     JA          L$41 
020D                          L$40:
020D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0210    EB C9                     JMP         L$33 
0212                          L$41:
0212    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0215    C6 44 06 04               MOV         byte ptr 0x6[SI],0x04 
0219    EB C4                     JMP         L$34 
021B                          L$42:
021B    88 44 09                  MOV         byte ptr 0x9[SI],AL 
021E    C6 44 08 00               MOV         byte ptr 0x8[SI],0x00 
0222    C6 44 06 05               MOV         byte ptr 0x6[SI],0x05 
0226    EB B7                     JMP         L$34 
0228                          L$43:
0228    E9 FE 00                  JMP         L$60 
022B                          L$44:
022B    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
022E    01 D3                     ADD         BX,DX 
0230    8A 07                     MOV         AL,byte ptr [BX] 
0232    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0235    8A 64 06                  MOV         AH,byte ptr 0x6[SI] 
0238    80 FC 0D                  CMP         AH,0x0d 
023B    77 EB                     JA          L$43 
023D    88 E3                     MOV         BL,AH 
023F    30 FF                     XOR         BH,BH 
0241    D1 E3                     SHL         BX,0x01 
0243    2E FF A7 7D 01            JMP         word ptr CS:L$26[BX] 
0248                          L$45:
0248    30 E4                     XOR         AH,AH 
024A    09 44 08                  OR          word ptr 0x8[SI],AX 
024D    83 7C 08 02               CMP         word ptr 0x8[SI],0x0002 
0251    72 A3                     JB          L$38 
0253    83 6C 08 02               SUB         word ptr 0x8[SI],0x0002 
0257    8A 44 07                  MOV         AL,byte ptr 0x7[SI] 
025A    E8 00 00                  CALL        bool far IsJpegStartOfFrameMarker( char unsigned ) 
025D    84 C0                     TEST        AL,AL 
025F    74 0A                     JE          L$46 
0261    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0264    C6 44 06 07               MOV         byte ptr 0x6[SI],0x07 
0268    E9 74 FF                  JMP         L$34 
026B                          L$46:
026B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
026E    83 7C 08 00               CMP         word ptr 0x8[SI],0x0000 
0272    75 03                     JNE         L$48 
0274                          L$47:
0274    E9 64 FF                  JMP         L$33 
0277                          L$48:
0277    C6 44 06 06               MOV         byte ptr 0x6[SI],0x06 
027B    E9 61 FF                  JMP         L$34 
027E                          L$49:
027E    83 7C 08 00               CMP         word ptr 0x8[SI],0x0000 
0282    76 03                     JBE         L$50 
0284    FF 4C 08                  DEC         word ptr 0x8[SI] 
0287                          L$50:
0287    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
028A    83 7C 08 00               CMP         word ptr 0x8[SI],0x0000 
028E    75 98                     JNE         L$43 
0290    EB E2                     JMP         L$47 
0292                          L$51:
0292    83 7C 08 05               CMP         word ptr 0x8[SI],0x0005 
0296    73 03                     JAE         L$52 
0298    E9 5B FF                  JMP         L$38 
029B                          L$52:
029B    FF 4C 08                  DEC         word ptr 0x8[SI] 
029E    C6 44 06 08               MOV         byte ptr 0x6[SI],0x08 
02A2    E9 3A FF                  JMP         L$34 
02A5                          L$53:
02A5    88 44 0D                  MOV         byte ptr 0xd[SI],AL 
02A8    C6 44 0C 00               MOV         byte ptr 0xc[SI],0x00 
02AC    FF 4C 08                  DEC         word ptr 0x8[SI] 
02AF    C6 44 06 09               MOV         byte ptr 0x6[SI],0x09 
02B3    E9 29 FF                  JMP         L$34 
02B6                          L$54:
02B6    30 E4                     XOR         AH,AH 
02B8    09 44 0C                  OR          word ptr 0xc[SI],AX 
02BB    FF 4C 08                  DEC         word ptr 0x8[SI] 
02BE    C6 44 06 0A               MOV         byte ptr 0x6[SI],0x0a 
02C2    E9 1A FF                  JMP         L$34 
02C5                          L$55:
02C5    88 44 0B                  MOV         byte ptr 0xb[SI],AL 
02C8    C6 44 0A 00               MOV         byte ptr 0xa[SI],0x00 
02CC    FF 4C 08                  DEC         word ptr 0x8[SI] 
02CF    C6 44 06 0B               MOV         byte ptr 0x6[SI],0x0b 
02D3    E9 09 FF                  JMP         L$34 
02D6                          L$56:
02D6    30 E4                     XOR         AH,AH 
02D8    09 44 0A                  OR          word ptr 0xa[SI],AX 
02DB    FF 4C 08                  DEC         word ptr 0x8[SI] 
02DE    83 7C 0A 00               CMP         word ptr 0xa[SI],0x0000 
02E2    75 03                     JNE         L$58 
02E4                          L$57:
02E4    E9 0C FF                  JMP         L$37 
02E7                          L$58:
02E7    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
02EA    85 C0                     TEST        AX,AX 
02EC    74 F6                     JE          L$57 
02EE    89 C1                     MOV         CX,AX 
02F0    8B 5C 0A                  MOV         BX,word ptr 0xa[SI] 
02F3    89 F8                     MOV         AX,DI 
02F5    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
02F8    9A 00 00 00 00            CALL        void far ImageDecoder::CalculateImageDimensions( Image far *, int, int ) 
02FD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0300    C6 44 06 0C               MOV         byte ptr 0x6[SI],0x0c 
0304    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0307    FF 75 02                  PUSH        word ptr 0x2[DI] 
030A    FF 35                     PUSH        word ptr [DI] 
030C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
030F    FF 74 0C                  PUSH        word ptr 0xc[SI] 
0312    FF 74 0A                  PUSH        word ptr 0xa[SI] 
0315    B8 00 00                  MOV         AX,ImgNode_DATA2 
0318    50                        PUSH        AX 
0319    B8 14 00                  MOV         AX,offset L$307 
031C    50                        PUSH        AX 
031D    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0322    83 C4 0C                  ADD         SP,0x000c 
0325                          L$59:
0325    B0 01                     MOV         AL,0x01 
0327    EB 1B                     JMP         L$64 
0329                          L$60:
0329    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
032C    80 7C 06 0D               CMP         byte ptr 0x6[SI],0x0d 
0330    74 03                     JE          L$61 
0332    E9 AA FE                  JMP         L$34 
0335                          L$61:
0335    B0 02                     MOV         AL,0x02 
0337    EB 0B                     JMP         L$64 
0339                          L$62:
0339    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
033C    80 7C 06 0C               CMP         byte ptr 0x6[SI],0x0c 
0340    74 E3                     JE          L$59 
0342                          L$63:
0342    30 C0                     XOR         AL,AL 
0344                          L$64:
0344    89 EC                     MOV         SP,BP 
0346    5D                        POP         BP 
0347    5F                        POP         DI 
0348    5E                        POP         SI 
0349    CA 06 00                  RETF        0x0006 
034C                          ImageDecoder far * far CreateDecoderForImageLoad( ImageNode::Data far *, LoadTask far & ):
034C    56                        PUSH        SI 
034D    57                        PUSH        DI 
034E    55                        PUSH        BP 
034F    89 E5                     MOV         BP,SP 
0351    83 EC 0A                  SUB         SP,0x000a 
0354    89 C7                     MOV         DI,AX 
0356    89 56 F6                  MOV         word ptr -0xa[BP],DX 
0359    89 DE                     MOV         SI,BX 
035B    89 4E FE                  MOV         word ptr -0x2[BP],CX 
035E    31 C0                     XOR         AX,AX 
0360    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0363    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0366    89 F8                     MOV         AX,DI 
0368    E8 00 00                  CALL        bool far IsJpegLoad( ImageNode::Data far *, LoadTask far & ) 
036B    84 C0                     TEST        AL,AL 
036D    74 1E                     JE          L$67 
036F    B1 03                     MOV         CL,0x03 
0371    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0375    D2 E8                     SHR         AL,CL 
0377    24 01                     AND         AL,0x01 
0379    75 07                     JNE         L$65 
037B    30 E4                     XOR         AH,AH 
037D    31 D2                     XOR         DX,DX 
037F    E9 9F 00                  JMP         L$74 
0382                          L$65:
0382    B8 02 00                  MOV         AX,0x0002 
0385                          L$66:
0385    9A 00 00 00 00            CALL        ImageDecoder far * far ImageDecoder::Create( ImageDecoder::DecoderType ) 
038A    E9 94 00                  JMP         L$74 
038D                          L$67:
038D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0390    80 BC 00 02 01            CMP         byte ptr 0x200[SI],0x01 
0395    75 59                     JNE         L$70 
0397    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
039B    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
039F    85 C0                     TEST        AX,AX 
03A1    75 04                     JNE         L$68 
03A3    85 D2                     TEST        DX,DX 
03A5    74 49                     JE          L$70 
03A7                          L$68:
03A7    89 D0                     MOV         AX,DX 
03A9    8B B4 04 02               MOV         SI,word ptr 0x204[SI] 
03AD    05 5F 06                  ADD         AX,0x065f 
03B0    89 46 F8                  MOV         word ptr -0x8[BP],AX 
03B3    85 F6                     TEST        SI,SI 
03B5    75 04                     JNE         L$69 
03B7    85 C0                     TEST        AX,AX 
03B9    74 35                     JE          L$70 
03BB                          L$69:
03BB    B8 09 00                  MOV         AX,0x0009 
03BE    50                        PUSH        AX 
03BF    BB 43 00                  MOV         BX,offset L$308 
03C2    B9 00 00                  MOV         CX,ImgNode_DATA2 
03C5    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
03C8    89 F2                     MOV         DX,SI 
03CA    9A 00 00 00 00            CALL        strnicmp_ 
03CF    85 C0                     TEST        AX,AX 
03D1    74 B2                     JE          L$66 
03D3    B8 09 00                  MOV         AX,0x0009 
03D6    50                        PUSH        AX 
03D7    BB 4D 00                  MOV         BX,offset L$309 
03DA    B9 00 00                  MOV         CX,ImgNode_DATA2 
03DD    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
03E0    89 F2                     MOV         DX,SI 
03E2    9A 00 00 00 00            CALL        strnicmp_ 
03E7    85 C0                     TEST        AX,AX 
03E9    75 05                     JNE         L$70 
03EB    B8 01 00                  MOV         AX,0x0001 
03EE    EB 95                     JMP         L$66 
03F0                          L$70:
03F0    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
03F3    85 C0                     TEST        AX,AX 
03F5    75 04                     JNE         L$71 
03F7    85 FF                     TEST        DI,DI 
03F9    74 20                     JE          L$73 
03FB                          L$71:
03FB    8E D8                     MOV         DS,AX 
03FD    8B 55 2A                  MOV         DX,word ptr 0x2a[DI] 
0400    8B 45 2C                  MOV         AX,word ptr 0x2c[DI] 
0403    85 C0                     TEST        AX,AX 
0405    75 04                     JNE         L$72 
0407    85 D2                     TEST        DX,DX 
0409    74 10                     JE          L$73 
040B                          L$72:
040B    89 D0                     MOV         AX,DX 
040D    8B 55 2C                  MOV         DX,word ptr 0x2c[DI] 
0410    9A 00 00 00 00            CALL        ImageDecoder far * far ImageDecoder::CreateFromExtension( char const far * ) 
0415    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0418    89 56 FC                  MOV         word ptr -0x4[BP],DX 
041B                          L$73:
041B    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
041E    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0421                          L$74:
0421    89 EC                     MOV         SP,BP 
0423    5D                        POP         BP 
0424    5F                        POP         DI 
0425    5E                        POP         SI 
0426    C3                        RET         
0427                          bool far TryReuseImageContent( Node far * ):
0427    53                        PUSH        BX 
0428    51                        PUSH        CX 
0429    56                        PUSH        SI 
042A    57                        PUSH        DI 
042B    55                        PUSH        BP 
042C    89 E5                     MOV         BP,SP 
042E    83 EC 0A                  SUB         SP,0x000a 
0431    50                        PUSH        AX 
0432    52                        PUSH        DX 
0433    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0436    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0439    85 D2                     TEST        DX,DX 
043B    75 07                     JNE         L$76 
043D    85 C0                     TEST        AX,AX 
043F    75 03                     JNE         L$76 
0441                          L$75:
0441    E9 74 FC                  JMP         L$15 
0444                          L$76:
0444    8E DA                     MOV         DS,DX 
0446    89 C6                     MOV         SI,AX 
0448    8B 54 2A                  MOV         DX,word ptr 0x2a[SI] 
044B    8B 44 2C                  MOV         AX,word ptr 0x2c[SI] 
044E    85 C0                     TEST        AX,AX 
0450    75 04                     JNE         L$77 
0452    85 D2                     TEST        DX,DX 
0454    74 EB                     JE          L$75 
0456                          L$77:
0456    36 C5 36 00 00            LDS         SI,dword ptr SS:App far * far App::app 
045B    8B 84 5A 02               MOV         AX,word ptr 0x25a[SI] 
045F    8B 94 5C 02               MOV         DX,word ptr 0x25c[SI] 
0463    EB 0A                     JMP         L$79 
0465                          L$78:
0465    89 F0                     MOV         AX,SI 
0467    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
046A    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
046F                          L$79:
046F    89 C6                     MOV         SI,AX 
0471    89 56 F6                  MOV         word ptr -0xa[BP],DX 
0474    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0477    85 C0                     TEST        AX,AX 
0479    75 04                     JNE         L$80 
047B    85 F6                     TEST        SI,SI 
047D    74 C2                     JE          L$75 
047F                          L$80:
047F    3B 46 F2                  CMP         AX,word ptr -0xe[BP] 
0482    75 05                     JNE         L$81 
0484    3B 76 F4                  CMP         SI,word ptr -0xc[BP] 
0487    74 DC                     JE          L$78 
0489                          L$81:
0489    8E D8                     MOV         DS,AX 
048B    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
048E    24 7F                     AND         AL,0x7f 
0490    34 C0                     XOR         AL,0xc0 
0492    04 40                     ADD         AL,0x40 
0494    3C 03                     CMP         AL,0x03 
0496    75 CD                     JNE         L$78 
0498    89 76 F8                  MOV         word ptr -0x8[BP],SI 
049B    8C 5E FA                  MOV         word ptr -0x6[BP],DS 
049E    8B 54 2A                  MOV         DX,word ptr 0x2a[SI] 
04A1    8B 44 2C                  MOV         AX,word ptr 0x2c[SI] 
04A4    85 C0                     TEST        AX,AX 
04A6    75 04                     JNE         L$82 
04A8    85 D2                     TEST        DX,DX 
04AA    74 B9                     JE          L$78 
04AC                          L$82:
04AC    89 D3                     MOV         BX,DX 
04AE    89 C1                     MOV         CX,AX 
04B0    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
04B3    8B 45 2A                  MOV         AX,word ptr 0x2a[DI] 
04B6    8B 7D 2C                  MOV         DI,word ptr 0x2c[DI] 
04B9    89 FA                     MOV         DX,DI 
04BB    9A 00 00 00 00            CALL        strcmp_ 
04C0    85 C0                     TEST        AX,AX 
04C2    75 A1                     JNE         L$78 
04C4    89 F0                     MOV         AX,SI 
04C6    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
04C9    E8 00 00                  CALL        bool far CanReuseImageState( ImageNode::Data far * ) 
04CC    84 C0                     TEST        AL,AL 
04CE    74 95                     JE          L$78 
04D0    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
04D3    83 7D 14 00               CMP         word ptr 0x14[DI],0x0000 
04D7    76 12                     JBE         L$84 
04D9    83 7D 16 00               CMP         word ptr 0x16[DI],0x0000 
04DD    76 0C                     JBE         L$84 
04DF    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
04E2    80 7C 32 05               CMP         byte ptr 0x32[SI],0x05 
04E6    74 03                     JE          L$84 
04E8                          L$83:
04E8    E9 7A FF                  JMP         L$78 
04EB                          L$84:
04EB    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
04EE    83 7D 14 00               CMP         word ptr 0x14[DI],0x0000 
04F2    76 31                     JBE         L$85 
04F4    83 7D 16 00               CMP         word ptr 0x16[DI],0x0000 
04F8    76 2B                     JBE         L$85 
04FA    C5 7E F8                  LDS         DI,dword ptr -0x8[BP] 
04FD    83 7D 14 00               CMP         word ptr 0x14[DI],0x0000 
0501    76 22                     JBE         L$85 
0503    83 7D 16 00               CMP         word ptr 0x16[DI],0x0000 
0507    76 1C                     JBE         L$85 
0509    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
050C    8B 45 14                  MOV         AX,word ptr 0x14[DI] 
050F    C5 7E F8                  LDS         DI,dword ptr -0x8[BP] 
0512    3B 45 14                  CMP         AX,word ptr 0x14[DI] 
0515    75 D1                     JNE         L$83 
0517    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
051A    8B 45 16                  MOV         AX,word ptr 0x16[DI] 
051D    C5 7E F8                  LDS         DI,dword ptr -0x8[BP] 
0520    3B 45 16                  CMP         AX,word ptr 0x16[DI] 
0523    75 C3                     JNE         L$83 
0525                          L$85:
0525    B9 0B 00                  MOV         CX,0x000b 
0528    C4 7E FC                  LES         DI,dword ptr -0x4[BP] 
052B    8D 7D 14                  LEA         DI,0x14[DI] 
052E    C5 76 F8                  LDS         SI,dword ptr -0x8[BP] 
0531    8D 74 14                  LEA         SI,0x14[SI] 
0534    F3 A5                     REP MOVSW   
0536    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
0539    8A 44 32                  MOV         AL,byte ptr 0x32[SI] 
053C    06                        PUSH        ES 
053D    1F                        POP         DS 
053E    8B 76 FC                  MOV         SI,word ptr -0x4[BP] 
0541    88 44 32                  MOV         byte ptr 0x32[SI],AL 
0544    3C 05                     CMP         AL,0x05 
0546    74 03                     JE          L$87 
0548                          L$86:
0548    E9 57 FB                  JMP         L$11 
054B                          L$87:
054B    B8 FF FF                  MOV         AX,0xffff 
054E    50                        PUSH        AX 
054F    50                        PUSH        AX 
0550    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
0554    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
0559    05 E0 02                  ADD         AX,0x02e0 
055C    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
055F    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
0562    9A 00 00 00 00            CALL        void far PageRenderer::MarkNodeDirty( Node far *, int, int ) 
0567    EB DF                     JMP         L$86 

Routine Size: 976 bytes,    Routine Base: ImgNode_TEXT + 0199

0569                          void far ImageNode::FinishImageLoadSuccess( Node far * ):
0569    56                        PUSH        SI 
056A    57                        PUSH        DI 
056B    55                        PUSH        BP 
056C    89 E5                     MOV         BP,SP 
056E    83 EC 10                  SUB         SP,0x0010 
0571    89 C6                     MOV         SI,AX 
0573    8E DA                     MOV         DS,DX 
0575    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0578    89 4E FA                  MOV         word ptr -0x6[BP],CX 
057B    89 5E F4                  MOV         word ptr -0xc[BP],BX 
057E    8E C1                     MOV         ES,CX 
0580    89 4E F6                  MOV         word ptr -0xa[BP],CX 
0583    26 80 7F 32 02            CMP         byte ptr ES:0x32[BX],0x02 
0588    75 24                     JNE         L$88 
058A    8E D9                     MOV         DS,CX 
058C    C6 47 32 03               MOV         byte ptr 0x32[BX],0x03 
0590    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0594    24 01                     AND         AL,0x01 
0596    75 33                     JNE         L$89 
0598    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
059D    80 7F 40 00               CMP         byte ptr 0x40[BX],0x00 
05A1    74 28                     JE          L$89 
05A3    89 D8                     MOV         AX,BX 
05A5    8C DA                     MOV         DX,DS 
05A7    9A 00 00 00 00            CALL        void far Layout::RecalculateLayout() 
05AC    EB 1D                     JMP         L$89 
05AE                          L$88:
05AE    26 C6 47 32 05            MOV         byte ptr ES:0x32[BX],0x05 
05B3    26 FF 77 09               PUSH        word ptr ES:0x9[BX] 
05B7    FF 74 04                  PUSH        word ptr 0x4[SI] 
05BA    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
05BE    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
05C3    05 E0 02                  ADD         AX,0x02e0 
05C6    9A 00 00 00 00            CALL        void far PageRenderer::MarkNodeDirty( Node far *, int, int ) 
05CB                          L$89:
05CB    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
05CE    89 5E FC                  MOV         word ptr -0x4[BP],BX 
05D1    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
05D4    89 46 FE                  MOV         word ptr -0x2[BP],AX 
05D7    EB 11                     JMP         L$91 
05D9                          L$90:
05D9    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
05DC    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
05DF    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
05E4    89 46 FC                  MOV         word ptr -0x4[BP],AX 
05E7    89 56 FE                  MOV         word ptr -0x2[BP],DX 
05EA                          L$91:
05EA    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
05EE    75 09                     JNE         L$92 
05F0    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
05F4    75 03                     JNE         L$92 
05F6    E9 FB 11                  JMP         L$276 
05F9                          L$92:
05F9    C5 5E FC                  LDS         BX,dword ptr -0x4[BP] 
05FC    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
05FF    24 7F                     AND         AL,0x7f 
0601    34 C0                     XOR         AL,0xc0 
0603    04 40                     ADD         AL,0x40 
0605    3C 03                     CMP         AL,0x03 
0607    75 D0                     JNE         L$90 
0609    89 5E F2                  MOV         word ptr -0xe[BP],BX 
060C    8C 5E F0                  MOV         word ptr -0x10[BP],DS 
060F    8B 57 2A                  MOV         DX,word ptr 0x2a[BX] 
0612    8B 47 2C                  MOV         AX,word ptr 0x2c[BX] 
0615    85 C0                     TEST        AX,AX 
0617    75 04                     JNE         L$93 
0619    85 D2                     TEST        DX,DX 
061B    74 BC                     JE          L$90 
061D                          L$93:
061D    89 D3                     MOV         BX,DX 
061F    8B 76 FC                  MOV         SI,word ptr -0x4[BP] 
0622    8B 4C 2C                  MOV         CX,word ptr 0x2c[SI] 
0625    C5 76 F4                  LDS         SI,dword ptr -0xc[BP] 
0628    8B 44 2A                  MOV         AX,word ptr 0x2a[SI] 
062B    8B 54 2C                  MOV         DX,word ptr 0x2c[SI] 
062E    9A 00 00 00 00            CALL        strcmp_ 
0633    85 C0                     TEST        AX,AX 
0635    75 A2                     JNE         L$90 
0637    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
063A    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
063D    75 08                     JNE         L$94 
063F    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0642    3B 5E F8                  CMP         BX,word ptr -0x8[BP] 
0645    74 92                     JE          L$90 
0647                          L$94:
0647    8E D8                     MOV         DS,AX 
0649    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
064C    83 7F 14 00               CMP         word ptr 0x14[BX],0x0000 
0650    76 2C                     JBE         L$97 
0652    83 7F 16 00               CMP         word ptr 0x16[BX],0x0000 
0656    76 26                     JBE         L$97 
0658    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
065B    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
065E    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0661    89 F3                     MOV         BX,SI 
0663    3B 47 14                  CMP         AX,word ptr 0x14[BX] 
0666    74 03                     JE          L$96 
0668                          L$95:
0668    E9 6E FF                  JMP         L$90 
066B                          L$96:
066B    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
066E    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0671    8B 47 16                  MOV         AX,word ptr 0x16[BX] 
0674    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0677    89 F3                     MOV         BX,SI 
0679    3B 47 16                  CMP         AX,word ptr 0x16[BX] 
067C    75 EA                     JNE         L$95 
067E                          L$97:
067E    B9 0B 00                  MOV         CX,0x000b 
0681    8E 46 F0                  MOV         ES,word ptr -0x10[BP] 
0684    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
0687    8D 7F 14                  LEA         DI,0x14[BX] 
068A    C5 5E F4                  LDS         BX,dword ptr -0xc[BP] 
068D    8D 77 14                  LEA         SI,0x14[BX] 
0690    F3 A5                     REP MOVSW   
0692    8A 47 32                  MOV         AL,byte ptr 0x32[BX] 
0695    06                        PUSH        ES 
0696    1F                        POP         DS 
0697    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
069A    88 47 32                  MOV         byte ptr 0x32[BX],AL 
069D    C5 5E F4                  LDS         BX,dword ptr -0xc[BP] 
06A0    80 7F 32 05               CMP         byte ptr 0x32[BX],0x05 
06A4    75 C2                     JNE         L$95 
06A6    B8 FF FF                  MOV         AX,0xffff 
06A9    50                        PUSH        AX 
06AA    50                        PUSH        AX 
06AB    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
06AF    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
06B4    05 E0 02                  ADD         AX,0x02e0 
06B7    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
06BA    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
06BD    9A 00 00 00 00            CALL        void far PageRenderer::MarkNodeDirty( Node far *, int, int ) 
06C2    EB A4                     JMP         L$95 

Routine Size: 347 bytes,    Routine Base: ImgNode_TEXT + 0569

06C4                          void far ImageNode::Draw( DrawContext far &, Node far * ):
06C4    56                        PUSH        SI 
06C5    57                        PUSH        DI 
06C6    55                        PUSH        BP 
06C7    89 E5                     MOV         BP,SP 
06C9    83 EC 3C                  SUB         SP,0x003c 
06CC    53                        PUSH        BX 
06CD    51                        PUSH        CX 
06CE    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
06D1    89 5E F6                  MOV         word ptr -0xa[BP],BX 
06D4    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
06D7    89 46 F8                  MOV         word ptr -0x8[BP],AX 
06DA    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
06DF    8A 87 43 02               MOV         AL,byte ptr 0x243[BX] 
06E3    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
06E6    C6 46 FC 00               MOV         byte ptr -0x4[BP],0x00 
06EA    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
06ED    80 7F 32 05               CMP         byte ptr 0x32[BX],0x05 
06F1    75 3D                     JNE         L$98 
06F3    83 C3 1C                  ADD         BX,0x001c 
06F6    8A 07                     MOV         AL,byte ptr [BX] 
06F8    84 C0                     TEST        AL,AL 
06FA    76 34                     JBE         L$98 
06FC    3C 04                     CMP         AL,0x04 
06FE    77 30                     JA          L$98 
0700    8E D9                     MOV         DS,CX 
0702    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0705    C5 37                     LDS         SI,dword ptr [BX] 
0707    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
070A    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
070D    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0710    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0713    26 FF 77 05               PUSH        word ptr ES:0x5[BX] 
0717    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
071B    8D 47 14                  LEA         AX,0x14[BX] 
071E    06                        PUSH        ES 
071F    50                        PUSH        AX 
0720    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0723    89 F0                     MOV         AX,SI 
0725    8C DA                     MOV         DX,DS 
0727    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
072A    FF 5D 18                  CALL        dword ptr 0x18[DI] 
072D    E9 9D 01                  JMP         L$106 
0730                          L$98:
0730    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
0733    80 7F 32 04               CMP         byte ptr 0x32[BX],0x04 
0737    74 03                     JE          L$100 
0739                          L$99:
0739    E9 91 01                  JMP         L$106 
073C                          L$100:
073C    9A 00 00 00 00            CALL        ImageDecoder far * far ImageDecoder::Get() 
0741    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0744    89 56 F4                  MOV         word ptr -0xc[BP],DX 
0747    85 D2                     TEST        DX,DX 
0749    75 04                     JNE         L$101 
074B    85 C0                     TEST        AX,AX 
074D    74 EA                     JE          L$99 
074F                          L$101:
074F    8E DA                     MOV         DS,DX 
0751    89 C3                     MOV         BX,AX 
0753    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0756    85 C0                     TEST        AX,AX 
0758    7E DF                     JLE         L$99 
075A    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
075D    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0760    C5 37                     LDS         SI,dword ptr [BX] 
0762    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
0765    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
0768    89 46 E8                  MOV         word ptr -0x18[BP],AX 
076B    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
076E    88 46 EA                  MOV         byte ptr -0x16[BP],AL 
0771    C6 46 EB 00               MOV         byte ptr -0x15[BP],0x00 
0775    FF 76 EA                  PUSH        word ptr -0x16[BP] 
0778    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
077B    26 FF 77 07               PUSH        word ptr ES:0x7[BX] 
077F    26 FF 77 05               PUSH        word ptr ES:0x5[BX] 
0783    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
0787    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
078A    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
078D    89 F0                     MOV         AX,SI 
078F    8C DA                     MOV         DX,DS 
0791    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
0794    FF 5D 04                  CALL        dword ptr 0x4[DI] 
0797    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
079A    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
079D    C5 37                     LDS         SI,dword ptr [BX] 
079F    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
07A2    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
07A5    89 46 E8                  MOV         word ptr -0x18[BP],AX 
07A8    FF 76 EA                  PUSH        word ptr -0x16[BP] 
07AB    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
07AE    26 FF 77 07               PUSH        word ptr ES:0x7[BX] 
07B2    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
07B6    26 03 47 09               ADD         AX,word ptr ES:0x9[BX] 
07BA    48                        DEC         AX 
07BB    50                        PUSH        AX 
07BC    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
07C0    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
07C3    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
07C6    89 F0                     MOV         AX,SI 
07C8    8C DA                     MOV         DX,DS 
07CA    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
07CD    FF 5D 04                  CALL        dword ptr 0x4[DI] 
07D0    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
07D3    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
07D6    C5 37                     LDS         SI,dword ptr [BX] 
07D8    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
07DB    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
07DE    89 46 E8                  MOV         word ptr -0x18[BP],AX 
07E1    FF 76 EA                  PUSH        word ptr -0x16[BP] 
07E4    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
07E7    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
07EB    48                        DEC         AX 
07EC    48                        DEC         AX 
07ED    50                        PUSH        AX 
07EE    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
07F2    40                        INC         AX 
07F3    50                        PUSH        AX 
07F4    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
07F8    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
07FB    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
07FE    89 F0                     MOV         AX,SI 
0800    8C DA                     MOV         DX,DS 
0802    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
0805    FF 5D 08                  CALL        dword ptr 0x8[DI] 
0808    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
080B    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
080E    C5 37                     LDS         SI,dword ptr [BX] 
0810    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
0813    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
0816    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0819    FF 76 EA                  PUSH        word ptr -0x16[BP] 
081C    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
081F    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
0823    48                        DEC         AX 
0824    48                        DEC         AX 
0825    50                        PUSH        AX 
0826    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
082A    40                        INC         AX 
082B    50                        PUSH        AX 
082C    26 8B 47 03               MOV         AX,word ptr ES:0x3[BX] 
0830    26 03 47 07               ADD         AX,word ptr ES:0x7[BX] 
0834    48                        DEC         AX 
0835    50                        PUSH        AX 
0836    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0839    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
083C    89 F0                     MOV         AX,SI 
083E    8C DA                     MOV         DX,DS 
0840    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
0843    FF 5D 08                  CALL        dword ptr 0x8[DI] 
0846    B9 08 00                  MOV         CX,0x0008 
0849    16                        PUSH        SS 
084A    07                        POP         ES 
084B    8D 7E D4                  LEA         DI,-0x2c[BP] 
084E    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
0851    8B 76 C2                  MOV         SI,word ptr -0x3e[BP] 
0854    F3 A5                     REP MOVSW   
0856    C5 5E F2                  LDS         BX,dword ptr -0xe[BP] 
0859    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
085C    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
085F    8B 77 05                  MOV         SI,word ptr 0x5[BX] 
0862    01 C6                     ADD         SI,AX 
0864    8B 57 03                  MOV         DX,word ptr 0x3[BX] 
0867    03 57 07                  ADD         DX,word ptr 0x7[BX] 
086A    8B 47 03                  MOV         AX,word ptr 0x3[BX] 
086D    8B 5F 05                  MOV         BX,word ptr 0x5[BX] 
0870    03 46 E0                  ADD         AX,word ptr -0x20[BP] 
0873    8B 4E E0                  MOV         CX,word ptr -0x20[BP] 
0876    01 D1                     ADD         CX,DX 
0878    03 5E E2                  ADD         BX,word ptr -0x1e[BP] 
087B    8B 56 E2                  MOV         DX,word ptr -0x1e[BP] 
087E    01 F2                     ADD         DX,SI 
0880    3B 46 D8                  CMP         AX,word ptr -0x28[BP] 
0883    7E 03                     JLE         L$102 
0885    89 46 D8                  MOV         word ptr -0x28[BP],AX 
0888                          L$102:
0888    3B 4E DC                  CMP         CX,word ptr -0x24[BP] 
088B    7D 03                     JGE         L$103 
088D    89 4E DC                  MOV         word ptr -0x24[BP],CX 
0890                          L$103:
0890    3B 5E DA                  CMP         BX,word ptr -0x26[BP] 
0893    7E 03                     JLE         L$104 
0895    89 5E DA                  MOV         word ptr -0x26[BP],BX 
0898                          L$104:
0898    3B 56 DE                  CMP         DX,word ptr -0x22[BP] 
089B    7D 03                     JGE         L$105 
089D    89 56 DE                  MOV         word ptr -0x22[BP],DX 
08A0                          L$105:
08A0    C5 5E D4                  LDS         BX,dword ptr -0x2c[BP] 
08A3    C5 77 0A                  LDS         SI,dword ptr 0xa[BX] 
08A6    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
08A9    26 FF 77 05               PUSH        word ptr ES:0x5[BX] 
08AD    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
08B1    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
08B4    05 14 00                  ADD         AX,0x0014 
08B7    FF 76 F8                  PUSH        word ptr -0x8[BP] 
08BA    50                        PUSH        AX 
08BB    8C D1                     MOV         CX,SS 
08BD    8D 5E D4                  LEA         BX,-0x2c[BP] 
08C0    8B 46 D4                  MOV         AX,word ptr -0x2c[BP] 
08C3    8B 56 D6                  MOV         DX,word ptr -0x2a[BP] 
08C6    FF 5C 18                  CALL        dword ptr 0x18[SI] 
08C9    C6 46 FC 01               MOV         byte ptr -0x4[BP],0x01 
08CD                          L$106:
08CD    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
08D0    80 7F 32 05               CMP         byte ptr 0x32[BX],0x05 
08D4    75 0D                     JNE         L$107 
08D6    83 C3 1C                  ADD         BX,0x001c 
08D9    8A 07                     MOV         AL,byte ptr [BX] 
08DB    84 C0                     TEST        AL,AL 
08DD    76 04                     JBE         L$107 
08DF    3C 04                     CMP         AL,0x04 
08E1    76 6D                     JBE         L$110 
08E3                          L$107:
08E3    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
08E7    75 67                     JNE         L$110 
08E9    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
08EC    80 7F 32 06               CMP         byte ptr 0x32[BX],0x06 
08F0    75 0B                     JNE         L$108 
08F2    36 8B 0E 10 00            MOV         CX,word ptr SS:DataPack far Assets+0x10 
08F7    36 A1 12 00               MOV         AX,word ptr SS:DataPack far Assets+0x12 
08FB    EB 09                     JMP         L$109 
08FD                          L$108:
08FD    36 8B 0E 0C 00            MOV         CX,word ptr SS:DataPack far Assets+0xc 
0902    36 A1 0E 00               MOV         AX,word ptr SS:DataPack far Assets+0xe 
0906                          L$109:
0906    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0909    89 4E EE                  MOV         word ptr -0x12[BP],CX 
090C    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
090F    89 46 EC                  MOV         word ptr -0x14[BP],AX 
0912    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0915    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0918    0E                        PUSH        CS 
0919    E8 00 00                  CALL        bool far ImageNode::Data::IsBrokenImageWithoutDimensions() 
091C    84 C0                     TEST        AL,AL 
091E    74 33                     JE          L$111 
0920    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
0923    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0926    C5 37                     LDS         SI,dword ptr [BX] 
0928    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
092B    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
092E    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0931    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0934    26 FF 77 05               PUSH        word ptr ES:0x5[BX] 
0938    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
093C    FF 76 F0                  PUSH        word ptr -0x10[BP] 
093F    51                        PUSH        CX 
0940    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0943    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
0946    89 F0                     MOV         AX,SI 
0948    8C DA                     MOV         DX,DS 
094A    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
094D    FF 5D 18                  CALL        dword ptr 0x18[DI] 
0950                          L$110:
0950    E9 0C 02                  JMP         L$117 
0953                          L$111:
0953    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
0956    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0959    C5 37                     LDS         SI,dword ptr [BX] 
095B    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
095E    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
0961    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0964    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0967    88 46 EA                  MOV         byte ptr -0x16[BP],AL 
096A    C6 46 EB 00               MOV         byte ptr -0x15[BP],0x00 
096E    FF 76 EA                  PUSH        word ptr -0x16[BP] 
0971    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0974    26 FF 77 07               PUSH        word ptr ES:0x7[BX] 
0978    26 FF 77 05               PUSH        word ptr ES:0x5[BX] 
097C    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
0980    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0983    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
0986    89 F0                     MOV         AX,SI 
0988    8C DA                     MOV         DX,DS 
098A    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
098D    FF 5D 04                  CALL        dword ptr 0x4[DI] 
0990    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
0993    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0996    C5 37                     LDS         SI,dword ptr [BX] 
0998    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
099B    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
099E    89 46 E8                  MOV         word ptr -0x18[BP],AX 
09A1    FF 76 EA                  PUSH        word ptr -0x16[BP] 
09A4    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
09A7    26 FF 77 07               PUSH        word ptr ES:0x7[BX] 
09AB    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
09AF    26 03 47 09               ADD         AX,word ptr ES:0x9[BX] 
09B3    48                        DEC         AX 
09B4    50                        PUSH        AX 
09B5    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
09B9    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
09BC    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
09BF    89 F0                     MOV         AX,SI 
09C1    8C DA                     MOV         DX,DS 
09C3    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
09C6    FF 5D 04                  CALL        dword ptr 0x4[DI] 
09C9    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
09CC    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
09CF    C5 37                     LDS         SI,dword ptr [BX] 
09D1    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
09D4    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
09D7    89 46 E8                  MOV         word ptr -0x18[BP],AX 
09DA    FF 76 EA                  PUSH        word ptr -0x16[BP] 
09DD    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
09E0    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
09E4    48                        DEC         AX 
09E5    48                        DEC         AX 
09E6    50                        PUSH        AX 
09E7    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
09EB    40                        INC         AX 
09EC    50                        PUSH        AX 
09ED    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
09F1    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
09F4    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
09F7    89 F0                     MOV         AX,SI 
09F9    8C DA                     MOV         DX,DS 
09FB    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
09FE    FF 5D 08                  CALL        dword ptr 0x8[DI] 
0A01    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
0A04    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0A07    C5 37                     LDS         SI,dword ptr [BX] 
0A09    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
0A0C    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
0A0F    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0A12    FF 76 EA                  PUSH        word ptr -0x16[BP] 
0A15    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0A18    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
0A1C    48                        DEC         AX 
0A1D    48                        DEC         AX 
0A1E    50                        PUSH        AX 
0A1F    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
0A23    40                        INC         AX 
0A24    50                        PUSH        AX 
0A25    26 8B 47 03               MOV         AX,word ptr ES:0x3[BX] 
0A29    26 03 47 07               ADD         AX,word ptr ES:0x7[BX] 
0A2D    48                        DEC         AX 
0A2E    50                        PUSH        AX 
0A2F    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0A32    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
0A35    89 F0                     MOV         AX,SI 
0A37    8C DA                     MOV         DX,DS 
0A39    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
0A3C    FF 5D 08                  CALL        dword ptr 0x8[DI] 
0A3F    B9 08 00                  MOV         CX,0x0008 
0A42    16                        PUSH        SS 
0A43    07                        POP         ES 
0A44    8D 7E C4                  LEA         DI,-0x3c[BP] 
0A47    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
0A4A    8B 76 C2                  MOV         SI,word ptr -0x3e[BP] 
0A4D    F3 A5                     REP MOVSW   
0A4F    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0A52    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
0A55    03 47 09                  ADD         AX,word ptr 0x9[BX] 
0A58    8B 57 03                  MOV         DX,word ptr 0x3[BX] 
0A5B    03 57 07                  ADD         DX,word ptr 0x7[BX] 
0A5E    8B 5F 05                  MOV         BX,word ptr 0x5[BX] 
0A61    8D 77 01                  LEA         SI,0x1[BX] 
0A64    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0A67    8B 4F 03                  MOV         CX,word ptr 0x3[BX] 
0A6A    41                        INC         CX 
0A6B    4A                        DEC         DX 
0A6C    89 C3                     MOV         BX,AX 
0A6E    4B                        DEC         BX 
0A6F    03 4E D0                  ADD         CX,word ptr -0x30[BP] 
0A72    03 56 D0                  ADD         DX,word ptr -0x30[BP] 
0A75    8B 46 D2                  MOV         AX,word ptr -0x2e[BP] 
0A78    01 F0                     ADD         AX,SI 
0A7A    03 5E D2                  ADD         BX,word ptr -0x2e[BP] 
0A7D    3B 4E C8                  CMP         CX,word ptr -0x38[BP] 
0A80    7E 03                     JLE         L$112 
0A82    89 4E C8                  MOV         word ptr -0x38[BP],CX 
0A85                          L$112:
0A85    3B 56 CC                  CMP         DX,word ptr -0x34[BP] 
0A88    7D 03                     JGE         L$113 
0A8A    89 56 CC                  MOV         word ptr -0x34[BP],DX 
0A8D                          L$113:
0A8D    3B 46 CA                  CMP         AX,word ptr -0x36[BP] 
0A90    7E 03                     JLE         L$114 
0A92    89 46 CA                  MOV         word ptr -0x36[BP],AX 
0A95                          L$114:
0A95    3B 5E CE                  CMP         BX,word ptr -0x32[BP] 
0A98    7D 03                     JGE         L$115 
0A9A    89 5E CE                  MOV         word ptr -0x32[BP],BX 
0A9D                          L$115:
0A9D    C5 5E C4                  LDS         BX,dword ptr -0x3c[BP] 
0AA0    C5 77 0A                  LDS         SI,dword ptr 0xa[BX] 
0AA3    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0AA6    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
0AAA    40                        INC         AX 
0AAB    40                        INC         AX 
0AAC    50                        PUSH        AX 
0AAD    26 8B 47 03               MOV         AX,word ptr ES:0x3[BX] 
0AB1    40                        INC         AX 
0AB2    40                        INC         AX 
0AB3    50                        PUSH        AX 
0AB4    FF 76 EC                  PUSH        word ptr -0x14[BP] 
0AB7    FF 76 EE                  PUSH        word ptr -0x12[BP] 
0ABA    8C D1                     MOV         CX,SS 
0ABC    8D 5E C4                  LEA         BX,-0x3c[BP] 
0ABF    8B 46 C4                  MOV         AX,word ptr -0x3c[BP] 
0AC2    8B 56 C6                  MOV         DX,word ptr -0x3a[BP] 
0AC5    FF 5C 18                  CALL        dword ptr 0x18[SI] 
0AC8    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
0ACB    8B 57 2E                  MOV         DX,word ptr 0x2e[BX] 
0ACE    8B 47 30                  MOV         AX,word ptr 0x30[BX] 
0AD1    85 C0                     TEST        AX,AX 
0AD3    75 07                     JNE         L$116 
0AD5    85 D2                     TEST        DX,DX 
0AD7    75 03                     JNE         L$116 
0AD9    E9 83 00                  JMP         L$117 
0ADC                          L$116:
0ADC    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0ADF    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0AE2    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
0AE7    89 C1                     MOV         CX,AX 
0AE9    89 D7                     MOV         DI,DX 
0AEB    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
0AF0    8A 87 43 02               MOV         AL,byte ptr 0x243[BX] 
0AF4    88 46 FA                  MOV         byte ptr -0x6[BP],AL 
0AF7    8B 5E C4                  MOV         BX,word ptr -0x3c[BP] 
0AFA    89 5E E6                  MOV         word ptr -0x1a[BP],BX 
0AFD    8B 46 C6                  MOV         AX,word ptr -0x3a[BP] 
0B00    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
0B03    8E D8                     MOV         DS,AX 
0B05    8B 77 0A                  MOV         SI,word ptr 0xa[BX] 
0B08    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
0B0B    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0B0E    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0B11    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0B14    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
0B19    89 C3                     MOV         BX,AX 
0B1B    8E DA                     MOV         DS,DX 
0B1D    8A 07                     MOV         AL,byte ptr [BX] 
0B1F    34 80                     XOR         AL,0x80 
0B21    04 80                     ADD         AL,0x80 
0B23    98                        CBW         
0B24    50                        PUSH        AX 
0B25    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
0B28    30 E4                     XOR         AH,AH 
0B2A    50                        PUSH        AX 
0B2B    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0B2E    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
0B31    40                        INC         AX 
0B32    40                        INC         AX 
0B33    50                        PUSH        AX 
0B34    8B 47 03                  MOV         AX,word ptr 0x3[BX] 
0B37    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
0B3A    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
0B3D    03 07                     ADD         AX,word ptr [BX] 
0B3F    05 04 00                  ADD         AX,0x0004 
0B42    50                        PUSH        AX 
0B43    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
0B46    FF 77 30                  PUSH        word ptr 0x30[BX] 
0B49    FF 77 2E                  PUSH        word ptr 0x2e[BX] 
0B4C    57                        PUSH        DI 
0B4D    51                        PUSH        CX 
0B4E    8C D1                     MOV         CX,SS 
0B50    8D 5E C4                  LEA         BX,-0x3c[BP] 
0B53    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
0B56    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
0B59    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
0B5C    FF 5C 14                  CALL        dword ptr 0x14[SI] 
0B5F                          L$117:
0B5F    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
0B64    81 C3 22 1D               ADD         BX,0x1d22 
0B68    8B 87 18 02               MOV         AX,word ptr 0x218[BX] 
0B6C    8B 8F 1A 02               MOV         CX,word ptr 0x21a[BX] 
0B70    85 C9                     TEST        CX,CX 
0B72    75 04                     JNE         L$118 
0B74    85 C0                     TEST        AX,AX 
0B76    74 45                     JE          L$119 
0B78                          L$118:
0B78    89 C3                     MOV         BX,AX 
0B7A    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0B7D    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0B80    9A 00 00 00 00            CALL        bool far Node::IsChildOf( Node far * ) 
0B85    84 C0                     TEST        AL,AL 
0B87    74 34                     JE          L$119 
0B89    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
0B8C    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0B8F    C5 37                     LDS         SI,dword ptr [BX] 
0B91    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
0B94    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
0B97    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0B9A    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0B9D    26 FF 77 09               PUSH        word ptr ES:0x9[BX] 
0BA1    26 FF 77 07               PUSH        word ptr ES:0x7[BX] 
0BA5    26 FF 77 05               PUSH        word ptr ES:0x5[BX] 
0BA9    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
0BAD    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0BB0    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
0BB3    89 F0                     MOV         AX,SI 
0BB5    8C DA                     MOV         DX,DS 
0BB7    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
0BBA    FF 5D 10                  CALL        dword ptr 0x10[DI] 
0BBD                          L$119:
0BBD    89 EC                     MOV         SP,BP 
0BBF    5D                        POP         BP 
0BC0    5F                        POP         DI 
0BC1                          L$120:
0BC1    5E                        POP         SI 
0BC2    CA 04 00                  RETF        0x0004 

Routine Size: 1281 bytes,    Routine Base: ImgNode_TEXT + 06C4

0BC5                          bool far ImageNode::Data::IsBrokenImageWithoutDimensions():
0BC5    53                        PUSH        BX 
0BC6    56                        PUSH        SI 
0BC7    89 C3                     MOV         BX,AX 
0BC9    8E DA                     MOV         DS,DX 
0BCB    80 7F 32 06               CMP         byte ptr 0x32[BX],0x06 
0BCF    75 1B                     JNE         L$121 
0BD1    36 C4 36 10 00            LES         SI,dword ptr SS:DataPack far Assets+0x10 
0BD6    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
0BD9    26 3B 04                  CMP         AX,word ptr ES:[SI] 
0BDC    75 0E                     JNE         L$121 
0BDE    8B 47 16                  MOV         AX,word ptr 0x16[BX] 
0BE1    26 3B 44 02               CMP         AX,word ptr ES:0x2[SI] 
0BE5    75 05                     JNE         L$121 
0BE7    B0 01                     MOV         AL,0x01 
0BE9    5E                        POP         SI 
0BEA    5B                        POP         BX 
0BEB    CB                        RETF        
0BEC                          L$121:
0BEC    30 C0                     XOR         AL,AL 
0BEE    5E                        POP         SI 
0BEF    5B                        POP         BX 
0BF0    CB                        RETF        

Routine Size: 44 bytes,    Routine Base: ImgNode_TEXT + 0BC5

0BF1                          ImageNode::Data far * far ImageNode::Construct( Allocator far & ):
0BF1    EA 00 00 00 00            JMP         ImageNode::Data far * far Allocator::Alloc<ImageNode::Data far >() 

Routine Size: 5 bytes,    Routine Base: ImgNode_TEXT + 0BF1

0BF6                          bool far ImageNode::ShouldLoadDimensionsWhenImagesDisabled( Node far * ):
0BF6    30 C0                     XOR         AL,AL 
0BF8    CB                        RETF        

Routine Size: 3 bytes,    Routine Base: ImgNode_TEXT + 0BF6

0BF9                          void far ImageNode::BeginLayoutContext( Layout far &, Node far * ):
0BF9    56                        PUSH        SI 
0BFA    57                        PUSH        DI 
0BFB    55                        PUSH        BP 
0BFC    89 E5                     MOV         BP,SP 
0BFE    50                        PUSH        AX 
0BFF    53                        PUSH        BX 
0C00    C5 76 0A                  LDS         SI,dword ptr 0xa[BP] 
0C03    89 F7                     MOV         DI,SI 
0C05    8C 5E FE                  MOV         word ptr -0x2[BP],DS 
0C08    8A 44 32                  MOV         AL,byte ptr 0x32[SI] 
0C0B    3C 04                     CMP         AL,0x04 
0C0D    74 AE                     JE          L$119 
0C0F    3C 05                     CMP         AL,0x05 
0C11    74 AA                     JE          L$119 
0C13    3C 06                     CMP         AL,0x06 
0C15    74 A6                     JE          L$119 
0C17    8D 5C 34                  LEA         BX,0x34[SI] 
0C1A    83 3F 00                  CMP         word ptr [BX],0x0000 
0C1D    74 1C                     JE          L$122 
0C1F    8B 5C 34                  MOV         BX,word ptr 0x34[SI] 
0C22    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0C25    89 CA                     MOV         DX,CX 
0C27    9A 00 00 00 00            CALL        int far Layout::CalculateWidth( ExplicitDimension ) 
0C2C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C2F    89 44 14                  MOV         word ptr 0x14[SI],AX 
0C32    85 C0                     TEST        AX,AX 
0C34    77 05                     JA          L$122 
0C36    C7 44 14 01 00            MOV         word ptr 0x14[SI],0x0001 
0C3B                          L$122:
0C3B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C3E    8D 5D 36                  LEA         BX,0x36[DI] 
0C41    83 3F 00                  CMP         word ptr [BX],0x0000 
0C44    75 03                     JNE         L$124 
0C46                          L$123:
0C46    E9 74 FF                  JMP         L$119 
0C49                          L$124:
0C49    8B 5D 36                  MOV         BX,word ptr 0x36[DI] 
0C4C    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0C4F    89 CA                     MOV         DX,CX 
0C51    9A 00 00 00 00            CALL        int far Layout::CalculateHeight( ExplicitDimension ) 
0C56    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C59    89 45 16                  MOV         word ptr 0x16[DI],AX 
0C5C    85 C0                     TEST        AX,AX 
0C5E    77 E6                     JA          L$123 
0C60    C7 45 16 01 00            MOV         word ptr 0x16[DI],0x0001 
0C65    EB DF                     JMP         L$123 

Routine Size: 110 bytes,    Routine Base: ImgNode_TEXT + 0BF9

0C67                          void far ImageNode::GenerateLayout( Layout far &, Node far * ):
0C67    56                        PUSH        SI 
0C68    57                        PUSH        DI 
0C69    55                        PUSH        BP 
0C6A    89 E5                     MOV         BP,SP 
0C6C    83 EC 0A                  SUB         SP,0x000a 
0C6F    89 DF                     MOV         DI,BX 
0C71    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0C74    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
0C77    89 76 FC                  MOV         word ptr -0x4[BP],SI 
0C7A    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0C7D    8A 44 32                  MOV         AL,byte ptr 0x32[SI] 
0C80    3C 04                     CMP         AL,0x04 
0C82    74 54                     JE          L$125 
0C84    3C 05                     CMP         AL,0x05 
0C86    74 50                     JE          L$125 
0C88    3C 06                     CMP         AL,0x06 
0C8A    74 4C                     JE          L$125 
0C8C    8E C1                     MOV         ES,CX 
0C8E    83 C3 2C                  ADD         BX,0x002c 
0C91    26 C4 17                  LES         DX,dword ptr ES:[BX] 
0C94    89 D3                     MOV         BX,DX 
0C96    26 8B 47 02               MOV         AX,word ptr ES:0x2[BX] 
0C9A    26 2B 07                  SUB         AX,word ptr ES:[BX] 
0C9D    3B 44 14                  CMP         AX,word ptr 0x14[SI] 
0CA0    73 36                     JAE         L$125 
0CA2    8B 54 14                  MOV         DX,word ptr 0x14[SI] 
0CA5    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0CA8    89 44 14                  MOV         word ptr 0x14[SI],AX 
0CAB    8B 44 16                  MOV         AX,word ptr 0x16[SI] 
0CAE    8B 5C 14                  MOV         BX,word ptr 0x14[SI] 
0CB1    31 D2                     XOR         DX,DX 
0CB3    31 C9                     XOR         CX,CX 
0CB5    9A 00 00 00 00            CALL        __I4M 
0CBA    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0CBD    89 D1                     MOV         CX,DX 
0CBF    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0CC2    99                        CWD         
0CC3    89 C3                     MOV         BX,AX 
0CC5    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0CC8    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0CCB    89 CA                     MOV         DX,CX 
0CCD    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
0CD0    9A 00 00 00 00            CALL        __I4D 
0CD5    89 44 16                  MOV         word ptr 0x16[SI],AX 
0CD8                          L$125:
0CD8    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0CDB    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
0CDE    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
0CE1    26 89 44 07               MOV         word ptr ES:0x7[SI],AX 
0CE5    8B 47 16                  MOV         AX,word ptr 0x16[BX] 
0CE8    06                        PUSH        ES 
0CE9    1F                        POP         DS 
0CEA    89 44 09                  MOV         word ptr 0x9[SI],AX 
0CED    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0CF0    8D 5D 2C                  LEA         BX,0x2c[DI] 
0CF3    C4 07                     LES         AX,dword ptr [BX] 
0CF5    8D 5D 14                  LEA         BX,0x14[DI] 
0CF8    C5 17                     LDS         DX,dword ptr [BX] 
0CFA    89 C3                     MOV         BX,AX 
0CFC    26 8B 47 02               MOV         AX,word ptr ES:0x2[BX] 
0D00    89 D3                     MOV         BX,DX 
0D02    2B 07                     SUB         AX,word ptr [BX] 
0D04    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0D07    3B 44 07                  CMP         AX,word ptr 0x7[SI] 
0D0A    7D 0A                     JGE         L$126 
0D0C    89 F8                     MOV         AX,DI 
0D0E    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0D11    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
0D16                          L$126:
0D16    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0D19    8B 4C 09                  MOV         CX,word ptr 0x9[SI] 
0D1C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D1F    8D 5D 14                  LEA         BX,0x14[DI] 
0D22    C5 07                     LDS         AX,dword ptr [BX] 
0D24    89 C3                     MOV         BX,AX 
0D26    8B 17                     MOV         DX,word ptr [BX] 
0D28    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0D2B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D2E    8B 5D 28                  MOV         BX,word ptr 0x28[DI] 
0D31    29 CB                     SUB         BX,CX 
0D33    01 D8                     ADD         AX,BX 
0D35    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0D38    89 54 03                  MOV         word ptr 0x3[SI],DX 
0D3B    89 44 05                  MOV         word ptr 0x5[SI],AX 
0D3E    FF 74 09                  PUSH        word ptr 0x9[SI] 
0D41    FF 74 07                  PUSH        word ptr 0x7[SI] 
0D44    89 F3                     MOV         BX,SI 
0D46    8C D9                     MOV         CX,DS 
0D48    89 F8                     MOV         AX,DI 
0D4A    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0D4D    9A 00 00 00 00            CALL        void far Layout::ProgressCursor( Node far *, int, int ) 
0D52    E9 68 FE                  JMP         L$119 

Routine Size: 238 bytes,    Routine Base: ImgNode_TEXT + 0C67

0D55                          void far ImageNode::LoadContent( Node far *, LoadTask far & ):
0D55    56                        PUSH        SI 
0D56    57                        PUSH        DI 
0D57    55                        PUSH        BP 
0D58    89 E5                     MOV         BP,SP 
0D5A    83 EC 50                  SUB         SP,0x0050 
0D5D    89 C6                     MOV         SI,AX 
0D5F    89 56 DC                  MOV         word ptr -0x24[BP],DX 
0D62    89 4E C8                  MOV         word ptr -0x38[BP],CX 
0D65    89 5E FC                  MOV         word ptr -0x4[BP],BX 
0D68    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0D6B    85 C9                     TEST        CX,CX 
0D6D    75 07                     JNE         L$128 
0D6F    85 DB                     TEST        BX,BX 
0D71    75 03                     JNE         L$128 
0D73                          L$127:
0D73    E9 47 FE                  JMP         L$119 
0D76                          L$128:
0D76    8E D9                     MOV         DS,CX 
0D78    8A 47 32                  MOV         AL,byte ptr 0x32[BX] 
0D7B    3C 06                     CMP         AL,0x06 
0D7D    74 F4                     JE          L$127 
0D7F    3C 05                     CMP         AL,0x05 
0D81    74 F0                     JE          L$127 
0D83    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0D87    24 01                     AND         AL,0x01 
0D89    74 E8                     JE          L$127 
0D8B    75 04                     JNE         L$129 
0D8D    B0 01                     MOV         AL,0x01 
0D8F    EB 02                     JMP         L$130 
0D91                          L$129:
0D91    30 C0                     XOR         AL,AL 
0D93                          L$130:
0D93    88 C5                     MOV         CH,AL 
0D95    84 C0                     TEST        AL,AL 
0D97    74 1F                     JE          L$132 
0D99    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
0D9C    83 7D 14 00               CMP         word ptr 0x14[DI],0x0000 
0DA0    76 06                     JBE         L$131 
0DA2    83 7D 16 00               CMP         word ptr 0x16[DI],0x0000 
0DA6    77 CB                     JA          L$127 
0DA8                          L$131:
0DA8    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
0DAB    8B 45 2A                  MOV         AX,word ptr 0x2a[DI] 
0DAE    8B 55 2C                  MOV         DX,word ptr 0x2c[DI] 
0DB1    E8 00 00                  CALL        bool far IsJpegSource( char const far * ) 
0DB4    84 C0                     TEST        AL,AL 
0DB6    74 BB                     JE          L$127 
0DB8                          L$132:
0DB8    B1 03                     MOV         CL,0x03 
0DBA    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0DBE    D2 E8                     SHR         AL,CL 
0DC0    24 01                     AND         AL,0x01 
0DC2    75 1E                     JNE         L$134 
0DC4    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
0DC7    8B 45 2A                  MOV         AX,word ptr 0x2a[DI] 
0DCA    8B 55 2C                  MOV         DX,word ptr 0x2c[DI] 
0DCD    E8 00 00                  CALL        bool far IsJpegSource( char const far * ) 
0DD0    84 C0                     TEST        AL,AL 
0DD2    74 0E                     JE          L$134 
0DD4                          L$133:
0DD4    8B 4E C8                  MOV         CX,word ptr -0x38[BP] 
0DD7    89 F0                     MOV         AX,SI 
0DD9    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
0DDC    0E                        PUSH        CS 
0DDD    E8 00 00                  CALL        void far ImageNode::ImageLoadError( Node far * ) 
0DE0    EB 91                     JMP         L$127 
0DE2                          L$134:
0DE2    89 D8                     MOV         AX,BX 
0DE4    8B 56 C8                  MOV         DX,word ptr -0x38[BP] 
0DE7    E8 00 00                  CALL        bool far TryReuseImageContent( Node far * ) 
0DEA    84 C0                     TEST        AL,AL 
0DEC    75 85                     JNE         L$127 
0DEE    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
0DF1    83 7D 14 00               CMP         word ptr 0x14[DI],0x0000 
0DF5    76 14                     JBE         L$136 
0DF7    83 7D 16 00               CMP         word ptr 0x16[DI],0x0000 
0DFB    76 0E                     JBE         L$136 
0DFD    36 C5 3E 00 00            LDS         DI,dword ptr SS:App far * far App::app 
0E02    80 7D 40 00               CMP         byte ptr 0x40[DI],0x00 
0E06    75 03                     JNE         L$136 
0E08                          L$135:
0E08    E9 B2 FD                  JMP         L$119 
0E0B                          L$136:
0E0B    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
0E0E    8B 55 2A                  MOV         DX,word ptr 0x2a[DI] 
0E11    8B 45 2C                  MOV         AX,word ptr 0x2c[DI] 
0E14    85 C0                     TEST        AX,AX 
0E16    75 04                     JNE         L$137 
0E18    85 D2                     TEST        DX,DX 
0E1A    74 B8                     JE          L$133 
0E1C                          L$137:
0E1C    89 FB                     MOV         BX,DI 
0E1E    83 7F 14 00               CMP         word ptr 0x14[BX],0x0000 
0E22    76 06                     JBE         L$138 
0E24    83 7F 16 00               CMP         word ptr 0x16[BX],0x0000 
0E28    77 04                     JA          L$139 
0E2A                          L$138:
0E2A    B0 01                     MOV         AL,0x01 
0E2C    EB 02                     JMP         L$140 
0E2E                          L$139:
0E2E    30 C0                     XOR         AL,AL 
0E30                          L$140:
0E30    88 C3                     MOV         BL,AL 
0E32    84 ED                     TEST        CH,CH 
0E34    74 04                     JE          L$141 
0E36    84 C0                     TEST        AL,AL 
0E38    74 CE                     JE          L$135 
0E3A                          L$141:
0E3A    84 DB                     TEST        BL,BL 
0E3C    75 15                     JNE         L$142 
0E3E    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
0E42    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
0E47    05 E4 1F                  ADD         AX,0x1fe4 
0E4A    9A 00 00 00 00            CALL        bool far LoadTask::HasContent() 
0E4F    84 C0                     TEST        AL,AL 
0E51    75 B5                     JNE         L$135 
0E53                          L$142:
0E53    84 DB                     TEST        BL,BL 
0E55    74 05                     JE          L$143 
0E57    B8 08 00                  MOV         AX,0x0008 
0E5A    EB 03                     JMP         L$144 
0E5C                          L$143:
0E5C    B8 14 00                  MOV         AX,0x0014 
0E5F                          L$144:
0E5F    50                        PUSH        AX 
0E60    31 C0                     XOR         AX,AX 
0E62    50                        PUSH        AX 
0E63    50                        PUSH        AX 
0E64    36 8B 3E 00 00            MOV         DI,word ptr SS:App far * far App::app 
0E69    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
0E6E    83 C7 42                  ADD         DI,0x0042 
0E71    89 56 F6                  MOV         word ptr -0xa[BP],DX 
0E74    C5 5E FC                  LDS         BX,dword ptr -0x4[BP] 
0E77    8B 77 2A                  MOV         SI,word ptr 0x2a[BX] 
0E7A    8B 47 2C                  MOV         AX,word ptr 0x2c[BX] 
0E7D    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0E80    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
0E86    75 0C                     JNE         L$145 
0E88    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
0E8E    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
0E94                          L$145:
0E94    BB 57 00                  MOV         BX,offset L$310 
0E97    B9 00 00                  MOV         CX,ImgNode_DATA2 
0E9A    89 F0                     MOV         AX,SI 
0E9C    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0E9F    9A 00 00 00 00            CALL        strstr_ 
0EA4    89 C1                     MOV         CX,AX 
0EA6    85 D2                     TEST        DX,DX 
0EA8    75 04                     JNE         L$146 
0EAA    85 C0                     TEST        AX,AX 
0EAC    74 64                     JE          L$153 
0EAE                          L$146:
0EAE    BB 3F 00                  MOV         BX,0x003f 
0EB1    89 F0                     MOV         AX,SI 
0EB3    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0EB6    9A 00 00 00 00            CALL        strchr_ 
0EBB    85 D2                     TEST        DX,DX 
0EBD    75 04                     JNE         L$147 
0EBF    85 C0                     TEST        AX,AX 
0EC1    74 04                     JE          L$148 
0EC3                          L$147:
0EC3    39 C1                     CMP         CX,AX 
0EC5    73 4B                     JAE         L$153 
0EC7                          L$148:
0EC7    89 F3                     MOV         BX,SI 
0EC9    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
0ECC    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0ECF    8C D2                     MOV         DX,SS 
0ED1    9A 00 00 00 00            CALL        strcpy_ 
0ED6    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0ED9    16                        PUSH        SS 
0EDA    1F                        POP         DS 
0EDB    EB 01                     JMP         L$150 
0EDD                          L$149:
0EDD    43                        INC         BX 
0EDE                          L$150:
0EDE    8A 07                     MOV         AL,byte ptr [BX] 
0EE0    84 C0                     TEST        AL,AL 
0EE2    74 09                     JE          L$151 
0EE4    3C 5C                     CMP         AL,0x5c 
0EE6    75 F5                     JNE         L$149 
0EE8    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0EEB    EB F0                     JMP         L$149 
0EED                          L$151:
0EED    BB 5B 00                  MOV         BX,offset L$311 
0EF0    B9 00 00                  MOV         CX,ImgNode_DATA2 
0EF3    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0EF6    8C D2                     MOV         DX,SS 
0EF8    9A 00 00 00 00            CALL        strstr_ 
0EFD    85 D2                     TEST        DX,DX 
0EFF    75 04                     JNE         L$152 
0F01    85 C0                     TEST        AX,AX 
0F03    74 10                     JE          L$154 
0F05                          L$152:
0F05    89 C3                     MOV         BX,AX 
0F07    43                        INC         BX 
0F08    43                        INC         BX 
0F09    89 D1                     MOV         CX,DX 
0F0B    9A 00 00 00 00            CALL        strcpy_ 
0F10    EB DB                     JMP         L$151 
0F12                          L$153:
0F12    E9 51 01                  JMP         L$172 
0F15                          L$154:
0F15    BB 5F 00                  MOV         BX,offset L$312 
0F18    B9 00 00                  MOV         CX,ImgNode_DATA2 
0F1B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F1E    8C D2                     MOV         DX,SS 
0F20    9A 00 00 00 00            CALL        strstr_ 
0F25    89 46 CA                  MOV         word ptr -0x36[BP],AX 
0F28    89 D7                     MOV         DI,DX 
0F2A    BB 64 00                  MOV         BX,offset L$313 
0F2D    B9 00 00                  MOV         CX,ImgNode_DATA2 
0F30    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F33    8C D2                     MOV         DX,SS 
0F35    9A 00 00 00 00            CALL        strstr_ 
0F3A    89 C6                     MOV         SI,AX 
0F3C    89 46 D8                  MOV         word ptr -0x28[BP],AX 
0F3F    85 D2                     TEST        DX,DX 
0F41    75 04                     JNE         L$155 
0F43    85 C0                     TEST        AX,AX 
0F45    74 06                     JE          L$156 
0F47                          L$155:
0F47    83 C6 03                  ADD         SI,0x0003 
0F4A    89 76 D8                  MOV         word ptr -0x28[BP],SI 
0F4D                          L$156:
0F4D    85 FF                     TEST        DI,DI 
0F4F    75 06                     JNE         L$157 
0F51    83 7E CA 00               CMP         word ptr -0x36[BP],0x0000 
0F55    74 24                     JE          L$159 
0F57                          L$157:
0F57    8B 46 CA                  MOV         AX,word ptr -0x36[BP] 
0F5A    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F5D    76 1C                     JBE         L$159 
0F5F    89 7E EA                  MOV         word ptr -0x16[BP],DI 
0F62    89 C6                     MOV         SI,AX 
0F64    4E                        DEC         SI 
0F65    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
0F68                          L$158:
0F68    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F6C    76 0F                     JBE         L$160 
0F6E    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0F71    74 0A                     JE          L$160 
0F73    3B 76 D8                  CMP         SI,word ptr -0x28[BP] 
0F76    76 05                     JBE         L$160 
0F78    4E                        DEC         SI 
0F79    EB ED                     JMP         L$158 
0F7B                          L$159:
0F7B    EB 6A                     JMP         L$164 
0F7D                          L$160:
0F7D    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
0F80    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0F83    75 06                     JNE         L$161 
0F85    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F89    77 33                     JA          L$163 
0F8B                          L$161:
0F8B    85 FF                     TEST        DI,DI 
0F8D    75 06                     JNE         L$162 
0F8F    83 7E CA 00               CMP         word ptr -0x36[BP],0x0000 
0F93    74 52                     JE          L$164 
0F95                          L$162:
0F95    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
0F98    83 C3 03                  ADD         BX,0x0003 
0F9B    89 F9                     MOV         CX,DI 
0F9D    8B 46 CA                  MOV         AX,word ptr -0x36[BP] 
0FA0    89 FA                     MOV         DX,DI 
0FA2    9A 00 00 00 00            CALL        strcpy_ 
0FA7    BB 6D 00                  MOV         BX,offset L$315 
0FAA    B9 00 00                  MOV         CX,ImgNode_DATA2 
0FAD    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0FB0    8C D2                     MOV         DX,SS 
0FB2    9A 00 00 00 00            CALL        strstr_ 
0FB7    89 46 CA                  MOV         word ptr -0x36[BP],AX 
0FBA    89 D7                     MOV         DI,DX 
0FBC    EB CD                     JMP         L$161 
0FBE                          L$163:
0FBE    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
0FC1    83 C3 03                  ADD         BX,0x0003 
0FC4    89 F9                     MOV         CX,DI 
0FC6    89 F0                     MOV         AX,SI 
0FC8    8C DA                     MOV         DX,DS 
0FCA    9A 00 00 00 00            CALL        strcpy_ 
0FCF    BB 68 00                  MOV         BX,offset L$314 
0FD2    B9 00 00                  MOV         CX,ImgNode_DATA2 
0FD5    89 F0                     MOV         AX,SI 
0FD7    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
0FDA    9A 00 00 00 00            CALL        strstr_ 
0FDF    89 46 CA                  MOV         word ptr -0x36[BP],AX 
0FE2    89 D7                     MOV         DI,DX 
0FE4    E9 66 FF                  JMP         L$156 
0FE7                          L$164:
0FE7    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0FEA    8C 56 EE                  MOV         word ptr -0x12[BP],SS 
0FED    16                        PUSH        SS 
0FEE    07                        POP         ES 
0FEF    EB 01                     JMP         L$166 
0FF1                          L$165:
0FF1    43                        INC         BX 
0FF2                          L$166:
0FF2    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
0FF5    80 3F 00                  CMP         byte ptr [BX],0x00 
0FF8    74 49                     JE          L$170 
0FFA    89 5E CE                  MOV         word ptr -0x32[BP],BX 
0FFD    8C D9                     MOV         CX,DS 
0FFF    8D 7E BC                  LEA         DI,-0x44[BP] 
1002    16                        PUSH        SS 
1003    1F                        POP         DS 
1004    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1007    A5                        MOVSW       
1008    A5                        MOVSW       
1009    A4                        MOVSB       
100A    8E D9                     MOV         DS,CX 
100C    80 3F 26                  CMP         byte ptr [BX],0x26 
100F    75 E0                     JNE         L$165 
1011    31 F6                     XOR         SI,SI 
1013    8E D9                     MOV         DS,CX 
1015    EB 0F                     JMP         L$169 
1017                          L$167:
1017    30 E4                     XOR         AH,AH 
1019    89 C2                     MOV         DX,AX 
101B                          L$168:
101B    3A 52 BC                  CMP         DL,byte ptr -0x44[BP+SI] 
101E    75 D1                     JNE         L$165 
1020    46                        INC         SI 
1021    83 FE 04                  CMP         SI,0x0004 
1024    7D 20                     JGE         L$171 
1026                          L$169:
1026    8B 7E CE                  MOV         DI,word ptr -0x32[BP] 
1029    01 F7                     ADD         DI,SI 
102B    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
102E    84 C0                     TEST        AL,AL 
1030    74 BF                     JE          L$165 
1032    3C 41                     CMP         AL,0x41 
1034    72 E1                     JB          L$167 
1036    3C 5A                     CMP         AL,0x5a 
1038    77 DD                     JA          L$167 
103A    30 E4                     XOR         AH,AH 
103C    89 C2                     MOV         DX,AX 
103E    83 C2 20                  ADD         DX,0x0020 
1041    EB D8                     JMP         L$168 
1043                          L$170:
1043    E9 AB 06                  JMP         L$267 
1046                          L$171:
1046    8D 4F 05                  LEA         CX,0x5[BX] 
1049    89 C8                     MOV         AX,CX 
104B    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
104E    9A 00 00 00 00            CALL        strlen_ 
1053    40                        INC         AX 
1054    50                        PUSH        AX 
1055    8D 47 01                  LEA         AX,0x1[BX] 
1058    89 CB                     MOV         BX,CX 
105A    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
105D    89 CA                     MOV         DX,CX 
105F    9A 00 00 00 00            CALL        memmove_ 
1064    EB 81                     JMP         L$164 
1066                          L$172:
1066    BB 72 00                  MOV         BX,offset L$316 
1069    B9 00 00                  MOV         CX,ImgNode_DATA2 
106C    89 F0                     MOV         AX,SI 
106E    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
1071    9A 00 00 00 00            CALL        strstr_ 
1076    3B 56 FA                  CMP         DX,word ptr -0x6[BP] 
1079    75 5F                     JNE         L$177 
107B    39 F0                     CMP         AX,SI 
107D    75 5B                     JNE         L$177 
107F    BB 75 00                  MOV         BX,offset L$317 
1082    B9 00 00                  MOV         CX,ImgNode_DATA2 
1085    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1088    8C D2                     MOV         DX,SS 
108A    9A 00 00 00 00            CALL        strcpy_ 
108F    89 F3                     MOV         BX,SI 
1091    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1094    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
1097    8C D2                     MOV         DX,SS 
1099    9A 00 00 00 00            CALL        strcpy_ 
109E    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
10A1    16                        PUSH        SS 
10A2    1F                        POP         DS 
10A3    EB 01                     JMP         L$174 
10A5                          L$173:
10A5    43                        INC         BX 
10A6                          L$174:
10A6    8A 07                     MOV         AL,byte ptr [BX] 
10A8    84 C0                     TEST        AL,AL 
10AA    74 09                     JE          L$175 
10AC    3C 5C                     CMP         AL,0x5c 
10AE    75 F5                     JNE         L$173 
10B0    C6 07 2F                  MOV         byte ptr [BX],0x2f 
10B3    EB F0                     JMP         L$173 
10B5                          L$175:
10B5    BB 5B 00                  MOV         BX,offset L$311 
10B8    B9 00 00                  MOV         CX,ImgNode_DATA2 
10BB    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
10BE    8C D2                     MOV         DX,SS 
10C0    9A 00 00 00 00            CALL        strstr_ 
10C5    85 D2                     TEST        DX,DX 
10C7    75 04                     JNE         L$176 
10C9    85 C0                     TEST        AX,AX 
10CB    74 10                     JE          L$178 
10CD                          L$176:
10CD    89 C3                     MOV         BX,AX 
10CF    43                        INC         BX 
10D0    43                        INC         BX 
10D1    89 D1                     MOV         CX,DX 
10D3    9A 00 00 00 00            CALL        strcpy_ 
10D8    EB DB                     JMP         L$175 
10DA                          L$177:
10DA    E9 51 01                  JMP         L$196 
10DD                          L$178:
10DD    BB 5F 00                  MOV         BX,offset L$312 
10E0    B9 00 00                  MOV         CX,ImgNode_DATA2 
10E3    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
10E6    8C D2                     MOV         DX,SS 
10E8    9A 00 00 00 00            CALL        strstr_ 
10ED    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
10F0    89 D7                     MOV         DI,DX 
10F2    BB 64 00                  MOV         BX,offset L$313 
10F5    B9 00 00                  MOV         CX,ImgNode_DATA2 
10F8    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
10FB    8C D2                     MOV         DX,SS 
10FD    9A 00 00 00 00            CALL        strstr_ 
1102    89 C6                     MOV         SI,AX 
1104    89 46 CC                  MOV         word ptr -0x34[BP],AX 
1107    85 D2                     TEST        DX,DX 
1109    75 04                     JNE         L$179 
110B    85 C0                     TEST        AX,AX 
110D    74 06                     JE          L$180 
110F                          L$179:
110F    83 C6 03                  ADD         SI,0x0003 
1112    89 76 CC                  MOV         word ptr -0x34[BP],SI 
1115                          L$180:
1115    85 FF                     TEST        DI,DI 
1117    75 06                     JNE         L$181 
1119    83 7E E2 00               CMP         word ptr -0x1e[BP],0x0000 
111D    74 24                     JE          L$183 
111F                          L$181:
111F    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1122    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1125    76 1C                     JBE         L$183 
1127    89 7E E8                  MOV         word ptr -0x18[BP],DI 
112A    89 C6                     MOV         SI,AX 
112C    4E                        DEC         SI 
112D    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
1130                          L$182:
1130    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1134    76 0F                     JBE         L$184 
1136    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1139    74 0A                     JE          L$184 
113B    3B 76 CC                  CMP         SI,word ptr -0x34[BP] 
113E    76 05                     JBE         L$184 
1140    4E                        DEC         SI 
1141    EB ED                     JMP         L$182 
1143                          L$183:
1143    EB 6A                     JMP         L$188 
1145                          L$184:
1145    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
1148    80 3C 2F                  CMP         byte ptr [SI],0x2f 
114B    75 06                     JNE         L$185 
114D    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1151    77 33                     JA          L$187 
1153                          L$185:
1153    85 FF                     TEST        DI,DI 
1155    75 06                     JNE         L$186 
1157    83 7E E2 00               CMP         word ptr -0x1e[BP],0x0000 
115B    74 52                     JE          L$188 
115D                          L$186:
115D    8B 5E E2                  MOV         BX,word ptr -0x1e[BP] 
1160    83 C3 03                  ADD         BX,0x0003 
1163    89 F9                     MOV         CX,DI 
1165    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1168    89 FA                     MOV         DX,DI 
116A    9A 00 00 00 00            CALL        strcpy_ 
116F    BB 6D 00                  MOV         BX,offset L$315 
1172    B9 00 00                  MOV         CX,ImgNode_DATA2 
1175    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1178    8C D2                     MOV         DX,SS 
117A    9A 00 00 00 00            CALL        strstr_ 
117F    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
1182    89 D7                     MOV         DI,DX 
1184    EB CD                     JMP         L$185 
1186                          L$187:
1186    8B 5E E2                  MOV         BX,word ptr -0x1e[BP] 
1189    83 C3 03                  ADD         BX,0x0003 
118C    89 F9                     MOV         CX,DI 
118E    89 F0                     MOV         AX,SI 
1190    8C DA                     MOV         DX,DS 
1192    9A 00 00 00 00            CALL        strcpy_ 
1197    BB 68 00                  MOV         BX,offset L$314 
119A    B9 00 00                  MOV         CX,ImgNode_DATA2 
119D    89 F0                     MOV         AX,SI 
119F    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
11A2    9A 00 00 00 00            CALL        strstr_ 
11A7    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
11AA    89 D7                     MOV         DI,DX 
11AC    E9 66 FF                  JMP         L$180 
11AF                          L$188:
11AF    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
11B2    8C 56 DE                  MOV         word ptr -0x22[BP],SS 
11B5    16                        PUSH        SS 
11B6    07                        POP         ES 
11B7    EB 01                     JMP         L$190 
11B9                          L$189:
11B9    43                        INC         BX 
11BA                          L$190:
11BA    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
11BD    80 3F 00                  CMP         byte ptr [BX],0x00 
11C0    74 49                     JE          L$194 
11C2    89 5E D0                  MOV         word ptr -0x30[BP],BX 
11C5    8C D9                     MOV         CX,DS 
11C7    8D 7E B0                  LEA         DI,-0x50[BP] 
11CA    16                        PUSH        SS 
11CB    1F                        POP         DS 
11CC    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
11CF    A5                        MOVSW       
11D0    A5                        MOVSW       
11D1    A4                        MOVSB       
11D2    8E D9                     MOV         DS,CX 
11D4    80 3F 26                  CMP         byte ptr [BX],0x26 
11D7    75 E0                     JNE         L$189 
11D9    31 F6                     XOR         SI,SI 
11DB    8E D9                     MOV         DS,CX 
11DD    EB 0F                     JMP         L$193 
11DF                          L$191:
11DF    30 E4                     XOR         AH,AH 
11E1    89 C2                     MOV         DX,AX 
11E3                          L$192:
11E3    3A 52 B0                  CMP         DL,byte ptr -0x50[BP+SI] 
11E6    75 D1                     JNE         L$189 
11E8    46                        INC         SI 
11E9    83 FE 04                  CMP         SI,0x0004 
11EC    7D 20                     JGE         L$195 
11EE                          L$193:
11EE    8B 7E D0                  MOV         DI,word ptr -0x30[BP] 
11F1    01 F7                     ADD         DI,SI 
11F3    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
11F6    84 C0                     TEST        AL,AL 
11F8    74 BF                     JE          L$189 
11FA    3C 41                     CMP         AL,0x41 
11FC    72 E1                     JB          L$191 
11FE    3C 5A                     CMP         AL,0x5a 
1200    77 DD                     JA          L$191 
1202    30 E4                     XOR         AH,AH 
1204    89 C2                     MOV         DX,AX 
1206    83 C2 20                  ADD         DX,0x0020 
1209    EB D8                     JMP         L$192 
120B                          L$194:
120B    E9 E3 04                  JMP         L$267 
120E                          L$195:
120E    8D 4F 05                  LEA         CX,0x5[BX] 
1211    89 C8                     MOV         AX,CX 
1213    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
1216    9A 00 00 00 00            CALL        strlen_ 
121B    40                        INC         AX 
121C    50                        PUSH        AX 
121D    8D 47 01                  LEA         AX,0x1[BX] 
1220    89 CB                     MOV         BX,CX 
1222    8B 4E DE                  MOV         CX,word ptr -0x22[BP] 
1225    89 CA                     MOV         DX,CX 
1227    9A 00 00 00 00            CALL        memmove_ 
122C    EB 81                     JMP         L$188 
122E                          L$196:
122E    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1231    80 3C 23                  CMP         byte ptr [SI],0x23 
1234    75 5B                     JNE         L$201 
1236    89 FB                     MOV         BX,DI 
1238    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
123B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
123E    8C D2                     MOV         DX,SS 
1240    9A 00 00 00 00            CALL        strcpy_ 
1245    BB 23 00                  MOV         BX,0x0023 
1248    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
124B    8C D2                     MOV         DX,SS 
124D    9A 00 00 00 00            CALL        strchr_ 
1252    89 C3                     MOV         BX,AX 
1254    85 D2                     TEST        DX,DX 
1256    75 04                     JNE         L$197 
1258    85 C0                     TEST        AX,AX 
125A    74 05                     JE          L$198 
125C                          L$197:
125C    8E DA                     MOV         DS,DX 
125E    C6 07 00                  MOV         byte ptr [BX],0x00 
1261                          L$198:
1261    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1264    8C D2                     MOV         DX,SS 
1266    9A 00 00 00 00            CALL        strlen_ 
126B    8C D2                     MOV         DX,SS 
126D    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1270    89 F3                     MOV         BX,SI 
1272    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1275    9A 00 00 00 00            CALL        strcpy_ 
127A    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
127D    16                        PUSH        SS 
127E    1F                        POP         DS 
127F    EB 01                     JMP         L$200 
1281                          L$199:
1281    43                        INC         BX 
1282                          L$200:
1282    8A 07                     MOV         AL,byte ptr [BX] 
1284    84 C0                     TEST        AL,AL 
1286    74 0C                     JE          L$202 
1288    3C 5C                     CMP         AL,0x5c 
128A    75 F5                     JNE         L$199 
128C    C6 07 2F                  MOV         byte ptr [BX],0x2f 
128F    EB F0                     JMP         L$199 
1291                          L$201:
1291    E9 79 01                  JMP         L$222 
1294                          L$202:
1294    BB 5B 00                  MOV         BX,offset L$311 
1297    B9 00 00                  MOV         CX,ImgNode_DATA2 
129A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
129D    8C D2                     MOV         DX,SS 
129F    9A 00 00 00 00            CALL        strstr_ 
12A4    85 D2                     TEST        DX,DX 
12A6    75 04                     JNE         L$203 
12A8    85 C0                     TEST        AX,AX 
12AA    74 0D                     JE          L$204 
12AC                          L$203:
12AC    89 C3                     MOV         BX,AX 
12AE    43                        INC         BX 
12AF    43                        INC         BX 
12B0    89 D1                     MOV         CX,DX 
12B2    9A 00 00 00 00            CALL        strcpy_ 
12B7    EB DB                     JMP         L$202 
12B9                          L$204:
12B9    BB 5F 00                  MOV         BX,offset L$312 
12BC    B9 00 00                  MOV         CX,ImgNode_DATA2 
12BF    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
12C2    8C D2                     MOV         DX,SS 
12C4    9A 00 00 00 00            CALL        strstr_ 
12C9    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
12CC    89 D7                     MOV         DI,DX 
12CE    BB 64 00                  MOV         BX,offset L$313 
12D1    B9 00 00                  MOV         CX,ImgNode_DATA2 
12D4    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
12D7    8C D2                     MOV         DX,SS 
12D9    9A 00 00 00 00            CALL        strstr_ 
12DE    89 C6                     MOV         SI,AX 
12E0    89 46 D6                  MOV         word ptr -0x2a[BP],AX 
12E3    85 D2                     TEST        DX,DX 
12E5    75 04                     JNE         L$205 
12E7    85 C0                     TEST        AX,AX 
12E9    74 06                     JE          L$206 
12EB                          L$205:
12EB    83 C6 03                  ADD         SI,0x0003 
12EE    89 76 D6                  MOV         word ptr -0x2a[BP],SI 
12F1                          L$206:
12F1    85 FF                     TEST        DI,DI 
12F3    75 06                     JNE         L$207 
12F5    83 7E E4 00               CMP         word ptr -0x1c[BP],0x0000 
12F9    74 24                     JE          L$209 
12FB                          L$207:
12FB    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
12FE    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1301    76 1C                     JBE         L$209 
1303    89 7E E6                  MOV         word ptr -0x1a[BP],DI 
1306    89 C6                     MOV         SI,AX 
1308    4E                        DEC         SI 
1309    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
130C                          L$208:
130C    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1310    76 0F                     JBE         L$210 
1312    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1315    74 0A                     JE          L$210 
1317    3B 76 D6                  CMP         SI,word ptr -0x2a[BP] 
131A    76 05                     JBE         L$210 
131C    4E                        DEC         SI 
131D    EB ED                     JMP         L$208 
131F                          L$209:
131F    EB 6A                     JMP         L$214 
1321                          L$210:
1321    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1324    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1327    75 06                     JNE         L$211 
1329    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
132D    77 33                     JA          L$213 
132F                          L$211:
132F    85 FF                     TEST        DI,DI 
1331    75 06                     JNE         L$212 
1333    83 7E E4 00               CMP         word ptr -0x1c[BP],0x0000 
1337    74 52                     JE          L$214 
1339                          L$212:
1339    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
133C    83 C3 03                  ADD         BX,0x0003 
133F    89 F9                     MOV         CX,DI 
1341    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
1344    89 FA                     MOV         DX,DI 
1346    9A 00 00 00 00            CALL        strcpy_ 
134B    BB 6D 00                  MOV         BX,offset L$315 
134E    B9 00 00                  MOV         CX,ImgNode_DATA2 
1351    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1354    8C D2                     MOV         DX,SS 
1356    9A 00 00 00 00            CALL        strstr_ 
135B    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
135E    89 D7                     MOV         DI,DX 
1360    EB CD                     JMP         L$211 
1362                          L$213:
1362    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
1365    83 C3 03                  ADD         BX,0x0003 
1368    89 F9                     MOV         CX,DI 
136A    89 F0                     MOV         AX,SI 
136C    8C DA                     MOV         DX,DS 
136E    9A 00 00 00 00            CALL        strcpy_ 
1373    BB 68 00                  MOV         BX,offset L$314 
1376    B9 00 00                  MOV         CX,ImgNode_DATA2 
1379    89 F0                     MOV         AX,SI 
137B    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
137E    9A 00 00 00 00            CALL        strstr_ 
1383    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
1386    89 D7                     MOV         DI,DX 
1388    E9 66 FF                  JMP         L$206 
138B                          L$214:
138B    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
138E    8C 56 E0                  MOV         word ptr -0x20[BP],SS 
1391    16                        PUSH        SS 
1392    07                        POP         ES 
1393    EB 01                     JMP         L$216 
1395                          L$215:
1395    43                        INC         BX 
1396                          L$216:
1396    8E 5E E0                  MOV         DS,word ptr -0x20[BP] 
1399    80 3F 00                  CMP         byte ptr [BX],0x00 
139C    74 4B                     JE          L$220 
139E    89 D9                     MOV         CX,BX 
13A0    8C D8                     MOV         AX,DS 
13A2    8C 5E D2                  MOV         word ptr -0x2e[BP],DS 
13A5    8D 7E B6                  LEA         DI,-0x4a[BP] 
13A8    16                        PUSH        SS 
13A9    1F                        POP         DS 
13AA    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
13AD    A5                        MOVSW       
13AE    A5                        MOVSW       
13AF    A4                        MOVSB       
13B0    8E D8                     MOV         DS,AX 
13B2    80 3F 26                  CMP         byte ptr [BX],0x26 
13B5    75 DE                     JNE         L$215 
13B7    31 F6                     XOR         SI,SI 
13B9    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
13BC    EB 0F                     JMP         L$219 
13BE                          L$217:
13BE    30 E4                     XOR         AH,AH 
13C0    89 C2                     MOV         DX,AX 
13C2                          L$218:
13C2    3A 52 B6                  CMP         DL,byte ptr -0x4a[BP+SI] 
13C5    75 CE                     JNE         L$215 
13C7    46                        INC         SI 
13C8    83 FE 04                  CMP         SI,0x0004 
13CB    7D 1F                     JGE         L$221 
13CD                          L$219:
13CD    89 CF                     MOV         DI,CX 
13CF    01 F7                     ADD         DI,SI 
13D1    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
13D4    84 C0                     TEST        AL,AL 
13D6    74 BD                     JE          L$215 
13D8    3C 41                     CMP         AL,0x41 
13DA    72 E2                     JB          L$217 
13DC    3C 5A                     CMP         AL,0x5a 
13DE    77 DE                     JA          L$217 
13E0    30 E4                     XOR         AH,AH 
13E2    89 C2                     MOV         DX,AX 
13E4    83 C2 20                  ADD         DX,0x0020 
13E7    EB D9                     JMP         L$218 
13E9                          L$220:
13E9    E9 05 03                  JMP         L$267 
13EC                          L$221:
13EC    8D 4F 05                  LEA         CX,0x5[BX] 
13EF    89 C8                     MOV         AX,CX 
13F1    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
13F4    9A 00 00 00 00            CALL        strlen_ 
13F9    40                        INC         AX 
13FA    50                        PUSH        AX 
13FB    8D 47 01                  LEA         AX,0x1[BX] 
13FE    89 CB                     MOV         BX,CX 
1400    8B 4E E0                  MOV         CX,word ptr -0x20[BP] 
1403    89 CA                     MOV         DX,CX 
1405    9A 00 00 00 00            CALL        memmove_ 
140A    E9 7E FF                  JMP         L$214 
140D                          L$222:
140D    BB 3F 00                  MOV         BX,0x003f 
1410    89 F8                     MOV         AX,DI 
1412    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1415    9A 00 00 00 00            CALL        strchr_ 
141A    89 C1                     MOV         CX,AX 
141C    85 D2                     TEST        DX,DX 
141E    75 04                     JNE         L$223 
1420    85 C0                     TEST        AX,AX 
1422    74 3C                     JE          L$227 
1424                          L$223:
1424    BB 2F 00                  MOV         BX,0x002f 
1427    89 F8                     MOV         AX,DI 
1429    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
142C    9A 00 00 00 00            CALL        strchr_ 
1431                          L$224:
1431    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1434    89 56 F8                  MOV         word ptr -0x8[BP],DX 
1437    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
143B    75 06                     JNE         L$225 
143D    83 7E F2 00               CMP         word ptr -0xe[BP],0x0000 
1441    74 3D                     JE          L$229 
1443                          L$225:
1443    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1446    40                        INC         AX 
1447    BB 2F 00                  MOV         BX,0x002f 
144A    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
144D    9A 00 00 00 00            CALL        strchr_ 
1452    85 D2                     TEST        DX,DX 
1454    75 04                     JNE         L$226 
1456    85 C0                     TEST        AX,AX 
1458    74 5E                     JE          L$232 
145A                          L$226:
145A    39 C8                     CMP         AX,CX 
145C    73 5A                     JAE         L$232 
145E    EB D1                     JMP         L$224 
1460                          L$227:
1460    BB 7B 00                  MOV         BX,offset L$318 
1463    B9 00 00                  MOV         CX,ImgNode_DATA2 
1466    89 F8                     MOV         AX,DI 
1468    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
146B    9A 00 00 00 00            CALL        strstr_ 
1470    85 D2                     TEST        DX,DX 
1472    75 04                     JNE         L$228 
1474    85 C0                     TEST        AX,AX 
1476    74 0A                     JE          L$230 
1478                          L$228:
1478    05 03 00                  ADD         AX,0x0003 
147B    BB 2F 00                  MOV         BX,0x002f 
147E    EB 0A                     JMP         L$231 
1480                          L$229:
1480    EB 36                     JMP         L$232 
1482                          L$230:
1482    BB 2F 00                  MOV         BX,0x002f 
1485    89 F8                     MOV         AX,DI 
1487    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
148A                          L$231:
148A    9A 00 00 00 00            CALL        strrchr_ 
148F    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1492    89 56 F8                  MOV         word ptr -0x8[BP],DX 
1495    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
1499    75 1D                     JNE         L$232 
149B    83 7E F2 00               CMP         word ptr -0xe[BP],0x0000 
149F    75 17                     JNE         L$232 
14A1    89 F8                     MOV         AX,DI 
14A3    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
14A6    9A 00 00 00 00            CALL        strlen_ 
14AB    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
14AE    89 56 F8                  MOV         word ptr -0x8[BP],DX 
14B1    89 FA                     MOV         DX,DI 
14B3    01 C2                     ADD         DX,AX 
14B5    89 56 F2                  MOV         word ptr -0xe[BP],DX 
14B8                          L$232:
14B8    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
14BB    80 3C 2F                  CMP         byte ptr [SI],0x2f 
14BE    75 3C                     JNE         L$237 
14C0    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
14C3                          L$233:
14C3    80 3C 2F                  CMP         byte ptr [SI],0x2f 
14C6    75 03                     JNE         L$234 
14C8    46                        INC         SI 
14C9    EB F8                     JMP         L$233 
14CB                          L$234:
14CB    BB 7F 00                  MOV         BX,offset L$319 
14CE    B9 00 00                  MOV         CX,ImgNode_DATA2 
14D1    89 F8                     MOV         AX,DI 
14D3    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
14D6    9A 00 00 00 00            CALL        strstr_ 
14DB    85 D2                     TEST        DX,DX 
14DD    75 04                     JNE         L$235 
14DF    85 C0                     TEST        AX,AX 
14E1    74 19                     JE          L$237 
14E3                          L$235:
14E3    05 03 00                  ADD         AX,0x0003 
14E6    BB 2F 00                  MOV         BX,0x002f 
14E9    9A 00 00 00 00            CALL        strchr_ 
14EE    85 D2                     TEST        DX,DX 
14F0    75 04                     JNE         L$236 
14F2    85 C0                     TEST        AX,AX 
14F4    74 06                     JE          L$237 
14F6                          L$236:
14F6    89 46 F2                  MOV         word ptr -0xe[BP],AX 
14F9    89 56 F8                  MOV         word ptr -0x8[BP],DX 
14FC                          L$237:
14FC    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
1500    75 06                     JNE         L$238 
1502    83 7E F2 00               CMP         word ptr -0xe[BP],0x0000 
1506    74 3C                     JE          L$243 
1508                          L$238:
1508    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
150B    16                        PUSH        SS 
150C    1F                        POP         DS 
150D    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
1510    8E C1                     MOV         ES,CX 
1512    EB 08                     JMP         L$240 
1514                          L$239:
1514    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
1517    88 17                     MOV         byte ptr [BX],DL 
1519    89 C3                     MOV         BX,AX 
151B    47                        INC         DI 
151C                          L$240:
151C    8D 47 01                  LEA         AX,0x1[BX] 
151F    3B 4E F8                  CMP         CX,word ptr -0x8[BP] 
1522    75 F0                     JNE         L$239 
1524    3B 7E F2                  CMP         DI,word ptr -0xe[BP] 
1527    75 EB                     JNE         L$239 
1529    C6 07 2F                  MOV         byte ptr [BX],0x2f 
152C    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
152F    89 C3                     MOV         BX,AX 
1531    8E C2                     MOV         ES,DX 
1533    EB 04                     JMP         L$242 
1535                          L$241:
1535    88 07                     MOV         byte ptr [BX],AL 
1537    43                        INC         BX 
1538    46                        INC         SI 
1539                          L$242:
1539    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
153C    84 C0                     TEST        AL,AL 
153E    75 F5                     JNE         L$241 
1540    88 07                     MOV         byte ptr [BX],AL 
1542    EB 1F                     JMP         L$244 
1544                          L$243:
1544    BB 83 00                  MOV         BX,offset L$320 
1547    B9 00 00                  MOV         CX,ImgNode_DATA2 
154A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
154D    8C D2                     MOV         DX,SS 
154F    9A 00 00 00 00            CALL        strcpy_ 
1554    89 F3                     MOV         BX,SI 
1556    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1559    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
155C    8C D2                     MOV         DX,SS 
155E    9A 00 00 00 00            CALL        strcpy_ 
1563                          L$244:
1563    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1566    16                        PUSH        SS 
1567    1F                        POP         DS 
1568    EB 01                     JMP         L$246 
156A                          L$245:
156A    43                        INC         BX 
156B                          L$246:
156B    8A 07                     MOV         AL,byte ptr [BX] 
156D    84 C0                     TEST        AL,AL 
156F    74 09                     JE          L$247 
1571    3C 5C                     CMP         AL,0x5c 
1573    75 F5                     JNE         L$245 
1575    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1578    EB F0                     JMP         L$245 
157A                          L$247:
157A    BB 5B 00                  MOV         BX,offset L$311 
157D    B9 00 00                  MOV         CX,ImgNode_DATA2 
1580    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1583    8C D2                     MOV         DX,SS 
1585    9A 00 00 00 00            CALL        strstr_ 
158A    85 D2                     TEST        DX,DX 
158C    75 04                     JNE         L$248 
158E    85 C0                     TEST        AX,AX 
1590    74 0D                     JE          L$249 
1592                          L$248:
1592    89 C3                     MOV         BX,AX 
1594    43                        INC         BX 
1595    43                        INC         BX 
1596    89 D1                     MOV         CX,DX 
1598    9A 00 00 00 00            CALL        strcpy_ 
159D    EB DB                     JMP         L$247 
159F                          L$249:
159F    BB 5F 00                  MOV         BX,offset L$312 
15A2    B9 00 00                  MOV         CX,ImgNode_DATA2 
15A5    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
15A8    8C D2                     MOV         DX,SS 
15AA    9A 00 00 00 00            CALL        strstr_ 
15AF    89 46 F4                  MOV         word ptr -0xc[BP],AX 
15B2    89 D7                     MOV         DI,DX 
15B4    BB 64 00                  MOV         BX,offset L$313 
15B7    B9 00 00                  MOV         CX,ImgNode_DATA2 
15BA    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
15BD    8C D2                     MOV         DX,SS 
15BF    9A 00 00 00 00            CALL        strstr_ 
15C4    89 C6                     MOV         SI,AX 
15C6    89 46 DA                  MOV         word ptr -0x26[BP],AX 
15C9    85 D2                     TEST        DX,DX 
15CB    75 04                     JNE         L$250 
15CD    85 C0                     TEST        AX,AX 
15CF    74 06                     JE          L$251 
15D1                          L$250:
15D1    83 C6 03                  ADD         SI,0x0003 
15D4    89 76 DA                  MOV         word ptr -0x26[BP],SI 
15D7                          L$251:
15D7    85 FF                     TEST        DI,DI 
15D9    75 06                     JNE         L$252 
15DB    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
15DF    74 24                     JE          L$254 
15E1                          L$252:
15E1    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
15E4    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
15E7    76 1C                     JBE         L$254 
15E9    89 7E EC                  MOV         word ptr -0x14[BP],DI 
15EC    89 C6                     MOV         SI,AX 
15EE    4E                        DEC         SI 
15EF    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
15F2                          L$253:
15F2    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
15F6    76 0F                     JBE         L$255 
15F8    80 3C 2F                  CMP         byte ptr [SI],0x2f 
15FB    74 0A                     JE          L$255 
15FD    3B 76 DA                  CMP         SI,word ptr -0x26[BP] 
1600    76 05                     JBE         L$255 
1602    4E                        DEC         SI 
1603    EB ED                     JMP         L$253 
1605                          L$254:
1605    EB 6A                     JMP         L$259 
1607                          L$255:
1607    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
160A    80 3C 2F                  CMP         byte ptr [SI],0x2f 
160D    75 06                     JNE         L$256 
160F    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1613    77 33                     JA          L$258 
1615                          L$256:
1615    85 FF                     TEST        DI,DI 
1617    75 06                     JNE         L$257 
1619    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
161D    74 52                     JE          L$259 
161F                          L$257:
161F    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1622    83 C3 03                  ADD         BX,0x0003 
1625    89 F9                     MOV         CX,DI 
1627    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
162A    89 FA                     MOV         DX,DI 
162C    9A 00 00 00 00            CALL        strcpy_ 
1631    BB 6D 00                  MOV         BX,offset L$315 
1634    B9 00 00                  MOV         CX,ImgNode_DATA2 
1637    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
163A    8C D2                     MOV         DX,SS 
163C    9A 00 00 00 00            CALL        strstr_ 
1641    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1644    89 D7                     MOV         DI,DX 
1646    EB CD                     JMP         L$256 
1648                          L$258:
1648    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
164B    83 C3 03                  ADD         BX,0x0003 
164E    89 F9                     MOV         CX,DI 
1650    89 F0                     MOV         AX,SI 
1652    8C DA                     MOV         DX,DS 
1654    9A 00 00 00 00            CALL        strcpy_ 
1659    BB 68 00                  MOV         BX,offset L$314 
165C    B9 00 00                  MOV         CX,ImgNode_DATA2 
165F    89 F0                     MOV         AX,SI 
1661    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
1664    9A 00 00 00 00            CALL        strstr_ 
1669    89 46 F4                  MOV         word ptr -0xc[BP],AX 
166C    89 D7                     MOV         DI,DX 
166E    E9 66 FF                  JMP         L$251 
1671                          L$259:
1671    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1674    8C 56 F0                  MOV         word ptr -0x10[BP],SS 
1677    16                        PUSH        SS 
1678    07                        POP         ES 
1679    EB 01                     JMP         L$261 
167B                          L$260:
167B    43                        INC         BX 
167C                          L$261:
167C    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
167F    80 3F 00                  CMP         byte ptr [BX],0x00 
1682    74 4B                     JE          L$265 
1684    89 D9                     MOV         CX,BX 
1686    8C D8                     MOV         AX,DS 
1688    8C 5E D4                  MOV         word ptr -0x2c[BP],DS 
168B    8D 7E C2                  LEA         DI,-0x3e[BP] 
168E    16                        PUSH        SS 
168F    1F                        POP         DS 
1690    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1693    A5                        MOVSW       
1694    A5                        MOVSW       
1695    A4                        MOVSB       
1696    8E D8                     MOV         DS,AX 
1698    80 3F 26                  CMP         byte ptr [BX],0x26 
169B    75 DE                     JNE         L$260 
169D    31 F6                     XOR         SI,SI 
169F    8E 5E D4                  MOV         DS,word ptr -0x2c[BP] 
16A2    EB 0F                     JMP         L$264 
16A4                          L$262:
16A4    30 E4                     XOR         AH,AH 
16A6    89 C2                     MOV         DX,AX 
16A8                          L$263:
16A8    3A 52 C2                  CMP         DL,byte ptr -0x3e[BP+SI] 
16AB    75 CE                     JNE         L$260 
16AD    46                        INC         SI 
16AE    83 FE 04                  CMP         SI,0x0004 
16B1    7D 1E                     JGE         L$266 
16B3                          L$264:
16B3    89 CF                     MOV         DI,CX 
16B5    01 F7                     ADD         DI,SI 
16B7    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
16BA    84 C0                     TEST        AL,AL 
16BC    74 BD                     JE          L$260 
16BE    3C 41                     CMP         AL,0x41 
16C0    72 E2                     JB          L$262 
16C2    3C 5A                     CMP         AL,0x5a 
16C4    77 DE                     JA          L$262 
16C6    30 E4                     XOR         AH,AH 
16C8    89 C2                     MOV         DX,AX 
16CA    83 C2 20                  ADD         DX,0x0020 
16CD    EB D9                     JMP         L$263 
16CF                          L$265:
16CF    EB 20                     JMP         L$267 
16D1                          L$266:
16D1    8D 4F 05                  LEA         CX,0x5[BX] 
16D4    89 C8                     MOV         AX,CX 
16D6    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
16D9    9A 00 00 00 00            CALL        strlen_ 
16DE    40                        INC         AX 
16DF    50                        PUSH        AX 
16E0    8D 47 01                  LEA         AX,0x1[BX] 
16E3    89 CB                     MOV         BX,CX 
16E5    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
16E8    89 CA                     MOV         DX,CX 
16EA    9A 00 00 00 00            CALL        memmove_ 
16EF    EB 80                     JMP         L$259 
16F1                          L$267:
16F1    BE 00 00                  MOV         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
16F4    8C D0                     MOV         AX,SS 
16F6    50                        PUSH        AX 
16F7    56                        PUSH        SI 
16F8    31 DB                     XOR         BX,BX 
16FA    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
16FD    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
1700    9A 00 00 00 00            CALL        void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far *, int ) 
1705    C5 5E FC                  LDS         BX,dword ptr -0x4[BP] 
1708    C6 47 32 01               MOV         byte ptr 0x32[BX],0x01 
170C    E9 AE F4                  JMP         L$119 

Routine Size: 2490 bytes,    Routine Base: ImgNode_TEXT + 0D55

170F                          void far ImageNode::FinishContent( Node far *, LoadTask far & ):
170F    56                        PUSH        SI 
1710    55                        PUSH        BP 
1711    89 E5                     MOV         BP,SP 
1713    89 CE                     MOV         SI,CX 
1715    85 C9                     TEST        CX,CX 
1717    75 0E                     JNE         L$269 
1719    85 DB                     TEST        BX,BX 
171B    75 0A                     JNE         L$269 
171D    EB 1C                     JMP         L$270 
171F                          L$268:
171F    89 F1                     MOV         CX,SI 
1721    0E                        PUSH        CS 
1722    E8 00 00                  CALL        void far ImageNode::ImageLoadError( Node far * ) 
1725    EB 14                     JMP         L$270 
1727                          L$269:
1727    8E D9                     MOV         DS,CX 
1729    8A 4F 32                  MOV         CL,byte ptr 0x32[BX] 
172C    80 F9 04                  CMP         CL,0x04 
172F    74 EE                     JE          L$268 
1731    80 F9 02                  CMP         CL,0x02 
1734    74 E9                     JE          L$268 
1736    80 F9 01                  CMP         CL,0x01 
1739    74 E4                     JE          L$268 
173B                          L$270:
173B    5D                        POP         BP 
173C    E9 82 F4                  JMP         L$120 

Routine Size: 48 bytes,    Routine Base: ImgNode_TEXT + 170F

173F                          void far ImageNode::ImageLoadError( Node far * ):
173F    56                        PUSH        SI 
1740    57                        PUSH        DI 
1741    55                        PUSH        BP 
1742    89 E5                     MOV         BP,SP 
1744    83 EC 0A                  SUB         SP,0x000a 
1747    89 DF                     MOV         DI,BX 
1749    89 4E FC                  MOV         word ptr -0x4[BP],CX 
174C    89 DE                     MOV         SI,BX 
174E    8E D9                     MOV         DS,CX 
1750    89 4E FE                  MOV         word ptr -0x2[BP],CX 
1753    80 7D 32 06               CMP         byte ptr 0x32[DI],0x06 
1757    75 03                     JNE         L$271 
1759    E9 98 00                  JMP         L$276 
175C                          L$271:
175C    83 7D 14 00               CMP         word ptr 0x14[DI],0x0000 
1760    76 09                     JBE         L$272 
1762    83 7D 16 00               CMP         word ptr 0x16[DI],0x0000 
1766    76 03                     JBE         L$272 
1768    E9 82 00                  JMP         L$275 
176B                          L$272:
176B    36 C5 1E 10 00            LDS         BX,dword ptr SS:DataPack far Assets+0x10 
1770    8B 07                     MOV         AX,word ptr [BX] 
1772    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1775    89 44 14                  MOV         word ptr 0x14[SI],AX 
1778    36 C5 1E 10 00            LDS         BX,dword ptr SS:DataPack far Assets+0x10 
177D    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1780    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1783    89 44 16                  MOV         word ptr 0x16[SI],AX 
1786    8B 5C 2E                  MOV         BX,word ptr 0x2e[SI] 
1789    8B 44 30                  MOV         AX,word ptr 0x30[SI] 
178C    85 C0                     TEST        AX,AX 
178E    75 04                     JNE         L$273 
1790    85 DB                     TEST        BX,BX 
1792    74 59                     JE          L$275 
1794                          L$273:
1794    89 C1                     MOV         CX,AX 
1796    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1799    8C D2                     MOV         DX,SS 
179B    9A 00 00 00 00            CALL        TextElement::Data far * far TextElement::Construct( Allocator far &, char const far * ) 
17A0    89 46 F8                  MOV         word ptr -0x8[BP],AX 
17A3    89 56 FA                  MOV         word ptr -0x6[BP],DX 
17A6    85 D2                     TEST        DX,DX 
17A8    75 04                     JNE         L$274 
17AA    85 C0                     TEST        AX,AX 
17AC    74 3F                     JE          L$275 
17AE                          L$274:
17AE    89 C3                     MOV         BX,AX 
17B0    89 D1                     MOV         CX,DX 
17B2    89 F8                     MOV         AX,DI 
17B4    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
17B7    9A 00 00 00 00            CALL        void far Node::InsertSibling( Node far * ) 
17BC    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
17BF    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
17C2    24 7F                     AND         AL,0x7f 
17C4    34 C0                     XOR         AL,0xc0 
17C6    04 40                     ADD         AL,0x40 
17C8    98                        CBW         
17C9    89 C3                     MOV         BX,AX 
17CB    D1 E3                     SHL         BX,0x01 
17CD    D1 E3                     SHL         BX,0x01 
17CF    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
17D4    8B 1D                     MOV         BX,word ptr [DI] 
17D6    89 5E F6                  MOV         word ptr -0xa[BP],BX 
17D9    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
17DC    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
17DF    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
17E2    89 F8                     MOV         AX,DI 
17E4    8C DA                     MOV         DX,DS 
17E6    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
17E9    26 FF 5D 10               CALL        dword ptr ES:0x10[DI] 
17ED                          L$275:
17ED    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
17F0    C6 44 32 06               MOV         byte ptr 0x32[SI],0x06 
17F4                          L$276:
17F4    89 EC                     MOV         SP,BP 
17F6    5D                        POP         BP 
17F7    5F                        POP         DI 
17F8    5E                        POP         SI 
17F9    CB                        RETF        

Routine Size: 187 bytes,    Routine Base: ImgNode_TEXT + 173F

17FA                          bool far ImageNode::ParseContent( Node far *, char far *, int unsigned ):
17FA    56                        PUSH        SI 
17FB    57                        PUSH        DI 
17FC    55                        PUSH        BP 
17FD    89 E5                     MOV         BP,SP 
17FF    83 EC 16                  SUB         SP,0x0016 
1802    89 C6                     MOV         SI,AX 
1804    89 56 F6                  MOV         word ptr -0xa[BP],DX 
1807    89 5E F4                  MOV         word ptr -0xc[BP],BX 
180A    89 4E FA                  MOV         word ptr -0x6[BP],CX 
180D    89 DF                     MOV         DI,BX 
180F    8E D9                     MOV         DS,CX 
1811    89 4E F8                  MOV         word ptr -0x8[BP],CX 
1814    80 7F 32 01               CMP         byte ptr 0x32[BX],0x01 
1818    75 50                     JNE         L$280 
181A    83 7F 14 00               CMP         word ptr 0x14[BX],0x0000 
181E    76 06                     JBE         L$277 
1820    83 7F 16 00               CMP         word ptr 0x16[BX],0x0000 
1824    77 04                     JA          L$278 
1826                          L$277:
1826    B0 01                     MOV         AL,0x01 
1828    EB 02                     JMP         L$279 
182A                          L$278:
182A    30 C0                     XOR         AL,AL 
182C                          L$279:
182C    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
182F    36 8B 16 00 00            MOV         DX,word ptr SS:App far * far App::app 
1834    36 8B 1E 02 00            MOV         BX,word ptr SS:App far * far App::app+0x2 
1839    89 5E F0                  MOV         word ptr -0x10[BP],BX 
183C    81 C2 FC 21               ADD         DX,0x21fc 
1840    89 56 EC                  MOV         word ptr -0x14[BP],DX 
1843    36 8A 26 00 00            MOV         AH,byte ptr SS:AppConfig far App::config 
1848    80 E4 01                  AND         AH,0x01 
184B    75 20                     JNE         L$281 
184D    84 C0                     TEST        AL,AL 
184F    75 1C                     JNE         L$281 
1851    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1854    C6 45 32 02               MOV         byte ptr 0x32[DI],0x02 
1858    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
185B    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
185E    89 F0                     MOV         AX,SI 
1860    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1863    0E                        PUSH        CS 
1864    E8 00 00                  CALL        void far ImageNode::FinishImageLoadSuccess( Node far * ) 
1867    E9 D8 EA                  JMP         L$63 
186A                          L$280:
186A    E9 B4 00                  JMP         L$288 
186D                          L$281:
186D    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
1871    24 01                     AND         AL,0x01 
1873    75 4C                     JNE         L$282 
1875    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
1879    74 46                     JE          L$282 
187B    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
187E    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
1881    89 F8                     MOV         AX,DI 
1883    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1886    E8 00 00                  CALL        bool far IsJpegLoad( ImageNode::Data far *, LoadTask far & ) 
1889    84 C0                     TEST        AL,AL 
188B    74 34                     JE          L$282 
188D    89 F0                     MOV         AX,SI 
188F    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1892    0E                        PUSH        CS 
1893    E8 00 00                  CALL        void far ImageNode::ResetJpegDimensionScanner() 
1896    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1899    C6 45 32 02               MOV         byte ptr 0x32[DI],0x02 
189D    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
18A0    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
18A5    31 C0                     XOR         AX,AX 
18A7    50                        PUSH        AX 
18A8    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
18AC    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
18B1    05 22 1D                  ADD         AX,0x1d22 
18B4    BB 8B 00                  MOV         BX,offset L$321 
18B7    B9 00 00                  MOV         CX,ImgNode_DATA2 
18BA    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
18BF    EB 60                     JMP         L$288 
18C1                          L$282:
18C1    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
18C4    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
18C7    89 F8                     MOV         AX,DI 
18C9    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
18CC    E8 00 00                  CALL        ImageDecoder far * far CreateDecoderForImageLoad( ImageNode::Data far *, LoadTask far & ) 
18CF    85 D2                     TEST        DX,DX 
18D1    75 04                     JNE         L$283 
18D3    85 C0                     TEST        AX,AX 
18D5    74 2A                     JE          L$286 
18D7                          L$283:
18D7    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
18DA    84 C0                     TEST        AL,AL 
18DC    74 02                     JE          L$284 
18DE    B0 01                     MOV         AL,0x01 
18E0                          L$284:
18E0    30 E4                     XOR         AH,AH 
18E2    50                        PUSH        AX 
18E3    8D 5D 14                  LEA         BX,0x14[DI] 
18E6    9A 00 00 00 00            CALL        ImageDecoder far * far ImageDecoder::Get() 
18EB    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
18EE    9A 00 00 00 00            CALL        void far ImageDecoder::Begin( Image far *, bool ) 
18F3    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
18F7    74 04                     JE          L$285 
18F9    B0 02                     MOV         AL,0x02 
18FB    EB 16                     JMP         L$287 
18FD                          L$285:
18FD    B0 04                     MOV         AL,0x04 
18FF    EB 12                     JMP         L$287 
1901                          L$286:
1901    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1904    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1907    89 F0                     MOV         AX,SI 
1909    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
190C    0E                        PUSH        CS 
190D    E8 00 00                  CALL        void far ImageNode::ImageLoadError( Node far * ) 
1910    E9 2F EA                  JMP         L$63 
1913                          L$287:
1913    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1916    88 45 32                  MOV         byte ptr 0x32[DI],AL 
1919    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
191C    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
1921                          L$288:
1921    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
1925    24 01                     AND         AL,0x01 
1927    75 5B                     JNE         L$292 
1929    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
192C    80 7D 32 02               CMP         byte ptr 0x32[DI],0x02 
1930    75 52                     JNE         L$292 
1932    FF 76 0E                  PUSH        word ptr 0xe[BP] 
1935    FF 76 0C                  PUSH        word ptr 0xc[BP] 
1938    FF 76 0A                  PUSH        word ptr 0xa[BP] 
193B    8D 5D 14                  LEA         BX,0x14[DI] 
193E    8C D9                     MOV         CX,DS 
1940    89 F0                     MOV         AX,SI 
1942    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1945    0E                        PUSH        CS 
1946    E8 00 00                  CALL        char unsigned far ImageNode::ScanJpegDimensions( Image far *, char unsigned far *, int unsigned ) 
1949    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
194C    3C 01                     CMP         AL,0x01 
194E    75 11                     JNE         L$289 
1950    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1953    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1956    89 F0                     MOV         AX,SI 
1958    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
195B    0E                        PUSH        CS 
195C    E8 00 00                  CALL        void far ImageNode::FinishImageLoadSuccess( Node far * ) 
195F    EB 13                     JMP         L$290 
1961                          L$289:
1961    3C 02                     CMP         AL,0x02 
1963    75 0F                     JNE         L$290 
1965    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1968    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
196B    89 F0                     MOV         AX,SI 
196D    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1970    0E                        PUSH        CS 
1971    E8 00 00                  CALL        void far ImageNode::ImageLoadError( Node far * ) 
1974                          L$290:
1974    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
1978    75 05                     JNE         L$291 
197A    B0 01                     MOV         AL,0x01 
197C    E9 C5 E9                  JMP         L$64 
197F                          L$291:
197F    30 C0                     XOR         AL,AL 
1981    E9 C0 E9                  JMP         L$64 
1984                          L$292:
1984    9A 00 00 00 00            CALL        ImageDecoder far * far ImageDecoder::Get() 
1989    89 46 EA                  MOV         word ptr -0x16[BP],AX 
198C    89 56 EE                  MOV         word ptr -0x12[BP],DX 
198F    85 D2                     TEST        DX,DX 
1991    75 15                     JNE         L$293 
1993    85 C0                     TEST        AX,AX 
1995    75 11                     JNE         L$293 
1997    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
199A    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
199D    89 F0                     MOV         AX,SI 
199F    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
19A2    0E                        PUSH        CS 
19A3    E8 00 00                  CALL        void far ImageNode::ImageLoadError( Node far * ) 
19A6    EB D7                     JMP         L$291 
19A8                          L$293:
19A8    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
19AB    80 7D 32 04               CMP         byte ptr 0x32[DI],0x04 
19AF    75 5D                     JNE         L$295 
19B1    36 8B 1E 00 00            MOV         BX,word ptr SS:App far * far App::app 
19B6    36 8B 0E 02 00            MOV         CX,word ptr SS:App far * far App::app+0x2 
19BB    89 4E F2                  MOV         word ptr -0xe[BP],CX 
19BE    81 C3 FC 21               ADD         BX,0x21fc 
19C2    89 D8                     MOV         AX,BX 
19C4    89 CA                     MOV         DX,CX 
19C6    9A 00 00 00 00            CALL        bool far LoadTask::IsDownloadComplete() 
19CB    84 C0                     TEST        AL,AL 
19CD    75 16                     JNE         L$294 
19CF    8E D9                     MOV         DS,CX 
19D1    80 BF 00 02 00            CMP         byte ptr 0x200[BX],0x00 
19D6    75 36                     JNE         L$295 
19D8    89 D8                     MOV         AX,BX 
19DA    89 CA                     MOV         DX,CX 
19DC    9A 00 00 00 00            CALL        bool far LoadTask::HasContent() 
19E1    84 C0                     TEST        AL,AL 
19E3    75 29                     JNE         L$295 
19E5                          L$294:
19E5    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
19E8    89 F8                     MOV         AX,DI 
19EA    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
19ED    E8 00 00                  CALL        bool far IsJpegLoad( ImageNode::Data far *, LoadTask far & ) 
19F0    84 C0                     TEST        AL,AL 
19F2    74 1A                     JE          L$295 
19F4    31 C0                     XOR         AX,AX 
19F6    50                        PUSH        AX 
19F7    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
19FB    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
1A00    05 22 1D                  ADD         AX,0x1d22 
1A03    BB A0 00                  MOV         BX,offset L$322 
1A06    B9 00 00                  MOV         CX,ImgNode_DATA2 
1A09    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
1A0E                          L$295:
1A0E    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
1A11    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
1A14    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1A17    FF 76 0E                  PUSH        word ptr 0xe[BP] 
1A1A    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1A1D    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
1A20    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
1A23    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
1A26    FF 1D                     CALL        dword ptr [DI] 
1A28    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
1A2B    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
1A2E    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
1A31    3C 02                     CMP         AL,0x02 
1A33    75 11                     JNE         L$296 
1A35    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1A38    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1A3B    89 F0                     MOV         AX,SI 
1A3D    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1A40    0E                        PUSH        CS 
1A41    E8 00 00                  CALL        void far ImageNode::FinishImageLoadSuccess( Node far * ) 
1A44    EB 61                     JMP         L$299 
1A46                          L$296:
1A46    3C 04                     CMP         AL,0x04 
1A48    75 1C                     JNE         L$297 
1A4A    31 C0                     XOR         AX,AX 
1A4C    50                        PUSH        AX 
1A4D    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
1A51    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
1A56    05 22 1D                  ADD         AX,0x1d22 
1A59    BB C2 00                  MOV         BX,offset L$323 
1A5C    B9 00 00                  MOV         CX,ImgNode_DATA2 
1A5F    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
1A64    EB 32                     JMP         L$298 
1A66                          L$297:
1A66    3C 01                     CMP         AL,0x01 
1A68    75 2E                     JNE         L$298 
1A6A    8B 7F 02                  MOV         DI,word ptr 0x2[BX] 
1A6D    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
1A70    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
1A73    39 C7                     CMP         DI,AX 
1A75    7E 30                     JLE         L$299 
1A77    57                        PUSH        DI 
1A78    50                        PUSH        AX 
1A79    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
1A7D    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
1A82    05 E0 02                  ADD         AX,0x02e0 
1A85    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1A88    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1A8B    9A 00 00 00 00            CALL        void far PageRenderer::MarkNodeDirty( Node far *, int, int ) 
1A90    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
1A93    89 7C 04                  MOV         word ptr 0x4[SI],DI 
1A96    EB 0F                     JMP         L$299 
1A98                          L$298:
1A98    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1A9B    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1A9E    89 F0                     MOV         AX,SI 
1AA0    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1AA3    0E                        PUSH        CS 
1AA4    E8 00 00                  CALL        void far ImageNode::ImageLoadError( Node far * ) 
1AA7                          L$299:
1AA7    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
1AAA    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
1AAD    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
1AB0    3C 01                     CMP         AL,0x01 
1AB2    74 03                     JE          L$300 
1AB4    E9 8B E8                  JMP         L$63 
1AB7                          L$300:
1AB7    E9 8A E8                  JMP         L$64 

Routine Size: 704 bytes,    Routine Base: ImgNode_TEXT + 17FA

No disassembly errors

List of external references

SYMBOL
-------
__I4D			0CD1 
__I4M			0CB6 
App far * far App::app	0459 0552 0557 059B 05BC 05C1 06AD 06B2 06DD 0AEE 0B62 0E00 0E40 0E45 0E67 0E6C 1832 1837 18AA 18AF 19B4 19B9 19F9 19FE 1A4F 1A54 1A7B 1A80 
AppConfig far App::config
			0373 0592 0D85 0DBC 1846 186F 1923 
bool far CanReuseImageState( ImageNode::Data far * )
			04CA 
bool far ImageNode::Data::IsBrokenImageWithoutDimensions()
			091A 
bool far IsJpegLoad( ImageNode::Data far *, LoadTask far & )
			0369 1887 19EE 
bool far IsJpegSource( char const far * )
			012E 0DB2 0DCE 
bool far IsJpegStartOfFrameMarker( char unsigned )
			025B 
bool far LoadTask::HasContent()
			0E4B 19DD 
bool far LoadTask::IsDownloadComplete()
			19C7 
bool far Node::IsChildOf( Node far * )
			0B81 
bool far TryReuseImageContent( Node far * )
			0DE8 
char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]
			1005 11CD 13AB 1691 
char unsigned far ImageNode::ScanJpegDimensions( Image far *, char unsigned far *, int unsigned )
			1947 
char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]
			0E83 0E8B 
DataPack far Assets	08F5 08F9 0900 0904 0BD4 176E 177B 
ElementStyle const far & far Node::GetStyle()
			0B15 
Font far * far Node::GetStyleFont()
			0AE3 
GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result
			0E91 0ECD 0ED7 0EF4 0F1C 0F31 0F5B 0F6A 0F87 0FAE 0FE8 1086 1095 109F 10BC 10E4 10F9 1123 1132 114F 1176 11B0 123C 1249 1262 126E 127B 129B 12C0 12D5 12FF 130E 132B 1352 138C 1509 154B 155A 1564 1581 15A6 15BB 15E5 15F4 1611 1638 1672 16F2 
ImageDecoder far * far CreateDecoderForImageLoad( ImageNode::Data far *, LoadTask far & )
			18CD 
ImageDecoder far * far ImageDecoder::Create( ImageDecoder::DecoderType )
			0386 
ImageDecoder far * far ImageDecoder::CreateFromExtension( char const far * )
			0411 
ImageDecoder far * far ImageDecoder::Get()
			073D 18E7 1985 
ImageNode::Data far * far Allocator::Alloc<ImageNode::Data far >()
			0BF2 
int far Layout::CalculateHeight( ExplicitDimension )
			0C52 
int far Layout::CalculateWidth( ExplicitDimension )
			0C28 
LinearAllocator far MemoryManager::pageAllocator
			1797 
memmove_		1060 1228 1406 16EB 
Node far * far Node::GetNextInTree()
			046B 05E0 
NodeHandler far * far Node::nodeHandlers[]
			17D2 
strchr_			0EB7 124E 1416 142D 144E 14EA 
strcmp_			04BC 062F 
strcpy_			0ED2 0F0C 0FA3 0FCB 108B 109A 10D4 116B 1193 1241 1276 12B3 1347 136F 1550 155F 1599 162D 1655 
strlen_			002D 104F 1217 1267 13F5 14A7 16DA 
strnicmp_		007C 009A 011D 03CB 03E3 
strrchr_		148B 
strstr_			0EA0 0EF9 0F21 0F36 0FB3 0FDB 1072 10C1 10E9 10FE 117B 11A3 12A0 12C5 12DA 1357 137F 146C 14D7 1586 15AB 15C0 163D 1665 
TextElement::Data far * far TextElement::Construct( Allocator far &, char const far * )
			179C 
void (far * const far __vftbl[])()
			0159 015E 
void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType )
			18BB 1A0A 1A60 
void far ImageDecoder::Begin( Image far *, bool )
			18EF 
void far ImageDecoder::CalculateImageDimensions( Image far *, int, int )
			02F9 
void far ImageNode::FinishImageLoadSuccess( Node far * )
			1865 195D 1A42 
void far ImageNode::ImageLoadError( Node far * )
			0DDE 1723 190E 1972 19A4 1AA5 
void far ImageNode::ResetJpegDimensionScanner()
			1894 
void far Layout::BreakNewLine()
			0D12 
void far Layout::ProgressCursor( Node far *, int, int )
			0D4E 
void far Layout::RecalculateLayout()
			05A8 
void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far *, int )
			1701 
void far MemoryDebugLog( char const far *, ... )
			031E 
void far Node::InsertSibling( Node far * )
			17B8 
void far PageRenderer::MarkNodeDirty( Node far *, int, int )
			0563 05C7 06BE 1A8C 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000001 bytes
0000                          char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]:

BSS Size: 1 bytes

Segment: ImgNode_DATA1 PARA USE16 00000000 bytes

File contains no line numbers.
Comdat: void far NodeHandler::ApplyStyle( Node far * ) SEGMENT ANY 'ImgNode_TEXT' 00000001 bytes
0000                          L$301:
0000                          void far NodeHandler::ApplyStyle( Node far * ):
0000    CB                        RETF        

Routine Size: 1 bytes,    Routine Base: W?ApplyStyle$:NodeHandler$f(pf$Node$$)v + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: bool far NodeHandler::HandleEvent( Node far *, Event const far & ) SEGMENT ANY 'ImgNode_TEXT' 00000009 bytes
0000                          L$302:
0000                          bool far NodeHandler::HandleEvent( Node far *, Event const far & ):
0000    55                        PUSH        BP 
0001    89 E5                     MOV         BP,SP 
0003    30 C0                     XOR         AL,AL 
0005    5D                        POP         BP 
0006    CA 04 00                  RETF        0x0004 

Routine Size: 9 bytes,    Routine Base: W?HandleEvent$:NodeHandler$f(pf$Node$$rfx$Event$$)q + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: bool far ImageNode::CanPick( Node far * ) SEGMENT ANY 'ImgNode_TEXT' 00000003 bytes
0000                          L$303:
0000                          bool far ImageNode::CanPick( Node far * ):
0000    B0 01                     MOV         AL,0x01 
0002    CB                        RETF        

Routine Size: 3 bytes,    Routine Base: W?CanPick$:ImageNode$f(pf$Node$$)q + 0000

No disassembly errors

List of external references

SYMBOL
-------

Segment: ImgNode_DATA2 BYTE USE16 000000D8 bytes
0000                          L$304:
0000    6A 70 67 00                                     jpg.
0004                          L$305:
0004    6A 70 65 67 00                                  jpeg.
0009                          L$306:
0009    69 6D 61 67 65 2F 6A 70 65 67 00                image/jpeg.
0014                          L$307:
0014    4A 50 45 47 20 64 69 6D 65 6E 73 69 6F 6E 73 20 JPEG dimensions 
0024    6F 6B 20 73 72 63 3D 25 75 78 25 75 20 6F 75 74 ok src=%ux%u out
0034    3D 25 75 78 25 75 20 6C 69 67 68 74 3D 31 00    =%ux%u light=1.
0043                          L$308:
0043    69 6D 61 67 65 2F 67 69 66 00                   image/gif.
004D                          L$309:
004D    69 6D 61 67 65 2F 70 6E 67 00                   image/png.
0057                          L$310:
0057    3A 2F 2F 00                                     ://.
005B                          L$311:
005B    2F 2E 2F 00                                     /./.
005F                          L$312:
005F    2F 2E 2E 2F 00                                  /../.
0064                          L$313:
0064    3A 2F 2F 00                                     ://.
0068                          L$314:
0068    2F 2E 2E 2F 00                                  /../.
006D                          L$315:
006D    2F 2E 2E 2F 00                                  /../.
0072                          L$316:
0072    2F 2F 00                                        //.
0075                          L$317:
0075    68 74 74 70 3A 00                               http:.
007B                          L$318:
007B    3A 2F 2F 00                                     ://.
007F                          L$319:
007F    3A 2F 2F 00                                     ://.
0083                          L$320:
0083    68 74 74 70 3A 2F 2F 00                         http://.
008B                          L$321:
008B    52 65 61 64 69 6E 67 20 4A 50 45 47 20 73 69 7A Reading JPEG siz
009B    65 2E 2E 2E 00                                  e....
00A0                          L$322:
00A0    4A 50 45 47 20 44 65 63 6F 64 65 20 28 50 72 65 JPEG Decode (Pre
00B0    73 73 20 45 53 43 20 74 6F 20 63 61 6E 63 65 6C ss ESC to cancel
00C0    29 00                                           ).
00C2                          L$323:
00C2    4A 50 45 47 20 64 65 63 6F 64 65 20 63 61 6E 63 JPEG decode canc
00D2    65 6C 6C 65 64 00                               elled.

File contains no line numbers.
Comdat: far MemBlockHandle::MemBlockHandle( MemBlockHandle const far & ) SEGMENT ANY 'ImgNode_TEXT' 00000018 bytes
0000                          far MemBlockHandle::MemBlockHandle( MemBlockHandle const far & ):
0000    56                        PUSH        SI 
0001    89 C6                     MOV         SI,AX 
0003    8E C2                     MOV         ES,DX 
0005    8E D9                     MOV         DS,CX 
0007    8A 07                     MOV         AL,byte ptr [BX] 
0009    26 88 04                  MOV         byte ptr ES:[SI],AL 
000C    43                        INC         BX 
000D    8D 44 01                  LEA         AX,0x1[SI] 
0010    9A 00 00 00 00            CALL        far MemBlockHandle::__fdhid::__fdhid( MemBlockHandle::__fdhid const far & ) 
0015    48                        DEC         AX 
0016    5E                        POP         SI 
0017    CB                        RETF        

Routine Size: 24 bytes,    Routine Base: W?$ct:MemBlockHandle$f(rfx$0$)_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far MemBlockHandle::__fdhid::__fdhid( MemBlockHandle::__fdhid const far & )
			0011 

File contains no line numbers.
Comdat: far MemBlockHandle::__fdhid::__fdhid( MemBlockHandle::__fdhid const far & ) SEGMENT ANY 'ImgNode_TEXT' 00000010 bytes
0000                          far MemBlockHandle::__fdhid::__fdhid( MemBlockHandle::__fdhid const far & ):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    8E C2                     MOV         ES,DX 
0004    89 C7                     MOV         DI,AX 
0006    8E D9                     MOV         DS,CX 
0008    89 DE                     MOV         SI,BX 
000A    A5                        MOVSW       
000B    A5                        MOVSW       
000C    A5                        MOVSW       
000D    5F                        POP         DI 
000E    5E                        POP         SI 
000F    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: W?$ct:__fdhid$:MemBlockHandle$f(rfx$0:1$)_ + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: ImageNode::Data far * far Allocator::Alloc<ImageNode::Data far >() SEGMENT ANY 'ImgNode_TEXT' 00000096 bytes
0000                          ImageNode::Data far * far Allocator::Alloc<ImageNode::Data far >():
0000    53                        PUSH        BX 
0001    51                        PUSH        CX 
0002    56                        PUSH        SI 
0003    57                        PUSH        DI 
0004    89 C6                     MOV         SI,AX 
0006    8E DA                     MOV         DS,DX 
0008    C4 3C                     LES         DI,dword ptr [SI] 
000A    BB 38 00                  MOV         BX,0x0038 
000D    26 FF 1D                  CALL        dword ptr ES:[DI] 
0010    85 D2                     TEST        DX,DX 
0012    75 04                     JNE         L$324 
0014    85 C0                     TEST        AX,AX 
0016    74 75                     JE          L$326 
0018                          L$324:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 38 00                  MOV         AX,0x0038 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    85 D2                     TEST        DX,DX 
0026    75 04                     JNE         L$325 
0028    85 C0                     TEST        AX,AX 
002A    74 65                     JE          L$327 
002C                          L$325:
002C    BB 03 00                  MOV         BX,0x0003 
002F    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
0034    8E DA                     MOV         DS,DX 
0036    89 C3                     MOV         BX,AX 
0038    83 C3 1C                  ADD         BX,0x001c 
003B    C6 07 00                  MOV         byte ptr [BX],0x00 
003E    83 EB 08                  SUB         BX,0x0008 
0041    C7 47 12 00 00            MOV         word ptr 0x12[BX],0x0000 
0046    8B 47 12                  MOV         AX,word ptr 0x12[BX] 
0049    89 47 10                  MOV         word ptr 0x10[BX],AX 
004C    89 47 04                  MOV         word ptr 0x4[BX],AX 
004F    89 47 02                  MOV         word ptr 0x2[BX],AX 
0052    89 07                     MOV         word ptr [BX],AX 
0054    C6 47 06 00               MOV         byte ptr 0x6[BX],0x00 
0058    C6 47 14 00               MOV         byte ptr 0x14[BX],0x00 
005C    83 EB 14                  SUB         BX,0x0014 
005F    C7 47 2A 00 00            MOV         word ptr 0x2a[BX],0x0000 
0064    C7 47 2C 00 00            MOV         word ptr 0x2c[BX],0x0000 
0069    C7 47 2E 00 00            MOV         word ptr 0x2e[BX],0x0000 
006E    C7 47 30 00 00            MOV         word ptr 0x30[BX],0x0000 
0073    C6 47 32 00               MOV         byte ptr 0x32[BX],0x00 
0077    C6 47 33 00               MOV         byte ptr 0x33[BX],0x00 
007B    83 C3 34                  ADD         BX,0x0034 
007E    C7 07 00 00               MOV         word ptr [BX],0x0000 
0082    43                        INC         BX 
0083    43                        INC         BX 
0084    C7 07 00 00               MOV         word ptr [BX],0x0000 
0088    8D 47 CA                  LEA         AX,-0x36[BX] 
008B    EB 04                     JMP         L$327 
008D                          L$326:
008D    31 C0                     XOR         AX,AX 
008F    31 D2                     XOR         DX,DX 
0091                          L$327:
0091    5F                        POP         DI 
0092    5E                        POP         SI 
0093    59                        POP         CX 
0094    5B                        POP         BX 
0095    CB                        RETF        

Routine Size: 150 bytes,    Routine Base: W?Alloc$::1f$Data$:ImageNode$$:Allocator$f()pf$1:2$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far Node::Node( Node::Type )
			0030 
void far * far operator new( int unsigned, void far * )
			0020 

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'ImgNode_DATA1' 00000030 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far ImageNode::Draw( DrawContext far &, Node far * )
0008    00 00 00 00                                     DD	void far ImageNode::GenerateLayout( Layout far &, Node far * )
000C    00 00 00 00                                     DD	void far ImageNode::BeginLayoutContext( Layout far &, Node far * )
0010    00 00 00 00                                     DD	void far NodeHandler::EndLayoutContext( Layout far &, Node far * )
0014    00 00 00 00                                     DD	L$301
0018    00 00 00 00                                     DD	Node far * far NodeHandler::Pick( Node far *, int, int )
001C    00 00 00 00                                     DD	L$303
0020    00 00 00 00                                     DD	L$302
0024    00 00 00 00                                     DD	void far ImageNode::LoadContent( Node far *, LoadTask far & )
0028    00 00 00 00                                     DD	bool far ImageNode::ParseContent( Node far *, char far *, int unsigned )
002C    00 00 00 00                                     DD	void far ImageNode::FinishContent( Node far *, LoadTask far & )

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'ImgNode_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$328 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$329 
0018                          L$328:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$330 
0026                          L$329:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$330:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'ImgNode_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$331 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$332 
0018                          L$331:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$333 
0026                          L$332:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$333:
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
bool far ImageNode::Data::IsBrokenImageWithoutDimensions()
			ImgNode_TEXT		00000BC5
bool far ImageNode::ParseContent( Node far *, char far *, int unsigned )
			ImgNode_TEXT		000017FA
bool far ImageNode::ShouldLoadDimensionsWhenImagesDisabled( Node far * )
			ImgNode_TEXT		00000BF6
char unsigned far ImageNode::ScanJpegDimensions( Image far *, char unsigned far *, int unsigned )
			ImgNode_TEXT		00000199
far ImageNode::ImageNode()
			ImgNode_TEXT		00000139
ImageNode::Data far * far ImageNode::Construct( Allocator far & )
			ImgNode_TEXT		00000BF1
void far ImageNode::BeginLayoutContext( Layout far &, Node far * )
			ImgNode_TEXT		00000BF9
void far ImageNode::Draw( DrawContext far &, Node far * )
			ImgNode_TEXT		000006C4
void far ImageNode::FinishContent( Node far *, LoadTask far & )
			ImgNode_TEXT		0000170F
void far ImageNode::FinishImageLoadSuccess( Node far * )
			ImgNode_TEXT		00000569
void far ImageNode::GenerateLayout( Layout far &, Node far * )
			ImgNode_TEXT		00000C67
void far ImageNode::ImageLoadError( Node far * )
			ImgNode_TEXT		0000173F
void far ImageNode::LoadContent( Node far *, LoadTask far & )
			ImgNode_TEXT		00000D55
void far ImageNode::ResetJpegDimensionScanner()
			ImgNode_TEXT		00000162
