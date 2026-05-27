Module: F:\DOS\MICROWEB\dev\src\DOS\DOSInput.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: DOSInput_TEXT BYTE USE16 000009B2 bytes
0000                          far DOSInputDriver::DOSInputDriver():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C7 07 04 00               MOV         word ptr [BX],offset L$77 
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
00FD    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0100    C6 44 06 00               MOV         byte ptr 0x6[SI],0x00 
0104    C6 44 0A 00               MOV         byte ptr 0xa[SI],0x00 
0108    C6 44 04 01               MOV         byte ptr 0x4[SI],0x01 
010C    C7 44 08 01 00            MOV         word ptr 0x8[SI],0x0001 
0111    C6 44 05 00               MOV         byte ptr 0x5[SI],0x00 
0115    C7 44 28 FF FF            MOV         word ptr 0x28[SI],0xffff 
011A    C7 44 2A FF FF            MOV         word ptr 0x2a[SI],0xffff 
011F    C7 44 24 FF FF            MOV         word ptr 0x24[SI],0xffff 
0124    C7 44 26 FF FF            MOV         word ptr 0x26[SI],0xffff 
0129    C7 44 0E 00 00            MOV         word ptr 0xe[SI],0x0000 
012E    C6 44 10 00               MOV         byte ptr 0x10[SI],0x00 
0132    C7 44 12 FF FF            MOV         word ptr 0x12[SI],0xffff 
0137    C7 44 14 FF FF            MOV         word ptr 0x14[SI],0xffff 
013C    C7 44 16 FF FF            MOV         word ptr 0x16[SI],0xffff 
0141    C7 44 18 FF FF            MOV         word ptr 0x18[SI],0xffff 
0146    C7 44 1A FF FF            MOV         word ptr 0x1a[SI],0xffff 
014B    C7 44 1C FF FF            MOV         word ptr 0x1c[SI],0xffff 
0150    C7 44 1E 00 00            MOV         word ptr 0x1e[SI],0x0000 
0155    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
015A    8B 07                     MOV         AX,word ptr [BX] 
015C    99                        CWD         
015D    2B C2                     SUB         AX,DX 
015F    D1 F8                     SAR         AX,0x01 
0161    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0164    89 44 20                  MOV         word ptr 0x20[SI],AX 
0167    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
016C    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
016F    99                        CWD         
0170    2B C2                     SUB         AX,DX 
0172    D1 F8                     SAR         AX,0x01 
0174    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0177    89 44 22                  MOV         word ptr 0x22[SI],AX 
017A    80 7C 0B 00               CMP         byte ptr 0xb[SI],0x00 
017E    75 52                     JNE         L$12 
0180    8A 44 0C                  MOV         AL,byte ptr 0xc[SI] 
0183    84 C0                     TEST        AL,AL 
0185    74 06                     JE          L$8 
0187    C6 44 06 01               MOV         byte ptr 0x6[SI],0x01 
018B    EB 2D                     JMP         L$11 
018D                          L$8:
018D    30 E4                     XOR         AH,AH 
018F    89 46 EE                  MOV         word ptr -0x12[BP],AX 
0192    8D 56 E0                  LEA         DX,-0x20[BP] 
0195    16                        PUSH        SS 
0196    52                        PUSH        DX 
0197    8C D1                     MOV         CX,SS 
0199    8D 5E EE                  LEA         BX,-0x12[BP] 
019C    B8 33 00                  MOV         AX,0x0033 
019F    9A 00 00 00 00            CALL        int86_ 
01A4    83 7E E0 FF               CMP         word ptr -0x20[BP],0xffff 
01A8    75 04                     JNE         L$9 
01AA    B0 01                     MOV         AL,0x01 
01AC    EB 02                     JMP         L$10 
01AE                          L$9:
01AE    30 C0                     XOR         AL,AL 
01B0                          L$10:
01B0    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
01B3    88 44 06                  MOV         byte ptr 0x6[SI],AL 
01B6    84 C0                     TEST        AL,AL 
01B8    74 18                     JE          L$12 
01BA                          L$11:
01BA    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
01BF    C5 7F 10                  LDS         DI,dword ptr 0x10[BX] 
01C2    80 7D 11 00               CMP         byte ptr 0x11[DI],0x00 
01C6    74 0C                     JE          L$13 
01C8    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
01CC    75 06                     JNE         L$13 
01CE    B0 01                     MOV         AL,0x01 
01D0    EB 04                     JMP         L$14 
01D2                          L$12:
01D2    EB 6C                     JMP         L$16 
01D4                          L$13:
01D4    30 C0                     XOR         AL,AL 
01D6                          L$14:
01D6    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
01D9    88 44 0A                  MOV         byte ptr 0xa[SI],AL 
01DC    C5 3C                     LDS         DI,dword ptr [SI] 
01DE    31 DB                     XOR         BX,BX 
01E0    89 F0                     MOV         AX,SI 
01E2    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
01E5    FF 5D 14                  CALL        dword ptr 0x14[DI] 
01E8    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
01ED    8B 07                     MOV         AX,word ptr [BX] 
01EF    3D 40 01                  CMP         AX,0x0140 
01F2    75 03                     JNE         L$15 
01F4    B8 80 02                  MOV         AX,0x0280 
01F7                          L$15:
01F7    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
01FC    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
01FF    4A                        DEC         DX 
0200    48                        DEC         AX 
0201    E8 00 00                  CALL        void far SetMouseDriverRange( int, int ) 
0204    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0207    C4 3C                     LES         DI,dword ptr [SI] 
0209    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
020E    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0211    99                        CWD         
0212    2B C2                     SUB         AX,DX 
0214    D1 F8                     SAR         AX,0x01 
0216    89 C1                     MOV         CX,AX 
0218    8B 07                     MOV         AX,word ptr [BX] 
021A    99                        CWD         
021B    2B C2                     SUB         AX,DX 
021D    D1 F8                     SAR         AX,0x01 
021F    89 C3                     MOV         BX,AX 
0221    89 F0                     MOV         AX,SI 
0223    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0226    26 FF 5D 1C               CALL        dword ptr ES:0x1c[DI] 
022A    89 F0                     MOV         AX,SI 
022C    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
022F    0E                        PUSH        CS 
0230    E8 00 00                  CALL        void far DOSInputDriver::ClearMouseButtonQueues() 
0233    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0236    C5 1C                     LDS         BX,dword ptr [SI] 
0238    89 F0                     MOV         AX,SI 
023A    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
023D    FF 5F 10                  CALL        dword ptr 0x10[BX] 
0240                          L$16:
0240    89 EC                     MOV         SP,BP 
0242    5D                        POP         BP 
0243    5F                        POP         DI 
0244    5E                        POP         SI 
0245    59                        POP         CX 
0246    5B                        POP         BX 
0247    CB                        RETF        

Routine Size: 366 bytes,    Routine Base: DOSInput_TEXT + 00DA

