Module: F:\DOS\MICROWEB\dev\src\Parser.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Parser_TEXT BYTE USE16 00001E2A bytes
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
0621    8E DA                     MOV         DS,DX 
0623    FF B7 06 0A               PUSH        word ptr 0xa06[BX] 
0627    8A 47 04                  MOV         AL,byte ptr 0x4[BX] 
062A    98                        CBW         
062B    50                        PUSH        AX 
062C    B8 00 00                  MOV         AX,Parser_DATA2 
062F    50                        PUSH        AX 
0630    B8 97 00                  MOV         AX,offset L$390 
0633    50                        PUSH        AX 
0634    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0639    83 C4 08                  ADD         SP,0x0008 
063C    89 D8                     MOV         AX,BX 
063E    0E                        PUSH        CS 
063F    E8 00 00                  CALL        void far HTMLParser::FlushTextBuffer() 
0642    B8 00 00                  MOV         AX,Parser_DATA2 
0645    50                        PUSH        AX 
0646    B8 C1 00                  MOV         AX,offset L$391 
0649    50                        PUSH        AX 
064A    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
064F    83 C4 04                  ADD         SP,0x0004 
0652    8E D9                     MOV         DS,CX 
0654    C6 47 04 05               MOV         byte ptr 0x4[BX],0x05 
0658    B8 00 00                  MOV         AX,Parser_DATA2 
065B    50                        PUSH        AX 
065C    B8 DC 00                  MOV         AX,offset L$392 
065F    50                        PUSH        AX 
0660    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0665    83 C4 04                  ADD         SP,0x0004 
0668    8E D9                     MOV         DS,CX 
066A    8B 07                     MOV         AX,word ptr [BX] 
066C    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
066F    9A 00 00 00 00            CALL        void far Layout::MarkParsingComplete() 
0674    B8 00 00                  MOV         AX,Parser_DATA2 
0677    50                        PUSH        AX 
0678    B8 01 01                  MOV         AX,offset L$393 
067B    50                        PUSH        AX 
067C    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0681    83 C4 04                  ADD         SP,0x0004 
0684    8E D9                     MOV         DS,CX 
0686    C5 37                     LDS         SI,dword ptr [BX] 
0688    8B 84 46 02               MOV         AX,word ptr 0x246[SI] 
068C    8B 94 48 02               MOV         DX,word ptr 0x248[SI] 
0690    05 E0 1F                  ADD         AX,0x1fe0 
0693    9A 00 00 00 00            CALL        void far LoadTask::Stop() 
0698    B8 00 00                  MOV         AX,Parser_DATA2 
069B    50                        PUSH        AX 
069C    B8 24 01                  MOV         AX,offset L$394 
069F    50                        PUSH        AX 
06A0    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
06A5    83 C4 04                  ADD         SP,0x0004 
06A8    E9 3F FA                  JMP         L$3 

Routine Size: 145 bytes,    Routine Base: Parser_TEXT + 061A

06AB                          void far HTMLParser::UnwindContextStack():
06AB    53                        PUSH        BX 
06AC    51                        PUSH        CX 
06AD    56                        PUSH        SI 
06AE    57                        PUSH        DI 
06AF    89 C7                     MOV         DI,AX 
06B1    89 D1                     MOV         CX,DX 
06B3    8D B5 0A 0A               LEA         SI,0xa0a[DI] 
06B7                          L$58:
06B7    8E D9                     MOV         DS,CX 
06B9    83 BD 24 0A 00            CMP         word ptr 0xa24[DI],0x0000 
06BE    7D 03                     JGE         L$59 
06C0    E9 26 FA                  JMP         L$2 
06C3                          L$59:
06C3    C4 1C                     LES         BX,dword ptr [SI] 
06C5    26 8B 57 0E               MOV         DX,word ptr ES:0xe[BX] 
06C9    26 8B 47 10               MOV         AX,word ptr ES:0x10[BX] 
06CD    85 C0                     TEST        AX,AX 
06CF    75 04                     JNE         L$60 
06D1    85 D2                     TEST        DX,DX 
06D3    74 0B                     JE          L$61 
06D5                          L$60:
06D5    89 D0                     MOV         AX,DX 
06D7    26 8B 57 10               MOV         DX,word ptr ES:0x10[BX] 
06DB    89 04                     MOV         word ptr [SI],AX 
06DD    89 54 02                  MOV         word ptr 0x2[SI],DX 
06E0                          L$61:
06E0    8E D9                     MOV         DS,CX 
06E2    FF 8D 24 0A               DEC         word ptr 0xa24[DI] 
06E6    EB CF                     JMP         L$58 

Routine Size: 61 bytes,    Routine Base: Parser_TEXT + 06AB

06E8                          void far HTMLParser::AppendTextBuffer( char ):
06E8    51                        PUSH        CX 
06E9    56                        PUSH        SI 
06EA    57                        PUSH        DI 
06EB    89 C6                     MOV         SI,AX 
06ED    89 D7                     MOV         DI,DX 
06EF    88 D9                     MOV         CL,BL 
06F1    8E DA                     MOV         DS,DX 
06F3    81 BC 06 0A FF 09         CMP         word ptr 0xa06[SI],0x09ff 
06F9    75 04                     JNE         L$62 
06FB    0E                        PUSH        CS 
06FC    E8 00 00                  CALL        void far HTMLParser::FlushTextBuffer() 
06FF                          L$62:
06FF    8E DF                     MOV         DS,DI 
0701    8B 84 06 0A               MOV         AX,word ptr 0xa06[SI] 
0705    3D FF 09                  CMP         AX,0x09ff 
0708    73 0B                     JAE         L$63 
070A    89 C3                     MOV         BX,AX 
070C    01 F3                     ADD         BX,SI 
070E    88 4F 05                  MOV         byte ptr 0x5[BX],CL 
0711    FF 84 06 0A               INC         word ptr 0xa06[SI] 
0715                          L$63:
0715    E9 CD 0D                  JMP         L$239 

Routine Size: 48 bytes,    Routine Base: Parser_TEXT + 06E8

0718                          void far HTMLParser::EmitText( char const far * ):
0718    56                        PUSH        SI 
0719    57                        PUSH        DI 
071A    89 C6                     MOV         SI,AX 
071C    89 D7                     MOV         DI,DX 
071E    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
0721    8C D2                     MOV         DX,SS 
0723    9A 00 00 00 00            CALL        TextElement::Data far * far TextElement::Construct( Allocator far &, char const far * ) 
0728    89 C3                     MOV         BX,AX 
072A    89 D1                     MOV         CX,DX 
072C    89 F0                     MOV         AX,SI 
072E    89 FA                     MOV         DX,DI 
0730    0E                        PUSH        CS 
0731    E8 00 00                  CALL        void far HTMLParser::EmitNode( Node far * ) 
0734    5F                        POP         DI 
0735    5E                        POP         SI 
0736    CB                        RETF        

Routine Size: 31 bytes,    Routine Base: Parser_TEXT + 0718

0737                          void far HTMLParser::EmitNode( Node far * ):
0737    56                        PUSH        SI 
0738    57                        PUSH        DI 
0739    55                        PUSH        BP 
073A    89 E5                     MOV         BP,SP 
073C    83 EC 06                  SUB         SP,0x0006 
073F    50                        PUSH        AX 
0740    52                        PUSH        DX 
0741    89 DE                     MOV         SI,BX 
0743    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0746    85 C9                     TEST        CX,CX 
0748    75 07                     JNE         L$64 
074A    85 DB                     TEST        BX,BX 
074C    75 03                     JNE         L$64 
074E    E9 DA FA                  JMP         L$20 
0751                          L$64:
0751    31 C0                     XOR         AX,AX 
0753    31 D2                     XOR         DX,DX 
0755    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0758    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
075B    81 C3 0A 0A               ADD         BX,0x0a0a 
075F    C5 3F                     LDS         DI,dword ptr [BX] 
0761    8B 1D                     MOV         BX,word ptr [DI] 
0763    8B 7D 02                  MOV         DI,word ptr 0x2[DI] 
0766    EB 14                     JMP         L$66 
0768                          L$65:
0768    83 C3 0B                  ADD         BX,0x000b 
076B    8A 4F 02                  MOV         CL,byte ptr 0x2[BX] 
076E    88 4E FA                  MOV         byte ptr -0x6[BP],CL 
0771    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
0775    8E 1F                     MOV         DS,word ptr [BX] 
0777    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
077A    8C DF                     MOV         DI,DS 
077C                          L$66:
077C    85 FF                     TEST        DI,DI 
077E    75 04                     JNE         L$67 
0780    85 DB                     TEST        BX,BX 
0782    74 17                     JE          L$68 
0784                          L$67:
0784    8E DF                     MOV         DS,DI 
0786    8A 4F 02                  MOV         CL,byte ptr 0x2[BX] 
0789    80 E1 7F                  AND         CL,0x7f 
078C    80 F1 C0                  XOR         CL,0xc0 
078F    80 C1 40                  ADD         CL,0x40 
0792    80 F9 0D                  CMP         CL,0x0d 
0795    75 D1                     JNE         L$65 
0797    89 D8                     MOV         AX,BX 
0799    89 FA                     MOV         DX,DI 
079B                          L$68:
079B    85 D2                     TEST        DX,DX 
079D    75 04                     JNE         L$69 
079F    85 C0                     TEST        AX,AX 
07A1    74 51                     JE          L$75 
07A3                          L$69:
07A3    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
07A7    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
07AA    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
07AD    81 C3 0A 0A               ADD         BX,0x0a0a 
07B1    C5 3F                     LDS         DI,dword ptr [BX] 
07B3    8B 1D                     MOV         BX,word ptr [DI] 
07B5    8B 7D 02                  MOV         DI,word ptr 0x2[DI] 
07B8    EB 14                     JMP         L$71 
07BA                          L$70:
07BA    83 C3 0B                  ADD         BX,0x000b 
07BD    8A 4F 02                  MOV         CL,byte ptr 0x2[BX] 
07C0    88 4E FA                  MOV         byte ptr -0x6[BP],CL 
07C3    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
07C7    8E 1F                     MOV         DS,word ptr [BX] 
07C9    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
07CC    8C DF                     MOV         DI,DS 
07CE                          L$71:
07CE    39 D7                     CMP         DI,DX 
07D0    75 04                     JNE         L$72 
07D2    39 C3                     CMP         BX,AX 
07D4    74 15                     JE          L$73 
07D6                          L$72:
07D6    8E DF                     MOV         DS,DI 
07D8    8A 4F 02                  MOV         CL,byte ptr 0x2[BX] 
07DB    80 E1 7F                  AND         CL,0x7f 
07DE    80 F1 C0                  XOR         CL,0xc0 
07E1    80 C1 40                  ADD         CL,0x40 
07E4    80 F9 0F                  CMP         CL,0x0f 
07E7    74 0B                     JE          L$75 
07E9    EB CF                     JMP         L$70 
07EB                          L$73:
07EB    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
07EF    75 03                     JNE         L$75 
07F1                          L$74:
07F1    E9 37 FA                  JMP         L$20 
07F4                          L$75:
07F4    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
07F7    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
07FA    81 C3 0A 0A               ADD         BX,0x0a0a 
07FE    C5 3F                     LDS         DI,dword ptr [BX] 
0800    8B 05                     MOV         AX,word ptr [DI] 
0802    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
0805    89 F3                     MOV         BX,SI 
0807    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
080A    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
080F    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0812    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
0815    24 7F                     AND         AL,0x7f 
0817    34 C0                     XOR         AL,0xc0 
0819    04 40                     ADD         AL,0x40 
081B    98                        CBW         
081C    89 C3                     MOV         BX,AX 
081E    D1 E3                     SHL         BX,0x01 
0820    D1 E3                     SHL         BX,0x01 
0822    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
0827    8B 1D                     MOV         BX,word ptr [DI] 
0829    89 5E FA                  MOV         word ptr -0x6[BP],BX 
082C    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
082F    89 F3                     MOV         BX,SI 
0831    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0834    89 F8                     MOV         AX,DI 
0836    8C DA                     MOV         DX,DS 
0838    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
083B    26 FF 5D 10               CALL        dword ptr ES:0x10[DI] 
083F    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0842    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0845    8B 07                     MOV         AX,word ptr [BX] 
0847    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
084A    89 F3                     MOV         BX,SI 
084C    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
084F    9A 00 00 00 00            CALL        void far Layout::OnNodeEmitted( Node far * ) 
0854    EB 9B                     JMP         L$74 

Routine Size: 287 bytes,    Routine Base: Parser_TEXT + 0737

0856                          void far HTMLParser::EmitImage( Image far *, int, int ):
0856    56                        PUSH        SI 
0857    57                        PUSH        DI 
0858    55                        PUSH        BP 
0859    89 E5                     MOV         BP,SP 
085B    89 C7                     MOV         DI,AX 
085D    89 D6                     MOV         SI,DX 
085F    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
0862    8C D2                     MOV         DX,SS 
0864    9A 00 00 00 00            CALL        ImageNode::Data far * far ImageNode::Construct( Allocator far & ) 
0869    89 C3                     MOV         BX,AX 
086B    85 D2                     TEST        DX,DX 
086D    75 07                     JNE         L$77 
086F    85 C0                     TEST        AX,AX 
0871    75 03                     JNE         L$77 
0873                          L$76:
0873    E9 D8 FC                  JMP         L$47 
0876                          L$77:
0876    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0879    8E DA                     MOV         DS,DX 
087B    89 47 07                  MOV         word ptr 0x7[BX],AX 
087E    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0881    89 47 09                  MOV         word ptr 0x9[BX],AX 
0884    89 D1                     MOV         CX,DX 
0886    89 F8                     MOV         AX,DI 
0888    89 F2                     MOV         DX,SI 
088A    0E                        PUSH        CS 
088B    E8 00 00                  CALL        void far HTMLParser::EmitNode( Node far * ) 
088E    EB E3                     JMP         L$76 

Routine Size: 58 bytes,    Routine Base: Parser_TEXT + 0856

