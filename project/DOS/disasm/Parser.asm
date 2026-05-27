Module: F:\DOS\MICROWEB\dev\src\Parser.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Parser_TEXT BYTE USE16 00001DCB bytes
0000                          far HTMLParser::HTMLParser( Page far & ):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    89 C6                     MOV         SI,AX 
0004    8E DA                     MOV         DS,DX 
0006    89 1C                     MOV         word ptr [SI],BX 
0008    89 4C 02                  MOV         word ptr 0x2[SI],CX 
000B    C6 44 04 00               MOV         byte ptr 0x4[SI],0x00 
000F    C7 84 06 0A 00 00         MOV         word ptr 0xa06[SI],0x0000 
0015    81 C6 0A 0A               ADD         SI,0x0a0a 
0019    C7 44 16 00 00            MOV         word ptr 0x16[SI],offset LinearAllocator far MemoryManager::pageAllocator 
001E    8C 54 18                  MOV         word ptr 0x18[SI],SS 
0021    89 54 02                  MOV         word ptr 0x2[SI],DX 
0024    8D 5C 04                  LEA         BX,0x4[SI] 
0027    89 1C                     MOV         word ptr [SI],BX 
0029    8E 44 02                  MOV         ES,word ptr 0x2[SI] 
002C    26 C7 47 0E 00 00         MOV         word ptr ES:0xe[BX],0x0000 
0032    26 C7 47 10 00 00         MOV         word ptr ES:0x10[BX],0x0000 
0038    8B 3C                     MOV         DI,word ptr [SI] 
003A    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
003D    26 8B 4F 0E               MOV         CX,word ptr ES:0xe[BX] 
0041    26 8B 5F 10               MOV         BX,word ptr ES:0x10[BX] 
0045    8E C2                     MOV         ES,DX 
0047    26 89 4D 0A               MOV         word ptr ES:0xa[DI],CX 
004B    26 89 5D 0C               MOV         word ptr ES:0xc[DI],BX 
004F    81 EE 0A 0A               SUB         SI,0x0a0a 
0053    C7 84 24 0A 00 00         MOV         word ptr 0xa24[SI],0x0000 
0059    C6 84 26 0A 00            MOV         byte ptr 0xa26[SI],0x00 
005E    C7 84 30 0A 00 00         MOV         word ptr 0xa30[SI],0x0000 
0064    89 F0                     MOV         AX,SI 
0066    8C DA                     MOV         DX,DS 
0068    5F                        POP         DI 
0069    5E                        POP         SI 
006A    CB                        RETF        

Routine Size: 107 bytes,    Routine Base: Parser_TEXT + 0000

006B                          void far HTMLParser::Reset():
006B    53                        PUSH        BX 
006C    51                        PUSH        CX 
006D    56                        PUSH        SI 
006E    57                        PUSH        DI 
006F    55                        PUSH        BP 
0070    89 E5                     MOV         BP,SP 
0072    50                        PUSH        AX 
0073    89 C6                     MOV         SI,AX 
0075    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0078    8E DA                     MOV         DS,DX 
007A    C6 44 04 00               MOV         byte ptr 0x4[SI],0x00 
007E    C7 84 06 0A 00 00         MOV         word ptr 0xa06[SI],0x0000 
0084    C7 84 30 0A 00 00         MOV         word ptr 0xa30[SI],0x0000 
008A    31 DB                     XOR         BX,BX 
008C    0E                        PUSH        CS 
008D    E8 00 00                  CALL        void far HTMLParser::SetTextEncoding( TextEncoding::Type ) 
0090    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0093    8D 9C 0A 0A               LEA         BX,0xa0a[SI] 
0097    8C 5F 02                  MOV         word ptr 0x2[BX],DS 
009A    89 F0                     MOV         AX,SI 
009C    05 0E 0A                  ADD         AX,0x0a0e 
009F    89 07                     MOV         word ptr [BX],AX 
00A1    89 C7                     MOV         DI,AX 
00A3    8E 47 02                  MOV         ES,word ptr 0x2[BX] 
00A6    26 C7 45 0E 00 00         MOV         word ptr ES:0xe[DI],0x0000 
00AC    26 C7 45 10 00 00         MOV         word ptr ES:0x10[DI],0x0000 
00B2    C5 0F                     LDS         CX,dword ptr [BX] 
00B4    26 8B 55 0E               MOV         DX,word ptr ES:0xe[DI] 
00B8    26 8B 45 10               MOV         AX,word ptr ES:0x10[DI] 
00BC    89 CB                     MOV         BX,CX 
00BE    89 57 0A                  MOV         word ptr 0xa[BX],DX 
00C1    89 47 0C                  MOV         word ptr 0xc[BX],AX 
00C4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
00C7    C7 84 24 0A FF FF         MOV         word ptr 0xa24[SI],0xffff 
00CD    31 C0                     XOR         AX,AX 
00CF    50                        PUSH        AX 
00D0    50                        PUSH        AX 
00D1    C5 1C                     LDS         BX,dword ptr [SI] 
00D3    8B 97 5A 02               MOV         DX,word ptr 0x25a[BX] 
00D7    8B 8F 5C 02               MOV         CX,word ptr 0x25c[BX] 
00DB    89 D3                     MOV         BX,DX 
00DD    89 F0                     MOV         AX,SI 
00DF    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
00E2    0E                        PUSH        CS 
00E3    E8 00 00                  CALL        void far HTMLParser::PushContext( Node far *, HTMLTagHandler const far * ) 
00E6                          L$1:
00E6    89 EC                     MOV         SP,BP 
00E8    5D                        POP         BP 
00E9                          L$2:
00E9    5F                        POP         DI 
00EA                          L$3:
00EA    5E                        POP         SI 
00EB    59                        POP         CX 
00EC    5B                        POP         BX 
00ED    CB                        RETF        

Routine Size: 131 bytes,    Routine Base: Parser_TEXT + 006B

00EE                          HTMLParseContext far * far HTMLParser::FindContextInStack( Node::Type ):
00EE    51                        PUSH        CX 
00EF    56                        PUSH        SI 
00F0    89 C6                     MOV         SI,AX 
00F2    8E DA                     MOV         DS,DX 
00F4    88 DA                     MOV         DL,BL 
00F6    8B 9C 0A 0A               MOV         BX,word ptr 0xa0a[SI] 
00FA    8B 8C 0C 0A               MOV         CX,word ptr 0xa0c[SI] 
00FE    EB 09                     JMP         L$5 
0100                          L$4:
0100    8E D9                     MOV         DS,CX 
0102    C5 47 0E                  LDS         AX,dword ptr 0xe[BX] 
0105    89 C3                     MOV         BX,AX 
0107    8C D9                     MOV         CX,DS 
0109                          L$5:
0109    85 C9                     TEST        CX,CX 
010B    75 04                     JNE         L$6 
010D    85 DB                     TEST        BX,BX 
010F    74 25                     JE          L$8 
0111                          L$6:
0111    8E D9                     MOV         DS,CX 
0113    8B 07                     MOV         AX,word ptr [BX] 
0115    8B 77 02                  MOV         SI,word ptr 0x2[BX] 
0118    85 F6                     TEST        SI,SI 
011A    75 04                     JNE         L$7 
011C    85 C0                     TEST        AX,AX 
011E    74 E0                     JE          L$4 
0120                          L$7:
0120    89 C6                     MOV         SI,AX 
0122    8E 5F 02                  MOV         DS,word ptr 0x2[BX] 
0125    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
0128    24 7F                     AND         AL,0x7f 
012A    34 C0                     XOR         AL,0xc0 
012C    04 40                     ADD         AL,0x40 
012E    38 D0                     CMP         AL,DL 
0130    75 CE                     JNE         L$4 
0132    89 CA                     MOV         DX,CX 
0134    EB 04                     JMP         L$9 
0136                          L$8:
0136    31 DB                     XOR         BX,BX 
0138    31 D2                     XOR         DX,DX 
013A                          L$9:
013A    89 D8                     MOV         AX,BX 
013C    5E                        POP         SI 
013D    59                        POP         CX 
013E    CB                        RETF        
013F                          bool far IsTagName( HTMLTagHandler const far *, char const far * ):
013F    56                        PUSH        SI 
0140    57                        PUSH        DI 
0141    89 C6                     MOV         SI,AX 
0143    89 D7                     MOV         DI,DX 
0145    85 D2                     TEST        DX,DX 
0147    75 04                     JNE         L$10 
0149    85 C0                     TEST        AX,AX 
014B    74 22                     JE          L$12 
014D                          L$10:
014D    8E DA                     MOV         DS,DX 
014F    8B 14                     MOV         DX,word ptr [SI] 
0151    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
0154    85 C0                     TEST        AX,AX 
0156    75 04                     JNE         L$11 
0158    85 D2                     TEST        DX,DX 
015A    74 13                     JE          L$12 
015C                          L$11:
015C    89 D0                     MOV         AX,DX 
015E    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
0161    9A 00 00 00 00            CALL        stricmp_ 
0166    85 C0                     TEST        AX,AX 
0168    75 05                     JNE         L$12 
016A    B0 01                     MOV         AL,0x01 
016C    5F                        POP         DI 
016D    5E                        POP         SI 
016E    C3                        RET         
016F                          L$12:
016F    30 C0                     XOR         AL,AL 
0171    5F                        POP         DI 
0172    5E                        POP         SI 
0173    C3                        RET         

Routine Size: 134 bytes,    Routine Base: Parser_TEXT + 00EE

0174                          void far HTMLParser::AutoCloseDefinitionItemBeforeOpen( char const far * ):
0174    56                        PUSH        SI 
0175    57                        PUSH        DI 
0176    55                        PUSH        BP 
0177    89 E5                     MOV         BP,SP 
0179    50                        PUSH        AX 
017A    50                        PUSH        AX 
017B    50                        PUSH        AX 
017C    52                        PUSH        DX 
017D    89 DE                     MOV         SI,BX 
017F    89 CF                     MOV         DI,CX 
0181    BB 00 00                  MOV         BX,offset L$358 
0184    B9 00 00                  MOV         CX,Parser_DATA2 
0187    89 F0                     MOV         AX,SI 
0189    89 FA                     MOV         DX,DI 
018B    9A 00 00 00 00            CALL        stricmp_ 
0190    85 C0                     TEST        AX,AX 
0192    74 13                     JE          L$13 
0194    BB 03 00                  MOV         BX,offset L$359 
0197    B9 00 00                  MOV         CX,Parser_DATA2 
019A    89 F0                     MOV         AX,SI 
019C    89 FA                     MOV         DX,DI 
019E    9A 00 00 00 00            CALL        stricmp_ 
01A3    85 C0                     TEST        AX,AX 
01A5    75 10                     JNE         L$14 
01A7                          L$13:
01A7    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
01AA    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
01AD    8B B7 0A 0A               MOV         SI,word ptr 0xa0a[BX] 
01B1    8B 87 0C 0A               MOV         AX,word ptr 0xa0c[BX] 
01B5    EB 0E                     JMP         L$16 
01B7                          L$14:
01B7    E9 71 00                  JMP         L$20 
01BA                          L$15:
01BA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01BD    8B 54 0E                  MOV         DX,word ptr 0xe[SI] 
01C0    8B 44 10                  MOV         AX,word ptr 0x10[SI] 
01C3    89 D6                     MOV         SI,DX 
01C5                          L$16:
01C5    89 46 FE                  MOV         word ptr -0x2[BP],AX 
01C8    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
01CB    85 C0                     TEST        AX,AX 
01CD    75 04                     JNE         L$17 
01CF    85 F6                     TEST        SI,SI 
01D1    74 58                     JE          L$20 
01D3                          L$17:
01D3    8E D8                     MOV         DS,AX 
01D5    8B 7C 04                  MOV         DI,word ptr 0x4[SI] 
01D8    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
01DB    89 46 FC                  MOV         word ptr -0x4[BP],AX 
01DE    85 C0                     TEST        AX,AX 
01E0    75 04                     JNE         L$18 
01E2    85 FF                     TEST        DI,DI 
01E4    74 D4                     JE          L$15 
01E6                          L$18:
01E6    BB 06 00                  MOV         BX,offset L$360 
01E9    B9 00 00                  MOV         CX,Parser_DATA2 
01EC    89 F8                     MOV         AX,DI 
01EE    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
01F1    E8 00 00                  CALL        bool far IsTagName( HTMLTagHandler const far *, char const far * ) 
01F4    84 C0                     TEST        AL,AL 
01F6    75 33                     JNE         L$20 
01F8    BB 09 00                  MOV         BX,offset L$361 
01FB    B9 00 00                  MOV         CX,Parser_DATA2 
01FE    89 F8                     MOV         AX,DI 
0200    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0203    E8 00 00                  CALL        bool far IsTagName( HTMLTagHandler const far *, char const far * ) 
0206    84 C0                     TEST        AL,AL 
0208    75 12                     JNE         L$19 
020A    BB 0C 00                  MOV         BX,offset L$362 
020D    B9 00 00                  MOV         CX,Parser_DATA2 
0210    89 F8                     MOV         AX,DI 
0212    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0215    E8 00 00                  CALL        bool far IsTagName( HTMLTagHandler const far *, char const far * ) 
0218    84 C0                     TEST        AL,AL 
021A    74 9E                     JE          L$15 
021C                          L$19:
021C    89 FB                     MOV         BX,DI 
021E    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0221    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0224    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0227    0E                        PUSH        CS 
0228    E8 00 00                  CALL        void far HTMLParser::PopContext( HTMLTagHandler const far * ) 
022B                          L$20:
022B    89 EC                     MOV         SP,BP 
022D    5D                        POP         BP 
022E    5F                        POP         DI 
022F    5E                        POP         SI 
0230    CB                        RETF        

Routine Size: 189 bytes,    Routine Base: Parser_TEXT + 0174

0231                          void far HTMLParser::AutoCloseListItemBeforeOpen( char const far * ):
0231    56                        PUSH        SI 
0232    57                        PUSH        DI 
0233    55                        PUSH        BP 
0234    89 E5                     MOV         BP,SP 
0236    50                        PUSH        AX 
0237    50                        PUSH        AX 
0238    50                        PUSH        AX 
0239    52                        PUSH        DX 
023A    89 D8                     MOV         AX,BX 
023C    89 CA                     MOV         DX,CX 
023E    BB 0F 00                  MOV         BX,offset L$363 
0241    B9 00 00                  MOV         CX,Parser_DATA2 
0244    9A 00 00 00 00            CALL        stricmp_ 
0249    85 C0                     TEST        AX,AX 
024B    75 DE                     JNE         L$20 
024D    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0250    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0253    8B B7 0A 0A               MOV         SI,word ptr 0xa0a[BX] 
0257    8B 87 0C 0A               MOV         AX,word ptr 0xa0c[BX] 
025B    EB 0B                     JMP         L$22 
025D                          L$21:
025D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0260    8B 54 0E                  MOV         DX,word ptr 0xe[SI] 
0263    8B 44 10                  MOV         AX,word ptr 0x10[SI] 
0266    89 D6                     MOV         SI,DX 
0268                          L$22:
0268    89 46 FE                  MOV         word ptr -0x2[BP],AX 
026B    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
026E    85 C0                     TEST        AX,AX 
0270    75 04                     JNE         L$23 
0272    85 F6                     TEST        SI,SI 
0274    74 B5                     JE          L$20 
0276                          L$23:
0276    8E D8                     MOV         DS,AX 
0278    8B 7C 04                  MOV         DI,word ptr 0x4[SI] 
027B    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
027E    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0281    85 C0                     TEST        AX,AX 
0283    75 04                     JNE         L$24 
0285    85 FF                     TEST        DI,DI 
0287    74 D4                     JE          L$21 
0289                          L$24:
0289    BB 12 00                  MOV         BX,offset L$364 
028C    B9 00 00                  MOV         CX,Parser_DATA2 
028F    89 F8                     MOV         AX,DI 
0291    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0294    E8 00 00                  CALL        bool far IsTagName( HTMLTagHandler const far *, char const far * ) 
0297    84 C0                     TEST        AL,AL 
0299    75 90                     JNE         L$20 
029B    BB 15 00                  MOV         BX,offset L$365 
029E    B9 00 00                  MOV         CX,Parser_DATA2 
02A1    89 F8                     MOV         AX,DI 
02A3    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
02A6    E8 00 00                  CALL        bool far IsTagName( HTMLTagHandler const far *, char const far * ) 
02A9    84 C0                     TEST        AL,AL 
02AB    74 03                     JE          L$26 
02AD                          L$25:
02AD    E9 7B FF                  JMP         L$20 
02B0                          L$26:
02B0    BB 18 00                  MOV         BX,offset L$366 
02B3    B9 00 00                  MOV         CX,Parser_DATA2 
02B6    89 F8                     MOV         AX,DI 
02B8    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
02BB    E8 00 00                  CALL        bool far IsTagName( HTMLTagHandler const far *, char const far * ) 
02BE    84 C0                     TEST        AL,AL 
02C0    74 9B                     JE          L$21 
02C2    E9 57 FF                  JMP         L$19 

Routine Size: 148 bytes,    Routine Base: Parser_TEXT + 0231

02C5                          void far HTMLParser::AutoCloseParagraphBeforeOpen( char const far * ):
02C5    56                        PUSH        SI 
02C6    57                        PUSH        DI 
02C7    55                        PUSH        BP 
02C8    89 E5                     MOV         BP,SP 
02CA    83 EC 08                  SUB         SP,0x0008 
02CD    50                        PUSH        AX 
02CE    52                        PUSH        DX 
02CF    89 DF                     MOV         DI,BX 
02D1    89 4E FC                  MOV         word ptr -0x4[BP],CX 
02D4    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
02D8    31 F6                     XOR         SI,SI 
02DA    EB 06                     JMP         L$28 
02DC                          L$27:
02DC    46                        INC         SI 
02DD    83 FE 11                  CMP         SI,0x0011 
02E0    7D 22                     JGE         L$29 
02E2                          L$28:
02E2    89 F3                     MOV         BX,SI 
02E4    D1 E3                     SHL         BX,0x01 
02E6    D1 E3                     SHL         BX,0x01 
02E8    36 8B 87 00 00            MOV         AX,word ptr SS:char const far * far HTMLParser::void far AutoCloseParagraphBeforeOpen( char const far * )::.0::blockTags[][BX] 
02ED    36 8B 8F 02 00            MOV         CX,word ptr SS:char const far * far HTMLParser::void far AutoCloseParagraphBeforeOpen( char const far * )::.0::blockTags[]+0x2[BX] 
02F2    89 C3                     MOV         BX,AX 
02F4    89 F8                     MOV         AX,DI 
02F6    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
02F9    9A 00 00 00 00            CALL        stricmp_ 
02FE    85 C0                     TEST        AX,AX 
0300    75 DA                     JNE         L$27 
0302    EB 06                     JMP         L$30 
0304                          L$29:
0304    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
0308    74 A3                     JE          L$25 
030A                          L$30:
030A    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
030D    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
0310    8B B7 0A 0A               MOV         SI,word ptr 0xa0a[BX] 
0314    8B 87 0C 0A               MOV         AX,word ptr 0xa0c[BX] 
0318    EB 0B                     JMP         L$32 
031A                          L$31:
031A    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
031D    8B 5C 0E                  MOV         BX,word ptr 0xe[SI] 
0320    8B 44 10                  MOV         AX,word ptr 0x10[SI] 
0323    89 DE                     MOV         SI,BX 
0325                          L$32:
0325    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0328    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
032B    85 C0                     TEST        AX,AX 
032D    75 07                     JNE         L$34 
032F    85 F6                     TEST        SI,SI 
0331    75 03                     JNE         L$34 
0333                          L$33:
0333    E9 F5 FE                  JMP         L$20 
0336                          L$34:
0336    8E D8                     MOV         DS,AX 
0338    8B 7C 04                  MOV         DI,word ptr 0x4[SI] 
033B    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
033E    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0341    85 C0                     TEST        AX,AX 
0343    75 04                     JNE         L$35 
0345    85 FF                     TEST        DI,DI 
0347    74 D1                     JE          L$31 
0349                          L$35:
0349    BB 60 00                  MOV         BX,offset L$384 
034C    B9 00 00                  MOV         CX,Parser_DATA2 
034F    89 F8                     MOV         AX,DI 
0351    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0354    E8 00 00                  CALL        bool far IsTagName( HTMLTagHandler const far *, char const far * ) 
0357    84 C0                     TEST        AL,AL 
0359    74 11                     JE          L$36 
035B    89 FB                     MOV         BX,DI 
035D    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
0360    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0363    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
0366    0E                        PUSH        CS 
0367    E8 00 00                  CALL        void far HTMLParser::PopContext( HTMLTagHandler const far * ) 
036A    EB C7                     JMP         L$33 
036C                          L$36:
036C    BB 62 00                  MOV         BX,offset L$385 
036F    B9 00 00                  MOV         CX,Parser_DATA2 
0372    89 F8                     MOV         AX,DI 
0374    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0377    E8 00 00                  CALL        bool far IsTagName( HTMLTagHandler const far *, char const far * ) 
037A    84 C0                     TEST        AL,AL 
037C    75 B5                     JNE         L$33 
037E    BB 67 00                  MOV         BX,offset L$386 
0381    B9 00 00                  MOV         CX,Parser_DATA2 
0384    89 F8                     MOV         AX,DI 
0386    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0389    E8 00 00                  CALL        bool far IsTagName( HTMLTagHandler const far *, char const far * ) 
038C    84 C0                     TEST        AL,AL 
038E    75 A3                     JNE         L$33 
0390    BB 6C 00                  MOV         BX,offset L$387 
0393    B9 00 00                  MOV         CX,Parser_DATA2 
0396    89 F8                     MOV         AX,DI 
0398    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
039B    E8 00 00                  CALL        bool far IsTagName( HTMLTagHandler const far *, char const far * ) 
039E    84 C0                     TEST        AL,AL 
03A0    75 91                     JNE         L$33 
03A2    BB 6F 00                  MOV         BX,offset L$388 
03A5    B9 00 00                  MOV         CX,Parser_DATA2 
03A8    89 F8                     MOV         AX,DI 
03AA    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
03AD    E8 00 00                  CALL        bool far IsTagName( HTMLTagHandler const far *, char const far * ) 
03B0    84 C0                     TEST        AL,AL 
03B2    75 03                     JNE         L$37 
03B4    E9 63 FF                  JMP         L$31 
03B7                          L$37:
03B7    E9 71 FE                  JMP         L$20 

Routine Size: 245 bytes,    Routine Base: Parser_TEXT + 02C5

03BA                          void far HTMLParser::AutoCloseOptionalTagsBeforeOpen( char const far * ):
03BA    56                        PUSH        SI 
03BB    57                        PUSH        DI 
03BC    55                        PUSH        BP 
03BD    89 E5                     MOV         BP,SP 
03BF    50                        PUSH        AX 
03C0    50                        PUSH        AX 
03C1    89 C7                     MOV         DI,AX 
03C3    89 56 FC                  MOV         word ptr -0x4[BP],DX 
03C6    89 DE                     MOV         SI,BX 
03C8    89 4E FE                  MOV         word ptr -0x2[BP],CX 
03CB    85 C9                     TEST        CX,CX 
03CD    75 07                     JNE         L$39 
03CF    85 DB                     TEST        BX,BX 
03D1    75 03                     JNE         L$39 
03D3                          L$38:
03D3    E9 55 FE                  JMP         L$20 
03D6                          L$39:
03D6    8E D9                     MOV         DS,CX 
03D8    80 3C 00                  CMP         byte ptr [SI],0x00 
03DB    74 F6                     JE          L$38 
03DD    8E DA                     MOV         DS,DX 
03DF    83 BD 24 0A 00            CMP         word ptr 0xa24[DI],0x0000 
03E4    7C ED                     JL          L$38 
03E6    0E                        PUSH        CS 
03E7    E8 00 00                  CALL        void far HTMLParser::AutoCloseDefinitionItemBeforeOpen( char const far * ) 
03EA    89 F3                     MOV         BX,SI 
03EC    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
03EF    89 F8                     MOV         AX,DI 
03F1    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
03F4    0E                        PUSH        CS 
03F5    E8 00 00                  CALL        void far HTMLParser::AutoCloseListItemBeforeOpen( char const far * ) 
03F8    89 F3                     MOV         BX,SI 
03FA    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
03FD    89 F8                     MOV         AX,DI 
03FF    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0402    0E                        PUSH        CS 
0403    E8 00 00                  CALL        void far HTMLParser::AutoCloseParagraphBeforeOpen( char const far * ) 
0406    EB CB                     JMP         L$38 

Routine Size: 78 bytes,    Routine Base: Parser_TEXT + 03BA

0408                          void far HTMLParser::PushContext( Node far *, HTMLTagHandler const far * ):
0408    56                        PUSH        SI 
0409    57                        PUSH        DI 
040A    55                        PUSH        BP 
040B    89 E5                     MOV         BP,SP 
040D    50                        PUSH        AX 
040E    50                        PUSH        AX 
040F    50                        PUSH        AX 
0410    52                        PUSH        DX 
0411    53                        PUSH        BX 
0412    51                        PUSH        CX 
0413    85 C9                     TEST        CX,CX 
0415    75 07                     JNE         L$40 
0417    85 DB                     TEST        BX,BX 
0419    75 03                     JNE         L$40 
041B    E9 2E 01                  JMP         L$46 
041E                          L$40:
041E    8E DA                     MOV         DS,DX 
0420    89 C3                     MOV         BX,AX 
0422    83 BF 24 0A 00            CMP         word ptr 0xa24[BX],0x0000 
0427    7C 3E                     JL          L$41 
0429    81 C3 0A 0A               ADD         BX,0x0a0a 
042D    C5 37                     LDS         SI,dword ptr [BX] 
042F    8B 04                     MOV         AX,word ptr [SI] 
0431    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
0434    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
0437    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
043C    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
043F    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
0442    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0445    24 7F                     AND         AL,0x7f 
0447    34 C0                     XOR         AL,0xc0 
0449    04 40                     ADD         AL,0x40 
044B    98                        CBW         
044C    89 C3                     MOV         BX,AX 
044E    D1 E3                     SHL         BX,0x01 
0450    D1 E3                     SHL         BX,0x01 
0452    36 C5 B7 00 00            LDS         SI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
0457    C4 3C                     LES         DI,dword ptr [SI] 
0459    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
045C    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
045F    89 F0                     MOV         AX,SI 
0461    8C DA                     MOV         DX,DS 
0463    26 FF 5D 10               CALL        dword ptr ES:0x10[DI] 
0467                          L$41:
0467    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
046A    89 46 FE                  MOV         word ptr -0x2[BP],AX 
046D    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0470    81 C3 0A 0A               ADD         BX,0x0a0a 
0474    8E D8                     MOV         DS,AX 
0476    C5 37                     LDS         SI,dword ptr [BX] 
0478    8B 44 0A                  MOV         AX,word ptr 0xa[SI] 
047B    8B 54 0C                  MOV         DX,word ptr 0xc[SI] 
047E    85 D2                     TEST        DX,DX 
0480    75 04                     JNE         L$42 
0482    85 C0                     TEST        AX,AX 
0484    74 1E                     JE          L$43 
0486                          L$42:
0486    89 C7                     MOV         DI,AX 
0488    8E C2                     MOV         ES,DX 
048A    A5                        MOVSW       
048B    A5                        MOVSW       
048C    A5                        MOVSW       
048D    A5                        MOVSW       
048E    A5                        MOVSW       
048F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0492    C5 37                     LDS         SI,dword ptr [BX] 
0494    8B 44 0A                  MOV         AX,word ptr 0xa[SI] 
0497    8B 54 0C                  MOV         DX,word ptr 0xc[SI] 
049A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
049D    89 07                     MOV         word ptr [BX],AX 
049F    89 57 02                  MOV         word ptr 0x2[BX],DX 
04A2    EB 5D                     JMP         L$45 
04A4                          L$43:
04A4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04A7    8B 47 16                  MOV         AX,word ptr 0x16[BX] 
04AA    8B 57 18                  MOV         DX,word ptr 0x18[BX] 
04AD    9A 00 00 00 00            CALL        Stack<HTMLParseContext far >::Entry far * far Allocator::Alloc<Stack<HTMLParseContext far >::Entry far >() 
04B2    89 C1                     MOV         CX,AX 
04B4    89 56 FC                  MOV         word ptr -0x4[BP],DX 
04B7    85 D2                     TEST        DX,DX 
04B9    75 07                     JNE         L$44 
04BB    85 C0                     TEST        AX,AX 
04BD    75 03                     JNE         L$44 
04BF    E9 8A 00                  JMP         L$46 
04C2                          L$44:
04C2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04C5    C5 37                     LDS         SI,dword ptr [BX] 
04C7    89 44 0A                  MOV         word ptr 0xa[SI],AX 
04CA    89 54 0C                  MOV         word ptr 0xc[SI],DX 
04CD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04D0    8B 07                     MOV         AX,word ptr [BX] 
04D2    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
04D5    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
04D8    89 CE                     MOV         SI,CX 
04DA    89 44 0E                  MOV         word ptr 0xe[SI],AX 
04DD    89 54 10                  MOV         word ptr 0x10[SI],DX 
04E0    C7 44 0A 00 00            MOV         word ptr 0xa[SI],0x0000 
04E5    C7 44 0C 00 00            MOV         word ptr 0xc[SI],0x0000 
04EA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04ED    C5 37                     LDS         SI,dword ptr [BX] 
04EF    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
04F2    89 CF                     MOV         DI,CX 
04F4    A5                        MOVSW       
04F5    A5                        MOVSW       
04F6    A5                        MOVSW       
04F7    A5                        MOVSW       
04F8    A5                        MOVSW       
04F9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04FC    89 0F                     MOV         word ptr [BX],CX 
04FE    8C 47 02                  MOV         word ptr 0x2[BX],ES 
0501                          L$45:
0501    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0504    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0507    FF 87 24 0A               INC         word ptr 0xa24[BX] 
050B    81 C3 0A 0A               ADD         BX,0x0a0a 
050F    C4 37                     LES         SI,dword ptr [BX] 
0511    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0514    26 89 04                  MOV         word ptr ES:[SI],AX 
0517    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
051A    26 89 44 02               MOV         word ptr ES:0x2[SI],AX 
051E    C4 37                     LES         SI,dword ptr [BX] 
0520    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0523    26 89 44 04               MOV         word ptr ES:0x4[SI],AX 
0527    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
052A    26 89 44 06               MOV         word ptr ES:0x6[SI],AX 
052E    8E 46 F4                  MOV         ES,word ptr -0xc[BP] 
0531    8B 76 F6                  MOV         SI,word ptr -0xa[BP] 
0534    26 8A 44 02               MOV         AL,byte ptr ES:0x2[SI] 
0538    24 7F                     AND         AL,0x7f 
053A    34 C0                     XOR         AL,0xc0 
053C    04 40                     ADD         AL,0x40 
053E    75 0C                     JNE         L$46 
0540    C5 37                     LDS         SI,dword ptr [BX] 
0542    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
0545    26 8A 47 14               MOV         AL,byte ptr ES:0x14[BX] 
0549    88 44 08                  MOV         byte ptr 0x8[SI],AL 
054C                          L$46:
054C    89 EC                     MOV         SP,BP 
054E                          L$47:
054E    5D                        POP         BP 
054F    5F                        POP         DI 
0550    5E                        POP         SI 
0551    CA 04 00                  RETF        0x0004 

Routine Size: 332 bytes,    Routine Base: Parser_TEXT + 0408

0554                          void far HTMLParser::PopContext( HTMLTagHandler const far * ):
0554    56                        PUSH        SI 
0555    57                        PUSH        DI 
0556    55                        PUSH        BP 
0557    89 E5                     MOV         BP,SP 
0559    83 EC 0A                  SUB         SP,0x000a 
055C    89 C6                     MOV         SI,AX 
055E    8E DA                     MOV         DS,DX 
0560    89 D8                     MOV         AX,BX 
0562    83 BC 24 0A 00            CMP         word ptr 0xa24[SI],0x0000 
0567    7C 46                     JL          L$53 
0569    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
056D    8B 9C 0A 0A               MOV         BX,word ptr 0xa0a[SI] 
0571    8B 94 0C 0A               MOV         DX,word ptr 0xa0c[SI] 
0575    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0578    EB 0D                     JMP         L$49 
057A                          L$48:
057A    26 8B 57 0E               MOV         DX,word ptr ES:0xe[BX] 
057E    26 8B 7F 10               MOV         DI,word ptr ES:0x10[BX] 
0582    89 D3                     MOV         BX,DX 
0584    89 7E FC                  MOV         word ptr -0x4[BP],DI 
0587                          L$49:
0587    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
058B    75 04                     JNE         L$50 
058D    85 DB                     TEST        BX,BX 
058F    74 15                     JE          L$51 
0591                          L$50:
0591    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
0594    26 8B 7F 04               MOV         DI,word ptr ES:0x4[BX] 
0598    26 8B 57 06               MOV         DX,word ptr ES:0x6[BX] 
059C    39 CA                     CMP         DX,CX 
059E    75 DA                     JNE         L$48 
05A0    39 C7                     CMP         DI,AX 
05A2    74 0B                     JE          L$53 
05A4    EB D4                     JMP         L$48 
05A6                          L$51:
05A6    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
05AA    75 03                     JNE         L$53 
05AC                          L$52:
05AC    E9 7C FC                  JMP         L$20 
05AF                          L$53:
05AF    8D BC 0A 0A               LEA         DI,0xa0a[SI] 
05B3                          L$54:
05B3    83 BC 24 0A 00            CMP         word ptr 0xa24[SI],0x0000 
05B8    7C 4E                     JL          L$57 
05BA    8B 1D                     MOV         BX,word ptr [DI] 
05BC    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
05BF    89 5E F8                  MOV         word ptr -0x8[BP],BX 
05C2    89 56 FA                  MOV         word ptr -0x6[BP],DX 
05C5    8E C2                     MOV         ES,DX 
05C7    26 8B 57 0E               MOV         DX,word ptr ES:0xe[BX] 
05CB    89 56 F6                  MOV         word ptr -0xa[BP],DX 
05CE    26 8B 57 10               MOV         DX,word ptr ES:0x10[BX] 
05D2    85 D2                     TEST        DX,DX 
05D4    75 06                     JNE         L$55 
05D6    83 7E F6 00               CMP         word ptr -0xa[BP],0x0000 
05DA    74 13                     JE          L$56 
05DC                          L$55:
05DC    26 8B 57 0E               MOV         DX,word ptr ES:0xe[BX] 
05E0    89 56 F6                  MOV         word ptr -0xa[BP],DX 
05E3    26 8B 57 10               MOV         DX,word ptr ES:0x10[BX] 
05E7    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
05EA    89 1D                     MOV         word ptr [DI],BX 
05EC    89 55 02                  MOV         word ptr 0x2[DI],DX 
05EF                          L$56:
05EF    FF 8C 24 0A               DEC         word ptr 0xa24[SI] 
05F3    C4 5E F8                  LES         BX,dword ptr -0x8[BP] 
05F6    26 8B 57 04               MOV         DX,word ptr ES:0x4[BX] 
05FA    26 8B 5F 06               MOV         BX,word ptr ES:0x6[BX] 
05FE    39 CB                     CMP         BX,CX 
0600    75 B1                     JNE         L$54 
0602    39 C2                     CMP         DX,AX 
0604    75 AD                     JNE         L$54 
0606    EB A4                     JMP         L$52 
0608                          L$57:
0608    B8 00 00                  MOV         AX,Parser_DATA2 
060B    50                        PUSH        AX 
060C    B8 72 00                  MOV         AX,offset L$389 
060F    50                        PUSH        AX 
0610    9A 00 00 00 00            CALL        void far Platform::FatalError( char const far *, ... ) 
0615    83 C4 04                  ADD         SP,0x0004 
0618    EB 92                     JMP         L$52 

