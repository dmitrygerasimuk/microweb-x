Module: F:\DOS\MICROWEB\dev\src\Nodes\ImgNode.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: ImgNode_TEXT BYTE USE16 00001AC2 bytes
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
0071    BB 00 00                  MOV         BX,offset L$302 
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
008E    BB 04 00                  MOV         BX,offset L$303 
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
0116    BB 09 00                  MOV         BX,offset L$304 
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
0319    B8 14 00                  MOV         AX,offset L$305 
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
0356    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0359    89 DE                     MOV         SI,BX 
035B    89 4E FC                  MOV         word ptr -0x4[BP],CX 
035E    31 C0                     XOR         AX,AX 
0360    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0363    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0366    89 F8                     MOV         AX,DI 
0368    E8 00 00                  CALL        bool far IsJpegLoad( ImageNode::Data far *, LoadTask far & ) 
036B    84 C0                     TEST        AL,AL 
036D    74 0B                     JE          L$66 
036F    B8 02 00                  MOV         AX,0x0002 
0372                          L$65:
0372    9A 00 00 00 00            CALL        ImageDecoder far * far ImageDecoder::Create( ImageDecoder::DecoderType ) 
0377    E9 8E 00                  JMP         L$73 
037A                          L$66:
037A    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
037D    80 BC 00 02 01            CMP         byte ptr 0x200[SI],0x01 
0382    75 53                     JNE         L$69 
0384    8B 84 02 02               MOV         AX,word ptr 0x202[SI] 
0388    8B 94 04 02               MOV         DX,word ptr 0x204[SI] 
038C    85 D2                     TEST        DX,DX 
038E    75 04                     JNE         L$67 
0390    85 C0                     TEST        AX,AX 
0392    74 43                     JE          L$69 
0394                          L$67:
0394    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0397    89 C6                     MOV         SI,AX 
0399    81 C6 5F 06               ADD         SI,0x065f 
039D    85 D2                     TEST        DX,DX 
039F    75 04                     JNE         L$68 
03A1    85 F6                     TEST        SI,SI 
03A3    74 32                     JE          L$69 
03A5                          L$68:
03A5    B8 09 00                  MOV         AX,0x0009 
03A8    50                        PUSH        AX 
03A9    BB 43 00                  MOV         BX,offset L$306 
03AC    B9 00 00                  MOV         CX,ImgNode_DATA2 
03AF    89 F0                     MOV         AX,SI 
03B1    9A 00 00 00 00            CALL        strnicmp_ 
03B6    85 C0                     TEST        AX,AX 
03B8    74 B8                     JE          L$65 
03BA    B8 09 00                  MOV         AX,0x0009 
03BD    50                        PUSH        AX 
03BE    BB 4D 00                  MOV         BX,offset L$307 
03C1    B9 00 00                  MOV         CX,ImgNode_DATA2 
03C4    89 F0                     MOV         AX,SI 
03C6    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
03C9    9A 00 00 00 00            CALL        strnicmp_ 
03CE    85 C0                     TEST        AX,AX 
03D0    75 05                     JNE         L$69 
03D2    B8 01 00                  MOV         AX,0x0001 
03D5    EB 9B                     JMP         L$65 
03D7                          L$69:
03D7    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
03DA    85 C0                     TEST        AX,AX 
03DC    75 04                     JNE         L$70 
03DE    85 FF                     TEST        DI,DI 
03E0    74 20                     JE          L$72 
03E2                          L$70:
03E2    8E D8                     MOV         DS,AX 
03E4    8B 55 2A                  MOV         DX,word ptr 0x2a[DI] 
03E7    8B 45 2C                  MOV         AX,word ptr 0x2c[DI] 
03EA    85 C0                     TEST        AX,AX 
03EC    75 04                     JNE         L$71 
03EE    85 D2                     TEST        DX,DX 
03F0    74 10                     JE          L$72 
03F2                          L$71:
03F2    89 D0                     MOV         AX,DX 
03F4    8B 55 2C                  MOV         DX,word ptr 0x2c[DI] 
03F7    9A 00 00 00 00            CALL        ImageDecoder far * far ImageDecoder::CreateFromExtension( char const far * ) 
03FC    89 46 F6                  MOV         word ptr -0xa[BP],AX 
03FF    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0402                          L$72:
0402    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0405    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0408                          L$73:
0408    89 EC                     MOV         SP,BP 
040A    5D                        POP         BP 
040B    5F                        POP         DI 
040C    5E                        POP         SI 
040D    C3                        RET         
040E                          bool far TryReuseImageContent( Node far * ):
040E    53                        PUSH        BX 
040F    51                        PUSH        CX 
0410    56                        PUSH        SI 
0411    57                        PUSH        DI 
0412    55                        PUSH        BP 
0413    89 E5                     MOV         BP,SP 
0415    83 EC 0A                  SUB         SP,0x000a 
0418    50                        PUSH        AX 
0419    52                        PUSH        DX 
041A    89 46 FC                  MOV         word ptr -0x4[BP],AX 
041D    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0420    85 D2                     TEST        DX,DX 
0422    75 07                     JNE         L$75 
0424    85 C0                     TEST        AX,AX 
0426    75 03                     JNE         L$75 
0428                          L$74:
0428    E9 8D FC                  JMP         L$15 
042B                          L$75:
042B    8E DA                     MOV         DS,DX 
042D    89 C6                     MOV         SI,AX 
042F    8B 54 2A                  MOV         DX,word ptr 0x2a[SI] 
0432    8B 44 2C                  MOV         AX,word ptr 0x2c[SI] 
0435    85 C0                     TEST        AX,AX 
0437    75 04                     JNE         L$76 
0439    85 D2                     TEST        DX,DX 
043B    74 EB                     JE          L$74 
043D                          L$76:
043D    36 C5 36 00 00            LDS         SI,dword ptr SS:App far * far App::app 
0442    8B 84 5A 02               MOV         AX,word ptr 0x25a[SI] 
0446    8B 94 5C 02               MOV         DX,word ptr 0x25c[SI] 
044A    EB 0A                     JMP         L$78 
044C                          L$77:
044C    89 F0                     MOV         AX,SI 
044E    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
0451    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
0456                          L$78:
0456    89 C6                     MOV         SI,AX 
0458    89 56 F6                  MOV         word ptr -0xa[BP],DX 
045B    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
045E    85 C0                     TEST        AX,AX 
0460    75 04                     JNE         L$79 
0462    85 F6                     TEST        SI,SI 
0464    74 C2                     JE          L$74 
0466                          L$79:
0466    3B 46 F2                  CMP         AX,word ptr -0xe[BP] 
0469    75 05                     JNE         L$80 
046B    3B 76 F4                  CMP         SI,word ptr -0xc[BP] 
046E    74 DC                     JE          L$77 
0470                          L$80:
0470    8E D8                     MOV         DS,AX 
0472    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
0475    24 7F                     AND         AL,0x7f 
0477    34 C0                     XOR         AL,0xc0 
0479    04 40                     ADD         AL,0x40 
047B    3C 03                     CMP         AL,0x03 
047D    75 CD                     JNE         L$77 
047F    89 76 F8                  MOV         word ptr -0x8[BP],SI 
0482    8C 5E FA                  MOV         word ptr -0x6[BP],DS 
0485    8B 54 2A                  MOV         DX,word ptr 0x2a[SI] 
0488    8B 44 2C                  MOV         AX,word ptr 0x2c[SI] 
048B    85 C0                     TEST        AX,AX 
048D    75 04                     JNE         L$81 
048F    85 D2                     TEST        DX,DX 
0491    74 B9                     JE          L$77 
0493                          L$81:
0493    89 D3                     MOV         BX,DX 
0495    89 C1                     MOV         CX,AX 
0497    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
049A    8B 45 2A                  MOV         AX,word ptr 0x2a[DI] 
049D    8B 7D 2C                  MOV         DI,word ptr 0x2c[DI] 
04A0    89 FA                     MOV         DX,DI 
04A2    9A 00 00 00 00            CALL        strcmp_ 
04A7    85 C0                     TEST        AX,AX 
04A9    75 A1                     JNE         L$77 
04AB    89 F0                     MOV         AX,SI 
04AD    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
04B0    E8 00 00                  CALL        bool far CanReuseImageState( ImageNode::Data far * ) 
04B3    84 C0                     TEST        AL,AL 
04B5    74 95                     JE          L$77 
04B7    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
04BA    83 7D 14 00               CMP         word ptr 0x14[DI],0x0000 
04BE    76 12                     JBE         L$83 
04C0    83 7D 16 00               CMP         word ptr 0x16[DI],0x0000 
04C4    76 0C                     JBE         L$83 
04C6    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
04C9    80 7C 32 05               CMP         byte ptr 0x32[SI],0x05 
04CD    74 03                     JE          L$83 
04CF                          L$82:
04CF    E9 7A FF                  JMP         L$77 
04D2                          L$83:
04D2    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
04D5    83 7D 14 00               CMP         word ptr 0x14[DI],0x0000 
04D9    76 31                     JBE         L$84 
04DB    83 7D 16 00               CMP         word ptr 0x16[DI],0x0000 
04DF    76 2B                     JBE         L$84 
04E1    C5 7E F8                  LDS         DI,dword ptr -0x8[BP] 
04E4    83 7D 14 00               CMP         word ptr 0x14[DI],0x0000 
04E8    76 22                     JBE         L$84 
04EA    83 7D 16 00               CMP         word ptr 0x16[DI],0x0000 
04EE    76 1C                     JBE         L$84 
04F0    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
04F3    8B 45 14                  MOV         AX,word ptr 0x14[DI] 
04F6    C5 7E F8                  LDS         DI,dword ptr -0x8[BP] 
04F9    3B 45 14                  CMP         AX,word ptr 0x14[DI] 
04FC    75 D1                     JNE         L$82 
04FE    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
0501    8B 45 16                  MOV         AX,word ptr 0x16[DI] 
0504    C5 7E F8                  LDS         DI,dword ptr -0x8[BP] 
0507    3B 45 16                  CMP         AX,word ptr 0x16[DI] 
050A    75 C3                     JNE         L$82 
050C                          L$84:
050C    B9 0B 00                  MOV         CX,0x000b 
050F    C4 7E FC                  LES         DI,dword ptr -0x4[BP] 
0512    8D 7D 14                  LEA         DI,0x14[DI] 
0515    C5 76 F8                  LDS         SI,dword ptr -0x8[BP] 
0518    8D 74 14                  LEA         SI,0x14[SI] 
051B    F3 A5                     REP MOVSW   
051D    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
0520    8A 44 32                  MOV         AL,byte ptr 0x32[SI] 
0523    06                        PUSH        ES 
0524    1F                        POP         DS 
0525    8B 76 FC                  MOV         SI,word ptr -0x4[BP] 
0528    88 44 32                  MOV         byte ptr 0x32[SI],AL 
052B    3C 05                     CMP         AL,0x05 
052D    74 03                     JE          L$86 
052F                          L$85:
052F    E9 70 FB                  JMP         L$11 
0532                          L$86:
0532    B8 FF FF                  MOV         AX,0xffff 
0535    50                        PUSH        AX 
0536    50                        PUSH        AX 
0537    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
053B    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
0540    05 E0 02                  ADD         AX,0x02e0 
0543    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
0546    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
0549    9A 00 00 00 00            CALL        void far PageRenderer::MarkNodeDirty( Node far *, int, int ) 
054E    EB DF                     JMP         L$85 

Routine Size: 951 bytes,    Routine Base: ImgNode_TEXT + 0199

0550                          void far ImageNode::FinishImageLoadSuccess( Node far * ):
0550    56                        PUSH        SI 
0551    57                        PUSH        DI 
0552    55                        PUSH        BP 
0553    89 E5                     MOV         BP,SP 
0555    83 EC 10                  SUB         SP,0x0010 
0558    89 C6                     MOV         SI,AX 
055A    8E DA                     MOV         DS,DX 
055C    89 5E F8                  MOV         word ptr -0x8[BP],BX 
055F    89 4E FA                  MOV         word ptr -0x6[BP],CX 
0562    89 5E F4                  MOV         word ptr -0xc[BP],BX 
0565    8E C1                     MOV         ES,CX 
0567    89 4E F6                  MOV         word ptr -0xa[BP],CX 
056A    26 80 7F 32 02            CMP         byte ptr ES:0x32[BX],0x02 
056F    75 24                     JNE         L$87 
0571    8E D9                     MOV         DS,CX 
0573    C6 47 32 03               MOV         byte ptr 0x32[BX],0x03 
0577    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
057B    24 01                     AND         AL,0x01 
057D    75 33                     JNE         L$88 
057F    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
0584    80 7F 40 00               CMP         byte ptr 0x40[BX],0x00 
0588    74 28                     JE          L$88 
058A    89 D8                     MOV         AX,BX 
058C    8C DA                     MOV         DX,DS 
058E    9A 00 00 00 00            CALL        void far Layout::RecalculateLayout() 
0593    EB 1D                     JMP         L$88 
0595                          L$87:
0595    26 C6 47 32 05            MOV         byte ptr ES:0x32[BX],0x05 
059A    26 FF 77 09               PUSH        word ptr ES:0x9[BX] 
059E    FF 74 04                  PUSH        word ptr 0x4[SI] 
05A1    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
05A5    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
05AA    05 E0 02                  ADD         AX,0x02e0 
05AD    9A 00 00 00 00            CALL        void far PageRenderer::MarkNodeDirty( Node far *, int, int ) 
05B2                          L$88:
05B2    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
05B5    89 5E FC                  MOV         word ptr -0x4[BP],BX 
05B8    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
05BB    89 46 FE                  MOV         word ptr -0x2[BP],AX 
05BE    EB 11                     JMP         L$90 
05C0                          L$89:
05C0    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
05C3    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
05C6    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
05CB    89 46 FC                  MOV         word ptr -0x4[BP],AX 
05CE    89 56 FE                  MOV         word ptr -0x2[BP],DX 
05D1                          L$90:
05D1    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
05D5    75 09                     JNE         L$91 
05D7    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
05DB    75 03                     JNE         L$91 
05DD    E9 1C 12                  JMP         L$274 
05E0                          L$91:
05E0    C5 5E FC                  LDS         BX,dword ptr -0x4[BP] 
05E3    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
05E6    24 7F                     AND         AL,0x7f 
05E8    34 C0                     XOR         AL,0xc0 
05EA    04 40                     ADD         AL,0x40 
05EC    3C 03                     CMP         AL,0x03 
05EE    75 D0                     JNE         L$89 
05F0    89 5E F2                  MOV         word ptr -0xe[BP],BX 
05F3    8C 5E F0                  MOV         word ptr -0x10[BP],DS 
05F6    8B 57 2A                  MOV         DX,word ptr 0x2a[BX] 
05F9    8B 47 2C                  MOV         AX,word ptr 0x2c[BX] 
05FC    85 C0                     TEST        AX,AX 
05FE    75 04                     JNE         L$92 
0600    85 D2                     TEST        DX,DX 
0602    74 BC                     JE          L$89 
0604                          L$92:
0604    89 D3                     MOV         BX,DX 
0606    8B 76 FC                  MOV         SI,word ptr -0x4[BP] 
0609    8B 4C 2C                  MOV         CX,word ptr 0x2c[SI] 
060C    C5 76 F4                  LDS         SI,dword ptr -0xc[BP] 
060F    8B 44 2A                  MOV         AX,word ptr 0x2a[SI] 
0612    8B 54 2C                  MOV         DX,word ptr 0x2c[SI] 
0615    9A 00 00 00 00            CALL        strcmp_ 
061A    85 C0                     TEST        AX,AX 
061C    75 A2                     JNE         L$89 
061E    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0621    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
0624    75 08                     JNE         L$93 
0626    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0629    3B 5E F8                  CMP         BX,word ptr -0x8[BP] 
062C    74 92                     JE          L$89 
062E                          L$93:
062E    8E D8                     MOV         DS,AX 
0630    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0633    83 7F 14 00               CMP         word ptr 0x14[BX],0x0000 
0637    76 2C                     JBE         L$96 
0639    83 7F 16 00               CMP         word ptr 0x16[BX],0x0000 
063D    76 26                     JBE         L$96 
063F    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0642    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
0645    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0648    89 F3                     MOV         BX,SI 
064A    3B 47 14                  CMP         AX,word ptr 0x14[BX] 
064D    74 03                     JE          L$95 
064F                          L$94:
064F    E9 6E FF                  JMP         L$89 
0652                          L$95:
0652    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0655    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0658    8B 47 16                  MOV         AX,word ptr 0x16[BX] 
065B    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
065E    89 F3                     MOV         BX,SI 
0660    3B 47 16                  CMP         AX,word ptr 0x16[BX] 
0663    75 EA                     JNE         L$94 
0665                          L$96:
0665    B9 0B 00                  MOV         CX,0x000b 
0668    8E 46 F0                  MOV         ES,word ptr -0x10[BP] 
066B    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
066E    8D 7F 14                  LEA         DI,0x14[BX] 
0671    C5 5E F4                  LDS         BX,dword ptr -0xc[BP] 
0674    8D 77 14                  LEA         SI,0x14[BX] 
0677    F3 A5                     REP MOVSW   
0679    8A 47 32                  MOV         AL,byte ptr 0x32[BX] 
067C    06                        PUSH        ES 
067D    1F                        POP         DS 
067E    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
0681    88 47 32                  MOV         byte ptr 0x32[BX],AL 
0684    C5 5E F4                  LDS         BX,dword ptr -0xc[BP] 
0687    80 7F 32 05               CMP         byte ptr 0x32[BX],0x05 
068B    75 C2                     JNE         L$94 
068D    B8 FF FF                  MOV         AX,0xffff 
0690    50                        PUSH        AX 
0691    50                        PUSH        AX 
0692    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
0696    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
069B    05 E0 02                  ADD         AX,0x02e0 
069E    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
06A1    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
06A4    9A 00 00 00 00            CALL        void far PageRenderer::MarkNodeDirty( Node far *, int, int ) 
06A9    EB A4                     JMP         L$94 