0890                          void far HTMLParser::FlushTextBuffer():
0890    53                        PUSH        BX 
0891    51                        PUSH        CX 
0892    56                        PUSH        SI 
0893    57                        PUSH        DI 
0894    55                        PUSH        BP 
0895    89 E5                     MOV         BP,SP 
0897    83 EC 36                  SUB         SP,0x0036 
089A    50                        PUSH        AX 
089B    52                        PUSH        DX 
089C    8E DA                     MOV         DS,DX 
089E    89 C3                     MOV         BX,AX 
08A0    03 87 06 0A               ADD         AX,word ptr 0xa06[BX] 
08A4    89 C3                     MOV         BX,AX 
08A6    C6 47 05 00               MOV         byte ptr 0x5[BX],0x00 
08AA    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
08AD    8A 57 04                  MOV         DL,byte ptr 0x4[BX] 
08B0    8D 77 05                  LEA         SI,0x5[BX] 
08B3    80 FA 02                  CMP         DL,0x02 
08B6    72 0F                     JB          L$78 
08B8    76 10                     JBE         L$79 
08BA    80 FA 06                  CMP         DL,0x06 
08BD    74 0E                     JE          L$80 
08BF    80 FA 03                  CMP         DL,0x03 
08C2    74 0C                     JE          L$81 
08C4    E9 F4 03                  JMP         L$120 
08C7                          L$78:
08C7    E9 EA 03                  JMP         L$119 
08CA                          L$79:
08CA    E9 7E 01                  JMP         L$98 
08CD                          L$80:
08CD    E9 D6 03                  JMP         L$118 
08D0                          L$81:
08D0    8B 87 08 0A               MOV         AX,word ptr 0xa08[BX] 
08D4    85 C0                     TEST        AX,AX 
08D6    75 03                     JNE         L$83 
08D8                          L$82:
08D8    E9 0B F8                  JMP         L$1 
08DB                          L$83:
08DB    89 87 06 0A               MOV         word ptr 0xa06[BX],AX 
08DF    C6 47 04 00               MOV         byte ptr 0x4[BX],0x00 
08E3    89 D8                     MOV         AX,BX 
08E5    8C DA                     MOV         DX,DS 
08E7    0E                        PUSH        CS 
08E8    E8 00 00                  CALL        void far HTMLParser::FlushTextBuffer() 
08EB    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
08EE    C6 47 04 03               MOV         byte ptr 0x4[BX],0x03 
08F2    8C D9                     MOV         CX,DS 
08F4    89 D8                     MOV         AX,BX 
08F6    03 87 08 0A               ADD         AX,word ptr 0xa08[BX] 
08FA    89 C3                     MOV         BX,AX 
08FC    C6 47 05 26               MOV         byte ptr 0x5[BX],0x26 
0900    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
0903    8B 9F 08 0A               MOV         BX,word ptr 0xa08[BX] 
0907    01 F3                     ADD         BX,SI 
0909    89 F0                     MOV         AX,SI 
090B    8C DA                     MOV         DX,DS 
090D    9A 00 00 00 00            CALL        strcpy_ 
0912    EB C4                     JMP         L$82 
0914                          L$84:
0914    83 BF 06 0A 00            CMP         word ptr 0xa06[BX],0x0000 
0919    77 03                     JA          L$85 
091B    E9 9D 03                  JMP         L$120 
091E                          L$85:
091E    BB 11 00                  MOV         BX,0x0011 
0921    8B 46 C8                  MOV         AX,word ptr -0x38[BP] 
0924    8C DA                     MOV         DX,DS 
0926    0E                        PUSH        CS 
0927    E8 00 00                  CALL        HTMLParseContext far * far HTMLParser::FindContextInStack( Node::Type ) 
092A    89 C7                     MOV         DI,AX 
092C    89 56 F2                  MOV         word ptr -0xe[BP],DX 
092F    BB 08 00                  MOV         BX,0x0008 
0932    8B 46 C8                  MOV         AX,word ptr -0x38[BP] 
0935    8B 56 C6                  MOV         DX,word ptr -0x3a[BP] 
0938    0E                        PUSH        CS 
0939    E8 00 00                  CALL        HTMLParseContext far * far HTMLParser::FindContextInStack( Node::Type ) 
093C    89 C3                     MOV         BX,AX 
093E    89 D0                     MOV         AX,DX 
0940    83 7E F2 00               CMP         word ptr -0xe[BP],0x0000 
0944    75 04                     JNE         L$86 
0946    85 FF                     TEST        DI,DI 
0948    74 56                     JE          L$89 
094A                          L$86:
094A    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
094D    89 FB                     MOV         BX,DI 
094F    8B 07                     MOV         AX,word ptr [BX] 
0951    89 46 EC                  MOV         word ptr -0x14[BP],AX 
0954    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
0957    89 46 EE                  MOV         word ptr -0x12[BP],AX 
095A    36 8B 3E 00 00            MOV         DI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator 
095F    36 8B 0E 02 00            MOV         CX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x2 
0964    89 F0                     MOV         AX,SI 
0966    8B 56 C6                  MOV         DX,word ptr -0x3a[BP] 
0969    9A 00 00 00 00            CALL        strlen_ 
096E    89 C3                     MOV         BX,AX 
0970    43                        INC         BX 
0971    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
0974    8C D2                     MOV         DX,SS 
0976    8E D9                     MOV         DS,CX 
0978    FF 1D                     CALL        dword ptr [DI] 
097A    89 C7                     MOV         DI,AX 
097C    89 56 E8                  MOV         word ptr -0x18[BP],DX 
097F    85 D2                     TEST        DX,DX 
0981    75 04                     JNE         L$87 
0983    85 C0                     TEST        AX,AX 
0985    74 0A                     JE          L$88 
0987                          L$87:
0987    89 F3                     MOV         BX,SI 
0989    8B 4E C6                  MOV         CX,word ptr -0x3a[BP] 
098C    9A 00 00 00 00            CALL        strcpy_ 
0991                          L$88:
0991    C5 5E EC                  LDS         BX,dword ptr -0x14[BP] 
0994    89 7F 14                  MOV         word ptr 0x14[BX],DI 
0997    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
099A    89 47 16                  MOV         word ptr 0x16[BX],AX 
099D    E9 1B 03                  JMP         L$120 
09A0                          L$89:
09A0    85 D2                     TEST        DX,DX 
09A2    75 04                     JNE         L$90 
09A4    85 DB                     TEST        BX,BX 
09A6    74 6D                     JE          L$94 
09A8                          L$90:
09A8    8E DA                     MOV         DS,DX 
09AA    8B 17                     MOV         DX,word ptr [BX] 
09AC    89 56 EA                  MOV         word ptr -0x16[BP],DX 
09AF    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
09B2    89 46 F0                  MOV         word ptr -0x10[BP],AX 
09B5    36 8B 3E 00 00            MOV         DI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator 
09BA    36 8B 0E 02 00            MOV         CX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x2 
09BF    89 F0                     MOV         AX,SI 
09C1    8B 56 C6                  MOV         DX,word ptr -0x3a[BP] 
09C4    9A 00 00 00 00            CALL        strlen_ 
09C9    89 C3                     MOV         BX,AX 
09CB    43                        INC         BX 
09CC    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
09CF    8C D2                     MOV         DX,SS 
09D1    8E D9                     MOV         DS,CX 
09D3    FF 1D                     CALL        dword ptr [DI] 
09D5    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
09D8    89 D7                     MOV         DI,DX 
09DA    85 D2                     TEST        DX,DX 
09DC    75 04                     JNE         L$91 
09DE    85 C0                     TEST        AX,AX 
09E0    74 0A                     JE          L$92 
09E2                          L$91:
09E2    89 F3                     MOV         BX,SI 
09E4    8B 4E C6                  MOV         CX,word ptr -0x3a[BP] 
09E7    9A 00 00 00 00            CALL        strcpy_ 
09EC                          L$92:
09EC    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
09EF    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
09F2    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
09F5    89 47 14                  MOV         word ptr 0x14[BX],AX 
09F8    89 7F 16                  MOV         word ptr 0x16[BX],DI 
09FB    E9 BD 02                  JMP         L$120 
09FE                          L$93:
09FE    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
0A01    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
0A04    8B 07                     MOV         AX,word ptr [BX] 
0A06    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0A09    89 F3                     MOV         BX,SI 
0A0B    8C D9                     MOV         CX,DS 
0A0D    9A 00 00 00 00            CALL        void far Page::SetTitle( char const far * ) 
0A12    E9 A6 02                  JMP         L$120 
0A15                          L$94:
0A15    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
0A18    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
0A1B    81 C3 0A 0A               ADD         BX,0x0a0a 
0A1F    C5 3F                     LDS         DI,dword ptr [BX] 
0A21    8A 45 08                  MOV         AL,byte ptr 0x8[DI] 
0A24    3C 03                     CMP         AL,0x03 
0A26    72 0E                     JB          L$95 
0A28    76 0C                     JBE         L$95 
0A2A    3C 06                     CMP         AL,0x06 
0A2C    74 D0                     JE          L$93 
0A2E    3C 05                     CMP         AL,0x05 
0A30    74 16                     JE          L$97 
0A32    3C 04                     CMP         AL,0x04 
0A34    74 12                     JE          L$97 
0A36                          L$95:
0A36    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
0A39    83 C3 05                  ADD         BX,0x0005 
0A3C    8B 4E C6                  MOV         CX,word ptr -0x3a[BP] 
0A3F                          L$96:
0A3F    8B 46 C8                  MOV         AX,word ptr -0x38[BP] 
0A42    89 CA                     MOV         DX,CX 
0A44    0E                        PUSH        CS 
0A45    E8 00 00                  CALL        void far HTMLParser::EmitText( char const far * ) 
0A48                          L$97:
0A48    E9 70 02                  JMP         L$120 
0A4B                          L$98:
0A4B    83 BF 06 0A 00            CMP         word ptr 0xa06[BX],0x0000 
0A50    76 F6                     JBE         L$97 
0A52    89 76 FA                  MOV         word ptr -0x6[BP],SI 
0A55    8C D8                     MOV         AX,DS 
0A57    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0A5A    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
0A5E    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0A61    75 1F                     JNE         L$100 
0A63    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
0A67    46                        INC         SI 
0A68    89 76 FA                  MOV         word ptr -0x6[BP],SI 
0A6B                          L$99:
0A6B    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
0A6E    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0A71    8A 07                     MOV         AL,byte ptr [BX] 
0A73    30 E4                     XOR         AH,AH 
0A75    0E                        PUSH        CS 
0A76    E8 68 07                  CALL        bool far HTMLParser::IsWhiteSpace( char ) 
0A79    84 C0                     TEST        AL,AL 
0A7B    74 05                     JE          L$100 
0A7D    FF 46 FA                  INC         word ptr -0x6[BP] 
0A80    EB E9                     JMP         L$99 
0A82                          L$100:
0A82    8B 76 FA                  MOV         SI,word ptr -0x6[BP] 
0A85    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0A88    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0A8B                          L$101:
0A8B    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0A8E    8A 04                     MOV         AL,byte ptr [SI] 
0A90    84 C0                     TEST        AL,AL 
0A92    74 0D                     JE          L$102 
0A94    30 E4                     XOR         AH,AH 
0A96    0E                        PUSH        CS 
0A97    E8 47 07                  CALL        bool far HTMLParser::IsWhiteSpace( char ) 
0A9A    84 C0                     TEST        AL,AL 
0A9C    75 03                     JNE         L$102 
0A9E    46                        INC         SI 
0A9F    EB EA                     JMP         L$101 
0AA1                          L$102:
0AA1    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0AA4    80 3C 00                  CMP         byte ptr [SI],0x00 
0AA7    74 04                     JE          L$103 
0AA9    C6 04 00                  MOV         byte ptr [SI],0x00 
0AAC    46                        INC         SI 
0AAD                          L$103:
0AAD    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0AB0    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
0AB3    9A 00 00 00 00            CALL        HTMLTagHandler const far * far DetermineTag( char const far * ) 
0AB8    89 C3                     MOV         BX,AX 
0ABA    8E DA                     MOV         DS,DX 
0ABC    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0ABF    89 56 F8                  MOV         word ptr -0x8[BP],DX 
0AC2    8E 46 C6                  MOV         ES,word ptr -0x3a[BP] 
0AC5    8B 7E C8                  MOV         DI,word ptr -0x38[BP] 
0AC8    81 C7 0A 0A               ADD         DI,0x0a0a 
0ACC    26 C4 05                  LES         AX,dword ptr ES:[DI] 
0ACF    89 C7                     MOV         DI,AX 
0AD1    26 8A 45 08               MOV         AL,byte ptr ES:0x8[DI] 
0AD5    3C 04                     CMP         AL,0x04 
0AD7    75 1A                     JNE         L$104 
0AD9    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
0ADD    74 35                     JE          L$105 
0ADF    8B 07                     MOV         AX,word ptr [BX] 
0AE1    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0AE4    BB 3C 01                  MOV         BX,offset L$395 
0AE7    B9 00 00                  MOV         CX,Parser_DATA2 
0AEA    9A 00 00 00 00            CALL        stricmp_ 
0AEF    85 C0                     TEST        AX,AX 
0AF1    75 21                     JNE         L$105 
0AF3                          L$104:
0AF3    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
0AF7    74 1E                     JE          L$106 
0AF9    C5 76 F6                  LDS         SI,dword ptr -0xa[BP] 
0AFC    8B 74 04                  MOV         SI,word ptr 0x4[SI] 
0AFF    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
0B02    8E 5F 06                  MOV         DS,word ptr 0x6[BX] 
0B05    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
0B08    8B 4E C6                  MOV         CX,word ptr -0x3a[BP] 
0B0B    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0B0E    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0B11    FF 5C 04                  CALL        dword ptr 0x4[SI] 
0B14                          L$105:
0B14    E9 A4 01                  JMP         L$120 
0B17                          L$106:
0B17    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0B1A    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
0B1D    8B 46 C8                  MOV         AX,word ptr -0x38[BP] 
0B20    8B 56 C6                  MOV         DX,word ptr -0x3a[BP] 
0B23    0E                        PUSH        CS 
0B24    E8 00 00                  CALL        void far HTMLParser::AutoCloseOptionalTagsBeforeOpen( char const far * ) 
0B27    8B 46 C6                  MOV         AX,word ptr -0x3a[BP] 
0B2A    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
0B2D    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
0B30    81 C3 0A 0A               ADD         BX,0x0a0a 
0B34    89 5E DE                  MOV         word ptr -0x22[BP],BX 
0B37    8E D8                     MOV         DS,AX 
0B39    8B 07                     MOV         AX,word ptr [BX] 
0B3B    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
0B3E    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0B41    89 46 E0                  MOV         word ptr -0x20[BP],AX 
0B44    C5 7E F6                  LDS         DI,dword ptr -0xa[BP] 
0B47    8B 7D 04                  MOV         DI,word ptr 0x4[DI] 
0B4A    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
0B4D    8E 5F 06                  MOV         DS,word ptr 0x6[BX] 
0B50    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0B53    56                        PUSH        SI 
0B54    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
0B57    8B 4E C6                  MOV         CX,word ptr -0x3a[BP] 
0B5A    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0B5D    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0B60    FF 1D                     CALL        dword ptr [DI] 
0B62    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
0B65    8B 5E DE                  MOV         BX,word ptr -0x22[BP] 
0B68    8B 07                     MOV         AX,word ptr [BX] 
0B6A    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0B6D    3B 56 E0                  CMP         DX,word ptr -0x20[BP] 
0B70    75 05                     JNE         L$107 
0B72    3B 46 E4                  CMP         AX,word ptr -0x1c[BP] 
0B75    74 9D                     JE          L$105 
0B77                          L$107:
0B77    31 C0                     XOR         AX,AX 
0B79    50                        PUSH        AX 
0B7A    89 F3                     MOV         BX,SI 
0B7C    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0B7F    8C D2                     MOV         DX,SS 
0B81    8D 46 CA                  LEA         AX,-0x36[BP] 
0B84    0E                        PUSH        CS 
0B85    E8 00 00                  CALL        far AttributeParser::AttributeParser( char const far *, bool ) 
0B88                          L$108:
0B88    8C D2                     MOV         DX,SS 
0B8A    8D 46 CA                  LEA         AX,-0x36[BP] 
0B8D    0E                        PUSH        CS 
0B8E    E8 00 00                  CALL        bool far AttributeParser::Parse() 
0B91    84 C0                     TEST        AL,AL 
0B93    74 71                     JE          L$110 
0B95    BB 43 01                  MOV         BX,offset L$396 
0B98    B9 00 00                  MOV         CX,Parser_DATA2 
0B9B    8B 46 CA                  MOV         AX,word ptr -0x36[BP] 
0B9E    8B 56 CC                  MOV         DX,word ptr -0x34[BP] 
0BA1    9A 00 00 00 00            CALL        stricmp_ 
0BA6    85 C0                     TEST        AX,AX 
0BA8    75 5F                     JNE         L$111 
0BAA    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
0BAD    8B 76 C8                  MOV         SI,word ptr -0x38[BP] 
0BB0    81 C6 0A 0A               ADD         SI,0x0a0a 
0BB4    C5 1C                     LDS         BX,dword ptr [SI] 
0BB6    8B 07                     MOV         AX,word ptr [BX] 
0BB8    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0BBB    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
0BC0    16                        PUSH        SS 
0BC1    07                        POP         ES 
0BC2    8D 7E D8                  LEA         DI,-0x28[BP] 
0BC5    8E DA                     MOV         DS,DX 
0BC7    89 C6                     MOV         SI,AX 
0BC9    A5                        MOVSW       
0BCA    A5                        MOVSW       
0BCB    A4                        MOVSB       
0BCC    BB 49 01                  MOV         BX,offset L$397 
0BCF    B9 00 00                  MOV         CX,Parser_DATA2 
0BD2    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
0BD5    8B 56 D0                  MOV         DX,word ptr -0x30[BP] 
0BD8    9A 00 00 00 00            CALL        stricmp_ 
0BDD    85 C0                     TEST        AX,AX 
0BDF    75 0A                     JNE         L$109 
0BE1    80 66 DB 00               AND         byte ptr -0x25[BP],0x00 
0BE5    80 4E DB 01               OR          byte ptr -0x25[BP],0x01 
0BE9    EB 3D                     JMP         L$113 
0BEB                          L$109:
0BEB    BB 50 01                  MOV         BX,offset L$398 
0BEE    B9 00 00                  MOV         CX,Parser_DATA2 
0BF1    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
0BF4    8B 56 D0                  MOV         DX,word ptr -0x30[BP] 
0BF7    9A 00 00 00 00            CALL        stricmp_ 
0BFC    85 C0                     TEST        AX,AX 
0BFE    75 0B                     JNE         L$112 
0C00    80 66 DB 00               AND         byte ptr -0x25[BP],0x00 
0C04    EB 22                     JMP         L$113 
0C06                          L$110:
0C06    E9 B2 00                  JMP         L$120 
0C09                          L$111:
0C09    EB 38                     JMP         L$114 
0C0B                          L$112:
0C0B    BB 55 01                  MOV         BX,offset L$399 
0C0E    B9 00 00                  MOV         CX,Parser_DATA2 
0C11    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
0C14    8B 56 D0                  MOV         DX,word ptr -0x30[BP] 
0C17    9A 00 00 00 00            CALL        stricmp_ 
0C1C    85 C0                     TEST        AX,AX 
0C1E    75 08                     JNE         L$113 
0C20    80 66 DB 00               AND         byte ptr -0x25[BP],0x00 
0C24    80 4E DB 02               OR          byte ptr -0x25[BP],0x02 
0C28                          L$113:
0C28    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
0C2B    8B 76 C8                  MOV         SI,word ptr -0x38[BP] 
0C2E    81 C6 0A 0A               ADD         SI,0x0a0a 
0C32    C5 1C                     LDS         BX,dword ptr [SI] 
0C34    8B 07                     MOV         AX,word ptr [BX] 
0C36    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0C39    8C D1                     MOV         CX,SS 
0C3B    8D 5E D8                  LEA         BX,-0x28[BP] 
0C3E    9A 00 00 00 00            CALL        void far Node::SetStyle( ElementStyle const far & ) 
0C43                          L$114:
0C43    BB 5B 01                  MOV         BX,offset L$400 
0C46    B9 00 00                  MOV         CX,Parser_DATA2 
0C49    8B 46 CA                  MOV         AX,word ptr -0x36[BP] 
0C4C    8B 56 CC                  MOV         DX,word ptr -0x34[BP] 
0C4F    9A 00 00 00 00            CALL        stricmp_ 
0C54    85 C0                     TEST        AX,AX 
0C56    74 03                     JE          L$116 
0C58                          L$115:
0C58    E9 2D FF                  JMP         L$108 
0C5B                          L$116:
0C5B    36 C5 36 00 00            LDS         SI,dword ptr SS:App far * far App::app 
0C60    8B 94 2E 1F               MOV         DX,word ptr 0x1f2e[SI] 
0C64    8B 84 30 1F               MOV         AX,word ptr 0x1f30[SI] 
0C68    85 C0                     TEST        AX,AX 
0C6A    75 04                     JNE         L$117 
0C6C    85 D2                     TEST        DX,DX 
0C6E    74 E8                     JE          L$115 
0C70                          L$117:
0C70    89 D3                     MOV         BX,DX 
0C72    89 C1                     MOV         CX,AX 
0C74    43                        INC         BX 
0C75    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
0C78    8B 56 D0                  MOV         DX,word ptr -0x30[BP] 
0C7B    9A 00 00 00 00            CALL        stricmp_ 
0C80    85 C0                     TEST        AX,AX 
0C82    75 D4                     JNE         L$115 
0C84    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
0C87    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
0C8A    81 C3 0A 0A               ADD         BX,0x0a0a 
0C8E    C4 37                     LES         SI,dword ptr [BX] 
0C90    36 C5 1E 00 00            LDS         BX,dword ptr SS:App far * far App::app 
0C95    26 8B 14                  MOV         DX,word ptr ES:[SI] 
0C98    26 8B 44 02               MOV         AX,word ptr ES:0x2[SI] 
0C9C    89 97 32 1F               MOV         word ptr 0x1f32[BX],DX 
0CA0    89 87 34 1F               MOV         word ptr 0x1f34[BX],AX 
0CA4    EB B2                     JMP         L$115 
0CA6                          L$118:
0CA6    83 BF 06 0A 00            CMP         word ptr 0xa06[BX],0x0000 
0CAB    74 0E                     JE          L$120 
0CAD    89 F3                     MOV         BX,SI 
0CAF    8C D9                     MOV         CX,DS 
0CB1    E9 8B FD                  JMP         L$96 
0CB4                          L$119:
0CB4    84 D2                     TEST        DL,DL 
0CB6    75 03                     JNE         L$120 
0CB8    E9 59 FC                  JMP         L$84 
0CBB                          L$120:
0CBB    8E 5E C6                  MOV         DS,word ptr -0x3a[BP] 
0CBE    8B 5E C8                  MOV         BX,word ptr -0x38[BP] 
0CC1    C7 87 06 0A 00 00         MOV         word ptr 0xa06[BX],0x0000 
0CC7    C6 47 05 00               MOV         byte ptr 0x5[BX],0x00 
0CCB    E9 18 F4                  JMP         L$1 
0CCE                          bool far IsUTF8Charset( char const far * ):
0CCE    53                        PUSH        BX 
0CCF    51                        PUSH        CX 
0CD0    56                        PUSH        SI 
0CD1    57                        PUSH        DI 
0CD2    89 C7                     MOV         DI,AX 
0CD4    89 D6                     MOV         SI,DX 
0CD6    BB 60 01                  MOV         BX,offset L$401 
0CD9    B9 00 00                  MOV         CX,Parser_DATA2 
0CDC    9A 00 00 00 00            CALL        stricmp_ 
0CE1    85 C0                     TEST        AX,AX 
0CE3    74 13                     JE          L$122 
0CE5    BB 66 01                  MOV         BX,offset L$402 
0CE8                          L$121:
0CE8    B9 00 00                  MOV         CX,Parser_DATA2 
0CEB    89 F8                     MOV         AX,DI 
0CED    89 F2                     MOV         DX,SI 
0CEF    9A 00 00 00 00            CALL        stricmp_ 
0CF4    85 C0                     TEST        AX,AX 
0CF6    75 07                     JNE         L$124 
0CF8                          L$122:
0CF8    B0 01                     MOV         AL,0x01 
0CFA                          L$123:
0CFA    5F                        POP         DI 
0CFB    5E                        POP         SI 
0CFC    59                        POP         CX 
0CFD    5B                        POP         BX 
0CFE    C3                        RET         
0CFF                          L$124:
0CFF    30 C0                     XOR         AL,AL 
0D01    EB F7                     JMP         L$123 
0D03                          bool far IsLatin1Charset( char const far * ):
0D03    53                        PUSH        BX 
0D04    51                        PUSH        CX 
0D05    56                        PUSH        SI 
0D06    57                        PUSH        DI 
0D07    89 C7                     MOV         DI,AX 
0D09    89 D6                     MOV         SI,DX 
0D0B    BB 6B 01                  MOV         BX,offset L$403 
0D0E    B9 00 00                  MOV         CX,Parser_DATA2 
0D11    9A 00 00 00 00            CALL        stricmp_ 
0D16    85 C0                     TEST        AX,AX 
0D18    74 DE                     JE          L$122 
0D1A    BB 76 01                  MOV         BX,offset L$404 
0D1D    EB C9                     JMP         L$121 
0D1F                          bool far IsLatin2Charset( char const far * ):
0D1F    53                        PUSH        BX 
0D20    51                        PUSH        CX 
0D21    56                        PUSH        SI 
0D22    57                        PUSH        DI 
0D23    89 C7                     MOV         DI,AX 
0D25    89 D6                     MOV         SI,DX 
0D27    BB 83 01                  MOV         BX,offset L$405 
0D2A    B9 00 00                  MOV         CX,Parser_DATA2 
0D2D    9A 00 00 00 00            CALL        stricmp_ 
0D32    85 C0                     TEST        AX,AX 
0D34    74 C2                     JE          L$122 
0D36    BB 8E 01                  MOV         BX,offset L$406 
0D39    EB AD                     JMP         L$121 
0D3B                          bool far IsCP1251Charset( char const far * ):
0D3B    53                        PUSH        BX 
0D3C    51                        PUSH        CX 
0D3D    56                        PUSH        SI 
0D3E    57                        PUSH        DI 
0D3F    89 C7                     MOV         DI,AX 
0D41    89 D6                     MOV         SI,DX 
0D43    BB 9B 01                  MOV         BX,offset L$407 
0D46    B9 00 00                  MOV         CX,Parser_DATA2 
0D49    9A 00 00 00 00            CALL        stricmp_ 
0D4E    85 C0                     TEST        AX,AX 
0D50    74 A6                     JE          L$122 
0D52    BB A8 01                  MOV         BX,offset L$408 
0D55    B9 00 00                  MOV         CX,Parser_DATA2 
0D58    89 F8                     MOV         AX,DI 
0D5A    89 F2                     MOV         DX,SI 
0D5C    9A 00 00 00 00            CALL        stricmp_ 
0D61    85 C0                     TEST        AX,AX 
0D63    74 93                     JE          L$122 
0D65    BB AF 01                  MOV         BX,offset L$409 
0D68    E9 7D FF                  JMP         L$121 
0D6B                          bool far IsCP866Charset( char const far * ):
0D6B    53                        PUSH        BX 
0D6C    51                        PUSH        CX 
0D6D    56                        PUSH        SI 
0D6E    57                        PUSH        DI 
0D6F    89 C7                     MOV         DI,AX 
0D71    89 D6                     MOV         SI,DX 
0D73    BB B7 01                  MOV         BX,offset L$410 
0D76    B9 00 00                  MOV         CX,Parser_DATA2 
0D79    9A 00 00 00 00            CALL        stricmp_ 
0D7E    85 C0                     TEST        AX,AX 
0D80    75 03                     JNE         L$126 
0D82                          L$125:
0D82    E9 73 FF                  JMP         L$122 
0D85                          L$126:
0D85    BB BD 01                  MOV         BX,offset L$411 
0D88    B9 00 00                  MOV         CX,Parser_DATA2 
0D8B    89 F8                     MOV         AX,DI 
0D8D    89 F2                     MOV         DX,SI 
0D8F    9A 00 00 00 00            CALL        stricmp_ 
0D94    85 C0                     TEST        AX,AX 
0D96    74 EA                     JE          L$125 
0D98    BB C4 01                  MOV         BX,offset L$412 
0D9B    B9 00 00                  MOV         CX,Parser_DATA2 
0D9E    89 F8                     MOV         AX,DI 
0DA0    89 F2                     MOV         DX,SI 
0DA2    9A 00 00 00 00            CALL        stricmp_ 
0DA7    85 C0                     TEST        AX,AX 
0DA9    74 D7                     JE          L$125 
0DAB    BB CB 01                  MOV         BX,offset L$413 
0DAE    E9 37 FF                  JMP         L$121 
0DB1                          char const far * far GetCyrillicTransliteration( int ):
0DB1    53                        PUSH        BX 
0DB2    3D 01 04                  CMP         AX,0x0401 
0DB5    75 08                     JNE         L$128 
0DB7    B8 5D 02                  MOV         AX,offset L$478 
0DBA                          L$127:
0DBA    BA 00 00                  MOV         DX,Parser_DATA2 
0DBD    5B                        POP         BX 
0DBE    C3                        RET         
0DBF                          L$128:
0DBF    3D 51 04                  CMP         AX,0x0451 
0DC2    75 05                     JNE         L$129 
0DC4    B8 60 02                  MOV         AX,offset L$479 
0DC7    EB F1                     JMP         L$127 
0DC9                          L$129:
0DC9    3D 10 04                  CMP         AX,0x0410 
0DCC    7C 17                     JL          L$130 
0DCE    3D 2F 04                  CMP         AX,0x042f 
0DD1    7F 12                     JG          L$130 
0DD3    89 C3                     MOV         BX,AX 
0DD5    D1 E3                     SHL         BX,0x01 
0DD7    D1 E3                     SHL         BX,0x01 
0DD9    36 8B 87 C0 EF            MOV         AX,word ptr SS:char const far * far char const far * far GetCyrillicTransliteration( int )::.0::upper[]-0x1040[BX] 
0DDE    36 8B 97 C2 EF            MOV         DX,word ptr SS:char const far * far char const far * far GetCyrillicTransliteration( int )::.0::upper[]-0x103e[BX] 
0DE3    5B                        POP         BX 
0DE4    C3                        RET         
0DE5                          L$130:
0DE5    3D 30 04                  CMP         AX,0x0430 
0DE8    7C 17                     JL          L$131 
0DEA    3D 4F 04                  CMP         AX,0x044f 
0DED    7F 12                     JG          L$131 
0DEF    89 C3                     MOV         BX,AX 
0DF1    D1 E3                     SHL         BX,0x01 
0DF3    D1 E3                     SHL         BX,0x01 
0DF5    36 8B 87 40 EF            MOV         AX,word ptr SS:char const far * far char const far * far GetCyrillicTransliteration( int )::.0::lower[]-0x10c0[BX] 
0DFA    36 8B 97 42 EF            MOV         DX,word ptr SS:char const far * far char const far * far GetCyrillicTransliteration( int )::.0::lower[]-0x10be[BX] 
0DFF    5B                        POP         BX 
0E00    C3                        RET         
0E01                          L$131:
0E01    31 C0                     XOR         AX,AX 
0E03    31 D2                     XOR         DX,DX 
0E05    5B                        POP         BX 
0E06    C3                        RET         
0E07                          int far UnicodeToCP1251( int ):
0E07    3D 01 04                  CMP         AX,0x0401 
0E0A    75 04                     JNE         L$132 
0E0C    B8 A8 00                  MOV         AX,0x00a8 
0E0F    C3                        RET         
0E10                          L$132:
0E10    3D 51 04                  CMP         AX,0x0451 
0E13    75 04                     JNE         L$133 
0E15    B8 B8 00                  MOV         AX,0x00b8 
0E18    C3                        RET         
0E19                          L$133:
0E19    3D 10 04                  CMP         AX,0x0410 
0E1C    7C 09                     JL          L$135 
0E1E    3D 2F 04                  CMP         AX,0x042f 
0E21    7F 04                     JG          L$135 
0E23                          L$134:
0E23    2D 50 03                  SUB         AX,0x0350 
0E26    C3                        RET         
0E27                          L$135:
0E27    3D 30 04                  CMP         AX,0x0430 
0E2A    7C 05                     JL          L$136 
0E2C    3D 4F 04                  CMP         AX,0x044f 
0E2F    7E F2                     JLE         L$134 
0E31                          L$136:
0E31    B8 FF FF                  MOV         AX,0xffff 
0E34    C3                        RET         
0E35                          int far CP866ToUnicode( char unsigned ):
0E35    3C 80                     CMP         AL,0x80 
0E37    72 0A                     JB          L$138 
0E39    3C 9F                     CMP         AL,0x9f 
0E3B    77 06                     JA          L$138 
0E3D                          L$137:
0E3D    30 E4                     XOR         AH,AH 
0E3F    05 90 03                  ADD         AX,0x0390 
0E42    C3                        RET         
0E43                          L$138:
0E43    3C A0                     CMP         AL,0xa0 
0E45    72 04                     JB          L$139 
0E47    3C AF                     CMP         AL,0xaf 
0E49    76 F2                     JBE         L$137 
0E4B                          L$139:
0E4B    3C E0                     CMP         AL,0xe0 
0E4D    72 0A                     JB          L$140 
0E4F    3C EF                     CMP         AL,0xef 
0E51    77 06                     JA          L$140 
0E53    30 E4                     XOR         AH,AH 
0E55    05 60 03                  ADD         AX,0x0360 
0E58    C3                        RET         
0E59                          L$140:
0E59    3C F0                     CMP         AL,0xf0 
0E5B    75 04                     JNE         L$141 
0E5D    B8 01 04                  MOV         AX,0x0401 
0E60    C3                        RET         
0E61                          L$141:
0E61    3C F1                     CMP         AL,0xf1 
0E63    75 04                     JNE         L$142 
0E65    B8 51 04                  MOV         AX,0x0451 
0E68    C3                        RET         
0E69                          L$142:
0E69    B8 FF FF                  MOV         AX,0xffff 
0E6C    C3                        RET         
0E6D                          char const far * far GetSingleByteString( char unsigned ):
0E6D    36 A2 00 00               MOV         byte ptr SS:char far char const far * far GetSingleByteString( char unsigned )::.0::buffer[],AL 
0E71    36 C6 06 01 00 00         MOV         byte ptr SS:char far char const far * far GetSingleByteString( char unsigned )::.0::buffer[]+0x1,0x00 
0E77    B8 00 00                  MOV         AX,offset char far char const far * far GetSingleByteString( char unsigned )::.0::buffer[] 
0E7A    8C D2                     MOV         DX,SS 
0E7C    C3                        RET         
0E7D                          char const far * far GetCP1251String( char unsigned ):
0E7D    51                        PUSH        CX 
0E7E    B1 07                     MOV         CL,0x07 
0E80    36 8A 26 00 00            MOV         AH,byte ptr SS:AppConfig far App::config 
0E85    D2 EC                     SHR         AH,CL 
0E87    84 E4                     TEST        AH,AH 
0E89    75 05                     JNE         L$143 
0E8B    E8 00 00                  CALL        char const far * far GetSingleByteString( char unsigned ) 
0E8E    59                        POP         CX 
0E8F    C3                        RET         
0E90                          L$143:
0E90    3C A8                     CMP         AL,0xa8 
0E92    75 05                     JNE         L$144 
0E94    B8 63 02                  MOV         AX,offset L$480 
0E97    EB 22                     JMP         L$148 
0E99                          L$144:
0E99    3C B8                     CMP         AL,0xb8 
0E9B    75 05                     JNE         L$145 
0E9D    B8 66 02                  MOV         AX,offset L$481 
0EA0    EB 19                     JMP         L$148 
0EA2                          L$145:
0EA2    3C C0                     CMP         AL,0xc0 
0EA4    72 0E                     JB          L$147 
0EA6    3C DF                     CMP         AL,0xdf 
0EA8    77 0A                     JA          L$147 
0EAA                          L$146:
0EAA    30 E4                     XOR         AH,AH 
0EAC    05 50 03                  ADD         AX,0x0350 
0EAF    E8 00 00                  CALL        char const far * far GetCyrillicTransliteration( int ) 
0EB2    59                        POP         CX 
0EB3    C3                        RET         
0EB4                          L$147:
0EB4    3C E0                     CMP         AL,0xe0 
0EB6    73 F2                     JAE         L$146 
0EB8    B8 69 02                  MOV         AX,offset L$482 
0EBB                          L$148:
0EBB    BA 00 00                  MOV         DX,Parser_DATA2 
0EBE    59                        POP         CX 
0EBF    C3                        RET         
0EC0                          char const far * far GetCP866String( char unsigned ):
0EC0    53                        PUSH        BX 
0EC1    51                        PUSH        CX 
0EC2    88 C2                     MOV         DL,AL 
0EC4    30 F6                     XOR         DH,DH 
0EC6    89 D0                     MOV         AX,DX 
0EC8    E8 00 00                  CALL        int far CP866ToUnicode( char unsigned ) 
0ECB    B1 07                     MOV         CL,0x07 
0ECD    36 8A 1E 00 00            MOV         BL,byte ptr SS:AppConfig far App::config 
0ED2    D2 EB                     SHR         BL,CL 
0ED4    85 C0                     TEST        AX,AX 
0ED6    7C 11                     JL          L$150 
0ED8    84 DB                     TEST        BL,BL 
0EDA    74 06                     JE          L$149 
0EDC    E8 00 00                  CALL        char const far * far GetCyrillicTransliteration( int ) 
0EDF    59                        POP         CX 
0EE0    5B                        POP         BX 
0EE1    C3                        RET         
0EE2                          L$149:
0EE2    E8 00 00                  CALL        int far UnicodeToCP1251( int ) 
0EE5    30 E4                     XOR         AH,AH 
0EE7    EB 0F                     JMP         L$152 
0EE9                          L$150:
0EE9    84 DB                     TEST        BL,BL 
0EEB    74 09                     JE          L$151 
0EED    B8 6B 02                  MOV         AX,offset L$483 
0EF0    BA 00 00                  MOV         DX,Parser_DATA2 
0EF3    59                        POP         CX 
0EF4    5B                        POP         BX 
0EF5    C3                        RET         
0EF6                          L$151:
0EF6    89 D0                     MOV         AX,DX 
0EF8                          L$152:
0EF8    E8 00 00                  CALL        char const far * far GetSingleByteString( char unsigned ) 
0EFB    59                        POP         CX 
0EFC    5B                        POP         BX 
0EFD    C3                        RET         

Routine Size: 1646 bytes,    Routine Base: Parser_TEXT + 0890

0EFE                          char const far * far HTMLParser::GetUnicodeString( int ):
0EFE    53                        PUSH        BX 
0EFF    51                        PUSH        CX 
0F00    55                        PUSH        BP 
0F01    89 E5                     MOV         BP,SP 
0F03    50                        PUSH        AX 
0F04    89 C2                     MOV         DX,AX 
0F06    31 C9                     XOR         CX,CX 
0F08    31 DB                     XOR         BX,BX 
0F0A    E8 00 00                  CALL        int far UnicodeToCP1251( int ) 
0F0D    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0F10    85 C0                     TEST        AX,AX 
0F12    7C 23                     JL          L$154 
0F14    B1 07                     MOV         CL,0x07 
0F16    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0F1A    D2 E8                     SHR         AL,CL 
0F1C    84 C0                     TEST        AL,AL 
0F1E    74 0D                     JE          L$153 
0F20    89 D0                     MOV         AX,DX 
0F22    E8 00 00                  CALL        char const far * far GetCyrillicTransliteration( int ) 
0F25    85 D2                     TEST        DX,DX 
0F27    75 59                     JNE         L$159 
0F29    85 C0                     TEST        AX,AX 
0F2B    75 55                     JNE         L$159 
0F2D                          L$153:
0F2D    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0F30    30 E4                     XOR         AH,AH 
0F32    E8 00 00                  CALL        char const far * far GetSingleByteString( char unsigned ) 
0F35    EB 4B                     JMP         L$159 
0F37                          L$154:
0F37    81 FA 80 00               CMP         DX,0x0080 
0F3B    7C 11                     JL          L$155 
0F3D    81 FA FF 00               CMP         DX,0x00ff 
0F41    7F 0B                     JG          L$155 
0F43    B9 00 00                  MOV         CX,offset TextEncodingPage far UTF8_Latin1Supplement 
0F46    8C D3                     MOV         BX,SS 
0F48    81 EA 80 00               SUB         DX,0x0080 
0F4C    EB 15                     JMP         L$156 
0F4E                          L$155:
0F4E    81 FA 00 01               CMP         DX,0x0100 
0F52    7C 0F                     JL          L$156 
0F54    81 FA 7F 01               CMP         DX,0x017f 
0F58    7F 09                     JG          L$156 
0F5A    B9 00 00                  MOV         CX,offset TextEncodingPage far UTF8_LatinExtendedA 
0F5D    8C D3                     MOV         BX,SS 
0F5F    81 EA 00 01               SUB         DX,0x0100 
0F63                          L$156:
0F63    85 DB                     TEST        BX,BX 
0F65    75 04                     JNE         L$157 
0F67    85 C9                     TEST        CX,CX 
0F69    74 11                     JE          L$158 
0F6B                          L$157:
0F6B    D1 E2                     SHL         DX,0x01 
0F6D    D1 E2                     SHL         DX,0x01 
0F6F    8E DB                     MOV         DS,BX 
0F71    89 CB                     MOV         BX,CX 
0F73    01 D3                     ADD         BX,DX 
0F75    8B 07                     MOV         AX,word ptr [BX] 
0F77    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0F7A    EB 06                     JMP         L$159 
0F7C                          L$158:
0F7C    B8 6D 02                  MOV         AX,offset L$484 
0F7F    BA 00 00                  MOV         DX,Parser_DATA2 
0F82                          L$159:
0F82    89 EC                     MOV         SP,BP 
0F84    5D                        POP         BP 
0F85    59                        POP         CX 
0F86    5B                        POP         BX 
0F87    CB                        RETF        

Routine Size: 138 bytes,    Routine Base: Parser_TEXT + 0EFE