Routine Size: 198 bytes,    Routine Base: Parser_TEXT + 0554

061A                          void far HTMLParser::Finish():
061A    53                        PUSH        BX 
061B    51                        PUSH        CX 
061C    56                        PUSH        SI 
061D    89 C3                     MOV         BX,AX 
061F    89 D1                     MOV         CX,DX 
0621    0E                        PUSH        CS 
0622    E8 00 00                  CALL        void far HTMLParser::FlushTextBuffer() 
0625    8E D9                     MOV         DS,CX 
0627    C6 47 04 05               MOV         byte ptr 0x4[BX],0x05 
062B    8B 07                     MOV         AX,word ptr [BX] 
062D    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0630    9A 00 00 00 00            CALL        void far Layout::MarkParsingComplete() 
0635    8E D9                     MOV         DS,CX 
0637    C5 37                     LDS         SI,dword ptr [BX] 
0639    8B 84 46 02               MOV         AX,word ptr 0x246[SI] 
063D    8B 94 48 02               MOV         DX,word ptr 0x248[SI] 
0641    05 E0 1F                  ADD         AX,0x1fe0 
0644    9A 00 00 00 00            CALL        void far LoadTask::Stop() 
0649    E9 9E FA                  JMP         L$3 

Routine Size: 50 bytes,    Routine Base: Parser_TEXT + 061A

064C                          void far HTMLParser::UnwindContextStack():
064C    53                        PUSH        BX 
064D    51                        PUSH        CX 
064E    56                        PUSH        SI 
064F    57                        PUSH        DI 
0650    89 C7                     MOV         DI,AX 
0652    89 D1                     MOV         CX,DX 
0654    8D B5 0A 0A               LEA         SI,0xa0a[DI] 
0658                          L$58:
0658    8E D9                     MOV         DS,CX 
065A    83 BD 24 0A 00            CMP         word ptr 0xa24[DI],0x0000 
065F    7D 03                     JGE         L$59 
0661    E9 85 FA                  JMP         L$2 
0664                          L$59:
0664    C4 1C                     LES         BX,dword ptr [SI] 
0666    26 8B 57 0E               MOV         DX,word ptr ES:0xe[BX] 
066A    26 8B 47 10               MOV         AX,word ptr ES:0x10[BX] 
066E    85 C0                     TEST        AX,AX 
0670    75 04                     JNE         L$60 
0672    85 D2                     TEST        DX,DX 
0674    74 0B                     JE          L$61 
0676                          L$60:
0676    89 D0                     MOV         AX,DX 
0678    26 8B 57 10               MOV         DX,word ptr ES:0x10[BX] 
067C    89 04                     MOV         word ptr [SI],AX 
067E    89 54 02                  MOV         word ptr 0x2[SI],DX 
0681                          L$61:
0681    8E D9                     MOV         DS,CX 
0683    FF 8D 24 0A               DEC         word ptr 0xa24[DI] 
0687    EB CF                     JMP         L$58 

Routine Size: 61 bytes,    Routine Base: Parser_TEXT + 064C

0689                          void far HTMLParser::AppendTextBuffer( char ):
0689    51                        PUSH        CX 
068A    56                        PUSH        SI 
068B    57                        PUSH        DI 
068C    89 C6                     MOV         SI,AX 
068E    89 D7                     MOV         DI,DX 
0690    88 D9                     MOV         CL,BL 
0692    8E DA                     MOV         DS,DX 
0694    81 BC 06 0A FF 09         CMP         word ptr 0xa06[SI],0x09ff 
069A    75 04                     JNE         L$62 
069C    0E                        PUSH        CS 
069D    E8 00 00                  CALL        void far HTMLParser::FlushTextBuffer() 
06A0                          L$62:
06A0    8E DF                     MOV         DS,DI 
06A2    8B 84 06 0A               MOV         AX,word ptr 0xa06[SI] 
06A6    3D FF 09                  CMP         AX,0x09ff 
06A9    73 0B                     JAE         L$63 
06AB    89 C3                     MOV         BX,AX 
06AD    01 F3                     ADD         BX,SI 
06AF    88 4F 05                  MOV         byte ptr 0x5[BX],CL 
06B2    FF 84 06 0A               INC         word ptr 0xa06[SI] 
06B6                          L$63:
06B6    E9 CD 0D                  JMP         L$239 

Routine Size: 48 bytes,    Routine Base: Parser_TEXT + 0689

06B9                          void far HTMLParser::EmitText( char const far * ):
06B9    56                        PUSH        SI 
06BA    57                        PUSH        DI 
06BB    89 C6                     MOV         SI,AX 
06BD    89 D7                     MOV         DI,DX 
06BF    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
06C2    8C D2                     MOV         DX,SS 
06C4    9A 00 00 00 00            CALL        TextElement::Data far * far TextElement::Construct( Allocator far &, char const far * ) 
06C9    89 C3                     MOV         BX,AX 
06CB    89 D1                     MOV         CX,DX 
06CD    89 F0                     MOV         AX,SI 
06CF    89 FA                     MOV         DX,DI 
06D1    0E                        PUSH        CS 
06D2    E8 00 00                  CALL        void far HTMLParser::EmitNode( Node far * ) 
06D5    5F                        POP         DI 
06D6    5E                        POP         SI 
06D7    CB                        RETF        

Routine Size: 31 bytes,    Routine Base: Parser_TEXT + 06B9

06D8                          void far HTMLParser::EmitNode( Node far * ):
06D8    56                        PUSH        SI 
06D9    57                        PUSH        DI 
06DA    55                        PUSH        BP 
06DB    89 E5                     MOV         BP,SP 
06DD    83 EC 06                  SUB         SP,0x0006 
06E0    50                        PUSH        AX 
06E1    52                        PUSH        DX 
06E2    89 DE                     MOV         SI,BX 
06E4    89 4E FC                  MOV         word ptr -0x4[BP],CX 
06E7    85 C9                     TEST        CX,CX 
06E9    75 07                     JNE         L$64 
06EB    85 DB                     TEST        BX,BX 
06ED    75 03                     JNE         L$64 
06EF    E9 39 FB                  JMP         L$20 
06F2                          L$64:
06F2    31 C0                     XOR         AX,AX 
06F4    31 D2                     XOR         DX,DX 
06F6    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
06F9    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
06FC    81 C3 0A 0A               ADD         BX,0x0a0a 
0700    C5 3F                     LDS         DI,dword ptr [BX] 
0702    8B 1D                     MOV         BX,word ptr [DI] 
0704    8B 7D 02                  MOV         DI,word ptr 0x2[DI] 
0707    EB 14                     JMP         L$66 
0709                          L$65:
0709    83 C3 0B                  ADD         BX,0x000b 
070C    8A 4F 02                  MOV         CL,byte ptr 0x2[BX] 
070F    88 4E FA                  MOV         byte ptr -0x6[BP],CL 
0712    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
0716    8E 1F                     MOV         DS,word ptr [BX] 
0718    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
071B    8C DF                     MOV         DI,DS 
071D                          L$66:
071D    85 FF                     TEST        DI,DI 
071F    75 04                     JNE         L$67 
0721    85 DB                     TEST        BX,BX 
0723    74 17                     JE          L$68 
0725                          L$67:
0725    8E DF                     MOV         DS,DI 
0727    8A 4F 02                  MOV         CL,byte ptr 0x2[BX] 
072A    80 E1 7F                  AND         CL,0x7f 
072D    80 F1 C0                  XOR         CL,0xc0 
0730    80 C1 40                  ADD         CL,0x40 
0733    80 F9 0D                  CMP         CL,0x0d 
0736    75 D1                     JNE         L$65 
0738    89 D8                     MOV         AX,BX 
073A    89 FA                     MOV         DX,DI 
073C                          L$68:
073C    85 D2                     TEST        DX,DX 
073E    75 04                     JNE         L$69 
0740    85 C0                     TEST        AX,AX 
0742    74 51                     JE          L$75 
0744                          L$69:
0744    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
0748    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
074B    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
074E    81 C3 0A 0A               ADD         BX,0x0a0a 
0752    C5 3F                     LDS         DI,dword ptr [BX] 
0754    8B 1D                     MOV         BX,word ptr [DI] 
0756    8B 7D 02                  MOV         DI,word ptr 0x2[DI] 
0759    EB 14                     JMP         L$71 
075B                          L$70:
075B    83 C3 0B                  ADD         BX,0x000b 
075E    8A 4F 02                  MOV         CL,byte ptr 0x2[BX] 
0761    88 4E FA                  MOV         byte ptr -0x6[BP],CL 
0764    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
0768    8E 1F                     MOV         DS,word ptr [BX] 
076A    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
076D    8C DF                     MOV         DI,DS 
076F                          L$71:
076F    39 D7                     CMP         DI,DX 
0771    75 04                     JNE         L$72 
0773    39 C3                     CMP         BX,AX 
0775    74 15                     JE          L$73 
0777                          L$72:
0777    8E DF                     MOV         DS,DI 
0779    8A 4F 02                  MOV         CL,byte ptr 0x2[BX] 
077C    80 E1 7F                  AND         CL,0x7f 
077F    80 F1 C0                  XOR         CL,0xc0 
0782    80 C1 40                  ADD         CL,0x40 
0785    80 F9 0F                  CMP         CL,0x0f 
0788    74 0B                     JE          L$75 
078A    EB CF                     JMP         L$70 
078C                          L$73:
078C    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
0790    75 03                     JNE         L$75 
0792                          L$74:
0792    E9 96 FA                  JMP         L$20 
0795                          L$75:
0795    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0798    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
079B    81 C3 0A 0A               ADD         BX,0x0a0a 
079F    C5 3F                     LDS         DI,dword ptr [BX] 
07A1    8B 05                     MOV         AX,word ptr [DI] 
07A3    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
07A6    89 F3                     MOV         BX,SI 
07A8    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
07AB    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
07B0    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
07B3    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
07B6    24 7F                     AND         AL,0x7f 
07B8    34 C0                     XOR         AL,0xc0 
07BA    04 40                     ADD         AL,0x40 
07BC    98                        CBW         
07BD    89 C3                     MOV         BX,AX 
07BF    D1 E3                     SHL         BX,0x01 
07C1    D1 E3                     SHL         BX,0x01 
07C3    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
07C8    8B 1D                     MOV         BX,word ptr [DI] 
07CA    89 5E FA                  MOV         word ptr -0x6[BP],BX 
07CD    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
07D0    89 F3                     MOV         BX,SI 
07D2    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
07D5    89 F8                     MOV         AX,DI 
07D7    8C DA                     MOV         DX,DS 
07D9    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
07DC    26 FF 5D 10               CALL        dword ptr ES:0x10[DI] 
07E0    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
07E3    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
07E6    8B 07                     MOV         AX,word ptr [BX] 
07E8    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
07EB    89 F3                     MOV         BX,SI 
07ED    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
07F0    9A 00 00 00 00            CALL        void far Layout::OnNodeEmitted( Node far * ) 
07F5    EB 9B                     JMP         L$74 

Routine Size: 287 bytes,    Routine Base: Parser_TEXT + 06D8

07F7                          void far HTMLParser::EmitImage( Image far *, int, int ):
07F7    56                        PUSH        SI 
07F8    57                        PUSH        DI 
07F9    55                        PUSH        BP 
07FA    89 E5                     MOV         BP,SP 
07FC    89 C7                     MOV         DI,AX 
07FE    89 D6                     MOV         SI,DX 
0800    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
0803    8C D2                     MOV         DX,SS 
0805    9A 00 00 00 00            CALL        ImageNode::Data far * far ImageNode::Construct( Allocator far & ) 
080A    89 C3                     MOV         BX,AX 
080C    85 D2                     TEST        DX,DX 
080E    75 07                     JNE         L$77 
0810    85 C0                     TEST        AX,AX 
0812    75 03                     JNE         L$77 
0814                          L$76:
0814    E9 37 FD                  JMP         L$47 
0817                          L$77:
0817    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
081A    8E DA                     MOV         DS,DX 
081C    89 47 07                  MOV         word ptr 0x7[BX],AX 
081F    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0822    89 47 09                  MOV         word ptr 0x9[BX],AX 
0825    89 D1                     MOV         CX,DX 
0827    89 F8                     MOV         AX,DI 
0829    89 F2                     MOV         DX,SI 
082B    0E                        PUSH        CS 
082C    E8 00 00                  CALL        void far HTMLParser::EmitNode( Node far * ) 
082F    EB E3                     JMP         L$76 

Routine Size: 58 bytes,    Routine Base: Parser_TEXT + 07F7

0831                          void far HTMLParser::FlushTextBuffer():
0831    53                        PUSH        BX 
0832    51                        PUSH        CX 
0833    56                        PUSH        SI 
0834    57                        PUSH        DI 
0835    55                        PUSH        BP 
0836    89 E5                     MOV         BP,SP 
0838    83 EC 36                  SUB         SP,0x0036 
083B    50                        PUSH        AX 
083C    52                        PUSH        DX 
083D    8E DA                     MOV         DS,DX 
083F    89 C3                     MOV         BX,AX 
0841    03 87 06 0A               ADD         AX,word ptr 0xa06[BX] 
0845    89 C3                     MOV         BX,AX 
0847    C6 47 05 00               MOV         byte ptr 0x5[BX],0x00 
084B    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
084E    8A 57 04                  MOV         DL,byte ptr 0x4[BX] 
0851    8D 77 05                  LEA         SI,0x5[BX] 
0854    80 FA 02                  CMP         DL,0x02 
0857    72 0F                     JB          L$78 
0859    76 10                     JBE         L$79 
085B    80 FA 06                  CMP         DL,0x06 
085E    74 0E                     JE          L$80 
0860    80 FA 03                  CMP         DL,0x03 
0863    74 0C                     JE          L$81 
0865    E9 F4 03                  JMP         L$120 
0868                          L$78:
0868    E9 EA 03                  JMP         L$119 
086B                          L$79:
086B    E9 7E 01                  JMP         L$98 
086E                          L$80:
086E    E9 D6 03                  JMP         L$118 
0871                          L$81:
0871    8B 87 08 0A               MOV         AX,word ptr 0xa08[BX] 
0875    85 C0                     TEST        AX,AX 
0877    75 03                     JNE         L$83 
0879                          L$82:
0879    E9 6A F8                  JMP         L$1 
087C                          L$83:
087C    89 87 06 0A               MOV         word ptr 0xa06[BX],AX 
0880    C6 47 04 00               MOV         byte ptr 0x4[BX],0x00 
0884    89 D8                     MOV         AX,BX 
0886    8C DA                     MOV         DX,DS 
0888    0E                        PUSH        CS 
0889    E8 00 00                  CALL        void far HTMLParser::FlushTextBuffer() 
088C    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
088F    C6 47 04 03               MOV         byte ptr 0x4[BX],0x03 
0893    8C D9                     MOV         CX,DS 
0895    89 D8                     MOV         AX,BX 
0897    03 87 08 0A               ADD         AX,word ptr 0xa08[BX] 
089B    89 C3                     MOV         BX,AX 
089D    C6 47 05 26               MOV         byte ptr 0x5[BX],0x26 
08A1    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
08A4    8B 9F 08 0A               MOV         BX,word ptr 0xa08[BX] 
08A8    01 F3                     ADD         BX,SI 
08AA    89 F0                     MOV         AX,SI 
08AC    8C DA                     MOV         DX,DS 
08AE    9A 00 00 00 00            CALL        strcpy_ 
08B3    EB C4                     JMP         L$82 
08B5                          L$84:
08B5    83 BF 06 0A 00            CMP         word ptr 0xa06[BX],0x0000 
08BA    77 03                     JA          L$85 
08BC    E9 9D 03                  JMP         L$120 
08BF                          L$85:
08BF    BB 11 00                  MOV         BX,0x0011 
08C2    8B 46 C8                  MOV         AX,word ptr -0x38[BP] 
08C5    8C DA                     MOV         DX,DS 
08C7    0E                        PUSH        CS 
08C8    E8 00 00                  CALL        HTMLParseContext far * far HTMLParser::FindContextInStack( Node::Type ) 
08CB    89 C7                     MOV         DI,AX 
08CD    89 56 F2                  MOV         word ptr -0xe[BP],DX 
08D0    BB 08 00                  MOV         BX,0x0008 
08D3    8B 46 C8                  MOV         AX,word ptr -0x38[BP] 
08D6    8B 56 C6                  MOV         DX,word ptr -0x3a[BP] 
08D9    0E                        PUSH        CS 
08DA    E8 00 00                  CALL        HTMLParseContext far * far HTMLParser::FindContextInStack( Node::Type ) 
08DD    89 C3                     MOV         BX,AX 
08DF    89 D0                     MOV         AX,DX 
08E1    83 7E F2 00               CMP         word ptr -0xe[BP],0x0000 
08E5    75 04                     JNE         L$86 
08E7    85 FF                     TEST        DI,DI 
08E9    74 56                     JE          L$89 
08EB                          L$86:
08EB    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
08EE    89 FB                     MOV         BX,DI 
08F0    8B 07                     MOV         AX,word ptr [BX] 
08F2    89 46 EC                  MOV         word ptr -0x14[BP],AX 
08F5    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
08F8    89 46 EE                  MOV         word ptr -0x12[BP],AX 
08FB    36 8B 3E 00 00            MOV         DI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator 
0900    36 8B 0E 02 00            MOV         CX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x2 
0905    89 F0                     MOV         AX,SI 
0907    8B 56 C6                  MOV         DX,word ptr -0x3a[BP] 
090A    9A 00 00 00 00            CALL        strlen_ 
090F    89 C3                     MOV         BX,AX 
0911    43                        INC         BX 
0912    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
0915    8C D2                     MOV         DX,SS 
0917    8E D9                     MOV         DS,CX 
0919    FF 1D                     CALL        dword ptr [DI] 
091B    89 C7                     MOV         DI,AX 
091D    89 56 E8                  MOV         word ptr -0x18[BP],DX 
0920    85 D2                     TEST        DX,DX 
0922    75 04                     JNE         L$87 
0924    85 C0                     TEST        AX,AX 
0926    74 0A                     JE          L$88 
0928                          L$87:
0928    89 F3                     MOV         BX,SI 
092A    8B 4E C6                  MOV         CX,word ptr -0x3a[BP] 
092D    9A 00 00 00 00            CALL        strcpy_ 
0932                          L$88:
0932    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
0935    89 7F 14                  MOV         word ptr 0x14[BX],DI 
0938    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
093B    89 47 16                  MOV         word ptr 0x16[BX],AX 
093E    E9 1B 03                  JMP         L$120 
0941                          L$89:
0941    85 D2                     TEST        DX,DX 
0943    75 04                     JNE         L$90 
0945    85 DB                     TEST        BX,BX 
0947    74 6D                     JE          L$94 
0949                          L$90:
0949    8E DA                     MOV         DS,DX 
094B    8B 17                     MOV         DX,word ptr [BX] 
094D    89 56 EA                  MOV         word ptr -0x16[BP],DX 
0950    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0953    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0956    36 8B 3E 00 00            MOV         DI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator 
095B    36 8B 0E 02 00            MOV         CX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x2 
0960    89 F0                     MOV         AX,SI 
0962    8B 56 C6                  MOV         DX,word ptr -0x3a[BP] 
0965    9A 00 00 00 00            CALL        strlen_ 
096A    89 C3                     MOV         BX,AX 
096C    43                        INC         BX 
096D    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
0970    8C D2                     MOV         DX,SS 
0972    8E D9                     MOV         DS,CX 
0974    FF 1D                     CALL        dword ptr [DI] 
0976    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
0979    89 D7                     MOV         DI,DX 
097B    85 D2                     TEST        DX,DX 
097D    75 04                     JNE         L$91 
097F    85 C0                     TEST        AX,AX 
0981    74 0A                     JE          L$92 
0983                          L$91:
0983    89 F3                     MOV         BX,SI 
0985    8B 4E C6                  MOV         CX,word ptr -0x3a[BP] 
0988    9A 00 00 00 00            CALL        strcpy_ 
098D                          L$92:
098D    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
0990    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0993    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
0996    89 47 14                  MOV         word ptr 0x14[BX],AX 
0999    89 7F 16                  MOV         word ptr 0x16[BX],DI 
099C    E9 BD 02                  JMP         L$120 
099F                          L$93:
099F    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
09A2    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
09A5    8B 07                     MOV         AX,word ptr [BX] 
09A7    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
09AA    89 F3                     MOV         BX,SI 
09AC    8C D9                     MOV         CX,DS 
09AE    9A 00 00 00 00            CALL        void far Page::SetTitle( char const far * ) 
09B3    E9 A6 02                  JMP         L$120 
09B6                          L$94:
09B6    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
09B9    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
09BC    81 C3 0A 0A               ADD         BX,0x0a0a 
09C0    C5 3F                     LDS         DI,dword ptr [BX] 
09C2    8A 45 08                  MOV         AL,byte ptr 0x8[DI] 
09C5    3C 03                     CMP         AL,0x03 
09C7    72 0E                     JB          L$95 
09C9    76 0C                     JBE         L$95 
09CB    3C 06                     CMP         AL,0x06 
09CD    74 D0                     JE          L$93 
09CF    3C 05                     CMP         AL,0x05 
09D1    74 16                     JE          L$97 
09D3    3C 04                     CMP         AL,0x04 
09D5    74 12                     JE          L$97 
09D7                          L$95:
09D7    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
09DA    83 C3 05                  ADD         BX,0x0005 
09DD    8B 4E C6                  MOV         CX,word ptr -0x3a[BP] 
09E0                          L$96:
09E0    8B 46 C8                  MOV         AX,word ptr -0x38[BP] 
09E3    89 CA                     MOV         DX,CX 
09E5    0E                        PUSH        CS 
09E6    E8 00 00                  CALL        void far HTMLParser::EmitText( char const far * ) 
09E9                          L$97:
09E9    E9 70 02                  JMP         L$120 
09EC                          L$98:
09EC    83 BF 06 0A 00            CMP         word ptr 0xa06[BX],0x0000 
09F1    76 F6                     JBE         L$97 
09F3    89 76 FA                  MOV         word ptr -0x6[BP],SI 
09F6    8C D8                     MOV         AX,DS 
09F8    89 46 F4                  MOV         word ptr -0xc[BP],AX 
09FB    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
09FF    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0A02    75 1F                     JNE         L$100 
0A04    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
0A08    46                        INC         SI 
0A09    89 76 FA                  MOV         word ptr -0x6[BP],SI 
0A0C                          L$99:
0A0C    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
0A0F    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0A12    8A 07                     MOV         AL,byte ptr [BX] 
0A14    30 E4                     XOR         AH,AH 
0A16    0E                        PUSH        CS 
0A17    E8 68 07                  CALL        bool far HTMLParser::IsWhiteSpace( char ) 
0A1A    84 C0                     TEST        AL,AL 
0A1C    74 05                     JE          L$100 
0A1E    FF 46 FA                  INC         word ptr -0x6[BP] 
0A21    EB E9                     JMP         L$99 
0A23                          L$100:
0A23    8B 76 FA                  MOV         SI,word ptr -0x6[BP] 
0A26    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0A29    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0A2C                          L$101:
0A2C    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0A2F    8A 04                     MOV         AL,byte ptr [SI] 
0A31    84 C0                     TEST        AL,AL 
0A33    74 0D                     JE          L$102 
0A35    30 E4                     XOR         AH,AH 
0A37    0E                        PUSH        CS 
0A38    E8 47 07                  CALL        bool far HTMLParser::IsWhiteSpace( char ) 
0A3B    84 C0                     TEST        AL,AL 
0A3D    75 03                     JNE         L$102 
0A3F    46                        INC         SI 
0A40    EB EA                     JMP         L$101 
0A42                          L$102:
0A42    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0A45    80 3C 00                  CMP         byte ptr [SI],0x00 
0A48    74 04                     JE          L$103 
0A4A    C6 04 00                  MOV         byte ptr [SI],0x00 
0A4D    46                        INC         SI 
0A4E                          L$103:
0A4E    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0A51    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
0A54    9A 00 00 00 00            CALL        HTMLTagHandler const far * far DetermineTag( char const far * ) 
0A59    89 C3                     MOV         BX,AX 
0A5B    8E DA                     MOV         DS,DX 
0A5D    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0A60    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0A63    8E 46 C6                  MOV         ES,word ptr -0x3a[BP] 
0A66    8B 7E C8                  MOV         DI,word ptr -0x38[BP] 
0A69    81 C7 0A 0A               ADD         DI,0x0a0a 
0A6D    26 C4 05                  LES         AX,dword ptr ES:[DI] 
0A70    89 C7                     MOV         DI,AX 
0A72    26 8A 45 08               MOV         AL,byte ptr ES:0x8[DI] 
0A76    3C 04                     CMP         AL,0x04 
0A78    75 1A                     JNE         L$104 
0A7A    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
0A7E    74 35                     JE          L$105 
0A80    8B 07                     MOV         AX,word ptr [BX] 
0A82    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0A85    BB 3C 01                  MOV         BX,offset L$390 
0A88    B9 00 00                  MOV         CX,Parser_DATA2 
0A8B    9A 00 00 00 00            CALL        stricmp_ 
0A90    85 C0                     TEST        AX,AX 
0A92    75 21                     JNE         L$105 
0A94                          L$104:
0A94    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
0A98    74 1E                     JE          L$106 
0A9A    C5 76 F6                  LDS         SI,dword ptr -0xa[BP] 
0A9D    8B 74 04                  MOV         SI,word ptr 0x4[SI] 
0AA0    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
0AA3    8E 5F 06                  MOV         DS,word ptr 0x6[BX] 
0AA6    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
0AA9    8B 4E C6                  MOV         CX,word ptr -0x3a[BP] 
0AAC    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0AAF    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0AB2    FF 5C 04                  CALL        dword ptr 0x4[SI] 
0AB5                          L$105:
0AB5    E9 A4 01                  JMP         L$120 
0AB8                          L$106:
0AB8    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0ABB    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
0ABE    8B 46 C8                  MOV         AX,word ptr -0x38[BP] 
0AC1    8B 56 C6                  MOV         DX,word ptr -0x3a[BP] 
0AC4    0E                        PUSH        CS 
0AC5    E8 00 00                  CALL        void far HTMLParser::AutoCloseOptionalTagsBeforeOpen( char const far * ) 
0AC8    8B 46 C6                  MOV         AX,word ptr -0x3a[BP] 
0ACB    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
0ACE    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
0AD1    81 C3 0A 0A               ADD         BX,0x0a0a 
0AD5    89 5E DE                  MOV         word ptr -0x22[BP],BX 
0AD8    8E D8                     MOV         DS,AX 
0ADA    8B 07                     MOV         AX,word ptr [BX] 
0ADC    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
0ADF    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0AE2    89 46 E0                  MOV         word ptr -0x20[BP],AX 
0AE5    C5 7E F6                  LDS         DI,dword ptr -0xa[BP] 
0AE8    8B 7D 04                  MOV         DI,word ptr 0x4[DI] 
0AEB    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
0AEE    8E 5F 06                  MOV         DS,word ptr 0x6[BX] 
0AF1    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0AF4    56                        PUSH        SI 
0AF5    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
0AF8    8B 4E C6                  MOV         CX,word ptr -0x3a[BP] 
0AFB    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0AFE    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0B01    FF 1D                     CALL        dword ptr [DI] 
0B03    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
0B06    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
0B09    8B 07                     MOV         AX,word ptr [BX] 
0B0B    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0B0E    3B 56 E0                  CMP         DX,word ptr -0x20[BP] 
0B11    75 05                     JNE         L$107 
0B13    3B 46 E4                  CMP         AX,word ptr -0x1c[BP] 
0B16    74 9D                     JE          L$105 
0B18                          L$107:
0B18    31 C0                     XOR         AX,AX 
0B1A    50                        PUSH        AX 
0B1B    89 F3                     MOV         BX,SI 
0B1D    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0B20    8C D2                     MOV         DX,SS 
0B22    8D 46 CA                  LEA         AX,-0x36[BP] 
0B25    0E                        PUSH        CS 
0B26    E8 00 00                  CALL        far AttributeParser::AttributeParser( char const far *, bool ) 
0B29                          L$108:
0B29    8C D2                     MOV         DX,SS 
0B2B    8D 46 CA                  LEA         AX,-0x36[BP] 
0B2E    0E                        PUSH        CS 
0B2F    E8 00 00                  CALL        bool far AttributeParser::Parse() 
0B32    84 C0                     TEST        AL,AL 
0B34    74 71                     JE          L$110 
0B36    BB 43 01                  MOV         BX,offset L$391 
0B39    B9 00 00                  MOV         CX,Parser_DATA2 
0B3C    8B 46 CA                  MOV         AX,word ptr -0x36[BP] 
0B3F    8B 56 CC                  MOV         DX,word ptr -0x34[BP] 
0B42    9A 00 00 00 00            CALL        stricmp_ 
0B47    85 C0                     TEST        AX,AX 
0B49    75 5F                     JNE         L$111 
0B4B    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
0B4E    8B 76 C8                  MOV         SI,word ptr -0x38[BP] 
0B51    81 C6 0A 0A               ADD         SI,0x0a0a 
0B55    C5 1C                     LDS         BX,dword ptr [SI] 
0B57    8B 07                     MOV         AX,word ptr [BX] 
0B59    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0B5C    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
0B61    16                        PUSH        SS 
0B62    07                        POP         ES 
0B63    8D 7E D8                  LEA         DI,-0x28[BP] 
0B66    8E DA                     MOV         DS,DX 
0B68    89 C6                     MOV         SI,AX 
0B6A    A5                        MOVSW       
0B6B    A5                        MOVSW       
0B6C    A4                        MOVSB       
0B6D    BB 49 01                  MOV         BX,offset L$392 
0B70    B9 00 00                  MOV         CX,Parser_DATA2 
0B73    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
0B76    8B 56 D0                  MOV         DX,word ptr -0x30[BP] 
0B79    9A 00 00 00 00            CALL        stricmp_ 
0B7E    85 C0                     TEST        AX,AX 
0B80    75 0A                     JNE         L$109 
0B82    80 66 DB 00               AND         byte ptr -0x25[BP],0x00 
0B86    80 4E DB 01               OR          byte ptr -0x25[BP],0x01 
0B8A    EB 3D                     JMP         L$113 
0B8C                          L$109:
0B8C    BB 50 01                  MOV         BX,offset L$393 
0B8F    B9 00 00                  MOV         CX,Parser_DATA2 
0B92    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
0B95    8B 56 D0                  MOV         DX,word ptr -0x30[BP] 
0B98    9A 00 00 00 00            CALL        stricmp_ 
0B9D    85 C0                     TEST        AX,AX 
0B9F    75 0B                     JNE         L$112 
0BA1    80 66 DB 00               AND         byte ptr -0x25[BP],0x00 
0BA5    EB 22                     JMP         L$113 
0BA7                          L$110:
0BA7    E9 B2 00                  JMP         L$120 
0BAA                          L$111:
0BAA    EB 38                     JMP         L$114 
0BAC                          L$112:
0BAC    BB 55 01                  MOV         BX,offset L$394 
0BAF    B9 00 00                  MOV         CX,Parser_DATA2 
0BB2    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
0BB5    8B 56 D0                  MOV         DX,word ptr -0x30[BP] 
0BB8    9A 00 00 00 00            CALL        stricmp_ 
0BBD    85 C0                     TEST        AX,AX 
0BBF    75 08                     JNE         L$113 
0BC1    80 66 DB 00               AND         byte ptr -0x25[BP],0x00 
0BC5    80 4E DB 02               OR          byte ptr -0x25[BP],0x02 
0BC9                          L$113:
0BC9    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
0BCC    8B 76 C8                  MOV         SI,word ptr -0x38[BP] 
0BCF    81 C6 0A 0A               ADD         SI,0x0a0a 
0BD3    C5 1C                     LDS         BX,dword ptr [SI] 
0BD5    8B 07                     MOV         AX,word ptr [BX] 
0BD7    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0BDA    8C D1                     MOV         CX,SS 
0BDC    8D 5E D8                  LEA         BX,-0x28[BP] 
0BDF    9A 00 00 00 00            CALL        void far Node::SetStyle( ElementStyle const far & ) 
0BE4                          L$114:
0BE4    BB 5B 01                  MOV         BX,offset L$395 
0BE7    B9 00 00                  MOV         CX,Parser_DATA2 
0BEA    8B 46 CA                  MOV         AX,word ptr -0x36[BP] 
0BED    8B 56 CC                  MOV         DX,word ptr -0x34[BP] 
0BF0    9A 00 00 00 00            CALL        stricmp_ 
0BF5    85 C0                     TEST        AX,AX 
0BF7    74 03                     JE          L$116 
0BF9                          L$115:
0BF9    E9 2D FF                  JMP         L$108 
0BFC                          L$116:
0BFC    36 C5 36 00 00            LDS         SI,dword ptr SS:App far * far App::app 
0C01    8B 94 2E 1F               MOV         DX,word ptr 0x1f2e[SI] 
0C05    8B 84 30 1F               MOV         AX,word ptr 0x1f30[SI] 
0C09    85 C0                     TEST        AX,AX 
0C0B    75 04                     JNE         L$117 
0C0D    85 D2                     TEST        DX,DX 
0C0F    74 E8                     JE          L$115 
0C11                          L$117:
0C11    89 D3                     MOV         BX,DX 
0C13    89 C1                     MOV         CX,AX 
0C15    43                        INC         BX 
0C16    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
0C19    8B 56 D0                  MOV         DX,word ptr -0x30[BP] 
0C1C    9A 00 00 00 00            CALL        stricmp_ 
0C21    85 C0                     TEST        AX,AX 
0C23    75 D4                     JNE         L$115 
0C25    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
0C28    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
0C2B    81 C3 0A 0A               ADD         BX,0x0a0a 
0C2F    C4 37                     LES         SI,dword ptr [BX] 
0C31    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
0C36    26 8B 14                  MOV         DX,word ptr ES:[SI] 
0C39    26 8B 44 02               MOV         AX,word ptr ES:0x2[SI] 
0C3D    89 97 32 1F               MOV         word ptr 0x1f32[BX],DX 
0C41    89 87 34 1F               MOV         word ptr 0x1f34[BX],AX 
0C45    EB B2                     JMP         L$115 
0C47                          L$118:
0C47    83 BF 06 0A 00            CMP         word ptr 0xa06[BX],0x0000 
0C4C    74 0E                     JE          L$120 
0C4E    89 F3                     MOV         BX,SI 
0C50    8C D9                     MOV         CX,DS 
0C52    E9 8B FD                  JMP         L$96 
0C55                          L$119:
0C55    84 D2                     TEST        DL,DL 
0C57    75 03                     JNE         L$120 
0C59    E9 59 FC                  JMP         L$84 
0C5C                          L$120:
0C5C    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
0C5F    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
0C62    C7 87 06 0A 00 00         MOV         word ptr 0xa06[BX],0x0000 
0C68    C6 47 05 00               MOV         byte ptr 0x5[BX],0x00 
0C6C    E9 77 F4                  JMP         L$1 
0C6F                          bool far IsUTF8Charset( char const far * ):
0C6F    53                        PUSH        BX 
0C70    51                        PUSH        CX 
0C71    56                        PUSH        SI 
0C72    57                        PUSH        DI 
0C73    89 C7                     MOV         DI,AX 
0C75    89 D6                     MOV         SI,DX 
0C77    BB 60 01                  MOV         BX,offset L$396 
0C7A    B9 00 00                  MOV         CX,Parser_DATA2 
0C7D    9A 00 00 00 00            CALL        stricmp_ 
0C82    85 C0                     TEST        AX,AX 
0C84    74 13                     JE          L$122 
0C86    BB 66 01                  MOV         BX,offset L$397 
0C89                          L$121:
0C89    B9 00 00                  MOV         CX,Parser_DATA2 
0C8C    89 F8                     MOV         AX,DI 
0C8E    89 F2                     MOV         DX,SI 
0C90    9A 00 00 00 00            CALL        stricmp_ 
0C95    85 C0                     TEST        AX,AX 
0C97    75 07                     JNE         L$124 
0C99                          L$122:
0C99    B0 01                     MOV         AL,0x01 
0C9B                          L$123:
0C9B    5F                        POP         DI 
0C9C    5E                        POP         SI 
0C9D    59                        POP         CX 
0C9E    5B                        POP         BX 
0C9F    C3                        RET         
0CA0                          L$124:
0CA0    30 C0                     XOR         AL,AL 
0CA2    EB F7                     JMP         L$123 
0CA4                          bool far IsLatin1Charset( char const far * ):
0CA4    53                        PUSH        BX 
0CA5    51                        PUSH        CX 
0CA6    56                        PUSH        SI 
0CA7    57                        PUSH        DI 
0CA8    89 C7                     MOV         DI,AX 
0CAA    89 D6                     MOV         SI,DX 
0CAC    BB 6B 01                  MOV         BX,offset L$398 
0CAF    B9 00 00                  MOV         CX,Parser_DATA2 
0CB2    9A 00 00 00 00            CALL        stricmp_ 
0CB7    85 C0                     TEST        AX,AX 
0CB9    74 DE                     JE          L$122 
0CBB    BB 76 01                  MOV         BX,offset L$399 
0CBE    EB C9                     JMP         L$121 
0CC0                          bool far IsLatin2Charset( char const far * ):
0CC0    53                        PUSH        BX 
0CC1    51                        PUSH        CX 
0CC2    56                        PUSH        SI 
0CC3    57                        PUSH        DI 
0CC4    89 C7                     MOV         DI,AX 
0CC6    89 D6                     MOV         SI,DX 
0CC8    BB 83 01                  MOV         BX,offset L$400 
0CCB    B9 00 00                  MOV         CX,Parser_DATA2 
0CCE    9A 00 00 00 00            CALL        stricmp_ 
0CD3    85 C0                     TEST        AX,AX 
0CD5    74 C2                     JE          L$122 
0CD7    BB 8E 01                  MOV         BX,offset L$401 
0CDA    EB AD                     JMP         L$121 
0CDC                          bool far IsCP1251Charset( char const far * ):
0CDC    53                        PUSH        BX 
0CDD    51                        PUSH        CX 
0CDE    56                        PUSH        SI 
0CDF    57                        PUSH        DI 
0CE0    89 C7                     MOV         DI,AX 
0CE2    89 D6                     MOV         SI,DX 
0CE4    BB 9B 01                  MOV         BX,offset L$402 
0CE7    B9 00 00                  MOV         CX,Parser_DATA2 
0CEA    9A 00 00 00 00            CALL        stricmp_ 
0CEF    85 C0                     TEST        AX,AX 
0CF1    74 A6                     JE          L$122 
0CF3    BB A8 01                  MOV         BX,offset L$403 
0CF6    B9 00 00                  MOV         CX,Parser_DATA2 
0CF9    89 F8                     MOV         AX,DI 
0CFB    89 F2                     MOV         DX,SI 
0CFD    9A 00 00 00 00            CALL        stricmp_ 
0D02    85 C0                     TEST        AX,AX 
0D04    74 93                     JE          L$122 
0D06    BB AF 01                  MOV         BX,offset L$404 
0D09    E9 7D FF                  JMP         L$121 
0D0C                          bool far IsCP866Charset( char const far * ):
0D0C    53                        PUSH        BX 
0D0D    51                        PUSH        CX 
0D0E    56                        PUSH        SI 
0D0F    57                        PUSH        DI 
0D10    89 C7                     MOV         DI,AX 
0D12    89 D6                     MOV         SI,DX 
0D14    BB B7 01                  MOV         BX,offset L$405 
0D17    B9 00 00                  MOV         CX,Parser_DATA2 
0D1A    9A 00 00 00 00            CALL        stricmp_ 
0D1F    85 C0                     TEST        AX,AX 
0D21    75 03                     JNE         L$126 
0D23                          L$125:
0D23    E9 73 FF                  JMP         L$122 
0D26                          L$126:
0D26    BB BD 01                  MOV         BX,offset L$406 
0D29    B9 00 00                  MOV         CX,Parser_DATA2 
0D2C    89 F8                     MOV         AX,DI 
0D2E    89 F2                     MOV         DX,SI 
0D30    9A 00 00 00 00            CALL        stricmp_ 
0D35    85 C0                     TEST        AX,AX 
0D37    74 EA                     JE          L$125 
0D39    BB C4 01                  MOV         BX,offset L$407 
0D3C    B9 00 00                  MOV         CX,Parser_DATA2 
0D3F    89 F8                     MOV         AX,DI 
0D41    89 F2                     MOV         DX,SI 
0D43    9A 00 00 00 00            CALL        stricmp_ 
0D48    85 C0                     TEST        AX,AX 
0D4A    74 D7                     JE          L$125 
0D4C    BB CB 01                  MOV         BX,offset L$408 
0D4F    E9 37 FF                  JMP         L$121 
0D52                          char const far * far GetCyrillicTransliteration( int ):
0D52    53                        PUSH        BX 
0D53    3D 01 04                  CMP         AX,0x0401 
0D56    75 08                     JNE         L$128 
0D58    B8 5D 02                  MOV         AX,offset L$473 
0D5B                          L$127:
0D5B    BA 00 00                  MOV         DX,Parser_DATA2 
0D5E    5B                        POP         BX 
0D5F    C3                        RET         
0D60                          L$128:
0D60    3D 51 04                  CMP         AX,0x0451 
0D63    75 05                     JNE         L$129 
0D65    B8 60 02                  MOV         AX,offset L$474 
0D68    EB F1                     JMP         L$127 
0D6A                          L$129:
0D6A    3D 10 04                  CMP         AX,0x0410 
0D6D    7C 17                     JL          L$130 
0D6F    3D 2F 04                  CMP         AX,0x042f 
0D72    7F 12                     JG          L$130 
0D74    89 C3                     MOV         BX,AX 
0D76    D1 E3                     SHL         BX,0x01 
0D78    D1 E3                     SHL         BX,0x01 
0D7A    36 8B 87 C0 EF            MOV         AX,word ptr SS:char const far * far char const far * far GetCyrillicTransliteration( int )::.0::upper[]-0x1040[BX] 
0D7F    36 8B 97 C2 EF            MOV         DX,word ptr SS:char const far * far char const far * far GetCyrillicTransliteration( int )::.0::upper[]-0x103e[BX] 
0D84    5B                        POP         BX 
0D85    C3                        RET         
0D86                          L$130:
0D86    3D 30 04                  CMP         AX,0x0430 
0D89    7C 17                     JL          L$131 
0D8B    3D 4F 04                  CMP         AX,0x044f 
0D8E    7F 12                     JG          L$131 
0D90    89 C3                     MOV         BX,AX 
0D92    D1 E3                     SHL         BX,0x01 
0D94    D1 E3                     SHL         BX,0x01 
0D96    36 8B 87 40 EF            MOV         AX,word ptr SS:char const far * far char const far * far GetCyrillicTransliteration( int )::.0::lower[]-0x10c0[BX] 
0D9B    36 8B 97 42 EF            MOV         DX,word ptr SS:char const far * far char const far * far GetCyrillicTransliteration( int )::.0::lower[]-0x10be[BX] 
0DA0    5B                        POP         BX 
0DA1    C3                        RET         
0DA2                          L$131:
0DA2    31 C0                     XOR         AX,AX 
0DA4    31 D2                     XOR         DX,DX 
0DA6    5B                        POP         BX 
0DA7    C3                        RET         
0DA8                          int far UnicodeToCP1251( int ):
0DA8    3D 01 04                  CMP         AX,0x0401 
0DAB    75 04                     JNE         L$132 
0DAD    B8 A8 00                  MOV         AX,0x00a8 
0DB0    C3                        RET         
0DB1                          L$132:
0DB1    3D 51 04                  CMP         AX,0x0451 
0DB4    75 04                     JNE         L$133 
0DB6    B8 B8 00                  MOV         AX,0x00b8 
0DB9    C3                        RET         
0DBA                          L$133:
0DBA    3D 10 04                  CMP         AX,0x0410 
0DBD    7C 09                     JL          L$135 
0DBF    3D 2F 04                  CMP         AX,0x042f 
0DC2    7F 04                     JG          L$135 
0DC4                          L$134:
0DC4    2D 50 03                  SUB         AX,0x0350 
0DC7    C3                        RET         
0DC8                          L$135:
0DC8    3D 30 04                  CMP         AX,0x0430 
0DCB    7C 05                     JL          L$136 
0DCD    3D 4F 04                  CMP         AX,0x044f 
0DD0    7E F2                     JLE         L$134 
0DD2                          L$136:
0DD2    B8 FF FF                  MOV         AX,0xffff 
0DD5    C3                        RET         
0DD6                          int far CP866ToUnicode( char unsigned ):
0DD6    3C 80                     CMP         AL,0x80 
0DD8    72 0A                     JB          L$138 
0DDA    3C 9F                     CMP         AL,0x9f 
0DDC    77 06                     JA          L$138 
0DDE                          L$137:
0DDE    30 E4                     XOR         AH,AH 
0DE0    05 90 03                  ADD         AX,0x0390 
0DE3    C3                        RET         
0DE4                          L$138:
0DE4    3C A0                     CMP         AL,0xa0 
0DE6    72 04                     JB          L$139 
0DE8    3C AF                     CMP         AL,0xaf 
0DEA    76 F2                     JBE         L$137 
0DEC                          L$139:
0DEC    3C E0                     CMP         AL,0xe0 
0DEE    72 0A                     JB          L$140 
0DF0    3C EF                     CMP         AL,0xef 
0DF2    77 06                     JA          L$140 
0DF4    30 E4                     XOR         AH,AH 
0DF6    05 60 03                  ADD         AX,0x0360 
0DF9    C3                        RET         
0DFA                          L$140:
0DFA    3C F0                     CMP         AL,0xf0 
0DFC    75 04                     JNE         L$141 
0DFE    B8 01 04                  MOV         AX,0x0401 
0E01    C3                        RET         
0E02                          L$141:
0E02    3C F1                     CMP         AL,0xf1 
0E04    75 04                     JNE         L$142 
0E06    B8 51 04                  MOV         AX,0x0451 
0E09    C3                        RET         
0E0A                          L$142:
0E0A    B8 FF FF                  MOV         AX,0xffff 
0E0D    C3                        RET         
0E0E                          char const far * far GetSingleByteString( char unsigned ):
0E0E    36 A2 00 00               MOV         byte ptr SS:char far char const far * far GetSingleByteString( char unsigned )::.0::buffer[],AL 
0E12    36 C6 06 01 00 00         MOV         byte ptr SS:char far char const far * far GetSingleByteString( char unsigned )::.0::buffer[]+0x1,0x00 
0E18    B8 00 00                  MOV         AX,offset char far char const far * far GetSingleByteString( char unsigned )::.0::buffer[] 
0E1B    8C D2                     MOV         DX,SS 
0E1D    C3                        RET         
0E1E                          char const far * far GetCP1251String( char unsigned ):
0E1E    51                        PUSH        CX 
0E1F    B1 07                     MOV         CL,0x07 
0E21    36 8A 26 00 00            MOV         AH,byte ptr SS:AppConfig far App::config 
0E26    D2 EC                     SHR         AH,CL 
0E28    84 E4                     TEST        AH,AH 
0E2A    75 05                     JNE         L$143 
0E2C    E8 00 00                  CALL        char const far * far GetSingleByteString( char unsigned ) 
0E2F    59                        POP         CX 
0E30    C3                        RET         
0E31                          L$143:
0E31    3C A8                     CMP         AL,0xa8 
0E33    75 05                     JNE         L$144 
0E35    B8 63 02                  MOV         AX,offset L$475 
0E38    EB 22                     JMP         L$148 
0E3A                          L$144:
0E3A    3C B8                     CMP         AL,0xb8 
0E3C    75 05                     JNE         L$145 
0E3E    B8 66 02                  MOV         AX,offset L$476 
0E41    EB 19                     JMP         L$148 
0E43                          L$145:
0E43    3C C0                     CMP         AL,0xc0 
0E45    72 0E                     JB          L$147 
0E47    3C DF                     CMP         AL,0xdf 
0E49    77 0A                     JA          L$147 
0E4B                          L$146:
0E4B    30 E4                     XOR         AH,AH 
0E4D    05 50 03                  ADD         AX,0x0350 
0E50    E8 00 00                  CALL        char const far * far GetCyrillicTransliteration( int ) 
0E53    59                        POP         CX 
0E54    C3                        RET         
0E55                          L$147:
0E55    3C E0                     CMP         AL,0xe0 
0E57    73 F2                     JAE         L$146 
0E59    B8 69 02                  MOV         AX,offset L$477 
0E5C                          L$148:
0E5C    BA 00 00                  MOV         DX,Parser_DATA2 
0E5F    59                        POP         CX 
0E60    C3                        RET         
0E61                          char const far * far GetCP866String( char unsigned ):
0E61    53                        PUSH        BX 
0E62    51                        PUSH        CX 
0E63    88 C2                     MOV         DL,AL 
0E65    30 F6                     XOR         DH,DH 
0E67    89 D0                     MOV         AX,DX 
0E69    E8 00 00                  CALL        int far CP866ToUnicode( char unsigned ) 
0E6C    B1 07                     MOV         CL,0x07 
0E6E    36 8A 1E 00 00            MOV         BL,byte ptr SS:AppConfig far App::config 
0E73    D2 EB                     SHR         BL,CL 
0E75    85 C0                     TEST        AX,AX 
0E77    7C 11                     JL          L$150 
0E79    84 DB                     TEST        BL,BL 
0E7B    74 06                     JE          L$149 
0E7D    E8 00 00                  CALL        char const far * far GetCyrillicTransliteration( int ) 
0E80    59                        POP         CX 
0E81    5B                        POP         BX 
0E82    C3                        RET         
0E83                          L$149:
0E83    E8 00 00                  CALL        int far UnicodeToCP1251( int ) 
0E86    30 E4                     XOR         AH,AH 
0E88    EB 0F                     JMP         L$152 
0E8A                          L$150:
0E8A    84 DB                     TEST        BL,BL 
0E8C    74 09                     JE          L$151 
0E8E    B8 6B 02                  MOV         AX,offset L$478 
0E91    BA 00 00                  MOV         DX,Parser_DATA2 
0E94    59                        POP         CX 
0E95    5B                        POP         BX 
0E96    C3                        RET         
0E97                          L$151:
0E97    89 D0                     MOV         AX,DX 
0E99                          L$152:
0E99    E8 00 00                  CALL        char const far * far GetSingleByteString( char unsigned ) 
0E9C    59                        POP         CX 
0E9D    5B                        POP         BX 
0E9E    C3                        RET         

