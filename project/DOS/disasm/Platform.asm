Module: F:\DOS\MICROWEB\dev\src\DOS\Platform.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Platform_TEXT BYTE USE16 000007D9 bytes
0000                          void far ShutdownDOSPlatformDevices():
0000    53                        PUSH        BX 
0001    52                        PUSH        DX 
0002    56                        PUSH        SI 
0003    55                        PUSH        BP 
0004    31 ED                     XOR         BP,BP 
0006    80 BE 00 00 00            CMP         byte ptr bool far platformShutdownStarted[BP],0x00 
000B    74 03                     JE          L$1 
000D    E9 11 01                  JMP         L$8 
0010                          L$1:
0010    C6 86 00 00 01            MOV         byte ptr bool far platformShutdownStarted[BP],0x01 
0015    B8 00 00                  MOV         AX,Platform_DATA2 
0018    50                        PUSH        AX 
0019    B8 00 00                  MOV         AX,offset L$85 
001C    50                        PUSH        AX 
001D    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0022    83 C4 04                  ADD         SP,0x0004 
0025    8B 96 00 00               MOV         DX,word ptr NetworkDriver far * far Platform::network[BP] 
0029    36 A1 02 00               MOV         AX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
002D    85 C0                     TEST        AX,AX 
002F    75 04                     JNE         L$2 
0031    85 D2                     TEST        DX,DX 
0033    74 2E                     JE          L$3 
0035                          L$2:
0035    B8 00 00                  MOV         AX,Platform_DATA2 
0038    50                        PUSH        AX 
0039    B8 20 00                  MOV         AX,offset L$86 
003C    50                        PUSH        AX 
003D    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0042    83 C4 04                  ADD         SP,0x0004 
0045    C5 9E 00 00               LDS         BX,dword ptr NetworkDriver far * far Platform::network[BP] 
0049    C4 37                     LES         SI,dword ptr [BX] 
004B    89 D8                     MOV         AX,BX 
004D    8C DA                     MOV         DX,DS 
004F    26 FF 5C 04               CALL        dword ptr ES:0x4[SI] 
0053    B8 00 00                  MOV         AX,Platform_DATA2 
0056    50                        PUSH        AX 
0057    B8 38 00                  MOV         AX,offset L$87 
005A    50                        PUSH        AX 
005B    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0060    83 C4 04                  ADD         SP,0x0004 
0063                          L$3:
0063    8B 96 00 00               MOV         DX,word ptr InputDriver far * far Platform::input[BP] 
0067    36 A1 02 00               MOV         AX,word ptr SS:InputDriver far * far Platform::input+0x2 
006B    85 C0                     TEST        AX,AX 
006D    75 04                     JNE         L$4 
006F    85 D2                     TEST        DX,DX 
0071    74 2E                     JE          L$5 
0073                          L$4:
0073    B8 00 00                  MOV         AX,Platform_DATA2 
0076    50                        PUSH        AX 
0077    B8 4F 00                  MOV         AX,offset L$88 
007A    50                        PUSH        AX 
007B    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0080    83 C4 04                  ADD         SP,0x0004 
0083    C5 9E 00 00               LDS         BX,dword ptr InputDriver far * far Platform::input[BP] 
0087    C4 37                     LES         SI,dword ptr [BX] 
0089    89 D8                     MOV         AX,BX 
008B    8C DA                     MOV         DX,DS 
008D    26 FF 5C 04               CALL        dword ptr ES:0x4[SI] 
0091    B8 00 00                  MOV         AX,Platform_DATA2 
0094    50                        PUSH        AX 
0095    B8 69 00                  MOV         AX,offset L$89 
0098    50                        PUSH        AX 
0099    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
009E    83 C4 04                  ADD         SP,0x0004 
00A1                          L$5:
00A1    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
00A4    8C D2                     MOV         DX,SS 
00A6    9A 00 00 00 00            CALL        void far MemBlockAllocator::Shutdown() 
00AB    8B 96 00 00               MOV         DX,word ptr VideoDriver far * far Platform::video[BP] 
00AF    36 A1 02 00               MOV         AX,word ptr SS:VideoDriver far * far Platform::video+0x2 
00B3    85 C0                     TEST        AX,AX 
00B5    75 04                     JNE         L$6 
00B7    85 D2                     TEST        DX,DX 
00B9    74 2F                     JE          L$7 
00BB                          L$6:
00BB    B8 00 00                  MOV         AX,Platform_DATA2 
00BE    50                        PUSH        AX 
00BF    B8 82 00                  MOV         AX,offset L$90 
00C2    50                        PUSH        AX 
00C3    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
00C8    83 C4 04                  ADD         SP,0x0004 
00CB    C5 9E 00 00               LDS         BX,dword ptr VideoDriver far * far Platform::video[BP] 
00CF    C4 77 14                  LES         SI,dword ptr 0x14[BX] 
00D2    89 D8                     MOV         AX,BX 
00D4    8C DA                     MOV         DX,DS 
00D6    26 FF 5C 04               CALL        dword ptr ES:0x4[SI] 
00DA    B8 00 00                  MOV         AX,Platform_DATA2 
00DD    50                        PUSH        AX 
00DE    B8 9C 00                  MOV         AX,offset L$91 
00E1    50                        PUSH        AX 
00E2    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
00E7    83 C4 04                  ADD         SP,0x0004 
00EA                          L$7:
00EA    36 A1 00 00               MOV         AX,word ptr SS:VideoDriver far * far Platform::video 
00EE    8B 96 02 00               MOV         DX,word ptr VideoDriver far * far Platform::video+0x2[BP] 
00F2    9A 00 00 00 00            CALL        void far operator delete( void far * ) 
00F7    31 C0                     XOR         AX,AX 
00F9    36 A3 00 00               MOV         word ptr SS:VideoDriver far * far Platform::video,AX 
00FD    36 A3 02 00               MOV         word ptr SS:VideoDriver far * far Platform::video+0x2,AX 
0101    36 A3 00 00               MOV         word ptr SS:InputDriver far * far Platform::input,AX 
0105    36 A3 02 00               MOV         word ptr SS:InputDriver far * far Platform::input+0x2,AX 
0109    36 A3 00 00               MOV         word ptr SS:NetworkDriver far * far Platform::network,AX 
010D    36 A3 02 00               MOV         word ptr SS:NetworkDriver far * far Platform::network+0x2,AX 
0111    B8 00 00                  MOV         AX,Platform_DATA2 
0114    50                        PUSH        AX 
0115    B8 B5 00                  MOV         AX,offset L$92 
0118    50                        PUSH        AX 
0119    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
011E    83 C4 04                  ADD         SP,0x0004 
0121                          L$8:
0121    5D                        POP         BP 
0122    5E                        POP         SI 
0123    5A                        POP         DX 
0124    5B                        POP         BX 
0125    C3                        RET         
0126                          void far PlatformExitCleanup():
0126    E8 00 00                  CALL        void far ShutdownDOSPlatformDevices() 
0129    CB                        RETF        
012A                          int far AutoDetectVideoMode():
012A    53                        PUSH        BX 
012B    51                        PUSH        CX 
012C    52                        PUSH        DX 
012D    55                        PUSH        BP 
012E    89 E5                     MOV         BP,SP 
0130    83 EC 1C                  SUB         SP,0x001c 
0133    C7 46 F2 D4 4D            MOV         word ptr -0xe[BP],0x4dd4 
0138    8D 5E E4                  LEA         BX,-0x1c[BP] 
013B    16                        PUSH        SS 
013C    53                        PUSH        BX 
013D    8C D1                     MOV         CX,SS 
013F    8D 5E F2                  LEA         BX,-0xe[BP] 
0142    B8 15 00                  MOV         AX,0x0015 
0145    9A 00 00 00 00            CALL        int86_ 
014A    81 7E E6 50 48            CMP         word ptr -0x1a[BP],0x4850 
014F    75 19                     JNE         L$10 
0151    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
0154    3D 01 01                  CMP         AX,0x0101 
0157    75 06                     JNE         L$9 
0159    B8 0D 00                  MOV         AX,0x000d 
015C    E9 E0 00                  JMP         L$23 
015F                          L$9:
015F    3D 02 01                  CMP         AX,0x0102 
0162    75 06                     JNE         L$10 
0164    B8 01 00                  MOV         AX,0x0001 
0167    E9 D5 00                  JMP         L$23 
016A                          L$10:
016A    C7 46 F2 00 12            MOV         word ptr -0xe[BP],0x1200 
016F    C6 46 F4 32               MOV         byte ptr -0xc[BP],0x32 
0173    8D 5E E4                  LEA         BX,-0x1c[BP] 
0176    16                        PUSH        SS 
0177    53                        PUSH        BX 
0178    8C D1                     MOV         CX,SS 
017A    8D 5E F2                  LEA         BX,-0xe[BP] 
017D    B8 10 00                  MOV         AX,0x0010 
0180    9A 00 00 00 00            CALL        int86_ 
0185    80 7E E4 12               CMP         byte ptr -0x1c[BP],0x12 
0189    75 06                     JNE         L$11 
018B    B8 08 00                  MOV         AX,0x0008 
018E    E9 AE 00                  JMP         L$23 
0191                          L$11:
0191    C7 46 F2 00 12            MOV         word ptr -0xe[BP],0x1200 
0196    C6 46 F4 10               MOV         byte ptr -0xc[BP],0x10 
019A    8D 5E E4                  LEA         BX,-0x1c[BP] 
019D    16                        PUSH        SS 
019E    53                        PUSH        BX 
019F    8C D1                     MOV         CX,SS 
01A1    8D 5E F2                  LEA         BX,-0xe[BP] 
01A4    B8 10 00                  MOV         AX,0x0010 
01A7    9A 00 00 00 00            CALL        int86_ 
01AC    8A 46 E6                  MOV         AL,byte ptr -0x1a[BP] 
01AF    3C 04                     CMP         AL,0x04 
01B1    73 10                     JAE         L$13 
01B3    84 C0                     TEST        AL,AL 
01B5    75 06                     JNE         L$12 
01B7    B8 04 00                  MOV         AX,0x0004 
01BA    E9 82 00                  JMP         L$23 
01BD                          L$12:
01BD    B8 06 00                  MOV         AX,0x0006 
01C0    E9 7C 00                  JMP         L$23 
01C3                          L$13:
01C3    F8                        CLC         
01C4    33 DB                     XOR         BX,BX 
01C6    B4 06                     MOV         AH,0x06 
01C8    CD 15                     INT         0x15 
01CA    73 02                     JAE         L$14 
01CC    33 DB                     XOR         BX,BX 
01CE                          L$14:
01CE    85 DB                     TEST        BX,BX 
01D0    74 05                     JE          L$15 
01D2    B8 0E 00                  MOV         AX,0x000e 
01D5    EB 68                     JMP         L$23 
01D7                          L$15:
01D7    BA D4 03                  MOV         DX,0x03d4 
01DA    B0 0F                     MOV         AL,0x0f 
01DC    EE                        OUT         DX,AL 
01DD    42                        INC         DX 
01DE    EC                        IN          AL,DX 
01DF    8A E0                     MOV         AH,AL 
01E1    B0 66                     MOV         AL,0x66 
01E3    EE                        OUT         DX,AL 
01E4    B9 00 01                  MOV         CX,0x0100 
01E7                          L$16:
01E7    E2 FE                     LOOP        L$16 
01E9    EC                        IN          AL,DX 
01EA    86 C4                     XCHG        AH,AL 
01EC    EE                        OUT         DX,AL 
01ED    B0 01                     MOV         AL,0x01 
01EF    80 FC 66                  CMP         AH,0x66 
01F2    74 02                     JE          L$17 
01F4    B0 00                     MOV         AL,0x00 
01F6                          L$17:
01F6    84 C0                     TEST        AL,AL 
01F8    75 43                     JNE         L$22 
01FA    BA B4 03                  MOV         DX,0x03b4 
01FD    B0 0F                     MOV         AL,0x0f 
01FF    EE                        OUT         DX,AL 
0200    42                        INC         DX 
0201    EC                        IN          AL,DX 
0202    8A E0                     MOV         AH,AL 
0204    B0 66                     MOV         AL,0x66 
0206    EE                        OUT         DX,AL 
0207    B9 00 01                  MOV         CX,0x0100 
020A                          L$18:
020A    E2 FE                     LOOP        L$18 
020C    EC                        IN          AL,DX 
020D    86 C4                     XCHG        AH,AL 
020F    EE                        OUT         DX,AL 
0210    B0 01                     MOV         AL,0x01 
0212    80 FC 66                  CMP         AH,0x66 
0215    74 02                     JE          L$19 
0217    B0 00                     MOV         AL,0x00 
0219                          L$19:
0219    84 C0                     TEST        AL,AL 
021B    74 20                     JE          L$22 
021D    B2 BA                     MOV         DL,0xba 
021F    EC                        IN          AL,DX 
0220    24 80                     AND         AL,0x80 
0222    8A E0                     MOV         AH,AL 
0224    B9 00 80                  MOV         CX,0x8000 
0227                          L$20:
0227    EC                        IN          AL,DX 
0228    24 80                     AND         AL,0x80 
022A    3A E0                     CMP         AH,AL 
022C    E1 F9                     LOOPZ       L$20 
022E    B0 01                     MOV         AL,0x01 
0230    75 02                     JNE         L$21 
0232    B0 00                     MOV         AL,0x00 
0234                          L$21:
0234    84 C0                     TEST        AL,AL 
0236    74 05                     JE          L$22 
0238    B8 0A 00                  MOV         AX,0x000a 
023B    EB 02                     JMP         L$23 
023D                          L$22:
023D    31 C0                     XOR         AX,AX 
023F                          L$23:
023F    89 EC                     MOV         SP,BP 
0241    5D                        POP         BP 
0242    5A                        POP         DX 
0243    59                        POP         CX 
0244    5B                        POP         BX 
0245    C3                        RET         
0246                          bool far HasCommandLineArg( int, char far * far *, char const far * ):
0246    52                        PUSH        DX 
0247    56                        PUSH        SI 
0248    57                        PUSH        DI 
0249    55                        PUSH        BP 
024A    89 E5                     MOV         BP,SP 
024C    50                        PUSH        AX 
024D    50                        PUSH        AX 
024E    89 C7                     MOV         DI,AX 
0250    89 5E FC                  MOV         word ptr -0x4[BP],BX 
0253    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0256    BE 01 00                  MOV         SI,0x0001 
0259    EB 01                     JMP         L$25 
025B                          L$24:
025B    46                        INC         SI 
025C                          L$25:
025C    39 FE                     CMP         SI,DI 
025E    7D 24                     JGE         L$26 
0260    89 F3                     MOV         BX,SI 
0262    D1 E3                     SHL         BX,0x01 
0264    D1 E3                     SHL         BX,0x01 
0266    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0269    03 5E FC                  ADD         BX,word ptr -0x4[BP] 
026C    8B 07                     MOV         AX,word ptr [BX] 
026E    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
0271    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
0274    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
0277    9A 00 00 00 00            CALL        stricmp_ 
027C    85 C0                     TEST        AX,AX 
027E    75 DB                     JNE         L$24 
0280    B0 01                     MOV         AL,0x01 
0282    EB 02                     JMP         L$27 
0284                          L$26:
0284    30 C0                     XOR         AL,AL 
0286                          L$27:
0286    89 EC                     MOV         SP,BP 
0288    5D                        POP         BP 
0289    5F                        POP         DI 
028A    5E                        POP         SI 
028B    5A                        POP         DX 
028C    C2 04 00                  RET         0x0004 