0F88                          void far HTMLParser::ReplaceAmpersandEscapeSequences( char far *, bool ):
0F88    51                        PUSH        CX 
0F89    56                        PUSH        SI 
0F8A    57                        PUSH        DI 
0F8B    55                        PUSH        BP 
0F8C    89 E5                     MOV         BP,SP 
0F8E    83 EC 20                  SUB         SP,0x0020 
0F91    89 C6                     MOV         SI,AX 
0F93    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0F96    88 5E FC                  MOV         byte ptr -0x4[BP],BL 
0F99                          L$160:
0F99    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0F9C    8A 04                     MOV         AL,byte ptr [SI] 
0F9E    84 C0                     TEST        AL,AL 
0FA0    74 3A                     JE          L$163 
0FA2    3C 26                     CMP         AL,0x26 
0FA4    75 39                     JNE         L$164 
0FA6    31 D2                     XOR         DX,DX 
0FA8    46                        INC         SI 
0FA9                          L$161:
0FA9    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0FAC    89 F3                     MOV         BX,SI 
0FAE    01 D3                     ADD         BX,DX 
0FB0    8A 07                     MOV         AL,byte ptr [BX] 
0FB2    84 C0                     TEST        AL,AL 
0FB4    74 11                     JE          L$162 
0FB6    3C 3B                     CMP         AL,0x3b 
0FB8    74 0D                     JE          L$162 
0FBA    30 E4                     XOR         AH,AH 
0FBC    0E                        PUSH        CS 
0FBD    E8 21 02                  CALL        bool far HTMLParser::IsWhiteSpace( char ) 
0FC0    84 C0                     TEST        AL,AL 
0FC2    75 03                     JNE         L$162 
0FC4    42                        INC         DX 
0FC5    EB E2                     JMP         L$161 
0FC7                          L$162:
0FC7    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0FCA    89 F3                     MOV         BX,SI 
0FCC    01 D3                     ADD         BX,DX 
0FCE    80 3F 3B                  CMP         byte ptr [BX],0x3b 
0FD1    75 0F                     JNE         L$165 
0FD3    89 F0                     MOV         AX,SI 
0FD5    01 D0                     ADD         AX,DX 
0FD7    8C D9                     MOV         CX,DS 
0FD9    40                        INC         AX 
0FDA    EB 0C                     JMP         L$166 
0FDC                          L$163:
0FDC    E9 03 05                  JMP         L$238 
0FDF                          L$164:
0FDF    E9 FB 01                  JMP         L$190 
0FE2                          L$165:
0FE2    8C D9                     MOV         CX,DS 
0FE4    89 F0                     MOV         AX,SI 
0FE6    01 D0                     ADD         AX,DX 
0FE8                          L$166:
0FE8    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0FEB    89 4E EE                  MOV         word ptr -0x12[BP],CX 
0FEE    85 D2                     TEST        DX,DX 
0FF0    7E 58                     JLE         L$170 
0FF2    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0FF5    80 3C 23                  CMP         byte ptr [SI],0x23 
0FF8    75 53                     JNE         L$171 
0FFA    8A 44 01                  MOV         AL,byte ptr 0x1[SI] 
0FFD    3C 78                     CMP         AL,0x78 
0FFF    74 04                     JE          L$167 
1001    3C 58                     CMP         AL,0x58 
1003    75 15                     JNE         L$168 
1005                          L$167:
1005    B8 10 00                  MOV         AX,0x0010 
1008    50                        PUSH        AX 
1009    8D 44 02                  LEA         AX,0x2[SI] 
100C    31 DB                     XOR         BX,BX 
100E    31 C9                     XOR         CX,CX 
1010    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
1013    9A 00 00 00 00            CALL        strtol_ 
1018    EB 0A                     JMP         L$169 
101A                          L$168:
101A    8D 44 01                  LEA         AX,0x1[SI] 
101D    8C DA                     MOV         DX,DS 
101F    9A 00 00 00 00            CALL        atoi_ 
1024                          L$169:
1024    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1027    4E                        DEC         SI 
1028    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
102B    3D 20 00                  CMP         AX,0x0020 
102E    7E 1F                     JLE         L$172 
1030    3D 80 00                  CMP         AX,0x0080 
1033    7D 1A                     JGE         L$172 
1035    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1038    88 04                     MOV         byte ptr [SI],AL 
103A    8D 44 01                  LEA         AX,0x1[SI] 
103D    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
1040    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
1043    8C DA                     MOV         DX,DS 
1045    9A 00 00 00 00            CALL        strcpy_ 
104A                          L$170:
104A    E9 90 01                  JMP         L$190 
104D                          L$171:
104D    EB 35                     JMP         L$173 
104F                          L$172:
104F    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1052    0E                        PUSH        CS 
1053    E8 00 00                  CALL        char const far * far HTMLParser::GetUnicodeString( int ) 
1056    89 C3                     MOV         BX,AX 
1058    89 D1                     MOV         CX,DX 
105A    9A 00 00 00 00            CALL        strlen_ 
105F    89 C7                     MOV         DI,AX 
1061    50                        PUSH        AX 
1062    89 F0                     MOV         AX,SI 
1064    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
1067    9A 00 00 00 00            CALL        memcpy_ 
106C    89 F0                     MOV         AX,SI 
106E    01 F8                     ADD         AX,DI 
1070    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
1073    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
1076    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
1079    9A 00 00 00 00            CALL        strcpy_ 
107E    8D 45 FF                  LEA         AX,-0x1[DI] 
1081    E9 57 01                  JMP         L$189 
1084                          L$173:
1084    C7 46 F8 FF FF            MOV         word ptr -0x8[BP],0xffff 
1089    C7 46 F2 00 00            MOV         word ptr -0xe[BP],0x0000 
108E    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1091    B5 01                     MOV         CH,0x01 
1093    EB 09                     JMP         L$175 
1095                          L$174:
1095    FF 46 F2                  INC         word ptr -0xe[BP] 
1098    83 7E F2 67               CMP         word ptr -0xe[BP],0x0067 
109C    73 48                     JAE         L$179 
109E                          L$175:
109E    B1 03                     MOV         CL,0x03 
10A0    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
10A3    D3 E3                     SHL         BX,CL 
10A5    36 8B 87 00 00            MOV         AX,word ptr SS:char const far * far ampersandEscapeSequences[][BX] 
10AA    89 46 EA                  MOV         word ptr -0x16[BP],AX 
10AD    36 8E 9F 02 00            MOV         DS,word ptr SS:char const far * far ampersandEscapeSequences[]+0x2[BX] 
10B2    31 C0                     XOR         AX,AX 
10B4    EB 01                     JMP         L$177 
10B6                          L$176:
10B6    40                        INC         AX 
10B7                          L$177:
10B7    39 D0                     CMP         AX,DX 
10B9    7D 17                     JGE         L$178 
10BB    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
10BE    01 C3                     ADD         BX,AX 
10C0    80 3F 00                  CMP         byte ptr [BX],0x00 
10C3    74 D0                     JE          L$174 
10C5    89 F7                     MOV         DI,SI 
10C7    01 C7                     ADD         DI,AX 
10C9    26 8A 0D                  MOV         CL,byte ptr ES:[DI] 
10CC    3A 0F                     CMP         CL,byte ptr [BX] 
10CE    75 C5                     JNE         L$174 
10D0    EB E4                     JMP         L$176 
10D2                          L$178:
10D2    84 ED                     TEST        CH,CH 
10D4    74 BF                     JE          L$174 
10D6    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
10D9    01 D3                     ADD         BX,DX 
10DB    80 3F 00                  CMP         byte ptr [BX],0x00 
10DE    75 B5                     JNE         L$174 
10E0    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
10E3    89 46 F8                  MOV         word ptr -0x8[BP],AX 
10E6                          L$179:
10E6    83 7E F8 FF               CMP         word ptr -0x8[BP],0xffff 
10EA    75 2F                     JNE         L$182 
10EC    C7 46 F6 00 00            MOV         word ptr -0xa[BP],0x0000 
10F1    EB 09                     JMP         L$181 
10F3                          L$180:
10F3    FF 46 F6                  INC         word ptr -0xa[BP] 
10F6    83 7E F6 67               CMP         word ptr -0xa[BP],0x0067 
10FA    73 1F                     JAE         L$182 
10FC                          L$181:
10FC    B1 03                     MOV         CL,0x03 
10FE    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
1101    D3 E3                     SHL         BX,CL 
1103    36 8B 87 00 00            MOV         AX,word ptr SS:char const far * far ampersandEscapeSequences[][BX] 
1108    89 46 E8                  MOV         word ptr -0x18[BP],AX 
110B    36 8B 87 02 00            MOV         AX,word ptr SS:char const far * far ampersandEscapeSequences[]+0x2[BX] 
1110    89 46 EC                  MOV         word ptr -0x14[BP],AX 
1113    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
1117    31 C9                     XOR         CX,CX 
1119    EB 03                     JMP         L$184 
111B                          L$182:
111B    EB 61                     JMP         L$187 
111D                          L$183:
111D    41                        INC         CX 
111E                          L$184:
111E    39 D1                     CMP         CX,DX 
1120    7D 40                     JGE         L$185 
1122    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1125    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
1128    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
112B    01 CB                     ADD         BX,CX 
112D    8E D8                     MOV         DS,AX 
112F    80 3F 00                  CMP         byte ptr [BX],0x00 
1132    74 BF                     JE          L$180 
1134    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1137    89 F7                     MOV         DI,SI 
1139    01 CF                     ADD         DI,CX 
113B    8A 05                     MOV         AL,byte ptr [DI] 
113D    88 46 E2                  MOV         byte ptr -0x1e[BP],AL 
1140    C6 46 E3 00               MOV         byte ptr -0x1d[BP],0x00 
1144    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1147    9A 00 00 00 00            CALL        tolower_ 
114C    89 C7                     MOV         DI,AX 
114E    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
1151    8A 1F                     MOV         BL,byte ptr [BX] 
1153    30 FF                     XOR         BH,BH 
1155    89 D8                     MOV         AX,BX 
1157    9A 00 00 00 00            CALL        tolower_ 
115C    39 C7                     CMP         DI,AX 
115E    75 93                     JNE         L$180 
1160    EB BB                     JMP         L$183 
1162                          L$185:
1162    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
1166    74 8B                     JE          L$180 
1168    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
116B    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
116E    01 D3                     ADD         BX,DX 
1170    80 3F 00                  CMP         byte ptr [BX],0x00 
1173    74 03                     JE          L$186 
1175    E9 7B FF                  JMP         L$180 
1178                          L$186:
1178    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
117B    89 46 F8                  MOV         word ptr -0x8[BP],AX 
117E                          L$187:
117E    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1181    3D FF FF                  CMP         AX,0xffff 
1184    74 57                     JE          L$190 
1186    B1 03                     MOV         CL,0x03 
1188    89 C3                     MOV         BX,AX 
118A    D3 E3                     SHL         BX,CL 
118C    36 8B 87 04 00            MOV         AX,word ptr SS:char const far * far ampersandEscapeSequences[]+0x4[BX] 
1191    89 46 E0                  MOV         word ptr -0x20[BP],AX 
1194    36 8B 8F 06 00            MOV         CX,word ptr SS:char const far * far ampersandEscapeSequences[]+0x6[BX] 
1199    4E                        DEC         SI 
119A    89 CA                     MOV         DX,CX 
119C    9A 00 00 00 00            CALL        strlen_ 
11A1    89 C7                     MOV         DI,AX 
11A3    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
11A6    50                        PUSH        AX 
11A7    8B 5E E0                  MOV         BX,word ptr -0x20[BP] 
11AA    89 F0                     MOV         AX,SI 
11AC    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
11AF    9A 00 00 00 00            CALL        memcpy_ 
11B4    89 F0                     MOV         AX,SI 
11B6    01 F8                     ADD         AX,DI 
11B8    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
11BB    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
11BE    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
11C1    9A 00 00 00 00            CALL        strcpy_ 
11C6    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
11CA    74 0B                     JE          L$188 
11CC    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
11CF    80 3C 1F                  CMP         byte ptr [SI],0x1f 
11D2    75 03                     JNE         L$188 
11D4    C6 04 20                  MOV         byte ptr [SI],0x20 
11D7                          L$188:
11D7    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
11DA    48                        DEC         AX 
11DB                          L$189:
11DB    01 C6                     ADD         SI,AX 
11DD                          L$190:
11DD    46                        INC         SI 
11DE    E9 B8 FD                  JMP         L$160 

Routine Size: 601 bytes,    Routine Base: Parser_TEXT + 0F88

11E1                          bool far HTMLParser::IsWhiteSpace( char ):
11E1    3C 20                     CMP         AL,0x20 
11E3    74 0C                     JE          L$191 
11E5    3C 0A                     CMP         AL,0x0a 
11E7    74 08                     JE          L$191 
11E9    3C 09                     CMP         AL,0x09 
11EB    74 04                     JE          L$191 
11ED    3C 0D                     CMP         AL,0x0d 
11EF    75 03                     JNE         L$192 
11F1                          L$191:
11F1    B0 01                     MOV         AL,0x01 
11F3    CB                        RETF        
11F4                          L$192:
11F4    30 C0                     XOR         AL,AL 
11F6    CB                        RETF        

Routine Size: 22 bytes,    Routine Base: Parser_TEXT + 11E1

11F7                          void far HTMLParser::Write( char const far * ):
11F7    56                        PUSH        SI 
11F8    57                        PUSH        DI 
11F9    89 C7                     MOV         DI,AX 
11FB    89 D6                     MOV         SI,DX 
11FD    89 D8                     MOV         AX,BX 
11FF    89 CA                     MOV         DX,CX 
1201    9A 00 00 00 00            CALL        strlen_ 
1206    50                        PUSH        AX 
1207    89 F8                     MOV         AX,DI 
1209    89 F2                     MOV         DX,SI 
120B    0E                        PUSH        CS 
120C    E8 00 00                  CALL        void far HTMLParser::Parse( char far *, int unsigned ) 
120F    5F                        POP         DI 
1210    5E                        POP         SI 
1211    CB                        RETF        

Routine Size: 27 bytes,    Routine Base: Parser_TEXT + 11F7

1212                          void far HTMLParser::Parse( char far *, int unsigned ):
1212    56                        PUSH        SI 
1213    57                        PUSH        DI 
1214    55                        PUSH        BP 
1215    89 E5                     MOV         BP,SP 
1217    83 EC 0E                  SUB         SP,0x000e 
121A    89 C6                     MOV         SI,AX 
121C    89 56 F4                  MOV         word ptr -0xc[BP],DX 
121F    89 5E F8                  MOV         word ptr -0x8[BP],BX 
1222    89 4E FA                  MOV         word ptr -0x6[BP],CX 
1225    E9 84 00                  JMP         L$202 
1228                          L$193:
1228    80 BC 26 0A 00            CMP         byte ptr 0xa26[SI],0x00 
122D    75 60                     JNE         L$198 
122F    C6 84 26 0A 01            MOV         byte ptr 0xa26[SI],0x01 
1234    C7 84 2A 0A 00 00         MOV         word ptr 0xa2a[SI],0x0000 
123A    C7 84 2C 0A 00 00         MOV         word ptr 0xa2c[SI],0x0000 
1240    88 C4                     MOV         AH,AL 
1242    80 E4 E0                  AND         AH,0xe0 
1245    80 FC C0                  CMP         AH,0xc0 
1248    75 16                     JNE         L$195 
124A    C7 84 28 0A 02 00         MOV         word ptr 0xa28[SI],0x0002 
1250    24 1F                     AND         AL,0x1f 
1252                          L$194:
1252    30 E4                     XOR         AH,AH 
1254    89 84 2A 0A               MOV         word ptr 0xa2a[SI],AX 
1258    C7 84 2C 0A 00 00         MOV         word ptr 0xa2c[SI],0x0000 
125E    EB 31                     JMP         L$199 
1260                          L$195:
1260    88 C4                     MOV         AH,AL 
1262    80 E4 F0                  AND         AH,0xf0 
1265    80 FC E0                  CMP         AH,0xe0 
1268    75 0A                     JNE         L$196 
126A    C7 84 28 0A 03 00         MOV         word ptr 0xa28[SI],0x0003 
1270    24 0F                     AND         AL,0x0f 
1272    EB DE                     JMP         L$194 
1274                          L$196:
1274    88 C4                     MOV         AH,AL 
1276    80 E4 F8                  AND         AH,0xf8 
1279    80 FC F0                  CMP         AH,0xf0 
127C    75 0A                     JNE         L$197 
127E    C7 84 28 0A 04 00         MOV         word ptr 0xa28[SI],0x0004 
1284    24 07                     AND         AL,0x07 
1286    EB CA                     JMP         L$194 
1288                          L$197:
1288    C6 84 26 0A 00            MOV         byte ptr 0xa26[SI],0x00 
128D    EB 1D                     JMP         L$202 
128F                          L$198:
128F    EB 3B                     JMP         L$203 
1291                          L$199:
1291    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
1294    80 BC 26 0A 00            CMP         byte ptr 0xa26[SI],0x00 
1299    74 11                     JE          L$202 
129B    FF 8C 28 0A               DEC         word ptr 0xa28[SI] 
129F                          L$200:
129F    B9 06 00                  MOV         CX,0x0006 
12A2                          L$201:
12A2    D1 A4 2A 0A               SHL         word ptr 0xa2a[SI],0x01 
12A6    D1 94 2C 0A               RCL         word ptr 0xa2c[SI],0x01 
12AA    E2 F6                     LOOP        L$201 
12AC                          L$202:
12AC    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
12B0    74 62                     JE          L$207 
12B2    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
12B6    84 C0                     TEST        AL,AL 
12B8    75 5A                     JNE         L$207 
12BA    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
12BD    8A 07                     MOV         AL,byte ptr [BX] 
12BF    FF 46 F8                  INC         word ptr -0x8[BP] 
12C2    FF 4E 0A                  DEC         word ptr 0xa[BP] 
12C5    3C 7F                     CMP         AL,0x7f 
12C7    77 62                     JA          L$209 
12C9    E9 4E 01                  JMP         L$232 
12CC                          L$203:
12CC    24 3F                     AND         AL,0x3f 
12CE    09 84 2A 0A               OR          word ptr 0xa2a[SI],AX 
12D2    FF 8C 28 0A               DEC         word ptr 0xa28[SI] 
12D6    8B 84 28 0A               MOV         AX,word ptr 0xa28[SI] 
12DA    85 C0                     TEST        AX,AX 
12DC    75 C1                     JNE         L$200 
12DE    88 84 26 0A               MOV         byte ptr 0xa26[SI],AL 
12E2    8B 84 2A 0A               MOV         AX,word ptr 0xa2a[SI] 
12E6    0E                        PUSH        CS 
12E7    E8 00 00                  CALL        char const far * far HTMLParser::GetUnicodeString( int ) 
12EA    89 C7                     MOV         DI,AX 
12EC    89 56 FC                  MOV         word ptr -0x4[BP],DX 
12EF    EB 0E                     JMP         L$205 
12F1                          L$204:
12F1    88 C3                     MOV         BL,AL 
12F3    30 FF                     XOR         BH,BH 
12F5    89 F0                     MOV         AX,SI 
12F7    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
12FA    0E                        PUSH        CS 
12FB    E8 00 00                  CALL        void far HTMLParser::ParseChar( char ) 
12FE    47                        INC         DI 
12FF                          L$205:
12FF    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
1302    85 C0                     TEST        AX,AX 
1304    75 04                     JNE         L$206 
1306    85 FF                     TEST        DI,DI 
1308    74 A2                     JE          L$202 
130A                          L$206:
130A    8E D8                     MOV         DS,AX 
130C    8A 05                     MOV         AL,byte ptr [DI] 
130E    84 C0                     TEST        AL,AL 
1310    75 DF                     JNE         L$204 
1312    EB 98                     JMP         L$202 
1314                          L$207:
1314    E9 19 01                  JMP         L$233 
1317                          L$208:
1317    30 E4                     XOR         AH,AH 
1319    89 C3                     MOV         BX,AX 
131B    D1 E3                     SHL         BX,0x01 
131D    D1 E3                     SHL         BX,0x01 
131F    36 8B BF 00 FE            MOV         DI,word ptr SS:TextEncodingPage far ISO_8859_1_Encoding-0x200[BX] 
1324    36 8B 8F 02 FE            MOV         CX,word ptr SS:TextEncodingPage far ISO_8859_1_Encoding-0x1fe[BX] 
1329    EB 11                     JMP         L$211 
132B                          L$209:
132B    E9 BE 00                  JMP         L$227 
132E                          L$210:
132E    88 C3                     MOV         BL,AL 
1330    30 FF                     XOR         BH,BH 
1332    89 F0                     MOV         AX,SI 
1334    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1337    0E                        PUSH        CS 
1338    E8 00 00                  CALL        void far HTMLParser::ParseChar( char ) 
133B    47                        INC         DI 
133C                          L$211:
133C    85 C9                     TEST        CX,CX 
133E    75 07                     JNE         L$213 
1340    85 FF                     TEST        DI,DI 
1342    75 03                     JNE         L$213 
1344                          L$212:
1344    E9 65 FF                  JMP         L$202 
1347                          L$213:
1347    8E D9                     MOV         DS,CX 
1349    8A 05                     MOV         AL,byte ptr [DI] 
134B    84 C0                     TEST        AL,AL 
134D    75 DF                     JNE         L$210 
134F    EB F3                     JMP         L$212 
1351                          L$214:
1351    30 E4                     XOR         AH,AH 
1353    89 C3                     MOV         BX,AX 
1355    D1 E3                     SHL         BX,0x01 
1357    D1 E3                     SHL         BX,0x01 
1359    36 8B BF 00 FE            MOV         DI,word ptr SS:TextEncodingPage far ISO_8859_2_Encoding-0x200[BX] 
135E    36 8B 87 02 FE            MOV         AX,word ptr SS:TextEncodingPage far ISO_8859_2_Encoding-0x1fe[BX] 
1363    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1366    EB 0E                     JMP         L$216 
1368                          L$215:
1368    88 C3                     MOV         BL,AL 
136A    30 FF                     XOR         BH,BH 
136C    89 F0                     MOV         AX,SI 
136E    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1371    0E                        PUSH        CS 
1372    E8 00 00                  CALL        void far HTMLParser::ParseChar( char ) 
1375    47                        INC         DI 
1376                          L$216:
1376    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1379    85 C0                     TEST        AX,AX 
137B    75 04                     JNE         L$217 
137D    85 FF                     TEST        DI,DI 
137F    74 C3                     JE          L$212 
1381                          L$217:
1381    8E D8                     MOV         DS,AX 
1383    8A 05                     MOV         AL,byte ptr [DI] 
1385    84 C0                     TEST        AL,AL 
1387    75 DF                     JNE         L$215 
1389    EB B9                     JMP         L$212 
138B                          L$218:
138B    30 E4                     XOR         AH,AH 
138D    E8 00 00                  CALL        char const far * far GetCP1251String( char unsigned ) 
1390    89 C7                     MOV         DI,AX 
1392    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1395    EB 0E                     JMP         L$220 
1397                          L$219:
1397    88 C3                     MOV         BL,AL 
1399    30 FF                     XOR         BH,BH 
139B    89 F0                     MOV         AX,SI 
139D    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
13A0    0E                        PUSH        CS 
13A1    E8 00 00                  CALL        void far HTMLParser::ParseChar( char ) 
13A4    47                        INC         DI 
13A5                          L$220:
13A5    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
13A8    85 C0                     TEST        AX,AX 
13AA    75 04                     JNE         L$221 
13AC    85 FF                     TEST        DI,DI 
13AE    74 94                     JE          L$212 
13B0                          L$221:
13B0    8E D8                     MOV         DS,AX 
13B2    8A 05                     MOV         AL,byte ptr [DI] 
13B4    84 C0                     TEST        AL,AL 
13B6    75 DF                     JNE         L$219 
13B8    EB 8A                     JMP         L$212 
13BA                          L$222:
13BA    30 E4                     XOR         AH,AH 
13BC    E8 00 00                  CALL        char const far * far GetCP866String( char unsigned ) 
13BF    89 C7                     MOV         DI,AX 
13C1    89 56 F2                  MOV         word ptr -0xe[BP],DX 
13C4    EB 0E                     JMP         L$224 
13C6                          L$223:
13C6    88 C3                     MOV         BL,AL 
13C8    30 FF                     XOR         BH,BH 
13CA    89 F0                     MOV         AX,SI 
13CC    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
13CF    0E                        PUSH        CS 
13D0    E8 00 00                  CALL        void far HTMLParser::ParseChar( char ) 
13D3    47                        INC         DI 
13D4                          L$224:
13D4    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
13D7    85 C0                     TEST        AX,AX 
13D9    75 07                     JNE         L$226 
13DB    85 FF                     TEST        DI,DI 
13DD    75 03                     JNE         L$226 
13DF                          L$225:
13DF    E9 CA FE                  JMP         L$202 
13E2                          L$226:
13E2    8E D8                     MOV         DS,AX 
13E4    8A 05                     MOV         AL,byte ptr [DI] 
13E6    84 C0                     TEST        AL,AL 
13E8    75 DC                     JNE         L$223 
13EA    EB F3                     JMP         L$225 
13EC                          L$227:
13EC    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
13EF    8A A4 2E 0A               MOV         AH,byte ptr 0xa2e[SI] 
13F3    80 FC 02                  CMP         AH,0x02 
13F6    72 11                     JB          L$229 
13F8    77 03                     JA          L$228 
13FA    E9 54 FF                  JMP         L$214 
13FD                          L$228:
13FD    80 FC 04                  CMP         AH,0x04 
1400    74 B8                     JE          L$222 
1402    80 FC 03                  CMP         AH,0x03 
1405    74 84                     JE          L$218 
1407    EB D6                     JMP         L$225 
1409                          L$229:
1409    80 FC 01                  CMP         AH,0x01 
140C    75 03                     JNE         L$230 
140E    E9 06 FF                  JMP         L$208 
1411                          L$230:
1411    84 E4                     TEST        AH,AH 
1413    75 03                     JNE         L$231 
1415    E9 10 FE                  JMP         L$193 
1418                          L$231:
1418    EB C5                     JMP         L$225 
141A                          L$232:
141A    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
141D    C6 84 26 0A 00            MOV         byte ptr 0xa26[SI],0x00 
1422    30 E4                     XOR         AH,AH 
1424    89 C3                     MOV         BX,AX 
1426    89 F0                     MOV         AX,SI 
1428    8C DA                     MOV         DX,DS 
142A    0E                        PUSH        CS 
142B    E8 00 00                  CALL        void far HTMLParser::ParseChar( char ) 
142E    EB AF                     JMP         L$225 
1430                          L$233:
1430    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
1434    84 C0                     TEST        AL,AL 
1436    74 43                     JE          L$234 
1438    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
143B    83 BC 24 0A 00            CMP         word ptr 0xa24[SI],0x0000 
1440    7C 39                     JL          L$234 
1442    31 C0                     XOR         AX,AX 
1444    50                        PUSH        AX 
1445    C5 1C                     LDS         BX,dword ptr [SI] 
1447    8B 87 46 02               MOV         AX,word ptr 0x246[BX] 
144B    8B 97 48 02               MOV         DX,word ptr 0x248[BX] 
144F    05 22 1D                  ADD         AX,0x1d22 
1452    BB 6F 02                  MOV         BX,offset L$485 
1455    B9 00 00                  MOV         CX,Parser_DATA2 
1458    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
145D    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
1460    C7 84 06 0A 00 00         MOV         word ptr 0xa06[SI],0x0000 
1466    C6 44 05 00               MOV         byte ptr 0x5[SI],0x00 
146A    89 F0                     MOV         AX,SI 
146C    8C DA                     MOV         DX,DS 
146E    0E                        PUSH        CS 
146F    E8 00 00                  CALL        void far HTMLParser::UnwindContextStack() 
1472    89 F0                     MOV         AX,SI 
1474    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1477    0E                        PUSH        CS 
1478    E8 00 00                  CALL        void far HTMLParser::Finish() 
147B                          L$234:
147B    89 EC                     MOV         SP,BP 
147D                          L$235:
147D    5D                        POP         BP 
147E    5F                        POP         DI 
147F    5E                        POP         SI 
1480    CA 02 00                  RETF        0x0002 

Routine Size: 625 bytes,    Routine Base: Parser_TEXT + 1212

1483                          void far HTMLParser::SetTextEncoding( TextEncoding::Type ):
1483    56                        PUSH        SI 
1484    89 C6                     MOV         SI,AX 
1486    8E DA                     MOV         DS,DX 
1488    88 9C 2E 0A               MOV         byte ptr 0xa2e[SI],BL 
148C    C6 84 26 0A 00            MOV         byte ptr 0xa26[SI],0x00 
1491    5E                        POP         SI 
1492    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: Parser_TEXT + 1483

1493                          void far HTMLParser::PushPreFormatted():
1493    53                        PUSH        BX 
1494    89 C3                     MOV         BX,AX 
1496    8E DA                     MOV         DS,DX 
1498    FF 87 30 0A               INC         word ptr 0xa30[BX] 
149C    5B                        POP         BX 
149D    CB                        RETF        

Routine Size: 11 bytes,    Routine Base: Parser_TEXT + 1493

149E                          void far HTMLParser::PopPreFormatted():
149E    53                        PUSH        BX 
149F    89 C3                     MOV         BX,AX 
14A1    8E DA                     MOV         DS,DX 
14A3    83 BF 30 0A 00            CMP         word ptr 0xa30[BX],0x0000 
14A8    76 04                     JBE         L$236 
14AA    FF 8F 30 0A               DEC         word ptr 0xa30[BX] 
14AE                          L$236:
14AE    5B                        POP         BX 
14AF    CB                        RETF        

Routine Size: 18 bytes,    Routine Base: Parser_TEXT + 149E