Routine Size: 1646 bytes,    Routine Base: Parser_TEXT + 0831

0E9F                          char const far * far HTMLParser::GetUnicodeString( int ):
0E9F    53                        PUSH        BX 
0EA0    51                        PUSH        CX 
0EA1    55                        PUSH        BP 
0EA2    89 E5                     MOV         BP,SP 
0EA4    50                        PUSH        AX 
0EA5    89 C2                     MOV         DX,AX 
0EA7    31 C9                     XOR         CX,CX 
0EA9    31 DB                     XOR         BX,BX 
0EAB    E8 00 00                  CALL        int far UnicodeToCP1251( int ) 
0EAE    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0EB1    85 C0                     TEST        AX,AX 
0EB3    7C 23                     JL          L$154 
0EB5    B1 07                     MOV         CL,0x07 
0EB7    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0EBB    D2 E8                     SHR         AL,CL 
0EBD    84 C0                     TEST        AL,AL 
0EBF    74 0D                     JE          L$153 
0EC1    89 D0                     MOV         AX,DX 
0EC3    E8 00 00                  CALL        char const far * far GetCyrillicTransliteration( int ) 
0EC6    85 D2                     TEST        DX,DX 
0EC8    75 59                     JNE         L$159 
0ECA    85 C0                     TEST        AX,AX 
0ECC    75 55                     JNE         L$159 
0ECE                          L$153:
0ECE    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0ED1    30 E4                     XOR         AH,AH 
0ED3    E8 00 00                  CALL        char const far * far GetSingleByteString( char unsigned ) 
0ED6    EB 4B                     JMP         L$159 
0ED8                          L$154:
0ED8    81 FA 80 00               CMP         DX,0x0080 
0EDC    7C 11                     JL          L$155 
0EDE    81 FA FF 00               CMP         DX,0x00ff 
0EE2    7F 0B                     JG          L$155 
0EE4    B9 00 00                  MOV         CX,offset TextEncodingPage far UTF8_Latin1Supplement 
0EE7    8C D3                     MOV         BX,SS 
0EE9    81 EA 80 00               SUB         DX,0x0080 
0EED    EB 15                     JMP         L$156 
0EEF                          L$155:
0EEF    81 FA 00 01               CMP         DX,0x0100 
0EF3    7C 0F                     JL          L$156 
0EF5    81 FA 7F 01               CMP         DX,0x017f 
0EF9    7F 09                     JG          L$156 
0EFB    B9 00 00                  MOV         CX,offset TextEncodingPage far UTF8_LatinExtendedA 
0EFE    8C D3                     MOV         BX,SS 
0F00    81 EA 00 01               SUB         DX,0x0100 
0F04                          L$156:
0F04    85 DB                     TEST        BX,BX 
0F06    75 04                     JNE         L$157 
0F08    85 C9                     TEST        CX,CX 
0F0A    74 11                     JE          L$158 
0F0C                          L$157:
0F0C    D1 E2                     SHL         DX,0x01 
0F0E    D1 E2                     SHL         DX,0x01 
0F10    8E DB                     MOV         DS,BX 
0F12    89 CB                     MOV         BX,CX 
0F14    01 D3                     ADD         BX,DX 
0F16    8B 07                     MOV         AX,word ptr [BX] 
0F18    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0F1B    EB 06                     JMP         L$159 
0F1D                          L$158:
0F1D    B8 6D 02                  MOV         AX,offset L$479 
0F20    BA 00 00                  MOV         DX,Parser_DATA2 
0F23                          L$159:
0F23    89 EC                     MOV         SP,BP 
0F25    5D                        POP         BP 
0F26    59                        POP         CX 
0F27    5B                        POP         BX 
0F28    CB                        RETF        

Routine Size: 138 bytes,    Routine Base: Parser_TEXT + 0E9F

0F29                          void far HTMLParser::ReplaceAmpersandEscapeSequences( char far *, bool ):
0F29    51                        PUSH        CX 
0F2A    56                        PUSH        SI 
0F2B    57                        PUSH        DI 
0F2C    55                        PUSH        BP 
0F2D    89 E5                     MOV         BP,SP 
0F2F    83 EC 20                  SUB         SP,0x0020 
0F32    89 C6                     MOV         SI,AX 
0F34    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0F37    88 5E FC                  MOV         byte ptr -0x4[BP],BL 
0F3A                          L$160:
0F3A    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0F3D    8A 04                     MOV         AL,byte ptr [SI] 
0F3F    84 C0                     TEST        AL,AL 
0F41    74 3A                     JE          L$163 
0F43    3C 26                     CMP         AL,0x26 
0F45    75 39                     JNE         L$164 
0F47    31 D2                     XOR         DX,DX 
0F49    46                        INC         SI 
0F4A                          L$161:
0F4A    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0F4D    89 F3                     MOV         BX,SI 
0F4F    01 D3                     ADD         BX,DX 
0F51    8A 07                     MOV         AL,byte ptr [BX] 
0F53    84 C0                     TEST        AL,AL 
0F55    74 11                     JE          L$162 
0F57    3C 3B                     CMP         AL,0x3b 
0F59    74 0D                     JE          L$162 
0F5B    30 E4                     XOR         AH,AH 
0F5D    0E                        PUSH        CS 
0F5E    E8 21 02                  CALL        bool far HTMLParser::IsWhiteSpace( char ) 
0F61    84 C0                     TEST        AL,AL 
0F63    75 03                     JNE         L$162 
0F65    42                        INC         DX 
0F66    EB E2                     JMP         L$161 
0F68                          L$162:
0F68    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0F6B    89 F3                     MOV         BX,SI 
0F6D    01 D3                     ADD         BX,DX 
0F6F    80 3F 3B                  CMP         byte ptr [BX],0x3b 
0F72    75 0F                     JNE         L$165 
0F74    89 F0                     MOV         AX,SI 
0F76    01 D0                     ADD         AX,DX 
0F78    8C D9                     MOV         CX,DS 
0F7A    40                        INC         AX 
0F7B    EB 0C                     JMP         L$166 
0F7D                          L$163:
0F7D    E9 03 05                  JMP         L$238 
0F80                          L$164:
0F80    E9 FB 01                  JMP         L$190 
0F83                          L$165:
0F83    8C D9                     MOV         CX,DS 
0F85    89 F0                     MOV         AX,SI 
0F87    01 D0                     ADD         AX,DX 
0F89                          L$166:
0F89    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0F8C    89 4E EE                  MOV         word ptr -0x12[BP],CX 
0F8F    85 D2                     TEST        DX,DX 
0F91    7E 58                     JLE         L$170 
0F93    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0F96    80 3C 23                  CMP         byte ptr [SI],0x23 
0F99    75 53                     JNE         L$171 
0F9B    8A 44 01                  MOV         AL,byte ptr 0x1[SI] 
0F9E    3C 78                     CMP         AL,0x78 
0FA0    74 04                     JE          L$167 
0FA2    3C 58                     CMP         AL,0x58 
0FA4    75 15                     JNE         L$168 
0FA6                          L$167:
0FA6    B8 10 00                  MOV         AX,0x0010 
0FA9    50                        PUSH        AX 
0FAA    8D 44 02                  LEA         AX,0x2[SI] 
0FAD    31 DB                     XOR         BX,BX 
0FAF    31 C9                     XOR         CX,CX 
0FB1    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0FB4    9A 00 00 00 00            CALL        strtol_ 
0FB9    EB 0A                     JMP         L$169 
0FBB                          L$168:
0FBB    8D 44 01                  LEA         AX,0x1[SI] 
0FBE    8C DA                     MOV         DX,DS 
0FC0    9A 00 00 00 00            CALL        atoi_ 
0FC5                          L$169:
0FC5    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0FC8    4E                        DEC         SI 
0FC9    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0FCC    3D 20 00                  CMP         AX,0x0020 
0FCF    7E 1F                     JLE         L$172 
0FD1    3D 80 00                  CMP         AX,0x0080 
0FD4    7D 1A                     JGE         L$172 
0FD6    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0FD9    88 04                     MOV         byte ptr [SI],AL 
0FDB    8D 44 01                  LEA         AX,0x1[SI] 
0FDE    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
0FE1    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
0FE4    8C DA                     MOV         DX,DS 
0FE6    9A 00 00 00 00            CALL        strcpy_ 
0FEB                          L$170:
0FEB    E9 90 01                  JMP         L$190 
0FEE                          L$171:
0FEE    EB 35                     JMP         L$173 
0FF0                          L$172:
0FF0    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0FF3    0E                        PUSH        CS 
0FF4    E8 00 00                  CALL        char const far * far HTMLParser::GetUnicodeString( int ) 
0FF7    89 C3                     MOV         BX,AX 
0FF9    89 D1                     MOV         CX,DX 
0FFB    9A 00 00 00 00            CALL        strlen_ 
1000    89 C7                     MOV         DI,AX 
1002    50                        PUSH        AX 
1003    89 F0                     MOV         AX,SI 
1005    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
1008    9A 00 00 00 00            CALL        memcpy_ 
100D    89 F0                     MOV         AX,SI 
100F    01 F8                     ADD         AX,DI 
1011    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
1014    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
1017    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
101A    9A 00 00 00 00            CALL        strcpy_ 
101F    8D 45 FF                  LEA         AX,-0x1[DI] 
1022    E9 57 01                  JMP         L$189 
1025                          L$173:
1025    C7 46 F8 FF FF            MOV         word ptr -0x8[BP],0xffff 
102A    C7 46 F2 00 00            MOV         word ptr -0xe[BP],0x0000 
102F    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1032    B5 01                     MOV         CH,0x01 
1034    EB 09                     JMP         L$175 
1036                          L$174:
1036    FF 46 F2                  INC         word ptr -0xe[BP] 
1039    83 7E F2 67               CMP         word ptr -0xe[BP],0x0067 
103D    73 48                     JAE         L$179 
103F                          L$175:
103F    B1 03                     MOV         CL,0x03 
1041    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
1044    D3 E3                     SHL         BX,CL 
1046    36 8B 87 00 00            MOV         AX,word ptr SS:char const far * far ampersandEscapeSequences[][BX] 
104B    89 46 EA                  MOV         word ptr -0x16[BP],AX 
104E    36 8E 9F 02 00            MOV         DS,word ptr SS:char const far * far ampersandEscapeSequences[]+0x2[BX] 
1053    31 C0                     XOR         AX,AX 
1055    EB 01                     JMP         L$177 
1057                          L$176:
1057    40                        INC         AX 
1058                          L$177:
1058    39 D0                     CMP         AX,DX 
105A    7D 17                     JGE         L$178 
105C    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
105F    01 C3                     ADD         BX,AX 
1061    80 3F 00                  CMP         byte ptr [BX],0x00 
1064    74 D0                     JE          L$174 
1066    89 F7                     MOV         DI,SI 
1068    01 C7                     ADD         DI,AX 
106A    26 8A 0D                  MOV         CL,byte ptr ES:[DI] 
106D    3A 0F                     CMP         CL,byte ptr [BX] 
106F    75 C5                     JNE         L$174 
1071    EB E4                     JMP         L$176 
1073                          L$178:
1073    84 ED                     TEST        CH,CH 
1075    74 BF                     JE          L$174 
1077    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
107A    01 D3                     ADD         BX,DX 
107C    80 3F 00                  CMP         byte ptr [BX],0x00 
107F    75 B5                     JNE         L$174 
1081    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1084    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1087                          L$179:
1087    83 7E F8 FF               CMP         word ptr -0x8[BP],0xffff 
108B    75 2F                     JNE         L$182 
108D    C7 46 F6 00 00            MOV         word ptr -0xa[BP],0x0000 
1092    EB 09                     JMP         L$181 
1094                          L$180:
1094    FF 46 F6                  INC         word ptr -0xa[BP] 
1097    83 7E F6 67               CMP         word ptr -0xa[BP],0x0067 
109B    73 1F                     JAE         L$182 
109D                          L$181:
109D    B1 03                     MOV         CL,0x03 
109F    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
10A2    D3 E3                     SHL         BX,CL 
10A4    36 8B 87 00 00            MOV         AX,word ptr SS:char const far * far ampersandEscapeSequences[][BX] 
10A9    89 46 E8                  MOV         word ptr -0x18[BP],AX 
10AC    36 8B 87 02 00            MOV         AX,word ptr SS:char const far * far ampersandEscapeSequences[]+0x2[BX] 
10B1    89 46 EC                  MOV         word ptr -0x14[BP],AX 
10B4    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
10B8    31 C9                     XOR         CX,CX 
10BA    EB 03                     JMP         L$184 
10BC                          L$182:
10BC    EB 61                     JMP         L$187 
10BE                          L$183:
10BE    41                        INC         CX 
10BF                          L$184:
10BF    39 D1                     CMP         CX,DX 
10C1    7D 40                     JGE         L$185 
10C3    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
10C6    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
10C9    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
10CC    01 CB                     ADD         BX,CX 
10CE    8E D8                     MOV         DS,AX 
10D0    80 3F 00                  CMP         byte ptr [BX],0x00 
10D3    74 BF                     JE          L$180 
10D5    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
10D8    89 F7                     MOV         DI,SI 
10DA    01 CF                     ADD         DI,CX 
10DC    8A 05                     MOV         AL,byte ptr [DI] 
10DE    88 46 E2                  MOV         byte ptr -0x1e[BP],AL 
10E1    C6 46 E3 00               MOV         byte ptr -0x1d[BP],0x00 
10E5    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
10E8    9A 00 00 00 00            CALL        tolower_ 
10ED    89 C7                     MOV         DI,AX 
10EF    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
10F2    8A 1F                     MOV         BL,byte ptr [BX] 
10F4    30 FF                     XOR         BH,BH 
10F6    89 D8                     MOV         AX,BX 
10F8    9A 00 00 00 00            CALL        tolower_ 
10FD    39 C7                     CMP         DI,AX 
10FF    75 93                     JNE         L$180 
1101    EB BB                     JMP         L$183 
1103                          L$185:
1103    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
1107    74 8B                     JE          L$180 
1109    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
110C    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
110F    01 D3                     ADD         BX,DX 
1111    80 3F 00                  CMP         byte ptr [BX],0x00 
1114    74 03                     JE          L$186 
1116    E9 7B FF                  JMP         L$180 
1119                          L$186:
1119    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
111C    89 46 F8                  MOV         word ptr -0x8[BP],AX 
111F                          L$187:
111F    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1122    3D FF FF                  CMP         AX,0xffff 
1125    74 57                     JE          L$190 
1127    B1 03                     MOV         CL,0x03 
1129    89 C3                     MOV         BX,AX 
112B    D3 E3                     SHL         BX,CL 
112D    36 8B 87 04 00            MOV         AX,word ptr SS:char const far * far ampersandEscapeSequences[]+0x4[BX] 
1132    89 46 E0                  MOV         word ptr -0x20[BP],AX 
1135    36 8B 8F 06 00            MOV         CX,word ptr SS:char const far * far ampersandEscapeSequences[]+0x6[BX] 
113A    4E                        DEC         SI 
113B    89 CA                     MOV         DX,CX 
113D    9A 00 00 00 00            CALL        strlen_ 
1142    89 C7                     MOV         DI,AX 
1144    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
1147    50                        PUSH        AX 
1148    8B 5E E0                  MOV         BX,word ptr -0x20[BP] 
114B    89 F0                     MOV         AX,SI 
114D    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
1150    9A 00 00 00 00            CALL        memcpy_ 
1155    89 F0                     MOV         AX,SI 
1157    01 F8                     ADD         AX,DI 
1159    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
115C    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
115F    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
1162    9A 00 00 00 00            CALL        strcpy_ 
1167    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
116B    74 0B                     JE          L$188 
116D    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1170    80 3C 1F                  CMP         byte ptr [SI],0x1f 
1173    75 03                     JNE         L$188 
1175    C6 04 20                  MOV         byte ptr [SI],0x20 
1178                          L$188:
1178    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
117B    48                        DEC         AX 
117C                          L$189:
117C    01 C6                     ADD         SI,AX 
117E                          L$190:
117E    46                        INC         SI 
117F    E9 B8 FD                  JMP         L$160 

Routine Size: 601 bytes,    Routine Base: Parser_TEXT + 0F29

1182                          bool far HTMLParser::IsWhiteSpace( char ):
1182    3C 20                     CMP         AL,0x20 
1184    74 0C                     JE          L$191 
1186    3C 0A                     CMP         AL,0x0a 
1188    74 08                     JE          L$191 
118A    3C 09                     CMP         AL,0x09 
118C    74 04                     JE          L$191 
118E    3C 0D                     CMP         AL,0x0d 
1190    75 03                     JNE         L$192 
1192                          L$191:
1192    B0 01                     MOV         AL,0x01 
1194    CB                        RETF        
1195                          L$192:
1195    30 C0                     XOR         AL,AL 
1197    CB                        RETF        

Routine Size: 22 bytes,    Routine Base: Parser_TEXT + 1182

1198                          void far HTMLParser::Write( char const far * ):
1198    56                        PUSH        SI 
1199    57                        PUSH        DI 
119A    89 C7                     MOV         DI,AX 
119C    89 D6                     MOV         SI,DX 
119E    89 D8                     MOV         AX,BX 
11A0    89 CA                     MOV         DX,CX 
11A2    9A 00 00 00 00            CALL        strlen_ 
11A7    50                        PUSH        AX 
11A8    89 F8                     MOV         AX,DI 
11AA    89 F2                     MOV         DX,SI 
11AC    0E                        PUSH        CS 
11AD    E8 00 00                  CALL        void far HTMLParser::Parse( char far *, int unsigned ) 
11B0    5F                        POP         DI 
11B1    5E                        POP         SI 
11B2    CB                        RETF        

Routine Size: 27 bytes,    Routine Base: Parser_TEXT + 1198