0248                          void far DOSInputDriver::Shutdown():
0248    53                        PUSH        BX 
0249    51                        PUSH        CX 
024A    56                        PUSH        SI 
024B    57                        PUSH        DI 
024C    55                        PUSH        BP 
024D    89 E5                     MOV         BP,SP 
024F    50                        PUSH        AX 
0250    89 C6                     MOV         SI,AX 
0252    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0255    8E DA                     MOV         DS,DX 
0257    C5 1C                     LDS         BX,dword ptr [SI] 
0259    FF 5F 0C                  CALL        dword ptr 0xc[BX] 
025C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
025F    80 7C 06 00               CMP         byte ptr 0x6[SI],0x00 
0263    74 DB                     JE          L$16 
0265    BA C7 00                  MOV         DX,0x00c7 
0268    B8 7F 02                  MOV         AX,0x027f 
026B    E8 00 00                  CALL        void far SetMouseDriverRange( int, int ) 
026E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0271    C5 3C                     LDS         DI,dword ptr [SI] 
0273    31 C9                     XOR         CX,CX 
0275    31 DB                     XOR         BX,BX 
0277    89 F0                     MOV         AX,SI 
0279    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
027C    FF 5D 1C                  CALL        dword ptr 0x1c[DI] 
027F    89 F0                     MOV         AX,SI 
0281    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0284    0E                        PUSH        CS 
0285    E8 00 00                  CALL        void far DOSInputDriver::ClearMouseButtonQueues() 
0288    EB B6                     JMP         L$16 

Routine Size: 66 bytes,    Routine Base: DOSInput_TEXT + 0248

028A                          void far DOSInputDriver::ShowMouse():
028A    53                        PUSH        BX 
028B    51                        PUSH        CX 
028C    56                        PUSH        SI 
028D    57                        PUSH        DI 
028E    55                        PUSH        BP 
028F    89 E5                     MOV         BP,SP 
0291    83 EC 1C                  SUB         SP,0x001c 
0294    89 C6                     MOV         SI,AX 
0296    89 D7                     MOV         DI,DX 
0298    8E DA                     MOV         DS,DX 
029A    80 7C 06 00               CMP         byte ptr 0x6[SI],0x00 
029E    74 A0                     JE          L$16 
02A0    FF 4C 08                  DEC         word ptr 0x8[SI] 
02A3    83 7C 08 00               CMP         word ptr 0x8[SI],0x0000 
02A7    7F 97                     JG          L$16 
02A9    80 7C 0A 00               CMP         byte ptr 0xa[SI],0x00 
02AD    74 17                     JE          L$17 
02AF    C7 46 E4 01 00            MOV         word ptr -0x1c[BP],0x0001 
02B4    8D 56 F2                  LEA         DX,-0xe[BP] 
02B7    16                        PUSH        SS 
02B8    52                        PUSH        DX 
02B9    8C D1                     MOV         CX,SS 
02BB    8D 5E E4                  LEA         BX,-0x1c[BP] 
02BE    B8 33 00                  MOV         AX,0x0033 
02C1    9A 00 00 00 00            CALL        int86_ 
02C6                          L$17:
02C6    8E DF                     MOV         DS,DI 
02C8    C7 44 28 FF FF            MOV         word ptr 0x28[SI],0xffff 
02CD    C6 44 05 01               MOV         byte ptr 0x5[SI],0x01 
02D1    E9 6C FF                  JMP         L$16 

Routine Size: 74 bytes,    Routine Base: DOSInput_TEXT + 028A

02D4                          void far DOSInputDriver::SetMousePosition( int, int ):
02D4    56                        PUSH        SI 
02D5    55                        PUSH        BP 
02D6    89 E5                     MOV         BP,SP 
02D8    83 EC 20                  SUB         SP,0x0020 
02DB    89 C6                     MOV         SI,AX 
02DD    8E DA                     MOV         DS,DX 
02DF    89 5E FE                  MOV         word ptr -0x2[BP],BX 
02E2    89 4E FC                  MOV         word ptr -0x4[BP],CX 
02E5    80 7C 06 00               CMP         byte ptr 0x6[SI],0x00 
02E9    74 43                     JE          L$20 
02EB    8D 5E FC                  LEA         BX,-0x4[BP] 
02EE    16                        PUSH        SS 
02EF    53                        PUSH        BX 
02F0    8C D1                     MOV         CX,SS 
02F2    8D 5E FE                  LEA         BX,-0x2[BP] 
02F5    0E                        PUSH        CS 
02F6    E8 00 00                  CALL        void far DOSInputDriver::ClampMousePosition( int far &, int far & ) 
02F9    C7 46 E0 04 00            MOV         word ptr -0x20[BP],0x0004 
02FE    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0303    81 3F 40 01               CMP         word ptr [BX],0x0140 
0307    75 07                     JNE         L$18 
0309    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
030C    D1 E0                     SHL         AX,0x01 
030E    EB 03                     JMP         L$19 
0310                          L$18:
0310    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0313                          L$19:
0313    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
0316    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0319    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
031C    8D 5E EE                  LEA         BX,-0x12[BP] 
031F    16                        PUSH        SS 
0320    53                        PUSH        BX 
0321    8C D1                     MOV         CX,SS 
0323    8D 5E E0                  LEA         BX,-0x20[BP] 
0326    B8 33 00                  MOV         AX,0x0033 
0329    9A 00 00 00 00            CALL        int86_ 
032E                          L$20:
032E    89 EC                     MOV         SP,BP 
0330    5D                        POP         BP 
0331    5E                        POP         SI 
0332    CB                        RETF        

Routine Size: 95 bytes,    Routine Base: DOSInput_TEXT + 02D4

