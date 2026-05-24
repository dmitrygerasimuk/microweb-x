Module: F:\DOS\MICROWEB\dev\src\Parser.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Parser_TEXT BYTE USE16 00001AA1 bytes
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

Routine Size: 81 bytes,    Routine Base: Parser_TEXT + 00EE

013F                          void far HTMLParser::PushContext( Node far *, HTMLTagHandler const far * ):
013F    56                        PUSH        SI 
0140    57                        PUSH        DI 
0141    55                        PUSH        BP 
0142    89 E5                     MOV         BP,SP 
0144    50                        PUSH        AX 
0145    50                        PUSH        AX 
0146    50                        PUSH        AX 
0147    52                        PUSH        DX 
0148    53                        PUSH        BX 
0149    51                        PUSH        CX 
014A    85 C9                     TEST        CX,CX 
014C    75 07                     JNE         L$10 
014E    85 DB                     TEST        BX,BX 
0150    75 03                     JNE         L$10 
0152    E9 2E 01                  JMP         L$16 
0155                          L$10:
0155    8E DA                     MOV         DS,DX 
0157    89 C3                     MOV         BX,AX 
0159    83 BF 24 0A 00            CMP         word ptr 0xa24[BX],0x0000 
015E    7C 3E                     JL          L$11 
0160    81 C3 0A 0A               ADD         BX,0x0a0a 
0164    C5 37                     LDS         SI,dword ptr [BX] 
0166    8B 04                     MOV         AX,word ptr [SI] 
0168    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
016B    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
016E    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
0173    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
0176    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
0179    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
017C    24 7F                     AND         AL,0x7f 
017E    34 C0                     XOR         AL,0xc0 
0180    04 40                     ADD         AL,0x40 
0182    98                        CBW         
0183    89 C3                     MOV         BX,AX 
0185    D1 E3                     SHL         BX,0x01 
0187    D1 E3                     SHL         BX,0x01 
0189    36 C5 B7 00 00            LDS         SI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
018E    C4 3C                     LES         DI,dword ptr [SI] 
0190    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
0193    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
0196    89 F0                     MOV         AX,SI 
0198    8C DA                     MOV         DX,DS 
019A    26 FF 5D 10               CALL        dword ptr ES:0x10[DI] 
019E                          L$11:
019E    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
01A1    89 46 FE                  MOV         word ptr -0x2[BP],AX 
01A4    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
01A7    81 C3 0A 0A               ADD         BX,0x0a0a 
01AB    8E D8                     MOV         DS,AX 
01AD    C5 37                     LDS         SI,dword ptr [BX] 
01AF    8B 44 0A                  MOV         AX,word ptr 0xa[SI] 
01B2    8B 54 0C                  MOV         DX,word ptr 0xc[SI] 
01B5    85 D2                     TEST        DX,DX 
01B7    75 04                     JNE         L$12 
01B9    85 C0                     TEST        AX,AX 
01BB    74 1E                     JE          L$13 
01BD                          L$12:
01BD    89 C7                     MOV         DI,AX 
01BF    8E C2                     MOV         ES,DX 
01C1    A5                        MOVSW       
01C2    A5                        MOVSW       
01C3    A5                        MOVSW       
01C4    A5                        MOVSW       
01C5    A5                        MOVSW       
01C6    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01C9    C5 37                     LDS         SI,dword ptr [BX] 
01CB    8B 44 0A                  MOV         AX,word ptr 0xa[SI] 
01CE    8B 54 0C                  MOV         DX,word ptr 0xc[SI] 
01D1    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01D4    89 07                     MOV         word ptr [BX],AX 
01D6    89 57 02                  MOV         word ptr 0x2[BX],DX 
01D9    EB 5D                     JMP         L$15 
01DB                          L$13:
01DB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01DE    8B 47 16                  MOV         AX,word ptr 0x16[BX] 
01E1    8B 57 18                  MOV         DX,word ptr 0x18[BX] 
01E4    9A 00 00 00 00            CALL        Stack<HTMLParseContext far >::Entry far * far Allocator::Alloc<Stack<HTMLParseContext far >::Entry far >() 
01E9    89 C1                     MOV         CX,AX 
01EB    89 56 FC                  MOV         word ptr -0x4[BP],DX 
01EE    85 D2                     TEST        DX,DX 
01F0    75 07                     JNE         L$14 
01F2    85 C0                     TEST        AX,AX 
01F4    75 03                     JNE         L$14 
01F6    E9 8A 00                  JMP         L$16 
01F9                          L$14:
01F9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01FC    C5 37                     LDS         SI,dword ptr [BX] 
01FE    89 44 0A                  MOV         word ptr 0xa[SI],AX 
0201    89 54 0C                  MOV         word ptr 0xc[SI],DX 
0204    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0207    8B 07                     MOV         AX,word ptr [BX] 
0209    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
020C    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
020F    89 CE                     MOV         SI,CX 
0211    89 44 0E                  MOV         word ptr 0xe[SI],AX 
0214    89 54 10                  MOV         word ptr 0x10[SI],DX 
0217    C7 44 0A 00 00            MOV         word ptr 0xa[SI],0x0000 
021C    C7 44 0C 00 00            MOV         word ptr 0xc[SI],0x0000 
0221    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0224    C5 37                     LDS         SI,dword ptr [BX] 
0226    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
0229    89 CF                     MOV         DI,CX 
022B    A5                        MOVSW       
022C    A5                        MOVSW       
022D    A5                        MOVSW       
022E    A5                        MOVSW       
022F    A5                        MOVSW       
0230    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0233    89 0F                     MOV         word ptr [BX],CX 
0235    8C 47 02                  MOV         word ptr 0x2[BX],ES 
0238                          L$15:
0238    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
023B    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
023E    FF 87 24 0A               INC         word ptr 0xa24[BX] 
0242    81 C3 0A 0A               ADD         BX,0x0a0a 
0246    C4 37                     LES         SI,dword ptr [BX] 
0248    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
024B    26 89 04                  MOV         word ptr ES:[SI],AX 
024E    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0251    26 89 44 02               MOV         word ptr ES:0x2[SI],AX 
0255    C4 37                     LES         SI,dword ptr [BX] 
0257    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
025A    26 89 44 04               MOV         word ptr ES:0x4[SI],AX 
025E    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
0261    26 89 44 06               MOV         word ptr ES:0x6[SI],AX 
0265    8E 46 F4                  MOV         ES,word ptr -0xc[BP] 
0268    8B 76 F6                  MOV         SI,word ptr -0xa[BP] 
026B    26 8A 44 02               MOV         AL,byte ptr ES:0x2[SI] 
026F    24 7F                     AND         AL,0x7f 
0271    34 C0                     XOR         AL,0xc0 
0273    04 40                     ADD         AL,0x40 
0275    75 0C                     JNE         L$16 
0277    C5 37                     LDS         SI,dword ptr [BX] 
0279    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
027C    26 8A 47 14               MOV         AL,byte ptr ES:0x14[BX] 
0280    88 44 08                  MOV         byte ptr 0x8[SI],AL 
0283                          L$16:
0283    89 EC                     MOV         SP,BP 
0285                          L$17:
0285    5D                        POP         BP 
0286    5F                        POP         DI 
0287    5E                        POP         SI 
0288    CA 04 00                  RETF        0x0004 

Routine Size: 332 bytes,    Routine Base: Parser_TEXT + 013F

028B                          void far HTMLParser::PopContext( HTMLTagHandler const far * ):
028B    56                        PUSH        SI 
028C    57                        PUSH        DI 
028D    55                        PUSH        BP 
028E    89 E5                     MOV         BP,SP 
0290    83 EC 0A                  SUB         SP,0x000a 
0293    89 C6                     MOV         SI,AX 
0295    8E DA                     MOV         DS,DX 
0297    89 D8                     MOV         AX,BX 
0299    83 BC 24 0A 00            CMP         word ptr 0xa24[SI],0x0000 
029E    7C 43                     JL          L$22 
02A0    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
02A4    8B 9C 0A 0A               MOV         BX,word ptr 0xa0a[SI] 
02A8    8B 94 0C 0A               MOV         DX,word ptr 0xa0c[SI] 
02AC    89 56 FC                  MOV         word ptr -0x4[BP],DX 
02AF    EB 0D                     JMP         L$19 
02B1                          L$18:
02B1    26 8B 57 0E               MOV         DX,word ptr ES:0xe[BX] 
02B5    26 8B 7F 10               MOV         DI,word ptr ES:0x10[BX] 
02B9    89 D3                     MOV         BX,DX 
02BB    89 7E FC                  MOV         word ptr -0x4[BP],DI 
02BE                          L$19:
02BE    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
02C2    75 04                     JNE         L$20 
02C4    85 DB                     TEST        BX,BX 
02C6    74 15                     JE          L$21 
02C8                          L$20:
02C8    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
02CB    26 8B 7F 04               MOV         DI,word ptr ES:0x4[BX] 
02CF    26 8B 57 06               MOV         DX,word ptr ES:0x6[BX] 
02D3    39 CA                     CMP         DX,CX 
02D5    75 DA                     JNE         L$18 
02D7    39 C7                     CMP         DI,AX 
02D9    74 08                     JE          L$22 
02DB    EB D4                     JMP         L$18 
02DD                          L$21:
02DD    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
02E1    74 69                     JE          L$27 
02E3                          L$22:
02E3    8D BC 0A 0A               LEA         DI,0xa0a[SI] 
02E7                          L$23:
02E7    83 BC 24 0A 00            CMP         word ptr 0xa24[SI],0x0000 
02EC    7C 4E                     JL          L$26 
02EE    8B 1D                     MOV         BX,word ptr [DI] 
02F0    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
02F3    89 5E F8                  MOV         word ptr -0x8[BP],BX 
02F6    89 56 FA                  MOV         word ptr -0x6[BP],DX 
02F9    8E C2                     MOV         ES,DX 
02FB    26 8B 57 0E               MOV         DX,word ptr ES:0xe[BX] 
02FF    89 56 F6                  MOV         word ptr -0xa[BP],DX 
0302    26 8B 57 10               MOV         DX,word ptr ES:0x10[BX] 
0306    85 D2                     TEST        DX,DX 
0308    75 06                     JNE         L$24 
030A    83 7E F6 00               CMP         word ptr -0xa[BP],0x0000 
030E    74 13                     JE          L$25 
0310                          L$24:
0310    26 8B 57 0E               MOV         DX,word ptr ES:0xe[BX] 
0314    89 56 F6                  MOV         word ptr -0xa[BP],DX 
0317    26 8B 57 10               MOV         DX,word ptr ES:0x10[BX] 
031B    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
031E    89 1D                     MOV         word ptr [DI],BX 
0320    89 55 02                  MOV         word ptr 0x2[DI],DX 
0323                          L$25:
0323    FF 8C 24 0A               DEC         word ptr 0xa24[SI] 
0327    C4 5E F8                  LES         BX,dword ptr -0x8[BP] 
032A    26 8B 57 04               MOV         DX,word ptr ES:0x4[BX] 
032E    26 8B 5F 06               MOV         BX,word ptr ES:0x6[BX] 
0332    39 CB                     CMP         BX,CX 
0334    75 B1                     JNE         L$23 
0336    39 C2                     CMP         DX,AX 
0338    74 12                     JE          L$27 
033A    EB AB                     JMP         L$23 
033C                          L$26:
033C    B8 00 00                  MOV         AX,Parser_DATA2 
033F    50                        PUSH        AX 
0340    B8 00 00                  MOV         AX,offset L$320 
0343    50                        PUSH        AX 
0344    9A 00 00 00 00            CALL        void far Platform::FatalError( char const far *, ... ) 
0349    83 C4 04                  ADD         SP,0x0004 
034C                          L$27:
034C    89 EC                     MOV         SP,BP 
034E    5D                        POP         BP 
034F    5F                        POP         DI 
0350    5E                        POP         SI 
0351    CB                        RETF        

Routine Size: 199 bytes,    Routine Base: Parser_TEXT + 028B

0352                          void far HTMLParser::Finish():
0352    53                        PUSH        BX 
0353    51                        PUSH        CX 
0354    56                        PUSH        SI 
0355    89 C3                     MOV         BX,AX 
0357    89 D1                     MOV         CX,DX 
0359    8E DA                     MOV         DS,DX 
035B    FF B7 06 0A               PUSH        word ptr 0xa06[BX] 
035F    8A 47 04                  MOV         AL,byte ptr 0x4[BX] 
0362    98                        CBW         
0363    50                        PUSH        AX 
0364    B8 00 00                  MOV         AX,Parser_DATA2 
0367    50                        PUSH        AX 
0368    B8 25 00                  MOV         AX,offset L$321 
036B    50                        PUSH        AX 
036C    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0371    83 C4 08                  ADD         SP,0x0008 
0374    89 D8                     MOV         AX,BX 
0376    0E                        PUSH        CS 
0377    E8 00 00                  CALL        void far HTMLParser::FlushTextBuffer() 
037A    B8 00 00                  MOV         AX,Parser_DATA2 
037D    50                        PUSH        AX 
037E    B8 4F 00                  MOV         AX,offset L$322 
0381    50                        PUSH        AX 
0382    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0387    83 C4 04                  ADD         SP,0x0004 
038A    8E D9                     MOV         DS,CX 
038C    C6 47 04 05               MOV         byte ptr 0x4[BX],0x05 
0390    B8 00 00                  MOV         AX,Parser_DATA2 
0393    50                        PUSH        AX 
0394    B8 6A 00                  MOV         AX,offset L$323 
0397    50                        PUSH        AX 
0398    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
039D    83 C4 04                  ADD         SP,0x0004 
03A0    8E D9                     MOV         DS,CX 
03A2    8B 07                     MOV         AX,word ptr [BX] 
03A4    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
03A7    9A 00 00 00 00            CALL        void far Layout::MarkParsingComplete() 
03AC    B8 00 00                  MOV         AX,Parser_DATA2 
03AF    50                        PUSH        AX 
03B0    B8 8F 00                  MOV         AX,offset L$324 
03B3    50                        PUSH        AX 
03B4    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
03B9    83 C4 04                  ADD         SP,0x0004 
03BC    8E D9                     MOV         DS,CX 
03BE    C5 37                     LDS         SI,dword ptr [BX] 
03C0    8B 84 46 02               MOV         AX,word ptr 0x246[SI] 
03C4    8B 94 48 02               MOV         DX,word ptr 0x248[SI] 
03C8    05 E0 1F                  ADD         AX,0x1fe0 
03CB    9A 00 00 00 00            CALL        void far LoadTask::Stop() 
03D0    B8 00 00                  MOV         AX,Parser_DATA2 
03D3    50                        PUSH        AX 
03D4    B8 B2 00                  MOV         AX,offset L$325 
03D7    50                        PUSH        AX 
03D8    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
03DD    83 C4 04                  ADD         SP,0x0004 
03E0    E9 07 FD                  JMP         L$3 

Routine Size: 145 bytes,    Routine Base: Parser_TEXT + 0352

03E3                          void far HTMLParser::UnwindContextStack():
03E3    53                        PUSH        BX 
03E4    51                        PUSH        CX 
03E5    56                        PUSH        SI 
03E6    57                        PUSH        DI 
03E7    89 C7                     MOV         DI,AX 
03E9    89 D1                     MOV         CX,DX 
03EB    8D B5 0A 0A               LEA         SI,0xa0a[DI] 
03EF                          L$28:
03EF    8E D9                     MOV         DS,CX 
03F1    83 BD 24 0A 00            CMP         word ptr 0xa24[DI],0x0000 
03F6    7D 03                     JGE         L$29 
03F8    E9 EE FC                  JMP         L$2 
03FB                          L$29:
03FB    C4 1C                     LES         BX,dword ptr [SI] 
03FD    26 8B 57 0E               MOV         DX,word ptr ES:0xe[BX] 
0401    26 8B 47 10               MOV         AX,word ptr ES:0x10[BX] 
0405    85 C0                     TEST        AX,AX 
0407    75 04                     JNE         L$30 
0409    85 D2                     TEST        DX,DX 
040B    74 0B                     JE          L$31 
040D                          L$30:
040D    89 D0                     MOV         AX,DX 
040F    26 8B 57 10               MOV         DX,word ptr ES:0x10[BX] 
0413    89 04                     MOV         word ptr [SI],AX 
0415    89 54 02                  MOV         word ptr 0x2[SI],DX 
0418                          L$31:
0418    8E D9                     MOV         DS,CX 
041A    FF 8D 24 0A               DEC         word ptr 0xa24[DI] 
041E    EB CF                     JMP         L$28 

Routine Size: 61 bytes,    Routine Base: Parser_TEXT + 03E3

0420                          void far HTMLParser::AppendTextBuffer( char ):
0420    51                        PUSH        CX 
0421    56                        PUSH        SI 
0422    57                        PUSH        DI 
0423    89 C6                     MOV         SI,AX 
0425    89 D7                     MOV         DI,DX 
0427    88 D9                     MOV         CL,BL 
0429    8E DA                     MOV         DS,DX 
042B    81 BC 06 0A FF 09         CMP         word ptr 0xa06[SI],0x09ff 
0431    75 04                     JNE         L$32 
0433    0E                        PUSH        CS 
0434    E8 00 00                  CALL        void far HTMLParser::FlushTextBuffer() 
0437                          L$32:
0437    8E DF                     MOV         DS,DI 
0439    8B 84 06 0A               MOV         AX,word ptr 0xa06[SI] 
043D    3D FF 09                  CMP         AX,0x09ff 
0440    73 0B                     JAE         L$33 
0442    89 C3                     MOV         BX,AX 
0444    01 F3                     ADD         BX,SI 
0446    88 4F 05                  MOV         byte ptr 0x5[BX],CL 
0449    FF 84 06 0A               INC         word ptr 0xa06[SI] 
044D                          L$33:
044D    E9 A1 0D                  JMP         L$208 

Routine Size: 48 bytes,    Routine Base: Parser_TEXT + 0420

0450                          void far HTMLParser::EmitText( char const far * ):
0450    56                        PUSH        SI 
0451    57                        PUSH        DI 
0452    89 C6                     MOV         SI,AX 
0454    89 D7                     MOV         DI,DX 
0456    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
0459    8C D2                     MOV         DX,SS 
045B    9A 00 00 00 00            CALL        TextElement::Data far * far TextElement::Construct( Allocator far &, char const far * ) 
0460    89 C3                     MOV         BX,AX 
0462    89 D1                     MOV         CX,DX 
0464    89 F0                     MOV         AX,SI 
0466    89 FA                     MOV         DX,DI 
0468    0E                        PUSH        CS 
0469    E8 00 00                  CALL        void far HTMLParser::EmitNode( Node far * ) 
046C    5F                        POP         DI 
046D    5E                        POP         SI 
046E    CB                        RETF        

Routine Size: 31 bytes,    Routine Base: Parser_TEXT + 0450

046F                          void far HTMLParser::EmitNode( Node far * ):
046F    56                        PUSH        SI 
0470    57                        PUSH        DI 
0471    55                        PUSH        BP 
0472    89 E5                     MOV         BP,SP 
0474    83 EC 06                  SUB         SP,0x0006 
0477    50                        PUSH        AX 
0478    52                        PUSH        DX 
0479    89 DE                     MOV         SI,BX 
047B    89 4E FC                  MOV         word ptr -0x4[BP],CX 
047E    85 C9                     TEST        CX,CX 
0480    75 07                     JNE         L$34 
0482    85 DB                     TEST        BX,BX 
0484    75 03                     JNE         L$34 
0486    E9 C3 FE                  JMP         L$27 
0489                          L$34:
0489    31 C0                     XOR         AX,AX 
048B    31 D2                     XOR         DX,DX 
048D    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0490    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0493    81 C3 0A 0A               ADD         BX,0x0a0a 
0497    C5 3F                     LDS         DI,dword ptr [BX] 
0499    8B 1D                     MOV         BX,word ptr [DI] 
049B    8B 7D 02                  MOV         DI,word ptr 0x2[DI] 
049E    EB 14                     JMP         L$36 
04A0                          L$35:
04A0    83 C3 0B                  ADD         BX,0x000b 
04A3    8A 4F 02                  MOV         CL,byte ptr 0x2[BX] 
04A6    88 4E FA                  MOV         byte ptr -0x6[BP],CL 
04A9    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
04AD    8E 1F                     MOV         DS,word ptr [BX] 
04AF    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
04B2    8C DF                     MOV         DI,DS 
04B4                          L$36:
04B4    85 FF                     TEST        DI,DI 
04B6    75 04                     JNE         L$37 
04B8    85 DB                     TEST        BX,BX 
04BA    74 17                     JE          L$38 
04BC                          L$37:
04BC    8E DF                     MOV         DS,DI 
04BE    8A 4F 02                  MOV         CL,byte ptr 0x2[BX] 
04C1    80 E1 7F                  AND         CL,0x7f 
04C4    80 F1 C0                  XOR         CL,0xc0 
04C7    80 C1 40                  ADD         CL,0x40 
04CA    80 F9 0D                  CMP         CL,0x0d 
04CD    75 D1                     JNE         L$35 
04CF    89 D8                     MOV         AX,BX 
04D1    89 FA                     MOV         DX,DI 
04D3                          L$38:
04D3    85 D2                     TEST        DX,DX 
04D5    75 04                     JNE         L$39 
04D7    85 C0                     TEST        AX,AX 
04D9    74 51                     JE          L$45 
04DB                          L$39:
04DB    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
04DF    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
04E2    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
04E5    81 C3 0A 0A               ADD         BX,0x0a0a 
04E9    C5 3F                     LDS         DI,dword ptr [BX] 
04EB    8B 1D                     MOV         BX,word ptr [DI] 
04ED    8B 7D 02                  MOV         DI,word ptr 0x2[DI] 
04F0    EB 14                     JMP         L$41 
04F2                          L$40:
04F2    83 C3 0B                  ADD         BX,0x000b 
04F5    8A 4F 02                  MOV         CL,byte ptr 0x2[BX] 
04F8    88 4E FA                  MOV         byte ptr -0x6[BP],CL 
04FB    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
04FF    8E 1F                     MOV         DS,word ptr [BX] 
0501    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0504    8C DF                     MOV         DI,DS 
0506                          L$41:
0506    39 D7                     CMP         DI,DX 
0508    75 04                     JNE         L$42 
050A    39 C3                     CMP         BX,AX 
050C    74 15                     JE          L$43 
050E                          L$42:
050E    8E DF                     MOV         DS,DI 
0510    8A 4F 02                  MOV         CL,byte ptr 0x2[BX] 
0513    80 E1 7F                  AND         CL,0x7f 
0516    80 F1 C0                  XOR         CL,0xc0 
0519    80 C1 40                  ADD         CL,0x40 
051C    80 F9 0F                  CMP         CL,0x0f 
051F    74 0B                     JE          L$45 
0521    EB CF                     JMP         L$40 
0523                          L$43:
0523    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
0527    75 03                     JNE         L$45 
0529                          L$44:
0529    E9 20 FE                  JMP         L$27 
052C                          L$45:
052C    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
052F    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0532    81 C3 0A 0A               ADD         BX,0x0a0a 
0536    C5 3F                     LDS         DI,dword ptr [BX] 
0538    8B 05                     MOV         AX,word ptr [DI] 
053A    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
053D    89 F3                     MOV         BX,SI 
053F    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0542    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
0547    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
054A    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
054D    24 7F                     AND         AL,0x7f 
054F    34 C0                     XOR         AL,0xc0 
0551    04 40                     ADD         AL,0x40 
0553    98                        CBW         
0554    89 C3                     MOV         BX,AX 
0556    D1 E3                     SHL         BX,0x01 
0558    D1 E3                     SHL         BX,0x01 
055A    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
055F    8B 1D                     MOV         BX,word ptr [DI] 
0561    89 5E FA                  MOV         word ptr -0x6[BP],BX 
0564    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
0567    89 F3                     MOV         BX,SI 
0569    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
056C    89 F8                     MOV         AX,DI 
056E    8C DA                     MOV         DX,DS 
0570    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
0573    26 FF 5D 10               CALL        dword ptr ES:0x10[DI] 
0577    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
057A    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
057D    8B 07                     MOV         AX,word ptr [BX] 
057F    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0582    89 F3                     MOV         BX,SI 
0584    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0587    9A 00 00 00 00            CALL        void far Layout::OnNodeEmitted( Node far * ) 
058C    EB 9B                     JMP         L$44 

Routine Size: 287 bytes,    Routine Base: Parser_TEXT + 046F

058E                          void far HTMLParser::EmitImage( Image far *, int, int ):
058E    56                        PUSH        SI 
058F    57                        PUSH        DI 
0590    55                        PUSH        BP 
0591    89 E5                     MOV         BP,SP 
0593    89 C7                     MOV         DI,AX 
0595    89 D6                     MOV         SI,DX 
0597    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
059A    8C D2                     MOV         DX,SS 
059C    9A 00 00 00 00            CALL        ImageNode::Data far * far ImageNode::Construct( Allocator far & ) 
05A1    89 C3                     MOV         BX,AX 
05A3    85 D2                     TEST        DX,DX 
05A5    75 07                     JNE         L$47 
05A7    85 C0                     TEST        AX,AX 
05A9    75 03                     JNE         L$47 
05AB                          L$46:
05AB    E9 D7 FC                  JMP         L$17 
05AE                          L$47:
05AE    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
05B1    8E DA                     MOV         DS,DX 
05B3    89 47 07                  MOV         word ptr 0x7[BX],AX 
05B6    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
05B9    89 47 09                  MOV         word ptr 0x9[BX],AX 
05BC    89 D1                     MOV         CX,DX 
05BE    89 F8                     MOV         AX,DI 
05C0    89 F2                     MOV         DX,SI 
05C2    0E                        PUSH        CS 
05C3    E8 00 00                  CALL        void far HTMLParser::EmitNode( Node far * ) 
05C6    EB E3                     JMP         L$46 

Routine Size: 58 bytes,    Routine Base: Parser_TEXT + 058E