11B3                          void far HTMLParser::Parse( char far *, int unsigned ):
11B3    56                        PUSH        SI 
11B4    57                        PUSH        DI 
11B5    55                        PUSH        BP 
11B6    89 E5                     MOV         BP,SP 
11B8    83 EC 0E                  SUB         SP,0x000e 
11BB    89 C6                     MOV         SI,AX 
11BD    89 56 F4                  MOV         word ptr -0xc[BP],DX 
11C0    89 5E F8                  MOV         word ptr -0x8[BP],BX 
11C3    89 4E FA                  MOV         word ptr -0x6[BP],CX 
11C6    E9 84 00                  JMP         L$202 
11C9                          L$193:
11C9    80 BC 26 0A 00            CMP         byte ptr 0xa26[SI],0x00 
11CE    75 60                     JNE         L$198 
11D0    C6 84 26 0A 01            MOV         byte ptr 0xa26[SI],0x01 
11D5    C7 84 2A 0A 00 00         MOV         word ptr 0xa2a[SI],0x0000 
11DB    C7 84 2C 0A 00 00         MOV         word ptr 0xa2c[SI],0x0000 
11E1    88 C4                     MOV         AH,AL 
11E3    80 E4 E0                  AND         AH,0xe0 
11E6    80 FC C0                  CMP         AH,0xc0 
11E9    75 16                     JNE         L$195 
11EB    C7 84 28 0A 02 00         MOV         word ptr 0xa28[SI],0x0002 
11F1    24 1F                     AND         AL,0x1f 
11F3                          L$194:
11F3    30 E4                     XOR         AH,AH 
11F5    89 84 2A 0A               MOV         word ptr 0xa2a[SI],AX 
11F9    C7 84 2C 0A 00 00         MOV         word ptr 0xa2c[SI],0x0000 
11FF    EB 31                     JMP         L$199 
1201                          L$195:
1201    88 C4                     MOV         AH,AL 
1203    80 E4 F0                  AND         AH,0xf0 
1206    80 FC E0                  CMP         AH,0xe0 
1209    75 0A                     JNE         L$196 
120B    C7 84 28 0A 03 00         MOV         word ptr 0xa28[SI],0x0003 
1211    24 0F                     AND         AL,0x0f 
1213    EB DE                     JMP         L$194 
1215                          L$196:
1215    88 C4                     MOV         AH,AL 
1217    80 E4 F8                  AND         AH,0xf8 
121A    80 FC F0                  CMP         AH,0xf0 
121D    75 0A                     JNE         L$197 
121F    C7 84 28 0A 04 00         MOV         word ptr 0xa28[SI],0x0004 
1225    24 07                     AND         AL,0x07 
1227    EB CA                     JMP         L$194 
1229                          L$197:
1229    C6 84 26 0A 00            MOV         byte ptr 0xa26[SI],0x00 
122E    EB 1D                     JMP         L$202 
1230                          L$198:
1230    EB 3B                     JMP         L$203 
1232                          L$199:
1232    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
1235    80 BC 26 0A 00            CMP         byte ptr 0xa26[SI],0x00 
123A    74 11                     JE          L$202 
123C    FF 8C 28 0A               DEC         word ptr 0xa28[SI] 
1240                          L$200:
1240    B9 06 00                  MOV         CX,0x0006 
1243                          L$201:
1243    D1 A4 2A 0A               SHL         word ptr 0xa2a[SI],0x01 
1247    D1 94 2C 0A               RCL         word ptr 0xa2c[SI],0x01 
124B    E2 F6                     LOOP        L$201 
124D                          L$202:
124D    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
1251    74 62                     JE          L$207 
1253    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
1257    84 C0                     TEST        AL,AL 
1259    75 5A                     JNE         L$207 
125B    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
125E    8A 07                     MOV         AL,byte ptr [BX] 
1260    FF 46 F8                  INC         word ptr -0x8[BP] 
1263    FF 4E 0A                  DEC         word ptr 0xa[BP] 
1266    3C 7F                     CMP         AL,0x7f 
1268    77 62                     JA          L$209 
126A    E9 4E 01                  JMP         L$232 
126D                          L$203:
126D    24 3F                     AND         AL,0x3f 
126F    09 84 2A 0A               OR          word ptr 0xa2a[SI],AX 
1273    FF 8C 28 0A               DEC         word ptr 0xa28[SI] 
1277    8B 84 28 0A               MOV         AX,word ptr 0xa28[SI] 
127B    85 C0                     TEST        AX,AX 
127D    75 C1                     JNE         L$200 
127F    88 84 26 0A               MOV         byte ptr 0xa26[SI],AL 
1283    8B 84 2A 0A               MOV         AX,word ptr 0xa2a[SI] 
1287    0E                        PUSH        CS 
1288    E8 00 00                  CALL        char const far * far HTMLParser::GetUnicodeString( int ) 
128B    89 C7                     MOV         DI,AX 
128D    89 56 FC                  MOV         word ptr -0x4[BP],DX 
1290    EB 0E                     JMP         L$205 
1292                          L$204:
1292    88 C3                     MOV         BL,AL 
1294    30 FF                     XOR         BH,BH 
1296    89 F0                     MOV         AX,SI 
1298    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
129B    0E                        PUSH        CS 
129C    E8 00 00                  CALL        void far HTMLParser::ParseChar( char ) 
129F    47                        INC         DI 
12A0                          L$205:
12A0    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
12A3    85 C0                     TEST        AX,AX 
12A5    75 04                     JNE         L$206 
12A7    85 FF                     TEST        DI,DI 
12A9    74 A2                     JE          L$202 
12AB                          L$206:
12AB    8E D8                     MOV         DS,AX 
12AD    8A 05                     MOV         AL,byte ptr [DI] 
12AF    84 C0                     TEST        AL,AL 
12B1    75 DF                     JNE         L$204 
12B3    EB 98                     JMP         L$202 
12B5                          L$207:
12B5    E9 19 01                  JMP         L$233 
12B8                          L$208:
12B8    30 E4                     XOR         AH,AH 
12BA    89 C3                     MOV         BX,AX 
12BC    D1 E3                     SHL         BX,0x01 
12BE    D1 E3                     SHL         BX,0x01 
12C0    36 8B BF 00 FE            MOV         DI,word ptr SS:TextEncodingPage far ISO_8859_1_Encoding-0x200[BX] 
12C5    36 8B 8F 02 FE            MOV         CX,word ptr SS:TextEncodingPage far ISO_8859_1_Encoding-0x1fe[BX] 
12CA    EB 11                     JMP         L$211 
12CC                          L$209:
12CC    E9 BE 00                  JMP         L$227 
12CF                          L$210:
12CF    88 C3                     MOV         BL,AL 
12D1    30 FF                     XOR         BH,BH 
12D3    89 F0                     MOV         AX,SI 
12D5    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
12D8    0E                        PUSH        CS 
12D9    E8 00 00                  CALL        void far HTMLParser::ParseChar( char ) 
12DC    47                        INC         DI 
12DD                          L$211:
12DD    85 C9                     TEST        CX,CX 
12DF    75 07                     JNE         L$213 
12E1    85 FF                     TEST        DI,DI 
12E3    75 03                     JNE         L$213 
12E5                          L$212:
12E5    E9 65 FF                  JMP         L$202 
12E8                          L$213:
12E8    8E D9                     MOV         DS,CX 
12EA    8A 05                     MOV         AL,byte ptr [DI] 
12EC    84 C0                     TEST        AL,AL 
12EE    75 DF                     JNE         L$210 
12F0    EB F3                     JMP         L$212 
12F2                          L$214:
12F2    30 E4                     XOR         AH,AH 
12F4    89 C3                     MOV         BX,AX 
12F6    D1 E3                     SHL         BX,0x01 
12F8    D1 E3                     SHL         BX,0x01 
12FA    36 8B BF 00 FE            MOV         DI,word ptr SS:TextEncodingPage far ISO_8859_2_Encoding-0x200[BX] 
12FF    36 8B 87 02 FE            MOV         AX,word ptr SS:TextEncodingPage far ISO_8859_2_Encoding-0x1fe[BX] 
1304    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1307    EB 0E                     JMP         L$216 
1309                          L$215:
1309    88 C3                     MOV         BL,AL 
130B    30 FF                     XOR         BH,BH 
130D    89 F0                     MOV         AX,SI 
130F    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1312    0E                        PUSH        CS 
1313    E8 00 00                  CALL        void far HTMLParser::ParseChar( char ) 
1316    47                        INC         DI 
1317                          L$216:
1317    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
131A    85 C0                     TEST        AX,AX 
131C    75 04                     JNE         L$217 
131E    85 FF                     TEST        DI,DI 
1320    74 C3                     JE          L$212 
1322                          L$217:
1322    8E D8                     MOV         DS,AX 
1324    8A 05                     MOV         AL,byte ptr [DI] 
1326    84 C0                     TEST        AL,AL 
1328    75 DF                     JNE         L$215 
132A    EB B9                     JMP         L$212 
132C                          L$218:
132C    30 E4                     XOR         AH,AH 
132E    E8 00 00                  CALL        char const far * far GetCP1251String( char unsigned ) 
1331    89 C7                     MOV         DI,AX 
1333    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1336    EB 0E                     JMP         L$220 
1338                          L$219:
1338    88 C3                     MOV         BL,AL 
133A    30 FF                     XOR         BH,BH 
133C    89 F0                     MOV         AX,SI 
133E    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1341    0E                        PUSH        CS 
1342    E8 00 00                  CALL        void far HTMLParser::ParseChar( char ) 
1345    47                        INC         DI 
1346                          L$220:
1346    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
1349    85 C0                     TEST        AX,AX 
134B    75 04                     JNE         L$221 
134D    85 FF                     TEST        DI,DI 
134F    74 94                     JE          L$212 
1351                          L$221:
1351    8E D8                     MOV         DS,AX 
1353    8A 05                     MOV         AL,byte ptr [DI] 
1355    84 C0                     TEST        AL,AL 
1357    75 DF                     JNE         L$219 
1359    EB 8A                     JMP         L$212 
135B                          L$222:
135B    30 E4                     XOR         AH,AH 
135D    E8 00 00                  CALL        char const far * far GetCP866String( char unsigned ) 
1360    89 C7                     MOV         DI,AX 
1362    89 56 F2                  MOV         word ptr -0xe[BP],DX 
1365    EB 0E                     JMP         L$224 
1367                          L$223:
1367    88 C3                     MOV         BL,AL 
1369    30 FF                     XOR         BH,BH 
136B    89 F0                     MOV         AX,SI 
136D    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1370    0E                        PUSH        CS 
1371    E8 00 00                  CALL        void far HTMLParser::ParseChar( char ) 
1374    47                        INC         DI 
1375                          L$224:
1375    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1378    85 C0                     TEST        AX,AX 
137A    75 07                     JNE         L$226 
137C    85 FF                     TEST        DI,DI 
137E    75 03                     JNE         L$226 
1380                          L$225:
1380    E9 CA FE                  JMP         L$202 
1383                          L$226:
1383    8E D8                     MOV         DS,AX 
1385    8A 05                     MOV         AL,byte ptr [DI] 
1387    84 C0                     TEST        AL,AL 
1389    75 DC                     JNE         L$223 
138B    EB F3                     JMP         L$225 
138D                          L$227:
138D    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
1390    8A A4 2E 0A               MOV         AH,byte ptr 0xa2e[SI] 
1394    80 FC 02                  CMP         AH,0x02 
1397    72 11                     JB          L$229 
1399    77 03                     JA          L$228 
139B    E9 54 FF                  JMP         L$214 
139E                          L$228:
139E    80 FC 04                  CMP         AH,0x04 
13A1    74 B8                     JE          L$222 
13A3    80 FC 03                  CMP         AH,0x03 
13A6    74 84                     JE          L$218 
13A8    EB D6                     JMP         L$225 
13AA                          L$229:
13AA    80 FC 01                  CMP         AH,0x01 
13AD    75 03                     JNE         L$230 
13AF    E9 06 FF                  JMP         L$208 
13B2                          L$230:
13B2    84 E4                     TEST        AH,AH 
13B4    75 03                     JNE         L$231 
13B6    E9 10 FE                  JMP         L$193 
13B9                          L$231:
13B9    EB C5                     JMP         L$225 
13BB                          L$232:
13BB    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
13BE    C6 84 26 0A 00            MOV         byte ptr 0xa26[SI],0x00 
13C3    30 E4                     XOR         AH,AH 
13C5    89 C3                     MOV         BX,AX 
13C7    89 F0                     MOV         AX,SI 
13C9    8C DA                     MOV         DX,DS 
13CB    0E                        PUSH        CS 
13CC    E8 00 00                  CALL        void far HTMLParser::ParseChar( char ) 
13CF    EB AF                     JMP         L$225 
13D1                          L$233:
13D1    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
13D5    84 C0                     TEST        AL,AL 
13D7    74 43                     JE          L$234 
13D9    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
13DC    83 BC 24 0A 00            CMP         word ptr 0xa24[SI],0x0000 
13E1    7C 39                     JL          L$234 
13E3    31 C0                     XOR         AX,AX 
13E5    50                        PUSH        AX 
13E6    C5 1C                     LDS         BX,dword ptr [SI] 
13E8    8B 87 46 02               MOV         AX,word ptr 0x246[BX] 
13EC    8B 97 48 02               MOV         DX,word ptr 0x248[BX] 
13F0    05 22 1D                  ADD         AX,0x1d22 
13F3    BB 6F 02                  MOV         BX,offset L$480 
13F6    B9 00 00                  MOV         CX,Parser_DATA2 
13F9    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
13FE    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
1401    C7 84 06 0A 00 00         MOV         word ptr 0xa06[SI],0x0000 
1407    C6 44 05 00               MOV         byte ptr 0x5[SI],0x00 
140B    89 F0                     MOV         AX,SI 
140D    8C DA                     MOV         DX,DS 
140F    0E                        PUSH        CS 
1410    E8 00 00                  CALL        void far HTMLParser::UnwindContextStack() 
1413    89 F0                     MOV         AX,SI 
1415    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1418    0E                        PUSH        CS 
1419    E8 00 00                  CALL        void far HTMLParser::Finish() 
141C                          L$234:
141C    89 EC                     MOV         SP,BP 
141E                          L$235:
141E    5D                        POP         BP 
141F    5F                        POP         DI 
1420    5E                        POP         SI 
1421    CA 02 00                  RETF        0x0002 

Routine Size: 625 bytes,    Routine Base: Parser_TEXT + 11B3

1424                          void far HTMLParser::SetTextEncoding( TextEncoding::Type ):
1424    56                        PUSH        SI 
1425    89 C6                     MOV         SI,AX 
1427    8E DA                     MOV         DS,DX 
1429    88 9C 2E 0A               MOV         byte ptr 0xa2e[SI],BL 
142D    C6 84 26 0A 00            MOV         byte ptr 0xa26[SI],0x00 
1432    5E                        POP         SI 
1433    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: Parser_TEXT + 1424

1434                          void far HTMLParser::PushPreFormatted():
1434    53                        PUSH        BX 
1435    89 C3                     MOV         BX,AX 
1437    8E DA                     MOV         DS,DX 
1439    FF 87 30 0A               INC         word ptr 0xa30[BX] 
143D    5B                        POP         BX 
143E    CB                        RETF        

Routine Size: 11 bytes,    Routine Base: Parser_TEXT + 1434

143F                          void far HTMLParser::PopPreFormatted():
143F    53                        PUSH        BX 
1440    89 C3                     MOV         BX,AX 
1442    8E DA                     MOV         DS,DX 
1444    83 BF 30 0A 00            CMP         word ptr 0xa30[BX],0x0000 
1449    76 04                     JBE         L$236 
144B    FF 8F 30 0A               DEC         word ptr 0xa30[BX] 
144F                          L$236:
144F    5B                        POP         BX 
1450    CB                        RETF        

Routine Size: 18 bytes,    Routine Base: Parser_TEXT + 143F

1451                          void far HTMLParser::ParseChar( char ):
1451    51                        PUSH        CX 
1452    56                        PUSH        SI 
1453    57                        PUSH        DI 
1454    55                        PUSH        BP 
1455    89 E5                     MOV         BP,SP 
1457    83 EC 08                  SUB         SP,0x0008 
145A    89 C6                     MOV         SI,AX 
145C    89 56 FC                  MOV         word ptr -0x4[BP],DX 
145F    88 D9                     MOV         CL,BL 
1461    8E DA                     MOV         DS,DX 
1463    8A 44 04                  MOV         AL,byte ptr 0x4[SI] 
1466    3C 02                     CMP         AL,0x02 
1468    72 3F                     JB          L$243 
146A    76 40                     JBE         L$244 
146C    3C 06                     CMP         AL,0x06 
146E    74 3F                     JE          L$245 
1470    3C 04                     CMP         AL,0x04 
1472    74 3E                     JE          L$246 
1474    3C 03                     CMP         AL,0x03 
1476    74 3D                     JE          L$247 
1478    EB 09                     JMP         L$238 
147A                          L$237:
147A    80 FB 3C                  CMP         BL,0x3c 
147D    75 0B                     JNE         L$240 
147F    C6 44 04 01               MOV         byte ptr 0x4[SI],0x01 
1483                          L$238:
1483    89 EC                     MOV         SP,BP 
1485    5D                        POP         BP 
1486                          L$239:
1486    5F                        POP         DI 
1487    5E                        POP         SI 
1488    59                        POP         CX 
1489    CB                        RETF        
148A                          L$240:
148A    80 FB 26                  CMP         BL,0x26 
148D    75 29                     JNE         L$248 
148F    C6 44 04 03               MOV         byte ptr 0x4[SI],0x03 
1493    8B 84 06 0A               MOV         AX,word ptr 0xa06[SI] 
1497    89 84 08 0A               MOV         word ptr 0xa08[SI],AX 
149B    88 D8                     MOV         AL,BL 
149D    30 E4                     XOR         AH,AH 
149F    89 C3                     MOV         BX,AX 
14A1                          L$241:
14A1    89 F0                     MOV         AX,SI 
14A3                          L$242:
14A3    0E                        PUSH        CS 
14A4    E8 00 00                  CALL        void far HTMLParser::AppendTextBuffer( char ) 
14A7    EB DA                     JMP         L$238 
14A9                          L$243:
14A9    E9 75 02                  JMP         L$280 
14AC                          L$244:
14AC    E9 BA 00                  JMP         L$257 
14AF                          L$245:
14AF    E9 DE 01                  JMP         L$270 
14B2                          L$246:
14B2    E9 98 01                  JMP         L$265 
14B5                          L$247:
14B5    E9 37 01                  JMP         L$263 
14B8                          L$248:
14B8    8B 84 30 0A               MOV         AX,word ptr 0xa30[SI] 
14BC    85 C0                     TEST        AX,AX 
14BE    75 29                     JNE         L$249 
14C0    88 D8                     MOV         AL,BL 
14C2    0E                        PUSH        CS 
14C3    E8 BC FC                  CALL        bool far HTMLParser::IsWhiteSpace( char ) 
14C6    84 C0                     TEST        AL,AL 
14C8    74 5B                     JE          L$253 
14CA    B1 20                     MOV         CL,0x20 
14CC    8E DA                     MOV         DS,DX 
14CE    8B 84 06 0A               MOV         AX,word ptr 0xa06[SI] 
14D2    85 C0                     TEST        AX,AX 
14D4    74 AD                     JE          L$238 
14D6    89 C3                     MOV         BX,AX 
14D8    01 F3                     ADD         BX,SI 
14DA    8A 47 04                  MOV         AL,byte ptr 0x4[BX] 
14DD    30 E4                     XOR         AH,AH 
14DF    0E                        PUSH        CS 
14E0    E8 9F FC                  CALL        bool far HTMLParser::IsWhiteSpace( char ) 
14E3    84 C0                     TEST        AL,AL 
14E5    75 9C                     JNE         L$238 
14E7    EB 3C                     JMP         L$253 
14E9                          L$249:
14E9    80 FB 0A                  CMP         BL,0x0a 
14EC    75 2F                     JNE         L$251 
14EE    89 F0                     MOV         AX,SI 
14F0    0E                        PUSH        CS 
14F1    E8 00 00                  CALL        void far HTMLParser::FlushTextBuffer() 
14F4    31 C0                     XOR         AX,AX 
14F6    50                        PUSH        AX 
14F7    31 C9                     XOR         CX,CX 
14F9    31 DB                     XOR         BX,BX 
14FB    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
14FE    8C 56 F8                  MOV         word ptr -0x8[BP],SS 
1501    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1504    9A 00 00 00 00            CALL        BreakNode::Data far * far BreakNode::Construct( Allocator far &, int, bool, bool ) 
1509    89 D1                     MOV         CX,DX 
150B    89 F2                     MOV         DX,SI 
150D    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
1510    89 C3                     MOV         BX,AX 
1512    89 D0                     MOV         AX,DX 
1514    89 FA                     MOV         DX,DI 
1516                          L$250:
1516    0E                        PUSH        CS 
1517    E8 00 00                  CALL        void far HTMLParser::EmitNode( Node far * ) 
151A    E9 66 FF                  JMP         L$238 
151D                          L$251:
151D    80 FB 0D                  CMP         BL,0x0d 
1520    75 03                     JNE         L$253 
1522                          L$252:
1522    E9 5E FF                  JMP         L$238 
1525                          L$253:
1525    88 CB                     MOV         BL,CL 
1527    30 FF                     XOR         BH,BH 
1529                          L$254:
1529    89 F0                     MOV         AX,SI 
152B    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
152E    E9 72 FF                  JMP         L$242 
1531                          L$255:
1531    C6 44 04 00               MOV         byte ptr 0x4[SI],0x00 
1535    88 D8                     MOV         AL,BL 
1537    30 E4                     XOR         AH,AH 
1539    0E                        PUSH        CS 
153A    E8 45 FC                  CALL        bool far HTMLParser::IsWhiteSpace( char ) 
153D    84 C0                     TEST        AL,AL 
153F    74 0E                     JE          L$256 
1541    BB 3C 00                  MOV         BX,0x003c 
1544    89 F0                     MOV         AX,SI 
1546    0E                        PUSH        CS 
1547    E8 00 00                  CALL        void far HTMLParser::AppendTextBuffer( char ) 
154A    BB 20 00                  MOV         BX,0x0020 
154D    EB DA                     JMP         L$254 
154F                          L$256:
154F    89 F0                     MOV         AX,SI 
1551    0E                        PUSH        CS 
1552    E8 00 00                  CALL        void far HTMLParser::FlushTextBuffer() 
1555    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1558    C6 44 04 02               MOV         byte ptr 0x4[SI],0x02 
155C    88 D8                     MOV         AL,BL 
155E    30 E4                     XOR         AH,AH 
1560    89 C3                     MOV         BX,AX 
1562    89 F0                     MOV         AX,SI 
1564    8C DA                     MOV         DX,DS 
1566    E9 3A FF                  JMP         L$242 
1569                          L$257:
1569    80 FB 3E                  CMP         BL,0x3e 
156C    75 0F                     JNE         L$259 
156E    89 F0                     MOV         AX,SI 
1570    0E                        PUSH        CS 
1571    E8 00 00                  CALL        void far HTMLParser::FlushTextBuffer() 
1574    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1577                          L$258:
1577    C6 44 04 00               MOV         byte ptr 0x4[SI],0x00 
157B    EB A5                     JMP         L$252 
157D                          L$259:
157D    30 FF                     XOR         BH,BH 
157F    89 F0                     MOV         AX,SI 
1581    0E                        PUSH        CS 
1582    E8 00 00                  CALL        void far HTMLParser::AppendTextBuffer( char ) 
1585    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1588    83 BC 06 0A 03            CMP         word ptr 0xa06[SI],0x0003 
158D    75 1C                     JNE         L$260 
158F    80 7C 05 21               CMP         byte ptr 0x5[SI],0x21 
1593    75 16                     JNE         L$260 
1595    80 7C 06 2D               CMP         byte ptr 0x6[SI],0x2d 
1599    75 10                     JNE         L$260 
159B    80 7C 07 2D               CMP         byte ptr 0x7[SI],0x2d 
159F    75 0A                     JNE         L$260 
15A1    C6 44 04 04               MOV         byte ptr 0x4[SI],0x04 
15A5    C7 84 06 0A 00 00         MOV         word ptr 0xa06[SI],0x0000 
15AB                          L$260:
15AB    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
15AE    8D 9C 0A 0A               LEA         BX,0xa0a[SI] 
15B2    C5 3F                     LDS         DI,dword ptr [BX] 
15B4    8A 45 08                  MOV         AL,byte ptr 0x8[DI] 
15B7    3C 04                     CMP         AL,0x04 
15B9    74 03                     JE          L$262 
15BB                          L$261:
15BB    E9 C5 FE                  JMP         L$238 
15BE                          L$262:
15BE    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
15C1    83 BC 06 0A 07            CMP         word ptr 0xa06[SI],0x0007 
15C6    72 F3                     JB          L$261 
15C8    B8 07 00                  MOV         AX,0x0007 
15CB    50                        PUSH        AX 
15CC    8D 44 05                  LEA         AX,0x5[SI] 
15CF    BB 8A 02                  MOV         BX,offset L$481 
15D2    B9 00 00                  MOV         CX,Parser_DATA2 
15D5    8C DA                     MOV         DX,DS 
15D7    9A 00 00 00 00            CALL        strnicmp_ 
15DC    85 C0                     TEST        AX,AX 
15DE    74 DB                     JE          L$261 
15E0    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
15E3    C7 84 06 0A 00 00         MOV         word ptr 0xa06[SI],0x0000 
15E9    C6 44 05 00               MOV         byte ptr 0x5[SI],0x00 
15ED    EB 88                     JMP         L$258 
15EF                          L$263:
15EF    88 5E FA                  MOV         byte ptr -0x6[BP],BL 
15F2    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
15F6    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
15F9    89 F0                     MOV         AX,SI 
15FB    0E                        PUSH        CS 
15FC    E8 00 00                  CALL        void far HTMLParser::AppendTextBuffer( char ) 
15FF    80 F9 3B                  CMP         CL,0x3b 
1602    74 0B                     JE          L$264 
1604    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1607    0E                        PUSH        CS 
1608    E8 77 FB                  CALL        bool far HTMLParser::IsWhiteSpace( char ) 
160B    84 C0                     TEST        AL,AL 
160D    74 AC                     JE          L$261 
160F                          L$264:
160F    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1612    8B 9C 06 0A               MOV         BX,word ptr 0xa06[SI] 
1616    01 F3                     ADD         BX,SI 
1618    C6 47 05 00               MOV         byte ptr 0x5[BX],0x00 
161C    8D 4C 05                  LEA         CX,0x5[SI] 
161F    8B 84 08 0A               MOV         AX,word ptr 0xa08[SI] 
1623    01 C8                     ADD         AX,CX 
1625    31 DB                     XOR         BX,BX 
1627    8C DA                     MOV         DX,DS 
1629    0E                        PUSH        CS 
162A    E8 00 00                  CALL        void far HTMLParser::ReplaceAmpersandEscapeSequences( char far *, bool ) 
162D    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1630    8B 84 08 0A               MOV         AX,word ptr 0xa08[SI] 
1634    01 C8                     ADD         AX,CX 
1636    8C DA                     MOV         DX,DS 
1638    9A 00 00 00 00            CALL        strlen_ 
163D    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1640    8B 94 08 0A               MOV         DX,word ptr 0xa08[SI] 
1644    01 D0                     ADD         AX,DX 
1646    89 84 06 0A               MOV         word ptr 0xa06[SI],AX 
164A    E9 2A FF                  JMP         L$258 
164D                          L$265:
164D    80 FB 2D                  CMP         BL,0x2d 
1650    75 1A                     JNE         L$268 
1652    8B 84 06 0A               MOV         AX,word ptr 0xa06[SI] 
1656    3D 02 00                  CMP         AX,0x0002 
1659    72 03                     JB          L$267 
165B                          L$266:
165B    E9 25 FE                  JMP         L$238 
165E                          L$267:
165E    89 C3                     MOV         BX,AX 
1660    40                        INC         AX 
1661    89 84 06 0A               MOV         word ptr 0xa06[SI],AX 
1665    01 F3                     ADD         BX,SI 
1667    88 4F 05                  MOV         byte ptr 0x5[BX],CL 
166A    EB EF                     JMP         L$266 
166C                          L$268:
166C    80 FB 3E                  CMP         BL,0x3e 
166F    75 14                     JNE         L$269 
1671    8B 84 06 0A               MOV         AX,word ptr 0xa06[SI] 
1675    3D 02 00                  CMP         AX,0x0002 
1678    75 0B                     JNE         L$269 
167A    C7 84 06 0A 00 00         MOV         word ptr 0xa06[SI],0x0000 
1680    88 64 04                  MOV         byte ptr 0x4[SI],AH 
1683    EB D6                     JMP         L$266 
1685                          L$269:
1685    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1688    C7 84 06 0A 00 00         MOV         word ptr 0xa06[SI],0x0000 
168E    EB CB                     JMP         L$266 
1690                          L$270:
1690    80 FB 0A                  CMP         BL,0x0a 
1693    75 56                     JNE         L$274 
1695    83 BC 06 0A 00            CMP         word ptr 0xa06[SI],0x0000 
169A    75 06                     JNE         L$271 
169C    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
16A0    EB 04                     JMP         L$272 
16A2                          L$271:
16A2    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
16A6                          L$272:
16A6    89 F0                     MOV         AX,SI 
16A8    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
16AB    0E                        PUSH        CS 
16AC    E8 00 00                  CALL        void far HTMLParser::FlushTextBuffer() 
16AF    B9 08 00                  MOV         CX,0x0008 
16B2    31 DB                     XOR         BX,BX 
16B4    B8 00 00                  MOV         AX,offset DataPack far Assets 
16B7    8C D2                     MOV         DX,SS 
16B9    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
16BE    89 C3                     MOV         BX,AX 
16C0    8E DA                     MOV         DS,DX 
16C2    8A 9F 60 04               MOV         BL,byte ptr 0x460[BX] 
16C6    30 E7                     XOR         BH,AH 
16C8    31 C0                     XOR         AX,AX 
16CA    50                        PUSH        AX 
16CB    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
16CF    75 02                     JNE         L$273 
16D1    31 DB                     XOR         BX,BX 
16D3                          L$273:
16D3    89 C1                     MOV         CX,AX 
16D5    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
16D8    8C D2                     MOV         DX,SS 
16DA    9A 00 00 00 00            CALL        BreakNode::Data far * far BreakNode::Construct( Allocator far &, int, bool, bool ) 
16DF    89 C3                     MOV         BX,AX 
16E1    89 D1                     MOV         CX,DX 
16E3    89 F0                     MOV         AX,SI 
16E5    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
16E8    E9 2B FE                  JMP         L$250 
16EB                          L$274:
16EB    80 FB 09                  CMP         BL,0x09 
16EE    75 24                     JNE         L$277 
16F0    8B 84 06 0A               MOV         AX,word ptr 0xa06[SI] 
16F4    25 07 00                  AND         AX,0x0007 
16F7    BF 08 00                  MOV         DI,0x0008 
16FA    29 C7                     SUB         DI,AX 
16FC    31 C9                     XOR         CX,CX 
16FE    EB 0D                     JMP         L$276 
1700                          L$275:
1700    BB 20 00                  MOV         BX,0x0020 
1703    89 F0                     MOV         AX,SI 
1705    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1708    0E                        PUSH        CS 
1709    E8 00 00                  CALL        void far HTMLParser::AppendTextBuffer( char ) 
170C    41                        INC         CX 
170D                          L$276:
170D    39 F9                     CMP         CX,DI 
170F    7C EF                     JL          L$275 
1711    E9 6F FD                  JMP         L$238 
1714                          L$277:
1714    80 FB 0D                  CMP         BL,0x0d 
1717    75 03                     JNE         L$279 
1719                          L$278:
1719    E9 67 FD                  JMP         L$238 
171C                          L$279:
171C    30 FF                     XOR         BH,BH 
171E    E9 80 FD                  JMP         L$241 
1721                          L$280:
1721    3C 01                     CMP         AL,0x01 
1723    75 03                     JNE         L$281 
1725    E9 09 FE                  JMP         L$255 
1728                          L$281:
1728    84 C0                     TEST        AL,AL 
172A    75 03                     JNE         L$282 
172C    E9 4B FD                  JMP         L$237 
172F                          L$282:
172F    EB E8                     JMP         L$278 

Routine Size: 736 bytes,    Routine Base: Parser_TEXT + 1451

1731                          far AttributeParser::AttributeParser( char const far *, bool ):
1731    56                        PUSH        SI 
1732    57                        PUSH        DI 
1733    55                        PUSH        BP 
1734    89 E5                     MOV         BP,SP 
1736    89 C6                     MOV         SI,AX 
1738    89 D7                     MOV         DI,DX 
173A    8E DA                     MOV         DS,DX 
173C    C7 04 00 00               MOV         word ptr [SI],0x0000 
1740    C7 44 02 00 00            MOV         word ptr 0x2[SI],0x0000 
1745    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
174A    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
174F    8A 46 0A                  MOV         AL,byte ptr 0xa[BP] 
1752    84 C0                     TEST        AL,AL 
1754    74 02                     JE          L$283 
1756    B0 01                     MOV         AL,0x01 
1758                          L$283:
1758    8E DF                     MOV         DS,DI 
175A    88 44 0C                  MOV         byte ptr 0xc[SI],AL 
175D    B8 00 04                  MOV         AX,0x0400 
1760    50                        PUSH        AX 
1761    B8 00 00                  MOV         AX,offset char far AttributeParser::attributeStringBuffer[] 
1764    8C D2                     MOV         DX,SS 
1766    9A 00 00 00 00            CALL        strncpy_ 
176B    36 C6 06 FF 03 00         MOV         byte ptr SS:char far AttributeParser::attributeStringBuffer[]+0x3ff,0x00 
1771    8E DF                     MOV         DS,DI 
1773    C7 44 08 00 00            MOV         word ptr 0x8[SI],offset char far AttributeParser::attributeStringBuffer[] 
1778    8C 54 0A                  MOV         word ptr 0xa[SI],SS 
177B    89 F0                     MOV         AX,SI 
177D    89 FA                     MOV         DX,DI 
177F    E9 9C FC                  JMP         L$235 

Routine Size: 81 bytes,    Routine Base: Parser_TEXT + 1731

