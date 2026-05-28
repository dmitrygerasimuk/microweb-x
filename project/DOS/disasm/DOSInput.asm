Module: F:\DOS\MICROWEB\dev\src\DOS\DOSInput.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: DOSInput_TEXT BYTE USE16 00000B36 bytes
0000                          far DOSInputDriver::DOSInputDriver():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C7 07 04 00               MOV         word ptr [BX],offset L$101 
0009    C7 47 02 00 00            MOV         word ptr 0x2[BX],void (far * const far __vftbl[])() 
000E    C7 47 0B 00 00            MOV         word ptr 0xb[BX],0x0000 
0013    C7 47 0E 00 00            MOV         word ptr 0xe[BX],0x0000 
0018    C6 47 10 00               MOV         byte ptr 0x10[BX],0x00 
001C    C7 47 12 FF FF            MOV         word ptr 0x12[BX],0xffff 
0021    C7 47 14 FF FF            MOV         word ptr 0x14[BX],0xffff 
0026    C7 47 16 FF FF            MOV         word ptr 0x16[BX],0xffff 
002B    C7 47 18 FF FF            MOV         word ptr 0x18[BX],0xffff 
0030    C7 47 1A FF FF            MOV         word ptr 0x1a[BX],0xffff 
0035    C7 47 1C FF FF            MOV         word ptr 0x1c[BX],0xffff 
003A    C7 47 1E 00 00            MOV         word ptr 0x1e[BX],0x0000 
003F    C7 47 20 00 00            MOV         word ptr 0x20[BX],0x0000 
0044    C7 47 22 00 00            MOV         word ptr 0x22[BX],0x0000 
0049    5B                        POP         BX 
004A    CB                        RETF        

Routine Size: 75 bytes,    Routine Base: DOSInput_TEXT + 0000

004B                          void far DOSInputDriver::DisableMouse():
004B    53                        PUSH        BX 
004C    89 C3                     MOV         BX,AX 
004E    8E DA                     MOV         DS,DX 
0050    C6 47 0B 01               MOV         byte ptr 0xb[BX],0x01 
0054    5B                        POP         BX 
0055    CB                        RETF        

Routine Size: 11 bytes,    Routine Base: DOSInput_TEXT + 004B

0056                          void far DOSInputDriver::DisableMouseReset():
0056    53                        PUSH        BX 
0057    89 C3                     MOV         BX,AX 
0059    8E DA                     MOV         DS,DX 
005B    C6 47 0C 01               MOV         byte ptr 0xc[BX],0x01 
005F    5B                        POP         BX 
0060    CB                        RETF        
0061                          void far SetMouseDriverRange( int, int ):
0061    53                        PUSH        BX 
0062    51                        PUSH        CX 
0063    55                        PUSH        BP 
0064    89 E5                     MOV         BP,SP 
0066    83 EC 1C                  SUB         SP,0x001c 
0069    C7 46 E4 07 00            MOV         word ptr -0x1c[BP],0x0007 
006E    C7 46 E8 00 00            MOV         word ptr -0x18[BP],0x0000 
0073    89 46 EA                  MOV         word ptr -0x16[BP],AX 
0076    8D 5E F2                  LEA         BX,-0xe[BP] 
0079    16                        PUSH        SS 
007A    53                        PUSH        BX 
007B    8C D1                     MOV         CX,SS 
007D    8D 5E E4                  LEA         BX,-0x1c[BP] 
0080    B8 33 00                  MOV         AX,0x0033 
0083    9A 00 00 00 00            CALL        int86_ 
0088    B8 08 00                  MOV         AX,0x0008 
008B    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
008E    30 C0                     XOR         AL,AL 
0090    89 46 E8                  MOV         word ptr -0x18[BP],AX 
0093    89 56 EA                  MOV         word ptr -0x16[BP],DX 
0096    8D 56 F2                  LEA         DX,-0xe[BP] 
0099    16                        PUSH        SS 
009A    52                        PUSH        DX 
009B    8C D1                     MOV         CX,SS 
009D    8D 5E E4                  LEA         BX,-0x1c[BP] 
00A0    B8 33 00                  MOV         AX,0x0033 
00A3    9A 00 00 00 00            CALL        int86_ 
00A8    89 EC                     MOV         SP,BP 
00AA    5D                        POP         BP 
00AB    59                        POP         CX 
00AC    5B                        POP         BX 
00AD    C3                        RET         
00AE                          char unsigned far RemapCP866ToCP1251( char unsigned ):
00AE    3C 80                     CMP         AL,0x80 
00B0    72 07                     JB          L$2 
00B2    3C 9F                     CMP         AL,0x9f 
00B4    77 03                     JA          L$2 
00B6                          L$1:
00B6    04 40                     ADD         AL,0x40 
00B8    C3                        RET         
00B9                          L$2:
00B9    3C A0                     CMP         AL,0xa0 
00BB    72 04                     JB          L$3 
00BD    3C AF                     CMP         AL,0xaf 
00BF    76 F5                     JBE         L$1 
00C1                          L$3:
00C1    3C E0                     CMP         AL,0xe0 
00C3    72 07                     JB          L$4 
00C5    3C EF                     CMP         AL,0xef 
00C7    77 03                     JA          L$4 
00C9    04 10                     ADD         AL,0x10 
00CB    C3                        RET         
00CC                          L$4:
00CC    3C F0                     CMP         AL,0xf0 
00CE    75 03                     JNE         L$5 
00D0    B0 A8                     MOV         AL,0xa8 
00D2    C3                        RET         
00D3                          L$5:
00D3    3C F1                     CMP         AL,0xf1 
00D5    75 02                     JNE         L$6 
00D7    B0 B8                     MOV         AL,0xb8 
00D9                          L$6:
00D9    C3                        RET         

Routine Size: 132 bytes,    Routine Base: DOSInput_TEXT + 0056