05C8                          void far HTMLParser::FlushTextBuffer():
05C8    53                        PUSH        BX 
05C9    51                        PUSH        CX 
05CA    56                        PUSH        SI 
05CB    57                        PUSH        DI 
05CC    55                        PUSH        BP 
05CD    89 E5                     MOV         BP,SP 
05CF    83 EC 32                  SUB         SP,0x0032 
05D2    50                        PUSH        AX 
05D3    52                        PUSH        DX 
05D4    8E DA                     MOV         DS,DX 
05D6    89 C3                     MOV         BX,AX 
05D8    03 87 06 0A               ADD         AX,word ptr 0xa06[BX] 
05DC    89 C3                     MOV         BX,AX 
05DE    C6 47 05 00               MOV         byte ptr 0x5[BX],0x00 
05E2    8B 5E CC                  MOV         BX,word ptr -0x34[BP] 
05E5    8A 47 04                  MOV         AL,byte ptr 0x4[BX] 
05E8    8D 77 05                  LEA         SI,0x5[BX] 
05EB    3C 02                     CMP         AL,0x02 
05ED    72 0D                     JB          L$48 
05EF    76 0E                     JBE         L$49 
05F1    3C 06                     CMP         AL,0x06 
05F3    74 0D                     JE          L$50 
05F5    3C 03                     CMP         AL,0x03 
05F7    74 0C                     JE          L$51 
05F9    E9 CB 03                  JMP         L$89 
05FC                          L$48:
05FC    E9 C1 03                  JMP         L$88 
05FF                          L$49:
05FF    E9 7D 01                  JMP         L$68 
0602                          L$50:
0602    E9 AA 03                  JMP         L$87 
0605                          L$51:
0605    8B 87 08 0A               MOV         AX,word ptr 0xa08[BX] 
0609    85 C0                     TEST        AX,AX 
060B    75 03                     JNE         L$53 
060D                          L$52:
060D    E9 D6 FA                  JMP         L$1 
0610                          L$53:
0610    89 87 06 0A               MOV         word ptr 0xa06[BX],AX 
0614    C6 47 04 00               MOV         byte ptr 0x4[BX],0x00 
0618    89 D8                     MOV         AX,BX 
061A    0E                        PUSH        CS 
061B    E8 00 00                  CALL        void far HTMLParser::FlushTextBuffer() 
061E    8E 5E CA                  MOV         DS,word ptr -0x36[BP] 
0621    C6 47 04 03               MOV         byte ptr 0x4[BX],0x03 
0625    8C D9                     MOV         CX,DS 
0627    89 D8                     MOV         AX,BX 
0629    03 87 08 0A               ADD         AX,word ptr 0xa08[BX] 
062D    89 C3                     MOV         BX,AX 
062F    C6 47 05 26               MOV         byte ptr 0x5[BX],0x26 
0633    8B 5E CC                  MOV         BX,word ptr -0x34[BP] 
0636    8B 9F 08 0A               MOV         BX,word ptr 0xa08[BX] 
063A    01 F3                     ADD         BX,SI 
063C    89 F0                     MOV         AX,SI 
063E    8C DA                     MOV         DX,DS 
0640    9A 00 00 00 00            CALL        strcpy_ 
0645    EB C6                     JMP         L$52 
0647                          L$54:
0647    83 BF 06 0A 00            CMP         word ptr 0xa06[BX],0x0000 
064C    77 03                     JA          L$55 
064E    E9 76 03                  JMP         L$89 
0651                          L$55:
0651    BB 11 00                  MOV         BX,0x0011 
0654    8B 46 CC                  MOV         AX,word ptr -0x34[BP] 
0657    0E                        PUSH        CS 
0658    E8 00 00                  CALL        HTMLParseContext far * far HTMLParser::FindContextInStack( Node::Type ) 
065B    89 C7                     MOV         DI,AX 
065D    89 56 F6                  MOV         word ptr -0xa[BP],DX 
0660    BB 08 00                  MOV         BX,0x0008 
0663    8B 46 CC                  MOV         AX,word ptr -0x34[BP] 
0666    8B 56 CA                  MOV         DX,word ptr -0x36[BP] 
0669    0E                        PUSH        CS 
066A    E8 00 00                  CALL        HTMLParseContext far * far HTMLParser::FindContextInStack( Node::Type ) 
066D    89 C3                     MOV         BX,AX 
066F    89 D0                     MOV         AX,DX 
0671    83 7E F6 00               CMP         word ptr -0xa[BP],0x0000 
0675    75 04                     JNE         L$56 
0677    85 FF                     TEST        DI,DI 
0679    74 59                     JE          L$59 
067B                          L$56:
067B    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
067E    89 FB                     MOV         BX,DI 
0680    8B 07                     MOV         AX,word ptr [BX] 
0682    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
0685    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
0688    89 46 F2                  MOV         word ptr -0xe[BP],AX 
068B    36 8B 3E 00 00            MOV         DI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator 
0690    36 8B 0E 02 00            MOV         CX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x2 
0695    89 F0                     MOV         AX,SI 
0697    8B 56 CA                  MOV         DX,word ptr -0x36[BP] 
069A    9A 00 00 00 00            CALL        strlen_ 
069F    89 C3                     MOV         BX,AX 
06A1    43                        INC         BX 
06A2    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
06A5    8C D2                     MOV         DX,SS 
06A7    8E D9                     MOV         DS,CX 
06A9    FF 1D                     CALL        dword ptr [DI] 
06AB    89 C7                     MOV         DI,AX 
06AD    89 56 EE                  MOV         word ptr -0x12[BP],DX 
06B0    85 D2                     TEST        DX,DX 
06B2    75 04                     JNE         L$57 
06B4    85 C0                     TEST        AX,AX 
06B6    74 0A                     JE          L$58 
06B8                          L$57:
06B8    89 F3                     MOV         BX,SI 
06BA    8B 4E CA                  MOV         CX,word ptr -0x36[BP] 
06BD    9A 00 00 00 00            CALL        strcpy_ 
06C2                          L$58:
06C2    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
06C5    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
06C8    89 7F 14                  MOV         word ptr 0x14[BX],DI 
06CB    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
06CE    89 47 16                  MOV         word ptr 0x16[BX],AX 
06D1    E9 F3 02                  JMP         L$89 
06D4                          L$59:
06D4    85 D2                     TEST        DX,DX 
06D6    75 04                     JNE         L$60 
06D8    85 DB                     TEST        BX,BX 
06DA    74 6D                     JE          L$64 
06DC                          L$60:
06DC    8E DA                     MOV         DS,DX 
06DE    8B 17                     MOV         DX,word ptr [BX] 
06E0    89 56 F0                  MOV         word ptr -0x10[BP],DX 
06E3    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
06E6    89 46 F4                  MOV         word ptr -0xc[BP],AX 
06E9    36 8B 3E 00 00            MOV         DI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator 
06EE    36 8B 0E 02 00            MOV         CX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x2 
06F3    89 F0                     MOV         AX,SI 
06F5    8B 56 CA                  MOV         DX,word ptr -0x36[BP] 
06F8    9A 00 00 00 00            CALL        strlen_ 
06FD    89 C3                     MOV         BX,AX 
06FF    43                        INC         BX 
0700    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
0703    8C D2                     MOV         DX,SS 
0705    8E D9                     MOV         DS,CX 
0707    FF 1D                     CALL        dword ptr [DI] 
0709    89 46 EC                  MOV         word ptr -0x14[BP],AX 
070C    89 D7                     MOV         DI,DX 
070E    85 D2                     TEST        DX,DX 
0710    75 04                     JNE         L$61 
0712    85 C0                     TEST        AX,AX 
0714    74 0A                     JE          L$62 
0716                          L$61:
0716    89 F3                     MOV         BX,SI 
0718    8B 4E CA                  MOV         CX,word ptr -0x36[BP] 
071B    9A 00 00 00 00            CALL        strcpy_ 
0720                          L$62:
0720    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
0723    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
0726    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
0729    89 47 14                  MOV         word ptr 0x14[BX],AX 
072C    89 7F 16                  MOV         word ptr 0x16[BX],DI 
072F    E9 95 02                  JMP         L$89 
0732                          L$63:
0732    8E 5E CA                  MOV         DS,word ptr -0x36[BP] 
0735    8B 5E CC                  MOV         BX,word ptr -0x34[BP] 
0738    8B 07                     MOV         AX,word ptr [BX] 
073A    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
073D    89 F3                     MOV         BX,SI 
073F    8C D9                     MOV         CX,DS 
0741    9A 00 00 00 00            CALL        void far Page::SetTitle( char const far * ) 
0746    E9 7E 02                  JMP         L$89 
0749                          L$64:
0749    8E 5E CA                  MOV         DS,word ptr -0x36[BP] 
074C    8B 5E CC                  MOV         BX,word ptr -0x34[BP] 
074F    81 C3 0A 0A               ADD         BX,0x0a0a 
0753    C5 3F                     LDS         DI,dword ptr [BX] 
0755    8A 45 08                  MOV         AL,byte ptr 0x8[DI] 
0758    3C 03                     CMP         AL,0x03 
075A    72 0E                     JB          L$65 
075C    76 0C                     JBE         L$65 
075E    3C 06                     CMP         AL,0x06 
0760    74 D0                     JE          L$63 
0762    3C 05                     CMP         AL,0x05 
0764    74 16                     JE          L$67 
0766    3C 04                     CMP         AL,0x04 
0768    74 12                     JE          L$67 
076A                          L$65:
076A    8B 5E CC                  MOV         BX,word ptr -0x34[BP] 
076D    83 C3 05                  ADD         BX,0x0005 
0770    8B 4E CA                  MOV         CX,word ptr -0x36[BP] 
0773    8B 46 CC                  MOV         AX,word ptr -0x34[BP] 
0776    89 CA                     MOV         DX,CX 
0778                          L$66:
0778    0E                        PUSH        CS 
0779    E8 00 00                  CALL        void far HTMLParser::EmitText( char const far * ) 
077C                          L$67:
077C    E9 48 02                  JMP         L$89 
077F                          L$68:
077F    83 BF 06 0A 00            CMP         word ptr 0xa06[BX],0x0000 
0784    76 F6                     JBE         L$67 
0786    89 F3                     MOV         BX,SI 
0788    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
078C    80 3C 2F                  CMP         byte ptr [SI],0x2f 
078F    75 18                     JNE         L$70 
0791    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
0795    8D 5C 01                  LEA         BX,0x1[SI] 
0798                          L$69:
0798    8E DA                     MOV         DS,DX 
079A    8A 07                     MOV         AL,byte ptr [BX] 
079C    30 E4                     XOR         AH,AH 
079E    0E                        PUSH        CS 
079F    E8 4B 07                  CALL        bool far HTMLParser::IsWhiteSpace( char ) 
07A2    84 C0                     TEST        AL,AL 
07A4    74 03                     JE          L$70 
07A6    43                        INC         BX 
07A7    EB EF                     JMP         L$69 
07A9                          L$70:
07A9    89 DE                     MOV         SI,BX 
07AB    89 56 FC                  MOV         word ptr -0x4[BP],DX 
07AE                          L$71:
07AE    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
07B1    8A 04                     MOV         AL,byte ptr [SI] 
07B3    84 C0                     TEST        AL,AL 
07B5    74 0D                     JE          L$72 
07B7    30 E4                     XOR         AH,AH 
07B9    0E                        PUSH        CS 
07BA    E8 30 07                  CALL        bool far HTMLParser::IsWhiteSpace( char ) 
07BD    84 C0                     TEST        AL,AL 
07BF    75 03                     JNE         L$72 
07C1    46                        INC         SI 
07C2    EB EA                     JMP         L$71 
07C4                          L$72:
07C4    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
07C7    80 3C 00                  CMP         byte ptr [SI],0x00 
07CA    74 04                     JE          L$73 
07CC    C6 04 00                  MOV         byte ptr [SI],0x00 
07CF    46                        INC         SI 
07D0                          L$73:
07D0    89 D8                     MOV         AX,BX 
07D2    9A 00 00 00 00            CALL        HTMLTagHandler const far * far DetermineTag( char const far * ) 
07D7    89 C3                     MOV         BX,AX 
07D9    8E DA                     MOV         DS,DX 
07DB    89 46 F8                  MOV         word ptr -0x8[BP],AX 
07DE    89 56 FA                  MOV         word ptr -0x6[BP],DX 
07E1    8E 46 CA                  MOV         ES,word ptr -0x36[BP] 
07E4    8B 7E CC                  MOV         DI,word ptr -0x34[BP] 
07E7    81 C7 0A 0A               ADD         DI,0x0a0a 
07EB    26 C4 05                  LES         AX,dword ptr ES:[DI] 
07EE    89 C7                     MOV         DI,AX 
07F0    26 8A 45 08               MOV         AL,byte ptr ES:0x8[DI] 
07F4    3C 04                     CMP         AL,0x04 
07F6    75 1A                     JNE         L$74 
07F8    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
07FC    74 35                     JE          L$75 
07FE    8B 07                     MOV         AX,word ptr [BX] 
0800    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0803    BB CA 00                  MOV         BX,offset L$326 
0806    B9 00 00                  MOV         CX,Parser_DATA2 
0809    9A 00 00 00 00            CALL        stricmp_ 
080E    85 C0                     TEST        AX,AX 
0810    75 21                     JNE         L$75 
0812                          L$74:
0812    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
0816    74 1E                     JE          L$76 
0818    C5 76 F8                  LDS         SI,dword ptr -0x8[BP] 
081B    8B 74 04                  MOV         SI,word ptr 0x4[SI] 
081E    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0821    8E 5F 06                  MOV         DS,word ptr 0x6[BX] 
0824    8B 5E CC                  MOV         BX,word ptr -0x34[BP] 
0827    8B 4E CA                  MOV         CX,word ptr -0x36[BP] 
082A    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
082D    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0830    FF 5C 04                  CALL        dword ptr 0x4[SI] 
0833                          L$75:
0833    E9 91 01                  JMP         L$89 
0836                          L$76:
0836    8B 46 CA                  MOV         AX,word ptr -0x36[BP] 
0839    89 46 E8                  MOV         word ptr -0x18[BP],AX 
083C    8B 5E CC                  MOV         BX,word ptr -0x34[BP] 
083F    81 C3 0A 0A               ADD         BX,0x0a0a 
0843    89 5E E6                  MOV         word ptr -0x1a[BP],BX 
0846    8E D8                     MOV         DS,AX 
0848    8B 07                     MOV         AX,word ptr [BX] 
084A    89 46 EA                  MOV         word ptr -0x16[BP],AX 
084D    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0850    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
0853    C5 7E F8                  LDS         DI,dword ptr -0x8[BP] 
0856    8B 7D 04                  MOV         DI,word ptr 0x4[DI] 
0859    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
085C    8E 5F 06                  MOV         DS,word ptr 0x6[BX] 
085F    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0862    56                        PUSH        SI 
0863    8B 5E CC                  MOV         BX,word ptr -0x34[BP] 
0866    8B 4E CA                  MOV         CX,word ptr -0x36[BP] 
0869    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
086C    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
086F    FF 1D                     CALL        dword ptr [DI] 
0871    C5 5E E6                  LDS         BX,dword ptr -0x1a[BP] 
0874    8B 07                     MOV         AX,word ptr [BX] 
0876    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0879    3B 56 E2                  CMP         DX,word ptr -0x1e[BP] 
087C    75 05                     JNE         L$77 
087E    3B 46 EA                  CMP         AX,word ptr -0x16[BP] 
0881    74 B0                     JE          L$75 
0883                          L$77:
0883    31 C0                     XOR         AX,AX 
0885    50                        PUSH        AX 
0886    89 F3                     MOV         BX,SI 
0888    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
088B    8C D2                     MOV         DX,SS 
088D    8D 46 CE                  LEA         AX,-0x32[BP] 
0890    0E                        PUSH        CS 
0891    E8 00 00                  CALL        far AttributeParser::AttributeParser( char const far *, bool ) 
0894                          L$78:
0894    8C D2                     MOV         DX,SS 
0896    8D 46 CE                  LEA         AX,-0x32[BP] 
0899    0E                        PUSH        CS 
089A    E8 00 00                  CALL        bool far AttributeParser::Parse() 
089D    84 C0                     TEST        AL,AL 
089F    74 92                     JE          L$75 
08A1    BB D1 00                  MOV         BX,offset L$327 
08A4    B9 00 00                  MOV         CX,Parser_DATA2 
08A7    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
08AA    8B 56 D0                  MOV         DX,word ptr -0x30[BP] 
08AD    9A 00 00 00 00            CALL        stricmp_ 
08B2    85 C0                     TEST        AX,AX 
08B4    75 5C                     JNE         L$80 
08B6    8E 5E CA                  MOV         DS,word ptr -0x36[BP] 
08B9    8B 76 CC                  MOV         SI,word ptr -0x34[BP] 
08BC    81 C6 0A 0A               ADD         SI,0x0a0a 
08C0    C5 1C                     LDS         BX,dword ptr [SI] 
08C2    8B 07                     MOV         AX,word ptr [BX] 
08C4    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
08C7    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
08CC    16                        PUSH        SS 
08CD    07                        POP         ES 
08CE    8D 7E DC                  LEA         DI,-0x24[BP] 
08D1    8E DA                     MOV         DS,DX 
08D3    89 C6                     MOV         SI,AX 
08D5    A5                        MOVSW       
08D6    A5                        MOVSW       
08D7    A4                        MOVSB       
08D8    BB D7 00                  MOV         BX,offset L$328 
08DB    B9 00 00                  MOV         CX,Parser_DATA2 
08DE    8B 46 D2                  MOV         AX,word ptr -0x2e[BP] 
08E1    8B 56 D4                  MOV         DX,word ptr -0x2c[BP] 
08E4    9A 00 00 00 00            CALL        stricmp_ 
08E9    85 C0                     TEST        AX,AX 
08EB    75 0A                     JNE         L$79 
08ED    80 66 DF 00               AND         byte ptr -0x21[BP],0x00 
08F1    80 4E DF 01               OR          byte ptr -0x21[BP],0x01 
08F5    EB 3A                     JMP         L$82 
08F7                          L$79:
08F7    BB DE 00                  MOV         BX,offset L$329 
08FA    B9 00 00                  MOV         CX,Parser_DATA2 
08FD    8B 46 D2                  MOV         AX,word ptr -0x2e[BP] 
0900    8B 56 D4                  MOV         DX,word ptr -0x2c[BP] 
0903    9A 00 00 00 00            CALL        stricmp_ 
0908    85 C0                     TEST        AX,AX 
090A    75 08                     JNE         L$81 
090C    80 66 DF 00               AND         byte ptr -0x21[BP],0x00 
0910    EB 1F                     JMP         L$82 
0912                          L$80:
0912    EB 38                     JMP         L$83 
0914                          L$81:
0914    BB E3 00                  MOV         BX,offset L$330 
0917    B9 00 00                  MOV         CX,Parser_DATA2 
091A    8B 46 D2                  MOV         AX,word ptr -0x2e[BP] 
091D    8B 56 D4                  MOV         DX,word ptr -0x2c[BP] 
0920    9A 00 00 00 00            CALL        stricmp_ 
0925    85 C0                     TEST        AX,AX 
0927    75 08                     JNE         L$82 
0929    80 66 DF 00               AND         byte ptr -0x21[BP],0x00 
092D    80 4E DF 02               OR          byte ptr -0x21[BP],0x02 
0931                          L$82:
0931    8E 5E CA                  MOV         DS,word ptr -0x36[BP] 
0934    8B 76 CC                  MOV         SI,word ptr -0x34[BP] 
0937    81 C6 0A 0A               ADD         SI,0x0a0a 
093B    C5 1C                     LDS         BX,dword ptr [SI] 
093D    8B 07                     MOV         AX,word ptr [BX] 
093F    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0942    8C D1                     MOV         CX,SS 
0944    8D 5E DC                  LEA         BX,-0x24[BP] 
0947    9A 00 00 00 00            CALL        void far Node::SetStyle( ElementStyle const far & ) 
094C                          L$83:
094C    BB E9 00                  MOV         BX,offset L$331 
094F    B9 00 00                  MOV         CX,Parser_DATA2 
0952    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
0955    8B 56 D0                  MOV         DX,word ptr -0x30[BP] 
0958    9A 00 00 00 00            CALL        stricmp_ 
095D    85 C0                     TEST        AX,AX 
095F    74 03                     JE          L$85 
0961                          L$84:
0961    E9 30 FF                  JMP         L$78 
0964                          L$85:
0964    36 C5 36 00 00            LDS         SI,dword ptr SS:App far * far App::app 
0969    8B 94 2E 1F               MOV         DX,word ptr 0x1f2e[SI] 
096D    8B 84 30 1F               MOV         AX,word ptr 0x1f30[SI] 
0971    85 C0                     TEST        AX,AX 
0973    75 04                     JNE         L$86 
0975    85 D2                     TEST        DX,DX 
0977    74 E8                     JE          L$84 
0979                          L$86:
0979    89 D3                     MOV         BX,DX 
097B    89 C1                     MOV         CX,AX 
097D    43                        INC         BX 
097E    8B 46 D2                  MOV         AX,word ptr -0x2e[BP] 
0981    8B 56 D4                  MOV         DX,word ptr -0x2c[BP] 
0984    9A 00 00 00 00            CALL        stricmp_ 
0989    85 C0                     TEST        AX,AX 
098B    75 D4                     JNE         L$84 
098D    8E 5E CA                  MOV         DS,word ptr -0x36[BP] 
0990    8B 76 CC                  MOV         SI,word ptr -0x34[BP] 
0993    81 C6 0A 0A               ADD         SI,0x0a0a 
0997    C4 1C                     LES         BX,dword ptr [SI] 
0999    36 C5 36 00 00            LDS         SI,dword ptr SS:App far * far App::app 
099E    26 8B 17                  MOV         DX,word ptr ES:[BX] 
09A1    26 8B 47 02               MOV         AX,word ptr ES:0x2[BX] 
09A5    89 94 32 1F               MOV         word ptr 0x1f32[SI],DX 
09A9    89 84 34 1F               MOV         word ptr 0x1f34[SI],AX 
09AD    EB B2                     JMP         L$84 
09AF                          L$87:
09AF    83 BF 06 0A 00            CMP         word ptr 0xa06[BX],0x0000 
09B4    74 11                     JE          L$89 
09B6    89 F3                     MOV         BX,SI 
09B8    89 D1                     MOV         CX,DX 
09BA    8B 46 CC                  MOV         AX,word ptr -0x34[BP] 
09BD    E9 B8 FD                  JMP         L$66 
09C0                          L$88:
09C0    84 C0                     TEST        AL,AL 
09C2    75 03                     JNE         L$89 
09C4    E9 80 FC                  JMP         L$54 
09C7                          L$89:
09C7    8E 5E CA                  MOV         DS,word ptr -0x36[BP] 
09CA    8B 5E CC                  MOV         BX,word ptr -0x34[BP] 
09CD    C7 87 06 0A 00 00         MOV         word ptr 0xa06[BX],0x0000 
09D3    C6 47 05 00               MOV         byte ptr 0x5[BX],0x00 
09D7    E9 0C F7                  JMP         L$1 
09DA                          bool far IsUTF8Charset( char const far * ):
09DA    53                        PUSH        BX 
09DB    51                        PUSH        CX 
09DC    56                        PUSH        SI 
09DD    57                        PUSH        DI 
09DE    89 C7                     MOV         DI,AX 
09E0    89 D6                     MOV         SI,DX 
09E2    BB EE 00                  MOV         BX,offset L$332 
09E5    B9 00 00                  MOV         CX,Parser_DATA2 
09E8    9A 00 00 00 00            CALL        stricmp_ 
09ED    85 C0                     TEST        AX,AX 
09EF    74 13                     JE          L$91 
09F1    BB F4 00                  MOV         BX,offset L$333 
09F4                          L$90:
09F4    B9 00 00                  MOV         CX,Parser_DATA2 
09F7    89 F8                     MOV         AX,DI 
09F9    89 F2                     MOV         DX,SI 
09FB    9A 00 00 00 00            CALL        stricmp_ 
0A00    85 C0                     TEST        AX,AX 
0A02    75 07                     JNE         L$93 
0A04                          L$91:
0A04    B0 01                     MOV         AL,0x01 
0A06                          L$92:
0A06    5F                        POP         DI 
0A07    5E                        POP         SI 
0A08    59                        POP         CX 
0A09    5B                        POP         BX 
0A0A    C3                        RET         
0A0B                          L$93:
0A0B    30 C0                     XOR         AL,AL 
0A0D    EB F7                     JMP         L$92 
0A0F                          bool far IsLatin1Charset( char const far * ):
0A0F    53                        PUSH        BX 
0A10    51                        PUSH        CX 
0A11    56                        PUSH        SI 
0A12    57                        PUSH        DI 
0A13    89 C7                     MOV         DI,AX 
0A15    89 D6                     MOV         SI,DX 
0A17    BB F9 00                  MOV         BX,offset L$334 
0A1A    B9 00 00                  MOV         CX,Parser_DATA2 
0A1D    9A 00 00 00 00            CALL        stricmp_ 
0A22    85 C0                     TEST        AX,AX 
0A24    74 DE                     JE          L$91 
0A26    BB 04 01                  MOV         BX,offset L$335 
0A29    EB C9                     JMP         L$90 
0A2B                          bool far IsLatin2Charset( char const far * ):
0A2B    53                        PUSH        BX 
0A2C    51                        PUSH        CX 
0A2D    56                        PUSH        SI 
0A2E    57                        PUSH        DI 
0A2F    89 C7                     MOV         DI,AX 
0A31    89 D6                     MOV         SI,DX 
0A33    BB 11 01                  MOV         BX,offset L$336 
0A36    B9 00 00                  MOV         CX,Parser_DATA2 
0A39    9A 00 00 00 00            CALL        stricmp_ 
0A3E    85 C0                     TEST        AX,AX 
0A40    74 C2                     JE          L$91 
0A42    BB 1C 01                  MOV         BX,offset L$337 
0A45    EB AD                     JMP         L$90 
0A47                          bool far IsCP1251Charset( char const far * ):
0A47    53                        PUSH        BX 
0A48    51                        PUSH        CX 
0A49    56                        PUSH        SI 
0A4A    57                        PUSH        DI 
0A4B    89 C7                     MOV         DI,AX 
0A4D    89 D6                     MOV         SI,DX 
0A4F    BB 29 01                  MOV         BX,offset L$338 
0A52    B9 00 00                  MOV         CX,Parser_DATA2 
0A55    9A 00 00 00 00            CALL        stricmp_ 
0A5A    85 C0                     TEST        AX,AX 
0A5C    74 A6                     JE          L$91 
0A5E    BB 36 01                  MOV         BX,offset L$339 
0A61    B9 00 00                  MOV         CX,Parser_DATA2 
0A64    89 F8                     MOV         AX,DI 
0A66    89 F2                     MOV         DX,SI 
0A68    9A 00 00 00 00            CALL        stricmp_ 
0A6D    85 C0                     TEST        AX,AX 
0A6F    74 93                     JE          L$91 
0A71    BB 3D 01                  MOV         BX,offset L$340 
0A74    E9 7D FF                  JMP         L$90 
0A77                          bool far IsCP866Charset( char const far * ):
0A77    53                        PUSH        BX 
0A78    51                        PUSH        CX 
0A79    56                        PUSH        SI 
0A7A    57                        PUSH        DI 
0A7B    89 C7                     MOV         DI,AX 
0A7D    89 D6                     MOV         SI,DX 
0A7F    BB 45 01                  MOV         BX,offset L$341 
0A82    B9 00 00                  MOV         CX,Parser_DATA2 
0A85    9A 00 00 00 00            CALL        stricmp_ 
0A8A    85 C0                     TEST        AX,AX 
0A8C    75 03                     JNE         L$95 
0A8E                          L$94:
0A8E    E9 73 FF                  JMP         L$91 
0A91                          L$95:
0A91    BB 4B 01                  MOV         BX,offset L$342 
0A94    B9 00 00                  MOV         CX,Parser_DATA2 
0A97    89 F8                     MOV         AX,DI 
0A99    89 F2                     MOV         DX,SI 
0A9B    9A 00 00 00 00            CALL        stricmp_ 
0AA0    85 C0                     TEST        AX,AX 
0AA2    74 EA                     JE          L$94 
0AA4    BB 52 01                  MOV         BX,offset L$343 
0AA7    B9 00 00                  MOV         CX,Parser_DATA2 
0AAA    89 F8                     MOV         AX,DI 
0AAC    89 F2                     MOV         DX,SI 
0AAE    9A 00 00 00 00            CALL        stricmp_ 
0AB3    85 C0                     TEST        AX,AX 
0AB5    74 D7                     JE          L$94 
0AB7    BB 59 01                  MOV         BX,offset L$344 
0ABA    E9 37 FF                  JMP         L$90 
0ABD                          char const far * far GetCyrillicTransliteration( int ):
0ABD    53                        PUSH        BX 
0ABE    3D 01 04                  CMP         AX,0x0401 
0AC1    75 08                     JNE         L$97 
0AC3    B8 EB 01                  MOV         AX,offset L$409 
0AC6                          L$96:
0AC6    BA 00 00                  MOV         DX,Parser_DATA2 
0AC9    5B                        POP         BX 
0ACA    C3                        RET         
0ACB                          L$97:
0ACB    3D 51 04                  CMP         AX,0x0451 
0ACE    75 05                     JNE         L$98 
0AD0    B8 EE 01                  MOV         AX,offset L$410 
0AD3    EB F1                     JMP         L$96 
0AD5                          L$98:
0AD5    3D 10 04                  CMP         AX,0x0410 
0AD8    7C 17                     JL          L$99 
0ADA    3D 2F 04                  CMP         AX,0x042f 
0ADD    7F 12                     JG          L$99 
0ADF    89 C3                     MOV         BX,AX 
0AE1    D1 E3                     SHL         BX,0x01 
0AE3    D1 E3                     SHL         BX,0x01 
0AE5    36 8B 87 C0 EF            MOV         AX,word ptr SS:char const far * far char const far * far GetCyrillicTransliteration( int )::.0::upper[]-0x1040[BX] 
0AEA    36 8B 97 C2 EF            MOV         DX,word ptr SS:char const far * far char const far * far GetCyrillicTransliteration( int )::.0::upper[]-0x103e[BX] 
0AEF    5B                        POP         BX 
0AF0    C3                        RET         
0AF1                          L$99:
0AF1    3D 30 04                  CMP         AX,0x0430 
0AF4    7C 17                     JL          L$100 
0AF6    3D 4F 04                  CMP         AX,0x044f 
0AF9    7F 12                     JG          L$100 
0AFB    89 C3                     MOV         BX,AX 
0AFD    D1 E3                     SHL         BX,0x01 
0AFF    D1 E3                     SHL         BX,0x01 
0B01    36 8B 87 40 EF            MOV         AX,word ptr SS:char const far * far char const far * far GetCyrillicTransliteration( int )::.0::lower[]-0x10c0[BX] 
0B06    36 8B 97 42 EF            MOV         DX,word ptr SS:char const far * far char const far * far GetCyrillicTransliteration( int )::.0::lower[]-0x10be[BX] 
0B0B    5B                        POP         BX 
0B0C    C3                        RET         
0B0D                          L$100:
0B0D    31 C0                     XOR         AX,AX 
0B0F    31 D2                     XOR         DX,DX 
0B11    5B                        POP         BX 
0B12    C3                        RET         
0B13                          int far UnicodeToCP1251( int ):
0B13    3D 01 04                  CMP         AX,0x0401 
0B16    75 04                     JNE         L$101 
0B18    B8 A8 00                  MOV         AX,0x00a8 
0B1B    C3                        RET         
0B1C                          L$101:
0B1C    3D 51 04                  CMP         AX,0x0451 
0B1F    75 04                     JNE         L$102 
0B21    B8 B8 00                  MOV         AX,0x00b8 
0B24    C3                        RET         
0B25                          L$102:
0B25    3D 10 04                  CMP         AX,0x0410 
0B28    7C 09                     JL          L$104 
0B2A    3D 2F 04                  CMP         AX,0x042f 
0B2D    7F 04                     JG          L$104 
0B2F                          L$103:
0B2F    2D 50 03                  SUB         AX,0x0350 
0B32    C3                        RET         
0B33                          L$104:
0B33    3D 30 04                  CMP         AX,0x0430 
0B36    7C 05                     JL          L$105 
0B38    3D 4F 04                  CMP         AX,0x044f 
0B3B    7E F2                     JLE         L$103 
0B3D                          L$105:
0B3D    B8 FF FF                  MOV         AX,0xffff 
0B40    C3                        RET         
0B41                          int far CP866ToUnicode( char unsigned ):
0B41    3C 80                     CMP         AL,0x80 
0B43    72 0A                     JB          L$107 
0B45    3C 9F                     CMP         AL,0x9f 
0B47    77 06                     JA          L$107 
0B49                          L$106:
0B49    30 E4                     XOR         AH,AH 
0B4B    05 90 03                  ADD         AX,0x0390 
0B4E    C3                        RET         
0B4F                          L$107:
0B4F    3C A0                     CMP         AL,0xa0 
0B51    72 04                     JB          L$108 
0B53    3C AF                     CMP         AL,0xaf 
0B55    76 F2                     JBE         L$106 
0B57                          L$108:
0B57    3C E0                     CMP         AL,0xe0 
0B59    72 0A                     JB          L$109 
0B5B    3C EF                     CMP         AL,0xef 
0B5D    77 06                     JA          L$109 
0B5F    30 E4                     XOR         AH,AH 
0B61    05 60 03                  ADD         AX,0x0360 
0B64    C3                        RET         
0B65                          L$109:
0B65    3C F0                     CMP         AL,0xf0 
0B67    75 04                     JNE         L$110 
0B69    B8 01 04                  MOV         AX,0x0401 
0B6C    C3                        RET         
0B6D                          L$110:
0B6D    3C F1                     CMP         AL,0xf1 
0B6F    75 04                     JNE         L$111 
0B71    B8 51 04                  MOV         AX,0x0451 
0B74    C3                        RET         
0B75                          L$111:
0B75    B8 FF FF                  MOV         AX,0xffff 
0B78    C3                        RET         
0B79                          char const far * far GetSingleByteString( char unsigned ):
0B79    36 A2 00 00               MOV         byte ptr SS:char far char const far * far GetSingleByteString( char unsigned )::.0::buffer[],AL 
0B7D    36 C6 06 01 00 00         MOV         byte ptr SS:char far char const far * far GetSingleByteString( char unsigned )::.0::buffer[]+0x1,0x00 
0B83    B8 00 00                  MOV         AX,offset char far char const far * far GetSingleByteString( char unsigned )::.0::buffer[] 
0B86    8C D2                     MOV         DX,SS 
0B88    C3                        RET         
0B89                          char const far * far GetCP1251String( char unsigned ):
0B89    51                        PUSH        CX 
0B8A    B1 07                     MOV         CL,0x07 
0B8C    36 8A 26 00 00            MOV         AH,byte ptr SS:AppConfig far App::config 
0B91    D2 EC                     SHR         AH,CL 
0B93    84 E4                     TEST        AH,AH 
0B95    75 05                     JNE         L$112 
0B97    E8 00 00                  CALL        char const far * far GetSingleByteString( char unsigned ) 
0B9A    59                        POP         CX 
0B9B    C3                        RET         
0B9C                          L$112:
0B9C    3C A8                     CMP         AL,0xa8 
0B9E    75 05                     JNE         L$113 
0BA0    B8 F1 01                  MOV         AX,offset L$411 
0BA3    EB 22                     JMP         L$117 
0BA5                          L$113:
0BA5    3C B8                     CMP         AL,0xb8 
0BA7    75 05                     JNE         L$114 
0BA9    B8 F4 01                  MOV         AX,offset L$412 
0BAC    EB 19                     JMP         L$117 
0BAE                          L$114:
0BAE    3C C0                     CMP         AL,0xc0 
0BB0    72 0E                     JB          L$116 
0BB2    3C DF                     CMP         AL,0xdf 
0BB4    77 0A                     JA          L$116 
0BB6                          L$115:
0BB6    30 E4                     XOR         AH,AH 
0BB8    05 50 03                  ADD         AX,0x0350 
0BBB    E8 00 00                  CALL        char const far * far GetCyrillicTransliteration( int ) 
0BBE    59                        POP         CX 
0BBF    C3                        RET         
0BC0                          L$116:
0BC0    3C E0                     CMP         AL,0xe0 
0BC2    73 F2                     JAE         L$115 
0BC4    B8 F7 01                  MOV         AX,offset L$413 
0BC7                          L$117:
0BC7    BA 00 00                  MOV         DX,Parser_DATA2 
0BCA    59                        POP         CX 
0BCB    C3                        RET         
0BCC                          char const far * far GetCP866String( char unsigned ):
0BCC    53                        PUSH        BX 
0BCD    51                        PUSH        CX 
0BCE    88 C2                     MOV         DL,AL 
0BD0    30 F6                     XOR         DH,DH 
0BD2    89 D0                     MOV         AX,DX 
0BD4    E8 00 00                  CALL        int far CP866ToUnicode( char unsigned ) 
0BD7    B1 07                     MOV         CL,0x07 
0BD9    36 8A 1E 00 00            MOV         BL,byte ptr SS:AppConfig far App::config 
0BDE    D2 EB                     SHR         BL,CL 
0BE0    85 C0                     TEST        AX,AX 
0BE2    7C 11                     JL          L$119 
0BE4    84 DB                     TEST        BL,BL 
0BE6    74 06                     JE          L$118 
0BE8    E8 00 00                  CALL        char const far * far GetCyrillicTransliteration( int ) 
0BEB    59                        POP         CX 
0BEC    5B                        POP         BX 
0BED    C3                        RET         
0BEE                          L$118:
0BEE    E8 00 00                  CALL        int far UnicodeToCP1251( int ) 
0BF1    30 E4                     XOR         AH,AH 
0BF3    EB 0F                     JMP         L$121 
0BF5                          L$119:
0BF5    84 DB                     TEST        BL,BL 
0BF7    74 09                     JE          L$120 
0BF9    B8 F9 01                  MOV         AX,offset L$414 
0BFC    BA 00 00                  MOV         DX,Parser_DATA2 
0BFF    59                        POP         CX 
0C00    5B                        POP         BX 
0C01    C3                        RET         
0C02                          L$120:
0C02    89 D0                     MOV         AX,DX 
0C04                          L$121:
0C04    E8 00 00                  CALL        char const far * far GetSingleByteString( char unsigned ) 
0C07    59                        POP         CX 
0C08    5B                        POP         BX 
0C09    C3                        RET         