0333                          bool far DOSInputDriver::GetMouseButtonPress( int far &, int far & ):
0333    56                        PUSH        SI 
0334    57                        PUSH        DI 
0335    55                        PUSH        BP 
0336    89 E5                     MOV         BP,SP 
0338    83 EC 24                  SUB         SP,0x0024 
033B    89 C6                     MOV         SI,AX 
033D    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0340    89 DF                     MOV         DI,BX 
0342    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0345    8E DA                     MOV         DS,DX 
0347    8A 44 06                  MOV         AL,byte ptr 0x6[SI] 
034A    84 C0                     TEST        AL,AL 
034C    74 24                     JE          L$22 
034E    8B 44 24                  MOV         AX,word ptr 0x24[SI] 
0351    3D FF FF                  CMP         AX,0xffff 
0354    74 24                     JE          L$24 
0356    8E D9                     MOV         DS,CX 
0358    89 05                     MOV         word ptr [DI],AX 
035A    8E DA                     MOV         DS,DX 
035C    8B 44 26                  MOV         AX,word ptr 0x26[SI] 
035F    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0362    89 07                     MOV         word ptr [BX],AX 
0364    8E DA                     MOV         DS,DX 
0366    C7 44 24 FF FF            MOV         word ptr 0x24[SI],0xffff 
036B    C7 44 26 FF FF            MOV         word ptr 0x26[SI],0xffff 
0370                          L$21:
0370    B0 01                     MOV         AL,0x01 
0372                          L$22:
0372    89 EC                     MOV         SP,BP 
0374                          L$23:
0374    5D                        POP         BP 
0375    5F                        POP         DI 
0376    5E                        POP         SI 
0377    CA 04 00                  RETF        0x0004 
037A                          L$24:
037A    9A 00 00 00 00            CALL        clock_ 
037F    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0382    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0385    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0388    3B 54 18                  CMP         DX,word ptr 0x18[SI] 
038B    75 08                     JNE         L$25 
038D    3B 44 16                  CMP         AX,word ptr 0x16[SI] 
0390    75 03                     JNE         L$25 
0392    E9 97 00                  JMP         L$28 
0395                          L$25:
0395    89 44 16                  MOV         word ptr 0x16[SI],AX 
0398    89 54 18                  MOV         word ptr 0x18[SI],DX 
039B    B8 05 00                  MOV         AX,0x0005 
039E    89 46 DC                  MOV         word ptr -0x24[BP],AX 
03A1    30 C0                     XOR         AL,AL 
03A3    89 46 DE                  MOV         word ptr -0x22[BP],AX 
03A6    8D 56 EA                  LEA         DX,-0x16[BP] 
03A9    16                        PUSH        SS 
03AA    52                        PUSH        DX 
03AB    8C D1                     MOV         CX,SS 
03AD    8D 5E DC                  LEA         BX,-0x24[BP] 
03B0    B8 33 00                  MOV         AX,0x0033 
03B3    9A 00 00 00 00            CALL        int86_ 
03B8    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
03BB    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
03BE    89 05                     MOV         word ptr [DI],AX 
03C0    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
03C3    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
03C6    89 07                     MOV         word ptr [BX],AX 
03C8    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
03CD    81 3F 40 01               CMP         word ptr [BX],0x0140 
03D1    75 0C                     JNE         L$26 
03D3    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
03D6    8B 05                     MOV         AX,word ptr [DI] 
03D8    99                        CWD         
03D9    2B C2                     SUB         AX,DX 
03DB    D1 F8                     SAR         AX,0x01 
03DD    89 05                     MOV         word ptr [DI],AX 
03DF                          L$26:
03DF    FF 76 0C                  PUSH        word ptr 0xc[BP] 
03E2    FF 76 0A                  PUSH        word ptr 0xa[BP] 
03E5    89 FB                     MOV         BX,DI 
03E7    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
03EA    89 F0                     MOV         AX,SI 
03EC    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
03EF    0E                        PUSH        CS 
03F0    E8 00 00                  CALL        void far DOSInputDriver::ClampMousePosition( int far &, int far & ) 
03F3    83 7E EC 00               CMP         word ptr -0x14[BP],0x0000 
03F7    76 2E                     JBE         L$27 
03F9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
03FC    C6 44 10 01               MOV         byte ptr 0x10[SI],0x01 
0400    C7 44 1E 01 00            MOV         word ptr 0x1e[SI],0x0001 
0405    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0408    8B 05                     MOV         AX,word ptr [DI] 
040A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
040D    89 44 20                  MOV         word ptr 0x20[SI],AX 
0410    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0413    8B 07                     MOV         AX,word ptr [BX] 
0415    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0418    89 44 22                  MOV         word ptr 0x22[SI],AX 
041B    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
041E    89 44 12                  MOV         word ptr 0x12[SI],AX 
0421    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0424    89 44 14                  MOV         word ptr 0x14[SI],AX 
0427                          L$27:
0427    76 03                     JBE         L$28 
0429    E9 44 FF                  JMP         L$21 
042C                          L$28:
042C    30 C0                     XOR         AL,AL 
042E    E9 41 FF                  JMP         L$22 

Routine Size: 254 bytes,    Routine Base: DOSInput_TEXT + 0333

0431                          bool far DOSInputDriver::GetMouseButtonRelease( int far &, int far & ):
0431    56                        PUSH        SI 
0432    57                        PUSH        DI 
0433    55                        PUSH        BP 
0434    89 E5                     MOV         BP,SP 
0436    83 EC 24                  SUB         SP,0x0024 
0439    89 C6                     MOV         SI,AX 
043B    89 56 FE                  MOV         word ptr -0x2[BP],DX 
043E    89 DF                     MOV         DI,BX 
0440    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0443    8E DA                     MOV         DS,DX 
0445    8A 44 06                  MOV         AL,byte ptr 0x6[SI] 
0448    84 C0                     TEST        AL,AL 
044A    75 03                     JNE         L$29 
044C    E9 23 FF                  JMP         L$22 
044F                          L$29:
044F    9A 00 00 00 00            CALL        clock_ 
0454    89 46 F8                  MOV         word ptr -0x8[BP],AX 
0457    89 56 FA                  MOV         word ptr -0x6[BP],DX 
045A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
045D    3B 54 1C                  CMP         DX,word ptr 0x1c[SI] 
0460    75 05                     JNE         L$30 
0462    3B 44 1A                  CMP         AX,word ptr 0x1a[SI] 
0465    74 C5                     JE          L$28 
0467                          L$30:
0467    89 44 1A                  MOV         word ptr 0x1a[SI],AX 
046A    89 54 1C                  MOV         word ptr 0x1c[SI],DX 
046D    B8 06 00                  MOV         AX,0x0006 
0470    89 46 EA                  MOV         word ptr -0x16[BP],AX 
0473    30 C0                     XOR         AL,AL 
0475    89 46 EC                  MOV         word ptr -0x14[BP],AX 
0478    8D 56 DC                  LEA         DX,-0x24[BP] 
047B    16                        PUSH        SS 
047C    52                        PUSH        DX 
047D    8C D1                     MOV         CX,SS 
047F    8D 5E EA                  LEA         BX,-0x16[BP] 
0482    B8 33 00                  MOV         AX,0x0033 
0485    9A 00 00 00 00            CALL        int86_ 
048A    8B 46 E0                  MOV         AX,word ptr -0x20[BP] 
048D    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
0490    89 05                     MOV         word ptr [DI],AX 
0492    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
0495    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
0498    89 07                     MOV         word ptr [BX],AX 
049A    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
049F    81 3F 40 01               CMP         word ptr [BX],0x0140 
04A3    75 0C                     JNE         L$31 
04A5    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
04A8    8B 05                     MOV         AX,word ptr [DI] 
04AA    99                        CWD         
04AB    2B C2                     SUB         AX,DX 
04AD    D1 F8                     SAR         AX,0x01 
04AF    89 05                     MOV         word ptr [DI],AX 
04B1                          L$31:
04B1    FF 76 0C                  PUSH        word ptr 0xc[BP] 
04B4    FF 76 0A                  PUSH        word ptr 0xa[BP] 
04B7    89 FB                     MOV         BX,DI 
04B9    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
04BC    89 F0                     MOV         AX,SI 
04BE    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
04C1    0E                        PUSH        CS 
04C2    E8 00 00                  CALL        void far DOSInputDriver::ClampMousePosition( int far &, int far & ) 
04C5    83 7E DE 00               CMP         word ptr -0x22[BP],0x0000 
04C9    76 2E                     JBE         L$32 
04CB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04CE    C6 44 10 01               MOV         byte ptr 0x10[SI],0x01 
04D2    C7 44 1E 00 00            MOV         word ptr 0x1e[SI],0x0000 
04D7    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
04DA    8B 05                     MOV         AX,word ptr [DI] 
04DC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04DF    89 44 20                  MOV         word ptr 0x20[SI],AX 
04E2    C5 5E 0A                  LDS         BX,dword ptr 0xa[BP] 
04E5    8B 07                     MOV         AX,word ptr [BX] 
04E7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04EA    89 44 22                  MOV         word ptr 0x22[SI],AX 
04ED    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
04F0    89 44 12                  MOV         word ptr 0x12[SI],AX 
04F3    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
04F6    89 44 14                  MOV         word ptr 0x14[SI],AX 
04F9                          L$32:
04F9    77 03                     JA          L$33 
04FB    E9 2E FF                  JMP         L$28 
04FE                          L$33:
04FE    E9 6F FE                  JMP         L$21 