00DA                          void far DOSInputDriver::Init():
00DA    53                        PUSH        BX 
00DB    51                        PUSH        CX 
00DC    56                        PUSH        SI 
00DD    57                        PUSH        DI 
00DE    55                        PUSH        BP 
00DF    89 E5                     MOV         BP,SP 
00E1    83 EC 20                  SUB         SP,0x0020 
00E4    89 C6                     MOV         SI,AX 
00E6    89 56 FC                  MOV         word ptr -0x4[BP],DX 
00E9    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
00EE    C5 7F 04                  LDS         DI,dword ptr 0x4[BX] 
00F1    8A 45 08                  MOV         AL,byte ptr 0x8[DI] 
00F4    3C 01                     CMP         AL,0x01 
00F6    74 02                     JE          L$7 
00F8    30 C0                     XOR         AL,AL 
00FA                          L$7:
00FA    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
00FD    30 E4                     XOR         AH,AH 
00FF    50                        PUSH        AX 
0100    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0103    8A 44 0B                  MOV         AL,byte ptr 0xb[SI] 
0106    50                        PUSH        AX 
0107    B8 00 00                  MOV         AX,DOSInput_DATA2 
010A    50                        PUSH        AX 
010B    B8 00 00                  MOV         AX,offset L$82 
010E    50                        PUSH        AX 
010F    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0114    83 C4 08                  ADD         SP,0x0008 
0117    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
011A    C6 44 06 00               MOV         byte ptr 0x6[SI],0x00 
011E    C6 44 0A 00               MOV         byte ptr 0xa[SI],0x00 
0122    C6 44 04 01               MOV         byte ptr 0x4[SI],0x01 
0126    C7 44 08 01 00            MOV         word ptr 0x8[SI],0x0001 
012B    C6 44 05 00               MOV         byte ptr 0x5[SI],0x00 
012F    C7 44 28 FF FF            MOV         word ptr 0x28[SI],0xffff 
0134    C7 44 2A FF FF            MOV         word ptr 0x2a[SI],0xffff 
0139    C7 44 24 FF FF            MOV         word ptr 0x24[SI],0xffff 
013E    C7 44 26 FF FF            MOV         word ptr 0x26[SI],0xffff 
0143    C7 44 0E 00 00            MOV         word ptr 0xe[SI],0x0000 
0148    C6 44 10 00               MOV         byte ptr 0x10[SI],0x00 
014C    C7 44 12 FF FF            MOV         word ptr 0x12[SI],0xffff 
0151    C7 44 14 FF FF            MOV         word ptr 0x14[SI],0xffff 
0156    C7 44 16 FF FF            MOV         word ptr 0x16[SI],0xffff 
015B    C7 44 18 FF FF            MOV         word ptr 0x18[SI],0xffff 
0160    C7 44 1A FF FF            MOV         word ptr 0x1a[SI],0xffff 
0165    C7 44 1C FF FF            MOV         word ptr 0x1c[SI],0xffff 
016A    C7 44 1E 00 00            MOV         word ptr 0x1e[SI],0x0000 
016F    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0174    8B 07                     MOV         AX,word ptr [BX] 
0176    99                        CWD         
0177    2B C2                     SUB         AX,DX 
0179    D1 F8                     SAR         AX,0x01 
017B    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
017E    89 44 20                  MOV         word ptr 0x20[SI],AX 
0181    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0186    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0189    99                        CWD         
018A    2B C2                     SUB         AX,DX 
018C    D1 F8                     SAR         AX,0x01 
018E    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0191    89 44 22                  MOV         word ptr 0x22[SI],AX 
0194    80 7C 0B 00               CMP         byte ptr 0xb[SI],0x00 
0198    74 18                     JE          L$10 
019A    B8 00 00                  MOV         AX,DOSInput_DATA2 
019D    50                        PUSH        AX 
019E    B8 2F 00                  MOV         AX,offset L$83 
01A1                          L$8:
01A1    50                        PUSH        AX 
01A2    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
01A7    83 C4 04                  ADD         SP,0x0004 
01AA                          L$9:
01AA    89 EC                     MOV         SP,BP 
01AC    5D                        POP         BP 
01AD    5F                        POP         DI 
01AE    5E                        POP         SI 
01AF    59                        POP         CX 
01B0    5B                        POP         BX 
01B1    CB                        RETF        
01B2                          L$10:
01B2    80 7C 0C 00               CMP         byte ptr 0xc[SI],0x00 
01B6    74 16                     JE          L$11 
01B8    C6 44 06 01               MOV         byte ptr 0x6[SI],0x01 
01BC    B8 00 00                  MOV         AX,DOSInput_DATA2 
01BF    50                        PUSH        AX 
01C0    B8 43 00                  MOV         AX,offset L$84 
01C3    50                        PUSH        AX 
01C4    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
01C9    83 C4 04                  ADD         SP,0x0004 
01CC    EB 52                     JMP         L$14 
01CE                          L$11:
01CE    B8 00 00                  MOV         AX,DOSInput_DATA2 
01D1    50                        PUSH        AX 
01D2    B8 5C 00                  MOV         AX,offset L$85 
01D5    50                        PUSH        AX 
01D6    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
01DB    83 C4 04                  ADD         SP,0x0004 
01DE    C7 46 EE 00 00            MOV         word ptr -0x12[BP],0x0000 
01E3    8D 56 E0                  LEA         DX,-0x20[BP] 
01E6    16                        PUSH        SS 
01E7    52                        PUSH        DX 
01E8    8C D1                     MOV         CX,SS 
01EA    8D 5E EE                  LEA         BX,-0x12[BP] 
01ED    B8 33 00                  MOV         AX,0x0033 
01F0    9A 00 00 00 00            CALL        int86_ 
01F5    83 7E E0 FF               CMP         word ptr -0x20[BP],0xffff 
01F9    75 04                     JNE         L$12 
01FB    B0 01                     MOV         AL,0x01 
01FD    EB 02                     JMP         L$13 
01FF                          L$12:
01FF    30 C0                     XOR         AL,AL 
0201                          L$13:
0201    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0204    88 44 06                  MOV         byte ptr 0x6[SI],AL 
0207    30 E4                     XOR         AH,AH 
0209    50                        PUSH        AX 
020A    FF 76 E2                  PUSH        word ptr -0x1e[BP] 
020D    FF 76 E0                  PUSH        word ptr -0x20[BP] 
0210    B8 00 00                  MOV         AX,DOSInput_DATA2 
0213    50                        PUSH        AX 
0214    B8 73 00                  MOV         AX,offset L$86 
0217    50                        PUSH        AX 
0218    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
021D    83 C4 0A                  ADD         SP,0x000a 
0220                          L$14:
0220    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0223    80 7C 06 00               CMP         byte ptr 0x6[SI],0x00 
0227    75 0A                     JNE         L$15 
0229    B8 00 00                  MOV         AX,DOSInput_DATA2 
022C    50                        PUSH        AX 
022D    B8 A0 00                  MOV         AX,offset L$87 
0230    E9 6E FF                  JMP         L$8 
0233                          L$15:
0233    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0238    C5 7F 10                  LDS         DI,dword ptr 0x10[BX] 
023B    80 7D 11 00               CMP         byte ptr 0x11[DI],0x00 
023F    74 0A                     JE          L$16 
0241    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
0245    75 04                     JNE         L$16 
0247    B0 01                     MOV         AL,0x01 
0249    EB 02                     JMP         L$17 
024B                          L$16:
024B    30 C0                     XOR         AL,AL 
024D                          L$17:
024D    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0250    88 44 0A                  MOV         byte ptr 0xa[SI],AL 
0253    30 E4                     XOR         AH,AH 
0255    50                        PUSH        AX 
0256    B8 00 00                  MOV         AX,DOSInput_DATA2 
0259    50                        PUSH        AX 
025A    B8 B2 00                  MOV         AX,offset L$88 
025D    50                        PUSH        AX 
025E    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0263    83 C4 06                  ADD         SP,0x0006 
0266    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0269    C5 3C                     LDS         DI,dword ptr [SI] 
026B    31 DB                     XOR         BX,BX 
026D    89 F0                     MOV         AX,SI 
026F    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0272    FF 5D 14                  CALL        dword ptr 0x14[DI] 
0275    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
027A    8B 07                     MOV         AX,word ptr [BX] 
027C    3D 40 01                  CMP         AX,0x0140 
027F    75 03                     JNE         L$18 
0281    B8 80 02                  MOV         AX,0x0280 
0284                          L$18:
0284    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0289    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
028C    4A                        DEC         DX 
028D    52                        PUSH        DX 
028E    89 C1                     MOV         CX,AX 
0290    49                        DEC         CX 
0291    51                        PUSH        CX 
0292    B8 00 00                  MOV         AX,DOSInput_DATA2 
0295    50                        PUSH        AX 
0296    B8 D3 00                  MOV         AX,offset L$89 
0299    50                        PUSH        AX 
029A    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
029F    83 C4 08                  ADD         SP,0x0008 
02A2    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
02A7    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
02AA    4A                        DEC         DX 
02AB    89 C8                     MOV         AX,CX 
02AD    E8 00 00                  CALL        void far SetMouseDriverRange( int, int ) 
02B0    B8 00 00                  MOV         AX,DOSInput_DATA2 
02B3    50                        PUSH        AX 
02B4    B8 F4 00                  MOV         AX,offset L$90 
02B7    50                        PUSH        AX 
02B8    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
02BD    83 C4 04                  ADD         SP,0x0004 
02C0    B8 00 00                  MOV         AX,DOSInput_DATA2 
02C3    50                        PUSH        AX 
02C4    B8 0A 01                  MOV         AX,offset L$91 
02C7    50                        PUSH        AX 
02C8    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
02CD    83 C4 04                  ADD         SP,0x0004 
02D0    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
02D3    C4 3C                     LES         DI,dword ptr [SI] 
02D5    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
02DA    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
02DD    99                        CWD         
02DE    2B C2                     SUB         AX,DX 
02E0    D1 F8                     SAR         AX,0x01 
02E2    89 C1                     MOV         CX,AX 
02E4    8B 07                     MOV         AX,word ptr [BX] 
02E6    99                        CWD         
02E7    2B C2                     SUB         AX,DX 
02E9    D1 F8                     SAR         AX,0x01 
02EB    89 C3                     MOV         BX,AX 
02ED    89 F0                     MOV         AX,SI 
02EF    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
02F2    26 FF 5D 1C               CALL        dword ptr ES:0x1c[DI] 
02F6    B8 00 00                  MOV         AX,DOSInput_DATA2 
02F9    50                        PUSH        AX 
02FA    B8 24 01                  MOV         AX,offset L$92 
02FD    50                        PUSH        AX 
02FE    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0303    83 C4 04                  ADD         SP,0x0004 
0306    B8 00 00                  MOV         AX,DOSInput_DATA2 
0309    50                        PUSH        AX 
030A    B8 3D 01                  MOV         AX,offset L$93 
030D    50                        PUSH        AX 
030E    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0313    83 C4 04                  ADD         SP,0x0004 
0316    89 F0                     MOV         AX,SI 
0318    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
031B    0E                        PUSH        CS 
031C    E8 00 00                  CALL        void far DOSInputDriver::ClearMouseButtonQueues() 
031F    B8 00 00                  MOV         AX,DOSInput_DATA2 
0322    50                        PUSH        AX 
0323    B8 5B 01                  MOV         AX,offset L$94 
0326    50                        PUSH        AX 
0327    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
032C    83 C4 04                  ADD         SP,0x0004 
032F    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0332    C5 1C                     LDS         BX,dword ptr [SI] 
0334    89 F0                     MOV         AX,SI 
0336    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0339    FF 5F 10                  CALL        dword ptr 0x10[BX] 
033C    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
033F    8A 44 05                  MOV         AL,byte ptr 0x5[SI] 
0342    30 E4                     XOR         AH,AH 
0344    50                        PUSH        AX 
0345    B8 00 00                  MOV         AX,DOSInput_DATA2 
0348    50                        PUSH        AX 
0349    B8 78 01                  MOV         AX,offset L$95 
034C    50                        PUSH        AX 
034D    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0352    83 C4 06                  ADD         SP,0x0006 
0355    E9 52 FE                  JMP         L$9 

Routine Size: 638 bytes,    Routine Base: DOSInput_TEXT + 00DA

