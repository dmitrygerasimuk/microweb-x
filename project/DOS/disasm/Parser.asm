Module: F:\DOS\MICROWEB\dev\src\Parser.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Parser_TEXT BYTE USE16 00001B36 bytes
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
0340    B8 00 00                  MOV         AX,offset L$327 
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
0368    B8 25 00                  MOV         AX,offset L$328 
036B    50                        PUSH        AX 
036C    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0371    83 C4 08                  ADD         SP,0x0008 
0374    89 D8                     MOV         AX,BX 
0376    0E                        PUSH        CS 
0377    E8 00 00                  CALL        void far HTMLParser::FlushTextBuffer() 
037A    B8 00 00                  MOV         AX,Parser_DATA2 
037D    50                        PUSH        AX 
037E    B8 4F 00                  MOV         AX,offset L$329 
0381    50                        PUSH        AX 
0382    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0387    83 C4 04                  ADD         SP,0x0004 
038A    8E D9                     MOV         DS,CX 
038C    C6 47 04 05               MOV         byte ptr 0x4[BX],0x05 
0390    B8 00 00                  MOV         AX,Parser_DATA2 
0393    50                        PUSH        AX 
0394    B8 6A 00                  MOV         AX,offset L$330 
0397    50                        PUSH        AX 
0398    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
039D    83 C4 04                  ADD         SP,0x0004 
03A0    8E D9                     MOV         DS,CX 
03A2    8B 07                     MOV         AX,word ptr [BX] 
03A4    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
03A7    9A 00 00 00 00            CALL        void far Layout::MarkParsingComplete() 
03AC    B8 00 00                  MOV         AX,Parser_DATA2 
03AF    50                        PUSH        AX 
03B0    B8 8F 00                  MOV         AX,offset L$331 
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
03D4    B8 B2 00                  MOV         AX,offset L$332 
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
0803    BB CA 00                  MOV         BX,offset L$333 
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
08A1    BB D1 00                  MOV         BX,offset L$334 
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
08D8    BB D7 00                  MOV         BX,offset L$335 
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
08F7    BB DE 00                  MOV         BX,offset L$336 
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
0914    BB E3 00                  MOV         BX,offset L$337 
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
094C    BB E9 00                  MOV         BX,offset L$338 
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
09E2    BB EE 00                  MOV         BX,offset L$339 
09E5    B9 00 00                  MOV         CX,Parser_DATA2 
09E8    9A 00 00 00 00            CALL        stricmp_ 
09ED    85 C0                     TEST        AX,AX 
09EF    74 13                     JE          L$91 
09F1    BB F4 00                  MOV         BX,offset L$340 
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
0A17    BB F9 00                  MOV         BX,offset L$341 
0A1A    B9 00 00                  MOV         CX,Parser_DATA2 
0A1D    9A 00 00 00 00            CALL        stricmp_ 
0A22    85 C0                     TEST        AX,AX 
0A24    74 DE                     JE          L$91 
0A26    BB 04 01                  MOV         BX,offset L$342 
0A29    EB C9                     JMP         L$90 
0A2B                          bool far IsLatin2Charset( char const far * ):
0A2B    53                        PUSH        BX 
0A2C    51                        PUSH        CX 
0A2D    56                        PUSH        SI 
0A2E    57                        PUSH        DI 
0A2F    89 C7                     MOV         DI,AX 
0A31    89 D6                     MOV         SI,DX 
0A33    BB 11 01                  MOV         BX,offset L$343 
0A36    B9 00 00                  MOV         CX,Parser_DATA2 
0A39    9A 00 00 00 00            CALL        stricmp_ 
0A3E    85 C0                     TEST        AX,AX 
0A40    74 C2                     JE          L$91 
0A42    BB 1C 01                  MOV         BX,offset L$344 
0A45    EB AD                     JMP         L$90 
0A47                          bool far IsCP1251Charset( char const far * ):
0A47    53                        PUSH        BX 
0A48    51                        PUSH        CX 
0A49    56                        PUSH        SI 
0A4A    57                        PUSH        DI 
0A4B    89 C7                     MOV         DI,AX 
0A4D    89 D6                     MOV         SI,DX 
0A4F    BB 29 01                  MOV         BX,offset L$345 
0A52    B9 00 00                  MOV         CX,Parser_DATA2 
0A55    9A 00 00 00 00            CALL        stricmp_ 
0A5A    85 C0                     TEST        AX,AX 
0A5C    74 A6                     JE          L$91 
0A5E    BB 36 01                  MOV         BX,offset L$346 
0A61    B9 00 00                  MOV         CX,Parser_DATA2 
0A64    89 F8                     MOV         AX,DI 
0A66    89 F2                     MOV         DX,SI 
0A68    9A 00 00 00 00            CALL        stricmp_ 
0A6D    85 C0                     TEST        AX,AX 
0A6F    74 93                     JE          L$91 
0A71    BB 3D 01                  MOV         BX,offset L$347 
0A74    E9 7D FF                  JMP         L$90 
0A77                          bool far IsCP866Charset( char const far * ):
0A77    53                        PUSH        BX 
0A78    51                        PUSH        CX 
0A79    56                        PUSH        SI 
0A7A    57                        PUSH        DI 
0A7B    89 C7                     MOV         DI,AX 
0A7D    89 D6                     MOV         SI,DX 
0A7F    BB 45 01                  MOV         BX,offset L$348 
0A82    B9 00 00                  MOV         CX,Parser_DATA2 
0A85    9A 00 00 00 00            CALL        stricmp_ 
0A8A    85 C0                     TEST        AX,AX 
0A8C    75 03                     JNE         L$95 
0A8E                          L$94:
0A8E    E9 73 FF                  JMP         L$91 
0A91                          L$95:
0A91    BB 4B 01                  MOV         BX,offset L$349 
0A94    B9 00 00                  MOV         CX,Parser_DATA2 
0A97    89 F8                     MOV         AX,DI 
0A99    89 F2                     MOV         DX,SI 
0A9B    9A 00 00 00 00            CALL        stricmp_ 
0AA0    85 C0                     TEST        AX,AX 
0AA2    74 EA                     JE          L$94 
0AA4    BB 52 01                  MOV         BX,offset L$350 
0AA7    B9 00 00                  MOV         CX,Parser_DATA2 
0AAA    89 F8                     MOV         AX,DI 
0AAC    89 F2                     MOV         DX,SI 
0AAE    9A 00 00 00 00            CALL        stricmp_ 
0AB3    85 C0                     TEST        AX,AX 
0AB5    74 D7                     JE          L$94 
0AB7    BB 59 01                  MOV         BX,offset L$351 
0ABA    E9 37 FF                  JMP         L$90 
0ABD                          char const far * far GetCyrillicTransliteration( int ):
0ABD    53                        PUSH        BX 
0ABE    3D 01 04                  CMP         AX,0x0401 
0AC1    75 08                     JNE         L$97 
0AC3    B8 EB 01                  MOV         AX,offset L$416 
0AC6                          L$96:
0AC6    BA 00 00                  MOV         DX,Parser_DATA2 
0AC9    5B                        POP         BX 
0ACA    C3                        RET         
0ACB                          L$97:
0ACB    3D 51 04                  CMP         AX,0x0451 
0ACE    75 05                     JNE         L$98 
0AD0    B8 EE 01                  MOV         AX,offset L$417 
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
0BA0    B8 F1 01                  MOV         AX,offset L$418 
0BA3    EB 22                     JMP         L$117 
0BA5                          L$113:
0BA5    3C B8                     CMP         AL,0xb8 
0BA7    75 05                     JNE         L$114 
0BA9    B8 F4 01                  MOV         AX,offset L$419 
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
0BC4    B8 F7 01                  MOV         AX,offset L$420 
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
0BF9    B8 F9 01                  MOV         AX,offset L$421 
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
0C88    B8 FB 01                  MOV         AX,offset L$422 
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
115E    BB FD 01                  MOV         BX,offset L$423 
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
133A    BB 18 02                  MOV         BX,offset L$424 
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
174E                          int far HexDigitValue( char ):
174E    3C 30                     CMP         AL,0x30 
1750    72 0A                     JB          L$284 
1752    3C 39                     CMP         AL,0x39 
1754    77 06                     JA          L$284 
1756    30 E4                     XOR         AH,AH 
1758    2D 30 00                  SUB         AX,0x0030 
175B    C3                        RET         
175C                          L$284:
175C    3C 61                     CMP         AL,0x61 
175E    72 0A                     JB          L$285 
1760    3C 66                     CMP         AL,0x66 
1762    77 06                     JA          L$285 
1764    30 E4                     XOR         AH,AH 
1766    2D 57 00                  SUB         AX,0x0057 
1769    C3                        RET         
176A                          L$285:
176A    3C 41                     CMP         AL,0x41 
176C    72 0A                     JB          L$286 
176E    3C 46                     CMP         AL,0x46 
1770    77 06                     JA          L$286 
1772    30 E4                     XOR         AH,AH 
1774    2D 37 00                  SUB         AX,0x0037 
1777    C3                        RET         
1778                          L$286:
1778    B8 FF FF                  MOV         AX,0xffff 
177B    C3                        RET         
177C                          bool far ParseHexByte( char const far *, char unsigned far & ):
177C    56                        PUSH        SI 
177D    57                        PUSH        DI 
177E    55                        PUSH        BP 
177F    89 E5                     MOV         BP,SP 
1781    50                        PUSH        AX 
1782    50                        PUSH        AX 
1783    89 C6                     MOV         SI,AX 
1785    89 D7                     MOV         DI,DX 
1787    89 4E FC                  MOV         word ptr -0x4[BP],CX 
178A    8E DA                     MOV         DS,DX 
178C    8A 04                     MOV         AL,byte ptr [SI] 
178E    30 E4                     XOR         AH,AH 
1790    E8 00 00                  CALL        int far HexDigitValue( char ) 
1793    89 C2                     MOV         DX,AX 
1795    8E DF                     MOV         DS,DI 
1797    8A 44 01                  MOV         AL,byte ptr 0x1[SI] 
179A    30 E4                     XOR         AH,AH 
179C    E8 00 00                  CALL        int far HexDigitValue( char ) 
179F    89 46 FE                  MOV         word ptr -0x2[BP],AX 
17A2    85 D2                     TEST        DX,DX 
17A4    7C 04                     JL          L$287 
17A6    85 C0                     TEST        AX,AX 
17A8    7D 04                     JGE         L$288 
17AA                          L$287:
17AA    30 C0                     XOR         AL,AL 
17AC    EB 12                     JMP         L$289 
17AE                          L$288:
17AE    B1 04                     MOV         CL,0x04 
17B0    88 D0                     MOV         AL,DL 
17B2    D2 E0                     SHL         AL,CL 
17B4    8A 66 FE                  MOV         AH,byte ptr -0x2[BP] 
17B7    08 C4                     OR          AH,AL 
17B9    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
17BC    88 27                     MOV         byte ptr [BX],AH 
17BE    B0 01                     MOV         AL,0x01 
17C0                          L$289:
17C0    89 EC                     MOV         SP,BP 
17C2    5D                        POP         BP 
17C3    5F                        POP         DI 
17C4    5E                        POP         SI 
17C5    C3                        RET         
17C6                          bool far ParseHexNibble( char const far *, char unsigned far & ):
17C6    56                        PUSH        SI 
17C7    57                        PUSH        DI 
17C8    89 C6                     MOV         SI,AX 
17CA    8E DA                     MOV         DS,DX 
17CC    89 CF                     MOV         DI,CX 
17CE    8A 04                     MOV         AL,byte ptr [SI] 
17D0    30 E4                     XOR         AH,AH 
17D2    E8 00 00                  CALL        int far HexDigitValue( char ) 
17D5    89 C2                     MOV         DX,AX 
17D7    85 C0                     TEST        AX,AX 
17D9    7D 05                     JGE         L$290 
17DB    30 C0                     XOR         AL,AL 
17DD    5F                        POP         DI 
17DE    5E                        POP         SI 
17DF    C3                        RET         
17E0                          L$290:
17E0    B1 04                     MOV         CL,0x04 
17E2    D2 E0                     SHL         AL,CL 
17E4    08 C2                     OR          DL,AL 
17E6    8E DF                     MOV         DS,DI 
17E8    88 17                     MOV         byte ptr [BX],DL 
17EA    B0 01                     MOV         AL,0x01 
17EC    5F                        POP         DI 
17ED    5E                        POP         SI 
17EE    C3                        RET         

Routine Size: 200 bytes,    Routine Base: Parser_TEXT + 1727

