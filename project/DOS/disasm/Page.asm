Module: F:\DOS\MICROWEB\dev\src\Page.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Page_TEXT BYTE USE16 00000720 bytes
0000                          far Page::Page( App far & ):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    55                        PUSH        BP 
0003    89 E5                     MOV         BP,SP 
0005    50                        PUSH        AX 
0006    89 C6                     MOV         SI,AX 
0008    8E DA                     MOV         DS,DX 
000A    89 DF                     MOV         DI,BX 
000C    89 4E FE                  MOV         word ptr -0x2[BP],CX 
000F    89 C3                     MOV         BX,AX 
0011    89 D1                     MOV         CX,DX 
0013    9A 00 00 00 00            CALL        far Layout::Layout( Page far & ) 
0018    8E DA                     MOV         DS,DX 
001A    89 C3                     MOV         BX,AX 
001C    83 C3 42                  ADD         BX,0x0042 
001F    C6 07 00                  MOV         byte ptr [BX],0x00 
0022    8D 77 BE                  LEA         SI,-0x42[BX] 
0025    89 BC 46 02               MOV         word ptr 0x246[SI],DI 
0029    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
002C    89 84 48 02               MOV         word ptr 0x248[SI],AX 
0030    89 F0                     MOV         AX,SI 
0032    89 EC                     MOV         SP,BP 
0034    5D                        POP         BP 
0035    5F                        POP         DI 
0036    5E                        POP         SI 
0037    CB                        RETF        

Routine Size: 56 bytes,    Routine Base: Page_TEXT + 0000

0038                          void far Page::Reset():
0038    53                        PUSH        BX 
0039    51                        PUSH        CX 
003A    56                        PUSH        SI 
003B    55                        PUSH        BP 
003C    89 E5                     MOV         BP,SP 
003E    83 EC 08                  SUB         SP,0x0008 
0041    57                        PUSH        DI 
0042    89 EF                     MOV         DI,BP 
0044    F7 DF                     NEG         DI 
0046    89 C6                     MOV         SI,AX 
0048    89 56 FE                  MOV         word ptr -0x2[BP],DX 
004B    B8 00 00                  MOV         AX,Page_DATA2 
004E    50                        PUSH        AX 
004F    B8 00 00                  MOV         AX,offset L$45 
0052    50                        PUSH        AX 
0053    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0058    83 C4 04                  ADD         SP,0x0004 
005B    8E DA                     MOV         DS,DX 
005D    C5 9C 46 02               LDS         BX,dword ptr 0x246[SI] 
0061    8B 87 2A 1F               MOV         AX,word ptr 0x1f2a[BX] 
0065    8E DA                     MOV         DS,DX 
0067    89 84 4E 02               MOV         word ptr 0x24e[SI],AX 
006B    C7 84 50 02 00 00         MOV         word ptr 0x250[SI],0x0000 
0071    C7 84 56 02 00 00         MOV         word ptr 0x256[SI],0x0000 
0077    C7 84 DE 02 00 00         MOV         word ptr 0x2de[SI],0x0000 
007D    C7 84 58 02 01 00         MOV         word ptr 0x258[SI],0x0001 
0083    8B 84 58 02               MOV         AX,word ptr 0x258[SI] 
0087    89 84 52 02               MOV         word ptr 0x252[SI],AX 
008B    C7 84 54 02 01 00         MOV         word ptr 0x254[SI],0x0001 
0091    C5 9B 00 00               LDS         BX,dword ptr VideoDriver far * far Platform::video[BP+DI] 
0095    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
0098    8B 57 0A                  MOV         DX,word ptr 0xa[BX] 
009B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
009E    89 84 42 02               MOV         word ptr 0x242[SI],AX 
00A2    89 94 44 02               MOV         word ptr 0x244[SI],DX 
00A6    B8 00 00                  MOV         AX,Page_DATA2 
00A9    50                        PUSH        AX 
00AA    B8 20 00                  MOV         AX,offset L$46 
00AD    50                        PUSH        AX 
00AE    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
00B3    83 C4 04                  ADD         SP,0x0004 
00B6    FF B3 0C 00               PUSH        word ptr LinearAllocator far MemoryManager::pageAllocator+0xc[BP+DI] 
00BA    FF B3 1A 00               PUSH        word ptr LinearAllocator far MemoryManager::pageAllocator+0x1a[BP+DI] 
00BE    FF B3 18 00               PUSH        word ptr LinearAllocator far MemoryManager::pageAllocator+0x18[BP+DI] 
00C2    FF B3 12 00               PUSH        word ptr LinearAllocator far MemoryManager::pageAllocator+0x12[BP+DI] 
00C6    FF B3 10 00               PUSH        word ptr LinearAllocator far MemoryManager::pageAllocator+0x10[BP+DI] 
00CA    B8 00 00                  MOV         AX,Page_DATA2 
00CD    50                        PUSH        AX 
00CE    B8 4B 00                  MOV         AX,offset L$47 
00D1    50                        PUSH        AX 
00D2    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
00D7    83 C4 0E                  ADD         SP,0x000e 
00DA    36 A1 04 00               MOV         AX,word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x4 
00DE    8B 93 06 00               MOV         DX,word ptr LinearAllocator far MemoryManager::pageAllocator+0x6[BP+DI] 
00E2    36 A3 08 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x8,AX 
00E6    89 93 0A 00               MOV         word ptr LinearAllocator far MemoryManager::pageAllocator+0xa[BP+DI],DX 
00EA    31 C0                     XOR         AX,AX 
00EC    36 A3 0C 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0xc,AX 
00F0    36 A3 18 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x18,AX 
00F4    36 A3 1A 00               MOV         word ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1a,AX 
00F8    36 A2 1C 00               MOV         byte ptr SS:LinearAllocator far MemoryManager::pageAllocator+0x1c,AL 
00FC    B8 00 00                  MOV         AX,Page_DATA2 
00FF    50                        PUSH        AX 
0100    B8 78 00                  MOV         AX,offset L$48 
0103    50                        PUSH        AX 
0104    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0109    83 C4 04                  ADD         SP,0x0004 
010C    B8 00 00                  MOV         AX,Page_DATA2 
010F    50                        PUSH        AX 
0110    B8 A2 00                  MOV         AX,offset L$49 
0113    50                        PUSH        AX 
0114    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0119    83 C4 04                  ADD         SP,0x0004 
011C    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
011F    8C D2                     MOV         DX,SS 
0121    9A 00 00 00 00            CALL        void far MemBlockAllocator::Reset() 
0126    B8 00 00                  MOV         AX,Page_DATA2 
0129    50                        PUSH        AX 
012A    B8 CE 00                  MOV         AX,offset L$50 
012D    50                        PUSH        AX 
012E    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0133    83 C4 04                  ADD         SP,0x0004 
0136    B8 00 00                  MOV         AX,Page_DATA2 
0139    50                        PUSH        AX 
013A    B8 F9 00                  MOV         AX,offset L$51 
013D    50                        PUSH        AX 
013E    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0143    83 C4 04                  ADD         SP,0x0004 
0146    31 DB                     XOR         BX,BX 
0148    B8 00 00                  MOV         AX,offset LinearAllocator far MemoryManager::pageAllocator 
014B    8C D2                     MOV         DX,SS 
014D    9A 00 00 00 00            CALL        SectionElement::Data far * far SectionElement::Construct( Allocator far &, SectionElement::Type ) 
0152    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0155    89 84 5A 02               MOV         word ptr 0x25a[SI],AX 
0159    89 94 5C 02               MOV         word ptr 0x25c[SI],DX 
015D    52                        PUSH        DX 
015E    FF B4 5A 02               PUSH        word ptr 0x25a[SI] 
0162    B8 00 00                  MOV         AX,Page_DATA2 
0165    50                        PUSH        AX 
0166    B8 1E 01                  MOV         AX,offset L$52 
0169    50                        PUSH        AX 
016A    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
016F    83 C4 08                  ADD         SP,0x0008 
0172    80 66 FB 00               AND         byte ptr -0x5[BP],0x00 
0176    C6 46 F9 01               MOV         byte ptr -0x7[BP],0x01 
017A    80 66 F8 00               AND         byte ptr -0x8[BP],0x00 
017E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0181    8A 84 43 02               MOV         AL,byte ptr 0x243[SI] 
0185    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
0188    B8 00 00                  MOV         AX,Page_DATA2 
018B    50                        PUSH        AX 
018C    B8 4A 01                  MOV         AX,offset L$53 
018F    50                        PUSH        AX 
0190    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0195    83 C4 04                  ADD         SP,0x0004 
0198    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
019B    8B 84 5A 02               MOV         AX,word ptr 0x25a[SI] 
019F    8B 94 5C 02               MOV         DX,word ptr 0x25c[SI] 
01A3    8C D1                     MOV         CX,SS 
01A5    8D 5E F8                  LEA         BX,-0x8[BP] 
01A8    9A 00 00 00 00            CALL        void far Node::SetStyle( ElementStyle const far & ) 
01AD    B8 00 00                  MOV         AX,Page_DATA2 
01B0    50                        PUSH        AX 
01B1    B8 6E 01                  MOV         AX,offset L$54 
01B4    50                        PUSH        AX 
01B5    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
01BA    83 C4 04                  ADD         SP,0x0004 
01BD    B8 00 00                  MOV         AX,Page_DATA2 
01C0    50                        PUSH        AX 
01C1    B8 91 01                  MOV         AX,offset L$55 
01C4    50                        PUSH        AX 
01C5    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
01CA    83 C4 04                  ADD         SP,0x0004 
01CD    89 F0                     MOV         AX,SI 
01CF    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
01D2    9A 00 00 00 00            CALL        void far Layout::Reset() 
01D7    B8 00 00                  MOV         AX,Page_DATA2 
01DA    50                        PUSH        AX 
01DB    B8 B4 01                  MOV         AX,offset L$56 
01DE    50                        PUSH        AX 
01DF    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
01E4    83 C4 04                  ADD         SP,0x0004 
01E7    B8 00 00                  MOV         AX,Page_DATA2 
01EA    50                        PUSH        AX 
01EB    B8 D6 01                  MOV         AX,offset L$57 
01EE    50                        PUSH        AX 
01EF    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
01F4    83 C4 04                  ADD         SP,0x0004 
01F7    5F                        POP         DI 
01F8    89 EC                     MOV         SP,BP 
01FA    5D                        POP         BP 
01FB                          L$1:
01FB    5E                        POP         SI 
01FC    59                        POP         CX 
01FD    5B                        POP         BX 
01FE    CB                        RETF        