14B0                          void far HTMLParser::ParseChar( char ):
14B0    51                        PUSH        CX 
14B1    56                        PUSH        SI 
14B2    57                        PUSH        DI 
14B3    55                        PUSH        BP 
14B4    89 E5                     MOV         BP,SP 
14B6    83 EC 08                  SUB         SP,0x0008 
14B9    89 C6                     MOV         SI,AX 
14BB    89 56 FC                  MOV         word ptr -0x4[BP],DX 
14BE    88 D9                     MOV         CL,BL 
14C0    8E DA                     MOV         DS,DX 
14C2    8A 44 04                  MOV         AL,byte ptr 0x4[SI] 
14C5    3C 02                     CMP         AL,0x02 
14C7    72 3F                     JB          L$243 
14C9    76 40                     JBE         L$244 
14CB    3C 06                     CMP         AL,0x06 
14CD    74 3F                     JE          L$245 
14CF    3C 04                     CMP         AL,0x04 
14D1    74 3E                     JE          L$246 
14D3    3C 03                     CMP         AL,0x03 
14D5    74 3D                     JE          L$247 
14D7    EB 09                     JMP         L$238 
14D9                          L$237:
14D9    80 FB 3C                  CMP         BL,0x3c 
14DC    75 0B                     JNE         L$240 
14DE    C6 44 04 01               MOV         byte ptr 0x4[SI],0x01 
14E2                          L$238:
14E2    89 EC                     MOV         SP,BP 
14E4    5D                        POP         BP 
14E5                          L$239:
14E5    5F                        POP         DI 
14E6    5E                        POP         SI 
14E7    59                        POP         CX 
14E8    CB                        RETF        
14E9                          L$240:
14E9    80 FB 26                  CMP         BL,0x26 
14EC    75 29                     JNE         L$248 
14EE    C6 44 04 03               MOV         byte ptr 0x4[SI],0x03 
14F2    8B 84 06 0A               MOV         AX,word ptr 0xa06[SI] 
14F6    89 84 08 0A               MOV         word ptr 0xa08[SI],AX 
14FA    88 D8                     MOV         AL,BL 
14FC    30 E4                     XOR         AH,AH 
14FE    89 C3                     MOV         BX,AX 
1500                          L$241:
1500    89 F0                     MOV         AX,SI 
1502                          L$242:
1502    0E                        PUSH        CS 
1503    E8 00 00                  CALL        void far HTMLParser::AppendTextBuffer( char ) 
1506    EB DA                     JMP         L$238 
1508                          L$243:
1508    E9 75 02                  JMP         L$280 
150B                          L$244:
150B    E9 BA 00                  JMP         L$257 
150E                          L$245:
150E    E9 DE 01                  JMP         L$270 
1511                          L$246:
1511    E9 98 01                  JMP         L$265 
1514                          L$247:
1514    E9 37 01                  JMP         L$263 
1517                          L$248:
1517    8B 84 30 0A               MOV         AX,word ptr 0xa30[SI] 
151B    85 C0                     TEST        AX,AX 
151D    75 29                     JNE         L$249 
151F    88 D8                     MOV         AL,BL 
1521    0E                        PUSH        CS 
1522    E8 BC FC                  CALL        bool far HTMLParser::IsWhiteSpace( char ) 
1525    84 C0                     TEST        AL,AL 
1527    74 5B                     JE          L$253 
1529    B1 20                     MOV         CL,0x20 
152B    8E DA                     MOV         DS,DX 
152D    8B 84 06 0A               MOV         AX,word ptr 0xa06[SI] 
1531    85 C0                     TEST        AX,AX 
1533    74 AD                     JE          L$238 
1535    89 C3                     MOV         BX,AX 
1537    01 F3                     ADD         BX,SI 
1539    8A 47 04                  MOV         AL,byte ptr 0x4[BX] 
153C    30 E4                     XOR         AH,AH 
153E    0E                        PUSH        CS 
153F    E8 9F FC                  CALL        bool far HTMLParser::IsWhiteSpace( char ) 
1542    84 C0                     TEST        AL,AL 
1544    75 9C                     JNE         L$238 
1546    EB 3C                     JMP         L$253 
1548                          L$249:
1548    80 FB 0A                  CMP         BL,0x0a 
154B    75 2F                     JNE         L$251 
154D    89 F0                     MOV         AX,SI 
154F    0E                        PUSH        CS 
1550    E8 00 00                  CALL        void far HTMLParser::FlushTextBuffer() 
1553    31 C0                     XOR         AX,AX 
1555    50                        PUSH        AX 
1556    31 C9                     XOR         CX,CX 
1558    31 DB                     XOR         BX,BX 
155A    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
155D    8C 56 F8                  MOV         word ptr -0x8[BP],SS 
1560    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1563    9A 00 00 00 00            CALL        BreakNode::Data far * far BreakNode::Construct( Allocator far &, int, bool, bool ) 
1568    89 D1                     MOV         CX,DX 
156A    89 F2                     MOV         DX,SI 
156C    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
156F    89 C3                     MOV         BX,AX 
1571    89 D0                     MOV         AX,DX 
1573    89 FA                     MOV         DX,DI 
1575                          L$250:
1575    0E                        PUSH        CS 
1576    E8 00 00                  CALL        void far HTMLParser::EmitNode( Node far * ) 
1579    E9 66 FF                  JMP         L$238 
157C                          L$251:
157C    80 FB 0D                  CMP         BL,0x0d 
157F    75 03                     JNE         L$253 
1581                          L$252:
1581    E9 5E FF                  JMP         L$238 
1584                          L$253:
1584    88 CB                     MOV         BL,CL 
1586    30 FF                     XOR         BH,BH 
1588                          L$254:
1588    89 F0                     MOV         AX,SI 
158A    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
158D    E9 72 FF                  JMP         L$242 
1590                          L$255:
1590    C6 44 04 00               MOV         byte ptr 0x4[SI],0x00 
1594    88 D8                     MOV         AL,BL 
1596    30 E4                     XOR         AH,AH 
1598    0E                        PUSH        CS 
1599    E8 45 FC                  CALL        bool far HTMLParser::IsWhiteSpace( char ) 
159C    84 C0                     TEST        AL,AL 
159E    74 0E                     JE          L$256 
15A0    BB 3C 00                  MOV         BX,0x003c 
15A3    89 F0                     MOV         AX,SI 
15A5    0E                        PUSH        CS 
15A6    E8 00 00                  CALL        void far HTMLParser::AppendTextBuffer( char ) 
15A9    BB 20 00                  MOV         BX,0x0020 
15AC    EB DA                     JMP         L$254 
15AE                          L$256:
15AE    89 F0                     MOV         AX,SI 
15B0    0E                        PUSH        CS 
15B1    E8 00 00                  CALL        void far HTMLParser::FlushTextBuffer() 
15B4    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
15B7    C6 44 04 02               MOV         byte ptr 0x4[SI],0x02 
15BB    88 D8                     MOV         AL,BL 
15BD    30 E4                     XOR         AH,AH 
15BF    89 C3                     MOV         BX,AX 
15C1    89 F0                     MOV         AX,SI 
15C3    8C DA                     MOV         DX,DS 
15C5    E9 3A FF                  JMP         L$242 
15C8                          L$257:
15C8    80 FB 3E                  CMP         BL,0x3e 
15CB    75 0F                     JNE         L$259 
15CD    89 F0                     MOV         AX,SI 
15CF    0E                        PUSH        CS 
15D0    E8 00 00                  CALL        void far HTMLParser::FlushTextBuffer() 
15D3    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
15D6                          L$258:
15D6    C6 44 04 00               MOV         byte ptr 0x4[SI],0x00 
15DA    EB A5                     JMP         L$252 
15DC                          L$259:
15DC    30 FF                     XOR         BH,BH 
15DE    89 F0                     MOV         AX,SI 
15E0    0E                        PUSH        CS 
15E1    E8 00 00                  CALL        void far HTMLParser::AppendTextBuffer( char ) 
15E4    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
15E7    83 BC 06 0A 03            CMP         word ptr 0xa06[SI],0x0003 
15EC    75 1C                     JNE         L$260 
15EE    80 7C 05 21               CMP         byte ptr 0x5[SI],0x21 
15F2    75 16                     JNE         L$260 
15F4    80 7C 06 2D               CMP         byte ptr 0x6[SI],0x2d 
15F8    75 10                     JNE         L$260 
15FA    80 7C 07 2D               CMP         byte ptr 0x7[SI],0x2d 
15FE    75 0A                     JNE         L$260 
1600    C6 44 04 04               MOV         byte ptr 0x4[SI],0x04 
1604    C7 84 06 0A 00 00         MOV         word ptr 0xa06[SI],0x0000 
160A                          L$260:
160A    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
160D    8D 9C 0A 0A               LEA         BX,0xa0a[SI] 
1611    C5 3F                     LDS         DI,dword ptr [BX] 
1613    8A 45 08                  MOV         AL,byte ptr 0x8[DI] 
1616    3C 04                     CMP         AL,0x04 
1618    74 03                     JE          L$262 
161A                          L$261:
161A    E9 C5 FE                  JMP         L$238 
161D                          L$262:
161D    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1620    83 BC 06 0A 07            CMP         word ptr 0xa06[SI],0x0007 
1625    72 F3                     JB          L$261 
1627    B8 07 00                  MOV         AX,0x0007 
162A    50                        PUSH        AX 
162B    8D 44 05                  LEA         AX,0x5[SI] 
162E    BB 8A 02                  MOV         BX,offset L$486 
1631    B9 00 00                  MOV         CX,Parser_DATA2 
1634    8C DA                     MOV         DX,DS 
1636    9A 00 00 00 00            CALL        strnicmp_ 
163B    85 C0                     TEST        AX,AX 
163D    74 DB                     JE          L$261 
163F    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1642    C7 84 06 0A 00 00         MOV         word ptr 0xa06[SI],0x0000 
1648    C6 44 05 00               MOV         byte ptr 0x5[SI],0x00 
164C    EB 88                     JMP         L$258 
164E                          L$263:
164E    88 5E FA                  MOV         byte ptr -0x6[BP],BL 
1651    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
1655    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
1658    89 F0                     MOV         AX,SI 
165A    0E                        PUSH        CS 
165B    E8 00 00                  CALL        void far HTMLParser::AppendTextBuffer( char ) 
165E    80 F9 3B                  CMP         CL,0x3b 
1661    74 0B                     JE          L$264 
1663    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1666    0E                        PUSH        CS 
1667    E8 77 FB                  CALL        bool far HTMLParser::IsWhiteSpace( char ) 
166A    84 C0                     TEST        AL,AL 
166C    74 AC                     JE          L$261 
166E                          L$264:
166E    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1671    8B 9C 06 0A               MOV         BX,word ptr 0xa06[SI] 
1675    01 F3                     ADD         BX,SI 
1677    C6 47 05 00               MOV         byte ptr 0x5[BX],0x00 
167B    8D 4C 05                  LEA         CX,0x5[SI] 
167E    8B 84 08 0A               MOV         AX,word ptr 0xa08[SI] 
1682    01 C8                     ADD         AX,CX 
1684    31 DB                     XOR         BX,BX 
1686    8C DA                     MOV         DX,DS 
1688    0E                        PUSH        CS 
1689    E8 00 00                  CALL        void far HTMLParser::ReplaceAmpersandEscapeSequences( char far *, bool ) 
168C    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
168F    8B 84 08 0A               MOV         AX,word ptr 0xa08[SI] 
1693    01 C8                     ADD         AX,CX 
1695    8C DA                     MOV         DX,DS 
1697    9A 00 00 00 00            CALL        strlen_ 
169C    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
169F    8B 94 08 0A               MOV         DX,word ptr 0xa08[SI] 
16A3    01 D0                     ADD         AX,DX 
16A5    89 84 06 0A               MOV         word ptr 0xa06[SI],AX 
16A9    E9 2A FF                  JMP         L$258 
16AC                          L$265:
16AC    80 FB 2D                  CMP         BL,0x2d 
16AF    75 1A                     JNE         L$268 
16B1    8B 84 06 0A               MOV         AX,word ptr 0xa06[SI] 
16B5    3D 02 00                  CMP         AX,0x0002 
16B8    72 03                     JB          L$267 
16BA                          L$266:
16BA    E9 25 FE                  JMP         L$238 
16BD                          L$267:
16BD    89 C3                     MOV         BX,AX 
16BF    40                        INC         AX 
16C0    89 84 06 0A               MOV         word ptr 0xa06[SI],AX 
16C4    01 F3                     ADD         BX,SI 
16C6    88 4F 05                  MOV         byte ptr 0x5[BX],CL 
16C9    EB EF                     JMP         L$266 
16CB                          L$268:
16CB    80 FB 3E                  CMP         BL,0x3e 
16CE    75 14                     JNE         L$269 
16D0    8B 84 06 0A               MOV         AX,word ptr 0xa06[SI] 
16D4    3D 02 00                  CMP         AX,0x0002 
16D7    75 0B                     JNE         L$269 
16D9    C7 84 06 0A 00 00         MOV         word ptr 0xa06[SI],0x0000 
16DF    88 64 04                  MOV         byte ptr 0x4[SI],AH 
16E2    EB D6                     JMP         L$266 
16E4                          L$269:
16E4    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
16E7    C7 84 06 0A 00 00         MOV         word ptr 0xa06[SI],0x0000 
16ED    EB CB                     JMP         L$266 
16EF                          L$270:
16EF    80 FB 0A                  CMP         BL,0x0a 
16F2    75 56                     JNE         L$274 
16F4    83 BC 06 0A 00            CMP         word ptr 0xa06[SI],0x0000 
16F9    75 06                     JNE         L$271 
16FB    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
16FF    EB 04                     JMP         L$272 
1701                          L$271:
1701    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
1705                          L$272:
1705    89 F0                     MOV         AX,SI 
1707    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
170A    0E                        PUSH        CS 
170B    E8 00 00                  CALL        void far HTMLParser::FlushTextBuffer() 
170E    B9 08 00                  MOV         CX,0x0008 
1711    31 DB                     XOR         BX,BX 
1713    B8 00 00                  MOV         AX,offset DataPack far Assets 
1716    8C D2                     MOV         DX,SS 
1718    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
171D    89 C3                     MOV         BX,AX 
171F    8E DA                     MOV         DS,DX 
1721    8A 9F 60 04               MOV         BL,byte ptr 0x460[BX] 
1725    30 E7                     XOR         BH,AH 
1727    31 C0                     XOR         AX,AX 
1729    50                        PUSH        AX 
172A    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
172E    75 02                     JNE         L$273 
1730    31 DB                     XOR         BX,BX 
1732                          L$273:
1732    89 C1                     MOV         CX,AX 
1734    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1737    8C D2                     MOV         DX,SS 
1739    9A 00 00 00 00            CALL        BreakNode::Data far * far BreakNode::Construct( Allocator far &, int, bool, bool ) 
173E    89 C3                     MOV         BX,AX 
1740    89 D1                     MOV         CX,DX 
1742    89 F0                     MOV         AX,SI 
1744    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1747    E9 2B FE                  JMP         L$250 
174A                          L$274:
174A    80 FB 09                  CMP         BL,0x09 
174D    75 24                     JNE         L$277 
174F    8B 84 06 0A               MOV         AX,word ptr 0xa06[SI] 
1753    25 07 00                  AND         AX,0x0007 
1756    BF 08 00                  MOV         DI,0x0008 
1759    29 C7                     SUB         DI,AX 
175B    31 C9                     XOR         CX,CX 
175D    EB 0D                     JMP         L$276 
175F                          L$275:
175F    BB 20 00                  MOV         BX,0x0020 
1762    89 F0                     MOV         AX,SI 
1764    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1767    0E                        PUSH        CS 
1768    E8 00 00                  CALL        void far HTMLParser::AppendTextBuffer( char ) 
176B    41                        INC         CX 
176C                          L$276:
176C    39 F9                     CMP         CX,DI 
176E    7C EF                     JL          L$275 
1770    E9 6F FD                  JMP         L$238 
1773                          L$277:
1773    80 FB 0D                  CMP         BL,0x0d 
1776    75 03                     JNE         L$279 
1778                          L$278:
1778    E9 67 FD                  JMP         L$238 
177B                          L$279:
177B    30 FF                     XOR         BH,BH 
177D    E9 80 FD                  JMP         L$241 
1780                          L$280:
1780    3C 01                     CMP         AL,0x01 
1782    75 03                     JNE         L$281 
1784    E9 09 FE                  JMP         L$255 
1787                          L$281:
1787    84 C0                     TEST        AL,AL 
1789    75 03                     JNE         L$282 
178B    E9 4B FD                  JMP         L$237 
178E                          L$282:
178E    EB E8                     JMP         L$278 

Routine Size: 736 bytes,    Routine Base: Parser_TEXT + 14B0

1790                          far AttributeParser::AttributeParser( char const far *, bool ):
1790    56                        PUSH        SI 
1791    57                        PUSH        DI 
1792    55                        PUSH        BP 
1793    89 E5                     MOV         BP,SP 
1795    89 C6                     MOV         SI,AX 
1797    89 D7                     MOV         DI,DX 
1799    8E DA                     MOV         DS,DX 
179B    C7 04 00 00               MOV         word ptr [SI],0x0000 
179F    C7 44 02 00 00            MOV         word ptr 0x2[SI],0x0000 
17A4    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
17A9    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
17AE    8A 46 0A                  MOV         AL,byte ptr 0xa[BP] 
17B1    84 C0                     TEST        AL,AL 
17B3    74 02                     JE          L$283 
17B5    B0 01                     MOV         AL,0x01 
17B7                          L$283:
17B7    8E DF                     MOV         DS,DI 
17B9    88 44 0C                  MOV         byte ptr 0xc[SI],AL 
17BC    B8 00 04                  MOV         AX,0x0400 
17BF    50                        PUSH        AX 
17C0    B8 00 00                  MOV         AX,offset char far AttributeParser::attributeStringBuffer[] 
17C3    8C D2                     MOV         DX,SS 
17C5    9A 00 00 00 00            CALL        strncpy_ 
17CA    36 C6 06 FF 03 00         MOV         byte ptr SS:char far AttributeParser::attributeStringBuffer[]+0x3ff,0x00 
17D0    8E DF                     MOV         DS,DI 
17D2    C7 44 08 00 00            MOV         word ptr 0x8[SI],offset char far AttributeParser::attributeStringBuffer[] 
17D7    8C 54 0A                  MOV         word ptr 0xa[SI],SS 
17DA    89 F0                     MOV         AX,SI 
17DC    89 FA                     MOV         DX,DI 
17DE    E9 9C FC                  JMP         L$235 

Routine Size: 81 bytes,    Routine Base: Parser_TEXT + 1790

17E1                          bool far AttributeParser::Parse():
17E1    53                        PUSH        BX 
17E2    51                        PUSH        CX 
17E3    56                        PUSH        SI 
17E4    57                        PUSH        DI 
17E5    89 C6                     MOV         SI,AX 
17E7    89 D7                     MOV         DI,DX 
17E9    8E DA                     MOV         DS,DX 
17EB    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
17F0    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
17F5    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
17F8    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
17FB    89 04                     MOV         word ptr [SI],AX 
17FD    89 54 02                  MOV         word ptr 0x2[SI],DX 
1800                          L$284:
1800    8E DF                     MOV         DS,DI 
1802    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
1805    8A 07                     MOV         AL,byte ptr [BX] 
1807    84 C0                     TEST        AL,AL 
1809    74 17                     JE          L$285 
180B    30 E4                     XOR         AH,AH 
180D    89 C3                     MOV         BX,AX 
180F    89 F0                     MOV         AX,SI 
1811    89 FA                     MOV         DX,DI 
1813    0E                        PUSH        CS 
1814    E8 00 00                  CALL        bool far AttributeParser::IsWhiteSpace( char ) 
1817    84 C0                     TEST        AL,AL 
1819    74 07                     JE          L$285 
181B    8E DF                     MOV         DS,DI 
181D    FF 44 08                  INC         word ptr 0x8[SI] 
1820    EB DE                     JMP         L$284 
1822                          L$285:
1822    8E DF                     MOV         DS,DI 
1824    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
1827    8A 07                     MOV         AL,byte ptr [BX] 
1829    84 C0                     TEST        AL,AL 
182B    75 03                     JNE         L$287 
182D                          L$286:
182D    E9 B9 E8                  JMP         L$2 
1830                          L$287:
1830    30 C9                     XOR         CL,CL 
1832    3C 22                     CMP         AL,0x22 
1834    75 31                     JNE         L$289 
1836    8E C7                     MOV         ES,DI 
1838    26 8C 5C 0A               MOV         word ptr ES:0xa[SI],DS 
183C    43                        INC         BX 
183D    8E DF                     MOV         DS,DI 
183F    89 5C 08                  MOV         word ptr 0x8[SI],BX 
1842    8B 54 0A                  MOV         DX,word ptr 0xa[SI] 
1845    89 1C                     MOV         word ptr [SI],BX 
1847    89 54 02                  MOV         word ptr 0x2[SI],DX 
184A    8E C7                     MOV         ES,DI 
184C                          L$288:
184C    8E DF                     MOV         DS,DI 
184E    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
1851    8A 07                     MOV         AL,byte ptr [BX] 
1853    3C 22                     CMP         AL,0x22 
1855    74 45                     JE          L$291 
1857    84 C0                     TEST        AL,AL 
1859    74 D2                     JE          L$286 
185B    26 8C 5C 0A               MOV         word ptr ES:0xa[SI],DS 
185F    43                        INC         BX 
1860    8E DF                     MOV         DS,DI 
1862    89 5C 08                  MOV         word ptr 0x8[SI],BX 
1865    EB E5                     JMP         L$288 
1867                          L$289:
1867    3C 27                     CMP         AL,0x27 
1869    75 33                     JNE         L$292 
186B    8E C7                     MOV         ES,DI 
186D    26 8C 5C 0A               MOV         word ptr ES:0xa[SI],DS 
1871    43                        INC         BX 
1872    8E DF                     MOV         DS,DI 
1874    89 5C 08                  MOV         word ptr 0x8[SI],BX 
1877    8B 54 0A                  MOV         DX,word ptr 0xa[SI] 
187A    89 1C                     MOV         word ptr [SI],BX 
187C    89 54 02                  MOV         word ptr 0x2[SI],DX 
187F    8E C7                     MOV         ES,DI 
1881                          L$290:
1881    8E DF                     MOV         DS,DI 
1883    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
1886    8A 07                     MOV         AL,byte ptr [BX] 
1888    3C 27                     CMP         AL,0x27 
188A    74 65                     JE          L$298 
188C    84 C0                     TEST        AL,AL 
188E    74 9D                     JE          L$286 
1890    26 8C 5C 0A               MOV         word ptr ES:0xa[SI],DS 
1894    43                        INC         BX 
1895    8E DF                     MOV         DS,DI 
1897    89 5C 08                  MOV         word ptr 0x8[SI],BX 
189A    EB E5                     JMP         L$290 
189C                          L$291:
189C    EB 53                     JMP         L$298 
189E                          L$292:
189E    8E C7                     MOV         ES,DI 
18A0    26 89 1C                  MOV         word ptr ES:[SI],BX 
18A3    26 8C 5C 02               MOV         word ptr ES:0x2[SI],DS 
18A7                          L$293:
18A7    8E DF                     MOV         DS,DI 
18A9    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
18AC    8A 07                     MOV         AL,byte ptr [BX] 
18AE    30 E4                     XOR         AH,AH 
18B0    89 C3                     MOV         BX,AX 
18B2    89 F0                     MOV         AX,SI 
18B4    89 FA                     MOV         DX,DI 
18B6    0E                        PUSH        CS 
18B7    E8 00 00                  CALL        bool far AttributeParser::IsWhiteSpace( char ) 
18BA    84 C0                     TEST        AL,AL 
18BC    75 2E                     JNE         L$297 
18BE    8E DF                     MOV         DS,DI 
18C0    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
18C3    8A 07                     MOV         AL,byte ptr [BX] 
18C5    84 C0                     TEST        AL,AL 
18C7    75 0D                     JNE         L$295 
18C9                          L$294:
18C9    8E C7                     MOV         ES,DI 
18CB    26 89 5C 04               MOV         word ptr ES:0x4[SI],BX 
18CF    26 8C 5C 06               MOV         word ptr ES:0x6[SI],DS 
18D3    E9 40 01                  JMP         L$312 
18D6                          L$295:
18D6    3C 3D                     CMP         AL,0x3d 
18D8    75 04                     JNE         L$296 
18DA    B1 01                     MOV         CL,0x01 
18DC    EB 0E                     JMP         L$297 
18DE                          L$296:
18DE    8E C7                     MOV         ES,DI 
18E0    26 8C 5C 0A               MOV         word ptr ES:0xa[SI],DS 
18E4    43                        INC         BX 
18E5    8E DF                     MOV         DS,DI 
18E7    89 5C 08                  MOV         word ptr 0x8[SI],BX 
18EA    EB BB                     JMP         L$293 
18EC                          L$297:
18EC    8E DF                     MOV         DS,DI 
18EE    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
18F1                          L$298:
18F1    C6 07 00                  MOV         byte ptr [BX],0x00 
18F4                          L$299:
18F4    8E DF                     MOV         DS,DI 
18F6    FF 44 08                  INC         word ptr 0x8[SI] 
18F9    84 C9                     TEST        CL,CL 
18FB    75 3D                     JNE         L$300 
18FD    8E DF                     MOV         DS,DI 
18FF    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
1902    8A 07                     MOV         AL,byte ptr [BX] 
1904    84 C0                     TEST        AL,AL 
1906    74 C1                     JE          L$294 
1908    3C 3D                     CMP         AL,0x3d 
190A    74 2E                     JE          L$300 
190C    30 E4                     XOR         AH,AH 
190E    89 C3                     MOV         BX,AX 
1910    89 F0                     MOV         AX,SI 
1912    89 FA                     MOV         DX,DI 
1914    0E                        PUSH        CS 
1915    E8 00 00                  CALL        bool far AttributeParser::IsWhiteSpace( char ) 
1918    84 C0                     TEST        AL,AL 
191A    75 D8                     JNE         L$299 
191C    8E DF                     MOV         DS,DI 
191E    8B 04                     MOV         AX,word ptr [SI] 
1920    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
1923    9A 00 00 00 00            CALL        strlen_ 
1928    8E DF                     MOV         DS,DI 
192A    8B 14                     MOV         DX,word ptr [SI] 
192C    8B 5C 02                  MOV         BX,word ptr 0x2[SI] 
192F    89 5C 06                  MOV         word ptr 0x6[SI],BX 
1932    01 C2                     ADD         DX,AX 
1934    89 54 04                  MOV         word ptr 0x4[SI],DX 
1937    E9 DC 00                  JMP         L$312 
193A                          L$300:
193A    8E DF                     MOV         DS,DI 
193C    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
193F    8A 07                     MOV         AL,byte ptr [BX] 
1941    84 C0                     TEST        AL,AL 
1943    74 17                     JE          L$301 
1945    30 E4                     XOR         AH,AH 
1947    89 C3                     MOV         BX,AX 
1949    89 F0                     MOV         AX,SI 
194B    89 FA                     MOV         DX,DI 
194D    0E                        PUSH        CS 
194E    E8 00 00                  CALL        bool far AttributeParser::IsWhiteSpace( char ) 
1951    84 C0                     TEST        AL,AL 
1953    74 07                     JE          L$301 
1955    8E DF                     MOV         DS,DI 
1957    FF 44 08                  INC         word ptr 0x8[SI] 
195A    EB DE                     JMP         L$300 
195C                          L$301:
195C    8E DF                     MOV         DS,DI 
195E    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
1961    8A 07                     MOV         AL,byte ptr [BX] 
1963    84 C0                     TEST        AL,AL 
1965    75 03                     JNE         L$303 
1967                          L$302:
1967    E9 7F E7                  JMP         L$2 
196A                          L$303:
196A    3C 22                     CMP         AL,0x22 
196C    75 32                     JNE         L$305 
196E    8E C7                     MOV         ES,DI 
1970    26 8C 5C 0A               MOV         word ptr ES:0xa[SI],DS 
1974    43                        INC         BX 
1975    8E DF                     MOV         DS,DI 
1977    89 5C 08                  MOV         word ptr 0x8[SI],BX 
197A    8B 54 0A                  MOV         DX,word ptr 0xa[SI] 
197D    89 5C 04                  MOV         word ptr 0x4[SI],BX 
1980    89 54 06                  MOV         word ptr 0x6[SI],DX 
1983    8E C7                     MOV         ES,DI 
1985                          L$304:
1985    8E DF                     MOV         DS,DI 
1987    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
198A    8A 07                     MOV         AL,byte ptr [BX] 
198C    3C 22                     CMP         AL,0x22 
198E    74 46                     JE          L$307 
1990    84 C0                     TEST        AL,AL 
1992    74 D3                     JE          L$302 
1994    26 8C 5C 0A               MOV         word ptr ES:0xa[SI],DS 
1998    43                        INC         BX 
1999    8E DF                     MOV         DS,DI 
199B    89 5C 08                  MOV         word ptr 0x8[SI],BX 
199E    EB E5                     JMP         L$304 
19A0                          L$305:
19A0    3C 27                     CMP         AL,0x27 
19A2    75 34                     JNE         L$308 
19A4    8E C7                     MOV         ES,DI 
19A6    26 8C 5C 0A               MOV         word ptr ES:0xa[SI],DS 
19AA    43                        INC         BX 
19AB    8E DF                     MOV         DS,DI 
19AD    89 5C 08                  MOV         word ptr 0x8[SI],BX 
19B0    8B 44 0A                  MOV         AX,word ptr 0xa[SI] 
19B3    89 5C 04                  MOV         word ptr 0x4[SI],BX 
19B6    89 44 06                  MOV         word ptr 0x6[SI],AX 
19B9    8E C7                     MOV         ES,DI 
19BB                          L$306:
19BB    8E DF                     MOV         DS,DI 
19BD    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
19C0    8A 07                     MOV         AL,byte ptr [BX] 
19C2    3C 27                     CMP         AL,0x27 
19C4    74 48                     JE          L$311 
19C6    84 C0                     TEST        AL,AL 
19C8    74 9D                     JE          L$302 
19CA    26 8C 5C 0A               MOV         word ptr ES:0xa[SI],DS 
19CE    43                        INC         BX 
19CF    8E DF                     MOV         DS,DI 
19D1    89 5C 08                  MOV         word ptr 0x8[SI],BX 
19D4    EB E5                     JMP         L$306 
19D6                          L$307:
19D6    EB 36                     JMP         L$311 
19D8                          L$308:
19D8    8E C7                     MOV         ES,DI 
19DA    26 89 5C 04               MOV         word ptr ES:0x4[SI],BX 
19DE    26 8C 5C 06               MOV         word ptr ES:0x6[SI],DS 
19E2                          L$309:
19E2    8E DF                     MOV         DS,DI 
19E4    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
19E7    8A 07                     MOV         AL,byte ptr [BX] 
19E9    84 C0                     TEST        AL,AL 
19EB    74 17                     JE          L$310 
19ED    30 E4                     XOR         AH,AH 
19EF    89 C3                     MOV         BX,AX 
19F1    89 F0                     MOV         AX,SI 
19F3    89 FA                     MOV         DX,DI 
19F5    0E                        PUSH        CS 
19F6    E8 00 00                  CALL        bool far AttributeParser::IsWhiteSpace( char ) 
19F9    84 C0                     TEST        AL,AL 
19FB    75 07                     JNE         L$310 
19FD    8E DF                     MOV         DS,DI 
19FF    FF 44 08                  INC         word ptr 0x8[SI] 
1A02    EB DE                     JMP         L$309 
1A04                          L$310:
1A04    8E DF                     MOV         DS,DI 
1A06    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
1A09    80 3F 00                  CMP         byte ptr [BX],0x00 
1A0C    74 08                     JE          L$312 
1A0E                          L$311:
1A0E    C6 07 00                  MOV         byte ptr [BX],0x00 
1A11    8E DF                     MOV         DS,DI 
1A13    FF 44 08                  INC         word ptr 0x8[SI] 
1A16                          L$312:
1A16    B0 01                     MOV         AL,0x01 
1A18    E9 CE E6                  JMP         L$2 

Routine Size: 570 bytes,    Routine Base: Parser_TEXT + 17E1

1A1B                          bool far AttributeParser::IsWhiteSpace( char ):
1A1B    56                        PUSH        SI 
1A1C    89 C6                     MOV         SI,AX 
1A1E    8E DA                     MOV         DS,DX 
1A20    80 FB 20                  CMP         BL,0x20 
1A23    74 15                     JE          L$313 
1A25    80 FB 0A                  CMP         BL,0x0a 
1A28    74 10                     JE          L$313 
1A2A    80 FB 09                  CMP         BL,0x09 
1A2D    74 0B                     JE          L$313 
1A2F    80 7C 0C 00               CMP         byte ptr 0xc[SI],0x00 
1A33    74 09                     JE          L$314 
1A35    80 FB 3B                  CMP         BL,0x3b 
1A38    75 04                     JNE         L$314 
1A3A                          L$313:
1A3A    B0 01                     MOV         AL,0x01 
1A3C    5E                        POP         SI 
1A3D    CB                        RETF        
1A3E                          L$314:
1A3E    30 C0                     XOR         AL,AL 
1A40    5E                        POP         SI 
1A41    CB                        RETF        
1A42                          int far HexDigitValue( char ):
1A42    3C 30                     CMP         AL,0x30 
1A44    72 0A                     JB          L$315 
1A46    3C 39                     CMP         AL,0x39 
1A48    77 06                     JA          L$315 
1A4A    30 E4                     XOR         AH,AH 
1A4C    2D 30 00                  SUB         AX,0x0030 
1A4F    C3                        RET         
1A50                          L$315:
1A50    3C 61                     CMP         AL,0x61 
1A52    72 0A                     JB          L$316 
1A54    3C 66                     CMP         AL,0x66 
1A56    77 06                     JA          L$316 
1A58    30 E4                     XOR         AH,AH 
1A5A    2D 57 00                  SUB         AX,0x0057 
1A5D    C3                        RET         
1A5E                          L$316:
1A5E    3C 41                     CMP         AL,0x41 
1A60    72 0A                     JB          L$317 
1A62    3C 46                     CMP         AL,0x46 
1A64    77 06                     JA          L$317 
1A66    30 E4                     XOR         AH,AH 
1A68    2D 37 00                  SUB         AX,0x0037 
1A6B    C3                        RET         
1A6C                          L$317:
1A6C    B8 FF FF                  MOV         AX,0xffff 
1A6F    C3                        RET         
1A70                          bool far ParseHexByte( char const far *, char unsigned far & ):
1A70    56                        PUSH        SI 
1A71    57                        PUSH        DI 
1A72    55                        PUSH        BP 
1A73    89 E5                     MOV         BP,SP 
1A75    50                        PUSH        AX 
1A76    50                        PUSH        AX 
1A77    89 C6                     MOV         SI,AX 
1A79    89 D7                     MOV         DI,DX 
1A7B    89 4E FC                  MOV         word ptr -0x4[BP],CX 
1A7E    8E DA                     MOV         DS,DX 
1A80    8A 04                     MOV         AL,byte ptr [SI] 
1A82    30 E4                     XOR         AH,AH 
1A84    E8 00 00                  CALL        int far HexDigitValue( char ) 
1A87    89 C2                     MOV         DX,AX 
1A89    8E DF                     MOV         DS,DI 
1A8B    8A 44 01                  MOV         AL,byte ptr 0x1[SI] 
1A8E    30 E4                     XOR         AH,AH 
1A90    E8 00 00                  CALL        int far HexDigitValue( char ) 
1A93    89 46 FE                  MOV         word ptr -0x2[BP],AX 
1A96    85 D2                     TEST        DX,DX 
1A98    7C 04                     JL          L$318 
1A9A    85 C0                     TEST        AX,AX 
1A9C    7D 04                     JGE         L$319 
1A9E                          L$318:
1A9E    30 C0                     XOR         AL,AL 
1AA0    EB 12                     JMP         L$320 
1AA2                          L$319:
1AA2    B1 04                     MOV         CL,0x04 
1AA4    88 D0                     MOV         AL,DL 
1AA6    D2 E0                     SHL         AL,CL 
1AA8    8A 66 FE                  MOV         AH,byte ptr -0x2[BP] 
1AAB    08 C4                     OR          AH,AL 
1AAD    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1AB0    88 27                     MOV         byte ptr [BX],AH 
1AB2    B0 01                     MOV         AL,0x01 
1AB4                          L$320:
1AB4    89 EC                     MOV         SP,BP 
1AB6    5D                        POP         BP 
1AB7    5F                        POP         DI 
1AB8    5E                        POP         SI 
1AB9    C3                        RET         
1ABA                          bool far ParseHexNibble( char const far *, char unsigned far & ):
1ABA    56                        PUSH        SI 
1ABB    57                        PUSH        DI 
1ABC    89 C6                     MOV         SI,AX 
1ABE    8E DA                     MOV         DS,DX 
1AC0    89 CF                     MOV         DI,CX 
1AC2    8A 04                     MOV         AL,byte ptr [SI] 
1AC4    30 E4                     XOR         AH,AH 
1AC6    E8 00 00                  CALL        int far HexDigitValue( char ) 
1AC9    89 C2                     MOV         DX,AX 
1ACB    85 C0                     TEST        AX,AX 
1ACD    7D 05                     JGE         L$321 
1ACF    30 C0                     XOR         AL,AL 
1AD1    5F                        POP         DI 
1AD2    5E                        POP         SI 
1AD3    C3                        RET         
1AD4                          L$321:
1AD4    B1 04                     MOV         CL,0x04 
1AD6    D2 E0                     SHL         AL,CL 
1AD8    08 C2                     OR          DL,AL 
1ADA    8E DF                     MOV         DS,DI 
1ADC    88 17                     MOV         byte ptr [BX],DL 
1ADE    B0 01                     MOV         AL,0x01 
1AE0    5F                        POP         DI 
1AE1    5E                        POP         SI 
1AE2    C3                        RET         