Routine Size: 1602 bytes,    Routine Base: Parser_TEXT + 05C8

0C0A                          char const far * far HTMLParser::GetUnicodeString( int ):
0C0A    53                        PUSH        BX 
0C0B    51                        PUSH        CX 
0C0C    55                        PUSH        BP 
0C0D    89 E5                     MOV         BP,SP 
0C0F    50                        PUSH        AX 
0C10    89 C2                     MOV         DX,AX 
0C12    31 C9                     XOR         CX,CX 
0C14    31 DB                     XOR         BX,BX 
0C16    E8 00 00                  CALL        int far UnicodeToCP1251( int ) 
0C19    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0C1C    85 C0                     TEST        AX,AX 
0C1E    7C 23                     JL          L$123 
0C20    B1 07                     MOV         CL,0x07 
0C22    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
0C26    D2 E8                     SHR         AL,CL 
0C28    84 C0                     TEST        AL,AL 
0C2A    74 0D                     JE          L$122 
0C2C    89 D0                     MOV         AX,DX 
0C2E    E8 00 00                  CALL        char const far * far GetCyrillicTransliteration( int ) 
0C31    85 D2                     TEST        DX,DX 
0C33    75 59                     JNE         L$128 
0C35    85 C0                     TEST        AX,AX 
0C37    75 55                     JNE         L$128 
0C39                          L$122:
0C39    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0C3C    30 E4                     XOR         AH,AH 
0C3E    E8 00 00                  CALL        char const far * far GetSingleByteString( char unsigned ) 
0C41    EB 4B                     JMP         L$128 
0C43                          L$123:
0C43    81 FA 80 00               CMP         DX,0x0080 
0C47    7C 11                     JL          L$124 
0C49    81 FA FF 00               CMP         DX,0x00ff 
0C4D    7F 0B                     JG          L$124 
0C4F    B9 00 00                  MOV         CX,offset TextEncodingPage far UTF8_Latin1Supplement 
0C52    8C D3                     MOV         BX,SS 
0C54    81 EA 80 00               SUB         DX,0x0080 
0C58    EB 15                     JMP         L$125 
0C5A                          L$124:
0C5A    81 FA 00 01               CMP         DX,0x0100 
0C5E    7C 0F                     JL          L$125 
0C60    81 FA 7F 01               CMP         DX,0x017f 
0C64    7F 09                     JG          L$125 
0C66    B9 00 00                  MOV         CX,offset TextEncodingPage far UTF8_LatinExtendedA 
0C69    8C D3                     MOV         BX,SS 
0C6B    81 EA 00 01               SUB         DX,0x0100 
0C6F                          L$125:
0C6F    85 DB                     TEST        BX,BX 
0C71    75 04                     JNE         L$126 
0C73    85 C9                     TEST        CX,CX 
0C75    74 11                     JE          L$127 
0C77                          L$126:
0C77    D1 E2                     SHL         DX,0x01 
0C79    D1 E2                     SHL         DX,0x01 
0C7B    8E DB                     MOV         DS,BX 
0C7D    89 CB                     MOV         BX,CX 
0C7F    01 D3                     ADD         BX,DX 
0C81    8B 07                     MOV         AX,word ptr [BX] 
0C83    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0C86    EB 06                     JMP         L$128 
0C88                          L$127:
0C88    B8 FB 01                  MOV         AX,offset L$415 
0C8B    BA 00 00                  MOV         DX,Parser_DATA2 
0C8E                          L$128:
0C8E    89 EC                     MOV         SP,BP 
0C90    5D                        POP         BP 
0C91    59                        POP         CX 
0C92    5B                        POP         BX 
0C93    CB                        RETF        

Routine Size: 138 bytes,    Routine Base: Parser_TEXT + 0C0A

0C94                          void far HTMLParser::ReplaceAmpersandEscapeSequences( char far *, bool ):
0C94    51                        PUSH        CX 
0C95    56                        PUSH        SI 
0C96    57                        PUSH        DI 
0C97    55                        PUSH        BP 
0C98    89 E5                     MOV         BP,SP 
0C9A    83 EC 20                  SUB         SP,0x0020 
0C9D    89 C6                     MOV         SI,AX 
0C9F    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0CA2    88 5E FC                  MOV         byte ptr -0x4[BP],BL 
0CA5                          L$129:
0CA5    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0CA8    8A 04                     MOV         AL,byte ptr [SI] 
0CAA    84 C0                     TEST        AL,AL 
0CAC    74 3A                     JE          L$132 
0CAE    3C 26                     CMP         AL,0x26 
0CB0    75 39                     JNE         L$133 
0CB2    31 D2                     XOR         DX,DX 
0CB4    46                        INC         SI 
0CB5                          L$130:
0CB5    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0CB8    89 F3                     MOV         BX,SI 
0CBA    01 D3                     ADD         BX,DX 
0CBC    8A 07                     MOV         AL,byte ptr [BX] 
0CBE    84 C0                     TEST        AL,AL 
0CC0    74 11                     JE          L$131 
0CC2    3C 3B                     CMP         AL,0x3b 
0CC4    74 0D                     JE          L$131 
0CC6    30 E4                     XOR         AH,AH 
0CC8    0E                        PUSH        CS 
0CC9    E8 21 02                  CALL        bool far HTMLParser::IsWhiteSpace( char ) 
0CCC    84 C0                     TEST        AL,AL 
0CCE    75 03                     JNE         L$131 
0CD0    42                        INC         DX 
0CD1    EB E2                     JMP         L$130 
0CD3                          L$131:
0CD3    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0CD6    89 F3                     MOV         BX,SI 
0CD8    01 D3                     ADD         BX,DX 
0CDA    80 3F 3B                  CMP         byte ptr [BX],0x3b 
0CDD    75 0F                     JNE         L$134 
0CDF    89 F0                     MOV         AX,SI 
0CE1    01 D0                     ADD         AX,DX 
0CE3    8C D9                     MOV         CX,DS 
0CE5    40                        INC         AX 
0CE6    EB 0C                     JMP         L$135 
0CE8                          L$132:
0CE8    E9 03 05                  JMP         L$207 
0CEB                          L$133:
0CEB    E9 FB 01                  JMP         L$159 
0CEE                          L$134:
0CEE    8C D9                     MOV         CX,DS 
0CF0    89 F0                     MOV         AX,SI 
0CF2    01 D0                     ADD         AX,DX 
0CF4                          L$135:
0CF4    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0CF7    89 4E EE                  MOV         word ptr -0x12[BP],CX 
0CFA    85 D2                     TEST        DX,DX 
0CFC    7E 58                     JLE         L$139 
0CFE    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0D01    80 3C 23                  CMP         byte ptr [SI],0x23 
0D04    75 53                     JNE         L$140 
0D06    8A 44 01                  MOV         AL,byte ptr 0x1[SI] 
0D09    3C 78                     CMP         AL,0x78 
0D0B    74 04                     JE          L$136 
0D0D    3C 58                     CMP         AL,0x58 
0D0F    75 15                     JNE         L$137 
0D11                          L$136:
0D11    B8 10 00                  MOV         AX,0x0010 
0D14    50                        PUSH        AX 
0D15    8D 44 02                  LEA         AX,0x2[SI] 
0D18    31 DB                     XOR         BX,BX 
0D1A    31 C9                     XOR         CX,CX 
0D1C    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0D1F    9A 00 00 00 00            CALL        strtol_ 
0D24    EB 0A                     JMP         L$138 
0D26                          L$137:
0D26    8D 44 01                  LEA         AX,0x1[SI] 
0D29    8C DA                     MOV         DX,DS 
0D2B    9A 00 00 00 00            CALL        atoi_ 
0D30                          L$138:
0D30    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0D33    4E                        DEC         SI 
0D34    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0D37    3D 20 00                  CMP         AX,0x0020 
0D3A    7E 1F                     JLE         L$141 
0D3C    3D 80 00                  CMP         AX,0x0080 
0D3F    7D 1A                     JGE         L$141 
0D41    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0D44    88 04                     MOV         byte ptr [SI],AL 
0D46    8D 44 01                  LEA         AX,0x1[SI] 
0D49    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
0D4C    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
0D4F    8C DA                     MOV         DX,DS 
0D51    9A 00 00 00 00            CALL        strcpy_ 
0D56                          L$139:
0D56    E9 90 01                  JMP         L$159 
0D59                          L$140:
0D59    EB 35                     JMP         L$142 
0D5B                          L$141:
0D5B    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0D5E    0E                        PUSH        CS 
0D5F    E8 00 00                  CALL        char const far * far HTMLParser::GetUnicodeString( int ) 
0D62    89 C3                     MOV         BX,AX 
0D64    89 D1                     MOV         CX,DX 
0D66    9A 00 00 00 00            CALL        strlen_ 
0D6B    89 C7                     MOV         DI,AX 
0D6D    50                        PUSH        AX 
0D6E    89 F0                     MOV         AX,SI 
0D70    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0D73    9A 00 00 00 00            CALL        memcpy_ 
0D78    89 F0                     MOV         AX,SI 
0D7A    01 F8                     ADD         AX,DI 
0D7C    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
0D7F    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
0D82    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0D85    9A 00 00 00 00            CALL        strcpy_ 
0D8A    8D 45 FF                  LEA         AX,-0x1[DI] 
0D8D    E9 57 01                  JMP         L$158 
0D90                          L$142:
0D90    C7 46 F8 FF FF            MOV         word ptr -0x8[BP],0xffff 
0D95    C7 46 F2 00 00            MOV         word ptr -0xe[BP],0x0000 
0D9A    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
0D9D    B5 01                     MOV         CH,0x01 
0D9F    EB 09                     JMP         L$144 
0DA1                          L$143:
0DA1    FF 46 F2                  INC         word ptr -0xe[BP] 
0DA4    83 7E F2 67               CMP         word ptr -0xe[BP],0x0067 
0DA8    73 48                     JAE         L$148 
0DAA                          L$144:
0DAA    B1 03                     MOV         CL,0x03 
0DAC    8B 5E F2                  MOV         BX,word ptr -0xe[BP] 
0DAF    D3 E3                     SHL         BX,CL 
0DB1    36 8B 87 00 00            MOV         AX,word ptr SS:char const far * far ampersandEscapeSequences[][BX] 
0DB6    89 46 EA                  MOV         word ptr -0x16[BP],AX 
0DB9    36 8E 9F 02 00            MOV         DS,word ptr SS:char const far * far ampersandEscapeSequences[]+0x2[BX] 
0DBE    31 C0                     XOR         AX,AX 
0DC0    EB 01                     JMP         L$146 
0DC2                          L$145:
0DC2    40                        INC         AX 
0DC3                          L$146:
0DC3    39 D0                     CMP         AX,DX 
0DC5    7D 17                     JGE         L$147 
0DC7    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
0DCA    01 C3                     ADD         BX,AX 
0DCC    80 3F 00                  CMP         byte ptr [BX],0x00 
0DCF    74 D0                     JE          L$143 
0DD1    89 F7                     MOV         DI,SI 
0DD3    01 C7                     ADD         DI,AX 
0DD5    26 8A 0D                  MOV         CL,byte ptr ES:[DI] 
0DD8    3A 0F                     CMP         CL,byte ptr [BX] 
0DDA    75 C5                     JNE         L$143 
0DDC    EB E4                     JMP         L$145 
0DDE                          L$147:
0DDE    84 ED                     TEST        CH,CH 
0DE0    74 BF                     JE          L$143 
0DE2    8B 5E EA                  MOV         BX,word ptr -0x16[BP] 
0DE5    01 D3                     ADD         BX,DX 
0DE7    80 3F 00                  CMP         byte ptr [BX],0x00 
0DEA    75 B5                     JNE         L$143 
0DEC    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
0DEF    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0DF2                          L$148:
0DF2    83 7E F8 FF               CMP         word ptr -0x8[BP],0xffff 
0DF6    75 2F                     JNE         L$151 
0DF8    C7 46 F6 00 00            MOV         word ptr -0xa[BP],0x0000 
0DFD    EB 09                     JMP         L$150 
0DFF                          L$149:
0DFF    FF 46 F6                  INC         word ptr -0xa[BP] 
0E02    83 7E F6 67               CMP         word ptr -0xa[BP],0x0067 
0E06    73 1F                     JAE         L$151 
0E08                          L$150:
0E08    B1 03                     MOV         CL,0x03 
0E0A    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
0E0D    D3 E3                     SHL         BX,CL 
0E0F    36 8B 87 00 00            MOV         AX,word ptr SS:char const far * far ampersandEscapeSequences[][BX] 
0E14    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0E17    36 8B 87 02 00            MOV         AX,word ptr SS:char const far * far ampersandEscapeSequences[]+0x2[BX] 
0E1C    89 46 EC                  MOV         word ptr -0x14[BP],AX 
0E1F    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
0E23    31 C9                     XOR         CX,CX 
0E25    EB 03                     JMP         L$153 
0E27                          L$151:
0E27    EB 61                     JMP         L$156 
0E29                          L$152:
0E29    41                        INC         CX 
0E2A                          L$153:
0E2A    39 D1                     CMP         CX,DX 
0E2C    7D 40                     JGE         L$154 
0E2E    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
0E31    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
0E34    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
0E37    01 CB                     ADD         BX,CX 
0E39    8E D8                     MOV         DS,AX 
0E3B    80 3F 00                  CMP         byte ptr [BX],0x00 
0E3E    74 BF                     JE          L$149 
0E40    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0E43    89 F7                     MOV         DI,SI 
0E45    01 CF                     ADD         DI,CX 
0E47    8A 05                     MOV         AL,byte ptr [DI] 
0E49    88 46 E2                  MOV         byte ptr -0x1e[BP],AL 
0E4C    C6 46 E3 00               MOV         byte ptr -0x1d[BP],0x00 
0E50    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
0E53    9A 00 00 00 00            CALL        tolower_ 
0E58    89 C7                     MOV         DI,AX 
0E5A    8E 5E E6                  MOV         DS,word ptr -0x1a[BP] 
0E5D    8A 1F                     MOV         BL,byte ptr [BX] 
0E5F    30 FF                     XOR         BH,BH 
0E61    89 D8                     MOV         AX,BX 
0E63    9A 00 00 00 00            CALL        tolower_ 
0E68    39 C7                     CMP         DI,AX 
0E6A    75 93                     JNE         L$149 
0E6C    EB BB                     JMP         L$152 
0E6E                          L$154:
0E6E    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
0E72    74 8B                     JE          L$149 
0E74    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
0E77    8B 5E E8                  MOV         BX,word ptr -0x18[BP] 
0E7A    01 D3                     ADD         BX,DX 
0E7C    80 3F 00                  CMP         byte ptr [BX],0x00 
0E7F    74 03                     JE          L$155 
0E81    E9 7B FF                  JMP         L$149 
0E84                          L$155:
0E84    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0E87    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0E8A                          L$156:
0E8A    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0E8D    3D FF FF                  CMP         AX,0xffff 
0E90    74 57                     JE          L$159 
0E92    B1 03                     MOV         CL,0x03 
0E94    89 C3                     MOV         BX,AX 
0E96    D3 E3                     SHL         BX,CL 
0E98    36 8B 87 04 00            MOV         AX,word ptr SS:char const far * far ampersandEscapeSequences[]+0x4[BX] 
0E9D    89 46 E0                  MOV         word ptr -0x20[BP],AX 
0EA0    36 8B 8F 06 00            MOV         CX,word ptr SS:char const far * far ampersandEscapeSequences[]+0x6[BX] 
0EA5    4E                        DEC         SI 
0EA6    89 CA                     MOV         DX,CX 
0EA8    9A 00 00 00 00            CALL        strlen_ 
0EAD    89 C7                     MOV         DI,AX 
0EAF    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
0EB2    50                        PUSH        AX 
0EB3    8B 5E E0                  MOV         BX,word ptr -0x20[BP] 
0EB6    89 F0                     MOV         AX,SI 
0EB8    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0EBB    9A 00 00 00 00            CALL        memcpy_ 
0EC0    89 F0                     MOV         AX,SI 
0EC2    01 F8                     ADD         AX,DI 
0EC4    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
0EC7    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
0ECA    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0ECD    9A 00 00 00 00            CALL        strcpy_ 
0ED2    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
0ED6    74 0B                     JE          L$157 
0ED8    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
0EDB    80 3C 1F                  CMP         byte ptr [SI],0x1f 
0EDE    75 03                     JNE         L$157 
0EE0    C6 04 20                  MOV         byte ptr [SI],0x20 
0EE3                          L$157:
0EE3    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
0EE6    48                        DEC         AX 
0EE7                          L$158:
0EE7    01 C6                     ADD         SI,AX 
0EE9                          L$159:
0EE9    46                        INC         SI 
0EEA    E9 B8 FD                  JMP         L$129 

Routine Size: 601 bytes,    Routine Base: Parser_TEXT + 0C94

0EED                          bool far HTMLParser::IsWhiteSpace( char ):
0EED    3C 20                     CMP         AL,0x20 
0EEF    74 0C                     JE          L$160 
0EF1    3C 0A                     CMP         AL,0x0a 
0EF3    74 08                     JE          L$160 
0EF5    3C 09                     CMP         AL,0x09 
0EF7    74 04                     JE          L$160 
0EF9    3C 0D                     CMP         AL,0x0d 
0EFB    75 03                     JNE         L$161 
0EFD                          L$160:
0EFD    B0 01                     MOV         AL,0x01 
0EFF    CB                        RETF        
0F00                          L$161:
0F00    30 C0                     XOR         AL,AL 
0F02    CB                        RETF        

Routine Size: 22 bytes,    Routine Base: Parser_TEXT + 0EED

0F03                          void far HTMLParser::Write( char const far * ):
0F03    56                        PUSH        SI 
0F04    57                        PUSH        DI 
0F05    89 C7                     MOV         DI,AX 
0F07    89 D6                     MOV         SI,DX 
0F09    89 D8                     MOV         AX,BX 
0F0B    89 CA                     MOV         DX,CX 
0F0D    9A 00 00 00 00            CALL        strlen_ 
0F12    50                        PUSH        AX 
0F13    89 F8                     MOV         AX,DI 
0F15    89 F2                     MOV         DX,SI 
0F17    0E                        PUSH        CS 
0F18    E8 00 00                  CALL        void far HTMLParser::Parse( char far *, int unsigned ) 
0F1B    5F                        POP         DI 
0F1C    5E                        POP         SI 
0F1D    CB                        RETF        

Routine Size: 27 bytes,    Routine Base: Parser_TEXT + 0F03

0F1E                          void far HTMLParser::Parse( char far *, int unsigned ):
0F1E    56                        PUSH        SI 
0F1F    57                        PUSH        DI 
0F20    55                        PUSH        BP 
0F21    89 E5                     MOV         BP,SP 
0F23    83 EC 0E                  SUB         SP,0x000e 
0F26    89 C6                     MOV         SI,AX 
0F28    89 56 F4                  MOV         word ptr -0xc[BP],DX 
0F2B    89 5E F8                  MOV         word ptr -0x8[BP],BX 
0F2E    89 4E FA                  MOV         word ptr -0x6[BP],CX 
0F31    E9 84 00                  JMP         L$171 
0F34                          L$162:
0F34    80 BC 26 0A 00            CMP         byte ptr 0xa26[SI],0x00 
0F39    75 60                     JNE         L$167 
0F3B    C6 84 26 0A 01            MOV         byte ptr 0xa26[SI],0x01 
0F40    C7 84 2A 0A 00 00         MOV         word ptr 0xa2a[SI],0x0000 
0F46    C7 84 2C 0A 00 00         MOV         word ptr 0xa2c[SI],0x0000 
0F4C    88 C4                     MOV         AH,AL 
0F4E    80 E4 E0                  AND         AH,0xe0 
0F51    80 FC C0                  CMP         AH,0xc0 
0F54    75 16                     JNE         L$164 
0F56    C7 84 28 0A 02 00         MOV         word ptr 0xa28[SI],0x0002 
0F5C    24 1F                     AND         AL,0x1f 
0F5E                          L$163:
0F5E    30 E4                     XOR         AH,AH 
0F60    89 84 2A 0A               MOV         word ptr 0xa2a[SI],AX 
0F64    C7 84 2C 0A 00 00         MOV         word ptr 0xa2c[SI],0x0000 
0F6A    EB 31                     JMP         L$168 
0F6C                          L$164:
0F6C    88 C4                     MOV         AH,AL 
0F6E    80 E4 F0                  AND         AH,0xf0 
0F71    80 FC E0                  CMP         AH,0xe0 
0F74    75 0A                     JNE         L$165 
0F76    C7 84 28 0A 03 00         MOV         word ptr 0xa28[SI],0x0003 
0F7C    24 0F                     AND         AL,0x0f 
0F7E    EB DE                     JMP         L$163 
0F80                          L$165:
0F80    88 C4                     MOV         AH,AL 
0F82    80 E4 F8                  AND         AH,0xf8 
0F85    80 FC F0                  CMP         AH,0xf0 
0F88    75 0A                     JNE         L$166 
0F8A    C7 84 28 0A 04 00         MOV         word ptr 0xa28[SI],0x0004 
0F90    24 07                     AND         AL,0x07 
0F92    EB CA                     JMP         L$163 
0F94                          L$166:
0F94    C6 84 26 0A 00            MOV         byte ptr 0xa26[SI],0x00 
0F99    EB 1D                     JMP         L$171 
0F9B                          L$167:
0F9B    EB 3B                     JMP         L$172 
0F9D                          L$168:
0F9D    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
0FA0    80 BC 26 0A 00            CMP         byte ptr 0xa26[SI],0x00 
0FA5    74 11                     JE          L$171 
0FA7    FF 8C 28 0A               DEC         word ptr 0xa28[SI] 
0FAB                          L$169:
0FAB    B9 06 00                  MOV         CX,0x0006 
0FAE                          L$170:
0FAE    D1 A4 2A 0A               SHL         word ptr 0xa2a[SI],0x01 
0FB2    D1 94 2C 0A               RCL         word ptr 0xa2c[SI],0x01 
0FB6    E2 F6                     LOOP        L$170 
0FB8                          L$171:
0FB8    83 7E 0A 00               CMP         word ptr 0xa[BP],0x0000 
0FBC    74 62                     JE          L$176 
0FBE    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
0FC2    84 C0                     TEST        AL,AL 
0FC4    75 5A                     JNE         L$176 
0FC6    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
0FC9    8A 07                     MOV         AL,byte ptr [BX] 
0FCB    FF 46 F8                  INC         word ptr -0x8[BP] 
0FCE    FF 4E 0A                  DEC         word ptr 0xa[BP] 
0FD1    3C 7F                     CMP         AL,0x7f 
0FD3    77 62                     JA          L$178 
0FD5    E9 4E 01                  JMP         L$201 
0FD8                          L$172:
0FD8    24 3F                     AND         AL,0x3f 
0FDA    09 84 2A 0A               OR          word ptr 0xa2a[SI],AX 
0FDE    FF 8C 28 0A               DEC         word ptr 0xa28[SI] 
0FE2    8B 84 28 0A               MOV         AX,word ptr 0xa28[SI] 
0FE6    85 C0                     TEST        AX,AX 
0FE8    75 C1                     JNE         L$169 
0FEA    88 84 26 0A               MOV         byte ptr 0xa26[SI],AL 
0FEE    8B 84 2A 0A               MOV         AX,word ptr 0xa2a[SI] 
0FF2    0E                        PUSH        CS 
0FF3    E8 00 00                  CALL        char const far * far HTMLParser::GetUnicodeString( int ) 
0FF6    89 C7                     MOV         DI,AX 
0FF8    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0FFB    EB 0E                     JMP         L$174 
0FFD                          L$173:
0FFD    88 C3                     MOV         BL,AL 
0FFF    30 FF                     XOR         BH,BH 
1001    89 F0                     MOV         AX,SI 
1003    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1006    0E                        PUSH        CS 
1007    E8 00 00                  CALL        void far HTMLParser::ParseChar( char ) 
100A    47                        INC         DI 
100B                          L$174:
100B    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
100E    85 C0                     TEST        AX,AX 
1010    75 04                     JNE         L$175 
1012    85 FF                     TEST        DI,DI 
1014    74 A2                     JE          L$171 
1016                          L$175:
1016    8E D8                     MOV         DS,AX 
1018    8A 05                     MOV         AL,byte ptr [DI] 
101A    84 C0                     TEST        AL,AL 
101C    75 DF                     JNE         L$173 
101E    EB 98                     JMP         L$171 
1020                          L$176:
1020    E9 19 01                  JMP         L$202 
1023                          L$177:
1023    30 E4                     XOR         AH,AH 
1025    89 C3                     MOV         BX,AX 
1027    D1 E3                     SHL         BX,0x01 
1029    D1 E3                     SHL         BX,0x01 
102B    36 8B BF 00 FE            MOV         DI,word ptr SS:TextEncodingPage far ISO_8859_1_Encoding-0x200[BX] 
1030    36 8B 8F 02 FE            MOV         CX,word ptr SS:TextEncodingPage far ISO_8859_1_Encoding-0x1fe[BX] 
1035    EB 11                     JMP         L$180 
1037                          L$178:
1037    E9 BE 00                  JMP         L$196 
103A                          L$179:
103A    88 C3                     MOV         BL,AL 
103C    30 FF                     XOR         BH,BH 
103E    89 F0                     MOV         AX,SI 
1040    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1043    0E                        PUSH        CS 
1044    E8 00 00                  CALL        void far HTMLParser::ParseChar( char ) 
1047    47                        INC         DI 
1048                          L$180:
1048    85 C9                     TEST        CX,CX 
104A    75 07                     JNE         L$182 
104C    85 FF                     TEST        DI,DI 
104E    75 03                     JNE         L$182 
1050                          L$181:
1050    E9 65 FF                  JMP         L$171 
1053                          L$182:
1053    8E D9                     MOV         DS,CX 
1055    8A 05                     MOV         AL,byte ptr [DI] 
1057    84 C0                     TEST        AL,AL 
1059    75 DF                     JNE         L$179 
105B    EB F3                     JMP         L$181 
105D                          L$183:
105D    30 E4                     XOR         AH,AH 
105F    89 C3                     MOV         BX,AX 
1061    D1 E3                     SHL         BX,0x01 
1063    D1 E3                     SHL         BX,0x01 
1065    36 8B BF 00 FE            MOV         DI,word ptr SS:TextEncodingPage far ISO_8859_2_Encoding-0x200[BX] 
106A    36 8B 87 02 FE            MOV         AX,word ptr SS:TextEncodingPage far ISO_8859_2_Encoding-0x1fe[BX] 
106F    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1072    EB 0E                     JMP         L$185 
1074                          L$184:
1074    88 C3                     MOV         BL,AL 
1076    30 FF                     XOR         BH,BH 
1078    89 F0                     MOV         AX,SI 
107A    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
107D    0E                        PUSH        CS 
107E    E8 00 00                  CALL        void far HTMLParser::ParseChar( char ) 
1081    47                        INC         DI 
1082                          L$185:
1082    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1085    85 C0                     TEST        AX,AX 
1087    75 04                     JNE         L$186 
1089    85 FF                     TEST        DI,DI 
108B    74 C3                     JE          L$181 
108D                          L$186:
108D    8E D8                     MOV         DS,AX 
108F    8A 05                     MOV         AL,byte ptr [DI] 
1091    84 C0                     TEST        AL,AL 
1093    75 DF                     JNE         L$184 
1095    EB B9                     JMP         L$181 
1097                          L$187:
1097    30 E4                     XOR         AH,AH 
1099    E8 00 00                  CALL        char const far * far GetCP1251String( char unsigned ) 
109C    89 C7                     MOV         DI,AX 
109E    89 56 FE                  MOV         word ptr -0x2[BP],DX 
10A1    EB 0E                     JMP         L$189 
10A3                          L$188:
10A3    88 C3                     MOV         BL,AL 
10A5    30 FF                     XOR         BH,BH 
10A7    89 F0                     MOV         AX,SI 
10A9    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
10AC    0E                        PUSH        CS 
10AD    E8 00 00                  CALL        void far HTMLParser::ParseChar( char ) 
10B0    47                        INC         DI 
10B1                          L$189:
10B1    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
10B4    85 C0                     TEST        AX,AX 
10B6    75 04                     JNE         L$190 
10B8    85 FF                     TEST        DI,DI 
10BA    74 94                     JE          L$181 
10BC                          L$190:
10BC    8E D8                     MOV         DS,AX 
10BE    8A 05                     MOV         AL,byte ptr [DI] 
10C0    84 C0                     TEST        AL,AL 
10C2    75 DF                     JNE         L$188 
10C4    EB 8A                     JMP         L$181 
10C6                          L$191:
10C6    30 E4                     XOR         AH,AH 
10C8    E8 00 00                  CALL        char const far * far GetCP866String( char unsigned ) 
10CB    89 C7                     MOV         DI,AX 
10CD    89 56 F2                  MOV         word ptr -0xe[BP],DX 
10D0    EB 0E                     JMP         L$193 
10D2                          L$192:
10D2    88 C3                     MOV         BL,AL 
10D4    30 FF                     XOR         BH,BH 
10D6    89 F0                     MOV         AX,SI 
10D8    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
10DB    0E                        PUSH        CS 
10DC    E8 00 00                  CALL        void far HTMLParser::ParseChar( char ) 
10DF    47                        INC         DI 
10E0                          L$193:
10E0    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
10E3    85 C0                     TEST        AX,AX 
10E5    75 07                     JNE         L$195 
10E7    85 FF                     TEST        DI,DI 
10E9    75 03                     JNE         L$195 
10EB                          L$194:
10EB    E9 CA FE                  JMP         L$171 
10EE                          L$195:
10EE    8E D8                     MOV         DS,AX 
10F0    8A 05                     MOV         AL,byte ptr [DI] 
10F2    84 C0                     TEST        AL,AL 
10F4    75 DC                     JNE         L$192 
10F6    EB F3                     JMP         L$194 
10F8                          L$196:
10F8    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
10FB    8A A4 2E 0A               MOV         AH,byte ptr 0xa2e[SI] 
10FF    80 FC 02                  CMP         AH,0x02 
1102    72 11                     JB          L$198 
1104    77 03                     JA          L$197 
1106    E9 54 FF                  JMP         L$183 
1109                          L$197:
1109    80 FC 04                  CMP         AH,0x04 
110C    74 B8                     JE          L$191 
110E    80 FC 03                  CMP         AH,0x03 
1111    74 84                     JE          L$187 
1113    EB D6                     JMP         L$194 
1115                          L$198:
1115    80 FC 01                  CMP         AH,0x01 
1118    75 03                     JNE         L$199 
111A    E9 06 FF                  JMP         L$177 
111D                          L$199:
111D    84 E4                     TEST        AH,AH 
111F    75 03                     JNE         L$200 
1121    E9 10 FE                  JMP         L$162 
1124                          L$200:
1124    EB C5                     JMP         L$194 
1126                          L$201:
1126    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
1129    C6 84 26 0A 00            MOV         byte ptr 0xa26[SI],0x00 
112E    30 E4                     XOR         AH,AH 
1130    89 C3                     MOV         BX,AX 
1132    89 F0                     MOV         AX,SI 
1134    8C DA                     MOV         DX,DS 
1136    0E                        PUSH        CS 
1137    E8 00 00                  CALL        void far HTMLParser::ParseChar( char ) 
113A    EB AF                     JMP         L$194 
113C                          L$202:
113C    36 A0 1C 00               MOV         AL,byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c 
1140    84 C0                     TEST        AL,AL 
1142    74 43                     JE          L$203 
1144    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
1147    83 BC 24 0A 00            CMP         word ptr 0xa24[SI],0x0000 
114C    7C 39                     JL          L$203 
114E    31 C0                     XOR         AX,AX 
1150    50                        PUSH        AX 
1151    C5 1C                     LDS         BX,dword ptr [SI] 
1153    8B 87 46 02               MOV         AX,word ptr 0x246[BX] 
1157    8B 97 48 02               MOV         DX,word ptr 0x248[BX] 
115B    05 22 1D                  ADD         AX,0x1d22 
115E    BB FD 01                  MOV         BX,offset L$416 
1161    B9 00 00                  MOV         CX,Parser_DATA2 
1164    9A 00 00 00 00            CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
1169    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
116C    C7 84 06 0A 00 00         MOV         word ptr 0xa06[SI],0x0000 
1172    C6 44 05 00               MOV         byte ptr 0x5[SI],0x00 
1176    89 F0                     MOV         AX,SI 
1178    8C DA                     MOV         DX,DS 
117A    0E                        PUSH        CS 
117B    E8 00 00                  CALL        void far HTMLParser::UnwindContextStack() 
117E    89 F0                     MOV         AX,SI 
1180    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
1183    0E                        PUSH        CS 
1184    E8 00 00                  CALL        void far HTMLParser::Finish() 
1187                          L$203:
1187    89 EC                     MOV         SP,BP 
1189                          L$204:
1189    5D                        POP         BP 
118A    5F                        POP         DI 
118B    5E                        POP         SI 
118C    CA 02 00                  RETF        0x0002 