Routine Size: 347 bytes,    Routine Base: ImgNode_TEXT + 0550

06AB                          void far ImageNode::Draw( DrawContext far &, Node far * ):
06AB    56                        PUSH        SI 
06AC    57                        PUSH        DI 
06AD    55                        PUSH        BP 
06AE    89 E5                     MOV         BP,SP 
06B0    83 EC 3C                  SUB         SP,0x003c 
06B3    53                        PUSH        BX 
06B4    51                        PUSH        CX 
06B5    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
06B8    89 5E F6                  MOV         word ptr -0xa[BP],BX 
06BB    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
06BE    89 46 F8                  MOV         word ptr -0x8[BP],AX 
06C1    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
06C6    8A 87 43 02               MOV         AL,byte ptr 0x243[BX] 
06CA    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
06CD    C6 46 FC 00               MOV         byte ptr -0x4[BP],0x00 
06D1    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
06D4    80 7F 32 05               CMP         byte ptr 0x32[BX],0x05 
06D8    75 3D                     JNE         L$97 
06DA    83 C3 1C                  ADD         BX,0x001c 
06DD    8A 07                     MOV         AL,byte ptr [BX] 
06DF    84 C0                     TEST        AL,AL 
06E1    76 34                     JBE         L$97 
06E3    3C 04                     CMP         AL,0x04 
06E5    77 30                     JA          L$97 
06E7    8E D9                     MOV         DS,CX 
06E9    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
06EC    C5 37                     LDS         SI,dword ptr [BX] 
06EE    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
06F1    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
06F4    89 46 E8                  MOV         word ptr -0x18[BP],AX 
06F7    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
06FA    26 FF 77 05               PUSH        word ptr ES:0x5[BX] 
06FE    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
0702    8D 47 14                  LEA         AX,0x14[BX] 
0705    06                        PUSH        ES 
0706    50                        PUSH        AX 
0707    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
070A    89 F0                     MOV         AX,SI 
070C    8C DA                     MOV         DX,DS 
070E    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
0711    FF 5D 18                  CALL        dword ptr 0x18[DI] 
0714    E9 9D 01                  JMP         L$105 
0717                          L$97:
0717    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
071A    80 7F 32 04               CMP         byte ptr 0x32[BX],0x04 
071E    74 03                     JE          L$99 
0720                          L$98:
0720    E9 91 01                  JMP         L$105 
0723                          L$99:
0723    9A 00 00 00 00            CALL        ImageDecoder far * far ImageDecoder::Get() 
0728    89 46 F2                  MOV         word ptr -0xe[BP],AX 
072B    89 56 F4                  MOV         word ptr -0xc[BP],DX 
072E    85 D2                     TEST        DX,DX 
0730    75 04                     JNE         L$100 
0732    85 C0                     TEST        AX,AX 
0734    74 EA                     JE          L$98 
0736                          L$100:
0736    8E DA                     MOV         DS,DX 
0738    89 C3                     MOV         BX,AX 
073A    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
073D    85 C0                     TEST        AX,AX 
073F    7E DF                     JLE         L$98 
0741    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
0744    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0747    C5 37                     LDS         SI,dword ptr [BX] 
0749    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
074C    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
074F    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0752    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0755    88 46 EA                  MOV         byte ptr -0x16[BP],AL 
0758    C6 46 EB 00               MOV         byte ptr -0x15[BP],0x00 
075C    FF 76 EA                  PUSH        word ptr -0x16[BP] 
075F    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0762    26 FF 77 07               PUSH        word ptr ES:0x7[BX] 
0766    26 FF 77 05               PUSH        word ptr ES:0x5[BX] 
076A    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
076E    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0771    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
0774    89 F0                     MOV         AX,SI 
0776    8C DA                     MOV         DX,DS 
0778    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
077B    FF 5D 04                  CALL        dword ptr 0x4[DI] 
077E    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
0781    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0784    C5 37                     LDS         SI,dword ptr [BX] 
0786    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
0789    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
078C    89 46 E8                  MOV         word ptr -0x18[BP],AX 
078F    FF 76 EA                  PUSH        word ptr -0x16[BP] 
0792    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0795    26 FF 77 07               PUSH        word ptr ES:0x7[BX] 
0799    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
079D    26 03 47 09               ADD         AX,word ptr ES:0x9[BX] 
07A1    48                        DEC         AX 
07A2    50                        PUSH        AX 
07A3    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
07A7    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
07AA    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
07AD    89 F0                     MOV         AX,SI 
07AF    8C DA                     MOV         DX,DS 
07B1    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
07B4    FF 5D 04                  CALL        dword ptr 0x4[DI] 
07B7    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
07BA    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
07BD    C5 37                     LDS         SI,dword ptr [BX] 
07BF    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
07C2    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
07C5    89 46 E8                  MOV         word ptr -0x18[BP],AX 
07C8    FF 76 EA                  PUSH        word ptr -0x16[BP] 
07CB    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
07CE    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
07D2    48                        DEC         AX 
07D3    48                        DEC         AX 
07D4    50                        PUSH        AX 
07D5    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
07D9    40                        INC         AX 
07DA    50                        PUSH        AX 
07DB    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
07DF    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
07E2    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
07E5    89 F0                     MOV         AX,SI 
07E7    8C DA                     MOV         DX,DS 
07E9    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
07EC    FF 5D 08                  CALL        dword ptr 0x8[DI] 
07EF    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
07F2    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
07F5    C5 37                     LDS         SI,dword ptr [BX] 
07F7    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
07FA    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
07FD    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0800    FF 76 EA                  PUSH        word ptr -0x16[BP] 
0803    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0806    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
080A    48                        DEC         AX 
080B    48                        DEC         AX 
080C    50                        PUSH        AX 
080D    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
0811    40                        INC         AX 
0812    50                        PUSH        AX 
0813    26 8B 47 03               MOV         AX,word ptr ES:0x3[BX] 
0817    26 03 47 07               ADD         AX,word ptr ES:0x7[BX] 
081B    48                        DEC         AX 
081C    50                        PUSH        AX 
081D    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0820    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
0823    89 F0                     MOV         AX,SI 
0825    8C DA                     MOV         DX,DS 
0827    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
082A    FF 5D 08                  CALL        dword ptr 0x8[DI] 
082D    B9 08 00                  MOV         CX,0x0008 
0830    16                        PUSH        SS 
0831    07                        POP         ES 
0832    8D 7E D4                  LEA         DI,-0x2c[BP] 
0835    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
0838    8B 76 C2                  MOV         SI,word ptr -0x3e[BP] 
083B    F3 A5                     REP MOVSW   
083D    C5 5E F2                  LDS         BX,dword ptr -0xe[BP] 
0840    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0843    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0846    8B 77 05                  MOV         SI,word ptr 0x5[BX] 
0849    01 C6                     ADD         SI,AX 
084B    8B 57 03                  MOV         DX,word ptr 0x3[BX] 
084E    03 57 07                  ADD         DX,word ptr 0x7[BX] 
0851    8B 47 03                  MOV         AX,word ptr 0x3[BX] 
0854    8B 5F 05                  MOV         BX,word ptr 0x5[BX] 
0857    03 46 E0                  ADD         AX,word ptr -0x20[BP] 
085A    8B 4E E0                  MOV         CX,word ptr -0x20[BP] 
085D    01 D1                     ADD         CX,DX 
085F    03 5E E2                  ADD         BX,word ptr -0x1e[BP] 
0862    8B 56 E2                  MOV         DX,word ptr -0x1e[BP] 
0865    01 F2                     ADD         DX,SI 
0867    3B 46 D8                  CMP         AX,word ptr -0x28[BP] 
086A    7E 03                     JLE         L$101 
086C    89 46 D8                  MOV         word ptr -0x28[BP],AX 
086F                          L$101:
086F    3B 4E DC                  CMP         CX,word ptr -0x24[BP] 
0872    7D 03                     JGE         L$102 
0874    89 4E DC                  MOV         word ptr -0x24[BP],CX 
0877                          L$102:
0877    3B 5E DA                  CMP         BX,word ptr -0x26[BP] 
087A    7E 03                     JLE         L$103 
087C    89 5E DA                  MOV         word ptr -0x26[BP],BX 
087F                          L$103:
087F    3B 56 DE                  CMP         DX,word ptr -0x22[BP] 
0882    7D 03                     JGE         L$104 
0884    89 56 DE                  MOV         word ptr -0x22[BP],DX 
0887                          L$104:
0887    C5 5E D4                  LDS         BX,dword ptr -0x2c[BP] 
088A    C5 77 0A                  LDS         SI,dword ptr 0xa[BX] 
088D    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0890    26 FF 77 05               PUSH        word ptr ES:0x5[BX] 
0894    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
0898    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
089B    05 14 00                  ADD         AX,0x0014 
089E    FF 76 F8                  PUSH        word ptr -0x8[BP] 
08A1    50                        PUSH        AX 
08A2    8C D1                     MOV         CX,SS 
08A4    8D 5E D4                  LEA         BX,-0x2c[BP] 
08A7    8B 46 D4                  MOV         AX,word ptr -0x2c[BP] 
08AA    8B 56 D6                  MOV         DX,word ptr -0x2a[BP] 
08AD    FF 5C 18                  CALL        dword ptr 0x18[SI] 
08B0    C6 46 FC 01               MOV         byte ptr -0x4[BP],0x01 
08B4                          L$105:
08B4    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
08B7    80 7F 32 05               CMP         byte ptr 0x32[BX],0x05 
08BB    75 0D                     JNE         L$106 
08BD    83 C3 1C                  ADD         BX,0x001c 
08C0    8A 07                     MOV         AL,byte ptr [BX] 
08C2    84 C0                     TEST        AL,AL 
08C4    76 04                     JBE         L$106 
08C6    3C 04                     CMP         AL,0x04 
08C8    76 6D                     JBE         L$109 
08CA                          L$106:
08CA    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
08CE    75 67                     JNE         L$109 
08D0    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
08D3    80 7F 32 06               CMP         byte ptr 0x32[BX],0x06 
08D7    75 0B                     JNE         L$107 
08D9    36 8B 0E 10 00            MOV         CX,word ptr SS:DataPack far Assets+0x10 
08DE    36 A1 12 00               MOV         AX,word ptr SS:DataPack far Assets+0x12 
08E2    EB 09                     JMP         L$108 
08E4                          L$107:
08E4    36 8B 0E 0C 00            MOV         CX,word ptr SS:DataPack far Assets+0xc 
08E9    36 A1 0E 00               MOV         AX,word ptr SS:DataPack far Assets+0xe 
08ED                          L$108:
08ED    89 46 F0                  MOV         word ptr -0x10[BP],AX 
08F0    89 4E EE                  MOV         word ptr -0x12[BP],CX 
08F3    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
08F6    89 46 EC                  MOV         word ptr -0x14[BP],AX 
08F9    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
08FC    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
08FF    0E                        PUSH        CS 
0900    E8 00 00                  CALL        bool far ImageNode::Data::IsBrokenImageWithoutDimensions() 
0903    84 C0                     TEST        AL,AL 
0905    74 33                     JE          L$110 
0907    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
090A    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
090D    C5 37                     LDS         SI,dword ptr [BX] 
090F    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
0912    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
0915    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0918    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
091B    26 FF 77 05               PUSH        word ptr ES:0x5[BX] 
091F    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
0923    FF 76 F0                  PUSH        word ptr -0x10[BP] 
0926    51                        PUSH        CX 
0927    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
092A    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
092D    89 F0                     MOV         AX,SI 
092F    8C DA                     MOV         DX,DS 
0931    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
0934    FF 5D 18                  CALL        dword ptr 0x18[DI] 
0937                          L$109:
0937    E9 0C 02                  JMP         L$116 
093A                          L$110:
093A    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
093D    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0940    C5 37                     LDS         SI,dword ptr [BX] 
0942    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
0945    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
0948    89 46 E8                  MOV         word ptr -0x18[BP],AX 
094B    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
094E    88 46 EA                  MOV         byte ptr -0x16[BP],AL 
0951    C6 46 EB 00               MOV         byte ptr -0x15[BP],0x00 
0955    FF 76 EA                  PUSH        word ptr -0x16[BP] 
0958    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
095B    26 FF 77 07               PUSH        word ptr ES:0x7[BX] 
095F    26 FF 77 05               PUSH        word ptr ES:0x5[BX] 
0963    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
0967    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
096A    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
096D    89 F0                     MOV         AX,SI 
096F    8C DA                     MOV         DX,DS 
0971    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
0974    FF 5D 04                  CALL        dword ptr 0x4[DI] 
0977    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
097A    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
097D    C5 37                     LDS         SI,dword ptr [BX] 
097F    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
0982    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
0985    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0988    FF 76 EA                  PUSH        word ptr -0x16[BP] 
098B    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
098E    26 FF 77 07               PUSH        word ptr ES:0x7[BX] 
0992    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
0996    26 03 47 09               ADD         AX,word ptr ES:0x9[BX] 
099A    48                        DEC         AX 
099B    50                        PUSH        AX 
099C    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
09A0    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
09A3    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
09A6    89 F0                     MOV         AX,SI 
09A8    8C DA                     MOV         DX,DS 
09AA    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
09AD    FF 5D 04                  CALL        dword ptr 0x4[DI] 
09B0    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
09B3    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
09B6    C5 37                     LDS         SI,dword ptr [BX] 
09B8    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
09BB    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
09BE    89 46 E8                  MOV         word ptr -0x18[BP],AX 
09C1    FF 76 EA                  PUSH        word ptr -0x16[BP] 
09C4    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
09C7    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
09CB    48                        DEC         AX 
09CC    48                        DEC         AX 
09CD    50                        PUSH        AX 
09CE    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
09D2    40                        INC         AX 
09D3    50                        PUSH        AX 
09D4    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
09D8    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
09DB    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
09DE    89 F0                     MOV         AX,SI 
09E0    8C DA                     MOV         DX,DS 
09E2    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
09E5    FF 5D 08                  CALL        dword ptr 0x8[DI] 
09E8    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
09EB    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
09EE    C5 37                     LDS         SI,dword ptr [BX] 
09F0    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
09F3    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
09F6    89 46 E8                  MOV         word ptr -0x18[BP],AX 
09F9    FF 76 EA                  PUSH        word ptr -0x16[BP] 
09FC    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
09FF    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
0A03    48                        DEC         AX 
0A04    48                        DEC         AX 
0A05    50                        PUSH        AX 
0A06    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
0A0A    40                        INC         AX 
0A0B    50                        PUSH        AX 
0A0C    26 8B 47 03               MOV         AX,word ptr ES:0x3[BX] 
0A10    26 03 47 07               ADD         AX,word ptr ES:0x7[BX] 
0A14    48                        DEC         AX 
0A15    50                        PUSH        AX 
0A16    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0A19    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
0A1C    89 F0                     MOV         AX,SI 
0A1E    8C DA                     MOV         DX,DS 
0A20    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
0A23    FF 5D 08                  CALL        dword ptr 0x8[DI] 
0A26    B9 08 00                  MOV         CX,0x0008 
0A29    16                        PUSH        SS 
0A2A    07                        POP         ES 
0A2B    8D 7E C4                  LEA         DI,-0x3c[BP] 
0A2E    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
0A31    8B 76 C2                  MOV         SI,word ptr -0x3e[BP] 
0A34    F3 A5                     REP MOVSW   
0A36    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0A39    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
0A3C    03 47 09                  ADD         AX,word ptr 0x9[BX] 
0A3F    8B 57 03                  MOV         DX,word ptr 0x3[BX] 
0A42    03 57 07                  ADD         DX,word ptr 0x7[BX] 
0A45    8B 5F 05                  MOV         BX,word ptr 0x5[BX] 
0A48    8D 77 01                  LEA         SI,0x1[BX] 
0A4B    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0A4E    8B 4F 03                  MOV         CX,word ptr 0x3[BX] 
0A51    41                        INC         CX 
0A52    4A                        DEC         DX 
0A53    89 C3                     MOV         BX,AX 
0A55    4B                        DEC         BX 
0A56    03 4E D0                  ADD         CX,word ptr -0x30[BP] 
0A59    03 56 D0                  ADD         DX,word ptr -0x30[BP] 
0A5C    8B 46 D2                  MOV         AX,word ptr -0x2e[BP] 
0A5F    01 F0                     ADD         AX,SI 
0A61    03 5E D2                  ADD         BX,word ptr -0x2e[BP] 
0A64    3B 4E C8                  CMP         CX,word ptr -0x38[BP] 
0A67    7E 03                     JLE         L$111 
0A69    89 4E C8                  MOV         word ptr -0x38[BP],CX 
0A6C                          L$111:
0A6C    3B 56 CC                  CMP         DX,word ptr -0x34[BP] 
0A6F    7D 03                     JGE         L$112 
0A71    89 56 CC                  MOV         word ptr -0x34[BP],DX 
0A74                          L$112:
0A74    3B 46 CA                  CMP         AX,word ptr -0x36[BP] 
0A77    7E 03                     JLE         L$113 
0A79    89 46 CA                  MOV         word ptr -0x36[BP],AX 
0A7C                          L$113:
0A7C    3B 5E CE                  CMP         BX,word ptr -0x32[BP] 
0A7F    7D 03                     JGE         L$114 
0A81    89 5E CE                  MOV         word ptr -0x32[BP],BX 
0A84                          L$114:
0A84    C5 5E C4                  LDS         BX,dword ptr -0x3c[BP] 
0A87    C5 77 0A                  LDS         SI,dword ptr 0xa[BX] 
0A8A    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0A8D    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
0A91    40                        INC         AX 
0A92    40                        INC         AX 
0A93    50                        PUSH        AX 
0A94    26 8B 47 03               MOV         AX,word ptr ES:0x3[BX] 
0A98    40                        INC         AX 
0A99    40                        INC         AX 
0A9A    50                        PUSH        AX 
0A9B    FF 76 EC                  PUSH        word ptr -0x14[BP] 
0A9E    FF 76 EE                  PUSH        word ptr -0x12[BP] 
0AA1    8C D1                     MOV         CX,SS 
0AA3    8D 5E C4                  LEA         BX,-0x3c[BP] 
0AA6    8B 46 C4                  MOV         AX,word ptr -0x3c[BP] 
0AA9    8B 56 C6                  MOV         DX,word ptr -0x3a[BP] 
0AAC    FF 5C 18                  CALL        dword ptr 0x18[SI] 
0AAF    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
0AB2    8B 57 2E                  MOV         DX,word ptr 0x2e[BX] 
0AB5    8B 47 30                  MOV         AX,word ptr 0x30[BX] 
0AB8    85 C0                     TEST        AX,AX 
0ABA    75 07                     JNE         L$115 
0ABC    85 D2                     TEST        DX,DX 
0ABE    75 03                     JNE         L$115 
0AC0    E9 83 00                  JMP         L$116 
0AC3                          L$115:
0AC3    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0AC6    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0AC9    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
0ACE    89 C1                     MOV         CX,AX 
0AD0    89 D7                     MOV         DI,DX 
0AD2    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
0AD7    8A 87 43 02               MOV         AL,byte ptr 0x243[BX] 
0ADB    88 46 FA                  MOV         byte ptr -0x6[BP],AL 
0ADE    8B 5E C4                  MOV         BX,word ptr -0x3c[BP] 
0AE1    89 5E E6                  MOV         word ptr -0x1a[BP],BX 
0AE4    8B 46 C6                  MOV         AX,word ptr -0x3a[BP] 
0AE7    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
0AEA    8E D8                     MOV         DS,AX 
0AEC    8B 77 0A                  MOV         SI,word ptr 0xa[BX] 
0AEF    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
0AF2    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0AF5    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0AF8    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0AFB    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
0B00    89 C3                     MOV         BX,AX 
0B02    8E DA                     MOV         DS,DX 
0B04    8A 07                     MOV         AL,byte ptr [BX] 
0B06    34 80                     XOR         AL,0x80 
0B08    04 80                     ADD         AL,0x80 
0B0A    98                        CBW         
0B0B    50                        PUSH        AX 
0B0C    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
0B0F    30 E4                     XOR         AH,AH 
0B11    50                        PUSH        AX 
0B12    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0B15    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
0B18    40                        INC         AX 
0B19    40                        INC         AX 
0B1A    50                        PUSH        AX 
0B1B    8B 47 03                  MOV         AX,word ptr 0x3[BX] 
0B1E    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
0B21    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
0B24    03 07                     ADD         AX,word ptr [BX] 
0B26    05 04 00                  ADD         AX,0x0004 
0B29    50                        PUSH        AX 
0B2A    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
0B2D    FF 77 30                  PUSH        word ptr 0x30[BX] 
0B30    FF 77 2E                  PUSH        word ptr 0x2e[BX] 
0B33    57                        PUSH        DI 
0B34    51                        PUSH        CX 
0B35    8C D1                     MOV         CX,SS 
0B37    8D 5E C4                  LEA         BX,-0x3c[BP] 
0B3A    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
0B3D    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
0B40    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
0B43    FF 5C 14                  CALL        dword ptr 0x14[SI] 
0B46                          L$116:
0B46    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
0B4B    81 C3 22 1D               ADD         BX,0x1d22 
0B4F    8B 87 18 02               MOV         AX,word ptr 0x218[BX] 
0B53    8B 8F 1A 02               MOV         CX,word ptr 0x21a[BX] 
0B57    85 C9                     TEST        CX,CX 
0B59    75 04                     JNE         L$117 
0B5B    85 C0                     TEST        AX,AX 
0B5D    74 45                     JE          L$118 
0B5F                          L$117:
0B5F    89 C3                     MOV         BX,AX 
0B61    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0B64    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0B67    9A 00 00 00 00            CALL        bool far Node::IsChildOf( Node far * ) 
0B6C    84 C0                     TEST        AL,AL 
0B6E    74 34                     JE          L$118 
0B70    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
0B73    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0B76    C5 37                     LDS         SI,dword ptr [BX] 
0B78    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
0B7B    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
0B7E    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0B81    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0B84    26 FF 77 09               PUSH        word ptr ES:0x9[BX] 
0B88    26 FF 77 07               PUSH        word ptr ES:0x7[BX] 
0B8C    26 FF 77 05               PUSH        word ptr ES:0x5[BX] 
0B90    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
0B94    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0B97    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
0B9A    89 F0                     MOV         AX,SI 
0B9C    8C DA                     MOV         DX,DS 
0B9E    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
0BA1    FF 5D 10                  CALL        dword ptr 0x10[DI] 
0BA4                          L$118:
0BA4    89 EC                     MOV         SP,BP 
0BA6    5D                        POP         BP 
0BA7    5F                        POP         DI 
0BA8                          L$119:
0BA8    5E                        POP         SI 
0BA9    CA 04 00                  RETF        0x0004 