Routine Size: 455 bytes,    Routine Base: Page_TEXT + 0038

01FF                          void far Page::SetTitle( char const far * ):
01FF    56                        PUSH        SI 
0200    89 C6                     MOV         SI,AX 
0202    8E DA                     MOV         DS,DX 
0204    8B 84 46 02               MOV         AX,word ptr 0x246[SI] 
0208    8B 94 48 02               MOV         DX,word ptr 0x248[SI] 
020C    05 22 1D                  ADD         AX,0x1d22 
020F    9A 00 00 00 00            CALL        void far AppInterface::SetTitle( char const far * ) 
0214    5E                        POP         SI 
0215    CB                        RETF        

Routine Size: 23 bytes,    Routine Base: Page_TEXT + 01FF

0216                          void far Page::DebugDumpNodeGraph():
0216    53                        PUSH        BX 
0217    51                        PUSH        CX 
0218    56                        PUSH        SI 
0219    57                        PUSH        DI 
021A    55                        PUSH        BP 
021B    89 E5                     MOV         BP,SP 
021D    83 EC 2A                  SUB         SP,0x002a 
0220    89 C6                     MOV         SI,AX 
0222    89 D7                     MOV         DI,DX 
0224    31 C0                     XOR         AX,AX 
0226    50                        PUSH        AX 
0227    8E DA                     MOV         DS,DX 
0229    8B 9C 5A 02               MOV         BX,word ptr 0x25a[SI] 
022D    8B 8C 5C 02               MOV         CX,word ptr 0x25c[SI] 
0231    89 F0                     MOV         AX,SI 
0233    0E                        PUSH        CS 
0234    E8 00 00                  CALL        void far Page::DebugDumpNodeGraph( Node far *, int ) 
0237    B9 2A 00                  MOV         CX,0x002a 
023A    31 DB                     XOR         BX,BX 
023C    8C D2                     MOV         DX,SS 
023E    8D 46 D6                  LEA         AX,-0x2a[BP] 
0241    9A 00 00 00 00            CALL        memset_ 
0246    31 DB                     XOR         BX,BX 
0248    8E DF                     MOV         DS,DI 
024A    8B 94 5A 02               MOV         DX,word ptr 0x25a[SI] 
024E    8B 84 5C 02               MOV         AX,word ptr 0x25c[SI] 
0252    89 D6                     MOV         SI,DX 
0254    89 C2                     MOV         DX,AX 
0256    EB 1D                     JMP         L$3 
0258                          L$2:
0258    8E DA                     MOV         DS,DX 
025A    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
025D    24 7F                     AND         AL,0x7f 
025F    34 C0                     XOR         AL,0xc0 
0261    04 40                     ADD         AL,0x40 
0263    98                        CBW         
0264    89 C7                     MOV         DI,AX 
0266    D1 E7                     SHL         DI,0x01 
0268    FF 43 D6                  INC         word ptr -0x2a[BP+DI] 
026B    43                        INC         BX 
026C    89 F0                     MOV         AX,SI 
026E    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
0273    89 C6                     MOV         SI,AX 
0275                          L$3:
0275    85 D2                     TEST        DX,DX 
0277    75 DF                     JNE         L$2 
0279    85 F6                     TEST        SI,SI 
027B    75 DB                     JNE         L$2 
027D    31 D2                     XOR         DX,DX 
027F                          L$4:
027F    89 D6                     MOV         SI,DX 
0281    D1 E6                     SHL         SI,0x01 
0283    FF 72 D6                  PUSH        word ptr -0x2a[BP+SI] 
0286    89 D6                     MOV         SI,DX 
0288    D1 E6                     SHL         SI,0x01 
028A    D1 E6                     SHL         SI,0x01 
028C    36 FF B4 02 00            PUSH        word ptr SS:char const far * far nodeTypeNames[]+0x2[SI] 
0291    36 FF B4 00 00            PUSH        word ptr SS:char const far * far nodeTypeNames[][SI] 
0296    B8 00 00                  MOV         AX,Page_DATA2 
0299    50                        PUSH        AX 
029A    B8 F5 01                  MOV         AX,offset L$58 
029D    50                        PUSH        AX 
029E    9A 00 00 00 00            CALL        printf_ 
02A3    83 C4 0A                  ADD         SP,0x000a 
02A6    42                        INC         DX 
02A7    83 FA 15                  CMP         DX,0x0015 
02AA    7C D3                     JL          L$4 
02AC    53                        PUSH        BX 
02AD    B8 00 00                  MOV         AX,Page_DATA2 
02B0    50                        PUSH        AX 
02B1    B8 FE 01                  MOV         AX,offset L$59 
02B4    50                        PUSH        AX 
02B5    9A 00 00 00 00            CALL        printf_ 
02BA    83 C4 06                  ADD         SP,0x0006 
02BD    89 EC                     MOV         SP,BP 
02BF    5D                        POP         BP 
02C0    5F                        POP         DI 
02C1    E9 37 FF                  JMP         L$1 