1782                          bool far AttributeParser::Parse():
1782    53                        PUSH        BX 
1783    51                        PUSH        CX 
1784    56                        PUSH        SI 
1785    57                        PUSH        DI 
1786    89 C6                     MOV         SI,AX 
1788    89 D7                     MOV         DI,DX 
178A    8E DA                     MOV         DS,DX 
178C    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
1791    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
1796    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
1799    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
179C    89 04                     MOV         word ptr [SI],AX 
179E    89 54 02                  MOV         word ptr 0x2[SI],DX 
17A1                          L$284:
17A1    8E DF                     MOV         DS,DI 
17A3    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
17A6    8A 07                     MOV         AL,byte ptr [BX] 
17A8    84 C0                     TEST        AL,AL 
17AA    74 17                     JE          L$285 
17AC    30 E4                     XOR         AH,AH 
17AE    89 C3                     MOV         BX,AX 
17B0    89 F0                     MOV         AX,SI 
17B2    89 FA                     MOV         DX,DI 
17B4    0E                        PUSH        CS 
17B5    E8 00 00                  CALL        bool far AttributeParser::IsWhiteSpace( char ) 
17B8    84 C0                     TEST        AL,AL 
17BA    74 07                     JE          L$285 
17BC    8E DF                     MOV         DS,DI 
17BE    FF 44 08                  INC         word ptr 0x8[SI] 
17C1    EB DE                     JMP         L$284 
17C3                          L$285:
17C3    8E DF                     MOV         DS,DI 
17C5    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
17C8    8A 07                     MOV         AL,byte ptr [BX] 
17CA    84 C0                     TEST        AL,AL 
17CC    75 03                     JNE         L$287 
17CE                          L$286:
17CE    E9 18 E9                  JMP         L$2 
17D1                          L$287:
17D1    30 C9                     XOR         CL,CL 
17D3    3C 22                     CMP         AL,0x22 
17D5    75 31                     JNE         L$289 
17D7    8E C7                     MOV         ES,DI 
17D9    26 8C 5C 0A               MOV         word ptr ES:0xa[SI],DS 
17DD    43                        INC         BX 
17DE    8E DF                     MOV         DS,DI 
17E0    89 5C 08                  MOV         word ptr 0x8[SI],BX 
17E3    8B 54 0A                  MOV         DX,word ptr 0xa[SI] 
17E6    89 1C                     MOV         word ptr [SI],BX 
17E8    89 54 02                  MOV         word ptr 0x2[SI],DX 
17EB    8E C7                     MOV         ES,DI 
17ED                          L$288:
17ED    8E DF                     MOV         DS,DI 
17EF    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
17F2    8A 07                     MOV         AL,byte ptr [BX] 
17F4    3C 22                     CMP         AL,0x22 
17F6    74 45                     JE          L$291 
17F8    84 C0                     TEST        AL,AL 
17FA    74 D2                     JE          L$286 
17FC    26 8C 5C 0A               MOV         word ptr ES:0xa[SI],DS 
1800    43                        INC         BX 
1801    8E DF                     MOV         DS,DI 
1803    89 5C 08                  MOV         word ptr 0x8[SI],BX 
1806    EB E5                     JMP         L$288 
1808                          L$289:
1808    3C 27                     CMP         AL,0x27 
180A    75 33                     JNE         L$292 
180C    8E C7                     MOV         ES,DI 
180E    26 8C 5C 0A               MOV         word ptr ES:0xa[SI],DS 
1812    43                        INC         BX 
1813    8E DF                     MOV         DS,DI 
1815    89 5C 08                  MOV         word ptr 0x8[SI],BX 
1818    8B 54 0A                  MOV         DX,word ptr 0xa[SI] 
181B    89 1C                     MOV         word ptr [SI],BX 
181D    89 54 02                  MOV         word ptr 0x2[SI],DX 
1820    8E C7                     MOV         ES,DI 
1822                          L$290:
1822    8E DF                     MOV         DS,DI 
1824    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
1827    8A 07                     MOV         AL,byte ptr [BX] 
1829    3C 27                     CMP         AL,0x27 
182B    74 65                     JE          L$298 
182D    84 C0                     TEST        AL,AL 
182F    74 9D                     JE          L$286 
1831    26 8C 5C 0A               MOV         word ptr ES:0xa[SI],DS 
1835    43                        INC         BX 
1836    8E DF                     MOV         DS,DI 
1838    89 5C 08                  MOV         word ptr 0x8[SI],BX 
183B    EB E5                     JMP         L$290 
183D                          L$291:
183D    EB 53                     JMP         L$298 
183F                          L$292:
183F    8E C7                     MOV         ES,DI 
1841    26 89 1C                  MOV         word ptr ES:[SI],BX 
1844    26 8C 5C 02               MOV         word ptr ES:0x2[SI],DS 
1848                          L$293:
1848    8E DF                     MOV         DS,DI 
184A    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
184D    8A 07                     MOV         AL,byte ptr [BX] 
184F    30 E4                     XOR         AH,AH 
1851    89 C3                     MOV         BX,AX 
1853    89 F0                     MOV         AX,SI 
1855    89 FA                     MOV         DX,DI 
1857    0E                        PUSH        CS 
1858    E8 00 00                  CALL        bool far AttributeParser::IsWhiteSpace( char ) 
185B    84 C0                     TEST        AL,AL 
185D    75 2E                     JNE         L$297 
185F    8E DF                     MOV         DS,DI 
1861    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
1864    8A 07                     MOV         AL,byte ptr [BX] 
1866    84 C0                     TEST        AL,AL 
1868    75 0D                     JNE         L$295 
186A                          L$294:
186A    8E C7                     MOV         ES,DI 
186C    26 89 5C 04               MOV         word ptr ES:0x4[SI],BX 
1870    26 8C 5C 06               MOV         word ptr ES:0x6[SI],DS 
1874    E9 40 01                  JMP         L$312 
1877                          L$295:
1877    3C 3D                     CMP         AL,0x3d 
1879    75 04                     JNE         L$296 
187B    B1 01                     MOV         CL,0x01 
187D    EB 0E                     JMP         L$297 
187F                          L$296:
187F    8E C7                     MOV         ES,DI 
1881    26 8C 5C 0A               MOV         word ptr ES:0xa[SI],DS 
1885    43                        INC         BX 
1886    8E DF                     MOV         DS,DI 
1888    89 5C 08                  MOV         word ptr 0x8[SI],BX 
188B    EB BB                     JMP         L$293 
188D                          L$297:
188D    8E DF                     MOV         DS,DI 
188F    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
1892                          L$298:
1892    C6 07 00                  MOV         byte ptr [BX],0x00 
1895                          L$299:
1895    8E DF                     MOV         DS,DI 
1897    FF 44 08                  INC         word ptr 0x8[SI] 
189A    84 C9                     TEST        CL,CL 
189C    75 3D                     JNE         L$300 
189E    8E DF                     MOV         DS,DI 
18A0    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
18A3    8A 07                     MOV         AL,byte ptr [BX] 
18A5    84 C0                     TEST        AL,AL 
18A7    74 C1                     JE          L$294 
18A9    3C 3D                     CMP         AL,0x3d 
18AB    74 2E                     JE          L$300 
18AD    30 E4                     XOR         AH,AH 
18AF    89 C3                     MOV         BX,AX 
18B1    89 F0                     MOV         AX,SI 
18B3    89 FA                     MOV         DX,DI 
18B5    0E                        PUSH        CS 
18B6    E8 00 00                  CALL        bool far AttributeParser::IsWhiteSpace( char ) 
18B9    84 C0                     TEST        AL,AL 
18BB    75 D8                     JNE         L$299 
18BD    8E DF                     MOV         DS,DI 
18BF    8B 04                     MOV         AX,word ptr [SI] 
18C1    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
18C4    9A 00 00 00 00            CALL        strlen_ 
18C9    8E DF                     MOV         DS,DI 
18CB    8B 14                     MOV         DX,word ptr [SI] 
18CD    8B 5C 02                  MOV         BX,word ptr 0x2[SI] 
18D0    89 5C 06                  MOV         word ptr 0x6[SI],BX 
18D3    01 C2                     ADD         DX,AX 
18D5    89 54 04                  MOV         word ptr 0x4[SI],DX 
18D8    E9 DC 00                  JMP         L$312 
18DB                          L$300:
18DB    8E DF                     MOV         DS,DI 
18DD    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
18E0    8A 07                     MOV         AL,byte ptr [BX] 
18E2    84 C0                     TEST        AL,AL 
18E4    74 17                     JE          L$301 
18E6    30 E4                     XOR         AH,AH 
18E8    89 C3                     MOV         BX,AX 
18EA    89 F0                     MOV         AX,SI 
18EC    89 FA                     MOV         DX,DI 
18EE    0E                        PUSH        CS 
18EF    E8 00 00                  CALL        bool far AttributeParser::IsWhiteSpace( char ) 
18F2    84 C0                     TEST        AL,AL 
18F4    74 07                     JE          L$301 
18F6    8E DF                     MOV         DS,DI 
18F8    FF 44 08                  INC         word ptr 0x8[SI] 
18FB    EB DE                     JMP         L$300 
18FD                          L$301:
18FD    8E DF                     MOV         DS,DI 
18FF    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
1902    8A 07                     MOV         AL,byte ptr [BX] 
1904    84 C0                     TEST        AL,AL 
1906    75 03                     JNE         L$303 
1908                          L$302:
1908    E9 DE E7                  JMP         L$2 
190B                          L$303:
190B    3C 22                     CMP         AL,0x22 
190D    75 32                     JNE         L$305 
190F    8E C7                     MOV         ES,DI 
1911    26 8C 5C 0A               MOV         word ptr ES:0xa[SI],DS 
1915    43                        INC         BX 
1916    8E DF                     MOV         DS,DI 
1918    89 5C 08                  MOV         word ptr 0x8[SI],BX 
191B    8B 54 0A                  MOV         DX,word ptr 0xa[SI] 
191E    89 5C 04                  MOV         word ptr 0x4[SI],BX 
1921    89 54 06                  MOV         word ptr 0x6[SI],DX 
1924    8E C7                     MOV         ES,DI 
1926                          L$304:
1926    8E DF                     MOV         DS,DI 
1928    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
192B    8A 07                     MOV         AL,byte ptr [BX] 
192D    3C 22                     CMP         AL,0x22 
192F    74 46                     JE          L$307 
1931    84 C0                     TEST        AL,AL 
1933    74 D3                     JE          L$302 
1935    26 8C 5C 0A               MOV         word ptr ES:0xa[SI],DS 
1939    43                        INC         BX 
193A    8E DF                     MOV         DS,DI 
193C    89 5C 08                  MOV         word ptr 0x8[SI],BX 
193F    EB E5                     JMP         L$304 
1941                          L$305:
1941    3C 27                     CMP         AL,0x27 
1943    75 34                     JNE         L$308 
1945    8E C7                     MOV         ES,DI 
1947    26 8C 5C 0A               MOV         word ptr ES:0xa[SI],DS 
194B    43                        INC         BX 
194C    8E DF                     MOV         DS,DI 
194E    89 5C 08                  MOV         word ptr 0x8[SI],BX 
1951    8B 44 0A                  MOV         AX,word ptr 0xa[SI] 
1954    89 5C 04                  MOV         word ptr 0x4[SI],BX 
1957    89 44 06                  MOV         word ptr 0x6[SI],AX 
195A    8E C7                     MOV         ES,DI 
195C                          L$306:
195C    8E DF                     MOV         DS,DI 
195E    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
1961    8A 07                     MOV         AL,byte ptr [BX] 
1963    3C 27                     CMP         AL,0x27 
1965    74 48                     JE          L$311 
1967    84 C0                     TEST        AL,AL 
1969    74 9D                     JE          L$302 
196B    26 8C 5C 0A               MOV         word ptr ES:0xa[SI],DS 
196F    43                        INC         BX 
1970    8E DF                     MOV         DS,DI 
1972    89 5C 08                  MOV         word ptr 0x8[SI],BX 
1975    EB E5                     JMP         L$306 
1977                          L$307:
1977    EB 36                     JMP         L$311 
1979                          L$308:
1979    8E C7                     MOV         ES,DI 
197B    26 89 5C 04               MOV         word ptr ES:0x4[SI],BX 
197F    26 8C 5C 06               MOV         word ptr ES:0x6[SI],DS 
1983                          L$309:
1983    8E DF                     MOV         DS,DI 
1985    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
1988    8A 07                     MOV         AL,byte ptr [BX] 
198A    84 C0                     TEST        AL,AL 
198C    74 17                     JE          L$310 
198E    30 E4                     XOR         AH,AH 
1990    89 C3                     MOV         BX,AX 
1992    89 F0                     MOV         AX,SI 
1994    89 FA                     MOV         DX,DI 
1996    0E                        PUSH        CS 
1997    E8 00 00                  CALL        bool far AttributeParser::IsWhiteSpace( char ) 
199A    84 C0                     TEST        AL,AL 
199C    75 07                     JNE         L$310 
199E    8E DF                     MOV         DS,DI 
19A0    FF 44 08                  INC         word ptr 0x8[SI] 
19A3    EB DE                     JMP         L$309 
19A5                          L$310:
19A5    8E DF                     MOV         DS,DI 
19A7    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
19AA    80 3F 00                  CMP         byte ptr [BX],0x00 
19AD    74 08                     JE          L$312 
19AF                          L$311:
19AF    C6 07 00                  MOV         byte ptr [BX],0x00 
19B2    8E DF                     MOV         DS,DI 
19B4    FF 44 08                  INC         word ptr 0x8[SI] 
19B7                          L$312:
19B7    B0 01                     MOV         AL,0x01 
19B9    E9 2D E7                  JMP         L$2 

Routine Size: 570 bytes,    Routine Base: Parser_TEXT + 1782

19BC                          bool far AttributeParser::IsWhiteSpace( char ):
19BC    56                        PUSH        SI 
19BD    89 C6                     MOV         SI,AX 
19BF    8E DA                     MOV         DS,DX 
19C1    80 FB 20                  CMP         BL,0x20 
19C4    74 15                     JE          L$313 
19C6    80 FB 0A                  CMP         BL,0x0a 
19C9    74 10                     JE          L$313 
19CB    80 FB 09                  CMP         BL,0x09 
19CE    74 0B                     JE          L$313 
19D0    80 7C 0C 00               CMP         byte ptr 0xc[SI],0x00 
19D4    74 09                     JE          L$314 
19D6    80 FB 3B                  CMP         BL,0x3b 
19D9    75 04                     JNE         L$314 
19DB                          L$313:
19DB    B0 01                     MOV         AL,0x01 
19DD    5E                        POP         SI 
19DE    CB                        RETF        
19DF                          L$314:
19DF    30 C0                     XOR         AL,AL 
19E1    5E                        POP         SI 
19E2    CB                        RETF        
19E3                          int far HexDigitValue( char ):
19E3    3C 30                     CMP         AL,0x30 
19E5    72 0A                     JB          L$315 
19E7    3C 39                     CMP         AL,0x39 
19E9    77 06                     JA          L$315 
19EB    30 E4                     XOR         AH,AH 
19ED    2D 30 00                  SUB         AX,0x0030 
19F0    C3                        RET         
19F1                          L$315:
19F1    3C 61                     CMP         AL,0x61 
19F3    72 0A                     JB          L$316 
19F5    3C 66                     CMP         AL,0x66 
19F7    77 06                     JA          L$316 
19F9    30 E4                     XOR         AH,AH 
19FB    2D 57 00                  SUB         AX,0x0057 
19FE    C3                        RET         
19FF                          L$316:
19FF    3C 41                     CMP         AL,0x41 
1A01    72 0A                     JB          L$317 
1A03    3C 46                     CMP         AL,0x46 
1A05    77 06                     JA          L$317 
1A07    30 E4                     XOR         AH,AH 
1A09    2D 37 00                  SUB         AX,0x0037 
1A0C    C3                        RET         
1A0D                          L$317:
1A0D    B8 FF FF                  MOV         AX,0xffff 
1A10    C3                        RET         
1A11                          bool far ParseHexByte( char const far *, char unsigned far & ):
1A11    56                        PUSH        SI 
1A12    57                        PUSH        DI 
1A13    55                        PUSH        BP 
1A14    89 E5                     MOV         BP,SP 
1A16    50                        PUSH        AX 
1A17    50                        PUSH        AX 
1A18    89 C6                     MOV         SI,AX 
1A1A    89 D7                     MOV         DI,DX 
1A1C    89 4E FC                  MOV         word ptr -0x4[BP],CX 
1A1F    8E DA                     MOV         DS,DX 
1A21    8A 04                     MOV         AL,byte ptr [SI] 
1A23    30 E4                     XOR         AH,AH 
1A25    E8 00 00                  CALL        int far HexDigitValue( char ) 
1A28    89 C2                     MOV         DX,AX 
1A2A    8E DF                     MOV         DS,DI 
1A2C    8A 44 01                  MOV         AL,byte ptr 0x1[SI] 
1A2F    30 E4                     XOR         AH,AH 
1A31    E8 00 00                  CALL        int far HexDigitValue( char ) 
1A34    89 46 FE                  MOV         word ptr -0x2[BP],AX 
1A37    85 D2                     TEST        DX,DX 
1A39    7C 04                     JL          L$318 
1A3B    85 C0                     TEST        AX,AX 
1A3D    7D 04                     JGE         L$319 
1A3F                          L$318:
1A3F    30 C0                     XOR         AL,AL 
1A41    EB 12                     JMP         L$320 
1A43                          L$319:
1A43    B1 04                     MOV         CL,0x04 
1A45    88 D0                     MOV         AL,DL 
1A47    D2 E0                     SHL         AL,CL 
1A49    8A 66 FE                  MOV         AH,byte ptr -0x2[BP] 
1A4C    08 C4                     OR          AH,AL 
1A4E    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1A51    88 27                     MOV         byte ptr [BX],AH 
1A53    B0 01                     MOV         AL,0x01 
1A55                          L$320:
1A55    89 EC                     MOV         SP,BP 
1A57    5D                        POP         BP 
1A58    5F                        POP         DI 
1A59    5E                        POP         SI 
1A5A    C3                        RET         
1A5B                          bool far ParseHexNibble( char const far *, char unsigned far & ):
1A5B    56                        PUSH        SI 
1A5C    57                        PUSH        DI 
1A5D    89 C6                     MOV         SI,AX 
1A5F    8E DA                     MOV         DS,DX 
1A61    89 CF                     MOV         DI,CX 
1A63    8A 04                     MOV         AL,byte ptr [SI] 
1A65    30 E4                     XOR         AH,AH 
1A67    E8 00 00                  CALL        int far HexDigitValue( char ) 
1A6A    89 C2                     MOV         DX,AX 
1A6C    85 C0                     TEST        AX,AX 
1A6E    7D 05                     JGE         L$321 
1A70    30 C0                     XOR         AL,AL 
1A72    5F                        POP         DI 
1A73    5E                        POP         SI 
1A74    C3                        RET         
1A75                          L$321:
1A75    B1 04                     MOV         CL,0x04 
1A77    D2 E0                     SHL         AL,CL 
1A79    08 C2                     OR          DL,AL 
1A7B    8E DF                     MOV         DS,DI 
1A7D    88 17                     MOV         byte ptr [BX],DL 
1A7F    B0 01                     MOV         AL,0x01 
1A81    5F                        POP         DI 
1A82    5E                        POP         SI 
1A83    C3                        RET         

Routine Size: 200 bytes,    Routine Base: Parser_TEXT + 19BC

1A84                          char unsigned far HTMLParser::ParseColourCode( char const far * ):
1A84    53                        PUSH        BX 
1A85    51                        PUSH        CX 
1A86    56                        PUSH        SI 
1A87    57                        PUSH        DI 
1A88    55                        PUSH        BP 
1A89    89 E5                     MOV         BP,SP 
1A8B    83 EC 0A                  SUB         SP,0x000a 
1A8E    89 C6                     MOV         SI,AX 
1A90    89 56 F8                  MOV         word ptr -0x8[BP],DX 
1A93    8E DA                     MOV         DS,DX 
1A95    80 3C 23                  CMP         byte ptr [SI],0x23 
1A98    75 49                     JNE         L$323 
1A9A    30 C0                     XOR         AL,AL 
1A9C    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
1A9F    88 46 FA                  MOV         byte ptr -0x6[BP],AL 
1AA2    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
1AA5    8D 44 01                  LEA         AX,0x1[SI] 
1AA8    9A 00 00 00 00            CALL        strlen_ 
1AAD    3D 06 00                  CMP         AX,0x0006 
1AB0    74 05                     JE          L$322 
1AB2    3D 08 00                  CMP         AX,0x0008 
1AB5    75 2F                     JNE         L$324 
1AB7                          L$322:
1AB7    8D 44 01                  LEA         AX,0x1[SI] 
1ABA    8C D1                     MOV         CX,SS 
1ABC    8D 5E FC                  LEA         BX,-0x4[BP] 
1ABF    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1AC2    E8 00 00                  CALL        bool far ParseHexByte( char const far *, char unsigned far & ) 
1AC5    8D 44 03                  LEA         AX,0x3[SI] 
1AC8    8C D1                     MOV         CX,SS 
1ACA    8D 5E FA                  LEA         BX,-0x6[BP] 
1ACD    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1AD0    E8 00 00                  CALL        bool far ParseHexByte( char const far *, char unsigned far & ) 
1AD3    8D 44 05                  LEA         AX,0x5[SI] 
1AD6    8C D1                     MOV         CX,SS 
1AD8    8D 5E FE                  LEA         BX,-0x2[BP] 
1ADB    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1ADE    E8 00 00                  CALL        bool far ParseHexByte( char const far *, char unsigned far & ) 
1AE1    EB 37                     JMP         L$326 
1AE3                          L$323:
1AE3    E9 93 00                  JMP         L$331 
1AE6                          L$324:
1AE6    3D 03 00                  CMP         AX,0x0003 
1AE9    74 05                     JE          L$325 
1AEB    3D 04 00                  CMP         AX,0x0004 
1AEE    75 2A                     JNE         L$326 
1AF0                          L$325:
1AF0    8D 44 01                  LEA         AX,0x1[SI] 
1AF3    8C D1                     MOV         CX,SS 
1AF5    8D 5E FC                  LEA         BX,-0x4[BP] 
1AF8    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1AFB    E8 00 00                  CALL        bool far ParseHexNibble( char const far *, char unsigned far & ) 
1AFE    8D 44 02                  LEA         AX,0x2[SI] 
1B01    8C D1                     MOV         CX,SS 
1B03    8D 5E FA                  LEA         BX,-0x6[BP] 
1B06    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1B09    E8 00 00                  CALL        bool far ParseHexNibble( char const far *, char unsigned far & ) 
1B0C    8D 44 03                  LEA         AX,0x3[SI] 
1B0F    8C D1                     MOV         CX,SS 
1B11    8D 5E FE                  LEA         BX,-0x2[BP] 
1B14    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1B17    E8 00 00                  CALL        bool far ParseHexNibble( char const far *, char unsigned far & ) 
1B1A                          L$326:
1B1A    36 C5 36 00 00            LDS         SI,dword ptr SS:VideoDriver far * far Platform::video 
1B1F    8B 54 0C                  MOV         DX,word ptr 0xc[SI] 
1B22    8B 44 0E                  MOV         AX,word ptr 0xe[SI] 
1B25    85 C0                     TEST        AX,AX 
1B27    75 04                     JNE         L$327 
1B29    85 D2                     TEST        DX,DX 
1B2B    74 2B                     JE          L$329 
1B2D                          L$327:
1B2D    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
1B30    24 E0                     AND         AL,0xe0 
1B32    30 E4                     XOR         AH,AH 
1B34    B1 03                     MOV         CL,0x03 
1B36    89 C2                     MOV         DX,AX 
1B38    D3 FA                     SAR         DX,CL 
1B3A    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1B3D    24 E0                     AND         AL,0xe0 
1B3F    09 C2                     OR          DX,AX 
1B41    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1B44    24 C0                     AND         AL,0xc0 
1B46    B1 06                     MOV         CL,0x06 
1B48    D3 F8                     SAR         AX,CL 
1B4A    09 C2                     OR          DX,AX 
1B4C    C5 5C 0C                  LDS         BX,dword ptr 0xc[SI] 
1B4F    89 DE                     MOV         SI,BX 
1B51    01 D6                     ADD         SI,DX 
1B53                          L$328:
1B53    8A 04                     MOV         AL,byte ptr [SI] 
1B55    E9 8E E5                  JMP         L$1 
1B58                          L$329:
1B58    8A 56 FC                  MOV         DL,byte ptr -0x4[BP] 
1B5B    30 F6                     XOR         DH,DH 
1B5D    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
1B60    30 E4                     XOR         AH,AH 
1B62    01 C2                     ADD         DX,AX 
1B64    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1B67    01 D0                     ADD         AX,DX 
1B69    3D 7D 01                  CMP         AX,0x017d 
1B6C    7E 06                     JLE         L$330 
1B6E    B8 01 00                  MOV         AX,0x0001 
1B71    E9 72 E5                  JMP         L$1 
1B74                          L$330:
1B74    31 C0                     XOR         AX,AX 
1B76    E9 6D E5                  JMP         L$1 
1B79                          L$331:
1B79    C7 46 F6 00 00            MOV         word ptr -0xa[BP],0x0000 
1B7E    EB 09                     JMP         L$333 
1B80                          L$332:
1B80    FF 46 F6                  INC         word ptr -0xa[BP] 
1B83    83 7E F6 12               CMP         word ptr -0xa[BP],0x0012 
1B87    73 4B                     JAE         L$336 
1B89                          L$333:
1B89    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1B8C    BA 06 00                  MOV         DX,0x0006 
1B8F    F7 EA                     IMUL        DX 
1B91    89 C7                     MOV         DI,AX 
1B93    36 8B 85 00 00            MOV         AX,word ptr SS:NamedColour far namedColours[][DI] 
1B98    36 8B 95 02 00            MOV         DX,word ptr SS:NamedColour far namedColours[]+0x2[DI] 
1B9D    89 F3                     MOV         BX,SI 
1B9F    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
1BA2    9A 00 00 00 00            CALL        stricmp_ 
1BA7    85 C0                     TEST        AX,AX 
1BA9    75 D5                     JNE         L$332 
1BAB    36 8A 85 04 00            MOV         AL,byte ptr SS:NamedColour far namedColours[]+0x4[DI] 
1BB0    36 C5 36 00 00            LDS         SI,dword ptr SS:VideoDriver far * far Platform::video 
1BB5    8B 5C 0C                  MOV         BX,word ptr 0xc[SI] 
1BB8    8B 54 0E                  MOV         DX,word ptr 0xe[SI] 
1BBB    85 D2                     TEST        DX,DX 
1BBD    75 04                     JNE         L$334 
1BBF    85 DB                     TEST        BX,BX 
1BC1    74 08                     JE          L$335 
1BC3                          L$334:
1BC3    8E DA                     MOV         DS,DX 
1BC5    89 DE                     MOV         SI,BX 
1BC7    01 C6                     ADD         SI,AX 
1BC9    EB 88                     JMP         L$328 
1BCB                          L$335:
1BCB    A8 DA                     TEST        AL,0xda 
1BCD    74 05                     JE          L$336 
1BCF    B0 01                     MOV         AL,0x01 
1BD1    E9 12 E5                  JMP         L$1 
1BD4                          L$336:
1BD4    30 C0                     XOR         AL,AL 
1BD6    E9 0D E5                  JMP         L$1 

Routine Size: 341 bytes,    Routine Base: Parser_TEXT + 1A84

1BD9                          bool far HTMLParser::SetContentType( char const far * ):
1BD9    56                        PUSH        SI 
1BDA    57                        PUSH        DI 
1BDB    55                        PUSH        BP 
1BDC    89 E5                     MOV         BP,SP 
1BDE    83 EC 1E                  SUB         SP,0x001e 
1BE1    89 C6                     MOV         SI,AX 
1BE3    89 56 FC                  MOV         word ptr -0x4[BP],DX 
1BE6    89 DF                     MOV         DI,BX 
1BE8    89 4E F6                  MOV         word ptr -0xa[BP],CX 
1BEB    B8 01 00                  MOV         AX,0x0001 
1BEE    50                        PUSH        AX 
1BEF    8C D2                     MOV         DX,SS 
1BF1    8D 46 E2                  LEA         AX,-0x1e[BP] 
1BF4    0E                        PUSH        CS 
1BF5    E8 00 00                  CALL        far AttributeParser::AttributeParser( char const far *, bool ) 
1BF8    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
1BFC    89 F8                     MOV         AX,DI 
1BFE    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1C01    9A 00 00 00 00            CALL        strlen_ 
1C06    85 C0                     TEST        AX,AX 
1C08    74 60                     JE          L$341 
1C0A                          L$337:
1C0A    8C D2                     MOV         DX,SS 
1C0C    8D 46 E2                  LEA         AX,-0x1e[BP] 
1C0F    0E                        PUSH        CS 
1C10    E8 00 00                  CALL        bool far AttributeParser::Parse() 
1C13    84 C0                     TEST        AL,AL 
1C15    74 68                     JE          L$343 
1C17    BB 92 02                  MOV         BX,offset L$482 
1C1A    B9 00 00                  MOV         CX,Parser_DATA2 
1C1D    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1C20    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1C23    9A 00 00 00 00            CALL        stricmp_ 
1C28    85 C0                     TEST        AX,AX 
1C2A    75 6B                     JNE         L$347 
1C2C    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1C2F    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
1C32    E8 00 00                  CALL        bool far IsUTF8Charset( char const far * ) 
1C35    84 C0                     TEST        AL,AL 
1C37    74 0D                     JE          L$339 
1C39    31 DB                     XOR         BX,BX 
1C3B                          L$338:
1C3B    89 F0                     MOV         AX,SI 
1C3D    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1C40    0E                        PUSH        CS 
1C41    E8 00 00                  CALL        void far HTMLParser::SetTextEncoding( TextEncoding::Type ) 
1C44    EB C4                     JMP         L$337 
1C46                          L$339:
1C46    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1C49    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
1C4C    E8 00 00                  CALL        bool far IsLatin1Charset( char const far * ) 
1C4F    84 C0                     TEST        AL,AL 
1C51    74 05                     JE          L$340 
1C53    BB 01 00                  MOV         BX,0x0001 
1C56    EB E3                     JMP         L$338 
1C58                          L$340:
1C58    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1C5B    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
1C5E    E8 00 00                  CALL        bool far IsLatin2Charset( char const far * ) 
1C61    84 C0                     TEST        AL,AL 
1C63    74 08                     JE          L$342 
1C65    BB 02 00                  MOV         BX,0x0002 
1C68    EB D1                     JMP         L$338 
1C6A                          L$341:
1C6A    E9 5A 01                  JMP         L$357 
1C6D                          L$342:
1C6D    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1C70    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
1C73    E8 00 00                  CALL        bool far IsCP1251Charset( char const far * ) 
1C76    84 C0                     TEST        AL,AL 
1C78    74 08                     JE          L$344 
1C7A    BB 03 00                  MOV         BX,0x0003 
1C7D    EB BC                     JMP         L$338 
1C7F                          L$343:
1C7F    E9 3B 01                  JMP         L$355 
1C82                          L$344:
1C82    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1C85    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
1C88    E8 00 00                  CALL        bool far IsCP866Charset( char const far * ) 
1C8B    84 C0                     TEST        AL,AL 
1C8D    75 03                     JNE         L$346 
1C8F                          L$345:
1C8F    E9 78 FF                  JMP         L$337 
1C92                          L$346:
1C92    BB 04 00                  MOV         BX,0x0004 
1C95    EB A4                     JMP         L$338 
1C97                          L$347:
1C97    BB 9A 02                  MOV         BX,offset L$483 
1C9A    B9 00 00                  MOV         CX,Parser_DATA2 
1C9D    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1CA0    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1CA3    9A 00 00 00 00            CALL        stricmp_ 
1CA8    85 C0                     TEST        AX,AX 
1CAA    75 34                     JNE         L$348 
1CAC    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
1CB0    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1CB3    C6 44 04 06               MOV         byte ptr 0x4[SI],0x06 
1CB7    50                        PUSH        AX 
1CB8    50                        PUSH        AX 
1CB9    31 C9                     XOR         CX,CX 
1CBB    BB 08 00                  MOV         BX,0x0008 
1CBE    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1CC1    8C D2                     MOV         DX,SS 
1CC3    9A 00 00 00 00            CALL        StyleNode::Data far * far StyleNode::ConstructFontStyle( Allocator far &, FontStyle::Type, int ) 
1CC8    89 C3                     MOV         BX,AX 
1CCA    89 D1                     MOV         CX,DX 
1CCC    89 F0                     MOV         AX,SI 
1CCE    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1CD1    0E                        PUSH        CS 
1CD2    E8 00 00                  CALL        void far HTMLParser::PushContext( Node far *, HTMLTagHandler const far * ) 
1CD5    89 F0                     MOV         AX,SI 
1CD7    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1CDA    0E                        PUSH        CS 
1CDB    E8 00 00                  CALL        void far HTMLParser::PushPreFormatted() 
1CDE    EB AF                     JMP         L$345 
1CE0                          L$348:
1CE0    BB A5 02                  MOV         BX,offset L$484 
1CE3    B9 00 00                  MOV         CX,Parser_DATA2 
1CE6    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1CE9    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1CEC    9A 00 00 00 00            CALL        stricmp_ 
1CF1    85 C0                     TEST        AX,AX 
1CF3    74 2D                     JE          L$349 
1CF5    BB AF 02                  MOV         BX,offset L$485 
1CF8    B9 00 00                  MOV         CX,Parser_DATA2 
1CFB    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1CFE    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1D01    9A 00 00 00 00            CALL        stricmp_ 
1D06    85 C0                     TEST        AX,AX 
1D08    74 18                     JE          L$349 
1D0A    BB B9 02                  MOV         BX,offset L$486 
1D0D    B9 00 00                  MOV         CX,Parser_DATA2 
1D10    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1D13    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1D16    9A 00 00 00 00            CALL        stricmp_ 
1D1B    85 C0                     TEST        AX,AX 
1D1D    74 03                     JE          L$349 
1D1F    E9 7D 00                  JMP         L$352 
1D22                          L$349:
1D22    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
1D26    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1D29    8C D2                     MOV         DX,SS 
1D2B    9A 00 00 00 00            CALL        ImageNode::Data far * far ImageNode::Construct( Allocator far & ) 
1D30    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1D33    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1D36    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1D39    8B 04                     MOV         AX,word ptr [SI] 
1D3B    8B 4C 02                  MOV         CX,word ptr 0x2[SI] 
1D3E    05 42 00                  ADD         AX,0x0042 
1D41    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1D44    36 8B 3E 00 00            MOV         DI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator 
1D49    36 A1 02 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x2 
1D4D    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1D50    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1D53    89 CA                     MOV         DX,CX 
1D55    9A 00 00 00 00            CALL        strlen_ 
1D5A    89 C3                     MOV         BX,AX 
1D5C    43                        INC         BX 
1D5D    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1D60    8C D2                     MOV         DX,SS 
1D62    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
1D65    FF 1D                     CALL        dword ptr [DI] 
1D67    89 C7                     MOV         DI,AX 
1D69    89 56 F0                  MOV         word ptr -0x10[BP],DX 
1D6C    85 D2                     TEST        DX,DX 
1D6E    75 04                     JNE         L$350 
1D70    85 C0                     TEST        AX,AX 
1D72    74 08                     JE          L$351 
1D74                          L$350:
1D74    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1D77    9A 00 00 00 00            CALL        strcpy_ 
1D7C                          L$351:
1D7C    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
1D7F    89 7F 2A                  MOV         word ptr 0x2a[BX],DI 
1D82    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1D85    89 47 2C                  MOV         word ptr 0x2c[BX],AX 
1D88    8C D9                     MOV         CX,DS 
1D8A    89 F0                     MOV         AX,SI 
1D8C    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1D8F    0E                        PUSH        CS 
1D90    E8 00 00                  CALL        void far HTMLParser::EmitNode( Node far * ) 
1D93    89 F0                     MOV         AX,SI 
1D95    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1D98    0E                        PUSH        CS 
1D99    E8 00 00                  CALL        void far HTMLParser::Finish() 
1D9C    E9 6B FE                  JMP         L$337 
1D9F                          L$352:
1D9F    BB C4 02                  MOV         BX,offset L$487 
1DA2    B9 00 00                  MOV         CX,Parser_DATA2 
1DA5    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1DA8    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1DAB    9A 00 00 00 00            CALL        stricmp_ 
1DB0    85 C0                     TEST        AX,AX 
1DB2    74 03                     JE          L$354 
1DB4                          L$353:
1DB4    E9 53 FE                  JMP         L$337 
1DB7                          L$354:
1DB7    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
1DBB    EB F7                     JMP         L$353 
1DBD                          L$355:
1DBD    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1DC0    84 C0                     TEST        AL,AL 
1DC2    75 03                     JNE         L$357 
1DC4                          L$356:
1DC4    E9 64 E4                  JMP         L$20 
1DC7                          L$357:
1DC7    B0 01                     MOV         AL,0x01 
1DC9    EB F9                     JMP         L$356 

Routine Size: 498 bytes,    Routine Base: Parser_TEXT + 1BD9

No disassembly errors

List of external references

SYMBOL
-------
App far * far App::app	0BFF 0C34 
AppConfig far App::config
			0E24 0E71 0EB9 
atoi_			0FC1 
bool far AttributeParser::IsWhiteSpace( char )
			17B6 1859 18B7 18F0 1998 
bool far AttributeParser::Parse()
			0B30 1C11 
bool far IsCP1251Charset( char const far * )
			1C74 
bool far IsCP866Charset( char const far * )
			1C89 
bool far IsLatin1Charset( char const far * )
			1C4D 
bool far IsLatin2Charset( char const far * )
			1C5F 
bool far IsTagName( HTMLTagHandler const far *, char const far * )
			01F2 0204 0216 0295 02A7 02BC 0355 0378 038A 039C 03AE 
bool far IsUTF8Charset( char const far * )
			1C33 
bool far ParseHexByte( char const far *, char unsigned far & )
			1AC3 1AD1 1ADF 
bool far ParseHexNibble( char const far *, char unsigned far & )
			1AFC 1B0A 1B18 
BreakNode::Data far * far BreakNode::Construct( Allocator far &, int, bool, bool )
			1505 16DB 
char const far * far ampersandEscapeSequences[]
			1049 1051 10A7 10AF 1130 1138 
char const far * far char const far * far GetCyrillicTransliteration( int )::.0::lower[]
			0D99 0D9E 
char const far * far char const far * far GetCyrillicTransliteration( int )::.0::upper[]
			0D7D 0D82 
char const far * far GetCP1251String( char unsigned )
			132F 
char const far * far GetCP866String( char unsigned )
			135E 
char const far * far GetCyrillicTransliteration( int )
			0E51 0E7E 0EC4 
char const far * far GetSingleByteString( char unsigned )
			0E2D 0E9A 0ED4 
char const far * far HTMLParser::GetUnicodeString( int )
			0FF5 1289 
char const far * far HTMLParser::void far AutoCloseParagraphBeforeOpen( char const far * )::.0::blockTags[]
			02EB 02F0 
char far AttributeParser::attributeStringBuffer[]
			1762 176E 1776 
char far char const far * far GetSingleByteString( char unsigned )::.0::buffer[]
			0E10 0E15 0E19 
DataPack far Assets	16B5 
ElementStyle const far & far Node::GetStyle()
			0B5D 
far AttributeParser::AttributeParser( char const far *, bool )
			0B27 1BF6 
Font far * far DataPack::GetFont( int, FontStyle::Type )
			16BA 
HTMLParseContext far * far HTMLParser::FindContextInStack( Node::Type )
			08C9 08DB 
HTMLTagHandler const far * far DetermineTag( char const far * )
			0A55 
ImageNode::Data far * far ImageNode::Construct( Allocator far & )
			0806 1D2C 
int far CP866ToUnicode( char unsigned )
			0E6A 
int far HexDigitValue( char )
			1A26 1A32 1A68 
int far UnicodeToCP1251( int )
			0E84 0EAC 
LinearAllocator far MemoryManager::pageAllocator
			001C 06C0 0801 08FE 0903 0913 0959 095E 096E 1255 13D3 14FC 16D6 1CBF 1D27 1D47 1D4B 1D5E 
memcpy_			1009 1151 
NamedColour far namedColours[]
			1B96 1B9B 1BAE 
NodeHandler far * far Node::nodeHandlers[]
			0455 07C6 
Stack<HTMLParseContext far >::Entry far * far Allocator::Alloc<Stack<HTMLParseContext far >::Entry far >()
			04AE 