Routine Size: 1281 bytes,    Routine Base: ImgNode_TEXT + 06AB

0BAC                          bool far ImageNode::Data::IsBrokenImageWithoutDimensions():
0BAC    53                        PUSH        BX 
0BAD    56                        PUSH        SI 
0BAE    89 C3                     MOV         BX,AX 
0BB0    8E DA                     MOV         DS,DX 
0BB2    80 7F 32 06               CMP         byte ptr 0x32[BX],0x06 
0BB6    75 1B                     JNE         L$120 
0BB8    36 C4 36 10 00            LES         SI,dword ptr SS:DataPack far Assets+0x10 
0BBD    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
0BC0    26 3B 04                  CMP         AX,word ptr ES:[SI] 
0BC3    75 0E                     JNE         L$120 
0BC5    8B 47 16                  MOV         AX,word ptr 0x16[BX] 
0BC8    26 3B 44 02               CMP         AX,word ptr ES:0x2[SI] 
0BCC    75 05                     JNE         L$120 
0BCE    B0 01                     MOV         AL,0x01 
0BD0    5E                        POP         SI 
0BD1    5B                        POP         BX 
0BD2    CB                        RETF        
0BD3                          L$120:
0BD3    30 C0                     XOR         AL,AL 
0BD5    5E                        POP         SI 
0BD6    5B                        POP         BX 
0BD7    CB                        RETF        

Routine Size: 44 bytes,    Routine Base: ImgNode_TEXT + 0BAC

0BD8                          ImageNode::Data far * far ImageNode::Construct( Allocator far & ):
0BD8    EA 00 00 00 00            JMP         ImageNode::Data far * far Allocator::Alloc<ImageNode::Data far >() 

Routine Size: 5 bytes,    Routine Base: ImgNode_TEXT + 0BD8

0BDD                          bool far ImageNode::ShouldLoadDimensionsWhenImagesDisabled( Node far * ):
0BDD    53                        PUSH        BX 
0BDE    56                        PUSH        SI 
0BDF    89 C3                     MOV         BX,AX 
0BE1    85 D2                     TEST        DX,DX 
0BE3    75 04                     JNE         L$121 
0BE5    85 C0                     TEST        AX,AX 
0BE7    74 2F                     JE          L$123 
0BE9                          L$121:
0BE9    8E DA                     MOV         DS,DX 
0BEB    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0BEE    24 7F                     AND         AL,0x7f 
0BF0    34 C0                     XOR         AL,0xc0 
0BF2    04 40                     ADD         AL,0x40 
0BF4    3C 03                     CMP         AL,0x03 
0BF6    75 20                     JNE         L$123 
0BF8    89 DE                     MOV         SI,BX 
0BFA    83 7F 14 00               CMP         word ptr 0x14[BX],0x0000 
0BFE    76 06                     JBE         L$122 
0C00    83 7F 16 00               CMP         word ptr 0x16[BX],0x0000 
0C04    77 12                     JA          L$123 
0C06                          L$122:
0C06    8B 44 2A                  MOV         AX,word ptr 0x2a[SI] 
0C09    8B 54 2C                  MOV         DX,word ptr 0x2c[SI] 
0C0C    E8 00 00                  CALL        bool far IsJpegSource( char const far * ) 
0C0F    84 C0                     TEST        AL,AL 
0C11    74 05                     JE          L$123 
0C13    B0 01                     MOV         AL,0x01 
0C15    5E                        POP         SI 
0C16    5B                        POP         BX 
0C17    CB                        RETF        
0C18                          L$123:
0C18    30 C0                     XOR         AL,AL 
0C1A    5E                        POP         SI 
0C1B    5B                        POP         BX 
0C1C    CB                        RETF        

Routine Size: 64 bytes,    Routine Base: ImgNode_TEXT + 0BDD

0C1D                          void far ImageNode::BeginLayoutContext( Layout far &, Node far * ):
0C1D    56                        PUSH        SI 
0C1E    57                        PUSH        DI 
0C1F    55                        PUSH        BP 
0C20    89 E5                     MOV         BP,SP 
0C22    50                        PUSH        AX 
0C23    53                        PUSH        BX 
0C24    C5 76 0A                  LDS         SI,dword ptr 0xa[BP] 
0C27    89 F7                     MOV         DI,SI 
0C29    8C 5E FE                  MOV         word ptr -0x2[BP],DS 
0C2C    8A 44 32                  MOV         AL,byte ptr 0x32[SI] 
0C2F    3C 04                     CMP         AL,0x04 
0C31    75 03                     JNE         L$125 
0C33                          L$124:
0C33    E9 6E FF                  JMP         L$118 
0C36                          L$125:
0C36    3C 05                     CMP         AL,0x05 
0C38    74 F9                     JE          L$124 
0C3A    3C 06                     CMP         AL,0x06 
0C3C    74 F5                     JE          L$124 
0C3E    8D 5C 34                  LEA         BX,0x34[SI] 
0C41    83 3F 00                  CMP         word ptr [BX],0x0000 
0C44    74 1C                     JE          L$126 
0C46    8B 5C 34                  MOV         BX,word ptr 0x34[SI] 
0C49    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0C4C    89 CA                     MOV         DX,CX 
0C4E    9A 00 00 00 00            CALL        int far Layout::CalculateWidth( ExplicitDimension ) 
0C53    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C56    89 44 14                  MOV         word ptr 0x14[SI],AX 
0C59    85 C0                     TEST        AX,AX 
0C5B    77 05                     JA          L$126 
0C5D    C7 44 14 01 00            MOV         word ptr 0x14[SI],0x0001 
0C62                          L$126:
0C62    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C65    8D 5D 36                  LEA         BX,0x36[DI] 
0C68    83 3F 00                  CMP         word ptr [BX],0x0000 
0C6B    74 C6                     JE          L$124 
0C6D    8B 5D 36                  MOV         BX,word ptr 0x36[DI] 
0C70    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0C73    89 CA                     MOV         DX,CX 
0C75    9A 00 00 00 00            CALL        int far Layout::CalculateHeight( ExplicitDimension ) 
0C7A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C7D    89 45 16                  MOV         word ptr 0x16[DI],AX 
0C80    85 C0                     TEST        AX,AX 
0C82    77 AF                     JA          L$124 
0C84    C7 45 16 01 00            MOV         word ptr 0x16[DI],0x0001 
0C89    EB A8                     JMP         L$124 

Routine Size: 110 bytes,    Routine Base: ImgNode_TEXT + 0C1D

