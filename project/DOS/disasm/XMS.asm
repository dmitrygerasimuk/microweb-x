Module: F:\DOS\MICROWEB\dev\src\DOS\XMS.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: XMS_TEXT BYTE USE16 000003BC bytes
0000                          void far XMSManager::Init():
0000    53                        PUSH        BX 
0001    51                        PUSH        CX 
0002    56                        PUSH        SI 
0003    57                        PUSH        DI 
0004    55                        PUSH        BP 
0005    89 E5                     MOV         BP,SP 
0007    83 EC 16                  SUB         SP,0x0016 
000A    89 C6                     MOV         SI,AX 
000C    89 D7                     MOV         DI,DX 
000E    8E DA                     MOV         DS,DX 
0010    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
0015    C7 44 08 00 00            MOV         word ptr 0x8[SI],0x0000 
001A    C7 44 02 00 00            MOV         word ptr 0x2[SI],0x0000 
001F    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
0024    C6 04 00                  MOV         byte ptr [SI],0x00 
0027    C7 44 0A 00 00            MOV         word ptr 0xa[SI],0x0000 
002C    C7 44 0C 00 00            MOV         word ptr 0xc[SI],0x0000 
0031    C7 44 0E 00 00            MOV         word ptr 0xe[SI],0x0000 
0036    C7 46 EA 00 43            MOV         word ptr -0x16[BP],0x4300 
003B    8D 56 EA                  LEA         DX,-0x16[BP] 
003E    16                        PUSH        SS 
003F    52                        PUSH        DX 
0040    8C D1                     MOV         CX,SS 
0042    8D 5E EA                  LEA         BX,-0x16[BP] 
0045    B8 2F 00                  MOV         AX,0x002f 
0048    9A 00 00 00 00            CALL        int86_ 
004D    80 7E EA 80               CMP         byte ptr -0x16[BP],0x80 
0051    75 46                     JNE         L$2 
0053    C7 46 EA 10 43            MOV         word ptr -0x16[BP],0x4310 
0058    8D 56 F8                  LEA         DX,-0x8[BP] 
005B    16                        PUSH        SS 
005C    52                        PUSH        DX 
005D    8D 56 EA                  LEA         DX,-0x16[BP] 
0060    16                        PUSH        SS 
0061    52                        PUSH        DX 
0062    8C D1                     MOV         CX,SS 
0064    8D 5E EA                  LEA         BX,-0x16[BP] 
0067    B8 2F 00                  MOV         AX,0x002f 
006A    9A 00 00 00 00            CALL        int86x_ 
006F    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
0072    36 A3 00 00               MOV         word ptr SS:void (far * far XMSEntry)(),AX 
0076    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0079    36 A3 02 00               MOV         word ptr SS:void (far * far XMSEntry)()+0x2,AX 
007D    85 C0                     TEST        AX,AX 
007F    75 06                     JNE         L$1 
0081    83 7E EC 00               CMP         word ptr -0x14[BP],0x0000 
0085    74 12                     JE          L$2 
0087                          L$1:
0087    B4 08                     MOV         AH,0x08 
0089    FF 1E 00 00               CALL        dword ptr void (far * far XMSEntry)() 
008D    89 C1                     MOV         CX,AX 
008F    3D 00 40                  CMP         AX,0x4000 
0092    76 08                     JBE         L$3 
0094    B9 00 40                  MOV         CX,0x4000 
0097    EB 07                     JMP         L$4 
0099                          L$2:
0099    E9 B0 00                  JMP         L$11 
009C                          L$3:
009C    85 C0                     TEST        AX,AX 
009E    76 F9                     JBE         L$2 
00A0                          L$4:
00A0    89 CA                     MOV         DX,CX 
00A2    B4 09                     MOV         AH,0x09 
00A4    FF 1E 00 00               CALL        dword ptr void (far * far XMSEntry)() 
00A8    83 F8 01                  CMP         AX,0x0001 
00AB    74 02                     JE          L$5 
00AD    33 D2                     XOR         DX,DX 
00AF                          L$5:
00AF    8E DF                     MOV         DS,DI 
00B1    89 54 0E                  MOV         word ptr 0xe[SI],DX 
00B4    85 D2                     TEST        DX,DX 
00B6    74 E1                     JE          L$2 
00B8    89 C8                     MOV         AX,CX 
00BA    31 D2                     XOR         DX,DX 
00BC    B9 0A 00                  MOV         CX,0x000a 
00BF                          L$6:
00BF    D1 E0                     SHL         AX,0x01 
00C1    D1 D2                     RCL         DX,0x01 
00C3    E2 FA                     LOOP        L$6 
00C5    89 44 02                  MOV         word ptr 0x2[SI],AX 
00C8    89 54 04                  MOV         word ptr 0x4[SI],DX 
00CB    B8 00 10                  MOV         AX,0x1000 
00CE    9A 00 00 00 00            CALL        malloc_ 
00D3    8E DF                     MOV         DS,DI 
00D5    89 44 0A                  MOV         word ptr 0xa[SI],AX 
00D8    89 54 0C                  MOV         word ptr 0xc[SI],DX 
00DB    8B 54 0A                  MOV         DX,word ptr 0xa[SI] 
00DE    8B 44 0C                  MOV         AX,word ptr 0xc[SI] 
00E1    85 C0                     TEST        AX,AX 
00E3    75 04                     JNE         L$7 
00E5    85 D2                     TEST        DX,DX 
00E7    74 04                     JE          L$8 
00E9                          L$7:
00E9    B0 01                     MOV         AL,0x01 
00EB    EB 02                     JMP         L$9 
00ED                          L$8:
00ED    30 C0                     XOR         AL,AL 
00EF                          L$9:
00EF    8E DF                     MOV         DS,DI 
00F1    88 04                     MOV         byte ptr [SI],AL 
00F3    FF 74 0C                  PUSH        word ptr 0xc[SI] 
00F6    FF 74 0A                  PUSH        word ptr 0xa[SI] 
00F9    FF 74 04                  PUSH        word ptr 0x4[SI] 
00FC    FF 74 02                  PUSH        word ptr 0x2[SI] 
00FF    FF 74 0E                  PUSH        word ptr 0xe[SI] 
0102    B8 00 00                  MOV         AX,XMS_DATA1 
0105    50                        PUSH        AX 
0106    B8 00 00                  MOV         AX,offset L$22 
0109    50                        PUSH        AX 
010A    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
010F    83 C4 0E                  ADD         SP,0x000e 
0112    8E DF                     MOV         DS,DI 
0114    80 3C 00                  CMP         byte ptr [SI],0x00 
0117    75 33                     JNE         L$11 
0119    FF 74 0E                  PUSH        word ptr 0xe[SI] 
011C    B8 00 00                  MOV         AX,XMS_DATA1 
011F    50                        PUSH        AX 
0120    B8 2A 00                  MOV         AX,offset L$23 
0123    50                        PUSH        AX 
0124    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0129    83 C4 06                  ADD         SP,0x0006 
012C    8E DF                     MOV         DS,DI 
012E    8B 54 0E                  MOV         DX,word ptr 0xe[SI] 
0131    85 D2                     TEST        DX,DX 
0133    74 06                     JE          L$10 
0135    B4 0A                     MOV         AH,0x0a 
0137    FF 1E 00 00               CALL        dword ptr void (far * far XMSEntry)() 
013B                          L$10:
013B    8E DF                     MOV         DS,DI 
013D    C7 44 0E 00 00            MOV         word ptr 0xe[SI],0x0000 
0142    C7 44 02 00 00            MOV         word ptr 0x2[SI],0x0000 
0147    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
014C                          L$11:
014C    8E DF                     MOV         DS,DI 
014E    80 3C 00                  CMP         byte ptr [SI],0x00 
0151    75 10                     JNE         L$12 
0153    B8 00 00                  MOV         AX,XMS_DATA1 
0156    50                        PUSH        AX 
0157    B8 4E 00                  MOV         AX,offset L$24 
015A    50                        PUSH        AX 
015B    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0160    83 C4 04                  ADD         SP,0x0004 
0163                          L$12:
0163    89 EC                     MOV         SP,BP 
0165    5D                        POP         BP 
0166                          L$13:
0166    5F                        POP         DI 
0167    5E                        POP         SI 
0168    59                        POP         CX 
0169    5B                        POP         BX 
016A    CB                        RETF        