Routine Size: 625 bytes,    Routine Base: Parser_TEXT + 0F1E

118F                          void far HTMLParser::SetTextEncoding( TextEncoding::Type ):
118F    56                        PUSH        SI 
1190    89 C6                     MOV         SI,AX 
1192    8E DA                     MOV         DS,DX 
1194    88 9C 2E 0A               MOV         byte ptr 0xa2e[SI],BL 
1198    C6 84 26 0A 00            MOV         byte ptr 0xa26[SI],0x00 
119D    5E                        POP         SI 
119E    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: Parser_TEXT + 118F

119F                          void far HTMLParser::PushPreFormatted():
119F    53                        PUSH        BX 
11A0    89 C3                     MOV         BX,AX 
11A2    8E DA                     MOV         DS,DX 
11A4    FF 87 30 0A               INC         word ptr 0xa30[BX] 
11A8    5B                        POP         BX 
11A9    CB                        RETF        

Routine Size: 11 bytes,    Routine Base: Parser_TEXT + 119F

11AA                          void far HTMLParser::PopPreFormatted():
11AA    53                        PUSH        BX 
11AB    89 C3                     MOV         BX,AX 
11AD    8E DA                     MOV         DS,DX 
11AF    83 BF 30 0A 00            CMP         word ptr 0xa30[BX],0x0000 
11B4    76 04                     JBE         L$205 
11B6    FF 8F 30 0A               DEC         word ptr 0xa30[BX] 
11BA                          L$205:
11BA    5B                        POP         BX 
11BB    CB                        RETF        

Routine Size: 18 bytes,    Routine Base: Parser_TEXT + 11AA

11BC                          void far HTMLParser::ParseChar( char ):
11BC    51                        PUSH        CX 
11BD    56                        PUSH        SI 
11BE    57                        PUSH        DI 
11BF    55                        PUSH        BP 
11C0    89 E5                     MOV         BP,SP 
11C2    83 EC 08                  SUB         SP,0x0008 
11C5    89 C6                     MOV         SI,AX 
11C7    89 56 FC                  MOV         word ptr -0x4[BP],DX 
11CA    88 D9                     MOV         CL,BL 
11CC    8E DA                     MOV         DS,DX 
11CE    8A 44 04                  MOV         AL,byte ptr 0x4[SI] 
11D1    3C 02                     CMP         AL,0x02 
11D3    72 3F                     JB          L$212 
11D5    76 40                     JBE         L$213 
11D7    3C 06                     CMP         AL,0x06 
11D9    74 3F                     JE          L$214 
11DB    3C 04                     CMP         AL,0x04 
11DD    74 3E                     JE          L$215 
11DF    3C 03                     CMP         AL,0x03 
11E1    74 3D                     JE          L$216 
11E3    EB 09                     JMP         L$207 
11E5                          L$206:
11E5    80 FB 3C                  CMP         BL,0x3c 
11E8    75 0B                     JNE         L$209 
11EA    C6 44 04 01               MOV         byte ptr 0x4[SI],0x01 
11EE                          L$207:
11EE    89 EC                     MOV         SP,BP 
11F0    5D                        POP         BP 
11F1                          L$208:
11F1    5F                        POP         DI 
11F2    5E                        POP         SI 
11F3    59                        POP         CX 
11F4    CB                        RETF        
11F5                          L$209:
11F5    80 FB 26                  CMP         BL,0x26 
11F8    75 29                     JNE         L$217 
11FA    C6 44 04 03               MOV         byte ptr 0x4[SI],0x03 
11FE    8B 84 06 0A               MOV         AX,word ptr 0xa06[SI] 
1202    89 84 08 0A               MOV         word ptr 0xa08[SI],AX 
1206    88 D8                     MOV         AL,BL 
1208    30 E4                     XOR         AH,AH 
120A    89 C3                     MOV         BX,AX 
120C                          L$210:
120C    89 F0                     MOV         AX,SI 
120E                          L$211:
120E    0E                        PUSH        CS 
120F    E8 00 00                  CALL        void far HTMLParser::AppendTextBuffer( char ) 
1212    EB DA                     JMP         L$207 
1214                          L$212:
1214    E9 75 02                  JMP         L$249 
1217                          L$213:
1217    E9 BA 00                  JMP         L$226 
121A                          L$214:
121A    E9 DE 01                  JMP         L$239 
121D                          L$215:
121D    E9 98 01                  JMP         L$234 
1220                          L$216:
1220    E9 37 01                  JMP         L$232 
1223                          L$217:
1223    8B 84 30 0A               MOV         AX,word ptr 0xa30[SI] 
1227    85 C0                     TEST        AX,AX 
1229    75 29                     JNE         L$218 
122B    88 D8                     MOV         AL,BL 
122D    0E                        PUSH        CS 
122E    E8 BC FC                  CALL        bool far HTMLParser::IsWhiteSpace( char ) 
1231    84 C0                     TEST        AL,AL 
1233    74 5B                     JE          L$222 
1235    B1 20                     MOV         CL,0x20 
1237    8E DA                     MOV         DS,DX 
1239    8B 84 06 0A               MOV         AX,word ptr 0xa06[SI] 
123D    85 C0                     TEST        AX,AX 
123F    74 AD                     JE          L$207 
1241    89 C3                     MOV         BX,AX 
1243    01 F3                     ADD         BX,SI 
1245    8A 47 04                  MOV         AL,byte ptr 0x4[BX] 
1248    30 E4                     XOR         AH,AH 
124A    0E                        PUSH        CS 
124B    E8 9F FC                  CALL        bool far HTMLParser::IsWhiteSpace( char ) 
124E    84 C0                     TEST        AL,AL 
1250    75 9C                     JNE         L$207 
1252    EB 3C                     JMP         L$222 
1254                          L$218:
1254    80 FB 0A                  CMP         BL,0x0a 
1257    75 2F                     JNE         L$220 
1259    89 F0                     MOV         AX,SI 
125B    0E                        PUSH        CS 
125C    E8 00 00                  CALL        void far HTMLParser::FlushTextBuffer() 
125F    31 C0                     XOR         AX,AX 
1261    50                        PUSH        AX 
1262    31 C9                     XOR         CX,CX 
1264    31 DB                     XOR         BX,BX 
1266    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1269    8C 56 F8                  MOV         word ptr -0x8[BP],SS 
126C    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
126F    9A 00 00 00 00            CALL        BreakNode::Data far * far BreakNode::Construct( Allocator far &, int, bool, bool ) 
1274    89 D1                     MOV         CX,DX 
1276    89 F2                     MOV         DX,SI 
1278    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
127B    89 C3                     MOV         BX,AX 
127D    89 D0                     MOV         AX,DX 
127F    89 FA                     MOV         DX,DI 
1281                          L$219:
1281    0E                        PUSH        CS 
1282    E8 00 00                  CALL        void far HTMLParser::EmitNode( Node far * ) 
1285    E9 66 FF                  JMP         L$207 
1288                          L$220:
1288    80 FB 0D                  CMP         BL,0x0d 
128B    75 03                     JNE         L$222 
128D                          L$221:
128D    E9 5E FF                  JMP         L$207 
1290                          L$222:
1290    88 CB                     MOV         BL,CL 
1292    30 FF                     XOR         BH,BH 
1294                          L$223:
1294    89 F0                     MOV         AX,SI 
1296    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1299    E9 72 FF                  JMP         L$211 
129C                          L$224:
129C    C6 44 04 00               MOV         byte ptr 0x4[SI],0x00 
12A0    88 D8                     MOV         AL,BL 
12A2    30 E4                     XOR         AH,AH 
12A4    0E                        PUSH        CS 
12A5    E8 45 FC                  CALL        bool far HTMLParser::IsWhiteSpace( char ) 
12A8    84 C0                     TEST        AL,AL 
12AA    74 0E                     JE          L$225 
12AC    BB 3C 00                  MOV         BX,0x003c 
12AF    89 F0                     MOV         AX,SI 
12B1    0E                        PUSH        CS 
12B2    E8 00 00                  CALL        void far HTMLParser::AppendTextBuffer( char ) 
12B5    BB 20 00                  MOV         BX,0x0020 
12B8    EB DA                     JMP         L$223 
12BA                          L$225:
12BA    89 F0                     MOV         AX,SI 
12BC    0E                        PUSH        CS 
12BD    E8 00 00                  CALL        void far HTMLParser::FlushTextBuffer() 
12C0    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
12C3    C6 44 04 02               MOV         byte ptr 0x4[SI],0x02 
12C7    88 D8                     MOV         AL,BL 
12C9    30 E4                     XOR         AH,AH 
12CB    89 C3                     MOV         BX,AX 
12CD    89 F0                     MOV         AX,SI 
12CF    8C DA                     MOV         DX,DS 
12D1    E9 3A FF                  JMP         L$211 
12D4                          L$226:
12D4    80 FB 3E                  CMP         BL,0x3e 
12D7    75 0F                     JNE         L$228 
12D9    89 F0                     MOV         AX,SI 
12DB    0E                        PUSH        CS 
12DC    E8 00 00                  CALL        void far HTMLParser::FlushTextBuffer() 
12DF    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
12E2                          L$227:
12E2    C6 44 04 00               MOV         byte ptr 0x4[SI],0x00 
12E6    EB A5                     JMP         L$221 
12E8                          L$228:
12E8    30 FF                     XOR         BH,BH 
12EA    89 F0                     MOV         AX,SI 
12EC    0E                        PUSH        CS 
12ED    E8 00 00                  CALL        void far HTMLParser::AppendTextBuffer( char ) 
12F0    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
12F3    83 BC 06 0A 03            CMP         word ptr 0xa06[SI],0x0003 
12F8    75 1C                     JNE         L$229 
12FA    80 7C 05 21               CMP         byte ptr 0x5[SI],0x21 
12FE    75 16                     JNE         L$229 
1300    80 7C 06 2D               CMP         byte ptr 0x6[SI],0x2d 
1304    75 10                     JNE         L$229 
1306    80 7C 07 2D               CMP         byte ptr 0x7[SI],0x2d 
130A    75 0A                     JNE         L$229 
130C    C6 44 04 04               MOV         byte ptr 0x4[SI],0x04 
1310    C7 84 06 0A 00 00         MOV         word ptr 0xa06[SI],0x0000 
1316                          L$229:
1316    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1319    8D 9C 0A 0A               LEA         BX,0xa0a[SI] 
131D    C5 3F                     LDS         DI,dword ptr [BX] 
131F    8A 45 08                  MOV         AL,byte ptr 0x8[DI] 
1322    3C 04                     CMP         AL,0x04 
1324    74 03                     JE          L$231 
1326                          L$230:
1326    E9 C5 FE                  JMP         L$207 
1329                          L$231:
1329    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
132C    83 BC 06 0A 07            CMP         word ptr 0xa06[SI],0x0007 
1331    72 F3                     JB          L$230 
1333    B8 07 00                  MOV         AX,0x0007 
1336    50                        PUSH        AX 
1337    8D 44 05                  LEA         AX,0x5[SI] 
133A    BB 18 02                  MOV         BX,offset L$417 
133D    B9 00 00                  MOV         CX,Parser_DATA2 
1340    8C DA                     MOV         DX,DS 
1342    9A 00 00 00 00            CALL        strnicmp_ 
1347    85 C0                     TEST        AX,AX 
1349    74 DB                     JE          L$230 
134B    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
134E    C7 84 06 0A 00 00         MOV         word ptr 0xa06[SI],0x0000 
1354    C6 44 05 00               MOV         byte ptr 0x5[SI],0x00 
1358    EB 88                     JMP         L$227 
135A                          L$232:
135A    88 5E FA                  MOV         byte ptr -0x6[BP],BL 
135D    C6 46 FB 00               MOV         byte ptr -0x5[BP],0x00 
1361    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
1364    89 F0                     MOV         AX,SI 
1366    0E                        PUSH        CS 
1367    E8 00 00                  CALL        void far HTMLParser::AppendTextBuffer( char ) 
136A    80 F9 3B                  CMP         CL,0x3b 
136D    74 0B                     JE          L$233 
136F    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1372    0E                        PUSH        CS 
1373    E8 77 FB                  CALL        bool far HTMLParser::IsWhiteSpace( char ) 
1376    84 C0                     TEST        AL,AL 
1378    74 AC                     JE          L$230 
137A                          L$233:
137A    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
137D    8B 9C 06 0A               MOV         BX,word ptr 0xa06[SI] 
1381    01 F3                     ADD         BX,SI 
1383    C6 47 05 00               MOV         byte ptr 0x5[BX],0x00 
1387    8D 4C 05                  LEA         CX,0x5[SI] 
138A    8B 84 08 0A               MOV         AX,word ptr 0xa08[SI] 
138E    01 C8                     ADD         AX,CX 
1390    31 DB                     XOR         BX,BX 
1392    8C DA                     MOV         DX,DS 
1394    0E                        PUSH        CS 
1395    E8 00 00                  CALL        void far HTMLParser::ReplaceAmpersandEscapeSequences( char far *, bool ) 
1398    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
139B    8B 84 08 0A               MOV         AX,word ptr 0xa08[SI] 
139F    01 C8                     ADD         AX,CX 
13A1    8C DA                     MOV         DX,DS 
13A3    9A 00 00 00 00            CALL        strlen_ 
13A8    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
13AB    8B 94 08 0A               MOV         DX,word ptr 0xa08[SI] 
13AF    01 D0                     ADD         AX,DX 
13B1    89 84 06 0A               MOV         word ptr 0xa06[SI],AX 
13B5    E9 2A FF                  JMP         L$227 
13B8                          L$234:
13B8    80 FB 2D                  CMP         BL,0x2d 
13BB    75 1A                     JNE         L$237 
13BD    8B 84 06 0A               MOV         AX,word ptr 0xa06[SI] 
13C1    3D 02 00                  CMP         AX,0x0002 
13C4    72 03                     JB          L$236 
13C6                          L$235:
13C6    E9 25 FE                  JMP         L$207 
13C9                          L$236:
13C9    89 C3                     MOV         BX,AX 
13CB    40                        INC         AX 
13CC    89 84 06 0A               MOV         word ptr 0xa06[SI],AX 
13D0    01 F3                     ADD         BX,SI 
13D2    88 4F 05                  MOV         byte ptr 0x5[BX],CL 
13D5    EB EF                     JMP         L$235 
13D7                          L$237:
13D7    80 FB 3E                  CMP         BL,0x3e 
13DA    75 14                     JNE         L$238 
13DC    8B 84 06 0A               MOV         AX,word ptr 0xa06[SI] 
13E0    3D 02 00                  CMP         AX,0x0002 
13E3    75 0B                     JNE         L$238 
13E5    C7 84 06 0A 00 00         MOV         word ptr 0xa06[SI],0x0000 
13EB    88 64 04                  MOV         byte ptr 0x4[SI],AH 
13EE    EB D6                     JMP         L$235 
13F0                          L$238:
13F0    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
13F3    C7 84 06 0A 00 00         MOV         word ptr 0xa06[SI],0x0000 
13F9    EB CB                     JMP         L$235 
13FB                          L$239:
13FB    80 FB 0A                  CMP         BL,0x0a 
13FE    75 56                     JNE         L$243 
1400    83 BC 06 0A 00            CMP         word ptr 0xa06[SI],0x0000 
1405    75 06                     JNE         L$240 
1407    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
140B    EB 04                     JMP         L$241 
140D                          L$240:
140D    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
1411                          L$241:
1411    89 F0                     MOV         AX,SI 
1413    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1416    0E                        PUSH        CS 
1417    E8 00 00                  CALL        void far HTMLParser::FlushTextBuffer() 
141A    B9 08 00                  MOV         CX,0x0008 
141D    31 DB                     XOR         BX,BX 
141F    B8 00 00                  MOV         AX,offset DataPack far Assets 
1422    8C D2                     MOV         DX,SS 
1424    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
1429    89 C3                     MOV         BX,AX 
142B    8E DA                     MOV         DS,DX 
142D    8A 9F 60 04               MOV         BL,byte ptr 0x460[BX] 
1431    30 E7                     XOR         BH,AH 
1433    31 C0                     XOR         AX,AX 
1435    50                        PUSH        AX 
1436    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
143A    75 02                     JNE         L$242 
143C    31 DB                     XOR         BX,BX 
143E                          L$242:
143E    89 C1                     MOV         CX,AX 
1440    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1443    8C D2                     MOV         DX,SS 
1445    9A 00 00 00 00            CALL        BreakNode::Data far * far BreakNode::Construct( Allocator far &, int, bool, bool ) 
144A    89 C3                     MOV         BX,AX 
144C    89 D1                     MOV         CX,DX 
144E    89 F0                     MOV         AX,SI 
1450    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1453    E9 2B FE                  JMP         L$219 
1456                          L$243:
1456    80 FB 09                  CMP         BL,0x09 
1459    75 24                     JNE         L$246 
145B    8B 84 06 0A               MOV         AX,word ptr 0xa06[SI] 
145F    25 07 00                  AND         AX,0x0007 
1462    BF 08 00                  MOV         DI,0x0008 
1465    29 C7                     SUB         DI,AX 
1467    31 C9                     XOR         CX,CX 
1469    EB 0D                     JMP         L$245 
146B                          L$244:
146B    BB 20 00                  MOV         BX,0x0020 
146E    89 F0                     MOV         AX,SI 
1470    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1473    0E                        PUSH        CS 
1474    E8 00 00                  CALL        void far HTMLParser::AppendTextBuffer( char ) 
1477    41                        INC         CX 
1478                          L$245:
1478    39 F9                     CMP         CX,DI 
147A    7C EF                     JL          L$244 
147C    E9 6F FD                  JMP         L$207 
147F                          L$246:
147F    80 FB 0D                  CMP         BL,0x0d 
1482    75 03                     JNE         L$248 
1484                          L$247:
1484    E9 67 FD                  JMP         L$207 
1487                          L$248:
1487    30 FF                     XOR         BH,BH 
1489    E9 80 FD                  JMP         L$210 
148C                          L$249:
148C    3C 01                     CMP         AL,0x01 
148E    75 03                     JNE         L$250 
1490    E9 09 FE                  JMP         L$224 
1493                          L$250:
1493    84 C0                     TEST        AL,AL 
1495    75 03                     JNE         L$251 
1497    E9 4B FD                  JMP         L$206 
149A                          L$251:
149A    EB E8                     JMP         L$247 

Routine Size: 736 bytes,    Routine Base: Parser_TEXT + 11BC

149C                          far AttributeParser::AttributeParser( char const far *, bool ):
149C    56                        PUSH        SI 
149D    57                        PUSH        DI 
149E    55                        PUSH        BP 
149F    89 E5                     MOV         BP,SP 
14A1    89 C6                     MOV         SI,AX 
14A3    89 D7                     MOV         DI,DX 
14A5    8E DA                     MOV         DS,DX 
14A7    C7 04 00 00               MOV         word ptr [SI],0x0000 
14AB    C7 44 02 00 00            MOV         word ptr 0x2[SI],0x0000 
14B0    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
14B5    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
14BA    8A 46 0A                  MOV         AL,byte ptr 0xa[BP] 
14BD    84 C0                     TEST        AL,AL 
14BF    74 02                     JE          L$252 
14C1    B0 01                     MOV         AL,0x01 
14C3                          L$252:
14C3    8E DF                     MOV         DS,DI 
14C5    88 44 0C                  MOV         byte ptr 0xc[SI],AL 
14C8    B8 00 04                  MOV         AX,0x0400 
14CB    50                        PUSH        AX 
14CC    B8 00 00                  MOV         AX,offset char far AttributeParser::attributeStringBuffer[] 
14CF    8C D2                     MOV         DX,SS 
14D1    9A 00 00 00 00            CALL        strncpy_ 
14D6    36 C6 06 FF 03 00         MOV         byte ptr SS:char far AttributeParser::attributeStringBuffer[]+0x3ff,0x00 
14DC    8E DF                     MOV         DS,DI 
14DE    C7 44 08 00 00            MOV         word ptr 0x8[SI],offset char far AttributeParser::attributeStringBuffer[] 
14E3    8C 54 0A                  MOV         word ptr 0xa[SI],SS 
14E6    89 F0                     MOV         AX,SI 
14E8    89 FA                     MOV         DX,DI 
14EA    E9 9C FC                  JMP         L$204 

Routine Size: 81 bytes,    Routine Base: Parser_TEXT + 149C

14ED                          bool far AttributeParser::Parse():
14ED    53                        PUSH        BX 
14EE    51                        PUSH        CX 
14EF    56                        PUSH        SI 
14F0    57                        PUSH        DI 
14F1    89 C6                     MOV         SI,AX 
14F3    89 D7                     MOV         DI,DX 
14F5    8E DA                     MOV         DS,DX 
14F7    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
14FC    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
1501    8B 44 04                  MOV         AX,word ptr 0x4[SI] 
1504    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
1507    89 04                     MOV         word ptr [SI],AX 
1509    89 54 02                  MOV         word ptr 0x2[SI],DX 
150C                          L$253:
150C    8E DF                     MOV         DS,DI 
150E    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
1511    8A 07                     MOV         AL,byte ptr [BX] 
1513    84 C0                     TEST        AL,AL 
1515    74 17                     JE          L$254 
1517    30 E4                     XOR         AH,AH 
1519    89 C3                     MOV         BX,AX 
151B    89 F0                     MOV         AX,SI 
151D    89 FA                     MOV         DX,DI 
151F    0E                        PUSH        CS 
1520    E8 00 00                  CALL        bool far AttributeParser::IsWhiteSpace( char ) 
1523    84 C0                     TEST        AL,AL 
1525    74 07                     JE          L$254 
1527    8E DF                     MOV         DS,DI 
1529    FF 44 08                  INC         word ptr 0x8[SI] 
152C    EB DE                     JMP         L$253 
152E                          L$254:
152E    8E DF                     MOV         DS,DI 
1530    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
1533    8A 07                     MOV         AL,byte ptr [BX] 
1535    84 C0                     TEST        AL,AL 
1537    75 03                     JNE         L$256 
1539                          L$255:
1539    E9 AD EB                  JMP         L$2 
153C                          L$256:
153C    30 C9                     XOR         CL,CL 
153E    3C 22                     CMP         AL,0x22 
1540    75 31                     JNE         L$258 
1542    8E C7                     MOV         ES,DI 
1544    26 8C 5C 0A               MOV         word ptr ES:0xa[SI],DS 
1548    43                        INC         BX 
1549    8E DF                     MOV         DS,DI 
154B    89 5C 08                  MOV         word ptr 0x8[SI],BX 
154E    8B 54 0A                  MOV         DX,word ptr 0xa[SI] 
1551    89 1C                     MOV         word ptr [SI],BX 
1553    89 54 02                  MOV         word ptr 0x2[SI],DX 
1556    8E C7                     MOV         ES,DI 
1558                          L$257:
1558    8E DF                     MOV         DS,DI 
155A    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
155D    8A 07                     MOV         AL,byte ptr [BX] 
155F    3C 22                     CMP         AL,0x22 
1561    74 45                     JE          L$260 
1563    84 C0                     TEST        AL,AL 
1565    74 D2                     JE          L$255 
1567    26 8C 5C 0A               MOV         word ptr ES:0xa[SI],DS 
156B    43                        INC         BX 
156C    8E DF                     MOV         DS,DI 
156E    89 5C 08                  MOV         word ptr 0x8[SI],BX 
1571    EB E5                     JMP         L$257 
1573                          L$258:
1573    3C 27                     CMP         AL,0x27 
1575    75 33                     JNE         L$261 
1577    8E C7                     MOV         ES,DI 
1579    26 8C 5C 0A               MOV         word ptr ES:0xa[SI],DS 
157D    43                        INC         BX 
157E    8E DF                     MOV         DS,DI 
1580    89 5C 08                  MOV         word ptr 0x8[SI],BX 
1583    8B 54 0A                  MOV         DX,word ptr 0xa[SI] 
1586    89 1C                     MOV         word ptr [SI],BX 
1588    89 54 02                  MOV         word ptr 0x2[SI],DX 
158B    8E C7                     MOV         ES,DI 
158D                          L$259:
158D    8E DF                     MOV         DS,DI 
158F    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
1592    8A 07                     MOV         AL,byte ptr [BX] 
1594    3C 27                     CMP         AL,0x27 
1596    74 65                     JE          L$267 
1598    84 C0                     TEST        AL,AL 
159A    74 9D                     JE          L$255 
159C    26 8C 5C 0A               MOV         word ptr ES:0xa[SI],DS 
15A0    43                        INC         BX 
15A1    8E DF                     MOV         DS,DI 
15A3    89 5C 08                  MOV         word ptr 0x8[SI],BX 
15A6    EB E5                     JMP         L$259 
15A8                          L$260:
15A8    EB 53                     JMP         L$267 
15AA                          L$261:
15AA    8E C7                     MOV         ES,DI 
15AC    26 89 1C                  MOV         word ptr ES:[SI],BX 
15AF    26 8C 5C 02               MOV         word ptr ES:0x2[SI],DS 
15B3                          L$262:
15B3    8E DF                     MOV         DS,DI 
15B5    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
15B8    8A 07                     MOV         AL,byte ptr [BX] 
15BA    30 E4                     XOR         AH,AH 
15BC    89 C3                     MOV         BX,AX 
15BE    89 F0                     MOV         AX,SI 
15C0    89 FA                     MOV         DX,DI 
15C2    0E                        PUSH        CS 
15C3    E8 00 00                  CALL        bool far AttributeParser::IsWhiteSpace( char ) 
15C6    84 C0                     TEST        AL,AL 
15C8    75 2E                     JNE         L$266 
15CA    8E DF                     MOV         DS,DI 
15CC    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
15CF    8A 07                     MOV         AL,byte ptr [BX] 
15D1    84 C0                     TEST        AL,AL 
15D3    75 0D                     JNE         L$264 
15D5                          L$263:
15D5    8E C7                     MOV         ES,DI 
15D7    26 89 5C 04               MOV         word ptr ES:0x4[SI],BX 
15DB    26 8C 5C 06               MOV         word ptr ES:0x6[SI],DS 
15DF    E9 40 01                  JMP         L$281 
15E2                          L$264:
15E2    3C 3D                     CMP         AL,0x3d 
15E4    75 04                     JNE         L$265 
15E6    B1 01                     MOV         CL,0x01 
15E8    EB 0E                     JMP         L$266 
15EA                          L$265:
15EA    8E C7                     MOV         ES,DI 
15EC    26 8C 5C 0A               MOV         word ptr ES:0xa[SI],DS 
15F0    43                        INC         BX 
15F1    8E DF                     MOV         DS,DI 
15F3    89 5C 08                  MOV         word ptr 0x8[SI],BX 
15F6    EB BB                     JMP         L$262 
15F8                          L$266:
15F8    8E DF                     MOV         DS,DI 
15FA    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
15FD                          L$267:
15FD    C6 07 00                  MOV         byte ptr [BX],0x00 
1600                          L$268:
1600    8E DF                     MOV         DS,DI 
1602    FF 44 08                  INC         word ptr 0x8[SI] 
1605    84 C9                     TEST        CL,CL 
1607    75 3D                     JNE         L$269 
1609    8E DF                     MOV         DS,DI 
160B    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
160E    8A 07                     MOV         AL,byte ptr [BX] 
1610    84 C0                     TEST        AL,AL 
1612    74 C1                     JE          L$263 
1614    3C 3D                     CMP         AL,0x3d 
1616    74 2E                     JE          L$269 
1618    30 E4                     XOR         AH,AH 
161A    89 C3                     MOV         BX,AX 
161C    89 F0                     MOV         AX,SI 
161E    89 FA                     MOV         DX,DI 
1620    0E                        PUSH        CS 
1621    E8 00 00                  CALL        bool far AttributeParser::IsWhiteSpace( char ) 
1624    84 C0                     TEST        AL,AL 
1626    75 D8                     JNE         L$268 
1628    8E DF                     MOV         DS,DI 
162A    8B 04                     MOV         AX,word ptr [SI] 
162C    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
162F    9A 00 00 00 00            CALL        strlen_ 
1634    8E DF                     MOV         DS,DI 
1636    8B 14                     MOV         DX,word ptr [SI] 
1638    8B 5C 02                  MOV         BX,word ptr 0x2[SI] 
163B    89 5C 06                  MOV         word ptr 0x6[SI],BX 
163E    01 C2                     ADD         DX,AX 
1640    89 54 04                  MOV         word ptr 0x4[SI],DX 
1643    E9 DC 00                  JMP         L$281 
1646                          L$269:
1646    8E DF                     MOV         DS,DI 
1648    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
164B    8A 07                     MOV         AL,byte ptr [BX] 
164D    84 C0                     TEST        AL,AL 
164F    74 17                     JE          L$270 
1651    30 E4                     XOR         AH,AH 
1653    89 C3                     MOV         BX,AX 
1655    89 F0                     MOV         AX,SI 
1657    89 FA                     MOV         DX,DI 
1659    0E                        PUSH        CS 
165A    E8 00 00                  CALL        bool far AttributeParser::IsWhiteSpace( char ) 
165D    84 C0                     TEST        AL,AL 
165F    74 07                     JE          L$270 
1661    8E DF                     MOV         DS,DI 
1663    FF 44 08                  INC         word ptr 0x8[SI] 
1666    EB DE                     JMP         L$269 
1668                          L$270:
1668    8E DF                     MOV         DS,DI 
166A    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
166D    8A 07                     MOV         AL,byte ptr [BX] 
166F    84 C0                     TEST        AL,AL 
1671    75 03                     JNE         L$272 
1673                          L$271:
1673    E9 73 EA                  JMP         L$2 
1676                          L$272:
1676    3C 22                     CMP         AL,0x22 
1678    75 32                     JNE         L$274 
167A    8E C7                     MOV         ES,DI 
167C    26 8C 5C 0A               MOV         word ptr ES:0xa[SI],DS 
1680    43                        INC         BX 
1681    8E DF                     MOV         DS,DI 
1683    89 5C 08                  MOV         word ptr 0x8[SI],BX 
1686    8B 54 0A                  MOV         DX,word ptr 0xa[SI] 
1689    89 5C 04                  MOV         word ptr 0x4[SI],BX 
168C    89 54 06                  MOV         word ptr 0x6[SI],DX 
168F    8E C7                     MOV         ES,DI 
1691                          L$273:
1691    8E DF                     MOV         DS,DI 
1693    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
1696    8A 07                     MOV         AL,byte ptr [BX] 
1698    3C 22                     CMP         AL,0x22 
169A    74 46                     JE          L$276 
169C    84 C0                     TEST        AL,AL 
169E    74 D3                     JE          L$271 
16A0    26 8C 5C 0A               MOV         word ptr ES:0xa[SI],DS 
16A4    43                        INC         BX 
16A5    8E DF                     MOV         DS,DI 
16A7    89 5C 08                  MOV         word ptr 0x8[SI],BX 
16AA    EB E5                     JMP         L$273 
16AC                          L$274:
16AC    3C 27                     CMP         AL,0x27 
16AE    75 34                     JNE         L$277 
16B0    8E C7                     MOV         ES,DI 
16B2    26 8C 5C 0A               MOV         word ptr ES:0xa[SI],DS 
16B6    43                        INC         BX 
16B7    8E DF                     MOV         DS,DI 
16B9    89 5C 08                  MOV         word ptr 0x8[SI],BX 
16BC    8B 44 0A                  MOV         AX,word ptr 0xa[SI] 
16BF    89 5C 04                  MOV         word ptr 0x4[SI],BX 
16C2    89 44 06                  MOV         word ptr 0x6[SI],AX 
16C5    8E C7                     MOV         ES,DI 
16C7                          L$275:
16C7    8E DF                     MOV         DS,DI 
16C9    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
16CC    8A 07                     MOV         AL,byte ptr [BX] 
16CE    3C 27                     CMP         AL,0x27 
16D0    74 48                     JE          L$280 
16D2    84 C0                     TEST        AL,AL 
16D4    74 9D                     JE          L$271 
16D6    26 8C 5C 0A               MOV         word ptr ES:0xa[SI],DS 
16DA    43                        INC         BX 
16DB    8E DF                     MOV         DS,DI 
16DD    89 5C 08                  MOV         word ptr 0x8[SI],BX 
16E0    EB E5                     JMP         L$275 
16E2                          L$276:
16E2    EB 36                     JMP         L$280 
16E4                          L$277:
16E4    8E C7                     MOV         ES,DI 
16E6    26 89 5C 04               MOV         word ptr ES:0x4[SI],BX 
16EA    26 8C 5C 06               MOV         word ptr ES:0x6[SI],DS 
16EE                          L$278:
16EE    8E DF                     MOV         DS,DI 
16F0    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
16F3    8A 07                     MOV         AL,byte ptr [BX] 
16F5    84 C0                     TEST        AL,AL 
16F7    74 17                     JE          L$279 
16F9    30 E4                     XOR         AH,AH 
16FB    89 C3                     MOV         BX,AX 
16FD    89 F0                     MOV         AX,SI 
16FF    89 FA                     MOV         DX,DI 
1701    0E                        PUSH        CS 
1702    E8 00 00                  CALL        bool far AttributeParser::IsWhiteSpace( char ) 
1705    84 C0                     TEST        AL,AL 
1707    75 07                     JNE         L$279 
1709    8E DF                     MOV         DS,DI 
170B    FF 44 08                  INC         word ptr 0x8[SI] 
170E    EB DE                     JMP         L$278 
1710                          L$279:
1710    8E DF                     MOV         DS,DI 
1712    C5 5C 08                  LDS         BX,dword ptr 0x8[SI] 
1715    80 3F 00                  CMP         byte ptr [BX],0x00 
1718    74 08                     JE          L$281 
171A                          L$280:
171A    C6 07 00                  MOV         byte ptr [BX],0x00 
171D    8E DF                     MOV         DS,DI 
171F    FF 44 08                  INC         word ptr 0x8[SI] 
1722                          L$281:
1722    B0 01                     MOV         AL,0x01 
1724    E9 C2 E9                  JMP         L$2 