Routine Size: 200 bytes,    Routine Base: Parser_TEXT + 1A1B

1AE3                          char unsigned far HTMLParser::ParseColourCode( char const far * ):
1AE3    53                        PUSH        BX 
1AE4    51                        PUSH        CX 
1AE5    56                        PUSH        SI 
1AE6    57                        PUSH        DI 
1AE7    55                        PUSH        BP 
1AE8    89 E5                     MOV         BP,SP 
1AEA    83 EC 0A                  SUB         SP,0x000a 
1AED    89 C6                     MOV         SI,AX 
1AEF    89 56 F8                  MOV         word ptr -0x8[BP],DX 
1AF2    8E DA                     MOV         DS,DX 
1AF4    80 3C 23                  CMP         byte ptr [SI],0x23 
1AF7    75 49                     JNE         L$323 
1AF9    30 C0                     XOR         AL,AL 
1AFB    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
1AFE    88 46 FA                  MOV         byte ptr -0x6[BP],AL 
1B01    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
1B04    8D 44 01                  LEA         AX,0x1[SI] 
1B07    9A 00 00 00 00            CALL        strlen_ 
1B0C    3D 06 00                  CMP         AX,0x0006 
1B0F    74 05                     JE          L$322 
1B11    3D 08 00                  CMP         AX,0x0008 
1B14    75 2F                     JNE         L$324 
1B16                          L$322:
1B16    8D 44 01                  LEA         AX,0x1[SI] 
1B19    8C D1                     MOV         CX,SS 
1B1B    8D 5E FC                  LEA         BX,-0x4[BP] 
1B1E    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1B21    E8 00 00                  CALL        bool far ParseHexByte( char const far *, char unsigned far & ) 
1B24    8D 44 03                  LEA         AX,0x3[SI] 
1B27    8C D1                     MOV         CX,SS 
1B29    8D 5E FA                  LEA         BX,-0x6[BP] 
1B2C    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1B2F    E8 00 00                  CALL        bool far ParseHexByte( char const far *, char unsigned far & ) 
1B32    8D 44 05                  LEA         AX,0x5[SI] 
1B35    8C D1                     MOV         CX,SS 
1B37    8D 5E FE                  LEA         BX,-0x2[BP] 
1B3A    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1B3D    E8 00 00                  CALL        bool far ParseHexByte( char const far *, char unsigned far & ) 
1B40    EB 37                     JMP         L$326 
1B42                          L$323:
1B42    E9 93 00                  JMP         L$331 
1B45                          L$324:
1B45    3D 03 00                  CMP         AX,0x0003 
1B48    74 05                     JE          L$325 
1B4A    3D 04 00                  CMP         AX,0x0004 
1B4D    75 2A                     JNE         L$326 
1B4F                          L$325:
1B4F    8D 44 01                  LEA         AX,0x1[SI] 
1B52    8C D1                     MOV         CX,SS 
1B54    8D 5E FC                  LEA         BX,-0x4[BP] 
1B57    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1B5A    E8 00 00                  CALL        bool far ParseHexNibble( char const far *, char unsigned far & ) 
1B5D    8D 44 02                  LEA         AX,0x2[SI] 
1B60    8C D1                     MOV         CX,SS 
1B62    8D 5E FA                  LEA         BX,-0x6[BP] 
1B65    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1B68    E8 00 00                  CALL        bool far ParseHexNibble( char const far *, char unsigned far & ) 
1B6B    8D 44 03                  LEA         AX,0x3[SI] 
1B6E    8C D1                     MOV         CX,SS 
1B70    8D 5E FE                  LEA         BX,-0x2[BP] 
1B73    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1B76    E8 00 00                  CALL        bool far ParseHexNibble( char const far *, char unsigned far & ) 
1B79                          L$326:
1B79    36 C5 36 00 00            LDS         SI,dword ptr SS:VideoDriver far * far Platform::video 
1B7E    8B 54 0C                  MOV         DX,word ptr 0xc[SI] 
1B81    8B 44 0E                  MOV         AX,word ptr 0xe[SI] 
1B84    85 C0                     TEST        AX,AX 
1B86    75 04                     JNE         L$327 
1B88    85 D2                     TEST        DX,DX 
1B8A    74 2B                     JE          L$329 
1B8C                          L$327:
1B8C    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
1B8F    24 E0                     AND         AL,0xe0 
1B91    30 E4                     XOR         AH,AH 
1B93    B1 03                     MOV         CL,0x03 
1B95    89 C2                     MOV         DX,AX 
1B97    D3 FA                     SAR         DX,CL 
1B99    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1B9C    24 E0                     AND         AL,0xe0 
1B9E    09 C2                     OR          DX,AX 
1BA0    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1BA3    24 C0                     AND         AL,0xc0 
1BA5    B1 06                     MOV         CL,0x06 
1BA7    D3 F8                     SAR         AX,CL 
1BA9    09 C2                     OR          DX,AX 
1BAB    C5 5C 0C                  LDS         BX,dword ptr 0xc[SI] 
1BAE    89 DE                     MOV         SI,BX 
1BB0    01 D6                     ADD         SI,DX 
1BB2                          L$328:
1BB2    8A 04                     MOV         AL,byte ptr [SI] 
1BB4    E9 2F E5                  JMP         L$1 
1BB7                          L$329:
1BB7    8A 56 FC                  MOV         DL,byte ptr -0x4[BP] 
1BBA    30 F6                     XOR         DH,DH 
1BBC    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
1BBF    30 E4                     XOR         AH,AH 
1BC1    01 C2                     ADD         DX,AX 
1BC3    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1BC6    01 D0                     ADD         AX,DX 
1BC8    3D 7D 01                  CMP         AX,0x017d 
1BCB    7E 06                     JLE         L$330 
1BCD    B8 01 00                  MOV         AX,0x0001 
1BD0    E9 13 E5                  JMP         L$1 
1BD3                          L$330:
1BD3    31 C0                     XOR         AX,AX 
1BD5    E9 0E E5                  JMP         L$1 
1BD8                          L$331:
1BD8    C7 46 F6 00 00            MOV         word ptr -0xa[BP],0x0000 
1BDD    EB 09                     JMP         L$333 
1BDF                          L$332:
1BDF    FF 46 F6                  INC         word ptr -0xa[BP] 
1BE2    83 7E F6 12               CMP         word ptr -0xa[BP],0x0012 
1BE6    73 4B                     JAE         L$336 
1BE8                          L$333:
1BE8    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1BEB    BA 06 00                  MOV         DX,0x0006 
1BEE    F7 EA                     IMUL        DX 
1BF0    89 C7                     MOV         DI,AX 
1BF2    36 8B 85 00 00            MOV         AX,word ptr SS:NamedColour far namedColours[][DI] 
1BF7    36 8B 95 02 00            MOV         DX,word ptr SS:NamedColour far namedColours[]+0x2[DI] 
1BFC    89 F3                     MOV         BX,SI 
1BFE    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
1C01    9A 00 00 00 00            CALL        stricmp_ 
1C06    85 C0                     TEST        AX,AX 
1C08    75 D5                     JNE         L$332 
1C0A    36 8A 85 04 00            MOV         AL,byte ptr SS:NamedColour far namedColours[]+0x4[DI] 
1C0F    36 C5 36 00 00            LDS         SI,dword ptr SS:VideoDriver far * far Platform::video 
1C14    8B 5C 0C                  MOV         BX,word ptr 0xc[SI] 
1C17    8B 54 0E                  MOV         DX,word ptr 0xe[SI] 
1C1A    85 D2                     TEST        DX,DX 
1C1C    75 04                     JNE         L$334 
1C1E    85 DB                     TEST        BX,BX 
1C20    74 08                     JE          L$335 
1C22                          L$334:
1C22    8E DA                     MOV         DS,DX 
1C24    89 DE                     MOV         SI,BX 
1C26    01 C6                     ADD         SI,AX 
1C28    EB 88                     JMP         L$328 
1C2A                          L$335:
1C2A    A8 DA                     TEST        AL,0xda 
1C2C    74 05                     JE          L$336 
1C2E    B0 01                     MOV         AL,0x01 
1C30    E9 B3 E4                  JMP         L$1 
1C33                          L$336:
1C33    30 C0                     XOR         AL,AL 
1C35    E9 AE E4                  JMP         L$1 

Routine Size: 341 bytes,    Routine Base: Parser_TEXT + 1AE3

1C38                          bool far HTMLParser::SetContentType( char const far * ):
1C38    56                        PUSH        SI 
1C39    57                        PUSH        DI 
1C3A    55                        PUSH        BP 
1C3B    89 E5                     MOV         BP,SP 
1C3D    83 EC 1E                  SUB         SP,0x001e 
1C40    89 C6                     MOV         SI,AX 
1C42    89 56 FC                  MOV         word ptr -0x4[BP],DX 
1C45    89 DF                     MOV         DI,BX 
1C47    89 4E F6                  MOV         word ptr -0xa[BP],CX 
1C4A    B8 01 00                  MOV         AX,0x0001 
1C4D    50                        PUSH        AX 
1C4E    8C D2                     MOV         DX,SS 
1C50    8D 46 E2                  LEA         AX,-0x1e[BP] 
1C53    0E                        PUSH        CS 
1C54    E8 00 00                  CALL        far AttributeParser::AttributeParser( char const far *, bool ) 
1C57    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
1C5B    89 F8                     MOV         AX,DI 
1C5D    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
1C60    9A 00 00 00 00            CALL        strlen_ 
1C65    85 C0                     TEST        AX,AX 
1C67    74 60                     JE          L$341 
1C69                          L$337:
1C69    8C D2                     MOV         DX,SS 
1C6B    8D 46 E2                  LEA         AX,-0x1e[BP] 
1C6E    0E                        PUSH        CS 
1C6F    E8 00 00                  CALL        bool far AttributeParser::Parse() 
1C72    84 C0                     TEST        AL,AL 
1C74    74 68                     JE          L$343 
1C76    BB 92 02                  MOV         BX,offset L$487 
1C79    B9 00 00                  MOV         CX,Parser_DATA2 
1C7C    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1C7F    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1C82    9A 00 00 00 00            CALL        stricmp_ 
1C87    85 C0                     TEST        AX,AX 
1C89    75 6B                     JNE         L$347 
1C8B    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1C8E    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
1C91    E8 00 00                  CALL        bool far IsUTF8Charset( char const far * ) 
1C94    84 C0                     TEST        AL,AL 
1C96    74 0D                     JE          L$339 
1C98    31 DB                     XOR         BX,BX 
1C9A                          L$338:
1C9A    89 F0                     MOV         AX,SI 
1C9C    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1C9F    0E                        PUSH        CS 
1CA0    E8 00 00                  CALL        void far HTMLParser::SetTextEncoding( TextEncoding::Type ) 
1CA3    EB C4                     JMP         L$337 
1CA5                          L$339:
1CA5    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1CA8    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
1CAB    E8 00 00                  CALL        bool far IsLatin1Charset( char const far * ) 
1CAE    84 C0                     TEST        AL,AL 
1CB0    74 05                     JE          L$340 
1CB2    BB 01 00                  MOV         BX,0x0001 
1CB5    EB E3                     JMP         L$338 
1CB7                          L$340:
1CB7    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1CBA    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
1CBD    E8 00 00                  CALL        bool far IsLatin2Charset( char const far * ) 
1CC0    84 C0                     TEST        AL,AL 
1CC2    74 08                     JE          L$342 
1CC4    BB 02 00                  MOV         BX,0x0002 
1CC7    EB D1                     JMP         L$338 
1CC9                          L$341:
1CC9    E9 5A 01                  JMP         L$357 
1CCC                          L$342:
1CCC    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1CCF    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
1CD2    E8 00 00                  CALL        bool far IsCP1251Charset( char const far * ) 
1CD5    84 C0                     TEST        AL,AL 
1CD7    74 08                     JE          L$344 
1CD9    BB 03 00                  MOV         BX,0x0003 
1CDC    EB BC                     JMP         L$338 
1CDE                          L$343:
1CDE    E9 3B 01                  JMP         L$355 
1CE1                          L$344:
1CE1    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1CE4    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
1CE7    E8 00 00                  CALL        bool far IsCP866Charset( char const far * ) 
1CEA    84 C0                     TEST        AL,AL 
1CEC    75 03                     JNE         L$346 
1CEE                          L$345:
1CEE    E9 78 FF                  JMP         L$337 
1CF1                          L$346:
1CF1    BB 04 00                  MOV         BX,0x0004 
1CF4    EB A4                     JMP         L$338 
1CF6                          L$347:
1CF6    BB 9A 02                  MOV         BX,offset L$488 
1CF9    B9 00 00                  MOV         CX,Parser_DATA2 
1CFC    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1CFF    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1D02    9A 00 00 00 00            CALL        stricmp_ 
1D07    85 C0                     TEST        AX,AX 
1D09    75 34                     JNE         L$348 
1D0B    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
1D0F    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1D12    C6 44 04 06               MOV         byte ptr 0x4[SI],0x06 
1D16    50                        PUSH        AX 
1D17    50                        PUSH        AX 
1D18    31 C9                     XOR         CX,CX 
1D1A    BB 08 00                  MOV         BX,0x0008 
1D1D    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1D20    8C D2                     MOV         DX,SS 
1D22    9A 00 00 00 00            CALL        StyleNode::Data far * far StyleNode::ConstructFontStyle( Allocator far &, FontStyle::Type, int ) 
1D27    89 C3                     MOV         BX,AX 
1D29    89 D1                     MOV         CX,DX 
1D2B    89 F0                     MOV         AX,SI 
1D2D    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1D30    0E                        PUSH        CS 
1D31    E8 00 00                  CALL        void far HTMLParser::PushContext( Node far *, HTMLTagHandler const far * ) 
1D34    89 F0                     MOV         AX,SI 
1D36    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1D39    0E                        PUSH        CS 
1D3A    E8 00 00                  CALL        void far HTMLParser::PushPreFormatted() 
1D3D    EB AF                     JMP         L$345 
1D3F                          L$348:
1D3F    BB A5 02                  MOV         BX,offset L$489 
1D42    B9 00 00                  MOV         CX,Parser_DATA2 
1D45    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1D48    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1D4B    9A 00 00 00 00            CALL        stricmp_ 
1D50    85 C0                     TEST        AX,AX 
1D52    74 2D                     JE          L$349 
1D54    BB AF 02                  MOV         BX,offset L$490 
1D57    B9 00 00                  MOV         CX,Parser_DATA2 
1D5A    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1D5D    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1D60    9A 00 00 00 00            CALL        stricmp_ 
1D65    85 C0                     TEST        AX,AX 
1D67    74 18                     JE          L$349 
1D69    BB B9 02                  MOV         BX,offset L$491 
1D6C    B9 00 00                  MOV         CX,Parser_DATA2 
1D6F    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1D72    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1D75    9A 00 00 00 00            CALL        stricmp_ 
1D7A    85 C0                     TEST        AX,AX 
1D7C    74 03                     JE          L$349 
1D7E    E9 7D 00                  JMP         L$352 
1D81                          L$349:
1D81    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
1D85    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1D88    8C D2                     MOV         DX,SS 
1D8A    9A 00 00 00 00            CALL        ImageNode::Data far * far ImageNode::Construct( Allocator far & ) 
1D8F    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1D92    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1D95    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1D98    8B 04                     MOV         AX,word ptr [SI] 
1D9A    8B 4C 02                  MOV         CX,word ptr 0x2[SI] 
1D9D    05 42 00                  ADD         AX,0x0042 
1DA0    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1DA3    36 8B 3E 00 00            MOV         DI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator 
1DA8    36 A1 02 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x2 
1DAC    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1DAF    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1DB2    89 CA                     MOV         DX,CX 
1DB4    9A 00 00 00 00            CALL        strlen_ 
1DB9    89 C3                     MOV         BX,AX 
1DBB    43                        INC         BX 
1DBC    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1DBF    8C D2                     MOV         DX,SS 
1DC1    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
1DC4    FF 1D                     CALL        dword ptr [DI] 
1DC6    89 C7                     MOV         DI,AX 
1DC8    89 56 F0                  MOV         word ptr -0x10[BP],DX 
1DCB    85 D2                     TEST        DX,DX 
1DCD    75 04                     JNE         L$350 
1DCF    85 C0                     TEST        AX,AX 
1DD1    74 08                     JE          L$351 
1DD3                          L$350:
1DD3    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1DD6    9A 00 00 00 00            CALL        strcpy_ 
1DDB                          L$351:
1DDB    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
1DDE    89 7F 2A                  MOV         word ptr 0x2a[BX],DI 
1DE1    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1DE4    89 47 2C                  MOV         word ptr 0x2c[BX],AX 
1DE7    8C D9                     MOV         CX,DS 
1DE9    89 F0                     MOV         AX,SI 
1DEB    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1DEE    0E                        PUSH        CS 
1DEF    E8 00 00                  CALL        void far HTMLParser::EmitNode( Node far * ) 
1DF2    89 F0                     MOV         AX,SI 
1DF4    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1DF7    0E                        PUSH        CS 
1DF8    E8 00 00                  CALL        void far HTMLParser::Finish() 
1DFB    E9 6B FE                  JMP         L$337 
1DFE                          L$352:
1DFE    BB C4 02                  MOV         BX,offset L$492 
1E01    B9 00 00                  MOV         CX,Parser_DATA2 
1E04    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1E07    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1E0A    9A 00 00 00 00            CALL        stricmp_ 
1E0F    85 C0                     TEST        AX,AX 
1E11    74 03                     JE          L$354 
1E13                          L$353:
1E13    E9 53 FE                  JMP         L$337 
1E16                          L$354:
1E16    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
1E1A    EB F7                     JMP         L$353 
1E1C                          L$355:
1E1C    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1E1F    84 C0                     TEST        AL,AL 
1E21    75 03                     JNE         L$357 
1E23                          L$356:
1E23    E9 05 E4                  JMP         L$20 
1E26                          L$357:
1E26    B0 01                     MOV         AL,0x01 
1E28    EB F9                     JMP         L$356 

Routine Size: 498 bytes,    Routine Base: Parser_TEXT + 1C38

No disassembly errors

List of external references

SYMBOL
-------
App far * far App::app	0C5E 0C93 
AppConfig far App::config
			0E83 0ED0 0F18 
atoi_			1020 
bool far AttributeParser::IsWhiteSpace( char )
			1815 18B8 1916 194F 19F7 
bool far AttributeParser::Parse()
			0B8F 1C70 
bool far IsCP1251Charset( char const far * )
			1CD3 
bool far IsCP866Charset( char const far * )
			1CE8 
bool far IsLatin1Charset( char const far * )
			1CAC 
bool far IsLatin2Charset( char const far * )
			1CBE 
bool far IsTagName( HTMLTagHandler const far *, char const far * )
			01F2 0204 0216 0295 02A7 02BC 0355 0378 038A 039C 03AE 
bool far IsUTF8Charset( char const far * )
			1C92 
bool far ParseHexByte( char const far *, char unsigned far & )
			1B22 1B30 1B3E 
bool far ParseHexNibble( char const far *, char unsigned far & )
			1B5B 1B69 1B77 
BreakNode::Data far * far BreakNode::Construct( Allocator far &, int, bool, bool )
			1564 173A 
char const far * far ampersandEscapeSequences[]
			10A8 10B0 1106 110E 118F 1197 
char const far * far char const far * far GetCyrillicTransliteration( int )::.0::lower[]
			0DF8 0DFD 
char const far * far char const far * far GetCyrillicTransliteration( int )::.0::upper[]
			0DDC 0DE1 
char const far * far GetCP1251String( char unsigned )
			138E 
char const far * far GetCP866String( char unsigned )
			13BD 
char const far * far GetCyrillicTransliteration( int )
			0EB0 0EDD 0F23 
char const far * far GetSingleByteString( char unsigned )
			0E8C 0EF9 0F33 
char const far * far HTMLParser::GetUnicodeString( int )
			1054 12E8 
char const far * far HTMLParser::void far AutoCloseParagraphBeforeOpen( char const far * )::.0::blockTags[]
			02EB 02F0 
char far AttributeParser::attributeStringBuffer[]
			17C1 17CD 17D5 
char far char const far * far GetSingleByteString( char unsigned )::.0::buffer[]
			0E6F 0E74 0E78 
DataPack far Assets	1714 
ElementStyle const far & far Node::GetStyle()
			0BBC 
far AttributeParser::AttributeParser( char const far *, bool )
			0B86 1C55 
Font far * far DataPack::GetFont( int, FontStyle::Type )
			1719 
HTMLParseContext far * far HTMLParser::FindContextInStack( Node::Type )
			0928 093A 
HTMLTagHandler const far * far DetermineTag( char const far * )
			0AB4 
ImageNode::Data far * far ImageNode::Construct( Allocator far & )
			0865 1D8B 
int far CP866ToUnicode( char unsigned )
			0EC9 
int far HexDigitValue( char )
			1A85 1A91 1AC7 
int far UnicodeToCP1251( int )
			0EE3 0F0B 
LinearAllocator far MemoryManager::pageAllocator
			001C 071F 0860 095D 0962 0972 09B8 09BD 09CD 12B4 1432 155B 1735 1D1E 1D86 1DA6 1DAA 1DBD 
memcpy_			1068 11B0 
NamedColour far namedColours[]
			1BF5 1BFA 1C0D 
NodeHandler far * far Node::nodeHandlers[]
			0455 0825 
Stack<HTMLParseContext far >::Entry far * far Allocator::Alloc<Stack<HTMLParseContext far >::Entry far >()
			04AE 
strcpy_			090E 098D 09E8 1046 107A 11C2 1DD7 
stricmp_		0162 018C 019F 0245 02FA 0AEB 0BA2 0BD9 0BF8 0C18 0C50 0C7C 0CDD 0CF0 0D12 0D2E 0D4A 0D5D 0D7A 0D90 0DA3 1C02 1C83 1D03 1D4C 1D61 1D76 1E0B 
strlen_			096A 09C5 105B 119D 1202 1698 1924 1B08 1C61 1DB5 
strncpy_		17C6 
strnicmp_		1637 
strtol_			1014 
StyleNode::Data far * far StyleNode::ConstructFontStyle( Allocator far &, FontStyle::Type, int )
			1D23 
TextElement::Data far * far TextElement::Construct( Allocator far &, char const far * )
			0724 
TextEncodingPage far ISO_8859_1_Encoding
			1322 1327 
TextEncodingPage far ISO_8859_2_Encoding
			135C 1361 
TextEncodingPage far UTF8_Latin1Supplement
			0F44 
TextEncodingPage far UTF8_LatinExtendedA
			0F5B 
tolower_		1148 1158 
VideoDriver far * far Platform::video
			1B7C 1C12 
void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType )
			1459 
void far HTMLParser::AppendTextBuffer( char )
			1504 15A7 15E2 165C 1769 
void far HTMLParser::AutoCloseDefinitionItemBeforeOpen( char const far * )
			03E8 
void far HTMLParser::AutoCloseListItemBeforeOpen( char const far * )
			03F6 
void far HTMLParser::AutoCloseOptionalTagsBeforeOpen( char const far * )
			0B25 
void far HTMLParser::AutoCloseParagraphBeforeOpen( char const far * )
			0404 
void far HTMLParser::EmitNode( Node far * )
			0732 088C 1577 1DF0 
void far HTMLParser::EmitText( char const far * )
			0A46 
void far HTMLParser::Finish()
			1479 1DF9 
void far HTMLParser::FlushTextBuffer()
			0640 06FD 08E9 1551 15B2 15D1 170C 
void far HTMLParser::Parse( char far *, int unsigned )
			120D 
void far HTMLParser::ParseChar( char )
			12FC 1339 1373 13A2 13D1 142C 
void far HTMLParser::PopContext( HTMLTagHandler const far * )
			0229 0368 
void far HTMLParser::PushContext( Node far *, HTMLTagHandler const far * )
			00E4 1D32 
void far HTMLParser::PushPreFormatted()
			1D3B 
void far HTMLParser::ReplaceAmpersandEscapeSequences( char far *, bool )
			168A 
void far HTMLParser::SetTextEncoding( TextEncoding::Type )
			008E 1CA1 
void far HTMLParser::UnwindContextStack()
			1470 
void far Layout::MarkParsingComplete()
			0670 
void far Layout::OnNodeEmitted( Node far * )
			0850 
void far LoadTask::Stop()
			0694 
void far MemoryDebugLog( char const far *, ... )
			0635 064B 0661 067D 06A1 
void far Node::AddChild( Node far * )
			0438 080B 
void far Node::SetStyle( ElementStyle const far & )
			0C3F 
