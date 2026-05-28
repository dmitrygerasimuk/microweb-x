Module: F:\DOS\MICROWEB\dev\src\DOS\EMS.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: EMS_TEXT BYTE USE16 00000366 bytes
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
002E    BB 00 00                  MOV         BX,offset L$21 
0031    B9 00 00                  MOV         CX,EMS_DATA1 
0034    B8 0A 00                  MOV         AX,0x000a 
0037    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
003A    9A 00 00 00 00            CALL        memcmp_ 
003F    85 C0                     TEST        AX,AX 
0041    74 13                     JE          L$1 
0043    B8 00 00                  MOV         AX,EMS_DATA1 
0046    50                        PUSH        AX 
0047    B8 09 00                  MOV         AX,offset L$22 
004A    50                        PUSH        AX 
004B    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0050    83 C4 04                  ADD         SP,0x0004 
0053    E9 F1 00                  JMP         L$5 
0056                          L$1:
0056    C6 46 EB 46               MOV         byte ptr -0x15[BP],0x46 
005A    8D 56 DC                  LEA         DX,-0x24[BP] 
005D    16                        PUSH        SS 
005E    52                        PUSH        DX 
005F    8C D1                     MOV         CX,SS 
0061    8D 5E EA                  LEA         BX,-0x16[BP] 
0064    B8 67 00                  MOV         AX,0x0067 
0067    9A 00 00 00 00            CALL        int86_ 
006C    8A 46 DC                  MOV         AL,byte ptr -0x24[BP] 
006F    24 F0                     AND         AL,0xf0 
0071    3C 40                     CMP         AL,0x40 
0073    73 19                     JAE         L$2 
0075    8A 46 DC                  MOV         AL,byte ptr -0x24[BP] 
0078    30 E4                     XOR         AH,AH 
007A    50                        PUSH        AX 
007B    B8 00 00                  MOV         AX,EMS_DATA1 
007E    50                        PUSH        AX 
007F    B8 1E 00                  MOV         AX,offset L$23 
0082    50                        PUSH        AX 
0083    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0088    83 C4 06                  ADD         SP,0x0006 
008B    E9 B9 00                  JMP         L$5 
008E                          L$2:
008E    C6 46 EB 41               MOV         byte ptr -0x15[BP],0x41 
0092    8D 56 DC                  LEA         DX,-0x24[BP] 
0095    16                        PUSH        SS 
0096    52                        PUSH        DX 
0097    8C D1                     MOV         CX,SS 
0099    8D 5E EA                  LEA         BX,-0x16[BP] 
009C    B8 67 00                  MOV         AX,0x0067 
009F    9A 00 00 00 00            CALL        int86_ 
00A4    8B 46 DE                  MOV         AX,word ptr -0x22[BP] 
00A7    8E DF                     MOV         DS,DI 
00A9    89 44 04                  MOV         word ptr 0x4[SI],AX 
00AC    C6 46 EB 42               MOV         byte ptr -0x15[BP],0x42 
00B0    8D 56 DC                  LEA         DX,-0x24[BP] 
00B3    16                        PUSH        SS 
00B4    52                        PUSH        DX 
00B5    8C D1                     MOV         CX,SS 
00B7    8D 5E EA                  LEA         BX,-0x16[BP] 
00BA    B8 67 00                  MOV         AX,0x0067 
00BD    9A 00 00 00 00            CALL        int86_ 
00C2    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
00C5    C6 46 EB 43               MOV         byte ptr -0x15[BP],0x43 
00C9    89 56 EC                  MOV         word ptr -0x14[BP],DX 
00CC    8D 5E DC                  LEA         BX,-0x24[BP] 
00CF    16                        PUSH        SS 
00D0    53                        PUSH        BX 
00D1    8C D1                     MOV         CX,SS 
00D3    8D 5E EA                  LEA         BX,-0x16[BP] 
00D6    B8 67 00                  MOV         AX,0x0067 
00D9    9A 00 00 00 00            CALL        int86_ 
00DE    8A 46 DD                  MOV         AL,byte ptr -0x23[BP] 
00E1    84 C0                     TEST        AL,AL 
00E3    74 16                     JE          L$3 
00E5    30 E4                     XOR         AH,AH 
00E7    50                        PUSH        AX 
00E8    52                        PUSH        DX 
00E9    B8 00 00                  MOV         AX,EMS_DATA1 
00EC    50                        PUSH        AX 
00ED    B8 3A 00                  MOV         AX,offset L$24 
00F0    50                        PUSH        AX 
00F1    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
00F6    83 C4 08                  ADD         SP,0x0008 
00F9    EB 4C                     JMP         L$5 
00FB                          L$3:
00FB    8E DF                     MOV         DS,DI 
00FD    89 54 02                  MOV         word ptr 0x2[SI],DX 
0100    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
0103    89 44 06                  MOV         word ptr 0x6[SI],AX 
0106    C7 44 08 00 00            MOV         word ptr 0x8[SI],0x0000 
010B    C7 44 0A 00 00            MOV         word ptr 0xa[SI],0x0000 
0110    31 C0                     XOR         AX,AX 
0112    8E DF                     MOV         DS,DI 
0114                          L$4:
0114    89 C2                     MOV         DX,AX 
0116    D1 E2                     SHL         DX,0x01 
0118    89 F3                     MOV         BX,SI 
011A    01 D3                     ADD         BX,DX 
011C    C7 47 0C FF FF            MOV         word ptr 0xc[BX],0xffff 
0121    40                        INC         AX 
0122    3D 04 00                  CMP         AX,0x0004 
0125    7C ED                     JL          L$4 
0127    C6 44 14 00               MOV         byte ptr 0x14[SI],0x00 
012B    C6 04 01                  MOV         byte ptr [SI],0x01 
012E    FF 74 04                  PUSH        word ptr 0x4[SI] 
0131    FF 74 06                  PUSH        word ptr 0x6[SI] 
0134    FF 74 02                  PUSH        word ptr 0x2[SI] 
0137    B8 00 00                  MOV         AX,EMS_DATA1 
013A    50                        PUSH        AX 
013B    B8 60 00                  MOV         AX,offset L$25 
013E    50                        PUSH        AX 
013F    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0144    83 C4 0A                  ADD         SP,0x000a 
0147                          L$5:
0147    89 EC                     MOV         SP,BP 
0149    5D                        POP         BP 
014A                          L$6:
014A    5F                        POP         DI 
014B    5E                        POP         SI 
014C    59                        POP         CX 
014D    5B                        POP         BX 
014E    CB                        RETF        