0C8B                          void far ImageNode::GenerateLayout( Layout far &, Node far * ):
0C8B    56                        PUSH        SI 
0C8C    57                        PUSH        DI 
0C8D    55                        PUSH        BP 
0C8E    89 E5                     MOV         BP,SP 
0C90    83 EC 0A                  SUB         SP,0x000a 
0C93    89 DF                     MOV         DI,BX 
0C95    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0C98    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
0C9B    89 76 FC                  MOV         word ptr -0x4[BP],SI 
0C9E    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0CA1    8A 44 32                  MOV         AL,byte ptr 0x32[SI] 
0CA4    3C 04                     CMP         AL,0x04 
0CA6    74 54                     JE          L$127 
0CA8    3C 05                     CMP         AL,0x05 
0CAA    74 50                     JE          L$127 
0CAC    3C 06                     CMP         AL,0x06 
0CAE    74 4C                     JE          L$127 
0CB0    8E C1                     MOV         ES,CX 
0CB2    83 C3 2C                  ADD         BX,0x002c 
0CB5    26 C4 17                  LES         DX,dword ptr ES:[BX] 
0CB8    89 D3                     MOV         BX,DX 
0CBA    26 8B 47 02               MOV         AX,word ptr ES:0x2[BX] 
0CBE    26 2B 07                  SUB         AX,word ptr ES:[BX] 
0CC1    3B 44 14                  CMP         AX,word ptr 0x14[SI] 
0CC4    73 36                     JAE         L$127 
0CC6    8B 54 14                  MOV         DX,word ptr 0x14[SI] 
0CC9    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0CCC    89 44 14                  MOV         word ptr 0x14[SI],AX 
0CCF    8B 44 16                  MOV         AX,word ptr 0x16[SI] 
0CD2    8B 5C 14                  MOV         BX,word ptr 0x14[SI] 
0CD5    31 D2                     XOR         DX,DX 
0CD7    31 C9                     XOR         CX,CX 
0CD9    9A 00 00 00 00            CALL        __I4M 
0CDE    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0CE1    89 D1                     MOV         CX,DX 
0CE3    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0CE6    99                        CWD         
0CE7    89 C3                     MOV         BX,AX 
0CE9    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0CEC    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0CEF    89 CA                     MOV         DX,CX 
0CF1    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
0CF4    9A 00 00 00 00            CALL        __I4D 
0CF9    89 44 16                  MOV         word ptr 0x16[SI],AX 
0CFC                          L$127:
0CFC    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0CFF    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
0D02    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
0D05    26 89 44 07               MOV         word ptr ES:0x7[SI],AX 
0D09    8B 47 16                  MOV         AX,word ptr 0x16[BX] 
0D0C    06                        PUSH        ES 
0D0D    1F                        POP         DS 
0D0E    89 44 09                  MOV         word ptr 0x9[SI],AX 
0D11    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D14    8D 5D 2C                  LEA         BX,0x2c[DI] 
0D17    C4 07                     LES         AX,dword ptr [BX] 
0D19    8D 5D 14                  LEA         BX,0x14[DI] 
0D1C    C5 17                     LDS         DX,dword ptr [BX] 
0D1E    89 C3                     MOV         BX,AX 
0D20    26 8B 47 02               MOV         AX,word ptr ES:0x2[BX] 
0D24    89 D3                     MOV         BX,DX 
0D26    2B 07                     SUB         AX,word ptr [BX] 
0D28    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0D2B    3B 44 07                  CMP         AX,word ptr 0x7[SI] 
0D2E    7D 0A                     JGE         L$128 
0D30    89 F8                     MOV         AX,DI 
0D32    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0D35    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
0D3A                          L$128:
0D3A    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0D3D    8B 4C 09                  MOV         CX,word ptr 0x9[SI] 
0D40    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D43    8D 5D 14                  LEA         BX,0x14[DI] 
0D46    C5 07                     LDS         AX,dword ptr [BX] 
0D48    89 C3                     MOV         BX,AX 
0D4A    8B 17                     MOV         DX,word ptr [BX] 
0D4C    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0D4F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D52    8B 5D 28                  MOV         BX,word ptr 0x28[DI] 
0D55    29 CB                     SUB         BX,CX 
0D57    01 D8                     ADD         AX,BX 
0D59    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0D5C    89 54 03                  MOV         word ptr 0x3[SI],DX 
0D5F    89 44 05                  MOV         word ptr 0x5[SI],AX 
0D62    FF 74 09                  PUSH        word ptr 0x9[SI] 
0D65    FF 74 07                  PUSH        word ptr 0x7[SI] 
0D68    89 F3                     MOV         BX,SI 
0D6A    8C D9                     MOV         CX,DS 
0D6C    89 F8                     MOV         AX,DI 
0D6E    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0D71    9A 00 00 00 00            CALL        void far Layout::ProgressCursor( Node far *, int, int ) 
0D76    E9 2B FE                  JMP         L$118 

Routine Size: 238 bytes,    Routine Base: ImgNode_TEXT + 0C8B