Routine Size: 363 bytes,    Routine Base: XMS_TEXT + 0000

016B                          void far XMSManager::Reset():
016B    53                        PUSH        BX 
016C    89 C3                     MOV         BX,AX 
016E    8E DA                     MOV         DS,DX 
0170    FF 77 04                  PUSH        word ptr 0x4[BX] 
0173    FF 77 02                  PUSH        word ptr 0x2[BX] 
0176    FF 77 08                  PUSH        word ptr 0x8[BX] 
0179    FF 77 06                  PUSH        word ptr 0x6[BX] 
017C    B8 00 00                  MOV         AX,XMS_DATA1 
017F    50                        PUSH        AX 
0180    B8 63 00                  MOV         AX,offset L$25 
0183    50                        PUSH        AX 
0184    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0189    83 C4 0C                  ADD         SP,0x000c 
018C    8E DA                     MOV         DS,DX 
018E    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
0193    C7 47 08 00 00            MOV         word ptr 0x8[BX],0x0000 
0198    5B                        POP         BX 
0199    CB                        RETF        

Routine Size: 47 bytes,    Routine Base: XMS_TEXT + 016B

019A                          void far XMSManager::Shutdown():
019A    53                        PUSH        BX 
019B    51                        PUSH        CX 
019C    56                        PUSH        SI 
019D    57                        PUSH        DI 
019E    89 C6                     MOV         SI,AX 
01A0    89 D7                     MOV         DI,DX 
01A2    8E DA                     MOV         DS,DX 
01A4    80 3C 00                  CMP         byte ptr [SI],0x00 
01A7    74 43                     JE          L$15 
01A9    8B 4C 0E                  MOV         CX,word ptr 0xe[SI] 
01AC    FF 74 0C                  PUSH        word ptr 0xc[SI] 
01AF    FF 74 0A                  PUSH        word ptr 0xa[SI] 
01B2    FF 74 04                  PUSH        word ptr 0x4[SI] 
01B5    FF 74 02                  PUSH        word ptr 0x2[SI] 
01B8    FF 74 08                  PUSH        word ptr 0x8[SI] 
01BB    FF 74 06                  PUSH        word ptr 0x6[SI] 
01BE    51                        PUSH        CX 
01BF    B8 00 00                  MOV         AX,XMS_DATA1 
01C2    50                        PUSH        AX 
01C3    B8 7A 00                  MOV         AX,offset L$26 
01C6    50                        PUSH        AX 
01C7    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
01CC    83 C4 12                  ADD         SP,0x0012 
01CF    89 CA                     MOV         DX,CX 
01D1    85 D2                     TEST        DX,DX 
01D3    74 06                     JE          L$14 
01D5    B4 0A                     MOV         AH,0x0a 
01D7    FF 1E 00 00               CALL        dword ptr void (far * far XMSEntry)() 
01DB                          L$14:
01DB    51                        PUSH        CX 
01DC    B8 00 00                  MOV         AX,XMS_DATA1 
01DF    50                        PUSH        AX 
01E0    B8 AD 00                  MOV         AX,offset L$27 
01E3    50                        PUSH        AX 
01E4    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
01E9    83 C4 06                  ADD         SP,0x0006 
01EC                          L$15:
01EC    8E DF                     MOV         DS,DI 
01EE    8B 44 0A                  MOV         AX,word ptr 0xa[SI] 
01F1    8B 54 0C                  MOV         DX,word ptr 0xc[SI] 
01F4    85 D2                     TEST        DX,DX 
01F6    75 04                     JNE         L$16 
01F8    85 C0                     TEST        AX,AX 
01FA    74 11                     JE          L$17 
01FC                          L$16:
01FC    9A 00 00 00 00            CALL        free_ 
0201    8E DF                     MOV         DS,DI 
0203    C7 44 0A 00 00            MOV         word ptr 0xa[SI],0x0000 
0208    C7 44 0C 00 00            MOV         word ptr 0xc[SI],0x0000 
020D                          L$17:
020D    8E DF                     MOV         DS,DI 
020F    C6 04 00                  MOV         byte ptr [SI],0x00 
0212    C7 44 0E 00 00            MOV         word ptr 0xe[SI],0x0000 
0217    C7 44 02 00 00            MOV         word ptr 0x2[SI],0x0000 
021C    C7 44 04 00 00            MOV         word ptr 0x4[SI],0x0000 
0221    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
0226    C7 44 08 00 00            MOV         word ptr 0x8[SI],0x0000 
022B    E9 38 FF                  JMP         L$13 