Routine Size: 174 bytes,    Routine Base: Page_TEXT + 0216

02C4                          void far Page::DebugDumpNodeGraph( Node far *, int ):
02C4    56                        PUSH        SI 
02C5    57                        PUSH        DI 
02C6    55                        PUSH        BP 
02C7    89 E5                     MOV         BP,SP 
02C9    50                        PUSH        AX 
02CA    50                        PUSH        AX 
02CB    50                        PUSH        AX 
02CC    52                        PUSH        DX 
02CD    89 DE                     MOV         SI,BX 
02CF    89 4E FC                  MOV         word ptr -0x4[BP],CX 
02D2    31 DB                     XOR         BX,BX 
02D4    EB 11                     JMP         L$6 
02D6                          L$5:
02D6    B8 00 00                  MOV         AX,Page_DATA2 
02D9    50                        PUSH        AX 
02DA    B8 3A 02                  MOV         AX,offset L$67 
02DD    50                        PUSH        AX 
02DE    9A 00 00 00 00            CALL        printf_ 
02E3    83 C4 04                  ADD         SP,0x0004 
02E6    43                        INC         BX 
02E7                          L$6:
02E7    3B 5E 0A                  CMP         BX,word ptr 0xa[BP] 
02EA    7C EA                     JL          L$5 
02EC    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
02EF    8A 54 02                  MOV         DL,byte ptr 0x2[SI] 
02F2    80 E2 7F                  AND         DL,0x7f 
02F5    80 F2 C0                  XOR         DL,0xc0 
02F8    80 C2 40                  ADD         DL,0x40 
02FB    80 FA 05                  CMP         DL,0x05 
02FE    72 5F                     JB          L$10 
0300    76 60                     JBE         L$11 
0302    80 FA 11                  CMP         DL,0x11 
0305    74 5E                     JE          L$12 
0307    80 FA 0A                  CMP         DL,0x0a 
030A    74 5C                     JE          L$13 
030C    80 FA 06                  CMP         DL,0x06 
030F    74 5A                     JE          L$14 
0311    E9 1E 03                  JMP         L$36 
0314                          L$7:
0314    8D 5C 11                  LEA         BX,0x11[SI] 
0317    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
031A    30 E4                     XOR         AH,AH 
031C    8B 17                     MOV         DX,word ptr [BX] 
031E    85 D2                     TEST        DX,DX 
0320    75 04                     JNE         L$8 
0322    85 C0                     TEST        AX,AX 
0324    74 48                     JE          L$15 
0326                          L$8:
0326    FF 74 09                  PUSH        word ptr 0x9[SI] 
0329    FF 74 07                  PUSH        word ptr 0x7[SI] 
032C    FF 74 05                  PUSH        word ptr 0x5[SI] 
032F    FF 74 03                  PUSH        word ptr 0x3[SI] 
0332    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
0335    24 7F                     AND         AL,0x7f 
0337    34 C0                     XOR         AL,0xc0 
0339    04 40                     ADD         AL,0x40 
033B    98                        CBW         
033C    89 C3                     MOV         BX,AX 
033E    D1 E3                     SHL         BX,0x01 
0340    D1 E3                     SHL         BX,0x01 
0342    36 FF B7 02 00            PUSH        word ptr SS:char const far * far nodeTypeNames[]+0x2[BX] 
0347    36 FF B7 00 00            PUSH        word ptr SS:char const far * far nodeTypeNames[][BX] 
034C    B8 00 00                  MOV         AX,Page_DATA2 
034F    50                        PUSH        AX 
0350    B8 3C 02                  MOV         AX,offset L$68 
0353                          L$9:
0353    50                        PUSH        AX 
0354    9A 00 00 00 00            CALL        printf_ 
0359    83 C4 10                  ADD         SP,0x0010 
035C    E9 5E 00                  JMP         L$17 
035F                          L$10:
035F    E9 B9 02                  JMP         L$33 
0362                          L$11:
0362    E9 E7 01                  JMP         L$26 
0365                          L$12:
0365    E9 E2 00                  JMP         L$19 
0368                          L$13:
0368    E9 91 01                  JMP         L$22 
036B                          L$14:
036B    E9 08 01                  JMP         L$20 
036E                          L$15:
036E    8D 44 14                  LEA         AX,0x14[SI] 
0371    BA 9C 00                  MOV         DX,0x009c 
0374    52                        PUSH        DX 
0375    BB 50 02                  MOV         BX,offset L$69 
0378    B9 00 00                  MOV         CX,Page_DATA2 
037B    8C DA                     MOV         DX,DS 
037D    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0382    52                        PUSH        DX 
0383    50                        PUSH        AX 
0384    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0387    FF 74 09                  PUSH        word ptr 0x9[SI] 
038A    FF 74 07                  PUSH        word ptr 0x7[SI] 
038D    FF 74 05                  PUSH        word ptr 0x5[SI] 
0390    FF 74 03                  PUSH        word ptr 0x3[SI] 
0393    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
0396    24 7F                     AND         AL,0x7f 
0398    34 C0                     XOR         AL,0xc0 
039A    04 40                     ADD         AL,0x40 
039C    98                        CBW         
039D    89 C3                     MOV         BX,AX 
039F    D1 E3                     SHL         BX,0x01 
03A1    D1 E3                     SHL         BX,0x01 
03A3    36 FF B7 02 00            PUSH        word ptr SS:char const far * far nodeTypeNames[]+0x2[BX] 
03A8    36 FF B7 00 00            PUSH        word ptr SS:char const far * far nodeTypeNames[][BX] 
03AD    B8 00 00                  MOV         AX,Page_DATA2 
03B0    50                        PUSH        AX 
03B1    B8 63 02                  MOV         AX,offset L$70 
03B4                          L$16:
03B4    50                        PUSH        AX 
03B5    9A 00 00 00 00            CALL        printf_ 
03BA    83 C4 14                  ADD         SP,0x0014 
03BD                          L$17:
03BD    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
03C0    8D 5C 11                  LEA         BX,0x11[SI] 
03C3    E9 B7 02                  JMP         L$38 
03C6                          L$18:
03C6    8D 5C 0B                  LEA         BX,0xb[SI] 
03C9    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
03CC    30 E4                     XOR         AH,AH 
03CE    8B 17                     MOV         DX,word ptr [BX] 
03D0    05 14 00                  ADD         AX,0x0014 
03D3    BB A4 00                  MOV         BX,0x00a4 
03D6    53                        PUSH        BX 
03D7    BB 7A 02                  MOV         BX,offset L$71 
03DA    B9 00 00                  MOV         CX,Page_DATA2 
03DD    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
03E2    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
03E5    8B 4C 14                  MOV         CX,word ptr 0x14[SI] 
03E8    01 C1                     ADD         CX,AX 
03EA    8E DA                     MOV         DS,DX 
03EC    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
03EF    26 8B 5C 16               MOV         BX,word ptr ES:0x16[SI] 
03F3    01 CB                     ADD         BX,CX 
03F5    8A 07                     MOV         AL,byte ptr [BX] 
03F7    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
03FA    C6 07 00                  MOV         byte ptr [BX],0x00 
03FD    52                        PUSH        DX 
03FE    51                        PUSH        CX 
03FF    06                        PUSH        ES 
0400    1F                        POP         DS 
0401    FF 74 09                  PUSH        word ptr 0x9[SI] 
0404    FF 74 07                  PUSH        word ptr 0x7[SI] 
0407    FF 74 05                  PUSH        word ptr 0x5[SI] 
040A    FF 74 03                  PUSH        word ptr 0x3[SI] 
040D    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
0410    24 7F                     AND         AL,0x7f 
0412    34 C0                     XOR         AL,0xc0 
0414    04 40                     ADD         AL,0x40 
0416    98                        CBW         
0417    89 C3                     MOV         BX,AX 
0419    D1 E3                     SHL         BX,0x01 
041B    D1 E3                     SHL         BX,0x01 
041D    36 FF B7 02 00            PUSH        word ptr SS:char const far * far nodeTypeNames[]+0x2[BX] 
0422    36 FF B7 00 00            PUSH        word ptr SS:char const far * far nodeTypeNames[][BX] 
0427    B8 00 00                  MOV         AX,Page_DATA2 
042A    50                        PUSH        AX 
042B    B8 8D 02                  MOV         AX,offset L$72 
042E    50                        PUSH        AX 
042F    9A 00 00 00 00            CALL        printf_ 
0434    83 C4 14                  ADD         SP,0x0014 
0437    8E DA                     MOV         DS,DX 
0439    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
043C    26 8B 5C 16               MOV         BX,word ptr ES:0x16[SI] 
0440    01 CB                     ADD         BX,CX 
0442    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0445    88 07                     MOV         byte ptr [BX],AL 
0447    E9 73 FF                  JMP         L$17 
044A                          L$19:
044A    FF 74 16                  PUSH        word ptr 0x16[SI] 
044D    FF 74 14                  PUSH        word ptr 0x14[SI] 
0450    88 D0                     MOV         AL,DL 
0452    98                        CBW         
0453    89 C3                     MOV         BX,AX 
0455    D1 E3                     SHL         BX,0x01 
0457    D1 E3                     SHL         BX,0x01 
0459    36 FF B7 02 00            PUSH        word ptr SS:char const far * far nodeTypeNames[]+0x2[BX] 
045E    36 FF B7 00 00            PUSH        word ptr SS:char const far * far nodeTypeNames[][BX] 
0463    B8 00 00                  MOV         AX,Page_DATA2 
0466    50                        PUSH        AX 
0467    B8 A4 02                  MOV         AX,offset L$73 
046A    50                        PUSH        AX 
046B    9A 00 00 00 00            CALL        printf_ 
0470    83 C4 0C                  ADD         SP,0x000c 
0473    E9 47 FF                  JMP         L$17 
0476                          L$20:
0476    8D 44 14                  LEA         AX,0x14[SI] 
0479    BA 0E 00                  MOV         DX,0x000e 
047C    52                        PUSH        DX 
047D    BB C6 02                  MOV         BX,offset L$75 
0480    B9 00 00                  MOV         CX,Page_DATA2 
0483    8C DA                     MOV         DX,DS 
0485    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
048A    52                        PUSH        DX 
048B    50                        PUSH        AX 
048C    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
048F    FF 74 09                  PUSH        word ptr 0x9[SI] 
0492    FF 74 07                  PUSH        word ptr 0x7[SI] 
0495    FF 74 05                  PUSH        word ptr 0x5[SI] 
0498    FF 74 03                  PUSH        word ptr 0x3[SI] 
049B    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
049E    24 7F                     AND         AL,0x7f 
04A0    34 C0                     XOR         AL,0xc0 
04A2    04 40                     ADD         AL,0x40 
04A4    98                        CBW         
04A5    89 C3                     MOV         BX,AX 
04A7    D1 E3                     SHL         BX,0x01 
04A9    D1 E3                     SHL         BX,0x01 
04AB    36 FF B7 02 00            PUSH        word ptr SS:char const far * far nodeTypeNames[]+0x2[BX] 
04B0    36 FF B7 00 00            PUSH        word ptr SS:char const far * far nodeTypeNames[][BX] 
04B5    B8 00 00                  MOV         AX,Page_DATA2 
04B8    50                        PUSH        AX 
04B9    B8 AF 02                  MOV         AX,offset L$74 
04BC    E9 F5 FE                  JMP         L$16 
04BF                          L$21:
04BF    8A 44 14                  MOV         AL,byte ptr 0x14[SI] 
04C2    98                        CBW         
04C3    89 C3                     MOV         BX,AX 
04C5    D1 E3                     SHL         BX,0x01 
04C7    D1 E3                     SHL         BX,0x01 
04C9    36 FF B7 02 00            PUSH        word ptr SS:char const far * far Page::void far DebugDumpNodeGraph( Node far *, int )::.0::sectionTypeNames[]+0x2[BX] 
04CE    36 FF B7 00 00            PUSH        word ptr SS:char const far * far Page::void far DebugDumpNodeGraph( Node far *, int )::.0::sectionTypeNames[][BX] 
04D3    FF 74 09                  PUSH        word ptr 0x9[SI] 
04D6    FF 74 07                  PUSH        word ptr 0x7[SI] 
04D9    FF 74 05                  PUSH        word ptr 0x5[SI] 
04DC    FF 74 03                  PUSH        word ptr 0x3[SI] 
04DF    88 D0                     MOV         AL,DL 
04E1    98                        CBW         
04E2    89 C3                     MOV         BX,AX 
04E4    D1 E3                     SHL         BX,0x01 
04E6    D1 E3                     SHL         BX,0x01 
04E8    36 FF B7 02 00            PUSH        word ptr SS:char const far * far nodeTypeNames[]+0x2[BX] 
04ED    36 FF B7 00 00            PUSH        word ptr SS:char const far * far nodeTypeNames[][BX] 
04F2    B8 00 00                  MOV         AX,Page_DATA2 
04F5    50                        PUSH        AX 
04F6    B8 E1 02                  MOV         AX,offset L$76 
04F9    E9 B8 FE                  JMP         L$16 
04FC                          L$22:
04FC    8B 54 14                  MOV         DX,word ptr 0x14[SI] 
04FF    8B 44 16                  MOV         AX,word ptr 0x16[SI] 
0502    85 C0                     TEST        AX,AX 
0504    75 04                     JNE         L$23 
0506    85 D2                     TEST        DX,DX 
0508    74 07                     JE          L$24 
050A                          L$23:
050A    89 D0                     MOV         AX,DX 
050C    8B 54 16                  MOV         DX,word ptr 0x16[SI] 
050F    EB 06                     JMP         L$25 
0511                          L$24:
0511    B8 F8 02                  MOV         AX,offset L$77 
0514    BA 00 00                  MOV         DX,Page_DATA2 
0517                          L$25:
0517    52                        PUSH        DX 
0518    50                        PUSH        AX 
0519    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
051C    FF 74 09                  PUSH        word ptr 0x9[SI] 
051F    FF 74 07                  PUSH        word ptr 0x7[SI] 
0522    FF 74 05                  PUSH        word ptr 0x5[SI] 
0525    FF 74 03                  PUSH        word ptr 0x3[SI] 
0528    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
052B    24 7F                     AND         AL,0x7f 
052D    34 C0                     XOR         AL,0xc0 
052F    04 40                     ADD         AL,0x40 
0531    98                        CBW         
0532    89 C3                     MOV         BX,AX 
0534    D1 E3                     SHL         BX,0x01 
0536    D1 E3                     SHL         BX,0x01 
0538    36 FF B7 02 00            PUSH        word ptr SS:char const far * far nodeTypeNames[]+0x2[BX] 
053D    36 FF B7 00 00            PUSH        word ptr SS:char const far * far nodeTypeNames[][BX] 
0542    B8 00 00                  MOV         AX,Page_DATA2 
0545    50                        PUSH        AX 
0546    B8 FD 02                  MOV         AX,offset L$78 
0549    E9 68 FE                  JMP         L$16 
054C                          L$26:
054C    89 F3                     MOV         BX,SI 
054E    8C D9                     MOV         CX,DS 
0550    FF 74 09                  PUSH        word ptr 0x9[SI] 
0553    FF 74 07                  PUSH        word ptr 0x7[SI] 
0556    FF 74 05                  PUSH        word ptr 0x5[SI] 
0559    FF 74 03                  PUSH        word ptr 0x3[SI] 
055C    88 D0                     MOV         AL,DL 
055E    98                        CBW         
055F    89 C7                     MOV         DI,AX 
0561    D1 E7                     SHL         DI,0x01 
0563    D1 E7                     SHL         DI,0x01 
0565    36 FF B5 02 00            PUSH        word ptr SS:char const far * far nodeTypeNames[]+0x2[DI] 
056A    36 FF B5 00 00            PUSH        word ptr SS:char const far * far nodeTypeNames[][DI] 
056F    B8 00 00                  MOV         AX,Page_DATA2 
0572    50                        PUSH        AX 
0573    B8 1C 03                  MOV         AX,offset L$79 
0576    50                        PUSH        AX 
0577    9A 00 00 00 00            CALL        printf_ 
057C    83 C4 10                  ADD         SP,0x0010 
057F    8E D9                     MOV         DS,CX 
0581    8A 44 15                  MOV         AL,byte ptr 0x15[SI] 
0584    D0 E8                     SHR         AL,0x01 
0586    D0 E8                     SHR         AL,0x01 
0588    24 01                     AND         AL,0x01 
058A    75 14                     JNE         L$28 
058C    EB 1D                     JMP         L$29 
058E                          L$27:
058E    B8 00 00                  MOV         AX,Page_DATA2 
0591    50                        PUSH        AX 
0592    B8 30 03                  MOV         AX,offset L$80 
0595    50                        PUSH        AX 
0596    9A 00 00 00 00            CALL        printf_ 
059B    83 C4 04                  ADD         SP,0x0004 
059E    EB 0B                     JMP         L$29 
05A0                          L$28:
05A0    8A 44 19                  MOV         AL,byte ptr 0x19[SI] 
05A3    34 80                     XOR         AL,0x80 
05A5    04 80                     ADD         AL,0x80 
05A7    3C 01                     CMP         AL,0x01 
05A9    74 E3                     JE          L$27 
05AB                          L$29:
05AB    8E D9                     MOV         DS,CX 
05AD    80 7F 14 00               CMP         byte ptr 0x14[BX],0x00 
05B1    74 55                     JE          L$32 
05B3    8A 47 16                  MOV         AL,byte ptr 0x16[BX] 
05B6    34 80                     XOR         AL,0x80 
05B8    04 80                     ADD         AL,0x80 
05BA    A8 01                     TEST        AL,0x01 
05BC    74 10                     JE          L$30 
05BE    B8 00 00                  MOV         AX,Page_DATA2 
05C1    50                        PUSH        AX 
05C2    B8 3E 03                  MOV         AX,offset L$81 
05C5    50                        PUSH        AX 
05C6    9A 00 00 00 00            CALL        printf_ 
05CB    83 C4 04                  ADD         SP,0x0004 
05CE                          L$30:
05CE    8E D9                     MOV         DS,CX 
05D0    8A 47 16                  MOV         AL,byte ptr 0x16[BX] 
05D3    34 80                     XOR         AL,0x80 
05D5    04 80                     ADD         AL,0x80 
05D7    A8 02                     TEST        AL,0x02 
05D9    74 10                     JE          L$31 
05DB    B8 00 00                  MOV         AX,Page_DATA2 
05DE    50                        PUSH        AX 
05DF    B8 44 03                  MOV         AX,offset L$82 
05E2    50                        PUSH        AX 
05E3    9A 00 00 00 00            CALL        printf_ 
05E8    83 C4 04                  ADD         SP,0x0004 
05EB                          L$31:
05EB    8E D9                     MOV         DS,CX 
05ED    8A 47 16                  MOV         AL,byte ptr 0x16[BX] 
05F0    34 80                     XOR         AL,0x80 
05F2    04 80                     ADD         AL,0x80 
05F4    A8 04                     TEST        AL,0x04 
05F6    74 10                     JE          L$32 
05F8    B8 00 00                  MOV         AX,Page_DATA2 
05FB    50                        PUSH        AX 
05FC    B8 4C 03                  MOV         AX,offset L$83 
05FF    50                        PUSH        AX 
0600    9A 00 00 00 00            CALL        printf_ 
0605    83 C4 04                  ADD         SP,0x0004 
0608                          L$32:
0608    B8 00 00                  MOV         AX,Page_DATA2 
060B    50                        PUSH        AX 
060C    B8 57 03                  MOV         AX,offset L$84 
060F    50                        PUSH        AX 
0610    9A 00 00 00 00            CALL        printf_ 
0615    83 C4 04                  ADD         SP,0x0004 
0618    E9 A2 FD                  JMP         L$17 
061B                          L$33:
061B    80 FA 02                  CMP         DL,0x02 
061E    75 03                     JNE         L$34 
0620    E9 A3 FD                  JMP         L$18 
0623                          L$34:
0623    80 FA 01                  CMP         DL,0x01 
0626    75 03                     JNE         L$35 
0628    E9 E9 FC                  JMP         L$7 
062B                          L$35:
062B    84 D2                     TEST        DL,DL 
062D    75 03                     JNE         L$36 
062F    E9 8D FE                  JMP         L$21 
0632                          L$36:
0632    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0635    FF 74 09                  PUSH        word ptr 0x9[SI] 
0638    FF 74 07                  PUSH        word ptr 0x7[SI] 
063B    FF 74 05                  PUSH        word ptr 0x5[SI] 
063E    FF 74 03                  PUSH        word ptr 0x3[SI] 
0641    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
0644    24 7F                     AND         AL,0x7f 
0646    34 C0                     XOR         AL,0xc0 
0648    04 40                     ADD         AL,0x40 
064A    98                        CBW         
064B    89 C3                     MOV         BX,AX 
064D    D1 E3                     SHL         BX,0x01 
064F    D1 E3                     SHL         BX,0x01 
0651    36 FF B7 02 00            PUSH        word ptr SS:char const far * far nodeTypeNames[]+0x2[BX] 
0656    36 FF B7 00 00            PUSH        word ptr SS:char const far * far nodeTypeNames[][BX] 
065B    B8 00 00                  MOV         AX,Page_DATA2 
065E    50                        PUSH        AX 
065F    B8 59 03                  MOV         AX,offset L$85 
0662    E9 EE FC                  JMP         L$9 
0665                          L$37:
0665    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0668    40                        INC         AX 
0669    50                        PUSH        AX 
066A    89 FB                     MOV         BX,DI 
066C    89 F1                     MOV         CX,SI 
066E    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0671    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
0674    0E                        PUSH        CS 
0675    E8 00 00                  CALL        void far Page::DebugDumpNodeGraph( Node far *, int ) 
0678    8E DE                     MOV         DS,SI 
067A    8D 5D 0E                  LEA         BX,0xe[DI] 
067D                          L$38:
067D    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0680    30 E4                     XOR         AH,AH 
0682    8B 37                     MOV         SI,word ptr [BX] 
0684    89 C7                     MOV         DI,AX 
0686    85 F6                     TEST        SI,SI 
0688    75 DB                     JNE         L$37 
068A    85 FF                     TEST        DI,DI 
068C    75 D7                     JNE         L$37 
068E    89 EC                     MOV         SP,BP 
0690    5D                        POP         BP 
0691    5F                        POP         DI 
0692    5E                        POP         SI 
0693    CA 02 00                  RETF        0x0002 