Routine Size: 655 bytes,    Routine Base: Platform_TEXT + 0000

028F                          bool far Platform::Init( int, char far * far * ):
028F    52                        PUSH        DX 
0290    56                        PUSH        SI 
0291    57                        PUSH        DI 
0292    55                        PUSH        BP 
0293    89 E5                     MOV         BP,SP 
0295    83 EC 14                  SUB         SP,0x0014 
0298    50                        PUSH        AX 
0299    89 DF                     MOV         DI,BX 
029B    89 4E FA                  MOV         word ptr -0x6[BP],CX 
029E    B8 00 00                  MOV         AX,Platform_DATA2 
02A1    50                        PUSH        AX 
02A2    B8 D4 00                  MOV         AX,offset L$93 
02A5    50                        PUSH        AX 
02A6    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
02AB    83 C4 04                  ADD         SP,0x0004 
02AE    36 80 3E 00 00 00         CMP         byte ptr SS:bool far platformExitCleanupRegistered,0x00 
02B4    75 11                     JNE         L$28 
02B6    B8 00 00                  MOV         AX,offset void far PlatformExitCleanup() 
02B9    BA 00 00                  MOV         DX,seg void far PlatformExitCleanup() 
02BC    9A 00 00 00 00            CALL        atexit_ 
02C1    36 C6 06 00 00 01         MOV         byte ptr SS:bool far platformExitCleanupRegistered,0x01 
02C7                          L$28:
02C7    B8 00 00                  MOV         AX,Platform_DATA2 
02CA    50                        PUSH        AX 
02CB    B8 F1 00                  MOV         AX,offset L$94 
02CE    50                        PUSH        AX 
02CF    89 FB                     MOV         BX,DI 
02D1    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
02D4    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
02D7    E8 00 00                  CALL        bool far HasCommandLineArg( int, char far * far *, char const far * ) 
02DA    84 C0                     TEST        AL,AL 
02DC    74 31                     JE          L$31 
02DE    B8 00 00                  MOV         AX,Platform_DATA2 
02E1    50                        PUSH        AX 
02E2    B8 F8 00                  MOV         AX,offset L$95 
02E5    50                        PUSH        AX 
02E6    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
02EB    83 C4 04                  ADD         SP,0x0004 
02EE    B8 04 00                  MOV         AX,0x0004 
02F1    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
02F6    85 D2                     TEST        DX,DX 
02F8    75 04                     JNE         L$29 
02FA    85 C0                     TEST        AX,AX 
02FC    74 05                     JE          L$30 
02FE                          L$29:
02FE    9A 00 00 00 00            CALL        far NetworkDriver::NetworkDriver() 
0303                          L$30:
0303    36 A3 00 00               MOV         word ptr SS:NetworkDriver far * far Platform::network,AX 
0307    36 89 16 02 00            MOV         word ptr SS:NetworkDriver far * far Platform::network+0x2,DX 
030C    E9 17 01                  JMP         L$41 
030F                          L$31:
030F    B8 00 00                  MOV         AX,Platform_DATA2 
0312    50                        PUSH        AX 
0313    B8 13 01                  MOV         AX,offset L$96 
0316    50                        PUSH        AX 
0317    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
031C    83 C4 04                  ADD         SP,0x0004 
031F    B8 18 00                  MOV         AX,0x0018 
0322    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0327    85 D2                     TEST        DX,DX 
0329    75 04                     JNE         L$32 
032B    85 C0                     TEST        AX,AX 
032D    74 05                     JE          L$33 
032F                          L$32:
032F    9A 00 00 00 00            CALL        far DOSNetworkDriver::DOSNetworkDriver() 
0334                          L$33:
0334    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0337    89 56 F2                  MOV         word ptr -0xe[BP],DX 
033A    8B 76 F0                  MOV         SI,word ptr -0x10[BP] 
033D    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
0340    85 D2                     TEST        DX,DX 
0342    75 04                     JNE         L$34 
0344    85 F6                     TEST        SI,SI 
0346    74 2F                     JE          L$35 
0348                          L$34:
0348    B8 00 00                  MOV         AX,Platform_DATA2 
034B    50                        PUSH        AX 
034C    B8 28 01                  MOV         AX,offset L$97 
034F    50                        PUSH        AX 
0350    89 FB                     MOV         BX,DI 
0352    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
0355    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
0358    E8 00 00                  CALL        bool far HasCommandLineArg( int, char far * far *, char const far * ) 
035B    84 C0                     TEST        AL,AL 
035D    74 18                     JE          L$35 
035F    B8 00 00                  MOV         AX,Platform_DATA2 
0362    50                        PUSH        AX 
0363    B8 33 01                  MOV         AX,offset L$98 
0366    50                        PUSH        AX 
0367    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
036C    83 C4 04                  ADD         SP,0x0004 
036F    8E DA                     MOV         DS,DX 
0371    89 F3                     MOV         BX,SI 
0373    C6 47 15 01               MOV         byte ptr 0x15[BX],0x01 
0377                          L$35:
0377    85 D2                     TEST        DX,DX 
0379    75 04                     JNE         L$36 
037B    85 F6                     TEST        SI,SI 
037D    74 44                     JE          L$38 
037F                          L$36:
037F    B8 00 00                  MOV         AX,Platform_DATA2 
0382    50                        PUSH        AX 
0383    B8 50 01                  MOV         AX,offset L$99 
0386    50                        PUSH        AX 
0387    89 FB                     MOV         BX,DI 
0389    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
038C    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
038F    E8 00 00                  CALL        bool far HasCommandLineArg( int, char far * far *, char const far * ) 
0392    84 C0                     TEST        AL,AL 
0394    75 17                     JNE         L$37 
0396    B8 00 00                  MOV         AX,Platform_DATA2 
0399    50                        PUSH        AX 
039A    B8 59 01                  MOV         AX,offset L$100 
039D    50                        PUSH        AX 
039E    89 FB                     MOV         BX,DI 
03A0    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
03A3    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
03A6    E8 00 00                  CALL        bool far HasCommandLineArg( int, char far * far *, char const far * ) 
03A9    84 C0                     TEST        AL,AL 
03AB    74 16                     JE          L$38 
03AD                          L$37:
03AD    B8 00 00                  MOV         AX,Platform_DATA2 
03B0    50                        PUSH        AX 
03B1    B8 6A 01                  MOV         AX,offset L$101 
03B4    50                        PUSH        AX 
03B5    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
03BA    83 C4 04                  ADD         SP,0x0004 
03BD    8E DA                     MOV         DS,DX 
03BF    C6 44 17 01               MOV         byte ptr 0x17[SI],0x01 
03C3                          L$38:
03C3    36 89 36 00 00            MOV         word ptr SS:NetworkDriver far * far Platform::network,SI 
03C8    36 89 16 02 00            MOV         word ptr SS:NetworkDriver far * far Platform::network+0x2,DX 
03CD    85 D2                     TEST        DX,DX 
03CF    75 04                     JNE         L$39 
03D1    85 F6                     TEST        SI,SI 
03D3    74 42                     JE          L$40 
03D5                          L$39:
03D5    B8 00 00                  MOV         AX,Platform_DATA2 
03D8    50                        PUSH        AX 
03D9    B8 8C 01                  MOV         AX,offset L$102 
03DC    50                        PUSH        AX 
03DD    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
03E2    83 C4 04                  ADD         SP,0x0004 
03E5    36 C5 1E 00 00            LDS         BX,dword ptr SS:NetworkDriver far * far Platform::network 
03EA    C4 37                     LES         SI,dword ptr [BX] 
03EC    89 D8                     MOV         AX,BX 
03EE    8C DA                     MOV         DX,DS 
03F0    26 FF 1C                  CALL        dword ptr ES:[SI] 
03F3    36 C5 1E 00 00            LDS         BX,dword ptr SS:NetworkDriver far * far Platform::network 
03F8    C4 37                     LES         SI,dword ptr [BX] 
03FA    89 D8                     MOV         AX,BX 
03FC    8C DA                     MOV         DX,DS 
03FE    26 FF 5C 14               CALL        dword ptr ES:0x14[SI] 
0402    30 E4                     XOR         AH,AH 
0404    50                        PUSH        AX 
0405    B8 00 00                  MOV         AX,Platform_DATA2 
0408    50                        PUSH        AX 
0409    B8 A0 01                  MOV         AX,offset L$103 
040C    50                        PUSH        AX 
040D    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0412    83 C4 06                  ADD         SP,0x0006 
0415    EB 0F                     JMP         L$41 
0417                          L$40:
0417    B8 00 00                  MOV         AX,Platform_DATA2 
041A    50                        PUSH        AX 
041B    B8 C0 01                  MOV         AX,offset L$104 
041E    50                        PUSH        AX 
041F    0E                        PUSH        CS 
0420    E8 00 00                  CALL        void far Platform::FatalError( char const far *, ... ) 
0423    83 C4 04                  ADD         SP,0x0004 
0426                          L$41:
0426    31 C0                     XOR         AX,AX 
0428    89 46 FC                  MOV         word ptr -0x4[BP],AX 
042B    89 46 FE                  MOV         word ptr -0x2[BP],AX 
042E    C7 46 EE 01 00            MOV         word ptr -0x12[BP],0x0001 
0433    EB 03                     JMP         L$43 
0435                          L$42:
0435    FF 46 EE                  INC         word ptr -0x12[BP] 
0438                          L$43:
0438    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
043B    3B 46 EA                  CMP         AX,word ptr -0x16[BP] 
043E    7D 68                     JGE         L$44 
0440    D1 E0                     SHL         AX,0x01 
0442    D1 E0                     SHL         AX,0x01 
0444    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0447    89 5E F8                  MOV         word ptr -0x8[BP],BX 
044A    89 FE                     MOV         SI,DI 
044C    01 C6                     ADD         SI,AX 
044E    8E DB                     MOV         DS,BX 
0450    8B 04                     MOV         AX,word ptr [SI] 
0452    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
0455    BB E0 01                  MOV         BX,offset L$105 
0458    B9 00 00                  MOV         CX,Platform_DATA2 
045B    9A 00 00 00 00            CALL        strstr_ 
0460    89 C3                     MOV         BX,AX 
0462    89 D0                     MOV         AX,DX 
0464    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
0467    8B 14                     MOV         DX,word ptr [SI] 
0469    8B 4C 02                  MOV         CX,word ptr 0x2[SI] 
046C    39 C8                     CMP         AX,CX 
046E    75 C5                     JNE         L$42 
0470    39 D3                     CMP         BX,DX 
0472    75 C1                     JNE         L$42 
0474    89 D3                     MOV         BX,DX 
0476    8E D9                     MOV         DS,CX 
0478    8A 47 07                  MOV         AL,byte ptr 0x7[BX] 
047B    30 E4                     XOR         AH,AH 
047D    9A 00 00 00 00            CALL        tolower_ 
0482    89 C3                     MOV         BX,AX 
0484    83 EB 61                  SUB         BX,0x0061 
0487    85 DB                     TEST        BX,BX 
0489    7C 1D                     JL          L$44 
048B    9A 00 00 00 00            CALL        int far GetNumVideoModes() 
0490    39 C3                     CMP         BX,AX 
0492    7D 14                     JGE         L$44 
0494    89 D8                     MOV         AX,BX 
0496    BB 1A 00                  MOV         BX,0x001a 
0499    F7 EB                     IMUL        BX 
049B    C7 46 FE 00 00            MOV         word ptr -0x2[BP],seg VideoModeInfo far VideoModeList[] 
04A0    BB 00 00                  MOV         BX,offset VideoModeInfo far VideoModeList[] 
04A3    01 C3                     ADD         BX,AX 
04A5    89 5E FC                  MOV         word ptr -0x4[BP],BX 
04A8                          L$44:
04A8    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
04AC    75 4B                     JNE         L$45 
04AE    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
04B2    75 45                     JNE         L$45 
04B4    B8 00 00                  MOV         AX,Platform_DATA2 
04B7    50                        PUSH        AX 
04B8    B8 E8 01                  MOV         AX,offset L$106 
04BB    50                        PUSH        AX 
04BC    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
04C1    83 C4 04                  ADD         SP,0x0004 
04C4    E8 00 00                  CALL        int far AutoDetectVideoMode() 
04C7    89 C3                     MOV         BX,AX 
04C9    50                        PUSH        AX 
04CA    B8 00 00                  MOV         AX,Platform_DATA2 
04CD    50                        PUSH        AX 
04CE    B8 00 02                  MOV         AX,offset L$107 
04D1    50                        PUSH        AX 
04D2    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
04D7    83 C4 06                  ADD         SP,0x0006 
04DA    89 D8                     MOV         AX,BX 
04DC    9A 00 00 00 00            CALL        VideoModeInfo far * far ShowVideoModePicker( int ) 
04E1    89 46 FC                  MOV         word ptr -0x4[BP],AX 
04E4    89 56 FE                  MOV         word ptr -0x2[BP],DX 
04E7    52                        PUSH        DX 
04E8    50                        PUSH        AX 
04E9    B8 00 00                  MOV         AX,Platform_DATA2 
04EC    50                        PUSH        AX 
04ED    B8 23 02                  MOV         AX,offset L$108 
04F0    50                        PUSH        AX 
04F1    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
04F6    83 C4 08                  ADD         SP,0x0008 
04F9                          L$45:
04F9    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
04FD    75 1B                     JNE         L$46 
04FF    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
0503    75 15                     JNE         L$46 
0505    B8 00 00                  MOV         AX,Platform_DATA2 
0508    50                        PUSH        AX 
0509    B8 42 02                  MOV         AX,offset L$109 
050C    50                        PUSH        AX 
050D    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0512    83 C4 04                  ADD         SP,0x0004 
0515    30 C0                     XOR         AL,AL 
0517    E9 E7 01                  JMP         L$68 
051A                          L$46:
051A    81 7E FE 00 00            CMP         word ptr -0x2[BP],seg VideoModeInfo far VideoModeList[] 
051F    75 07                     JNE         L$47 
0521    81 7E FC 52 01            CMP         word ptr -0x4[BP],offset VideoModeInfo far VideoModeList[]+0x152 
0526    74 0E                     JE          L$48 
0528                          L$47:
0528    81 7E FE 00 00            CMP         word ptr -0x2[BP],seg VideoModeInfo far VideoModeList[] 
052D    75 0D                     JNE         L$49 
052F    81 7E FC 1A 00            CMP         word ptr -0x4[BP],offset VideoModeInfo far VideoModeList[]+0x1a 
0534    75 06                     JNE         L$49 
0536                          L$48:
0536    36 80 0E 00 00 04         OR          byte ptr SS:AppConfig far App::config,0x04 
053C                          L$49:
053C    C5 5E FC                  LDS         BX,dword ptr -0x4[BP] 
053F    FF 77 04                  PUSH        word ptr 0x4[BX] 
0542    B8 00 00                  MOV         AX,Platform_DATA2 
0545    50                        PUSH        AX 
0546    B8 5E 02                  MOV         AX,offset L$110 
0549    50                        PUSH        AX 
054A    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
054F    83 C4 06                  ADD         SP,0x0006 
0552    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0555    83 7F 04 00               CMP         word ptr 0x4[BX],0x0000 
0559    75 24                     JNE         L$52 
055B    B8 18 00                  MOV         AX,0x0018 
055E    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0563    85 D2                     TEST        DX,DX 
0565    75 04                     JNE         L$50 
0567    85 C0                     TEST        AX,AX 
0569    74 05                     JE          L$51 
056B                          L$50:
056B    9A 00 00 00 00            CALL        far HerculesDriver::HerculesDriver() 
0570                          L$51:
0570    89 C3                     MOV         BX,AX 
0572    89 D0                     MOV         AX,DX 
0574    36 89 1E 00 00            MOV         word ptr SS:VideoDriver far * far Platform::video,BX 
0579    36 A3 02 00               MOV         word ptr SS:VideoDriver far * far Platform::video+0x2,AX 
057D    EB 1E                     JMP         L$55 
057F                          L$52:
057F    B8 1A 00                  MOV         AX,0x001a 
0582    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0587    85 D2                     TEST        DX,DX 
0589    75 04                     JNE         L$53 
058B    85 C0                     TEST        AX,AX 
058D    74 05                     JE          L$54 
058F                          L$53:
058F    9A 00 00 00 00            CALL        far BIOSVideoDriver::BIOSVideoDriver() 
0594                          L$54:
0594    36 A3 00 00               MOV         word ptr SS:VideoDriver far * far Platform::video,AX 
0598    36 89 16 02 00            MOV         word ptr SS:VideoDriver far * far Platform::video+0x2,DX 
059D                          L$55:
059D    36 8B 1E 00 00            MOV         BX,word ptr SS:VideoDriver far * far Platform::video 
05A2    36 A1 02 00               MOV         AX,word ptr SS:VideoDriver far * far Platform::video+0x2 
05A6    85 C0                     TEST        AX,AX 
05A8    75 13                     JNE         L$56 
05AA    85 DB                     TEST        BX,BX 
05AC    75 0F                     JNE         L$56 
05AE    B8 00 00                  MOV         AX,Platform_DATA2 
05B1    50                        PUSH        AX 
05B2    B8 84 02                  MOV         AX,offset L$111 
05B5    50                        PUSH        AX 
05B6    0E                        PUSH        CS 
05B7    E8 00 00                  CALL        void far Platform::FatalError( char const far *, ... ) 
05BA    83 C4 04                  ADD         SP,0x0004 
05BD                          L$56:
05BD    B8 00 00                  MOV         AX,Platform_DATA2 
05C0    50                        PUSH        AX 
05C1    B8 A2 02                  MOV         AX,offset L$112 
05C4    50                        PUSH        AX 
05C5    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
05CA    83 C4 04                  ADD         SP,0x0004 
05CD    36 C5 36 00 00            LDS         SI,dword ptr SS:VideoDriver far * far Platform::video 
05D2    8B 5C 14                  MOV         BX,word ptr 0x14[SI] 
05D5    89 5E EC                  MOV         word ptr -0x14[BP],BX 
05D8    8E 44 16                  MOV         ES,word ptr 0x16[SI] 
05DB    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
05DE    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
05E1    89 F0                     MOV         AX,SI 
05E3    8C DA                     MOV         DX,DS 
05E5    8B 76 EC                  MOV         SI,word ptr -0x14[BP] 
05E8    26 FF 1C                  CALL        dword ptr ES:[SI] 
05EB    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
05F0    FF 77 02                  PUSH        word ptr 0x2[BX] 
05F3    FF 37                     PUSH        word ptr [BX] 
05F5    B8 00 00                  MOV         AX,Platform_DATA2 
05F8    50                        PUSH        AX 
05F9    B8 B8 02                  MOV         AX,offset L$113 
05FC    50                        PUSH        AX 
05FD    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0602    83 C4 08                  ADD         SP,0x0008 
0605    B8 2C 00                  MOV         AX,0x002c 
0608    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
060D    89 D3                     MOV         BX,DX 
060F    85 D2                     TEST        DX,DX 
0611    75 04                     JNE         L$57 
0613    85 C0                     TEST        AX,AX 
0615    74 10                     JE          L$58 
0617                          L$57:
0617    9A 00 00 00 00            CALL        far DOSInputDriver::DOSInputDriver() 
061C    89 C3                     MOV         BX,AX 
061E    89 D0                     MOV         AX,DX 
0620    89 DA                     MOV         DX,BX 
0622    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0625    EB 05                     JMP         L$59 
0627                          L$58:
0627    89 C2                     MOV         DX,AX 
0629    89 5E F4                  MOV         word ptr -0xc[BP],BX 
062C                          L$59:
062C    89 D6                     MOV         SI,DX 
062E    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0631    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0634    85 C0                     TEST        AX,AX 
0636    75 04                     JNE         L$60 
0638    85 D2                     TEST        DX,DX 
063A    74 21                     JE          L$61 
063C                          L$60:
063C    B8 00 00                  MOV         AX,Platform_DATA2 
063F    50                        PUSH        AX 
0640    B8 D3 02                  MOV         AX,offset L$114 
0643    50                        PUSH        AX 
0644    89 FB                     MOV         BX,DI 
0646    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
0649    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
064C    E8 00 00                  CALL        bool far HasCommandLineArg( int, char far * far *, char const far * ) 
064F    84 C0                     TEST        AL,AL 
0651    74 0A                     JE          L$61 
0653    89 D0                     MOV         AX,DX 
0655    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
0658    9A 00 00 00 00            CALL        void far DOSInputDriver::DisableMouse() 
065D                          L$61:
065D    83 7E F6 00               CMP         word ptr -0xa[BP],0x0000 
0661    75 04                     JNE         L$62 
0663    85 F6                     TEST        SI,SI 
0665    74 38                     JE          L$64 
0667                          L$62:
0667    B8 00 00                  MOV         AX,Platform_DATA2 
066A    50                        PUSH        AX 
066B    B8 DC 02                  MOV         AX,offset L$115 
066E    50                        PUSH        AX 
066F    89 FB                     MOV         BX,DI 
0671    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
0674    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
0677    E8 00 00                  CALL        bool far HasCommandLineArg( int, char far * far *, char const far * ) 
067A    84 C0                     TEST        AL,AL 
067C    75 17                     JNE         L$63 
067E    B8 00 00                  MOV         AX,Platform_DATA2 
0681    50                        PUSH        AX 
0682    B8 E7 02                  MOV         AX,offset L$116 
0685    50                        PUSH        AX 
0686    89 FB                     MOV         BX,DI 
0688    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
068B    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
068E    E8 00 00                  CALL        bool far HasCommandLineArg( int, char far * far *, char const far * ) 
0691    84 C0                     TEST        AL,AL 
0693    74 0A                     JE          L$64 
0695                          L$63:
0695    89 F0                     MOV         AX,SI 
0697    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
069A    9A 00 00 00 00            CALL        void far DOSInputDriver::DisableMouseReset() 
069F                          L$64:
069F    36 89 36 00 00            MOV         word ptr SS:InputDriver far * far Platform::input,SI 
06A4    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
06A7    36 A3 02 00               MOV         word ptr SS:InputDriver far * far Platform::input+0x2,AX 
06AB    85 C0                     TEST        AX,AX 
06AD    75 04                     JNE         L$65 
06AF    85 F6                     TEST        SI,SI 
06B1    74 2D                     JE          L$66 
06B3                          L$65:
06B3    B8 00 00                  MOV         AX,Platform_DATA2 
06B6    50                        PUSH        AX 
06B7    B8 F5 02                  MOV         AX,offset L$117 
06BA    50                        PUSH        AX 
06BB    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
06C0    83 C4 04                  ADD         SP,0x0004 
06C3    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
06C8    C4 37                     LES         SI,dword ptr [BX] 
06CA    89 D8                     MOV         AX,BX 
06CC    8C DA                     MOV         DX,DS 
06CE    26 FF 1C                  CALL        dword ptr ES:[SI] 
06D1    B8 00 00                  MOV         AX,Platform_DATA2 
06D4    50                        PUSH        AX 
06D5    B8 0B 03                  MOV         AX,offset L$118 
06D8    50                        PUSH        AX 
06D9    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
06DE    EB 0C                     JMP         L$67 
06E0                          L$66:
06E0    B8 00 00                  MOV         AX,Platform_DATA2 
06E3    50                        PUSH        AX 
06E4    B8 20 03                  MOV         AX,offset L$119 
06E7    50                        PUSH        AX 
06E8    0E                        PUSH        CS 
06E9    E8 00 00                  CALL        void far Platform::FatalError( char const far *, ... ) 
06EC                          L$67:
06EC    83 C4 04                  ADD         SP,0x0004 
06EF    B8 00 00                  MOV         AX,Platform_DATA2 
06F2    50                        PUSH        AX 
06F3    B8 3E 03                  MOV         AX,offset L$120 
06F6    50                        PUSH        AX 
06F7    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
06FC    83 C4 04                  ADD         SP,0x0004 
06FF    B0 01                     MOV         AL,0x01 
0701                          L$68:
0701    89 EC                     MOV         SP,BP 
0703    5D                        POP         BP 
0704    5F                        POP         DI 
0705    5E                        POP         SI 
0706    5A                        POP         DX 
0707    CB                        RETF        

