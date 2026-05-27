Module: F:\DOS\MICROWEB\dev\src\Nodes\ImgNode.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: ImgNode_TEXT BYTE USE16 00001A97 bytes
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
0187    46 02                                           DW	offset L$45
0189    7C 02                                           DW	offset L$49
018B    90 02                                           DW	offset L$51
018D    A3 02                                           DW	offset L$53
018F    B4 02                                           DW	offset L$54
0191    C3 02                                           DW	offset L$55
0193    D4 02                                           DW	offset L$56
0195    02 03                                           DW	offset L$59
0197    12 03                                           DW	offset L$61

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
01BE    E9 45 01                  JMP         L$60 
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
01E5    E9 2E 01                  JMP         L$62 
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
01FA    E9 15 01                  JMP         L$61 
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
0228    E9 DB 00                  JMP         L$60 
022B                          L$44:
022B    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
022E    01 D3                     ADD         BX,DX 
0230    8A 07                     MOV         AL,byte ptr [BX] 
0232    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0235    8A 5C 06                  MOV         BL,byte ptr 0x6[SI] 
0238    80 FB 0D                  CMP         BL,0x0d 
023B    77 EB                     JA          L$43 
023D    30 FF                     XOR         BH,BH 
023F    D1 E3                     SHL         BX,0x01 
0241    2E FF A7 7D 01            JMP         word ptr CS:L$26[BX] 
0246                          L$45:
0246    30 E4                     XOR         AH,AH 
0248    09 44 08                  OR          word ptr 0x8[SI],AX 
024B    83 7C 08 02               CMP         word ptr 0x8[SI],0x0002 
024F    72 A5                     JB          L$38 
0251    83 6C 08 02               SUB         word ptr 0x8[SI],0x0002 
0255    8A 44 07                  MOV         AL,byte ptr 0x7[SI] 
0258    E8 00 00                  CALL        bool far IsJpegStartOfFrameMarker( char unsigned ) 
025B    84 C0                     TEST        AL,AL 
025D    74 0A                     JE          L$46 
025F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0262    C6 44 06 07               MOV         byte ptr 0x6[SI],0x07 
0266    E9 76 FF                  JMP         L$34 
0269                          L$46:
0269    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
026C    83 7C 08 00               CMP         word ptr 0x8[SI],0x0000 
0270    75 03                     JNE         L$48 
0272                          L$47:
0272    E9 66 FF                  JMP         L$33 
0275                          L$48:
0275    C6 44 06 06               MOV         byte ptr 0x6[SI],0x06 
0279    E9 63 FF                  JMP         L$34 
027C                          L$49:
027C    83 7C 08 00               CMP         word ptr 0x8[SI],0x0000 
0280    76 03                     JBE         L$50 
0282    FF 4C 08                  DEC         word ptr 0x8[SI] 
0285                          L$50:
0285    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0288    83 7C 08 00               CMP         word ptr 0x8[SI],0x0000 
028C    75 9A                     JNE         L$43 
028E    EB E2                     JMP         L$47 
0290                          L$51:
0290    83 7C 08 05               CMP         word ptr 0x8[SI],0x0005 
0294    73 03                     JAE         L$52 
0296    E9 5D FF                  JMP         L$38 
0299                          L$52:
0299    FF 4C 08                  DEC         word ptr 0x8[SI] 
029C    C6 44 06 08               MOV         byte ptr 0x6[SI],0x08 
02A0    E9 3C FF                  JMP         L$34 
02A3                          L$53:
02A3    88 44 0D                  MOV         byte ptr 0xd[SI],AL 
02A6    C6 44 0C 00               MOV         byte ptr 0xc[SI],0x00 
02AA    FF 4C 08                  DEC         word ptr 0x8[SI] 
02AD    C6 44 06 09               MOV         byte ptr 0x6[SI],0x09 
02B1    E9 2B FF                  JMP         L$34 
02B4                          L$54:
02B4    30 E4                     XOR         AH,AH 
02B6    09 44 0C                  OR          word ptr 0xc[SI],AX 
02B9    FF 4C 08                  DEC         word ptr 0x8[SI] 
02BC    C6 44 06 0A               MOV         byte ptr 0x6[SI],0x0a 
02C0    E9 1C FF                  JMP         L$34 
02C3                          L$55:
02C3    88 44 0B                  MOV         byte ptr 0xb[SI],AL 
02C6    C6 44 0A 00               MOV         byte ptr 0xa[SI],0x00 
02CA    FF 4C 08                  DEC         word ptr 0x8[SI] 
02CD    C6 44 06 0B               MOV         byte ptr 0x6[SI],0x0b 
02D1    E9 0B FF                  JMP         L$34 
02D4                          L$56:
02D4    30 E4                     XOR         AH,AH 
02D6    09 44 0A                  OR          word ptr 0xa[SI],AX 
02D9    FF 4C 08                  DEC         word ptr 0x8[SI] 
02DC    83 7C 0A 00               CMP         word ptr 0xa[SI],0x0000 
02E0    75 03                     JNE         L$58 
02E2                          L$57:
02E2    E9 0E FF                  JMP         L$37 
02E5                          L$58:
02E5    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
02E8    85 C0                     TEST        AX,AX 
02EA    74 F6                     JE          L$57 
02EC    89 C1                     MOV         CX,AX 
02EE    8B 5C 0A                  MOV         BX,word ptr 0xa[SI] 
02F1    89 F8                     MOV         AX,DI 
02F3    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
02F6    9A 00 00 00 00            CALL        void far ImageDecoder::CalculateImageDimensions( Image far *, int, int ) 
02FB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
02FE    C6 44 06 0C               MOV         byte ptr 0x6[SI],0x0c 
0302                          L$59:
0302    B0 01                     MOV         AL,0x01 
0304    EB 1B                     JMP         L$64 
0306                          L$60:
0306    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0309    80 7C 06 0D               CMP         byte ptr 0x6[SI],0x0d 
030D    74 03                     JE          L$61 
030F    E9 CD FE                  JMP         L$34 
0312                          L$61:
0312    B0 02                     MOV         AL,0x02 
0314    EB 0B                     JMP         L$64 
0316                          L$62:
0316    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0319    80 7C 06 0C               CMP         byte ptr 0x6[SI],0x0c 
031D    74 E3                     JE          L$59 
031F                          L$63:
031F    30 C0                     XOR         AL,AL 
0321                          L$64:
0321    89 EC                     MOV         SP,BP 
0323    5D                        POP         BP 
0324    5F                        POP         DI 
0325    5E                        POP         SI 
0326    CA 06 00                  RETF        0x0006 
0329                          ImageDecoder far * far CreateDecoderForImageLoad( ImageNode::Data far *, LoadTask far & ):
0329    56                        PUSH        SI 
032A    57                        PUSH        DI 
032B    55                        PUSH        BP 
032C    89 E5                     MOV         BP,SP 
032E    83 EC 0A                  SUB         SP,0x000a 
0331    89 C7                     MOV         DI,AX 
0333    89 56 F6                  MOV         word ptr -0xa[BP],DX 
0336    89 DE                     MOV         SI,BX 
0338    89 4E FE                  MOV         word ptr -0x2[BP],CX 
033B    31 C0                     XOR         AX,AX 
033D    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0340    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0343    89 F8                     MOV         AX,DI 
0345    E8 00 00                  CALL        bool far IsJpegLoad( ImageNode::Data far *, LoadTask far & ) 
0348    84 C0                     TEST        AL,AL 
034A    74 1E                     JE          L$67 
034C    B1 03                     MOV         CL,0x03 
034E    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0352    D2 E8                     SHR         AL,CL 
0354    24 01                     AND         AL,0x01 
0356    75 07                     JNE         L$65 
0358    30 E4                     XOR         AH,AH 
035A    31 D2                     XOR         DX,DX 
035C    E9 9F 00                  JMP         L$74 
035F                          L$65:
035F    B8 02 00                  MOV         AX,0x0002 
0362                          L$66:
0362    9A 00 00 00 00            CALL        ImageDecoder far * far ImageDecoder::Create( ImageDecoder::DecoderType ) 
0367    E9 94 00                  JMP         L$74 
036A                          L$67:
036A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
036D    80 BC 00 02 01            CMP         byte ptr 0x200[SI],0x01 
0372    75 59                     JNE         L$70 
0374    8B 94 02 02               MOV         DX,word ptr 0x202[SI] 
0378    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
037C    85 C0                     TEST        AX,AX 
037E    75 04                     JNE         L$68 
0380    85 D2                     TEST        DX,DX 
0382    74 49                     JE          L$70 
0384                          L$68:
0384    89 D0                     MOV         AX,DX 
0386    8B B4 04 02               MOV         SI,word ptr 0x204[SI] 
038A    05 5F 06                  ADD         AX,0x065f 
038D    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0390    85 F6                     TEST        SI,SI 
0392    75 04                     JNE         L$69 
0394    85 C0                     TEST        AX,AX 
0396    74 35                     JE          L$70 
0398                          L$69:
0398    B8 09 00                  MOV         AX,0x0009 
039B    50                        PUSH        AX 
039C    BB 43 00                  MOV         BX,offset L$307 
039F    B9 00 00                  MOV         CX,ImgNode_DATA2 
03A2    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
03A5    89 F2                     MOV         DX,SI 
03A7    9A 00 00 00 00            CALL        strnicmp_ 
03AC    85 C0                     TEST        AX,AX 
03AE    74 B2                     JE          L$66 
03B0    B8 09 00                  MOV         AX,0x0009 
03B3    50                        PUSH        AX 
03B4    BB 4D 00                  MOV         BX,offset L$308 
03B7    B9 00 00                  MOV         CX,ImgNode_DATA2 
03BA    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
03BD    89 F2                     MOV         DX,SI 
03BF    9A 00 00 00 00            CALL        strnicmp_ 
03C4    85 C0                     TEST        AX,AX 
03C6    75 05                     JNE         L$70 
03C8    B8 01 00                  MOV         AX,0x0001 
03CB    EB 95                     JMP         L$66 
03CD                          L$70:
03CD    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
03D0    85 C0                     TEST        AX,AX 
03D2    75 04                     JNE         L$71 
03D4    85 FF                     TEST        DI,DI 
03D6    74 20                     JE          L$73 
03D8                          L$71:
03D8    8E D8                     MOV         DS,AX 
03DA    8B 55 2A                  MOV         DX,word ptr 0x2a[DI] 
03DD    8B 45 2C                  MOV         AX,word ptr 0x2c[DI] 
03E0    85 C0                     TEST        AX,AX 
03E2    75 04                     JNE         L$72 
03E4    85 D2                     TEST        DX,DX 
03E6    74 10                     JE          L$73 
03E8                          L$72:
03E8    89 D0                     MOV         AX,DX 
03EA    8B 55 2C                  MOV         DX,word ptr 0x2c[DI] 
03ED    9A 00 00 00 00            CALL        ImageDecoder far * far ImageDecoder::CreateFromExtension( char const far * ) 
03F2    89 46 FA                  MOV         word ptr -0x6[BP],AX 
03F5    89 56 FC                  MOV         word ptr -0x4[BP],DX 
03F8                          L$73:
03F8    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
03FB    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
03FE                          L$74:
03FE    89 EC                     MOV         SP,BP 
0400    5D                        POP         BP 
0401    5F                        POP         DI 
0402    5E                        POP         SI 
0403    C3                        RET         
0404                          bool far TryReuseImageContent( Node far * ):
0404    53                        PUSH        BX 
0405    51                        PUSH        CX 
0406    56                        PUSH        SI 
0407    57                        PUSH        DI 
0408    55                        PUSH        BP 
0409    89 E5                     MOV         BP,SP 
040B    83 EC 0A                  SUB         SP,0x000a 
040E    50                        PUSH        AX 
040F    52                        PUSH        DX 
0410    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0413    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0416    85 D2                     TEST        DX,DX 
0418    75 07                     JNE         L$76 
041A    85 C0                     TEST        AX,AX 
041C    75 03                     JNE         L$76 
041E                          L$75:
041E    E9 97 FC                  JMP         L$15 
0421                          L$76:
0421    8E DA                     MOV         DS,DX 
0423    89 C6                     MOV         SI,AX 
0425    8B 54 2A                  MOV         DX,word ptr 0x2a[SI] 
0428    8B 44 2C                  MOV         AX,word ptr 0x2c[SI] 
042B    85 C0                     TEST        AX,AX 
042D    75 04                     JNE         L$77 
042F    85 D2                     TEST        DX,DX 
0431    74 EB                     JE          L$75 
0433                          L$77:
0433    36 C5 36 00 00            LDS         SI,dword ptr SS:App far * far App::app 
0438    8B 84 5A 02               MOV         AX,word ptr 0x25a[SI] 
043C    8B 94 5C 02               MOV         DX,word ptr 0x25c[SI] 
0440    EB 0A                     JMP         L$79 
0442                          L$78:
0442    89 F0                     MOV         AX,SI 
0444    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
0447    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
044C                          L$79:
044C    89 C6                     MOV         SI,AX 
044E    89 56 F6                  MOV         word ptr -0xa[BP],DX 
0451    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0454    85 C0                     TEST        AX,AX 
0456    75 04                     JNE         L$80 
0458    85 F6                     TEST        SI,SI 
045A    74 C2                     JE          L$75 
045C                          L$80:
045C    3B 46 F2                  CMP         AX,word ptr -0xe[BP] 
045F    75 05                     JNE         L$81 
0461    3B 76 F4                  CMP         SI,word ptr -0xc[BP] 
0464    74 DC                     JE          L$78 
0466                          L$81:
0466    8E D8                     MOV         DS,AX 
0468    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
046B    24 7F                     AND         AL,0x7f 
046D    34 C0                     XOR         AL,0xc0 
046F    04 40                     ADD         AL,0x40 
0471    3C 03                     CMP         AL,0x03 
0473    75 CD                     JNE         L$78 
0475    89 76 F8                  MOV         word ptr -0x8[BP],SI 
0478    8C 5E FA                  MOV         word ptr -0x6[BP],DS 
047B    8B 54 2A                  MOV         DX,word ptr 0x2a[SI] 
047E    8B 44 2C                  MOV         AX,word ptr 0x2c[SI] 
0481    85 C0                     TEST        AX,AX 
0483    75 04                     JNE         L$82 
0485    85 D2                     TEST        DX,DX 
0487    74 B9                     JE          L$78 
0489                          L$82:
0489    89 D3                     MOV         BX,DX 
048B    89 C1                     MOV         CX,AX 
048D    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
0490    8B 45 2A                  MOV         AX,word ptr 0x2a[DI] 
0493    8B 7D 2C                  MOV         DI,word ptr 0x2c[DI] 
0496    89 FA                     MOV         DX,DI 
0498    9A 00 00 00 00            CALL        strcmp_ 
049D    85 C0                     TEST        AX,AX 
049F    75 A1                     JNE         L$78 
04A1    89 F0                     MOV         AX,SI 
04A3    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
04A6    E8 00 00                  CALL        bool far CanReuseImageState( ImageNode::Data far * ) 
04A9    84 C0                     TEST        AL,AL 
04AB    74 95                     JE          L$78 
04AD    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
04B0    83 7D 14 00               CMP         word ptr 0x14[DI],0x0000 
04B4    76 12                     JBE         L$84 
04B6    83 7D 16 00               CMP         word ptr 0x16[DI],0x0000 
04BA    76 0C                     JBE         L$84 
04BC    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
04BF    80 7C 32 05               CMP         byte ptr 0x32[SI],0x05 
04C3    74 03                     JE          L$84 
04C5                          L$83:
04C5    E9 7A FF                  JMP         L$78 
04C8                          L$84:
04C8    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
04CB    83 7D 14 00               CMP         word ptr 0x14[DI],0x0000 
04CF    76 31                     JBE         L$85 
04D1    83 7D 16 00               CMP         word ptr 0x16[DI],0x0000 
04D5    76 2B                     JBE         L$85 
04D7    C5 7E F8                  LDS         DI,dword ptr -0x8[BP] 
04DA    83 7D 14 00               CMP         word ptr 0x14[DI],0x0000 
04DE    76 22                     JBE         L$85 
04E0    83 7D 16 00               CMP         word ptr 0x16[DI],0x0000 
04E4    76 1C                     JBE         L$85 
04E6    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
04E9    8B 45 14                  MOV         AX,word ptr 0x14[DI] 
04EC    C5 7E F8                  LDS         DI,dword ptr -0x8[BP] 
04EF    3B 45 14                  CMP         AX,word ptr 0x14[DI] 
04F2    75 D1                     JNE         L$83 
04F4    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
04F7    8B 45 16                  MOV         AX,word ptr 0x16[DI] 
04FA    C5 7E F8                  LDS         DI,dword ptr -0x8[BP] 
04FD    3B 45 16                  CMP         AX,word ptr 0x16[DI] 
0500    75 C3                     JNE         L$83 
0502                          L$85:
0502    B9 0B 00                  MOV         CX,0x000b 
0505    C4 7E FC                  LES         DI,dword ptr -0x4[BP] 
0508    8D 7D 14                  LEA         DI,0x14[DI] 
050B    C5 76 F8                  LDS         SI,dword ptr -0x8[BP] 
050E    8D 74 14                  LEA         SI,0x14[SI] 
0511    F3 A5                     REP MOVSW   
0513    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
0516    8A 44 32                  MOV         AL,byte ptr 0x32[SI] 
0519    06                        PUSH        ES 
051A    1F                        POP         DS 
051B    8B 76 FC                  MOV         SI,word ptr -0x4[BP] 
051E    88 44 32                  MOV         byte ptr 0x32[SI],AL 
0521    3C 05                     CMP         AL,0x05 
0523    74 03                     JE          L$87 
0525                          L$86:
0525    E9 7A FB                  JMP         L$11 
0528                          L$87:
0528    B8 FF FF                  MOV         AX,0xffff 
052B    50                        PUSH        AX 
052C    50                        PUSH        AX 
052D    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
0531    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
0536    05 E0 02                  ADD         AX,0x02e0 
0539    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
053C    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
053F    9A 00 00 00 00            CALL        void far PageRenderer::MarkNodeDirty( Node far *, int, int ) 
0544    EB DF                     JMP         L$86 