strcpy_			08AF 092E 0989 0FE7 101B 1163 1D78 
stricmp_		0162 018C 019F 0245 02FA 0A8C 0B43 0B7A 0B99 0BB9 0BF1 0C1D 0C7E 0C91 0CB3 0CCF 0CEB 0CFE 0D1B 0D31 0D44 1BA3 1C24 1CA4 1CED 1D02 1D17 1DAC 
strlen_			090B 0966 0FFC 113E 11A3 1639 18C5 1AA9 1C02 1D56 
strncpy_		1767 
strnicmp_		15D8 
strtol_			0FB5 
StyleNode::Data far * far StyleNode::ConstructFontStyle( Allocator far &, FontStyle::Type, int )
			1CC4 
TextElement::Data far * far TextElement::Construct( Allocator far &, char const far * )
			06C5 
TextEncodingPage far ISO_8859_1_Encoding
			12C3 12C8 
TextEncodingPage far ISO_8859_2_Encoding
			12FD 1302 
TextEncodingPage far UTF8_Latin1Supplement
			0EE5 
TextEncodingPage far UTF8_LatinExtendedA
			0EFC 
tolower_		10E9 10F9 
VideoDriver far * far Platform::video
			1B1D 1BB3 
void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType )
			13FA 
void far HTMLParser::AppendTextBuffer( char )
			14A5 1548 1583 15FD 170A 
void far HTMLParser::AutoCloseDefinitionItemBeforeOpen( char const far * )
			03E8 
void far HTMLParser::AutoCloseListItemBeforeOpen( char const far * )
			03F6 
void far HTMLParser::AutoCloseOptionalTagsBeforeOpen( char const far * )
			0AC6 
void far HTMLParser::AutoCloseParagraphBeforeOpen( char const far * )
			0404 
void far HTMLParser::EmitNode( Node far * )
			06D3 082D 1518 1D91 
void far HTMLParser::EmitText( char const far * )
			09E7 
void far HTMLParser::Finish()
			141A 1D9A 
void far HTMLParser::FlushTextBuffer()
			0623 069E 088A 14F2 1553 1572 16AD 
void far HTMLParser::Parse( char far *, int unsigned )
			11AE 
void far HTMLParser::ParseChar( char )
			129D 12DA 1314 1343 1372 13CD 
void far HTMLParser::PopContext( HTMLTagHandler const far * )
			0229 0368 
void far HTMLParser::PushContext( Node far *, HTMLTagHandler const far * )
			00E4 1CD3 
void far HTMLParser::PushPreFormatted()
			1CDC 
void far HTMLParser::ReplaceAmpersandEscapeSequences( char far *, bool )
			162B 
void far HTMLParser::SetTextEncoding( TextEncoding::Type )
			008E 1C42 
void far HTMLParser::UnwindContextStack()
			1411 
void far Layout::MarkParsingComplete()
			0631 
void far Layout::OnNodeEmitted( Node far * )
			07F1 
void far LoadTask::Stop()
			0645 
void far Node::AddChild( Node far * )
			0438 07AC 
void far Node::SetStyle( ElementStyle const far & )
			0BE0 
void far Page::SetTitle( char const far * )
			09AF 
void far Platform::FatalError( char const far *, ... )
			0611 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000CEC bytes
0000                          char const far * far HTMLParser::void far AutoCloseParagraphBeforeOpen( char const far * )::.0::blockTags[]:
0000    1B 00 00 00                                     DD	L$367
0004    1D 00 00 00                                     DD	L$368
0008    21 00 00 00                                     DD	L$369
000C    28 00 00 00                                     DD	L$370
0010    33 00 00 00                                     DD	L$371
0014    37 00 00 00                                     DD	L$372
0018    3D 00 00 00                                     DD	L$373
001C    40 00 00 00                                     DD	L$374
0020    43 00 00 00                                     DD	L$375
0024    46 00 00 00                                     DD	L$376
0028    49 00 00 00                                     DD	L$377
002C    4C 00 00 00                                     DD	L$378
0030    4F 00 00 00                                     DD	L$379
0034    52 00 00 00                                     DD	L$380
0038    55 00 00 00                                     DD	L$381
003C    58 00 00 00                                     DD	L$382
0040    5B 00 00 00                                     DD	L$383
0044                          char const far * far char const far * far GetCyrillicTransliteration( int )::.0::upper[]:
0044    CF 01 00 00                                     DD	L$409
0048    D1 01 00 00                                     DD	L$410
004C    D3 01 00 00                                     DD	L$411
0050    D5 01 00 00                                     DD	L$412
0054    D7 01 00 00                                     DD	L$413
0058    D9 01 00 00                                     DD	L$414
005C    DB 01 00 00                                     DD	L$415
0060    DE 01 00 00                                     DD	L$416
0064    E0 01 00 00                                     DD	L$417
0068    E2 01 00 00                                     DD	L$418
006C    E4 01 00 00                                     DD	L$419
0070    E6 01 00 00                                     DD	L$420
0074    E8 01 00 00                                     DD	L$421
0078    EA 01 00 00                                     DD	L$422
007C    EC 01 00 00                                     DD	L$423
0080    EE 01 00 00                                     DD	L$424
0084    F0 01 00 00                                     DD	L$425
0088    F2 01 00 00                                     DD	L$426
008C    F4 01 00 00                                     DD	L$427
0090    F6 01 00 00                                     DD	L$428
0094    F8 01 00 00                                     DD	L$429
0098    FA 01 00 00                                     DD	L$430
009C    FD 01 00 00                                     DD	L$431
00A0    00 02 00 00                                     DD	L$432
00A4    03 02 00 00                                     DD	L$433
00A8    06 02 00 00                                     DD	L$434
00AC    0A 02 00 00                                     DD	L$435
00B0    0B 02 00 00                                     DD	L$436
00B4    0D 02 00 00                                     DD	L$437
00B8    0E 02 00 00                                     DD	L$438
00BC    10 02 00 00                                     DD	L$439
00C0    13 02 00 00                                     DD	L$440
00C4                          char const far * far char const far * far GetCyrillicTransliteration( int )::.0::lower[]:
00C4    16 02 00 00                                     DD	L$441
00C8    18 02 00 00                                     DD	L$442
00CC    1A 02 00 00                                     DD	L$443
00D0    1C 02 00 00                                     DD	L$444
00D4    1E 02 00 00                                     DD	L$445
00D8    20 02 00 00                                     DD	L$446
00DC    22 02 00 00                                     DD	L$447
00E0    25 02 00 00                                     DD	L$448
00E4    27 02 00 00                                     DD	L$449
00E8    29 02 00 00                                     DD	L$450
00EC    2B 02 00 00                                     DD	L$451
00F0    2D 02 00 00                                     DD	L$452
00F4    2F 02 00 00                                     DD	L$453
00F8    31 02 00 00                                     DD	L$454
00FC    33 02 00 00                                     DD	L$455
0100    35 02 00 00                                     DD	L$456
0104    37 02 00 00                                     DD	L$457
0108    39 02 00 00                                     DD	L$458
010C    3B 02 00 00                                     DD	L$459
0110    3D 02 00 00                                     DD	L$460
0114    3F 02 00 00                                     DD	L$461
0118    41 02 00 00                                     DD	L$462
011C    44 02 00 00                                     DD	L$463
0120    47 02 00 00                                     DD	L$464
0124    4A 02 00 00                                     DD	L$465
0128    4D 02 00 00                                     DD	L$466
012C    51 02 00 00                                     DD	L$467
0130    52 02 00 00                                     DD	L$468
0134    54 02 00 00                                     DD	L$469
0138    55 02 00 00                                     DD	L$470
013C    57 02 00 00                                     DD	L$471
0140    5A 02 00 00                                     DD	L$472
0144    00 00 00 00                                     ....
0148                          TextEncodingPage far UTF8_Latin1Supplement:
0148    CE 02 00 00                                     DD	L$488
014C    CF 02 00 00                                     DD	L$489
0150    D0 02 00 00                                     DD	L$490
0154    D1 02 00 00                                     DD	L$491
0158    D2 02 00 00                                     DD	L$492
015C    D3 02 00 00                                     DD	L$493
0160    D5 02 00 00                                     DD	L$494
0164    D6 02 00 00                                     DD	L$495
0168    D7 02 00 00                                     DD	L$496
016C    D8 02 00 00                                     DD	L$497
0170    D9 02 00 00                                     DD	L$498
0174    DA 02 00 00                                     DD	L$499
0178    DB 02 00 00                                     DD	L$500
017C    DC 02 00 00                                     DD	L$501
0180    DD 02 00 00                                     DD	L$502
0184    DE 02 00 00                                     DD	L$503
0188    DF 02 00 00                                     DD	L$504
018C    E0 02 00 00                                     DD	L$505
0190    E1 02 00 00                                     DD	L$506
0194    E2 02 00 00                                     DD	L$507
0198    E3 02 00 00                                     DD	L$508
019C    E4 02 00 00                                     DD	L$509
01A0    E5 02 00 00                                     DD	L$510
01A4    E6 02 00 00                                     DD	L$511
01A8    E7 02 00 00                                     DD	L$512
01AC    E8 02 00 00                                     DD	L$513
01B0    E9 02 00 00                                     DD	L$514
01B4    EA 02 00 00                                     DD	L$515
01B8    EB 02 00 00                                     DD	L$516
01BC    EC 02 00 00                                     DD	L$517
01C0    ED 02 00 00                                     DD	L$518
01C4    EE 02 00 00                                     DD	L$519
01C8    EF 02 00 00                                     DD	L$520
01CC    F1 02 00 00                                     DD	L$521
01D0    F3 02 00 00                                     DD	L$522
01D4    F5 02 00 00                                     DD	L$523
01D8    F7 02 00 00                                     DD	L$524
01DC    F9 02 00 00                                     DD	L$525
01E0    FB 02 00 00                                     DD	L$526
01E4    FD 02 00 00                                     DD	L$527
01E8    FF 02 00 00                                     DD	L$528
01EC    01 03 00 00                                     DD	L$529
01F0    03 03 00 00                                     DD	L$530
01F4    05 03 00 00                                     DD	L$531
01F8    07 03 00 00                                     DD	L$532
01FC    09 03 00 00                                     DD	L$533
0200    0B 03 00 00                                     DD	L$534
0204    0D 03 00 00                                     DD	L$535
0208    0F 03 00 00                                     DD	L$536
020C    11 03 00 00                                     DD	L$537
0210    13 03 00 00                                     DD	L$538
0214    15 03 00 00                                     DD	L$539
0218    17 03 00 00                                     DD	L$540
021C    19 03 00 00                                     DD	L$541
0220    1B 03 00 00                                     DD	L$542
0224    1D 03 00 00                                     DD	L$543
0228    1F 03 00 00                                     DD	L$544
022C    21 03 00 00                                     DD	L$545
0230    23 03 00 00                                     DD	L$546
0234    25 03 00 00                                     DD	L$547
0238    27 03 00 00                                     DD	L$548
023C    29 03 00 00                                     DD	L$549
0240    2B 03 00 00                                     DD	L$550
0244    2D 03 00 00                                     DD	L$551
0248    2F 03 00 00                                     DD	L$552
024C    31 03 00 00                                     DD	L$553
0250    33 03 00 00                                     DD	L$554
0254    35 03 00 00                                     DD	L$555
0258    37 03 00 00                                     DD	L$556
025C    39 03 00 00                                     DD	L$557
0260    3B 03 00 00                                     DD	L$558
0264    3D 03 00 00                                     DD	L$559
0268    3F 03 00 00                                     DD	L$560
026C    41 03 00 00                                     DD	L$561
0270    43 03 00 00                                     DD	L$562
0274    45 03 00 00                                     DD	L$563
0278    47 03 00 00                                     DD	L$564
027C    49 03 00 00                                     DD	L$565
0280    4B 03 00 00                                     DD	L$566
0284    4D 03 00 00                                     DD	L$567
0288    4F 03 00 00                                     DD	L$568
028C    51 03 00 00                                     DD	L$569
0290    53 03 00 00                                     DD	L$570
0294    55 03 00 00                                     DD	L$571
0298    57 03 00 00                                     DD	L$572
029C    59 03 00 00                                     DD	L$573
02A0    5B 03 00 00                                     DD	L$574
02A4    5D 03 00 00                                     DD	L$575
02A8    5F 03 00 00                                     DD	L$576
02AC    61 03 00 00                                     DD	L$577
02B0    63 03 00 00                                     DD	L$578
02B4    65 03 00 00                                     DD	L$579
02B8    67 03 00 00                                     DD	L$580
02BC    69 03 00 00                                     DD	L$581
02C0    6B 03 00 00                                     DD	L$582
02C4    6D 03 00 00                                     DD	L$583
02C8    6F 03 00 00                                     DD	L$584
02CC    71 03 00 00                                     DD	L$585
02D0    73 03 00 00                                     DD	L$586
02D4    75 03 00 00                                     DD	L$587
02D8    77 03 00 00                                     DD	L$588
02DC    79 03 00 00                                     DD	L$589
02E0    7B 03 00 00                                     DD	L$590
02E4    7D 03 00 00                                     DD	L$591
02E8    7F 03 00 00                                     DD	L$592
02EC    81 03 00 00                                     DD	L$593
02F0    83 03 00 00                                     DD	L$594
02F4    85 03 00 00                                     DD	L$595
02F8    87 03 00 00                                     DD	L$596
02FC    89 03 00 00                                     DD	L$597
0300    8B 03 00 00                                     DD	L$598
0304    8D 03 00 00                                     DD	L$599
0308    8F 03 00 00                                     DD	L$600
030C    91 03 00 00                                     DD	L$601
0310    93 03 00 00                                     DD	L$602
0314    95 03 00 00                                     DD	L$603
0318    97 03 00 00                                     DD	L$604
031C    99 03 00 00                                     DD	L$605
0320    9B 03 00 00                                     DD	L$606
0324    9D 03 00 00                                     DD	L$607
0328    9F 03 00 00                                     DD	L$608
032C    A1 03 00 00                                     DD	L$609
0330    A3 03 00 00                                     DD	L$610
0334    A5 03 00 00                                     DD	L$611
0338    A7 03 00 00                                     DD	L$612
033C    A9 03 00 00                                     DD	L$613
0340    AB 03 00 00                                     DD	L$614
0344    AD 03 00 00                                     DD	L$615
0348                          TextEncodingPage far UTF8_LatinExtendedA:
0348    AF 03 00 00                                     DD	L$616
034C    B1 03 00 00                                     DD	L$617
0350    B3 03 00 00                                     DD	L$618
0354    B5 03 00 00                                     DD	L$619
0358    B7 03 00 00                                     DD	L$620
035C    B9 03 00 00                                     DD	L$621
0360    BB 03 00 00                                     DD	L$622
0364    BD 03 00 00                                     DD	L$623
0368    BF 03 00 00                                     DD	L$624
036C    C1 03 00 00                                     DD	L$625
0370    C3 03 00 00                                     DD	L$626
0374    C5 03 00 00                                     DD	L$627
0378    C7 03 00 00                                     DD	L$628
037C    C9 03 00 00                                     DD	L$629
0380    CB 03 00 00                                     DD	L$630
0384    CD 03 00 00                                     DD	L$631
0388    CF 03 00 00                                     DD	L$632
038C    D1 03 00 00                                     DD	L$633
0390    D3 03 00 00                                     DD	L$634
0394    D5 03 00 00                                     DD	L$635
0398    D7 03 00 00                                     DD	L$636
039C    D9 03 00 00                                     DD	L$637
03A0    DB 03 00 00                                     DD	L$638
03A4    DD 03 00 00                                     DD	L$639
03A8    DF 03 00 00                                     DD	L$640
03AC    E1 03 00 00                                     DD	L$641
03B0    E3 03 00 00                                     DD	L$642
03B4    E5 03 00 00                                     DD	L$643
03B8    E7 03 00 00                                     DD	L$644
03BC    E9 03 00 00                                     DD	L$645
03C0    EB 03 00 00                                     DD	L$646
03C4    ED 03 00 00                                     DD	L$647
03C8    EF 03 00 00                                     DD	L$648
03CC    F1 03 00 00                                     DD	L$649
03D0    F3 03 00 00                                     DD	L$650
03D4    F5 03 00 00                                     DD	L$651
03D8    F7 03 00 00                                     DD	L$652
03DC    F9 03 00 00                                     DD	L$653
03E0    FB 03 00 00                                     DD	L$654
03E4    FD 03 00 00                                     DD	L$655
03E8    FF 03 00 00                                     DD	L$656
03EC    01 04 00 00                                     DD	L$657
03F0    03 04 00 00                                     DD	L$658
03F4    05 04 00 00                                     DD	L$659
03F8    07 04 00 00                                     DD	L$660
03FC    09 04 00 00                                     DD	L$661
0400    0B 04 00 00                                     DD	L$662
0404    0D 04 00 00                                     DD	L$663
0408    0F 04 00 00                                     DD	L$664
040C    11 04 00 00                                     DD	L$665
0410    13 04 00 00                                     DD	L$666
0414    16 04 00 00                                     DD	L$667
0418    19 04 00 00                                     DD	L$668
041C    1B 04 00 00                                     DD	L$669
0420    1D 04 00 00                                     DD	L$670
0424    1F 04 00 00                                     DD	L$671
0428    21 04 00 00                                     DD	L$672
042C    23 04 00 00                                     DD	L$673
0430    25 04 00 00                                     DD	L$674
0434    27 04 00 00                                     DD	L$675
0438    29 04 00 00                                     DD	L$676
043C    2B 04 00 00                                     DD	L$677
0440    2D 04 00 00                                     DD	L$678
0444    2F 04 00 00                                     DD	L$679
0448    31 04 00 00                                     DD	L$680
044C    33 04 00 00                                     DD	L$681
0450    35 04 00 00                                     DD	L$682
0454    37 04 00 00                                     DD	L$683
0458    39 04 00 00                                     DD	L$684
045C    3B 04 00 00                                     DD	L$685
0460    3D 04 00 00                                     DD	L$686
0464    3F 04 00 00                                     DD	L$687
0468    41 04 00 00                                     DD	L$688
046C    43 04 00 00                                     DD	L$689
0470    46 04 00 00                                     DD	L$690
0474    48 04 00 00                                     DD	L$691
0478    4A 04 00 00                                     DD	L$692
047C    4C 04 00 00                                     DD	L$693
0480    4E 04 00 00                                     DD	L$694
0484    50 04 00 00                                     DD	L$695
0488    52 04 00 00                                     DD	L$696
048C    54 04 00 00                                     DD	L$697
0490    56 04 00 00                                     DD	L$698
0494    59 04 00 00                                     DD	L$699
0498    5C 04 00 00                                     DD	L$700
049C    5E 04 00 00                                     DD	L$701
04A0    60 04 00 00                                     DD	L$702
04A4    62 04 00 00                                     DD	L$703
04A8    64 04 00 00                                     DD	L$704
04AC    66 04 00 00                                     DD	L$705
04B0    68 04 00 00                                     DD	L$706
04B4    6A 04 00 00                                     DD	L$707
04B8    6C 04 00 00                                     DD	L$708
04BC    6E 04 00 00                                     DD	L$709
04C0    70 04 00 00                                     DD	L$710
04C4    72 04 00 00                                     DD	L$711
04C8    74 04 00 00                                     DD	L$712
04CC    76 04 00 00                                     DD	L$713
04D0    78 04 00 00                                     DD	L$714
04D4    7A 04 00 00                                     DD	L$715
04D8    7C 04 00 00                                     DD	L$716
04DC    7E 04 00 00                                     DD	L$717
04E0    80 04 00 00                                     DD	L$718
04E4    82 04 00 00                                     DD	L$719
04E8    84 04 00 00                                     DD	L$720
04EC    86 04 00 00                                     DD	L$721
04F0    88 04 00 00                                     DD	L$722
04F4    8A 04 00 00                                     DD	L$723
04F8    8C 04 00 00                                     DD	L$724
04FC    8E 04 00 00                                     DD	L$725
0500    90 04 00 00                                     DD	L$726
0504    92 04 00 00                                     DD	L$727
0508    94 04 00 00                                     DD	L$728
050C    96 04 00 00                                     DD	L$729
0510    98 04 00 00                                     DD	L$730
0514    9A 04 00 00                                     DD	L$731
0518    9C 04 00 00                                     DD	L$732
051C    9E 04 00 00                                     DD	L$733
0520    A0 04 00 00                                     DD	L$734
0524    A2 04 00 00                                     DD	L$735
0528    A4 04 00 00                                     DD	L$736
052C    A6 04 00 00                                     DD	L$737
0530    A8 04 00 00                                     DD	L$738
0534    AA 04 00 00                                     DD	L$739
0538    AC 04 00 00                                     DD	L$740
053C    AE 04 00 00                                     DD	L$741
0540    B0 04 00 00                                     DD	L$742
0544    B2 04 00 00                                     DD	L$743
0548                          TextEncodingPage far ISO_8859_2_Encoding:
0548    B4 04 00 00                                     DD	L$744
054C    B6 04 00 00                                     DD	L$745
0550    B7 04 00 00                                     DD	L$746
0554    B9 04 00 00                                     DD	L$747
0558    BA 04 00 00                                     DD	L$748
055C    BD 04 00 00                                     DD	L$749
0560    C1 04 00 00                                     DD	L$750
0564    C3 04 00 00                                     DD	L$751
0568    C5 04 00 00                                     DD	L$752
056C    C6 04 00 00                                     DD	L$753
0570    C8 04 00 00                                     DD	L$754
0574    CA 04 00 00                                     DD	L$755
0578    CC 04 00 00                                     DD	L$756
057C    CE 04 00 00                                     DD	L$757
0580    D0 04 00 00                                     DD	L$758
0584    D2 04 00 00                                     DD	L$759
0588    D4 04 00 00                                     DD	L$760
058C    D5 04 00 00                                     DD	L$761
0590    D7 04 00 00                                     DD	L$762
0594    D9 04 00 00                                     DD	L$763
0598    DB 04 00 00                                     DD	L$764
059C    DD 04 00 00                                     DD	L$765
05A0    DF 04 00 00                                     DD	L$766
05A4    E1 04 00 00                                     DD	L$767
05A8    E3 04 00 00                                     DD	L$768
05AC    E4 04 00 00                                     DD	L$769
05B0    E7 04 00 00                                     DD	L$770
05B4    E9 04 00 00                                     DD	L$771
05B8    EB 04 00 00                                     DD	L$772
05BC    ED 04 00 00                                     DD	L$773
05C0    EF 04 00 00                                     DD	L$774
05C4    F1 04 00 00                                     DD	L$775
05C8    F3 04 00 00                                     DD	L$776
05CC    F5 04 00 00                                     DD	L$777
05D0    F7 04 00 00                                     DD	L$778
05D4    F9 04 00 00                                     DD	L$779
05D8    FB 04 00 00                                     DD	L$780
05DC    FD 04 00 00                                     DD	L$781
05E0    FF 04 00 00                                     DD	L$782
05E4    01 05 00 00                                     DD	L$783
05E8    03 05 00 00                                     DD	L$784
05EC    05 05 00 00                                     DD	L$785
05F0    07 05 00 00                                     DD	L$786
05F4    09 05 00 00                                     DD	L$787
05F8    0B 05 00 00                                     DD	L$788
05FC    0D 05 00 00                                     DD	L$789
0600    0F 05 00 00                                     DD	L$790
0604    11 05 00 00                                     DD	L$791
0608    13 05 00 00                                     DD	L$792
060C    15 05 00 00                                     DD	L$793
0610    17 05 00 00                                     DD	L$794
0614    19 05 00 00                                     DD	L$795
0618    1B 05 00 00                                     DD	L$796
061C    1D 05 00 00                                     DD	L$797
0620    1F 05 00 00                                     DD	L$798
0624    21 05 00 00                                     DD	L$799
0628    23 05 00 00                                     DD	L$800
062C    25 05 00 00                                     DD	L$801
0630    27 05 00 00                                     DD	L$802
0634    29 05 00 00                                     DD	L$803
0638    2B 05 00 00                                     DD	L$804
063C    2D 05 00 00                                     DD	L$805
0640    2F 05 00 00                                     DD	L$806
0644    31 05 00 00                                     DD	L$807
0648    33 05 00 00                                     DD	L$808
064C    35 05 00 00                                     DD	L$809
0650    37 05 00 00                                     DD	L$810
0654    39 05 00 00                                     DD	L$811
0658    3B 05 00 00                                     DD	L$812
065C    3D 05 00 00                                     DD	L$813
0660    3F 05 00 00                                     DD	L$814
0664    41 05 00 00                                     DD	L$815
0668    43 05 00 00                                     DD	L$816
066C    45 05 00 00                                     DD	L$817
0670    47 05 00 00                                     DD	L$818
0674    49 05 00 00                                     DD	L$819
0678    4B 05 00 00                                     DD	L$820
067C    4D 05 00 00                                     DD	L$821
0680    4F 05 00 00                                     DD	L$822
0684    51 05 00 00                                     DD	L$823
0688    53 05 00 00                                     DD	L$824
068C    55 05 00 00                                     DD	L$825
0690    57 05 00 00                                     DD	L$826
0694    59 05 00 00                                     DD	L$827
0698    5B 05 00 00                                     DD	L$828
069C    5D 05 00 00                                     DD	L$829
06A0    5F 05 00 00                                     DD	L$830
06A4    61 05 00 00                                     DD	L$831
06A8    63 05 00 00                                     DD	L$832
06AC    65 05 00 00                                     DD	L$833
06B0    67 05 00 00                                     DD	L$834
06B4    69 05 00 00                                     DD	L$835
06B8    6B 05 00 00                                     DD	L$836
06BC    6D 05 00 00                                     DD	L$837
06C0    6F 05 00 00                                     DD	L$838
06C4    71 05 00 00                                     DD	L$839
06C8    73 05 00 00                                     DD	L$840
06CC    75 05 00 00                                     DD	L$841
06D0    77 05 00 00                                     DD	L$842
06D4    79 05 00 00                                     DD	L$843
06D8    7B 05 00 00                                     DD	L$844
06DC    7D 05 00 00                                     DD	L$845
06E0    7F 05 00 00                                     DD	L$846
06E4    81 05 00 00                                     DD	L$847
06E8    83 05 00 00                                     DD	L$848
06EC    85 05 00 00                                     DD	L$849
06F0    87 05 00 00                                     DD	L$850
06F4    89 05 00 00                                     DD	L$851
06F8    8B 05 00 00                                     DD	L$852
06FC    8D 05 00 00                                     DD	L$853
0700    8F 05 00 00                                     DD	L$854
0704    91 05 00 00                                     DD	L$855
0708    93 05 00 00                                     DD	L$856
070C    95 05 00 00                                     DD	L$857
0710    97 05 00 00                                     DD	L$858
0714    99 05 00 00                                     DD	L$859
0718    9B 05 00 00                                     DD	L$860
071C    9D 05 00 00                                     DD	L$861
0720    9F 05 00 00                                     DD	L$862
0724    A1 05 00 00                                     DD	L$863
0728    A3 05 00 00                                     DD	L$864
072C    A5 05 00 00                                     DD	L$865
0730    A7 05 00 00                                     DD	L$866
0734    A9 05 00 00                                     DD	L$867
0738    AB 05 00 00                                     DD	L$868
073C    AD 05 00 00                                     DD	L$869
0740    AF 05 00 00                                     DD	L$870
0744    B1 05 00 00                                     DD	L$871
0748                          TextEncodingPage far ISO_8859_1_Encoding:
0748    B3 05 00 00                                     DD	L$872
074C    B5 05 00 00                                     DD	L$873
0750    B6 05 00 00                                     DD	L$874
0754    B8 05 00 00                                     DD	L$875
0758    BA 05 00 00                                     DD	L$876
075C    BD 05 00 00                                     DD	L$877
0760    C1 05 00 00                                     DD	L$878
0764    C3 05 00 00                                     DD	L$879
0768    C5 05 00 00                                     DD	L$880
076C    C7 05 00 00                                     DD	L$881
0770    C9 05 00 00                                     DD	L$882
0774    CB 05 00 00                                     DD	L$883
0778    CD 05 00 00                                     DD	L$884
077C    D0 05 00 00                                     DD	L$885
0780    D1 05 00 00                                     DD	L$886
0784    D3 05 00 00                                     DD	L$887
0788    D4 05 00 00                                     DD	L$888
078C    D5 05 00 00                                     DD	L$889
0790    D7 05 00 00                                     DD	L$890
0794    D9 05 00 00                                     DD	L$891
0798    DB 05 00 00                                     DD	L$892
079C    DD 05 00 00                                     DD	L$893
07A0    DF 05 00 00                                     DD	L$894
07A4    E1 05 00 00                                     DD	L$895
07A8    E3 05 00 00                                     DD	L$896
07AC    E5 05 00 00                                     DD	L$897
07B0    E8 05 00 00                                     DD	L$898
07B4    EA 05 00 00                                     DD	L$899
07B8    EC 05 00 00                                     DD	L$900
07BC    EF 05 00 00                                     DD	L$901
07C0    F0 05 00 00                                     DD	L$902
07C4    F2 05 00 00                                     DD	L$903
07C8    F4 05 00 00                                     DD	L$904
07CC    F6 05 00 00                                     DD	L$905
07D0    F8 05 00 00                                     DD	L$906
07D4    FA 05 00 00                                     DD	L$907
07D8    FC 05 00 00                                     DD	L$908
07DC    FE 05 00 00                                     DD	L$909
07E0    00 06 00 00                                     DD	L$910
07E4    02 06 00 00                                     DD	L$911
07E8    04 06 00 00                                     DD	L$912
07EC    06 06 00 00                                     DD	L$913
07F0    08 06 00 00                                     DD	L$914
07F4    0A 06 00 00                                     DD	L$915
07F8    0C 06 00 00                                     DD	L$916
07FC    0E 06 00 00                                     DD	L$917
0800    10 06 00 00                                     DD	L$918
0804    12 06 00 00                                     DD	L$919
0808    14 06 00 00                                     DD	L$920
080C    16 06 00 00                                     DD	L$921
0810    18 06 00 00                                     DD	L$922
0814    1A 06 00 00                                     DD	L$923
0818    1C 06 00 00                                     DD	L$924
081C    1E 06 00 00                                     DD	L$925
0820    20 06 00 00                                     DD	L$926
0824    22 06 00 00                                     DD	L$927
0828    24 06 00 00                                     DD	L$928
082C    26 06 00 00                                     DD	L$929
0830    28 06 00 00                                     DD	L$930
0834    2A 06 00 00                                     DD	L$931
0838    2C 06 00 00                                     DD	L$932
083C    2E 06 00 00                                     DD	L$933
0840    30 06 00 00                                     DD	L$934
0844    32 06 00 00                                     DD	L$935
0848    34 06 00 00                                     DD	L$936
084C    36 06 00 00                                     DD	L$937
0850    38 06 00 00                                     DD	L$938
0854    3A 06 00 00                                     DD	L$939
0858    3C 06 00 00                                     DD	L$940
085C    3E 06 00 00                                     DD	L$941
0860    40 06 00 00                                     DD	L$942
0864    42 06 00 00                                     DD	L$943
0868    44 06 00 00                                     DD	L$944
086C    46 06 00 00                                     DD	L$945
0870    48 06 00 00                                     DD	L$946
0874    4A 06 00 00                                     DD	L$947
0878    4C 06 00 00                                     DD	L$948
087C    4E 06 00 00                                     DD	L$949
0880    50 06 00 00                                     DD	L$950
0884    52 06 00 00                                     DD	L$951
0888    54 06 00 00                                     DD	L$952
088C    56 06 00 00                                     DD	L$953
0890    58 06 00 00                                     DD	L$954
0894    5A 06 00 00                                     DD	L$955
0898    5C 06 00 00                                     DD	L$956
089C    5E 06 00 00                                     DD	L$957
08A0    60 06 00 00                                     DD	L$958
08A4    62 06 00 00                                     DD	L$959
08A8    64 06 00 00                                     DD	L$960
08AC    66 06 00 00                                     DD	L$961
08B0    68 06 00 00                                     DD	L$962
08B4    6A 06 00 00                                     DD	L$963
08B8    6C 06 00 00                                     DD	L$964
08BC    6E 06 00 00                                     DD	L$965
08C0    70 06 00 00                                     DD	L$966
08C4    72 06 00 00                                     DD	L$967
08C8    74 06 00 00                                     DD	L$968
08CC    76 06 00 00                                     DD	L$969
08D0    78 06 00 00                                     DD	L$970
08D4    7A 06 00 00                                     DD	L$971
08D8    7C 06 00 00                                     DD	L$972
08DC    7E 06 00 00                                     DD	L$973
08E0    80 06 00 00                                     DD	L$974
08E4    82 06 00 00                                     DD	L$975
08E8    84 06 00 00                                     DD	L$976
08EC    86 06 00 00                                     DD	L$977
08F0    88 06 00 00                                     DD	L$978
08F4    8A 06 00 00                                     DD	L$979
08F8    8C 06 00 00                                     DD	L$980
08FC    8E 06 00 00                                     DD	L$981
0900    90 06 00 00                                     DD	L$982
0904    92 06 00 00                                     DD	L$983
0908    94 06 00 00                                     DD	L$984
090C    96 06 00 00                                     DD	L$985
0910    98 06 00 00                                     DD	L$986
0914    9A 06 00 00                                     DD	L$987
0918    9C 06 00 00                                     DD	L$988
091C    9E 06 00 00                                     DD	L$989
0920    A0 06 00 00                                     DD	L$990
0924    A2 06 00 00                                     DD	L$991
0928    A4 06 00 00                                     DD	L$992
092C    A6 06 00 00                                     DD	L$993
0930    A8 06 00 00                                     DD	L$994
0934    AA 06 00 00                                     DD	L$995
0938    AC 06 00 00                                     DD	L$996
093C    AE 06 00 00                                     DD	L$997
0940    B0 06 00 00                                     DD	L$998
0944    B2 06 00 00                                     DD	L$999
0948                          char const far * far ampersandEscapeSequences[]:
0948    B4 06 00 00                                     DD	L$1000
094C    B9 06 00 00                                     DD	L$1001
0950    BB 06 00 00                                     DD	L$1002
0954    BF 06 00 00                                     DD	L$1003
0958    C1 06 00 00                                     DD	L$1004
095C    C4 06 00 00                                     DD	L$1005
0960    C6 06 00 00                                     DD	L$1006
0964    C9 06 00 00                                     DD	L$1007
0968    CB 06 00 00                                     DD	L$1008
096C    D0 06 00 00                                     DD	L$1009
0970    D2 06 00 00                                     DD	L$1010
0974    D8 06 00 00                                     DD	L$1011
0978    DB 06 00 00                                     DD	L$1012
097C    E1 06 00 00                                     DD	L$1013
0980    E4 06 00 00                                     DD	L$1014
0984    E9 06 00 00                                     DD	L$1015
0988    EB 06 00 00                                     DD	L$1016
098C    F1 06 00 00                                     DD	L$1017
0990    F3 06 00 00                                     DD	L$1018
0994    F8 06 00 00                                     DD	L$1019
0998    FA 06 00 00                                     DD	L$1020
099C    00 07 00 00                                     DD	L$1021
09A0    02 07 00 00                                     DD	L$1022
09A4    09 07 00 00                                     DD	L$1023
09A8    0B 07 00 00                                     DD	L$1024
09AC    0F 07 00 00                                     DD	L$1025
09B0    11 07 00 00                                     DD	L$1026
09B4    18 07 00 00                                     DD	L$1027
09B8    1A 07 00 00                                     DD	L$1028
09BC    1F 07 00 00                                     DD	L$1029
09C0    21 07 00 00                                     DD	L$1030
09C4    25 07 00 00                                     DD	L$1031
09C8    27 07 00 00                                     DD	L$1032
09CC    2C 07 00 00                                     DD	L$1033
09D0    2E 07 00 00                                     DD	L$1034
09D4    33 07 00 00                                     DD	L$1035
09D8    35 07 00 00                                     DD	L$1036
09DC    3B 07 00 00                                     DD	L$1037
09E0    3D 07 00 00                                     DD	L$1038
09E4    41 07 00 00                                     DD	L$1039
09E8    43 07 00 00                                     DD	L$1040
09EC    47 07 00 00                                     DD	L$1041
09F0    49 07 00 00                                     DD	L$1042
09F4    4D 07 00 00                                     DD	L$1043
09F8    4F 07 00 00                                     DD	L$1044
09FC    54 07 00 00                                     DD	L$1045
0A00    56 07 00 00                                     DD	L$1046
0A04    5A 07 00 00                                     DD	L$1047
0A08    5C 07 00 00                                     DD	L$1048
0A0C    63 07 00 00                                     DD	L$1049
0A10    65 07 00 00                                     DD	L$1050
0A14    6A 07 00 00                                     DD	L$1051
0A18    6C 07 00 00                                     DD	L$1052
0A1C    71 07 00 00                                     DD	L$1053
0A20    73 07 00 00                                     DD	L$1054
0A24    79 07 00 00                                     DD	L$1055
0A28    7B 07 00 00                                     DD	L$1056
0A2C    81 07 00 00                                     DD	L$1057
0A30    83 07 00 00                                     DD	L$1058
0A34    88 07 00 00                                     DD	L$1059
0A38    8A 07 00 00                                     DD	L$1060
0A3C    91 07 00 00                                     DD	L$1061
0A40    93 07 00 00                                     DD	L$1062
0A44    99 07 00 00                                     DD	L$1063
0A48    9B 07 00 00                                     DD	L$1064
0A4C    A0 07 00 00                                     DD	L$1065
0A50    A2 07 00 00                                     DD	L$1066
0A54    A7 07 00 00                                     DD	L$1067
0A58    A9 07 00 00                                     DD	L$1068
0A5C    AF 07 00 00                                     DD	L$1069
0A60    B1 07 00 00                                     DD	L$1070
0A64    B8 07 00 00                                     DD	L$1071
0A68    BA 07 00 00                                     DD	L$1072
0A6C    C1 07 00 00                                     DD	L$1073
0A70    C3 07 00 00                                     DD	L$1074
0A74    CA 07 00 00                                     DD	L$1075
0A78    CC 07 00 00                                     DD	L$1076
0A7C    D3 07 00 00                                     DD	L$1077
0A80    D5 07 00 00                                     DD	L$1078
0A84    DC 07 00 00                                     DD	L$1079
0A88    DE 07 00 00                                     DD	L$1080
0A8C    E5 07 00 00                                     DD	L$1081
0A90    E7 07 00 00                                     DD	L$1082
0A94    ED 07 00 00                                     DD	L$1083
0A98    EF 07 00 00                                     DD	L$1084
0A9C    F6 07 00 00                                     DD	L$1085
0AA0    F8 07 00 00                                     DD	L$1086
0AA4    FD 07 00 00                                     DD	L$1087
0AA8    FF 07 00 00                                     DD	L$1088
0AAC    05 08 00 00                                     DD	L$1089
0AB0    07 08 00 00                                     DD	L$1090
0AB4    0D 08 00 00                                     DD	L$1091
0AB8    0F 08 00 00                                     DD	L$1092
0ABC    16 08 00 00                                     DD	L$1093
0AC0    18 08 00 00                                     DD	L$1094
0AC4    1F 08 00 00                                     DD	L$1095
0AC8    21 08 00 00                                     DD	L$1096
0ACC    28 08 00 00                                     DD	L$1097
0AD0    2A 08 00 00                                     DD	L$1098
0AD4    30 08 00 00                                     DD	L$1099
0AD8    32 08 00 00                                     DD	L$1100
0ADC    37 08 00 00                                     DD	L$1101
0AE0    39 08 00 00                                     DD	L$1102
0AE4    40 08 00 00                                     DD	L$1103
0AE8    42 08 00 00                                     DD	L$1104
0AEC    49 08 00 00                                     DD	L$1105
0AF0    4B 08 00 00                                     DD	L$1106
0AF4    51 08 00 00                                     DD	L$1107
0AF8    53 08 00 00                                     DD	L$1108
0AFC    58 08 00 00                                     DD	L$1109
0B00    5A 08 00 00                                     DD	L$1110
0B04    5E 08 00 00                                     DD	L$1111
0B08    60 08 00 00                                     DD	L$1112
0B0C    67 08 00 00                                     DD	L$1113
0B10    69 08 00 00                                     DD	L$1114
0B14    70 08 00 00                                     DD	L$1115
0B18    72 08 00 00                                     DD	L$1116
0B1C    79 08 00 00                                     DD	L$1117
0B20    7B 08 00 00                                     DD	L$1118
0B24    81 08 00 00                                     DD	L$1119
0B28    83 08 00 00                                     DD	L$1120
0B2C    8A 08 00 00                                     DD	L$1121
0B30    8C 08 00 00                                     DD	L$1122
0B34    91 08 00 00                                     DD	L$1123
0B38    93 08 00 00                                     DD	L$1124
0B3C    99 08 00 00                                     DD	L$1125
0B40    9B 08 00 00                                     DD	L$1126
0B44    A2 08 00 00                                     DD	L$1127
0B48    A4 08 00 00                                     DD	L$1128
0B4C    AB 08 00 00                                     DD	L$1129
0B50    AD 08 00 00                                     DD	L$1130
0B54    B4 08 00 00                                     DD	L$1131
0B58    B6 08 00 00                                     DD	L$1132
0B5C    BC 08 00 00                                     DD	L$1133
0B60    BE 08 00 00                                     DD	L$1134
0B64    C3 08 00 00                                     DD	L$1135
0B68    C5 08 00 00                                     DD	L$1136
0B6C    CC 08 00 00                                     DD	L$1137
0B70    CE 08 00 00                                     DD	L$1138
0B74    D4 08 00 00                                     DD	L$1139
0B78    D6 08 00 00                                     DD	L$1140
0B7C    DC 08 00 00                                     DD	L$1141
0B80    DE 08 00 00                                     DD	L$1142
0B84    E5 08 00 00                                     DD	L$1143
0B88    E7 08 00 00                                     DD	L$1144
0B8C    EE 08 00 00                                     DD	L$1145
0B90    F0 08 00 00                                     DD	L$1146
0B94    F6 08 00 00                                     DD	L$1147
0B98    F8 08 00 00                                     DD	L$1148
0B9C    FF 08 00 00                                     DD	L$1149
0BA0    01 09 00 00                                     DD	L$1150
0BA4    06 09 00 00                                     DD	L$1151
0BA8    08 09 00 00                                     DD	L$1152
0BAC    0E 09 00 00                                     DD	L$1153
0BB0    10 09 00 00                                     DD	L$1154
0BB4    16 09 00 00                                     DD	L$1155
0BB8    18 09 00 00                                     DD	L$1156
0BBC    1F 09 00 00                                     DD	L$1157
0BC0    21 09 00 00                                     DD	L$1158
0BC4    28 09 00 00                                     DD	L$1159
0BC8    2A 09 00 00                                     DD	L$1160
0BCC    31 09 00 00                                     DD	L$1161
0BD0    33 09 00 00                                     DD	L$1162
0BD4    39 09 00 00                                     DD	L$1163
0BD8    3B 09 00 00                                     DD	L$1164
0BDC    40 09 00 00                                     DD	L$1165
0BE0    42 09 00 00                                     DD	L$1166
0BE4    49 09 00 00                                     DD	L$1167
0BE8    4B 09 00 00                                     DD	L$1168
0BEC    52 09 00 00                                     DD	L$1169
0BF0    54 09 00 00                                     DD	L$1170
0BF4    5A 09 00 00                                     DD	L$1171
0BF8    5C 09 00 00                                     DD	L$1172
0BFC    61 09 00 00                                     DD	L$1173
0C00    63 09 00 00                                     DD	L$1174
0C04    67 09 00 00                                     DD	L$1175
0C08    69 09 00 00                                     DD	L$1176
0C0C    70 09 00 00                                     DD	L$1177
0C10    72 09 00 00                                     DD	L$1178
0C14    79 09 00 00                                     DD	L$1179
0C18    7B 09 00 00                                     DD	L$1180
0C1C    82 09 00 00                                     DD	L$1181
0C20    84 09 00 00                                     DD	L$1182
0C24    8A 09 00 00                                     DD	L$1183
0C28    8C 09 00 00                                     DD	L$1184
0C2C    93 09 00 00                                     DD	L$1185
0C30    95 09 00 00                                     DD	L$1186
0C34    9A 09 00 00                                     DD	L$1187
0C38    9C 09 00 00                                     DD	L$1188
0C3C    A3 09 00 00                                     DD	L$1189
0C40    A5 09 00 00                                     DD	L$1190
0C44    AC 09 00 00                                     DD	L$1191
0C48    AE 09 00 00                                     DD	L$1192
0C4C    B5 09 00 00                                     DD	L$1193
0C50    B7 09 00 00                                     DD	L$1194
0C54    BE 09 00 00                                     DD	L$1195
0C58    C0 09 00 00                                     DD	L$1196
0C5C    C6 09 00 00                                     DD	L$1197
0C60    C8 09 00 00                                     DD	L$1198
0C64    CD 09 00 00                                     DD	L$1199
0C68    CF 09 00 00                                     DD	L$1200
0C6C    D6 09 00 00                                     DD	L$1201
0C70    D8 09 00 00                                     DD	L$1202
0C74    DE 09 00 00                                     DD	L$1203
0C78    E0 09 00 00                                     DD	L$1204
0C7C    E5 09 00 00                                     DD	L$1205
0C80                          NamedColour far namedColours[]:
0C80    E7 09 00 00                                     DD	L$1206
0C84    00 00                                           ..
0C86    ED 09 00 00                                     DD	L$1207
0C8A    FF 00                                           ..
0C8C    F3 09 00 00                                     DD	L$1208
0C90    92 00                                           ..
0C92    F8 09 00 00                                     DD	L$1209
0C96    92 00                                           ..
0C98    FD 09 00 00                                     DD	L$1210
0C9C    B6 00                                           ..
0C9E    04 0A 00 00                                     DD	L$1211
0CA2    E0 00                                           ..
0CA4    08 0A 00 00                                     DD	L$1212
0CA8    80 00                                           ..
0CAA    0F 0A 00 00                                     DD	L$1213
0CAE    FC 00                                           ..
0CB0    16 0A 00 00                                     DD	L$1214
0CB4    90 00                                           ..
0CB6    1C 0A 00 00                                     DD	L$1215
0CBA    1C 00                                           ..
0CBC    21 0A 00 00                                     DD	L$1216
0CC0    10 00                                           ..
0CC2    27 0A 00 00                                     DD	L$1217
0CC6    1F 00                                           ..
0CC8    2C 0A 00 00                                     DD	L$1218
0CCC    12 00                                           ..
0CCE    31 0A 00 00                                     DD	L$1219
0CD2    03 00                                           ..
0CD4    36 0A 00 00                                     DD	L$1220
0CD8    02 00                                           ..
0CDA    3B 0A 00 00                                     DD	L$1221
0CDE    E3 00                                           ..
0CE0    43 0A 00 00                                     DD	L$1222
0CE4    82 00                                           ..
0CE6    4A 0A 00 00                                     DD	L$1223
0CEA    F4 00                                           ..