0D79                          void far ImageNode::LoadContent( Node far *, LoadTask far & ):
0D79    56                        PUSH        SI 
0D7A    57                        PUSH        DI 
0D7B    55                        PUSH        BP 
0D7C    89 E5                     MOV         BP,SP 
0D7E    83 EC 4E                  SUB         SP,0x004e 
0D81    50                        PUSH        AX 
0D82    89 D7                     MOV         DI,DX 
0D84    89 4E EC                  MOV         word ptr -0x14[BP],CX 
0D87    89 5E DA                  MOV         word ptr -0x26[BP],BX 
0D8A    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0D8D    85 C9                     TEST        CX,CX 
0D8F    75 07                     JNE         L$130 
0D91    85 DB                     TEST        BX,BX 
0D93    75 03                     JNE         L$130 
0D95                          L$129:
0D95    E9 0C FE                  JMP         L$118 
0D98                          L$130:
0D98    8E D9                     MOV         DS,CX 
0D9A    8A 47 32                  MOV         AL,byte ptr 0x32[BX] 
0D9D    3C 06                     CMP         AL,0x06 
0D9F    74 F4                     JE          L$129 
0DA1    3C 05                     CMP         AL,0x05 
0DA3    74 F0                     JE          L$129 
0DA5    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0DA9    24 01                     AND         AL,0x01 
0DAB    75 04                     JNE         L$131 
0DAD    B0 01                     MOV         AL,0x01 
0DAF    EB 02                     JMP         L$132 
0DB1                          L$131:
0DB1    30 C0                     XOR         AL,AL 
0DB3                          L$132:
0DB3    88 C1                     MOV         CL,AL 
0DB5    84 C0                     TEST        AL,AL 
0DB7    74 25                     JE          L$134 
0DB9    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0DBC    8B 76 DA                  MOV         SI,word ptr -0x26[BP] 
0DBF    83 7C 14 00               CMP         word ptr 0x14[SI],0x0000 
0DC3    76 06                     JBE         L$133 
0DC5    83 7C 16 00               CMP         word ptr 0x16[SI],0x0000 
0DC9    77 CA                     JA          L$129 
0DCB                          L$133:
0DCB    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0DCE    8B 76 DA                  MOV         SI,word ptr -0x26[BP] 
0DD1    8B 44 2A                  MOV         AX,word ptr 0x2a[SI] 
0DD4    8B 54 2C                  MOV         DX,word ptr 0x2c[SI] 
0DD7    E8 00 00                  CALL        bool far IsJpegSource( char const far * ) 
0DDA    84 C0                     TEST        AL,AL 
0DDC    74 B7                     JE          L$129 
0DDE                          L$134:
0DDE    89 D8                     MOV         AX,BX 
0DE0    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
0DE3    E8 00 00                  CALL        bool far TryReuseImageContent( Node far * ) 
0DE6    84 C0                     TEST        AL,AL 
0DE8    75 AB                     JNE         L$129 
0DEA    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0DED    8B 76 DA                  MOV         SI,word ptr -0x26[BP] 
0DF0    83 7C 14 00               CMP         word ptr 0x14[SI],0x0000 
0DF4    76 11                     JBE         L$135 
0DF6    83 7C 16 00               CMP         word ptr 0x16[SI],0x0000 
0DFA    76 0B                     JBE         L$135 
0DFC    36 C5 36 00 00            LDS         SI,dword ptr SS:App far * far App::app 
0E01    80 7C 40 00               CMP         byte ptr 0x40[SI],0x00 
0E05    74 8E                     JE          L$129 
0E07                          L$135:
0E07    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0E0A    8B 76 DA                  MOV         SI,word ptr -0x26[BP] 
0E0D    8B 44 2A                  MOV         AX,word ptr 0x2a[SI] 
0E10    8B 54 2C                  MOV         DX,word ptr 0x2c[SI] 
0E13    85 D2                     TEST        DX,DX 
0E15    75 13                     JNE         L$136 
0E17    85 C0                     TEST        AX,AX 
0E19    75 0F                     JNE         L$136 
0E1B    8B 4E EC                  MOV         CX,word ptr -0x14[BP] 
0E1E    8B 46 B0                  MOV         AX,word ptr -0x50[BP] 
0E21    89 FA                     MOV         DX,DI 
0E23    0E                        PUSH        CS 
0E24    E8 00 00                  CALL        void far ImageNode::ImageLoadError( Node far * ) 
0E27    E9 7A FD                  JMP         L$118 
0E2A                          L$136:
0E2A    89 F3                     MOV         BX,SI 
0E2C    83 7F 14 00               CMP         word ptr 0x14[BX],0x0000 
0E30    76 06                     JBE         L$137 
0E32    83 7F 16 00               CMP         word ptr 0x16[BX],0x0000 
0E36    77 04                     JA          L$138 
0E38                          L$137:
0E38    B0 01                     MOV         AL,0x01 
0E3A    EB 02                     JMP         L$139 
0E3C                          L$138:
0E3C    30 C0                     XOR         AL,AL 
0E3E                          L$139:
0E3E    88 C4                     MOV         AH,AL 
0E40    84 C9                     TEST        CL,CL 
0E42    74 07                     JE          L$141 
0E44    84 C0                     TEST        AL,AL 
0E46    75 03                     JNE         L$141 
0E48                          L$140:
0E48    E9 59 FD                  JMP         L$118 
0E4B                          L$141:
0E4B    84 E4                     TEST        AH,AH 
0E4D    75 15                     JNE         L$142 
0E4F    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
0E53    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
0E58    05 E0 1F                  ADD         AX,0x1fe0 
0E5B    9A 00 00 00 00            CALL        bool far LoadTask::HasContent() 
0E60    84 C0                     TEST        AL,AL 
0E62    75 E4                     JNE         L$140 
0E64                          L$142:
0E64    31 C0                     XOR         AX,AX 
0E66    50                        PUSH        AX 
0E67    50                        PUSH        AX 
0E68    36 8B 3E 00 00            MOV         DI,word ptr SS:App far * far App::app 
0E6D    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
0E72    83 C7 42                  ADD         DI,0x0042 
0E75    89 56 F2                  MOV         word ptr -0xe[BP],DX 
0E78    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0E7B    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
0E7E    8B 77 2A                  MOV         SI,word ptr 0x2a[BX] 
0E81    8B 47 2C                  MOV         AX,word ptr 0x2c[BX] 
0E84    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0E87    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
0E8D    75 0C                     JNE         L$143 
0E8F    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
0E95    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
0E9B                          L$143:
0E9B    BB 57 00                  MOV         BX,offset L$308 
0E9E    B9 00 00                  MOV         CX,ImgNode_DATA2 
0EA1    89 F0                     MOV         AX,SI 
0EA3    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0EA6    9A 00 00 00 00            CALL        strstr_ 
0EAB    89 C1                     MOV         CX,AX 
0EAD    85 D2                     TEST        DX,DX 
0EAF    75 04                     JNE         L$144 
0EB1    85 C0                     TEST        AX,AX 
0EB3    74 64                     JE          L$151 
0EB5                          L$144:
0EB5    BB 3F 00                  MOV         BX,0x003f 
0EB8    89 F0                     MOV         AX,SI 
0EBA    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0EBD    9A 00 00 00 00            CALL        strchr_ 
0EC2    85 D2                     TEST        DX,DX 
0EC4    75 04                     JNE         L$145 
0EC6    85 C0                     TEST        AX,AX 
0EC8    74 04                     JE          L$146 
0ECA                          L$145:
0ECA    39 C1                     CMP         CX,AX 
0ECC    73 4B                     JAE         L$151 
0ECE                          L$146:
0ECE    89 F3                     MOV         BX,SI 
0ED0    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
0ED3    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0ED6    8C D2                     MOV         DX,SS 
0ED8    9A 00 00 00 00            CALL        strcpy_ 
0EDD    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0EE0    16                        PUSH        SS 
0EE1    1F                        POP         DS 
0EE2    EB 01                     JMP         L$148 
0EE4                          L$147:
0EE4    43                        INC         BX 
0EE5                          L$148:
0EE5    8A 07                     MOV         AL,byte ptr [BX] 
0EE7    84 C0                     TEST        AL,AL 
0EE9    74 09                     JE          L$149 
0EEB    3C 5C                     CMP         AL,0x5c 
0EED    75 F5                     JNE         L$147 
0EEF    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0EF2    EB F0                     JMP         L$147 
0EF4                          L$149:
0EF4    BB 5B 00                  MOV         BX,offset L$309 
0EF7    B9 00 00                  MOV         CX,ImgNode_DATA2 
0EFA    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0EFD    8C D2                     MOV         DX,SS 
0EFF    9A 00 00 00 00            CALL        strstr_ 
0F04    85 D2                     TEST        DX,DX 
0F06    75 04                     JNE         L$150 
0F08    85 C0                     TEST        AX,AX 
0F0A    74 10                     JE          L$152 
0F0C                          L$150:
0F0C    89 C3                     MOV         BX,AX 
0F0E    43                        INC         BX 
0F0F    43                        INC         BX 
0F10    89 D1                     MOV         CX,DX 
0F12    9A 00 00 00 00            CALL        strcpy_ 
0F17    EB DB                     JMP         L$149 
0F19                          L$151:
0F19    E9 51 01                  JMP         L$170 
0F1C                          L$152:
0F1C    BB 5F 00                  MOV         BX,offset L$310 
0F1F    B9 00 00                  MOV         CX,ImgNode_DATA2 
0F22    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F25    8C D2                     MOV         DX,SS 
0F27    9A 00 00 00 00            CALL        strstr_ 
0F2C    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0F2F    89 D7                     MOV         DI,DX 
0F31    BB 64 00                  MOV         BX,offset L$311 
0F34    B9 00 00                  MOV         CX,ImgNode_DATA2 
0F37    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F3A    8C D2                     MOV         DX,SS 
0F3C    9A 00 00 00 00            CALL        strstr_ 
0F41    89 C6                     MOV         SI,AX 
0F43    89 46 D6                  MOV         word ptr -0x2a[BP],AX 
0F46    85 D2                     TEST        DX,DX 
0F48    75 04                     JNE         L$153 
0F4A    85 C0                     TEST        AX,AX 
0F4C    74 06                     JE          L$154 
0F4E                          L$153:
0F4E    83 C6 03                  ADD         SI,0x0003 
0F51    89 76 D6                  MOV         word ptr -0x2a[BP],SI 
0F54                          L$154:
0F54    85 FF                     TEST        DI,DI 
0F56    75 06                     JNE         L$155 
0F58    83 7E F0 00               CMP         word ptr -0x10[BP],0x0000 
0F5C    74 24                     JE          L$157 
0F5E                          L$155:
0F5E    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
0F61    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F64    76 1C                     JBE         L$157 
0F66    89 7E E4                  MOV         word ptr -0x1c[BP],DI 
0F69    89 C6                     MOV         SI,AX 
0F6B    4E                        DEC         SI 
0F6C    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
0F6F                          L$156:
0F6F    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F73    76 0F                     JBE         L$158 
0F75    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0F78    74 0A                     JE          L$158 
0F7A    3B 76 D6                  CMP         SI,word ptr -0x2a[BP] 
0F7D    76 05                     JBE         L$158 
0F7F    4E                        DEC         SI 
0F80    EB ED                     JMP         L$156 
0F82                          L$157:
0F82    EB 6A                     JMP         L$162 
0F84                          L$158:
0F84    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
0F87    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0F8A    75 06                     JNE         L$159 
0F8C    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F90    77 33                     JA          L$161 
0F92                          L$159:
0F92    85 FF                     TEST        DI,DI 
0F94    75 06                     JNE         L$160 
0F96    83 7E F0 00               CMP         word ptr -0x10[BP],0x0000 
0F9A    74 52                     JE          L$162 
0F9C                          L$160:
0F9C    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
0F9F    83 C3 03                  ADD         BX,0x0003 
0FA2    89 F9                     MOV         CX,DI 
0FA4    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
0FA7    89 FA                     MOV         DX,DI 
0FA9    9A 00 00 00 00            CALL        strcpy_ 
0FAE    BB 6D 00                  MOV         BX,offset L$313 
0FB1    B9 00 00                  MOV         CX,ImgNode_DATA2 
0FB4    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0FB7    8C D2                     MOV         DX,SS 
0FB9    9A 00 00 00 00            CALL        strstr_ 
0FBE    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0FC1    89 D7                     MOV         DI,DX 
0FC3    EB CD                     JMP         L$159 
0FC5                          L$161:
0FC5    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
0FC8    83 C3 03                  ADD         BX,0x0003 
0FCB    89 F9                     MOV         CX,DI 
0FCD    89 F0                     MOV         AX,SI 
0FCF    8C DA                     MOV         DX,DS 
0FD1    9A 00 00 00 00            CALL        strcpy_ 
0FD6    BB 68 00                  MOV         BX,offset L$312 
0FD9    B9 00 00                  MOV         CX,ImgNode_DATA2 
0FDC    89 F0                     MOV         AX,SI 
0FDE    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
0FE1    9A 00 00 00 00            CALL        strstr_ 
0FE6    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0FE9    89 D7                     MOV         DI,DX 
0FEB    E9 66 FF                  JMP         L$154 
0FEE                          L$162:
0FEE    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0FF1    8C 56 E6                  MOV         word ptr -0x1a[BP],SS 
0FF4    16                        PUSH        SS 
0FF5    07                        POP         ES 
0FF6    EB 01                     JMP         L$164 
0FF8                          L$163:
0FF8    43                        INC         BX 
0FF9                          L$164:
0FF9    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
0FFC    80 3F 00                  CMP         byte ptr [BX],0x00 
0FFF    74 49                     JE          L$168 
1001    89 5E CE                  MOV         word ptr -0x32[BP],BX 
1004    8C D9                     MOV         CX,DS 
1006    8D 7E BE                  LEA         DI,-0x42[BP] 
1009    16                        PUSH        SS 
100A    1F                        POP         DS 
100B    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
100E    A5                        MOVSW       
100F    A5                        MOVSW       
1010    A4                        MOVSB       
1011    8E D9                     MOV         DS,CX 
1013    80 3F 26                  CMP         byte ptr [BX],0x26 
1016    75 E0                     JNE         L$163 
1018    31 F6                     XOR         SI,SI 
101A    8E D9                     MOV         DS,CX 
101C    EB 0F                     JMP         L$167 
101E                          L$165:
101E    30 E4                     XOR         AH,AH 
1020    89 C2                     MOV         DX,AX 
1022                          L$166:
1022    3A 52 BE                  CMP         DL,byte ptr -0x42[BP+SI] 
1025    75 D1                     JNE         L$163 
1027    46                        INC         SI 
1028    83 FE 04                  CMP         SI,0x0004 
102B    7D 20                     JGE         L$169 
102D                          L$167:
102D    8B 7E CE                  MOV         DI,word ptr -0x32[BP] 
1030    01 F7                     ADD         DI,SI 
1032    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
1035    84 C0                     TEST        AL,AL 
1037    74 BF                     JE          L$163 
1039    3C 41                     CMP         AL,0x41 
103B    72 E1                     JB          L$165 
103D    3C 5A                     CMP         AL,0x5a 
103F    77 DD                     JA          L$165 
1041    30 E4                     XOR         AH,AH 
1043    89 C2                     MOV         DX,AX 
1045    83 C2 20                  ADD         DX,0x0020 
1048    EB D8                     JMP         L$166 
104A                          L$168:
104A    E9 A9 06                  JMP         L$265 
104D                          L$169:
104D    8D 4F 05                  LEA         CX,0x5[BX] 
1050    89 C8                     MOV         AX,CX 
1052    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1055    9A 00 00 00 00            CALL        strlen_ 
105A    40                        INC         AX 
105B    50                        PUSH        AX 
105C    8D 47 01                  LEA         AX,0x1[BX] 
105F    89 CB                     MOV         BX,CX 
1061    8B 4E E6                  MOV         CX,word ptr -0x1a[BP] 
1064    89 CA                     MOV         DX,CX 
1066    9A 00 00 00 00            CALL        memmove_ 
106B    EB 81                     JMP         L$162 
106D                          L$170:
106D    BB 72 00                  MOV         BX,offset L$314 
1070    B9 00 00                  MOV         CX,ImgNode_DATA2 
1073    89 F0                     MOV         AX,SI 
1075    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1078    9A 00 00 00 00            CALL        strstr_ 
107D    3B 56 FE                  CMP         DX,word ptr -0x2[BP] 
1080    75 5F                     JNE         L$175 
1082    39 F0                     CMP         AX,SI 
1084    75 5B                     JNE         L$175 
1086    BB 75 00                  MOV         BX,offset L$315 
1089    B9 00 00                  MOV         CX,ImgNode_DATA2 
108C    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
108F    8C D2                     MOV         DX,SS 
1091    9A 00 00 00 00            CALL        strcpy_ 
1096    89 F3                     MOV         BX,SI 
1098    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
109B    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
109E    8C D2                     MOV         DX,SS 
10A0    9A 00 00 00 00            CALL        strcpy_ 
10A5    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
10A8    16                        PUSH        SS 
10A9    1F                        POP         DS 
10AA    EB 01                     JMP         L$172 
10AC                          L$171:
10AC    43                        INC         BX 
10AD                          L$172:
10AD    8A 07                     MOV         AL,byte ptr [BX] 
10AF    84 C0                     TEST        AL,AL 
10B1    74 09                     JE          L$173 
10B3    3C 5C                     CMP         AL,0x5c 
10B5    75 F5                     JNE         L$171 
10B7    C6 07 2F                  MOV         byte ptr [BX],0x2f 
10BA    EB F0                     JMP         L$171 
10BC                          L$173:
10BC    BB 5B 00                  MOV         BX,offset L$309 
10BF    B9 00 00                  MOV         CX,ImgNode_DATA2 
10C2    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
10C5    8C D2                     MOV         DX,SS 
10C7    9A 00 00 00 00            CALL        strstr_ 
10CC    85 D2                     TEST        DX,DX 
10CE    75 04                     JNE         L$174 
10D0    85 C0                     TEST        AX,AX 
10D2    74 10                     JE          L$176 
10D4                          L$174:
10D4    89 C3                     MOV         BX,AX 
10D6    43                        INC         BX 
10D7    43                        INC         BX 
10D8    89 D1                     MOV         CX,DX 
10DA    9A 00 00 00 00            CALL        strcpy_ 
10DF    EB DB                     JMP         L$173 
10E1                          L$175:
10E1    E9 54 01                  JMP         L$194 
10E4                          L$176:
10E4    BB 5F 00                  MOV         BX,offset L$310 
10E7    B9 00 00                  MOV         CX,ImgNode_DATA2 
10EA    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
10ED    8C D2                     MOV         DX,SS 
10EF    9A 00 00 00 00            CALL        strstr_ 
10F4    89 46 DC                  MOV         word ptr -0x24[BP],AX 
10F7    89 D7                     MOV         DI,DX 
10F9    BB 64 00                  MOV         BX,offset L$311 
10FC    B9 00 00                  MOV         CX,ImgNode_DATA2 
10FF    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1102    8C D2                     MOV         DX,SS 
1104    9A 00 00 00 00            CALL        strstr_ 
1109    89 C6                     MOV         SI,AX 
110B    89 46 D2                  MOV         word ptr -0x2e[BP],AX 
110E    85 D2                     TEST        DX,DX 
1110    75 04                     JNE         L$177 
1112    85 C0                     TEST        AX,AX 
1114    74 06                     JE          L$178 
1116                          L$177:
1116    83 C6 03                  ADD         SI,0x0003 
1119    89 76 D2                  MOV         word ptr -0x2e[BP],SI 
111C                          L$178:
111C    85 FF                     TEST        DI,DI 
111E    75 06                     JNE         L$179 
1120    83 7E DC 00               CMP         word ptr -0x24[BP],0x0000 
1124    74 24                     JE          L$181 
1126                          L$179:
1126    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
1129    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
112C    76 1C                     JBE         L$181 
112E    89 7E E2                  MOV         word ptr -0x1e[BP],DI 
1131    89 C6                     MOV         SI,AX 
1133    4E                        DEC         SI 
1134    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
1137                          L$180:
1137    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
113B    76 0F                     JBE         L$182 
113D    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1140    74 0A                     JE          L$182 
1142    3B 76 D2                  CMP         SI,word ptr -0x2e[BP] 
1145    76 05                     JBE         L$182 
1147    4E                        DEC         SI 
1148    EB ED                     JMP         L$180 
114A                          L$181:
114A    EB 6A                     JMP         L$186 
114C                          L$182:
114C    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
114F    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1152    75 06                     JNE         L$183 
1154    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1158    77 33                     JA          L$185 
115A                          L$183:
115A    85 FF                     TEST        DI,DI 
115C    75 06                     JNE         L$184 
115E    83 7E DC 00               CMP         word ptr -0x24[BP],0x0000 
1162    74 52                     JE          L$186 
1164                          L$184:
1164    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
1167    83 C3 03                  ADD         BX,0x0003 
116A    89 F9                     MOV         CX,DI 
116C    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
116F    89 FA                     MOV         DX,DI 
1171    9A 00 00 00 00            CALL        strcpy_ 
1176    BB 6D 00                  MOV         BX,offset L$313 
1179    B9 00 00                  MOV         CX,ImgNode_DATA2 
117C    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
117F    8C D2                     MOV         DX,SS 
1181    9A 00 00 00 00            CALL        strstr_ 
1186    89 46 DC                  MOV         word ptr -0x24[BP],AX 
1189    89 D7                     MOV         DI,DX 
118B    EB CD                     JMP         L$183 
118D                          L$185:
118D    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
1190    83 C3 03                  ADD         BX,0x0003 
1193    89 F9                     MOV         CX,DI 
1195    89 F0                     MOV         AX,SI 
1197    8C DA                     MOV         DX,DS 
1199    9A 00 00 00 00            CALL        strcpy_ 
119E    BB 68 00                  MOV         BX,offset L$312 
11A1    B9 00 00                  MOV         CX,ImgNode_DATA2 
11A4    89 F0                     MOV         AX,SI 
11A6    8B 56 E2                  MOV         DX,word ptr -0x1e[BP] 
11A9    9A 00 00 00 00            CALL        strstr_ 
11AE    89 46 DC                  MOV         word ptr -0x24[BP],AX 
11B1    89 D7                     MOV         DI,DX 
11B3    E9 66 FF                  JMP         L$178 
11B6                          L$186:
11B6    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
11B9    8C 56 EE                  MOV         word ptr -0x12[BP],SS 
11BC    16                        PUSH        SS 
11BD    07                        POP         ES 
11BE    EB 01                     JMP         L$188 
11C0                          L$187:
11C0    43                        INC         BX 
11C1                          L$188:
11C1    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
11C4    80 3F 00                  CMP         byte ptr [BX],0x00 
11C7    74 4B                     JE          L$192 
11C9    89 D9                     MOV         CX,BX 
11CB    8C D8                     MOV         AX,DS 
11CD    8C 5E D0                  MOV         word ptr -0x30[BP],DS 
11D0    8D 7E B2                  LEA         DI,-0x4e[BP] 
11D3    16                        PUSH        SS 
11D4    1F                        POP         DS 
11D5    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
11D8    A5                        MOVSW       
11D9    A5                        MOVSW       
11DA    A4                        MOVSB       
11DB    8E D8                     MOV         DS,AX 
11DD    80 3F 26                  CMP         byte ptr [BX],0x26 
11E0    75 DE                     JNE         L$187 
11E2    31 F6                     XOR         SI,SI 
11E4    8E 5E D0                  MOV         DS,word ptr -0x30[BP] 
11E7    EB 0F                     JMP         L$191 
11E9                          L$189:
11E9    30 E4                     XOR         AH,AH 
11EB    89 C2                     MOV         DX,AX 
11ED                          L$190:
11ED    3A 52 B2                  CMP         DL,byte ptr -0x4e[BP+SI] 
11F0    75 CE                     JNE         L$187 
11F2    46                        INC         SI 
11F3    83 FE 04                  CMP         SI,0x0004 
11F6    7D 1F                     JGE         L$193 
11F8                          L$191:
11F8    89 CF                     MOV         DI,CX 
11FA    01 F7                     ADD         DI,SI 
11FC    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
11FF    84 C0                     TEST        AL,AL 
1201    74 BD                     JE          L$187 
1203    3C 41                     CMP         AL,0x41 
1205    72 E2                     JB          L$189 
1207    3C 5A                     CMP         AL,0x5a 
1209    77 DE                     JA          L$189 
120B    30 E4                     XOR         AH,AH 
120D    89 C2                     MOV         DX,AX 
120F    83 C2 20                  ADD         DX,0x0020 
1212    EB D9                     JMP         L$190 
1214                          L$192:
1214    E9 DF 04                  JMP         L$265 
1217                          L$193:
1217    8D 4F 05                  LEA         CX,0x5[BX] 
121A    89 C8                     MOV         AX,CX 
121C    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
121F    9A 00 00 00 00            CALL        strlen_ 
1224    40                        INC         AX 
1225    50                        PUSH        AX 
1226    8D 47 01                  LEA         AX,0x1[BX] 
1229    89 CB                     MOV         BX,CX 
122B    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
122E    89 CA                     MOV         DX,CX 
1230    9A 00 00 00 00            CALL        memmove_ 
1235    E9 7E FF                  JMP         L$186 
1238                          L$194:
1238    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
123B    80 3C 23                  CMP         byte ptr [SI],0x23 
123E    75 5B                     JNE         L$199 
1240    89 FB                     MOV         BX,DI 
1242    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
1245    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1248    8C D2                     MOV         DX,SS 
124A    9A 00 00 00 00            CALL        strcpy_ 
124F    BB 23 00                  MOV         BX,0x0023 
1252    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1255    8C D2                     MOV         DX,SS 
1257    9A 00 00 00 00            CALL        strchr_ 
125C    89 C3                     MOV         BX,AX 
125E    85 D2                     TEST        DX,DX 
1260    75 04                     JNE         L$195 
1262    85 C0                     TEST        AX,AX 
1264    74 05                     JE          L$196 
1266                          L$195:
1266    8E DA                     MOV         DS,DX 
1268    C6 07 00                  MOV         byte ptr [BX],0x00 
126B                          L$196:
126B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
126E    8C D2                     MOV         DX,SS 
1270    9A 00 00 00 00            CALL        strlen_ 
1275    8C D2                     MOV         DX,SS 
1277    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
127A    89 F3                     MOV         BX,SI 
127C    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
127F    9A 00 00 00 00            CALL        strcpy_ 
1284    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1287    16                        PUSH        SS 
1288    1F                        POP         DS 
1289    EB 01                     JMP         L$198 
128B                          L$197:
128B    43                        INC         BX 
128C                          L$198:
128C    8A 07                     MOV         AL,byte ptr [BX] 
128E    84 C0                     TEST        AL,AL 
1290    74 0C                     JE          L$200 
1292    3C 5C                     CMP         AL,0x5c 
1294    75 F5                     JNE         L$197 
1296    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1299    EB F0                     JMP         L$197 
129B                          L$199:
129B    E9 76 01                  JMP         L$220 
129E                          L$200:
129E    BB 5B 00                  MOV         BX,offset L$309 
12A1    B9 00 00                  MOV         CX,ImgNode_DATA2 
12A4    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
12A7    8C D2                     MOV         DX,SS 
12A9    9A 00 00 00 00            CALL        strstr_ 
12AE    85 D2                     TEST        DX,DX 
12B0    75 04                     JNE         L$201 
12B2    85 C0                     TEST        AX,AX 
12B4    74 0D                     JE          L$202 
12B6                          L$201:
12B6    89 C3                     MOV         BX,AX 
12B8    43                        INC         BX 
12B9    43                        INC         BX 
12BA    89 D1                     MOV         CX,DX 
12BC    9A 00 00 00 00            CALL        strcpy_ 
12C1    EB DB                     JMP         L$200 
12C3                          L$202:
12C3    BB 5F 00                  MOV         BX,offset L$310 
12C6    B9 00 00                  MOV         CX,ImgNode_DATA2 
12C9    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
12CC    8C D2                     MOV         DX,SS 
12CE    9A 00 00 00 00            CALL        strstr_ 
12D3    89 46 F6                  MOV         word ptr -0xa[BP],AX 
12D6    89 D7                     MOV         DI,DX 
12D8    BB 64 00                  MOV         BX,offset L$311 
12DB    B9 00 00                  MOV         CX,ImgNode_DATA2 
12DE    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
12E1    8C D2                     MOV         DX,SS 
12E3    9A 00 00 00 00            CALL        strstr_ 
12E8    89 C6                     MOV         SI,AX 
12EA    89 46 D8                  MOV         word ptr -0x28[BP],AX 
12ED    85 D2                     TEST        DX,DX 
12EF    75 04                     JNE         L$203 
12F1    85 C0                     TEST        AX,AX 
12F3    74 06                     JE          L$204 
12F5                          L$203:
12F5    83 C6 03                  ADD         SI,0x0003 
12F8    89 76 D8                  MOV         word ptr -0x28[BP],SI 
12FB                          L$204:
12FB    85 FF                     TEST        DI,DI 
12FD    75 06                     JNE         L$205 
12FF    83 7E F6 00               CMP         word ptr -0xa[BP],0x0000 
1303    74 24                     JE          L$207 
1305                          L$205:
1305    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1308    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
130B    76 1C                     JBE         L$207 
130D    89 7E DE                  MOV         word ptr -0x22[BP],DI 
1310    89 C6                     MOV         SI,AX 
1312    4E                        DEC         SI 
1313    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
1316                          L$206:
1316    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
131A    76 0F                     JBE         L$208 
131C    80 3C 2F                  CMP         byte ptr [SI],0x2f 
131F    74 0A                     JE          L$208 
1321    3B 76 D8                  CMP         SI,word ptr -0x28[BP] 
1324    76 05                     JBE         L$208 
1326    4E                        DEC         SI 
1327    EB ED                     JMP         L$206 
1329                          L$207:
1329    EB 6A                     JMP         L$212 
132B                          L$208:
132B    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
132E    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1331    75 06                     JNE         L$209 
1333    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1337    77 33                     JA          L$211 
1339                          L$209:
1339    85 FF                     TEST        DI,DI 
133B    75 06                     JNE         L$210 
133D    83 7E F6 00               CMP         word ptr -0xa[BP],0x0000 
1341    74 52                     JE          L$212 
1343                          L$210:
1343    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
1346    83 C3 03                  ADD         BX,0x0003 
1349    89 F9                     MOV         CX,DI 
134B    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
134E    89 FA                     MOV         DX,DI 
1350    9A 00 00 00 00            CALL        strcpy_ 
1355    BB 6D 00                  MOV         BX,offset L$313 
1358    B9 00 00                  MOV         CX,ImgNode_DATA2 
135B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
135E    8C D2                     MOV         DX,SS 
1360    9A 00 00 00 00            CALL        strstr_ 
1365    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1368    89 D7                     MOV         DI,DX 
136A    EB CD                     JMP         L$209 
136C                          L$211:
136C    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
136F    83 C3 03                  ADD         BX,0x0003 
1372    89 F9                     MOV         CX,DI 
1374    89 F0                     MOV         AX,SI 
1376    8C DA                     MOV         DX,DS 
1378    9A 00 00 00 00            CALL        strcpy_ 
137D    BB 68 00                  MOV         BX,offset L$312 
1380    B9 00 00                  MOV         CX,ImgNode_DATA2 
1383    89 F0                     MOV         AX,SI 
1385    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
1388    9A 00 00 00 00            CALL        strstr_ 
138D    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1390    89 D7                     MOV         DI,DX 
1392    E9 66 FF                  JMP         L$204 
1395                          L$212:
1395    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1398    8C 56 EA                  MOV         word ptr -0x16[BP],SS 
139B    16                        PUSH        SS 
139C    07                        POP         ES 
139D    EB 01                     JMP         L$214 
139F                          L$213:
139F    43                        INC         BX 
13A0                          L$214:
13A0    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
13A3    80 3F 00                  CMP         byte ptr [BX],0x00 
13A6    74 49                     JE          L$218 
13A8    89 5E CA                  MOV         word ptr -0x36[BP],BX 
13AB    8C D9                     MOV         CX,DS 
13AD    8D 7E B8                  LEA         DI,-0x48[BP] 
13B0    16                        PUSH        SS 
13B1    1F                        POP         DS 
13B2    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
13B5    A5                        MOVSW       
13B6    A5                        MOVSW       
13B7    A4                        MOVSB       
13B8    8E D9                     MOV         DS,CX 
13BA    80 3F 26                  CMP         byte ptr [BX],0x26 
13BD    75 E0                     JNE         L$213 
13BF    31 F6                     XOR         SI,SI 
13C1    8E D9                     MOV         DS,CX 
13C3    EB 0F                     JMP         L$217 
13C5                          L$215:
13C5    30 E4                     XOR         AH,AH 
13C7    89 C2                     MOV         DX,AX 
13C9                          L$216:
13C9    3A 52 B8                  CMP         DL,byte ptr -0x48[BP+SI] 
13CC    75 D1                     JNE         L$213 
13CE    46                        INC         SI 
13CF    83 FE 04                  CMP         SI,0x0004 
13D2    7D 20                     JGE         L$219 
13D4                          L$217:
13D4    8B 7E CA                  MOV         DI,word ptr -0x36[BP] 
13D7    01 F7                     ADD         DI,SI 
13D9    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
13DC    84 C0                     TEST        AL,AL 
13DE    74 BF                     JE          L$213 
13E0    3C 41                     CMP         AL,0x41 
13E2    72 E1                     JB          L$215 
13E4    3C 5A                     CMP         AL,0x5a 
13E6    77 DD                     JA          L$215 
13E8    30 E4                     XOR         AH,AH 
13EA    89 C2                     MOV         DX,AX 
13EC    83 C2 20                  ADD         DX,0x0020 
13EF    EB D8                     JMP         L$216 
13F1                          L$218:
13F1    E9 02 03                  JMP         L$265 
13F4                          L$219:
13F4    8D 4F 05                  LEA         CX,0x5[BX] 
13F7    89 C8                     MOV         AX,CX 
13F9    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
13FC    9A 00 00 00 00            CALL        strlen_ 
1401    40                        INC         AX 
1402    50                        PUSH        AX 
1403    8D 47 01                  LEA         AX,0x1[BX] 
1406    89 CB                     MOV         BX,CX 
1408    8B 4E EA                  MOV         CX,word ptr -0x16[BP] 
140B    89 CA                     MOV         DX,CX 
140D    9A 00 00 00 00            CALL        memmove_ 
1412    EB 81                     JMP         L$212 
1414                          L$220:
1414    BB 3F 00                  MOV         BX,0x003f 
1417    89 F8                     MOV         AX,DI 
1419    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
141C    9A 00 00 00 00            CALL        strchr_ 
1421    89 C1                     MOV         CX,AX 
1423    85 D2                     TEST        DX,DX 
1425    75 04                     JNE         L$221 
1427    85 C0                     TEST        AX,AX 
1429    74 3C                     JE          L$225 
142B                          L$221:
142B    BB 2F 00                  MOV         BX,0x002f 
142E    89 F8                     MOV         AX,DI 
1430    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
1433    9A 00 00 00 00            CALL        strchr_ 
1438                          L$222:
1438    89 46 F8                  MOV         word ptr -0x8[BP],AX 
143B    89 56 FA                  MOV         word ptr -0x6[BP],DX 
143E    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
1442    75 06                     JNE         L$223 
1444    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
1448    74 3D                     JE          L$227 
144A                          L$223:
144A    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
144D    40                        INC         AX 
144E    BB 2F 00                  MOV         BX,0x002f 
1451    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
1454    9A 00 00 00 00            CALL        strchr_ 
1459    85 D2                     TEST        DX,DX 
145B    75 04                     JNE         L$224 
145D    85 C0                     TEST        AX,AX 
145F    74 5E                     JE          L$230 
1461                          L$224:
1461    39 C8                     CMP         AX,CX 
1463    73 5A                     JAE         L$230 
1465    EB D1                     JMP         L$222 
1467                          L$225:
1467    BB 7B 00                  MOV         BX,offset L$316 
146A    B9 00 00                  MOV         CX,ImgNode_DATA2 
146D    89 F8                     MOV         AX,DI 
146F    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
1472    9A 00 00 00 00            CALL        strstr_ 
1477    85 D2                     TEST        DX,DX 
1479    75 04                     JNE         L$226 
147B    85 C0                     TEST        AX,AX 
147D    74 0A                     JE          L$228 
147F                          L$226:
147F    05 03 00                  ADD         AX,0x0003 
1482    BB 2F 00                  MOV         BX,0x002f 
1485    EB 0A                     JMP         L$229 
1487                          L$227:
1487    EB 36                     JMP         L$230 
1489                          L$228:
1489    BB 2F 00                  MOV         BX,0x002f 
148C    89 F8                     MOV         AX,DI 
148E    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
1491                          L$229:
1491    9A 00 00 00 00            CALL        strrchr_ 
1496    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1499    89 56 FA                  MOV         word ptr -0x6[BP],DX 
149C    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
14A0    75 1D                     JNE         L$230 
14A2    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
14A6    75 17                     JNE         L$230 
14A8    89 F8                     MOV         AX,DI 
14AA    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
14AD    9A 00 00 00 00            CALL        strlen_ 
14B2    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
14B5    89 56 FA                  MOV         word ptr -0x6[BP],DX 
14B8    89 FA                     MOV         DX,DI 
14BA    01 C2                     ADD         DX,AX 
14BC    89 56 F8                  MOV         word ptr -0x8[BP],DX 
14BF                          L$230:
14BF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
14C2    80 3C 2F                  CMP         byte ptr [SI],0x2f 
14C5    75 3C                     JNE         L$235 
14C7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
14CA                          L$231:
14CA    80 3C 2F                  CMP         byte ptr [SI],0x2f 
14CD    75 03                     JNE         L$232 
14CF    46                        INC         SI 
14D0    EB F8                     JMP         L$231 
14D2                          L$232:
14D2    BB 7F 00                  MOV         BX,offset L$317 
14D5    B9 00 00                  MOV         CX,ImgNode_DATA2 
14D8    89 F8                     MOV         AX,DI 
14DA    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
14DD    9A 00 00 00 00            CALL        strstr_ 
14E2    85 D2                     TEST        DX,DX 
14E4    75 04                     JNE         L$233 
14E6    85 C0                     TEST        AX,AX 
14E8    74 19                     JE          L$235 
14EA                          L$233:
14EA    05 03 00                  ADD         AX,0x0003 
14ED    BB 2F 00                  MOV         BX,0x002f 
14F0    9A 00 00 00 00            CALL        strchr_ 
14F5    85 D2                     TEST        DX,DX 
14F7    75 04                     JNE         L$234 
14F9    85 C0                     TEST        AX,AX 
14FB    74 06                     JE          L$235 
14FD                          L$234:
14FD    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1500    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1503                          L$235:
1503    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
1507    75 06                     JNE         L$236 
1509    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
150D    74 3C                     JE          L$241 
150F                          L$236:
150F    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1512    16                        PUSH        SS 
1513    1F                        POP         DS 
1514    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
1517    8E C1                     MOV         ES,CX 
1519    EB 08                     JMP         L$238 
151B                          L$237:
151B    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
151E    88 17                     MOV         byte ptr [BX],DL 
1520    89 C3                     MOV         BX,AX 
1522    47                        INC         DI 
1523                          L$238:
1523    8D 47 01                  LEA         AX,0x1[BX] 
1526    3B 4E FA                  CMP         CX,word ptr -0x6[BP] 
1529    75 F0                     JNE         L$237 
152B    3B 7E F8                  CMP         DI,word ptr -0x8[BP] 
152E    75 EB                     JNE         L$237 
1530    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1533    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1536    89 C3                     MOV         BX,AX 
1538    8E C2                     MOV         ES,DX 
153A    EB 04                     JMP         L$240 
153C                          L$239:
153C    88 07                     MOV         byte ptr [BX],AL 
153E    43                        INC         BX 
153F    46                        INC         SI 
1540                          L$240:
1540    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
1543    84 C0                     TEST        AL,AL 
1545    75 F5                     JNE         L$239 
1547    88 07                     MOV         byte ptr [BX],AL 
1549    EB 1F                     JMP         L$242 
154B                          L$241:
154B    BB 83 00                  MOV         BX,offset L$318 
154E    B9 00 00                  MOV         CX,ImgNode_DATA2 
1551    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1554    8C D2                     MOV         DX,SS 
1556    9A 00 00 00 00            CALL        strcpy_ 
155B    89 F3                     MOV         BX,SI 
155D    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
1560    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
1563    8C D2                     MOV         DX,SS 
1565    9A 00 00 00 00            CALL        strcpy_ 
156A                          L$242:
156A    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
156D    16                        PUSH        SS 
156E    1F                        POP         DS 
156F    EB 01                     JMP         L$244 
1571                          L$243:
1571    43                        INC         BX 
1572                          L$244:
1572    8A 07                     MOV         AL,byte ptr [BX] 
1574    84 C0                     TEST        AL,AL 
1576    74 09                     JE          L$245 
1578    3C 5C                     CMP         AL,0x5c 
157A    75 F5                     JNE         L$243 
157C    C6 07 2F                  MOV         byte ptr [BX],0x2f 
157F    EB F0                     JMP         L$243 
1581                          L$245:
1581    BB 5B 00                  MOV         BX,offset L$309 
1584    B9 00 00                  MOV         CX,ImgNode_DATA2 
1587    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
158A    8C D2                     MOV         DX,SS 
158C    9A 00 00 00 00            CALL        strstr_ 
1591    85 D2                     TEST        DX,DX 
1593    75 04                     JNE         L$246 
1595    85 C0                     TEST        AX,AX 
1597    74 0D                     JE          L$247 
1599                          L$246:
1599    89 C3                     MOV         BX,AX 
159B    43                        INC         BX 
159C    43                        INC         BX 
159D    89 D1                     MOV         CX,DX 
159F    9A 00 00 00 00            CALL        strcpy_ 
15A4    EB DB                     JMP         L$245 
15A6                          L$247:
15A6    BB 5F 00                  MOV         BX,offset L$310 
15A9    B9 00 00                  MOV         CX,ImgNode_DATA2 
15AC    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
15AF    8C D2                     MOV         DX,SS 
15B1    9A 00 00 00 00            CALL        strstr_ 
15B6    89 46 F4                  MOV         word ptr -0xc[BP],AX 
15B9    89 D7                     MOV         DI,DX 
15BB    BB 64 00                  MOV         BX,offset L$311 
15BE    B9 00 00                  MOV         CX,ImgNode_DATA2 
15C1    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
15C4    8C D2                     MOV         DX,SS 
15C6    9A 00 00 00 00            CALL        strstr_ 
15CB    89 46 D4                  MOV         word ptr -0x2c[BP],AX 
15CE    85 D2                     TEST        DX,DX 
15D0    75 04                     JNE         L$248 
15D2    85 C0                     TEST        AX,AX 
15D4    74 06                     JE          L$249 
15D6                          L$248:
15D6    05 03 00                  ADD         AX,0x0003 
15D9    89 46 D4                  MOV         word ptr -0x2c[BP],AX 
15DC                          L$249:
15DC    85 FF                     TEST        DI,DI 
15DE    75 06                     JNE         L$250 
15E0    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
15E4    74 24                     JE          L$252 
15E6                          L$250:
15E6    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
15E9    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
15EC    76 1C                     JBE         L$252 
15EE    89 7E E0                  MOV         word ptr -0x20[BP],DI 
15F1    89 C6                     MOV         SI,AX 
15F3    4E                        DEC         SI 
15F4    8E 5E E0                  MOV         DS,word ptr -0x20[BP] 
15F7                          L$251:
15F7    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
15FB    76 0F                     JBE         L$253 
15FD    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1600    74 0A                     JE          L$253 
1602    3B 76 D4                  CMP         SI,word ptr -0x2c[BP] 
1605    76 05                     JBE         L$253 
1607    4E                        DEC         SI 
1608    EB ED                     JMP         L$251 
160A                          L$252:
160A    EB 6A                     JMP         L$257 
160C                          L$253:
160C    8E 5E E0                  MOV         DS,word ptr -0x20[BP] 
160F    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1612    75 06                     JNE         L$254 
1614    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1618    77 33                     JA          L$256 
161A                          L$254:
161A    85 FF                     TEST        DI,DI 
161C    75 06                     JNE         L$255 
161E    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
1622    74 52                     JE          L$257 
1624                          L$255:
1624    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1627    83 C3 03                  ADD         BX,0x0003 
162A    89 F9                     MOV         CX,DI 
162C    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
162F    89 FA                     MOV         DX,DI 
1631    9A 00 00 00 00            CALL        strcpy_ 
1636    BB 6D 00                  MOV         BX,offset L$313 
1639    B9 00 00                  MOV         CX,ImgNode_DATA2 
163C    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
163F    8C D2                     MOV         DX,SS 
1641    9A 00 00 00 00            CALL        strstr_ 
1646    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1649    89 D7                     MOV         DI,DX 
164B    EB CD                     JMP         L$254 
164D                          L$256:
164D    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1650    83 C3 03                  ADD         BX,0x0003 
1653    89 F9                     MOV         CX,DI 
1655    89 F0                     MOV         AX,SI 
1657    8C DA                     MOV         DX,DS 
1659    9A 00 00 00 00            CALL        strcpy_ 
165E    BB 68 00                  MOV         BX,offset L$312 
1661    B9 00 00                  MOV         CX,ImgNode_DATA2 
1664    89 F0                     MOV         AX,SI 
1666    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
1669    9A 00 00 00 00            CALL        strstr_ 
166E    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1671    89 D7                     MOV         DI,DX 
1673    E9 66 FF                  JMP         L$249 
1676                          L$257:
1676    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1679    8C 56 E8                  MOV         word ptr -0x18[BP],SS 
167C    16                        PUSH        SS 
167D    07                        POP         ES 
167E    EB 01                     JMP         L$259 
1680                          L$258:
1680    43                        INC         BX 
1681                          L$259:
1681    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
1684    80 3F 00                  CMP         byte ptr [BX],0x00 
1687    74 4B                     JE          L$263 
1689    89 D9                     MOV         CX,BX 
168B    8C D8                     MOV         AX,DS 
168D    8C 5E CC                  MOV         word ptr -0x34[BP],DS 
1690    8D 7E C4                  LEA         DI,-0x3c[BP] 
1693    16                        PUSH        SS 
1694    1F                        POP         DS 
1695    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1698    A5                        MOVSW       
1699    A5                        MOVSW       
169A    A4                        MOVSB       
169B    8E D8                     MOV         DS,AX 
169D    80 3F 26                  CMP         byte ptr [BX],0x26 
16A0    75 DE                     JNE         L$258 
16A2    31 F6                     XOR         SI,SI 
16A4    8E 5E CC                  MOV         DS,word ptr -0x34[BP] 
16A7    EB 0F                     JMP         L$262 
16A9                          L$260:
16A9    30 E4                     XOR         AH,AH 
16AB    89 C2                     MOV         DX,AX 
16AD                          L$261:
16AD    3A 52 C4                  CMP         DL,byte ptr -0x3c[BP+SI] 
16B0    75 CE                     JNE         L$258 
16B2    46                        INC         SI 
16B3    83 FE 04                  CMP         SI,0x0004 
16B6    7D 1E                     JGE         L$264 
16B8                          L$262:
16B8    89 CF                     MOV         DI,CX 
16BA    01 F7                     ADD         DI,SI 
16BC    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
16BF    84 C0                     TEST        AL,AL 
16C1    74 BD                     JE          L$258 
16C3    3C 41                     CMP         AL,0x41 
16C5    72 E2                     JB          L$260 
16C7    3C 5A                     CMP         AL,0x5a 
16C9    77 DE                     JA          L$260 
16CB    30 E4                     XOR         AH,AH 
16CD    89 C2                     MOV         DX,AX 
16CF    83 C2 20                  ADD         DX,0x0020 
16D2    EB D9                     JMP         L$261 
16D4                          L$263:
16D4    EB 20                     JMP         L$265 
16D6                          L$264:
16D6    8D 4F 05                  LEA         CX,0x5[BX] 
16D9    89 C8                     MOV         AX,CX 
16DB    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
16DE    9A 00 00 00 00            CALL        strlen_ 
16E3    40                        INC         AX 
16E4    50                        PUSH        AX 
16E5    8D 47 01                  LEA         AX,0x1[BX] 
16E8    89 CB                     MOV         BX,CX 
16EA    8B 4E E8                  MOV         CX,word ptr -0x18[BP] 
16ED    89 CA                     MOV         DX,CX 
16EF    9A 00 00 00 00            CALL        memmove_ 
16F4    EB 80                     JMP         L$257 
16F6                          L$265:
16F6    BE 00 00                  MOV         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
16F9    8C D0                     MOV         AX,SS 
16FB    50                        PUSH        AX 
16FC    56                        PUSH        SI 
16FD    31 DB                     XOR         BX,BX 
16FF    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1702    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
1705    9A 00 00 00 00            CALL        void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
170A    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
170D    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
1710    C6 47 32 01               MOV         byte ptr 0x32[BX],0x01 
1714    E9 8D F4                  JMP         L$118 