Routine Size: 570 bytes,    Routine Base: Parser_TEXT + 14ED

1727                          bool far AttributeParser::IsWhiteSpace( char ):
1727    56                        PUSH        SI 
1728    89 C6                     MOV         SI,AX 
172A    8E DA                     MOV         DS,DX 
172C    80 FB 20                  CMP         BL,0x20 
172F    74 15                     JE          L$282 
1731    80 FB 0A                  CMP         BL,0x0a 
1734    74 10                     JE          L$282 
1736    80 FB 09                  CMP         BL,0x09 
1739    74 0B                     JE          L$282 
173B    80 7C 0C 00               CMP         byte ptr 0xc[SI],0x00 
173F    74 09                     JE          L$283 
1741    80 FB 3B                  CMP         BL,0x3b 
1744    75 04                     JNE         L$283 
1746                          L$282:
1746    B0 01                     MOV         AL,0x01 
1748    5E                        POP         SI 
1749    CB                        RETF        
174A                          L$283:
174A    30 C0                     XOR         AL,AL 
174C    5E                        POP         SI 
174D    CB                        RETF        

Routine Size: 39 bytes,    Routine Base: Parser_TEXT + 1727

174E                          char unsigned far HTMLParser::ParseColourCode( char const far * ):
174E    53                        PUSH        BX 
174F    51                        PUSH        CX 
1750    56                        PUSH        SI 
1751    57                        PUSH        DI 
1752    55                        PUSH        BP 
1753    89 E5                     MOV         BP,SP 
1755    83 EC 0A                  SUB         SP,0x000a 
1758    89 C7                     MOV         DI,AX 
175A    89 56 F6                  MOV         word ptr -0xa[BP],DX 
175D    8E DA                     MOV         DS,DX 
175F    80 3D 23                  CMP         byte ptr [DI],0x23 
1762    75 42                     JNE         L$285 
1764    30 C0                     XOR         AL,AL 
1766    88 46 FA                  MOV         byte ptr -0x6[BP],AL 
1769    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
176C    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
176F    8D 45 01                  LEA         AX,0x1[DI] 
1772    9A 00 00 00 00            CALL        strlen_ 
1777    3D 06 00                  CMP         AX,0x0006 
177A    74 05                     JE          L$284 
177C    3D 08 00                  CMP         AX,0x0008 
177F    75 28                     JNE         L$286 
1781                          L$284:
1781    8D 56 FE                  LEA         DX,-0x2[BP] 
1784    16                        PUSH        SS 
1785    52                        PUSH        DX 
1786    8D 56 FC                  LEA         DX,-0x4[BP] 
1789    16                        PUSH        SS 
178A    52                        PUSH        DX 
178B    8D 56 FA                  LEA         DX,-0x6[BP] 
178E    16                        PUSH        SS 
178F    52                        PUSH        DX 
1790    B8 00 00                  MOV         AX,Parser_DATA2 
1793    50                        PUSH        AX 
1794    B8 20 02                  MOV         AX,offset L$418 
1797    50                        PUSH        AX 
1798    FF 76 F6                  PUSH        word ptr -0xa[BP] 
179B    57                        PUSH        DI 
179C    9A 00 00 00 00            CALL        sscanf_ 
17A1    83 C4 14                  ADD         SP,0x0014 
17A4    EB 4A                     JMP         L$288 
17A6                          L$285:
17A6    E9 A6 00                  JMP         L$293 
17A9                          L$286:
17A9    3D 03 00                  CMP         AX,0x0003 
17AC    74 05                     JE          L$287 
17AE    3D 04 00                  CMP         AX,0x0004 
17B1    75 3D                     JNE         L$288 
17B3                          L$287:
17B3    8D 56 FE                  LEA         DX,-0x2[BP] 
17B6    16                        PUSH        SS 
17B7    52                        PUSH        DX 
17B8    8D 56 FC                  LEA         DX,-0x4[BP] 
17BB    16                        PUSH        SS 
17BC    52                        PUSH        DX 
17BD    8D 56 FA                  LEA         DX,-0x6[BP] 
17C0    16                        PUSH        SS 
17C1    52                        PUSH        DX 
17C2    B8 00 00                  MOV         AX,Parser_DATA2 
17C5    50                        PUSH        AX 
17C6    B8 34 02                  MOV         AX,offset L$419 
17C9    50                        PUSH        AX 
17CA    FF 76 F6                  PUSH        word ptr -0xa[BP] 
17CD    57                        PUSH        DI 
17CE    9A 00 00 00 00            CALL        sscanf_ 
17D3    83 C4 14                  ADD         SP,0x0014 
17D6    B1 04                     MOV         CL,0x04 
17D8    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
17DB    D2 E0                     SHL         AL,CL 
17DD    00 46 FA                  ADD         byte ptr -0x6[BP],AL 
17E0    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
17E3    D2 E0                     SHL         AL,CL 
17E5    00 46 FC                  ADD         byte ptr -0x4[BP],AL 
17E8    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
17EB    D2 E0                     SHL         AL,CL 
17ED    00 46 FE                  ADD         byte ptr -0x2[BP],AL 
17F0                          L$288:
17F0    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
17F5    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
17F8    8B 57 0E                  MOV         DX,word ptr 0xe[BX] 
17FB    85 D2                     TEST        DX,DX 
17FD    75 04                     JNE         L$289 
17FF    85 C0                     TEST        AX,AX 
1801    74 2B                     JE          L$291 
1803                          L$289:
1803    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1806    24 E0                     AND         AL,0xe0 
1808    30 E4                     XOR         AH,AH 
180A    B1 03                     MOV         CL,0x03 
180C    89 C2                     MOV         DX,AX 
180E    D3 FA                     SAR         DX,CL 
1810    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
1813    24 E0                     AND         AL,0xe0 
1815    09 C2                     OR          DX,AX 
1817    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
181A    24 C0                     AND         AL,0xc0 
181C    B1 06                     MOV         CL,0x06 
181E    D3 F8                     SAR         AX,CL 
1820    09 C2                     OR          DX,AX 
1822    C5 77 0C                  LDS         SI,dword ptr 0xc[BX] 
1825    89 F3                     MOV         BX,SI 
1827    01 D3                     ADD         BX,DX 
1829                          L$290:
1829    8A 07                     MOV         AL,byte ptr [BX] 
182B    E9 B8 E8                  JMP         L$1 
182E                          L$291:
182E    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
1831    30 E4                     XOR         AH,AH 
1833    8A 56 FC                  MOV         DL,byte ptr -0x4[BP] 
1836    30 F6                     XOR         DH,DH 
1838    01 C2                     ADD         DX,AX 
183A    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
183D    01 D0                     ADD         AX,DX 
183F    3D 7D 01                  CMP         AX,0x017d 
1842    7E 06                     JLE         L$292 
1844    B8 01 00                  MOV         AX,0x0001 
1847    E9 9C E8                  JMP         L$1 
184A                          L$292:
184A    31 C0                     XOR         AX,AX 
184C    E9 97 E8                  JMP         L$1 
184F                          L$293:
184F    C7 46 F8 00 00            MOV         word ptr -0x8[BP],0x0000 
1854    EB 09                     JMP         L$295 
1856                          L$294:
1856    FF 46 F8                  INC         word ptr -0x8[BP] 
1859    83 7E F8 12               CMP         word ptr -0x8[BP],0x0012 
185D    73 4B                     JAE         L$298 
185F                          L$295:
185F    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1862    BA 06 00                  MOV         DX,0x0006 
1865    F7 EA                     IMUL        DX 
1867    89 C6                     MOV         SI,AX 
1869    36 8B 84 00 00            MOV         AX,word ptr SS:NamedColour far namedColours[][SI] 
186E    36 8B 94 02 00            MOV         DX,word ptr SS:NamedColour far namedColours[]+0x2[SI] 
1873    89 FB                     MOV         BX,DI 
1875    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
1878    9A 00 00 00 00            CALL        stricmp_ 
187D    85 C0                     TEST        AX,AX 
187F    75 D5                     JNE         L$294 
1881    36 8A 84 04 00            MOV         AL,byte ptr SS:NamedColour far namedColours[]+0x4[SI] 
1886    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
188B    8B 77 0C                  MOV         SI,word ptr 0xc[BX] 
188E    8B 57 0E                  MOV         DX,word ptr 0xe[BX] 
1891    85 D2                     TEST        DX,DX 
1893    75 04                     JNE         L$296 
1895    85 F6                     TEST        SI,SI 
1897    74 08                     JE          L$297 
1899                          L$296:
1899    8E DA                     MOV         DS,DX 
189B    89 F3                     MOV         BX,SI 
189D    01 C3                     ADD         BX,AX 
189F    EB 88                     JMP         L$290 
18A1                          L$297:
18A1    A8 DA                     TEST        AL,0xda 
18A3    74 05                     JE          L$298 
18A5    B0 01                     MOV         AL,0x01 
18A7    E9 3C E8                  JMP         L$1 
18AA                          L$298:
18AA    30 C0                     XOR         AL,AL 
18AC    E9 37 E8                  JMP         L$1 

Routine Size: 353 bytes,    Routine Base: Parser_TEXT + 174E

18AF                          bool far HTMLParser::SetContentType( char const far * ):
18AF    56                        PUSH        SI 
18B0    57                        PUSH        DI 
18B1    55                        PUSH        BP 
18B2    89 E5                     MOV         BP,SP 
18B4    83 EC 1E                  SUB         SP,0x001e 
18B7    89 C6                     MOV         SI,AX 
18B9    89 56 FC                  MOV         word ptr -0x4[BP],DX 
18BC    89 DF                     MOV         DI,BX 
18BE    89 4E F6                  MOV         word ptr -0xa[BP],CX 
18C1    B8 01 00                  MOV         AX,0x0001 
18C4    50                        PUSH        AX 
18C5    8C D2                     MOV         DX,SS 
18C7    8D 46 E2                  LEA         AX,-0x1e[BP] 
18CA    0E                        PUSH        CS 
18CB    E8 00 00                  CALL        far AttributeParser::AttributeParser( char const far *, bool ) 
18CE    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
18D2    89 F8                     MOV         AX,DI 
18D4    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
18D7    9A 00 00 00 00            CALL        strlen_ 
18DC    85 C0                     TEST        AX,AX 
18DE    74 60                     JE          L$303 
18E0                          L$299:
18E0    8C D2                     MOV         DX,SS 
18E2    8D 46 E2                  LEA         AX,-0x1e[BP] 
18E5    0E                        PUSH        CS 
18E6    E8 00 00                  CALL        bool far AttributeParser::Parse() 
18E9    84 C0                     TEST        AL,AL 
18EB    74 68                     JE          L$305 
18ED    BB 45 02                  MOV         BX,offset L$420 
18F0    B9 00 00                  MOV         CX,Parser_DATA2 
18F3    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
18F6    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
18F9    9A 00 00 00 00            CALL        stricmp_ 
18FE    85 C0                     TEST        AX,AX 
1900    75 6B                     JNE         L$309 
1902    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1905    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
1908    E8 00 00                  CALL        bool far IsUTF8Charset( char const far * ) 
190B    84 C0                     TEST        AL,AL 
190D    74 0D                     JE          L$301 
190F    31 DB                     XOR         BX,BX 
1911                          L$300:
1911    89 F0                     MOV         AX,SI 
1913    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1916    0E                        PUSH        CS 
1917    E8 00 00                  CALL        void far HTMLParser::SetTextEncoding( TextEncoding::Type ) 
191A    EB C4                     JMP         L$299 
191C                          L$301:
191C    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
191F    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
1922    E8 00 00                  CALL        bool far IsLatin1Charset( char const far * ) 
1925    84 C0                     TEST        AL,AL 
1927    74 05                     JE          L$302 
1929    BB 01 00                  MOV         BX,0x0001 
192C    EB E3                     JMP         L$300 
192E                          L$302:
192E    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1931    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
1934    E8 00 00                  CALL        bool far IsLatin2Charset( char const far * ) 
1937    84 C0                     TEST        AL,AL 
1939    74 08                     JE          L$304 
193B    BB 02 00                  MOV         BX,0x0002 
193E    EB D1                     JMP         L$300 
1940                          L$303:
1940    E9 5A 01                  JMP         L$319 
1943                          L$304:
1943    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
1946    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
1949    E8 00 00                  CALL        bool far IsCP1251Charset( char const far * ) 
194C    84 C0                     TEST        AL,AL 
194E    74 08                     JE          L$306 
1950    BB 03 00                  MOV         BX,0x0003 
1953    EB BC                     JMP         L$300 
1955                          L$305:
1955    E9 3B 01                  JMP         L$317 
1958                          L$306:
1958    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
195B    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
195E    E8 00 00                  CALL        bool far IsCP866Charset( char const far * ) 
1961    84 C0                     TEST        AL,AL 
1963    75 03                     JNE         L$308 
1965                          L$307:
1965    E9 78 FF                  JMP         L$299 
1968                          L$308:
1968    BB 04 00                  MOV         BX,0x0004 
196B    EB A4                     JMP         L$300 
196D                          L$309:
196D    BB 4D 02                  MOV         BX,offset L$421 
1970    B9 00 00                  MOV         CX,Parser_DATA2 
1973    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1976    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1979    9A 00 00 00 00            CALL        stricmp_ 
197E    85 C0                     TEST        AX,AX 
1980    75 34                     JNE         L$310 
1982    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
1986    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1989    C6 44 04 06               MOV         byte ptr 0x4[SI],0x06 
198D    50                        PUSH        AX 
198E    50                        PUSH        AX 
198F    31 C9                     XOR         CX,CX 
1991    BB 08 00                  MOV         BX,0x0008 
1994    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1997    8C D2                     MOV         DX,SS 
1999    9A 00 00 00 00            CALL        StyleNode::Data far * far StyleNode::ConstructFontStyle( Allocator far &, FontStyle::Type, int ) 
199E    89 C3                     MOV         BX,AX 
19A0    89 D1                     MOV         CX,DX 
19A2    89 F0                     MOV         AX,SI 
19A4    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
19A7    0E                        PUSH        CS 
19A8    E8 00 00                  CALL        void far HTMLParser::PushContext( Node far *, HTMLTagHandler const far * ) 
19AB    89 F0                     MOV         AX,SI 
19AD    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
19B0    0E                        PUSH        CS 
19B1    E8 00 00                  CALL        void far HTMLParser::PushPreFormatted() 
19B4    EB AF                     JMP         L$307 
19B6                          L$310:
19B6    BB 58 02                  MOV         BX,offset L$422 
19B9    B9 00 00                  MOV         CX,Parser_DATA2 
19BC    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
19BF    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
19C2    9A 00 00 00 00            CALL        stricmp_ 
19C7    85 C0                     TEST        AX,AX 
19C9    74 2D                     JE          L$311 
19CB    BB 62 02                  MOV         BX,offset L$423 
19CE    B9 00 00                  MOV         CX,Parser_DATA2 
19D1    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
19D4    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
19D7    9A 00 00 00 00            CALL        stricmp_ 
19DC    85 C0                     TEST        AX,AX 
19DE    74 18                     JE          L$311 
19E0    BB 6C 02                  MOV         BX,offset L$424 
19E3    B9 00 00                  MOV         CX,Parser_DATA2 
19E6    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
19E9    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
19EC    9A 00 00 00 00            CALL        stricmp_ 
19F1    85 C0                     TEST        AX,AX 
19F3    74 03                     JE          L$311 
19F5    E9 7D 00                  JMP         L$314 
19F8                          L$311:
19F8    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
19FC    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
19FF    8C D2                     MOV         DX,SS 
1A01    9A 00 00 00 00            CALL        ImageNode::Data far * far ImageNode::Construct( Allocator far & ) 
1A06    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1A09    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1A0C    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1A0F    8B 04                     MOV         AX,word ptr [SI] 
1A11    8B 4C 02                  MOV         CX,word ptr 0x2[SI] 
1A14    05 42 00                  ADD         AX,0x0042 
1A17    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1A1A    36 8B 3E 00 00            MOV         DI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator 
1A1F    36 A1 02 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x2 
1A23    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1A26    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1A29    89 CA                     MOV         DX,CX 
1A2B    9A 00 00 00 00            CALL        strlen_ 
1A30    89 C3                     MOV         BX,AX 
1A32    43                        INC         BX 
1A33    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1A36    8C D2                     MOV         DX,SS 
1A38    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
1A3B    FF 1D                     CALL        dword ptr [DI] 
1A3D    89 C7                     MOV         DI,AX 
1A3F    89 56 F0                  MOV         word ptr -0x10[BP],DX 
1A42    85 D2                     TEST        DX,DX 
1A44    75 04                     JNE         L$312 
1A46    85 C0                     TEST        AX,AX 
1A48    74 08                     JE          L$313 
1A4A                          L$312:
1A4A    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1A4D    9A 00 00 00 00            CALL        strcpy_ 
1A52                          L$313:
1A52    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
1A55    89 7F 2A                  MOV         word ptr 0x2a[BX],DI 
1A58    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1A5B    89 47 2C                  MOV         word ptr 0x2c[BX],AX 
1A5E    8C D9                     MOV         CX,DS 
1A60    89 F0                     MOV         AX,SI 
1A62    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1A65    0E                        PUSH        CS 
1A66    E8 00 00                  CALL        void far HTMLParser::EmitNode( Node far * ) 
1A69    89 F0                     MOV         AX,SI 
1A6B    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1A6E    0E                        PUSH        CS 
1A6F    E8 00 00                  CALL        void far HTMLParser::Finish() 
1A72    E9 6B FE                  JMP         L$299 
1A75                          L$314:
1A75    BB 77 02                  MOV         BX,offset L$425 
1A78    B9 00 00                  MOV         CX,Parser_DATA2 
1A7B    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1A7E    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1A81    9A 00 00 00 00            CALL        stricmp_ 
1A86    85 C0                     TEST        AX,AX 
1A88    74 03                     JE          L$316 
1A8A                          L$315:
1A8A    E9 53 FE                  JMP         L$299 
1A8D                          L$316:
1A8D    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
1A91    EB F7                     JMP         L$315 
1A93                          L$317:
1A93    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1A96    84 C0                     TEST        AL,AL 
1A98    75 03                     JNE         L$319 
1A9A                          L$318:
1A9A    E9 AF E8                  JMP         L$27 
1A9D                          L$319:
1A9D    B0 01                     MOV         AL,0x01 
1A9F    EB F9                     JMP         L$318 

Routine Size: 498 bytes,    Routine Base: Parser_TEXT + 18AF

No disassembly errors

List of external references

SYMBOL
-------
App far * far App::app	0967 099C 
AppConfig far App::config
			0B8F 0BDC 0C24 
atoi_			0D2C 
bool far AttributeParser::IsWhiteSpace( char )
			1521 15C4 1622 165B 1703 
bool far AttributeParser::Parse()
			089B 18E7 
bool far IsCP1251Charset( char const far * )
			194A 
bool far IsCP866Charset( char const far * )
			195F 
bool far IsLatin1Charset( char const far * )
			1923 
bool far IsLatin2Charset( char const far * )
			1935 
bool far IsUTF8Charset( char const far * )
			1909 
BreakNode::Data far * far BreakNode::Construct( Allocator far &, int, bool, bool )
			1270 1446 
char const far * far ampersandEscapeSequences[]
			0DB4 0DBC 0E12 0E1A 0E9B 0EA3 
char const far * far char const far * far GetCyrillicTransliteration( int )::.0::lower[]
			0B04 0B09 
char const far * far char const far * far GetCyrillicTransliteration( int )::.0::upper[]
			0AE8 0AED 
char const far * far GetCP1251String( char unsigned )
			109A 
char const far * far GetCP866String( char unsigned )
			10C9 
char const far * far GetCyrillicTransliteration( int )
			0BBC 0BE9 0C2F 
char const far * far GetSingleByteString( char unsigned )
			0B98 0C05 0C3F 
char const far * far HTMLParser::GetUnicodeString( int )
			0D60 0FF4 
char far AttributeParser::attributeStringBuffer[]
			14CD 14D9 14E1 
char far char const far * far GetSingleByteString( char unsigned )::.0::buffer[]
			0B7B 0B80 0B84 
DataPack far Assets	1420 
ElementStyle const far & far Node::GetStyle()
			08C8 
far AttributeParser::AttributeParser( char const far *, bool )
			0892 18CC 
Font far * far DataPack::GetFont( int, FontStyle::Type )
			1425 
HTMLParseContext far * far HTMLParser::FindContextInStack( Node::Type )
			0659 066B 
HTMLTagHandler const far * far DetermineTag( char const far * )
			07D3 
ImageNode::Data far * far ImageNode::Construct( Allocator far & )
			059D 1A02 
int far CP866ToUnicode( char unsigned )
			0BD5 
int far UnicodeToCP1251( int )
			0BEF 0C17 
LinearAllocator far MemoryManager::pageAllocator
			001C 0457 0598 068E 0693 06A3 06EC 06F1 0701 0FC0 113E 1267 1441 1995 19FD 1A1D 1A21 1A34 
memcpy_			0D74 0EBC 
NamedColour far namedColours[]
			186C 1871 1884 
NodeHandler far * far Node::nodeHandlers[]
			018C 055D 
sscanf_			179D 17CF 
Stack<HTMLParseContext far >::Entry far * far Allocator::Alloc<Stack<HTMLParseContext far >::Entry far >()
			01E5 
strcpy_			0641 06BE 071C 0D52 0D86 0ECE 1A4E 
stricmp_		080A 08AE 08E5 0904 0921 0959 0985 09E9 09FC 0A1E 0A3A 0A56 0A69 0A86 0A9C 0AAF 1879 18FA 197A 19C3 19D8 19ED 1A82 
strlen_			069B 06F9 0D67 0EA9 0F0E 13A4 1630 1773 18D8 1A2C 
strncpy_		14D2 
strnicmp_		1343 
strtol_			0D20 
StyleNode::Data far * far StyleNode::ConstructFontStyle( Allocator far &, FontStyle::Type, int )
			199A 
TextElement::Data far * far TextElement::Construct( Allocator far &, char const far * )
			045C 
TextEncodingPage far ISO_8859_1_Encoding
			102E 1033 
TextEncodingPage far ISO_8859_2_Encoding
			1068 106D 
TextEncodingPage far UTF8_Latin1Supplement
			0C50 
TextEncodingPage far UTF8_LatinExtendedA
			0C67 
tolower_		0E54 0E64 
VideoDriver far * far Platform::video
			17F3 1889 
void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType )
			1165 
void far HTMLParser::AppendTextBuffer( char )
			1210 12B3 12EE 1368 1475 
void far HTMLParser::EmitNode( Node far * )
			046A 05C4 1283 1A67 
void far HTMLParser::EmitText( char const far * )
			077A 
void far HTMLParser::Finish()
			1185 1A70 
void far HTMLParser::FlushTextBuffer()
			0378 0435 061C 125D 12BE 12DD 1418 
void far HTMLParser::Parse( char far *, int unsigned )
			0F19 
void far HTMLParser::ParseChar( char )
			1008 1045 107F 10AE 10DD 1138 
void far HTMLParser::PushContext( Node far *, HTMLTagHandler const far * )
			00E4 19A9 
void far HTMLParser::PushPreFormatted()
			19B2 
void far HTMLParser::ReplaceAmpersandEscapeSequences( char far *, bool )
			1396 
void far HTMLParser::SetTextEncoding( TextEncoding::Type )
			008E 1918 
void far HTMLParser::UnwindContextStack()
			117C 
void far Layout::MarkParsingComplete()
			03A8 
void far Layout::OnNodeEmitted( Node far * )
			0588 
void far LoadTask::Stop()
			03CC 
void far MemoryDebugLog( char const far *, ... )
			036D 0383 0399 03B5 03D9 
void far Node::AddChild( Node far * )
			016F 0543 
void far Node::SetStyle( ElementStyle const far & )
			0948 
void far Page::SetTitle( char const far * )
			0742 
void far Platform::FatalError( char const far *, ... )
			0345 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000CA4 bytes