Routine Size: 148 bytes,    Routine Base: XMS_TEXT + 019A

022E                          MemBlockHandle far XMSManager::Allocate( int unsigned ):
022E    57                        PUSH        DI 
022F    55                        PUSH        BP 
0230    89 E5                     MOV         BP,SP 
0232    83 EC 0C                  SUB         SP,0x000c 
0235    56                        PUSH        SI 
0236    89 C6                     MOV         SI,AX 
0238    8E DA                     MOV         DS,DX 
023A    30 C0                     XOR         AL,AL 
023C    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
023F    83 C3 03                  ADD         BX,0x0003 
0242    80 E3 FC                  AND         BL,0xfc 
0245    81 FB 00 10               CMP         BX,0x1000 
0249    73 60                     JAE         L$19 
024B    30 E4                     XOR         AH,AH 
024D    8B 54 06                  MOV         DX,word ptr 0x6[SI] 
0250    01 DA                     ADD         DX,BX 
0252    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0255    8B 54 08                  MOV         DX,word ptr 0x8[SI] 
0258    11 C2                     ADC         DX,AX 
025A    89 56 FE                  MOV         word ptr -0x2[BP],DX 
025D    3B 54 04                  CMP         DX,word ptr 0x4[SI] 
0260    7C 0A                     JL          L$18 
0262    75 47                     JNE         L$19 
0264    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0267    3B 44 02                  CMP         AX,word ptr 0x2[SI] 
026A    73 3F                     JAE         L$19 
026C                          L$18:
026C    C6 46 F4 03               MOV         byte ptr -0xc[BP],0x03 
0270    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0273    8B 54 08                  MOV         DX,word ptr 0x8[SI] 
0276    D1 FA                     SAR         DX,0x01 
0278    D1 D8                     RCR         AX,0x01 
027A    D1 FA                     SAR         DX,0x01 
027C    D1 D8                     RCR         AX,0x01 
027E    83 E2 3F                  AND         DX,0x003f 
0281    C7 46 F5 00 00            MOV         word ptr -0xb[BP],0x0000 
0286    80 66 F7 C0               AND         byte ptr -0x9[BP],0xc0 
028A    89 46 F5                  MOV         word ptr -0xb[BP],AX 
028D    09 56 F7                  OR          word ptr -0x9[BP],DX 
0290    D1 EB                     SHR         BX,0x01 
0292    D1 EB                     SHR         BX,0x01 
0294    80 E7 03                  AND         BH,0x03 
0297    81 66 F9 00 FC            AND         word ptr -0x7[BP],0xfc00 
029C    09 5E F9                  OR          word ptr -0x7[BP],BX 
029F    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
02A2    89 44 06                  MOV         word ptr 0x6[SI],AX 
02A5    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
02A8    89 44 08                  MOV         word ptr 0x8[SI],AX 
02AB                          L$19:
02AB    16                        PUSH        SS 
02AC    07                        POP         ES 
02AD    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
02B0    16                        PUSH        SS 
02B1    1F                        POP         DS 
02B2    8D 76 F4                  LEA         SI,-0xc[BP] 
02B5    A5                        MOVSW       
02B6    A5                        MOVSW       
02B7    A5                        MOVSW       
02B8    A4                        MOVSB       
02B9    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
02BC    89 EC                     MOV         SP,BP 
02BE    5D                        POP         BP 
02BF    5F                        POP         DI 
02C0    CB                        RETF        