Routine Size: 941 bytes,    Routine Base: ImgNode_TEXT + 0199

0546                          void far ImageNode::FinishImageLoadSuccess( Node far * ):
0546    56                        PUSH        SI 
0547    57                        PUSH        DI 
0548    55                        PUSH        BP 
0549    89 E5                     MOV         BP,SP 
054B    83 EC 10                  SUB         SP,0x0010 
054E    89 C6                     MOV         SI,AX 
0550    8E DA                     MOV         DS,DX 
0552    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0555    89 4E FA                  MOV         word ptr -0x6[BP],CX 
0558    89 5E F4                  MOV         word ptr -0xc[BP],BX 
055B    8E C1                     MOV         ES,CX 
055D    89 4E F6                  MOV         word ptr -0xa[BP],CX 
0560    26 80 7F 32 02            CMP         byte ptr ES:0x32[BX],0x02 
0565    75 24                     JNE         L$88 
0567    8E D9                     MOV         DS,CX 
0569    C6 47 32 03               MOV         byte ptr 0x32[BX],0x03 
056D    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0571    24 01                     AND         AL,0x01 
0573    75 33                     JNE         L$89 
0575    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
057A    80 7F 40 00               CMP         byte ptr 0x40[BX],0x00 
057E    74 28                     JE          L$89 
0580    89 D8                     MOV         AX,BX 
0582    8C DA                     MOV         DX,DS 
0584    9A 00 00 00 00            CALL        void far Layout::RecalculateLayout() 
0589    EB 1D                     JMP         L$89 
058B                          L$88:
058B    26 C6 47 32 05            MOV         byte ptr ES:0x32[BX],0x05 
0590    26 FF 77 09               PUSH        word ptr ES:0x9[BX] 
0594    FF 74 04                  PUSH        word ptr 0x4[SI] 
0597    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
059B    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
05A0    05 E0 02                  ADD         AX,0x02e0 
05A3    9A 00 00 00 00            CALL        void far PageRenderer::MarkNodeDirty( Node far *, int, int ) 
05A8                          L$89:
05A8    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
05AB    89 5E FC                  MOV         word ptr -0x4[BP],BX 
05AE    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
05B1    89 46 FE                  MOV         word ptr -0x2[BP],AX 
05B4    EB 11                     JMP         L$91 
05B6                          L$90:
05B6    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
05B9    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
05BC    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
05C1    89 46 FC                  MOV         word ptr -0x4[BP],AX 
05C4    89 56 FE                  MOV         word ptr -0x2[BP],DX 
05C7                          L$91:
05C7    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
05CB    75 09                     JNE         L$92 
05CD    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
05D1    75 03                     JNE         L$92 
05D3    E9 FB 11                  JMP         L$276 
05D6                          L$92:
05D6    C5 5E FC                  LDS         BX,dword ptr -0x4[BP] 
05D9    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
05DC    24 7F                     AND         AL,0x7f 
05DE    34 C0                     XOR         AL,0xc0 
05E0    04 40                     ADD         AL,0x40 
05E2    3C 03                     CMP         AL,0x03 
05E4    75 D0                     JNE         L$90 
05E6    89 5E F2                  MOV         word ptr -0xe[BP],BX 
05E9    8C 5E F0                  MOV         word ptr -0x10[BP],DS 
05EC    8B 57 2A                  MOV         DX,word ptr 0x2a[BX] 
05EF    8B 47 2C                  MOV         AX,word ptr 0x2c[BX] 
05F2    85 C0                     TEST        AX,AX 
05F4    75 04                     JNE         L$93 
05F6    85 D2                     TEST        DX,DX 
05F8    74 BC                     JE          L$90 
05FA                          L$93:
05FA    89 D3                     MOV         BX,DX 
05FC    8B 76 FC                  MOV         SI,word ptr -0x4[BP] 
05FF    8B 4C 2C                  MOV         CX,word ptr 0x2c[SI] 
0602    C5 76 F4                  LDS         SI,dword ptr -0xc[BP] 
0605    8B 44 2A                  MOV         AX,word ptr 0x2a[SI] 
0608    8B 54 2C                  MOV         DX,word ptr 0x2c[SI] 
060B    9A 00 00 00 00            CALL        strcmp_ 
0610    85 C0                     TEST        AX,AX 
0612    75 A2                     JNE         L$90 
0614    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0617    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
061A    75 08                     JNE         L$94 
061C    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
061F    3B 5E F8                  CMP         BX,word ptr -0x8[BP] 
0622    74 92                     JE          L$90 
0624                          L$94:
0624    8E D8                     MOV         DS,AX 
0626    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0629    83 7F 14 00               CMP         word ptr 0x14[BX],0x0000 
062D    76 2C                     JBE         L$97 
062F    83 7F 16 00               CMP         word ptr 0x16[BX],0x0000 
0633    76 26                     JBE         L$97 
0635    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0638    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
063B    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
063E    89 F3                     MOV         BX,SI 
0640    3B 47 14                  CMP         AX,word ptr 0x14[BX] 
0643    74 03                     JE          L$96 
0645                          L$95:
0645    E9 6E FF                  JMP         L$90 
0648                          L$96:
0648    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
064B    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
064E    8B 47 16                  MOV         AX,word ptr 0x16[BX] 
0651    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0654    89 F3                     MOV         BX,SI 
0656    3B 47 16                  CMP         AX,word ptr 0x16[BX] 
0659    75 EA                     JNE         L$95 
065B                          L$97:
065B    B9 0B 00                  MOV         CX,0x000b 
065E    8E 46 F0                  MOV         ES,word ptr -0x10[BP] 
0661    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
0664    8D 7F 14                  LEA         DI,0x14[BX] 
0667    C5 5E F4                  LDS         BX,dword ptr -0xc[BP] 
066A    8D 77 14                  LEA         SI,0x14[BX] 
066D    F3 A5                     REP MOVSW   
066F    8A 47 32                  MOV         AL,byte ptr 0x32[BX] 
0672    06                        PUSH        ES 
0673    1F                        POP         DS 
0674    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
0677    88 47 32                  MOV         byte ptr 0x32[BX],AL 
067A    C5 5E F4                  LDS         BX,dword ptr -0xc[BP] 
067D    80 7F 32 05               CMP         byte ptr 0x32[BX],0x05 
0681    75 C2                     JNE         L$95 
0683    B8 FF FF                  MOV         AX,0xffff 
0686    50                        PUSH        AX 
0687    50                        PUSH        AX 
0688    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
068C    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
0691    05 E0 02                  ADD         AX,0x02e0 
0694    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0697    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
069A    9A 00 00 00 00            CALL        void far PageRenderer::MarkNodeDirty( Node far *, int, int ) 
069F    EB A4                     JMP         L$95 

Routine Size: 347 bytes,    Routine Base: ImgNode_TEXT + 0546