0358                          void far DOSInputDriver::Shutdown():
0358    53                        PUSH        BX 
0359    51                        PUSH        CX 
035A    56                        PUSH        SI 
035B    57                        PUSH        DI 
035C    55                        PUSH        BP 
035D    89 E5                     MOV         BP,SP 
035F    50                        PUSH        AX 
0360    89 C6                     MOV         SI,AX 
0362    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0365    8E DA                     MOV         DS,DX 
0367    8A 44 05                  MOV         AL,byte ptr 0x5[SI] 
036A    30 E4                     XOR         AH,AH 
036C    50                        PUSH        AX 
036D    8A 44 06                  MOV         AL,byte ptr 0x6[SI] 
0370    50                        PUSH        AX 
0371    B8 00 00                  MOV         AX,DOSInput_DATA2 
0374    50                        PUSH        AX 
0375    B8 98 01                  MOV         AX,offset L$96 
0378    50                        PUSH        AX 
0379    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
037E    83 C4 08                  ADD         SP,0x0008 
0381    8E DA                     MOV         DS,DX 
0383    C5 1C                     LDS         BX,dword ptr [SI] 
0385    89 F0                     MOV         AX,SI 
0387    FF 5F 0C                  CALL        dword ptr 0xc[BX] 
038A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
038D    80 7C 06 00               CMP         byte ptr 0x6[SI],0x00 
0391    74 43                     JE          L$19 
0393    B8 00 00                  MOV         AX,DOSInput_DATA2 
0396    50                        PUSH        AX 
0397    B8 C4 01                  MOV         AX,offset L$97 
039A    50                        PUSH        AX 
039B    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
03A0    83 C4 04                  ADD         SP,0x0004 
03A3    BA C7 00                  MOV         DX,0x00c7 
03A6    B8 7F 02                  MOV         AX,0x027f 
03A9    E8 00 00                  CALL        void far SetMouseDriverRange( int, int ) 
03AC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
03AF    C5 3C                     LDS         DI,dword ptr [SI] 
03B1    31 C9                     XOR         CX,CX 
03B3    31 DB                     XOR         BX,BX 
03B5    89 F0                     MOV         AX,SI 
03B7    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
03BA    FF 5D 1C                  CALL        dword ptr 0x1c[DI] 
03BD    89 F0                     MOV         AX,SI 
03BF    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
03C2    0E                        PUSH        CS 
03C3    E8 00 00                  CALL        void far DOSInputDriver::ClearMouseButtonQueues() 
03C6    B8 00 00                  MOV         AX,DOSInput_DATA2 
03C9    50                        PUSH        AX 
03CA    B8 E3 01                  MOV         AX,offset L$98 
03CD    50                        PUSH        AX 
03CE    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
03D3    83 C4 04                  ADD         SP,0x0004 
03D6                          L$19:
03D6    B8 00 00                  MOV         AX,DOSInput_DATA2 
03D9    50                        PUSH        AX 
03DA    B8 01 02                  MOV         AX,offset L$99 
03DD    E9 C1 FD                  JMP         L$8 

Routine Size: 136 bytes,    Routine Base: DOSInput_TEXT + 0358

03E0                          void far DOSInputDriver::ShowMouse():
03E0    53                        PUSH        BX 
03E1    51                        PUSH        CX 
03E2    56                        PUSH        SI 
03E3    57                        PUSH        DI 
03E4    55                        PUSH        BP 
03E5    89 E5                     MOV         BP,SP 
03E7    83 EC 1C                  SUB         SP,0x001c 
03EA    89 C6                     MOV         SI,AX 
03EC    89 D7                     MOV         DI,DX 
03EE    8E DA                     MOV         DS,DX 
03F0    80 7C 06 00               CMP         byte ptr 0x6[SI],0x00 
03F4    75 03                     JNE         L$21 
03F6                          L$20:
03F6    E9 B1 FD                  JMP         L$9 
03F9                          L$21:
03F9    FF 4C 08                  DEC         word ptr 0x8[SI] 
03FC    83 7C 08 00               CMP         word ptr 0x8[SI],0x0000 
0400    7F F4                     JG          L$20 
0402    80 7C 0A 00               CMP         byte ptr 0xa[SI],0x00 
0406    74 17                     JE          L$22 
0408    C7 46 E4 01 00            MOV         word ptr -0x1c[BP],0x0001 
040D    8D 56 F2                  LEA         DX,-0xe[BP] 
0410    16                        PUSH        SS 
0411    52                        PUSH        DX 
0412    8C D1                     MOV         CX,SS 
0414    8D 5E E4                  LEA         BX,-0x1c[BP] 
0417    B8 33 00                  MOV         AX,0x0033 
041A    9A 00 00 00 00            CALL        int86_ 
041F                          L$22:
041F    8E DF                     MOV         DS,DI 
0421    C7 44 28 FF FF            MOV         word ptr 0x28[SI],0xffff 
0426    C6 44 05 01               MOV         byte ptr 0x5[SI],0x01 
042A    EB CA                     JMP         L$20 

Routine Size: 76 bytes,    Routine Base: DOSInput_TEXT + 03E0

042C                          void far DOSInputDriver::SetMousePosition( int, int ):
042C    56                        PUSH        SI 
042D    55                        PUSH        BP 
042E    89 E5                     MOV         BP,SP 
0430    83 EC 20                  SUB         SP,0x0020 
0433    89 C6                     MOV         SI,AX 
0435    8E DA                     MOV         DS,DX 
0437    89 5E FE                  MOV         word ptr -0x2[BP],BX 
043A    89 4E FC                  MOV         word ptr -0x4[BP],CX 
043D    80 7C 06 00               CMP         byte ptr 0x6[SI],0x00 
0441    74 43                     JE          L$25 
0443    8D 5E FC                  LEA         BX,-0x4[BP] 
0446    16                        PUSH        SS 
0447    53                        PUSH        BX 
0448    8C D1                     MOV         CX,SS 
044A    8D 5E FE                  LEA         BX,-0x2[BP] 
044D    0E                        PUSH        CS 
044E    E8 00 00                  CALL        void far DOSInputDriver::ClampMousePosition( int far &, int far & ) 
0451    C7 46 E0 04 00            MOV         word ptr -0x20[BP],0x0004 
0456    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
045B    81 3F 40 01               CMP         word ptr [BX],0x0140 
045F    75 07                     JNE         L$23 
0461    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0464    D1 E0                     SHL         AX,0x01 
0466    EB 03                     JMP         L$24 
0468                          L$23:
0468    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
046B                          L$24:
046B    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
046E    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0471    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
0474    8D 5E EE                  LEA         BX,-0x12[BP] 
0477    16                        PUSH        SS 
0478    53                        PUSH        BX 
0479    8C D1                     MOV         CX,SS 
047B    8D 5E E0                  LEA         BX,-0x20[BP] 
047E    B8 33 00                  MOV         AX,0x0033 
0481    9A 00 00 00 00            CALL        int86_ 
0486                          L$25:
0486    89 EC                     MOV         SP,BP 
0488    5D                        POP         BP 
0489    5E                        POP         SI 
048A    CB                        RETF        

Routine Size: 95 bytes,    Routine Base: DOSInput_TEXT + 042C