Routine Size: 335 bytes,    Routine Base: EMS_TEXT + 0000

014F                          void far EMSManager::Reset():
014F    53                        PUSH        BX 
0150    51                        PUSH        CX 
0151    56                        PUSH        SI 
0152    57                        PUSH        DI 
0153    89 C3                     MOV         BX,AX 
0155    89 D7                     MOV         DI,DX 
0157    8E DA                     MOV         DS,DX 
0159    FF 77 0A                  PUSH        word ptr 0xa[BX] 
015C    FF 77 08                  PUSH        word ptr 0x8[BX] 
015F    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0162    99                        CWD         
0163    B9 0E 00                  MOV         CX,0x000e 
0166                          L$7:
0166    D1 E0                     SHL         AX,0x01 
0168    D1 D2                     RCL         DX,0x01 
016A    E2 FA                     LOOP        L$7 
016C    52                        PUSH        DX 
016D    50                        PUSH        AX 
016E    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
0171    31 D2                     XOR         DX,DX 
0173    B9 0E 00                  MOV         CX,0x000e 
0176                          L$8:
0176    D1 E0                     SHL         AX,0x01 
0178    D1 D2                     RCL         DX,0x01 
017A    E2 FA                     LOOP        L$8 
017C    89 D1                     MOV         CX,DX 
017E    8B 77 0A                  MOV         SI,word ptr 0xa[BX] 
0181    31 D2                     XOR         DX,DX 
0183    01 F0                     ADD         AX,SI 
0185    11 CA                     ADC         DX,CX 
0187    52                        PUSH        DX 
0188    50                        PUSH        AX 
0189    B8 00 00                  MOV         AX,EMS_DATA1 
018C    50                        PUSH        AX 
018D    B8 8A 00                  MOV         AX,offset L$26 
0190    50                        PUSH        AX 
0191    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0196    83 C4 10                  ADD         SP,0x0010 
0199    8E DF                     MOV         DS,DI 
019B    C7 47 08 00 00            MOV         word ptr 0x8[BX],0x0000 
01A0    C7 47 0A 00 00            MOV         word ptr 0xa[BX],0x0000 
01A5    EB A3                     JMP         L$6 

Routine Size: 88 bytes,    Routine Base: EMS_TEXT + 014F