06A1                          void far ImageNode::Draw( DrawContext far &, Node far * ):
06A1    56                        PUSH        SI 
06A2    57                        PUSH        DI 
06A3    55                        PUSH        BP 
06A4    89 E5                     MOV         BP,SP 
06A6    83 EC 3C                  SUB         SP,0x003c 
06A9    53                        PUSH        BX 
06AA    51                        PUSH        CX 
06AB    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
06AE    89 5E F6                  MOV         word ptr -0xa[BP],BX 
06B1    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
06B4    89 46 F8                  MOV         word ptr -0x8[BP],AX 
06B7    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
06BC    8A 87 43 02               MOV         AL,byte ptr 0x243[BX] 
06C0    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
06C3    C6 46 FC 00               MOV         byte ptr -0x4[BP],0x00 
06C7    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
06CA    80 7F 32 05               CMP         byte ptr 0x32[BX],0x05 
06CE    75 3D                     JNE         L$98 
06D0    83 C3 1C                  ADD         BX,0x001c 
06D3    8A 07                     MOV         AL,byte ptr [BX] 
06D5    84 C0                     TEST        AL,AL 
06D7    76 34                     JBE         L$98 
06D9    3C 04                     CMP         AL,0x04 
06DB    77 30                     JA          L$98 
06DD    8E D9                     MOV         DS,CX 
06DF    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
06E2    C5 37                     LDS         SI,dword ptr [BX] 
06E4    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
06E7    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
06EA    89 46 E8                  MOV         word ptr -0x18[BP],AX 
06ED    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
06F0    26 FF 77 05               PUSH        word ptr ES:0x5[BX] 
06F4    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
06F8    8D 47 14                  LEA         AX,0x14[BX] 
06FB    06                        PUSH        ES 
06FC    50                        PUSH        AX 
06FD    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0700    89 F0                     MOV         AX,SI 
0702    8C DA                     MOV         DX,DS 
0704    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
0707    FF 5D 18                  CALL        dword ptr 0x18[DI] 
070A    E9 9D 01                  JMP         L$106 
070D                          L$98:
070D    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
0710    80 7F 32 04               CMP         byte ptr 0x32[BX],0x04 
0714    74 03                     JE          L$100 
0716                          L$99:
0716    E9 91 01                  JMP         L$106 
0719                          L$100:
0719    9A 00 00 00 00            CALL        ImageDecoder far * far ImageDecoder::Get() 
071E    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0721    89 56 F4                  MOV         word ptr -0xc[BP],DX 
0724    85 D2                     TEST        DX,DX 
0726    75 04                     JNE         L$101 
0728    85 C0                     TEST        AX,AX 
072A    74 EA                     JE          L$99 
072C                          L$101:
072C    8E DA                     MOV         DS,DX 
072E    89 C3                     MOV         BX,AX 
0730    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0733    85 C0                     TEST        AX,AX 
0735    7E DF                     JLE         L$99 
0737    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
073A    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
073D    C5 37                     LDS         SI,dword ptr [BX] 
073F    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
0742    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
0745    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0748    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
074B    88 46 EA                  MOV         byte ptr -0x16[BP],AL 
074E    C6 46 EB 00               MOV         byte ptr -0x15[BP],0x00 
0752    FF 76 EA                  PUSH        word ptr -0x16[BP] 
0755    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0758    26 FF 77 07               PUSH        word ptr ES:0x7[BX] 
075C    26 FF 77 05               PUSH        word ptr ES:0x5[BX] 
0760    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
0764    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0767    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
076A    89 F0                     MOV         AX,SI 
076C    8C DA                     MOV         DX,DS 
076E    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
0771    FF 5D 04                  CALL        dword ptr 0x4[DI] 
0774    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
0777    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
077A    C5 37                     LDS         SI,dword ptr [BX] 
077C    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
077F    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
0782    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0785    FF 76 EA                  PUSH        word ptr -0x16[BP] 
0788    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
078B    26 FF 77 07               PUSH        word ptr ES:0x7[BX] 
078F    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
0793    26 03 47 09               ADD         AX,word ptr ES:0x9[BX] 
0797    48                        DEC         AX 
0798    50                        PUSH        AX 
0799    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
079D    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
07A0    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
07A3    89 F0                     MOV         AX,SI 
07A5    8C DA                     MOV         DX,DS 
07A7    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
07AA    FF 5D 04                  CALL        dword ptr 0x4[DI] 
07AD    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
07B0    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
07B3    C5 37                     LDS         SI,dword ptr [BX] 
07B5    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
07B8    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
07BB    89 46 E8                  MOV         word ptr -0x18[BP],AX 
07BE    FF 76 EA                  PUSH        word ptr -0x16[BP] 
07C1    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
07C4    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
07C8    48                        DEC         AX 
07C9    48                        DEC         AX 
07CA    50                        PUSH        AX 
07CB    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
07CF    40                        INC         AX 
07D0    50                        PUSH        AX 
07D1    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
07D5    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
07D8    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
07DB    89 F0                     MOV         AX,SI 
07DD    8C DA                     MOV         DX,DS 
07DF    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
07E2    FF 5D 08                  CALL        dword ptr 0x8[DI] 
07E5    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
07E8    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
07EB    C5 37                     LDS         SI,dword ptr [BX] 
07ED    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
07F0    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
07F3    89 46 E8                  MOV         word ptr -0x18[BP],AX 
07F6    FF 76 EA                  PUSH        word ptr -0x16[BP] 
07F9    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
07FC    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
0800    48                        DEC         AX 
0801    48                        DEC         AX 
0802    50                        PUSH        AX 
0803    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
0807    40                        INC         AX 
0808    50                        PUSH        AX 
0809    26 8B 47 03               MOV         AX,word ptr ES:0x3[BX] 
080D    26 03 47 07               ADD         AX,word ptr ES:0x7[BX] 
0811    48                        DEC         AX 
0812    50                        PUSH        AX 
0813    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0816    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
0819    89 F0                     MOV         AX,SI 
081B    8C DA                     MOV         DX,DS 
081D    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
0820    FF 5D 08                  CALL        dword ptr 0x8[DI] 
0823    B9 08 00                  MOV         CX,0x0008 
0826    16                        PUSH        SS 
0827    07                        POP         ES 
0828    8D 7E D4                  LEA         DI,-0x2c[BP] 
082B    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
082E    8B 76 C2                  MOV         SI,word ptr -0x3e[BP] 
0831    F3 A5                     REP MOVSW   
0833    C5 5E F2                  LDS         BX,dword ptr -0xe[BP] 
0836    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0839    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
083C    8B 77 05                  MOV         SI,word ptr 0x5[BX] 
083F    01 C6                     ADD         SI,AX 
0841    8B 57 03                  MOV         DX,word ptr 0x3[BX] 
0844    03 57 07                  ADD         DX,word ptr 0x7[BX] 
0847    8B 47 03                  MOV         AX,word ptr 0x3[BX] 
084A    8B 5F 05                  MOV         BX,word ptr 0x5[BX] 
084D    03 46 E0                  ADD         AX,word ptr -0x20[BP] 
0850    8B 4E E0                  MOV         CX,word ptr -0x20[BP] 
0853    01 D1                     ADD         CX,DX 
0855    03 5E E2                  ADD         BX,word ptr -0x1e[BP] 
0858    8B 56 E2                  MOV         DX,word ptr -0x1e[BP] 
085B    01 F2                     ADD         DX,SI 
085D    3B 46 D8                  CMP         AX,word ptr -0x28[BP] 
0860    7E 03                     JLE         L$102 
0862    89 46 D8                  MOV         word ptr -0x28[BP],AX 
0865                          L$102:
0865    3B 4E DC                  CMP         CX,word ptr -0x24[BP] 
0868    7D 03                     JGE         L$103 
086A    89 4E DC                  MOV         word ptr -0x24[BP],CX 
086D                          L$103:
086D    3B 5E DA                  CMP         BX,word ptr -0x26[BP] 
0870    7E 03                     JLE         L$104 
0872    89 5E DA                  MOV         word ptr -0x26[BP],BX 
0875                          L$104:
0875    3B 56 DE                  CMP         DX,word ptr -0x22[BP] 
0878    7D 03                     JGE         L$105 
087A    89 56 DE                  MOV         word ptr -0x22[BP],DX 
087D                          L$105:
087D    C5 5E D4                  LDS         BX,dword ptr -0x2c[BP] 
0880    C5 77 0A                  LDS         SI,dword ptr 0xa[BX] 
0883    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0886    26 FF 77 05               PUSH        word ptr ES:0x5[BX] 
088A    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
088E    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0891    05 14 00                  ADD         AX,0x0014 
0894    FF 76 F8                  PUSH        word ptr -0x8[BP] 
0897    50                        PUSH        AX 
0898    8C D1                     MOV         CX,SS 
089A    8D 5E D4                  LEA         BX,-0x2c[BP] 
089D    8B 46 D4                  MOV         AX,word ptr -0x2c[BP] 
08A0    8B 56 D6                  MOV         DX,word ptr -0x2a[BP] 
08A3    FF 5C 18                  CALL        dword ptr 0x18[SI] 
08A6    C6 46 FC 01               MOV         byte ptr -0x4[BP],0x01 
08AA                          L$106:
08AA    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
08AD    80 7F 32 05               CMP         byte ptr 0x32[BX],0x05 
08B1    75 0D                     JNE         L$107 
08B3    83 C3 1C                  ADD         BX,0x001c 
08B6    8A 07                     MOV         AL,byte ptr [BX] 
08B8    84 C0                     TEST        AL,AL 
08BA    76 04                     JBE         L$107 
08BC    3C 04                     CMP         AL,0x04 
08BE    76 6D                     JBE         L$110 
08C0                          L$107:
08C0    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
08C4    75 67                     JNE         L$110 
08C6    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
08C9    80 7F 32 06               CMP         byte ptr 0x32[BX],0x06 
08CD    75 0B                     JNE         L$108 
08CF    36 8B 0E 10 00            MOV         CX,word ptr SS:DataPack far Assets+0x10 
08D4    36 A1 12 00               MOV         AX,word ptr SS:DataPack far Assets+0x12 
08D8    EB 09                     JMP         L$109 
08DA                          L$108:
08DA    36 8B 0E 0C 00            MOV         CX,word ptr SS:DataPack far Assets+0xc 
08DF    36 A1 0E 00               MOV         AX,word ptr SS:DataPack far Assets+0xe 
08E3                          L$109:
08E3    89 46 F0                  MOV         word ptr -0x10[BP],AX 
08E6    89 4E EE                  MOV         word ptr -0x12[BP],CX 
08E9    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
08EC    89 46 EC                  MOV         word ptr -0x14[BP],AX 
08EF    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
08F2    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
08F5    0E                        PUSH        CS 
08F6    E8 00 00                  CALL        bool far ImageNode::Data::IsBrokenImageWithoutDimensions() 
08F9    84 C0                     TEST        AL,AL 
08FB    74 33                     JE          L$111 
08FD    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
0900    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0903    C5 37                     LDS         SI,dword ptr [BX] 
0905    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
0908    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
090B    89 46 E8                  MOV         word ptr -0x18[BP],AX 
090E    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0911    26 FF 77 05               PUSH        word ptr ES:0x5[BX] 
0915    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
0919    FF 76 F0                  PUSH        word ptr -0x10[BP] 
091C    51                        PUSH        CX 
091D    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0920    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
0923    89 F0                     MOV         AX,SI 
0925    8C DA                     MOV         DX,DS 
0927    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
092A    FF 5D 18                  CALL        dword ptr 0x18[DI] 
092D                          L$110:
092D    E9 0C 02                  JMP         L$117 
0930                          L$111:
0930    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
0933    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0936    C5 37                     LDS         SI,dword ptr [BX] 
0938    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
093B    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
093E    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0941    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0944    88 46 EA                  MOV         byte ptr -0x16[BP],AL 
0947    C6 46 EB 00               MOV         byte ptr -0x15[BP],0x00 
094B    FF 76 EA                  PUSH        word ptr -0x16[BP] 
094E    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0951    26 FF 77 07               PUSH        word ptr ES:0x7[BX] 
0955    26 FF 77 05               PUSH        word ptr ES:0x5[BX] 
0959    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
095D    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0960    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
0963    89 F0                     MOV         AX,SI 
0965    8C DA                     MOV         DX,DS 
0967    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
096A    FF 5D 04                  CALL        dword ptr 0x4[DI] 
096D    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
0970    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0973    C5 37                     LDS         SI,dword ptr [BX] 
0975    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
0978    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
097B    89 46 E8                  MOV         word ptr -0x18[BP],AX 
097E    FF 76 EA                  PUSH        word ptr -0x16[BP] 
0981    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0984    26 FF 77 07               PUSH        word ptr ES:0x7[BX] 
0988    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
098C    26 03 47 09               ADD         AX,word ptr ES:0x9[BX] 
0990    48                        DEC         AX 
0991    50                        PUSH        AX 
0992    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
0996    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0999    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
099C    89 F0                     MOV         AX,SI 
099E    8C DA                     MOV         DX,DS 
09A0    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
09A3    FF 5D 04                  CALL        dword ptr 0x4[DI] 
09A6    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
09A9    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
09AC    C5 37                     LDS         SI,dword ptr [BX] 
09AE    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
09B1    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
09B4    89 46 E8                  MOV         word ptr -0x18[BP],AX 
09B7    FF 76 EA                  PUSH        word ptr -0x16[BP] 
09BA    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
09BD    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
09C1    48                        DEC         AX 
09C2    48                        DEC         AX 
09C3    50                        PUSH        AX 
09C4    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
09C8    40                        INC         AX 
09C9    50                        PUSH        AX 
09CA    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
09CE    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
09D1    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
09D4    89 F0                     MOV         AX,SI 
09D6    8C DA                     MOV         DX,DS 
09D8    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
09DB    FF 5D 08                  CALL        dword ptr 0x8[DI] 
09DE    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
09E1    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
09E4    C5 37                     LDS         SI,dword ptr [BX] 
09E6    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
09E9    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
09EC    89 46 E8                  MOV         word ptr -0x18[BP],AX 
09EF    FF 76 EA                  PUSH        word ptr -0x16[BP] 
09F2    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
09F5    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
09F9    48                        DEC         AX 
09FA    48                        DEC         AX 
09FB    50                        PUSH        AX 
09FC    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
0A00    40                        INC         AX 
0A01    50                        PUSH        AX 
0A02    26 8B 47 03               MOV         AX,word ptr ES:0x3[BX] 
0A06    26 03 47 07               ADD         AX,word ptr ES:0x7[BX] 
0A0A    48                        DEC         AX 
0A0B    50                        PUSH        AX 
0A0C    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0A0F    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
0A12    89 F0                     MOV         AX,SI 
0A14    8C DA                     MOV         DX,DS 
0A16    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
0A19    FF 5D 08                  CALL        dword ptr 0x8[DI] 
0A1C    B9 08 00                  MOV         CX,0x0008 
0A1F    16                        PUSH        SS 
0A20    07                        POP         ES 
0A21    8D 7E C4                  LEA         DI,-0x3c[BP] 
0A24    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
0A27    8B 76 C2                  MOV         SI,word ptr -0x3e[BP] 
0A2A    F3 A5                     REP MOVSW   
0A2C    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0A2F    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
0A32    03 47 09                  ADD         AX,word ptr 0x9[BX] 
0A35    8B 57 03                  MOV         DX,word ptr 0x3[BX] 
0A38    03 57 07                  ADD         DX,word ptr 0x7[BX] 
0A3B    8B 5F 05                  MOV         BX,word ptr 0x5[BX] 
0A3E    8D 77 01                  LEA         SI,0x1[BX] 
0A41    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0A44    8B 4F 03                  MOV         CX,word ptr 0x3[BX] 
0A47    41                        INC         CX 
0A48    4A                        DEC         DX 
0A49    89 C3                     MOV         BX,AX 
0A4B    4B                        DEC         BX 
0A4C    03 4E D0                  ADD         CX,word ptr -0x30[BP] 
0A4F    03 56 D0                  ADD         DX,word ptr -0x30[BP] 
0A52    8B 46 D2                  MOV         AX,word ptr -0x2e[BP] 
0A55    01 F0                     ADD         AX,SI 
0A57    03 5E D2                  ADD         BX,word ptr -0x2e[BP] 
0A5A    3B 4E C8                  CMP         CX,word ptr -0x38[BP] 
0A5D    7E 03                     JLE         L$112 
0A5F    89 4E C8                  MOV         word ptr -0x38[BP],CX 
0A62                          L$112:
0A62    3B 56 CC                  CMP         DX,word ptr -0x34[BP] 
0A65    7D 03                     JGE         L$113 
0A67    89 56 CC                  MOV         word ptr -0x34[BP],DX 
0A6A                          L$113:
0A6A    3B 46 CA                  CMP         AX,word ptr -0x36[BP] 
0A6D    7E 03                     JLE         L$114 
0A6F    89 46 CA                  MOV         word ptr -0x36[BP],AX 
0A72                          L$114:
0A72    3B 5E CE                  CMP         BX,word ptr -0x32[BP] 
0A75    7D 03                     JGE         L$115 
0A77    89 5E CE                  MOV         word ptr -0x32[BP],BX 
0A7A                          L$115:
0A7A    C5 5E C4                  LDS         BX,dword ptr -0x3c[BP] 
0A7D    C5 77 0A                  LDS         SI,dword ptr 0xa[BX] 
0A80    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0A83    26 8B 47 05               MOV         AX,word ptr ES:0x5[BX] 
0A87    40                        INC         AX 
0A88    40                        INC         AX 
0A89    50                        PUSH        AX 
0A8A    26 8B 47 03               MOV         AX,word ptr ES:0x3[BX] 
0A8E    40                        INC         AX 
0A8F    40                        INC         AX 
0A90    50                        PUSH        AX 
0A91    FF 76 EC                  PUSH        word ptr -0x14[BP] 
0A94    FF 76 EE                  PUSH        word ptr -0x12[BP] 
0A97    8C D1                     MOV         CX,SS 
0A99    8D 5E C4                  LEA         BX,-0x3c[BP] 
0A9C    8B 46 C4                  MOV         AX,word ptr -0x3c[BP] 
0A9F    8B 56 C6                  MOV         DX,word ptr -0x3a[BP] 
0AA2    FF 5C 18                  CALL        dword ptr 0x18[SI] 
0AA5    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
0AA8    8B 57 2E                  MOV         DX,word ptr 0x2e[BX] 
0AAB    8B 47 30                  MOV         AX,word ptr 0x30[BX] 
0AAE    85 C0                     TEST        AX,AX 
0AB0    75 07                     JNE         L$116 
0AB2    85 D2                     TEST        DX,DX 
0AB4    75 03                     JNE         L$116 
0AB6    E9 83 00                  JMP         L$117 
0AB9                          L$116:
0AB9    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0ABC    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0ABF    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
0AC4    89 C1                     MOV         CX,AX 
0AC6    89 D7                     MOV         DI,DX 
0AC8    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
0ACD    8A 87 43 02               MOV         AL,byte ptr 0x243[BX] 
0AD1    88 46 FA                  MOV         byte ptr -0x6[BP],AL 
0AD4    8B 5E C4                  MOV         BX,word ptr -0x3c[BP] 
0AD7    89 5E E6                  MOV         word ptr -0x1a[BP],BX 
0ADA    8B 46 C6                  MOV         AX,word ptr -0x3a[BP] 
0ADD    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
0AE0    8E D8                     MOV         DS,AX 
0AE2    8B 77 0A                  MOV         SI,word ptr 0xa[BX] 
0AE5    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
0AE8    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0AEB    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0AEE    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0AF1    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
0AF6    89 C3                     MOV         BX,AX 
0AF8    8E DA                     MOV         DS,DX 
0AFA    8A 07                     MOV         AL,byte ptr [BX] 
0AFC    34 80                     XOR         AL,0x80 
0AFE    04 80                     ADD         AL,0x80 
0B00    98                        CBW         
0B01    50                        PUSH        AX 
0B02    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
0B05    30 E4                     XOR         AH,AH 
0B07    50                        PUSH        AX 
0B08    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0B0B    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
0B0E    40                        INC         AX 
0B0F    40                        INC         AX 
0B10    50                        PUSH        AX 
0B11    8B 47 03                  MOV         AX,word ptr 0x3[BX] 
0B14    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
0B17    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
0B1A    03 07                     ADD         AX,word ptr [BX] 
0B1C    05 04 00                  ADD         AX,0x0004 
0B1F    50                        PUSH        AX 
0B20    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
0B23    FF 77 30                  PUSH        word ptr 0x30[BX] 
0B26    FF 77 2E                  PUSH        word ptr 0x2e[BX] 
0B29    57                        PUSH        DI 
0B2A    51                        PUSH        CX 
0B2B    8C D1                     MOV         CX,SS 
0B2D    8D 5E C4                  LEA         BX,-0x3c[BP] 
0B30    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
0B33    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
0B36    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
0B39    FF 5C 14                  CALL        dword ptr 0x14[SI] 
0B3C                          L$117:
0B3C    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
0B41    81 C3 22 1D               ADD         BX,0x1d22 
0B45    8B 87 18 02               MOV         AX,word ptr 0x218[BX] 
0B49    8B 8F 1A 02               MOV         CX,word ptr 0x21a[BX] 
0B4D    85 C9                     TEST        CX,CX 
0B4F    75 04                     JNE         L$118 
0B51    85 C0                     TEST        AX,AX 
0B53    74 45                     JE          L$119 
0B55                          L$118:
0B55    89 C3                     MOV         BX,AX 
0B57    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0B5A    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0B5D    9A 00 00 00 00            CALL        bool far Node::IsChildOf( Node far * ) 
0B62    84 C0                     TEST        AL,AL 
0B64    74 34                     JE          L$119 
0B66    8E 5E C0                  MOV         DS,word ptr -0x40[BP] 
0B69    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0B6C    C5 37                     LDS         SI,dword ptr [BX] 
0B6E    8B 7C 0A                  MOV         DI,word ptr 0xa[SI] 
0B71    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
0B74    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0B77    C4 5E 0A                  LES         BX,dword ptr 0xa[BP] 
0B7A    26 FF 77 09               PUSH        word ptr ES:0x9[BX] 
0B7E    26 FF 77 07               PUSH        word ptr ES:0x7[BX] 
0B82    26 FF 77 05               PUSH        word ptr ES:0x5[BX] 
0B86    26 FF 77 03               PUSH        word ptr ES:0x3[BX] 
0B8A    8B 5E C2                  MOV         BX,word ptr -0x3e[BP] 
0B8D    8B 4E C0                  MOV         CX,word ptr -0x40[BP] 
0B90    89 F0                     MOV         AX,SI 
0B92    8C DA                     MOV         DX,DS 
0B94    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
0B97    FF 5D 10                  CALL        dword ptr 0x10[DI] 
0B9A                          L$119:
0B9A    89 EC                     MOV         SP,BP 
0B9C    5D                        POP         BP 
0B9D    5F                        POP         DI 
0B9E                          L$120:
0B9E    5E                        POP         SI 
0B9F    CA 04 00                  RETF        0x0004 

Routine Size: 1281 bytes,    Routine Base: ImgNode_TEXT + 06A1

0BA2                          bool far ImageNode::Data::IsBrokenImageWithoutDimensions():
0BA2    53                        PUSH        BX 
0BA3    56                        PUSH        SI 
0BA4    89 C3                     MOV         BX,AX 
0BA6    8E DA                     MOV         DS,DX 
0BA8    80 7F 32 06               CMP         byte ptr 0x32[BX],0x06 
0BAC    75 1B                     JNE         L$121 
0BAE    36 C4 36 10 00            LES         SI,dword ptr SS:DataPack far Assets+0x10 
0BB3    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
0BB6    26 3B 04                  CMP         AX,word ptr ES:[SI] 
0BB9    75 0E                     JNE         L$121 
0BBB    8B 47 16                  MOV         AX,word ptr 0x16[BX] 
0BBE    26 3B 44 02               CMP         AX,word ptr ES:0x2[SI] 
0BC2    75 05                     JNE         L$121 
0BC4    B0 01                     MOV         AL,0x01 
0BC6    5E                        POP         SI 
0BC7    5B                        POP         BX 
0BC8    CB                        RETF        
0BC9                          L$121:
0BC9    30 C0                     XOR         AL,AL 
0BCB    5E                        POP         SI 
0BCC    5B                        POP         BX 
0BCD    CB                        RETF        

Routine Size: 44 bytes,    Routine Base: ImgNode_TEXT + 0BA2

0BCE                          ImageNode::Data far * far ImageNode::Construct( Allocator far & ):
0BCE    EA 00 00 00 00            JMP         ImageNode::Data far * far Allocator::Alloc<ImageNode::Data far >() 

Routine Size: 5 bytes,    Routine Base: ImgNode_TEXT + 0BCE

0BD3                          bool far ImageNode::ShouldLoadDimensionsWhenImagesDisabled( Node far * ):
0BD3    30 C0                     XOR         AL,AL 
0BD5    CB                        RETF        

Routine Size: 3 bytes,    Routine Base: ImgNode_TEXT + 0BD3