048B                          bool far DOSInputDriver::GetMouseButtonPress( int far &, int far & ):
048B    56                        PUSH        SI 
048C    57                        PUSH        DI 
048D    55                        PUSH        BP 
048E    89 E5                     MOV         BP,SP 
0490    83 EC 24                  SUB         SP,0x0024 
0493    89 C6                     MOV         SI,AX 
0495    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0498    89 DF                     MOV         DI,BX 
049A    89 4E FC                  MOV         word ptr -0x4[BP],CX 
049D    8E DA                     MOV         DS,DX 
049F    8A 44 06                  MOV         AL,byte ptr 0x6[SI] 
04A2    84 C0                     TEST        AL,AL 
04A4    74 24                     JE          L$27 
04A6    8B 44 24                  MOV         AX,word ptr 0x24[SI] 
04A9    3D FF FF                  CMP         AX,0xffff 
04AC    74 24                     JE          L$29 
04AE    8E D9                     MOV         DS,CX 
04B0    89 05                     MOV         word ptr [DI],AX 
04B2    8E DA                     MOV         DS,DX 
04B4    8B 44 26                  MOV         AX,word ptr 0x26[SI] 
04B7    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
04BA    89 07                     MOV         word ptr [BX],AX 
04BC    8E DA                     MOV         DS,DX 
04BE    C7 44 24 FF FF            MOV         word ptr 0x24[SI],0xffff 
04C3    C7 44 26 FF FF            MOV         word ptr 0x26[SI],0xffff 
04C8                          L$26:
04C8    B0 01                     MOV         AL,0x01 
04CA                          L$27:
04CA    89 EC                     MOV         SP,BP 
04CC                          L$28:
04CC    5D                        POP         BP 
04CD    5F                        POP         DI 
04CE    5E                        POP         SI 
04CF    CA 04 00                  RETF        0x0004 
04D2                          L$29:
04D2    9A 00 00 00 00            CALL        clock_ 
04D7    89 46 F8                  MOV         word ptr -0x8[BP],AX 
04DA    89 56 FA                  MOV         word ptr -0x6[BP],DX 
04DD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04E0    3B 54 18                  CMP         DX,word ptr 0x18[SI] 
04E3    75 08                     JNE         L$30 
04E5    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
04E8    75 03                     JNE         L$30 
04EA    E9 97 00                  JMP         L$33 
04ED                          L$30:
04ED    89 44 16                  MOV         word ptr 0x16[SI],AX 
04F0    89 54 18                  MOV         word ptr 0x18[SI],DX 
04F3    B8 05 00                  MOV         AX,0x0005 
04F6    89 46 DC                  MOV         word ptr -0x24[BP],AX 
04F9    30 C0                     XOR         AL,AL 
04FB    89 46 DE                  MOV         word ptr -0x22[BP],AX 
04FE    8D 56 EA                  LEA         DX,-0x16[BP] 
0501    16                        PUSH        SS 
0502    52                        PUSH        DX 
0503    8C D1                     MOV         CX,SS 
0505    8D 5E DC                  LEA         BX,-0x24[BP] 
0508    B8 33 00                  MOV         AX,0x0033 
050B    9A 00 00 00 00            CALL        int86_ 
0510    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
0513    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0516    89 05                     MOV         word ptr [DI],AX 
0518    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
051B    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
051E    89 07                     MOV         word ptr [BX],AX 
0520    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0525    81 3F 40 01               CMP         word ptr [BX],0x0140 
0529    75 0C                     JNE         L$31 
052B    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
052E    8B 05                     MOV         AX,word ptr [DI] 
0530    99                        CWD         
0531    2B C2                     SUB         AX,DX 
0533    D1 F8                     SAR         AX,0x01 
0535    89 05                     MOV         word ptr [DI],AX 
0537                          L$31:
0537    FF 76 0C                  PUSH        word ptr 0xc[BP] 
053A    FF 76 0A                  PUSH        word ptr 0xa[BP] 
053D    89 FB                     MOV         BX,DI 
053F    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0542    89 F0                     MOV         AX,SI 
0544    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0547    0E                        PUSH        CS 
0548    E8 00 00                  CALL        void far DOSInputDriver::ClampMousePosition( int far &, int far & ) 
054B    83 7E EC 00               CMP         word ptr -0x14[BP],0x0000 
054F    76 2E                     JBE         L$32 
0551    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0554    C6 44 10 01               MOV         byte ptr 0x10[SI],0x01 
0558    C7 44 1E 01 00            MOV         word ptr 0x1e[SI],0x0001 
055D    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0560    8B 05                     MOV         AX,word ptr [DI] 
0562    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0565    89 44 20                  MOV         word ptr 0x20[SI],AX 
0568    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
056B    8B 07                     MOV         AX,word ptr [BX] 
056D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0570    89 44 22                  MOV         word ptr 0x22[SI],AX 
0573    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0576    89 44 12                  MOV         word ptr 0x12[SI],AX 
0579    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
057C    89 44 14                  MOV         word ptr 0x14[SI],AX 
057F                          L$32:
057F    76 03                     JBE         L$33 
0581    E9 44 FF                  JMP         L$26 
0584                          L$33:
0584    30 C0                     XOR         AL,AL 
0586    E9 41 FF                  JMP         L$27 

Routine Size: 254 bytes,    Routine Base: DOSInput_TEXT + 048B

0589                          bool far DOSInputDriver::GetMouseButtonRelease( int far &, int far & ):
0589    56                        PUSH        SI 
058A    57                        PUSH        DI 
058B    55                        PUSH        BP 
058C    89 E5                     MOV         BP,SP 
058E    83 EC 24                  SUB         SP,0x0024 
0591    89 C6                     MOV         SI,AX 
0593    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0596    89 DF                     MOV         DI,BX 
0598    89 4E FC                  MOV         word ptr -0x4[BP],CX 
059B    8E DA                     MOV         DS,DX 
059D    8A 44 06                  MOV         AL,byte ptr 0x6[SI] 
05A0    84 C0                     TEST        AL,AL 
05A2    75 03                     JNE         L$34 
05A4    E9 23 FF                  JMP         L$27 
05A7                          L$34:
05A7    9A 00 00 00 00            CALL        clock_ 
05AC    89 46 F8                  MOV         word ptr -0x8[BP],AX 
05AF    89 56 FA                  MOV         word ptr -0x6[BP],DX 
05B2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
05B5    3B 54 1C                  CMP         DX,word ptr 0x1c[SI] 
05B8    75 05                     JNE         L$35 
05BA    3B 44 1A                  CMP         AX,word ptr 0x1a[SI] 
05BD    74 C5                     JE          L$33 
05BF                          L$35:
05BF    89 44 1A                  MOV         word ptr 0x1a[SI],AX 
05C2    89 54 1C                  MOV         word ptr 0x1c[SI],DX 
05C5    B8 06 00                  MOV         AX,0x0006 
05C8    89 46 EA                  MOV         word ptr -0x16[BP],AX 
05CB    30 C0                     XOR         AL,AL 
05CD    89 46 EC                  MOV         word ptr -0x14[BP],AX 
05D0    8D 56 DC                  LEA         DX,-0x24[BP] 
05D3    16                        PUSH        SS 
05D4    52                        PUSH        DX 
05D5    8C D1                     MOV         CX,SS 
05D7    8D 5E EA                  LEA         BX,-0x16[BP] 
05DA    B8 33 00                  MOV         AX,0x0033 
05DD    9A 00 00 00 00            CALL        int86_ 
05E2    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
05E5    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
05E8    89 05                     MOV         word ptr [DI],AX 
05EA    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
05ED    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
05F0    89 07                     MOV         word ptr [BX],AX 
05F2    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
05F7    81 3F 40 01               CMP         word ptr [BX],0x0140 
05FB    75 0C                     JNE         L$36 
05FD    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0600    8B 05                     MOV         AX,word ptr [DI] 
0602    99                        CWD         
0603    2B C2                     SUB         AX,DX 
0605    D1 F8                     SAR         AX,0x01 
0607    89 05                     MOV         word ptr [DI],AX 
0609                          L$36:
0609    FF 76 0C                  PUSH        word ptr 0xc[BP] 
060C    FF 76 0A                  PUSH        word ptr 0xa[BP] 
060F    89 FB                     MOV         BX,DI 
0611    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0614    89 F0                     MOV         AX,SI 
0616    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0619    0E                        PUSH        CS 
061A    E8 00 00                  CALL        void far DOSInputDriver::ClampMousePosition( int far &, int far & ) 
061D    83 7E DE 00               CMP         word ptr -0x22[BP],0x0000 
0621    76 2E                     JBE         L$37 
0623    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0626    C6 44 10 01               MOV         byte ptr 0x10[SI],0x01 
062A    C7 44 1E 00 00            MOV         word ptr 0x1e[SI],0x0000 
062F    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0632    8B 05                     MOV         AX,word ptr [DI] 
0634    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0637    89 44 20                  MOV         word ptr 0x20[SI],AX 
063A    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
063D    8B 07                     MOV         AX,word ptr [BX] 
063F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0642    89 44 22                  MOV         word ptr 0x22[SI],AX 
0645    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0648    89 44 12                  MOV         word ptr 0x12[SI],AX 
064B    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
064E    89 44 14                  MOV         word ptr 0x14[SI],AX 
0651                          L$37:
0651    77 03                     JA          L$38 
0653    E9 2E FF                  JMP         L$33 
0656                          L$38:
0656    E9 6F FE                  JMP         L$26 

Routine Size: 208 bytes,    Routine Base: DOSInput_TEXT + 0589