Segment: _BSS PARA USE16 00000408 bytes
0000                          char far char const far * far GetSingleByteString( char unsigned )::.0::buffer[]:
0008                          char far AttributeParser::attributeStringBuffer[]:

BSS Size: 1032 bytes

Segment: Parser_DATA1 PARA USE16 00000000 bytes

Segment: Parser_DATA2 BYTE USE16 00000A51 bytes
0000                          L$358:
0000    64 74 00                                        dt.
0003                          L$359:
0003    64 64 00                                        dd.
0006                          L$360:
0006    64 6C 00                                        dl.
0009                          L$361:
0009    64 74 00                                        dt.
000C                          L$362:
000C    64 64 00                                        dd.
000F                          L$363:
000F    6C 69 00                                        li.
0012                          L$364:
0012    75 6C 00                                        ul.
0015                          L$365:
0015    6F 6C 00                                        ol.
0018                          L$366:
0018    6C 69 00                                        li.
001B                          L$367:
001B    70 00                                           p.
001D                          L$368:
001D    64 69 76 00                                     div.
0021                          L$369:
0021    63 65 6E 74 65 72 00                            center.
0028                          L$370:
0028    62 6C 6F 63 6B 71 75 6F 74 65 00                blockquote.
0033                          L$371:
0033    70 72 65 00                                     pre.
0037                          L$372:
0037    74 61 62 6C 65 00                               table.
003D                          L$373:
003D    75 6C 00                                        ul.
0040                          L$374:
0040    6F 6C 00                                        ol.
0043                          L$375:
0043    64 6C 00                                        dl.
0046                          L$376:
0046    68 31 00                                        h1.
0049                          L$377:
0049    68 32 00                                        h2.
004C                          L$378:
004C    68 33 00                                        h3.
004F                          L$379:
004F    68 34 00                                        h4.
0052                          L$380:
0052    68 35 00                                        h5.
0055                          L$381:
0055    68 36 00                                        h6.
0058                          L$382:
0058    68 72 00                                        hr.
005B                          L$383:
005B    66 6F 72 6D 00                                  form.
0060                          L$384:
0060    70 00                                           p.
0062                          L$385:
0062    62 6F 64 79 00                                  body.
0067                          L$386:
0067    68 74 6D 6C 00                                  html.
006C                          L$387:
006C    74 64 00                                        td.
006F                          L$388:
006F    74 68 00                                        th.
0072                          L$389:
0072    45 72 72 6F 72 20 70 6F 70 70 69 6E 67 20 63 6F Error popping co
0082    6E 74 65 78 74 20 69 6E 20 48 54 4D 4C 20 70 61 ntext in HTML pa
0092    72 73 65 72 00 42 4F 4F 54 20 70 61 72 73 65 72 rser.BOOT parser
00A2    20 66 69 6E 69 73 68 20 62 65 67 69 6E 20 73 74  finish begin st
00B2    61 74 65 3D 25 64 20 74 65 78 74 3D 25 75 00 42 ate=%d text=%u.B
00C2    4F 4F 54 20 70 61 72 73 65 72 20 66 69 6E 69 73 OOT parser finis
00D2    68 20 66 6C 75 73 68 65 64 00 42 4F 4F 54 20 70 h flushed.BOOT p
00E2    61 72 73 65 72 20 66 69 6E 69 73 68 20 6D 61 72 arser finish mar
00F2    6B 20 6C 61 79 6F 75 74 20 62 65 67 69 6E 00 42 k layout begin.B
0102    4F 4F 54 20 70 61 72 73 65 72 20 66 69 6E 69 73 OOT parser finis
0112    68 20 73 74 6F 70 20 6C 6F 61 64 20 62 65 67 69 h stop load begi
0122    6E 00 42 4F 4F 54 20 70 61 72 73 65 72 20 66 69 n.BOOT parser fi
0132    6E 69 73 68 20 64 6F 6E 65 00                   nish done.
013C                          L$390:
013C    73 63 72 69 70 74 00                            script.
0143                          L$391:
0143    61 6C 69 67 6E 00                               align.
0149                          L$392:
0149    63 65 6E 74 65 72 00                            center.
0150                          L$393:
0150    6C 65 66 74 00                                  left.
0155                          L$394:
0155    72 69 67 68 74 00                               right.
015B                          L$395:
015B    6E 61 6D 65 00                                  name.
0160                          L$396:
0160    75 74 66 2D 38 00                               utf-8.
0166                          L$397:
0166    75 74 66 38 00                                  utf8.
016B                          L$398:
016B    49 53 4F 2D 38 38 35 39 2D 31 00                ISO-8859-1.
0176                          L$399:
0176    57 69 6E 64 6F 77 73 2D 31 32 35 32 00          Windows-1252.
0183                          L$400:
0183    49 53 4F 2D 38 38 35 39 2D 32 00                ISO-8859-2.
018E                          L$401:
018E    57 69 6E 64 6F 77 73 2D 31 32 35 30 00          Windows-1250.
019B                          L$402:
019B    57 69 6E 64 6F 77 73 2D 31 32 35 31 00          Windows-1251.
01A8                          L$403:
01A8    43 50 31 32 35 31 00                            CP1251.
01AF                          L$404:
01AF    43 50 2D 31 32 35 31 00                         CP-1251.
01B7                          L$405:
01B7    43 50 38 36 36 00                               CP866.
01BD                          L$406:
01BD    43 50 2D 38 36 36 00                            CP-866.
01C4                          L$407:
01C4    49 42 4D 38 36 36 00                            IBM866.
01CB                          L$408:
01CB    38 36 36 00                                     866.
01CF                          L$409:
01CF    41 00                                           A.
01D1                          L$410:
01D1    42 00                                           B.
01D3                          L$411:
01D3    56 00                                           V.
01D5                          L$412:
01D5    47 00                                           G.
01D7                          L$413:
01D7    44 00                                           D.
01D9                          L$414:
01D9    45 00                                           E.
01DB                          L$415:
01DB    5A 68 00                                        Zh.
01DE                          L$416:
01DE    5A 00                                           Z.
01E0                          L$417:
01E0    49 00                                           I.
01E2                          L$418:
01E2    59 00                                           Y.
01E4                          L$419:
01E4    4B 00                                           K.
01E6                          L$420:
01E6    4C 00                                           L.
01E8                          L$421:
01E8    4D 00                                           M.
01EA                          L$422:
01EA    4E 00                                           N.
01EC                          L$423:
01EC    4F 00                                           O.
01EE                          L$424:
01EE    50 00                                           P.
01F0                          L$425:
01F0    52 00                                           R.
01F2                          L$426:
01F2    53 00                                           S.
01F4                          L$427:
01F4    54 00                                           T.
01F6                          L$428:
01F6    55 00                                           U.
01F8                          L$429:
01F8    46 00                                           F.
01FA                          L$430:
01FA    4B 68 00                                        Kh.
01FD                          L$431:
01FD    54 73 00                                        Ts.
0200                          L$432:
0200    43 68 00                                        Ch.
0203                          L$433:
0203    53 68 00                                        Sh.
0206                          L$434:
0206    53 63 68 00                                     Sch.
020A                          L$435:
020A    00                                              .
020B                          L$436:
020B    59 00                                           Y.
020D                          L$437:
020D    00                                              .
020E                          L$438:
020E    45 00                                           E.
0210                          L$439:
0210    59 75 00                                        Yu.
0213                          L$440:
0213    59 61 00                                        Ya.
0216                          L$441:
0216    61 00                                           a.
0218                          L$442:
0218    62 00                                           b.
021A                          L$443:
021A    76 00                                           v.
021C                          L$444:
021C    67 00                                           g.
021E                          L$445:
021E    64 00                                           d.
0220                          L$446:
0220    65 00                                           e.
0222                          L$447:
0222    7A 68 00                                        zh.
0225                          L$448:
0225    7A 00                                           z.
0227                          L$449:
0227    69 00                                           i.
0229                          L$450:
0229    79 00                                           y.
022B                          L$451:
022B    6B 00                                           k.
022D                          L$452:
022D    6C 00                                           l.
022F                          L$453:
022F    6D 00                                           m.
0231                          L$454:
0231    6E 00                                           n.
0233                          L$455:
0233    6F 00                                           o.
0235                          L$456:
0235    70 00                                           p.
0237                          L$457:
0237    72 00                                           r.
0239                          L$458:
0239    73 00                                           s.
023B                          L$459:
023B    74 00                                           t.
023D                          L$460:
023D    75 00                                           u.
023F                          L$461:
023F    66 00                                           f.
0241                          L$462:
0241    6B 68 00                                        kh.
0244                          L$463:
0244    74 73 00                                        ts.
0247                          L$464:
0247    63 68 00                                        ch.
024A                          L$465:
024A    73 68 00                                        sh.
024D                          L$466:
024D    73 63 68 00                                     sch.
0251                          L$467:
0251    00                                              .
0252                          L$468:
0252    79 00                                           y.
0254                          L$469:
0254    00                                              .
0255                          L$470:
0255    65 00                                           e.
0257                          L$471:
0257    79 75 00                                        yu.
025A                          L$472:
025A    79 61 00                                        ya.
025D                          L$473:
025D    59 6F 00                                        Yo.
0260                          L$474:
0260    79 6F 00                                        yo.
0263                          L$475:
0263    59 6F 00                                        Yo.
0266                          L$476:
0266    79 6F 00                                        yo.
0269                          L$477:
0269    3F 00                                           ?.
026B                          L$478:
026B    3F 00                                           ?.
026D                          L$479:
026D    3F 00                                           ?.
026F                          L$480:
026F    4F 75 74 20 6F 66 20 6D 65 6D 6F 72 79 20 6C 6F Out of memory lo
027F    61 64 69 6E 67 20 70 61 67 65 00                ading page.
028A                          L$481:
028A    2F 73 63 72 69 70 74 00                         /script.
0292                          L$482:
0292    63 68 61 72 73 65 74 00                         charset.
029A                          L$483:
029A    74 65 78 74 2F 70 6C 61 69 6E 00                text/plain.
02A5                          L$484:
02A5    69 6D 61 67 65 2F 67 69 66 00                   image/gif.
02AF                          L$485:
02AF    69 6D 61 67 65 2F 70 6E 67 00                   image/png.
02B9                          L$486:
02B9    69 6D 61 67 65 2F 6A 70 65 67 00                image/jpeg.
02C4                          L$487:
02C4    74 65 78 74 2F 68 74 6D 6C 00                   text/html.
02CE                          L$488:
02CE    00                                              .
02CF                          L$489:
02CF    00                                              .
02D0                          L$490:
02D0    00                                              .
02D1                          L$491:
02D1    00                                              .
02D2                          L$492:
02D2    00                                              .
02D3                          L$493:
02D3    0A 00                                           ..
02D5                          L$494:
02D5    00                                              .
02D6                          L$495:
02D6    00                                              .
02D7                          L$496:
02D7    00                                              .
02D8                          L$497:
02D8    00                                              .
02D9                          L$498:
02D9    00                                              .
02DA                          L$499:
02DA    00                                              .
02DB                          L$500:
02DB    00                                              .
02DC                          L$501:
02DC    00                                              .
02DD                          L$502:
02DD    00                                              .
02DE                          L$503:
02DE    00                                              .
02DF                          L$504:
02DF    00                                              .
02E0                          L$505:
02E0    00                                              .
02E1                          L$506:
02E1    00                                              .
02E2                          L$507:
02E2    00                                              .
02E3                          L$508:
02E3    00                                              .
02E4                          L$509:
02E4    00                                              .
02E5                          L$510:
02E5    00                                              .
02E6                          L$511:
02E6    00                                              .
02E7                          L$512:
02E7    00                                              .
02E8                          L$513:
02E8    00                                              .
02E9                          L$514:
02E9    00                                              .
02EA                          L$515:
02EA    00                                              .
02EB                          L$516:
02EB    00                                              .
02EC                          L$517:
02EC    00                                              .
02ED                          L$518:
02ED    00                                              .
02EE                          L$519:
02EE    00                                              .
02EF                          L$520:
02EF    A0 00                                           ..
02F1                          L$521:
02F1    A1 00                                           ..
02F3                          L$522:
02F3    A2 00                                           ..
02F5                          L$523:
02F5    A3 00                                           ..
02F7                          L$524:
02F7    A4 00                                           ..
02F9                          L$525:
02F9    A5 00                                           ..
02FB                          L$526:
02FB    A6 00                                           ..
02FD                          L$527:
02FD    A7 00                                           ..
02FF                          L$528:
02FF    A8 00                                           ..
0301                          L$529:
0301    A9 00                                           ..
0303                          L$530:
0303    AA 00                                           ..
0305                          L$531:
0305    AB 00                                           ..
0307                          L$532:
0307    AC 00                                           ..
0309                          L$533:
0309    AD 00                                           ..
030B                          L$534:
030B    AE 00                                           ..
030D                          L$535:
030D    AF 00                                           ..
030F                          L$536:
030F    B0 00                                           ..
0311                          L$537:
0311    B1 00                                           ..
0313                          L$538:
0313    B2 00                                           ..
0315                          L$539:
0315    B3 00                                           ..
0317                          L$540:
0317    B4 00                                           ..
0319                          L$541:
0319    B5 00                                           ..
031B                          L$542:
031B    B6 00                                           ..
031D                          L$543:
031D    B7 00                                           ..
031F                          L$544:
031F    B8 00                                           ..
0321                          L$545:
0321    B9 00                                           ..
0323                          L$546:
0323    BA 00                                           ..
0325                          L$547:
0325    BB 00                                           ..
0327                          L$548:
0327    BC 00                                           ..
0329                          L$549:
0329    BD 00                                           ..
032B                          L$550:
032B    BE 00                                           ..
032D                          L$551:
032D    BF 00                                           ..
032F                          L$552:
032F    C0 00                                           ..
0331                          L$553:
0331    C1 00                                           ..
0333                          L$554:
0333    C2 00                                           ..
0335                          L$555:
0335    C3 00                                           ..
0337                          L$556:
0337    C4 00                                           ..
0339                          L$557:
0339    C5 00                                           ..
033B                          L$558:
033B    C6 00                                           ..
033D                          L$559:
033D    C7 00                                           ..
033F                          L$560:
033F    C8 00                                           ..
0341                          L$561:
0341    C9 00                                           ..
0343                          L$562:
0343    CA 00                                           ..
0345                          L$563:
0345    CB 00                                           ..
0347                          L$564:
0347    CC 00                                           ..
0349                          L$565:
0349    CD 00                                           ..
034B                          L$566:
034B    CE 00                                           ..
034D                          L$567:
034D    CF 00                                           ..
034F                          L$568:
034F    D0 00                                           ..
0351                          L$569:
0351    D1 00                                           ..
0353                          L$570:
0353    D2 00                                           ..
0355                          L$571:
0355    D3 00                                           ..
0357                          L$572:
0357    D4 00                                           ..
0359                          L$573:
0359    D5 00                                           ..
035B                          L$574:
035B    D6 00                                           ..
035D                          L$575:
035D    D7 00                                           ..
035F                          L$576:
035F    D8 00                                           ..
0361                          L$577:
0361    D9 00                                           ..
0363                          L$578:
0363    DA 00                                           ..
0365                          L$579:
0365    DB 00                                           ..
0367                          L$580:
0367    DC 00                                           ..
0369                          L$581:
0369    DD 00                                           ..
036B                          L$582:
036B    DE 00                                           ..
036D                          L$583:
036D    DF 00                                           ..
036F                          L$584:
036F    E0 00                                           ..
0371                          L$585:
0371    E1 00                                           ..
0373                          L$586:
0373    E2 00                                           ..
0375                          L$587:
0375    E3 00                                           ..
0377                          L$588:
0377    E4 00                                           ..
0379                          L$589:
0379    E5 00                                           ..
037B                          L$590:
037B    E6 00                                           ..
037D                          L$591:
037D    E7 00                                           ..
037F                          L$592:
037F    E8 00                                           ..
0381                          L$593:
0381    E9 00                                           ..
0383                          L$594:
0383    EA 00                                           ..
0385                          L$595:
0385    EB 00                                           ..
0387                          L$596:
0387    EC 00                                           ..
0389                          L$597:
0389    ED 00                                           ..
038B                          L$598:
038B    EE 00                                           ..
038D                          L$599:
038D    EF 00                                           ..
038F                          L$600:
038F    F0 00                                           ..
0391                          L$601:
0391    F1 00                                           ..
0393                          L$602:
0393    F2 00                                           ..
0395                          L$603:
0395    F3 00                                           ..
0397                          L$604:
0397    F4 00                                           ..
0399                          L$605:
0399    F5 00                                           ..
039B                          L$606:
039B    F6 00                                           ..
039D                          L$607:
039D    F7 00                                           ..
039F                          L$608:
039F    F8 00                                           ..
03A1                          L$609:
03A1    F9 00                                           ..
03A3                          L$610:
03A3    FA 00                                           ..
03A5                          L$611:
03A5    FB 00                                           ..
03A7                          L$612:
03A7    FC 00                                           ..
03A9                          L$613:
03A9    FD 00                                           ..
03AB                          L$614:
03AB    FE 00                                           ..
03AD                          L$615:
03AD    FF 00                                           ..
03AF                          L$616:
03AF    41 00                                           A.
03B1                          L$617:
03B1    61 00                                           a.
03B3                          L$618:
03B3    41 00                                           A.
03B5                          L$619:
03B5    61 00                                           a.
03B7                          L$620:
03B7    41 00                                           A.
03B9                          L$621:
03B9    61 00                                           a.
03BB                          L$622:
03BB    43 00                                           C.
03BD                          L$623:
03BD    63 00                                           c.
03BF                          L$624:
03BF    43 00                                           C.
03C1                          L$625:
03C1    63 00                                           c.
03C3                          L$626:
03C3    43 00                                           C.
03C5                          L$627:
03C5    63 00                                           c.
03C7                          L$628:
03C7    43 00                                           C.
03C9                          L$629:
03C9    63 00                                           c.
03CB                          L$630:
03CB    44 00                                           D.
03CD                          L$631:
03CD    64 00                                           d.
03CF                          L$632:
03CF    44 00                                           D.
03D1                          L$633:
03D1    64 00                                           d.
03D3                          L$634:
03D3    45 00                                           E.
03D5                          L$635:
03D5    65 00                                           e.
03D7                          L$636:
03D7    45 00                                           E.
03D9                          L$637:
03D9    65 00                                           e.
03DB                          L$638:
03DB    45 00                                           E.
03DD                          L$639:
03DD    65 00                                           e.
03DF                          L$640:
03DF    45 00                                           E.
03E1                          L$641:
03E1    65 00                                           e.
03E3                          L$642:
03E3    45 00                                           E.
03E5                          L$643:
03E5    65 00                                           e.
03E7                          L$644:
03E7    47 00                                           G.
03E9                          L$645:
03E9    67 00                                           g.
03EB                          L$646:
03EB    47 00                                           G.
03ED                          L$647:
03ED    67 00                                           g.
03EF                          L$648:
03EF    47 00                                           G.
03F1                          L$649:
03F1    67 00                                           g.
03F3                          L$650:
03F3    47 00                                           G.
03F5                          L$651:
03F5    67 00                                           g.
03F7                          L$652:
03F7    48 00                                           H.
03F9                          L$653:
03F9    68 00                                           h.
03FB                          L$654:
03FB    48 00                                           H.
03FD                          L$655:
03FD    68 00                                           h.
03FF                          L$656:
03FF    49 00                                           I.
0401                          L$657:
0401    69 00                                           i.
0403                          L$658:
0403    49 00                                           I.
0405                          L$659:
0405    69 00                                           i.
0407                          L$660:
0407    49 00                                           I.
0409                          L$661:
0409    69 00                                           i.
040B                          L$662:
040B    49 00                                           I.
040D                          L$663:
040D    69 00                                           i.
040F                          L$664:
040F    49 00                                           I.
0411                          L$665:
0411    69 00                                           i.
0413                          L$666:
0413    49 4A 00                                        IJ.
0416                          L$667:
0416    69 6A 00                                        ij.
0419                          L$668:
0419    4A 00                                           J.
041B                          L$669:
041B    6A 00                                           j.
041D                          L$670:
041D    4B 00                                           K.
041F                          L$671:
041F    6B 00                                           k.
0421                          L$672:
0421    6B 00                                           k.
0423                          L$673:
0423    4C 00                                           L.
0425                          L$674:
0425    6C 00                                           l.
0427                          L$675:
0427    4C 00                                           L.
0429                          L$676:
0429    6C 00                                           l.
042B                          L$677:
042B    4C 00                                           L.
042D                          L$678:
042D    6C 00                                           l.
042F                          L$679:
042F    4C 00                                           L.
0431                          L$680:
0431    6C 00                                           l.
0433                          L$681:
0433    4C 00                                           L.
0435                          L$682:
0435    6C 00                                           l.
0437                          L$683:
0437    4E 00                                           N.
0439                          L$684:
0439    6E 00                                           n.
043B                          L$685:
043B    4E 00                                           N.
043D                          L$686:
043D    6E 00                                           n.
043F                          L$687:
043F    4E 00                                           N.
0441                          L$688:
0441    6E 00                                           n.
0443                          L$689:
0443    27 6E 00                                        'n.
0446                          L$690:
0446    4E 00                                           N.
0448                          L$691:
0448    6E 00                                           n.
044A                          L$692:
044A    4F 00                                           O.
044C                          L$693:
044C    6F 00                                           o.
044E                          L$694:
044E    4F 00                                           O.
0450                          L$695:
0450    6F 00                                           o.
0452                          L$696:
0452    4F 00                                           O.
0454                          L$697:
0454    6F 00                                           o.
0456                          L$698:
0456    4F 45 00                                        OE.
0459                          L$699:
0459    6F 65 00                                        oe.
045C                          L$700:
045C    52 00                                           R.
045E                          L$701:
045E    72 00                                           r.
0460                          L$702:
0460    52 00                                           R.
0462                          L$703:
0462    72 00                                           r.
0464                          L$704:
0464    52 00                                           R.
0466                          L$705:
0466    72 00                                           r.
0468                          L$706:
0468    53 00                                           S.
046A                          L$707:
046A    73 00                                           s.
046C                          L$708:
046C    53 00                                           S.
046E                          L$709:
046E    73 00                                           s.
0470                          L$710:
0470    53 00                                           S.
0472                          L$711:
0472    73 00                                           s.
0474                          L$712:
0474    53 00                                           S.
0476                          L$713:
0476    73 00                                           s.
0478                          L$714:
0478    54 00                                           T.
047A                          L$715:
047A    74 00                                           t.
047C                          L$716:
047C    54 00                                           T.
047E                          L$717:
047E    74 00                                           t.
0480                          L$718:
0480    54 00                                           T.
0482                          L$719:
0482    74 00                                           t.
0484                          L$720:
0484    55 00                                           U.
0486                          L$721:
0486    75 00                                           u.
0488                          L$722:
0488    55 00                                           U.
048A                          L$723:
048A    75 00                                           u.
048C                          L$724:
048C    55 00                                           U.
048E                          L$725:
048E    75 00                                           u.
0490                          L$726:
0490    55 00                                           U.
0492                          L$727:
0492    75 00                                           u.
0494                          L$728:
0494    55 00                                           U.
0496                          L$729:
0496    75 00                                           u.
0498                          L$730:
0498    55 00                                           U.
049A                          L$731:
049A    75 00                                           u.
049C                          L$732:
049C    57 00                                           W.
049E                          L$733:
049E    77 00                                           w.
04A0                          L$734:
04A0    59 00                                           Y.
04A2                          L$735:
04A2    79 00                                           y.
04A4                          L$736:
04A4    59 00                                           Y.
04A6                          L$737:
04A6    5A 00                                           Z.
04A8                          L$738:
04A8    7A 00                                           z.
04AA                          L$739:
04AA    5A 00                                           Z.
04AC                          L$740:
04AC    7A 00                                           z.
04AE                          L$741:
04AE    5A 00                                           Z.
04B0                          L$742:
04B0    7A 00                                           z.
04B2                          L$743:
04B2    73 00                                           s.
04B4                          L$744:
04B4    45 00                                           E.
04B6                          L$745:
04B6    00                                              .
04B7                          L$746:
04B7    2C 00                                           ,.
04B9                          L$747:
04B9    00                                              .
04BA                          L$748:
04BA    2C 2C 00                                        ,,.
04BD                          L$749:
04BD    2E 2E 2E 00                                     ....
04C1                          L$750:
04C1    2B 00                                           +.
04C3                          L$751:
04C3    2B 00                                           +.
04C5                          L$752:
04C5    00                                              .
04C6                          L$753:
04C6    25 00                                           %.
04C8                          L$754:
04C8    53 00                                           S.
04CA                          L$755:
04CA    3C 00                                           <.
04CC                          L$756:
04CC    53 00                                           S.
04CE                          L$757:
04CE    54 00                                           T.
04D0                          L$758:
04D0    5A 00                                           Z.
04D2                          L$759:
04D2    5A 00                                           Z.
04D4                          L$760:
04D4    00                                              .
04D5                          L$761:
04D5    27 00                                           '.
04D7                          L$762:
04D7    27 00                                           '.
04D9                          L$763:
04D9    22 00                                           ".
04DB                          L$764:
04DB    22 00                                           ".
04DD                          L$765:
04DD    95 00                                           ..
04DF                          L$766:
04DF    2D 00                                           -.
04E1                          L$767:
04E1    2D 00                                           -.
04E3                          L$768:
04E3    00                                              .
04E4                          L$769:
04E4    54 4D 00                                        TM.
04E7                          L$770:
04E7    73 00                                           s.
04E9                          L$771:
04E9    3E 00                                           >.
04EB                          L$772:
04EB    73 00                                           s.
04ED                          L$773:
04ED    74 00                                           t.
04EF                          L$774:
04EF    7A 00                                           z.
04F1                          L$775:
04F1    7A 00                                           z.
04F3                          L$776:
04F3    20 00                                            .
04F5                          L$777:
04F5    5E 00                                           ^.
04F7                          L$778:
04F7    5E 00                                           ^.
04F9                          L$779:
04F9    4C 00                                           L.
04FB                          L$780:
04FB    A4 00                                           ..
04FD                          L$781:
04FD    41 00                                           A.
04FF                          L$782:
04FF    A6 00                                           ..
0501                          L$783:
0501    A7 00                                           ..
0503                          L$784:
0503    A8 00                                           ..
0505                          L$785:
0505    A9 00                                           ..
0507                          L$786:
0507    53 00                                           S.
0509                          L$787:
0509    AB 00                                           ..
050B                          L$788:
050B    AC 00                                           ..
050D                          L$789:
050D    AD 00                                           ..
050F                          L$790:
050F    AE 00                                           ..
0511                          L$791:
0511    5A 00                                           Z.
0513                          L$792:
0513    B0 00                                           ..
0515                          L$793:
0515    B1 00                                           ..
0517                          L$794:
0517    2C 00                                           ,.
0519                          L$795:
0519    6C 00                                           l.
051B                          L$796:
051B    B4 00                                           ..
051D                          L$797:
051D    B5 00                                           ..
051F                          L$798:
051F    B6 00                                           ..
0521                          L$799:
0521    B7 00                                           ..
0523                          L$800:
0523    B8 00                                           ..
0525                          L$801:
0525    61 00                                           a.
0527                          L$802:
0527    73 00                                           s.
0529                          L$803:
0529    BB 00                                           ..
052B                          L$804:
052B    4C 00                                           L.
052D                          L$805:
052D    22 00                                           ".
052F                          L$806:
052F    6C 00                                           l.
0531                          L$807:
0531    7A 00                                           z.
0533                          L$808:
0533    52 00                                           R.
0535                          L$809:
0535    C1 00                                           ..
0537                          L$810:
0537    C2 00                                           ..
0539                          L$811:
0539    41 00                                           A.
053B                          L$812:
053B    C4 00                                           ..
053D                          L$813:
053D    4C 00                                           L.
053F                          L$814:
053F    43 00                                           C.
0541                          L$815:
0541    C7 00                                           ..
0543                          L$816:
0543    43 00                                           C.
0545                          L$817:
0545    C9 00                                           ..
0547                          L$818:
0547    45 00                                           E.
0549                          L$819:
0549    CB 00                                           ..
054B                          L$820:
054B    45 00                                           E.
054D                          L$821:
054D    CD 00                                           ..
054F                          L$822:
054F    CE 00                                           ..
0551                          L$823:
0551    44 00                                           D.
0553                          L$824:
0553    44 00                                           D.
0555                          L$825:
0555    4E 00                                           N.
0557                          L$826:
0557    4E 00                                           N.
0559                          L$827:
0559    D3 00                                           ..
055B                          L$828:
055B    D4 00                                           ..
055D                          L$829:
055D    4F 00                                           O.
055F                          L$830:
055F    D6 00                                           ..
0561                          L$831:
0561    D7 00                                           ..
0563                          L$832:
0563    52 00                                           R.
0565                          L$833:
0565    55 00                                           U.
0567                          L$834:
0567    DA 00                                           ..
0569                          L$835:
0569    55 00                                           U.
056B                          L$836:
056B    DC 00                                           ..
056D                          L$837:
056D    DD 00                                           ..
056F                          L$838:
056F    54 00                                           T.
0571                          L$839:
0571    DF 00                                           ..
0573                          L$840:
0573    72 00                                           r.
0575                          L$841:
0575    E1 00                                           ..
0577                          L$842:
0577    E2 00                                           ..
0579                          L$843:
0579    61 00                                           a.
057B                          L$844:
057B    E4 00                                           ..
057D                          L$845:
057D    6C 00                                           l.
057F                          L$846:
057F    63 00                                           c.
0581                          L$847:
0581    E7 00                                           ..
0583                          L$848:
0583    63 00                                           c.
0585                          L$849:
0585    E9 00                                           ..
0587                          L$850:
0587    65 00                                           e.
0589                          L$851:
0589    EB 00                                           ..
058B                          L$852:
058B    65 00                                           e.
058D                          L$853:
058D    ED 00                                           ..
058F                          L$854:
058F    EE 00                                           ..
0591                          L$855:
0591    64 00                                           d.
0593                          L$856:
0593    64 00                                           d.
0595                          L$857:
0595    6E 00                                           n.
0597                          L$858:
0597    6E 00                                           n.
0599                          L$859:
0599    F3 00                                           ..
059B                          L$860:
059B    F4 00                                           ..
059D                          L$861:
059D    6F 00                                           o.
059F                          L$862:
059F    F6 00                                           ..
05A1                          L$863:
05A1    F7 00                                           ..
05A3                          L$864:
05A3    72 00                                           r.
05A5                          L$865:
05A5    75 00                                           u.
05A7                          L$866:
05A7    FA 00                                           ..
05A9                          L$867:
05A9    75 00                                           u.
05AB                          L$868:
05AB    75 00                                           u.
05AD                          L$869:
05AD    FD 00                                           ..
05AF                          L$870:
05AF    74 00                                           t.
05B1                          L$871:
05B1    27 00                                           '.
05B3                          L$872:
05B3    45 00                                           E.
05B5                          L$873:
05B5    00                                              .
05B6                          L$874:
05B6    2C 00                                           ,.
05B8                          L$875:
05B8    66 00                                           f.
05BA                          L$876:
05BA    2C 2C 00                                        ,,.
05BD                          L$877:
05BD    2E 2E 2E 00                                     ....
05C1                          L$878:
05C1    2B 00                                           +.
05C3                          L$879:
05C3    2B 00                                           +.
05C5                          L$880:
05C5    5E 00                                           ^.
05C7                          L$881:
05C7    25 00                                           %.
05C9                          L$882:
05C9    53 00                                           S.
05CB                          L$883:
05CB    3C 00                                           <.
05CD                          L$884:
05CD    4F 45 00                                        OE.
05D0                          L$885:
05D0    00                                              .
05D1                          L$886:
05D1    5A 00                                           Z.
05D3                          L$887:
05D3    00                                              .
05D4                          L$888:
05D4    00                                              .
05D5                          L$889:
05D5    27 00                                           '.
05D7                          L$890:
05D7    27 00                                           '.
05D9                          L$891:
05D9    22 00                                           ".
05DB                          L$892:
05DB    22 00                                           ".
05DD                          L$893:
05DD    95 00                                           ..
05DF                          L$894:
05DF    2D 00                                           -.
05E1                          L$895:
05E1    2D 00                                           -.
05E3                          L$896:
05E3    7E 00                                           ~.
05E5                          L$897:
05E5    54 4D 00                                        TM.
05E8                          L$898:
05E8    73 00                                           s.
05EA                          L$899:
05EA    3E 00                                           >.
05EC                          L$900:
05EC    6F 65 00                                        oe.
05EF                          L$901:
05EF    00                                              .
05F0                          L$902:
05F0    7A 00                                           z.
05F2                          L$903:
05F2    59 00                                           Y.
05F4                          L$904:
05F4    A0 00                                           ..
05F6                          L$905:
05F6    A1 00                                           ..
05F8                          L$906:
05F8    A2 00                                           ..
05FA                          L$907:
05FA    A3 00                                           ..
05FC                          L$908:
05FC    A4 00                                           ..
05FE                          L$909:
05FE    A5 00                                           ..
0600                          L$910:
0600    A6 00                                           ..
0602                          L$911:
0602    A7 00                                           ..
0604                          L$912:
0604    A8 00                                           ..
0606                          L$913:
0606    A9 00                                           ..
0608                          L$914:
0608    AA 00                                           ..
060A                          L$915:
060A    AB 00                                           ..
060C                          L$916:
060C    AC 00                                           ..
060E                          L$917:
060E    AD 00                                           ..
0610                          L$918:
0610    AE 00                                           ..
0612                          L$919:
0612    AF 00                                           ..
0614                          L$920:
0614    B0 00                                           ..
0616                          L$921:
0616    B1 00                                           ..
0618                          L$922:
0618    B2 00                                           ..
061A                          L$923:
061A    B3 00                                           ..
061C                          L$924:
061C    B4 00                                           ..
061E                          L$925:
061E    B5 00                                           ..
0620                          L$926:
0620    B6 00                                           ..
0622                          L$927:
0622    B7 00                                           ..
0624                          L$928:
0624    B8 00                                           ..
0626                          L$929:
0626    B9 00                                           ..
0628                          L$930:
0628    BA 00                                           ..
062A                          L$931:
062A    BB 00                                           ..
062C                          L$932:
062C    BC 00                                           ..
062E                          L$933:
062E    BD 00                                           ..
0630                          L$934:
0630    BE 00                                           ..
0632                          L$935:
0632    BF 00                                           ..
0634                          L$936:
0634    C0 00                                           ..
0636                          L$937:
0636    C1 00                                           ..
0638                          L$938:
0638    C2 00                                           ..
063A                          L$939:
063A    C3 00                                           ..
063C                          L$940:
063C    C4 00                                           ..
063E                          L$941:
063E    C5 00                                           ..
0640                          L$942:
0640    C6 00                                           ..
0642                          L$943:
0642    C7 00                                           ..
0644                          L$944:
0644    C8 00                                           ..
0646                          L$945:
0646    C9 00                                           ..
0648                          L$946:
0648    CA 00                                           ..
064A                          L$947:
064A    CB 00                                           ..
064C                          L$948:
064C    CC 00                                           ..
064E                          L$949:
064E    CD 00                                           ..
0650                          L$950:
0650    CE 00                                           ..
0652                          L$951:
0652    CF 00                                           ..
0654                          L$952:
0654    D0 00                                           ..
0656                          L$953:
0656    D1 00                                           ..
0658                          L$954:
0658    D2 00                                           ..
065A                          L$955:
065A    D3 00                                           ..
065C                          L$956:
065C    D4 00                                           ..
065E                          L$957:
065E    D5 00                                           ..
0660                          L$958:
0660    D6 00                                           ..
0662                          L$959:
0662    D7 00                                           ..
0664                          L$960:
0664    D8 00                                           ..
0666                          L$961:
0666    D9 00                                           ..
0668                          L$962:
0668    DA 00                                           ..
066A                          L$963:
066A    DB 00                                           ..
066C                          L$964:
066C    DC 00                                           ..
066E                          L$965:
066E    DD 00                                           ..
0670                          L$966:
0670    DE 00                                           ..
0672                          L$967:
0672    DF 00                                           ..
0674                          L$968:
0674    E0 00                                           ..
0676                          L$969:
0676    E1 00                                           ..
0678                          L$970:
0678    E2 00                                           ..
067A                          L$971:
067A    E3 00                                           ..
067C                          L$972:
067C    E4 00                                           ..
067E                          L$973:
067E    E5 00                                           ..
0680                          L$974:
0680    E6 00                                           ..
0682                          L$975:
0682    E7 00                                           ..
0684                          L$976:
0684    E8 00                                           ..
0686                          L$977:
0686    E9 00                                           ..
0688                          L$978:
0688    EA 00                                           ..
068A                          L$979:
068A    EB 00                                           ..
068C                          L$980:
068C    EC 00                                           ..
068E                          L$981:
068E    ED 00                                           ..
0690                          L$982:
0690    EE 00                                           ..
0692                          L$983:
0692    EF 00                                           ..
0694                          L$984:
0694    F0 00                                           ..
0696                          L$985:
0696    F1 00                                           ..
0698                          L$986:
0698    F2 00                                           ..
069A                          L$987:
069A    F3 00                                           ..
069C                          L$988:
069C    F4 00                                           ..
069E                          L$989:
069E    F5 00                                           ..
06A0                          L$990:
06A0    F6 00                                           ..
06A2                          L$991:
06A2    F7 00                                           ..
06A4                          L$992:
06A4    F8 00                                           ..
06A6                          L$993:
06A6    F9 00                                           ..
06A8                          L$994:
06A8    FA 00                                           ..
06AA                          L$995:
06AA    FB 00                                           ..
06AC                          L$996:
06AC    FC 00                                           ..
06AE                          L$997:
06AE    FD 00                                           ..
06B0                          L$998:
06B0    FE 00                                           ..
06B2                          L$999:
06B2    FF 00                                           ..
06B4                          L$1000:
06B4    71 75 6F 74 00                                  quot.
06B9                          L$1001:
06B9    22 00                                           ".
06BB                          L$1002:
06BB    61 6D 70 00                                     amp.
06BF                          L$1003:
06BF    26 00                                           &.
06C1                          L$1004:
06C1    6C 74 00                                        lt.
06C4                          L$1005:
06C4    3C 00                                           <.
06C6                          L$1006:
06C6    67 74 00                                        gt.
06C9                          L$1007:
06C9    3E 00                                           >.
06CB                          L$1008:
06CB    6E 62 73 70 00                                  nbsp.
06D0                          L$1009:
06D0    1F 00                                           ..
06D2                          L$1010:
06D2    6C 61 71 75 6F 00                               laquo.
06D8                          L$1011:
06D8    3C 3C 00                                        <<.
06DB                          L$1012:
06DB    72 61 71 75 6F 00                               raquo.
06E1                          L$1013:
06E1    3E 3E 00                                        >>.
06E4                          L$1014:
06E4    62 75 6C 6C 00                                  bull.
06E9                          L$1015:
06E9    95 00                                           ..
06EB                          L$1016:
06EB    69 65 78 63 6C 00                               iexcl.
06F1                          L$1017:
06F1    A1 00                                           ..
06F3                          L$1018:
06F3    63 65 6E 74 00                                  cent.
06F8                          L$1019:
06F8    A2 00                                           ..
06FA                          L$1020:
06FA    70 6F 75 6E 64 00                               pound.
0700                          L$1021:
0700    A3 00                                           ..
0702                          L$1022:
0702    63 75 72 72 65 6E 00                            curren.
0709                          L$1023:
0709    A4 00                                           ..
070B                          L$1024:
070B    79 65 6E 00                                     yen.
070F                          L$1025:
070F    A5 00                                           ..
0711                          L$1026:
0711    62 72 76 62 61 72 00                            brvbar.
0718                          L$1027:
0718    A6 00                                           ..
071A                          L$1028:
071A    73 65 63 74 00                                  sect.
071F                          L$1029:
071F    A7 00                                           ..
0721                          L$1030:
0721    75 6D 6C 00                                     uml.
0725                          L$1031:
0725    A8 00                                           ..
0727                          L$1032:
0727    63 6F 70 79 00                                  copy.
072C                          L$1033:
072C    A9 00                                           ..
072E                          L$1034:
072E    6F 72 64 66 00                                  ordf.
0733                          L$1035:
0733    AA 00                                           ..
0735                          L$1036:
0735    6C 61 71 75 6F 00                               laquo.
073B                          L$1037:
073B    AB 00                                           ..
073D                          L$1038:
073D    6E 6F 74 00                                     not.
0741                          L$1039:
0741    AC 00                                           ..
0743                          L$1040:
0743    73 68 79 00                                     shy.
0747                          L$1041:
0747    AD 00                                           ..
0749                          L$1042:
0749    72 65 67 00                                     reg.
074D                          L$1043:
074D    AE 00                                           ..
074F                          L$1044:
074F    6D 61 63 72 00                                  macr.
0754                          L$1045:
0754    AF 00                                           ..
0756                          L$1046:
0756    64 65 67 00                                     deg.
075A                          L$1047:
075A    B0 00                                           ..
075C                          L$1048:
075C    70 6C 75 73 6D 6E 00                            plusmn.
0763                          L$1049:
0763    B1 00                                           ..
0765                          L$1050:
0765    73 75 70 32 00                                  sup2.
076A                          L$1051:
076A    B2 00                                           ..
076C                          L$1052:
076C    73 75 70 33 00                                  sup3.
0771                          L$1053:
0771    B3 00                                           ..
0773                          L$1054:
0773    61 63 75 74 65 00                               acute.
0779                          L$1055:
0779    B4 00                                           ..
077B                          L$1056:
077B    6D 69 63 72 6F 00                               micro.
0781                          L$1057:
0781    B5 00                                           ..
0783                          L$1058:
0783    70 61 72 61 00                                  para.
0788                          L$1059:
0788    B6 00                                           ..
078A                          L$1060:
078A    6D 69 64 64 6F 74 00                            middot.
0791                          L$1061:
0791    B7 00                                           ..
0793                          L$1062:
0793    63 65 64 69 6C 00                               cedil.
0799                          L$1063:
0799    B8 00                                           ..
079B                          L$1064:
079B    73 75 70 31 00                                  sup1.
07A0                          L$1065:
07A0    B9 00                                           ..
07A2                          L$1066:
07A2    6F 72 64 6D 00                                  ordm.
07A7                          L$1067:
07A7    BA 00                                           ..
07A9                          L$1068:
07A9    72 61 71 75 6F 00                               raquo.
07AF                          L$1069:
07AF    BB 00                                           ..
07B1                          L$1070:
07B1    66 72 61 63 31 34 00                            frac14.
07B8                          L$1071:
07B8    BC 00                                           ..
07BA                          L$1072:
07BA    66 72 61 63 31 32 00                            frac12.
07C1                          L$1073:
07C1    BD 00                                           ..
07C3                          L$1074:
07C3    66 72 61 63 33 34 00                            frac34.
07CA                          L$1075:
07CA    BE 00                                           ..
07CC                          L$1076:
07CC    69 71 75 65 73 74 00                            iquest.
07D3                          L$1077:
07D3    BF 00                                           ..
07D5                          L$1078:
07D5    41 67 72 61 76 65 00                            Agrave.
07DC                          L$1079:
07DC    C0 00                                           ..
07DE                          L$1080:
07DE    41 61 63 75 74 65 00                            Aacute.
07E5                          L$1081:
07E5    C1 00                                           ..
07E7                          L$1082:
07E7    41 63 69 72 63 00                               Acirc.
07ED                          L$1083:
07ED    C2 00                                           ..
07EF                          L$1084:
07EF    41 74 69 6C 64 65 00                            Atilde.
07F6                          L$1085:
07F6    C3 00                                           ..
07F8                          L$1086:
07F8    41 75 6D 6C 00                                  Auml.
07FD                          L$1087:
07FD    C4 00                                           ..
07FF                          L$1088:
07FF    41 72 69 6E 67 00                               Aring.
0805                          L$1089:
0805    C5 00                                           ..
0807                          L$1090:
0807    41 45 6C 69 67 00                               AElig.
080D                          L$1091:
080D    C6 00                                           ..
080F                          L$1092:
080F    43 63 65 64 69 6C 00                            Ccedil.
0816                          L$1093:
0816    C7 00                                           ..
0818                          L$1094:
0818    45 67 72 61 76 65 00                            Egrave.
081F                          L$1095:
081F    C8 00                                           ..
0821                          L$1096:
0821    45 61 63 75 74 65 00                            Eacute.
0828                          L$1097:
0828    C9 00                                           ..
082A                          L$1098:
082A    45 63 69 72 63 00                               Ecirc.
0830                          L$1099:
0830    CA 00                                           ..
0832                          L$1100:
0832    45 75 6D 6C 00                                  Euml.
0837                          L$1101:
0837    CB 00                                           ..
0839                          L$1102:
0839    49 67 72 61 76 65 00                            Igrave.
0840                          L$1103:
0840    CC 00                                           ..
0842                          L$1104:
0842    49 61 63 75 74 65 00                            Iacute.
0849                          L$1105:
0849    CD 00                                           ..
084B                          L$1106:
084B    49 63 69 72 63 00                               Icirc.
0851                          L$1107:
0851    CE 00                                           ..
0853                          L$1108:
0853    49 75 6D 6C 00                                  Iuml.
0858                          L$1109:
0858    CF 00                                           ..
085A                          L$1110:
085A    45 54 48 00                                     ETH.
085E                          L$1111:
085E    D0 00                                           ..
0860                          L$1112:
0860    4E 74 69 6C 64 65 00                            Ntilde.
0867                          L$1113:
0867    D1 00                                           ..
0869                          L$1114:
0869    4F 67 72 61 76 65 00                            Ograve.
0870                          L$1115:
0870    D2 00                                           ..
0872                          L$1116:
0872    4F 61 63 75 74 65 00                            Oacute.
0879                          L$1117:
0879    D3 00                                           ..
087B                          L$1118:
087B    4F 63 69 72 63 00                               Ocirc.
0881                          L$1119:
0881    D4 00                                           ..
0883                          L$1120:
0883    4F 74 69 6C 64 65 00                            Otilde.
088A                          L$1121:
088A    D5 00                                           ..
088C                          L$1122:
088C    4F 75 6D 6C 00                                  Ouml.
0891                          L$1123:
0891    D6 00                                           ..
0893                          L$1124:
0893    74 69 6D 65 73 00                               times.
0899                          L$1125:
0899    D7 00                                           ..
089B                          L$1126:
089B    4F 73 6C 61 73 68 00                            Oslash.
08A2                          L$1127:
08A2    D8 00                                           ..
08A4                          L$1128:
08A4    55 67 72 61 76 65 00                            Ugrave.
08AB                          L$1129:
08AB    D9 00                                           ..
08AD                          L$1130:
08AD    55 61 63 75 74 65 00                            Uacute.
08B4                          L$1131:
08B4    DA 00                                           ..
08B6                          L$1132:
08B6    55 63 69 72 63 00                               Ucirc.
08BC                          L$1133:
08BC    DB 00                                           ..
08BE                          L$1134:
08BE    55 75 6D 6C 00                                  Uuml.
08C3                          L$1135:
08C3    DC 00                                           ..
08C5                          L$1136:
08C5    59 61 63 75 74 65 00                            Yacute.
08CC                          L$1137:
08CC    DD 00                                           ..
08CE                          L$1138:
08CE    54 48 4F 52 4E 00                               THORN.
08D4                          L$1139:
08D4    DE 00                                           ..
08D6                          L$1140:
08D6    73 7A 6C 69 67 00                               szlig.
08DC                          L$1141:
08DC    DF 00                                           ..
08DE                          L$1142:
08DE    61 67 72 61 76 65 00                            agrave.
08E5                          L$1143:
08E5    E0 00                                           ..
08E7                          L$1144:
08E7    61 61 63 75 74 65 00                            aacute.
08EE                          L$1145:
08EE    E1 00                                           ..
08F0                          L$1146:
08F0    61 63 69 72 63 00                               acirc.
08F6                          L$1147:
08F6    E2 00                                           ..
08F8                          L$1148:
08F8    61 74 69 6C 64 65 00                            atilde.
08FF                          L$1149:
08FF    E3 00                                           ..
0901                          L$1150:
0901    61 75 6D 6C 00                                  auml.
0906                          L$1151:
0906    E4 00                                           ..
0908                          L$1152:
0908    61 72 69 6E 67 00                               aring.
090E                          L$1153:
090E    E5 00                                           ..
0910                          L$1154:
0910    61 65 6C 69 67 00                               aelig.
0916                          L$1155:
0916    E6 00                                           ..
0918                          L$1156:
0918    63 63 65 64 69 6C 00                            ccedil.
091F                          L$1157:
091F    E7 00                                           ..
0921                          L$1158:
0921    65 67 72 61 76 65 00                            egrave.
0928                          L$1159:
0928    E8 00                                           ..
092A                          L$1160:
092A    65 61 63 75 74 65 00                            eacute.
0931                          L$1161:
0931    E9 00                                           ..
0933                          L$1162:
0933    65 63 69 72 63 00                               ecirc.
0939                          L$1163:
0939    EA 00                                           ..
093B                          L$1164:
093B    65 75 6D 6C 00                                  euml.
0940                          L$1165:
0940    EB 00                                           ..
0942                          L$1166:
0942    69 67 72 61 76 65 00                            igrave.
0949                          L$1167:
0949    EC 00                                           ..
094B                          L$1168:
094B    69 61 63 75 74 65 00                            iacute.
0952                          L$1169:
0952    ED 00                                           ..
0954                          L$1170:
0954    69 63 69 72 63 00                               icirc.
095A                          L$1171:
095A    EE 00                                           ..
095C                          L$1172:
095C    69 75 6D 6C 00                                  iuml.
0961                          L$1173:
0961    EF 00                                           ..
0963                          L$1174:
0963    65 74 68 00                                     eth.
0967                          L$1175:
0967    F0 00                                           ..
0969                          L$1176:
0969    6E 74 69 6C 64 65 00                            ntilde.
0970                          L$1177:
0970    F1 00                                           ..
0972                          L$1178:
0972    6F 67 72 61 76 65 00                            ograve.
0979                          L$1179:
0979    F2 00                                           ..
097B                          L$1180:
097B    6F 61 63 75 74 65 00                            oacute.
0982                          L$1181:
0982    F3 00                                           ..
0984                          L$1182:
0984    6F 63 69 72 63 00                               ocirc.
098A                          L$1183:
098A    F4 00                                           ..
098C                          L$1184:
098C    6F 74 69 6C 64 65 00                            otilde.
0993                          L$1185:
0993    F5 00                                           ..
0995                          L$1186:
0995    6F 75 6D 6C 00                                  ouml.
099A                          L$1187:
099A    F6 00                                           ..
099C                          L$1188:
099C    64 69 76 69 64 65 00                            divide.
09A3                          L$1189:
09A3    F7 00                                           ..
09A5                          L$1190:
09A5    6F 73 6C 61 73 68 00                            oslash.
09AC                          L$1191:
09AC    F8 00                                           ..
09AE                          L$1192:
09AE    75 67 72 61 76 65 00                            ugrave.
09B5                          L$1193:
09B5    F9 00                                           ..
09B7                          L$1194:
09B7    75 61 63 75 74 65 00                            uacute.
09BE                          L$1195:
09BE    FA 00                                           ..
09C0                          L$1196:
09C0    75 63 69 72 63 00                               ucirc.
09C6                          L$1197:
09C6    FB 00                                           ..
09C8                          L$1198:
09C8    75 75 6D 6C 00                                  uuml.
09CD                          L$1199:
09CD    FC 00                                           ..
09CF                          L$1200:
09CF    79 61 63 75 74 65 00                            yacute.
09D6                          L$1201:
09D6    FD 00                                           ..
09D8                          L$1202:
09D8    74 68 6F 72 6E 00                               thorn.
09DE                          L$1203:
09DE    FE 00                                           ..
09E0                          L$1204:
09E0    79 75 6D 6C 00                                  yuml.
09E5                          L$1205:
09E5    FF 00                                           ..
09E7                          L$1206:
09E7    62 6C 61 63 6B 00                               black.
09ED                          L$1207:
09ED    77 68 69 74 65 00                               white.
09F3                          L$1208:
09F3    67 72 61 79 00                                  gray.
09F8                          L$1209:
09F8    67 72 65 79 00                                  grey.
09FD                          L$1210:
09FD    73 69 6C 76 65 72 00                            silver.
0A04                          L$1211:
0A04    72 65 64 00                                     red.
0A08                          L$1212:
0A08    6D 61 72 6F 6F 6E 00                            maroon.
0A0F                          L$1213:
0A0F    79 65 6C 6C 6F 77 00                            yellow.
0A16                          L$1214:
0A16    6F 6C 69 76 65 00                               olive.
0A1C                          L$1215:
0A1C    6C 69 6D 65 00                                  lime.
0A21                          L$1216:
0A21    67 72 65 65 6E 00                               green.
0A27                          L$1217:
0A27    61 71 75 61 00                                  aqua.
0A2C                          L$1218:
0A2C    74 65 61 6C 00                                  teal.
0A31                          L$1219:
0A31    62 6C 75 65 00                                  blue.
0A36                          L$1220:
0A36    6E 61 76 79 00                                  navy.
0A3B                          L$1221:
0A3B    66 75 63 68 73 69 61 00                         fuchsia.
0A43                          L$1222:
0A43    70 75 72 70 6C 65 00                            purple.
0A4A                          L$1223:
0A4A    6F 72 61 6E 67 65 00                            orange.