0BD6                          void far ImageNode::BeginLayoutContext( Layout far &, Node far * ):
0BD6    56                        PUSH        SI 
0BD7    57                        PUSH        DI 
0BD8    55                        PUSH        BP 
0BD9    89 E5                     MOV         BP,SP 
0BDB    50                        PUSH        AX 
0BDC    53                        PUSH        BX 
0BDD    C5 76 0A                  LDS         SI,dword ptr 0xa[BP] 
0BE0    89 F7                     MOV         DI,SI 
0BE2    8C 5E FE                  MOV         word ptr -0x2[BP],DS 
0BE5    8A 44 32                  MOV         AL,byte ptr 0x32[SI] 
0BE8    3C 04                     CMP         AL,0x04 
0BEA    74 AE                     JE          L$119 
0BEC    3C 05                     CMP         AL,0x05 
0BEE    74 AA                     JE          L$119 
0BF0    3C 06                     CMP         AL,0x06 
0BF2    74 A6                     JE          L$119 
0BF4    8D 5C 34                  LEA         BX,0x34[SI] 
0BF7    83 3F 00                  CMP         word ptr [BX],0x0000 
0BFA    74 1C                     JE          L$122 
0BFC    8B 5C 34                  MOV         BX,word ptr 0x34[SI] 
0BFF    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0C02    89 CA                     MOV         DX,CX 
0C04    9A 00 00 00 00            CALL        int far Layout::CalculateWidth( ExplicitDimension ) 
0C09    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C0C    89 44 14                  MOV         word ptr 0x14[SI],AX 
0C0F    85 C0                     TEST        AX,AX 
0C11    77 05                     JA          L$122 
0C13    C7 44 14 01 00            MOV         word ptr 0x14[SI],0x0001 
0C18                          L$122:
0C18    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C1B    8D 5D 36                  LEA         BX,0x36[DI] 
0C1E    83 3F 00                  CMP         word ptr [BX],0x0000 
0C21    75 03                     JNE         L$124 
0C23                          L$123:
0C23    E9 74 FF                  JMP         L$119 
0C26                          L$124:
0C26    8B 5D 36                  MOV         BX,word ptr 0x36[DI] 
0C29    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0C2C    89 CA                     MOV         DX,CX 
0C2E    9A 00 00 00 00            CALL        int far Layout::CalculateHeight( ExplicitDimension ) 
0C33    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0C36    89 45 16                  MOV         word ptr 0x16[DI],AX 
0C39    85 C0                     TEST        AX,AX 
0C3B    77 E6                     JA          L$123 
0C3D    C7 45 16 01 00            MOV         word ptr 0x16[DI],0x0001 
0C42    EB DF                     JMP         L$123 

Routine Size: 110 bytes,    Routine Base: ImgNode_TEXT + 0BD6

0C44                          void far ImageNode::GenerateLayout( Layout far &, Node far * ):
0C44    56                        PUSH        SI 
0C45    57                        PUSH        DI 
0C46    55                        PUSH        BP 
0C47    89 E5                     MOV         BP,SP 
0C49    83 EC 0A                  SUB         SP,0x000a 
0C4C    89 DF                     MOV         DI,BX 
0C4E    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0C51    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
0C54    89 76 FC                  MOV         word ptr -0x4[BP],SI 
0C57    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0C5A    8A 44 32                  MOV         AL,byte ptr 0x32[SI] 
0C5D    3C 04                     CMP         AL,0x04 
0C5F    74 54                     JE          L$125 
0C61    3C 05                     CMP         AL,0x05 
0C63    74 50                     JE          L$125 
0C65    3C 06                     CMP         AL,0x06 
0C67    74 4C                     JE          L$125 
0C69    8E C1                     MOV         ES,CX 
0C6B    83 C3 2C                  ADD         BX,0x002c 
0C6E    26 C4 17                  LES         DX,dword ptr ES:[BX] 
0C71    89 D3                     MOV         BX,DX 
0C73    26 8B 47 02               MOV         AX,word ptr ES:0x2[BX] 
0C77    26 2B 07                  SUB         AX,word ptr ES:[BX] 
0C7A    3B 44 14                  CMP         AX,word ptr 0x14[SI] 
0C7D    73 36                     JAE         L$125 
0C7F    8B 54 14                  MOV         DX,word ptr 0x14[SI] 
0C82    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0C85    89 44 14                  MOV         word ptr 0x14[SI],AX 
0C88    8B 44 16                  MOV         AX,word ptr 0x16[SI] 
0C8B    8B 5C 14                  MOV         BX,word ptr 0x14[SI] 
0C8E    31 D2                     XOR         DX,DX 
0C90    31 C9                     XOR         CX,CX 
0C92    9A 00 00 00 00            CALL        __I4M 
0C97    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0C9A    89 D1                     MOV         CX,DX 
0C9C    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0C9F    99                        CWD         
0CA0    89 C3                     MOV         BX,AX 
0CA2    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0CA5    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0CA8    89 CA                     MOV         DX,CX 
0CAA    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
0CAD    9A 00 00 00 00            CALL        __I4D 
0CB2    89 44 16                  MOV         word ptr 0x16[SI],AX 
0CB5                          L$125:
0CB5    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0CB8    8B 47 14                  MOV         AX,word ptr 0x14[BX] 
0CBB    8E 46 0C                  MOV         ES,word ptr 0xc[BP] 
0CBE    26 89 44 07               MOV         word ptr ES:0x7[SI],AX 
0CC2    8B 47 16                  MOV         AX,word ptr 0x16[BX] 
0CC5    06                        PUSH        ES 
0CC6    1F                        POP         DS 
0CC7    89 44 09                  MOV         word ptr 0x9[SI],AX 
0CCA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0CCD    8D 5D 2C                  LEA         BX,0x2c[DI] 
0CD0    C4 07                     LES         AX,dword ptr [BX] 
0CD2    8D 5D 14                  LEA         BX,0x14[DI] 
0CD5    C5 17                     LDS         DX,dword ptr [BX] 
0CD7    89 C3                     MOV         BX,AX 
0CD9    26 8B 47 02               MOV         AX,word ptr ES:0x2[BX] 
0CDD    89 D3                     MOV         BX,DX 
0CDF    2B 07                     SUB         AX,word ptr [BX] 
0CE1    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0CE4    3B 44 07                  CMP         AX,word ptr 0x7[SI] 
0CE7    7D 0A                     JGE         L$126 
0CE9    89 F8                     MOV         AX,DI 
0CEB    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0CEE    9A 00 00 00 00            CALL        void far Layout::BreakNewLine() 
0CF3                          L$126:
0CF3    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0CF6    8B 4C 09                  MOV         CX,word ptr 0x9[SI] 
0CF9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0CFC    8D 5D 14                  LEA         BX,0x14[DI] 
0CFF    C5 07                     LDS         AX,dword ptr [BX] 
0D01    89 C3                     MOV         BX,AX 
0D03    8B 17                     MOV         DX,word ptr [BX] 
0D05    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0D08    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0D0B    8B 5D 28                  MOV         BX,word ptr 0x28[DI] 
0D0E    29 CB                     SUB         BX,CX 
0D10    01 D8                     ADD         AX,BX 
0D12    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0D15    89 54 03                  MOV         word ptr 0x3[SI],DX 
0D18    89 44 05                  MOV         word ptr 0x5[SI],AX 
0D1B    FF 74 09                  PUSH        word ptr 0x9[SI] 
0D1E    FF 74 07                  PUSH        word ptr 0x7[SI] 
0D21    89 F3                     MOV         BX,SI 
0D23    8C D9                     MOV         CX,DS 
0D25    89 F8                     MOV         AX,DI 
0D27    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0D2A    9A 00 00 00 00            CALL        void far Layout::ProgressCursor( Node far *, int, int ) 
0D2F    E9 68 FE                  JMP         L$119 

Routine Size: 238 bytes,    Routine Base: ImgNode_TEXT + 0C44