Routine Size: 2462 bytes,    Routine Base: ImgNode_TEXT + 0D79

1717                          void far ImageNode::FinishContent( Node far *, LoadTask far & ):
1717    56                        PUSH        SI 
1718    55                        PUSH        BP 
1719    89 E5                     MOV         BP,SP 
171B    89 CE                     MOV         SI,CX 
171D    85 C9                     TEST        CX,CX 
171F    75 0E                     JNE         L$267 
1721    85 DB                     TEST        BX,BX 
1723    75 0A                     JNE         L$267 
1725    EB 1C                     JMP         L$268 
1727                          L$266:
1727    89 F1                     MOV         CX,SI 
1729    0E                        PUSH        CS 
172A    E8 00 00                  CALL        void far ImageNode::ImageLoadError( Node far * ) 
172D    EB 14                     JMP         L$268 
172F                          L$267:
172F    8E D9                     MOV         DS,CX 
1731    8A 4F 32                  MOV         CL,byte ptr 0x32[BX] 
1734    80 F9 04                  CMP         CL,0x04 
1737    74 EE                     JE          L$266 
1739    80 F9 02                  CMP         CL,0x02 
173C    74 E9                     JE          L$266 
173E    80 F9 01                  CMP         CL,0x01 
1741    74 E4                     JE          L$266 
1743                          L$268:
1743    5D                        POP         BP 
1744    E9 61 F4                  JMP         L$119 