0000                          char const far * far char const far * far GetCyrillicTransliteration( int )::.0::upper[]:
0000    5D 01 00 00                                     DD	L$345
0004    5F 01 00 00                                     DD	L$346
0008    61 01 00 00                                     DD	L$347
000C    63 01 00 00                                     DD	L$348
0010    65 01 00 00                                     DD	L$349
0014    67 01 00 00                                     DD	L$350
0018    69 01 00 00                                     DD	L$351
001C    6C 01 00 00                                     DD	L$352
0020    6E 01 00 00                                     DD	L$353
0024    70 01 00 00                                     DD	L$354
0028    72 01 00 00                                     DD	L$355
002C    74 01 00 00                                     DD	L$356
0030    76 01 00 00                                     DD	L$357
0034    78 01 00 00                                     DD	L$358
0038    7A 01 00 00                                     DD	L$359
003C    7C 01 00 00                                     DD	L$360
0040    7E 01 00 00                                     DD	L$361
0044    80 01 00 00                                     DD	L$362
0048    82 01 00 00                                     DD	L$363
004C    84 01 00 00                                     DD	L$364
0050    86 01 00 00                                     DD	L$365
0054    88 01 00 00                                     DD	L$366
0058    8B 01 00 00                                     DD	L$367
005C    8E 01 00 00                                     DD	L$368
0060    91 01 00 00                                     DD	L$369
0064    94 01 00 00                                     DD	L$370
0068    98 01 00 00                                     DD	L$371
006C    99 01 00 00                                     DD	L$372
0070    9B 01 00 00                                     DD	L$373
0074    9C 01 00 00                                     DD	L$374
0078    9E 01 00 00                                     DD	L$375
007C    A1 01 00 00                                     DD	L$376
0080                          char const far * far char const far * far GetCyrillicTransliteration( int )::.0::lower[]:
0080    A4 01 00 00                                     DD	L$377
0084    A6 01 00 00                                     DD	L$378
0088    A8 01 00 00                                     DD	L$379
008C    AA 01 00 00                                     DD	L$380
0090    AC 01 00 00                                     DD	L$381
0094    AE 01 00 00                                     DD	L$382
0098    B0 01 00 00                                     DD	L$383
009C    B3 01 00 00                                     DD	L$384
00A0    B5 01 00 00                                     DD	L$385
00A4    B7 01 00 00                                     DD	L$386
00A8    B9 01 00 00                                     DD	L$387
00AC    BB 01 00 00                                     DD	L$388
00B0    BD 01 00 00                                     DD	L$389
00B4    BF 01 00 00                                     DD	L$390
00B8    C1 01 00 00                                     DD	L$391
00BC    C3 01 00 00                                     DD	L$392
00C0    C5 01 00 00                                     DD	L$393
00C4    C7 01 00 00                                     DD	L$394
00C8    C9 01 00 00                                     DD	L$395
00CC    CB 01 00 00                                     DD	L$396
00D0    CD 01 00 00                                     DD	L$397
00D4    CF 01 00 00                                     DD	L$398
00D8    D2 01 00 00                                     DD	L$399
00DC    D5 01 00 00                                     DD	L$400
00E0    D8 01 00 00                                     DD	L$401
00E4    DB 01 00 00                                     DD	L$402
00E8    DF 01 00 00                                     DD	L$403
00EC    E0 01 00 00                                     DD	L$404
00F0    E2 01 00 00                                     DD	L$405
00F4    E3 01 00 00                                     DD	L$406
00F8    E5 01 00 00                                     DD	L$407
00FC    E8 01 00 00                                     DD	L$408
0100                          TextEncodingPage far UTF8_Latin1Supplement:
0100    81 02 00 00                                     DD	L$426
0104    82 02 00 00                                     DD	L$427
0108    83 02 00 00                                     DD	L$428
010C    84 02 00 00                                     DD	L$429
0110    85 02 00 00                                     DD	L$430
0114    86 02 00 00                                     DD	L$431
0118    88 02 00 00                                     DD	L$432
011C    89 02 00 00                                     DD	L$433
0120    8A 02 00 00                                     DD	L$434
0124    8B 02 00 00                                     DD	L$435
0128    8C 02 00 00                                     DD	L$436
012C    8D 02 00 00                                     DD	L$437
0130    8E 02 00 00                                     DD	L$438
0134    8F 02 00 00                                     DD	L$439
0138    90 02 00 00                                     DD	L$440
013C    91 02 00 00                                     DD	L$441
0140    92 02 00 00                                     DD	L$442
0144    93 02 00 00                                     DD	L$443
0148    94 02 00 00                                     DD	L$444
014C    95 02 00 00                                     DD	L$445
0150    96 02 00 00                                     DD	L$446
0154    97 02 00 00                                     DD	L$447
0158    98 02 00 00                                     DD	L$448
015C    99 02 00 00                                     DD	L$449
0160    9A 02 00 00                                     DD	L$450
0164    9B 02 00 00                                     DD	L$451
0168    9C 02 00 00                                     DD	L$452
016C    9D 02 00 00                                     DD	L$453
0170    9E 02 00 00                                     DD	L$454
0174    9F 02 00 00                                     DD	L$455
0178    A0 02 00 00                                     DD	L$456
017C    A1 02 00 00                                     DD	L$457
0180    A2 02 00 00                                     DD	L$458
0184    A4 02 00 00                                     DD	L$459
0188    A6 02 00 00                                     DD	L$460
018C    A8 02 00 00                                     DD	L$461
0190    AA 02 00 00                                     DD	L$462
0194    AC 02 00 00                                     DD	L$463
0198    AE 02 00 00                                     DD	L$464
019C    B0 02 00 00                                     DD	L$465
01A0    B2 02 00 00                                     DD	L$466
01A4    B4 02 00 00                                     DD	L$467
01A8    B6 02 00 00                                     DD	L$468
01AC    B8 02 00 00                                     DD	L$469
01B0    BA 02 00 00                                     DD	L$470
01B4    BC 02 00 00                                     DD	L$471
01B8    BE 02 00 00                                     DD	L$472
01BC    C0 02 00 00                                     DD	L$473
01C0    C2 02 00 00                                     DD	L$474
01C4    C4 02 00 00                                     DD	L$475
01C8    C6 02 00 00                                     DD	L$476
01CC    C8 02 00 00                                     DD	L$477
01D0    CA 02 00 00                                     DD	L$478
01D4    CC 02 00 00                                     DD	L$479
01D8    CE 02 00 00                                     DD	L$480
01DC    D0 02 00 00                                     DD	L$481
01E0    D2 02 00 00                                     DD	L$482
01E4    D4 02 00 00                                     DD	L$483
01E8    D6 02 00 00                                     DD	L$484
01EC    D8 02 00 00                                     DD	L$485
01F0    DA 02 00 00                                     DD	L$486
01F4    DC 02 00 00                                     DD	L$487
01F8    DE 02 00 00                                     DD	L$488
01FC    E0 02 00 00                                     DD	L$489
0200    E2 02 00 00                                     DD	L$490
0204    E4 02 00 00                                     DD	L$491
0208    E6 02 00 00                                     DD	L$492
020C    E8 02 00 00                                     DD	L$493
0210    EA 02 00 00                                     DD	L$494
0214    EC 02 00 00                                     DD	L$495
0218    EE 02 00 00                                     DD	L$496
021C    F0 02 00 00                                     DD	L$497
0220    F2 02 00 00                                     DD	L$498
0224    F4 02 00 00                                     DD	L$499
0228    F6 02 00 00                                     DD	L$500
022C    F8 02 00 00                                     DD	L$501
0230    FA 02 00 00                                     DD	L$502
0234    FC 02 00 00                                     DD	L$503
0238    FE 02 00 00                                     DD	L$504
023C    00 03 00 00                                     DD	L$505
0240    02 03 00 00                                     DD	L$506
0244    04 03 00 00                                     DD	L$507
0248    06 03 00 00                                     DD	L$508
024C    08 03 00 00                                     DD	L$509
0250    0A 03 00 00                                     DD	L$510
0254    0C 03 00 00                                     DD	L$511
0258    0E 03 00 00                                     DD	L$512
025C    10 03 00 00                                     DD	L$513
0260    12 03 00 00                                     DD	L$514
0264    14 03 00 00                                     DD	L$515
0268    16 03 00 00                                     DD	L$516
026C    18 03 00 00                                     DD	L$517
0270    1A 03 00 00                                     DD	L$518
0274    1C 03 00 00                                     DD	L$519
0278    1E 03 00 00                                     DD	L$520
027C    20 03 00 00                                     DD	L$521
0280    22 03 00 00                                     DD	L$522
0284    24 03 00 00                                     DD	L$523
0288    26 03 00 00                                     DD	L$524
028C    28 03 00 00                                     DD	L$525
0290    2A 03 00 00                                     DD	L$526
0294    2C 03 00 00                                     DD	L$527
0298    2E 03 00 00                                     DD	L$528
029C    30 03 00 00                                     DD	L$529
02A0    32 03 00 00                                     DD	L$530
02A4    34 03 00 00                                     DD	L$531
02A8    36 03 00 00                                     DD	L$532
02AC    38 03 00 00                                     DD	L$533
02B0    3A 03 00 00                                     DD	L$534
02B4    3C 03 00 00                                     DD	L$535
02B8    3E 03 00 00                                     DD	L$536
02BC    40 03 00 00                                     DD	L$537
02C0    42 03 00 00                                     DD	L$538
02C4    44 03 00 00                                     DD	L$539
02C8    46 03 00 00                                     DD	L$540
02CC    48 03 00 00                                     DD	L$541
02D0    4A 03 00 00                                     DD	L$542
02D4    4C 03 00 00                                     DD	L$543
02D8    4E 03 00 00                                     DD	L$544
02DC    50 03 00 00                                     DD	L$545
02E0    52 03 00 00                                     DD	L$546
02E4    54 03 00 00                                     DD	L$547
02E8    56 03 00 00                                     DD	L$548
02EC    58 03 00 00                                     DD	L$549
02F0    5A 03 00 00                                     DD	L$550
02F4    5C 03 00 00                                     DD	L$551
02F8    5E 03 00 00                                     DD	L$552
02FC    60 03 00 00                                     DD	L$553
0300                          TextEncodingPage far UTF8_LatinExtendedA:
0300    62 03 00 00                                     DD	L$554
0304    64 03 00 00                                     DD	L$555
0308    66 03 00 00                                     DD	L$556
030C    68 03 00 00                                     DD	L$557
0310    6A 03 00 00                                     DD	L$558
0314    6C 03 00 00                                     DD	L$559
0318    6E 03 00 00                                     DD	L$560
031C    70 03 00 00                                     DD	L$561
0320    72 03 00 00                                     DD	L$562
0324    74 03 00 00                                     DD	L$563
0328    76 03 00 00                                     DD	L$564
032C    78 03 00 00                                     DD	L$565
0330    7A 03 00 00                                     DD	L$566
0334    7C 03 00 00                                     DD	L$567
0338    7E 03 00 00                                     DD	L$568
033C    80 03 00 00                                     DD	L$569
0340    82 03 00 00                                     DD	L$570
0344    84 03 00 00                                     DD	L$571
0348    86 03 00 00                                     DD	L$572
034C    88 03 00 00                                     DD	L$573
0350    8A 03 00 00                                     DD	L$574
0354    8C 03 00 00                                     DD	L$575
0358    8E 03 00 00                                     DD	L$576
035C    90 03 00 00                                     DD	L$577
0360    92 03 00 00                                     DD	L$578
0364    94 03 00 00                                     DD	L$579
0368    96 03 00 00                                     DD	L$580
036C    98 03 00 00                                     DD	L$581
0370    9A 03 00 00                                     DD	L$582
0374    9C 03 00 00                                     DD	L$583
0378    9E 03 00 00                                     DD	L$584
037C    A0 03 00 00                                     DD	L$585
0380    A2 03 00 00                                     DD	L$586
0384    A4 03 00 00                                     DD	L$587
0388    A6 03 00 00                                     DD	L$588
038C    A8 03 00 00                                     DD	L$589
0390    AA 03 00 00                                     DD	L$590
0394    AC 03 00 00                                     DD	L$591
0398    AE 03 00 00                                     DD	L$592
039C    B0 03 00 00                                     DD	L$593
03A0    B2 03 00 00                                     DD	L$594
03A4    B4 03 00 00                                     DD	L$595
03A8    B6 03 00 00                                     DD	L$596
03AC    B8 03 00 00                                     DD	L$597
03B0    BA 03 00 00                                     DD	L$598
03B4    BC 03 00 00                                     DD	L$599
03B8    BE 03 00 00                                     DD	L$600
03BC    C0 03 00 00                                     DD	L$601
03C0    C2 03 00 00                                     DD	L$602
03C4    C4 03 00 00                                     DD	L$603
03C8    C6 03 00 00                                     DD	L$604
03CC    C9 03 00 00                                     DD	L$605
03D0    CC 03 00 00                                     DD	L$606
03D4    CE 03 00 00                                     DD	L$607
03D8    D0 03 00 00                                     DD	L$608
03DC    D2 03 00 00                                     DD	L$609
03E0    D4 03 00 00                                     DD	L$610
03E4    D6 03 00 00                                     DD	L$611
03E8    D8 03 00 00                                     DD	L$612
03EC    DA 03 00 00                                     DD	L$613
03F0    DC 03 00 00                                     DD	L$614
03F4    DE 03 00 00                                     DD	L$615
03F8    E0 03 00 00                                     DD	L$616
03FC    E2 03 00 00                                     DD	L$617
0400    E4 03 00 00                                     DD	L$618
0404    E6 03 00 00                                     DD	L$619
0408    E8 03 00 00                                     DD	L$620
040C    EA 03 00 00                                     DD	L$621
0410    EC 03 00 00                                     DD	L$622
0414    EE 03 00 00                                     DD	L$623
0418    F0 03 00 00                                     DD	L$624
041C    F2 03 00 00                                     DD	L$625
0420    F4 03 00 00                                     DD	L$626
0424    F6 03 00 00                                     DD	L$627
0428    F9 03 00 00                                     DD	L$628
042C    FB 03 00 00                                     DD	L$629
0430    FD 03 00 00                                     DD	L$630
0434    FF 03 00 00                                     DD	L$631
0438    01 04 00 00                                     DD	L$632
043C    03 04 00 00                                     DD	L$633
0440    05 04 00 00                                     DD	L$634
0444    07 04 00 00                                     DD	L$635
0448    09 04 00 00                                     DD	L$636
044C    0C 04 00 00                                     DD	L$637
0450    0F 04 00 00                                     DD	L$638
0454    11 04 00 00                                     DD	L$639
0458    13 04 00 00                                     DD	L$640
045C    15 04 00 00                                     DD	L$641
0460    17 04 00 00                                     DD	L$642
0464    19 04 00 00                                     DD	L$643
0468    1B 04 00 00                                     DD	L$644
046C    1D 04 00 00                                     DD	L$645
0470    1F 04 00 00                                     DD	L$646
0474    21 04 00 00                                     DD	L$647
0478    23 04 00 00                                     DD	L$648
047C    25 04 00 00                                     DD	L$649
0480    27 04 00 00                                     DD	L$650
0484    29 04 00 00                                     DD	L$651
0488    2B 04 00 00                                     DD	L$652
048C    2D 04 00 00                                     DD	L$653
0490    2F 04 00 00                                     DD	L$654
0494    31 04 00 00                                     DD	L$655
0498    33 04 00 00                                     DD	L$656
049C    35 04 00 00                                     DD	L$657
04A0    37 04 00 00                                     DD	L$658
04A4    39 04 00 00                                     DD	L$659
04A8    3B 04 00 00                                     DD	L$660
04AC    3D 04 00 00                                     DD	L$661
04B0    3F 04 00 00                                     DD	L$662
04B4    41 04 00 00                                     DD	L$663
04B8    43 04 00 00                                     DD	L$664
04BC    45 04 00 00                                     DD	L$665
04C0    47 04 00 00                                     DD	L$666
04C4    49 04 00 00                                     DD	L$667
04C8    4B 04 00 00                                     DD	L$668
04CC    4D 04 00 00                                     DD	L$669
04D0    4F 04 00 00                                     DD	L$670
04D4    51 04 00 00                                     DD	L$671
04D8    53 04 00 00                                     DD	L$672
04DC    55 04 00 00                                     DD	L$673
04E0    57 04 00 00                                     DD	L$674
04E4    59 04 00 00                                     DD	L$675
04E8    5B 04 00 00                                     DD	L$676
04EC    5D 04 00 00                                     DD	L$677
04F0    5F 04 00 00                                     DD	L$678
04F4    61 04 00 00                                     DD	L$679
04F8    63 04 00 00                                     DD	L$680
04FC    65 04 00 00                                     DD	L$681
0500                          TextEncodingPage far ISO_8859_2_Encoding:
0500    67 04 00 00                                     DD	L$682
0504    69 04 00 00                                     DD	L$683
0508    6A 04 00 00                                     DD	L$684
050C    6C 04 00 00                                     DD	L$685
0510    6D 04 00 00                                     DD	L$686
0514    70 04 00 00                                     DD	L$687
0518    74 04 00 00                                     DD	L$688
051C    76 04 00 00                                     DD	L$689
0520    78 04 00 00                                     DD	L$690
0524    79 04 00 00                                     DD	L$691
0528    7B 04 00 00                                     DD	L$692
052C    7D 04 00 00                                     DD	L$693
0530    7F 04 00 00                                     DD	L$694
0534    81 04 00 00                                     DD	L$695
0538    83 04 00 00                                     DD	L$696
053C    85 04 00 00                                     DD	L$697
0540    87 04 00 00                                     DD	L$698
0544    88 04 00 00                                     DD	L$699
0548    8A 04 00 00                                     DD	L$700
054C    8C 04 00 00                                     DD	L$701
0550    8E 04 00 00                                     DD	L$702
0554    90 04 00 00                                     DD	L$703
0558    92 04 00 00                                     DD	L$704
055C    94 04 00 00                                     DD	L$705
0560    96 04 00 00                                     DD	L$706
0564    97 04 00 00                                     DD	L$707
0568    9A 04 00 00                                     DD	L$708
056C    9C 04 00 00                                     DD	L$709
0570    9E 04 00 00                                     DD	L$710
0574    A0 04 00 00                                     DD	L$711
0578    A2 04 00 00                                     DD	L$712
057C    A4 04 00 00                                     DD	L$713
0580    A6 04 00 00                                     DD	L$714
0584    A8 04 00 00                                     DD	L$715
0588    AA 04 00 00                                     DD	L$716
058C    AC 04 00 00                                     DD	L$717
0590    AE 04 00 00                                     DD	L$718
0594    B0 04 00 00                                     DD	L$719
0598    B2 04 00 00                                     DD	L$720
059C    B4 04 00 00                                     DD	L$721
05A0    B6 04 00 00                                     DD	L$722
05A4    B8 04 00 00                                     DD	L$723
05A8    BA 04 00 00                                     DD	L$724
05AC    BC 04 00 00                                     DD	L$725
05B0    BE 04 00 00                                     DD	L$726
05B4    C0 04 00 00                                     DD	L$727
05B8    C2 04 00 00                                     DD	L$728
05BC    C4 04 00 00                                     DD	L$729
05C0    C6 04 00 00                                     DD	L$730
05C4    C8 04 00 00                                     DD	L$731
05C8    CA 04 00 00                                     DD	L$732
05CC    CC 04 00 00                                     DD	L$733
05D0    CE 04 00 00                                     DD	L$734
05D4    D0 04 00 00                                     DD	L$735
05D8    D2 04 00 00                                     DD	L$736
05DC    D4 04 00 00                                     DD	L$737
05E0    D6 04 00 00                                     DD	L$738
05E4    D8 04 00 00                                     DD	L$739
05E8    DA 04 00 00                                     DD	L$740
05EC    DC 04 00 00                                     DD	L$741
05F0    DE 04 00 00                                     DD	L$742
05F4    E0 04 00 00                                     DD	L$743
05F8    E2 04 00 00                                     DD	L$744
05FC    E4 04 00 00                                     DD	L$745
0600    E6 04 00 00                                     DD	L$746
0604    E8 04 00 00                                     DD	L$747
0608    EA 04 00 00                                     DD	L$748
060C    EC 04 00 00                                     DD	L$749
0610    EE 04 00 00                                     DD	L$750
0614    F0 04 00 00                                     DD	L$751
0618    F2 04 00 00                                     DD	L$752
061C    F4 04 00 00                                     DD	L$753
0620    F6 04 00 00                                     DD	L$754
0624    F8 04 00 00                                     DD	L$755
0628    FA 04 00 00                                     DD	L$756
062C    FC 04 00 00                                     DD	L$757
0630    FE 04 00 00                                     DD	L$758
0634    00 05 00 00                                     DD	L$759
0638    02 05 00 00                                     DD	L$760
063C    04 05 00 00                                     DD	L$761
0640    06 05 00 00                                     DD	L$762
0644    08 05 00 00                                     DD	L$763
0648    0A 05 00 00                                     DD	L$764
064C    0C 05 00 00                                     DD	L$765
0650    0E 05 00 00                                     DD	L$766
0654    10 05 00 00                                     DD	L$767
0658    12 05 00 00                                     DD	L$768
065C    14 05 00 00                                     DD	L$769
0660    16 05 00 00                                     DD	L$770
0664    18 05 00 00                                     DD	L$771
0668    1A 05 00 00                                     DD	L$772
066C    1C 05 00 00                                     DD	L$773
0670    1E 05 00 00                                     DD	L$774
0674    20 05 00 00                                     DD	L$775
0678    22 05 00 00                                     DD	L$776
067C    24 05 00 00                                     DD	L$777
0680    26 05 00 00                                     DD	L$778
0684    28 05 00 00                                     DD	L$779
0688    2A 05 00 00                                     DD	L$780
068C    2C 05 00 00                                     DD	L$781
0690    2E 05 00 00                                     DD	L$782
0694    30 05 00 00                                     DD	L$783
0698    32 05 00 00                                     DD	L$784
069C    34 05 00 00                                     DD	L$785
06A0    36 05 00 00                                     DD	L$786
06A4    38 05 00 00                                     DD	L$787
06A8    3A 05 00 00                                     DD	L$788
06AC    3C 05 00 00                                     DD	L$789
06B0    3E 05 00 00                                     DD	L$790
06B4    40 05 00 00                                     DD	L$791
06B8    42 05 00 00                                     DD	L$792
06BC    44 05 00 00                                     DD	L$793
06C0    46 05 00 00                                     DD	L$794
06C4    48 05 00 00                                     DD	L$795
06C8    4A 05 00 00                                     DD	L$796
06CC    4C 05 00 00                                     DD	L$797
06D0    4E 05 00 00                                     DD	L$798
06D4    50 05 00 00                                     DD	L$799
06D8    52 05 00 00                                     DD	L$800
06DC    54 05 00 00                                     DD	L$801
06E0    56 05 00 00                                     DD	L$802
06E4    58 05 00 00                                     DD	L$803
06E8    5A 05 00 00                                     DD	L$804
06EC    5C 05 00 00                                     DD	L$805
06F0    5E 05 00 00                                     DD	L$806
06F4    60 05 00 00                                     DD	L$807
06F8    62 05 00 00                                     DD	L$808
06FC    64 05 00 00                                     DD	L$809
0700                          TextEncodingPage far ISO_8859_1_Encoding:
0700    66 05 00 00                                     DD	L$810
0704    68 05 00 00                                     DD	L$811
0708    69 05 00 00                                     DD	L$812
070C    6B 05 00 00                                     DD	L$813
0710    6D 05 00 00                                     DD	L$814
0714    70 05 00 00                                     DD	L$815
0718    74 05 00 00                                     DD	L$816
071C    76 05 00 00                                     DD	L$817
0720    78 05 00 00                                     DD	L$818
0724    7A 05 00 00                                     DD	L$819
0728    7C 05 00 00                                     DD	L$820
072C    7E 05 00 00                                     DD	L$821
0730    80 05 00 00                                     DD	L$822
0734    83 05 00 00                                     DD	L$823
0738    84 05 00 00                                     DD	L$824
073C    86 05 00 00                                     DD	L$825
0740    87 05 00 00                                     DD	L$826
0744    88 05 00 00                                     DD	L$827
0748    8A 05 00 00                                     DD	L$828
074C    8C 05 00 00                                     DD	L$829
0750    8E 05 00 00                                     DD	L$830
0754    90 05 00 00                                     DD	L$831
0758    92 05 00 00                                     DD	L$832
075C    94 05 00 00                                     DD	L$833
0760    96 05 00 00                                     DD	L$834
0764    98 05 00 00                                     DD	L$835
0768    9B 05 00 00                                     DD	L$836
076C    9D 05 00 00                                     DD	L$837
0770    9F 05 00 00                                     DD	L$838
0774    A2 05 00 00                                     DD	L$839
0778    A3 05 00 00                                     DD	L$840
077C    A5 05 00 00                                     DD	L$841
0780    A7 05 00 00                                     DD	L$842
0784    A9 05 00 00                                     DD	L$843
0788    AB 05 00 00                                     DD	L$844
078C    AD 05 00 00                                     DD	L$845
0790    AF 05 00 00                                     DD	L$846
0794    B1 05 00 00                                     DD	L$847
0798    B3 05 00 00                                     DD	L$848
079C    B5 05 00 00                                     DD	L$849
07A0    B7 05 00 00                                     DD	L$850
07A4    B9 05 00 00                                     DD	L$851
07A8    BB 05 00 00                                     DD	L$852
07AC    BD 05 00 00                                     DD	L$853
07B0    BF 05 00 00                                     DD	L$854
07B4    C1 05 00 00                                     DD	L$855
07B8    C3 05 00 00                                     DD	L$856
07BC    C5 05 00 00                                     DD	L$857
07C0    C7 05 00 00                                     DD	L$858
07C4    C9 05 00 00                                     DD	L$859
07C8    CB 05 00 00                                     DD	L$860
07CC    CD 05 00 00                                     DD	L$861
07D0    CF 05 00 00                                     DD	L$862
07D4    D1 05 00 00                                     DD	L$863
07D8    D3 05 00 00                                     DD	L$864
07DC    D5 05 00 00                                     DD	L$865
07E0    D7 05 00 00                                     DD	L$866
07E4    D9 05 00 00                                     DD	L$867
07E8    DB 05 00 00                                     DD	L$868
07EC    DD 05 00 00                                     DD	L$869
07F0    DF 05 00 00                                     DD	L$870
07F4    E1 05 00 00                                     DD	L$871
07F8    E3 05 00 00                                     DD	L$872
07FC    E5 05 00 00                                     DD	L$873
0800    E7 05 00 00                                     DD	L$874
0804    E9 05 00 00                                     DD	L$875
0808    EB 05 00 00                                     DD	L$876
080C    ED 05 00 00                                     DD	L$877
0810    EF 05 00 00                                     DD	L$878
0814    F1 05 00 00                                     DD	L$879
0818    F3 05 00 00                                     DD	L$880
081C    F5 05 00 00                                     DD	L$881
0820    F7 05 00 00                                     DD	L$882
0824    F9 05 00 00                                     DD	L$883
0828    FB 05 00 00                                     DD	L$884
082C    FD 05 00 00                                     DD	L$885
0830    FF 05 00 00                                     DD	L$886
0834    01 06 00 00                                     DD	L$887
0838    03 06 00 00                                     DD	L$888
083C    05 06 00 00                                     DD	L$889
0840    07 06 00 00                                     DD	L$890
0844    09 06 00 00                                     DD	L$891
0848    0B 06 00 00                                     DD	L$892
084C    0D 06 00 00                                     DD	L$893
0850    0F 06 00 00                                     DD	L$894
0854    11 06 00 00                                     DD	L$895
0858    13 06 00 00                                     DD	L$896
085C    15 06 00 00                                     DD	L$897
0860    17 06 00 00                                     DD	L$898
0864    19 06 00 00                                     DD	L$899
0868    1B 06 00 00                                     DD	L$900
086C    1D 06 00 00                                     DD	L$901
0870    1F 06 00 00                                     DD	L$902
0874    21 06 00 00                                     DD	L$903
0878    23 06 00 00                                     DD	L$904
087C    25 06 00 00                                     DD	L$905
0880    27 06 00 00                                     DD	L$906
0884    29 06 00 00                                     DD	L$907
0888    2B 06 00 00                                     DD	L$908
088C    2D 06 00 00                                     DD	L$909
0890    2F 06 00 00                                     DD	L$910
0894    31 06 00 00                                     DD	L$911
0898    33 06 00 00                                     DD	L$912
089C    35 06 00 00                                     DD	L$913
08A0    37 06 00 00                                     DD	L$914
08A4    39 06 00 00                                     DD	L$915
08A8    3B 06 00 00                                     DD	L$916
08AC    3D 06 00 00                                     DD	L$917
08B0    3F 06 00 00                                     DD	L$918
08B4    41 06 00 00                                     DD	L$919
08B8    43 06 00 00                                     DD	L$920
08BC    45 06 00 00                                     DD	L$921
08C0    47 06 00 00                                     DD	L$922
08C4    49 06 00 00                                     DD	L$923
08C8    4B 06 00 00                                     DD	L$924
08CC    4D 06 00 00                                     DD	L$925
08D0    4F 06 00 00                                     DD	L$926
08D4    51 06 00 00                                     DD	L$927
08D8    53 06 00 00                                     DD	L$928
08DC    55 06 00 00                                     DD	L$929
08E0    57 06 00 00                                     DD	L$930
08E4    59 06 00 00                                     DD	L$931
08E8    5B 06 00 00                                     DD	L$932
08EC    5D 06 00 00                                     DD	L$933
08F0    5F 06 00 00                                     DD	L$934
08F4    61 06 00 00                                     DD	L$935
08F8    63 06 00 00                                     DD	L$936
08FC    65 06 00 00                                     DD	L$937
0900                          char const far * far ampersandEscapeSequences[]:
0900    67 06 00 00                                     DD	L$938
0904    6C 06 00 00                                     DD	L$939
0908    6E 06 00 00                                     DD	L$940
090C    72 06 00 00                                     DD	L$941
0910    74 06 00 00                                     DD	L$942
0914    77 06 00 00                                     DD	L$943
0918    79 06 00 00                                     DD	L$944
091C    7C 06 00 00                                     DD	L$945
0920    7E 06 00 00                                     DD	L$946
0924    83 06 00 00                                     DD	L$947
0928    85 06 00 00                                     DD	L$948
092C    8B 06 00 00                                     DD	L$949
0930    8E 06 00 00                                     DD	L$950
0934    94 06 00 00                                     DD	L$951
0938    97 06 00 00                                     DD	L$952
093C    9C 06 00 00                                     DD	L$953
0940    9E 06 00 00                                     DD	L$954
0944    A4 06 00 00                                     DD	L$955
0948    A6 06 00 00                                     DD	L$956
094C    AB 06 00 00                                     DD	L$957
0950    AD 06 00 00                                     DD	L$958
0954    B3 06 00 00                                     DD	L$959
0958    B5 06 00 00                                     DD	L$960
095C    BC 06 00 00                                     DD	L$961
0960    BE 06 00 00                                     DD	L$962
0964    C2 06 00 00                                     DD	L$963
0968    C4 06 00 00                                     DD	L$964
096C    CB 06 00 00                                     DD	L$965
0970    CD 06 00 00                                     DD	L$966
0974    D2 06 00 00                                     DD	L$967
0978    D4 06 00 00                                     DD	L$968
097C    D8 06 00 00                                     DD	L$969
0980    DA 06 00 00                                     DD	L$970
0984    DF 06 00 00                                     DD	L$971
0988    E1 06 00 00                                     DD	L$972
098C    E6 06 00 00                                     DD	L$973
0990    E8 06 00 00                                     DD	L$974
0994    EE 06 00 00                                     DD	L$975
0998    F0 06 00 00                                     DD	L$976
099C    F4 06 00 00                                     DD	L$977
09A0    F6 06 00 00                                     DD	L$978
09A4    FA 06 00 00                                     DD	L$979
09A8    FC 06 00 00                                     DD	L$980
09AC    00 07 00 00                                     DD	L$981
09B0    02 07 00 00                                     DD	L$982
09B4    07 07 00 00                                     DD	L$983
09B8    09 07 00 00                                     DD	L$984
09BC    0D 07 00 00                                     DD	L$985
09C0    0F 07 00 00                                     DD	L$986
09C4    16 07 00 00                                     DD	L$987
09C8    18 07 00 00                                     DD	L$988
09CC    1D 07 00 00                                     DD	L$989
09D0    1F 07 00 00                                     DD	L$990
09D4    24 07 00 00                                     DD	L$991
09D8    26 07 00 00                                     DD	L$992
09DC    2C 07 00 00                                     DD	L$993
09E0    2E 07 00 00                                     DD	L$994
09E4    34 07 00 00                                     DD	L$995
09E8    36 07 00 00                                     DD	L$996
09EC    3B 07 00 00                                     DD	L$997
09F0    3D 07 00 00                                     DD	L$998
09F4    44 07 00 00                                     DD	L$999
09F8    46 07 00 00                                     DD	L$1000
09FC    4C 07 00 00                                     DD	L$1001
0A00    4E 07 00 00                                     DD	L$1002
0A04    53 07 00 00                                     DD	L$1003
0A08    55 07 00 00                                     DD	L$1004
0A0C    5A 07 00 00                                     DD	L$1005
0A10    5C 07 00 00                                     DD	L$1006
0A14    62 07 00 00                                     DD	L$1007
0A18    64 07 00 00                                     DD	L$1008
0A1C    6B 07 00 00                                     DD	L$1009
0A20    6D 07 00 00                                     DD	L$1010
0A24    74 07 00 00                                     DD	L$1011
0A28    76 07 00 00                                     DD	L$1012
0A2C    7D 07 00 00                                     DD	L$1013
0A30    7F 07 00 00                                     DD	L$1014
0A34    86 07 00 00                                     DD	L$1015
0A38    88 07 00 00                                     DD	L$1016
0A3C    8F 07 00 00                                     DD	L$1017
0A40    91 07 00 00                                     DD	L$1018
0A44    98 07 00 00                                     DD	L$1019
0A48    9A 07 00 00                                     DD	L$1020
0A4C    A0 07 00 00                                     DD	L$1021
0A50    A2 07 00 00                                     DD	L$1022
0A54    A9 07 00 00                                     DD	L$1023
0A58    AB 07 00 00                                     DD	L$1024
0A5C    B0 07 00 00                                     DD	L$1025
0A60    B2 07 00 00                                     DD	L$1026
0A64    B8 07 00 00                                     DD	L$1027
0A68    BA 07 00 00                                     DD	L$1028
0A6C    C0 07 00 00                                     DD	L$1029
0A70    C2 07 00 00                                     DD	L$1030
0A74    C9 07 00 00                                     DD	L$1031
0A78    CB 07 00 00                                     DD	L$1032
0A7C    D2 07 00 00                                     DD	L$1033
0A80    D4 07 00 00                                     DD	L$1034
0A84    DB 07 00 00                                     DD	L$1035
0A88    DD 07 00 00                                     DD	L$1036
0A8C    E3 07 00 00                                     DD	L$1037
0A90    E5 07 00 00                                     DD	L$1038
0A94    EA 07 00 00                                     DD	L$1039
0A98    EC 07 00 00                                     DD	L$1040
0A9C    F3 07 00 00                                     DD	L$1041
0AA0    F5 07 00 00                                     DD	L$1042
0AA4    FC 07 00 00                                     DD	L$1043
0AA8    FE 07 00 00                                     DD	L$1044
0AAC    04 08 00 00                                     DD	L$1045
0AB0    06 08 00 00                                     DD	L$1046
0AB4    0B 08 00 00                                     DD	L$1047
0AB8    0D 08 00 00                                     DD	L$1048
0ABC    11 08 00 00                                     DD	L$1049
0AC0    13 08 00 00                                     DD	L$1050
0AC4    1A 08 00 00                                     DD	L$1051
0AC8    1C 08 00 00                                     DD	L$1052
0ACC    23 08 00 00                                     DD	L$1053
0AD0    25 08 00 00                                     DD	L$1054
0AD4    2C 08 00 00                                     DD	L$1055
0AD8    2E 08 00 00                                     DD	L$1056
0ADC    34 08 00 00                                     DD	L$1057
0AE0    36 08 00 00                                     DD	L$1058
0AE4    3D 08 00 00                                     DD	L$1059
0AE8    3F 08 00 00                                     DD	L$1060
0AEC    44 08 00 00                                     DD	L$1061
0AF0    46 08 00 00                                     DD	L$1062
0AF4    4C 08 00 00                                     DD	L$1063
0AF8    4E 08 00 00                                     DD	L$1064
0AFC    55 08 00 00                                     DD	L$1065
0B00    57 08 00 00                                     DD	L$1066
0B04    5E 08 00 00                                     DD	L$1067
0B08    60 08 00 00                                     DD	L$1068
0B0C    67 08 00 00                                     DD	L$1069
0B10    69 08 00 00                                     DD	L$1070
0B14    6F 08 00 00                                     DD	L$1071
0B18    71 08 00 00                                     DD	L$1072
0B1C    76 08 00 00                                     DD	L$1073
0B20    78 08 00 00                                     DD	L$1074
0B24    7F 08 00 00                                     DD	L$1075
0B28    81 08 00 00                                     DD	L$1076
0B2C    87 08 00 00                                     DD	L$1077
0B30    89 08 00 00                                     DD	L$1078
0B34    8F 08 00 00                                     DD	L$1079
0B38    91 08 00 00                                     DD	L$1080
0B3C    98 08 00 00                                     DD	L$1081
0B40    9A 08 00 00                                     DD	L$1082
0B44    A1 08 00 00                                     DD	L$1083
0B48    A3 08 00 00                                     DD	L$1084
0B4C    A9 08 00 00                                     DD	L$1085
0B50    AB 08 00 00                                     DD	L$1086
0B54    B2 08 00 00                                     DD	L$1087
0B58    B4 08 00 00                                     DD	L$1088
0B5C    B9 08 00 00                                     DD	L$1089
0B60    BB 08 00 00                                     DD	L$1090
0B64    C1 08 00 00                                     DD	L$1091
0B68    C3 08 00 00                                     DD	L$1092
0B6C    C9 08 00 00                                     DD	L$1093
0B70    CB 08 00 00                                     DD	L$1094
0B74    D2 08 00 00                                     DD	L$1095
0B78    D4 08 00 00                                     DD	L$1096
0B7C    DB 08 00 00                                     DD	L$1097
0B80    DD 08 00 00                                     DD	L$1098
0B84    E4 08 00 00                                     DD	L$1099
0B88    E6 08 00 00                                     DD	L$1100
0B8C    EC 08 00 00                                     DD	L$1101
0B90    EE 08 00 00                                     DD	L$1102
0B94    F3 08 00 00                                     DD	L$1103
0B98    F5 08 00 00                                     DD	L$1104
0B9C    FC 08 00 00                                     DD	L$1105
0BA0    FE 08 00 00                                     DD	L$1106
0BA4    05 09 00 00                                     DD	L$1107
0BA8    07 09 00 00                                     DD	L$1108
0BAC    0D 09 00 00                                     DD	L$1109
0BB0    0F 09 00 00                                     DD	L$1110
0BB4    14 09 00 00                                     DD	L$1111
0BB8    16 09 00 00                                     DD	L$1112
0BBC    1A 09 00 00                                     DD	L$1113
0BC0    1C 09 00 00                                     DD	L$1114
0BC4    23 09 00 00                                     DD	L$1115
0BC8    25 09 00 00                                     DD	L$1116
0BCC    2C 09 00 00                                     DD	L$1117
0BD0    2E 09 00 00                                     DD	L$1118
0BD4    35 09 00 00                                     DD	L$1119
0BD8    37 09 00 00                                     DD	L$1120
0BDC    3D 09 00 00                                     DD	L$1121
0BE0    3F 09 00 00                                     DD	L$1122
0BE4    46 09 00 00                                     DD	L$1123
0BE8    48 09 00 00                                     DD	L$1124
0BEC    4D 09 00 00                                     DD	L$1125
0BF0    4F 09 00 00                                     DD	L$1126
0BF4    56 09 00 00                                     DD	L$1127
0BF8    58 09 00 00                                     DD	L$1128
0BFC    5F 09 00 00                                     DD	L$1129
0C00    61 09 00 00                                     DD	L$1130
0C04    68 09 00 00                                     DD	L$1131
0C08    6A 09 00 00                                     DD	L$1132
0C0C    71 09 00 00                                     DD	L$1133
0C10    73 09 00 00                                     DD	L$1134
0C14    79 09 00 00                                     DD	L$1135
0C18    7B 09 00 00                                     DD	L$1136
0C1C    80 09 00 00                                     DD	L$1137
0C20    82 09 00 00                                     DD	L$1138
0C24    89 09 00 00                                     DD	L$1139
0C28    8B 09 00 00                                     DD	L$1140
0C2C    91 09 00 00                                     DD	L$1141
0C30    93 09 00 00                                     DD	L$1142
0C34    98 09 00 00                                     DD	L$1143
0C38                          NamedColour far namedColours[]:
0C38    9A 09 00 00                                     DD	L$1144
0C3C    00 00                                           ..
0C3E    A0 09 00 00                                     DD	L$1145
0C42    FF 00                                           ..
0C44    A6 09 00 00                                     DD	L$1146
0C48    92 00                                           ..
0C4A    AB 09 00 00                                     DD	L$1147
0C4E    92 00                                           ..
0C50    B0 09 00 00                                     DD	L$1148
0C54    B6 00                                           ..
0C56    B7 09 00 00                                     DD	L$1149
0C5A    E0 00                                           ..
0C5C    BB 09 00 00                                     DD	L$1150
0C60    80 00                                           ..
0C62    C2 09 00 00                                     DD	L$1151
0C66    FC 00                                           ..
0C68    C9 09 00 00                                     DD	L$1152
0C6C    90 00                                           ..
0C6E    CF 09 00 00                                     DD	L$1153
0C72    1C 00                                           ..
0C74    D4 09 00 00                                     DD	L$1154
0C78    10 00                                           ..
0C7A    DA 09 00 00                                     DD	L$1155
0C7E    1F 00                                           ..
0C80    DF 09 00 00                                     DD	L$1156
0C84    12 00                                           ..
0C86    E4 09 00 00                                     DD	L$1157
0C8A    03 00                                           ..
0C8C    E9 09 00 00                                     DD	L$1158
0C90    02 00                                           ..
0C92    EE 09 00 00                                     DD	L$1159
0C96    E3 00                                           ..
0C98    F6 09 00 00                                     DD	L$1160
0C9C    82 00                                           ..
0C9E    FD 09 00 00                                     DD	L$1161
0CA2    F4 00                                           ..