Routine Size: 978 bytes,    Routine Base: Page_TEXT + 02C4

0696                          Node far * far Page::ProcessNextLoadTask( Node far *, LoadTask far & ):
0696    56                        PUSH        SI 
0697    57                        PUSH        DI 
0698    55                        PUSH        BP 
0699    89 E5                     MOV         BP,SP 
069B    50                        PUSH        AX 
069C    50                        PUSH        AX 
069D    89 D8                     MOV         AX,BX 
069F    89 CA                     MOV         DX,CX 
06A1    EB 05                     JMP         L$40 
06A3                          L$39:
06A3    89 F0                     MOV         AX,SI 
06A5    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
06A8                          L$40:
06A8    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
06AD    89 C6                     MOV         SI,AX 
06AF    89 56 FE                  MOV         word ptr -0x2[BP],DX 
06B2    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
06B5    85 C0                     TEST        AX,AX 
06B7    75 04                     JNE         L$41 
06B9    85 F6                     TEST        SI,SI 
06BB    74 57                     JE          L$43 
06BD                          L$41:
06BD    85 C0                     TEST        AX,AX 
06BF    75 04                     JNE         L$42 
06C1    85 F6                     TEST        SI,SI 
06C3    74 DE                     JE          L$39 
06C5                          L$42:
06C5    8E D8                     MOV         DS,AX 
06C7    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
06CA    24 7F                     AND         AL,0x7f 
06CC    34 C0                     XOR         AL,0xc0 
06CE    04 40                     ADD         AL,0x40 
06D0    3C 03                     CMP         AL,0x03 
06D2    75 CF                     JNE         L$39 
06D4    98                        CBW         
06D5    89 C3                     MOV         BX,AX 
06D7    D1 E3                     SHL         BX,0x01 
06D9    D1 E3                     SHL         BX,0x01 
06DB    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
06E0    8B 1D                     MOV         BX,word ptr [DI] 
06E2    89 5E FC                  MOV         word ptr -0x4[BP],BX 
06E5    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
06E8    FF 76 0C                  PUSH        word ptr 0xc[BP] 
06EB    FF 76 0A                  PUSH        word ptr 0xa[BP] 
06EE    89 F3                     MOV         BX,SI 
06F0    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
06F3    89 F8                     MOV         AX,DI 
06F5    8C DA                     MOV         DX,DS 
06F7    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
06FA    26 FF 5D 20               CALL        dword ptr ES:0x20[DI] 
06FE    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0701    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0704    9A 00 00 00 00            CALL        bool far LoadTask::IsBusy() 
0709    84 C0                     TEST        AL,AL 
070B    74 96                     JE          L$39 
070D    89 F0                     MOV         AX,SI 
070F    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0712    EB 04                     JMP         L$44 
0714                          L$43:
0714    31 C0                     XOR         AX,AX 
0716    31 D2                     XOR         DX,DX 
0718                          L$44:
0718    89 EC                     MOV         SP,BP 
071A    5D                        POP         BP 
071B    5F                        POP         DI 
071C    5E                        POP         SI 
071D    CA 04 00                  RETF        0x0004 