void far Page::SetTitle( char const far * )
			0A0E 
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
0044    CF 01 00 00                                     DD	L$414
0048    D1 01 00 00                                     DD	L$415
004C    D3 01 00 00                                     DD	L$416
0050    D5 01 00 00                                     DD	L$417
0054    D7 01 00 00                                     DD	L$418
0058    D9 01 00 00                                     DD	L$419
005C    DB 01 00 00                                     DD	L$420
0060    DE 01 00 00                                     DD	L$421
0064    E0 01 00 00                                     DD	L$422
0068    E2 01 00 00                                     DD	L$423
006C    E4 01 00 00                                     DD	L$424
0070    E6 01 00 00                                     DD	L$425
0074    E8 01 00 00                                     DD	L$426
0078    EA 01 00 00                                     DD	L$427
007C    EC 01 00 00                                     DD	L$428
0080    EE 01 00 00                                     DD	L$429
0084    F0 01 00 00                                     DD	L$430
0088    F2 01 00 00                                     DD	L$431
008C    F4 01 00 00                                     DD	L$432
0090    F6 01 00 00                                     DD	L$433
0094    F8 01 00 00                                     DD	L$434
0098    FA 01 00 00                                     DD	L$435
009C    FD 01 00 00                                     DD	L$436
00A0    00 02 00 00                                     DD	L$437
00A4    03 02 00 00                                     DD	L$438
00A8    06 02 00 00                                     DD	L$439
00AC    0A 02 00 00                                     DD	L$440
00B0    0B 02 00 00                                     DD	L$441
00B4    0D 02 00 00                                     DD	L$442
00B8    0E 02 00 00                                     DD	L$443
00BC    10 02 00 00                                     DD	L$444
00C0    13 02 00 00                                     DD	L$445
00C4                          char const far * far char const far * far GetCyrillicTransliteration( int )::.0::lower[]:
00C4    16 02 00 00                                     DD	L$446
00C8    18 02 00 00                                     DD	L$447
00CC    1A 02 00 00                                     DD	L$448
00D0    1C 02 00 00                                     DD	L$449
00D4    1E 02 00 00                                     DD	L$450
00D8    20 02 00 00                                     DD	L$451
00DC    22 02 00 00                                     DD	L$452
00E0    25 02 00 00                                     DD	L$453
00E4    27 02 00 00                                     DD	L$454
00E8    29 02 00 00                                     DD	L$455
00EC    2B 02 00 00                                     DD	L$456
00F0    2D 02 00 00                                     DD	L$457
00F4    2F 02 00 00                                     DD	L$458
00F8    31 02 00 00                                     DD	L$459
00FC    33 02 00 00                                     DD	L$460
0100    35 02 00 00                                     DD	L$461
0104    37 02 00 00                                     DD	L$462
0108    39 02 00 00                                     DD	L$463
010C    3B 02 00 00                                     DD	L$464
0110    3D 02 00 00                                     DD	L$465
0114    3F 02 00 00                                     DD	L$466
0118    41 02 00 00                                     DD	L$467
011C    44 02 00 00                                     DD	L$468
0120    47 02 00 00                                     DD	L$469
0124    4A 02 00 00                                     DD	L$470
0128    4D 02 00 00                                     DD	L$471
012C    51 02 00 00                                     DD	L$472
0130    52 02 00 00                                     DD	L$473
0134    54 02 00 00                                     DD	L$474
0138    55 02 00 00                                     DD	L$475
013C    57 02 00 00                                     DD	L$476
0140    5A 02 00 00                                     DD	L$477
0144    00 00 00 00                                     ....
0148                          TextEncodingPage far UTF8_Latin1Supplement:
0148    CE 02 00 00                                     DD	L$493
014C    CF 02 00 00                                     DD	L$494
0150    D0 02 00 00                                     DD	L$495
0154    D1 02 00 00                                     DD	L$496
0158    D2 02 00 00                                     DD	L$497
015C    D3 02 00 00                                     DD	L$498
0160    D5 02 00 00                                     DD	L$499
0164    D6 02 00 00                                     DD	L$500
0168    D7 02 00 00                                     DD	L$501
016C    D8 02 00 00                                     DD	L$502
0170    D9 02 00 00                                     DD	L$503
0174    DA 02 00 00                                     DD	L$504
0178    DB 02 00 00                                     DD	L$505
017C    DC 02 00 00                                     DD	L$506
0180    DD 02 00 00                                     DD	L$507
0184    DE 02 00 00                                     DD	L$508
0188    DF 02 00 00                                     DD	L$509
018C    E0 02 00 00                                     DD	L$510
0190    E1 02 00 00                                     DD	L$511
0194    E2 02 00 00                                     DD	L$512
0198    E3 02 00 00                                     DD	L$513
019C    E4 02 00 00                                     DD	L$514
01A0    E5 02 00 00                                     DD	L$515
01A4    E6 02 00 00                                     DD	L$516
01A8    E7 02 00 00                                     DD	L$517
01AC    E8 02 00 00                                     DD	L$518
01B0    E9 02 00 00                                     DD	L$519
01B4    EA 02 00 00                                     DD	L$520
01B8    EB 02 00 00                                     DD	L$521
01BC    EC 02 00 00                                     DD	L$522
01C0    ED 02 00 00                                     DD	L$523
01C4    EE 02 00 00                                     DD	L$524
01C8    EF 02 00 00                                     DD	L$525
01CC    F1 02 00 00                                     DD	L$526
01D0    F3 02 00 00                                     DD	L$527
01D4    F5 02 00 00                                     DD	L$528
01D8    F7 02 00 00                                     DD	L$529
01DC    F9 02 00 00                                     DD	L$530
01E0    FB 02 00 00                                     DD	L$531
01E4    FD 02 00 00                                     DD	L$532
01E8    FF 02 00 00                                     DD	L$533
01EC    01 03 00 00                                     DD	L$534
01F0    03 03 00 00                                     DD	L$535
01F4    05 03 00 00                                     DD	L$536
01F8    07 03 00 00                                     DD	L$537
01FC    09 03 00 00                                     DD	L$538
0200    0B 03 00 00                                     DD	L$539
0204    0D 03 00 00                                     DD	L$540
0208    0F 03 00 00                                     DD	L$541
020C    11 03 00 00                                     DD	L$542
0210    13 03 00 00                                     DD	L$543
0214    15 03 00 00                                     DD	L$544
0218    17 03 00 00                                     DD	L$545
021C    19 03 00 00                                     DD	L$546
0220    1B 03 00 00                                     DD	L$547
0224    1D 03 00 00                                     DD	L$548
0228    1F 03 00 00                                     DD	L$549
022C    21 03 00 00                                     DD	L$550
0230    23 03 00 00                                     DD	L$551
0234    25 03 00 00                                     DD	L$552
0238    27 03 00 00                                     DD	L$553
023C    29 03 00 00                                     DD	L$554
0240    2B 03 00 00                                     DD	L$555
0244    2D 03 00 00                                     DD	L$556
0248    2F 03 00 00                                     DD	L$557
024C    31 03 00 00                                     DD	L$558
0250    33 03 00 00                                     DD	L$559
0254    35 03 00 00                                     DD	L$560
0258    37 03 00 00                                     DD	L$561
025C    39 03 00 00                                     DD	L$562
0260    3B 03 00 00                                     DD	L$563
0264    3D 03 00 00                                     DD	L$564
0268    3F 03 00 00                                     DD	L$565
026C    41 03 00 00                                     DD	L$566
0270    43 03 00 00                                     DD	L$567
0274    45 03 00 00                                     DD	L$568
0278    47 03 00 00                                     DD	L$569
027C    49 03 00 00                                     DD	L$570
0280    4B 03 00 00                                     DD	L$571
0284    4D 03 00 00                                     DD	L$572
0288    4F 03 00 00                                     DD	L$573
028C    51 03 00 00                                     DD	L$574
0290    53 03 00 00                                     DD	L$575
0294    55 03 00 00                                     DD	L$576
0298    57 03 00 00                                     DD	L$577
029C    59 03 00 00                                     DD	L$578
02A0    5B 03 00 00                                     DD	L$579
02A4    5D 03 00 00                                     DD	L$580
02A8    5F 03 00 00                                     DD	L$581
02AC    61 03 00 00                                     DD	L$582
02B0    63 03 00 00                                     DD	L$583
02B4    65 03 00 00                                     DD	L$584
02B8    67 03 00 00                                     DD	L$585
02BC    69 03 00 00                                     DD	L$586
02C0    6B 03 00 00                                     DD	L$587
02C4    6D 03 00 00                                     DD	L$588
02C8    6F 03 00 00                                     DD	L$589
02CC    71 03 00 00                                     DD	L$590
02D0    73 03 00 00                                     DD	L$591
02D4    75 03 00 00                                     DD	L$592
02D8    77 03 00 00                                     DD	L$593
02DC    79 03 00 00                                     DD	L$594
02E0    7B 03 00 00                                     DD	L$595
02E4    7D 03 00 00                                     DD	L$596
02E8    7F 03 00 00                                     DD	L$597
02EC    81 03 00 00                                     DD	L$598
02F0    83 03 00 00                                     DD	L$599
02F4    85 03 00 00                                     DD	L$600
02F8    87 03 00 00                                     DD	L$601
02FC    89 03 00 00                                     DD	L$602
0300    8B 03 00 00                                     DD	L$603
0304    8D 03 00 00                                     DD	L$604
0308    8F 03 00 00                                     DD	L$605
030C    91 03 00 00                                     DD	L$606
0310    93 03 00 00                                     DD	L$607
0314    95 03 00 00                                     DD	L$608
0318    97 03 00 00                                     DD	L$609
031C    99 03 00 00                                     DD	L$610
0320    9B 03 00 00                                     DD	L$611
0324    9D 03 00 00                                     DD	L$612
0328    9F 03 00 00                                     DD	L$613
032C    A1 03 00 00                                     DD	L$614
0330    A3 03 00 00                                     DD	L$615
0334    A5 03 00 00                                     DD	L$616
0338    A7 03 00 00                                     DD	L$617
033C    A9 03 00 00                                     DD	L$618
0340    AB 03 00 00                                     DD	L$619
0344    AD 03 00 00                                     DD	L$620
0348                          TextEncodingPage far UTF8_LatinExtendedA:
0348    AF 03 00 00                                     DD	L$621
034C    B1 03 00 00                                     DD	L$622
0350    B3 03 00 00                                     DD	L$623
0354    B5 03 00 00                                     DD	L$624
0358    B7 03 00 00                                     DD	L$625
035C    B9 03 00 00                                     DD	L$626
0360    BB 03 00 00                                     DD	L$627
0364    BD 03 00 00                                     DD	L$628
0368    BF 03 00 00                                     DD	L$629
036C    C1 03 00 00                                     DD	L$630
0370    C3 03 00 00                                     DD	L$631
0374    C5 03 00 00                                     DD	L$632
0378    C7 03 00 00                                     DD	L$633
037C    C9 03 00 00                                     DD	L$634
0380    CB 03 00 00                                     DD	L$635
0384    CD 03 00 00                                     DD	L$636
0388    CF 03 00 00                                     DD	L$637
038C    D1 03 00 00                                     DD	L$638
0390    D3 03 00 00                                     DD	L$639
0394    D5 03 00 00                                     DD	L$640
0398    D7 03 00 00                                     DD	L$641
039C    D9 03 00 00                                     DD	L$642
03A0    DB 03 00 00                                     DD	L$643
03A4    DD 03 00 00                                     DD	L$644
03A8    DF 03 00 00                                     DD	L$645
03AC    E1 03 00 00                                     DD	L$646
03B0    E3 03 00 00                                     DD	L$647
03B4    E5 03 00 00                                     DD	L$648
03B8    E7 03 00 00                                     DD	L$649
03BC    E9 03 00 00                                     DD	L$650
03C0    EB 03 00 00                                     DD	L$651
03C4    ED 03 00 00                                     DD	L$652
03C8    EF 03 00 00                                     DD	L$653
03CC    F1 03 00 00                                     DD	L$654
03D0    F3 03 00 00                                     DD	L$655
03D4    F5 03 00 00                                     DD	L$656
03D8    F7 03 00 00                                     DD	L$657
03DC    F9 03 00 00                                     DD	L$658
03E0    FB 03 00 00                                     DD	L$659
03E4    FD 03 00 00                                     DD	L$660
03E8    FF 03 00 00                                     DD	L$661
03EC    01 04 00 00                                     DD	L$662
03F0    03 04 00 00                                     DD	L$663
03F4    05 04 00 00                                     DD	L$664
03F8    07 04 00 00                                     DD	L$665
03FC    09 04 00 00                                     DD	L$666
0400    0B 04 00 00                                     DD	L$667
0404    0D 04 00 00                                     DD	L$668
0408    0F 04 00 00                                     DD	L$669
040C    11 04 00 00                                     DD	L$670
0410    13 04 00 00                                     DD	L$671
0414    16 04 00 00                                     DD	L$672
0418    19 04 00 00                                     DD	L$673
041C    1B 04 00 00                                     DD	L$674
0420    1D 04 00 00                                     DD	L$675
0424    1F 04 00 00                                     DD	L$676
0428    21 04 00 00                                     DD	L$677
042C    23 04 00 00                                     DD	L$678
0430    25 04 00 00                                     DD	L$679
0434    27 04 00 00                                     DD	L$680
0438    29 04 00 00                                     DD	L$681
043C    2B 04 00 00                                     DD	L$682
0440    2D 04 00 00                                     DD	L$683
0444    2F 04 00 00                                     DD	L$684
0448    31 04 00 00                                     DD	L$685
044C    33 04 00 00                                     DD	L$686
0450    35 04 00 00                                     DD	L$687
0454    37 04 00 00                                     DD	L$688
0458    39 04 00 00                                     DD	L$689
045C    3B 04 00 00                                     DD	L$690
0460    3D 04 00 00                                     DD	L$691
0464    3F 04 00 00                                     DD	L$692
0468    41 04 00 00                                     DD	L$693
046C    43 04 00 00                                     DD	L$694
0470    46 04 00 00                                     DD	L$695
0474    48 04 00 00                                     DD	L$696
0478    4A 04 00 00                                     DD	L$697
047C    4C 04 00 00                                     DD	L$698
0480    4E 04 00 00                                     DD	L$699
0484    50 04 00 00                                     DD	L$700
0488    52 04 00 00                                     DD	L$701
048C    54 04 00 00                                     DD	L$702
0490    56 04 00 00                                     DD	L$703
0494    59 04 00 00                                     DD	L$704
0498    5C 04 00 00                                     DD	L$705
049C    5E 04 00 00                                     DD	L$706
04A0    60 04 00 00                                     DD	L$707
04A4    62 04 00 00                                     DD	L$708
04A8    64 04 00 00                                     DD	L$709
04AC    66 04 00 00                                     DD	L$710
04B0    68 04 00 00                                     DD	L$711
04B4    6A 04 00 00                                     DD	L$712
04B8    6C 04 00 00                                     DD	L$713
04BC    6E 04 00 00                                     DD	L$714
04C0    70 04 00 00                                     DD	L$715
04C4    72 04 00 00                                     DD	L$716
04C8    74 04 00 00                                     DD	L$717
04CC    76 04 00 00                                     DD	L$718
04D0    78 04 00 00                                     DD	L$719
04D4    7A 04 00 00                                     DD	L$720
04D8    7C 04 00 00                                     DD	L$721
04DC    7E 04 00 00                                     DD	L$722
04E0    80 04 00 00                                     DD	L$723
04E4    82 04 00 00                                     DD	L$724
04E8    84 04 00 00                                     DD	L$725
04EC    86 04 00 00                                     DD	L$726
04F0    88 04 00 00                                     DD	L$727
04F4    8A 04 00 00                                     DD	L$728
04F8    8C 04 00 00                                     DD	L$729
04FC    8E 04 00 00                                     DD	L$730
0500    90 04 00 00                                     DD	L$731
0504    92 04 00 00                                     DD	L$732
0508    94 04 00 00                                     DD	L$733
050C    96 04 00 00                                     DD	L$734
0510    98 04 00 00                                     DD	L$735
0514    9A 04 00 00                                     DD	L$736
0518    9C 04 00 00                                     DD	L$737
051C    9E 04 00 00                                     DD	L$738
0520    A0 04 00 00                                     DD	L$739
0524    A2 04 00 00                                     DD	L$740
0528    A4 04 00 00                                     DD	L$741
052C    A6 04 00 00                                     DD	L$742
0530    A8 04 00 00                                     DD	L$743
0534    AA 04 00 00                                     DD	L$744
0538    AC 04 00 00                                     DD	L$745
053C    AE 04 00 00                                     DD	L$746
0540    B0 04 00 00                                     DD	L$747
0544    B2 04 00 00                                     DD	L$748
0548                          TextEncodingPage far ISO_8859_2_Encoding:
0548    B4 04 00 00                                     DD	L$749
054C    B6 04 00 00                                     DD	L$750
0550    B7 04 00 00                                     DD	L$751
0554    B9 04 00 00                                     DD	L$752
0558    BA 04 00 00                                     DD	L$753
055C    BD 04 00 00                                     DD	L$754
0560    C1 04 00 00                                     DD	L$755
0564    C3 04 00 00                                     DD	L$756
0568    C5 04 00 00                                     DD	L$757
056C    C6 04 00 00                                     DD	L$758
0570    C8 04 00 00                                     DD	L$759
0574    CA 04 00 00                                     DD	L$760
0578    CC 04 00 00                                     DD	L$761
057C    CE 04 00 00                                     DD	L$762
0580    D0 04 00 00                                     DD	L$763
0584    D2 04 00 00                                     DD	L$764
0588    D4 04 00 00                                     DD	L$765
058C    D5 04 00 00                                     DD	L$766
0590    D7 04 00 00                                     DD	L$767
0594    D9 04 00 00                                     DD	L$768
0598    DB 04 00 00                                     DD	L$769
059C    DD 04 00 00                                     DD	L$770
05A0    DF 04 00 00                                     DD	L$771
05A4    E1 04 00 00                                     DD	L$772
05A8    E3 04 00 00                                     DD	L$773
05AC    E4 04 00 00                                     DD	L$774
05B0    E7 04 00 00                                     DD	L$775
05B4    E9 04 00 00                                     DD	L$776
05B8    EB 04 00 00                                     DD	L$777
05BC    ED 04 00 00                                     DD	L$778
05C0    EF 04 00 00                                     DD	L$779
05C4    F1 04 00 00                                     DD	L$780
05C8    F3 04 00 00                                     DD	L$781
05CC    F5 04 00 00                                     DD	L$782
05D0    F7 04 00 00                                     DD	L$783
05D4    F9 04 00 00                                     DD	L$784
05D8    FB 04 00 00                                     DD	L$785
05DC    FD 04 00 00                                     DD	L$786
05E0    FF 04 00 00                                     DD	L$787
05E4    01 05 00 00                                     DD	L$788
05E8    03 05 00 00                                     DD	L$789
05EC    05 05 00 00                                     DD	L$790
05F0    07 05 00 00                                     DD	L$791
05F4    09 05 00 00                                     DD	L$792
05F8    0B 05 00 00                                     DD	L$793
05FC    0D 05 00 00                                     DD	L$794
0600    0F 05 00 00                                     DD	L$795
0604    11 05 00 00                                     DD	L$796
0608    13 05 00 00                                     DD	L$797
060C    15 05 00 00                                     DD	L$798
0610    17 05 00 00                                     DD	L$799
0614    19 05 00 00                                     DD	L$800
0618    1B 05 00 00                                     DD	L$801
061C    1D 05 00 00                                     DD	L$802
0620    1F 05 00 00                                     DD	L$803
0624    21 05 00 00                                     DD	L$804
0628    23 05 00 00                                     DD	L$805
062C    25 05 00 00                                     DD	L$806
0630    27 05 00 00                                     DD	L$807
0634    29 05 00 00                                     DD	L$808
0638    2B 05 00 00                                     DD	L$809
063C    2D 05 00 00                                     DD	L$810
0640    2F 05 00 00                                     DD	L$811
0644    31 05 00 00                                     DD	L$812
0648    33 05 00 00                                     DD	L$813
064C    35 05 00 00                                     DD	L$814
0650    37 05 00 00                                     DD	L$815
0654    39 05 00 00                                     DD	L$816
0658    3B 05 00 00                                     DD	L$817
065C    3D 05 00 00                                     DD	L$818
0660    3F 05 00 00                                     DD	L$819
0664    41 05 00 00                                     DD	L$820
0668    43 05 00 00                                     DD	L$821
066C    45 05 00 00                                     DD	L$822
0670    47 05 00 00                                     DD	L$823
0674    49 05 00 00                                     DD	L$824
0678    4B 05 00 00                                     DD	L$825
067C    4D 05 00 00                                     DD	L$826
0680    4F 05 00 00                                     DD	L$827
0684    51 05 00 00                                     DD	L$828
0688    53 05 00 00                                     DD	L$829
068C    55 05 00 00                                     DD	L$830
0690    57 05 00 00                                     DD	L$831
0694    59 05 00 00                                     DD	L$832
0698    5B 05 00 00                                     DD	L$833
069C    5D 05 00 00                                     DD	L$834
06A0    5F 05 00 00                                     DD	L$835
06A4    61 05 00 00                                     DD	L$836
06A8    63 05 00 00                                     DD	L$837
06AC    65 05 00 00                                     DD	L$838
06B0    67 05 00 00                                     DD	L$839
06B4    69 05 00 00                                     DD	L$840
06B8    6B 05 00 00                                     DD	L$841
06BC    6D 05 00 00                                     DD	L$842
06C0    6F 05 00 00                                     DD	L$843
06C4    71 05 00 00                                     DD	L$844
06C8    73 05 00 00                                     DD	L$845
06CC    75 05 00 00                                     DD	L$846
06D0    77 05 00 00                                     DD	L$847
06D4    79 05 00 00                                     DD	L$848
06D8    7B 05 00 00                                     DD	L$849
06DC    7D 05 00 00                                     DD	L$850
06E0    7F 05 00 00                                     DD	L$851
06E4    81 05 00 00                                     DD	L$852
06E8    83 05 00 00                                     DD	L$853
06EC    85 05 00 00                                     DD	L$854
06F0    87 05 00 00                                     DD	L$855
06F4    89 05 00 00                                     DD	L$856
06F8    8B 05 00 00                                     DD	L$857
06FC    8D 05 00 00                                     DD	L$858
0700    8F 05 00 00                                     DD	L$859
0704    91 05 00 00                                     DD	L$860
0708    93 05 00 00                                     DD	L$861
070C    95 05 00 00                                     DD	L$862
0710    97 05 00 00                                     DD	L$863
0714    99 05 00 00                                     DD	L$864
0718    9B 05 00 00                                     DD	L$865
071C    9D 05 00 00                                     DD	L$866
0720    9F 05 00 00                                     DD	L$867
0724    A1 05 00 00                                     DD	L$868
0728    A3 05 00 00                                     DD	L$869
072C    A5 05 00 00                                     DD	L$870
0730    A7 05 00 00                                     DD	L$871
0734    A9 05 00 00                                     DD	L$872
0738    AB 05 00 00                                     DD	L$873
073C    AD 05 00 00                                     DD	L$874
0740    AF 05 00 00                                     DD	L$875
0744    B1 05 00 00                                     DD	L$876
0748                          TextEncodingPage far ISO_8859_1_Encoding:
0748    B3 05 00 00                                     DD	L$877
074C    B5 05 00 00                                     DD	L$878
0750    B6 05 00 00                                     DD	L$879
0754    B8 05 00 00                                     DD	L$880
0758    BA 05 00 00                                     DD	L$881
075C    BD 05 00 00                                     DD	L$882
0760    C1 05 00 00                                     DD	L$883
0764    C3 05 00 00                                     DD	L$884
0768    C5 05 00 00                                     DD	L$885
076C    C7 05 00 00                                     DD	L$886
0770    C9 05 00 00                                     DD	L$887
0774    CB 05 00 00                                     DD	L$888
0778    CD 05 00 00                                     DD	L$889
077C    D0 05 00 00                                     DD	L$890
0780    D1 05 00 00                                     DD	L$891
0784    D3 05 00 00                                     DD	L$892
0788    D4 05 00 00                                     DD	L$893
078C    D5 05 00 00                                     DD	L$894
0790    D7 05 00 00                                     DD	L$895
0794    D9 05 00 00                                     DD	L$896
0798    DB 05 00 00                                     DD	L$897
079C    DD 05 00 00                                     DD	L$898
07A0    DF 05 00 00                                     DD	L$899
07A4    E1 05 00 00                                     DD	L$900
07A8    E3 05 00 00                                     DD	L$901
07AC    E5 05 00 00                                     DD	L$902
07B0    E8 05 00 00                                     DD	L$903
07B4    EA 05 00 00                                     DD	L$904
07B8    EC 05 00 00                                     DD	L$905
07BC    EF 05 00 00                                     DD	L$906
07C0    F0 05 00 00                                     DD	L$907
07C4    F2 05 00 00                                     DD	L$908
07C8    F4 05 00 00                                     DD	L$909
07CC    F6 05 00 00                                     DD	L$910
07D0    F8 05 00 00                                     DD	L$911
07D4    FA 05 00 00                                     DD	L$912
07D8    FC 05 00 00                                     DD	L$913
07DC    FE 05 00 00                                     DD	L$914
07E0    00 06 00 00                                     DD	L$915
07E4    02 06 00 00                                     DD	L$916
07E8    04 06 00 00                                     DD	L$917
07EC    06 06 00 00                                     DD	L$918
07F0    08 06 00 00                                     DD	L$919
07F4    0A 06 00 00                                     DD	L$920
07F8    0C 06 00 00                                     DD	L$921
07FC    0E 06 00 00                                     DD	L$922
0800    10 06 00 00                                     DD	L$923
0804    12 06 00 00                                     DD	L$924
0808    14 06 00 00                                     DD	L$925
080C    16 06 00 00                                     DD	L$926
0810    18 06 00 00                                     DD	L$927
0814    1A 06 00 00                                     DD	L$928
0818    1C 06 00 00                                     DD	L$929
081C    1E 06 00 00                                     DD	L$930
0820    20 06 00 00                                     DD	L$931
0824    22 06 00 00                                     DD	L$932
0828    24 06 00 00                                     DD	L$933
082C    26 06 00 00                                     DD	L$934
0830    28 06 00 00                                     DD	L$935
0834    2A 06 00 00                                     DD	L$936
0838    2C 06 00 00                                     DD	L$937
083C    2E 06 00 00                                     DD	L$938
0840    30 06 00 00                                     DD	L$939
0844    32 06 00 00                                     DD	L$940
0848    34 06 00 00                                     DD	L$941
084C    36 06 00 00                                     DD	L$942
0850    38 06 00 00                                     DD	L$943
0854    3A 06 00 00                                     DD	L$944
0858    3C 06 00 00                                     DD	L$945
085C    3E 06 00 00                                     DD	L$946
0860    40 06 00 00                                     DD	L$947
0864    42 06 00 00                                     DD	L$948
0868    44 06 00 00                                     DD	L$949
086C    46 06 00 00                                     DD	L$950
0870    48 06 00 00                                     DD	L$951
0874    4A 06 00 00                                     DD	L$952
0878    4C 06 00 00                                     DD	L$953
087C    4E 06 00 00                                     DD	L$954
0880    50 06 00 00                                     DD	L$955
0884    52 06 00 00                                     DD	L$956
0888    54 06 00 00                                     DD	L$957
088C    56 06 00 00                                     DD	L$958
0890    58 06 00 00                                     DD	L$959
0894    5A 06 00 00                                     DD	L$960
0898    5C 06 00 00                                     DD	L$961
089C    5E 06 00 00                                     DD	L$962
08A0    60 06 00 00                                     DD	L$963
08A4    62 06 00 00                                     DD	L$964
08A8    64 06 00 00                                     DD	L$965
08AC    66 06 00 00                                     DD	L$966
08B0    68 06 00 00                                     DD	L$967
08B4    6A 06 00 00                                     DD	L$968
08B8    6C 06 00 00                                     DD	L$969
08BC    6E 06 00 00                                     DD	L$970
08C0    70 06 00 00                                     DD	L$971
08C4    72 06 00 00                                     DD	L$972
08C8    74 06 00 00                                     DD	L$973
08CC    76 06 00 00                                     DD	L$974
08D0    78 06 00 00                                     DD	L$975
08D4    7A 06 00 00                                     DD	L$976
08D8    7C 06 00 00                                     DD	L$977
08DC    7E 06 00 00                                     DD	L$978
08E0    80 06 00 00                                     DD	L$979
08E4    82 06 00 00                                     DD	L$980
08E8    84 06 00 00                                     DD	L$981
08EC    86 06 00 00                                     DD	L$982
08F0    88 06 00 00                                     DD	L$983
08F4    8A 06 00 00                                     DD	L$984
08F8    8C 06 00 00                                     DD	L$985
08FC    8E 06 00 00                                     DD	L$986
0900    90 06 00 00                                     DD	L$987
0904    92 06 00 00                                     DD	L$988
0908    94 06 00 00                                     DD	L$989
090C    96 06 00 00                                     DD	L$990
0910    98 06 00 00                                     DD	L$991
0914    9A 06 00 00                                     DD	L$992
0918    9C 06 00 00                                     DD	L$993
091C    9E 06 00 00                                     DD	L$994
0920    A0 06 00 00                                     DD	L$995
0924    A2 06 00 00                                     DD	L$996
0928    A4 06 00 00                                     DD	L$997
092C    A6 06 00 00                                     DD	L$998
0930    A8 06 00 00                                     DD	L$999
0934    AA 06 00 00                                     DD	L$1000
0938    AC 06 00 00                                     DD	L$1001
093C    AE 06 00 00                                     DD	L$1002
0940    B0 06 00 00                                     DD	L$1003
0944    B2 06 00 00                                     DD	L$1004
0948                          char const far * far ampersandEscapeSequences[]:
0948    B4 06 00 00                                     DD	L$1005
094C    B9 06 00 00                                     DD	L$1006
0950    BB 06 00 00                                     DD	L$1007
0954    BF 06 00 00                                     DD	L$1008
0958    C1 06 00 00                                     DD	L$1009
095C    C4 06 00 00                                     DD	L$1010
0960    C6 06 00 00                                     DD	L$1011
0964    C9 06 00 00                                     DD	L$1012
0968    CB 06 00 00                                     DD	L$1013
096C    D0 06 00 00                                     DD	L$1014
0970    D2 06 00 00                                     DD	L$1015
0974    D8 06 00 00                                     DD	L$1016
0978    DB 06 00 00                                     DD	L$1017
097C    E1 06 00 00                                     DD	L$1018
0980    E4 06 00 00                                     DD	L$1019
0984    E9 06 00 00                                     DD	L$1020
0988    EB 06 00 00                                     DD	L$1021
098C    F1 06 00 00                                     DD	L$1022
0990    F3 06 00 00                                     DD	L$1023
0994    F8 06 00 00                                     DD	L$1024
0998    FA 06 00 00                                     DD	L$1025
099C    00 07 00 00                                     DD	L$1026
09A0    02 07 00 00                                     DD	L$1027
09A4    09 07 00 00                                     DD	L$1028
09A8    0B 07 00 00                                     DD	L$1029
09AC    0F 07 00 00                                     DD	L$1030
09B0    11 07 00 00                                     DD	L$1031
09B4    18 07 00 00                                     DD	L$1032
09B8    1A 07 00 00                                     DD	L$1033
09BC    1F 07 00 00                                     DD	L$1034
09C0    21 07 00 00                                     DD	L$1035
09C4    25 07 00 00                                     DD	L$1036
09C8    27 07 00 00                                     DD	L$1037
09CC    2C 07 00 00                                     DD	L$1038
09D0    2E 07 00 00                                     DD	L$1039
09D4    33 07 00 00                                     DD	L$1040
09D8    35 07 00 00                                     DD	L$1041
09DC    3B 07 00 00                                     DD	L$1042
09E0    3D 07 00 00                                     DD	L$1043
09E4    41 07 00 00                                     DD	L$1044
09E8    43 07 00 00                                     DD	L$1045
09EC    47 07 00 00                                     DD	L$1046
09F0    49 07 00 00                                     DD	L$1047
09F4    4D 07 00 00                                     DD	L$1048
09F8    4F 07 00 00                                     DD	L$1049
09FC    54 07 00 00                                     DD	L$1050
0A00    56 07 00 00                                     DD	L$1051
0A04    5A 07 00 00                                     DD	L$1052
0A08    5C 07 00 00                                     DD	L$1053
0A0C    63 07 00 00                                     DD	L$1054
0A10    65 07 00 00                                     DD	L$1055
0A14    6A 07 00 00                                     DD	L$1056
0A18    6C 07 00 00                                     DD	L$1057
0A1C    71 07 00 00                                     DD	L$1058
0A20    73 07 00 00                                     DD	L$1059
0A24    79 07 00 00                                     DD	L$1060
0A28    7B 07 00 00                                     DD	L$1061
0A2C    81 07 00 00                                     DD	L$1062
0A30    83 07 00 00                                     DD	L$1063
0A34    88 07 00 00                                     DD	L$1064
0A38    8A 07 00 00                                     DD	L$1065
0A3C    91 07 00 00                                     DD	L$1066
0A40    93 07 00 00                                     DD	L$1067
0A44    99 07 00 00                                     DD	L$1068
0A48    9B 07 00 00                                     DD	L$1069
0A4C    A0 07 00 00                                     DD	L$1070
0A50    A2 07 00 00                                     DD	L$1071
0A54    A7 07 00 00                                     DD	L$1072
0A58    A9 07 00 00                                     DD	L$1073
0A5C    AF 07 00 00                                     DD	L$1074
0A60    B1 07 00 00                                     DD	L$1075
0A64    B8 07 00 00                                     DD	L$1076
0A68    BA 07 00 00                                     DD	L$1077
0A6C    C1 07 00 00                                     DD	L$1078
0A70    C3 07 00 00                                     DD	L$1079
0A74    CA 07 00 00                                     DD	L$1080
0A78    CC 07 00 00                                     DD	L$1081
0A7C    D3 07 00 00                                     DD	L$1082
0A80    D5 07 00 00                                     DD	L$1083
0A84    DC 07 00 00                                     DD	L$1084
0A88    DE 07 00 00                                     DD	L$1085
0A8C    E5 07 00 00                                     DD	L$1086
0A90    E7 07 00 00                                     DD	L$1087
0A94    ED 07 00 00                                     DD	L$1088
0A98    EF 07 00 00                                     DD	L$1089
0A9C    F6 07 00 00                                     DD	L$1090
0AA0    F8 07 00 00                                     DD	L$1091
0AA4    FD 07 00 00                                     DD	L$1092
0AA8    FF 07 00 00                                     DD	L$1093
0AAC    05 08 00 00                                     DD	L$1094
0AB0    07 08 00 00                                     DD	L$1095
0AB4    0D 08 00 00                                     DD	L$1096
0AB8    0F 08 00 00                                     DD	L$1097
0ABC    16 08 00 00                                     DD	L$1098
0AC0    18 08 00 00                                     DD	L$1099
0AC4    1F 08 00 00                                     DD	L$1100
0AC8    21 08 00 00                                     DD	L$1101
0ACC    28 08 00 00                                     DD	L$1102
0AD0    2A 08 00 00                                     DD	L$1103
0AD4    30 08 00 00                                     DD	L$1104
0AD8    32 08 00 00                                     DD	L$1105
0ADC    37 08 00 00                                     DD	L$1106
0AE0    39 08 00 00                                     DD	L$1107
0AE4    40 08 00 00                                     DD	L$1108
0AE8    42 08 00 00                                     DD	L$1109
0AEC    49 08 00 00                                     DD	L$1110
0AF0    4B 08 00 00                                     DD	L$1111
0AF4    51 08 00 00                                     DD	L$1112
0AF8    53 08 00 00                                     DD	L$1113
0AFC    58 08 00 00                                     DD	L$1114
0B00    5A 08 00 00                                     DD	L$1115
0B04    5E 08 00 00                                     DD	L$1116
0B08    60 08 00 00                                     DD	L$1117
0B0C    67 08 00 00                                     DD	L$1118
0B10    69 08 00 00                                     DD	L$1119
0B14    70 08 00 00                                     DD	L$1120
0B18    72 08 00 00                                     DD	L$1121
0B1C    79 08 00 00                                     DD	L$1122
0B20    7B 08 00 00                                     DD	L$1123
0B24    81 08 00 00                                     DD	L$1124
0B28    83 08 00 00                                     DD	L$1125
0B2C    8A 08 00 00                                     DD	L$1126
0B30    8C 08 00 00                                     DD	L$1127
0B34    91 08 00 00                                     DD	L$1128
0B38    93 08 00 00                                     DD	L$1129
0B3C    99 08 00 00                                     DD	L$1130
0B40    9B 08 00 00                                     DD	L$1131
0B44    A2 08 00 00                                     DD	L$1132
0B48    A4 08 00 00                                     DD	L$1133
0B4C    AB 08 00 00                                     DD	L$1134
0B50    AD 08 00 00                                     DD	L$1135
0B54    B4 08 00 00                                     DD	L$1136
0B58    B6 08 00 00                                     DD	L$1137
0B5C    BC 08 00 00                                     DD	L$1138
0B60    BE 08 00 00                                     DD	L$1139
0B64    C3 08 00 00                                     DD	L$1140
0B68    C5 08 00 00                                     DD	L$1141
0B6C    CC 08 00 00                                     DD	L$1142
0B70    CE 08 00 00                                     DD	L$1143
0B74    D4 08 00 00                                     DD	L$1144
0B78    D6 08 00 00                                     DD	L$1145
0B7C    DC 08 00 00                                     DD	L$1146
0B80    DE 08 00 00                                     DD	L$1147
0B84    E5 08 00 00                                     DD	L$1148
0B88    E7 08 00 00                                     DD	L$1149
0B8C    EE 08 00 00                                     DD	L$1150
0B90    F0 08 00 00                                     DD	L$1151
0B94    F6 08 00 00                                     DD	L$1152
0B98    F8 08 00 00                                     DD	L$1153
0B9C    FF 08 00 00                                     DD	L$1154
0BA0    01 09 00 00                                     DD	L$1155
0BA4    06 09 00 00                                     DD	L$1156
0BA8    08 09 00 00                                     DD	L$1157
0BAC    0E 09 00 00                                     DD	L$1158
0BB0    10 09 00 00                                     DD	L$1159
0BB4    16 09 00 00                                     DD	L$1160
0BB8    18 09 00 00                                     DD	L$1161
0BBC    1F 09 00 00                                     DD	L$1162
0BC0    21 09 00 00                                     DD	L$1163
0BC4    28 09 00 00                                     DD	L$1164
0BC8    2A 09 00 00                                     DD	L$1165
0BCC    31 09 00 00                                     DD	L$1166
0BD0    33 09 00 00                                     DD	L$1167
0BD4    39 09 00 00                                     DD	L$1168
0BD8    3B 09 00 00                                     DD	L$1169
0BDC    40 09 00 00                                     DD	L$1170
0BE0    42 09 00 00                                     DD	L$1171
0BE4    49 09 00 00                                     DD	L$1172
0BE8    4B 09 00 00                                     DD	L$1173
0BEC    52 09 00 00                                     DD	L$1174
0BF0    54 09 00 00                                     DD	L$1175
0BF4    5A 09 00 00                                     DD	L$1176
0BF8    5C 09 00 00                                     DD	L$1177
0BFC    61 09 00 00                                     DD	L$1178
0C00    63 09 00 00                                     DD	L$1179
0C04    67 09 00 00                                     DD	L$1180
0C08    69 09 00 00                                     DD	L$1181
0C0C    70 09 00 00                                     DD	L$1182
0C10    72 09 00 00                                     DD	L$1183
0C14    79 09 00 00                                     DD	L$1184
0C18    7B 09 00 00                                     DD	L$1185
0C1C    82 09 00 00                                     DD	L$1186
0C20    84 09 00 00                                     DD	L$1187
0C24    8A 09 00 00                                     DD	L$1188
0C28    8C 09 00 00                                     DD	L$1189
0C2C    93 09 00 00                                     DD	L$1190
0C30    95 09 00 00                                     DD	L$1191
0C34    9A 09 00 00                                     DD	L$1192
0C38    9C 09 00 00                                     DD	L$1193
0C3C    A3 09 00 00                                     DD	L$1194
0C40    A5 09 00 00                                     DD	L$1195
0C44    AC 09 00 00                                     DD	L$1196
0C48    AE 09 00 00                                     DD	L$1197
0C4C    B5 09 00 00                                     DD	L$1198
0C50    B7 09 00 00                                     DD	L$1199
0C54    BE 09 00 00                                     DD	L$1200
0C58    C0 09 00 00                                     DD	L$1201
0C5C    C6 09 00 00                                     DD	L$1202
0C60    C8 09 00 00                                     DD	L$1203
0C64    CD 09 00 00                                     DD	L$1204
0C68    CF 09 00 00                                     DD	L$1205
0C6C    D6 09 00 00                                     DD	L$1206
0C70    D8 09 00 00                                     DD	L$1207
0C74    DE 09 00 00                                     DD	L$1208
0C78    E0 09 00 00                                     DD	L$1209
0C7C    E5 09 00 00                                     DD	L$1210
0C80                          NamedColour far namedColours[]:
0C80    E7 09 00 00                                     DD	L$1211
0C84    00 00                                           ..
0C86    ED 09 00 00                                     DD	L$1212
0C8A    FF 00                                           ..
0C8C    F3 09 00 00                                     DD	L$1213
0C90    92 00                                           ..
0C92    F8 09 00 00                                     DD	L$1214
0C96    92 00                                           ..
0C98    FD 09 00 00                                     DD	L$1215
0C9C    B6 00                                           ..
0C9E    04 0A 00 00                                     DD	L$1216
0CA2    E0 00                                           ..
0CA4    08 0A 00 00                                     DD	L$1217
0CA8    80 00                                           ..
0CAA    0F 0A 00 00                                     DD	L$1218
0CAE    FC 00                                           ..
0CB0    16 0A 00 00                                     DD	L$1219
0CB4    90 00                                           ..
0CB6    1C 0A 00 00                                     DD	L$1220
0CBA    1C 00                                           ..
0CBC    21 0A 00 00                                     DD	L$1221
0CC0    10 00                                           ..
0CC2    27 0A 00 00                                     DD	L$1222
0CC6    1F 00                                           ..
0CC8    2C 0A 00 00                                     DD	L$1223
0CCC    12 00                                           ..
0CCE    31 0A 00 00                                     DD	L$1224
0CD2    03 00                                           ..
0CD4    36 0A 00 00                                     DD	L$1225
0CD8    02 00                                           ..
0CDA    3B 0A 00 00                                     DD	L$1226
0CDE    E3 00                                           ..
0CE0    43 0A 00 00                                     DD	L$1227
0CE4    82 00                                           ..
0CE6    4A 0A 00 00                                     DD	L$1228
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
0092    72 73 65 72 00                                  rser.
0097                          L$390:
0097    42 4F 4F 54 20 70 61 72 73 65 72 20 66 69 6E 69 BOOT parser fini
00A7    73 68 20 62 65 67 69 6E 20 73 74 61 74 65 3D 25 sh begin state=%
00B7    64 20 74 65 78 74 3D 25 75 00                   d text=%u.
00C1                          L$391:
00C1    42 4F 4F 54 20 70 61 72 73 65 72 20 66 69 6E 69 BOOT parser fini
00D1    73 68 20 66 6C 75 73 68 65 64 00                sh flushed.
00DC                          L$392:
00DC    42 4F 4F 54 20 70 61 72 73 65 72 20 66 69 6E 69 BOOT parser fini
00EC    73 68 20 6D 61 72 6B 20 6C 61 79 6F 75 74 20 62 sh mark layout b
00FC    65 67 69 6E 00                                  egin.
0101                          L$393:
0101    42 4F 4F 54 20 70 61 72 73 65 72 20 66 69 6E 69 BOOT parser fini
0111    73 68 20 73 74 6F 70 20 6C 6F 61 64 20 62 65 67 sh stop load beg
0121    69 6E 00                                        in.
0124                          L$394:
0124    42 4F 4F 54 20 70 61 72 73 65 72 20 66 69 6E 69 BOOT parser fini
0134    73 68 20 64 6F 6E 65 00                         sh done.
013C                          L$395:
013C    73 63 72 69 70 74 00                            script.
0143                          L$396:
0143    61 6C 69 67 6E 00                               align.
0149                          L$397:
0149    63 65 6E 74 65 72 00                            center.
0150                          L$398:
0150    6C 65 66 74 00                                  left.
0155                          L$399:
0155    72 69 67 68 74 00                               right.
015B                          L$400:
015B    6E 61 6D 65 00                                  name.
0160                          L$401:
0160    75 74 66 2D 38 00                               utf-8.
0166                          L$402:
0166    75 74 66 38 00                                  utf8.
016B                          L$403:
016B    49 53 4F 2D 38 38 35 39 2D 31 00                ISO-8859-1.
0176                          L$404:
0176    57 69 6E 64 6F 77 73 2D 31 32 35 32 00          Windows-1252.
0183                          L$405:
0183    49 53 4F 2D 38 38 35 39 2D 32 00                ISO-8859-2.
018E                          L$406:
018E    57 69 6E 64 6F 77 73 2D 31 32 35 30 00          Windows-1250.
019B                          L$407:
019B    57 69 6E 64 6F 77 73 2D 31 32 35 31 00          Windows-1251.
01A8                          L$408:
01A8    43 50 31 32 35 31 00                            CP1251.
01AF                          L$409:
01AF    43 50 2D 31 32 35 31 00                         CP-1251.
01B7                          L$410:
01B7    43 50 38 36 36 00                               CP866.
01BD                          L$411:
01BD    43 50 2D 38 36 36 00                            CP-866.
01C4                          L$412:
01C4    49 42 4D 38 36 36 00                            IBM866.
01CB                          L$413:
01CB    38 36 36 00                                     866.
01CF                          L$414:
01CF    41 00                                           A.
01D1                          L$415:
01D1    42 00                                           B.
01D3                          L$416:
01D3    56 00                                           V.
01D5                          L$417:
01D5    47 00                                           G.
01D7                          L$418:
01D7    44 00                                           D.
01D9                          L$419:
01D9    45 00                                           E.
01DB                          L$420:
01DB    5A 68 00                                        Zh.
01DE                          L$421:
01DE    5A 00                                           Z.
01E0                          L$422:
01E0    49 00                                           I.
01E2                          L$423:
01E2    59 00                                           Y.
01E4                          L$424:
01E4    4B 00                                           K.
01E6                          L$425:
01E6    4C 00                                           L.
01E8                          L$426:
01E8    4D 00                                           M.
01EA                          L$427:
01EA    4E 00                                           N.
01EC                          L$428:
01EC    4F 00                                           O.
01EE                          L$429:
01EE    50 00                                           P.
01F0                          L$430:
01F0    52 00                                           R.
01F2                          L$431:
01F2    53 00                                           S.
01F4                          L$432:
01F4    54 00                                           T.
01F6                          L$433:
01F6    55 00                                           U.
01F8                          L$434:
01F8    46 00                                           F.
01FA                          L$435:
01FA    4B 68 00                                        Kh.
01FD                          L$436:
01FD    54 73 00                                        Ts.
0200                          L$437:
0200    43 68 00                                        Ch.
0203                          L$438:
0203    53 68 00                                        Sh.
0206                          L$439:
0206    53 63 68 00                                     Sch.
020A                          L$440:
020A    00                                              .
020B                          L$441:
020B    59 00                                           Y.
020D                          L$442:
020D    00                                              .
020E                          L$443:
020E    45 00                                           E.
0210                          L$444:
0210    59 75 00                                        Yu.
0213                          L$445:
0213    59 61 00                                        Ya.
0216                          L$446:
0216    61 00                                           a.
0218                          L$447:
0218    62 00                                           b.
021A                          L$448:
021A    76 00                                           v.
021C                          L$449:
021C    67 00                                           g.
021E                          L$450:
021E    64 00                                           d.
0220                          L$451:
0220    65 00                                           e.
0222                          L$452:
0222    7A 68 00                                        zh.
0225                          L$453:
0225    7A 00                                           z.
0227                          L$454:
0227    69 00                                           i.
0229                          L$455:
0229    79 00                                           y.
022B                          L$456:
022B    6B 00                                           k.
022D                          L$457:
022D    6C 00                                           l.
022F                          L$458:
022F    6D 00                                           m.
0231                          L$459:
0231    6E 00                                           n.
0233                          L$460:
0233    6F 00                                           o.
0235                          L$461:
0235    70 00                                           p.
0237                          L$462:
0237    72 00                                           r.
0239                          L$463:
0239    73 00                                           s.
023B                          L$464:
023B    74 00                                           t.
023D                          L$465:
023D    75 00                                           u.
023F                          L$466:
023F    66 00                                           f.
0241                          L$467:
0241    6B 68 00                                        kh.
0244                          L$468:
0244    74 73 00                                        ts.
0247                          L$469:
0247    63 68 00                                        ch.
024A                          L$470:
024A    73 68 00                                        sh.
024D                          L$471:
024D    73 63 68 00                                     sch.
0251                          L$472:
0251    00                                              .
0252                          L$473:
0252    79 00                                           y.
0254                          L$474:
0254    00                                              .
0255                          L$475:
0255    65 00                                           e.
0257                          L$476:
0257    79 75 00                                        yu.
025A                          L$477:
025A    79 61 00                                        ya.
025D                          L$478:
025D    59 6F 00                                        Yo.
0260                          L$479:
0260    79 6F 00                                        yo.
0263                          L$480:
0263    59 6F 00                                        Yo.
0266                          L$481:
0266    79 6F 00                                        yo.
0269                          L$482:
0269    3F 00                                           ?.
026B                          L$483:
026B    3F 00                                           ?.
026D                          L$484:
026D    3F 00                                           ?.
026F                          L$485:
026F    4F 75 74 20 6F 66 20 6D 65 6D 6F 72 79 20 6C 6F Out of memory lo
027F    61 64 69 6E 67 20 70 61 67 65 00                ading page.
028A                          L$486:
028A    2F 73 63 72 69 70 74 00                         /script.
0292                          L$487:
0292    63 68 61 72 73 65 74 00                         charset.
029A                          L$488:
029A    74 65 78 74 2F 70 6C 61 69 6E 00                text/plain.
02A5                          L$489:
02A5    69 6D 61 67 65 2F 67 69 66 00                   image/gif.
02AF                          L$490:
02AF    69 6D 61 67 65 2F 70 6E 67 00                   image/png.
02B9                          L$491:
02B9    69 6D 61 67 65 2F 6A 70 65 67 00                image/jpeg.
02C4                          L$492:
02C4    74 65 78 74 2F 68 74 6D 6C 00                   text/html.
02CE                          L$493:
02CE    00                                              .
02CF                          L$494:
02CF    00                                              .
02D0                          L$495:
02D0    00                                              .
02D1                          L$496:
02D1    00                                              .
02D2                          L$497:
02D2    00                                              .
02D3                          L$498:
02D3    0A 00                                           ..
02D5                          L$499:
02D5    00                                              .
02D6                          L$500:
02D6    00                                              .
02D7                          L$501:
02D7    00                                              .
02D8                          L$502:
02D8    00                                              .
02D9                          L$503:
02D9    00                                              .
02DA                          L$504:
02DA    00                                              .
02DB                          L$505:
02DB    00                                              .
02DC                          L$506:
02DC    00                                              .
02DD                          L$507:
02DD    00                                              .
02DE                          L$508:
02DE    00                                              .
02DF                          L$509:
02DF    00                                              .
02E0                          L$510:
02E0    00                                              .
02E1                          L$511:
02E1    00                                              .
02E2                          L$512:
02E2    00                                              .
02E3                          L$513:
02E3    00                                              .
02E4                          L$514:
02E4    00                                              .
02E5                          L$515:
02E5    00                                              .
02E6                          L$516:
02E6    00                                              .
02E7                          L$517:
02E7    00                                              .
02E8                          L$518:
02E8    00                                              .
02E9                          L$519:
02E9    00                                              .
02EA                          L$520:
02EA    00                                              .
02EB                          L$521:
02EB    00                                              .
02EC                          L$522:
02EC    00                                              .
02ED                          L$523:
02ED    00                                              .
02EE                          L$524:
02EE    00                                              .
02EF                          L$525:
02EF    A0 00                                           ..
02F1                          L$526:
02F1    A1 00                                           ..
02F3                          L$527:
02F3    A2 00                                           ..
02F5                          L$528:
02F5    A3 00                                           ..
02F7                          L$529:
02F7    A4 00                                           ..
02F9                          L$530:
02F9    A5 00                                           ..
02FB                          L$531:
02FB    A6 00                                           ..
02FD                          L$532:
02FD    A7 00                                           ..
02FF                          L$533:
02FF    A8 00                                           ..
0301                          L$534:
0301    A9 00                                           ..
0303                          L$535:
0303    AA 00                                           ..
0305                          L$536:
0305    AB 00                                           ..
0307                          L$537:
0307    AC 00                                           ..
0309                          L$538:
0309    AD 00                                           ..
030B                          L$539:
030B    AE 00                                           ..
030D                          L$540:
030D    AF 00                                           ..
030F                          L$541:
030F    B0 00                                           ..
0311                          L$542:
0311    B1 00                                           ..
0313                          L$543:
0313    B2 00                                           ..
0315                          L$544:
0315    B3 00                                           ..
0317                          L$545:
0317    B4 00                                           ..
0319                          L$546:
0319    B5 00                                           ..
031B                          L$547:
031B    B6 00                                           ..
031D                          L$548:
031D    B7 00                                           ..
031F                          L$549:
031F    B8 00                                           ..
0321                          L$550:
0321    B9 00                                           ..
0323                          L$551:
0323    BA 00                                           ..
0325                          L$552:
0325    BB 00                                           ..
0327                          L$553:
0327    BC 00                                           ..
0329                          L$554:
0329    BD 00                                           ..
032B                          L$555:
032B    BE 00                                           ..
032D                          L$556:
032D    BF 00                                           ..
032F                          L$557:
032F    C0 00                                           ..
0331                          L$558:
0331    C1 00                                           ..
0333                          L$559:
0333    C2 00                                           ..
0335                          L$560:
0335    C3 00                                           ..
0337                          L$561:
0337    C4 00                                           ..
0339                          L$562:
0339    C5 00                                           ..
033B                          L$563:
033B    C6 00                                           ..
033D                          L$564:
033D    C7 00                                           ..
033F                          L$565:
033F    C8 00                                           ..
0341                          L$566:
0341    C9 00                                           ..
0343                          L$567:
0343    CA 00                                           ..
0345                          L$568:
0345    CB 00                                           ..
0347                          L$569:
0347    CC 00                                           ..
0349                          L$570:
0349    CD 00                                           ..
034B                          L$571:
034B    CE 00                                           ..
034D                          L$572:
034D    CF 00                                           ..
034F                          L$573:
034F    D0 00                                           ..
0351                          L$574:
0351    D1 00                                           ..
0353                          L$575:
0353    D2 00                                           ..
0355                          L$576:
0355    D3 00                                           ..
0357                          L$577:
0357    D4 00                                           ..
0359                          L$578:
0359    D5 00                                           ..
035B                          L$579:
035B    D6 00                                           ..
035D                          L$580:
035D    D7 00                                           ..
035F                          L$581:
035F    D8 00                                           ..
0361                          L$582:
0361    D9 00                                           ..
0363                          L$583:
0363    DA 00                                           ..
0365                          L$584:
0365    DB 00                                           ..
0367                          L$585:
0367    DC 00                                           ..
0369                          L$586:
0369    DD 00                                           ..
036B                          L$587:
036B    DE 00                                           ..
036D                          L$588:
036D    DF 00                                           ..
036F                          L$589:
036F    E0 00                                           ..
0371                          L$590:
0371    E1 00                                           ..
0373                          L$591:
0373    E2 00                                           ..
0375                          L$592:
0375    E3 00                                           ..
0377                          L$593:
0377    E4 00                                           ..
0379                          L$594:
0379    E5 00                                           ..
037B                          L$595:
037B    E6 00                                           ..
037D                          L$596:
037D    E7 00                                           ..
037F                          L$597:
037F    E8 00                                           ..
0381                          L$598:
0381    E9 00                                           ..
0383                          L$599:
0383    EA 00                                           ..
0385                          L$600:
0385    EB 00                                           ..
0387                          L$601:
0387    EC 00                                           ..
0389                          L$602:
0389    ED 00                                           ..
038B                          L$603:
038B    EE 00                                           ..
038D                          L$604:
038D    EF 00                                           ..
038F                          L$605:
038F    F0 00                                           ..
0391                          L$606:
0391    F1 00                                           ..
0393                          L$607:
0393    F2 00                                           ..
0395                          L$608:
0395    F3 00                                           ..
0397                          L$609:
0397    F4 00                                           ..
0399                          L$610:
0399    F5 00                                           ..
039B                          L$611:
039B    F6 00                                           ..
039D                          L$612:
039D    F7 00                                           ..
039F                          L$613:
039F    F8 00                                           ..
03A1                          L$614:
03A1    F9 00                                           ..
03A3                          L$615:
03A3    FA 00                                           ..
03A5                          L$616:
03A5    FB 00                                           ..
03A7                          L$617:
03A7    FC 00                                           ..
03A9                          L$618:
03A9    FD 00                                           ..
03AB                          L$619:
03AB    FE 00                                           ..
03AD                          L$620:
03AD    FF 00                                           ..
03AF                          L$621:
03AF    41 00                                           A.
03B1                          L$622:
03B1    61 00                                           a.
03B3                          L$623:
03B3    41 00                                           A.
03B5                          L$624:
03B5    61 00                                           a.
03B7                          L$625:
03B7    41 00                                           A.
03B9                          L$626:
03B9    61 00                                           a.
03BB                          L$627:
03BB    43 00                                           C.
03BD                          L$628:
03BD    63 00                                           c.
03BF                          L$629:
03BF    43 00                                           C.
03C1                          L$630:
03C1    63 00                                           c.
03C3                          L$631:
03C3    43 00                                           C.
03C5                          L$632:
03C5    63 00                                           c.
03C7                          L$633:
03C7    43 00                                           C.
03C9                          L$634:
03C9    63 00                                           c.
03CB                          L$635:
03CB    44 00                                           D.
03CD                          L$636:
03CD    64 00                                           d.
03CF                          L$637:
03CF    44 00                                           D.
03D1                          L$638:
03D1    64 00                                           d.
03D3                          L$639:
03D3    45 00                                           E.
03D5                          L$640:
03D5    65 00                                           e.
03D7                          L$641:
03D7    45 00                                           E.
03D9                          L$642:
03D9    65 00                                           e.
03DB                          L$643:
03DB    45 00                                           E.
03DD                          L$644:
03DD    65 00                                           e.
03DF                          L$645:
03DF    45 00                                           E.
03E1                          L$646:
03E1    65 00                                           e.
03E3                          L$647:
03E3    45 00                                           E.
03E5                          L$648:
03E5    65 00                                           e.
03E7                          L$649:
03E7    47 00                                           G.
03E9                          L$650:
03E9    67 00                                           g.
03EB                          L$651:
03EB    47 00                                           G.
03ED                          L$652:
03ED    67 00                                           g.
03EF                          L$653:
03EF    47 00                                           G.
03F1                          L$654:
03F1    67 00                                           g.
03F3                          L$655:
03F3    47 00                                           G.
03F5                          L$656:
03F5    67 00                                           g.
03F7                          L$657:
03F7    48 00                                           H.
03F9                          L$658:
03F9    68 00                                           h.
03FB                          L$659:
03FB    48 00                                           H.
03FD                          L$660:
03FD    68 00                                           h.
03FF                          L$661:
03FF    49 00                                           I.
0401                          L$662:
0401    69 00                                           i.
0403                          L$663:
0403    49 00                                           I.
0405                          L$664:
0405    69 00                                           i.
0407                          L$665:
0407    49 00                                           I.
0409                          L$666:
0409    69 00                                           i.
040B                          L$667:
040B    49 00                                           I.
040D                          L$668:
040D    69 00                                           i.
040F                          L$669:
040F    49 00                                           I.
0411                          L$670:
0411    69 00                                           i.
0413                          L$671:
0413    49 4A 00                                        IJ.
0416                          L$672:
0416    69 6A 00                                        ij.
0419                          L$673:
0419    4A 00                                           J.
041B                          L$674:
041B    6A 00                                           j.
041D                          L$675:
041D    4B 00                                           K.
041F                          L$676:
041F    6B 00                                           k.
0421                          L$677:
0421    6B 00                                           k.
0423                          L$678:
0423    4C 00                                           L.
0425                          L$679:
0425    6C 00                                           l.
0427                          L$680:
0427    4C 00                                           L.
0429                          L$681:
0429    6C 00                                           l.
042B                          L$682:
042B    4C 00                                           L.
042D                          L$683:
042D    6C 00                                           l.
042F                          L$684:
042F    4C 00                                           L.
0431                          L$685:
0431    6C 00                                           l.
0433                          L$686:
0433    4C 00                                           L.
0435                          L$687:
0435    6C 00                                           l.
0437                          L$688:
0437    4E 00                                           N.
0439                          L$689:
0439    6E 00                                           n.
043B                          L$690:
043B    4E 00                                           N.
043D                          L$691:
043D    6E 00                                           n.
043F                          L$692:
043F    4E 00                                           N.
0441                          L$693:
0441    6E 00                                           n.
0443                          L$694:
0443    27 6E 00                                        'n.
0446                          L$695:
0446    4E 00                                           N.
0448                          L$696:
0448    6E 00                                           n.
044A                          L$697:
044A    4F 00                                           O.
044C                          L$698:
044C    6F 00                                           o.
044E                          L$699:
044E    4F 00                                           O.
0450                          L$700:
0450    6F 00                                           o.
0452                          L$701:
0452    4F 00                                           O.
0454                          L$702:
0454    6F 00                                           o.
0456                          L$703:
0456    4F 45 00                                        OE.
0459                          L$704:
0459    6F 65 00                                        oe.
045C                          L$705:
045C    52 00                                           R.
045E                          L$706:
045E    72 00                                           r.
0460                          L$707:
0460    52 00                                           R.
0462                          L$708:
0462    72 00                                           r.
0464                          L$709:
0464    52 00                                           R.
0466                          L$710:
0466    72 00                                           r.
0468                          L$711:
0468    53 00                                           S.
046A                          L$712:
046A    73 00                                           s.
046C                          L$713:
046C    53 00                                           S.
046E                          L$714:
046E    73 00                                           s.
0470                          L$715:
0470    53 00                                           S.
0472                          L$716:
0472    73 00                                           s.
0474                          L$717:
0474    53 00                                           S.
0476                          L$718:
0476    73 00                                           s.
0478                          L$719:
0478    54 00                                           T.
047A                          L$720:
047A    74 00                                           t.
047C                          L$721:
047C    54 00                                           T.
047E                          L$722:
047E    74 00                                           t.
0480                          L$723:
0480    54 00                                           T.
0482                          L$724:
0482    74 00                                           t.
0484                          L$725:
0484    55 00                                           U.
0486                          L$726:
0486    75 00                                           u.
0488                          L$727:
0488    55 00                                           U.
048A                          L$728:
048A    75 00                                           u.
048C                          L$729:
048C    55 00                                           U.
048E                          L$730:
048E    75 00                                           u.
0490                          L$731:
0490    55 00                                           U.
0492                          L$732:
0492    75 00                                           u.
0494                          L$733:
0494    55 00                                           U.
0496                          L$734:
0496    75 00                                           u.
0498                          L$735:
0498    55 00                                           U.
049A                          L$736:
049A    75 00                                           u.
049C                          L$737:
049C    57 00                                           W.
049E                          L$738:
049E    77 00                                           w.
04A0                          L$739:
04A0    59 00                                           Y.
04A2                          L$740:
04A2    79 00                                           y.
04A4                          L$741:
04A4    59 00                                           Y.
04A6                          L$742:
04A6    5A 00                                           Z.
04A8                          L$743:
04A8    7A 00                                           z.
04AA                          L$744:
04AA    5A 00                                           Z.
04AC                          L$745:
04AC    7A 00                                           z.
04AE                          L$746:
04AE    5A 00                                           Z.
04B0                          L$747:
04B0    7A 00                                           z.
04B2                          L$748:
04B2    73 00                                           s.
04B4                          L$749:
04B4    45 00                                           E.
04B6                          L$750:
04B6    00                                              .
04B7                          L$751:
04B7    2C 00                                           ,.
04B9                          L$752:
04B9    00                                              .
04BA                          L$753:
04BA    2C 2C 00                                        ,,.
04BD                          L$754:
04BD    2E 2E 2E 00                                     ....
04C1                          L$755:
04C1    2B 00                                           +.
04C3                          L$756:
04C3    2B 00                                           +.
04C5                          L$757:
04C5    00                                              .
04C6                          L$758:
04C6    25 00                                           %.
04C8                          L$759:
04C8    53 00                                           S.
04CA                          L$760:
04CA    3C 00                                           <.
04CC                          L$761:
04CC    53 00                                           S.
04CE                          L$762:
04CE    54 00                                           T.
04D0                          L$763:
04D0    5A 00                                           Z.
04D2                          L$764:
04D2    5A 00                                           Z.
04D4                          L$765:
04D4    00                                              .
04D5                          L$766:
04D5    27 00                                           '.
04D7                          L$767:
04D7    27 00                                           '.
04D9                          L$768:
04D9    22 00                                           ".
04DB                          L$769:
04DB    22 00                                           ".
04DD                          L$770:
04DD    95 00                                           ..
04DF                          L$771:
04DF    2D 00                                           -.
04E1                          L$772:
04E1    2D 00                                           -.
04E3                          L$773:
04E3    00                                              .
04E4                          L$774:
04E4    54 4D 00                                        TM.
04E7                          L$775:
04E7    73 00                                           s.
04E9                          L$776:
04E9    3E 00                                           >.
04EB                          L$777:
04EB    73 00                                           s.
04ED                          L$778:
04ED    74 00                                           t.
04EF                          L$779:
04EF    7A 00                                           z.
04F1                          L$780:
04F1    7A 00                                           z.
04F3                          L$781:
04F3    20 00                                            .
04F5                          L$782:
04F5    5E 00                                           ^.
04F7                          L$783:
04F7    5E 00                                           ^.
04F9                          L$784:
04F9    4C 00                                           L.
04FB                          L$785:
04FB    A4 00                                           ..
04FD                          L$786:
04FD    41 00                                           A.
04FF                          L$787:
04FF    A6 00                                           ..
0501                          L$788:
0501    A7 00                                           ..
0503                          L$789:
0503    A8 00                                           ..
0505                          L$790:
0505    A9 00                                           ..
0507                          L$791:
0507    53 00                                           S.
0509                          L$792:
0509    AB 00                                           ..
050B                          L$793:
050B    AC 00                                           ..
050D                          L$794:
050D    AD 00                                           ..
050F                          L$795:
050F    AE 00                                           ..
0511                          L$796:
0511    5A 00                                           Z.
0513                          L$797:
0513    B0 00                                           ..
0515                          L$798:
0515    B1 00                                           ..
0517                          L$799:
0517    2C 00                                           ,.
0519                          L$800:
0519    6C 00                                           l.
051B                          L$801:
051B    B4 00                                           ..
051D                          L$802:
051D    B5 00                                           ..
051F                          L$803:
051F    B6 00                                           ..
0521                          L$804:
0521    B7 00                                           ..
0523                          L$805:
0523    B8 00                                           ..
0525                          L$806:
0525    61 00                                           a.
0527                          L$807:
0527    73 00                                           s.
0529                          L$808:
0529    BB 00                                           ..
052B                          L$809:
052B    4C 00                                           L.
052D                          L$810:
052D    22 00                                           ".
052F                          L$811:
052F    6C 00                                           l.
0531                          L$812:
0531    7A 00                                           z.
0533                          L$813:
0533    52 00                                           R.
0535                          L$814:
0535    C1 00                                           ..
0537                          L$815:
0537    C2 00                                           ..
0539                          L$816:
0539    41 00                                           A.
053B                          L$817:
053B    C4 00                                           ..
053D                          L$818:
053D    4C 00                                           L.
053F                          L$819:
053F    43 00                                           C.
0541                          L$820:
0541    C7 00                                           ..
0543                          L$821:
0543    43 00                                           C.
0545                          L$822:
0545    C9 00                                           ..
0547                          L$823:
0547    45 00                                           E.
0549                          L$824:
0549    CB 00                                           ..
054B                          L$825:
054B    45 00                                           E.
054D                          L$826:
054D    CD 00                                           ..
054F                          L$827:
054F    CE 00                                           ..
0551                          L$828:
0551    44 00                                           D.
0553                          L$829:
0553    44 00                                           D.
0555                          L$830:
0555    4E 00                                           N.
0557                          L$831:
0557    4E 00                                           N.
0559                          L$832:
0559    D3 00                                           ..
055B                          L$833:
055B    D4 00                                           ..
055D                          L$834:
055D    4F 00                                           O.
055F                          L$835:
055F    D6 00                                           ..
0561                          L$836:
0561    D7 00                                           ..
0563                          L$837:
0563    52 00                                           R.
0565                          L$838:
0565    55 00                                           U.
0567                          L$839:
0567    DA 00                                           ..
0569                          L$840:
0569    55 00                                           U.
056B                          L$841:
056B    DC 00                                           ..
056D                          L$842:
056D    DD 00                                           ..
056F                          L$843:
056F    54 00                                           T.
0571                          L$844:
0571    DF 00                                           ..
0573                          L$845:
0573    72 00                                           r.
0575                          L$846:
0575    E1 00                                           ..
0577                          L$847:
0577    E2 00                                           ..
0579                          L$848:
0579    61 00                                           a.
057B                          L$849:
057B    E4 00                                           ..
057D                          L$850:
057D    6C 00                                           l.
057F                          L$851:
057F    63 00                                           c.
0581                          L$852:
0581    E7 00                                           ..
0583                          L$853:
0583    63 00                                           c.
0585                          L$854:
0585    E9 00                                           ..
0587                          L$855:
0587    65 00                                           e.
0589                          L$856:
0589    EB 00                                           ..
058B                          L$857:
058B    65 00                                           e.
058D                          L$858:
058D    ED 00                                           ..
058F                          L$859:
058F    EE 00                                           ..
0591                          L$860:
0591    64 00                                           d.
0593                          L$861:
0593    64 00                                           d.
0595                          L$862:
0595    6E 00                                           n.
0597                          L$863:
0597    6E 00                                           n.
0599                          L$864:
0599    F3 00                                           ..
059B                          L$865:
059B    F4 00                                           ..
059D                          L$866:
059D    6F 00                                           o.
059F                          L$867:
059F    F6 00                                           ..
05A1                          L$868:
05A1    F7 00                                           ..
05A3                          L$869:
05A3    72 00                                           r.
05A5                          L$870:
05A5    75 00                                           u.
05A7                          L$871:
05A7    FA 00                                           ..
05A9                          L$872:
05A9    75 00                                           u.
05AB                          L$873:
05AB    75 00                                           u.
05AD                          L$874:
05AD    FD 00                                           ..
05AF                          L$875:
05AF    74 00                                           t.
05B1                          L$876:
05B1    27 00                                           '.
05B3                          L$877:
05B3    45 00                                           E.
05B5                          L$878:
05B5    00                                              .
05B6                          L$879:
05B6    2C 00                                           ,.
05B8                          L$880:
05B8    66 00                                           f.
05BA                          L$881:
05BA    2C 2C 00                                        ,,.
05BD                          L$882:
05BD    2E 2E 2E 00                                     ....
05C1                          L$883:
05C1    2B 00                                           +.
05C3                          L$884:
05C3    2B 00                                           +.
05C5                          L$885:
05C5    5E 00                                           ^.
05C7                          L$886:
05C7    25 00                                           %.
05C9                          L$887:
05C9    53 00                                           S.
05CB                          L$888:
05CB    3C 00                                           <.
05CD                          L$889:
05CD    4F 45 00                                        OE.
05D0                          L$890:
05D0    00                                              .
05D1                          L$891:
05D1    5A 00                                           Z.
05D3                          L$892:
05D3    00                                              .
05D4                          L$893:
05D4    00                                              .
05D5                          L$894:
05D5    27 00                                           '.
05D7                          L$895:
05D7    27 00                                           '.
05D9                          L$896:
05D9    22 00                                           ".
05DB                          L$897:
05DB    22 00                                           ".
05DD                          L$898:
05DD    95 00                                           ..
05DF                          L$899:
05DF    2D 00                                           -.
05E1                          L$900:
05E1    2D 00                                           -.
05E3                          L$901:
05E3    7E 00                                           ~.
05E5                          L$902:
05E5    54 4D 00                                        TM.
05E8                          L$903:
05E8    73 00                                           s.
05EA                          L$904:
05EA    3E 00                                           >.
05EC                          L$905:
05EC    6F 65 00                                        oe.
05EF                          L$906:
05EF    00                                              .
05F0                          L$907:
05F0    7A 00                                           z.
05F2                          L$908:
05F2    59 00                                           Y.
05F4                          L$909:
05F4    A0 00                                           ..
05F6                          L$910:
05F6    A1 00                                           ..
05F8                          L$911:
05F8    A2 00                                           ..
05FA                          L$912:
05FA    A3 00                                           ..
05FC                          L$913:
05FC    A4 00                                           ..
05FE                          L$914:
05FE    A5 00                                           ..
0600                          L$915:
0600    A6 00                                           ..
0602                          L$916:
0602    A7 00                                           ..
0604                          L$917:
0604    A8 00                                           ..
0606                          L$918:
0606    A9 00                                           ..
0608                          L$919:
0608    AA 00                                           ..
060A                          L$920:
060A    AB 00                                           ..
060C                          L$921:
060C    AC 00                                           ..
060E                          L$922:
060E    AD 00                                           ..
0610                          L$923:
0610    AE 00                                           ..
0612                          L$924:
0612    AF 00                                           ..
0614                          L$925:
0614    B0 00                                           ..
0616                          L$926:
0616    B1 00                                           ..
0618                          L$927:
0618    B2 00                                           ..
061A                          L$928:
061A    B3 00                                           ..
061C                          L$929:
061C    B4 00                                           ..
061E                          L$930:
061E    B5 00                                           ..
0620                          L$931:
0620    B6 00                                           ..
0622                          L$932:
0622    B7 00                                           ..
0624                          L$933:
0624    B8 00                                           ..
0626                          L$934:
0626    B9 00                                           ..
0628                          L$935:
0628    BA 00                                           ..
062A                          L$936:
062A    BB 00                                           ..
062C                          L$937:
062C    BC 00                                           ..
062E                          L$938:
062E    BD 00                                           ..
0630                          L$939:
0630    BE 00                                           ..
0632                          L$940:
0632    BF 00                                           ..
0634                          L$941:
0634    C0 00                                           ..
0636                          L$942:
0636    C1 00                                           ..
0638                          L$943:
0638    C2 00                                           ..
063A                          L$944:
063A    C3 00                                           ..
063C                          L$945:
063C    C4 00                                           ..
063E                          L$946:
063E    C5 00                                           ..
0640                          L$947:
0640    C6 00                                           ..
0642                          L$948:
0642    C7 00                                           ..
0644                          L$949:
0644    C8 00                                           ..
0646                          L$950:
0646    C9 00                                           ..
0648                          L$951:
0648    CA 00                                           ..
064A                          L$952:
064A    CB 00                                           ..
064C                          L$953:
064C    CC 00                                           ..
064E                          L$954:
064E    CD 00                                           ..
0650                          L$955:
0650    CE 00                                           ..
0652                          L$956:
0652    CF 00                                           ..
0654                          L$957:
0654    D0 00                                           ..
0656                          L$958:
0656    D1 00                                           ..
0658                          L$959:
0658    D2 00                                           ..
065A                          L$960:
065A    D3 00                                           ..
065C                          L$961:
065C    D4 00                                           ..
065E                          L$962:
065E    D5 00                                           ..
0660                          L$963:
0660    D6 00                                           ..
0662                          L$964:
0662    D7 00                                           ..
0664                          L$965:
0664    D8 00                                           ..
0666                          L$966:
0666    D9 00                                           ..
0668                          L$967:
0668    DA 00                                           ..
066A                          L$968:
066A    DB 00                                           ..
066C                          L$969:
066C    DC 00                                           ..
066E                          L$970:
066E    DD 00                                           ..
0670                          L$971:
0670    DE 00                                           ..
0672                          L$972:
0672    DF 00                                           ..
0674                          L$973:
0674    E0 00                                           ..
0676                          L$974:
0676    E1 00                                           ..
0678                          L$975:
0678    E2 00                                           ..
067A                          L$976:
067A    E3 00                                           ..
067C                          L$977:
067C    E4 00                                           ..
067E                          L$978:
067E    E5 00                                           ..
0680                          L$979:
0680    E6 00                                           ..
0682                          L$980:
0682    E7 00                                           ..
0684                          L$981:
0684    E8 00                                           ..
0686                          L$982:
0686    E9 00                                           ..
0688                          L$983:
0688    EA 00                                           ..
068A                          L$984:
068A    EB 00                                           ..
068C                          L$985:
068C    EC 00                                           ..
068E                          L$986:
068E    ED 00                                           ..
0690                          L$987:
0690    EE 00                                           ..
0692                          L$988:
0692    EF 00                                           ..
0694                          L$989:
0694    F0 00                                           ..
0696                          L$990:
0696    F1 00                                           ..
0698                          L$991:
0698    F2 00                                           ..
069A                          L$992:
069A    F3 00                                           ..
069C                          L$993:
069C    F4 00                                           ..
069E                          L$994:
069E    F5 00                                           ..
06A0                          L$995:
06A0    F6 00                                           ..
06A2                          L$996:
06A2    F7 00                                           ..
06A4                          L$997:
06A4    F8 00                                           ..
06A6                          L$998:
06A6    F9 00                                           ..
06A8                          L$999:
06A8    FA 00                                           ..
06AA                          L$1000:
06AA    FB 00                                           ..
06AC                          L$1001:
06AC    FC 00                                           ..
06AE                          L$1002:
06AE    FD 00                                           ..
06B0                          L$1003:
06B0    FE 00                                           ..
06B2                          L$1004:
06B2    FF 00                                           ..
06B4                          L$1005:
06B4    71 75 6F 74 00                                  quot.
06B9                          L$1006:
06B9    22 00                                           ".
06BB                          L$1007:
06BB    61 6D 70 00                                     amp.
06BF                          L$1008:
06BF    26 00                                           &.
06C1                          L$1009:
06C1    6C 74 00                                        lt.
06C4                          L$1010:
06C4    3C 00                                           <.
06C6                          L$1011:
06C6    67 74 00                                        gt.
06C9                          L$1012:
06C9    3E 00                                           >.
06CB                          L$1013:
06CB    6E 62 73 70 00                                  nbsp.
06D0                          L$1014:
06D0    1F 00                                           ..
06D2                          L$1015:
06D2    6C 61 71 75 6F 00                               laquo.
06D8                          L$1016:
06D8    3C 3C 00                                        <<.
06DB                          L$1017:
06DB    72 61 71 75 6F 00                               raquo.
06E1                          L$1018:
06E1    3E 3E 00                                        >>.
06E4                          L$1019:
06E4    62 75 6C 6C 00                                  bull.
06E9                          L$1020:
06E9    95 00                                           ..
06EB                          L$1021:
06EB    69 65 78 63 6C 00                               iexcl.
06F1                          L$1022:
06F1    A1 00                                           ..
06F3                          L$1023:
06F3    63 65 6E 74 00                                  cent.
06F8                          L$1024:
06F8    A2 00                                           ..
06FA                          L$1025:
06FA    70 6F 75 6E 64 00                               pound.
0700                          L$1026:
0700    A3 00                                           ..
0702                          L$1027:
0702    63 75 72 72 65 6E 00                            curren.
0709                          L$1028:
0709    A4 00                                           ..
070B                          L$1029:
070B    79 65 6E 00                                     yen.
070F                          L$1030:
070F    A5 00                                           ..
0711                          L$1031:
0711    62 72 76 62 61 72 00                            brvbar.
0718                          L$1032:
0718    A6 00                                           ..
071A                          L$1033:
071A    73 65 63 74 00                                  sect.
071F                          L$1034:
071F    A7 00                                           ..
0721                          L$1035:
0721    75 6D 6C 00                                     uml.
0725                          L$1036:
0725    A8 00                                           ..
0727                          L$1037:
0727    63 6F 70 79 00                                  copy.
072C                          L$1038:
072C    A9 00                                           ..
072E                          L$1039:
072E    6F 72 64 66 00                                  ordf.
0733                          L$1040:
0733    AA 00                                           ..
0735                          L$1041:
0735    6C 61 71 75 6F 00                               laquo.
073B                          L$1042:
073B    AB 00                                           ..
073D                          L$1043:
073D    6E 6F 74 00                                     not.
0741                          L$1044:
0741    AC 00                                           ..
0743                          L$1045:
0743    73 68 79 00                                     shy.
0747                          L$1046:
0747    AD 00                                           ..
0749                          L$1047:
0749    72 65 67 00                                     reg.
074D                          L$1048:
074D    AE 00                                           ..
074F                          L$1049:
074F    6D 61 63 72 00                                  macr.
0754                          L$1050:
0754    AF 00                                           ..
0756                          L$1051:
0756    64 65 67 00                                     deg.
075A                          L$1052:
075A    B0 00                                           ..
075C                          L$1053:
075C    70 6C 75 73 6D 6E 00                            plusmn.
0763                          L$1054:
0763    B1 00                                           ..
0765                          L$1055:
0765    73 75 70 32 00                                  sup2.
076A                          L$1056:
076A    B2 00                                           ..
076C                          L$1057:
076C    73 75 70 33 00                                  sup3.
0771                          L$1058:
0771    B3 00                                           ..
0773                          L$1059:
0773    61 63 75 74 65 00                               acute.
0779                          L$1060:
0779    B4 00                                           ..
077B                          L$1061:
077B    6D 69 63 72 6F 00                               micro.
0781                          L$1062:
0781    B5 00                                           ..
0783                          L$1063:
0783    70 61 72 61 00                                  para.
0788                          L$1064:
0788    B6 00                                           ..
078A                          L$1065:
078A    6D 69 64 64 6F 74 00                            middot.
0791                          L$1066:
0791    B7 00                                           ..
0793                          L$1067:
0793    63 65 64 69 6C 00                               cedil.
0799                          L$1068:
0799    B8 00                                           ..
079B                          L$1069:
079B    73 75 70 31 00                                  sup1.
07A0                          L$1070:
07A0    B9 00                                           ..
07A2                          L$1071:
07A2    6F 72 64 6D 00                                  ordm.
07A7                          L$1072:
07A7    BA 00                                           ..
07A9                          L$1073:
07A9    72 61 71 75 6F 00                               raquo.
07AF                          L$1074:
07AF    BB 00                                           ..
07B1                          L$1075:
07B1    66 72 61 63 31 34 00                            frac14.
07B8                          L$1076:
07B8    BC 00                                           ..
07BA                          L$1077:
07BA    66 72 61 63 31 32 00                            frac12.
07C1                          L$1078:
07C1    BD 00                                           ..
07C3                          L$1079:
07C3    66 72 61 63 33 34 00                            frac34.
07CA                          L$1080:
07CA    BE 00                                           ..
07CC                          L$1081:
07CC    69 71 75 65 73 74 00                            iquest.
07D3                          L$1082:
07D3    BF 00                                           ..
07D5                          L$1083:
07D5    41 67 72 61 76 65 00                            Agrave.
07DC                          L$1084:
07DC    C0 00                                           ..
07DE                          L$1085:
07DE    41 61 63 75 74 65 00                            Aacute.
07E5                          L$1086:
07E5    C1 00                                           ..
07E7                          L$1087:
07E7    41 63 69 72 63 00                               Acirc.
07ED                          L$1088:
07ED    C2 00                                           ..
07EF                          L$1089:
07EF    41 74 69 6C 64 65 00                            Atilde.
07F6                          L$1090:
07F6    C3 00                                           ..
07F8                          L$1091:
07F8    41 75 6D 6C 00                                  Auml.
07FD                          L$1092:
07FD    C4 00                                           ..
07FF                          L$1093:
07FF    41 72 69 6E 67 00                               Aring.
0805                          L$1094:
0805    C5 00                                           ..
0807                          L$1095:
0807    41 45 6C 69 67 00                               AElig.
080D                          L$1096:
080D    C6 00                                           ..
080F                          L$1097:
080F    43 63 65 64 69 6C 00                            Ccedil.
0816                          L$1098:
0816    C7 00                                           ..
0818                          L$1099:
0818    45 67 72 61 76 65 00                            Egrave.
081F                          L$1100:
081F    C8 00                                           ..
0821                          L$1101:
0821    45 61 63 75 74 65 00                            Eacute.
0828                          L$1102:
0828    C9 00                                           ..
082A                          L$1103:
082A    45 63 69 72 63 00                               Ecirc.
0830                          L$1104:
0830    CA 00                                           ..
0832                          L$1105:
0832    45 75 6D 6C 00                                  Euml.
0837                          L$1106:
0837    CB 00                                           ..
0839                          L$1107:
0839    49 67 72 61 76 65 00                            Igrave.
0840                          L$1108:
0840    CC 00                                           ..
0842                          L$1109:
0842    49 61 63 75 74 65 00                            Iacute.
0849                          L$1110:
0849    CD 00                                           ..
084B                          L$1111:
084B    49 63 69 72 63 00                               Icirc.
0851                          L$1112:
0851    CE 00                                           ..
0853                          L$1113:
0853    49 75 6D 6C 00                                  Iuml.
0858                          L$1114:
0858    CF 00                                           ..
085A                          L$1115:
085A    45 54 48 00                                     ETH.
085E                          L$1116:
085E    D0 00                                           ..
0860                          L$1117:
0860    4E 74 69 6C 64 65 00                            Ntilde.
0867                          L$1118:
0867    D1 00                                           ..
0869                          L$1119:
0869    4F 67 72 61 76 65 00                            Ograve.
0870                          L$1120:
0870    D2 00                                           ..
0872                          L$1121:
0872    4F 61 63 75 74 65 00                            Oacute.
0879                          L$1122:
0879    D3 00                                           ..
087B                          L$1123:
087B    4F 63 69 72 63 00                               Ocirc.
0881                          L$1124:
0881    D4 00                                           ..
0883                          L$1125:
0883    4F 74 69 6C 64 65 00                            Otilde.
088A                          L$1126:
088A    D5 00                                           ..
088C                          L$1127:
088C    4F 75 6D 6C 00                                  Ouml.
0891                          L$1128:
0891    D6 00                                           ..
0893                          L$1129:
0893    74 69 6D 65 73 00                               times.
0899                          L$1130:
0899    D7 00                                           ..
089B                          L$1131:
089B    4F 73 6C 61 73 68 00                            Oslash.
08A2                          L$1132:
08A2    D8 00                                           ..
08A4                          L$1133:
08A4    55 67 72 61 76 65 00                            Ugrave.
08AB                          L$1134:
08AB    D9 00                                           ..
08AD                          L$1135:
08AD    55 61 63 75 74 65 00                            Uacute.
08B4                          L$1136:
08B4    DA 00                                           ..
08B6                          L$1137:
08B6    55 63 69 72 63 00                               Ucirc.
08BC                          L$1138:
08BC    DB 00                                           ..
08BE                          L$1139:
08BE    55 75 6D 6C 00                                  Uuml.
08C3                          L$1140:
08C3    DC 00                                           ..
08C5                          L$1141:
08C5    59 61 63 75 74 65 00                            Yacute.
08CC                          L$1142:
08CC    DD 00                                           ..
08CE                          L$1143:
08CE    54 48 4F 52 4E 00                               THORN.
08D4                          L$1144:
08D4    DE 00                                           ..
08D6                          L$1145:
08D6    73 7A 6C 69 67 00                               szlig.
08DC                          L$1146:
08DC    DF 00                                           ..
08DE                          L$1147:
08DE    61 67 72 61 76 65 00                            agrave.
08E5                          L$1148:
08E5    E0 00                                           ..
08E7                          L$1149:
08E7    61 61 63 75 74 65 00                            aacute.
08EE                          L$1150:
08EE    E1 00                                           ..
08F0                          L$1151:
08F0    61 63 69 72 63 00                               acirc.
08F6                          L$1152:
08F6    E2 00                                           ..
08F8                          L$1153:
08F8    61 74 69 6C 64 65 00                            atilde.
08FF                          L$1154:
08FF    E3 00                                           ..
0901                          L$1155:
0901    61 75 6D 6C 00                                  auml.
0906                          L$1156:
0906    E4 00                                           ..
0908                          L$1157:
0908    61 72 69 6E 67 00                               aring.
090E                          L$1158:
090E    E5 00                                           ..
0910                          L$1159:
0910    61 65 6C 69 67 00                               aelig.
0916                          L$1160:
0916    E6 00                                           ..
0918                          L$1161:
0918    63 63 65 64 69 6C 00                            ccedil.
091F                          L$1162:
091F    E7 00                                           ..
0921                          L$1163:
0921    65 67 72 61 76 65 00                            egrave.
0928                          L$1164:
0928    E8 00                                           ..
092A                          L$1165:
092A    65 61 63 75 74 65 00                            eacute.
0931                          L$1166:
0931    E9 00                                           ..
0933                          L$1167:
0933    65 63 69 72 63 00                               ecirc.
0939                          L$1168:
0939    EA 00                                           ..
093B                          L$1169:
093B    65 75 6D 6C 00                                  euml.
0940                          L$1170:
0940    EB 00                                           ..
0942                          L$1171:
0942    69 67 72 61 76 65 00                            igrave.
0949                          L$1172:
0949    EC 00                                           ..
094B                          L$1173:
094B    69 61 63 75 74 65 00                            iacute.
0952                          L$1174:
0952    ED 00                                           ..
0954                          L$1175:
0954    69 63 69 72 63 00                               icirc.
095A                          L$1176:
095A    EE 00                                           ..
095C                          L$1177:
095C    69 75 6D 6C 00                                  iuml.
0961                          L$1178:
0961    EF 00                                           ..
0963                          L$1179:
0963    65 74 68 00                                     eth.
0967                          L$1180:
0967    F0 00                                           ..
0969                          L$1181:
0969    6E 74 69 6C 64 65 00                            ntilde.
0970                          L$1182:
0970    F1 00                                           ..
0972                          L$1183:
0972    6F 67 72 61 76 65 00                            ograve.
0979                          L$1184:
0979    F2 00                                           ..
097B                          L$1185:
097B    6F 61 63 75 74 65 00                            oacute.
0982                          L$1186:
0982    F3 00                                           ..
0984                          L$1187:
0984    6F 63 69 72 63 00                               ocirc.
098A                          L$1188:
098A    F4 00                                           ..
098C                          L$1189:
098C    6F 74 69 6C 64 65 00                            otilde.
0993                          L$1190:
0993    F5 00                                           ..
0995                          L$1191:
0995    6F 75 6D 6C 00                                  ouml.
099A                          L$1192:
099A    F6 00                                           ..
099C                          L$1193:
099C    64 69 76 69 64 65 00                            divide.
09A3                          L$1194:
09A3    F7 00                                           ..
09A5                          L$1195:
09A5    6F 73 6C 61 73 68 00                            oslash.
09AC                          L$1196:
09AC    F8 00                                           ..
09AE                          L$1197:
09AE    75 67 72 61 76 65 00                            ugrave.
09B5                          L$1198:
09B5    F9 00                                           ..
09B7                          L$1199:
09B7    75 61 63 75 74 65 00                            uacute.
09BE                          L$1200:
09BE    FA 00                                           ..
09C0                          L$1201:
09C0    75 63 69 72 63 00                               ucirc.
09C6                          L$1202:
09C6    FB 00                                           ..
09C8                          L$1203:
09C8    75 75 6D 6C 00                                  uuml.
09CD                          L$1204:
09CD    FC 00                                           ..
09CF                          L$1205:
09CF    79 61 63 75 74 65 00                            yacute.
09D6                          L$1206:
09D6    FD 00                                           ..
09D8                          L$1207:
09D8    74 68 6F 72 6E 00                               thorn.
09DE                          L$1208:
09DE    FE 00                                           ..
09E0                          L$1209:
09E0    79 75 6D 6C 00                                  yuml.
09E5                          L$1210:
09E5    FF 00                                           ..
09E7                          L$1211:
09E7    62 6C 61 63 6B 00                               black.
09ED                          L$1212:
09ED    77 68 69 74 65 00                               white.
09F3                          L$1213:
09F3    67 72 61 79 00                                  gray.
09F8                          L$1214:
09F8    67 72 65 79 00                                  grey.
09FD                          L$1215:
09FD    73 69 6C 76 65 72 00                            silver.
0A04                          L$1216:
0A04    72 65 64 00                                     red.
0A08                          L$1217:
0A08    6D 61 72 6F 6F 6E 00                            maroon.
0A0F                          L$1218:
0A0F    79 65 6C 6C 6F 77 00                            yellow.
0A16                          L$1219:
0A16    6F 6C 69 76 65 00                               olive.
0A1C                          L$1220:
0A1C    6C 69 6D 65 00                                  lime.
0A21                          L$1221:
0A21    67 72 65 65 6E 00                               green.
0A27                          L$1222:
0A27    61 71 75 61 00                                  aqua.
0A2C                          L$1223:
0A2C    74 65 61 6C 00                                  teal.
0A31                          L$1224:
0A31    62 6C 75 65 00                                  blue.
0A36                          L$1225:
0A36    6E 61 76 79 00                                  navy.
0A3B                          L$1226:
0A3B    66 75 63 68 73 69 61 00                         fuchsia.
0A43                          L$1227:
0A43    70 75 72 70 6C 65 00                            purple.
0A4A                          L$1228:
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
0012    75 04                     JNE         L$1229 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$1230 
0018                          L$1229:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 12 00                  MOV         AX,0x0012 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$1231 
0026                          L$1230:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$1231:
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
0012    75 04                     JNE         L$1232 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$1233 
0018                          L$1232:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$1234 
0026                          L$1233:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$1234:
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
0012    75 04                     JNE         L$1235 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$1236 
0018                          L$1235:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$1237 
0026                          L$1236:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$1237:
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
			Parser_TEXT		00001A1B