0659                          void far DOSInputDriver::HideMouse():
0659    53                        PUSH        BX 
065A    51                        PUSH        CX 
065B    56                        PUSH        SI 
065C    57                        PUSH        DI 
065D    55                        PUSH        BP 
065E    89 E5                     MOV         BP,SP 
0660    83 EC 1E                  SUB         SP,0x001e 
0663    89 C6                     MOV         SI,AX 
0665    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0668    8E DA                     MOV         DS,DX 
066A    80 7C 06 00               CMP         byte ptr 0x6[SI],0x00 
066E    75 03                     JNE         L$40 
0670                          L$39:
0670    E9 37 FB                  JMP         L$9 
0673                          L$40:
0673    FF 44 08                  INC         word ptr 0x8[SI] 
0676    83 7C 08 01               CMP         word ptr 0x8[SI],0x0001 
067A    7F F4                     JG          L$39 
067C    80 7C 0A 00               CMP         byte ptr 0xa[SI],0x00 
0680    74 19                     JE          L$41 
0682    C7 46 F0 02 00            MOV         word ptr -0x10[BP],0x0002 
0687    8D 56 E2                  LEA         DX,-0x1e[BP] 
068A    16                        PUSH        SS 
068B    52                        PUSH        DX 
068C    8C D1                     MOV         CX,SS 
068E    8D 5E F0                  LEA         BX,-0x10[BP] 
0691    B8 33 00                  MOV         AX,0x0033 
0694    9A 00 00 00 00            CALL        int86_ 
0699    EB 13                     JMP         L$42 
069B                          L$41:
069B    36 C5 3E 00 00            LDS         DI,dword ptr SS:VideoDriver far * far Platform::video 
06A0    C5 5D 04                  LDS         BX,dword ptr 0x4[DI] 
06A3    C4 7F 0A                  LES         DI,dword ptr 0xa[BX] 
06A6    89 D8                     MOV         AX,BX 
06A8    8C DA                     MOV         DX,DS 
06AA    26 FF 5D 28               CALL        dword ptr ES:0x28[DI] 
06AE                          L$42:
06AE    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
06B1    C6 44 05 00               MOV         byte ptr 0x5[SI],0x00 
06B5    C7 44 28 FF FF            MOV         word ptr 0x28[SI],0xffff 
06BA    EB B4                     JMP         L$39 
06BC                          void far SetMouseCursorDriverShape( short unsigned far *, short unsigned, short unsigned ):
06BC    56                        PUSH        SI 
06BD    57                        PUSH        DI 
06BE    55                        PUSH        BP 
06BF    89 E5                     MOV         BP,SP 
06C1    83 EC 24                  SUB         SP,0x0024 
06C4    89 C7                     MOV         DI,AX 
06C6    89 D6                     MOV         SI,DX 
06C8    8C D2                     MOV         DX,SS 
06CA    8D 46 F8                  LEA         AX,-0x8[BP] 
06CD    9A 00 00 00 00            CALL        segread_ 
06D2    C7 46 DC 09 00            MOV         word ptr -0x24[BP],0x0009 
06D7    89 5E DE                  MOV         word ptr -0x22[BP],BX 
06DA    89 4E E0                  MOV         word ptr -0x20[BP],CX 
06DD    89 7E E2                  MOV         word ptr -0x1e[BP],DI 
06E0    89 76 F8                  MOV         word ptr -0x8[BP],SI 
06E3    8D 56 F8                  LEA         DX,-0x8[BP] 
06E6    16                        PUSH        SS 
06E7    52                        PUSH        DX 
06E8    8D 56 EA                  LEA         DX,-0x16[BP] 
06EB    16                        PUSH        SS 
06EC    52                        PUSH        DX 
06ED    8C D1                     MOV         CX,SS 
06EF    8D 5E DC                  LEA         BX,-0x24[BP] 
06F2    B8 33 00                  MOV         AX,0x0033 
06F5    9A 00 00 00 00            CALL        int86x_ 
06FA    89 EC                     MOV         SP,BP 
06FC    5D                        POP         BP 
06FD    5F                        POP         DI 
06FE    5E                        POP         SI 
06FF    C3                        RET         

Routine Size: 167 bytes,    Routine Base: DOSInput_TEXT + 0659

0700                          void far DOSInputDriver::SetMouseCursor( MouseCursor::Type ):
0700    51                        PUSH        CX 
0701    56                        PUSH        SI 
0702    57                        PUSH        DI 
0703    55                        PUSH        BP 
0704    89 E5                     MOV         BP,SP 
0706    50                        PUSH        AX 
0707    50                        PUSH        AX 
0708    89 C6                     MOV         SI,AX 
070A    89 56 FC                  MOV         word ptr -0x4[BP],DX 
070D    88 5E FE                  MOV         byte ptr -0x2[BP],BL 
0710    8E DA                     MOV         DS,DX 
0712    80 7C 06 00               CMP         byte ptr 0x6[SI],0x00 
0716    74 3B                     JE          L$45 
0718    3A 5C 04                  CMP         BL,byte ptr 0x4[SI] 
071B    74 36                     JE          L$45 
071D    88 D8                     MOV         AL,BL 
071F    98                        CBW         
0720    89 C3                     MOV         BX,AX 
0722    B8 00 00                  MOV         AX,offset DataPack far Assets 
0725    8C D2                     MOV         DX,SS 
0727    9A 00 00 00 00            CALL        MouseCursorData far * far DataPack::GetMouseCursorData( MouseCursor::Type ) 
072C    89 C7                     MOV         DI,AX 
072E    85 D2                     TEST        DX,DX 
0730    75 04                     JNE         L$43 
0732    85 C0                     TEST        AX,AX 
0734    74 14                     JE          L$44 
0736                          L$43:
0736    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0739    80 7C 0A 00               CMP         byte ptr 0xa[SI],0x00 
073D    74 0B                     JE          L$44 
073F    8E DA                     MOV         DS,DX 
0741    8B 4D 42                  MOV         CX,word ptr 0x42[DI] 
0744    8B 5D 40                  MOV         BX,word ptr 0x40[DI] 
0747    E8 00 00                  CALL        void far SetMouseCursorDriverShape( short unsigned far *, short unsigned, short unsigned ) 
074A                          L$44:
074A    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
074D    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0750    88 44 04                  MOV         byte ptr 0x4[SI],AL 
0753                          L$45:
0753    89 EC                     MOV         SP,BP 
0755    5D                        POP         BP 
0756    5F                        POP         DI 
0757    5E                        POP         SI 
0758    59                        POP         CX 
0759    CB                        RETF        

Routine Size: 90 bytes,    Routine Base: DOSInput_TEXT + 0700

075A                          void far DOSInputDriver::GetMouseStatus( int far &, int far &, int far & ):
075A    56                        PUSH        SI 
075B    57                        PUSH        DI 
075C    55                        PUSH        BP 
075D    89 E5                     MOV         BP,SP 
075F    83 EC 2A                  SUB         SP,0x002a 
0762    89 C6                     MOV         SI,AX 
0764    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0767    89 5E FA                  MOV         word ptr -0x6[BP],BX 
076A    89 4E FC                  MOV         word ptr -0x4[BP],CX 
076D    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0770    8E DA                     MOV         DS,DX 
0772    80 7C 06 00               CMP         byte ptr 0x6[SI],0x00 
0776    75 18                     JNE         L$47 
0778    C5 5E 0E                  LDS         BX,dword ptr 0xe[BP] 
077B    C7 07 00 00               MOV         word ptr [BX],0x0000 
077F    8B 07                     MOV         AX,word ptr [BX] 
0781    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0784    89 05                     MOV         word ptr [DI],AX 
0786    8E D9                     MOV         DS,CX 
0788    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
078B                          L$46:
078B    89 07                     MOV         word ptr [BX],AX 
078D    E9 49 01                  JMP         L$56 
0790                          L$47:
0790    9A 00 00 00 00            CALL        clock_ 
0795    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0798    89 56 F2                  MOV         word ptr -0xe[BP],DX 
079B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
079E    80 7C 10 00               CMP         byte ptr 0x10[SI],0x00 
07A2    74 27                     JE          L$48 
07A4    3B 54 14                  CMP         DX,word ptr 0x14[SI] 
07A7    75 22                     JNE         L$48 
07A9    3B 44 12                  CMP         AX,word ptr 0x12[SI] 
07AC    75 1D                     JNE         L$48 
07AE    8B 44 1E                  MOV         AX,word ptr 0x1e[SI] 
07B1    8E D9                     MOV         DS,CX 
07B3    89 07                     MOV         word ptr [BX],AX 
07B5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
07B8    8B 44 20                  MOV         AX,word ptr 0x20[SI] 
07BB    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
07BE    89 05                     MOV         word ptr [DI],AX 
07C0    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
07C3    8B 44 22                  MOV         AX,word ptr 0x22[SI] 
07C6    C5 5E 0E                  LDS         BX,dword ptr 0xe[BP] 
07C9    EB C0                     JMP         L$46 
07CB                          L$48:
07CB    C7 46 D6 03 00            MOV         word ptr -0x2a[BP],0x0003 
07D0    8D 56 E4                  LEA         DX,-0x1c[BP] 
07D3    16                        PUSH        SS 
07D4    52                        PUSH        DX 
07D5    8C D1                     MOV         CX,SS 
07D7    8D 5E D6                  LEA         BX,-0x2a[BP] 
07DA    B8 33 00                  MOV         AX,0x0033 
07DD    9A 00 00 00 00            CALL        int86_ 
07E2    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
07E5    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
07E8    89 05                     MOV         word ptr [DI],AX 
07EA    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
07ED    C5 5E 0E                  LDS         BX,dword ptr 0xe[BP] 
07F0    89 07                     MOV         word ptr [BX],AX 
07F2    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
07F5    C5 5E FA                  LDS         BX,dword ptr -0x6[BP] 
07F8    89 07                     MOV         word ptr [BX],AX 
07FA    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
07FD    8B 05                     MOV         AX,word ptr [DI] 
07FF    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0802    C5 5E 0E                  LDS         BX,dword ptr 0xe[BP] 
0805    8B 07                     MOV         AX,word ptr [BX] 
0807    89 46 F6                  MOV         word ptr -0xa[BP],AX 
080A    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
080F    81 3F 40 01               CMP         word ptr [BX],0x0140 
0813    75 0D                     JNE         L$49 
0815    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0818    99                        CWD         
0819    2B C2                     SUB         AX,DX 
081B    D1 F8                     SAR         AX,0x01 
081D    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0820    89 05                     MOV         word ptr [DI],AX 
0822                          L$49:
0822    FF 76 10                  PUSH        word ptr 0x10[BP] 
0825    FF 76 0E                  PUSH        word ptr 0xe[BP] 
0828    89 FB                     MOV         BX,DI 
082A    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
082D    89 F0                     MOV         AX,SI 
082F    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0832    0E                        PUSH        CS 
0833    E8 00 00                  CALL        void far DOSInputDriver::ClampMousePosition( int far &, int far & ) 
0836    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0839    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
083E    81 3F 40 01               CMP         word ptr [BX],0x0140 
0842    75 05                     JNE         L$50 
0844    99                        CWD         
0845    2B C2                     SUB         AX,DX 
0847    D1 F8                     SAR         AX,0x01 
0849                          L$50:
0849    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
084C    3B 05                     CMP         AX,word ptr [DI] 
084E    75 0A                     JNE         L$51 
0850    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0853    C5 5E 0E                  LDS         BX,dword ptr 0xe[BP] 
0856    3B 07                     CMP         AX,word ptr [BX] 
0858    74 04                     JE          L$52 
085A                          L$51:
085A    B0 01                     MOV         AL,0x01 
085C    EB 02                     JMP         L$53 
085E                          L$52:
085E    30 C0                     XOR         AL,AL 
0860                          L$53:
0860    88 C4                     MOV         AH,AL 
0862    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0865    83 7C 0E 08               CMP         word ptr 0xe[SI],0x0008 
0869    7C 0A                     JL          L$54 
086B    84 C0                     TEST        AL,AL 
086D    74 36                     JE          L$55 
086F    83 7C 0E 40               CMP         word ptr 0xe[SI],0x0040 
0873    7D 30                     JGE         L$55 
0875                          L$54:
0875    88 E0                     MOV         AL,AH 
0877    30 E4                     XOR         AH,AH 
0879    50                        PUSH        AX 
087A    C5 5E FA                  LDS         BX,dword ptr -0x6[BP] 
087D    FF 37                     PUSH        word ptr [BX] 
087F    C5 5E 0E                  LDS         BX,dword ptr 0xe[BP] 
0882    FF 37                     PUSH        word ptr [BX] 
0884    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0887    FF 35                     PUSH        word ptr [DI] 
0889    FF 76 F6                  PUSH        word ptr -0xa[BP] 
088C    FF 76 F8                  PUSH        word ptr -0x8[BP] 
088F    B8 00 00                  MOV         AX,DOSInput_DATA2 
0892    50                        PUSH        AX 
0893    B8 1A 02                  MOV         AX,offset L$100 
0896    50                        PUSH        AX 
0897    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
089C    83 C4 10                  ADD         SP,0x0010 
089F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
08A2    FF 44 0E                  INC         word ptr 0xe[SI] 
08A5                          L$55:
08A5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
08A8    C6 44 10 01               MOV         byte ptr 0x10[SI],0x01 
08AC    C5 5E FA                  LDS         BX,dword ptr -0x6[BP] 
08AF    8B 07                     MOV         AX,word ptr [BX] 
08B1    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
08B4    89 44 1E                  MOV         word ptr 0x1e[SI],AX 
08B7    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
08BA    8B 05                     MOV         AX,word ptr [DI] 
08BC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
08BF    89 44 20                  MOV         word ptr 0x20[SI],AX 
08C2    C5 5E 0E                  LDS         BX,dword ptr 0xe[BP] 
08C5    8B 07                     MOV         AX,word ptr [BX] 
08C7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
08CA    89 44 22                  MOV         word ptr 0x22[SI],AX 
08CD    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
08D0    89 44 12                  MOV         word ptr 0x12[SI],AX 
08D3    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
08D6    89 44 14                  MOV         word ptr 0x14[SI],AX 
08D9                          L$56:
08D9    89 EC                     MOV         SP,BP 
08DB    5D                        POP         BP 
08DC    5F                        POP         DI 
08DD    5E                        POP         SI 
08DE    CA 08 00                  RETF        0x0008 