17EF                          char unsigned far HTMLParser::ParseColourCode( char const far * ):
17EF    53                        PUSH        BX 
17F0    51                        PUSH        CX 
17F1    56                        PUSH        SI 
17F2    57                        PUSH        DI 
17F3    55                        PUSH        BP 
17F4    89 E5                     MOV         BP,SP 
17F6    83 EC 0A                  SUB         SP,0x000a 
17F9    89 C6                     MOV         SI,AX 
17FB    89 56 F8                  MOV         word ptr -0x8[BP],DX 
17FE    8E DA                     MOV         DS,DX 
1800    80 3C 23                  CMP         byte ptr [SI],0x23 
1803    75 49                     JNE         L$292 
1805    30 C0                     XOR         AL,AL 
1807    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
180A    88 46 FA                  MOV         byte ptr -0x6[BP],AL 
180D    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
1810    8D 44 01                  LEA         AX,0x1[SI] 
1813    9A 00 00 00 00            CALL        strlen_ 
1818    3D 06 00                  CMP         AX,0x0006 
181B    74 05                     JE          L$291 
181D    3D 08 00                  CMP         AX,0x0008 
1820    75 2F                     JNE         L$293 
1822                          L$291:
1822    8D 44 01                  LEA         AX,0x1[SI] 
1825    8C D1                     MOV         CX,SS 
1827    8D 5E FC                  LEA         BX,-0x4[BP] 
182A    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
182D    E8 00 00                  CALL        bool far ParseHexByte( char const far *, char unsigned far & ) 
1830    8D 44 03                  LEA         AX,0x3[SI] 
1833    8C D1                     MOV         CX,SS 
1835    8D 5E FA                  LEA         BX,-0x6[BP] 
1838    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
183B    E8 00 00                  CALL        bool far ParseHexByte( char const far *, char unsigned far & ) 
183E    8D 44 05                  LEA         AX,0x5[SI] 
1841    8C D1                     MOV         CX,SS 
1843    8D 5E FE                  LEA         BX,-0x2[BP] 
1846    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1849    E8 00 00                  CALL        bool far ParseHexByte( char const far *, char unsigned far & ) 
184C    EB 37                     JMP         L$295 
184E                          L$292:
184E    E9 93 00                  JMP         L$300 
1851                          L$293:
1851    3D 03 00                  CMP         AX,0x0003 
1854    74 05                     JE          L$294 
1856    3D 04 00                  CMP         AX,0x0004 
1859    75 2A                     JNE         L$295 
185B                          L$294:
185B    8D 44 01                  LEA         AX,0x1[SI] 
185E    8C D1                     MOV         CX,SS 
1860    8D 5E FC                  LEA         BX,-0x4[BP] 
1863    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1866    E8 00 00                  CALL        bool far ParseHexNibble( char const far *, char unsigned far & ) 
1869    8D 44 02                  LEA         AX,0x2[SI] 
186C    8C D1                     MOV         CX,SS 
186E    8D 5E FA                  LEA         BX,-0x6[BP] 
1871    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1874    E8 00 00                  CALL        bool far ParseHexNibble( char const far *, char unsigned far & ) 
1877    8D 44 03                  LEA         AX,0x3[SI] 
187A    8C D1                     MOV         CX,SS 
187C    8D 5E FE                  LEA         BX,-0x2[BP] 
187F    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
1882    E8 00 00                  CALL        bool far ParseHexNibble( char const far *, char unsigned far & ) 
1885                          L$295:
1885    36 C5 36 00 00            LDS         SI,dword ptr SS:VideoDriver far * far Platform::video 
188A    8B 54 0C                  MOV         DX,word ptr 0xc[SI] 
188D    8B 44 0E                  MOV         AX,word ptr 0xe[SI] 
1890    85 C0                     TEST        AX,AX 
1892    75 04                     JNE         L$296 
1894    85 D2                     TEST        DX,DX 
1896    74 2B                     JE          L$298 
1898                          L$296:
1898    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
189B    24 E0                     AND         AL,0xe0 
189D    30 E4                     XOR         AH,AH 
189F    B1 03                     MOV         CL,0x03 
18A1    89 C2                     MOV         DX,AX 
18A3    D3 FA                     SAR         DX,CL 
18A5    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
18A8    24 E0                     AND         AL,0xe0 
18AA    09 C2                     OR          DX,AX 
18AC    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
18AF    24 C0                     AND         AL,0xc0 
18B1    B1 06                     MOV         CL,0x06 
18B3    D3 F8                     SAR         AX,CL 
18B5    09 C2                     OR          DX,AX 
18B7    C5 5C 0C                  LDS         BX,dword ptr 0xc[SI] 
18BA    89 DE                     MOV         SI,BX 
18BC    01 D6                     ADD         SI,DX 
18BE                          L$297:
18BE    8A 04                     MOV         AL,byte ptr [SI] 
18C0    E9 23 E8                  JMP         L$1 
18C3                          L$298:
18C3    8A 56 FC                  MOV         DL,byte ptr -0x4[BP] 
18C6    30 F6                     XOR         DH,DH 
18C8    8A 46 FA                  MOV         AL,byte ptr -0x6[BP] 
18CB    30 E4                     XOR         AH,AH 
18CD    01 C2                     ADD         DX,AX 
18CF    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
18D2    01 D0                     ADD         AX,DX 
18D4    3D 7D 01                  CMP         AX,0x017d 
18D7    7E 06                     JLE         L$299 
18D9    B8 01 00                  MOV         AX,0x0001 
18DC    E9 07 E8                  JMP         L$1 
18DF                          L$299:
18DF    31 C0                     XOR         AX,AX 
18E1    E9 02 E8                  JMP         L$1 
18E4                          L$300:
18E4    C7 46 F6 00 00            MOV         word ptr -0xa[BP],0x0000 
18E9    EB 09                     JMP         L$302 
18EB                          L$301:
18EB    FF 46 F6                  INC         word ptr -0xa[BP] 
18EE    83 7E F6 12               CMP         word ptr -0xa[BP],0x0012 
18F2    73 4B                     JAE         L$305 
18F4                          L$302:
18F4    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
18F7    BA 06 00                  MOV         DX,0x0006 
18FA    F7 EA                     IMUL        DX 
18FC    89 C7                     MOV         DI,AX 
18FE    36 8B 85 00 00            MOV         AX,word ptr SS:NamedColour far namedColours[][DI] 
1903    36 8B 95 02 00            MOV         DX,word ptr SS:NamedColour far namedColours[]+0x2[DI] 
1908    89 F3                     MOV         BX,SI 
190A    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
190D    9A 00 00 00 00            CALL        stricmp_ 
1912    85 C0                     TEST        AX,AX 
1914    75 D5                     JNE         L$301 
1916    36 8A 85 04 00            MOV         AL,byte ptr SS:NamedColour far namedColours[]+0x4[DI] 
191B    36 C5 36 00 00            LDS         SI,dword ptr SS:VideoDriver far * far Platform::video 
1920    8B 5C 0C                  MOV         BX,word ptr 0xc[SI] 
1923    8B 54 0E                  MOV         DX,word ptr 0xe[SI] 
1926    85 D2                     TEST        DX,DX 
1928    75 04                     JNE         L$303 
192A    85 DB                     TEST        BX,BX 
192C    74 08                     JE          L$304 
192E                          L$303:
192E    8E DA                     MOV         DS,DX 
1930    89 DE                     MOV         SI,BX 
1932    01 C6                     ADD         SI,AX 
1934    EB 88                     JMP         L$297 
1936                          L$304:
1936    A8 DA                     TEST        AL,0xda 
1938    74 05                     JE          L$305 
193A    B0 01                     MOV         AL,0x01 
193C    E9 A7 E7                  JMP         L$1 
193F                          L$305:
193F    30 C0                     XOR         AL,AL 
1941    E9 A2 E7                  JMP         L$1 

Routine Size: 341 bytes,    Routine Base: Parser_TEXT + 17EF

1944                          bool far HTMLParser::SetContentType( char const far * ):
1944    56                        PUSH        SI 
1945    57                        PUSH        DI 
1946    55                        PUSH        BP 
1947    89 E5                     MOV         BP,SP 
1949    83 EC 1E                  SUB         SP,0x001e 
194C    89 C6                     MOV         SI,AX 
194E    89 56 FC                  MOV         word ptr -0x4[BP],DX 
1951    89 DF                     MOV         DI,BX 
1953    89 4E F6                  MOV         word ptr -0xa[BP],CX 
1956    B8 01 00                  MOV         AX,0x0001 
1959    50                        PUSH        AX 
195A    8C D2                     MOV         DX,SS 
195C    8D 46 E2                  LEA         AX,-0x1e[BP] 
195F    0E                        PUSH        CS 
1960    E8 00 00                  CALL        far AttributeParser::AttributeParser( char const far *, bool ) 
1963    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
1967    89 F8                     MOV         AX,DI 
1969    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
196C    9A 00 00 00 00            CALL        strlen_ 
1971    85 C0                     TEST        AX,AX 
1973    74 60                     JE          L$310 
1975                          L$306:
1975    8C D2                     MOV         DX,SS 
1977    8D 46 E2                  LEA         AX,-0x1e[BP] 
197A    0E                        PUSH        CS 
197B    E8 00 00                  CALL        bool far AttributeParser::Parse() 
197E    84 C0                     TEST        AL,AL 
1980    74 68                     JE          L$312 
1982    BB 20 02                  MOV         BX,offset L$425 
1985    B9 00 00                  MOV         CX,Parser_DATA2 
1988    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
198B    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
198E    9A 00 00 00 00            CALL        stricmp_ 
1993    85 C0                     TEST        AX,AX 
1995    75 6B                     JNE         L$316 
1997    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
199A    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
199D    E8 00 00                  CALL        bool far IsUTF8Charset( char const far * ) 
19A0    84 C0                     TEST        AL,AL 
19A2    74 0D                     JE          L$308 
19A4    31 DB                     XOR         BX,BX 
19A6                          L$307:
19A6    89 F0                     MOV         AX,SI 
19A8    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
19AB    0E                        PUSH        CS 
19AC    E8 00 00                  CALL        void far HTMLParser::SetTextEncoding( TextEncoding::Type ) 
19AF    EB C4                     JMP         L$306 
19B1                          L$308:
19B1    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
19B4    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
19B7    E8 00 00                  CALL        bool far IsLatin1Charset( char const far * ) 
19BA    84 C0                     TEST        AL,AL 
19BC    74 05                     JE          L$309 
19BE    BB 01 00                  MOV         BX,0x0001 
19C1    EB E3                     JMP         L$307 
19C3                          L$309:
19C3    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
19C6    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
19C9    E8 00 00                  CALL        bool far IsLatin2Charset( char const far * ) 
19CC    84 C0                     TEST        AL,AL 
19CE    74 08                     JE          L$311 
19D0    BB 02 00                  MOV         BX,0x0002 
19D3    EB D1                     JMP         L$307 
19D5                          L$310:
19D5    E9 5A 01                  JMP         L$326 
19D8                          L$311:
19D8    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
19DB    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
19DE    E8 00 00                  CALL        bool far IsCP1251Charset( char const far * ) 
19E1    84 C0                     TEST        AL,AL 
19E3    74 08                     JE          L$313 
19E5    BB 03 00                  MOV         BX,0x0003 
19E8    EB BC                     JMP         L$307 
19EA                          L$312:
19EA    E9 3B 01                  JMP         L$324 
19ED                          L$313:
19ED    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
19F0    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
19F3    E8 00 00                  CALL        bool far IsCP866Charset( char const far * ) 
19F6    84 C0                     TEST        AL,AL 
19F8    75 03                     JNE         L$315 
19FA                          L$314:
19FA    E9 78 FF                  JMP         L$306 
19FD                          L$315:
19FD    BB 04 00                  MOV         BX,0x0004 
1A00    EB A4                     JMP         L$307 
1A02                          L$316:
1A02    BB 28 02                  MOV         BX,offset L$426 
1A05    B9 00 00                  MOV         CX,Parser_DATA2 
1A08    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1A0B    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1A0E    9A 00 00 00 00            CALL        stricmp_ 
1A13    85 C0                     TEST        AX,AX 
1A15    75 34                     JNE         L$317 
1A17    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
1A1B    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1A1E    C6 44 04 06               MOV         byte ptr 0x4[SI],0x06 
1A22    50                        PUSH        AX 
1A23    50                        PUSH        AX 
1A24    31 C9                     XOR         CX,CX 
1A26    BB 08 00                  MOV         BX,0x0008 
1A29    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1A2C    8C D2                     MOV         DX,SS 
1A2E    9A 00 00 00 00            CALL        StyleNode::Data far * far StyleNode::ConstructFontStyle( Allocator far &, FontStyle::Type, int ) 
1A33    89 C3                     MOV         BX,AX 
1A35    89 D1                     MOV         CX,DX 
1A37    89 F0                     MOV         AX,SI 
1A39    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1A3C    0E                        PUSH        CS 
1A3D    E8 00 00                  CALL        void far HTMLParser::PushContext( Node far *, HTMLTagHandler const far * ) 
1A40    89 F0                     MOV         AX,SI 
1A42    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1A45    0E                        PUSH        CS 
1A46    E8 00 00                  CALL        void far HTMLParser::PushPreFormatted() 
1A49    EB AF                     JMP         L$314 
1A4B                          L$317:
1A4B    BB 33 02                  MOV         BX,offset L$427 
1A4E    B9 00 00                  MOV         CX,Parser_DATA2 
1A51    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1A54    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1A57    9A 00 00 00 00            CALL        stricmp_ 
1A5C    85 C0                     TEST        AX,AX 
1A5E    74 2D                     JE          L$318 
1A60    BB 3D 02                  MOV         BX,offset L$428 
1A63    B9 00 00                  MOV         CX,Parser_DATA2 
1A66    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1A69    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1A6C    9A 00 00 00 00            CALL        stricmp_ 
1A71    85 C0                     TEST        AX,AX 
1A73    74 18                     JE          L$318 
1A75    BB 47 02                  MOV         BX,offset L$429 
1A78    B9 00 00                  MOV         CX,Parser_DATA2 
1A7B    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1A7E    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1A81    9A 00 00 00 00            CALL        stricmp_ 
1A86    85 C0                     TEST        AX,AX 
1A88    74 03                     JE          L$318 
1A8A    E9 7D 00                  JMP         L$321 
1A8D                          L$318:
1A8D    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
1A91    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1A94    8C D2                     MOV         DX,SS 
1A96    9A 00 00 00 00            CALL        ImageNode::Data far * far ImageNode::Construct( Allocator far & ) 
1A9B    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1A9E    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1AA1    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1AA4    8B 04                     MOV         AX,word ptr [SI] 
1AA6    8B 4C 02                  MOV         CX,word ptr 0x2[SI] 
1AA9    05 42 00                  ADD         AX,0x0042 
1AAC    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1AAF    36 8B 3E 00 00            MOV         DI,word ptr SS:LinearAllocator far MemoryManager::pageAllocator 
1AB4    36 A1 02 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x2 
1AB8    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1ABB    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1ABE    89 CA                     MOV         DX,CX 
1AC0    9A 00 00 00 00            CALL        strlen_ 
1AC5    89 C3                     MOV         BX,AX 
1AC7    43                        INC         BX 
1AC8    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
1ACB    8C D2                     MOV         DX,SS 
1ACD    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
1AD0    FF 1D                     CALL        dword ptr [DI] 
1AD2    89 C7                     MOV         DI,AX 
1AD4    89 56 F0                  MOV         word ptr -0x10[BP],DX 
1AD7    85 D2                     TEST        DX,DX 
1AD9    75 04                     JNE         L$319 
1ADB    85 C0                     TEST        AX,AX 
1ADD    74 08                     JE          L$320 
1ADF                          L$319:
1ADF    8B 5E F4                  MOV         BX,word ptr -0xc[BP] 
1AE2    9A 00 00 00 00            CALL        strcpy_ 
1AE7                          L$320:
1AE7    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
1AEA    89 7F 2A                  MOV         word ptr 0x2a[BX],DI 
1AED    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1AF0    89 47 2C                  MOV         word ptr 0x2c[BX],AX 
1AF3    8C D9                     MOV         CX,DS 
1AF5    89 F0                     MOV         AX,SI 
1AF7    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1AFA    0E                        PUSH        CS 
1AFB    E8 00 00                  CALL        void far HTMLParser::EmitNode( Node far * ) 
1AFE    89 F0                     MOV         AX,SI 
1B00    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1B03    0E                        PUSH        CS 
1B04    E8 00 00                  CALL        void far HTMLParser::Finish() 
1B07    E9 6B FE                  JMP         L$306 
1B0A                          L$321:
1B0A    BB 52 02                  MOV         BX,offset L$430 
1B0D    B9 00 00                  MOV         CX,Parser_DATA2 
1B10    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1B13    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1B16    9A 00 00 00 00            CALL        stricmp_ 
1B1B    85 C0                     TEST        AX,AX 
1B1D    74 03                     JE          L$323 
1B1F                          L$322:
1B1F    E9 53 FE                  JMP         L$306 
1B22                          L$323:
1B22    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
1B26    EB F7                     JMP         L$322 
1B28                          L$324:
1B28    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1B2B    84 C0                     TEST        AL,AL 
1B2D    75 03                     JNE         L$326 
1B2F                          L$325:
1B2F    E9 1A E8                  JMP         L$27 
1B32                          L$326:
1B32    B0 01                     MOV         AL,0x01 
1B34    EB F9                     JMP         L$325 

Routine Size: 498 bytes,    Routine Base: Parser_TEXT + 1944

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
			089B 197C 
bool far IsCP1251Charset( char const far * )
			19DF 
bool far IsCP866Charset( char const far * )
			19F4 
bool far IsLatin1Charset( char const far * )
			19B8 
bool far IsLatin2Charset( char const far * )
			19CA 
bool far IsUTF8Charset( char const far * )
			199E 
bool far ParseHexByte( char const far *, char unsigned far & )
			182E 183C 184A 
bool far ParseHexNibble( char const far *, char unsigned far & )
			1867 1875 1883 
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
			0892 1961 
Font far * far DataPack::GetFont( int, FontStyle::Type )
			1425 
HTMLParseContext far * far HTMLParser::FindContextInStack( Node::Type )
			0659 066B 
HTMLTagHandler const far * far DetermineTag( char const far * )
			07D3 
ImageNode::Data far * far ImageNode::Construct( Allocator far & )
			059D 1A97 
int far CP866ToUnicode( char unsigned )
			0BD5 
int far HexDigitValue( char )
			1791 179D 17D3 
int far UnicodeToCP1251( int )
			0BEF 0C17 
LinearAllocator far MemoryManager::pageAllocator
			001C 0457 0598 068E 0693 06A3 06EC 06F1 0701 0FC0 113E 1267 1441 1A2A 1A92 1AB2 1AB6 1AC9 
memcpy_			0D74 0EBC 
NamedColour far namedColours[]
			1901 1906 1919 
NodeHandler far * far Node::nodeHandlers[]
			018C 055D 
Stack<HTMLParseContext far >::Entry far * far Allocator::Alloc<Stack<HTMLParseContext far >::Entry far >()
			01E5 
strcpy_			0641 06BE 071C 0D52 0D86 0ECE 1AE3 
stricmp_		080A 08AE 08E5 0904 0921 0959 0985 09E9 09FC 0A1E 0A3A 0A56 0A69 0A86 0A9C 0AAF 190E 198F 1A0F 1A58 1A6D 1A82 1B17 
strlen_			069B 06F9 0D67 0EA9 0F0E 13A4 1630 1814 196D 1AC1 
strncpy_		14D2 
strnicmp_		1343 
strtol_			0D20 
StyleNode::Data far * far StyleNode::ConstructFontStyle( Allocator far &, FontStyle::Type, int )
			1A2F 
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
			1888 191E 