Routine Size: 1145 bytes,    Routine Base: Platform_TEXT + 028F

0708                          void far Platform::Shutdown():
0708    B8 00 00                  MOV         AX,Platform_DATA2 
070B    50                        PUSH        AX 
070C    B8 5A 03                  MOV         AX,offset L$121 
070F    50                        PUSH        AX 
0710    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0715    83 C4 04                  ADD         SP,0x0004 
0718    E8 00 00                  CALL        void far ShutdownDOSPlatformDevices() 
071B    B8 00 00                  MOV         AX,Platform_DATA2 
071E    50                        PUSH        AX 
071F    B8 7B 03                  MOV         AX,offset L$122 
0722    50                        PUSH        AX 
0723    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0728    83 C4 04                  ADD         SP,0x0004 
072B    CB                        RETF        

Routine Size: 36 bytes,    Routine Base: Platform_TEXT + 0708

072C                          void far Platform::Update():
072C    53                        PUSH        BX 
072D    52                        PUSH        DX 
072E    56                        PUSH        SI 
072F    36 8B 1E 00 00            MOV         BX,word ptr SS:NetworkDriver far * far Platform::network 
0734    36 8B 16 02 00            MOV         DX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
0739    85 D2                     TEST        DX,DX 
073B    75 04                     JNE         L$69 
073D    85 DB                     TEST        BX,BX 
073F    74 09                     JE          L$70 
0741                          L$69:
0741    8E DA                     MOV         DS,DX 
0743    C5 37                     LDS         SI,dword ptr [BX] 
0745    89 D8                     MOV         AX,BX 
0747    FF 5C 08                  CALL        dword ptr 0x8[SI] 
074A                          L$70:
074A    36 8B 1E 00 00            MOV         BX,word ptr SS:InputDriver far * far Platform::input 
074F    36 8B 16 02 00            MOV         DX,word ptr SS:InputDriver far * far Platform::input+0x2 
0754    85 D2                     TEST        DX,DX 
0756    75 04                     JNE         L$71 
0758    85 DB                     TEST        BX,BX 
075A    74 09                     JE          L$72 
075C                          L$71:
075C    8E DA                     MOV         DS,DX 
075E    C5 37                     LDS         SI,dword ptr [BX] 
0760    89 D8                     MOV         AX,BX 
0762    FF 5C 08                  CALL        dword ptr 0x8[SI] 
0765                          L$72:
0765    5E                        POP         SI 
0766    5A                        POP         DX 
0767    5B                        POP         BX 
0768    CB                        RETF        