Routine Size: 147 bytes,    Routine Base: XMS_TEXT + 022E

02C1                          void far * far XMSManager::MapBlock( MemBlockHandle far & ):
02C1    56                        PUSH        SI 
02C2    57                        PUSH        DI 
02C3    55                        PUSH        BP 
02C4    89 E5                     MOV         BP,SP 
02C6    50                        PUSH        AX 
02C7    52                        PUSH        DX 
02C8    8E D9                     MOV         DS,CX 
02CA    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
02CD    80 E4 03                  AND         AH,0x03 
02D0    D1 E0                     SHL         AX,0x01 
02D2    D1 E0                     SHL         AX,0x01 
02D4    36 A3 00 00               MOV         word ptr SS:XMSMove far g_XMSMove,AX 
02D8    31 C0                     XOR         AX,AX 
02DA    36 A3 02 00               MOV         word ptr SS:XMSMove far g_XMSMove+0x2,AX 
02DE    36 A3 0A 00               MOV         word ptr SS:XMSMove far g_XMSMove+0xa,AX 
02E2    8E C2                     MOV         ES,DX 
02E4    8B 76 FE                  MOV         SI,word ptr -0x2[BP] 
02E7    26 8B 44 0A               MOV         AX,word ptr ES:0xa[SI] 
02EB    26 8B 54 0C               MOV         DX,word ptr ES:0xc[SI] 
02EF    36 A3 0C 00               MOV         word ptr SS:XMSMove far g_XMSMove+0xc,AX 
02F3    36 89 16 0E 00            MOV         word ptr SS:XMSMove far g_XMSMove+0xe,DX 
02F8    26 8B 44 0E               MOV         AX,word ptr ES:0xe[SI] 
02FC    36 A3 04 00               MOV         word ptr SS:XMSMove far g_XMSMove+0x4,AX 
0300    8B 47 01                  MOV         AX,word ptr 0x1[BX] 
0303    8B 5F 03                  MOV         BX,word ptr 0x3[BX] 
0306    89 DA                     MOV         DX,BX 
0308    30 FE                     XOR         DH,BH 
030A    80 E2 3F                  AND         DL,0x3f 
030D    D1 E0                     SHL         AX,0x01 
030F    D1 D2                     RCL         DX,0x01 
0311    D1 E0                     SHL         AX,0x01 
0313    D1 D2                     RCL         DX,0x01 
0315    36 A3 06 00               MOV         word ptr SS:XMSMove far g_XMSMove+0x6,AX 
0319    36 89 16 08 00            MOV         word ptr SS:XMSMove far g_XMSMove+0x8,DX 
031E    B8 00 00                  MOV         AX,seg void (far * far XMSEntry)() 
0321    8E C0                     MOV         ES,AX 
0323    BB 00 00                  MOV         BX,offset void (far * far XMSEntry)() 
0326    1E                        PUSH        DS 
0327    BE 00 00                  MOV         SI,offset XMSMove far g_XMSMove 
032A    B8 00 00                  MOV         AX,seg XMSMove far g_XMSMove 
032D    8E D8                     MOV         DS,AX 
032F    B4 0B                     MOV         AH,0x0b 
0331    26 FF 1F                  CALL        dword ptr ES:[BX] 
0334    1F                        POP         DS 
0335    85 C0                     TEST        AX,AX 
0337    74 0E                     JE          L$20 
0339    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
033C    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
033F    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
0342    8B 57 0C                  MOV         DX,word ptr 0xc[BX] 
0345    EB 02                     JMP         L$21 
0347                          L$20:
0347    31 D2                     XOR         DX,DX 
0349                          L$21:
0349    89 EC                     MOV         SP,BP 
034B    5D                        POP         BP 
034C    5F                        POP         DI 
034D    5E                        POP         SI 
034E    CB                        RETF        