Routine Size: 138 bytes,    Routine Base: Page_TEXT + 0696

No disassembly errors

List of external references

SYMBOL
-------
bool far LoadTask::IsBusy()
			0705 
char const far * far nodeTypeNames[]
			028F 0294 0345 034A 03A6 03AB 0420 0425 045C 0461 04AE 04B3 04EB 04F0 053B 0540 0568 056D 0654 0659 
char const far * far Page::void far DebugDumpNodeGraph( Node far *, int )::.0::sectionTypeNames[]
			04CC 04D1 
far Layout::Layout( Page far & )
			0014 
LinearAllocator far MemoryManager::pageAllocator
			00B8 00BC 00C0 00C4 00C8 00DC 00E0 00E4 00E8 00EE 00F2 00F6 00FA 0149 
MemBlockAllocator far MemoryManager::pageBlockAllocator
			011D 
memset_			0242 
Node far * far Node::GetNextInTree()
			026F 06A9 
NodeHandler far * far Node::nodeHandlers[]
			06DE 
printf_			029F 02B6 02DF 0355 03B6 0430 046C 0578 0597 05C7 05E4 0601 0611 
SectionElement::Data far * far SectionElement::Construct( Allocator far &, SectionElement::Type )
			014E 
VideoDriver far * far Platform::video
			0093 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			037E 03DE 0486 