bool far AttributeParser::Parse()
			Parser_TEXT		000017E1
bool far HTMLParser::IsWhiteSpace( char )
			Parser_TEXT		000011E1
bool far HTMLParser::SetContentType( char const far * )
			Parser_TEXT		00001C38
char const far * far ampersandEscapeSequences[]
			_DATA			00000948
char const far * far HTMLParser::GetUnicodeString( int )
			Parser_TEXT		00000EFE
char far AttributeParser::attributeStringBuffer[]
			_BSS			00000008
char unsigned far HTMLParser::ParseColourCode( char const far * )
			Parser_TEXT		00001AE3
far AttributeParser::AttributeParser( char const far *, bool )
			Parser_TEXT		00001790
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
			Parser_TEXT		000006E8
void far HTMLParser::AutoCloseDefinitionItemBeforeOpen( char const far * )
			Parser_TEXT		00000174
void far HTMLParser::AutoCloseListItemBeforeOpen( char const far * )
			Parser_TEXT		00000231
void far HTMLParser::AutoCloseOptionalTagsBeforeOpen( char const far * )
			Parser_TEXT		000003BA
void far HTMLParser::AutoCloseParagraphBeforeOpen( char const far * )
			Parser_TEXT		000002C5
void far HTMLParser::EmitImage( Image far *, int, int )
			Parser_TEXT		00000856
