Module: F:\DOS\MICROWEB\dev\src\DOS\EMS.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: EMS_TEXT BYTE USE16 0000026D bytes
0000                          void far EMSManager::Init():
0000    53                        PUSH        BX 
0001    51                        PUSH        CX 
0002    56                        PUSH        SI 
0003    57                        PUSH        DI 
0004    55                        PUSH        BP 
0005    89 E5                     MOV         BP,SP 
0007    83 EC 24                  SUB         SP,0x0024 
000A    89 C6                     MOV         SI,AX 
000C    89 D7                     MOV         DI,DX 
000E    C7 46 EA 67 35            MOV         word ptr -0x16[BP],0x3567 
0013    8D 56 F8                  LEA         DX,-0x8[BP] 
0016    16                        PUSH        SS 
0017    52                        PUSH        DX 
0018    8D 56 DC                  LEA         DX,-0x24[BP] 
001B    16                        PUSH        SS 
001C    52                        PUSH        DX 
001D    8C D1                     MOV         CX,SS 
001F    8D 5E EA                  LEA         BX,-0x16[BP] 
0022    B8 21 00                  MOV         AX,0x0021 
0025    9A 00 00 00 00            CALL        int86x_ 
002A    B8 08 00                  MOV         AX,0x0008 
002D    50                        PUSH        AX 
002E    BB 00 00                  MOV         BX,offset L$15 
0031    B9 00 00                  MOV         CX,EMS_DATA1 
0034    B8 0A 00                  MOV         AX,0x000a 
0037    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
003A    9A 00 00 00 00            CALL        memcmp_ 
003F    85 C0                     TEST        AX,AX 
0041    74 03                     JE          L$2 
0043                          L$1:
0043    E9 A8 00                  JMP         L$4 
0046                          L$2:
0046    C6 46 EB 46               MOV         byte ptr -0x15[BP],0x46 
004A    8D 56 DC                  LEA         DX,-0x24[BP] 
004D    16                        PUSH        SS 
004E    52                        PUSH        DX 
004F    8C D1                     MOV         CX,SS 
0051    8D 5E EA                  LEA         BX,-0x16[BP] 
0054    B8 67 00                  MOV         AX,0x0067 
0057    9A 00 00 00 00            CALL        int86_ 
005C    8A 46 DC                  MOV         AL,byte ptr -0x24[BP] 
005F    24 F0                     AND         AL,0xf0 
0061    3C 40                     CMP         AL,0x40 
0063    72 DE                     JB          L$1 
0065    C6 46 EB 41               MOV         byte ptr -0x15[BP],0x41 
0069    8D 56 DC                  LEA         DX,-0x24[BP] 
006C    16                        PUSH        SS 
006D    52                        PUSH        DX 
006E    8C D1                     MOV         CX,SS 
0070    8D 5E EA                  LEA         BX,-0x16[BP] 
0073    B8 67 00                  MOV         AX,0x0067 
0076    9A 00 00 00 00            CALL        int86_ 
007B    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
007E    8E DF                     MOV         DS,DI 
0080    89 44 04                  MOV         word ptr 0x4[SI],AX 
0083    C6 46 EB 42               MOV         byte ptr -0x15[BP],0x42 
0087    8D 56 DC                  LEA         DX,-0x24[BP] 
008A    16                        PUSH        SS 
008B    52                        PUSH        DX 
008C    8C D1                     MOV         CX,SS 
008E    8D 5E EA                  LEA         BX,-0x16[BP] 
0091    B8 67 00                  MOV         AX,0x0067 
0094    9A 00 00 00 00            CALL        int86_ 
0099    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
009C    C6 46 EB 43               MOV         byte ptr -0x15[BP],0x43 
00A0    89 56 EC                  MOV         word ptr -0x14[BP],DX 
00A3    8D 5E DC                  LEA         BX,-0x24[BP] 
00A6    16                        PUSH        SS 
00A7    53                        PUSH        BX 
00A8    8C D1                     MOV         CX,SS 
00AA    8D 5E EA                  LEA         BX,-0x16[BP] 
00AD    B8 67 00                  MOV         AX,0x0067 
00B0    9A 00 00 00 00            CALL        int86_ 
00B5    80 7E DD 00               CMP         byte ptr -0x23[BP],0x00 
00B9    75 33                     JNE         L$4 
00BB    8E DF                     MOV         DS,DI 
00BD    89 54 02                  MOV         word ptr 0x2[SI],DX 
00C0    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
00C3    89 44 06                  MOV         word ptr 0x6[SI],AX 
00C6    C7 44 08 00 00            MOV         word ptr 0x8[SI],0x0000 
00CB    C7 44 0A 00 00            MOV         word ptr 0xa[SI],0x0000 
00D0    31 C0                     XOR         AX,AX 
00D2    8E DF                     MOV         DS,DI 
00D4                          L$3:
00D4    89 C2                     MOV         DX,AX 
00D6    D1 E2                     SHL         DX,0x01 
00D8    89 F3                     MOV         BX,SI 
00DA    01 D3                     ADD         BX,DX 
00DC    C7 47 0C FF FF            MOV         word ptr 0xc[BX],0xffff 
00E1    40                        INC         AX 
00E2    3D 04 00                  CMP         AX,0x0004 
00E5    7C ED                     JL          L$3 
00E7    C6 44 14 00               MOV         byte ptr 0x14[SI],0x00 
00EB    C6 04 01                  MOV         byte ptr [SI],0x01 
00EE                          L$4:
00EE    89 EC                     MOV         SP,BP 
00F0    5D                        POP         BP 
00F1    5F                        POP         DI 
00F2    5E                        POP         SI 
00F3    59                        POP         CX 
00F4    5B                        POP         BX 
00F5    CB                        RETF        