Segment: _BSS PARA USE16 00000408 bytes
0000                          char far char const far * far GetSingleByteString( char unsigned )::.0::buffer[]:
0008                          char far AttributeParser::attributeStringBuffer[]:

BSS Size: 1032 bytes

Segment: Parser_DATA1 PARA USE16 00000000 bytes

Segment: Parser_DATA2 BYTE USE16 00000A04 bytes
0000                          L$320:
0000    45 72 72 6F 72 20 70 6F 70 70 69 6E 67 20 63 6F Error popping co
0010    6E 74 65 78 74 20 69 6E 20 48 54 4D 4C 20 70 61 ntext in HTML pa
0020    72 73 65 72 00                                  rser.
0025                          L$321:
0025    42 4F 4F 54 20 70 61 72 73 65 72 20 66 69 6E 69 BOOT parser fini
0035    73 68 20 62 65 67 69 6E 20 73 74 61 74 65 3D 25 sh begin state=%
0045    64 20 74 65 78 74 3D 25 75 00                   d text=%u.
004F                          L$322:
004F    42 4F 4F 54 20 70 61 72 73 65 72 20 66 69 6E 69 BOOT parser fini
005F    73 68 20 66 6C 75 73 68 65 64 00                sh flushed.
006A                          L$323:
006A    42 4F 4F 54 20 70 61 72 73 65 72 20 66 69 6E 69 BOOT parser fini
007A    73 68 20 6D 61 72 6B 20 6C 61 79 6F 75 74 20 62 sh mark layout b
008A    65 67 69 6E 00                                  egin.
008F                          L$324:
008F    42 4F 4F 54 20 70 61 72 73 65 72 20 66 69 6E 69 BOOT parser fini
009F    73 68 20 73 74 6F 70 20 6C 6F 61 64 20 62 65 67 sh stop load beg
00AF    69 6E 00                                        in.
00B2                          L$325:
00B2    42 4F 4F 54 20 70 61 72 73 65 72 20 66 69 6E 69 BOOT parser fini
00C2    73 68 20 64 6F 6E 65 00                         sh done.
00CA                          L$326:
00CA    73 63 72 69 70 74 00                            script.
00D1                          L$327:
00D1    61 6C 69 67 6E 00                               align.
00D7                          L$328:
00D7    63 65 6E 74 65 72 00                            center.
00DE                          L$329:
00DE    6C 65 66 74 00                                  left.
00E3                          L$330:
00E3    72 69 67 68 74 00                               right.
00E9                          L$331:
00E9    6E 61 6D 65 00                                  name.
00EE                          L$332:
00EE    75 74 66 2D 38 00                               utf-8.
00F4                          L$333:
00F4    75 74 66 38 00                                  utf8.
00F9                          L$334:
00F9    49 53 4F 2D 38 38 35 39 2D 31 00                ISO-8859-1.
0104                          L$335:
0104    57 69 6E 64 6F 77 73 2D 31 32 35 32 00          Windows-1252.
0111                          L$336:
0111    49 53 4F 2D 38 38 35 39 2D 32 00                ISO-8859-2.
011C                          L$337:
011C    57 69 6E 64 6F 77 73 2D 31 32 35 30 00          Windows-1250.
0129                          L$338:
0129    57 69 6E 64 6F 77 73 2D 31 32 35 31 00          Windows-1251.
0136                          L$339:
0136    43 50 31 32 35 31 00                            CP1251.
013D                          L$340:
013D    43 50 2D 31 32 35 31 00                         CP-1251.
0145                          L$341:
0145    43 50 38 36 36 00                               CP866.
014B                          L$342:
014B    43 50 2D 38 36 36 00                            CP-866.
0152                          L$343:
0152    49 42 4D 38 36 36 00                            IBM866.
0159                          L$344:
0159    38 36 36 00                                     866.
015D                          L$345:
015D    41 00                                           A.
015F                          L$346:
015F    42 00                                           B.
0161                          L$347:
0161    56 00                                           V.
0163                          L$348:
0163    47 00                                           G.
0165                          L$349:
0165    44 00                                           D.
0167                          L$350:
0167    45 00                                           E.
0169                          L$351:
0169    5A 68 00                                        Zh.
016C                          L$352:
016C    5A 00                                           Z.
016E                          L$353:
016E    49 00                                           I.
0170                          L$354:
0170    59 00                                           Y.
0172                          L$355:
0172    4B 00                                           K.
0174                          L$356:
0174    4C 00                                           L.
0176                          L$357:
0176    4D 00                                           M.
0178                          L$358:
0178    4E 00                                           N.
017A                          L$359:
017A    4F 00                                           O.
017C                          L$360:
017C    50 00                                           P.
017E                          L$361:
017E    52 00                                           R.
0180                          L$362:
0180    53 00                                           S.
0182                          L$363:
0182    54 00                                           T.
0184                          L$364:
0184    55 00                                           U.
0186                          L$365:
0186    46 00                                           F.
0188                          L$366:
0188    4B 68 00                                        Kh.
018B                          L$367:
018B    54 73 00                                        Ts.
018E                          L$368:
018E    43 68 00                                        Ch.
0191                          L$369:
0191    53 68 00                                        Sh.
0194                          L$370:
0194    53 63 68 00                                     Sch.
0198                          L$371:
0198    00                                              .
0199                          L$372:
0199    59 00                                           Y.
019B                          L$373:
019B    00                                              .
019C                          L$374:
019C    45 00                                           E.
019E                          L$375:
019E    59 75 00                                        Yu.
01A1                          L$376:
01A1    59 61 00                                        Ya.
01A4                          L$377:
01A4    61 00                                           a.
01A6                          L$378:
01A6    62 00                                           b.
01A8                          L$379:
01A8    76 00                                           v.
01AA                          L$380:
01AA    67 00                                           g.
01AC                          L$381:
01AC    64 00                                           d.
01AE                          L$382:
01AE    65 00                                           e.
01B0                          L$383:
01B0    7A 68 00                                        zh.
01B3                          L$384:
01B3    7A 00                                           z.
01B5                          L$385:
01B5    69 00                                           i.
01B7                          L$386:
01B7    79 00                                           y.
01B9                          L$387:
01B9    6B 00                                           k.
01BB                          L$388:
01BB    6C 00                                           l.
01BD                          L$389:
01BD    6D 00                                           m.
01BF                          L$390:
01BF    6E 00                                           n.
01C1                          L$391:
01C1    6F 00                                           o.
01C3                          L$392:
01C3    70 00                                           p.
01C5                          L$393:
01C5    72 00                                           r.
01C7                          L$394:
01C7    73 00                                           s.
01C9                          L$395:
01C9    74 00                                           t.
01CB                          L$396:
01CB    75 00                                           u.
01CD                          L$397:
01CD    66 00                                           f.
01CF                          L$398:
01CF    6B 68 00                                        kh.
01D2                          L$399:
01D2    74 73 00                                        ts.
01D5                          L$400:
01D5    63 68 00                                        ch.
01D8                          L$401:
01D8    73 68 00                                        sh.
01DB                          L$402:
01DB    73 63 68 00                                     sch.
01DF                          L$403:
01DF    00                                              .
01E0                          L$404:
01E0    79 00                                           y.
01E2                          L$405:
01E2    00                                              .
01E3                          L$406:
01E3    65 00                                           e.
01E5                          L$407:
01E5    79 75 00                                        yu.
01E8                          L$408:
01E8    79 61 00                                        ya.
01EB                          L$409:
01EB    59 6F 00                                        Yo.
01EE                          L$410:
01EE    79 6F 00                                        yo.
01F1                          L$411:
01F1    59 6F 00                                        Yo.
01F4                          L$412:
01F4    79 6F 00                                        yo.
01F7                          L$413:
01F7    3F 00                                           ?.
01F9                          L$414:
01F9    3F 00                                           ?.
01FB                          L$415:
01FB    3F 00                                           ?.
01FD                          L$416:
01FD    4F 75 74 20 6F 66 20 6D 65 6D 6F 72 79 20 6C 6F Out of memory lo
020D    61 64 69 6E 67 20 70 61 67 65 00                ading page.
0218                          L$417:
0218    2F 73 63 72 69 70 74 00                         /script.
0220                          L$418:
0220    23 25 30 32 68 68 78 25 30 32 68 68 78 25 30 32 #%02hhx%02hhx%02
0230    68 68 78 00                                     hhx.
0234                          L$419:
0234    23 25 31 68 68 78 25 31 68 68 78 25 31 68 68 78 #%1hhx%1hhx%1hhx
0244    00                                              .
0245                          L$420:
0245    63 68 61 72 73 65 74 00                         charset.
024D                          L$421:
024D    74 65 78 74 2F 70 6C 61 69 6E 00                text/plain.
0258                          L$422:
0258    69 6D 61 67 65 2F 67 69 66 00                   image/gif.
0262                          L$423:
0262    69 6D 61 67 65 2F 70 6E 67 00                   image/png.
026C                          L$424:
026C    69 6D 61 67 65 2F 6A 70 65 67 00                image/jpeg.
0277                          L$425:
0277    74 65 78 74 2F 68 74 6D 6C 00                   text/html.
0281                          L$426:
0281    00                                              .
0282                          L$427:
0282    00                                              .
0283                          L$428:
0283    00                                              .
0284                          L$429:
0284    00                                              .
0285                          L$430:
0285    00                                              .
0286                          L$431:
0286    0A 00                                           ..
0288                          L$432:
0288    00                                              .
0289                          L$433:
0289    00                                              .
028A                          L$434:
028A    00                                              .
028B                          L$435:
028B    00                                              .
028C                          L$436:
028C    00                                              .
028D                          L$437:
028D    00                                              .
028E                          L$438:
028E    00                                              .
028F                          L$439:
028F    00                                              .
0290                          L$440:
0290    00                                              .
0291                          L$441:
0291    00                                              .
0292                          L$442:
0292    00                                              .
0293                          L$443:
0293    00                                              .
0294                          L$444:
0294    00                                              .
0295                          L$445:
0295    00                                              .
0296                          L$446:
0296    00                                              .
0297                          L$447:
0297    00                                              .
0298                          L$448:
0298    00                                              .
0299                          L$449:
0299    00                                              .
029A                          L$450:
029A    00                                              .
029B                          L$451:
029B    00                                              .
029C                          L$452:
029C    00                                              .
029D                          L$453:
029D    00                                              .
029E                          L$454:
029E    00                                              .
029F                          L$455:
029F    00                                              .
02A0                          L$456:
02A0    00                                              .
02A1                          L$457:
02A1    00                                              .
02A2                          L$458:
02A2    A0 00                                           ..
02A4                          L$459:
02A4    A1 00                                           ..
02A6                          L$460:
02A6    A2 00                                           ..
02A8                          L$461:
02A8    A3 00                                           ..
02AA                          L$462:
02AA    A4 00                                           ..
02AC                          L$463:
02AC    A5 00                                           ..
02AE                          L$464:
02AE    A6 00                                           ..
02B0                          L$465:
02B0    A7 00                                           ..
02B2                          L$466:
02B2    A8 00                                           ..
02B4                          L$467:
02B4    A9 00                                           ..
02B6                          L$468:
02B6    AA 00                                           ..
02B8                          L$469:
02B8    AB 00                                           ..
02BA                          L$470:
02BA    AC 00                                           ..
02BC                          L$471:
02BC    AD 00                                           ..
02BE                          L$472:
02BE    AE 00                                           ..
02C0                          L$473:
02C0    AF 00                                           ..
02C2                          L$474:
02C2    B0 00                                           ..
02C4                          L$475:
02C4    B1 00                                           ..
02C6                          L$476:
02C6    B2 00                                           ..
02C8                          L$477:
02C8    B3 00                                           ..
02CA                          L$478:
02CA    B4 00                                           ..
02CC                          L$479:
02CC    B5 00                                           ..
02CE                          L$480:
02CE    B6 00                                           ..
02D0                          L$481:
02D0    B7 00                                           ..
02D2                          L$482:
02D2    B8 00                                           ..
02D4                          L$483:
02D4    B9 00                                           ..
02D6                          L$484:
02D6    BA 00                                           ..
02D8                          L$485:
02D8    BB 00                                           ..
02DA                          L$486:
02DA    BC 00                                           ..
02DC                          L$487:
02DC    BD 00                                           ..
02DE                          L$488:
02DE    BE 00                                           ..
02E0                          L$489:
02E0    BF 00                                           ..
02E2                          L$490:
02E2    C0 00                                           ..
02E4                          L$491:
02E4    C1 00                                           ..
02E6                          L$492:
02E6    C2 00                                           ..
02E8                          L$493:
02E8    C3 00                                           ..
02EA                          L$494:
02EA    C4 00                                           ..
02EC                          L$495:
02EC    C5 00                                           ..
02EE                          L$496:
02EE    C6 00                                           ..
02F0                          L$497:
02F0    C7 00                                           ..
02F2                          L$498:
02F2    C8 00                                           ..
02F4                          L$499:
02F4    C9 00                                           ..
02F6                          L$500:
02F6    CA 00                                           ..
02F8                          L$501:
02F8    CB 00                                           ..
02FA                          L$502:
02FA    CC 00                                           ..
02FC                          L$503:
02FC    CD 00                                           ..
02FE                          L$504:
02FE    CE 00                                           ..
0300                          L$505:
0300    CF 00                                           ..
0302                          L$506:
0302    D0 00                                           ..
0304                          L$507:
0304    D1 00                                           ..
0306                          L$508:
0306    D2 00                                           ..
0308                          L$509:
0308    D3 00                                           ..
030A                          L$510:
030A    D4 00                                           ..
030C                          L$511:
030C    D5 00                                           ..
030E                          L$512:
030E    D6 00                                           ..
0310                          L$513:
0310    D7 00                                           ..
0312                          L$514:
0312    D8 00                                           ..
0314                          L$515:
0314    D9 00                                           ..
0316                          L$516:
0316    DA 00                                           ..
0318                          L$517:
0318    DB 00                                           ..
031A                          L$518:
031A    DC 00                                           ..
031C                          L$519:
031C    DD 00                                           ..
031E                          L$520:
031E    DE 00                                           ..
0320                          L$521:
0320    DF 00                                           ..
0322                          L$522:
0322    E0 00                                           ..
0324                          L$523:
0324    E1 00                                           ..
0326                          L$524:
0326    E2 00                                           ..
0328                          L$525:
0328    E3 00                                           ..
032A                          L$526:
032A    E4 00                                           ..
032C                          L$527:
032C    E5 00                                           ..
032E                          L$528:
032E    E6 00                                           ..
0330                          L$529:
0330    E7 00                                           ..
0332                          L$530:
0332    E8 00                                           ..
0334                          L$531:
0334    E9 00                                           ..
0336                          L$532:
0336    EA 00                                           ..
0338                          L$533:
0338    EB 00                                           ..
033A                          L$534:
033A    EC 00                                           ..
033C                          L$535:
033C    ED 00                                           ..
033E                          L$536:
033E    EE 00                                           ..
0340                          L$537:
0340    EF 00                                           ..
0342                          L$538:
0342    F0 00                                           ..
0344                          L$539:
0344    F1 00                                           ..
0346                          L$540:
0346    F2 00                                           ..
0348                          L$541:
0348    F3 00                                           ..
034A                          L$542:
034A    F4 00                                           ..
034C                          L$543:
034C    F5 00                                           ..
034E                          L$544:
034E    F6 00                                           ..
0350                          L$545:
0350    F7 00                                           ..
0352                          L$546:
0352    F8 00                                           ..
0354                          L$547:
0354    F9 00                                           ..
0356                          L$548:
0356    FA 00                                           ..
0358                          L$549:
0358    FB 00                                           ..
035A                          L$550:
035A    FC 00                                           ..
035C                          L$551:
035C    FD 00                                           ..
035E                          L$552:
035E    FE 00                                           ..
0360                          L$553:
0360    FF 00                                           ..
0362                          L$554:
0362    41 00                                           A.
0364                          L$555:
0364    61 00                                           a.
0366                          L$556:
0366    41 00                                           A.
0368                          L$557:
0368    61 00                                           a.
036A                          L$558:
036A    41 00                                           A.
036C                          L$559:
036C    61 00                                           a.
036E                          L$560:
036E    43 00                                           C.
0370                          L$561:
0370    63 00                                           c.
0372                          L$562:
0372    43 00                                           C.
0374                          L$563:
0374    63 00                                           c.
0376                          L$564:
0376    43 00                                           C.
0378                          L$565:
0378    63 00                                           c.
037A                          L$566:
037A    43 00                                           C.
037C                          L$567:
037C    63 00                                           c.
037E                          L$568:
037E    44 00                                           D.
0380                          L$569:
0380    64 00                                           d.
0382                          L$570:
0382    44 00                                           D.
0384                          L$571:
0384    64 00                                           d.
0386                          L$572:
0386    45 00                                           E.
0388                          L$573:
0388    65 00                                           e.
038A                          L$574:
038A    45 00                                           E.
038C                          L$575:
038C    65 00                                           e.
038E                          L$576:
038E    45 00                                           E.
0390                          L$577:
0390    65 00                                           e.
0392                          L$578:
0392    45 00                                           E.
0394                          L$579:
0394    65 00                                           e.
0396                          L$580:
0396    45 00                                           E.
0398                          L$581:
0398    65 00                                           e.
039A                          L$582:
039A    47 00                                           G.
039C                          L$583:
039C    67 00                                           g.
039E                          L$584:
039E    47 00                                           G.
03A0                          L$585:
03A0    67 00                                           g.
03A2                          L$586:
03A2    47 00                                           G.
03A4                          L$587:
03A4    67 00                                           g.
03A6                          L$588:
03A6    47 00                                           G.
03A8                          L$589:
03A8    67 00                                           g.
03AA                          L$590:
03AA    48 00                                           H.
03AC                          L$591:
03AC    68 00                                           h.
03AE                          L$592:
03AE    48 00                                           H.
03B0                          L$593:
03B0    68 00                                           h.
03B2                          L$594:
03B2    49 00                                           I.
03B4                          L$595:
03B4    69 00                                           i.
03B6                          L$596:
03B6    49 00                                           I.
03B8                          L$597:
03B8    69 00                                           i.
03BA                          L$598:
03BA    49 00                                           I.
03BC                          L$599:
03BC    69 00                                           i.
03BE                          L$600:
03BE    49 00                                           I.
03C0                          L$601:
03C0    69 00                                           i.
03C2                          L$602:
03C2    49 00                                           I.
03C4                          L$603:
03C4    69 00                                           i.
03C6                          L$604:
03C6    49 4A 00                                        IJ.
03C9                          L$605:
03C9    69 6A 00                                        ij.
03CC                          L$606:
03CC    4A 00                                           J.
03CE                          L$607:
03CE    6A 00                                           j.
03D0                          L$608:
03D0    4B 00                                           K.
03D2                          L$609:
03D2    6B 00                                           k.
03D4                          L$610:
03D4    6B 00                                           k.
03D6                          L$611:
03D6    4C 00                                           L.
03D8                          L$612:
03D8    6C 00                                           l.
03DA                          L$613:
03DA    4C 00                                           L.
03DC                          L$614:
03DC    6C 00                                           l.
03DE                          L$615:
03DE    4C 00                                           L.
03E0                          L$616:
03E0    6C 00                                           l.
03E2                          L$617:
03E2    4C 00                                           L.
03E4                          L$618:
03E4    6C 00                                           l.
03E6                          L$619:
03E6    4C 00                                           L.
03E8                          L$620:
03E8    6C 00                                           l.
03EA                          L$621:
03EA    4E 00                                           N.
03EC                          L$622:
03EC    6E 00                                           n.
03EE                          L$623:
03EE    4E 00                                           N.
03F0                          L$624:
03F0    6E 00                                           n.
03F2                          L$625:
03F2    4E 00                                           N.
03F4                          L$626:
03F4    6E 00                                           n.
03F6                          L$627:
03F6    27 6E 00                                        'n.
03F9                          L$628:
03F9    4E 00                                           N.
03FB                          L$629:
03FB    6E 00                                           n.
03FD                          L$630:
03FD    4F 00                                           O.
03FF                          L$631:
03FF    6F 00                                           o.
0401                          L$632:
0401    4F 00                                           O.
0403                          L$633:
0403    6F 00                                           o.
0405                          L$634:
0405    4F 00                                           O.
0407                          L$635:
0407    6F 00                                           o.
0409                          L$636:
0409    4F 45 00                                        OE.
040C                          L$637:
040C    6F 65 00                                        oe.
040F                          L$638:
040F    52 00                                           R.
0411                          L$639:
0411    72 00                                           r.
0413                          L$640:
0413    52 00                                           R.
0415                          L$641:
0415    72 00                                           r.
0417                          L$642:
0417    52 00                                           R.
0419                          L$643:
0419    72 00                                           r.
041B                          L$644:
041B    53 00                                           S.
041D                          L$645:
041D    73 00                                           s.
041F                          L$646:
041F    53 00                                           S.
0421                          L$647:
0421    73 00                                           s.
0423                          L$648:
0423    53 00                                           S.
0425                          L$649:
0425    73 00                                           s.
0427                          L$650:
0427    53 00                                           S.
0429                          L$651:
0429    73 00                                           s.
042B                          L$652:
042B    54 00                                           T.
042D                          L$653:
042D    74 00                                           t.
042F                          L$654:
042F    54 00                                           T.
0431                          L$655:
0431    74 00                                           t.
0433                          L$656:
0433    54 00                                           T.
0435                          L$657:
0435    74 00                                           t.
0437                          L$658:
0437    55 00                                           U.
0439                          L$659:
0439    75 00                                           u.
043B                          L$660:
043B    55 00                                           U.
043D                          L$661:
043D    75 00                                           u.
043F                          L$662:
043F    55 00                                           U.
0441                          L$663:
0441    75 00                                           u.
0443                          L$664:
0443    55 00                                           U.
0445                          L$665:
0445    75 00                                           u.
0447                          L$666:
0447    55 00                                           U.
0449                          L$667:
0449    75 00                                           u.
044B                          L$668:
044B    55 00                                           U.
044D                          L$669:
044D    75 00                                           u.
044F                          L$670:
044F    57 00                                           W.
0451                          L$671:
0451    77 00                                           w.
0453                          L$672:
0453    59 00                                           Y.
0455                          L$673:
0455    79 00                                           y.
0457                          L$674:
0457    59 00                                           Y.
0459                          L$675:
0459    5A 00                                           Z.
045B                          L$676:
045B    7A 00                                           z.
045D                          L$677:
045D    5A 00                                           Z.
045F                          L$678:
045F    7A 00                                           z.
0461                          L$679:
0461    5A 00                                           Z.
0463                          L$680:
0463    7A 00                                           z.
0465                          L$681:
0465    73 00                                           s.
0467                          L$682:
0467    45 00                                           E.
0469                          L$683:
0469    00                                              .
046A                          L$684:
046A    2C 00                                           ,.
046C                          L$685:
046C    00                                              .
046D                          L$686:
046D    2C 2C 00                                        ,,.
0470                          L$687:
0470    2E 2E 2E 00                                     ....
0474                          L$688:
0474    2B 00                                           +.
0476                          L$689:
0476    2B 00                                           +.
0478                          L$690:
0478    00                                              .
0479                          L$691:
0479    25 00                                           %.
047B                          L$692:
047B    53 00                                           S.
047D                          L$693:
047D    3C 00                                           <.
047F                          L$694:
047F    53 00                                           S.
0481                          L$695:
0481    54 00                                           T.
0483                          L$696:
0483    5A 00                                           Z.
0485                          L$697:
0485    5A 00                                           Z.
0487                          L$698:
0487    00                                              .
0488                          L$699:
0488    27 00                                           '.
048A                          L$700:
048A    27 00                                           '.
048C                          L$701:
048C    22 00                                           ".
048E                          L$702:
048E    22 00                                           ".
0490                          L$703:
0490    95 00                                           ..
0492                          L$704:
0492    2D 00                                           -.
0494                          L$705:
0494    2D 00                                           -.
0496                          L$706:
0496    00                                              .
0497                          L$707:
0497    54 4D 00                                        TM.
049A                          L$708:
049A    73 00                                           s.
049C                          L$709:
049C    3E 00                                           >.
049E                          L$710:
049E    73 00                                           s.
04A0                          L$711:
04A0    74 00                                           t.
04A2                          L$712:
04A2    7A 00                                           z.
04A4                          L$713:
04A4    7A 00                                           z.
04A6                          L$714:
04A6    20 00                                            .
04A8                          L$715:
04A8    5E 00                                           ^.
04AA                          L$716:
04AA    5E 00                                           ^.
04AC                          L$717:
04AC    4C 00                                           L.
04AE                          L$718:
04AE    A4 00                                           ..
04B0                          L$719:
04B0    41 00                                           A.
04B2                          L$720:
04B2    A6 00                                           ..
04B4                          L$721:
04B4    A7 00                                           ..
04B6                          L$722:
04B6    A8 00                                           ..
04B8                          L$723:
04B8    A9 00                                           ..
04BA                          L$724:
04BA    53 00                                           S.
04BC                          L$725:
04BC    AB 00                                           ..
04BE                          L$726:
04BE    AC 00                                           ..
04C0                          L$727:
04C0    AD 00                                           ..
04C2                          L$728:
04C2    AE 00                                           ..
04C4                          L$729:
04C4    5A 00                                           Z.
04C6                          L$730:
04C6    B0 00                                           ..
04C8                          L$731:
04C8    B1 00                                           ..
04CA                          L$732:
04CA    2C 00                                           ,.
04CC                          L$733:
04CC    6C 00                                           l.
04CE                          L$734:
04CE    B4 00                                           ..
04D0                          L$735:
04D0    B5 00                                           ..
04D2                          L$736:
04D2    B6 00                                           ..
04D4                          L$737:
04D4    B7 00                                           ..
04D6                          L$738:
04D6    B8 00                                           ..
04D8                          L$739:
04D8    61 00                                           a.
04DA                          L$740:
04DA    73 00                                           s.
04DC                          L$741:
04DC    BB 00                                           ..
04DE                          L$742:
04DE    4C 00                                           L.
04E0                          L$743:
04E0    22 00                                           ".
04E2                          L$744:
04E2    6C 00                                           l.
04E4                          L$745:
04E4    7A 00                                           z.
04E6                          L$746:
04E6    52 00                                           R.
04E8                          L$747:
04E8    C1 00                                           ..
04EA                          L$748:
04EA    C2 00                                           ..
04EC                          L$749:
04EC    41 00                                           A.
04EE                          L$750:
04EE    C4 00                                           ..
04F0                          L$751:
04F0    4C 00                                           L.
04F2                          L$752:
04F2    43 00                                           C.
04F4                          L$753:
04F4    C7 00                                           ..
04F6                          L$754:
04F6    43 00                                           C.
04F8                          L$755:
04F8    C9 00                                           ..
04FA                          L$756:
04FA    45 00                                           E.
04FC                          L$757:
04FC    CB 00                                           ..
04FE                          L$758:
04FE    45 00                                           E.
0500                          L$759:
0500    CD 00                                           ..
0502                          L$760:
0502    CE 00                                           ..
0504                          L$761:
0504    44 00                                           D.
0506                          L$762:
0506    44 00                                           D.
0508                          L$763:
0508    4E 00                                           N.
050A                          L$764:
050A    4E 00                                           N.
050C                          L$765:
050C    D3 00                                           ..
050E                          L$766:
050E    D4 00                                           ..
0510                          L$767:
0510    4F 00                                           O.
0512                          L$768:
0512    D6 00                                           ..
0514                          L$769:
0514    D7 00                                           ..
0516                          L$770:
0516    52 00                                           R.
0518                          L$771:
0518    55 00                                           U.
051A                          L$772:
051A    DA 00                                           ..
051C                          L$773:
051C    55 00                                           U.
051E                          L$774:
051E    DC 00                                           ..
0520                          L$775:
0520    DD 00                                           ..
0522                          L$776:
0522    54 00                                           T.
0524                          L$777:
0524    DF 00                                           ..
0526                          L$778:
0526    72 00                                           r.
0528                          L$779:
0528    E1 00                                           ..
052A                          L$780:
052A    E2 00                                           ..
052C                          L$781:
052C    61 00                                           a.
052E                          L$782:
052E    E4 00                                           ..
0530                          L$783:
0530    6C 00                                           l.
0532                          L$784:
0532    63 00                                           c.
0534                          L$785:
0534    E7 00                                           ..
0536                          L$786:
0536    63 00                                           c.
0538                          L$787:
0538    E9 00                                           ..
053A                          L$788:
053A    65 00                                           e.
053C                          L$789:
053C    EB 00                                           ..
053E                          L$790:
053E    65 00                                           e.
0540                          L$791:
0540    ED 00                                           ..
0542                          L$792:
0542    EE 00                                           ..
0544                          L$793:
0544    64 00                                           d.
0546                          L$794:
0546    64 00                                           d.
0548                          L$795:
0548    6E 00                                           n.
054A                          L$796:
054A    6E 00                                           n.
054C                          L$797:
054C    F3 00                                           ..
054E                          L$798:
054E    F4 00                                           ..
0550                          L$799:
0550    6F 00                                           o.
0552                          L$800:
0552    F6 00                                           ..
0554                          L$801:
0554    F7 00                                           ..
0556                          L$802:
0556    72 00                                           r.
0558                          L$803:
0558    75 00                                           u.
055A                          L$804:
055A    FA 00                                           ..
055C                          L$805:
055C    75 00                                           u.
055E                          L$806:
055E    75 00                                           u.
0560                          L$807:
0560    FD 00                                           ..
0562                          L$808:
0562    74 00                                           t.
0564                          L$809:
0564    27 00                                           '.
0566                          L$810:
0566    45 00                                           E.
0568                          L$811:
0568    00                                              .
0569                          L$812:
0569    2C 00                                           ,.
056B                          L$813:
056B    66 00                                           f.
056D                          L$814:
056D    2C 2C 00                                        ,,.
0570                          L$815:
0570    2E 2E 2E 00                                     ....
0574                          L$816:
0574    2B 00                                           +.
0576                          L$817:
0576    2B 00                                           +.
0578                          L$818:
0578    5E 00                                           ^.
057A                          L$819:
057A    25 00                                           %.
057C                          L$820:
057C    53 00                                           S.
057E                          L$821:
057E    3C 00                                           <.
0580                          L$822:
0580    4F 45 00                                        OE.
0583                          L$823:
0583    00                                              .
0584                          L$824:
0584    5A 00                                           Z.
0586                          L$825:
0586    00                                              .
0587                          L$826:
0587    00                                              .
0588                          L$827:
0588    27 00                                           '.
058A                          L$828:
058A    27 00                                           '.
058C                          L$829:
058C    22 00                                           ".
058E                          L$830:
058E    22 00                                           ".
0590                          L$831:
0590    95 00                                           ..
0592                          L$832:
0592    2D 00                                           -.
0594                          L$833:
0594    2D 00                                           -.
0596                          L$834:
0596    7E 00                                           ~.
0598                          L$835:
0598    54 4D 00                                        TM.
059B                          L$836:
059B    73 00                                           s.
059D                          L$837:
059D    3E 00                                           >.
059F                          L$838:
059F    6F 65 00                                        oe.
05A2                          L$839:
05A2    00                                              .
05A3                          L$840:
05A3    7A 00                                           z.
05A5                          L$841:
05A5    59 00                                           Y.
05A7                          L$842:
05A7    A0 00                                           ..
05A9                          L$843:
05A9    A1 00                                           ..
05AB                          L$844:
05AB    A2 00                                           ..
05AD                          L$845:
05AD    A3 00                                           ..
05AF                          L$846:
05AF    A4 00                                           ..
05B1                          L$847:
05B1    A5 00                                           ..
05B3                          L$848:
05B3    A6 00                                           ..
05B5                          L$849:
05B5    A7 00                                           ..
05B7                          L$850:
05B7    A8 00                                           ..
05B9                          L$851:
05B9    A9 00                                           ..
05BB                          L$852:
05BB    AA 00                                           ..
05BD                          L$853:
05BD    AB 00                                           ..
05BF                          L$854:
05BF    AC 00                                           ..
05C1                          L$855:
05C1    AD 00                                           ..
05C3                          L$856:
05C3    AE 00                                           ..
05C5                          L$857:
05C5    AF 00                                           ..
05C7                          L$858:
05C7    B0 00                                           ..
05C9                          L$859:
05C9    B1 00                                           ..
05CB                          L$860:
05CB    B2 00                                           ..
05CD                          L$861:
05CD    B3 00                                           ..
05CF                          L$862:
05CF    B4 00                                           ..
05D1                          L$863:
05D1    B5 00                                           ..
05D3                          L$864:
05D3    B6 00                                           ..
05D5                          L$865:
05D5    B7 00                                           ..
05D7                          L$866:
05D7    B8 00                                           ..
05D9                          L$867:
05D9    B9 00                                           ..
05DB                          L$868:
05DB    BA 00                                           ..
05DD                          L$869:
05DD    BB 00                                           ..
05DF                          L$870:
05DF    BC 00                                           ..
05E1                          L$871:
05E1    BD 00                                           ..
05E3                          L$872:
05E3    BE 00                                           ..
05E5                          L$873:
05E5    BF 00                                           ..
05E7                          L$874:
05E7    C0 00                                           ..
05E9                          L$875:
05E9    C1 00                                           ..
05EB                          L$876:
05EB    C2 00                                           ..
05ED                          L$877:
05ED    C3 00                                           ..
05EF                          L$878:
05EF    C4 00                                           ..
05F1                          L$879:
05F1    C5 00                                           ..
05F3                          L$880:
05F3    C6 00                                           ..
05F5                          L$881:
05F5    C7 00                                           ..
05F7                          L$882:
05F7    C8 00                                           ..
05F9                          L$883:
05F9    C9 00                                           ..
05FB                          L$884:
05FB    CA 00                                           ..
05FD                          L$885:
05FD    CB 00                                           ..
05FF                          L$886:
05FF    CC 00                                           ..
0601                          L$887:
0601    CD 00                                           ..
0603                          L$888:
0603    CE 00                                           ..
0605                          L$889:
0605    CF 00                                           ..
0607                          L$890:
0607    D0 00                                           ..
0609                          L$891:
0609    D1 00                                           ..
060B                          L$892:
060B    D2 00                                           ..
060D                          L$893:
060D    D3 00                                           ..
060F                          L$894:
060F    D4 00                                           ..
0611                          L$895:
0611    D5 00                                           ..
0613                          L$896:
0613    D6 00                                           ..
0615                          L$897:
0615    D7 00                                           ..
0617                          L$898:
0617    D8 00                                           ..
0619                          L$899:
0619    D9 00                                           ..
061B                          L$900:
061B    DA 00                                           ..
061D                          L$901:
061D    DB 00                                           ..
061F                          L$902:
061F    DC 00                                           ..
0621                          L$903:
0621    DD 00                                           ..
0623                          L$904:
0623    DE 00                                           ..
0625                          L$905:
0625    DF 00                                           ..
0627                          L$906:
0627    E0 00                                           ..
0629                          L$907:
0629    E1 00                                           ..
062B                          L$908:
062B    E2 00                                           ..
062D                          L$909:
062D    E3 00                                           ..
062F                          L$910:
062F    E4 00                                           ..
0631                          L$911:
0631    E5 00                                           ..
0633                          L$912:
0633    E6 00                                           ..
0635                          L$913:
0635    E7 00                                           ..
0637                          L$914:
0637    E8 00                                           ..
0639                          L$915:
0639    E9 00                                           ..
063B                          L$916:
063B    EA 00                                           ..
063D                          L$917:
063D    EB 00                                           ..
063F                          L$918:
063F    EC 00                                           ..
0641                          L$919:
0641    ED 00                                           ..
0643                          L$920:
0643    EE 00                                           ..
0645                          L$921:
0645    EF 00                                           ..
0647                          L$922:
0647    F0 00                                           ..
0649                          L$923:
0649    F1 00                                           ..
064B                          L$924:
064B    F2 00                                           ..
064D                          L$925:
064D    F3 00                                           ..
064F                          L$926:
064F    F4 00                                           ..
0651                          L$927:
0651    F5 00                                           ..
0653                          L$928:
0653    F6 00                                           ..
0655                          L$929:
0655    F7 00                                           ..
0657                          L$930:
0657    F8 00                                           ..
0659                          L$931:
0659    F9 00                                           ..
065B                          L$932:
065B    FA 00                                           ..
065D                          L$933:
065D    FB 00                                           ..
065F                          L$934:
065F    FC 00                                           ..
0661                          L$935:
0661    FD 00                                           ..
0663                          L$936:
0663    FE 00                                           ..
0665                          L$937:
0665    FF 00                                           ..
0667                          L$938:
0667    71 75 6F 74 00                                  quot.
066C                          L$939:
066C    22 00                                           ".
066E                          L$940:
066E    61 6D 70 00                                     amp.
0672                          L$941:
0672    26 00                                           &.
0674                          L$942:
0674    6C 74 00                                        lt.
0677                          L$943:
0677    3C 00                                           <.
0679                          L$944:
0679    67 74 00                                        gt.
067C                          L$945:
067C    3E 00                                           >.
067E                          L$946:
067E    6E 62 73 70 00                                  nbsp.
0683                          L$947:
0683    1F 00                                           ..
0685                          L$948:
0685    6C 61 71 75 6F 00                               laquo.
068B                          L$949:
068B    3C 3C 00                                        <<.
068E                          L$950:
068E    72 61 71 75 6F 00                               raquo.
0694                          L$951:
0694    3E 3E 00                                        >>.
0697                          L$952:
0697    62 75 6C 6C 00                                  bull.
069C                          L$953:
069C    95 00                                           ..
069E                          L$954:
069E    69 65 78 63 6C 00                               iexcl.
06A4                          L$955:
06A4    A1 00                                           ..
06A6                          L$956:
06A6    63 65 6E 74 00                                  cent.
06AB                          L$957:
06AB    A2 00                                           ..
06AD                          L$958:
06AD    70 6F 75 6E 64 00                               pound.
06B3                          L$959:
06B3    A3 00                                           ..
06B5                          L$960:
06B5    63 75 72 72 65 6E 00                            curren.
06BC                          L$961:
06BC    A4 00                                           ..
06BE                          L$962:
06BE    79 65 6E 00                                     yen.
06C2                          L$963:
06C2    A5 00                                           ..
06C4                          L$964:
06C4    62 72 76 62 61 72 00                            brvbar.
06CB                          L$965:
06CB    A6 00                                           ..
06CD                          L$966:
06CD    73 65 63 74 00                                  sect.
06D2                          L$967:
06D2    A7 00                                           ..
06D4                          L$968:
06D4    75 6D 6C 00                                     uml.
06D8                          L$969:
06D8    A8 00                                           ..
06DA                          L$970:
06DA    63 6F 70 79 00                                  copy.
06DF                          L$971:
06DF    A9 00                                           ..
06E1                          L$972:
06E1    6F 72 64 66 00                                  ordf.
06E6                          L$973:
06E6    AA 00                                           ..
06E8                          L$974:
06E8    6C 61 71 75 6F 00                               laquo.
06EE                          L$975:
06EE    AB 00                                           ..
06F0                          L$976:
06F0    6E 6F 74 00                                     not.
06F4                          L$977:
06F4    AC 00                                           ..
06F6                          L$978:
06F6    73 68 79 00                                     shy.
06FA                          L$979:
06FA    AD 00                                           ..
06FC                          L$980:
06FC    72 65 67 00                                     reg.
0700                          L$981:
0700    AE 00                                           ..
0702                          L$982:
0702    6D 61 63 72 00                                  macr.
0707                          L$983:
0707    AF 00                                           ..
0709                          L$984:
0709    64 65 67 00                                     deg.
070D                          L$985:
070D    B0 00                                           ..
070F                          L$986:
070F    70 6C 75 73 6D 6E 00                            plusmn.
0716                          L$987:
0716    B1 00                                           ..
0718                          L$988:
0718    73 75 70 32 00                                  sup2.
071D                          L$989:
071D    B2 00                                           ..
071F                          L$990:
071F    73 75 70 33 00                                  sup3.
0724                          L$991:
0724    B3 00                                           ..
0726                          L$992:
0726    61 63 75 74 65 00                               acute.
072C                          L$993:
072C    B4 00                                           ..
072E                          L$994:
072E    6D 69 63 72 6F 00                               micro.
0734                          L$995:
0734    B5 00                                           ..
0736                          L$996:
0736    70 61 72 61 00                                  para.
073B                          L$997:
073B    B6 00                                           ..
073D                          L$998:
073D    6D 69 64 64 6F 74 00                            middot.
0744                          L$999:
0744    B7 00                                           ..
0746                          L$1000:
0746    63 65 64 69 6C 00                               cedil.
074C                          L$1001:
074C    B8 00                                           ..
074E                          L$1002:
074E    73 75 70 31 00                                  sup1.
0753                          L$1003:
0753    B9 00                                           ..
0755                          L$1004:
0755    6F 72 64 6D 00                                  ordm.
075A                          L$1005:
075A    BA 00                                           ..
075C                          L$1006:
075C    72 61 71 75 6F 00                               raquo.
0762                          L$1007:
0762    BB 00                                           ..
0764                          L$1008:
0764    66 72 61 63 31 34 00                            frac14.
076B                          L$1009:
076B    BC 00                                           ..
076D                          L$1010:
076D    66 72 61 63 31 32 00                            frac12.
0774                          L$1011:
0774    BD 00                                           ..
0776                          L$1012:
0776    66 72 61 63 33 34 00                            frac34.
077D                          L$1013:
077D    BE 00                                           ..
077F                          L$1014:
077F    69 71 75 65 73 74 00                            iquest.
0786                          L$1015:
0786    BF 00                                           ..
0788                          L$1016:
0788    41 67 72 61 76 65 00                            Agrave.
078F                          L$1017:
078F    C0 00                                           ..
0791                          L$1018:
0791    41 61 63 75 74 65 00                            Aacute.
0798                          L$1019:
0798    C1 00                                           ..
079A                          L$1020:
079A    41 63 69 72 63 00                               Acirc.
07A0                          L$1021:
07A0    C2 00                                           ..
07A2                          L$1022:
07A2    41 74 69 6C 64 65 00                            Atilde.
07A9                          L$1023:
07A9    C3 00                                           ..
07AB                          L$1024:
07AB    41 75 6D 6C 00                                  Auml.
07B0                          L$1025:
07B0    C4 00                                           ..
07B2                          L$1026:
07B2    41 72 69 6E 67 00                               Aring.
07B8                          L$1027:
07B8    C5 00                                           ..
07BA                          L$1028:
07BA    41 45 6C 69 67 00                               AElig.
07C0                          L$1029:
07C0    C6 00                                           ..
07C2                          L$1030:
07C2    43 63 65 64 69 6C 00                            Ccedil.
07C9                          L$1031:
07C9    C7 00                                           ..
07CB                          L$1032:
07CB    45 67 72 61 76 65 00                            Egrave.
07D2                          L$1033:
07D2    C8 00                                           ..
07D4                          L$1034:
07D4    45 61 63 75 74 65 00                            Eacute.
07DB                          L$1035:
07DB    C9 00                                           ..
07DD                          L$1036:
07DD    45 63 69 72 63 00                               Ecirc.
07E3                          L$1037:
07E3    CA 00                                           ..
07E5                          L$1038:
07E5    45 75 6D 6C 00                                  Euml.
07EA                          L$1039:
07EA    CB 00                                           ..
07EC                          L$1040:
07EC    49 67 72 61 76 65 00                            Igrave.
07F3                          L$1041:
07F3    CC 00                                           ..
07F5                          L$1042:
07F5    49 61 63 75 74 65 00                            Iacute.
07FC                          L$1043:
07FC    CD 00                                           ..
07FE                          L$1044:
07FE    49 63 69 72 63 00                               Icirc.
0804                          L$1045:
0804    CE 00                                           ..
0806                          L$1046:
0806    49 75 6D 6C 00                                  Iuml.
080B                          L$1047:
080B    CF 00                                           ..
080D                          L$1048:
080D    45 54 48 00                                     ETH.
0811                          L$1049:
0811    D0 00                                           ..
0813                          L$1050:
0813    4E 74 69 6C 64 65 00                            Ntilde.
081A                          L$1051:
081A    D1 00                                           ..
081C                          L$1052:
081C    4F 67 72 61 76 65 00                            Ograve.
0823                          L$1053:
0823    D2 00                                           ..
0825                          L$1054:
0825    4F 61 63 75 74 65 00                            Oacute.
082C                          L$1055:
082C    D3 00                                           ..
082E                          L$1056:
082E    4F 63 69 72 63 00                               Ocirc.
0834                          L$1057:
0834    D4 00                                           ..
0836                          L$1058:
0836    4F 74 69 6C 64 65 00                            Otilde.
083D                          L$1059:
083D    D5 00                                           ..
083F                          L$1060:
083F    4F 75 6D 6C 00                                  Ouml.
0844                          L$1061:
0844    D6 00                                           ..
0846                          L$1062:
0846    74 69 6D 65 73 00                               times.
084C                          L$1063:
084C    D7 00                                           ..
084E                          L$1064:
084E    4F 73 6C 61 73 68 00                            Oslash.
0855                          L$1065:
0855    D8 00                                           ..
0857                          L$1066:
0857    55 67 72 61 76 65 00                            Ugrave.
085E                          L$1067:
085E    D9 00                                           ..
0860                          L$1068:
0860    55 61 63 75 74 65 00                            Uacute.
0867                          L$1069:
0867    DA 00                                           ..
0869                          L$1070:
0869    55 63 69 72 63 00                               Ucirc.
086F                          L$1071:
086F    DB 00                                           ..
0871                          L$1072:
0871    55 75 6D 6C 00                                  Uuml.
0876                          L$1073:
0876    DC 00                                           ..
0878                          L$1074:
0878    59 61 63 75 74 65 00                            Yacute.
087F                          L$1075:
087F    DD 00                                           ..
0881                          L$1076:
0881    54 48 4F 52 4E 00                               THORN.
0887                          L$1077:
0887    DE 00                                           ..
0889                          L$1078:
0889    73 7A 6C 69 67 00                               szlig.
088F                          L$1079:
088F    DF 00                                           ..
0891                          L$1080:
0891    61 67 72 61 76 65 00                            agrave.
0898                          L$1081:
0898    E0 00                                           ..
089A                          L$1082:
089A    61 61 63 75 74 65 00                            aacute.
08A1                          L$1083:
08A1    E1 00                                           ..
08A3                          L$1084:
08A3    61 63 69 72 63 00                               acirc.
08A9                          L$1085:
08A9    E2 00                                           ..
08AB                          L$1086:
08AB    61 74 69 6C 64 65 00                            atilde.
08B2                          L$1087:
08B2    E3 00                                           ..
08B4                          L$1088:
08B4    61 75 6D 6C 00                                  auml.
08B9                          L$1089:
08B9    E4 00                                           ..
08BB                          L$1090:
08BB    61 72 69 6E 67 00                               aring.
08C1                          L$1091:
08C1    E5 00                                           ..
08C3                          L$1092:
08C3    61 65 6C 69 67 00                               aelig.
08C9                          L$1093:
08C9    E6 00                                           ..
08CB                          L$1094:
08CB    63 63 65 64 69 6C 00                            ccedil.
08D2                          L$1095:
08D2    E7 00                                           ..
08D4                          L$1096:
08D4    65 67 72 61 76 65 00                            egrave.
08DB                          L$1097:
08DB    E8 00                                           ..
08DD                          L$1098:
08DD    65 61 63 75 74 65 00                            eacute.
08E4                          L$1099:
08E4    E9 00                                           ..
08E6                          L$1100:
08E6    65 63 69 72 63 00                               ecirc.
08EC                          L$1101:
08EC    EA 00                                           ..
08EE                          L$1102:
08EE    65 75 6D 6C 00                                  euml.
08F3                          L$1103:
08F3    EB 00                                           ..
08F5                          L$1104:
08F5    69 67 72 61 76 65 00                            igrave.
08FC                          L$1105:
08FC    EC 00                                           ..
08FE                          L$1106:
08FE    69 61 63 75 74 65 00                            iacute.
0905                          L$1107:
0905    ED 00                                           ..
0907                          L$1108:
0907    69 63 69 72 63 00                               icirc.
090D                          L$1109:
090D    EE 00                                           ..
090F                          L$1110:
090F    69 75 6D 6C 00                                  iuml.
0914                          L$1111:
0914    EF 00                                           ..
0916                          L$1112:
0916    65 74 68 00                                     eth.
091A                          L$1113:
091A    F0 00                                           ..
091C                          L$1114:
091C    6E 74 69 6C 64 65 00                            ntilde.
0923                          L$1115:
0923    F1 00                                           ..
0925                          L$1116:
0925    6F 67 72 61 76 65 00                            ograve.
092C                          L$1117:
092C    F2 00                                           ..
092E                          L$1118:
092E    6F 61 63 75 74 65 00                            oacute.
0935                          L$1119:
0935    F3 00                                           ..
0937                          L$1120:
0937    6F 63 69 72 63 00                               ocirc.
093D                          L$1121:
093D    F4 00                                           ..
093F                          L$1122:
093F    6F 74 69 6C 64 65 00                            otilde.
0946                          L$1123:
0946    F5 00                                           ..
0948                          L$1124:
0948    6F 75 6D 6C 00                                  ouml.
094D                          L$1125:
094D    F6 00                                           ..
094F                          L$1126:
094F    64 69 76 69 64 65 00                            divide.
0956                          L$1127:
0956    F7 00                                           ..
0958                          L$1128:
0958    6F 73 6C 61 73 68 00                            oslash.
095F                          L$1129:
095F    F8 00                                           ..
0961                          L$1130:
0961    75 67 72 61 76 65 00                            ugrave.
0968                          L$1131:
0968    F9 00                                           ..
096A                          L$1132:
096A    75 61 63 75 74 65 00                            uacute.
0971                          L$1133:
0971    FA 00                                           ..
0973                          L$1134:
0973    75 63 69 72 63 00                               ucirc.
0979                          L$1135:
0979    FB 00                                           ..
097B                          L$1136:
097B    75 75 6D 6C 00                                  uuml.
0980                          L$1137:
0980    FC 00                                           ..
0982                          L$1138:
0982    79 61 63 75 74 65 00                            yacute.
0989                          L$1139:
0989    FD 00                                           ..
098B                          L$1140:
098B    74 68 6F 72 6E 00                               thorn.
0991                          L$1141:
0991    FE 00                                           ..
0993                          L$1142:
0993    79 75 6D 6C 00                                  yuml.
0998                          L$1143:
0998    FF 00                                           ..
099A                          L$1144:
099A    62 6C 61 63 6B 00                               black.
09A0                          L$1145:
09A0    77 68 69 74 65 00                               white.
09A6                          L$1146:
09A6    67 72 61 79 00                                  gray.
09AB                          L$1147:
09AB    67 72 65 79 00                                  grey.
09B0                          L$1148:
09B0    73 69 6C 76 65 72 00                            silver.
09B7                          L$1149:
09B7    72 65 64 00                                     red.
09BB                          L$1150:
09BB    6D 61 72 6F 6F 6E 00                            maroon.
09C2                          L$1151:
09C2    79 65 6C 6C 6F 77 00                            yellow.
09C9                          L$1152:
09C9    6F 6C 69 76 65 00                               olive.
09CF                          L$1153:
09CF    6C 69 6D 65 00                                  lime.
09D4                          L$1154:
09D4    67 72 65 65 6E 00                               green.
09DA                          L$1155:
09DA    61 71 75 61 00                                  aqua.
09DF                          L$1156:
09DF    74 65 61 6C 00                                  teal.
09E4                          L$1157:
09E4    62 6C 75 65 00                                  blue.
09E9                          L$1158:
09E9    6E 61 76 79 00                                  navy.
09EE                          L$1159:
09EE    66 75 63 68 73 69 61 00                         fuchsia.
09F6                          L$1160:
09F6    70 75 72 70 6C 65 00                            purple.
09FD                          L$1161:
09FD    6F 72 61 6E 67 65 00                            orange.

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
0012    75 04                     JNE         L$1162 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$1163 
0018                          L$1162:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 12 00                  MOV         AX,0x0012 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$1164 
0026                          L$1163:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$1164:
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
0012    75 04                     JNE         L$1165 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$1166 
0018                          L$1165:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$1167 
0026                          L$1166:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$1167:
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
0012    75 04                     JNE         L$1168 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$1169 
0018                          L$1168:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$1170 
0026                          L$1169:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$1170:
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
			Parser_TEXT		00001727