0D32                          void far ImageNode::LoadContent( Node far *, LoadTask far & ):
0D32    56                        PUSH        SI 
0D33    57                        PUSH        DI 
0D34    55                        PUSH        BP 
0D35    89 E5                     MOV         BP,SP 
0D37    83 EC 50                  SUB         SP,0x0050 
0D3A    89 C6                     MOV         SI,AX 
0D3C    89 56 DC                  MOV         word ptr -0x24[BP],DX 
0D3F    89 4E C8                  MOV         word ptr -0x38[BP],CX 
0D42    89 5E FC                  MOV         word ptr -0x4[BP],BX 
0D45    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0D48    85 C9                     TEST        CX,CX 
0D4A    75 07                     JNE         L$128 
0D4C    85 DB                     TEST        BX,BX 
0D4E    75 03                     JNE         L$128 
0D50                          L$127:
0D50    E9 47 FE                  JMP         L$119 
0D53                          L$128:
0D53    8E D9                     MOV         DS,CX 
0D55    8A 47 32                  MOV         AL,byte ptr 0x32[BX] 
0D58    3C 06                     CMP         AL,0x06 
0D5A    74 F4                     JE          L$127 
0D5C    3C 05                     CMP         AL,0x05 
0D5E    74 F0                     JE          L$127 
0D60    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0D64    24 01                     AND         AL,0x01 
0D66    74 E8                     JE          L$127 
0D68    75 04                     JNE         L$129 
0D6A    B0 01                     MOV         AL,0x01 
0D6C    EB 02                     JMP         L$130 
0D6E                          L$129:
0D6E    30 C0                     XOR         AL,AL 
0D70                          L$130:
0D70    88 C5                     MOV         CH,AL 
0D72    84 C0                     TEST        AL,AL 
0D74    74 1F                     JE          L$132 
0D76    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
0D79    83 7D 14 00               CMP         word ptr 0x14[DI],0x0000 
0D7D    76 06                     JBE         L$131 
0D7F    83 7D 16 00               CMP         word ptr 0x16[DI],0x0000 
0D83    77 CB                     JA          L$127 
0D85                          L$131:
0D85    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
0D88    8B 45 2A                  MOV         AX,word ptr 0x2a[DI] 
0D8B    8B 55 2C                  MOV         DX,word ptr 0x2c[DI] 
0D8E    E8 00 00                  CALL        bool far IsJpegSource( char const far * ) 
0D91    84 C0                     TEST        AL,AL 
0D93    74 BB                     JE          L$127 
0D95                          L$132:
0D95    B1 03                     MOV         CL,0x03 
0D97    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
0D9B    D2 E8                     SHR         AL,CL 
0D9D    24 01                     AND         AL,0x01 
0D9F    75 1E                     JNE         L$134 
0DA1    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
0DA4    8B 45 2A                  MOV         AX,word ptr 0x2a[DI] 
0DA7    8B 55 2C                  MOV         DX,word ptr 0x2c[DI] 
0DAA    E8 00 00                  CALL        bool far IsJpegSource( char const far * ) 
0DAD    84 C0                     TEST        AL,AL 
0DAF    74 0E                     JE          L$134 
0DB1                          L$133:
0DB1    8B 4E C8                  MOV         CX,word ptr -0x38[BP] 
0DB4    89 F0                     MOV         AX,SI 
0DB6    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
0DB9    0E                        PUSH        CS 
0DBA    E8 00 00                  CALL        void far ImageNode::ImageLoadError( Node far * ) 
0DBD    EB 91                     JMP         L$127 
0DBF                          L$134:
0DBF    89 D8                     MOV         AX,BX 
0DC1    8B 56 C8                  MOV         DX,word ptr -0x38[BP] 
0DC4    E8 00 00                  CALL        bool far TryReuseImageContent( Node far * ) 
0DC7    84 C0                     TEST        AL,AL 
0DC9    75 85                     JNE         L$127 
0DCB    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
0DCE    83 7D 14 00               CMP         word ptr 0x14[DI],0x0000 
0DD2    76 14                     JBE         L$136 
0DD4    83 7D 16 00               CMP         word ptr 0x16[DI],0x0000 
0DD8    76 0E                     JBE         L$136 
0DDA    36 C5 3E 00 00            LDS         DI,dword ptr SS:App far * far App::app 
0DDF    80 7D 40 00               CMP         byte ptr 0x40[DI],0x00 
0DE3    75 03                     JNE         L$136 
0DE5                          L$135:
0DE5    E9 B2 FD                  JMP         L$119 
0DE8                          L$136:
0DE8    C5 7E FC                  LDS         DI,dword ptr -0x4[BP] 
0DEB    8B 55 2A                  MOV         DX,word ptr 0x2a[DI] 
0DEE    8B 45 2C                  MOV         AX,word ptr 0x2c[DI] 
0DF1    85 C0                     TEST        AX,AX 
0DF3    75 04                     JNE         L$137 
0DF5    85 D2                     TEST        DX,DX 
0DF7    74 B8                     JE          L$133 
0DF9                          L$137:
0DF9    89 FB                     MOV         BX,DI 
0DFB    83 7F 14 00               CMP         word ptr 0x14[BX],0x0000 
0DFF    76 06                     JBE         L$138 
0E01    83 7F 16 00               CMP         word ptr 0x16[BX],0x0000 
0E05    77 04                     JA          L$139 
0E07                          L$138:
0E07    B0 01                     MOV         AL,0x01 
0E09    EB 02                     JMP         L$140 
0E0B                          L$139:
0E0B    30 C0                     XOR         AL,AL 
0E0D                          L$140:
0E0D    88 C3                     MOV         BL,AL 
0E0F    84 ED                     TEST        CH,CH 
0E11    74 04                     JE          L$141 
0E13    84 C0                     TEST        AL,AL 
0E15    74 CE                     JE          L$135 
0E17                          L$141:
0E17    84 DB                     TEST        BL,BL 
0E19    75 15                     JNE         L$142 
0E1B    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
0E1F    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
0E24    05 E0 1F                  ADD         AX,0x1fe0 
0E27    9A 00 00 00 00            CALL        bool far LoadTask::HasContent() 
0E2C    84 C0                     TEST        AL,AL 
0E2E    75 B5                     JNE         L$135 
0E30                          L$142:
0E30    84 DB                     TEST        BL,BL 
0E32    74 05                     JE          L$143 
0E34    B8 08 00                  MOV         AX,0x0008 
0E37    EB 03                     JMP         L$144 
0E39                          L$143:
0E39    B8 14 00                  MOV         AX,0x0014 
0E3C                          L$144:
0E3C    50                        PUSH        AX 
0E3D    31 C0                     XOR         AX,AX 
0E3F    50                        PUSH        AX 
0E40    50                        PUSH        AX 
0E41    36 8B 3E 00 00            MOV         DI,word ptr SS:App far * far App::app 
0E46    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
0E4B    83 C7 42                  ADD         DI,0x0042 
0E4E    89 56 F6                  MOV         word ptr -0xa[BP],DX 
0E51    C5 5E FC                  LDS         BX,dword ptr -0x4[BP] 
0E54    8B 77 2A                  MOV         SI,word ptr 0x2a[BX] 
0E57    8B 47 2C                  MOV         AX,word ptr 0x2c[BX] 
0E5A    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0E5D    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
0E63    75 0C                     JNE         L$145 
0E65    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
0E6B    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
0E71                          L$145:
0E71    BB 57 00                  MOV         BX,offset L$309 
0E74    B9 00 00                  MOV         CX,ImgNode_DATA2 
0E77    89 F0                     MOV         AX,SI 
0E79    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0E7C    9A 00 00 00 00            CALL        strstr_ 
0E81    89 C1                     MOV         CX,AX 
0E83    85 D2                     TEST        DX,DX 
0E85    75 04                     JNE         L$146 
0E87    85 C0                     TEST        AX,AX 
0E89    74 64                     JE          L$153 
0E8B                          L$146:
0E8B    BB 3F 00                  MOV         BX,0x003f 
0E8E    89 F0                     MOV         AX,SI 
0E90    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0E93    9A 00 00 00 00            CALL        strchr_ 
0E98    85 D2                     TEST        DX,DX 
0E9A    75 04                     JNE         L$147 
0E9C    85 C0                     TEST        AX,AX 
0E9E    74 04                     JE          L$148 
0EA0                          L$147:
0EA0    39 C1                     CMP         CX,AX 
0EA2    73 4B                     JAE         L$153 
0EA4                          L$148:
0EA4    89 F3                     MOV         BX,SI 
0EA6    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
0EA9    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0EAC    8C D2                     MOV         DX,SS 
0EAE    9A 00 00 00 00            CALL        strcpy_ 
0EB3    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0EB6    16                        PUSH        SS 
0EB7    1F                        POP         DS 
0EB8    EB 01                     JMP         L$150 
0EBA                          L$149:
0EBA    43                        INC         BX 
0EBB                          L$150:
0EBB    8A 07                     MOV         AL,byte ptr [BX] 
0EBD    84 C0                     TEST        AL,AL 
0EBF    74 09                     JE          L$151 
0EC1    3C 5C                     CMP         AL,0x5c 
0EC3    75 F5                     JNE         L$149 
0EC5    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0EC8    EB F0                     JMP         L$149 
0ECA                          L$151:
0ECA    BB 5B 00                  MOV         BX,offset L$310 
0ECD    B9 00 00                  MOV         CX,ImgNode_DATA2 
0ED0    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0ED3    8C D2                     MOV         DX,SS 
0ED5    9A 00 00 00 00            CALL        strstr_ 
0EDA    85 D2                     TEST        DX,DX 
0EDC    75 04                     JNE         L$152 
0EDE    85 C0                     TEST        AX,AX 
0EE0    74 10                     JE          L$154 
0EE2                          L$152:
0EE2    89 C3                     MOV         BX,AX 
0EE4    43                        INC         BX 
0EE5    43                        INC         BX 
0EE6    89 D1                     MOV         CX,DX 
0EE8    9A 00 00 00 00            CALL        strcpy_ 
0EED    EB DB                     JMP         L$151 
0EEF                          L$153:
0EEF    E9 51 01                  JMP         L$172 
0EF2                          L$154:
0EF2    BB 5F 00                  MOV         BX,offset L$311 
0EF5    B9 00 00                  MOV         CX,ImgNode_DATA2 
0EF8    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0EFB    8C D2                     MOV         DX,SS 
0EFD    9A 00 00 00 00            CALL        strstr_ 
0F02    89 46 CA                  MOV         word ptr -0x36[BP],AX 
0F05    89 D7                     MOV         DI,DX 
0F07    BB 64 00                  MOV         BX,offset L$312 
0F0A    B9 00 00                  MOV         CX,ImgNode_DATA2 
0F0D    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F10    8C D2                     MOV         DX,SS 
0F12    9A 00 00 00 00            CALL        strstr_ 
0F17    89 C6                     MOV         SI,AX 
0F19    89 46 D8                  MOV         word ptr -0x28[BP],AX 
0F1C    85 D2                     TEST        DX,DX 
0F1E    75 04                     JNE         L$155 
0F20    85 C0                     TEST        AX,AX 
0F22    74 06                     JE          L$156 
0F24                          L$155:
0F24    83 C6 03                  ADD         SI,0x0003 
0F27    89 76 D8                  MOV         word ptr -0x28[BP],SI 
0F2A                          L$156:
0F2A    85 FF                     TEST        DI,DI 
0F2C    75 06                     JNE         L$157 
0F2E    83 7E CA 00               CMP         word ptr -0x36[BP],0x0000 
0F32    74 24                     JE          L$159 
0F34                          L$157:
0F34    8B 46 CA                  MOV         AX,word ptr -0x36[BP] 
0F37    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F3A    76 1C                     JBE         L$159 
0F3C    89 7E EA                  MOV         word ptr -0x16[BP],DI 
0F3F    89 C6                     MOV         SI,AX 
0F41    4E                        DEC         SI 
0F42    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
0F45                          L$158:
0F45    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F49    76 0F                     JBE         L$160 
0F4B    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0F4E    74 0A                     JE          L$160 
0F50    3B 76 D8                  CMP         SI,word ptr -0x28[BP] 
0F53    76 05                     JBE         L$160 
0F55    4E                        DEC         SI 
0F56    EB ED                     JMP         L$158 
0F58                          L$159:
0F58    EB 6A                     JMP         L$164 
0F5A                          L$160:
0F5A    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
0F5D    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0F60    75 06                     JNE         L$161 
0F62    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F66    77 33                     JA          L$163 
0F68                          L$161:
0F68    85 FF                     TEST        DI,DI 
0F6A    75 06                     JNE         L$162 
0F6C    83 7E CA 00               CMP         word ptr -0x36[BP],0x0000 
0F70    74 52                     JE          L$164 
0F72                          L$162:
0F72    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
0F75    83 C3 03                  ADD         BX,0x0003 
0F78    89 F9                     MOV         CX,DI 
0F7A    8B 46 CA                  MOV         AX,word ptr -0x36[BP] 
0F7D    89 FA                     MOV         DX,DI 
0F7F    9A 00 00 00 00            CALL        strcpy_ 
0F84    BB 6D 00                  MOV         BX,offset L$314 
0F87    B9 00 00                  MOV         CX,ImgNode_DATA2 
0F8A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0F8D    8C D2                     MOV         DX,SS 
0F8F    9A 00 00 00 00            CALL        strstr_ 
0F94    89 46 CA                  MOV         word ptr -0x36[BP],AX 
0F97    89 D7                     MOV         DI,DX 
0F99    EB CD                     JMP         L$161 
0F9B                          L$163:
0F9B    8B 5E CA                  MOV         BX,word ptr -0x36[BP] 
0F9E    83 C3 03                  ADD         BX,0x0003 
0FA1    89 F9                     MOV         CX,DI 
0FA3    89 F0                     MOV         AX,SI 
0FA5    8C DA                     MOV         DX,DS 
0FA7    9A 00 00 00 00            CALL        strcpy_ 
0FAC    BB 68 00                  MOV         BX,offset L$313 
0FAF    B9 00 00                  MOV         CX,ImgNode_DATA2 
0FB2    89 F0                     MOV         AX,SI 
0FB4    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
0FB7    9A 00 00 00 00            CALL        strstr_ 
0FBC    89 46 CA                  MOV         word ptr -0x36[BP],AX 
0FBF    89 D7                     MOV         DI,DX 
0FC1    E9 66 FF                  JMP         L$156 
0FC4                          L$164:
0FC4    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0FC7    8C 56 EE                  MOV         word ptr -0x12[BP],SS 
0FCA    16                        PUSH        SS 
0FCB    07                        POP         ES 
0FCC    EB 01                     JMP         L$166 
0FCE                          L$165:
0FCE    43                        INC         BX 
0FCF                          L$166:
0FCF    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
0FD2    80 3F 00                  CMP         byte ptr [BX],0x00 
0FD5    74 49                     JE          L$170 
0FD7    89 5E CE                  MOV         word ptr -0x32[BP],BX 
0FDA    8C D9                     MOV         CX,DS 
0FDC    8D 7E BC                  LEA         DI,-0x44[BP] 
0FDF    16                        PUSH        SS 
0FE0    1F                        POP         DS 
0FE1    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
0FE4    A5                        MOVSW       
0FE5    A5                        MOVSW       
0FE6    A4                        MOVSB       
0FE7    8E D9                     MOV         DS,CX 
0FE9    80 3F 26                  CMP         byte ptr [BX],0x26 
0FEC    75 E0                     JNE         L$165 
0FEE    31 F6                     XOR         SI,SI 
0FF0    8E D9                     MOV         DS,CX 
0FF2    EB 0F                     JMP         L$169 
0FF4                          L$167:
0FF4    30 E4                     XOR         AH,AH 
0FF6    89 C2                     MOV         DX,AX 
0FF8                          L$168:
0FF8    3A 52 BC                  CMP         DL,byte ptr -0x44[BP+SI] 
0FFB    75 D1                     JNE         L$165 
0FFD    46                        INC         SI 
0FFE    83 FE 04                  CMP         SI,0x0004 
1001    7D 20                     JGE         L$171 
1003                          L$169:
1003    8B 7E CE                  MOV         DI,word ptr -0x32[BP] 
1006    01 F7                     ADD         DI,SI 
1008    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
100B    84 C0                     TEST        AL,AL 
100D    74 BF                     JE          L$165 
100F    3C 41                     CMP         AL,0x41 
1011    72 E1                     JB          L$167 
1013    3C 5A                     CMP         AL,0x5a 
1015    77 DD                     JA          L$167 
1017    30 E4                     XOR         AH,AH 
1019    89 C2                     MOV         DX,AX 
101B    83 C2 20                  ADD         DX,0x0020 
101E    EB D8                     JMP         L$168 
1020                          L$170:
1020    E9 AB 06                  JMP         L$267 
1023                          L$171:
1023    8D 4F 05                  LEA         CX,0x5[BX] 
1026    89 C8                     MOV         AX,CX 
1028    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
102B    9A 00 00 00 00            CALL        strlen_ 
1030    40                        INC         AX 
1031    50                        PUSH        AX 
1032    8D 47 01                  LEA         AX,0x1[BX] 
1035    89 CB                     MOV         BX,CX 
1037    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
103A    89 CA                     MOV         DX,CX 
103C    9A 00 00 00 00            CALL        memmove_ 
1041    EB 81                     JMP         L$164 
1043                          L$172:
1043    BB 72 00                  MOV         BX,offset L$315 
1046    B9 00 00                  MOV         CX,ImgNode_DATA2 
1049    89 F0                     MOV         AX,SI 
104B    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
104E    9A 00 00 00 00            CALL        strstr_ 
1053    3B 56 FA                  CMP         DX,word ptr -0x6[BP] 
1056    75 5F                     JNE         L$177 
1058    39 F0                     CMP         AX,SI 
105A    75 5B                     JNE         L$177 
105C    BB 75 00                  MOV         BX,offset L$316 
105F    B9 00 00                  MOV         CX,ImgNode_DATA2 
1062    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1065    8C D2                     MOV         DX,SS 
1067    9A 00 00 00 00            CALL        strcpy_ 
106C    89 F3                     MOV         BX,SI 
106E    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1071    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
1074    8C D2                     MOV         DX,SS 
1076    9A 00 00 00 00            CALL        strcpy_ 
107B    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
107E    16                        PUSH        SS 
107F    1F                        POP         DS 
1080    EB 01                     JMP         L$174 
1082                          L$173:
1082    43                        INC         BX 
1083                          L$174:
1083    8A 07                     MOV         AL,byte ptr [BX] 
1085    84 C0                     TEST        AL,AL 
1087    74 09                     JE          L$175 
1089    3C 5C                     CMP         AL,0x5c 
108B    75 F5                     JNE         L$173 
108D    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1090    EB F0                     JMP         L$173 
1092                          L$175:
1092    BB 5B 00                  MOV         BX,offset L$310 
1095    B9 00 00                  MOV         CX,ImgNode_DATA2 
1098    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
109B    8C D2                     MOV         DX,SS 
109D    9A 00 00 00 00            CALL        strstr_ 
10A2    85 D2                     TEST        DX,DX 
10A4    75 04                     JNE         L$176 
10A6    85 C0                     TEST        AX,AX 
10A8    74 10                     JE          L$178 
10AA                          L$176:
10AA    89 C3                     MOV         BX,AX 
10AC    43                        INC         BX 
10AD    43                        INC         BX 
10AE    89 D1                     MOV         CX,DX 
10B0    9A 00 00 00 00            CALL        strcpy_ 
10B5    EB DB                     JMP         L$175 
10B7                          L$177:
10B7    E9 51 01                  JMP         L$196 
10BA                          L$178:
10BA    BB 5F 00                  MOV         BX,offset L$311 
10BD    B9 00 00                  MOV         CX,ImgNode_DATA2 
10C0    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
10C3    8C D2                     MOV         DX,SS 
10C5    9A 00 00 00 00            CALL        strstr_ 
10CA    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
10CD    89 D7                     MOV         DI,DX 
10CF    BB 64 00                  MOV         BX,offset L$312 
10D2    B9 00 00                  MOV         CX,ImgNode_DATA2 
10D5    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
10D8    8C D2                     MOV         DX,SS 
10DA    9A 00 00 00 00            CALL        strstr_ 
10DF    89 C6                     MOV         SI,AX 
10E1    89 46 CC                  MOV         word ptr -0x34[BP],AX 
10E4    85 D2                     TEST        DX,DX 
10E6    75 04                     JNE         L$179 
10E8    85 C0                     TEST        AX,AX 
10EA    74 06                     JE          L$180 
10EC                          L$179:
10EC    83 C6 03                  ADD         SI,0x0003 
10EF    89 76 CC                  MOV         word ptr -0x34[BP],SI 
10F2                          L$180:
10F2    85 FF                     TEST        DI,DI 
10F4    75 06                     JNE         L$181 
10F6    83 7E E2 00               CMP         word ptr -0x1e[BP],0x0000 
10FA    74 24                     JE          L$183 
10FC                          L$181:
10FC    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
10FF    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1102    76 1C                     JBE         L$183 
1104    89 7E E8                  MOV         word ptr -0x18[BP],DI 
1107    89 C6                     MOV         SI,AX 
1109    4E                        DEC         SI 
110A    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
110D                          L$182:
110D    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1111    76 0F                     JBE         L$184 
1113    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1116    74 0A                     JE          L$184 
1118    3B 76 CC                  CMP         SI,word ptr -0x34[BP] 
111B    76 05                     JBE         L$184 
111D    4E                        DEC         SI 
111E    EB ED                     JMP         L$182 
1120                          L$183:
1120    EB 6A                     JMP         L$188 
1122                          L$184:
1122    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
1125    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1128    75 06                     JNE         L$185 
112A    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
112E    77 33                     JA          L$187 
1130                          L$185:
1130    85 FF                     TEST        DI,DI 
1132    75 06                     JNE         L$186 
1134    83 7E E2 00               CMP         word ptr -0x1e[BP],0x0000 
1138    74 52                     JE          L$188 
113A                          L$186:
113A    8B 5E E2                  MOV         BX,word ptr -0x1e[BP] 
113D    83 C3 03                  ADD         BX,0x0003 
1140    89 F9                     MOV         CX,DI 
1142    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1145    89 FA                     MOV         DX,DI 
1147    9A 00 00 00 00            CALL        strcpy_ 
114C    BB 6D 00                  MOV         BX,offset L$314 
114F    B9 00 00                  MOV         CX,ImgNode_DATA2 
1152    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1155    8C D2                     MOV         DX,SS 
1157    9A 00 00 00 00            CALL        strstr_ 
115C    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
115F    89 D7                     MOV         DI,DX 
1161    EB CD                     JMP         L$185 
1163                          L$187:
1163    8B 5E E2                  MOV         BX,word ptr -0x1e[BP] 
1166    83 C3 03                  ADD         BX,0x0003 
1169    89 F9                     MOV         CX,DI 
116B    89 F0                     MOV         AX,SI 
116D    8C DA                     MOV         DX,DS 
116F    9A 00 00 00 00            CALL        strcpy_ 
1174    BB 68 00                  MOV         BX,offset L$313 
1177    B9 00 00                  MOV         CX,ImgNode_DATA2 
117A    89 F0                     MOV         AX,SI 
117C    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
117F    9A 00 00 00 00            CALL        strstr_ 
1184    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
1187    89 D7                     MOV         DI,DX 
1189    E9 66 FF                  JMP         L$180 
118C                          L$188:
118C    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
118F    8C 56 DE                  MOV         word ptr -0x22[BP],SS 
1192    16                        PUSH        SS 
1193    07                        POP         ES 
1194    EB 01                     JMP         L$190 
1196                          L$189:
1196    43                        INC         BX 
1197                          L$190:
1197    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
119A    80 3F 00                  CMP         byte ptr [BX],0x00 
119D    74 49                     JE          L$194 
119F    89 5E D0                  MOV         word ptr -0x30[BP],BX 
11A2    8C D9                     MOV         CX,DS 
11A4    8D 7E B0                  LEA         DI,-0x50[BP] 
11A7    16                        PUSH        SS 
11A8    1F                        POP         DS 
11A9    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
11AC    A5                        MOVSW       
11AD    A5                        MOVSW       
11AE    A4                        MOVSB       
11AF    8E D9                     MOV         DS,CX 
11B1    80 3F 26                  CMP         byte ptr [BX],0x26 
11B4    75 E0                     JNE         L$189 
11B6    31 F6                     XOR         SI,SI 
11B8    8E D9                     MOV         DS,CX 
11BA    EB 0F                     JMP         L$193 
11BC                          L$191:
11BC    30 E4                     XOR         AH,AH 
11BE    89 C2                     MOV         DX,AX 
11C0                          L$192:
11C0    3A 52 B0                  CMP         DL,byte ptr -0x50[BP+SI] 
11C3    75 D1                     JNE         L$189 
11C5    46                        INC         SI 
11C6    83 FE 04                  CMP         SI,0x0004 
11C9    7D 20                     JGE         L$195 
11CB                          L$193:
11CB    8B 7E D0                  MOV         DI,word ptr -0x30[BP] 
11CE    01 F7                     ADD         DI,SI 
11D0    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
11D3    84 C0                     TEST        AL,AL 
11D5    74 BF                     JE          L$189 
11D7    3C 41                     CMP         AL,0x41 
11D9    72 E1                     JB          L$191 
11DB    3C 5A                     CMP         AL,0x5a 
11DD    77 DD                     JA          L$191 
11DF    30 E4                     XOR         AH,AH 
11E1    89 C2                     MOV         DX,AX 
11E3    83 C2 20                  ADD         DX,0x0020 
11E6    EB D8                     JMP         L$192 
11E8                          L$194:
11E8    E9 E3 04                  JMP         L$267 
11EB                          L$195:
11EB    8D 4F 05                  LEA         CX,0x5[BX] 
11EE    89 C8                     MOV         AX,CX 
11F0    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
11F3    9A 00 00 00 00            CALL        strlen_ 
11F8    40                        INC         AX 
11F9    50                        PUSH        AX 
11FA    8D 47 01                  LEA         AX,0x1[BX] 
11FD    89 CB                     MOV         BX,CX 
11FF    8B 4E DE                  MOV         CX,word ptr -0x22[BP] 
1202    89 CA                     MOV         DX,CX 
1204    9A 00 00 00 00            CALL        memmove_ 
1209    EB 81                     JMP         L$188 
120B                          L$196:
120B    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
120E    80 3C 23                  CMP         byte ptr [SI],0x23 
1211    75 5B                     JNE         L$201 
1213    89 FB                     MOV         BX,DI 
1215    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
1218    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
121B    8C D2                     MOV         DX,SS 
121D    9A 00 00 00 00            CALL        strcpy_ 
1222    BB 23 00                  MOV         BX,0x0023 
1225    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1228    8C D2                     MOV         DX,SS 
122A    9A 00 00 00 00            CALL        strchr_ 
122F    89 C3                     MOV         BX,AX 
1231    85 D2                     TEST        DX,DX 
1233    75 04                     JNE         L$197 
1235    85 C0                     TEST        AX,AX 
1237    74 05                     JE          L$198 
1239                          L$197:
1239    8E DA                     MOV         DS,DX 
123B    C6 07 00                  MOV         byte ptr [BX],0x00 
123E                          L$198:
123E    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1241    8C D2                     MOV         DX,SS 
1243    9A 00 00 00 00            CALL        strlen_ 
1248    8C D2                     MOV         DX,SS 
124A    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
124D    89 F3                     MOV         BX,SI 
124F    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1252    9A 00 00 00 00            CALL        strcpy_ 
1257    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
125A    16                        PUSH        SS 
125B    1F                        POP         DS 
125C    EB 01                     JMP         L$200 
125E                          L$199:
125E    43                        INC         BX 
125F                          L$200:
125F    8A 07                     MOV         AL,byte ptr [BX] 
1261    84 C0                     TEST        AL,AL 
1263    74 0C                     JE          L$202 
1265    3C 5C                     CMP         AL,0x5c 
1267    75 F5                     JNE         L$199 
1269    C6 07 2F                  MOV         byte ptr [BX],0x2f 
126C    EB F0                     JMP         L$199 
126E                          L$201:
126E    E9 79 01                  JMP         L$222 
1271                          L$202:
1271    BB 5B 00                  MOV         BX,offset L$310 
1274    B9 00 00                  MOV         CX,ImgNode_DATA2 
1277    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
127A    8C D2                     MOV         DX,SS 
127C    9A 00 00 00 00            CALL        strstr_ 
1281    85 D2                     TEST        DX,DX 
1283    75 04                     JNE         L$203 
1285    85 C0                     TEST        AX,AX 
1287    74 0D                     JE          L$204 
1289                          L$203:
1289    89 C3                     MOV         BX,AX 
128B    43                        INC         BX 
128C    43                        INC         BX 
128D    89 D1                     MOV         CX,DX 
128F    9A 00 00 00 00            CALL        strcpy_ 
1294    EB DB                     JMP         L$202 
1296                          L$204:
1296    BB 5F 00                  MOV         BX,offset L$311 
1299    B9 00 00                  MOV         CX,ImgNode_DATA2 
129C    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
129F    8C D2                     MOV         DX,SS 
12A1    9A 00 00 00 00            CALL        strstr_ 
12A6    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
12A9    89 D7                     MOV         DI,DX 
12AB    BB 64 00                  MOV         BX,offset L$312 
12AE    B9 00 00                  MOV         CX,ImgNode_DATA2 
12B1    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
12B4    8C D2                     MOV         DX,SS 
12B6    9A 00 00 00 00            CALL        strstr_ 
12BB    89 C6                     MOV         SI,AX 
12BD    89 46 D6                  MOV         word ptr -0x2a[BP],AX 
12C0    85 D2                     TEST        DX,DX 
12C2    75 04                     JNE         L$205 
12C4    85 C0                     TEST        AX,AX 
12C6    74 06                     JE          L$206 
12C8                          L$205:
12C8    83 C6 03                  ADD         SI,0x0003 
12CB    89 76 D6                  MOV         word ptr -0x2a[BP],SI 
12CE                          L$206:
12CE    85 FF                     TEST        DI,DI 
12D0    75 06                     JNE         L$207 
12D2    83 7E E4 00               CMP         word ptr -0x1c[BP],0x0000 
12D6    74 24                     JE          L$209 
12D8                          L$207:
12D8    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
12DB    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
12DE    76 1C                     JBE         L$209 
12E0    89 7E E6                  MOV         word ptr -0x1a[BP],DI 
12E3    89 C6                     MOV         SI,AX 
12E5    4E                        DEC         SI 
12E6    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
12E9                          L$208:
12E9    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
12ED    76 0F                     JBE         L$210 
12EF    80 3C 2F                  CMP         byte ptr [SI],0x2f 
12F2    74 0A                     JE          L$210 
12F4    3B 76 D6                  CMP         SI,word ptr -0x2a[BP] 
12F7    76 05                     JBE         L$210 
12F9    4E                        DEC         SI 
12FA    EB ED                     JMP         L$208 
12FC                          L$209:
12FC    EB 6A                     JMP         L$214 
12FE                          L$210:
12FE    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1301    80 3C 2F                  CMP         byte ptr [SI],0x2f 
1304    75 06                     JNE         L$211 
1306    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
130A    77 33                     JA          L$213 
130C                          L$211:
130C    85 FF                     TEST        DI,DI 
130E    75 06                     JNE         L$212 
1310    83 7E E4 00               CMP         word ptr -0x1c[BP],0x0000 
1314    74 52                     JE          L$214 
1316                          L$212:
1316    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
1319    83 C3 03                  ADD         BX,0x0003 
131C    89 F9                     MOV         CX,DI 
131E    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
1321    89 FA                     MOV         DX,DI 
1323    9A 00 00 00 00            CALL        strcpy_ 
1328    BB 6D 00                  MOV         BX,offset L$314 
132B    B9 00 00                  MOV         CX,ImgNode_DATA2 
132E    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1331    8C D2                     MOV         DX,SS 
1333    9A 00 00 00 00            CALL        strstr_ 
1338    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
133B    89 D7                     MOV         DI,DX 
133D    EB CD                     JMP         L$211 
133F                          L$213:
133F    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
1342    83 C3 03                  ADD         BX,0x0003 
1345    89 F9                     MOV         CX,DI 
1347    89 F0                     MOV         AX,SI 
1349    8C DA                     MOV         DX,DS 
134B    9A 00 00 00 00            CALL        strcpy_ 
1350    BB 68 00                  MOV         BX,offset L$313 
1353    B9 00 00                  MOV         CX,ImgNode_DATA2 
1356    89 F0                     MOV         AX,SI 
1358    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
135B    9A 00 00 00 00            CALL        strstr_ 
1360    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
1363    89 D7                     MOV         DI,DX 
1365    E9 66 FF                  JMP         L$206 
1368                          L$214:
1368    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
136B    8C 56 E0                  MOV         word ptr -0x20[BP],SS 
136E    16                        PUSH        SS 
136F    07                        POP         ES 
1370    EB 01                     JMP         L$216 
1372                          L$215:
1372    43                        INC         BX 
1373                          L$216:
1373    8E 5E E0                  MOV         DS,word ptr -0x20[BP] 
1376    80 3F 00                  CMP         byte ptr [BX],0x00 
1379    74 4B                     JE          L$220 
137B    89 D9                     MOV         CX,BX 
137D    8C D8                     MOV         AX,DS 
137F    8C 5E D2                  MOV         word ptr -0x2e[BP],DS 
1382    8D 7E B6                  LEA         DI,-0x4a[BP] 
1385    16                        PUSH        SS 
1386    1F                        POP         DS 
1387    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
138A    A5                        MOVSW       
138B    A5                        MOVSW       
138C    A4                        MOVSB       
138D    8E D8                     MOV         DS,AX 
138F    80 3F 26                  CMP         byte ptr [BX],0x26 
1392    75 DE                     JNE         L$215 
1394    31 F6                     XOR         SI,SI 
1396    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
1399    EB 0F                     JMP         L$219 
139B                          L$217:
139B    30 E4                     XOR         AH,AH 
139D    89 C2                     MOV         DX,AX 
139F                          L$218:
139F    3A 52 B6                  CMP         DL,byte ptr -0x4a[BP+SI] 
13A2    75 CE                     JNE         L$215 
13A4    46                        INC         SI 
13A5    83 FE 04                  CMP         SI,0x0004 
13A8    7D 1F                     JGE         L$221 
13AA                          L$219:
13AA    89 CF                     MOV         DI,CX 
13AC    01 F7                     ADD         DI,SI 
13AE    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
13B1    84 C0                     TEST        AL,AL 
13B3    74 BD                     JE          L$215 
13B5    3C 41                     CMP         AL,0x41 
13B7    72 E2                     JB          L$217 
13B9    3C 5A                     CMP         AL,0x5a 
13BB    77 DE                     JA          L$217 
13BD    30 E4                     XOR         AH,AH 
13BF    89 C2                     MOV         DX,AX 
13C1    83 C2 20                  ADD         DX,0x0020 
13C4    EB D9                     JMP         L$218 
13C6                          L$220:
13C6    E9 05 03                  JMP         L$267 
13C9                          L$221:
13C9    8D 4F 05                  LEA         CX,0x5[BX] 
13CC    89 C8                     MOV         AX,CX 
13CE    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
13D1    9A 00 00 00 00            CALL        strlen_ 
13D6    40                        INC         AX 
13D7    50                        PUSH        AX 
13D8    8D 47 01                  LEA         AX,0x1[BX] 
13DB    89 CB                     MOV         BX,CX 
13DD    8B 4E E0                  MOV         CX,word ptr -0x20[BP] 
13E0    89 CA                     MOV         DX,CX 
13E2    9A 00 00 00 00            CALL        memmove_ 
13E7    E9 7E FF                  JMP         L$214 
13EA                          L$222:
13EA    BB 3F 00                  MOV         BX,0x003f 
13ED    89 F8                     MOV         AX,DI 
13EF    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
13F2    9A 00 00 00 00            CALL        strchr_ 
13F7    89 C1                     MOV         CX,AX 
13F9    85 D2                     TEST        DX,DX 
13FB    75 04                     JNE         L$223 
13FD    85 C0                     TEST        AX,AX 
13FF    74 3C                     JE          L$227 
1401                          L$223:
1401    BB 2F 00                  MOV         BX,0x002f 
1404    89 F8                     MOV         AX,DI 
1406    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1409    9A 00 00 00 00            CALL        strchr_ 
140E                          L$224:
140E    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1411    89 56 F8                  MOV         word ptr -0x8[BP],DX 
1414    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
1418    75 06                     JNE         L$225 
141A    83 7E F2 00               CMP         word ptr -0xe[BP],0x0000 
141E    74 3D                     JE          L$229 
1420                          L$225:
1420    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1423    40                        INC         AX 
1424    BB 2F 00                  MOV         BX,0x002f 
1427    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
142A    9A 00 00 00 00            CALL        strchr_ 
142F    85 D2                     TEST        DX,DX 
1431    75 04                     JNE         L$226 
1433    85 C0                     TEST        AX,AX 
1435    74 5E                     JE          L$232 
1437                          L$226:
1437    39 C8                     CMP         AX,CX 
1439    73 5A                     JAE         L$232 
143B    EB D1                     JMP         L$224 
143D                          L$227:
143D    BB 7B 00                  MOV         BX,offset L$317 
1440    B9 00 00                  MOV         CX,ImgNode_DATA2 
1443    89 F8                     MOV         AX,DI 
1445    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1448    9A 00 00 00 00            CALL        strstr_ 
144D    85 D2                     TEST        DX,DX 
144F    75 04                     JNE         L$228 
1451    85 C0                     TEST        AX,AX 
1453    74 0A                     JE          L$230 
1455                          L$228:
1455    05 03 00                  ADD         AX,0x0003 
1458    BB 2F 00                  MOV         BX,0x002f 
145B    EB 0A                     JMP         L$231 
145D                          L$229:
145D    EB 36                     JMP         L$232 
145F                          L$230:
145F    BB 2F 00                  MOV         BX,0x002f 
1462    89 F8                     MOV         AX,DI 
1464    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1467                          L$231:
1467    9A 00 00 00 00            CALL        strrchr_ 
146C    89 46 F2                  MOV         word ptr -0xe[BP],AX 
146F    89 56 F8                  MOV         word ptr -0x8[BP],DX 
1472    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
1476    75 1D                     JNE         L$232 
1478    83 7E F2 00               CMP         word ptr -0xe[BP],0x0000 
147C    75 17                     JNE         L$232 
147E    89 F8                     MOV         AX,DI 
1480    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1483    9A 00 00 00 00            CALL        strlen_ 
1488    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
148B    89 56 F8                  MOV         word ptr -0x8[BP],DX 
148E    89 FA                     MOV         DX,DI 
1490    01 C2                     ADD         DX,AX 
1492    89 56 F2                  MOV         word ptr -0xe[BP],DX 
1495                          L$232:
1495    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1498    80 3C 2F                  CMP         byte ptr [SI],0x2f 
149B    75 3C                     JNE         L$237 
149D    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
14A0                          L$233:
14A0    80 3C 2F                  CMP         byte ptr [SI],0x2f 
14A3    75 03                     JNE         L$234 
14A5    46                        INC         SI 
14A6    EB F8                     JMP         L$233 
14A8                          L$234:
14A8    BB 7F 00                  MOV         BX,offset L$318 
14AB    B9 00 00                  MOV         CX,ImgNode_DATA2 
14AE    89 F8                     MOV         AX,DI 
14B0    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
14B3    9A 00 00 00 00            CALL        strstr_ 
14B8    85 D2                     TEST        DX,DX 
14BA    75 04                     JNE         L$235 
14BC    85 C0                     TEST        AX,AX 
14BE    74 19                     JE          L$237 
14C0                          L$235:
14C0    05 03 00                  ADD         AX,0x0003 
14C3    BB 2F 00                  MOV         BX,0x002f 
14C6    9A 00 00 00 00            CALL        strchr_ 
14CB    85 D2                     TEST        DX,DX 
14CD    75 04                     JNE         L$236 
14CF    85 C0                     TEST        AX,AX 
14D1    74 06                     JE          L$237 
14D3                          L$236:
14D3    89 46 F2                  MOV         word ptr -0xe[BP],AX 
14D6    89 56 F8                  MOV         word ptr -0x8[BP],DX 
14D9                          L$237:
14D9    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
14DD    75 06                     JNE         L$238 
14DF    83 7E F2 00               CMP         word ptr -0xe[BP],0x0000 
14E3    74 3C                     JE          L$243 
14E5                          L$238:
14E5    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
14E8    16                        PUSH        SS 
14E9    1F                        POP         DS 
14EA    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
14ED    8E C1                     MOV         ES,CX 
14EF    EB 08                     JMP         L$240 
14F1                          L$239:
14F1    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
14F4    88 17                     MOV         byte ptr [BX],DL 
14F6    89 C3                     MOV         BX,AX 
14F8    47                        INC         DI 
14F9                          L$240:
14F9    8D 47 01                  LEA         AX,0x1[BX] 
14FC    3B 4E F8                  CMP         CX,word ptr -0x8[BP] 
14FF    75 F0                     JNE         L$239 
1501    3B 7E F2                  CMP         DI,word ptr -0xe[BP] 
1504    75 EB                     JNE         L$239 
1506    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1509    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
150C    89 C3                     MOV         BX,AX 
150E    8E C2                     MOV         ES,DX 
1510    EB 04                     JMP         L$242 
1512                          L$241:
1512    88 07                     MOV         byte ptr [BX],AL 
1514    43                        INC         BX 
1515    46                        INC         SI 
1516                          L$242:
1516    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
1519    84 C0                     TEST        AL,AL 
151B    75 F5                     JNE         L$241 
151D    88 07                     MOV         byte ptr [BX],AL 
151F    EB 1F                     JMP         L$244 
1521                          L$243:
1521    BB 83 00                  MOV         BX,offset L$319 
1524    B9 00 00                  MOV         CX,ImgNode_DATA2 
1527    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
152A    8C D2                     MOV         DX,SS 
152C    9A 00 00 00 00            CALL        strcpy_ 
1531    89 F3                     MOV         BX,SI 
1533    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1536    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
1539    8C D2                     MOV         DX,SS 
153B    9A 00 00 00 00            CALL        strcpy_ 
1540                          L$244:
1540    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1543    16                        PUSH        SS 
1544    1F                        POP         DS 
1545    EB 01                     JMP         L$246 
1547                          L$245:
1547    43                        INC         BX 
1548                          L$246:
1548    8A 07                     MOV         AL,byte ptr [BX] 
154A    84 C0                     TEST        AL,AL 
154C    74 09                     JE          L$247 
154E    3C 5C                     CMP         AL,0x5c 
1550    75 F5                     JNE         L$245 
1552    C6 07 2F                  MOV         byte ptr [BX],0x2f 
1555    EB F0                     JMP         L$245 
1557                          L$247:
1557    BB 5B 00                  MOV         BX,offset L$310 
155A    B9 00 00                  MOV         CX,ImgNode_DATA2 
155D    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1560    8C D2                     MOV         DX,SS 
1562    9A 00 00 00 00            CALL        strstr_ 
1567    85 D2                     TEST        DX,DX 
1569    75 04                     JNE         L$248 
156B    85 C0                     TEST        AX,AX 
156D    74 0D                     JE          L$249 
156F                          L$248:
156F    89 C3                     MOV         BX,AX 
1571    43                        INC         BX 
1572    43                        INC         BX 
1573    89 D1                     MOV         CX,DX 
1575    9A 00 00 00 00            CALL        strcpy_ 
157A    EB DB                     JMP         L$247 
157C                          L$249:
157C    BB 5F 00                  MOV         BX,offset L$311 
157F    B9 00 00                  MOV         CX,ImgNode_DATA2 
1582    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1585    8C D2                     MOV         DX,SS 
1587    9A 00 00 00 00            CALL        strstr_ 
158C    89 46 F4                  MOV         word ptr -0xc[BP],AX 
158F    89 D7                     MOV         DI,DX 
1591    BB 64 00                  MOV         BX,offset L$312 
1594    B9 00 00                  MOV         CX,ImgNode_DATA2 
1597    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
159A    8C D2                     MOV         DX,SS 
159C    9A 00 00 00 00            CALL        strstr_ 
15A1    89 C6                     MOV         SI,AX 
15A3    89 46 DA                  MOV         word ptr -0x26[BP],AX 
15A6    85 D2                     TEST        DX,DX 
15A8    75 04                     JNE         L$250 
15AA    85 C0                     TEST        AX,AX 
15AC    74 06                     JE          L$251 
15AE                          L$250:
15AE    83 C6 03                  ADD         SI,0x0003 
15B1    89 76 DA                  MOV         word ptr -0x26[BP],SI 
15B4                          L$251:
15B4    85 FF                     TEST        DI,DI 
15B6    75 06                     JNE         L$252 
15B8    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
15BC    74 24                     JE          L$254 
15BE                          L$252:
15BE    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
15C1    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
15C4    76 1C                     JBE         L$254 
15C6    89 7E EC                  MOV         word ptr -0x14[BP],DI 
15C9    89 C6                     MOV         SI,AX 
15CB    4E                        DEC         SI 
15CC    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
15CF                          L$253:
15CF    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
15D3    76 0F                     JBE         L$255 
15D5    80 3C 2F                  CMP         byte ptr [SI],0x2f 
15D8    74 0A                     JE          L$255 
15DA    3B 76 DA                  CMP         SI,word ptr -0x26[BP] 
15DD    76 05                     JBE         L$255 
15DF    4E                        DEC         SI 
15E0    EB ED                     JMP         L$253 
15E2                          L$254:
15E2    EB 6A                     JMP         L$259 
15E4                          L$255:
15E4    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
15E7    80 3C 2F                  CMP         byte ptr [SI],0x2f 
15EA    75 06                     JNE         L$256 
15EC    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
15F0    77 33                     JA          L$258 
15F2                          L$256:
15F2    85 FF                     TEST        DI,DI 
15F4    75 06                     JNE         L$257 
15F6    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
15FA    74 52                     JE          L$259 
15FC                          L$257:
15FC    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
15FF    83 C3 03                  ADD         BX,0x0003 
1602    89 F9                     MOV         CX,DI 
1604    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1607    89 FA                     MOV         DX,DI 
1609    9A 00 00 00 00            CALL        strcpy_ 
160E    BB 6D 00                  MOV         BX,offset L$314 
1611    B9 00 00                  MOV         CX,ImgNode_DATA2 
1614    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1617    8C D2                     MOV         DX,SS 
1619    9A 00 00 00 00            CALL        strstr_ 
161E    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1621    89 D7                     MOV         DI,DX 
1623    EB CD                     JMP         L$256 
1625                          L$258:
1625    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1628    83 C3 03                  ADD         BX,0x0003 
162B    89 F9                     MOV         CX,DI 
162D    89 F0                     MOV         AX,SI 
162F    8C DA                     MOV         DX,DS 
1631    9A 00 00 00 00            CALL        strcpy_ 
1636    BB 68 00                  MOV         BX,offset L$313 
1639    B9 00 00                  MOV         CX,ImgNode_DATA2 
163C    89 F0                     MOV         AX,SI 
163E    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
1641    9A 00 00 00 00            CALL        strstr_ 
1646    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1649    89 D7                     MOV         DI,DX 
164B    E9 66 FF                  JMP         L$251 
164E                          L$259:
164E    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
1651    8C 56 F0                  MOV         word ptr -0x10[BP],SS 
1654    16                        PUSH        SS 
1655    07                        POP         ES 
1656    EB 01                     JMP         L$261 
1658                          L$260:
1658    43                        INC         BX 
1659                          L$261:
1659    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
165C    80 3F 00                  CMP         byte ptr [BX],0x00 
165F    74 4B                     JE          L$265 
1661    89 D9                     MOV         CX,BX 
1663    8C D8                     MOV         AX,DS 
1665    8C 5E D4                  MOV         word ptr -0x2c[BP],DS 
1668    8D 7E C2                  LEA         DI,-0x3e[BP] 
166B    16                        PUSH        SS 
166C    1F                        POP         DS 
166D    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
1670    A5                        MOVSW       
1671    A5                        MOVSW       
1672    A4                        MOVSB       
1673    8E D8                     MOV         DS,AX 
1675    80 3F 26                  CMP         byte ptr [BX],0x26 
1678    75 DE                     JNE         L$260 
167A    31 F6                     XOR         SI,SI 
167C    8E 5E D4                  MOV         DS,word ptr -0x2c[BP] 
167F    EB 0F                     JMP         L$264 
1681                          L$262:
1681    30 E4                     XOR         AH,AH 
1683    89 C2                     MOV         DX,AX 
1685                          L$263:
1685    3A 52 C2                  CMP         DL,byte ptr -0x3e[BP+SI] 
1688    75 CE                     JNE         L$260 
168A    46                        INC         SI 
168B    83 FE 04                  CMP         SI,0x0004 
168E    7D 1E                     JGE         L$266 
1690                          L$264:
1690    89 CF                     MOV         DI,CX 
1692    01 F7                     ADD         DI,SI 
1694    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
1697    84 C0                     TEST        AL,AL 
1699    74 BD                     JE          L$260 
169B    3C 41                     CMP         AL,0x41 
169D    72 E2                     JB          L$262 
169F    3C 5A                     CMP         AL,0x5a 
16A1    77 DE                     JA          L$262 
16A3    30 E4                     XOR         AH,AH 
16A5    89 C2                     MOV         DX,AX 
16A7    83 C2 20                  ADD         DX,0x0020 
16AA    EB D9                     JMP         L$263 
16AC                          L$265:
16AC    EB 20                     JMP         L$267 
16AE                          L$266:
16AE    8D 4F 05                  LEA         CX,0x5[BX] 
16B1    89 C8                     MOV         AX,CX 
16B3    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
16B6    9A 00 00 00 00            CALL        strlen_ 
16BB    40                        INC         AX 
16BC    50                        PUSH        AX 
16BD    8D 47 01                  LEA         AX,0x1[BX] 
16C0    89 CB                     MOV         BX,CX 
16C2    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
16C5    89 CA                     MOV         DX,CX 
16C7    9A 00 00 00 00            CALL        memmove_ 
16CC    EB 80                     JMP         L$259 
16CE                          L$267:
16CE    BE 00 00                  MOV         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
16D1    8C D0                     MOV         AX,SS 
16D3    50                        PUSH        AX 
16D4    56                        PUSH        SI 
16D5    31 DB                     XOR         BX,BX 
16D7    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
16DA    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
16DD    9A 00 00 00 00            CALL        void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far *, int ) 
16E2    C5 5E FC                  LDS         BX,dword ptr -0x4[BP] 
16E5    C6 47 32 01               MOV         byte ptr 0x32[BX],0x01 
16E9    E9 AE F4                  JMP         L$119 