Routine Size: 391 bytes,    Routine Base: DOSInput_TEXT + 075A

08E1                          void far DOSInputDriver::ClearMouseButtonQueues():
08E1    53                        PUSH        BX 
08E2    51                        PUSH        CX 
08E3    56                        PUSH        SI 
08E4    57                        PUSH        DI 
08E5    55                        PUSH        BP 
08E6    89 E5                     MOV         BP,SP 
08E8    83 EC 1C                  SUB         SP,0x001c 
08EB    89 C6                     MOV         SI,AX 
08ED    89 D7                     MOV         DI,DX 
08EF    8E DA                     MOV         DS,DX 
08F1    80 7C 06 00               CMP         byte ptr 0x6[SI],0x00 
08F5    75 03                     JNE         L$58 
08F7                          L$57:
08F7    E9 B0 F8                  JMP         L$9 
08FA                          L$58:
08FA    B8 05 00                  MOV         AX,0x0005 
08FD    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
0900    30 C0                     XOR         AL,AL 
0902    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
0905    8D 56 F2                  LEA         DX,-0xe[BP] 
0908    16                        PUSH        SS 
0909    52                        PUSH        DX 
090A    8C D1                     MOV         CX,SS 
090C    8D 5E E4                  LEA         BX,-0x1c[BP] 
090F    B8 33 00                  MOV         AX,0x0033 
0912    9A 00 00 00 00            CALL        int86_ 
0917    B8 06 00                  MOV         AX,0x0006 
091A    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
091D    30 C0                     XOR         AL,AL 
091F    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
0922    8D 56 F2                  LEA         DX,-0xe[BP] 
0925    16                        PUSH        SS 
0926    52                        PUSH        DX 
0927    8C D1                     MOV         CX,SS 
0929    8D 5E E4                  LEA         BX,-0x1c[BP] 
092C    B8 33 00                  MOV         AX,0x0033 
092F    9A 00 00 00 00            CALL        int86_ 
0934    8E DF                     MOV         DS,DI 
0936    C7 44 24 FF FF            MOV         word ptr 0x24[SI],0xffff 
093B    C7 44 26 FF FF            MOV         word ptr 0x26[SI],0xffff 
0940    C6 44 10 00               MOV         byte ptr 0x10[SI],0x00 
0944    EB B1                     JMP         L$57 

Routine Size: 101 bytes,    Routine Base: DOSInput_TEXT + 08E1

0946                          void far DOSInputDriver::ClampMousePosition( int far &, int far & ):
0946    56                        PUSH        SI 
0947    57                        PUSH        DI 
0948    55                        PUSH        BP 
0949    89 E5                     MOV         BP,SP 
094B    8E D9                     MOV         DS,CX 
094D    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
0950    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
0953    36 8B 3E 00 00            MOV         DI,word ptr SS:VideoDriver far * far Platform::video 
0958    36 A1 02 00               MOV         AX,word ptr SS:VideoDriver far * far Platform::video+0x2 
095C    85 C0                     TEST        AX,AX 
095E    75 07                     JNE         L$60 
0960    85 FF                     TEST        DI,DI 
0962    75 03                     JNE         L$60 
0964                          L$59:
0964    E9 65 FB                  JMP         L$28 
0967                          L$60:
0967    83 3F 00                  CMP         word ptr [BX],0x0000 
096A    7D 06                     JGE         L$61 
096C    C7 07 00 00               MOV         word ptr [BX],0x0000 
0970    EB 0F                     JMP         L$62 
0972                          L$61:
0972    8E C0                     MOV         ES,AX 
0974    8B 07                     MOV         AX,word ptr [BX] 
0976    26 3B 05                  CMP         AX,word ptr ES:[DI] 
0979    7C 06                     JL          L$62 
097B    26 8B 05                  MOV         AX,word ptr ES:[DI] 
097E    48                        DEC         AX 
097F    89 07                     MOV         word ptr [BX],AX 
0981                          L$62:
0981    8E DA                     MOV         DS,DX 
0983    83 3C 00                  CMP         word ptr [SI],0x0000 
0986    7D 06                     JGE         L$63 
0988    C7 04 00 00               MOV         word ptr [SI],0x0000 
098C    EB D6                     JMP         L$59 
098E                          L$63:
098E    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0993    8E C2                     MOV         ES,DX 
0995    26 8B 04                  MOV         AX,word ptr ES:[SI] 
0998    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
099B    7C C7                     JL          L$59 
099D    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
09A0    48                        DEC         AX 
09A1    8E DA                     MOV         DS,DX 
09A3    89 04                     MOV         word ptr [SI],AX 
09A5    EB BD                     JMP         L$59 

Routine Size: 97 bytes,    Routine Base: DOSInput_TEXT + 0946