Routine Size: 208 bytes,    Routine Base: DOSInput_TEXT + 0431

0501                          void far DOSInputDriver::HideMouse():
0501    53                        PUSH        BX 
0502    51                        PUSH        CX 
0503    56                        PUSH        SI 
0504    57                        PUSH        DI 
0505    55                        PUSH        BP 
0506    89 E5                     MOV         BP,SP 
0508    83 EC 1E                  SUB         SP,0x001e 
050B    89 C6                     MOV         SI,AX 
050D    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0510    8E DA                     MOV         DS,DX 
0512    80 7C 06 00               CMP         byte ptr 0x6[SI],0x00 
0516    75 03                     JNE         L$35 
0518                          L$34:
0518    E9 25 FD                  JMP         L$16 
051B                          L$35:
051B    FF 44 08                  INC         word ptr 0x8[SI] 
051E    83 7C 08 01               CMP         word ptr 0x8[SI],0x0001 
0522    7F F4                     JG          L$34 
0524    80 7C 0A 00               CMP         byte ptr 0xa[SI],0x00 
0528    74 19                     JE          L$36 
052A    C7 46 F0 02 00            MOV         word ptr -0x10[BP],0x0002 
052F    8D 56 E2                  LEA         DX,-0x1e[BP] 
0532    16                        PUSH        SS 
0533    52                        PUSH        DX 
0534    8C D1                     MOV         CX,SS 
0536    8D 5E F0                  LEA         BX,-0x10[BP] 
0539    B8 33 00                  MOV         AX,0x0033 
053C    9A 00 00 00 00            CALL        int86_ 
0541    EB 13                     JMP         L$37 
0543                          L$36:
0543    36 C5 3E 00 00            LDS         DI,dword ptr SS:VideoDriver far * far Platform::video 
0548    C5 5D 04                  LDS         BX,dword ptr 0x4[DI] 
054B    C4 7F 0A                  LES         DI,dword ptr 0xa[BX] 
054E    89 D8                     MOV         AX,BX 
0550    8C DA                     MOV         DX,DS 
0552    26 FF 5D 28               CALL        dword ptr ES:0x28[DI] 
0556                          L$37:
0556    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0559    C6 44 05 00               MOV         byte ptr 0x5[SI],0x00 
055D    C7 44 28 FF FF            MOV         word ptr 0x28[SI],0xffff 
0562    EB B4                     JMP         L$34 
0564                          void far SetMouseCursorDriverShape( short unsigned far *, short unsigned, short unsigned ):
0564    56                        PUSH        SI 
0565    57                        PUSH        DI 
0566    55                        PUSH        BP 
0567    89 E5                     MOV         BP,SP 
0569    83 EC 24                  SUB         SP,0x0024 
056C    89 C7                     MOV         DI,AX 
056E    89 D6                     MOV         SI,DX 
0570    8C D2                     MOV         DX,SS 
0572    8D 46 F8                  LEA         AX,-0x8[BP] 
0575    9A 00 00 00 00            CALL        segread_ 
057A    C7 46 DC 09 00            MOV         word ptr -0x24[BP],0x0009 
057F    89 5E DE                  MOV         word ptr -0x22[BP],BX 
0582    89 4E E0                  MOV         word ptr -0x20[BP],CX 
0585    89 7E E2                  MOV         word ptr -0x1e[BP],DI 
0588    89 76 F8                  MOV         word ptr -0x8[BP],SI 
058B    8D 56 F8                  LEA         DX,-0x8[BP] 
058E    16                        PUSH        SS 
058F    52                        PUSH        DX 
0590    8D 56 EA                  LEA         DX,-0x16[BP] 
0593    16                        PUSH        SS 
0594    52                        PUSH        DX 
0595    8C D1                     MOV         CX,SS 
0597    8D 5E DC                  LEA         BX,-0x24[BP] 
059A    B8 33 00                  MOV         AX,0x0033 
059D    9A 00 00 00 00            CALL        int86x_ 
05A2    89 EC                     MOV         SP,BP 
05A4    5D                        POP         BP 
05A5    5F                        POP         DI 
05A6    5E                        POP         SI 
05A7    C3                        RET         

Routine Size: 167 bytes,    Routine Base: DOSInput_TEXT + 0501

05A8                          void far DOSInputDriver::SetMouseCursor( MouseCursor::Type ):
05A8    51                        PUSH        CX 
05A9    56                        PUSH        SI 
05AA    57                        PUSH        DI 
05AB    55                        PUSH        BP 
05AC    89 E5                     MOV         BP,SP 
05AE    50                        PUSH        AX 
05AF    50                        PUSH        AX 
05B0    89 C6                     MOV         SI,AX 
05B2    89 56 FC                  MOV         word ptr -0x4[BP],DX 
05B5    88 5E FE                  MOV         byte ptr -0x2[BP],BL 
05B8    8E DA                     MOV         DS,DX 
05BA    80 7C 06 00               CMP         byte ptr 0x6[SI],0x00 
05BE    74 3B                     JE          L$40 
05C0    3A 5C 04                  CMP         BL,byte ptr 0x4[SI] 
05C3    74 36                     JE          L$40 
05C5    88 D8                     MOV         AL,BL 
05C7    98                        CBW         
05C8    89 C3                     MOV         BX,AX 
05CA    B8 00 00                  MOV         AX,offset DataPack far Assets 
05CD    8C D2                     MOV         DX,SS 
05CF    9A 00 00 00 00            CALL        MouseCursorData far * far DataPack::GetMouseCursorData( MouseCursor::Type ) 
05D4    89 C7                     MOV         DI,AX 
05D6    85 D2                     TEST        DX,DX 
05D8    75 04                     JNE         L$38 
05DA    85 C0                     TEST        AX,AX 
05DC    74 14                     JE          L$39 
05DE                          L$38:
05DE    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
05E1    80 7C 0A 00               CMP         byte ptr 0xa[SI],0x00 
05E5    74 0B                     JE          L$39 
05E7    8E DA                     MOV         DS,DX 
05E9    8B 4D 42                  MOV         CX,word ptr 0x42[DI] 
05EC    8B 5D 40                  MOV         BX,word ptr 0x40[DI] 
05EF    E8 00 00                  CALL        void far SetMouseCursorDriverShape( short unsigned far *, short unsigned, short unsigned ) 
05F2                          L$39:
05F2    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
05F5    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
05F8    88 44 04                  MOV         byte ptr 0x4[SI],AL 
05FB                          L$40:
05FB    89 EC                     MOV         SP,BP 
05FD    5D                        POP         BP 
05FE    5F                        POP         DI 
05FF    5E                        POP         SI 
0600    59                        POP         CX 
0601    CB                        RETF        

Routine Size: 90 bytes,    Routine Base: DOSInput_TEXT + 05A8