Routine Size: 2490 bytes,    Routine Base: ImgNode_TEXT + 0D32

16EC                          void far ImageNode::FinishContent( Node far *, LoadTask far & ):
16EC    56                        PUSH        SI 
16ED    55                        PUSH        BP 
16EE    89 E5                     MOV         BP,SP 
16F0    89 CE                     MOV         SI,CX 
16F2    85 C9                     TEST        CX,CX 
16F4    75 0E                     JNE         L$269 
16F6    85 DB                     TEST        BX,BX 
16F8    75 0A                     JNE         L$269 
16FA    EB 1C                     JMP         L$270 
16FC                          L$268:
16FC    89 F1                     MOV         CX,SI 
16FE    0E                        PUSH        CS 
16FF    E8 00 00                  CALL        void far ImageNode::ImageLoadError( Node far * ) 
1702    EB 14                     JMP         L$270 
1704                          L$269:
1704    8E D9                     MOV         DS,CX 
1706    8A 4F 32                  MOV         CL,byte ptr 0x32[BX] 
1709    80 F9 04                  CMP         CL,0x04 
170C    74 EE                     JE          L$268 
170E    80 F9 02                  CMP         CL,0x02 
1711    74 E9                     JE          L$268 
1713    80 F9 01                  CMP         CL,0x01 
1716    74 E4                     JE          L$268 
1718                          L$270:
1718    5D                        POP         BP 
1719    E9 82 F4                  JMP         L$120 