void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType )
			1165 
void far HTMLParser::AppendTextBuffer( char )
			1210 12B3 12EE 1368 1475 
void far HTMLParser::EmitNode( Node far * )
			046A 05C4 1283 1AFC 
void far HTMLParser::EmitText( char const far * )
			077A 
void far HTMLParser::Finish()
			1185 1B05 
void far HTMLParser::FlushTextBuffer()
			0378 0435 061C 125D 12BE 12DD 1418 
void far HTMLParser::Parse( char far *, int unsigned )
			0F19 
void far HTMLParser::ParseChar( char )
			1008 1045 107F 10AE 10DD 1138 
void far HTMLParser::PushContext( Node far *, HTMLTagHandler const far * )
			00E4 1A3E 
void far HTMLParser::PushPreFormatted()
			1A47 
void far HTMLParser::ReplaceAmpersandEscapeSequences( char far *, bool )
			1396 
void far HTMLParser::SetTextEncoding( TextEncoding::Type )
			008E 19AD 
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
0000    5D 01 00 00                                     DD	L$352
0004    5F 01 00 00                                     DD	L$353
0008    61 01 00 00                                     DD	L$354
000C    63 01 00 00                                     DD	L$355
0010    65 01 00 00                                     DD	L$356
0014    67 01 00 00                                     DD	L$357
0018    69 01 00 00                                     DD	L$358
001C    6C 01 00 00                                     DD	L$359
0020    6E 01 00 00                                     DD	L$360
0024    70 01 00 00                                     DD	L$361
0028    72 01 00 00                                     DD	L$362
002C    74 01 00 00                                     DD	L$363
0030    76 01 00 00                                     DD	L$364
0034    78 01 00 00                                     DD	L$365
0038    7A 01 00 00                                     DD	L$366
003C    7C 01 00 00                                     DD	L$367
0040    7E 01 00 00                                     DD	L$368
0044    80 01 00 00                                     DD	L$369
0048    82 01 00 00                                     DD	L$370
004C    84 01 00 00                                     DD	L$371
0050    86 01 00 00                                     DD	L$372
0054    88 01 00 00                                     DD	L$373
0058    8B 01 00 00                                     DD	L$374
005C    8E 01 00 00                                     DD	L$375
0060    91 01 00 00                                     DD	L$376
0064    94 01 00 00                                     DD	L$377
0068    98 01 00 00                                     DD	L$378
006C    99 01 00 00                                     DD	L$379
0070    9B 01 00 00                                     DD	L$380
0074    9C 01 00 00                                     DD	L$381
0078    9E 01 00 00                                     DD	L$382
007C    A1 01 00 00                                     DD	L$383
0080                          char const far * far char const far * far GetCyrillicTransliteration( int )::.0::lower[]:
0080    A4 01 00 00                                     DD	L$384
0084    A6 01 00 00                                     DD	L$385
0088    A8 01 00 00                                     DD	L$386
008C    AA 01 00 00                                     DD	L$387
0090    AC 01 00 00                                     DD	L$388
0094    AE 01 00 00                                     DD	L$389
0098    B0 01 00 00                                     DD	L$390
009C    B3 01 00 00                                     DD	L$391
00A0    B5 01 00 00                                     DD	L$392
00A4    B7 01 00 00                                     DD	L$393
00A8    B9 01 00 00                                     DD	L$394
00AC    BB 01 00 00                                     DD	L$395
00B0    BD 01 00 00                                     DD	L$396
00B4    BF 01 00 00                                     DD	L$397
00B8    C1 01 00 00                                     DD	L$398
00BC    C3 01 00 00                                     DD	L$399
00C0    C5 01 00 00                                     DD	L$400
00C4    C7 01 00 00                                     DD	L$401
00C8    C9 01 00 00                                     DD	L$402
00CC    CB 01 00 00                                     DD	L$403
00D0    CD 01 00 00                                     DD	L$404
00D4    CF 01 00 00                                     DD	L$405
00D8    D2 01 00 00                                     DD	L$406
00DC    D5 01 00 00                                     DD	L$407
00E0    D8 01 00 00                                     DD	L$408
00E4    DB 01 00 00                                     DD	L$409
00E8    DF 01 00 00                                     DD	L$410
00EC    E0 01 00 00                                     DD	L$411
00F0    E2 01 00 00                                     DD	L$412
00F4    E3 01 00 00                                     DD	L$413
00F8    E5 01 00 00                                     DD	L$414
00FC    E8 01 00 00                                     DD	L$415
0100                          TextEncodingPage far UTF8_Latin1Supplement:
0100    5C 02 00 00                                     DD	L$431
0104    5D 02 00 00                                     DD	L$432
0108    5E 02 00 00                                     DD	L$433
010C    5F 02 00 00                                     DD	L$434
0110    60 02 00 00                                     DD	L$435
0114    61 02 00 00                                     DD	L$436
0118    63 02 00 00                                     DD	L$437
011C    64 02 00 00                                     DD	L$438
0120    65 02 00 00                                     DD	L$439
0124    66 02 00 00                                     DD	L$440
0128    67 02 00 00                                     DD	L$441
012C    68 02 00 00                                     DD	L$442
0130    69 02 00 00                                     DD	L$443
0134    6A 02 00 00                                     DD	L$444
0138    6B 02 00 00                                     DD	L$445
013C    6C 02 00 00                                     DD	L$446
0140    6D 02 00 00                                     DD	L$447
0144    6E 02 00 00                                     DD	L$448
0148    6F 02 00 00                                     DD	L$449
014C    70 02 00 00                                     DD	L$450
0150    71 02 00 00                                     DD	L$451
0154    72 02 00 00                                     DD	L$452
0158    73 02 00 00                                     DD	L$453
015C    74 02 00 00                                     DD	L$454
0160    75 02 00 00                                     DD	L$455
0164    76 02 00 00                                     DD	L$456
0168    77 02 00 00                                     DD	L$457
016C    78 02 00 00                                     DD	L$458
0170    79 02 00 00                                     DD	L$459
0174    7A 02 00 00                                     DD	L$460
0178    7B 02 00 00                                     DD	L$461
017C    7C 02 00 00                                     DD	L$462
0180    7D 02 00 00                                     DD	L$463
0184    7F 02 00 00                                     DD	L$464
0188    81 02 00 00                                     DD	L$465
018C    83 02 00 00                                     DD	L$466
0190    85 02 00 00                                     DD	L$467
0194    87 02 00 00                                     DD	L$468
0198    89 02 00 00                                     DD	L$469
019C    8B 02 00 00                                     DD	L$470
01A0    8D 02 00 00                                     DD	L$471
01A4    8F 02 00 00                                     DD	L$472
01A8    91 02 00 00                                     DD	L$473
01AC    93 02 00 00                                     DD	L$474
01B0    95 02 00 00                                     DD	L$475
01B4    97 02 00 00                                     DD	L$476
01B8    99 02 00 00                                     DD	L$477
01BC    9B 02 00 00                                     DD	L$478
01C0    9D 02 00 00                                     DD	L$479
01C4    9F 02 00 00                                     DD	L$480
01C8    A1 02 00 00                                     DD	L$481
01CC    A3 02 00 00                                     DD	L$482
01D0    A5 02 00 00                                     DD	L$483
01D4    A7 02 00 00                                     DD	L$484
01D8    A9 02 00 00                                     DD	L$485
01DC    AB 02 00 00                                     DD	L$486
01E0    AD 02 00 00                                     DD	L$487
01E4    AF 02 00 00                                     DD	L$488
01E8    B1 02 00 00                                     DD	L$489
01EC    B3 02 00 00                                     DD	L$490
01F0    B5 02 00 00                                     DD	L$491
01F4    B7 02 00 00                                     DD	L$492
01F8    B9 02 00 00                                     DD	L$493
01FC    BB 02 00 00                                     DD	L$494
0200    BD 02 00 00                                     DD	L$495
0204    BF 02 00 00                                     DD	L$496
0208    C1 02 00 00                                     DD	L$497
020C    C3 02 00 00                                     DD	L$498
0210    C5 02 00 00                                     DD	L$499
0214    C7 02 00 00                                     DD	L$500
0218    C9 02 00 00                                     DD	L$501
021C    CB 02 00 00                                     DD	L$502
0220    CD 02 00 00                                     DD	L$503
0224    CF 02 00 00                                     DD	L$504
0228    D1 02 00 00                                     DD	L$505
022C    D3 02 00 00                                     DD	L$506
0230    D5 02 00 00                                     DD	L$507
0234    D7 02 00 00                                     DD	L$508
0238    D9 02 00 00                                     DD	L$509
023C    DB 02 00 00                                     DD	L$510
0240    DD 02 00 00                                     DD	L$511
0244    DF 02 00 00                                     DD	L$512
0248    E1 02 00 00                                     DD	L$513
024C    E3 02 00 00                                     DD	L$514
0250    E5 02 00 00                                     DD	L$515
0254    E7 02 00 00                                     DD	L$516
0258    E9 02 00 00                                     DD	L$517
025C    EB 02 00 00                                     DD	L$518
0260    ED 02 00 00                                     DD	L$519
0264    EF 02 00 00                                     DD	L$520
0268    F1 02 00 00                                     DD	L$521
026C    F3 02 00 00                                     DD	L$522
0270    F5 02 00 00                                     DD	L$523
0274    F7 02 00 00                                     DD	L$524
0278    F9 02 00 00                                     DD	L$525
027C    FB 02 00 00                                     DD	L$526
0280    FD 02 00 00                                     DD	L$527
0284    FF 02 00 00                                     DD	L$528
0288    01 03 00 00                                     DD	L$529
028C    03 03 00 00                                     DD	L$530
0290    05 03 00 00                                     DD	L$531
0294    07 03 00 00                                     DD	L$532
0298    09 03 00 00                                     DD	L$533
029C    0B 03 00 00                                     DD	L$534
02A0    0D 03 00 00                                     DD	L$535
02A4    0F 03 00 00                                     DD	L$536
02A8    11 03 00 00                                     DD	L$537
02AC    13 03 00 00                                     DD	L$538
02B0    15 03 00 00                                     DD	L$539
02B4    17 03 00 00                                     DD	L$540
02B8    19 03 00 00                                     DD	L$541
02BC    1B 03 00 00                                     DD	L$542
02C0    1D 03 00 00                                     DD	L$543
02C4    1F 03 00 00                                     DD	L$544
02C8    21 03 00 00                                     DD	L$545
02CC    23 03 00 00                                     DD	L$546
02D0    25 03 00 00                                     DD	L$547
02D4    27 03 00 00                                     DD	L$548
02D8    29 03 00 00                                     DD	L$549
02DC    2B 03 00 00                                     DD	L$550
02E0    2D 03 00 00                                     DD	L$551
02E4    2F 03 00 00                                     DD	L$552
02E8    31 03 00 00                                     DD	L$553
02EC    33 03 00 00                                     DD	L$554
02F0    35 03 00 00                                     DD	L$555
02F4    37 03 00 00                                     DD	L$556
02F8    39 03 00 00                                     DD	L$557
02FC    3B 03 00 00                                     DD	L$558
0300                          TextEncodingPage far UTF8_LatinExtendedA:
0300    3D 03 00 00                                     DD	L$559
0304    3F 03 00 00                                     DD	L$560
0308    41 03 00 00                                     DD	L$561
030C    43 03 00 00                                     DD	L$562
0310    45 03 00 00                                     DD	L$563
0314    47 03 00 00                                     DD	L$564
0318    49 03 00 00                                     DD	L$565
031C    4B 03 00 00                                     DD	L$566
0320    4D 03 00 00                                     DD	L$567
0324    4F 03 00 00                                     DD	L$568
0328    51 03 00 00                                     DD	L$569
032C    53 03 00 00                                     DD	L$570
0330    55 03 00 00                                     DD	L$571
0334    57 03 00 00                                     DD	L$572
0338    59 03 00 00                                     DD	L$573
033C    5B 03 00 00                                     DD	L$574
0340    5D 03 00 00                                     DD	L$575
0344    5F 03 00 00                                     DD	L$576
0348    61 03 00 00                                     DD	L$577
034C    63 03 00 00                                     DD	L$578
0350    65 03 00 00                                     DD	L$579
0354    67 03 00 00                                     DD	L$580
0358    69 03 00 00                                     DD	L$581
035C    6B 03 00 00                                     DD	L$582
0360    6D 03 00 00                                     DD	L$583
0364    6F 03 00 00                                     DD	L$584
0368    71 03 00 00                                     DD	L$585
036C    73 03 00 00                                     DD	L$586
0370    75 03 00 00                                     DD	L$587
0374    77 03 00 00                                     DD	L$588
0378    79 03 00 00                                     DD	L$589
037C    7B 03 00 00                                     DD	L$590
0380    7D 03 00 00                                     DD	L$591
0384    7F 03 00 00                                     DD	L$592
0388    81 03 00 00                                     DD	L$593
038C    83 03 00 00                                     DD	L$594
0390    85 03 00 00                                     DD	L$595
0394    87 03 00 00                                     DD	L$596
0398    89 03 00 00                                     DD	L$597
039C    8B 03 00 00                                     DD	L$598
03A0    8D 03 00 00                                     DD	L$599
03A4    8F 03 00 00                                     DD	L$600
03A8    91 03 00 00                                     DD	L$601
03AC    93 03 00 00                                     DD	L$602
03B0    95 03 00 00                                     DD	L$603
03B4    97 03 00 00                                     DD	L$604
03B8    99 03 00 00                                     DD	L$605
03BC    9B 03 00 00                                     DD	L$606
03C0    9D 03 00 00                                     DD	L$607
03C4    9F 03 00 00                                     DD	L$608
03C8    A1 03 00 00                                     DD	L$609
03CC    A4 03 00 00                                     DD	L$610
03D0    A7 03 00 00                                     DD	L$611
03D4    A9 03 00 00                                     DD	L$612
03D8    AB 03 00 00                                     DD	L$613
03DC    AD 03 00 00                                     DD	L$614
03E0    AF 03 00 00                                     DD	L$615
03E4    B1 03 00 00                                     DD	L$616
03E8    B3 03 00 00                                     DD	L$617
03EC    B5 03 00 00                                     DD	L$618
03F0    B7 03 00 00                                     DD	L$619
03F4    B9 03 00 00                                     DD	L$620
03F8    BB 03 00 00                                     DD	L$621
03FC    BD 03 00 00                                     DD	L$622
0400    BF 03 00 00                                     DD	L$623
0404    C1 03 00 00                                     DD	L$624
0408    C3 03 00 00                                     DD	L$625
040C    C5 03 00 00                                     DD	L$626
0410    C7 03 00 00                                     DD	L$627
0414    C9 03 00 00                                     DD	L$628
0418    CB 03 00 00                                     DD	L$629
041C    CD 03 00 00                                     DD	L$630
0420    CF 03 00 00                                     DD	L$631
0424    D1 03 00 00                                     DD	L$632
0428    D4 03 00 00                                     DD	L$633
042C    D6 03 00 00                                     DD	L$634
0430    D8 03 00 00                                     DD	L$635
0434    DA 03 00 00                                     DD	L$636
0438    DC 03 00 00                                     DD	L$637
043C    DE 03 00 00                                     DD	L$638
0440    E0 03 00 00                                     DD	L$639
0444    E2 03 00 00                                     DD	L$640
0448    E4 03 00 00                                     DD	L$641
044C    E7 03 00 00                                     DD	L$642
0450    EA 03 00 00                                     DD	L$643
0454    EC 03 00 00                                     DD	L$644
0458    EE 03 00 00                                     DD	L$645
045C    F0 03 00 00                                     DD	L$646
0460    F2 03 00 00                                     DD	L$647
0464    F4 03 00 00                                     DD	L$648
0468    F6 03 00 00                                     DD	L$649
046C    F8 03 00 00                                     DD	L$650
0470    FA 03 00 00                                     DD	L$651
0474    FC 03 00 00                                     DD	L$652
0478    FE 03 00 00                                     DD	L$653
047C    00 04 00 00                                     DD	L$654
0480    02 04 00 00                                     DD	L$655
0484    04 04 00 00                                     DD	L$656
0488    06 04 00 00                                     DD	L$657
048C    08 04 00 00                                     DD	L$658
0490    0A 04 00 00                                     DD	L$659
0494    0C 04 00 00                                     DD	L$660
0498    0E 04 00 00                                     DD	L$661
049C    10 04 00 00                                     DD	L$662
04A0    12 04 00 00                                     DD	L$663
04A4    14 04 00 00                                     DD	L$664
04A8    16 04 00 00                                     DD	L$665
04AC    18 04 00 00                                     DD	L$666
04B0    1A 04 00 00                                     DD	L$667
04B4    1C 04 00 00                                     DD	L$668
04B8    1E 04 00 00                                     DD	L$669
04BC    20 04 00 00                                     DD	L$670
04C0    22 04 00 00                                     DD	L$671
04C4    24 04 00 00                                     DD	L$672
04C8    26 04 00 00                                     DD	L$673
04CC    28 04 00 00                                     DD	L$674
04D0    2A 04 00 00                                     DD	L$675
04D4    2C 04 00 00                                     DD	L$676
04D8    2E 04 00 00                                     DD	L$677
04DC    30 04 00 00                                     DD	L$678
04E0    32 04 00 00                                     DD	L$679
04E4    34 04 00 00                                     DD	L$680
04E8    36 04 00 00                                     DD	L$681
04EC    38 04 00 00                                     DD	L$682
04F0    3A 04 00 00                                     DD	L$683
04F4    3C 04 00 00                                     DD	L$684
04F8    3E 04 00 00                                     DD	L$685
04FC    40 04 00 00                                     DD	L$686
0500                          TextEncodingPage far ISO_8859_2_Encoding:
0500    42 04 00 00                                     DD	L$687
0504    44 04 00 00                                     DD	L$688
0508    45 04 00 00                                     DD	L$689
050C    47 04 00 00                                     DD	L$690
0510    48 04 00 00                                     DD	L$691
0514    4B 04 00 00                                     DD	L$692
0518    4F 04 00 00                                     DD	L$693
051C    51 04 00 00                                     DD	L$694
0520    53 04 00 00                                     DD	L$695
0524    54 04 00 00                                     DD	L$696
0528    56 04 00 00                                     DD	L$697
052C    58 04 00 00                                     DD	L$698
0530    5A 04 00 00                                     DD	L$699
0534    5C 04 00 00                                     DD	L$700
0538    5E 04 00 00                                     DD	L$701
053C    60 04 00 00                                     DD	L$702
0540    62 04 00 00                                     DD	L$703
0544    63 04 00 00                                     DD	L$704
0548    65 04 00 00                                     DD	L$705
054C    67 04 00 00                                     DD	L$706
0550    69 04 00 00                                     DD	L$707
0554    6B 04 00 00                                     DD	L$708
0558    6D 04 00 00                                     DD	L$709
055C    6F 04 00 00                                     DD	L$710
0560    71 04 00 00                                     DD	L$711
0564    72 04 00 00                                     DD	L$712
0568    75 04 00 00                                     DD	L$713
056C    77 04 00 00                                     DD	L$714
0570    79 04 00 00                                     DD	L$715
0574    7B 04 00 00                                     DD	L$716
0578    7D 04 00 00                                     DD	L$717
057C    7F 04 00 00                                     DD	L$718
0580    81 04 00 00                                     DD	L$719
0584    83 04 00 00                                     DD	L$720
0588    85 04 00 00                                     DD	L$721
058C    87 04 00 00                                     DD	L$722
0590    89 04 00 00                                     DD	L$723
0594    8B 04 00 00                                     DD	L$724
0598    8D 04 00 00                                     DD	L$725
059C    8F 04 00 00                                     DD	L$726
05A0    91 04 00 00                                     DD	L$727
05A4    93 04 00 00                                     DD	L$728
05A8    95 04 00 00                                     DD	L$729
05AC    97 04 00 00                                     DD	L$730
05B0    99 04 00 00                                     DD	L$731
05B4    9B 04 00 00                                     DD	L$732
05B8    9D 04 00 00                                     DD	L$733
05BC    9F 04 00 00                                     DD	L$734
05C0    A1 04 00 00                                     DD	L$735
05C4    A3 04 00 00                                     DD	L$736
05C8    A5 04 00 00                                     DD	L$737
05CC    A7 04 00 00                                     DD	L$738
05D0    A9 04 00 00                                     DD	L$739
05D4    AB 04 00 00                                     DD	L$740
05D8    AD 04 00 00                                     DD	L$741
05DC    AF 04 00 00                                     DD	L$742
05E0    B1 04 00 00                                     DD	L$743
05E4    B3 04 00 00                                     DD	L$744
05E8    B5 04 00 00                                     DD	L$745
05EC    B7 04 00 00                                     DD	L$746
05F0    B9 04 00 00                                     DD	L$747
05F4    BB 04 00 00                                     DD	L$748
05F8    BD 04 00 00                                     DD	L$749
05FC    BF 04 00 00                                     DD	L$750
0600    C1 04 00 00                                     DD	L$751
0604    C3 04 00 00                                     DD	L$752
0608    C5 04 00 00                                     DD	L$753
060C    C7 04 00 00                                     DD	L$754
0610    C9 04 00 00                                     DD	L$755
0614    CB 04 00 00                                     DD	L$756
0618    CD 04 00 00                                     DD	L$757
061C    CF 04 00 00                                     DD	L$758
0620    D1 04 00 00                                     DD	L$759
0624    D3 04 00 00                                     DD	L$760
0628    D5 04 00 00                                     DD	L$761
062C    D7 04 00 00                                     DD	L$762
0630    D9 04 00 00                                     DD	L$763
0634    DB 04 00 00                                     DD	L$764
0638    DD 04 00 00                                     DD	L$765
063C    DF 04 00 00                                     DD	L$766
0640    E1 04 00 00                                     DD	L$767
0644    E3 04 00 00                                     DD	L$768
0648    E5 04 00 00                                     DD	L$769
064C    E7 04 00 00                                     DD	L$770
0650    E9 04 00 00                                     DD	L$771
0654    EB 04 00 00                                     DD	L$772
0658    ED 04 00 00                                     DD	L$773
065C    EF 04 00 00                                     DD	L$774
0660    F1 04 00 00                                     DD	L$775
0664    F3 04 00 00                                     DD	L$776
0668    F5 04 00 00                                     DD	L$777
066C    F7 04 00 00                                     DD	L$778
0670    F9 04 00 00                                     DD	L$779
0674    FB 04 00 00                                     DD	L$780
0678    FD 04 00 00                                     DD	L$781
067C    FF 04 00 00                                     DD	L$782
0680    01 05 00 00                                     DD	L$783
0684    03 05 00 00                                     DD	L$784
0688    05 05 00 00                                     DD	L$785
068C    07 05 00 00                                     DD	L$786
0690    09 05 00 00                                     DD	L$787
0694    0B 05 00 00                                     DD	L$788
0698    0D 05 00 00                                     DD	L$789
069C    0F 05 00 00                                     DD	L$790
06A0    11 05 00 00                                     DD	L$791
06A4    13 05 00 00                                     DD	L$792
06A8    15 05 00 00                                     DD	L$793
06AC    17 05 00 00                                     DD	L$794
06B0    19 05 00 00                                     DD	L$795
06B4    1B 05 00 00                                     DD	L$796
06B8    1D 05 00 00                                     DD	L$797
06BC    1F 05 00 00                                     DD	L$798
06C0    21 05 00 00                                     DD	L$799
06C4    23 05 00 00                                     DD	L$800
06C8    25 05 00 00                                     DD	L$801
06CC    27 05 00 00                                     DD	L$802
06D0    29 05 00 00                                     DD	L$803
06D4    2B 05 00 00                                     DD	L$804
06D8    2D 05 00 00                                     DD	L$805
06DC    2F 05 00 00                                     DD	L$806
06E0    31 05 00 00                                     DD	L$807
06E4    33 05 00 00                                     DD	L$808
06E8    35 05 00 00                                     DD	L$809
06EC    37 05 00 00                                     DD	L$810
06F0    39 05 00 00                                     DD	L$811
06F4    3B 05 00 00                                     DD	L$812
06F8    3D 05 00 00                                     DD	L$813
06FC    3F 05 00 00                                     DD	L$814
0700                          TextEncodingPage far ISO_8859_1_Encoding:
0700    41 05 00 00                                     DD	L$815
0704    43 05 00 00                                     DD	L$816
0708    44 05 00 00                                     DD	L$817
070C    46 05 00 00                                     DD	L$818
0710    48 05 00 00                                     DD	L$819
0714    4B 05 00 00                                     DD	L$820
0718    4F 05 00 00                                     DD	L$821
071C    51 05 00 00                                     DD	L$822
0720    53 05 00 00                                     DD	L$823
0724    55 05 00 00                                     DD	L$824
0728    57 05 00 00                                     DD	L$825
072C    59 05 00 00                                     DD	L$826
0730    5B 05 00 00                                     DD	L$827
0734    5E 05 00 00                                     DD	L$828
0738    5F 05 00 00                                     DD	L$829
073C    61 05 00 00                                     DD	L$830
0740    62 05 00 00                                     DD	L$831
0744    63 05 00 00                                     DD	L$832
0748    65 05 00 00                                     DD	L$833
074C    67 05 00 00                                     DD	L$834
0750    69 05 00 00                                     DD	L$835
0754    6B 05 00 00                                     DD	L$836
0758    6D 05 00 00                                     DD	L$837
075C    6F 05 00 00                                     DD	L$838
0760    71 05 00 00                                     DD	L$839
0764    73 05 00 00                                     DD	L$840
0768    76 05 00 00                                     DD	L$841
076C    78 05 00 00                                     DD	L$842
0770    7A 05 00 00                                     DD	L$843
0774    7D 05 00 00                                     DD	L$844
0778    7E 05 00 00                                     DD	L$845
077C    80 05 00 00                                     DD	L$846
0780    82 05 00 00                                     DD	L$847
0784    84 05 00 00                                     DD	L$848
0788    86 05 00 00                                     DD	L$849
078C    88 05 00 00                                     DD	L$850
0790    8A 05 00 00                                     DD	L$851
0794    8C 05 00 00                                     DD	L$852
0798    8E 05 00 00                                     DD	L$853
079C    90 05 00 00                                     DD	L$854
07A0    92 05 00 00                                     DD	L$855
07A4    94 05 00 00                                     DD	L$856
07A8    96 05 00 00                                     DD	L$857
07AC    98 05 00 00                                     DD	L$858
07B0    9A 05 00 00                                     DD	L$859
07B4    9C 05 00 00                                     DD	L$860
07B8    9E 05 00 00                                     DD	L$861
07BC    A0 05 00 00                                     DD	L$862
07C0    A2 05 00 00                                     DD	L$863
07C4    A4 05 00 00                                     DD	L$864
07C8    A6 05 00 00                                     DD	L$865
07CC    A8 05 00 00                                     DD	L$866
07D0    AA 05 00 00                                     DD	L$867
07D4    AC 05 00 00                                     DD	L$868
07D8    AE 05 00 00                                     DD	L$869
07DC    B0 05 00 00                                     DD	L$870
07E0    B2 05 00 00                                     DD	L$871
07E4    B4 05 00 00                                     DD	L$872
07E8    B6 05 00 00                                     DD	L$873
07EC    B8 05 00 00                                     DD	L$874
07F0    BA 05 00 00                                     DD	L$875
07F4    BC 05 00 00                                     DD	L$876
07F8    BE 05 00 00                                     DD	L$877
07FC    C0 05 00 00                                     DD	L$878
0800    C2 05 00 00                                     DD	L$879
0804    C4 05 00 00                                     DD	L$880
0808    C6 05 00 00                                     DD	L$881
080C    C8 05 00 00                                     DD	L$882
0810    CA 05 00 00                                     DD	L$883
0814    CC 05 00 00                                     DD	L$884
0818    CE 05 00 00                                     DD	L$885
081C    D0 05 00 00                                     DD	L$886
0820    D2 05 00 00                                     DD	L$887
0824    D4 05 00 00                                     DD	L$888
0828    D6 05 00 00                                     DD	L$889
082C    D8 05 00 00                                     DD	L$890
0830    DA 05 00 00                                     DD	L$891
0834    DC 05 00 00                                     DD	L$892
0838    DE 05 00 00                                     DD	L$893
083C    E0 05 00 00                                     DD	L$894
0840    E2 05 00 00                                     DD	L$895
0844    E4 05 00 00                                     DD	L$896
0848    E6 05 00 00                                     DD	L$897
084C    E8 05 00 00                                     DD	L$898
0850    EA 05 00 00                                     DD	L$899
0854    EC 05 00 00                                     DD	L$900
0858    EE 05 00 00                                     DD	L$901
085C    F0 05 00 00                                     DD	L$902
0860    F2 05 00 00                                     DD	L$903
0864    F4 05 00 00                                     DD	L$904
0868    F6 05 00 00                                     DD	L$905
086C    F8 05 00 00                                     DD	L$906
0870    FA 05 00 00                                     DD	L$907
0874    FC 05 00 00                                     DD	L$908
0878    FE 05 00 00                                     DD	L$909
087C    00 06 00 00                                     DD	L$910
0880    02 06 00 00                                     DD	L$911
0884    04 06 00 00                                     DD	L$912
0888    06 06 00 00                                     DD	L$913
088C    08 06 00 00                                     DD	L$914
0890    0A 06 00 00                                     DD	L$915
0894    0C 06 00 00                                     DD	L$916
0898    0E 06 00 00                                     DD	L$917
089C    10 06 00 00                                     DD	L$918
08A0    12 06 00 00                                     DD	L$919
08A4    14 06 00 00                                     DD	L$920
08A8    16 06 00 00                                     DD	L$921
08AC    18 06 00 00                                     DD	L$922
08B0    1A 06 00 00                                     DD	L$923
08B4    1C 06 00 00                                     DD	L$924
08B8    1E 06 00 00                                     DD	L$925
08BC    20 06 00 00                                     DD	L$926
08C0    22 06 00 00                                     DD	L$927
08C4    24 06 00 00                                     DD	L$928
08C8    26 06 00 00                                     DD	L$929
08CC    28 06 00 00                                     DD	L$930
08D0    2A 06 00 00                                     DD	L$931
08D4    2C 06 00 00                                     DD	L$932
08D8    2E 06 00 00                                     DD	L$933
08DC    30 06 00 00                                     DD	L$934
08E0    32 06 00 00                                     DD	L$935
08E4    34 06 00 00                                     DD	L$936
08E8    36 06 00 00                                     DD	L$937
08EC    38 06 00 00                                     DD	L$938
08F0    3A 06 00 00                                     DD	L$939
08F4    3C 06 00 00                                     DD	L$940
08F8    3E 06 00 00                                     DD	L$941
08FC    40 06 00 00                                     DD	L$942
0900                          char const far * far ampersandEscapeSequences[]:
0900    42 06 00 00                                     DD	L$943
0904    47 06 00 00                                     DD	L$944
0908    49 06 00 00                                     DD	L$945
090C    4D 06 00 00                                     DD	L$946
0910    4F 06 00 00                                     DD	L$947
0914    52 06 00 00                                     DD	L$948
0918    54 06 00 00                                     DD	L$949
091C    57 06 00 00                                     DD	L$950
0920    59 06 00 00                                     DD	L$951
0924    5E 06 00 00                                     DD	L$952
0928    60 06 00 00                                     DD	L$953
092C    66 06 00 00                                     DD	L$954
0930    69 06 00 00                                     DD	L$955
0934    6F 06 00 00                                     DD	L$956
0938    72 06 00 00                                     DD	L$957
093C    77 06 00 00                                     DD	L$958
0940    79 06 00 00                                     DD	L$959
0944    7F 06 00 00                                     DD	L$960
0948    81 06 00 00                                     DD	L$961
094C    86 06 00 00                                     DD	L$962
0950    88 06 00 00                                     DD	L$963
0954    8E 06 00 00                                     DD	L$964
0958    90 06 00 00                                     DD	L$965
095C    97 06 00 00                                     DD	L$966
0960    99 06 00 00                                     DD	L$967
0964    9D 06 00 00                                     DD	L$968
0968    9F 06 00 00                                     DD	L$969
096C    A6 06 00 00                                     DD	L$970
0970    A8 06 00 00                                     DD	L$971
0974    AD 06 00 00                                     DD	L$972
0978    AF 06 00 00                                     DD	L$973
097C    B3 06 00 00                                     DD	L$974
0980    B5 06 00 00                                     DD	L$975
0984    BA 06 00 00                                     DD	L$976
0988    BC 06 00 00                                     DD	L$977
098C    C1 06 00 00                                     DD	L$978
0990    C3 06 00 00                                     DD	L$979
0994    C9 06 00 00                                     DD	L$980
0998    CB 06 00 00                                     DD	L$981
099C    CF 06 00 00                                     DD	L$982
09A0    D1 06 00 00                                     DD	L$983
09A4    D5 06 00 00                                     DD	L$984
09A8    D7 06 00 00                                     DD	L$985
09AC    DB 06 00 00                                     DD	L$986
09B0    DD 06 00 00                                     DD	L$987
09B4    E2 06 00 00                                     DD	L$988
09B8    E4 06 00 00                                     DD	L$989
09BC    E8 06 00 00                                     DD	L$990
09C0    EA 06 00 00                                     DD	L$991
09C4    F1 06 00 00                                     DD	L$992
09C8    F3 06 00 00                                     DD	L$993
09CC    F8 06 00 00                                     DD	L$994
09D0    FA 06 00 00                                     DD	L$995
09D4    FF 06 00 00                                     DD	L$996
09D8    01 07 00 00                                     DD	L$997
09DC    07 07 00 00                                     DD	L$998
09E0    09 07 00 00                                     DD	L$999
09E4    0F 07 00 00                                     DD	L$1000
09E8    11 07 00 00                                     DD	L$1001
09EC    16 07 00 00                                     DD	L$1002
09F0    18 07 00 00                                     DD	L$1003
09F4    1F 07 00 00                                     DD	L$1004
09F8    21 07 00 00                                     DD	L$1005
09FC    27 07 00 00                                     DD	L$1006
0A00    29 07 00 00                                     DD	L$1007
0A04    2E 07 00 00                                     DD	L$1008
0A08    30 07 00 00                                     DD	L$1009
0A0C    35 07 00 00                                     DD	L$1010
0A10    37 07 00 00                                     DD	L$1011
0A14    3D 07 00 00                                     DD	L$1012
0A18    3F 07 00 00                                     DD	L$1013
0A1C    46 07 00 00                                     DD	L$1014
0A20    48 07 00 00                                     DD	L$1015
0A24    4F 07 00 00                                     DD	L$1016
0A28    51 07 00 00                                     DD	L$1017
0A2C    58 07 00 00                                     DD	L$1018
0A30    5A 07 00 00                                     DD	L$1019
0A34    61 07 00 00                                     DD	L$1020
0A38    63 07 00 00                                     DD	L$1021
0A3C    6A 07 00 00                                     DD	L$1022
0A40    6C 07 00 00                                     DD	L$1023
0A44    73 07 00 00                                     DD	L$1024
0A48    75 07 00 00                                     DD	L$1025
0A4C    7B 07 00 00                                     DD	L$1026
0A50    7D 07 00 00                                     DD	L$1027
0A54    84 07 00 00                                     DD	L$1028
0A58    86 07 00 00                                     DD	L$1029
0A5C    8B 07 00 00                                     DD	L$1030
0A60    8D 07 00 00                                     DD	L$1031
0A64    93 07 00 00                                     DD	L$1032
0A68    95 07 00 00                                     DD	L$1033
0A6C    9B 07 00 00                                     DD	L$1034
0A70    9D 07 00 00                                     DD	L$1035
0A74    A4 07 00 00                                     DD	L$1036
0A78    A6 07 00 00                                     DD	L$1037
0A7C    AD 07 00 00                                     DD	L$1038
0A80    AF 07 00 00                                     DD	L$1039
0A84    B6 07 00 00                                     DD	L$1040
0A88    B8 07 00 00                                     DD	L$1041
0A8C    BE 07 00 00                                     DD	L$1042
0A90    C0 07 00 00                                     DD	L$1043
0A94    C5 07 00 00                                     DD	L$1044
0A98    C7 07 00 00                                     DD	L$1045
0A9C    CE 07 00 00                                     DD	L$1046
0AA0    D0 07 00 00                                     DD	L$1047
0AA4    D7 07 00 00                                     DD	L$1048
0AA8    D9 07 00 00                                     DD	L$1049
0AAC    DF 07 00 00                                     DD	L$1050
0AB0    E1 07 00 00                                     DD	L$1051
0AB4    E6 07 00 00                                     DD	L$1052
0AB8    E8 07 00 00                                     DD	L$1053
0ABC    EC 07 00 00                                     DD	L$1054
0AC0    EE 07 00 00                                     DD	L$1055
0AC4    F5 07 00 00                                     DD	L$1056
0AC8    F7 07 00 00                                     DD	L$1057
0ACC    FE 07 00 00                                     DD	L$1058
0AD0    00 08 00 00                                     DD	L$1059
0AD4    07 08 00 00                                     DD	L$1060
0AD8    09 08 00 00                                     DD	L$1061
0ADC    0F 08 00 00                                     DD	L$1062
0AE0    11 08 00 00                                     DD	L$1063
0AE4    18 08 00 00                                     DD	L$1064
0AE8    1A 08 00 00                                     DD	L$1065
0AEC    1F 08 00 00                                     DD	L$1066
0AF0    21 08 00 00                                     DD	L$1067
0AF4    27 08 00 00                                     DD	L$1068
0AF8    29 08 00 00                                     DD	L$1069
0AFC    30 08 00 00                                     DD	L$1070
0B00    32 08 00 00                                     DD	L$1071
0B04    39 08 00 00                                     DD	L$1072
0B08    3B 08 00 00                                     DD	L$1073
0B0C    42 08 00 00                                     DD	L$1074
0B10    44 08 00 00                                     DD	L$1075
0B14    4A 08 00 00                                     DD	L$1076
0B18    4C 08 00 00                                     DD	L$1077
0B1C    51 08 00 00                                     DD	L$1078
0B20    53 08 00 00                                     DD	L$1079
0B24    5A 08 00 00                                     DD	L$1080
0B28    5C 08 00 00                                     DD	L$1081
0B2C    62 08 00 00                                     DD	L$1082
0B30    64 08 00 00                                     DD	L$1083
0B34    6A 08 00 00                                     DD	L$1084
0B38    6C 08 00 00                                     DD	L$1085
0B3C    73 08 00 00                                     DD	L$1086
0B40    75 08 00 00                                     DD	L$1087
0B44    7C 08 00 00                                     DD	L$1088
0B48    7E 08 00 00                                     DD	L$1089
0B4C    84 08 00 00                                     DD	L$1090
0B50    86 08 00 00                                     DD	L$1091
0B54    8D 08 00 00                                     DD	L$1092
0B58    8F 08 00 00                                     DD	L$1093
0B5C    94 08 00 00                                     DD	L$1094
0B60    96 08 00 00                                     DD	L$1095
0B64    9C 08 00 00                                     DD	L$1096
0B68    9E 08 00 00                                     DD	L$1097
0B6C    A4 08 00 00                                     DD	L$1098
0B70    A6 08 00 00                                     DD	L$1099
0B74    AD 08 00 00                                     DD	L$1100
0B78    AF 08 00 00                                     DD	L$1101
0B7C    B6 08 00 00                                     DD	L$1102
0B80    B8 08 00 00                                     DD	L$1103
0B84    BF 08 00 00                                     DD	L$1104
0B88    C1 08 00 00                                     DD	L$1105
0B8C    C7 08 00 00                                     DD	L$1106
0B90    C9 08 00 00                                     DD	L$1107
0B94    CE 08 00 00                                     DD	L$1108
0B98    D0 08 00 00                                     DD	L$1109
0B9C    D7 08 00 00                                     DD	L$1110
0BA0    D9 08 00 00                                     DD	L$1111
0BA4    E0 08 00 00                                     DD	L$1112
0BA8    E2 08 00 00                                     DD	L$1113
0BAC    E8 08 00 00                                     DD	L$1114
0BB0    EA 08 00 00                                     DD	L$1115
0BB4    EF 08 00 00                                     DD	L$1116
0BB8    F1 08 00 00                                     DD	L$1117
0BBC    F5 08 00 00                                     DD	L$1118
0BC0    F7 08 00 00                                     DD	L$1119
0BC4    FE 08 00 00                                     DD	L$1120
0BC8    00 09 00 00                                     DD	L$1121
0BCC    07 09 00 00                                     DD	L$1122
0BD0    09 09 00 00                                     DD	L$1123
0BD4    10 09 00 00                                     DD	L$1124
0BD8    12 09 00 00                                     DD	L$1125
0BDC    18 09 00 00                                     DD	L$1126
0BE0    1A 09 00 00                                     DD	L$1127
0BE4    21 09 00 00                                     DD	L$1128
0BE8    23 09 00 00                                     DD	L$1129
0BEC    28 09 00 00                                     DD	L$1130
0BF0    2A 09 00 00                                     DD	L$1131
0BF4    31 09 00 00                                     DD	L$1132
0BF8    33 09 00 00                                     DD	L$1133
0BFC    3A 09 00 00                                     DD	L$1134
0C00    3C 09 00 00                                     DD	L$1135
0C04    43 09 00 00                                     DD	L$1136
0C08    45 09 00 00                                     DD	L$1137
0C0C    4C 09 00 00                                     DD	L$1138
0C10    4E 09 00 00                                     DD	L$1139
0C14    54 09 00 00                                     DD	L$1140
0C18    56 09 00 00                                     DD	L$1141
0C1C    5B 09 00 00                                     DD	L$1142
0C20    5D 09 00 00                                     DD	L$1143
0C24    64 09 00 00                                     DD	L$1144
0C28    66 09 00 00                                     DD	L$1145
0C2C    6C 09 00 00                                     DD	L$1146
0C30    6E 09 00 00                                     DD	L$1147
0C34    73 09 00 00                                     DD	L$1148
0C38                          NamedColour far namedColours[]:
0C38    75 09 00 00                                     DD	L$1149
0C3C    00 00                                           ..
0C3E    7B 09 00 00                                     DD	L$1150
0C42    FF 00                                           ..
0C44    81 09 00 00                                     DD	L$1151
0C48    92 00                                           ..
0C4A    86 09 00 00                                     DD	L$1152
0C4E    92 00                                           ..
0C50    8B 09 00 00                                     DD	L$1153
0C54    B6 00                                           ..
0C56    92 09 00 00                                     DD	L$1154
0C5A    E0 00                                           ..
0C5C    96 09 00 00                                     DD	L$1155
0C60    80 00                                           ..
0C62    9D 09 00 00                                     DD	L$1156
0C66    FC 00                                           ..
0C68    A4 09 00 00                                     DD	L$1157
0C6C    90 00                                           ..
0C6E    AA 09 00 00                                     DD	L$1158
0C72    1C 00                                           ..
0C74    AF 09 00 00                                     DD	L$1159
0C78    10 00                                           ..
0C7A    B5 09 00 00                                     DD	L$1160
0C7E    1F 00                                           ..
0C80    BA 09 00 00                                     DD	L$1161
0C84    12 00                                           ..
0C86    BF 09 00 00                                     DD	L$1162
0C8A    03 00                                           ..
0C8C    C4 09 00 00                                     DD	L$1163
0C90    02 00                                           ..
0C92    C9 09 00 00                                     DD	L$1164
0C96    E3 00                                           ..
0C98    D1 09 00 00                                     DD	L$1165
0C9C    82 00                                           ..
0C9E    D8 09 00 00                                     DD	L$1166
0CA2    F4 00                                           ..