0602                          void far DOSInputDriver::GetMouseStatus( int far &, int far &, int far & ):
0602    56                        PUSH        SI 
0603    57                        PUSH        DI 
0604    55                        PUSH        BP 
0605    89 E5                     MOV         BP,SP 
0607    83 EC 2A                  SUB         SP,0x002a 
060A    89 C6                     MOV         SI,AX 
060C    89 56 FE                  MOV         word ptr -0x2[BP],DX 
060F    89 5E FA                  MOV         word ptr -0x6[BP],BX 
0612    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0615    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0618    8E DA                     MOV         DS,DX 
061A    80 7C 06 00               CMP         byte ptr 0x6[SI],0x00 
061E    75 18                     JNE         L$42 
0620    C5 5E 0E                  LDS         BX,dword ptr 0xe[BP] 
0623    C7 07 00 00               MOV         word ptr [BX],0x0000 
0627    8B 07                     MOV         AX,word ptr [BX] 
0629    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
062C    89 05                     MOV         word ptr [DI],AX 
062E    8E D9                     MOV         DS,CX 
0630    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0633                          L$41:
0633    89 07                     MOV         word ptr [BX],AX 
0635    E9 1D 01                  JMP         L$51 
0638                          L$42:
0638    9A 00 00 00 00            CALL        clock_ 
063D    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0640    89 56 F2                  MOV         word ptr -0xe[BP],DX 
0643    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0646    80 7C 10 00               CMP         byte ptr 0x10[SI],0x00 
064A    74 27                     JE          L$43 
064C    3B 54 14                  CMP         DX,word ptr 0x14[SI] 
064F    75 22                     JNE         L$43 
0651    3B 44 12                  CMP         AX,word ptr 0x12[SI] 
0654    75 1D                     JNE         L$43 
0656    8B 44 1E                  MOV         AX,word ptr 0x1e[SI] 
0659    8E D9                     MOV         DS,CX 
065B    89 07                     MOV         word ptr [BX],AX 
065D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0660    8B 44 20                  MOV         AX,word ptr 0x20[SI] 
0663    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0666    89 05                     MOV         word ptr [DI],AX 
0668    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
066B    8B 44 22                  MOV         AX,word ptr 0x22[SI] 
066E    C5 5E 0E                  LDS         BX,dword ptr 0xe[BP] 
0671    EB C0                     JMP         L$41 
0673                          L$43:
0673    C7 46 E4 03 00            MOV         word ptr -0x1c[BP],0x0003 
0678    8D 56 D6                  LEA         DX,-0x2a[BP] 
067B    16                        PUSH        SS 
067C    52                        PUSH        DX 
067D    8C D1                     MOV         CX,SS 
067F    8D 5E E4                  LEA         BX,-0x1c[BP] 
0682    B8 33 00                  MOV         AX,0x0033 
0685    9A 00 00 00 00            CALL        int86_ 
068A    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
068D    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0690    89 05                     MOV         word ptr [DI],AX 
0692    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
0695    C5 5E 0E                  LDS         BX,dword ptr 0xe[BP] 
0698    89 07                     MOV         word ptr [BX],AX 
069A    8B 46 D8                  MOV         AX,word ptr -0x28[BP] 
069D    C5 5E FA                  LDS         BX,dword ptr -0x6[BP] 
06A0    89 07                     MOV         word ptr [BX],AX 
06A2    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
06A5    8B 05                     MOV         AX,word ptr [DI] 
06A7    89 46 F8                  MOV         word ptr -0x8[BP],AX 
06AA    C5 5E 0E                  LDS         BX,dword ptr 0xe[BP] 
06AD    8B 07                     MOV         AX,word ptr [BX] 
06AF    89 46 F4                  MOV         word ptr -0xc[BP],AX 
06B2    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
06B7    81 3F 40 01               CMP         word ptr [BX],0x0140 
06BB    75 0D                     JNE         L$44 
06BD    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
06C0    99                        CWD         
06C1    2B C2                     SUB         AX,DX 
06C3    D1 F8                     SAR         AX,0x01 
06C5    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
06C8    89 05                     MOV         word ptr [DI],AX 
06CA                          L$44:
06CA    FF 76 10                  PUSH        word ptr 0x10[BP] 
06CD    FF 76 0E                  PUSH        word ptr 0xe[BP] 
06D0    89 FB                     MOV         BX,DI 
06D2    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
06D5    89 F0                     MOV         AX,SI 
06D7    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
06DA    0E                        PUSH        CS 
06DB    E8 00 00                  CALL        void far DOSInputDriver::ClampMousePosition( int far &, int far & ) 
06DE    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
06E1    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
06E6    81 3F 40 01               CMP         word ptr [BX],0x0140 
06EA    75 05                     JNE         L$45 
06EC    99                        CWD         
06ED    2B C2                     SUB         AX,DX 
06EF    D1 F8                     SAR         AX,0x01 
06F1                          L$45:
06F1    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
06F4    3B 05                     CMP         AX,word ptr [DI] 
06F6    75 0A                     JNE         L$46 
06F8    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
06FB    C5 5E 0E                  LDS         BX,dword ptr 0xe[BP] 
06FE    3B 07                     CMP         AX,word ptr [BX] 
0700    74 04                     JE          L$47 
0702                          L$46:
0702    B0 01                     MOV         AL,0x01 
0704    EB 02                     JMP         L$48 
0706                          L$47:
0706    30 C0                     XOR         AL,AL 
0708                          L$48:
0708    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
070B    83 7C 0E 08               CMP         word ptr 0xe[SI],0x0008 
070F    7C 0A                     JL          L$49 
0711    84 C0                     TEST        AL,AL 
0713    74 0C                     JE          L$50 
0715    83 7C 0E 40               CMP         word ptr 0xe[SI],0x0040 
0719    7D 06                     JGE         L$50 
071B                          L$49:
071B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
071E    FF 44 0E                  INC         word ptr 0xe[SI] 
0721                          L$50:
0721    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0724    C6 44 10 01               MOV         byte ptr 0x10[SI],0x01 
0728    C5 5E FA                  LDS         BX,dword ptr -0x6[BP] 
072B    8B 07                     MOV         AX,word ptr [BX] 
072D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0730    89 44 1E                  MOV         word ptr 0x1e[SI],AX 
0733    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
0736    8B 05                     MOV         AX,word ptr [DI] 
0738    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
073B    89 44 20                  MOV         word ptr 0x20[SI],AX 
073E    C5 5E 0E                  LDS         BX,dword ptr 0xe[BP] 
0741    8B 07                     MOV         AX,word ptr [BX] 
0743    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0746    89 44 22                  MOV         word ptr 0x22[SI],AX 
0749    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
074C    89 44 12                  MOV         word ptr 0x12[SI],AX 
074F    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
0752    89 44 14                  MOV         word ptr 0x14[SI],AX 
0755                          L$51:
0755    89 EC                     MOV         SP,BP 
0757    5D                        POP         BP 
0758    5F                        POP         DI 
0759    5E                        POP         SI 
075A    CA 08 00                  RETF        0x0008 

Routine Size: 347 bytes,    Routine Base: DOSInput_TEXT + 0602