Routine Size: 48 bytes,    Routine Base: ImgNode_TEXT + 1717

1747                          void far ImageNode::ImageLoadError( Node far * ):
1747    56                        PUSH        SI 
1748    57                        PUSH        DI 
1749    55                        PUSH        BP 
174A    89 E5                     MOV         BP,SP 
174C    83 EC 0A                  SUB         SP,0x000a 
174F    89 DF                     MOV         DI,BX 
1751    89 4E FC                  MOV         word ptr -0x4[BP],CX 
1754    89 DE                     MOV         SI,BX 
1756    8E D9                     MOV         DS,CX 
1758    89 4E FE                  MOV         word ptr -0x2[BP],CX 
175B    80 7D 32 06               CMP         byte ptr 0x32[DI],0x06 
175F    75 03                     JNE         L$269 
1761    E9 98 00                  JMP         L$274 
1764                          L$269:
1764    83 7D 14 00               CMP         word ptr 0x14[DI],0x0000 
1768    76 09                     JBE         L$270 
176A    83 7D 16 00               CMP         word ptr 0x16[DI],0x0000 
176E    76 03                     JBE         L$270 
1770    E9 82 00                  JMP         L$273 
1773                          L$270:
1773    36 C5 1E 10 00            LDS         BX,dword ptr SS:DataPack far Assets+0x10 
1778    8B 07                     MOV         AX,word ptr [BX] 
177A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
177D    89 44 14                  MOV         word ptr 0x14[SI],AX 
1780    36 C5 1E 10 00            LDS         BX,dword ptr SS:DataPack far Assets+0x10 
1785    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1788    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
178B    89 44 16                  MOV         word ptr 0x16[SI],AX 
178E    8B 5C 2E                  MOV         BX,word ptr 0x2e[SI] 
1791    8B 44 30                  MOV         AX,word ptr 0x30[SI] 
1794    85 C0                     TEST        AX,AX 
1796    75 04                     JNE         L$271 
1798    85 DB                     TEST        BX,BX 
179A    74 59                     JE          L$273 
179C                          L$271:
179C    89 C1                     MOV         CX,AX 
179E    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
17A1    8C D2                     MOV         DX,SS 
17A3    9A 00 00 00 00            CALL        TextElement::Data far * far TextElement::Construct( Allocator far &, char const far * ) 
17A8    89 46 F8                  MOV         word ptr -0x8[BP],AX 
17AB    89 56 FA                  MOV         word ptr -0x6[BP],DX 
17AE    85 D2                     TEST        DX,DX 
17B0    75 04                     JNE         L$272 
17B2    85 C0                     TEST        AX,AX 
17B4    74 3F                     JE          L$273 
17B6                          L$272:
17B6    89 C3                     MOV         BX,AX 
17B8    89 D1                     MOV         CX,DX 
17BA    89 F8                     MOV         AX,DI 
17BC    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
17BF    9A 00 00 00 00            CALL        void far Node::InsertSibling( Node far * ) 
17C4    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
17C7    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
17CA    24 7F                     AND         AL,0x7f 
17CC    34 C0                     XOR         AL,0xc0 
17CE    04 40                     ADD         AL,0x40 
17D0    98                        CBW         
17D1    89 C3                     MOV         BX,AX 
17D3    D1 E3                     SHL         BX,0x01 
17D5    D1 E3                     SHL         BX,0x01 
17D7    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
17DC    8B 1D                     MOV         BX,word ptr [DI] 
17DE    89 5E F6                  MOV         word ptr -0xa[BP],BX 
17E1    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
17E4    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
17E7    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
17EA    89 F8                     MOV         AX,DI 
17EC    8C DA                     MOV         DX,DS 
17EE    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
17F1    26 FF 5D 10               CALL        dword ptr ES:0x10[DI] 
17F5                          L$273:
17F5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
17F8    C6 44 32 06               MOV         byte ptr 0x32[SI],0x06 
17FC                          L$274:
17FC    89 EC                     MOV         SP,BP 
17FE    5D                        POP         BP 
17FF    5F                        POP         DI 
1800    5E                        POP         SI 
1801    CB                        RETF        

Routine Size: 187 bytes,    Routine Base: ImgNode_TEXT + 1747

1802                          bool far ImageNode::ParseContent( Node far *, char far *, int unsigned ):
1802    56                        PUSH        SI 
1803    57                        PUSH        DI 
1804    55                        PUSH        BP 
1805    89 E5                     MOV         BP,SP 
1807    83 EC 16                  SUB         SP,0x0016 
180A    89 C6                     MOV         SI,AX 
180C    89 56 F6                  MOV         word ptr -0xa[BP],DX 
180F    89 5E F4                  MOV         word ptr -0xc[BP],BX 
1812    89 4E FA                  MOV         word ptr -0x6[BP],CX 
1815    89 DF                     MOV         DI,BX 
1817    8E D9                     MOV         DS,CX 
1819    89 4E F8                  MOV         word ptr -0x8[BP],CX 
181C    80 7F 32 01               CMP         byte ptr 0x32[BX],0x01 
1820    75 50                     JNE         L$278 
1822    83 7F 14 00               CMP         word ptr 0x14[BX],0x0000 
1826    76 06                     JBE         L$275 
1828    83 7F 16 00               CMP         word ptr 0x16[BX],0x0000 
182C    77 04                     JA          L$276 
182E                          L$275:
182E    B0 01                     MOV         AL,0x01 
1830    EB 02                     JMP         L$277 
1832                          L$276:
1832    30 C0                     XOR         AL,AL 
1834                          L$277:
1834    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
1837    36 8B 16 00 00            MOV         DX,word ptr SS:App far * far App::app 
183C    36 8B 1E 02 00            MOV         BX,word ptr SS:App far * far App::app+0x2 
1841    89 5E F0                  MOV         word ptr -0x10[BP],BX 
1844    81 C2 F8 21               ADD         DX,0x21f8 
1848    89 56 EC                  MOV         word ptr -0x14[BP],DX 
184B    36 8A 26 00 00            MOV         AH,byte ptr SS:AppConfig far App::config 
1850    80 E4 01                  AND         AH,0x01 
1853    75 20                     JNE         L$279 
1855    84 C0                     TEST        AL,AL 
1857    75 1C                     JNE         L$279 
1859    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
185C    C6 45 32 02               MOV         byte ptr 0x32[DI],0x02 
1860    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1863    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1866    89 F0                     MOV         AX,SI 
1868    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
186B    0E                        PUSH        CS 
186C    E8 00 00                  CALL        void far ImageNode::FinishImageLoadSuccess( Node far * ) 
186F    E9 D0 EA                  JMP         L$63 
1872                          L$278:
1872    E9 B4 00                  JMP         L$286 
1875                          L$279:
1875    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
1879    24 01                     AND         AL,0x01 
187B    75 4C                     JNE         L$280 
187D    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
1881    74 46                     JE          L$280 
1883    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
1886    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
1889    89 F8                     MOV         AX,DI 
188B    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
188E    E8 00 00                  CALL        bool far IsJpegLoad( ImageNode::Data far *, LoadTask far & ) 
1891    84 C0                     TEST        AL,AL 
1893    74 34                     JE          L$280 
1895    89 F0                     MOV         AX,SI 
1897    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
189A    0E                        PUSH        CS 
189B    E8 00 00                  CALL        void far ImageNode::ResetJpegDimensionScanner() 
189E    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
18A1    C6 45 32 02               MOV         byte ptr 0x32[DI],0x02 
18A5    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
18A8    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
18AD    31 C0                     XOR         AX,AX 
18AF    50                        PUSH        AX 
18B0    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
18B4    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
18B9    05 22 1D                  ADD         AX,0x1d22 
18BC    BB 8B 00                  MOV         BX,offset L$319 
18BF    B9 00 00                  MOV         CX,ImgNode_DATA2 
18C2    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
18C7    EB 60                     JMP         L$286 
18C9                          L$280:
18C9    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
18CC    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
18CF    89 F8                     MOV         AX,DI 
18D1    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
18D4    E8 00 00                  CALL        ImageDecoder far * far CreateDecoderForImageLoad( ImageNode::Data far *, LoadTask far & ) 
18D7    85 D2                     TEST        DX,DX 
18D9    75 04                     JNE         L$281 
18DB    85 C0                     TEST        AX,AX 
18DD    74 2A                     JE          L$284 
18DF                          L$281:
18DF    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
18E2    84 C0                     TEST        AL,AL 
18E4    74 02                     JE          L$282 
18E6    B0 01                     MOV         AL,0x01 
18E8                          L$282:
18E8    30 E4                     XOR         AH,AH 
18EA    50                        PUSH        AX 
18EB    8D 5D 14                  LEA         BX,0x14[DI] 
18EE    9A 00 00 00 00            CALL        ImageDecoder far * far ImageDecoder::Get() 
18F3    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
18F6    9A 00 00 00 00            CALL        void far ImageDecoder::Begin( Image far *, bool ) 
18FB    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
18FF    74 04                     JE          L$283 
1901    B0 02                     MOV         AL,0x02 
1903    EB 16                     JMP         L$285 
1905                          L$283:
1905    B0 04                     MOV         AL,0x04 
1907    EB 12                     JMP         L$285 
1909                          L$284:
1909    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
190C    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
190F    89 F0                     MOV         AX,SI 
1911    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1914    0E                        PUSH        CS 
1915    E8 00 00                  CALL        void far ImageNode::ImageLoadError( Node far * ) 
1918    E9 27 EA                  JMP         L$63 
191B                          L$285:
191B    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
191E    88 45 32                  MOV         byte ptr 0x32[DI],AL 
1921    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
1924    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
1929                          L$286:
1929    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
192D    24 01                     AND         AL,0x01 
192F    75 5B                     JNE         L$290 
1931    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1934    80 7D 32 02               CMP         byte ptr 0x32[DI],0x02 
1938    75 52                     JNE         L$290 
193A    FF 76 0E                  PUSH        word ptr 0xe[BP] 
193D    FF 76 0C                  PUSH        word ptr 0xc[BP] 
1940    FF 76 0A                  PUSH        word ptr 0xa[BP] 
1943    8D 5D 14                  LEA         BX,0x14[DI] 
1946    8C D9                     MOV         CX,DS 
1948    89 F0                     MOV         AX,SI 
194A    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
194D    0E                        PUSH        CS 
194E    E8 00 00                  CALL        char unsigned far ImageNode::ScanJpegDimensions( Image far *, char unsigned far *, int unsigned ) 
1951    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
1954    3C 01                     CMP         AL,0x01 
1956    75 11                     JNE         L$287 
1958    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
195B    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
195E    89 F0                     MOV         AX,SI 
1960    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1963    0E                        PUSH        CS 
1964    E8 00 00                  CALL        void far ImageNode::FinishImageLoadSuccess( Node far * ) 
1967    EB 13                     JMP         L$288 
1969                          L$287:
1969    3C 02                     CMP         AL,0x02 
196B    75 0F                     JNE         L$288 
196D    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1970    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1973    89 F0                     MOV         AX,SI 
1975    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1978    0E                        PUSH        CS 
1979    E8 00 00                  CALL        void far ImageNode::ImageLoadError( Node far * ) 
197C                          L$288:
197C    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
1980    75 05                     JNE         L$289 
1982    B0 01                     MOV         AL,0x01 
1984    E9 BD E9                  JMP         L$64 
1987                          L$289:
1987    30 C0                     XOR         AL,AL 
1989    E9 B8 E9                  JMP         L$64 
198C                          L$290:
198C    9A 00 00 00 00            CALL        ImageDecoder far * far ImageDecoder::Get() 
1991    89 46 EA                  MOV         word ptr -0x16[BP],AX 
1994    89 56 EE                  MOV         word ptr -0x12[BP],DX 
1997    85 D2                     TEST        DX,DX 
1999    75 15                     JNE         L$291 
199B    85 C0                     TEST        AX,AX 
199D    75 11                     JNE         L$291 
199F    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
19A2    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
19A5    89 F0                     MOV         AX,SI 
19A7    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
19AA    0E                        PUSH        CS 
19AB    E8 00 00                  CALL        void far ImageNode::ImageLoadError( Node far * ) 
19AE    EB D7                     JMP         L$289 
19B0                          L$291:
19B0    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
19B3    80 7D 32 04               CMP         byte ptr 0x32[DI],0x04 
19B7    75 5D                     JNE         L$293 
19B9    36 8B 1E 00 00            MOV         BX,word ptr SS:App far * far App::app 
19BE    36 8B 0E 02 00            MOV         CX,word ptr SS:App far * far App::app+0x2 
19C3    89 4E F2                  MOV         word ptr -0xe[BP],CX 
19C6    81 C3 F8 21               ADD         BX,0x21f8 
19CA    89 D8                     MOV         AX,BX 
19CC    89 CA                     MOV         DX,CX 
19CE    9A 00 00 00 00            CALL        bool far LoadTask::IsDownloadComplete() 
19D3    84 C0                     TEST        AL,AL 
19D5    75 16                     JNE         L$292 
19D7    8E D9                     MOV         DS,CX 
19D9    80 BF 00 02 00            CMP         byte ptr 0x200[BX],0x00 
19DE    75 36                     JNE         L$293 
19E0    89 D8                     MOV         AX,BX 
19E2    89 CA                     MOV         DX,CX 
19E4    9A 00 00 00 00            CALL        bool far LoadTask::HasContent() 
19E9    84 C0                     TEST        AL,AL 
19EB    75 29                     JNE         L$293 
19ED                          L$292:
19ED    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
19F0    89 F8                     MOV         AX,DI 
19F2    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
19F5    E8 00 00                  CALL        bool far IsJpegLoad( ImageNode::Data far *, LoadTask far & ) 
19F8    84 C0                     TEST        AL,AL 
19FA    74 1A                     JE          L$293 
19FC    31 C0                     XOR         AX,AX 
19FE    50                        PUSH        AX 
19FF    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
1A03    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
1A08    05 22 1D                  ADD         AX,0x1d22 
1A0B    BB A0 00                  MOV         BX,offset L$320 
1A0E    B9 00 00                  MOV         CX,ImgNode_DATA2 
1A11    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
1A16                          L$293:
1A16    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
1A19    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
1A1C    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1A1F    FF 76 0E                  PUSH        word ptr 0xe[BP] 
1A22    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1A25    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
1A28    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
1A2B    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
1A2E    FF 1D                     CALL        dword ptr [DI] 
1A30    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
1A33    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
1A36    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
1A39    3C 02                     CMP         AL,0x02 
1A3B    75 11                     JNE         L$294 
1A3D    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1A40    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1A43    89 F0                     MOV         AX,SI 
1A45    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1A48    0E                        PUSH        CS 
1A49    E8 00 00                  CALL        void far ImageNode::FinishImageLoadSuccess( Node far * ) 
1A4C    EB 61                     JMP         L$297 
1A4E                          L$294:
1A4E    3C 04                     CMP         AL,0x04 
1A50    75 1C                     JNE         L$295 
1A52    31 C0                     XOR         AX,AX 
1A54    50                        PUSH        AX 
1A55    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
1A59    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
1A5E    05 22 1D                  ADD         AX,0x1d22 
1A61    BB C2 00                  MOV         BX,offset L$321 
1A64    B9 00 00                  MOV         CX,ImgNode_DATA2 
1A67    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
1A6C    EB 32                     JMP         L$296 
1A6E                          L$295:
1A6E    3C 01                     CMP         AL,0x01 
1A70    75 2E                     JNE         L$296 
1A72    8B 7F 02                  MOV         DI,word ptr 0x2[BX] 
1A75    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
1A78    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
1A7B    39 C7                     CMP         DI,AX 
1A7D    7E 30                     JLE         L$297 
1A7F    57                        PUSH        DI 
1A80    50                        PUSH        AX 
1A81    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
1A85    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
1A8A    05 E0 02                  ADD         AX,0x02e0 
1A8D    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1A90    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1A93    9A 00 00 00 00            CALL        void far PageRenderer::MarkNodeDirty( Node far *, int, int ) 
1A98    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
1A9B    89 7C 04                  MOV         word ptr 0x4[SI],DI 
1A9E    EB 0F                     JMP         L$297 
1AA0                          L$296:
1AA0    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1AA3    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1AA6    89 F0                     MOV         AX,SI 
1AA8    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1AAB    0E                        PUSH        CS 
1AAC    E8 00 00                  CALL        void far ImageNode::ImageLoadError( Node far * ) 
1AAF                          L$297:
1AAF    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
1AB2    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
1AB5    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
1AB8    3C 01                     CMP         AL,0x01 
1ABA    74 03                     JE          L$298 
1ABC    E9 83 E8                  JMP         L$63 
1ABF                          L$298:
1ABF    E9 82 E8                  JMP         L$64 