09A7                          short unsigned far DOSInputDriver::GetKeyPress():
09A7    53                        PUSH        BX 
09A8    51                        PUSH        CX 
09A9    55                        PUSH        BP 
09AA    89 E5                     MOV         BP,SP 
09AC    83 EC 1C                  SUB         SP,0x001c 
09AF    9A 00 00 00 00            CALL        kbhit_ 
09B4    85 C0                     TEST        AX,AX 
09B6    74 53                     JE          L$69 
09B8    C6 46 F3 02               MOV         byte ptr -0xd[BP],0x02 
09BC    8D 56 E4                  LEA         DX,-0x1c[BP] 
09BF    16                        PUSH        SS 
09C0    52                        PUSH        DX 
09C1    8C D1                     MOV         CX,SS 
09C3    8D 5E F2                  LEA         BX,-0xe[BP] 
09C6    B8 16 00                  MOV         AX,0x0016 
09C9    9A 00 00 00 00            CALL        int86_ 
09CE    F6 46 E4 03               TEST        byte ptr -0x1c[BP],0x03 
09D2    74 04                     JE          L$64 
09D4    B0 01                     MOV         AL,0x01 
09D6    EB 02                     JMP         L$65 
09D8                          L$64:
09D8    30 C0                     XOR         AL,AL 
09DA                          L$65:
09DA    88 C7                     MOV         BH,AL 
09DC    F6 46 E4 04               TEST        byte ptr -0x1c[BP],0x04 
09E0    74 04                     JE          L$66 
09E2    B3 01                     MOV         BL,0x01 
09E4    EB 02                     JMP         L$67 
09E6                          L$66:
09E6    30 DB                     XOR         BL,BL 
09E8                          L$67:
09E8    9A 00 00 00 00            CALL        getch_ 
09ED    89 C2                     MOV         DX,AX 
09EF    85 C0                     TEST        AX,AX 
09F1    75 20                     JNE         L$71 
09F3    9A 00 00 00 00            CALL        getch_ 
09F8    89 C2                     MOV         DX,AX 
09FA    84 DB                     TEST        BL,BL 
09FC    74 0F                     JE          L$70 
09FE    3D 20 00                  CMP         AX,0x0020 
0A01    74 05                     JE          L$68 
0A03    3D 03 00                  CMP         AX,0x0003 
0A06    75 05                     JNE         L$70 
0A08                          L$68:
0A08    B8 00 39                  MOV         AX,0x3900 
0A0B                          L$69:
0A0B    EB 3B                     JMP         L$75 
0A0D                          L$70:
0A0D    88 D6                     MOV         DH,DL 
0A0F    30 D2                     XOR         DL,DL 
0A11    EB 33                     JMP         L$74 
0A13                          L$71:
0A13    3D 20 00                  CMP         AX,0x0020 
0A16    75 09                     JNE         L$72 
0A18    84 DB                     TEST        BL,BL 
0A1A    74 05                     JE          L$72 
0A1C    BA 00 39                  MOV         DX,0x3900 
0A1F    EB 25                     JMP         L$74 
0A21                          L$72:
0A21    83 FA 20                  CMP         DX,0x0020 
0A24    75 09                     JNE         L$73 
0A26    84 FF                     TEST        BH,BH 
0A28    74 05                     JE          L$73 
0A2A    BA 20 39                  MOV         DX,0x3920 
0A2D    EB 17                     JMP         L$74 
0A2F                          L$73:
0A2F    81 FA 80 00               CMP         DX,0x0080 
0A33    72 11                     JB          L$74 
0A35    81 FA FF 00               CMP         DX,0x00ff 
0A39    77 0B                     JA          L$74 
0A3B    30 F6                     XOR         DH,DH 
0A3D    89 D0                     MOV         AX,DX 
0A3F    E8 00 00                  CALL        char unsigned far RemapCP866ToCP1251( char unsigned ) 
0A42    30 E4                     XOR         AH,AH 
0A44    89 C2                     MOV         DX,AX 
0A46                          L$74:
0A46    89 D0                     MOV         AX,DX 
0A48                          L$75:
0A48    89 EC                     MOV         SP,BP 
0A4A    5D                        POP         BP 
0A4B    59                        POP         CX 
0A4C    5B                        POP         BX 
0A4D    CB                        RETF        

Routine Size: 167 bytes,    Routine Base: DOSInput_TEXT + 09A7

0A4E                          bool far DOSInputDriver::HasInputPending():
0A4E    53                        PUSH        BX 
0A4F    51                        PUSH        CX 
0A50    56                        PUSH        SI 
0A51    57                        PUSH        DI 
0A52    55                        PUSH        BP 
0A53    89 E5                     MOV         BP,SP 
0A55    83 EC 06                  SUB         SP,0x0006 
0A58    89 C6                     MOV         SI,AX 
0A5A    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0A5D    9A 00 00 00 00            CALL        kbhit_ 
0A62    85 C0                     TEST        AX,AX 
0A64    74 05                     JE          L$77 
0A66                          L$76:
0A66    B0 01                     MOV         AL,0x01 
0A68    E9 3F F7                  JMP         L$9 
0A6B                          L$77:
0A6B    8E DA                     MOV         DS,DX 
0A6D    C5 3C                     LDS         DI,dword ptr [SI] 
0A6F    8D 56 FC                  LEA         DX,-0x4[BP] 
0A72    16                        PUSH        SS 
0A73    52                        PUSH        DX 
0A74    8C D1                     MOV         CX,SS 
0A76    8D 5E FA                  LEA         BX,-0x6[BP] 
0A79    89 F0                     MOV         AX,SI 
0A7B    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0A7E    FF 5D 20                  CALL        dword ptr 0x20[DI] 
0A81    84 C0                     TEST        AL,AL 
0A83    75 03                     JNE         L$79 
0A85                          L$78:
0A85    E9 22 F7                  JMP         L$9 
0A88                          L$79:
0A88    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0A8B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0A8E    89 44 24                  MOV         word ptr 0x24[SI],AX 
0A91    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0A94    89 44 26                  MOV         word ptr 0x26[SI],AX 
0A97    EB CD                     JMP         L$76 

Routine Size: 75 bytes,    Routine Base: DOSInput_TEXT + 0A4E

0A99                          void far DOSInputDriver::RefreshMouse():
0A99    53                        PUSH        BX 
0A9A    51                        PUSH        CX 
0A9B    56                        PUSH        SI 
0A9C    57                        PUSH        DI 
0A9D    55                        PUSH        BP 
0A9E    89 E5                     MOV         BP,SP 
0AA0    83 EC 0E                  SUB         SP,0x000e 
0AA3    89 C6                     MOV         SI,AX 
0AA5    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0AA8    8E DA                     MOV         DS,DX 
0AAA    80 7C 05 00               CMP         byte ptr 0x5[SI],0x00 
0AAE    74 D5                     JE          L$78 
0AB0    80 7C 0A 00               CMP         byte ptr 0xa[SI],0x00 
0AB4    75 CF                     JNE         L$78 
0AB6    C5 3C                     LDS         DI,dword ptr [SI] 
0AB8    8D 56 FC                  LEA         DX,-0x4[BP] 
0ABB    16                        PUSH        SS 
0ABC    52                        PUSH        DX 
0ABD    8D 56 F8                  LEA         DX,-0x8[BP] 
0AC0    16                        PUSH        SS 
0AC1    52                        PUSH        DX 
0AC2    8C D1                     MOV         CX,SS 
0AC4    8D 5E F2                  LEA         BX,-0xe[BP] 
0AC7    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0ACA    FF 5D 18                  CALL        dword ptr 0x18[DI] 
0ACD    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0AD0    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0AD3    3B 44 28                  CMP         AX,word ptr 0x28[SI] 
0AD6    75 08                     JNE         L$80 
0AD8    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0ADB    3B 44 2A                  CMP         AX,word ptr 0x2a[SI] 
0ADE    74 A5                     JE          L$78 
0AE0                          L$80:
0AE0    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0AE5    8B 7F 04                  MOV         DI,word ptr 0x4[BX] 
0AE8    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0AEB    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0AEE    8E D8                     MOV         DS,AX 
0AF0    8B 45 0A                  MOV         AX,word ptr 0xa[DI] 
0AF3    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0AF6    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
0AF9    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0AFC    FF 76 FC                  PUSH        word ptr -0x4[BP] 
0AFF    FF 76 F8                  PUSH        word ptr -0x8[BP] 
0B02    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0B05    8A 44 04                  MOV         AL,byte ptr 0x4[SI] 
0B08    98                        CBW         
0B09    89 C3                     MOV         BX,AX 
0B0B    B8 00 00                  MOV         AX,offset DataPack far Assets 
0B0E    8C D2                     MOV         DX,SS 
0B10    9A 00 00 00 00            CALL        MouseCursorData far * far DataPack::GetMouseCursorData( MouseCursor::Type ) 
0B15    89 C3                     MOV         BX,AX 
0B17    89 D1                     MOV         CX,DX 
0B19    89 F8                     MOV         AX,DI 
0B1B    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
0B1E    C5 7E F4                  LDS         DI,dword ptr -0xc[BP] 
0B21    FF 5D 24                  CALL        dword ptr 0x24[DI] 
0B24    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0B27    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0B2A    89 44 28                  MOV         word ptr 0x28[SI],AX 
0B2D    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0B30    89 44 2A                  MOV         word ptr 0x2a[SI],AX 
0B33    E9 74 F6                  JMP         L$9 

Routine Size: 157 bytes,    Routine Base: DOSInput_TEXT + 0A99

No disassembly errors

List of external references

SYMBOL
-------
char unsigned far RemapCP866ToCP1251( char unsigned )
			0A40 
clock_			04D3 05A8 0791 
DataPack far Assets	0723 0B0C 
getch_			09E9 09F4 
int86_			0084 00A4 01F1 041B 0482 050C 05DE 0695 07DE 0913 0930 09CA 
int86x_			06F6 
kbhit_			09B0 0A5E 
MouseCursorData far * far DataPack::GetMouseCursorData( MouseCursor::Type )
			0728 0B11 
segread_		06CE 
VideoDriver far * far Platform::video
			00EC 0172 0184 0236 0278 0287 02A5 02D8 0459 0523 05F5 069E 080D 083C 0956 095A 0991 0AE3 
void far DOSInputDriver::ClampMousePosition( int far &, int far & )
			044F 0549 061B 0834 