Routine Size: 142 bytes,    Routine Base: XMS_TEXT + 02C1

034F                          void far XMSManager::Commit( MemBlockHandle far & ):
034F    56                        PUSH        SI 
0350    57                        PUSH        DI 
0351    89 C6                     MOV         SI,AX 
0353    8E C2                     MOV         ES,DX 
0355    8E D9                     MOV         DS,CX 
0357    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
035A    80 E4 03                  AND         AH,0x03 
035D    D1 E0                     SHL         AX,0x01 
035F    D1 E0                     SHL         AX,0x01 
0361    36 A3 00 00               MOV         word ptr SS:XMSMove far g_XMSMove,AX 
0365    31 C0                     XOR         AX,AX 
0367    36 A3 02 00               MOV         word ptr SS:XMSMove far g_XMSMove+0x2,AX 
036B    36 A3 04 00               MOV         word ptr SS:XMSMove far g_XMSMove+0x4,AX 
036F    26 8B 44 0A               MOV         AX,word ptr ES:0xa[SI] 
0373    26 8B 54 0C               MOV         DX,word ptr ES:0xc[SI] 
0377    36 A3 06 00               MOV         word ptr SS:XMSMove far g_XMSMove+0x6,AX 
037B    36 89 16 08 00            MOV         word ptr SS:XMSMove far g_XMSMove+0x8,DX 
0380    26 8B 44 0E               MOV         AX,word ptr ES:0xe[SI] 
0384    36 A3 0A 00               MOV         word ptr SS:XMSMove far g_XMSMove+0xa,AX 
0388    8B 47 01                  MOV         AX,word ptr 0x1[BX] 
038B    8B 57 03                  MOV         DX,word ptr 0x3[BX] 
038E    83 E2 3F                  AND         DX,0x003f 
0391    D1 E0                     SHL         AX,0x01 
0393    D1 D2                     RCL         DX,0x01 
0395    D1 E0                     SHL         AX,0x01 
0397    D1 D2                     RCL         DX,0x01 
0399    36 A3 0C 00               MOV         word ptr SS:XMSMove far g_XMSMove+0xc,AX 
039D    36 89 16 0E 00            MOV         word ptr SS:XMSMove far g_XMSMove+0xe,DX 
03A2    B8 00 00                  MOV         AX,seg void (far * far XMSEntry)() 
03A5    8E C0                     MOV         ES,AX 
03A7    BB 00 00                  MOV         BX,offset void (far * far XMSEntry)() 
03AA    1E                        PUSH        DS 
03AB    BE 00 00                  MOV         SI,offset XMSMove far g_XMSMove 
03AE    B8 00 00                  MOV         AX,seg XMSMove far g_XMSMove 
03B1    8E D8                     MOV         DS,AX 
03B3    B4 0B                     MOV         AH,0x0b 
03B5    26 FF 1F                  CALL        dword ptr ES:[BX] 
03B8    1F                        POP         DS 
03B9    5F                        POP         DI 
03BA    5E                        POP         SI 
03BB    CB                        RETF        