Routine Size: 48 bytes,    Routine Base: ImgNode_TEXT + 16EC

171C                          void far ImageNode::ImageLoadError( Node far * ):
171C    56                        PUSH        SI 
171D    57                        PUSH        DI 
171E    55                        PUSH        BP 
171F    89 E5                     MOV         BP,SP 
1721    83 EC 0A                  SUB         SP,0x000a 
1724    89 DF                     MOV         DI,BX 
1726    89 4E FC                  MOV         word ptr -0x4[BP],CX 
1729    89 DE                     MOV         SI,BX 
172B    8E D9                     MOV         DS,CX 
172D    89 4E FE                  MOV         word ptr -0x2[BP],CX 
1730    80 7D 32 06               CMP         byte ptr 0x32[DI],0x06 
1734    75 03                     JNE         L$271 
1736    E9 98 00                  JMP         L$276 
1739                          L$271:
1739    83 7D 14 00               CMP         word ptr 0x14[DI],0x0000 
173D    76 09                     JBE         L$272 
173F    83 7D 16 00               CMP         word ptr 0x16[DI],0x0000 
1743    76 03                     JBE         L$272 
1745    E9 82 00                  JMP         L$275 
1748                          L$272:
1748    36 C5 1E 10 00            LDS         BX,dword ptr SS:DataPack far Assets+0x10 
174D    8B 07                     MOV         AX,word ptr [BX] 
174F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1752    89 44 14                  MOV         word ptr 0x14[SI],AX 
1755    36 C5 1E 10 00            LDS         BX,dword ptr SS:DataPack far Assets+0x10 
175A    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
175D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1760    89 44 16                  MOV         word ptr 0x16[SI],AX 
1763    8B 5C 2E                  MOV         BX,word ptr 0x2e[SI] 
1766    8B 44 30                  MOV         AX,word ptr 0x30[SI] 
1769    85 C0                     TEST        AX,AX 
176B    75 04                     JNE         L$273 
176D    85 DB                     TEST        BX,BX 
176F    74 59                     JE          L$275 
1771                          L$273:
1771    89 C1                     MOV         CX,AX 
1773    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1776    8C D2                     MOV         DX,SS 
1778    9A 00 00 00 00            CALL        TextElement::Data far * far TextElement::Construct( Allocator far &, char const far * ) 
177D    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1780    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1783    85 D2                     TEST        DX,DX 
1785    75 04                     JNE         L$274 
1787    85 C0                     TEST        AX,AX 
1789    74 3F                     JE          L$275 
178B                          L$274:
178B    89 C3                     MOV         BX,AX 
178D    89 D1                     MOV         CX,DX 
178F    89 F8                     MOV         AX,DI 
1791    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1794    9A 00 00 00 00            CALL        void far Node::InsertSibling( Node far * ) 
1799    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
179C    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
179F    24 7F                     AND         AL,0x7f 
17A1    34 C0                     XOR         AL,0xc0 
17A3    04 40                     ADD         AL,0x40 
17A5    98                        CBW         
17A6    89 C3                     MOV         BX,AX 
17A8    D1 E3                     SHL         BX,0x01 
17AA    D1 E3                     SHL         BX,0x01 
17AC    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
17B1    8B 1D                     MOV         BX,word ptr [DI] 
17B3    89 5E F6                  MOV         word ptr -0xa[BP],BX 
17B6    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
17B9    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
17BC    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
17BF    89 F8                     MOV         AX,DI 
17C1    8C DA                     MOV         DX,DS 
17C3    8B 7E F6                  MOV         DI,word ptr -0xa[BP] 
17C6    26 FF 5D 10               CALL        dword ptr ES:0x10[DI] 
17CA                          L$275:
17CA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
17CD    C6 44 32 06               MOV         byte ptr 0x32[SI],0x06 
17D1                          L$276:
17D1    89 EC                     MOV         SP,BP 
17D3    5D                        POP         BP 
17D4    5F                        POP         DI 
17D5    5E                        POP         SI 
17D6    CB                        RETF        

Routine Size: 187 bytes,    Routine Base: ImgNode_TEXT + 171C