Routine Size: 246 bytes,    Routine Base: EMS_TEXT + 0000

00F6                          void far EMSManager::Reset():
00F6    53                        PUSH        BX 
00F7    89 C3                     MOV         BX,AX 
00F9    8E DA                     MOV         DS,DX 
00FB    C7 47 08 00 00            MOV         word ptr 0x8[BX],0x0000 
0100    C7 47 0A 00 00            MOV         word ptr 0xa[BX],0x0000 
0105    5B                        POP         BX 
0106    CB                        RETF        

Routine Size: 17 bytes,    Routine Base: EMS_TEXT + 00F6

0107                          void far EMSManager::Shutdown():
0107    53                        PUSH        BX 
0108    51                        PUSH        CX 
0109    56                        PUSH        SI 
010A    57                        PUSH        DI 
010B    55                        PUSH        BP 
010C    89 E5                     MOV         BP,SP 
010E    83 EC 1C                  SUB         SP,0x001c 
0111    89 C6                     MOV         SI,AX 
0113    89 D7                     MOV         DI,DX 
0115    8E DA                     MOV         DS,DX 
0117    80 3C 00                  CMP         byte ptr [SI],0x00 
011A    74 D2                     JE          L$4 
011C    C6 46 F3 45               MOV         byte ptr -0xd[BP],0x45 
0120    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0123    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0126    8D 56 E4                  LEA         DX,-0x1c[BP] 
0129    16                        PUSH        SS 
012A    52                        PUSH        DX 
012B    8C D1                     MOV         CX,SS 
012D    8D 5E F2                  LEA         BX,-0xe[BP] 
0130    B8 67 00                  MOV         AX,0x0067 
0133    9A 00 00 00 00            CALL        int86_ 
0138    8E DF                     MOV         DS,DI 
013A    C6 04 00                  MOV         byte ptr [SI],0x00 
013D    C7 44 02 00 00            MOV         word ptr 0x2[SI],0x0000 
0142    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
0147    C7 44 08 00 00            MOV         word ptr 0x8[SI],0x0000 
014C    C7 44 0A 00 00            MOV         word ptr 0xa[SI],0x0000 
0151    EB 9B                     JMP         L$4 

Routine Size: 76 bytes,    Routine Base: EMS_TEXT + 0107