Routine Size: 61 bytes,    Routine Base: Platform_TEXT + 072C

0769                          void far Platform::FatalError( char const far *, ... ):
0769    53                        PUSH        BX 
076A    51                        PUSH        CX 
076B    52                        PUSH        DX 
076C    55                        PUSH        BP 
076D    89 E5                     MOV         BP,SP 
076F    50                        PUSH        AX 
0770    50                        PUSH        AX 
0771    B8 00 00                  MOV         AX,Platform_DATA2 
0774    50                        PUSH        AX 
0775    B8 9B 03                  MOV         AX,offset L$123 
0778    50                        PUSH        AX 
0779    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
077E    83 C4 04                  ADD         SP,0x0004 
0781    E8 00 00                  CALL        void far ShutdownDOSPlatformDevices() 
0784    8D 56 10                  LEA         DX,0x10[BP] 
0787    89 56 FC                  MOV         word ptr -0x4[BP],DX 
078A    8C 56 FE                  MOV         word ptr -0x2[BP],SS 
078D    8D 56 FC                  LEA         DX,-0x4[BP] 
0790    16                        PUSH        SS 
0791    52                        PUSH        DX 
0792    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
0795    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
0798    B8 24 00                  MOV         AX,offset ___iob+0x24 
079B    8C D2                     MOV         DX,SS 
079D    9A 00 00 00 00            CALL        vfprintf_ 
07A2    B8 00 00                  MOV         AX,Platform_DATA2 
07A5    50                        PUSH        AX 
07A6    B8 AC 03                  MOV         AX,offset L$124 
07A9    50                        PUSH        AX 
07AA    9A 00 00 00 00            CALL        printf_ 
07AF    83 C4 04                  ADD         SP,0x0004 
07B2    31 C0                     XOR         AX,AX 
07B4    89 46 FC                  MOV         word ptr -0x4[BP],AX 
07B7    89 46 FE                  MOV         word ptr -0x2[BP],AX 
07BA    B8 00 00                  MOV         AX,Platform_DATA2 
07BD    50                        PUSH        AX 
07BE    B8 AE 03                  MOV         AX,offset L$125 
07C1    50                        PUSH        AX 
07C2    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
07C7    83 C4 04                  ADD         SP,0x0004 
07CA    B8 01 00                  MOV         AX,0x0001 
07CD    9A 00 00 00 00            CALL        exit_ 
07D2    89 EC                     MOV         SP,BP 
07D4    5D                        POP         BP 
07D5    5A                        POP         DX 
07D6    59                        POP         CX 
07D7    5B                        POP         BX 
07D8    CB                        RETF        