void far HTMLParser::EmitNode( Node far * )
			Parser_TEXT		00000737
void far HTMLParser::EmitText( char const far * )
			Parser_TEXT		00000718
void far HTMLParser::Finish()
			Parser_TEXT		0000061A
void far HTMLParser::FlushTextBuffer()
			Parser_TEXT		00000890
void far HTMLParser::Parse( char far *, int unsigned )
			Parser_TEXT		00001212
void far HTMLParser::ParseChar( char )
			Parser_TEXT		000014B0
void far HTMLParser::PopContext( HTMLTagHandler const far * )
			Parser_TEXT		00000554
void far HTMLParser::PopPreFormatted()
			Parser_TEXT		0000149E
void far HTMLParser::PushContext( Node far *, HTMLTagHandler const far * )
			Parser_TEXT		00000408
void far HTMLParser::PushPreFormatted()
			Parser_TEXT		00001493
void far HTMLParser::ReplaceAmpersandEscapeSequences( char far *, bool )
			Parser_TEXT		00000F88
void far HTMLParser::Reset()
			Parser_TEXT		0000006B
void far HTMLParser::SetTextEncoding( TextEncoding::Type )
			Parser_TEXT		00001483
void far HTMLParser::UnwindContextStack()
			Parser_TEXT		000006AB
void far HTMLParser::Write( char const far * )
			Parser_TEXT		000011F7