01A7                          void far EMSManager::Shutdown():
01A7    53                        PUSH        BX 
01A8    51                        PUSH        CX 
01A9    56                        PUSH        SI 
01AA    57                        PUSH        DI 
01AB    55                        PUSH        BP 
01AC    89 E5                     MOV         BP,SP 
01AE    83 EC 1C                  SUB         SP,0x001c 
01B1    89 C6                     MOV         SI,AX 
01B3    89 D7                     MOV         DI,DX 
01B5    8E DA                     MOV         DS,DX 
01B7    80 3C 00                  CMP         byte ptr [SI],0x00 
01BA    74 8B                     JE          L$5 
01BC    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
01BF    99                        CWD         
01C0    B9 0E 00                  MOV         CX,0x000e 
01C3                          L$9:
01C3    D1 E0                     SHL         AX,0x01 
01C5    D1 D2                     RCL         DX,0x01 
01C7    E2 FA                     LOOP        L$9 
01C9    52                        PUSH        DX 
01CA    50                        PUSH        AX 
01CB    8B 44 08                  MOV         AX,word ptr 0x8[SI] 
01CE    31 D2                     XOR         DX,DX 
01D0    B9 0E 00                  MOV         CX,0x000e 
01D3                          L$10:
01D3    D1 E0                     SHL         AX,0x01 
01D5    D1 D2                     RCL         DX,0x01 
01D7    E2 FA                     LOOP        L$10 
01D9    8B 5C 0A                  MOV         BX,word ptr 0xa[SI] 
01DC    31 C9                     XOR         CX,CX 
01DE    01 D8                     ADD         AX,BX 
01E0    11 CA                     ADC         DX,CX 
01E2    52                        PUSH        DX 
01E3    50                        PUSH        AX 
01E4    FF 74 06                  PUSH        word ptr 0x6[SI] 
01E7    B8 00 00                  MOV         AX,EMS_DATA1 
01EA    50                        PUSH        AX 
01EB    B8 B0 00                  MOV         AX,offset L$27 
01EE    50                        PUSH        AX 
01EF    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
01F4    83 C4 0E                  ADD         SP,0x000e 
01F7    C6 46 F3 45               MOV         byte ptr -0xd[BP],0x45 
01FB    8E DF                     MOV         DS,DI 
01FD    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0200    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0203    8D 56 E4                  LEA         DX,-0x1c[BP] 
0206    16                        PUSH        SS 
0207    52                        PUSH        DX 
0208    8C D1                     MOV         CX,SS 
020A    8D 5E F2                  LEA         BX,-0xe[BP] 
020D    B8 67 00                  MOV         AX,0x0067 
0210    9A 00 00 00 00            CALL        int86_ 
0215    8A 46 E5                  MOV         AL,byte ptr -0x1b[BP] 
0218    30 E4                     XOR         AH,AH 
021A    50                        PUSH        AX 
021B    8E DF                     MOV         DS,DI 
021D    FF 74 06                  PUSH        word ptr 0x6[SI] 
0220    B8 00 00                  MOV         AX,EMS_DATA1 
0223    50                        PUSH        AX 
0224    B8 D9 00                  MOV         AX,offset L$28 
0227    50                        PUSH        AX 
0228    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
022D    83 C4 08                  ADD         SP,0x0008 
0230    8E DF                     MOV         DS,DI 
0232    C6 04 00                  MOV         byte ptr [SI],0x00 
0235    C7 44 02 00 00            MOV         word ptr 0x2[SI],0x0000 
023A    C7 44 06 00 00            MOV         word ptr 0x6[SI],0x0000 
023F    C7 44 08 00 00            MOV         word ptr 0x8[SI],0x0000 
0244    C7 44 0A 00 00            MOV         word ptr 0xa[SI],0x0000 
0249    E9 FB FE                  JMP         L$5 

Routine Size: 165 bytes,    Routine Base: EMS_TEXT + 01A7