Routine Size: 112 bytes,    Routine Base: Platform_TEXT + 0769

No disassembly errors

List of external references

SYMBOL
-------
___iob			0799 
AppConfig far App::config
			0539 
atexit_			02BD 
bool far HasCommandLineArg( int, char far * far *, char const far * )
			02D8 0359 0390 03A7 064D 0678 068F 
bool far platformExitCleanupRegistered
			02B1 02C4 
bool far platformShutdownStarted
			0008 0012 
exit_			07CE 
far BIOSVideoDriver::BIOSVideoDriver()
			0590 
far DOSInputDriver::DOSInputDriver()
			0618 
far DOSNetworkDriver::DOSNetworkDriver()
			0330 
far HerculesDriver::HerculesDriver()
			056C 
far NetworkDriver::NetworkDriver()
			02FF 
InputDriver far * far Platform::input
			0065 0069 0085 0103 0107 06A2 06A9 06C6 074D 0752 
int far AutoDetectVideoMode()
			04C5 
int far GetNumVideoModes()
			048C 
int86_			0146 0181 01A8 
MemBlockAllocator far MemoryManager::pageBlockAllocator
			00A2 
NetworkDriver far * far Platform::network
			0027 002B 0047 010B 010F 0305 030A 03C6 03CB 03E8 03F6 0732 0737 