void far AppInterface::SetTitle( char const far * )
			0210 
void far Layout::Reset()01D3 
void far MemBlockAllocator::Reset()
			0122 
void far MemoryDebugLog( char const far *, ... )
			0054 00AF 00D3 0105 0115 012F 013F 016B 0191 01B6 01C6 01E0 01F0 
void far Node::SetStyle( ElementStyle const far & )
			01A9 
void far Page::DebugDumpNodeGraph( Node far *, int )
			0235 0676 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000070 bytes
0000                          char const far * far Page::void far DebugDumpNodeGraph( Node far *, int )::.0::sectionTypeNames[]:
0000    0F 02 00 00                                     DD	L$60
0004    18 02 00 00                                     DD	L$61
0008    1D 02 00 00                                     DD	L$62
000C    22 02 00 00                                     DD	L$63
0010    27 02 00 00                                     DD	L$64
0014    2E 02 00 00                                     DD	L$65
0018    34 02 00 00                                     DD	L$66
001C    00 00 00 00                                     ....
0020                          char const far * far nodeTypeNames[]:
0020    6D 03 00 00                                     DD	L$86
0024    75 03 00 00                                     DD	L$87
0028    7A 03 00 00                                     DD	L$88
002C    82 03 00 00                                     DD	L$89
0030    88 03 00 00                                     DD	L$90
0034    8E 03 00 00                                     DD	L$91
0038    94 03 00 00                                     DD	L$92
003C    99 03 00 00                                     DD	L$93
0040    9F 03 00 00                                     DD	L$94
0044    A6 03 00 00                                     DD	L$95
0048    B0 03 00 00                                     DD	L$96
004C    B5 03 00 00                                     DD	L$97
0050    BF 03 00 00                                     DD	L$98
0054    C9 03 00 00                                     DD	L$99
0058    CF 03 00 00                                     DD	L$100
005C    D8 03 00 00                                     DD	L$101
0060    E2 03 00 00                                     DD	L$102
0064    E9 03 00 00                                     DD	L$103
0068    F0 03 00 00                                     DD	L$104
006C    F5 03 00 00                                     DD	L$105