024C                          MemBlockHandle far EMSManager::Allocate( int unsigned ):
024C    51                        PUSH        CX 
024D    57                        PUSH        DI 
024E    55                        PUSH        BP 
024F    89 E5                     MOV         BP,SP 
0251    83 EC 08                  SUB         SP,0x0008 
0254    89 F1                     MOV         CX,SI 
0256    89 C6                     MOV         SI,AX 
0258    8E DA                     MOV         DS,DX 
025A    C6 46 F8 00               MOV         byte ptr -0x8[BP],0x00 
025E    8B 44 08                  MOV         AX,word ptr 0x8[SI] 
0261    3B 44 02                  CMP         AX,word ptr 0x2[SI] 
0264    73 2C                     JAE         L$12 
0266    8B 44 0A                  MOV         AX,word ptr 0xa[SI] 
0269    01 D8                     ADD         AX,BX 
026B    3D 00 40                  CMP         AX,0x4000 
026E    76 08                     JBE         L$11 
0270    FF 44 08                  INC         word ptr 0x8[SI] 
0273    C7 44 0A 00 00            MOV         word ptr 0xa[SI],0x0000 
0278                          L$11:
0278    8B 44 08                  MOV         AX,word ptr 0x8[SI] 
027B    3B 44 02                  CMP         AX,word ptr 0x2[SI] 
027E    73 12                     JAE         L$12 
0280    89 46 F9                  MOV         word ptr -0x7[BP],AX 
0283    8B 44 0A                  MOV         AX,word ptr 0xa[SI] 
0286    89 46 FB                  MOV         word ptr -0x5[BP],AX 
0289    C6 46 F8 02               MOV         byte ptr -0x8[BP],0x02 
028D    01 D8                     ADD         AX,BX 
028F    89 44 0A                  MOV         word ptr 0xa[SI],AX 
0292                          L$12:
0292    16                        PUSH        SS 
0293    07                        POP         ES 
0294    89 CF                     MOV         DI,CX 
0296    16                        PUSH        SS 
0297    1F                        POP         DS 
0298    8D 76 F8                  LEA         SI,-0x8[BP] 
029B    A5                        MOVSW       
029C    A5                        MOVSW       
029D    A5                        MOVSW       
029E    A4                        MOVSB       
029F    89 C8                     MOV         AX,CX 
02A1    89 EC                     MOV         SP,BP 
02A3    5D                        POP         BP 
02A4    5F                        POP         DI 
02A5    59                        POP         CX 
02A6    CB                        RETF        

Routine Size: 91 bytes,    Routine Base: EMS_TEXT + 024C

02A7                          void far * far EMSManager::MapBlock( MemBlockHandle far & ):
02A7    56                        PUSH        SI 
02A8    57                        PUSH        DI 
02A9    55                        PUSH        BP 
02AA    89 E5                     MOV         BP,SP 
02AC    83 EC 20                  SUB         SP,0x0020 
02AF    89 C6                     MOV         SI,AX 
02B1    89 56 FC                  MOV         word ptr -0x4[BP],DX 
02B4    89 DF                     MOV         DI,BX 
02B6    89 4E FE                  MOV         word ptr -0x2[BP],CX 
02B9    8E DA                     MOV         DS,DX 
02BB    80 3C 00                  CMP         byte ptr [SI],0x00 
02BE    74 39                     JE          L$16 
02C0    8E D9                     MOV         DS,CX 
02C2    80 3D 02                  CMP         byte ptr [DI],0x02 
02C5    75 32                     JNE         L$16 
02C7    31 C0                     XOR         AX,AX 
02C9    EB 06                     JMP         L$14 
02CB                          L$13:
02CB    40                        INC         AX 
02CC    3D 04 00                  CMP         AX,0x0004 
02CF    7D 2A                     JGE         L$17 
02D1                          L$14:
02D1    89 C3                     MOV         BX,AX 
02D3    D1 E3                     SHL         BX,0x01 
02D5    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
02D8    01 F3                     ADD         BX,SI 
02DA    8B 57 0C                  MOV         DX,word ptr 0xc[BX] 
02DD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
02E0    3B 55 01                  CMP         DX,word ptr 0x1[DI] 
02E3    75 E6                     JNE         L$13 
02E5    B1 0A                     MOV         CL,0x0a 
02E7    D3 E0                     SHL         AX,CL 
02E9    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
02EC    8B 4C 04                  MOV         CX,word ptr 0x4[SI] 
02EF    01 C1                     ADD         CX,AX 
02F1    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
02F4                          L$15:
02F4    8B 45 03                  MOV         AX,word ptr 0x3[DI] 
02F7    EB 65                     JMP         L$20 
02F9                          L$16:
02F9    EB 5F                     JMP         L$19 
02FB                          L$17:
02FB    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
02FE    8A 54 14                  MOV         DL,byte ptr 0x14[SI] 
0301    30 F6                     XOR         DH,DH 
0303    FE 44 14                  INC         byte ptr 0x14[SI] 
0306    80 7C 14 04               CMP         byte ptr 0x14[SI],0x04 
030A    72 03                     JB          L$18 
030C    88 74 14                  MOV         byte ptr 0x14[SI],DH 
030F                          L$18:
030F    C6 46 EF 44               MOV         byte ptr -0x11[BP],0x44 
0313    88 56 EE                  MOV         byte ptr -0x12[BP],DL 
0316    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0319    8B 45 01                  MOV         AX,word ptr 0x1[DI] 
031C    89 46 F0                  MOV         word ptr -0x10[BP],AX 
031F    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0322    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
0325    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0328    8D 5E E0                  LEA         BX,-0x20[BP] 
032B    16                        PUSH        SS 
032C    53                        PUSH        BX 
032D    8C D1                     MOV         CX,SS 
032F    8D 5E EE                  LEA         BX,-0x12[BP] 
0332    B8 67 00                  MOV         AX,0x0067 
0335    9A 00 00 00 00            CALL        int86_ 
033A    89 D3                     MOV         BX,DX 
033C    D1 E3                     SHL         BX,0x01 
033E    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0341    01 F3                     ADD         BX,SI 
0343    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
0346    26 8B 45 01               MOV         AX,word ptr ES:0x1[DI] 
034A    89 47 0C                  MOV         word ptr 0xc[BX],AX 
034D    B1 0A                     MOV         CL,0x0a 
034F    D3 E2                     SHL         DX,CL 
0351    8B 4C 04                  MOV         CX,word ptr 0x4[SI] 
0354    01 D1                     ADD         CX,DX 
0356    06                        PUSH        ES 
0357    1F                        POP         DS 
0358    EB 9A                     JMP         L$15 
035A                          L$19:
035A    31 C0                     XOR         AX,AX 
035C    31 C9                     XOR         CX,CX 
035E                          L$20:
035E    89 CA                     MOV         DX,CX 
0360    89 EC                     MOV         SP,BP 
0362    5D                        POP         BP 
0363    5F                        POP         DI 
0364    5E                        POP         SI 
0365    CB                        RETF        