printf_			07AB 
stricmp_		0278 
strstr_			045C 
tolower_		047E 
vfprintf_		079E 
VideoDriver far * far Platform::video
			00AD 00B1 00CD 00EC 00F0 00FB 00FF 0577 057B 0596 059B 05A0 05A4 05D0 05EE 
VideoModeInfo far * far ShowVideoModePicker( int )
			04DD 
VideoModeInfo far VideoModeList[]
			049E 04A1 051D 0524 052B 0532 
void far * far operator new( int unsigned )
			02F2 0323 055F 0583 0609 
void far DOSInputDriver::DisableMouse()
			0659 
void far DOSInputDriver::DisableMouseReset()
			069B 
void far MemBlockAllocator::Shutdown()
			00A7 
void far MemoryDebugLog( char const far *, ... )
			001E 003E 005C 007C 009A 00C4 00E3 011A 02A7 02E7 0318 0368 03B6 03DE 040E 04BD 04D3 04F2 050E 054B 05C6 05FE 06BC 06DA 06F8 0711 0724 077A 07C3 
void far operator delete( void far * )
			00F3 
void far Platform::FatalError( char const far *, ... )
			0421 05B8 06EA 
void far PlatformExitCleanup()
			02B7 02BA 
void far ShutdownDOSPlatformDevices()
			0127 0719 0782 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 WORD USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 0000000E bytes
0000                          VideoDriver far * far Platform::video:
0004                          InputDriver far * far Platform::input:
0008                          NetworkDriver far * far Platform::network:
000C                          bool far platformExitCleanupRegistered:
000D                          bool far platformShutdownStarted:

BSS Size: 14 bytes

Segment: Platform_DATA1 PARA USE16 00000000 bytes

File contains no line numbers.
Comdat: void far NetworkDriver::Init() SEGMENT ANY 'Platform_TEXT' 00000001 bytes
0000                          L$73:
0000                          void far NetworkDriver::Init():
0000    CB                        RETF        

Routine Size: 1 bytes,    Routine Base: W?Init$:NetworkDriver$f()v + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: void far NetworkDriver::Shutdown() SEGMENT ANY 'Platform_TEXT' 00000001 bytes
0000                          L$74:
0000                          void far NetworkDriver::Shutdown():
0000    CB                        RETF        

Routine Size: 1 bytes,    Routine Base: W?Shutdown$:NetworkDriver$f()v + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: void far NetworkDriver::Update() SEGMENT ANY 'Platform_TEXT' 00000001 bytes
0000                          L$75:
0000                          void far NetworkDriver::Update():
0000    CB                        RETF        

Routine Size: 1 bytes,    Routine Base: W?Update$:NetworkDriver$f()v + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: void far NetworkDriver::UpdateIdle() SEGMENT ANY 'Platform_TEXT' 0000000F bytes
0000                          L$76:
0000                          void far NetworkDriver::UpdateIdle():
0000    53                        PUSH        BX 
0001    56                        PUSH        SI 
0002    89 C3                     MOV         BX,AX 
0004    8E DA                     MOV         DS,DX 
0006    C4 37                     LES         SI,dword ptr [BX] 
0008    26 FF 5C 08               CALL        dword ptr ES:0x8[SI] 
000C    5E                        POP         SI 
000D    5B                        POP         BX 
000E    CB                        RETF        

Routine Size: 15 bytes,    Routine Base: W?UpdateIdle$:NetworkDriver$f()v + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: void far NetworkDriver::SetBulkTransferMode( bool ) SEGMENT ANY 'Platform_TEXT' 00000001 bytes
0000                          L$77:
0000                          void far NetworkDriver::SetBulkTransferMode( bool ):
0000    CB                        RETF        

Routine Size: 1 bytes,    Routine Base: W?SetBulkTransferMode$:NetworkDriver$f(q)v + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: bool far NetworkDriver::IsConnected() SEGMENT ANY 'Platform_TEXT' 00000003 bytes
0000                          L$78:
0000                          bool far NetworkDriver::IsConnected():
0000    30 C0                     XOR         AL,AL 
0002    CB                        RETF        

Routine Size: 3 bytes,    Routine Base: W?IsConnected$:NetworkDriver$f()q + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: int far NetworkDriver::ResolveAddress( char const far *, char unsigned far *, bool ) SEGMENT ANY 'Platform_TEXT' 00000009 bytes
0000                          L$79:
0000                          int far NetworkDriver::ResolveAddress( char const far *, char unsigned far *, bool ):
0000    55                        PUSH        BP 
0001    89 E5                     MOV         BP,SP 
0003    31 C0                     XOR         AX,AX 
0005    5D                        POP         BP 
0006    CA 06 00                  RETF        0x0006 

Routine Size: 9 bytes,    Routine Base: W?ResolveAddress$:NetworkDriver$f(pfxapfucq)i + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: NetworkTCPSocket far * far NetworkDriver::CreateSocket() SEGMENT ANY 'Platform_TEXT' 00000005 bytes
0000                          L$80:
0000                          NetworkTCPSocket far * far NetworkDriver::CreateSocket():
0000    31 C0                     XOR         AX,AX 
0002    31 D2                     XOR         DX,DX 
0004    CB                        RETF        

Routine Size: 5 bytes,    Routine Base: W?CreateSocket$:NetworkDriver$f()pf$NetworkTCPSocket$$ + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: void far NetworkDriver::DestroySocket( NetworkTCPSocket far * ) SEGMENT ANY 'Platform_TEXT' 00000001 bytes
0000                          L$81:
0000                          void far NetworkDriver::DestroySocket( NetworkTCPSocket far * ):
0000    CB                        RETF        

Routine Size: 1 bytes,    Routine Base: W?DestroySocket$:NetworkDriver$f(pf$NetworkTCPSocket$$)v + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: HTTPRequest far * far NetworkDriver::CreateRequest() SEGMENT ANY 'Platform_TEXT' 00000005 bytes
0000                          L$82:
0000                          HTTPRequest far * far NetworkDriver::CreateRequest():
0000    31 C0                     XOR         AX,AX 
0002    31 D2                     XOR         DX,DX 
0004    CB                        RETF        

Routine Size: 5 bytes,    Routine Base: W?CreateRequest$:NetworkDriver$f()pf$HTTPRequest$$ + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: void far NetworkDriver::DestroyRequest( HTTPRequest far * ) SEGMENT ANY 'Platform_TEXT' 00000001 bytes
0000                          L$83:
0000                          void far NetworkDriver::DestroyRequest( HTTPRequest far * ):
0000    CB                        RETF        

Routine Size: 1 bytes,    Routine Base: W?DestroyRequest$:NetworkDriver$f(pf$HTTPRequest$$)v + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: void far NetworkDriver::LogDriverStats( char const far * ) SEGMENT ANY 'Platform_TEXT' 00000001 bytes
0000                          L$84:
0000                          void far NetworkDriver::LogDriverStats( char const far * ):
0000    CB                        RETF        

Routine Size: 1 bytes,    Routine Base: W?LogDriverStats$:NetworkDriver$f(pfxa)v + 0000

No disassembly errors

List of external references

SYMBOL
-------