Routine Size: 109 bytes,    Routine Base: XMS_TEXT + 034F

No disassembly errors

List of external references

SYMBOL
-------
free_			01FD 
int86_			0049 
int86x_			006B 
malloc_			00CF 
void (far * far XMSEntry)()
			0074 007B 008B 00A6 0139 01D9 031F 0324 03A3 03A8 
void far MemoryDebugLog( char const far *, ... )
			010B 0125 015C 0185 01C8 01E5 
XMSMove far g_XMSMove	02D6 02DC 02E0 02F1 02F6 02FE 0317 031C 0328 032B 0363 0369 036D 0379 037E 0386 039B 03A0 03AC 03AF 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA BYTE USE16 00000000 bytes

Segment: _BSS WORD USE16 00000014 bytes
0000                          XMSMove far g_XMSMove:
0010                          void (far * far XMSEntry)():

BSS Size: 20 bytes

Segment: XMS_DATA1 BYTE USE16 000000CE bytes
0000                          L$22:
0000    58 4D 53 20 69 6E 69 74 20 6F 6B 20 68 61 6E 64 XMS init ok hand
0010    6C 65 3D 25 75 20 74 6F 74 61 6C 3D 25 6C 64 20 le=%u total=%ld 
0020    62 75 66 66 65 72 3D 25 70 00                   buffer=%p.
002A                          L$23:
002A    58 4D 53 20 69 6E 69 74 20 62 75 66 66 65 72 2D XMS init buffer-
003A    66 61 69 6C 2F 66 72 65 65 20 68 61 6E 64 6C 65 fail/free handle
004A    3D 25 75 00                                     =%u.
004E                          L$24:
004E    58 4D 53 20 69 6E 69 74 20 75 6E 61 76 61 69 6C XMS init unavail
005E    61 62 6C 65 00                                  able.
0063                          L$25:
0063    58 4D 53 20 72 65 73 65 74 20 75 73 65 64 3D 25 XMS reset used=%
0073    6C 64 2F 25 6C 64 00                            ld/%ld.
007A                          L$26:
007A    58 4D 53 20 73 68 75 74 64 6F 77 6E 2F 66 72 65 XMS shutdown/fre
008A    65 20 68 61 6E 64 6C 65 3D 25 75 20 75 73 65 64 e handle=%u used
009A    3D 25 6C 64 2F 25 6C 64 20 62 75 66 66 65 72 3D =%ld/%ld buffer=
00AA    25 70 00                                        %p.
00AD                          L$27:
00AD    58 4D 53 20 73 68 75 74 64 6F 77 6E 2F 66 72 65 XMS shutdown/fre
00BD    65 20 64 6F 6E 65 20 68 61 6E 64 6C 65 3D 25 75 e done handle=%u
00CD    00                                              .

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
MemBlockHandle far XMSManager::Allocate( int unsigned )
			XMS_TEXT		0000022E
void (far * far XMSEntry)()
			_BSS			00000010
void far * far XMSManager::MapBlock( MemBlockHandle far & )
			XMS_TEXT		000002C1
void far XMSManager::Commit( MemBlockHandle far & )
			XMS_TEXT		0000034F
void far XMSManager::Init()
			XMS_TEXT		00000000
void far XMSManager::Reset()
			XMS_TEXT		0000016B
void far XMSManager::Shutdown()
			XMS_TEXT		0000019A