File contains no line numbers.
Comdat: far MemBlockHandle::MemBlockHandle( MemBlockHandle const far & ) SEGMENT ANY 'Parser_TEXT' 00000018 bytes
0000                          far MemBlockHandle::MemBlockHandle( MemBlockHandle const far & ):
0000    56                        PUSH        SI 
0001    89 C6                     MOV         SI,AX 
0003    8E C2                     MOV         ES,DX 
0005    8E D9                     MOV         DS,CX 
0007    8A 07                     MOV         AL,byte ptr [BX] 
0009    26 88 04                  MOV         byte ptr ES:[SI],AL 
000C    43                        INC         BX 
000D    8D 44 01                  LEA         AX,0x1[SI] 
0010    9A 00 00 00 00            CALL        far MemBlockHandle::__ehpa2::__ehpa2( MemBlockHandle::__ehpa2 const far & ) 
0015    48                        DEC         AX 
0016    5E                        POP         SI 
0017    CB                        RETF        

Routine Size: 24 bytes,    Routine Base: W?$ct:MemBlockHandle$f(rfx$0$)_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far MemBlockHandle::__ehpa2::__ehpa2( MemBlockHandle::__ehpa2 const far & )
			0011 

File contains no line numbers.
Comdat: far MemBlockHandle::__ehpa2::__ehpa2( MemBlockHandle::__ehpa2 const far & ) SEGMENT ANY 'Parser_TEXT' 00000010 bytes
0000                          far MemBlockHandle::__ehpa2::__ehpa2( MemBlockHandle::__ehpa2 const far & ):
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

Routine Size: 16 bytes,    Routine Base: W?$ct:__ehpa2$:MemBlockHandle$f(rfx$0:1$)_ + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: Stack<HTMLParseContext far >::Entry far * far Allocator::Alloc<Stack<HTMLParseContext far >::Entry far >() SEGMENT ANY 'Parser_TEXT' 0000002F bytes
0000                          Stack<HTMLParseContext far >::Entry far * far Allocator::Alloc<Stack<HTMLParseContext far >::Entry far >():
0000    53                        PUSH        BX 
0001    51                        PUSH        CX 
0002    56                        PUSH        SI 
0003    57                        PUSH        DI 
0004    89 C6                     MOV         SI,AX 
0006    8E DA                     MOV         DS,DX 
0008    C4 3C                     LES         DI,dword ptr [SI] 
000A    BB 12 00                  MOV         BX,0x0012 
000D    26 FF 1D                  CALL        dword ptr ES:[DI] 
0010    85 D2                     TEST        DX,DX 
0012    75 04                     JNE         L$1224 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$1225 
0018                          L$1224:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 12 00                  MOV         AX,0x0012 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$1226 
0026                          L$1225:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$1226:
002A    5F                        POP         DI 
002B    5E                        POP         SI 
002C    59                        POP         CX 
002D    5B                        POP         BX 
002E    CB                        RETF        

Routine Size: 47 bytes,    Routine Base: W?Alloc$::1f$Entry$:Stack$::1f$HTMLParseContext$$$:Allocator$f()pf$1:2::1f$3$$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
void far * far operator new( int unsigned, void far * )
			0020 

Comdat: char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] SEGMENT ANY 'DGROUP:_DATA' 00000006 bytes
0000                          char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]:
0000    61 6D 70 3B 00 00                               amp;..

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'Parser_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$1227 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$1228 
0018                          L$1227:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$1229 
0026                          L$1228:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$1229:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'Parser_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$1230 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$1231 
0018                          L$1230:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$1232 
0026                          L$1231:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$1232:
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
bool far AttributeParser::IsWhiteSpace( char )
			Parser_TEXT		000019BC
bool far AttributeParser::Parse()
			Parser_TEXT		00001782
bool far HTMLParser::IsWhiteSpace( char )
			Parser_TEXT		00001182
bool far HTMLParser::SetContentType( char const far * )
			Parser_TEXT		00001BD9
char const far * far ampersandEscapeSequences[]
			_DATA			00000948
char const far * far HTMLParser::GetUnicodeString( int )
			Parser_TEXT		00000E9F
char far AttributeParser::attributeStringBuffer[]
			_BSS			00000008
char unsigned far HTMLParser::ParseColourCode( char const far * )
			Parser_TEXT		00001A84
far AttributeParser::AttributeParser( char const far *, bool )
			Parser_TEXT		00001731
far HTMLParser::HTMLParser( Page far & )
			Parser_TEXT		00000000
HTMLParseContext far * far HTMLParser::FindContextInStack( Node::Type )
			Parser_TEXT		000000EE
NamedColour far namedColours[]
			_DATA			00000C80
TextEncodingPage far ISO_8859_1_Encoding
			_DATA			00000748
TextEncodingPage far ISO_8859_2_Encoding
			_DATA			00000548
TextEncodingPage far UTF8_Latin1Supplement
			_DATA			00000148
TextEncodingPage far UTF8_LatinExtendedA
			_DATA			00000348
void far HTMLParser::AppendTextBuffer( char )
			Parser_TEXT		00000689
void far HTMLParser::AutoCloseDefinitionItemBeforeOpen( char const far * )
			Parser_TEXT		00000174
void far HTMLParser::AutoCloseListItemBeforeOpen( char const far * )
			Parser_TEXT		00000231
void far HTMLParser::AutoCloseOptionalTagsBeforeOpen( char const far * )
			Parser_TEXT		000003BA
void far HTMLParser::AutoCloseParagraphBeforeOpen( char const far * )
			Parser_TEXT		000002C5
void far HTMLParser::EmitImage( Image far *, int, int )
			Parser_TEXT		000007F7
void far HTMLParser::EmitNode( Node far * )
			Parser_TEXT		000006D8
void far HTMLParser::EmitText( char const far * )
			Parser_TEXT		000006B9
void far HTMLParser::Finish()
			Parser_TEXT		0000061A
void far HTMLParser::FlushTextBuffer()
			Parser_TEXT		00000831
void far HTMLParser::Parse( char far *, int unsigned )
			Parser_TEXT		000011B3
void far HTMLParser::ParseChar( char )
			Parser_TEXT		00001451
void far HTMLParser::PopContext( HTMLTagHandler const far * )
			Parser_TEXT		00000554
void far HTMLParser::PopPreFormatted()
			Parser_TEXT		0000143F
void far HTMLParser::PushContext( Node far *, HTMLTagHandler const far * )
			Parser_TEXT		00000408
void far HTMLParser::PushPreFormatted()
			Parser_TEXT		00001434
void far HTMLParser::ReplaceAmpersandEscapeSequences( char far *, bool )
			Parser_TEXT		00000F29
void far HTMLParser::Reset()
			Parser_TEXT		0000006B
void far HTMLParser::SetTextEncoding( TextEncoding::Type )
			Parser_TEXT		00001424
void far HTMLParser::UnwindContextStack()
			Parser_TEXT		0000064C
void far HTMLParser::Write( char const far * )
			Parser_TEXT		00001198