void far DOSInputDriver::ClearMouseButtonQueues()
			031D 03C4 
void far MemoryDebugLog( char const far *, ... )
			0110 01A3 01C5 01D7 0219 025F 029B 02B9 02C9 02FF 030F 0328 034E 037A 039C 03CF 0898 
void far SetMouseCursorDriverShape( short unsigned far *, short unsigned, short unsigned )
			0748 
void far SetMouseDriverRange( int, int )
			02AE 03AA 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA BYTE USE16 00000000 bytes

Segment: _BSS BYTE USE16 00000000 bytes

BSS Size: 0 bytes

Segment: DOSInput_DATA1 WORD USE16 00000000 bytes

File contains no line numbers.
Comdat: void far InputDriver::Update() SEGMENT ANY 'DOSInput_TEXT' 00000001 bytes
0000                          L$81:
0000                          void far InputDriver::Update():
0000    CB                        RETF        

Routine Size: 1 bytes,    Routine Base: W?Update$:InputDriver$f()v + 0000

No disassembly errors

List of external references

SYMBOL
-------

Segment: DOSInput_DATA2 BYTE USE16 00000252 bytes
0000                          L$82:
0000    42 4F 4F 54 20 6D 6F 75 73 65 20 69 6E 69 74 20 BOOT mouse init 
0010    62 65 67 69 6E 20 64 69 73 61 62 6C 65 64 3D 25 begin disabled=%
0020    64 20 66 6F 72 63 65 53 6F 66 74 3D 25 64 00    d forceSoft=%d.
002F                          L$83:
002F    42 4F 4F 54 20 6D 6F 75 73 65 20 64 69 73 61 62 BOOT mouse disab
003F    6C 65 64 00                                     led.
0043                          L$84:
0043    42 4F 4F 54 20 6D 6F 75 73 65 20 72 65 73 65 74 BOOT mouse reset
0053    20 73 6B 69 70 70 65 64 00                       skipped.
005C                          L$85:
005C    42 4F 4F 54 20 6D 6F 75 73 65 20 72 65 73 65 74 BOOT mouse reset
006C    20 62 65 67 69 6E 00                             begin.
0073                          L$86:
0073    42 4F 4F 54 20 6D 6F 75 73 65 20 72 65 73 65 74 BOOT mouse reset
0083    20 64 6F 6E 65 20 61 78 3D 25 30 34 78 20 62 78  done ax=%04x bx
0093    3D 25 30 34 78 20 68 61 73 3D 25 64 00          =%04x has=%d.
00A0                          L$87:
00A0    42 4F 4F 54 20 6D 6F 75 73 65 20 61 62 73 65 6E BOOT mouse absen
00B0    74 00                                           t.
00B2                          L$88:
00B2    42 4F 4F 54 20 6D 6F 75 73 65 20 63 75 72 73 6F BOOT mouse curso
00C2    72 20 6D 6F 64 65 20 64 72 69 76 65 72 3D 25 64 r mode driver=%d
00D2    00                                              .
00D3                          L$89:
00D3    42 4F 4F 54 20 6D 6F 75 73 65 20 72 61 6E 67 65 BOOT mouse range
00E3    20 62 65 67 69 6E 20 6D 61 78 3D 25 64 2C 25 64  begin max=%d,%d
00F3    00                                              .
00F4                          L$90:
00F4    42 4F 4F 54 20 6D 6F 75 73 65 20 72 61 6E 67 65 BOOT mouse range
0104    20 64 6F 6E 65 00                                done.
010A                          L$91:
010A    42 4F 4F 54 20 6D 6F 75 73 65 20 70 6F 73 69 74 BOOT mouse posit
011A    69 6F 6E 20 62 65 67 69 6E 00                   ion begin.
0124                          L$92:
0124    42 4F 4F 54 20 6D 6F 75 73 65 20 70 6F 73 69 74 BOOT mouse posit
0134    69 6F 6E 20 64 6F 6E 65 00                      ion done.
013D                          L$93:
013D    42 4F 4F 54 20 6D 6F 75 73 65 20 71 75 65 75 65 BOOT mouse queue
014D    73 20 63 6C 65 61 72 20 62 65 67 69 6E 00       s clear begin.
015B                          L$94:
015B    42 4F 4F 54 20 6D 6F 75 73 65 20 71 75 65 75 65 BOOT mouse queue
016B    73 20 63 6C 65 61 72 20 64 6F 6E 65 00          s clear done.
0178                          L$95:
0178    42 4F 4F 54 20 6D 6F 75 73 65 20 69 6E 69 74 20 BOOT mouse init 
0188    64 6F 6E 65 20 76 69 73 69 62 6C 65 3D 25 64 00 done visible=%d.
0198                          L$96:
0198    42 4F 4F 54 20 6D 6F 75 73 65 20 73 68 75 74 64 BOOT mouse shutd
01A8    6F 77 6E 20 62 65 67 69 6E 20 68 61 73 3D 25 64 own begin has=%d
01B8    20 76 69 73 69 62 6C 65 3D 25 64 00              visible=%d.
01C4                          L$97:
01C4    42 4F 4F 54 20 6D 6F 75 73 65 20 72 65 73 74 6F BOOT mouse resto
01D4    72 65 20 72 61 6E 67 65 20 62 65 67 69 6E 00    re range begin.
01E3                          L$98:
01E3    42 4F 4F 54 20 6D 6F 75 73 65 20 72 65 73 74 6F BOOT mouse resto
01F3    72 65 20 72 61 6E 67 65 20 64 6F 6E 65 00       re range done.
0201                          L$99:
0201    42 4F 4F 54 20 6D 6F 75 73 65 20 73 68 75 74 64 BOOT mouse shutd
0211    6F 77 6E 20 64 6F 6E 65 00                      own done.
021A                          L$100:
021A    4D 4F 55 53 45 20 73 74 61 74 75 73 20 72 61 77 MOUSE status raw
022A    3D 25 64 2C 25 64 20 63 6F 6F 6B 65 64 3D 25 64 =%d,%d cooked=%d
023A    2C 25 64 20 62 75 74 74 6F 6E 73 3D 25 64 20 63 ,%d buttons=%d c
024A    6C 61 6D 70 3D 25 64 00                         lamp=%d.

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'DOSInput_DATA1' 00000038 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004                          L$101:
0004    00 00 00 00                                     DD	void far DOSInputDriver::Init()
0008    00 00 00 00                                     DD	void far DOSInputDriver::Shutdown()
000C    00 00 00 00                                     DD	L$81
0010    00 00 00 00                                     DD	void far DOSInputDriver::HideMouse()
0014    00 00 00 00                                     DD	void far DOSInputDriver::ShowMouse()
0018    00 00 00 00                                     DD	void far DOSInputDriver::SetMouseCursor( MouseCursor::Type )
001C    00 00 00 00                                     DD	void far DOSInputDriver::GetMouseStatus( int far &, int far &, int far & )
0020    00 00 00 00                                     DD	void far DOSInputDriver::SetMousePosition( int, int )
0024    00 00 00 00                                     DD	bool far DOSInputDriver::GetMouseButtonPress( int far &, int far & )
0028    00 00 00 00                                     DD	bool far DOSInputDriver::GetMouseButtonRelease( int far &, int far & )
002C    00 00 00 00                                     DD	void far DOSInputDriver::RefreshMouse()
0030    00 00 00 00                                     DD	short unsigned far DOSInputDriver::GetKeyPress()
0034    00 00 00 00                                     DD	bool far DOSInputDriver::HasInputPending()

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
bool far DOSInputDriver::GetMouseButtonPress( int far &, int far & )
			DOSInput_TEXT		0000048B
bool far DOSInputDriver::GetMouseButtonRelease( int far &, int far & )
			DOSInput_TEXT		00000589
bool far DOSInputDriver::HasInputPending()
			DOSInput_TEXT		00000A4E
far DOSInputDriver::DOSInputDriver()
			DOSInput_TEXT		00000000
short unsigned far DOSInputDriver::GetKeyPress()
			DOSInput_TEXT		000009A7
void far DOSInputDriver::ClampMousePosition( int far &, int far & )
			DOSInput_TEXT		00000946
void far DOSInputDriver::ClearMouseButtonQueues()
			DOSInput_TEXT		000008E1
void far DOSInputDriver::DisableMouse()
			DOSInput_TEXT		0000004B
void far DOSInputDriver::DisableMouseReset()
			DOSInput_TEXT		00000056
void far DOSInputDriver::GetMouseStatus( int far &, int far &, int far & )
			DOSInput_TEXT		0000075A
void far DOSInputDriver::HideMouse()
			DOSInput_TEXT		00000659
void far DOSInputDriver::Init()
			DOSInput_TEXT		000000DA
void far DOSInputDriver::RefreshMouse()
			DOSInput_TEXT		00000A99
void far DOSInputDriver::SetMouseCursor( MouseCursor::Type )
			DOSInput_TEXT		00000700
void far DOSInputDriver::SetMousePosition( int, int )
			DOSInput_TEXT		0000042C
void far DOSInputDriver::ShowMouse()
			DOSInput_TEXT		000003E0
void far DOSInputDriver::Shutdown()
			DOSInput_TEXT		00000358