bool far AttributeParser::Parse()
			Parser_TEXT		000014ED
bool far HTMLParser::IsWhiteSpace( char )
			Parser_TEXT		00000EED
bool far HTMLParser::SetContentType( char const far * )
			Parser_TEXT		000018AF
char const far * far ampersandEscapeSequences[]
			_DATA			00000900
char const far * far HTMLParser::GetUnicodeString( int )
			Parser_TEXT		00000C0A
char far AttributeParser::attributeStringBuffer[]
			_BSS			00000008
char unsigned far HTMLParser::ParseColourCode( char const far * )
			Parser_TEXT		0000174E
far AttributeParser::AttributeParser( char const far *, bool )
			Parser_TEXT		0000149C
far HTMLParser::HTMLParser( Page far & )
			Parser_TEXT		00000000
HTMLParseContext far * far HTMLParser::FindContextInStack( Node::Type )
			Parser_TEXT		000000EE
NamedColour far namedColours[]
			_DATA			00000C38
TextEncodingPage far ISO_8859_1_Encoding
			_DATA			00000700
TextEncodingPage far ISO_8859_2_Encoding
			_DATA			00000500
TextEncodingPage far UTF8_Latin1Supplement
			_DATA			00000100
TextEncodingPage far UTF8_LatinExtendedA
			_DATA			00000300
void far HTMLParser::AppendTextBuffer( char )
			Parser_TEXT		00000420
void far HTMLParser::EmitImage( Image far *, int, int )
			Parser_TEXT		0000058E
void far HTMLParser::EmitNode( Node far * )
			Parser_TEXT		0000046F
void far HTMLParser::EmitText( char const far * )
			Parser_TEXT		00000450
void far HTMLParser::Finish()
			Parser_TEXT		00000352
void far HTMLParser::FlushTextBuffer()
			Parser_TEXT		000005C8
void far HTMLParser::Parse( char far *, int unsigned )
			Parser_TEXT		00000F1E
void far HTMLParser::ParseChar( char )
			Parser_TEXT		000011BC
void far HTMLParser::PopContext( HTMLTagHandler const far * )
			Parser_TEXT		0000028B
void far HTMLParser::PopPreFormatted()
			Parser_TEXT		000011AA
void far HTMLParser::PushContext( Node far *, HTMLTagHandler const far * )
			Parser_TEXT		0000013F
void far HTMLParser::PushPreFormatted()
			Parser_TEXT		0000119F
void far HTMLParser::ReplaceAmpersandEscapeSequences( char far *, bool )
			Parser_TEXT		00000C94
void far HTMLParser::Reset()
			Parser_TEXT		0000006B
void far HTMLParser::SetTextEncoding( TextEncoding::Type )
			Parser_TEXT		0000118F
void far HTMLParser::UnwindContextStack()
			Parser_TEXT		000003E3
void far HTMLParser::Write( char const far * )
			Parser_TEXT		00000F03