075D                          void far DOSInputDriver::ClearMouseButtonQueues():
075D    53                        PUSH        BX 
075E    51                        PUSH        CX 
075F    56                        PUSH        SI 
0760    57                        PUSH        DI 
0761    55                        PUSH        BP 
0762    89 E5                     MOV         BP,SP 
0764    83 EC 1C                  SUB         SP,0x001c 
0767    89 C6                     MOV         SI,AX 
0769    89 D7                     MOV         DI,DX 
076B    8E DA                     MOV         DS,DX 
076D    80 7C 06 00               CMP         byte ptr 0x6[SI],0x00 
0771    75 03                     JNE         L$53 
0773                          L$52:
0773    E9 CA FA                  JMP         L$16 
0776                          L$53:
0776    B8 05 00                  MOV         AX,0x0005 
0779    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
077C    30 C0                     XOR         AL,AL 
077E    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
0781    8D 56 F2                  LEA         DX,-0xe[BP] 
0784    16                        PUSH        SS 
0785    52                        PUSH        DX 
0786    8C D1                     MOV         CX,SS 
0788    8D 5E E4                  LEA         BX,-0x1c[BP] 
078B    B8 33 00                  MOV         AX,0x0033 
078E    9A 00 00 00 00            CALL        int86_ 
0793    B8 06 00                  MOV         AX,0x0006 
0796    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
0799    30 C0                     XOR         AL,AL 
079B    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
079E    8D 56 F2                  LEA         DX,-0xe[BP] 
07A1    16                        PUSH        SS 
07A2    52                        PUSH        DX 
07A3    8C D1                     MOV         CX,SS 
07A5    8D 5E E4                  LEA         BX,-0x1c[BP] 
07A8    B8 33 00                  MOV         AX,0x0033 
07AB    9A 00 00 00 00            CALL        int86_ 
07B0    8E DF                     MOV         DS,DI 
07B2    C7 44 24 FF FF            MOV         word ptr 0x24[SI],0xffff 
07B7    C7 44 26 FF FF            MOV         word ptr 0x26[SI],0xffff 
07BC    C6 44 10 00               MOV         byte ptr 0x10[SI],0x00 
07C0    EB B1                     JMP         L$52 

Routine Size: 101 bytes,    Routine Base: DOSInput_TEXT + 075D

07C2                          void far DOSInputDriver::ClampMousePosition( int far &, int far & ):
07C2    56                        PUSH        SI 
07C3    57                        PUSH        DI 
07C4    55                        PUSH        BP 
07C5    89 E5                     MOV         BP,SP 
07C7    8E D9                     MOV         DS,CX 
07C9    8B 76 0A                  MOV         SI,word ptr 0xa[BP] 
07CC    8B 56 0C                  MOV         DX,word ptr 0xc[BP] 
07CF    36 8B 3E 00 00            MOV         DI,word ptr SS:VideoDriver far * far Platform::video 
07D4    36 A1 02 00               MOV         AX,word ptr SS:VideoDriver far * far Platform::video+0x2 
07D8    85 C0                     TEST        AX,AX 
07DA    75 07                     JNE         L$55 
07DC    85 FF                     TEST        DI,DI 
07DE    75 03                     JNE         L$55 
07E0                          L$54:
07E0    E9 91 FB                  JMP         L$23 
07E3                          L$55:
07E3    83 3F 00                  CMP         word ptr [BX],0x0000 
07E6    7D 06                     JGE         L$56 
07E8    C7 07 00 00               MOV         word ptr [BX],0x0000 
07EC    EB 0F                     JMP         L$57 
07EE                          L$56:
07EE    8E C0                     MOV         ES,AX 
07F0    8B 07                     MOV         AX,word ptr [BX] 
07F2    26 3B 05                  CMP         AX,word ptr ES:[DI] 
07F5    7C 06                     JL          L$57 
07F7    26 8B 05                  MOV         AX,word ptr ES:[DI] 
07FA    48                        DEC         AX 
07FB    89 07                     MOV         word ptr [BX],AX 
07FD                          L$57:
07FD    8E DA                     MOV         DS,DX 
07FF    83 3C 00                  CMP         word ptr [SI],0x0000 
0802    7D 06                     JGE         L$58 
0804    C7 04 00 00               MOV         word ptr [SI],0x0000 
0808    EB D6                     JMP         L$54 
080A                          L$58:
080A    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
080F    8E C2                     MOV         ES,DX 
0811    26 8B 04                  MOV         AX,word ptr ES:[SI] 
0814    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
0817    7C C7                     JL          L$54 
0819    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
081C    48                        DEC         AX 
081D    8E DA                     MOV         DS,DX 
081F    89 04                     MOV         word ptr [SI],AX 
0821    EB BD                     JMP         L$54 

Routine Size: 97 bytes,    Routine Base: DOSInput_TEXT + 07C2

0823                          short unsigned far DOSInputDriver::GetKeyPress():
0823    53                        PUSH        BX 
0824    51                        PUSH        CX 
0825    55                        PUSH        BP 
0826    89 E5                     MOV         BP,SP 
0828    83 EC 1C                  SUB         SP,0x001c 
082B    9A 00 00 00 00            CALL        kbhit_ 
0830    85 C0                     TEST        AX,AX 
0832    74 53                     JE          L$64 
0834    C6 46 F3 02               MOV         byte ptr -0xd[BP],0x02 
0838    8D 56 E4                  LEA         DX,-0x1c[BP] 
083B    16                        PUSH        SS 
083C    52                        PUSH        DX 
083D    8C D1                     MOV         CX,SS 
083F    8D 5E F2                  LEA         BX,-0xe[BP] 
0842    B8 16 00                  MOV         AX,0x0016 
0845    9A 00 00 00 00            CALL        int86_ 
084A    F6 46 E4 03               TEST        byte ptr -0x1c[BP],0x03 
084E    74 04                     JE          L$59 
0850    B0 01                     MOV         AL,0x01 
0852    EB 02                     JMP         L$60 
0854                          L$59:
0854    30 C0                     XOR         AL,AL 
0856                          L$60:
0856    88 C7                     MOV         BH,AL 
0858    F6 46 E4 04               TEST        byte ptr -0x1c[BP],0x04 
085C    74 04                     JE          L$61 
085E    B3 01                     MOV         BL,0x01 
0860    EB 02                     JMP         L$62 
0862                          L$61:
0862    30 DB                     XOR         BL,BL 
0864                          L$62:
0864    9A 00 00 00 00            CALL        getch_ 
0869    89 C2                     MOV         DX,AX 
086B    85 C0                     TEST        AX,AX 
086D    75 20                     JNE         L$66 
086F    9A 00 00 00 00            CALL        getch_ 
0874    89 C2                     MOV         DX,AX 
0876    84 DB                     TEST        BL,BL 
0878    74 0F                     JE          L$65 
087A    3D 20 00                  CMP         AX,0x0020 
087D    74 05                     JE          L$63 
087F    3D 03 00                  CMP         AX,0x0003 
0882    75 05                     JNE         L$65 
0884                          L$63:
0884    B8 00 39                  MOV         AX,0x3900 
0887                          L$64:
0887    EB 3B                     JMP         L$70 
0889                          L$65:
0889    88 D6                     MOV         DH,DL 
088B    30 D2                     XOR         DL,DL 
088D    EB 33                     JMP         L$69 
088F                          L$66:
088F    3D 20 00                  CMP         AX,0x0020 
0892    75 09                     JNE         L$67 
0894    84 DB                     TEST        BL,BL 
0896    74 05                     JE          L$67 
0898    BA 00 39                  MOV         DX,0x3900 
089B    EB 25                     JMP         L$69 
089D                          L$67:
089D    83 FA 20                  CMP         DX,0x0020 
08A0    75 09                     JNE         L$68 
08A2    84 FF                     TEST        BH,BH 
08A4    74 05                     JE          L$68 
08A6    BA 20 39                  MOV         DX,0x3920 
08A9    EB 17                     JMP         L$69 
08AB                          L$68:
08AB    81 FA 80 00               CMP         DX,0x0080 
08AF    72 11                     JB          L$69 
08B1    81 FA FF 00               CMP         DX,0x00ff 
08B5    77 0B                     JA          L$69 
08B7    30 F6                     XOR         DH,DH 
08B9    89 D0                     MOV         AX,DX 
08BB    E8 00 00                  CALL        char unsigned far RemapCP866ToCP1251( char unsigned ) 
08BE    30 E4                     XOR         AH,AH 
08C0    89 C2                     MOV         DX,AX 
08C2                          L$69:
08C2    89 D0                     MOV         AX,DX 
08C4                          L$70:
08C4    89 EC                     MOV         SP,BP 
08C6    5D                        POP         BP 
08C7    59                        POP         CX 
08C8    5B                        POP         BX 
08C9    CB                        RETF        