Segment: _BSS PARA USE16 00000000 bytes

BSS Size: 0 bytes

Segment: Page_DATA1 PARA USE16 00000000 bytes

Segment: Page_DATA2 BYTE USE16 000003FE bytes
0000                          L$45:
0000    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
0010    69 6E 74 65 72 6E 61 6C 73 20 62 65 67 69 6E 00 internals begin.
0020                          L$46:
0020    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
0030    70 61 67 65 20 61 6C 6C 6F 63 61 74 6F 72 20 72 page allocator r
0040    65 73 65 74 20 62 65 67 69 6E 00                eset begin.
004B                          L$47:
004B    4C 49 4E 41 4C 4C 4F 43 20 72 65 73 65 74 20 63 LINALLOC reset c
005B    68 75 6E 6B 73 3D 25 6C 64 20 75 73 65 64 3D 25 hunks=%ld used=%
006B    6C 64 20 6F 66 66 73 65 74 3D 25 75 00          ld offset=%u.
0078                          L$48:
0078    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
0088    70 61 67 65 20 61 6C 6C 6F 63 61 74 6F 72 20 72 page allocator r
0098    65 73 65 74 20 64 6F 6E 65 00                   eset done.
00A2                          L$49:
00A2    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
00B2    62 6C 6F 63 6B 20 61 6C 6C 6F 63 61 74 6F 72 20 block allocator 
00C2    72 65 73 65 74 20 62 65 67 69 6E 00             reset begin.
00CE                          L$50:
00CE    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
00DE    62 6C 6F 63 6B 20 61 6C 6C 6F 63 61 74 6F 72 20 block allocator 
00EE    72 65 73 65 74 20 64 6F 6E 65 00                reset done.
00F9                          L$51:
00F9    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
0109    72 6F 6F 74 20 63 6F 6E 73 74 72 75 63 74 20 62 root construct b
0119    65 67 69 6E 00                                  egin.
011E                          L$52:
011E    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
012E    72 6F 6F 74 20 63 6F 6E 73 74 72 75 63 74 20 64 root construct d
013E    6F 6E 65 20 72 6F 6F 74 3D 25 70 00             one root=%p.
014A                          L$53:
014A    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
015A    72 6F 6F 74 20 73 65 74 73 74 79 6C 65 20 62 65 root setstyle be
016A    67 69 6E 00                                     gin.
016E                          L$54:
016E    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
017E    72 6F 6F 74 20 73 65 74 73 74 79 6C 65 20 64 6F root setstyle do
018E    6E 65 00                                        ne.
0191                          L$55:
0191    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
01A1    6C 61 79 6F 75 74 20 72 65 73 65 74 20 62 65 67 layout reset beg
01B1    69 6E 00                                        in.
01B4                          L$56:
01B4    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
01C4    6C 61 79 6F 75 74 20 72 65 73 65 74 20 64 6F 6E layout reset don
01D4    65 00                                           e.
01D6                          L$57:
01D6    42 4F 4F 54 20 70 61 67 65 20 72 65 73 65 74 20 BOOT page reset 
01E6    69 6E 74 65 72 6E 61 6C 73 20 64 6F 6E 65 00    internals done.
01F5                          L$58:
01F5    25 73 20 3A 09 25 64 0A 00                      %s :.%d..
01FE                          L$59:
01FE    54 6F 74 61 6C 3A 20 25 64 20 6E 6F 64 65 73 0A Total: %d nodes.
020E    00                                              .
020F                          L$60:
020F    44 6F 63 75 6D 65 6E 74 00                      Document.
0218                          L$61:
0218    48 54 4D 4C 00                                  HTML.
021D                          L$62:
021D    48 65 61 64 00                                  Head.
0222                          L$63:
0222    42 6F 64 79 00                                  Body.
0227                          L$64:
0227    53 63 72 69 70 74 00                            Script.
022E                          L$65:
022E    53 74 79 6C 65 00                               Style.
0234                          L$66:
0234    54 69 74 6C 65 00                               Title.
023A                          L$67:
023A    20 00                                            .
023C                          L$68:
023C    3C 25 73 3E 20 5B 25 64 2C 25 64 3A 25 64 2C 25 <%s> [%d,%d:%d,%
024C    64 5D 0A 00                                     d]..
0250                          L$69:
0250    2E 2E 5C 2E 2E 5C 73 72 63 5C 50 61 67 65 2E 63 ..\..\src\Page.c
0260    70 70 00                                        pp.
0263                          L$70:
0263    3C 25 73 3E 20 5B 25 64 2C 25 64 3A 25 64 2C 25 <%s> [%d,%d:%d,%
0273    64 5D 20 25 73 0A 00                            d] %s..
027A                          L$71:
027A    2E 2E 5C 2E 2E 5C 73 72 63 5C 50 61 67 65 2E 63 ..\..\src\Page.c
028A    70 70 00                                        pp.
028D                          L$72:
028D    3C 25 73 3E 20 5B 25 64 2C 25 64 3A 25 64 2C 25 <%s> [%d,%d:%d,%
029D    64 5D 20 25 73 0A 00                            d] %s..
02A4                          L$73:
02A4    3C 25 73 3E 20 5B 25 73 5D 0A 00                <%s> [%s]..
02AF                          L$74:
02AF    3C 25 73 3E 20 5B 25 64 2C 25 64 3A 25 64 2C 25 <%s> [%d,%d:%d,%
02BF    64 5D 20 25 73 0A 00                            d] %s..
02C6                          L$75:
02C6    2E 2E 5C 2E 2E 5C 73 72 63 5C 4E 6F 64 65 73 5C ..\..\src\Nodes\
02D6    4C 69 6E 6B 4E 6F 64 65 2E 68 00                LinkNode.h.
02E1                          L$76:
02E1    3C 25 73 3E 20 5B 25 64 2C 25 64 3A 25 64 2C 25 <%s> [%d,%d:%d,%
02F1    64 5D 20 25 73 0A 00                            d] %s..
02F8                          L$77:
02F8    4E 4F 4E 45 00                                  NONE.
02FD                          L$78:
02FD    3C 25 73 3E 20 5B 25 64 2C 25 64 3A 25 64 2C 25 <%s> [%d,%d:%d,%
030D    64 5D 20 61 63 74 69 6F 6E 3A 20 25 73 0A 00    d] action: %s..
031C                          L$79:
031C    3C 25 73 3E 20 5B 25 64 2C 25 64 3A 25 64 2C 25 <%s> [%d,%d:%d,%
032C    64 5D 20 00                                     d] .
0330                          L$80:
0330    61 6C 69 67 6E 20 63 65 6E 74 65 72 20 00       align center .
033E                          L$81:
033E    62 6F 6C 64 20 00                               bold .
0344                          L$82:
0344    69 74 61 6C 69 63 20 00                         italic .
034C                          L$83:
034C    75 6E 64 65 72 6C 69 6E 65 20 00                underline .
0357                          L$84:
0357    0A 00                                           ..
0359                          L$85:
0359    3C 25 73 3E 20 5B 25 64 2C 25 64 3A 25 64 2C 25 <%s> [%d,%d:%d,%
0369    64 5D 0A 00                                     d]..
036D                          L$86:
036D    53 65 63 74 69 6F 6E 00                         Section.
0375                          L$87:
0375    54 65 78 74 00                                  Text.
037A                          L$88:
037A    53 75 62 54 65 78 74 00                         SubText.
0382                          L$89:
0382    49 6D 61 67 65 00                               Image.
0388                          L$90:
0388    42 72 65 61 6B 00                               Break.
038E                          L$91:
038E    53 74 79 6C 65 00                               Style.
0394                          L$92:
0394    4C 69 6E 6B 00                                  Link.
0399                          L$93:
0399    42 6C 6F 63 6B 00                               Block.
039F                          L$94:
039F    42 75 74 74 6F 6E 00                            Button.
03A6                          L$95:
03A6    54 65 78 74 46 69 65 6C 64 00                   TextField.
03B0                          L$96:
03B0    46 6F 72 6D 00                                  Form.
03B5                          L$97:
03B5    53 74 61 74 75 73 42 61 72 00                   StatusBar.
03BF                          L$98:
03BF    53 63 72 6F 6C 6C 42 61 72 00                   ScrollBar.
03C9                          L$99:
03C9    54 61 62 6C 65 00                               Table.
03CF                          L$100:
03CF    54 61 62 6C 65 52 6F 77 00                      TableRow.
03D8                          L$101:
03D8    54 61 62 6C 65 43 65 6C 6C 00                   TableCell.
03E2                          L$102:
03E2    53 65 6C 65 63 74 00                            Select.
03E9                          L$103:
03E9    4F 70 74 69 6F 6E 00                            Option.
03F0                          L$104:
03F0    4C 69 73 74 00                                  List.
03F5                          L$105:
03F5    4C 69 73 74 49 74 65 6D 00                      ListItem.

File contains no line numbers.
Comdat: far MemBlockHandle::MemBlockHandle( MemBlockHandle const far & ) SEGMENT ANY 'Page_TEXT' 00000018 bytes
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
Comdat: far MemBlockHandle::__fdhid::__fdhid( MemBlockHandle::__fdhid const far & ) SEGMENT ANY 'Page_TEXT' 00000010 bytes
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

Comdat: char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] SEGMENT ANY 'DGROUP:_DATA' 00000006 bytes
0000                          char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]:
0000    61 6D 70 3B 00 00                               amp;..

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'Page_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$106 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$107 
0018                          L$106:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$108 
0026                          L$107:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$108:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'Page_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$109 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$110 
0018                          L$109:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$111 
0026                          L$110:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$111:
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
far Page::Page( App far & )
			Page_TEXT		00000000
Node far * far Page::ProcessNextLoadTask( Node far *, LoadTask far & )
			Page_TEXT		00000696
void far Page::DebugDumpNodeGraph( Node far *, int )
			Page_TEXT		000002C4
void far Page::DebugDumpNodeGraph()
			Page_TEXT		00000216
void far Page::Reset()	Page_TEXT		00000038
void far Page::SetTitle( char const far * )
			Page_TEXT		000001FF