Routine Size: 191 bytes,    Routine Base: EMS_TEXT + 02A7

No disassembly errors

List of external references

SYMBOL
-------
int86_			0068 00A0 00BE 00DA 0211 0336 
int86x_			0026 
memcmp_			003B 
void far MemoryDebugLog( char const far *, ... )
			004C 0084 00F2 0140 0192 01F0 0229 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA BYTE USE16 00000000 bytes

Segment: _BSS BYTE USE16 00000000 bytes

BSS Size: 0 bytes

Segment: EMS_DATA1 BYTE USE16 00000103 bytes
0000                          L$21:
0000    45 4D 4D 58 58 58 58 30 00                      EMMXXXX0.
0009                          L$22:
0009    45 4D 53 20 69 6E 69 74 20 75 6E 61 76 61 69 6C EMS init unavail
0019    61 62 6C 65 00                                  able.
001E                          L$23:
001E    45 4D 53 20 69 6E 69 74 20 62 61 64 2D 76 65 72 EMS init bad-ver
002E    73 69 6F 6E 20 72 61 77 3D 25 75 00             sion raw=%u.
003A                          L$24:
003A    45 4D 53 20 69 6E 69 74 20 61 6C 6C 6F 63 2D 66 EMS init alloc-f
004A    61 69 6C 20 70 61 67 65 73 3D 25 64 20 65 72 72 ail pages=%d err
005A    6F 72 3D 25 75 00                               or=%u.
0060                          L$25:
0060    45 4D 53 20 69 6E 69 74 20 6F 6B 20 70 61 67 65 EMS init ok page
0070    73 3D 25 64 20 68 61 6E 64 6C 65 3D 25 75 20 66 s=%d handle=%u f
0080    72 61 6D 65 3D 25 30 34 78 00                   rame=%04x.
008A                          L$26:
008A    45 4D 53 20 72 65 73 65 74 20 75 73 65 64 3D 25 EMS reset used=%
009A    6C 64 2F 25 6C 64 20 70 61 67 65 3D 25 64 20 6F ld/%ld page=%d o
00AA    66 66 3D 25 75 00                               ff=%u.
00B0                          L$27:
00B0    45 4D 53 20 73 68 75 74 64 6F 77 6E 2F 66 72 65 EMS shutdown/fre
00C0    65 20 68 61 6E 64 6C 65 3D 25 75 20 75 73 65 64 e handle=%u used
00D0    3D 25 6C 64 2F 25 6C 64 00                      =%ld/%ld.
00D9                          L$28:
00D9    45 4D 53 20 73 68 75 74 64 6F 77 6E 2F 66 72 65 EMS shutdown/fre
00E9    65 20 64 6F 6E 65 20 68 61 6E 64 6C 65 3D 25 75 e done handle=%u
00F9    20 65 72 72 6F 72 3D 25 75 00                    error=%u.

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
MemBlockHandle far EMSManager::Allocate( int unsigned )
			EMS_TEXT		0000024C
void far * far EMSManager::MapBlock( MemBlockHandle far & )
			EMS_TEXT		000002A7
void far EMSManager::Init()
			EMS_TEXT		00000000
void far EMSManager::Reset()
			EMS_TEXT		0000014F
void far EMSManager::Shutdown()
			EMS_TEXT		000001A7