17D7                          bool far ImageNode::ParseContent( Node far *, char far *, int unsigned ):
17D7    56                        PUSH        SI 
17D8    57                        PUSH        DI 
17D9    55                        PUSH        BP 
17DA    89 E5                     MOV         BP,SP 
17DC    83 EC 16                  SUB         SP,0x0016 
17DF    89 C6                     MOV         SI,AX 
17E1    89 56 F6                  MOV         word ptr -0xa[BP],DX 
17E4    89 5E F4                  MOV         word ptr -0xc[BP],BX 
17E7    89 4E FA                  MOV         word ptr -0x6[BP],CX 
17EA    89 DF                     MOV         DI,BX 
17EC    8E D9                     MOV         DS,CX 
17EE    89 4E F8                  MOV         word ptr -0x8[BP],CX 
17F1    80 7F 32 01               CMP         byte ptr 0x32[BX],0x01 
17F5    75 50                     JNE         L$280 
17F7    83 7F 14 00               CMP         word ptr 0x14[BX],0x0000 
17FB    76 06                     JBE         L$277 
17FD    83 7F 16 00               CMP         word ptr 0x16[BX],0x0000 
1801    77 04                     JA          L$278 
1803                          L$277:
1803    B0 01                     MOV         AL,0x01 
1805    EB 02                     JMP         L$279 
1807                          L$278:
1807    30 C0                     XOR         AL,AL 
1809                          L$279:
1809    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
180C    36 8B 16 00 00            MOV         DX,word ptr SS:App far * far App::app 
1811    36 8B 1E 02 00            MOV         BX,word ptr SS:App far * far App::app+0x2 
1816    89 5E F0                  MOV         word ptr -0x10[BP],BX 
1819    81 C2 F8 21               ADD         DX,0x21f8 
181D    89 56 EC                  MOV         word ptr -0x14[BP],DX 
1820    36 8A 26 00 00            MOV         AH,byte ptr SS:AppConfig far App::config 
1825    80 E4 01                  AND         AH,0x01 
1828    75 20                     JNE         L$281 
182A    84 C0                     TEST        AL,AL 
182C    75 1C                     JNE         L$281 
182E    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1831    C6 45 32 02               MOV         byte ptr 0x32[DI],0x02 
1835    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1838    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
183B    89 F0                     MOV         AX,SI 
183D    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1840    0E                        PUSH        CS 
1841    E8 00 00                  CALL        void far ImageNode::FinishImageLoadSuccess( Node far * ) 
1844    E9 D8 EA                  JMP         L$63 
1847                          L$280:
1847    E9 B4 00                  JMP         L$288 
184A                          L$281:
184A    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
184E    24 01                     AND         AL,0x01 
1850    75 4C                     JNE         L$282 
1852    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
1856    74 46                     JE          L$282 
1858    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
185B    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
185E    89 F8                     MOV         AX,DI 
1860    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1863    E8 00 00                  CALL        bool far IsJpegLoad( ImageNode::Data far *, LoadTask far & ) 
1866    84 C0                     TEST        AL,AL 
1868    74 34                     JE          L$282 
186A    89 F0                     MOV         AX,SI 
186C    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
186F    0E                        PUSH        CS 
1870    E8 00 00                  CALL        void far ImageNode::ResetJpegDimensionScanner() 
1873    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1876    C6 45 32 02               MOV         byte ptr 0x32[DI],0x02 
187A    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
187D    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
1882    31 C0                     XOR         AX,AX 
1884    50                        PUSH        AX 
1885    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
1889    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
188E    05 22 1D                  ADD         AX,0x1d22 
1891    BB 8B 00                  MOV         BX,offset L$320 
1894    B9 00 00                  MOV         CX,ImgNode_DATA2 
1897    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
189C    EB 60                     JMP         L$288 
189E                          L$282:
189E    8B 5E EC                  MOV         BX,word ptr -0x14[BP] 
18A1    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
18A4    89 F8                     MOV         AX,DI 
18A6    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
18A9    E8 00 00                  CALL        ImageDecoder far * far CreateDecoderForImageLoad( ImageNode::Data far *, LoadTask far & ) 
18AC    85 D2                     TEST        DX,DX 
18AE    75 04                     JNE         L$283 
18B0    85 C0                     TEST        AX,AX 
18B2    74 2A                     JE          L$286 
18B4                          L$283:
18B4    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
18B7    84 C0                     TEST        AL,AL 
18B9    74 02                     JE          L$284 
18BB    B0 01                     MOV         AL,0x01 
18BD                          L$284:
18BD    30 E4                     XOR         AH,AH 
18BF    50                        PUSH        AX 
18C0    8D 5D 14                  LEA         BX,0x14[DI] 
18C3    9A 00 00 00 00            CALL        ImageDecoder far * far ImageDecoder::Get() 
18C8    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
18CB    9A 00 00 00 00            CALL        void far ImageDecoder::Begin( Image far *, bool ) 
18D0    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
18D4    74 04                     JE          L$285 
18D6    B0 02                     MOV         AL,0x02 
18D8    EB 16                     JMP         L$287 
18DA                          L$285:
18DA    B0 04                     MOV         AL,0x04 
18DC    EB 12                     JMP         L$287 
18DE                          L$286:
18DE    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
18E1    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
18E4    89 F0                     MOV         AX,SI 
18E6    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
18E9    0E                        PUSH        CS 
18EA    E8 00 00                  CALL        void far ImageNode::ImageLoadError( Node far * ) 
18ED    E9 2F EA                  JMP         L$63 
18F0                          L$287:
18F0    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
18F3    88 45 32                  MOV         byte ptr 0x32[DI],AL 
18F6    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
18F9    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
18FE                          L$288:
18FE    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
1902    24 01                     AND         AL,0x01 
1904    75 5B                     JNE         L$292 
1906    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1909    80 7D 32 02               CMP         byte ptr 0x32[DI],0x02 
190D    75 52                     JNE         L$292 
190F    FF 76 0E                  PUSH        word ptr 0xe[BP] 
1912    FF 76 0C                  PUSH        word ptr 0xc[BP] 
1915    FF 76 0A                  PUSH        word ptr 0xa[BP] 
1918    8D 5D 14                  LEA         BX,0x14[DI] 
191B    8C D9                     MOV         CX,DS 
191D    89 F0                     MOV         AX,SI 
191F    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1922    0E                        PUSH        CS 
1923    E8 00 00                  CALL        char unsigned far ImageNode::ScanJpegDimensions( Image far *, char unsigned far *, int unsigned ) 
1926    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
1929    3C 01                     CMP         AL,0x01 
192B    75 11                     JNE         L$289 
192D    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1930    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1933    89 F0                     MOV         AX,SI 
1935    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1938    0E                        PUSH        CS 
1939    E8 00 00                  CALL        void far ImageNode::FinishImageLoadSuccess( Node far * ) 
193C    EB 13                     JMP         L$290 
193E                          L$289:
193E    3C 02                     CMP         AL,0x02 
1940    75 0F                     JNE         L$290 
1942    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1945    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1948    89 F0                     MOV         AX,SI 
194A    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
194D    0E                        PUSH        CS 
194E    E8 00 00                  CALL        void far ImageNode::ImageLoadError( Node far * ) 
1951                          L$290:
1951    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
1955    75 05                     JNE         L$291 
1957    B0 01                     MOV         AL,0x01 
1959    E9 C5 E9                  JMP         L$64 
195C                          L$291:
195C    30 C0                     XOR         AL,AL 
195E    E9 C0 E9                  JMP         L$64 
1961                          L$292:
1961    9A 00 00 00 00            CALL        ImageDecoder far * far ImageDecoder::Get() 
1966    89 46 EA                  MOV         word ptr -0x16[BP],AX 
1969    89 56 EE                  MOV         word ptr -0x12[BP],DX 
196C    85 D2                     TEST        DX,DX 
196E    75 15                     JNE         L$293 
1970    85 C0                     TEST        AX,AX 
1972    75 11                     JNE         L$293 
1974    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1977    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
197A    89 F0                     MOV         AX,SI 
197C    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
197F    0E                        PUSH        CS 
1980    E8 00 00                  CALL        void far ImageNode::ImageLoadError( Node far * ) 
1983    EB D7                     JMP         L$291 
1985                          L$293:
1985    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
1988    80 7D 32 04               CMP         byte ptr 0x32[DI],0x04 
198C    75 5D                     JNE         L$295 
198E    36 8B 1E 00 00            MOV         BX,word ptr SS:App far * far App::app 
1993    36 8B 0E 02 00            MOV         CX,word ptr SS:App far * far App::app+0x2 
1998    89 4E F2                  MOV         word ptr -0xe[BP],CX 
199B    81 C3 F8 21               ADD         BX,0x21f8 
199F    89 D8                     MOV         AX,BX 
19A1    89 CA                     MOV         DX,CX 
19A3    9A 00 00 00 00            CALL        bool far LoadTask::IsDownloadComplete() 
19A8    84 C0                     TEST        AL,AL 
19AA    75 16                     JNE         L$294 
19AC    8E D9                     MOV         DS,CX 
19AE    80 BF 00 02 00            CMP         byte ptr 0x200[BX],0x00 
19B3    75 36                     JNE         L$295 
19B5    89 D8                     MOV         AX,BX 
19B7    89 CA                     MOV         DX,CX 
19B9    9A 00 00 00 00            CALL        bool far LoadTask::HasContent() 
19BE    84 C0                     TEST        AL,AL 
19C0    75 29                     JNE         L$295 
19C2                          L$294:
19C2    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
19C5    89 F8                     MOV         AX,DI 
19C7    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
19CA    E8 00 00                  CALL        bool far IsJpegLoad( ImageNode::Data far *, LoadTask far & ) 
19CD    84 C0                     TEST        AL,AL 
19CF    74 1A                     JE          L$295 
19D1    31 C0                     XOR         AX,AX 
19D3    50                        PUSH        AX 
19D4    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
19D8    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
19DD    05 22 1D                  ADD         AX,0x1d22 
19E0    BB A0 00                  MOV         BX,offset L$321 
19E3    B9 00 00                  MOV         CX,ImgNode_DATA2 
19E6    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
19EB                          L$295:
19EB    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
19EE    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
19F1    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
19F4    FF 76 0E                  PUSH        word ptr 0xe[BP] 
19F7    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
19FA    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
19FD    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
1A00    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
1A03    FF 1D                     CALL        dword ptr [DI] 
1A05    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
1A08    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
1A0B    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
1A0E    3C 02                     CMP         AL,0x02 
1A10    75 11                     JNE         L$296 
1A12    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1A15    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1A18    89 F0                     MOV         AX,SI 
1A1A    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1A1D    0E                        PUSH        CS 
1A1E    E8 00 00                  CALL        void far ImageNode::FinishImageLoadSuccess( Node far * ) 
1A21    EB 61                     JMP         L$299 
1A23                          L$296:
1A23    3C 04                     CMP         AL,0x04 
1A25    75 1C                     JNE         L$297 
1A27    31 C0                     XOR         AX,AX 
1A29    50                        PUSH        AX 
1A2A    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
1A2E    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
1A33    05 22 1D                  ADD         AX,0x1d22 
1A36    BB C2 00                  MOV         BX,offset L$322 
1A39    B9 00 00                  MOV         CX,ImgNode_DATA2 
1A3C    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
1A41    EB 32                     JMP         L$298 
1A43                          L$297:
1A43    3C 01                     CMP         AL,0x01 
1A45    75 2E                     JNE         L$298 
1A47    8B 7F 02                  MOV         DI,word ptr 0x2[BX] 
1A4A    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
1A4D    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
1A50    39 C7                     CMP         DI,AX 
1A52    7E 30                     JLE         L$299 
1A54    57                        PUSH        DI 
1A55    50                        PUSH        AX 
1A56    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
1A5A    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
1A5F    05 E0 02                  ADD         AX,0x02e0 
1A62    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1A65    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1A68    9A 00 00 00 00            CALL        void far PageRenderer::MarkNodeDirty( Node far *, int, int ) 
1A6D    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
1A70    89 7C 04                  MOV         word ptr 0x4[SI],DI 
1A73    EB 0F                     JMP         L$299 
1A75                          L$298:
1A75    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1A78    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
1A7B    89 F0                     MOV         AX,SI 
1A7D    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1A80    0E                        PUSH        CS 
1A81    E8 00 00                  CALL        void far ImageNode::ImageLoadError( Node far * ) 
1A84                          L$299:
1A84    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
1A87    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
1A8A    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
1A8D    3C 01                     CMP         AL,0x01 
1A8F    74 03                     JE          L$300 
1A91    E9 8B E8                  JMP         L$63 
1A94                          L$300:
1A94    E9 8A E8                  JMP         L$64 

Routine Size: 704 bytes,    Routine Base: ImgNode_TEXT + 17D7

No disassembly errors

List of external references

SYMBOL
-------
__I4D			0CAE 
__I4M			0C93 
App far * far App::app	0436 052F 0534 0578 0599 059E 068A 068F 06BA 0ACB 0B3F 0DDD 0E1D 0E22 0E44 0E49 180F 1814 1887 188C 1991 1996 19D6 19DB 1A2C 1A31 1A58 1A5D 
AppConfig far App::config
			0350 056F 0D62 0D99 1823 184C 1900 
bool far CanReuseImageState( ImageNode::Data far * )
			04A7 
bool far ImageNode::Data::IsBrokenImageWithoutDimensions()
			08F7 
bool far IsJpegLoad( ImageNode::Data far *, LoadTask far & )
			0346 1864 19CB 
bool far IsJpegSource( char const far * )
			012E 0D8F 0DAB 
bool far IsJpegStartOfFrameMarker( char unsigned )
			0259 
bool far LoadTask::HasContent()
			0E28 19BA 
bool far LoadTask::IsDownloadComplete()
			19A4 
bool far Node::IsChildOf( Node far * )
			0B5E 
bool far TryReuseImageContent( Node far * )
			0DC5 
char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]
			0FE2 11AA 1388 166E 
char unsigned far ImageNode::ScanJpegDimensions( Image far *, char unsigned far *, int unsigned )
			1924 
char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]
			0E60 0E68 
DataPack far Assets	08D2 08D6 08DD 08E1 0BB1 174B 1758 
ElementStyle const far & far Node::GetStyle()
			0AF2 
Font far * far Node::GetStyleFont()
			0AC0 
GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result
			0E6E 0EAA 0EB4 0ED1 0EF9 0F0E 0F38 0F47 0F64 0F8B 0FC5 1063 1072 107C 1099 10C1 10D6 1100 110F 112C 1153 118D 1219 1226 123F 124B 1258 1278 129D 12B2 12DC 12EB 1308 132F 1369 14E6 1528 1537 1541 155E 1583 1598 15C2 15D1 15EE 1615 164F 16CF 
ImageDecoder far * far CreateDecoderForImageLoad( ImageNode::Data far *, LoadTask far & )
			18AA 
ImageDecoder far * far ImageDecoder::Create( ImageDecoder::DecoderType )
			0363 
ImageDecoder far * far ImageDecoder::CreateFromExtension( char const far * )
			03EE 
ImageDecoder far * far ImageDecoder::Get()
			071A 18C4 1962 
ImageNode::Data far * far Allocator::Alloc<ImageNode::Data far >()
			0BCF 
int far Layout::CalculateHeight( ExplicitDimension )
			0C2F 
int far Layout::CalculateWidth( ExplicitDimension )
			0C05 
LinearAllocator far MemoryManager::pageAllocator
			1774 
memmove_		103D 1205 13E3 16C8 
Node far * far Node::GetNextInTree()
			0448 05BD 
NodeHandler far * far Node::nodeHandlers[]
			17AF 
strchr_			0E94 122B 13F3 140A 142B 14C7 
strcmp_			0499 060C 
strcpy_			0EAF 0EE9 0F80 0FA8 1068 1077 10B1 1148 1170 121E 1253 1290 1324 134C 152D 153C 1576 160A 1632 
strlen_			002D 102C 11F4 1244 13D2 1484 16B7 
strnicmp_		007C 009A 011D 03A8 03C0 
strrchr_		1468 
strstr_			0E7D 0ED6 0EFE 0F13 0F90 0FB8 104F 109E 10C6 10DB 1158 1180 127D 12A2 12B7 1334 135C 1449 14B4 1563 1588 159D 161A 1642 
TextElement::Data far * far TextElement::Construct( Allocator far &, char const far * )
			1779 
void (far * const far __vftbl[])()
			0159 015E 
void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType )
			1898 19E7 1A3D 
void far ImageDecoder::Begin( Image far *, bool )
			18CC 
void far ImageDecoder::CalculateImageDimensions( Image far *, int, int )
			02F7 
void far ImageNode::FinishImageLoadSuccess( Node far * )
			1842 193A 1A1F 
void far ImageNode::ImageLoadError( Node far * )
			0DBB 1700 18EB 194F 1981 1A82 
void far ImageNode::ResetJpegDimensionScanner()
			1871 
void far Layout::BreakNewLine()
			0CEF 
void far Layout::ProgressCursor( Node far *, int, int )
			0D2B 
void far Layout::RecalculateLayout()
			0585 
void far LoadTask::Load( HTTPRequest::RequestType, char const far *, HTTPOptions far *, int )
			16DE 
void far Node::InsertSibling( Node far * )
			1795 
void far PageRenderer::MarkNodeDirty( Node far *, int, int )
			0540 05A4 069B 1A69 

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
0009    69 6D 61 67 65 2F 6A 70 65 67 00 4A 50 45 47 20 image/jpeg.JPEG 
0019    64 69 6D 65 6E 73 69 6F 6E 73 20 6F 6B 20 73 72 dimensions ok sr
0029    63 3D 25 75 78 25 75 20 6F 75 74 3D 25 75 78 25 c=%ux%u out=%ux%
0039    75 20 6C 69 67 68 74 3D 31 00                   u light=1.
0043                          L$307:
0043    69 6D 61 67 65 2F 67 69 66 00                   image/gif.
004D                          L$308:
004D    69 6D 61 67 65 2F 70 6E 67 00                   image/png.
0057                          L$309:
0057    3A 2F 2F 00                                     ://.
005B                          L$310:
005B    2F 2E 2F 00                                     /./.
005F                          L$311:
005F    2F 2E 2E 2F 00                                  /../.
0064                          L$312:
0064    3A 2F 2F 00                                     ://.
0068                          L$313:
0068    2F 2E 2E 2F 00                                  /../.
006D                          L$314:
006D    2F 2E 2E 2F 00                                  /../.
0072                          L$315:
0072    2F 2F 00                                        //.
0075                          L$316:
0075    68 74 74 70 3A 00                               http:.
007B                          L$317:
007B    3A 2F 2F 00                                     ://.
007F                          L$318:
007F    3A 2F 2F 00                                     ://.
0083                          L$319:
0083    68 74 74 70 3A 2F 2F 00                         http://.
008B                          L$320:
008B    52 65 61 64 69 6E 67 20 4A 50 45 47 20 73 69 7A Reading JPEG siz
009B    65 2E 2E 2E 00                                  e....
00A0                          L$321:
00A0    4A 50 45 47 20 44 65 63 6F 64 65 20 28 50 72 65 JPEG Decode (Pre
00B0    73 73 20 45 53 43 20 74 6F 20 63 61 6E 63 65 6C ss ESC to cancel
00C0    29 00                                           ).
00C2                          L$322:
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
0012    75 04                     JNE         L$323 
0014    85 C0                     TEST        AX,AX 
0016    74 75                     JE          L$325 
0018                          L$323:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 38 00                  MOV         AX,0x0038 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    85 D2                     TEST        DX,DX 
0026    75 04                     JNE         L$324 
0028    85 C0                     TEST        AX,AX 
002A    74 65                     JE          L$326 
002C                          L$324:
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
008B    EB 04                     JMP         L$326 
008D                          L$325:
008D    31 C0                     XOR         AX,AX 
008F    31 D2                     XOR         DX,DX 
0091                          L$326:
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
0012    75 04                     JNE         L$327 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$328 
0018                          L$327:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$329 
0026                          L$328:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$329:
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
0012    75 04                     JNE         L$330 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$331 
0018                          L$330:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$332 
0026                          L$331:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$332:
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
			ImgNode_TEXT		00000BA2
bool far ImageNode::ParseContent( Node far *, char far *, int unsigned )
			ImgNode_TEXT		000017D7
bool far ImageNode::ShouldLoadDimensionsWhenImagesDisabled( Node far * )
			ImgNode_TEXT		00000BD3
char unsigned far ImageNode::ScanJpegDimensions( Image far *, char unsigned far *, int unsigned )
			ImgNode_TEXT		00000199
far ImageNode::ImageNode()
			ImgNode_TEXT		00000139
ImageNode::Data far * far ImageNode::Construct( Allocator far & )
			ImgNode_TEXT		00000BCE
void far ImageNode::BeginLayoutContext( Layout far &, Node far * )
			ImgNode_TEXT		00000BD6
void far ImageNode::Draw( DrawContext far &, Node far * )
			ImgNode_TEXT		000006A1
void far ImageNode::FinishContent( Node far *, LoadTask far & )
			ImgNode_TEXT		000016EC
void far ImageNode::FinishImageLoadSuccess( Node far * )
			ImgNode_TEXT		00000546
void far ImageNode::GenerateLayout( Layout far &, Node far * )
			ImgNode_TEXT		00000C44
void far ImageNode::ImageLoadError( Node far * )
			ImgNode_TEXT		0000171C
void far ImageNode::LoadContent( Node far *, LoadTask far & )
			ImgNode_TEXT		00000D32
void far ImageNode::ResetJpegDimensionScanner()
			ImgNode_TEXT		00000162