Segment: _BSS PARA USE16 00000408 bytes
0000                          char far char const far * far GetSingleByteString( char unsigned )::.0::buffer[]:
0008                          char far AttributeParser::attributeStringBuffer[]:

BSS Size: 1032 bytes

Segment: Parser_DATA1 PARA USE16 00000000 bytes

Segment: Parser_DATA2 BYTE USE16 000009DF bytes
0000                          L$327:
0000    45 72 72 6F 72 20 70 6F 70 70 69 6E 67 20 63 6F Error popping co
0010    6E 74 65 78 74 20 69 6E 20 48 54 4D 4C 20 70 61 ntext in HTML pa
0020    72 73 65 72 00                                  rser.
0025                          L$328:
0025    42 4F 4F 54 20 70 61 72 73 65 72 20 66 69 6E 69 BOOT parser fini
0035    73 68 20 62 65 67 69 6E 20 73 74 61 74 65 3D 25 sh begin state=%
0045    64 20 74 65 78 74 3D 25 75 00                   d text=%u.
004F                          L$329:
004F    42 4F 4F 54 20 70 61 72 73 65 72 20 66 69 6E 69 BOOT parser fini
005F    73 68 20 66 6C 75 73 68 65 64 00                sh flushed.
006A                          L$330:
006A    42 4F 4F 54 20 70 61 72 73 65 72 20 66 69 6E 69 BOOT parser fini
007A    73 68 20 6D 61 72 6B 20 6C 61 79 6F 75 74 20 62 sh mark layout b
008A    65 67 69 6E 00                                  egin.
008F                          L$331:
008F    42 4F 4F 54 20 70 61 72 73 65 72 20 66 69 6E 69 BOOT parser fini
009F    73 68 20 73 74 6F 70 20 6C 6F 61 64 20 62 65 67 sh stop load beg
00AF    69 6E 00                                        in.
00B2                          L$332:
00B2    42 4F 4F 54 20 70 61 72 73 65 72 20 66 69 6E 69 BOOT parser fini
00C2    73 68 20 64 6F 6E 65 00                         sh done.
00CA                          L$333:
00CA    73 63 72 69 70 74 00                            script.
00D1                          L$334:
00D1    61 6C 69 67 6E 00                               align.
00D7                          L$335:
00D7    63 65 6E 74 65 72 00                            center.
00DE                          L$336:
00DE    6C 65 66 74 00                                  left.
00E3                          L$337:
00E3    72 69 67 68 74 00                               right.
00E9                          L$338:
00E9    6E 61 6D 65 00                                  name.
00EE                          L$339:
00EE    75 74 66 2D 38 00                               utf-8.
00F4                          L$340:
00F4    75 74 66 38 00                                  utf8.
00F9                          L$341:
00F9    49 53 4F 2D 38 38 35 39 2D 31 00                ISO-8859-1.
0104                          L$342:
0104    57 69 6E 64 6F 77 73 2D 31 32 35 32 00          Windows-1252.
0111                          L$343:
0111    49 53 4F 2D 38 38 35 39 2D 32 00                ISO-8859-2.
011C                          L$344:
011C    57 69 6E 64 6F 77 73 2D 31 32 35 30 00          Windows-1250.
0129                          L$345:
0129    57 69 6E 64 6F 77 73 2D 31 32 35 31 00          Windows-1251.
0136                          L$346:
0136    43 50 31 32 35 31 00                            CP1251.
013D                          L$347:
013D    43 50 2D 31 32 35 31 00                         CP-1251.
0145                          L$348:
0145    43 50 38 36 36 00                               CP866.
014B                          L$349:
014B    43 50 2D 38 36 36 00                            CP-866.
0152                          L$350:
0152    49 42 4D 38 36 36 00                            IBM866.
0159                          L$351:
0159    38 36 36 00                                     866.
015D                          L$352:
015D    41 00                                           A.
015F                          L$353:
015F    42 00                                           B.
0161                          L$354:
0161    56 00                                           V.
0163                          L$355:
0163    47 00                                           G.
0165                          L$356:
0165    44 00                                           D.
0167                          L$357:
0167    45 00                                           E.
0169                          L$358:
0169    5A 68 00                                        Zh.
016C                          L$359:
016C    5A 00                                           Z.
016E                          L$360:
016E    49 00                                           I.
0170                          L$361:
0170    59 00                                           Y.
0172                          L$362:
0172    4B 00                                           K.
0174                          L$363:
0174    4C 00                                           L.
0176                          L$364:
0176    4D 00                                           M.
0178                          L$365:
0178    4E 00                                           N.
017A                          L$366:
017A    4F 00                                           O.
017C                          L$367:
017C    50 00                                           P.
017E                          L$368:
017E    52 00                                           R.
0180                          L$369:
0180    53 00                                           S.
0182                          L$370:
0182    54 00                                           T.
0184                          L$371:
0184    55 00                                           U.
0186                          L$372:
0186    46 00                                           F.
0188                          L$373:
0188    4B 68 00                                        Kh.
018B                          L$374:
018B    54 73 00                                        Ts.
018E                          L$375:
018E    43 68 00                                        Ch.
0191                          L$376:
0191    53 68 00                                        Sh.
0194                          L$377:
0194    53 63 68 00                                     Sch.
0198                          L$378:
0198    00                                              .
0199                          L$379:
0199    59 00                                           Y.
019B                          L$380:
019B    00                                              .
019C                          L$381:
019C    45 00                                           E.
019E                          L$382:
019E    59 75 00                                        Yu.
01A1                          L$383:
01A1    59 61 00                                        Ya.
01A4                          L$384:
01A4    61 00                                           a.
01A6                          L$385:
01A6    62 00                                           b.
01A8                          L$386:
01A8    76 00                                           v.
01AA                          L$387:
01AA    67 00                                           g.
01AC                          L$388:
01AC    64 00                                           d.
01AE                          L$389:
01AE    65 00                                           e.
01B0                          L$390:
01B0    7A 68 00                                        zh.
01B3                          L$391:
01B3    7A 00                                           z.
01B5                          L$392:
01B5    69 00                                           i.
01B7                          L$393:
01B7    79 00                                           y.
01B9                          L$394:
01B9    6B 00                                           k.
01BB                          L$395:
01BB    6C 00                                           l.
01BD                          L$396:
01BD    6D 00                                           m.
01BF                          L$397:
01BF    6E 00                                           n.
01C1                          L$398:
01C1    6F 00                                           o.
01C3                          L$399:
01C3    70 00                                           p.
01C5                          L$400:
01C5    72 00                                           r.
01C7                          L$401:
01C7    73 00                                           s.
01C9                          L$402:
01C9    74 00                                           t.
01CB                          L$403:
01CB    75 00                                           u.
01CD                          L$404:
01CD    66 00                                           f.
01CF                          L$405:
01CF    6B 68 00                                        kh.
01D2                          L$406:
01D2    74 73 00                                        ts.
01D5                          L$407:
01D5    63 68 00                                        ch.
01D8                          L$408:
01D8    73 68 00                                        sh.
01DB                          L$409:
01DB    73 63 68 00                                     sch.
01DF                          L$410:
01DF    00                                              .
01E0                          L$411:
01E0    79 00                                           y.
01E2                          L$412:
01E2    00                                              .
01E3                          L$413:
01E3    65 00                                           e.
01E5                          L$414:
01E5    79 75 00                                        yu.
01E8                          L$415:
01E8    79 61 00                                        ya.
01EB                          L$416:
01EB    59 6F 00                                        Yo.
01EE                          L$417:
01EE    79 6F 00                                        yo.
01F1                          L$418:
01F1    59 6F 00                                        Yo.
01F4                          L$419:
01F4    79 6F 00                                        yo.
01F7                          L$420:
01F7    3F 00                                           ?.
01F9                          L$421:
01F9    3F 00                                           ?.
01FB                          L$422:
01FB    3F 00                                           ?.
01FD                          L$423:
01FD    4F 75 74 20 6F 66 20 6D 65 6D 6F 72 79 20 6C 6F Out of memory lo
020D    61 64 69 6E 67 20 70 61 67 65 00                ading page.
0218                          L$424:
0218    2F 73 63 72 69 70 74 00                         /script.
0220                          L$425:
0220    63 68 61 72 73 65 74 00                         charset.
0228                          L$426:
0228    74 65 78 74 2F 70 6C 61 69 6E 00                text/plain.
0233                          L$427:
0233    69 6D 61 67 65 2F 67 69 66 00                   image/gif.
023D                          L$428:
023D    69 6D 61 67 65 2F 70 6E 67 00                   image/png.
0247                          L$429:
0247    69 6D 61 67 65 2F 6A 70 65 67 00                image/jpeg.
0252                          L$430:
0252    74 65 78 74 2F 68 74 6D 6C 00                   text/html.
025C                          L$431:
025C    00                                              .
025D                          L$432:
025D    00                                              .
025E                          L$433:
025E    00                                              .
025F                          L$434:
025F    00                                              .
0260                          L$435:
0260    00                                              .
0261                          L$436:
0261    0A 00                                           ..
0263                          L$437:
0263    00                                              .
0264                          L$438:
0264    00                                              .
0265                          L$439:
0265    00                                              .
0266                          L$440:
0266    00                                              .
0267                          L$441:
0267    00                                              .
0268                          L$442:
0268    00                                              .
0269                          L$443:
0269    00                                              .
026A                          L$444:
026A    00                                              .
026B                          L$445:
026B    00                                              .
026C                          L$446:
026C    00                                              .
026D                          L$447:
026D    00                                              .
026E                          L$448:
026E    00                                              .
026F                          L$449:
026F    00                                              .
0270                          L$450:
0270    00                                              .
0271                          L$451:
0271    00                                              .
0272                          L$452:
0272    00                                              .
0273                          L$453:
0273    00                                              .
0274                          L$454:
0274    00                                              .
0275                          L$455:
0275    00                                              .
0276                          L$456:
0276    00                                              .
0277                          L$457:
0277    00                                              .
0278                          L$458:
0278    00                                              .
0279                          L$459:
0279    00                                              .
027A                          L$460:
027A    00                                              .
027B                          L$461:
027B    00                                              .
027C                          L$462:
027C    00                                              .
027D                          L$463:
027D    A0 00                                           ..
027F                          L$464:
027F    A1 00                                           ..
0281                          L$465:
0281    A2 00                                           ..
0283                          L$466:
0283    A3 00                                           ..
0285                          L$467:
0285    A4 00                                           ..
0287                          L$468:
0287    A5 00                                           ..
0289                          L$469:
0289    A6 00                                           ..
028B                          L$470:
028B    A7 00                                           ..
028D                          L$471:
028D    A8 00                                           ..
028F                          L$472:
028F    A9 00                                           ..
0291                          L$473:
0291    AA 00                                           ..
0293                          L$474:
0293    AB 00                                           ..
0295                          L$475:
0295    AC 00                                           ..
0297                          L$476:
0297    AD 00                                           ..
0299                          L$477:
0299    AE 00                                           ..
029B                          L$478:
029B    AF 00                                           ..
029D                          L$479:
029D    B0 00                                           ..
029F                          L$480:
029F    B1 00                                           ..
02A1                          L$481:
02A1    B2 00                                           ..
02A3                          L$482:
02A3    B3 00                                           ..
02A5                          L$483:
02A5    B4 00                                           ..
02A7                          L$484:
02A7    B5 00                                           ..
02A9                          L$485:
02A9    B6 00                                           ..
02AB                          L$486:
02AB    B7 00                                           ..
02AD                          L$487:
02AD    B8 00                                           ..
02AF                          L$488:
02AF    B9 00                                           ..
02B1                          L$489:
02B1    BA 00                                           ..
02B3                          L$490:
02B3    BB 00                                           ..
02B5                          L$491:
02B5    BC 00                                           ..
02B7                          L$492:
02B7    BD 00                                           ..
02B9                          L$493:
02B9    BE 00                                           ..
02BB                          L$494:
02BB    BF 00                                           ..
02BD                          L$495:
02BD    C0 00                                           ..
02BF                          L$496:
02BF    C1 00                                           ..
02C1                          L$497:
02C1    C2 00                                           ..
02C3                          L$498:
02C3    C3 00                                           ..
02C5                          L$499:
02C5    C4 00                                           ..
02C7                          L$500:
02C7    C5 00                                           ..
02C9                          L$501:
02C9    C6 00                                           ..
02CB                          L$502:
02CB    C7 00                                           ..
02CD                          L$503:
02CD    C8 00                                           ..
02CF                          L$504:
02CF    C9 00                                           ..
02D1                          L$505:
02D1    CA 00                                           ..
02D3                          L$506:
02D3    CB 00                                           ..
02D5                          L$507:
02D5    CC 00                                           ..
02D7                          L$508:
02D7    CD 00                                           ..
02D9                          L$509:
02D9    CE 00                                           ..
02DB                          L$510:
02DB    CF 00                                           ..
02DD                          L$511:
02DD    D0 00                                           ..
02DF                          L$512:
02DF    D1 00                                           ..
02E1                          L$513:
02E1    D2 00                                           ..
02E3                          L$514:
02E3    D3 00                                           ..
02E5                          L$515:
02E5    D4 00                                           ..
02E7                          L$516:
02E7    D5 00                                           ..
02E9                          L$517:
02E9    D6 00                                           ..
02EB                          L$518:
02EB    D7 00                                           ..
02ED                          L$519:
02ED    D8 00                                           ..
02EF                          L$520:
02EF    D9 00                                           ..
02F1                          L$521:
02F1    DA 00                                           ..
02F3                          L$522:
02F3    DB 00                                           ..
02F5                          L$523:
02F5    DC 00                                           ..
02F7                          L$524:
02F7    DD 00                                           ..
02F9                          L$525:
02F9    DE 00                                           ..
02FB                          L$526:
02FB    DF 00                                           ..
02FD                          L$527:
02FD    E0 00                                           ..
02FF                          L$528:
02FF    E1 00                                           ..
0301                          L$529:
0301    E2 00                                           ..
0303                          L$530:
0303    E3 00                                           ..
0305                          L$531:
0305    E4 00                                           ..
0307                          L$532:
0307    E5 00                                           ..
0309                          L$533:
0309    E6 00                                           ..
030B                          L$534:
030B    E7 00                                           ..
030D                          L$535:
030D    E8 00                                           ..
030F                          L$536:
030F    E9 00                                           ..
0311                          L$537:
0311    EA 00                                           ..
0313                          L$538:
0313    EB 00                                           ..
0315                          L$539:
0315    EC 00                                           ..
0317                          L$540:
0317    ED 00                                           ..
0319                          L$541:
0319    EE 00                                           ..
031B                          L$542:
031B    EF 00                                           ..
031D                          L$543:
031D    F0 00                                           ..
031F                          L$544:
031F    F1 00                                           ..
0321                          L$545:
0321    F2 00                                           ..
0323                          L$546:
0323    F3 00                                           ..
0325                          L$547:
0325    F4 00                                           ..
0327                          L$548:
0327    F5 00                                           ..
0329                          L$549:
0329    F6 00                                           ..
032B                          L$550:
032B    F7 00                                           ..
032D                          L$551:
032D    F8 00                                           ..
032F                          L$552:
032F    F9 00                                           ..
0331                          L$553:
0331    FA 00                                           ..
0333                          L$554:
0333    FB 00                                           ..
0335                          L$555:
0335    FC 00                                           ..
0337                          L$556:
0337    FD 00                                           ..
0339                          L$557:
0339    FE 00                                           ..
033B                          L$558:
033B    FF 00                                           ..
033D                          L$559:
033D    41 00                                           A.
033F                          L$560:
033F    61 00                                           a.
0341                          L$561:
0341    41 00                                           A.
0343                          L$562:
0343    61 00                                           a.
0345                          L$563:
0345    41 00                                           A.
0347                          L$564:
0347    61 00                                           a.
0349                          L$565:
0349    43 00                                           C.
034B                          L$566:
034B    63 00                                           c.
034D                          L$567:
034D    43 00                                           C.
034F                          L$568:
034F    63 00                                           c.
0351                          L$569:
0351    43 00                                           C.
0353                          L$570:
0353    63 00                                           c.
0355                          L$571:
0355    43 00                                           C.
0357                          L$572:
0357    63 00                                           c.
0359                          L$573:
0359    44 00                                           D.
035B                          L$574:
035B    64 00                                           d.
035D                          L$575:
035D    44 00                                           D.
035F                          L$576:
035F    64 00                                           d.
0361                          L$577:
0361    45 00                                           E.
0363                          L$578:
0363    65 00                                           e.
0365                          L$579:
0365    45 00                                           E.
0367                          L$580:
0367    65 00                                           e.
0369                          L$581:
0369    45 00                                           E.
036B                          L$582:
036B    65 00                                           e.
036D                          L$583:
036D    45 00                                           E.
036F                          L$584:
036F    65 00                                           e.
0371                          L$585:
0371    45 00                                           E.
0373                          L$586:
0373    65 00                                           e.
0375                          L$587:
0375    47 00                                           G.
0377                          L$588:
0377    67 00                                           g.
0379                          L$589:
0379    47 00                                           G.
037B                          L$590:
037B    67 00                                           g.
037D                          L$591:
037D    47 00                                           G.
037F                          L$592:
037F    67 00                                           g.
0381                          L$593:
0381    47 00                                           G.
0383                          L$594:
0383    67 00                                           g.
0385                          L$595:
0385    48 00                                           H.
0387                          L$596:
0387    68 00                                           h.
0389                          L$597:
0389    48 00                                           H.
038B                          L$598:
038B    68 00                                           h.
038D                          L$599:
038D    49 00                                           I.
038F                          L$600:
038F    69 00                                           i.
0391                          L$601:
0391    49 00                                           I.
0393                          L$602:
0393    69 00                                           i.
0395                          L$603:
0395    49 00                                           I.
0397                          L$604:
0397    69 00                                           i.
0399                          L$605:
0399    49 00                                           I.
039B                          L$606:
039B    69 00                                           i.
039D                          L$607:
039D    49 00                                           I.
039F                          L$608:
039F    69 00                                           i.
03A1                          L$609:
03A1    49 4A 00                                        IJ.
03A4                          L$610:
03A4    69 6A 00                                        ij.
03A7                          L$611:
03A7    4A 00                                           J.
03A9                          L$612:
03A9    6A 00                                           j.
03AB                          L$613:
03AB    4B 00                                           K.
03AD                          L$614:
03AD    6B 00                                           k.
03AF                          L$615:
03AF    6B 00                                           k.
03B1                          L$616:
03B1    4C 00                                           L.
03B3                          L$617:
03B3    6C 00                                           l.
03B5                          L$618:
03B5    4C 00                                           L.
03B7                          L$619:
03B7    6C 00                                           l.
03B9                          L$620:
03B9    4C 00                                           L.
03BB                          L$621:
03BB    6C 00                                           l.
03BD                          L$622:
03BD    4C 00                                           L.
03BF                          L$623:
03BF    6C 00                                           l.
03C1                          L$624:
03C1    4C 00                                           L.
03C3                          L$625:
03C3    6C 00                                           l.
03C5                          L$626:
03C5    4E 00                                           N.
03C7                          L$627:
03C7    6E 00                                           n.
03C9                          L$628:
03C9    4E 00                                           N.
03CB                          L$629:
03CB    6E 00                                           n.
03CD                          L$630:
03CD    4E 00                                           N.
03CF                          L$631:
03CF    6E 00                                           n.
03D1                          L$632:
03D1    27 6E 00                                        'n.
03D4                          L$633:
03D4    4E 00                                           N.
03D6                          L$634:
03D6    6E 00                                           n.
03D8                          L$635:
03D8    4F 00                                           O.
03DA                          L$636:
03DA    6F 00                                           o.
03DC                          L$637:
03DC    4F 00                                           O.
03DE                          L$638:
03DE    6F 00                                           o.
03E0                          L$639:
03E0    4F 00                                           O.
03E2                          L$640:
03E2    6F 00                                           o.
03E4                          L$641:
03E4    4F 45 00                                        OE.
03E7                          L$642:
03E7    6F 65 00                                        oe.
03EA                          L$643:
03EA    52 00                                           R.
03EC                          L$644:
03EC    72 00                                           r.
03EE                          L$645:
03EE    52 00                                           R.
03F0                          L$646:
03F0    72 00                                           r.
03F2                          L$647:
03F2    52 00                                           R.
03F4                          L$648:
03F4    72 00                                           r.
03F6                          L$649:
03F6    53 00                                           S.
03F8                          L$650:
03F8    73 00                                           s.
03FA                          L$651:
03FA    53 00                                           S.
03FC                          L$652:
03FC    73 00                                           s.
03FE                          L$653:
03FE    53 00                                           S.
0400                          L$654:
0400    73 00                                           s.
0402                          L$655:
0402    53 00                                           S.
0404                          L$656:
0404    73 00                                           s.
0406                          L$657:
0406    54 00                                           T.
0408                          L$658:
0408    74 00                                           t.
040A                          L$659:
040A    54 00                                           T.
040C                          L$660:
040C    74 00                                           t.
040E                          L$661:
040E    54 00                                           T.
0410                          L$662:
0410    74 00                                           t.
0412                          L$663:
0412    55 00                                           U.
0414                          L$664:
0414    75 00                                           u.
0416                          L$665:
0416    55 00                                           U.
0418                          L$666:
0418    75 00                                           u.
041A                          L$667:
041A    55 00                                           U.
041C                          L$668:
041C    75 00                                           u.
041E                          L$669:
041E    55 00                                           U.
0420                          L$670:
0420    75 00                                           u.
0422                          L$671:
0422    55 00                                           U.
0424                          L$672:
0424    75 00                                           u.
0426                          L$673:
0426    55 00                                           U.
0428                          L$674:
0428    75 00                                           u.
042A                          L$675:
042A    57 00                                           W.
042C                          L$676:
042C    77 00                                           w.
042E                          L$677:
042E    59 00                                           Y.
0430                          L$678:
0430    79 00                                           y.
0432                          L$679:
0432    59 00                                           Y.
0434                          L$680:
0434    5A 00                                           Z.
0436                          L$681:
0436    7A 00                                           z.
0438                          L$682:
0438    5A 00                                           Z.
043A                          L$683:
043A    7A 00                                           z.
043C                          L$684:
043C    5A 00                                           Z.
043E                          L$685:
043E    7A 00                                           z.
0440                          L$686:
0440    73 00                                           s.
0442                          L$687:
0442    45 00                                           E.
0444                          L$688:
0444    00                                              .
0445                          L$689:
0445    2C 00                                           ,.
0447                          L$690:
0447    00                                              .
0448                          L$691:
0448    2C 2C 00                                        ,,.
044B                          L$692:
044B    2E 2E 2E 00                                     ....
044F                          L$693:
044F    2B 00                                           +.
0451                          L$694:
0451    2B 00                                           +.
0453                          L$695:
0453    00                                              .
0454                          L$696:
0454    25 00                                           %.
0456                          L$697:
0456    53 00                                           S.
0458                          L$698:
0458    3C 00                                           <.
045A                          L$699:
045A    53 00                                           S.
045C                          L$700:
045C    54 00                                           T.
045E                          L$701:
045E    5A 00                                           Z.
0460                          L$702:
0460    5A 00                                           Z.
0462                          L$703:
0462    00                                              .
0463                          L$704:
0463    27 00                                           '.
0465                          L$705:
0465    27 00                                           '.
0467                          L$706:
0467    22 00                                           ".
0469                          L$707:
0469    22 00                                           ".
046B                          L$708:
046B    95 00                                           ..
046D                          L$709:
046D    2D 00                                           -.
046F                          L$710:
046F    2D 00                                           -.
0471                          L$711:
0471    00                                              .
0472                          L$712:
0472    54 4D 00                                        TM.
0475                          L$713:
0475    73 00                                           s.
0477                          L$714:
0477    3E 00                                           >.
0479                          L$715:
0479    73 00                                           s.
047B                          L$716:
047B    74 00                                           t.
047D                          L$717:
047D    7A 00                                           z.
047F                          L$718:
047F    7A 00                                           z.
0481                          L$719:
0481    20 00                                            .
0483                          L$720:
0483    5E 00                                           ^.
0485                          L$721:
0485    5E 00                                           ^.
0487                          L$722:
0487    4C 00                                           L.
0489                          L$723:
0489    A4 00                                           ..
048B                          L$724:
048B    41 00                                           A.
048D                          L$725:
048D    A6 00                                           ..
048F                          L$726:
048F    A7 00                                           ..
0491                          L$727:
0491    A8 00                                           ..
0493                          L$728:
0493    A9 00                                           ..
0495                          L$729:
0495    53 00                                           S.
0497                          L$730:
0497    AB 00                                           ..
0499                          L$731:
0499    AC 00                                           ..
049B                          L$732:
049B    AD 00                                           ..
049D                          L$733:
049D    AE 00                                           ..
049F                          L$734:
049F    5A 00                                           Z.
04A1                          L$735:
04A1    B0 00                                           ..
04A3                          L$736:
04A3    B1 00                                           ..
04A5                          L$737:
04A5    2C 00                                           ,.
04A7                          L$738:
04A7    6C 00                                           l.
04A9                          L$739:
04A9    B4 00                                           ..
04AB                          L$740:
04AB    B5 00                                           ..
04AD                          L$741:
04AD    B6 00                                           ..
04AF                          L$742:
04AF    B7 00                                           ..
04B1                          L$743:
04B1    B8 00                                           ..
04B3                          L$744:
04B3    61 00                                           a.
04B5                          L$745:
04B5    73 00                                           s.
04B7                          L$746:
04B7    BB 00                                           ..
04B9                          L$747:
04B9    4C 00                                           L.
04BB                          L$748:
04BB    22 00                                           ".
04BD                          L$749:
04BD    6C 00                                           l.
04BF                          L$750:
04BF    7A 00                                           z.
04C1                          L$751:
04C1    52 00                                           R.
04C3                          L$752:
04C3    C1 00                                           ..
04C5                          L$753:
04C5    C2 00                                           ..
04C7                          L$754:
04C7    41 00                                           A.
04C9                          L$755:
04C9    C4 00                                           ..
04CB                          L$756:
04CB    4C 00                                           L.
04CD                          L$757:
04CD    43 00                                           C.
04CF                          L$758:
04CF    C7 00                                           ..
04D1                          L$759:
04D1    43 00                                           C.
04D3                          L$760:
04D3    C9 00                                           ..
04D5                          L$761:
04D5    45 00                                           E.
04D7                          L$762:
04D7    CB 00                                           ..
04D9                          L$763:
04D9    45 00                                           E.
04DB                          L$764:
04DB    CD 00                                           ..
04DD                          L$765:
04DD    CE 00                                           ..
04DF                          L$766:
04DF    44 00                                           D.
04E1                          L$767:
04E1    44 00                                           D.
04E3                          L$768:
04E3    4E 00                                           N.
04E5                          L$769:
04E5    4E 00                                           N.
04E7                          L$770:
04E7    D3 00                                           ..
04E9                          L$771:
04E9    D4 00                                           ..
04EB                          L$772:
04EB    4F 00                                           O.
04ED                          L$773:
04ED    D6 00                                           ..
04EF                          L$774:
04EF    D7 00                                           ..
04F1                          L$775:
04F1    52 00                                           R.
04F3                          L$776:
04F3    55 00                                           U.
04F5                          L$777:
04F5    DA 00                                           ..
04F7                          L$778:
04F7    55 00                                           U.
04F9                          L$779:
04F9    DC 00                                           ..
04FB                          L$780:
04FB    DD 00                                           ..
04FD                          L$781:
04FD    54 00                                           T.
04FF                          L$782:
04FF    DF 00                                           ..
0501                          L$783:
0501    72 00                                           r.
0503                          L$784:
0503    E1 00                                           ..
0505                          L$785:
0505    E2 00                                           ..
0507                          L$786:
0507    61 00                                           a.
0509                          L$787:
0509    E4 00                                           ..
050B                          L$788:
050B    6C 00                                           l.
050D                          L$789:
050D    63 00                                           c.
050F                          L$790:
050F    E7 00                                           ..
0511                          L$791:
0511    63 00                                           c.
0513                          L$792:
0513    E9 00                                           ..
0515                          L$793:
0515    65 00                                           e.
0517                          L$794:
0517    EB 00                                           ..
0519                          L$795:
0519    65 00                                           e.
051B                          L$796:
051B    ED 00                                           ..
051D                          L$797:
051D    EE 00                                           ..
051F                          L$798:
051F    64 00                                           d.
0521                          L$799:
0521    64 00                                           d.
0523                          L$800:
0523    6E 00                                           n.
0525                          L$801:
0525    6E 00                                           n.
0527                          L$802:
0527    F3 00                                           ..
0529                          L$803:
0529    F4 00                                           ..
052B                          L$804:
052B    6F 00                                           o.
052D                          L$805:
052D    F6 00                                           ..
052F                          L$806:
052F    F7 00                                           ..
0531                          L$807:
0531    72 00                                           r.
0533                          L$808:
0533    75 00                                           u.
0535                          L$809:
0535    FA 00                                           ..
0537                          L$810:
0537    75 00                                           u.
0539                          L$811:
0539    75 00                                           u.
053B                          L$812:
053B    FD 00                                           ..
053D                          L$813:
053D    74 00                                           t.
053F                          L$814:
053F    27 00                                           '.
0541                          L$815:
0541    45 00                                           E.
0543                          L$816:
0543    00                                              .
0544                          L$817:
0544    2C 00                                           ,.
0546                          L$818:
0546    66 00                                           f.
0548                          L$819:
0548    2C 2C 00                                        ,,.
054B                          L$820:
054B    2E 2E 2E 00                                     ....
054F                          L$821:
054F    2B 00                                           +.
0551                          L$822:
0551    2B 00                                           +.
0553                          L$823:
0553    5E 00                                           ^.
0555                          L$824:
0555    25 00                                           %.
0557                          L$825:
0557    53 00                                           S.
0559                          L$826:
0559    3C 00                                           <.
055B                          L$827:
055B    4F 45 00                                        OE.
055E                          L$828:
055E    00                                              .
055F                          L$829:
055F    5A 00                                           Z.
0561                          L$830:
0561    00                                              .
0562                          L$831:
0562    00                                              .
0563                          L$832:
0563    27 00                                           '.
0565                          L$833:
0565    27 00                                           '.
0567                          L$834:
0567    22 00                                           ".
0569                          L$835:
0569    22 00                                           ".
056B                          L$836:
056B    95 00                                           ..
056D                          L$837:
056D    2D 00                                           -.
056F                          L$838:
056F    2D 00                                           -.
0571                          L$839:
0571    7E 00                                           ~.
0573                          L$840:
0573    54 4D 00                                        TM.
0576                          L$841:
0576    73 00                                           s.
0578                          L$842:
0578    3E 00                                           >.
057A                          L$843:
057A    6F 65 00                                        oe.
057D                          L$844:
057D    00                                              .
057E                          L$845:
057E    7A 00                                           z.
0580                          L$846:
0580    59 00                                           Y.
0582                          L$847:
0582    A0 00                                           ..
0584                          L$848:
0584    A1 00                                           ..
0586                          L$849:
0586    A2 00                                           ..
0588                          L$850:
0588    A3 00                                           ..
058A                          L$851:
058A    A4 00                                           ..
058C                          L$852:
058C    A5 00                                           ..
058E                          L$853:
058E    A6 00                                           ..
0590                          L$854:
0590    A7 00                                           ..
0592                          L$855:
0592    A8 00                                           ..
0594                          L$856:
0594    A9 00                                           ..
0596                          L$857:
0596    AA 00                                           ..
0598                          L$858:
0598    AB 00                                           ..
059A                          L$859:
059A    AC 00                                           ..
059C                          L$860:
059C    AD 00                                           ..
059E                          L$861:
059E    AE 00                                           ..
05A0                          L$862:
05A0    AF 00                                           ..
05A2                          L$863:
05A2    B0 00                                           ..
05A4                          L$864:
05A4    B1 00                                           ..
05A6                          L$865:
05A6    B2 00                                           ..
05A8                          L$866:
05A8    B3 00                                           ..
05AA                          L$867:
05AA    B4 00                                           ..
05AC                          L$868:
05AC    B5 00                                           ..
05AE                          L$869:
05AE    B6 00                                           ..
05B0                          L$870:
05B0    B7 00                                           ..
05B2                          L$871:
05B2    B8 00                                           ..
05B4                          L$872:
05B4    B9 00                                           ..
05B6                          L$873:
05B6    BA 00                                           ..
05B8                          L$874:
05B8    BB 00                                           ..
05BA                          L$875:
05BA    BC 00                                           ..
05BC                          L$876:
05BC    BD 00                                           ..
05BE                          L$877:
05BE    BE 00                                           ..
05C0                          L$878:
05C0    BF 00                                           ..
05C2                          L$879:
05C2    C0 00                                           ..
05C4                          L$880:
05C4    C1 00                                           ..
05C6                          L$881:
05C6    C2 00                                           ..
05C8                          L$882:
05C8    C3 00                                           ..
05CA                          L$883:
05CA    C4 00                                           ..
05CC                          L$884:
05CC    C5 00                                           ..
05CE                          L$885:
05CE    C6 00                                           ..
05D0                          L$886:
05D0    C7 00                                           ..
05D2                          L$887:
05D2    C8 00                                           ..
05D4                          L$888:
05D4    C9 00                                           ..
05D6                          L$889:
05D6    CA 00                                           ..
05D8                          L$890:
05D8    CB 00                                           ..
05DA                          L$891:
05DA    CC 00                                           ..
05DC                          L$892:
05DC    CD 00                                           ..
05DE                          L$893:
05DE    CE 00                                           ..
05E0                          L$894:
05E0    CF 00                                           ..
05E2                          L$895:
05E2    D0 00                                           ..
05E4                          L$896:
05E4    D1 00                                           ..
05E6                          L$897:
05E6    D2 00                                           ..
05E8                          L$898:
05E8    D3 00                                           ..
05EA                          L$899:
05EA    D4 00                                           ..
05EC                          L$900:
05EC    D5 00                                           ..
05EE                          L$901:
05EE    D6 00                                           ..
05F0                          L$902:
05F0    D7 00                                           ..
05F2                          L$903:
05F2    D8 00                                           ..
05F4                          L$904:
05F4    D9 00                                           ..
05F6                          L$905:
05F6    DA 00                                           ..
05F8                          L$906:
05F8    DB 00                                           ..
05FA                          L$907:
05FA    DC 00                                           ..
05FC                          L$908:
05FC    DD 00                                           ..
05FE                          L$909:
05FE    DE 00                                           ..
0600                          L$910:
0600    DF 00                                           ..
0602                          L$911:
0602    E0 00                                           ..
0604                          L$912:
0604    E1 00                                           ..
0606                          L$913:
0606    E2 00                                           ..
0608                          L$914:
0608    E3 00                                           ..
060A                          L$915:
060A    E4 00                                           ..
060C                          L$916:
060C    E5 00                                           ..
060E                          L$917:
060E    E6 00                                           ..
0610                          L$918:
0610    E7 00                                           ..
0612                          L$919:
0612    E8 00                                           ..
0614                          L$920:
0614    E9 00                                           ..
0616                          L$921:
0616    EA 00                                           ..
0618                          L$922:
0618    EB 00                                           ..
061A                          L$923:
061A    EC 00                                           ..
061C                          L$924:
061C    ED 00                                           ..
061E                          L$925:
061E    EE 00                                           ..
0620                          L$926:
0620    EF 00                                           ..
0622                          L$927:
0622    F0 00                                           ..
0624                          L$928:
0624    F1 00                                           ..
0626                          L$929:
0626    F2 00                                           ..
0628                          L$930:
0628    F3 00                                           ..
062A                          L$931:
062A    F4 00                                           ..
062C                          L$932:
062C    F5 00                                           ..
062E                          L$933:
062E    F6 00                                           ..
0630                          L$934:
0630    F7 00                                           ..
0632                          L$935:
0632    F8 00                                           ..
0634                          L$936:
0634    F9 00                                           ..
0636                          L$937:
0636    FA 00                                           ..
0638                          L$938:
0638    FB 00                                           ..
063A                          L$939:
063A    FC 00                                           ..
063C                          L$940:
063C    FD 00                                           ..
063E                          L$941:
063E    FE 00                                           ..
0640                          L$942:
0640    FF 00                                           ..
0642                          L$943:
0642    71 75 6F 74 00                                  quot.
0647                          L$944:
0647    22 00                                           ".
0649                          L$945:
0649    61 6D 70 00                                     amp.
064D                          L$946:
064D    26 00                                           &.
064F                          L$947:
064F    6C 74 00                                        lt.
0652                          L$948:
0652    3C 00                                           <.
0654                          L$949:
0654    67 74 00                                        gt.
0657                          L$950:
0657    3E 00                                           >.
0659                          L$951:
0659    6E 62 73 70 00                                  nbsp.
065E                          L$952:
065E    1F 00                                           ..
0660                          L$953:
0660    6C 61 71 75 6F 00                               laquo.
0666                          L$954:
0666    3C 3C 00                                        <<.
0669                          L$955:
0669    72 61 71 75 6F 00                               raquo.
066F                          L$956:
066F    3E 3E 00                                        >>.
0672                          L$957:
0672    62 75 6C 6C 00                                  bull.
0677                          L$958:
0677    95 00                                           ..
0679                          L$959:
0679    69 65 78 63 6C 00                               iexcl.
067F                          L$960:
067F    A1 00                                           ..
0681                          L$961:
0681    63 65 6E 74 00                                  cent.
0686                          L$962:
0686    A2 00                                           ..
0688                          L$963:
0688    70 6F 75 6E 64 00                               pound.
068E                          L$964:
068E    A3 00                                           ..
0690                          L$965:
0690    63 75 72 72 65 6E 00                            curren.
0697                          L$966:
0697    A4 00                                           ..
0699                          L$967:
0699    79 65 6E 00                                     yen.
069D                          L$968:
069D    A5 00                                           ..
069F                          L$969:
069F    62 72 76 62 61 72 00                            brvbar.
06A6                          L$970:
06A6    A6 00                                           ..
06A8                          L$971:
06A8    73 65 63 74 00                                  sect.
06AD                          L$972:
06AD    A7 00                                           ..
06AF                          L$973:
06AF    75 6D 6C 00                                     uml.
06B3                          L$974:
06B3    A8 00                                           ..
06B5                          L$975:
06B5    63 6F 70 79 00                                  copy.
06BA                          L$976:
06BA    A9 00                                           ..
06BC                          L$977:
06BC    6F 72 64 66 00                                  ordf.
06C1                          L$978:
06C1    AA 00                                           ..
06C3                          L$979:
06C3    6C 61 71 75 6F 00                               laquo.
06C9                          L$980:
06C9    AB 00                                           ..
06CB                          L$981:
06CB    6E 6F 74 00                                     not.
06CF                          L$982:
06CF    AC 00                                           ..
06D1                          L$983:
06D1    73 68 79 00                                     shy.
06D5                          L$984:
06D5    AD 00                                           ..
06D7                          L$985:
06D7    72 65 67 00                                     reg.
06DB                          L$986:
06DB    AE 00                                           ..
06DD                          L$987:
06DD    6D 61 63 72 00                                  macr.
06E2                          L$988:
06E2    AF 00                                           ..
06E4                          L$989:
06E4    64 65 67 00                                     deg.
06E8                          L$990:
06E8    B0 00                                           ..
06EA                          L$991:
06EA    70 6C 75 73 6D 6E 00                            plusmn.
06F1                          L$992:
06F1    B1 00                                           ..
06F3                          L$993:
06F3    73 75 70 32 00                                  sup2.
06F8                          L$994:
06F8    B2 00                                           ..
06FA                          L$995:
06FA    73 75 70 33 00                                  sup3.
06FF                          L$996:
06FF    B3 00                                           ..
0701                          L$997:
0701    61 63 75 74 65 00                               acute.
0707                          L$998:
0707    B4 00                                           ..
0709                          L$999:
0709    6D 69 63 72 6F 00                               micro.
070F                          L$1000:
070F    B5 00                                           ..
0711                          L$1001:
0711    70 61 72 61 00                                  para.
0716                          L$1002:
0716    B6 00                                           ..
0718                          L$1003:
0718    6D 69 64 64 6F 74 00                            middot.
071F                          L$1004:
071F    B7 00                                           ..
0721                          L$1005:
0721    63 65 64 69 6C 00                               cedil.
0727                          L$1006:
0727    B8 00                                           ..
0729                          L$1007:
0729    73 75 70 31 00                                  sup1.
072E                          L$1008:
072E    B9 00                                           ..
0730                          L$1009:
0730    6F 72 64 6D 00                                  ordm.
0735                          L$1010:
0735    BA 00                                           ..
0737                          L$1011:
0737    72 61 71 75 6F 00                               raquo.
073D                          L$1012:
073D    BB 00                                           ..
073F                          L$1013:
073F    66 72 61 63 31 34 00                            frac14.
0746                          L$1014:
0746    BC 00                                           ..
0748                          L$1015:
0748    66 72 61 63 31 32 00                            frac12.
074F                          L$1016:
074F    BD 00                                           ..
0751                          L$1017:
0751    66 72 61 63 33 34 00                            frac34.
0758                          L$1018:
0758    BE 00                                           ..
075A                          L$1019:
075A    69 71 75 65 73 74 00                            iquest.
0761                          L$1020:
0761    BF 00                                           ..
0763                          L$1021:
0763    41 67 72 61 76 65 00                            Agrave.
076A                          L$1022:
076A    C0 00                                           ..
076C                          L$1023:
076C    41 61 63 75 74 65 00                            Aacute.
0773                          L$1024:
0773    C1 00                                           ..
0775                          L$1025:
0775    41 63 69 72 63 00                               Acirc.
077B                          L$1026:
077B    C2 00                                           ..
077D                          L$1027:
077D    41 74 69 6C 64 65 00                            Atilde.
0784                          L$1028:
0784    C3 00                                           ..
0786                          L$1029:
0786    41 75 6D 6C 00                                  Auml.
078B                          L$1030:
078B    C4 00                                           ..
078D                          L$1031:
078D    41 72 69 6E 67 00                               Aring.
0793                          L$1032:
0793    C5 00                                           ..
0795                          L$1033:
0795    41 45 6C 69 67 00                               AElig.
079B                          L$1034:
079B    C6 00                                           ..
079D                          L$1035:
079D    43 63 65 64 69 6C 00                            Ccedil.
07A4                          L$1036:
07A4    C7 00                                           ..
07A6                          L$1037:
07A6    45 67 72 61 76 65 00                            Egrave.
07AD                          L$1038:
07AD    C8 00                                           ..
07AF                          L$1039:
07AF    45 61 63 75 74 65 00                            Eacute.
07B6                          L$1040:
07B6    C9 00                                           ..
07B8                          L$1041:
07B8    45 63 69 72 63 00                               Ecirc.
07BE                          L$1042:
07BE    CA 00                                           ..
07C0                          L$1043:
07C0    45 75 6D 6C 00                                  Euml.
07C5                          L$1044:
07C5    CB 00                                           ..
07C7                          L$1045:
07C7    49 67 72 61 76 65 00                            Igrave.
07CE                          L$1046:
07CE    CC 00                                           ..
07D0                          L$1047:
07D0    49 61 63 75 74 65 00                            Iacute.
07D7                          L$1048:
07D7    CD 00                                           ..
07D9                          L$1049:
07D9    49 63 69 72 63 00                               Icirc.
07DF                          L$1050:
07DF    CE 00                                           ..
07E1                          L$1051:
07E1    49 75 6D 6C 00                                  Iuml.
07E6                          L$1052:
07E6    CF 00                                           ..
07E8                          L$1053:
07E8    45 54 48 00                                     ETH.
07EC                          L$1054:
07EC    D0 00                                           ..
07EE                          L$1055:
07EE    4E 74 69 6C 64 65 00                            Ntilde.
07F5                          L$1056:
07F5    D1 00                                           ..
07F7                          L$1057:
07F7    4F 67 72 61 76 65 00                            Ograve.
07FE                          L$1058:
07FE    D2 00                                           ..
0800                          L$1059:
0800    4F 61 63 75 74 65 00                            Oacute.
0807                          L$1060:
0807    D3 00                                           ..
0809                          L$1061:
0809    4F 63 69 72 63 00                               Ocirc.
080F                          L$1062:
080F    D4 00                                           ..
0811                          L$1063:
0811    4F 74 69 6C 64 65 00                            Otilde.
0818                          L$1064:
0818    D5 00                                           ..
081A                          L$1065:
081A    4F 75 6D 6C 00                                  Ouml.
081F                          L$1066:
081F    D6 00                                           ..
0821                          L$1067:
0821    74 69 6D 65 73 00                               times.
0827                          L$1068:
0827    D7 00                                           ..
0829                          L$1069:
0829    4F 73 6C 61 73 68 00                            Oslash.
0830                          L$1070:
0830    D8 00                                           ..
0832                          L$1071:
0832    55 67 72 61 76 65 00                            Ugrave.
0839                          L$1072:
0839    D9 00                                           ..
083B                          L$1073:
083B    55 61 63 75 74 65 00                            Uacute.
0842                          L$1074:
0842    DA 00                                           ..
0844                          L$1075:
0844    55 63 69 72 63 00                               Ucirc.
084A                          L$1076:
084A    DB 00                                           ..
084C                          L$1077:
084C    55 75 6D 6C 00                                  Uuml.
0851                          L$1078:
0851    DC 00                                           ..
0853                          L$1079:
0853    59 61 63 75 74 65 00                            Yacute.
085A                          L$1080:
085A    DD 00                                           ..
085C                          L$1081:
085C    54 48 4F 52 4E 00                               THORN.
0862                          L$1082:
0862    DE 00                                           ..
0864                          L$1083:
0864    73 7A 6C 69 67 00                               szlig.
086A                          L$1084:
086A    DF 00                                           ..
086C                          L$1085:
086C    61 67 72 61 76 65 00                            agrave.
0873                          L$1086:
0873    E0 00                                           ..
0875                          L$1087:
0875    61 61 63 75 74 65 00                            aacute.
087C                          L$1088:
087C    E1 00                                           ..
087E                          L$1089:
087E    61 63 69 72 63 00                               acirc.
0884                          L$1090:
0884    E2 00                                           ..
0886                          L$1091:
0886    61 74 69 6C 64 65 00                            atilde.
088D                          L$1092:
088D    E3 00                                           ..
088F                          L$1093:
088F    61 75 6D 6C 00                                  auml.
0894                          L$1094:
0894    E4 00                                           ..
0896                          L$1095:
0896    61 72 69 6E 67 00                               aring.
089C                          L$1096:
089C    E5 00                                           ..
089E                          L$1097:
089E    61 65 6C 69 67 00                               aelig.
08A4                          L$1098:
08A4    E6 00                                           ..
08A6                          L$1099:
08A6    63 63 65 64 69 6C 00                            ccedil.
08AD                          L$1100:
08AD    E7 00                                           ..
08AF                          L$1101:
08AF    65 67 72 61 76 65 00                            egrave.
08B6                          L$1102:
08B6    E8 00                                           ..
08B8                          L$1103:
08B8    65 61 63 75 74 65 00                            eacute.
08BF                          L$1104:
08BF    E9 00                                           ..
08C1                          L$1105:
08C1    65 63 69 72 63 00                               ecirc.
08C7                          L$1106:
08C7    EA 00                                           ..
08C9                          L$1107:
08C9    65 75 6D 6C 00                                  euml.
08CE                          L$1108:
08CE    EB 00                                           ..
08D0                          L$1109:
08D0    69 67 72 61 76 65 00                            igrave.
08D7                          L$1110:
08D7    EC 00                                           ..
08D9                          L$1111:
08D9    69 61 63 75 74 65 00                            iacute.
08E0                          L$1112:
08E0    ED 00                                           ..
08E2                          L$1113:
08E2    69 63 69 72 63 00                               icirc.
08E8                          L$1114:
08E8    EE 00                                           ..
08EA                          L$1115:
08EA    69 75 6D 6C 00                                  iuml.
08EF                          L$1116:
08EF    EF 00                                           ..
08F1                          L$1117:
08F1    65 74 68 00                                     eth.
08F5                          L$1118:
08F5    F0 00                                           ..
08F7                          L$1119:
08F7    6E 74 69 6C 64 65 00                            ntilde.
08FE                          L$1120:
08FE    F1 00                                           ..
0900                          L$1121:
0900    6F 67 72 61 76 65 00                            ograve.
0907                          L$1122:
0907    F2 00                                           ..
0909                          L$1123:
0909    6F 61 63 75 74 65 00                            oacute.
0910                          L$1124:
0910    F3 00                                           ..
0912                          L$1125:
0912    6F 63 69 72 63 00                               ocirc.
0918                          L$1126:
0918    F4 00                                           ..
091A                          L$1127:
091A    6F 74 69 6C 64 65 00                            otilde.
0921                          L$1128:
0921    F5 00                                           ..
0923                          L$1129:
0923    6F 75 6D 6C 00                                  ouml.
0928                          L$1130:
0928    F6 00                                           ..
092A                          L$1131:
092A    64 69 76 69 64 65 00                            divide.
0931                          L$1132:
0931    F7 00                                           ..
0933                          L$1133:
0933    6F 73 6C 61 73 68 00                            oslash.
093A                          L$1134:
093A    F8 00                                           ..
093C                          L$1135:
093C    75 67 72 61 76 65 00                            ugrave.
0943                          L$1136:
0943    F9 00                                           ..
0945                          L$1137:
0945    75 61 63 75 74 65 00                            uacute.
094C                          L$1138:
094C    FA 00                                           ..
094E                          L$1139:
094E    75 63 69 72 63 00                               ucirc.
0954                          L$1140:
0954    FB 00                                           ..
0956                          L$1141:
0956    75 75 6D 6C 00                                  uuml.
095B                          L$1142:
095B    FC 00                                           ..
095D                          L$1143:
095D    79 61 63 75 74 65 00                            yacute.
0964                          L$1144:
0964    FD 00                                           ..
0966                          L$1145:
0966    74 68 6F 72 6E 00                               thorn.
096C                          L$1146:
096C    FE 00                                           ..
096E                          L$1147:
096E    79 75 6D 6C 00                                  yuml.
0973                          L$1148:
0973    FF 00                                           ..
0975                          L$1149:
0975    62 6C 61 63 6B 00                               black.
097B                          L$1150:
097B    77 68 69 74 65 00                               white.
0981                          L$1151:
0981    67 72 61 79 00                                  gray.
0986                          L$1152:
0986    67 72 65 79 00                                  grey.
098B                          L$1153:
098B    73 69 6C 76 65 72 00                            silver.
0992                          L$1154:
0992    72 65 64 00                                     red.
0996                          L$1155:
0996    6D 61 72 6F 6F 6E 00                            maroon.
099D                          L$1156:
099D    79 65 6C 6C 6F 77 00                            yellow.
09A4                          L$1157:
09A4    6F 6C 69 76 65 00                               olive.
09AA                          L$1158:
09AA    6C 69 6D 65 00                                  lime.
09AF                          L$1159:
09AF    67 72 65 65 6E 00                               green.
09B5                          L$1160:
09B5    61 71 75 61 00                                  aqua.
09BA                          L$1161:
09BA    74 65 61 6C 00                                  teal.
09BF                          L$1162:
09BF    62 6C 75 65 00                                  blue.
09C4                          L$1163:
09C4    6E 61 76 79 00                                  navy.
09C9                          L$1164:
09C9    66 75 63 68 73 69 61 00                         fuchsia.
09D1                          L$1165:
09D1    70 75 72 70 6C 65 00                            purple.
09D8                          L$1166:
09D8    6F 72 61 6E 67 65 00                            orange.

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
0012    75 04                     JNE         L$1167 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$1168 
0018                          L$1167:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 12 00                  MOV         AX,0x0012 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$1169 
0026                          L$1168:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$1169:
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
0012    75 04                     JNE         L$1170 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$1171 
0018                          L$1170:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$1172 
0026                          L$1171:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$1172:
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
0012    75 04                     JNE         L$1173 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$1174 
0018                          L$1173:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$1175 
0026                          L$1174:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$1175:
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
			Parser_TEXT		00001944
char const far * far ampersandEscapeSequences[]
			_DATA			00000900
char const far * far HTMLParser::GetUnicodeString( int )
			Parser_TEXT		00000C0A
char far AttributeParser::attributeStringBuffer[]
			_BSS			00000008
char unsigned far HTMLParser::ParseColourCode( char const far * )
			Parser_TEXT		000017EF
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