0153                          MemBlockHandle far EMSManager::Allocate( int unsigned ):
0153    51                        PUSH        CX 
0154    57                        PUSH        DI 
0155    55                        PUSH        BP 
0156    89 E5                     MOV         BP,SP 
0158    83 EC 08                  SUB         SP,0x0008 
015B    89 F1                     MOV         CX,SI 
015D    89 C6                     MOV         SI,AX 
015F    8E DA                     MOV         DS,DX 
0161    C6 46 F8 00               MOV         byte ptr -0x8[BP],0x00 
0165    8B 44 08                  MOV         AX,word ptr 0x8[SI] 
0168    3B 44 02                  CMP         AX,word ptr 0x2[SI] 
016B    73 2C                     JAE         L$6 
016D    8B 44 0A                  MOV         AX,word ptr 0xa[SI] 
0170    01 D8                     ADD         AX,BX 
0172    3D 00 40                  CMP         AX,0x4000 
0175    76 08                     JBE         L$5 
0177    FF 44 08                  INC         word ptr 0x8[SI] 
017A    C7 44 0A 00 00            MOV         word ptr 0xa[SI],0x0000 
017F                          L$5:
017F    8B 44 08                  MOV         AX,word ptr 0x8[SI] 
0182    3B 44 02                  CMP         AX,word ptr 0x2[SI] 
0185    73 12                     JAE         L$6 
0187    89 46 F9                  MOV         word ptr -0x7[BP],AX 
018A    8B 44 0A                  MOV         AX,word ptr 0xa[SI] 
018D    89 46 FB                  MOV         word ptr -0x5[BP],AX 
0190    C6 46 F8 02               MOV         byte ptr -0x8[BP],0x02 
0194    01 D8                     ADD         AX,BX 
0196    89 44 0A                  MOV         word ptr 0xa[SI],AX 
0199                          L$6:
0199    16                        PUSH        SS 
019A    07                        POP         ES 
019B    89 CF                     MOV         DI,CX 
019D    16                        PUSH        SS 
019E    1F                        POP         DS 
019F    8D 76 F8                  LEA         SI,-0x8[BP] 
01A2    A5                        MOVSW       
01A3    A5                        MOVSW       
01A4    A5                        MOVSW       
01A5    A4                        MOVSB       
01A6    89 C8                     MOV         AX,CX 
01A8    89 EC                     MOV         SP,BP 
01AA    5D                        POP         BP 
01AB    5F                        POP         DI 
01AC    59                        POP         CX 
01AD    CB                        RETF        

Routine Size: 91 bytes,    Routine Base: EMS_TEXT + 0153

01AE                          void far * far EMSManager::MapBlock( MemBlockHandle far & ):
01AE    56                        PUSH        SI 
01AF    57                        PUSH        DI 
01B0    55                        PUSH        BP 
01B1    89 E5                     MOV         BP,SP 
01B3    83 EC 20                  SUB         SP,0x0020 
01B6    89 C6                     MOV         SI,AX 
01B8    89 56 FC                  MOV         word ptr -0x4[BP],DX 
01BB    89 DF                     MOV         DI,BX 
01BD    89 4E FE                  MOV         word ptr -0x2[BP],CX 
01C0    8E DA                     MOV         DS,DX 
01C2    80 3C 00                  CMP         byte ptr [SI],0x00 
01C5    74 39                     JE          L$10 
01C7    8E D9                     MOV         DS,CX 
01C9    80 3D 02                  CMP         byte ptr [DI],0x02 
01CC    75 32                     JNE         L$10 
01CE    31 C0                     XOR         AX,AX 
01D0    EB 06                     JMP         L$8 
01D2                          L$7:
01D2    40                        INC         AX 
01D3    3D 04 00                  CMP         AX,0x0004 
01D6    7D 2A                     JGE         L$11 
01D8                          L$8:
01D8    89 C3                     MOV         BX,AX 
01DA    D1 E3                     SHL         BX,0x01 
01DC    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
01DF    01 F3                     ADD         BX,SI 
01E1    8B 57 0C                  MOV         DX,word ptr 0xc[BX] 
01E4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01E7    3B 55 01                  CMP         DX,word ptr 0x1[DI] 
01EA    75 E6                     JNE         L$7 
01EC    B1 0A                     MOV         CL,0x0a 
01EE    D3 E0                     SHL         AX,CL 
01F0    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
01F3    8B 4C 04                  MOV         CX,word ptr 0x4[SI] 
01F6    01 C1                     ADD         CX,AX 
01F8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01FB                          L$9:
01FB    8B 45 03                  MOV         AX,word ptr 0x3[DI] 
01FE    EB 65                     JMP         L$14 
0200                          L$10:
0200    EB 5F                     JMP         L$13 
0202                          L$11:
0202    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0205    8A 54 14                  MOV         DL,byte ptr 0x14[SI] 
0208    30 F6                     XOR         DH,DH 
020A    FE 44 14                  INC         byte ptr 0x14[SI] 
020D    80 7C 14 04               CMP         byte ptr 0x14[SI],0x04 
0211    72 03                     JB          L$12 
0213    88 74 14                  MOV         byte ptr 0x14[SI],DH 
0216                          L$12:
0216    C6 46 EF 44               MOV         byte ptr -0x11[BP],0x44 
021A    88 56 EE                  MOV         byte ptr -0x12[BP],DL 
021D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0220    8B 45 01                  MOV         AX,word ptr 0x1[DI] 
0223    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0226    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0229    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
022C    89 46 F4                  MOV         word ptr -0xc[BP],AX 
022F    8D 5E E0                  LEA         BX,-0x20[BP] 
0232    16                        PUSH        SS 
0233    53                        PUSH        BX 
0234    8C D1                     MOV         CX,SS 
0236    8D 5E EE                  LEA         BX,-0x12[BP] 
0239    B8 67 00                  MOV         AX,0x0067 
023C    9A 00 00 00 00            CALL        int86_ 
0241    89 D3                     MOV         BX,DX 
0243    D1 E3                     SHL         BX,0x01 
0245    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0248    01 F3                     ADD         BX,SI 
024A    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
024D    26 8B 45 01               MOV         AX,word ptr ES:0x1[DI] 
0251    89 47 0C                  MOV         word ptr 0xc[BX],AX 
0254    B1 0A                     MOV         CL,0x0a 
0256    D3 E2                     SHL         DX,CL 
0258    8B 4C 04                  MOV         CX,word ptr 0x4[SI] 
025B    01 D1                     ADD         CX,DX 
025D    06                        PUSH        ES 
025E    1F                        POP         DS 
025F    EB 9A                     JMP         L$9 
0261                          L$13:
0261    31 C0                     XOR         AX,AX 
0263    31 C9                     XOR         CX,CX 
0265                          L$14:
0265    89 CA                     MOV         DX,CX 
0267    89 EC                     MOV         SP,BP 
0269    5D                        POP         BP 
026A    5F                        POP         DI 
026B    5E                        POP         SI 
026C    CB                        RETF        