Routine Size: 704 bytes,    Routine Base: ImgNode_TEXT + 1802

No disassembly errors

List of external references

SYMBOL
-------
__I4D			0CF5 
__I4M			0CDA 
App far * far App::app	0440 0539 053E 0582 05A3 05A8 0694 0699 06C4 0AD5 0B49 0DFF 0E51 0E56 0E6B 0E70 183A 183F 18B2 18B7 19BC 19C1 1A01 1A06 1A57 1A5C 1A83 1A88 
AppConfig far App::config
			0579 0DA7 184E 1877 192B 
bool far CanReuseImageState( ImageNode::Data far * )
			04B1 
bool far ImageNode::Data::IsBrokenImageWithoutDimensions()
			0901 
bool far IsJpegLoad( ImageNode::Data far *, LoadTask far & )
			0369 188F 19F6 
bool far IsJpegSource( char const far * )
			012E 0C0D 0DD8 
bool far IsJpegStartOfFrameMarker( char unsigned )
			025B 
bool far LoadTask::HasContent()
			0E5C 19E5 
bool far LoadTask::IsDownloadComplete()
			19CF 
bool far Node::IsChildOf( Node far * )
			0B68 
bool far TryReuseImageContent( Node far * )
			0DE4 
char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]
			100C 11D6 13B3 1696 
char unsigned far ImageNode::ScanJpegDimensions( Image far *, char unsigned far *, int unsigned )
			194F 
char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]
			0E8A 0E92 
DataPack far Assets	08DC 08E0 08E7 08EB 0BBB 1776 1783 
ElementStyle const far & far Node::GetStyle()
			0AFC 
Font far * far Node::GetStyleFont()
			0ACA 
GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result
			0E98 0ED4 0EDE 0EFB 0F23 0F38 0F62 0F71 0F8E 0FB5 0FEF 108D 109C 10A6 10C3 10EB 1100 112A 1139 1156 117D 11B7 1246 1253 126C 1278 1285 12A5 12CA 12DF 1309 1318 1335 135C 1396 1510 1552 1561 156B 1588 15AD 15C2 15EA 15F9 1616 163D 1677 16F7 
ImageDecoder far * far CreateDecoderForImageLoad( ImageNode::Data far *, LoadTask far & )
			18D5 
ImageDecoder far * far ImageDecoder::Create( ImageDecoder::DecoderType )
			0373 
ImageDecoder far * far ImageDecoder::CreateFromExtension( char const far * )
			03F8 
ImageDecoder far * far ImageDecoder::Get()
			0724 18EF 198D 
ImageNode::Data far * far Allocator::Alloc<ImageNode::Data far >()
			0BD9 
int far Layout::CalculateHeight( ExplicitDimension )
			0C76 
int far Layout::CalculateWidth( ExplicitDimension )
			0C4F 
LinearAllocator far MemoryManager::pageAllocator
			179F 
memmove_		1067 1231 140E 16F0 
Node far * far Node::GetNextInTree()
			0452 05C7 
NodeHandler far * far Node::nodeHandlers[]
			17DA 
strchr_			0EBE 1258 141D 1434 1455 14F1 
strcmp_			04A3 0616 
strcpy_			0ED9 0F13 0FAA 0FD2 1092 10A1 10DB 1172 119A 124B 1280 12BD 1351 1379 1557 1566 15A0 1632 165A 
strlen_			002D 1056 1220 1271 13FD 14AE 16DF 
strnicmp_		007C 009A 011D 03B2 03CA 
strrchr_		1492 
strstr_			0EA7 0F00 0F28 0F3D 0FBA 0FE2 1079 10C8 10F0 1105 1182 11AA 12AA 12CF 12E4 1361 1389 1473 14DE 158D 15B2 15C7 1642 166A 
TextElement::Data far * far TextElement::Construct( Allocator far &, char const far * )
			17A4 
void (far * const far __vftbl[])()
			0159 015E 
void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType )
			18C3 1A12 1A68 
void far ImageDecoder::Begin( Image far *, bool )
			18F7 
void far ImageDecoder::CalculateImageDimensions( Image far *, int, int )
			02F9 
void far ImageNode::FinishImageLoadSuccess( Node far * )
			186D 1965 1A4A 
void far ImageNode::ImageLoadError( Node far * )
			0E25 172B 1916 197A 19AC 1AAD 
void far ImageNode::ResetJpegDimensionScanner()
			189C 
void far Layout::BreakNewLine()
			0D36 
void far Layout::ProgressCursor( Node far *, int, int )
			0D72 
void far Layout::RecalculateLayout()
			058F 
void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			1706 
void far MemoryDebugLog( char const far *, ... )
			031E 
void far Node::InsertSibling( Node far * )
			17C0 
void far PageRenderer::MarkNodeDirty( Node far *, int, int )
			054A 05AE 06A5 1A94 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000001 bytes
0000                          char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]:

BSS Size: 1 bytes

Segment: ImgNode_DATA1 PARA USE16 00000000 bytes

File contains no line numbers.
Comdat: void far NodeHandler::ApplyStyle( Node far * ) SEGMENT ANY 'ImgNode_TEXT' 00000001 bytes
0000                          L$299:
0000                          void far NodeHandler::ApplyStyle( Node far * ):
0000    CB                        RETF        

Routine Size: 1 bytes,    Routine Base: W?ApplyStyle$:NodeHandler$f(pf$Node$$)v + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: bool far NodeHandler::HandleEvent( Node far *, Event const far & ) SEGMENT ANY 'ImgNode_TEXT' 00000009 bytes
0000                          L$300:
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
0000                          L$301:
0000                          bool far ImageNode::CanPick( Node far * ):
0000    B0 01                     MOV         AL,0x01 
0002    CB                        RETF        

Routine Size: 3 bytes,    Routine Base: W?CanPick$:ImageNode$f(pf$Node$$)q + 0000

No disassembly errors

List of external references

SYMBOL
-------

Segment: ImgNode_DATA2 BYTE USE16 000000D8 bytes
0000                          L$302:
0000    6A 70 67 00                                     jpg.
0004                          L$303:
0004    6A 70 65 67 00                                  jpeg.
0009                          L$304:
0009    69 6D 61 67 65 2F 6A 70 65 67 00                image/jpeg.
0014                          L$305:
0014    4A 50 45 47 20 64 69 6D 65 6E 73 69 6F 6E 73 20 JPEG dimensions 
0024    6F 6B 20 73 72 63 3D 25 75 78 25 75 20 6F 75 74 ok src=%ux%u out
0034    3D 25 75 78 25 75 20 6C 69 67 68 74 3D 31 00    =%ux%u light=1.
0043                          L$306:
0043    69 6D 61 67 65 2F 67 69 66 00                   image/gif.
004D                          L$307:
004D    69 6D 61 67 65 2F 70 6E 67 00                   image/png.
0057                          L$308:
0057    3A 2F 2F 00                                     ://.
005B                          L$309:
005B    2F 2E 2F 00                                     /./.
005F                          L$310:
005F    2F 2E 2E 2F 00                                  /../.
0064                          L$311:
0064    3A 2F 2F 00                                     ://.
0068                          L$312:
0068    2F 2E 2E 2F 00                                  /../.
006D                          L$313:
006D    2F 2E 2E 2F 00                                  /../.
0072                          L$314:
0072    2F 2F 00                                        //.
0075                          L$315:
0075    68 74 74 70 3A 00                               http:.
007B                          L$316:
007B    3A 2F 2F 00                                     ://.
007F                          L$317:
007F    3A 2F 2F 00                                     ://.
0083                          L$318:
0083    68 74 74 70 3A 2F 2F 00                         http://.
008B                          L$319:
008B    52 65 61 64 69 6E 67 20 4A 50 45 47 20 73 69 7A Reading JPEG siz
009B    65 2E 2E 2E 00                                  e....
00A0                          L$320:
00A0    4A 50 45 47 20 44 65 63 6F 64 65 20 28 50 72 65 JPEG Decode (Pre
00B0    73 73 20 45 53 43 20 74 6F 20 63 61 6E 63 65 6C ss ESC to cancel
00C0    29 00                                           ).
00C2                          L$321:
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
0012    75 04                     JNE         L$322 
0014    85 C0                     TEST        AX,AX 
0016    74 75                     JE          L$324 
0018                          L$322:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 38 00                  MOV         AX,0x0038 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    85 D2                     TEST        DX,DX 
0026    75 04                     JNE         L$323 
0028    85 C0                     TEST        AX,AX 
002A    74 65                     JE          L$325 
002C                          L$323:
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
008B    EB 04                     JMP         L$325 
008D                          L$324:
008D    31 C0                     XOR         AX,AX 
008F    31 D2                     XOR         DX,DX 
0091                          L$325:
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
0014    00 00 00 00                                     DD	L$299
0018    00 00 00 00                                     DD	Node far * far NodeHandler::Pick( Node far *, int, int )
001C    00 00 00 00                                     DD	L$301
0020    00 00 00 00                                     DD	L$300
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
0012    75 04                     JNE         L$326 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$327 
0018                          L$326:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$328 
0026                          L$327:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$328:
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
0012    75 04                     JNE         L$329 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$330 
0018                          L$329:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$331 
0026                          L$330:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$331:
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
			ImgNode_TEXT		00000BAC
bool far ImageNode::ParseContent( Node far *, char far *, int unsigned )
			ImgNode_TEXT		00001802
bool far ImageNode::ShouldLoadDimensionsWhenImagesDisabled( Node far * )
			ImgNode_TEXT		00000BDD
char unsigned far ImageNode::ScanJpegDimensions( Image far *, char unsigned far *, int unsigned )
			ImgNode_TEXT		00000199
far ImageNode::ImageNode()
			ImgNode_TEXT		00000139
ImageNode::Data far * far ImageNode::Construct( Allocator far & )
			ImgNode_TEXT		00000BD8
void far ImageNode::BeginLayoutContext( Layout far &, Node far * )
			ImgNode_TEXT		00000C1D
void far ImageNode::Draw( DrawContext far &, Node far * )
			ImgNode_TEXT		000006AB
void far ImageNode::FinishContent( Node far *, LoadTask far & )
			ImgNode_TEXT		00001717
void far ImageNode::FinishImageLoadSuccess( Node far * )
			ImgNode_TEXT		00000550
void far ImageNode::GenerateLayout( Layout far &, Node far * )
			ImgNode_TEXT		00000C8B
void far ImageNode::ImageLoadError( Node far * )
			ImgNode_TEXT		00001747
void far ImageNode::LoadContent( Node far *, LoadTask far & )
			ImgNode_TEXT		00000D79
void far ImageNode::ResetJpegDimensionScanner()
			ImgNode_TEXT		00000162