Routine Size: 167 bytes,    Routine Base: DOSInput_TEXT + 0823

08CA                          bool far DOSInputDriver::HasInputPending():
08CA    53                        PUSH        BX 
08CB    51                        PUSH        CX 
08CC    56                        PUSH        SI 
08CD    57                        PUSH        DI 
08CE    55                        PUSH        BP 
08CF    89 E5                     MOV         BP,SP 
08D1    83 EC 06                  SUB         SP,0x0006 
08D4    89 C6                     MOV         SI,AX 
08D6    89 56 FE                  MOV         word ptr -0x2[BP],DX 
08D9    9A 00 00 00 00            CALL        kbhit_ 
08DE    85 C0                     TEST        AX,AX 
08E0    74 05                     JE          L$72 
08E2                          L$71:
08E2    B0 01                     MOV         AL,0x01 
08E4    E9 59 F9                  JMP         L$16 
08E7                          L$72:
08E7    8E DA                     MOV         DS,DX 
08E9    C5 3C                     LDS         DI,dword ptr [SI] 
08EB    8D 56 FC                  LEA         DX,-0x4[BP] 
08EE    16                        PUSH        SS 
08EF    52                        PUSH        DX 
08F0    8C D1                     MOV         CX,SS 
08F2    8D 5E FA                  LEA         BX,-0x6[BP] 
08F5    89 F0                     MOV         AX,SI 
08F7    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
08FA    FF 5D 20                  CALL        dword ptr 0x20[DI] 
08FD    84 C0                     TEST        AL,AL 
08FF    75 03                     JNE         L$74 
0901                          L$73:
0901    E9 3C F9                  JMP         L$16 
0904                          L$74:
0904    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0907    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
090A    89 44 24                  MOV         word ptr 0x24[SI],AX 
090D    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0910    89 44 26                  MOV         word ptr 0x26[SI],AX 
0913    EB CD                     JMP         L$71 

Routine Size: 75 bytes,    Routine Base: DOSInput_TEXT + 08CA

0915                          void far DOSInputDriver::RefreshMouse():
0915    53                        PUSH        BX 
0916    51                        PUSH        CX 
0917    56                        PUSH        SI 
0918    57                        PUSH        DI 
0919    55                        PUSH        BP 
091A    89 E5                     MOV         BP,SP 
091C    83 EC 0E                  SUB         SP,0x000e 
091F    89 C6                     MOV         SI,AX 
0921    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0924    8E DA                     MOV         DS,DX 
0926    80 7C 05 00               CMP         byte ptr 0x5[SI],0x00 
092A    74 D5                     JE          L$73 
092C    80 7C 0A 00               CMP         byte ptr 0xa[SI],0x00 
0930    75 CF                     JNE         L$73 
0932    C5 3C                     LDS         DI,dword ptr [SI] 
0934    8D 56 FC                  LEA         DX,-0x4[BP] 
0937    16                        PUSH        SS 
0938    52                        PUSH        DX 
0939    8D 56 F8                  LEA         DX,-0x8[BP] 
093C    16                        PUSH        SS 
093D    52                        PUSH        DX 
093E    8C D1                     MOV         CX,SS 
0940    8D 5E F2                  LEA         BX,-0xe[BP] 
0943    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0946    FF 5D 18                  CALL        dword ptr 0x18[DI] 
0949    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
094C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
094F    3B 44 28                  CMP         AX,word ptr 0x28[SI] 
0952    75 08                     JNE         L$75 
0954    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0957    3B 44 2A                  CMP         AX,word ptr 0x2a[SI] 
095A    74 A5                     JE          L$73 
095C                          L$75:
095C    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0961    8B 7F 04                  MOV         DI,word ptr 0x4[BX] 
0964    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0967    89 46 FA                  MOV         word ptr -0x6[BP],AX 
096A    8E D8                     MOV         DS,AX 
096C    8B 45 0A                  MOV         AX,word ptr 0xa[DI] 
096F    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0972    8B 45 0C                  MOV         AX,word ptr 0xc[DI] 
0975    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0978    FF 76 FC                  PUSH        word ptr -0x4[BP] 
097B    FF 76 F8                  PUSH        word ptr -0x8[BP] 
097E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0981    8A 44 04                  MOV         AL,byte ptr 0x4[SI] 
0984    98                        CBW         
0985    89 C3                     MOV         BX,AX 
0987    B8 00 00                  MOV         AX,offset DataPack far Assets 
098A    8C D2                     MOV         DX,SS 
098C    9A 00 00 00 00            CALL        MouseCursorData far * far DataPack::GetMouseCursorData( MouseCursor::Type ) 
0991    89 C3                     MOV         BX,AX 
0993    89 D1                     MOV         CX,DX 
0995    89 F8                     MOV         AX,DI 
0997    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
099A    C5 7E F4                  LDS         DI,dword ptr -0xc[BP] 
099D    FF 5D 24                  CALL        dword ptr 0x24[DI] 
09A0    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
09A3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
09A6    89 44 28                  MOV         word ptr 0x28[SI],AX 
09A9    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
09AC    89 44 2A                  MOV         word ptr 0x2a[SI],AX 
09AF    E9 8E F8                  JMP         L$16 

Routine Size: 157 bytes,    Routine Base: DOSInput_TEXT + 0915

No disassembly errors

List of external references

SYMBOL
-------
char unsigned far RemapCP866ToCP1251( char unsigned )
			08BC 
clock_			037B 0450 0639 
DataPack far Assets	05CB 0988 
getch_			0865 0870 
int86_			0084 00A4 01A0 02C2 032A 03B4 0486 053D 0686 078F 07AC 0846 
int86x_			059E 
kbhit_			082C 08DA 
MouseCursorData far * far DataPack::GetMouseCursorData( MouseCursor::Type )
			05D0 098D 
segread_		0576 
VideoDriver far * far Platform::video
			00EC 0158 016A 01BD 01EB 01FA 020C 0301 03CB 049D 0546 06B5 06E4 07D2 07D6 080D 095F 
void far DOSInputDriver::ClampMousePosition( int far &, int far & )
			02F7 03F1 04C3 06DC 
void far DOSInputDriver::ClearMouseButtonQueues()
			0231 0286 