Segment: Platform_DATA2 BYTE USE16 000003BE bytes
0000                          L$85:
0000    42 4F 4F 54 20 64 6F 73 20 70 6C 61 74 66 6F 72 BOOT dos platfor
0010    6D 20 63 6C 65 61 6E 75 70 20 62 65 67 69 6E 00 m cleanup begin.
0020                          L$86:
0020    42 4F 4F 54 20 6E 65 74 20 73 68 75 74 64 6F 77 BOOT net shutdow
0030    6E 20 62 65 67 69 6E 00                         n begin.
0038                          L$87:
0038    42 4F 4F 54 20 6E 65 74 20 73 68 75 74 64 6F 77 BOOT net shutdow
0048    6E 20 64 6F 6E 65 00                            n done.
004F                          L$88:
004F    42 4F 4F 54 20 69 6E 70 75 74 20 73 68 75 74 64 BOOT input shutd
005F    6F 77 6E 20 62 65 67 69 6E 00                   own begin.
0069                          L$89:
0069    42 4F 4F 54 20 69 6E 70 75 74 20 73 68 75 74 64 BOOT input shutd
0079    6F 77 6E 20 64 6F 6E 65 00                      own done.
0082                          L$90:
0082    42 4F 4F 54 20 76 69 64 65 6F 20 73 68 75 74 64 BOOT video shutd
0092    6F 77 6E 20 62 65 67 69 6E 00                   own begin.
009C                          L$91:
009C    42 4F 4F 54 20 76 69 64 65 6F 20 73 68 75 74 64 BOOT video shutd
00AC    6F 77 6E 20 64 6F 6E 65 00                      own done.
00B5                          L$92:
00B5    42 4F 4F 54 20 64 6F 73 20 70 6C 61 74 66 6F 72 BOOT dos platfor
00C5    6D 20 63 6C 65 61 6E 75 70 20 64 6F 6E 65 00    m cleanup done.
00D4                          L$93:
00D4    42 4F 4F 54 20 64 6F 73 20 70 6C 61 74 66 6F 72 BOOT dos platfor
00E4    6D 20 69 6E 69 74 20 62 65 67 69 6E 00          m init begin.
00F1                          L$94:
00F1    2D 6E 6F 6E 65 74 00                            -nonet.
00F8                          L$95:
00F8    42 4F 4F 54 20 6E 65 74 20 73 6B 69 70 70 65 64 BOOT net skipped
0108    20 62 79 20 2D 6E 6F 6E 65 74 00                 by -nonet.
0113                          L$96:
0113    42 4F 4F 54 20 6E 65 74 20 61 6C 6C 6F 63 20 62 BOOT net alloc b
0123    65 67 69 6E 00                                  egin.
0128                          L$97:
0128    2D 6E 65 74 6C 65 67 61 63 79 00                -netlegacy.
0133                          L$98:
0133    42 4F 4F 54 20 6E 65 74 20 6C 65 67 61 63 79 20 BOOT net legacy 
0143    70 75 6D 70 20 65 6E 61 62 6C 65 64 00          pump enabled.
0150                          L$99:
0150    2D 64 6E 73 73 61 66 65 00                      -dnssafe.
0159                          L$100:
0159    2D 64 6E 73 63 6F 6E 73 65 72 76 61 74 69 76 65 -dnsconservative
0169    00                                              .
016A                          L$101:
016A    42 4F 4F 54 20 6E 65 74 20 63 6F 6E 73 65 72 76 BOOT net conserv
017A    61 74 69 76 65 20 64 6E 73 20 65 6E 61 62 6C 65 ative dns enable
018A    64 00                                           d.
018C                          L$102:
018C    42 4F 4F 54 20 6E 65 74 20 69 6E 69 74 20 62 65 BOOT net init be
019C    67 69 6E 00                                     gin.
01A0                          L$103:
01A0    42 4F 4F 54 20 6E 65 74 20 69 6E 69 74 20 64 6F BOOT net init do
01B0    6E 65 20 63 6F 6E 6E 65 63 74 65 64 3D 25 64 00 ne connected=%d.
01C0                          L$104:
01C0    43 6F 75 6C 64 20 6E 6F 74 20 63 72 65 61 74 65 Could not create
01D0    20 6E 65 74 77 6F 72 6B 20 64 72 69 76 65 72 00  network driver.
01E0                          L$105:
01E0    2D 76 69 64 65 6F 3D 00                         -video=.
01E8                          L$106:
01E8    42 4F 4F 54 20 76 69 64 65 6F 20 70 69 63 6B 65 BOOT video picke
01F8    72 20 62 65 67 69 6E 00                         r begin.
0200                          L$107:
0200    42 4F 4F 54 20 76 69 64 65 6F 20 61 75 74 6F 64 BOOT video autod
0210    65 74 65 63 74 20 73 75 67 67 65 73 74 65 64 3D etect suggested=
0220    25 64 00                                        %d.
0223                          L$108:
0223    42 4F 4F 54 20 76 69 64 65 6F 20 70 69 63 6B 65 BOOT video picke
0233    72 20 64 6F 6E 65 20 6D 6F 64 65 3D 25 70 00    r done mode=%p.
0242                          L$109:
0242    42 4F 4F 54 20 76 69 64 65 6F 20 70 69 63 6B 65 BOOT video picke
0252    72 20 63 61 6E 63 65 6C 6C 65 64 00             r cancelled.
025E                          L$110:
025E    42 4F 4F 54 20 76 69 64 65 6F 20 64 72 69 76 65 BOOT video drive
026E    72 20 61 6C 6C 6F 63 20 62 65 67 69 6E 20 62 69 r alloc begin bi
027E    6F 73 3D 25 75 00                               os=%u.
0284                          L$111:
0284    43 6F 75 6C 64 20 6E 6F 74 20 63 72 65 61 74 65 Could not create
0294    20 76 69 64 65 6F 20 64 72 69 76 65 72 00        video driver.
02A2                          L$112:
02A2    42 4F 4F 54 20 76 69 64 65 6F 20 69 6E 69 74 20 BOOT video init 
02B2    62 65 67 69 6E 00                               begin.
02B8                          L$113:
02B8    42 4F 4F 54 20 76 69 64 65 6F 20 69 6E 69 74 20 BOOT video init 
02C8    64 6F 6E 65 20 25 64 78 25 64 00                done %dx%d.
02D3                          L$114:
02D3    2D 6E 6F 6D 6F 75 73 65 00                      -nomouse.
02DC                          L$115:
02DC    2D 6D 6F 75 73 65 73 61 66 65 00                -mousesafe.
02E7                          L$116:
02E7    2D 6E 6F 6D 6F 75 73 65 72 65 73 65 74 00       -nomousereset.
02F5                          L$117:
02F5    42 4F 4F 54 20 69 6E 70 75 74 20 69 6E 69 74 20 BOOT input init 
0305    62 65 67 69 6E 00                               begin.
030B                          L$118:
030B    42 4F 4F 54 20 69 6E 70 75 74 20 69 6E 69 74 20 BOOT input init 
031B    64 6F 6E 65 00                                  done.
0320                          L$119:
0320    43 6F 75 6C 64 20 6E 6F 74 20 63 72 65 61 74 65 Could not create
0330    20 69 6E 70 75 74 20 64 72 69 76 65 72 00        input driver.
033E                          L$120:
033E    42 4F 4F 54 20 64 6F 73 20 70 6C 61 74 66 6F 72 BOOT dos platfor
034E    6D 20 69 6E 69 74 20 64 6F 6E 65 00             m init done.
035A                          L$121:
035A    42 4F 4F 54 20 64 6F 73 20 70 6C 61 74 66 6F 72 BOOT dos platfor
036A    6D 20 73 68 75 74 64 6F 77 6E 20 62 65 67 69 6E m shutdown begin
037A    00                                              .
037B                          L$122:
037B    42 4F 4F 54 20 64 6F 73 20 70 6C 61 74 66 6F 72 BOOT dos platfor
038B    6D 20 73 68 75 74 64 6F 77 6E 20 64 6F 6E 65 00 m shutdown done.
039B                          L$123:
039B    42 4F 4F 54 20 66 61 74 61 6C 20 62 65 67 69 6E BOOT fatal begin
03AB    00                                              .
03AC                          L$124:
03AC    0A 00                                           ..
03AE                          L$125:
03AE    42 4F 4F 54 20 66 61 74 61 6C 20 65 78 69 74 00 BOOT fatal exit.

File contains no line numbers.
Comdat: far NetworkDriver::NetworkDriver() SEGMENT ANY 'Platform_TEXT' 00000010 bytes
0000                          far NetworkDriver::NetworkDriver():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C7 07 04 00               MOV         word ptr [BX],offset void (far * const far __vftbl[])()+0x4 
0009    C7 47 02 00 00            MOV         word ptr 0x2[BX],seg void (far * const far __vftbl[])() 
000E    5B                        POP         BX 
000F    CB                        RETF        

Routine Size: 16 bytes,    Routine Base: W?$ct:NetworkDriver$f()_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
void (far * const far __vftbl[])()
			0007 000C 

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'Platform_DATA1' 00000034 bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	L$73
0008    00 00 00 00                                     DD	L$74
000C    00 00 00 00                                     DD	L$75
0010    00 00 00 00                                     DD	L$76
0014    00 00 00 00                                     DD	L$77
0018    00 00 00 00                                     DD	L$78
001C    00 00 00 00                                     DD	L$79
0020    00 00 00 00                                     DD	L$80
0024    00 00 00 00                                     DD	L$81
0028    00 00 00 00                                     DD	L$82
002C    00 00 00 00                                     DD	L$83
0030    00 00 00 00                                     DD	L$84

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'Platform_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$126 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$127 
0018                          L$126:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$128 
0026                          L$127:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$128:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'Platform_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$129 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$130 
0018                          L$129:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$131 
0026                          L$130:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$131:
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

Comdat: char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] SEGMENT ANY 'DGROUP:_DATA' 00000005 bytes
0000                          char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]:
0000    61 6D 70 3B 00                                  amp;.

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
bool far Platform::Init( int, char far * far * )
			Platform_TEXT		0000028F
InputDriver far * far Platform::input
			_BSS			00000004
NetworkDriver far * far Platform::network
			_BSS			00000008
VideoDriver far * far Platform::video
			_BSS			00000000
void far Platform::FatalError( char const far *, ... )
			Platform_TEXT		00000769
void far Platform::Shutdown()
			Platform_TEXT		00000708
void far Platform::Update()
			Platform_TEXT		0000072C