Routine Size: 191 bytes,    Routine Base: EMS_TEXT + 01AE

No disassembly errors

List of external references

SYMBOL
-------
int86_			0058 0077 0095 00B1 0134 023D 
int86x_			0026 
memcmp_			003B 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA BYTE USE16 00000000 bytes

Segment: _BSS BYTE USE16 00000000 bytes

BSS Size: 0 bytes

Segment: EMS_DATA1 BYTE USE16 00000103 bytes
0000                          L$15:
0000    45 4D 4D 58 58 58 58 30 00 45 4D 53 20 69 6E 69 EMMXXXX0.EMS ini
0010    74 20 75 6E 61 76 61 69 6C 61 62 6C 65 00 45 4D t unavailable.EM
0020    53 20 69 6E 69 74 20 62 61 64 2D 76 65 72 73 69 S init bad-versi
0030    6F 6E 20 72 61 77 3D 25 75 00 45 4D 53 20 69 6E on raw=%u.EMS in
0040    69 74 20 61 6C 6C 6F 63 2D 66 61 69 6C 20 70 61 it alloc-fail pa
0050    67 65 73 3D 25 64 20 65 72 72 6F 72 3D 25 75 00 ges=%d error=%u.
0060    45 4D 53 20 69 6E 69 74 20 6F 6B 20 70 61 67 65 EMS init ok page
0070    73 3D 25 64 20 68 61 6E 64 6C 65 3D 25 75 20 66 s=%d handle=%u f
0080    72 61 6D 65 3D 25 30 34 78 00 45 4D 53 20 72 65 rame=%04x.EMS re
0090    73 65 74 20 75 73 65 64 3D 25 6C 64 2F 25 6C 64 set used=%ld/%ld
00A0    20 70 61 67 65 3D 25 64 20 6F 66 66 3D 25 75 00  page=%d off=%u.
00B0    45 4D 53 20 73 68 75 74 64 6F 77 6E 2F 66 72 65 EMS shutdown/fre
00C0    65 20 68 61 6E 64 6C 65 3D 25 75 20 75 73 65 64 e handle=%u used
00D0    3D 25 6C 64 2F 25 6C 64 00 45 4D 53 20 73 68 75 =%ld/%ld.EMS shu
00E0    74 64 6F 77 6E 2F 66 72 65 65 20 64 6F 6E 65 20 tdown/free done 
00F0    68 61 6E 64 6C 65 3D 25 75 20 65 72 72 6F 72 3D handle=%u error=
0100    25 75 00                                        %u.

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
MemBlockHandle far EMSManager::Allocate( int unsigned )
			EMS_TEXT		00000153
void far * far EMSManager::MapBlock( MemBlockHandle far & )
			EMS_TEXT		000001AE
void far EMSManager::Init()
			EMS_TEXT		00000000
void far EMSManager::Reset()
			EMS_TEXT		000000F6
void far EMSManager::Shutdown()
			EMS_TEXT		00000107