void far SetMouseCursorDriverShape( short unsigned far *, short unsigned, short unsigned )
			05F0 
void far SetMouseDriverRange( int, int )
			0202 026C 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA BYTE USE16 00000000 bytes

Segment: _BSS BYTE USE16 00000000 bytes

BSS Size: 0 bytes

Segment: DOSInput_DATA1 WORD USE16 00000000 bytes

File contains no line numbers.
Comdat: void far InputDriver::Update() SEGMENT ANY 'DOSInput_TEXT' 00000001 bytes
0000                          L$76:
0000                          void far InputDriver::Update():
0000    CB                        RETF        

Routine Size: 1 bytes,    Routine Base: W?Update$:InputDriver$f()v + 0000

No disassembly errors

List of external references

SYMBOL
-------

Segment: DOSInput_DATA2 BYTE USE16 00000252 bytes
0000    42 4F 4F 54 20 6D 6F 75 73 65 20 69 6E 69 74 20 BOOT mouse init 
0010    62 65 67 69 6E 20 64 69 73 61 62 6C 65 64 3D 25 begin disabled=%
0020    64 20 66 6F 72 63 65 53 6F 66 74 3D 25 64 00 42 d forceSoft=%d.B
0030    4F 4F 54 20 6D 6F 75 73 65 20 64 69 73 61 62 6C OOT mouse disabl
0040    65 64 00 42 4F 4F 54 20 6D 6F 75 73 65 20 72 65 ed.BOOT mouse re
0050    73 65 74 20 73 6B 69 70 70 65 64 00 42 4F 4F 54 set skipped.BOOT
0060    20 6D 6F 75 73 65 20 72 65 73 65 74 20 62 65 67  mouse reset beg
0070    69 6E 00 42 4F 4F 54 20 6D 6F 75 73 65 20 72 65 in.BOOT mouse re
0080    73 65 74 20 64 6F 6E 65 20 61 78 3D 25 30 34 78 set done ax=%04x
0090    20 62 78 3D 25 30 34 78 20 68 61 73 3D 25 64 00  bx=%04x has=%d.
00A0    42 4F 4F 54 20 6D 6F 75 73 65 20 61 62 73 65 6E BOOT mouse absen
00B0    74 00 42 4F 4F 54 20 6D 6F 75 73 65 20 63 75 72 t.BOOT mouse cur
00C0    73 6F 72 20 6D 6F 64 65 20 64 72 69 76 65 72 3D sor mode driver=
00D0    25 64 00 42 4F 4F 54 20 6D 6F 75 73 65 20 72 61 %d.BOOT mouse ra
00E0    6E 67 65 20 62 65 67 69 6E 20 6D 61 78 3D 25 64 nge begin max=%d
00F0    2C 25 64 00 42 4F 4F 54 20 6D 6F 75 73 65 20 72 ,%d.BOOT mouse r
0100    61 6E 67 65 20 64 6F 6E 65 00 42 4F 4F 54 20 6D ange done.BOOT m
0110    6F 75 73 65 20 70 6F 73 69 74 69 6F 6E 20 62 65 ouse position be
0120    67 69 6E 00 42 4F 4F 54 20 6D 6F 75 73 65 20 70 gin.BOOT mouse p
0130    6F 73 69 74 69 6F 6E 20 64 6F 6E 65 00 42 4F 4F osition done.BOO
0140    54 20 6D 6F 75 73 65 20 71 75 65 75 65 73 20 63 T mouse queues c
0150    6C 65 61 72 20 62 65 67 69 6E 00 42 4F 4F 54 20 lear begin.BOOT 
0160    6D 6F 75 73 65 20 71 75 65 75 65 73 20 63 6C 65 mouse queues cle
0170    61 72 20 64 6F 6E 65 00 42 4F 4F 54 20 6D 6F 75 ar done.BOOT mou
0180    73 65 20 69 6E 69 74 20 64 6F 6E 65 20 76 69 73 se init done vis
0190    69 62 6C 65 3D 25 64 00 42 4F 4F 54 20 6D 6F 75 ible=%d.BOOT mou
01A0    73 65 20 73 68 75 74 64 6F 77 6E 20 62 65 67 69 se shutdown begi
01B0    6E 20 68 61 73 3D 25 64 20 76 69 73 69 62 6C 65 n has=%d visible
01C0    3D 25 64 00 42 4F 4F 54 20 6D 6F 75 73 65 20 72 =%d.BOOT mouse r
01D0    65 73 74 6F 72 65 20 72 61 6E 67 65 20 62 65 67 estore range beg
01E0    69 6E 00 42 4F 4F 54 20 6D 6F 75 73 65 20 72 65 in.BOOT mouse re
01F0    73 74 6F 72 65 20 72 61 6E 67 65 20 64 6F 6E 65 store range done
0200    00 42 4F 4F 54 20 6D 6F 75 73 65 20 73 68 75 74 .BOOT mouse shut
0210    64 6F 77 6E 20 64 6F 6E 65 00 4D 4F 55 53 45 20 down done.MOUSE 
0220    73 74 61 74 75 73 20 72 61 77 3D 25 64 2C 25 64 status raw=%d,%d
0230    20 63 6F 6F 6B 65 64 3D 25 64 2C 25 64 20 62 75  cooked=%d,%d bu
0240    74 74 6F 6E 73 3D 25 64 20 63 6C 61 6D 70 3D 25 ttons=%d clamp=%
0250    64 00                                           d.

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'DOSInput_DATA1' 00000038 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004                          L$77:
0004    00 00 00 00                                     DD	void far DOSInputDriver::Init()
0008    00 00 00 00                                     DD	void far DOSInputDriver::Shutdown()
000C    00 00 00 00                                     DD	L$76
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
			DOSInput_TEXT		00000333
bool far DOSInputDriver::GetMouseButtonRelease( int far &, int far & )
			DOSInput_TEXT		00000431
bool far DOSInputDriver::HasInputPending()
			DOSInput_TEXT		000008CA
far DOSInputDriver::DOSInputDriver()
			DOSInput_TEXT		00000000
short unsigned far DOSInputDriver::GetKeyPress()
			DOSInput_TEXT		00000823
void far DOSInputDriver::ClampMousePosition( int far &, int far & )
			DOSInput_TEXT		000007C2
void far DOSInputDriver::ClearMouseButtonQueues()
			DOSInput_TEXT		0000075D
void far DOSInputDriver::DisableMouse()
			DOSInput_TEXT		0000004B
void far DOSInputDriver::DisableMouseReset()
			DOSInput_TEXT		00000056
void far DOSInputDriver::GetMouseStatus( int far &, int far &, int far & )
			DOSInput_TEXT		00000602
void far DOSInputDriver::HideMouse()
			DOSInput_TEXT		00000501
void far DOSInputDriver::Init()
			DOSInput_TEXT		000000DA
void far DOSInputDriver::RefreshMouse()
			DOSInput_TEXT		00000915
void far DOSInputDriver::SetMouseCursor( MouseCursor::Type )
			DOSInput_TEXT		000005A8
void far DOSInputDriver::SetMousePosition( int, int )
			DOSInput_TEXT		000002D4
void far DOSInputDriver::ShowMouse()
			DOSInput_TEXT		0000028A
void far DOSInputDriver::Shutdown()
			DOSInput_TEXT		00000248
