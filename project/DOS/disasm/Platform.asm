Module: F:\DOS\MICROWEB\dev\src\DOS\Platform.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Platform_TEXT BYTE USE16 000005C2 bytes
0000                          void far ShutdownDOSPlatformDevices():
0000    53                        PUSH        BX 
0001    52                        PUSH        DX 
0002    56                        PUSH        SI 
0003    55                        PUSH        BP 
0004    31 ED                     XOR         BP,BP 
0006    80 BE 00 00 00            CMP         byte ptr bool far platformShutdownStarted[BP],0x00 
000B    74 03                     JE          L$1 
000D    E9 82 00                  JMP         L$8 
0010                          L$1:
0010    C6 86 00 00 01            MOV         byte ptr bool far platformShutdownStarted[BP],0x01 
0015    8B 9E 00 00               MOV         BX,word ptr NetworkDriver far * far Platform::network[BP] 
0019    8B 96 02 00               MOV         DX,word ptr NetworkDriver far * far Platform::network+0x2[BP] 
001D    85 D2                     TEST        DX,DX 
001F    75 04                     JNE         L$2 
0021    85 DB                     TEST        BX,BX 
0023    74 09                     JE          L$3 
0025                          L$2:
0025    8E DA                     MOV         DS,DX 
0027    C5 37                     LDS         SI,dword ptr [BX] 
0029    89 D8                     MOV         AX,BX 
002B    FF 5C 04                  CALL        dword ptr 0x4[SI] 
002E                          L$3:
002E    8B 9E 00 00               MOV         BX,word ptr InputDriver far * far Platform::input[BP] 
0032    8B 96 02 00               MOV         DX,word ptr InputDriver far * far Platform::input+0x2[BP] 
0036    85 D2                     TEST        DX,DX 
0038    75 04                     JNE         L$4 
003A    85 DB                     TEST        BX,BX 
003C    74 09                     JE          L$5 
003E                          L$4:
003E    8E DA                     MOV         DS,DX 
0040    C5 37                     LDS         SI,dword ptr [BX] 
0042    89 D8                     MOV         AX,BX 
0044    FF 5C 04                  CALL        dword ptr 0x4[SI] 
0047                          L$5:
0047    B8 00 00                  MOV         AX,offset MemBlockAllocator far MemoryManager::pageBlockAllocator 
004A    8C D2                     MOV         DX,SS 
004C    9A 00 00 00 00            CALL        void far MemBlockAllocator::Shutdown() 
0051    8B 9E 00 00               MOV         BX,word ptr VideoDriver far * far Platform::video[BP] 
0055    8B 96 02 00               MOV         DX,word ptr VideoDriver far * far Platform::video+0x2[BP] 
0059    85 D2                     TEST        DX,DX 
005B    75 04                     JNE         L$6 
005D    85 DB                     TEST        BX,BX 
005F    74 0A                     JE          L$7 
0061                          L$6:
0061    8E DA                     MOV         DS,DX 
0063    C5 77 14                  LDS         SI,dword ptr 0x14[BX] 
0066    89 D8                     MOV         AX,BX 
0068    FF 5C 04                  CALL        dword ptr 0x4[SI] 
006B                          L$7:
006B    36 A1 00 00               MOV         AX,word ptr SS:VideoDriver far * far Platform::video 
006F    8B 96 02 00               MOV         DX,word ptr VideoDriver far * far Platform::video+0x2[BP] 
0073    9A 00 00 00 00            CALL        void far operator delete( void far * ) 
0078    31 C0                     XOR         AX,AX 
007A    36 A3 00 00               MOV         word ptr SS:VideoDriver far * far Platform::video,AX 
007E    36 A3 02 00               MOV         word ptr SS:VideoDriver far * far Platform::video+0x2,AX 
0082    36 A3 00 00               MOV         word ptr SS:InputDriver far * far Platform::input,AX 
0086    36 A3 02 00               MOV         word ptr SS:InputDriver far * far Platform::input+0x2,AX 
008A    36 A3 00 00               MOV         word ptr SS:NetworkDriver far * far Platform::network,AX 
008E    36 A3 02 00               MOV         word ptr SS:NetworkDriver far * far Platform::network+0x2,AX 
0092                          L$8:
0092    5D                        POP         BP 
0093    5E                        POP         SI 
0094    5A                        POP         DX 
0095    5B                        POP         BX 
0096    C3                        RET         
0097                          void far PlatformExitCleanup():

Routine Size: 151 bytes,    Routine Base: Platform_TEXT + 0000

0097                          void far Platform::Shutdown():
0097    E8 00 00                  CALL        void far ShutdownDOSPlatformDevices() 
009A    CB                        RETF        
009B                          int far AutoDetectVideoMode():
009B    53                        PUSH        BX 
009C    51                        PUSH        CX 
009D    52                        PUSH        DX 
009E    55                        PUSH        BP 
009F    89 E5                     MOV         BP,SP 
00A1    83 EC 1C                  SUB         SP,0x001c 
00A4    C7 46 F2 D4 4D            MOV         word ptr -0xe[BP],0x4dd4 
00A9    8D 5E E4                  LEA         BX,-0x1c[BP] 
00AC    16                        PUSH        SS 
00AD    53                        PUSH        BX 
00AE    8C D1                     MOV         CX,SS 
00B0    8D 5E F2                  LEA         BX,-0xe[BP] 
00B3    B8 15 00                  MOV         AX,0x0015 
00B6    9A 00 00 00 00            CALL        int86_ 
00BB    81 7E E6 50 48            CMP         word ptr -0x1a[BP],0x4850 
00C0    75 19                     JNE         L$10 
00C2    8B 46 E8                  MOV         AX,word ptr -0x18[BP] 
00C5    3D 01 01                  CMP         AX,0x0101 
00C8    75 06                     JNE         L$9 
00CA    B8 0D 00                  MOV         AX,0x000d 
00CD    E9 E0 00                  JMP         L$23 
00D0                          L$9:
00D0    3D 02 01                  CMP         AX,0x0102 
00D3    75 06                     JNE         L$10 
00D5    B8 01 00                  MOV         AX,0x0001 
00D8    E9 D5 00                  JMP         L$23 
00DB                          L$10:
00DB    C7 46 F2 00 12            MOV         word ptr -0xe[BP],0x1200 
00E0    C6 46 F4 32               MOV         byte ptr -0xc[BP],0x32 
00E4    8D 5E E4                  LEA         BX,-0x1c[BP] 
00E7    16                        PUSH        SS 
00E8    53                        PUSH        BX 
00E9    8C D1                     MOV         CX,SS 
00EB    8D 5E F2                  LEA         BX,-0xe[BP] 
00EE    B8 10 00                  MOV         AX,0x0010 
00F1    9A 00 00 00 00            CALL        int86_ 
00F6    80 7E E4 12               CMP         byte ptr -0x1c[BP],0x12 
00FA    75 06                     JNE         L$11 
00FC    B8 08 00                  MOV         AX,0x0008 
00FF    E9 AE 00                  JMP         L$23 
0102                          L$11:
0102    C7 46 F2 00 12            MOV         word ptr -0xe[BP],0x1200 
0107    C6 46 F4 10               MOV         byte ptr -0xc[BP],0x10 
010B    8D 5E E4                  LEA         BX,-0x1c[BP] 
010E    16                        PUSH        SS 
010F    53                        PUSH        BX 
0110    8C D1                     MOV         CX,SS 
0112    8D 5E F2                  LEA         BX,-0xe[BP] 
0115    B8 10 00                  MOV         AX,0x0010 
0118    9A 00 00 00 00            CALL        int86_ 
011D    8A 46 E6                  MOV         AL,byte ptr -0x1a[BP] 
0120    3C 04                     CMP         AL,0x04 
0122    73 10                     JAE         L$13 
0124    84 C0                     TEST        AL,AL 
0126    75 06                     JNE         L$12 
0128    B8 04 00                  MOV         AX,0x0004 
012B    E9 82 00                  JMP         L$23 
012E                          L$12:
012E    B8 06 00                  MOV         AX,0x0006 
0131    E9 7C 00                  JMP         L$23 
0134                          L$13:
0134    F8                        CLC         
0135    33 DB                     XOR         BX,BX 
0137    B4 06                     MOV         AH,0x06 
0139    CD 15                     INT         0x15 
013B    73 02                     JAE         L$14 
013D    33 DB                     XOR         BX,BX 
013F                          L$14:
013F    85 DB                     TEST        BX,BX 
0141    74 05                     JE          L$15 
0143    B8 0E 00                  MOV         AX,0x000e 
0146    EB 68                     JMP         L$23 
0148                          L$15:
0148    BA D4 03                  MOV         DX,0x03d4 
014B    B0 0F                     MOV         AL,0x0f 
014D    EE                        OUT         DX,AL 
014E    42                        INC         DX 
014F    EC                        IN          AL,DX 
0150    8A E0                     MOV         AH,AL 
0152    B0 66                     MOV         AL,0x66 
0154    EE                        OUT         DX,AL 
0155    B9 00 01                  MOV         CX,0x0100 
0158                          L$16:
0158    E2 FE                     LOOP        L$16 
015A    EC                        IN          AL,DX 
015B    86 C4                     XCHG        AH,AL 
015D    EE                        OUT         DX,AL 
015E    B0 01                     MOV         AL,0x01 
0160    80 FC 66                  CMP         AH,0x66 
0163    74 02                     JE          L$17 
0165    B0 00                     MOV         AL,0x00 
0167                          L$17:
0167    84 C0                     TEST        AL,AL 
0169    75 43                     JNE         L$22 
016B    BA B4 03                  MOV         DX,0x03b4 
016E    B0 0F                     MOV         AL,0x0f 
0170    EE                        OUT         DX,AL 
0171    42                        INC         DX 
0172    EC                        IN          AL,DX 
0173    8A E0                     MOV         AH,AL 
0175    B0 66                     MOV         AL,0x66 
0177    EE                        OUT         DX,AL 
0178    B9 00 01                  MOV         CX,0x0100 
017B                          L$18:
017B    E2 FE                     LOOP        L$18 
017D    EC                        IN          AL,DX 
017E    86 C4                     XCHG        AH,AL 
0180    EE                        OUT         DX,AL 
0181    B0 01                     MOV         AL,0x01 
0183    80 FC 66                  CMP         AH,0x66 
0186    74 02                     JE          L$19 
0188    B0 00                     MOV         AL,0x00 
018A                          L$19:
018A    84 C0                     TEST        AL,AL 
018C    74 20                     JE          L$22 
018E    B2 BA                     MOV         DL,0xba 
0190    EC                        IN          AL,DX 
0191    24 80                     AND         AL,0x80 
0193    8A E0                     MOV         AH,AL 
0195    B9 00 80                  MOV         CX,0x8000 
0198                          L$20:
0198    EC                        IN          AL,DX 
0199    24 80                     AND         AL,0x80 
019B    3A E0                     CMP         AH,AL 
019D    E1 F9                     LOOPZ       L$20 
019F    B0 01                     MOV         AL,0x01 
01A1    75 02                     JNE         L$21 
01A3    B0 00                     MOV         AL,0x00 
01A5                          L$21:
01A5    84 C0                     TEST        AL,AL 
01A7    74 05                     JE          L$22 
01A9    B8 0A 00                  MOV         AX,0x000a 
01AC    EB 02                     JMP         L$23 
01AE                          L$22:
01AE    31 C0                     XOR         AX,AX 
01B0                          L$23:
01B0    89 EC                     MOV         SP,BP 
01B2    5D                        POP         BP 
01B3    5A                        POP         DX 
01B4    59                        POP         CX 
01B5    5B                        POP         BX 
01B6    C3                        RET         
01B7                          bool far HasCommandLineArg( int, char far * far *, char const far * ):
01B7    52                        PUSH        DX 
01B8    56                        PUSH        SI 
01B9    57                        PUSH        DI 
01BA    55                        PUSH        BP 
01BB    89 E5                     MOV         BP,SP 
01BD    50                        PUSH        AX 
01BE    50                        PUSH        AX 
01BF    89 C7                     MOV         DI,AX 
01C1    89 5E FC                  MOV         word ptr -0x4[BP],BX 
01C4    89 4E FE                  MOV         word ptr -0x2[BP],CX 
01C7    BE 01 00                  MOV         SI,0x0001 
01CA    EB 01                     JMP         L$25 
01CC                          L$24:
01CC    46                        INC         SI 
01CD                          L$25:
01CD    39 FE                     CMP         SI,DI 
01CF    7D 24                     JGE         L$26 
01D1    89 F3                     MOV         BX,SI 
01D3    D1 E3                     SHL         BX,0x01 
01D5    D1 E3                     SHL         BX,0x01 
01D7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01DA    03 5E FC                  ADD         BX,word ptr -0x4[BP] 
01DD    8B 07                     MOV         AX,word ptr [BX] 
01DF    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
01E2    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
01E5    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
01E8    9A 00 00 00 00            CALL        stricmp_ 
01ED    85 C0                     TEST        AX,AX 
01EF    75 DB                     JNE         L$24 
01F1    B0 01                     MOV         AL,0x01 
01F3    EB 02                     JMP         L$27 
01F5                          L$26:
01F5    30 C0                     XOR         AL,AL 
01F7                          L$27:
01F7    89 EC                     MOV         SP,BP 
01F9    5D                        POP         BP 
01FA    5F                        POP         DI 
01FB    5E                        POP         SI 
01FC    5A                        POP         DX 
01FD    C2 04 00                  RET         0x0004 

Routine Size: 361 bytes,    Routine Base: Platform_TEXT + 0097

0200                          bool far Platform::Init( int, char far * far * ):
0200    52                        PUSH        DX 
0201    56                        PUSH        SI 
0202    57                        PUSH        DI 
0203    55                        PUSH        BP 
0204    89 E5                     MOV         BP,SP 
0206    83 EC 16                  SUB         SP,0x0016 
0209    89 C7                     MOV         DI,AX 
020B    89 5E F8                  MOV         word ptr -0x8[BP],BX 
020E    89 4E FA                  MOV         word ptr -0x6[BP],CX 
0211    36 80 3E 00 00 00         CMP         byte ptr SS:bool far platformExitCleanupRegistered,0x00 
0217    75 11                     JNE         L$28 
0219    B8 00 00                  MOV         AX,offset void far PlatformExitCleanup() 
021C    BA 00 00                  MOV         DX,seg void far PlatformExitCleanup() 
021F    9A 00 00 00 00            CALL        atexit_ 
0224    36 C6 06 00 00 01         MOV         byte ptr SS:bool far platformExitCleanupRegistered,0x01 
022A                          L$28:
022A    B8 00 00                  MOV         AX,Platform_DATA2 
022D    50                        PUSH        AX 
022E    B8 F1 00                  MOV         AX,offset L$85 
0231    50                        PUSH        AX 
0232    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0235    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
0238    89 F8                     MOV         AX,DI 
023A    E8 00 00                  CALL        bool far HasCommandLineArg( int, char far * far *, char const far * ) 
023D    84 C0                     TEST        AL,AL 
023F    74 25                     JE          L$31 
0241    B8 04 00                  MOV         AX,0x0004 
0244    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0249    85 D2                     TEST        DX,DX 
024B    75 04                     JNE         L$29 
024D    85 C0                     TEST        AX,AX 
024F    74 05                     JE          L$30 
0251                          L$29:
0251    9A 00 00 00 00            CALL        far NetworkDriver::NetworkDriver() 
0256                          L$30:
0256    89 C3                     MOV         BX,AX 
0258    89 D0                     MOV         AX,DX 
025A    36 89 1E 00 00            MOV         word ptr SS:NetworkDriver far * far Platform::network,BX 
025F    36 A3 02 00               MOV         word ptr SS:NetworkDriver far * far Platform::network+0x2,AX 
0263    E9 AF 00                  JMP         L$41 
0266                          L$31:
0266    B8 18 00                  MOV         AX,0x0018 
0269    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
026E    85 D2                     TEST        DX,DX 
0270    75 04                     JNE         L$32 
0272    85 C0                     TEST        AX,AX 
0274    74 05                     JE          L$33 
0276                          L$32:
0276    9A 00 00 00 00            CALL        far DOSNetworkDriver::DOSNetworkDriver() 
027B                          L$33:
027B    89 46 EE                  MOV         word ptr -0x12[BP],AX 
027E    89 56 F0                  MOV         word ptr -0x10[BP],DX 
0281    8B 76 EE                  MOV         SI,word ptr -0x12[BP] 
0284    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
0287    85 D2                     TEST        DX,DX 
0289    75 04                     JNE         L$34 
028B    85 F6                     TEST        SI,SI 
028D    74 1F                     JE          L$35 
028F                          L$34:
028F    B8 00 00                  MOV         AX,Platform_DATA2 
0292    50                        PUSH        AX 
0293    B8 28 01                  MOV         AX,offset L$86 
0296    50                        PUSH        AX 
0297    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
029A    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
029D    89 F8                     MOV         AX,DI 
029F    E8 00 00                  CALL        bool far HasCommandLineArg( int, char far * far *, char const far * ) 
02A2    84 C0                     TEST        AL,AL 
02A4    74 08                     JE          L$35 
02A6    8E DA                     MOV         DS,DX 
02A8    89 F3                     MOV         BX,SI 
02AA    C6 47 15 01               MOV         byte ptr 0x15[BX],0x01 
02AE                          L$35:
02AE    85 D2                     TEST        DX,DX 
02B0    75 04                     JNE         L$36 
02B2    85 F6                     TEST        SI,SI 
02B4    74 34                     JE          L$38 
02B6                          L$36:
02B6    B8 00 00                  MOV         AX,Platform_DATA2 
02B9    50                        PUSH        AX 
02BA    B8 50 01                  MOV         AX,offset L$87 
02BD    50                        PUSH        AX 
02BE    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
02C1    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
02C4    89 F8                     MOV         AX,DI 
02C6    E8 00 00                  CALL        bool far HasCommandLineArg( int, char far * far *, char const far * ) 
02C9    84 C0                     TEST        AL,AL 
02CB    75 17                     JNE         L$37 
02CD    B8 00 00                  MOV         AX,Platform_DATA2 
02D0    50                        PUSH        AX 
02D1    B8 59 01                  MOV         AX,offset L$88 
02D4    50                        PUSH        AX 
02D5    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
02D8    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
02DB    89 F8                     MOV         AX,DI 
02DD    E8 00 00                  CALL        bool far HasCommandLineArg( int, char far * far *, char const far * ) 
02E0    84 C0                     TEST        AL,AL 
02E2    74 06                     JE          L$38 
02E4                          L$37:
02E4    8E DA                     MOV         DS,DX 
02E6    C6 44 17 01               MOV         byte ptr 0x17[SI],0x01 
02EA                          L$38:
02EA    36 89 36 00 00            MOV         word ptr SS:NetworkDriver far * far Platform::network,SI 
02EF    36 89 16 02 00            MOV         word ptr SS:NetworkDriver far * far Platform::network+0x2,DX 
02F4    85 D2                     TEST        DX,DX 
02F6    75 04                     JNE         L$39 
02F8    85 F6                     TEST        SI,SI 
02FA    74 0A                     JE          L$40 
02FC                          L$39:
02FC    8E DA                     MOV         DS,DX 
02FE    C5 1C                     LDS         BX,dword ptr [SI] 
0300    89 F0                     MOV         AX,SI 
0302    FF 1F                     CALL        dword ptr [BX] 
0304    EB 0F                     JMP         L$41 
0306                          L$40:
0306    B8 00 00                  MOV         AX,Platform_DATA2 
0309    50                        PUSH        AX 
030A    B8 C0 01                  MOV         AX,offset L$89 
030D    50                        PUSH        AX 
030E    0E                        PUSH        CS 
030F    E8 00 00                  CALL        void far Platform::FatalError( char const far *, ... ) 
0312    83 C4 04                  ADD         SP,0x0004 
0315                          L$41:
0315    31 C0                     XOR         AX,AX 
0317    89 46 FC                  MOV         word ptr -0x4[BP],AX 
031A    89 46 FE                  MOV         word ptr -0x2[BP],AX 
031D    C7 46 EC 01 00            MOV         word ptr -0x14[BP],0x0001 
0322    EB 03                     JMP         L$43 
0324                          L$42:
0324    FF 46 EC                  INC         word ptr -0x14[BP] 
0327                          L$43:
0327    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
032A    39 C7                     CMP         DI,AX 
032C    7E 63                     JLE         L$44 
032E    D1 E0                     SHL         AX,0x01 
0330    D1 E0                     SHL         AX,0x01 
0332    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
0335    89 5E F4                  MOV         word ptr -0xc[BP],BX 
0338    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
033B    01 C6                     ADD         SI,AX 
033D    8E DB                     MOV         DS,BX 
033F    8B 04                     MOV         AX,word ptr [SI] 
0341    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
0344    BB E0 01                  MOV         BX,offset L$90 
0347    B9 00 00                  MOV         CX,Platform_DATA2 
034A    9A 00 00 00 00            CALL        strstr_ 
034F    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
0352    8B 1C                     MOV         BX,word ptr [SI] 
0354    8B 4C 02                  MOV         CX,word ptr 0x2[SI] 
0357    39 CA                     CMP         DX,CX 
0359    75 C9                     JNE         L$42 
035B    39 D8                     CMP         AX,BX 
035D    75 C5                     JNE         L$42 
035F    8E D9                     MOV         DS,CX 
0361    8A 47 07                  MOV         AL,byte ptr 0x7[BX] 
0364    30 E4                     XOR         AH,AH 
0366    9A 00 00 00 00            CALL        tolower_ 
036B    89 C3                     MOV         BX,AX 
036D    83 EB 61                  SUB         BX,0x0061 
0370    85 DB                     TEST        BX,BX 
0372    7C 1D                     JL          L$44 
0374    9A 00 00 00 00            CALL        int far GetNumVideoModes() 
0379    39 C3                     CMP         BX,AX 
037B    7D 14                     JGE         L$44 
037D    89 D8                     MOV         AX,BX 
037F    BB 1A 00                  MOV         BX,0x001a 
0382    F7 EB                     IMUL        BX 
0384    C7 46 FE 00 00            MOV         word ptr -0x2[BP],seg VideoModeInfo far VideoModeList[] 
0389    BB 00 00                  MOV         BX,offset VideoModeInfo far VideoModeList[] 
038C    01 C3                     ADD         BX,AX 
038E    89 5E FC                  MOV         word ptr -0x4[BP],BX 
0391                          L$44:
0391    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
0395    75 14                     JNE         L$45 
0397    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
039B    75 0E                     JNE         L$45 
039D    E8 00 00                  CALL        int far AutoDetectVideoMode() 
03A0    9A 00 00 00 00            CALL        VideoModeInfo far * far ShowVideoModePicker( int ) 
03A5    89 46 FC                  MOV         word ptr -0x4[BP],AX 
03A8    89 56 FE                  MOV         word ptr -0x2[BP],DX 
03AB                          L$45:
03AB    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
03AF    75 0B                     JNE         L$46 
03B1    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
03B5    75 05                     JNE         L$46 
03B7    30 C0                     XOR         AL,AL 
03B9    E9 72 01                  JMP         L$68 
03BC                          L$46:
03BC    81 7E FE 00 00            CMP         word ptr -0x2[BP],seg VideoModeInfo far VideoModeList[] 
03C1    75 07                     JNE         L$47 
03C3    81 7E FC 52 01            CMP         word ptr -0x4[BP],offset VideoModeInfo far VideoModeList[]+0x152 
03C8    74 0E                     JE          L$48 
03CA                          L$47:
03CA    81 7E FE 00 00            CMP         word ptr -0x2[BP],seg VideoModeInfo far VideoModeList[] 
03CF    75 0D                     JNE         L$49 
03D1    81 7E FC 1A 00            CMP         word ptr -0x4[BP],offset VideoModeInfo far VideoModeList[]+0x1a 
03D6    75 06                     JNE         L$49 
03D8                          L$48:
03D8    36 80 0E 00 00 04         OR          byte ptr SS:AppConfig far App::config,0x04 
03DE                          L$49:
03DE    C5 5E FC                  LDS         BX,dword ptr -0x4[BP] 
03E1    83 7F 04 00               CMP         word ptr 0x4[BX],0x0000 
03E5    75 1B                     JNE         L$52 
03E7    B8 18 00                  MOV         AX,0x0018 
03EA    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
03EF    85 D2                     TEST        DX,DX 
03F1    75 04                     JNE         L$50 
03F3    85 C0                     TEST        AX,AX 
03F5    74 05                     JE          L$51 
03F7                          L$50:
03F7    9A 00 00 00 00            CALL        far HerculesDriver::HerculesDriver() 
03FC                          L$51:
03FC    89 C3                     MOV         BX,AX 
03FE    89 D0                     MOV         AX,DX 
0400    EB 19                     JMP         L$55 
0402                          L$52:
0402    B8 1A 00                  MOV         AX,0x001a 
0405    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
040A    85 D2                     TEST        DX,DX 
040C    75 04                     JNE         L$53 
040E    85 C0                     TEST        AX,AX 
0410    74 05                     JE          L$54 
0412                          L$53:
0412    9A 00 00 00 00            CALL        far BIOSVideoDriver::BIOSVideoDriver() 
0417                          L$54:
0417    89 C3                     MOV         BX,AX 
0419    89 D0                     MOV         AX,DX 
041B                          L$55:
041B    36 89 1E 00 00            MOV         word ptr SS:VideoDriver far * far Platform::video,BX 
0420    36 A3 02 00               MOV         word ptr SS:VideoDriver far * far Platform::video+0x2,AX 
0424    36 8B 1E 00 00            MOV         BX,word ptr SS:VideoDriver far * far Platform::video 
0429    36 A1 02 00               MOV         AX,word ptr SS:VideoDriver far * far Platform::video+0x2 
042D    85 C0                     TEST        AX,AX 
042F    75 13                     JNE         L$56 
0431    85 DB                     TEST        BX,BX 
0433    75 0F                     JNE         L$56 
0435    B8 00 00                  MOV         AX,Platform_DATA2 
0438    50                        PUSH        AX 
0439    B8 84 02                  MOV         AX,offset L$91 
043C    50                        PUSH        AX 
043D    0E                        PUSH        CS 
043E    E8 00 00                  CALL        void far Platform::FatalError( char const far *, ... ) 
0441    83 C4 04                  ADD         SP,0x0004 
0444                          L$56:
0444    36 C5 36 00 00            LDS         SI,dword ptr SS:VideoDriver far * far Platform::video 
0449    8B 5C 14                  MOV         BX,word ptr 0x14[SI] 
044C    89 5E EA                  MOV         word ptr -0x16[BP],BX 
044F    8E 44 16                  MOV         ES,word ptr 0x16[SI] 
0452    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0455    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
0458    89 F0                     MOV         AX,SI 
045A    8C DA                     MOV         DX,DS 
045C    8B 76 EA                  MOV         SI,word ptr -0x16[BP] 
045F    26 FF 1C                  CALL        dword ptr ES:[SI] 
0462    B8 2C 00                  MOV         AX,0x002c 
0465    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
046A    89 D3                     MOV         BX,DX 
046C    85 D2                     TEST        DX,DX 
046E    75 04                     JNE         L$57 
0470    85 C0                     TEST        AX,AX 
0472    74 10                     JE          L$58 
0474                          L$57:
0474    9A 00 00 00 00            CALL        far DOSInputDriver::DOSInputDriver() 
0479    89 C3                     MOV         BX,AX 
047B    89 D0                     MOV         AX,DX 
047D    89 DA                     MOV         DX,BX 
047F    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0482    EB 05                     JMP         L$59 
0484                          L$58:
0484    89 C2                     MOV         DX,AX 
0486    89 5E F2                  MOV         word ptr -0xe[BP],BX 
0489                          L$59:
0489    89 D6                     MOV         SI,DX 
048B    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
048E    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0491    85 C0                     TEST        AX,AX 
0493    75 04                     JNE         L$60 
0495    85 D2                     TEST        DX,DX 
0497    74 21                     JE          L$61 
0499                          L$60:
0499    B8 00 00                  MOV         AX,Platform_DATA2 
049C    50                        PUSH        AX 
049D    B8 D3 02                  MOV         AX,offset L$92 
04A0    50                        PUSH        AX 
04A1    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
04A4    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
04A7    89 F8                     MOV         AX,DI 
04A9    E8 00 00                  CALL        bool far HasCommandLineArg( int, char far * far *, char const far * ) 
04AC    84 C0                     TEST        AL,AL 
04AE    74 0A                     JE          L$61 
04B0    89 D0                     MOV         AX,DX 
04B2    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
04B5    9A 00 00 00 00            CALL        void far DOSInputDriver::DisableMouse() 
04BA                          L$61:
04BA    83 7E F6 00               CMP         word ptr -0xa[BP],0x0000 
04BE    75 04                     JNE         L$62 
04C0    85 F6                     TEST        SI,SI 
04C2    74 38                     JE          L$64 
04C4                          L$62:
04C4    B8 00 00                  MOV         AX,Platform_DATA2 
04C7    50                        PUSH        AX 
04C8    B8 DC 02                  MOV         AX,offset L$93 
04CB    50                        PUSH        AX 
04CC    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
04CF    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
04D2    89 F8                     MOV         AX,DI 
04D4    E8 00 00                  CALL        bool far HasCommandLineArg( int, char far * far *, char const far * ) 
04D7    84 C0                     TEST        AL,AL 
04D9    75 17                     JNE         L$63 
04DB    B8 00 00                  MOV         AX,Platform_DATA2 
04DE    50                        PUSH        AX 
04DF    B8 E7 02                  MOV         AX,offset L$94 
04E2    50                        PUSH        AX 
04E3    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
04E6    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
04E9    89 F8                     MOV         AX,DI 
04EB    E8 00 00                  CALL        bool far HasCommandLineArg( int, char far * far *, char const far * ) 
04EE    84 C0                     TEST        AL,AL 
04F0    74 0A                     JE          L$64 
04F2                          L$63:
04F2    89 F0                     MOV         AX,SI 
04F4    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
04F7    9A 00 00 00 00            CALL        void far DOSInputDriver::DisableMouseReset() 
04FC                          L$64:
04FC    36 89 36 00 00            MOV         word ptr SS:InputDriver far * far Platform::input,SI 
0501    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
0504    36 A3 02 00               MOV         word ptr SS:InputDriver far * far Platform::input+0x2,AX 
0508    85 C0                     TEST        AX,AX 
050A    75 04                     JNE         L$65 
050C    85 F6                     TEST        SI,SI 
050E    74 0D                     JE          L$66 
0510                          L$65:
0510    8E D8                     MOV         DS,AX 
0512    C5 1C                     LDS         BX,dword ptr [SI] 
0514    89 F0                     MOV         AX,SI 
0516    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
0519    FF 1F                     CALL        dword ptr [BX] 
051B    EB 0F                     JMP         L$67 
051D                          L$66:
051D    B8 00 00                  MOV         AX,Platform_DATA2 
0520    50                        PUSH        AX 
0521    B8 20 03                  MOV         AX,offset L$95 
0524    50                        PUSH        AX 
0525    0E                        PUSH        CS 
0526    E8 00 00                  CALL        void far Platform::FatalError( char const far *, ... ) 
0529    83 C4 04                  ADD         SP,0x0004 
052C                          L$67:
052C    B0 01                     MOV         AL,0x01 
052E                          L$68:
052E    89 EC                     MOV         SP,BP 
0530    5D                        POP         BP 
0531    5F                        POP         DI 
0532    5E                        POP         SI 
0533    5A                        POP         DX 
0534    CB                        RETF        

Routine Size: 821 bytes,    Routine Base: Platform_TEXT + 0200

0535                          void far Platform::Update():
0535    53                        PUSH        BX 
0536    52                        PUSH        DX 
0537    56                        PUSH        SI 
0538    36 8B 1E 00 00            MOV         BX,word ptr SS:NetworkDriver far * far Platform::network 
053D    36 8B 16 02 00            MOV         DX,word ptr SS:NetworkDriver far * far Platform::network+0x2 
0542    85 D2                     TEST        DX,DX 
0544    75 04                     JNE         L$69 
0546    85 DB                     TEST        BX,BX 
0548    74 09                     JE          L$70 
054A                          L$69:
054A    8E DA                     MOV         DS,DX 
054C    C5 37                     LDS         SI,dword ptr [BX] 
054E    89 D8                     MOV         AX,BX 
0550    FF 5C 08                  CALL        dword ptr 0x8[SI] 
0553                          L$70:
0553    36 8B 1E 00 00            MOV         BX,word ptr SS:InputDriver far * far Platform::input 
0558    36 8B 16 02 00            MOV         DX,word ptr SS:InputDriver far * far Platform::input+0x2 
055D    85 D2                     TEST        DX,DX 
055F    75 04                     JNE         L$71 
0561    85 DB                     TEST        BX,BX 
0563    74 09                     JE          L$72 
0565                          L$71:
0565    8E DA                     MOV         DS,DX 
0567    C5 37                     LDS         SI,dword ptr [BX] 
0569    89 D8                     MOV         AX,BX 
056B    FF 5C 08                  CALL        dword ptr 0x8[SI] 
056E                          L$72:
056E    5E                        POP         SI 
056F    5A                        POP         DX 
0570    5B                        POP         BX 
0571    CB                        RETF        

Routine Size: 61 bytes,    Routine Base: Platform_TEXT + 0535

0572                          void far Platform::FatalError( char const far *, ... ):
0572    53                        PUSH        BX 
0573    51                        PUSH        CX 
0574    52                        PUSH        DX 
0575    55                        PUSH        BP 
0576    89 E5                     MOV         BP,SP 
0578    50                        PUSH        AX 
0579    50                        PUSH        AX 
057A    E8 00 00                  CALL        void far ShutdownDOSPlatformDevices() 
057D    8D 56 10                  LEA         DX,0x10[BP] 
0580    89 56 FC                  MOV         word ptr -0x4[BP],DX 
0583    8C 56 FE                  MOV         word ptr -0x2[BP],SS 
0586    8D 56 FC                  LEA         DX,-0x4[BP] 
0589    16                        PUSH        SS 
058A    52                        PUSH        DX 
058B    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
058E    8B 4E 0E                  MOV         CX,word ptr 0xe[BP] 
0591    B8 24 00                  MOV         AX,offset ___iob+0x24 
0594    8C D2                     MOV         DX,SS 
0596    9A 00 00 00 00            CALL        vfprintf_ 
059B    B8 00 00                  MOV         AX,Platform_DATA2 
059E    50                        PUSH        AX 
059F    B8 AC 03                  MOV         AX,offset L$96 
05A2    50                        PUSH        AX 
05A3    9A 00 00 00 00            CALL        printf_ 
05A8    83 C4 04                  ADD         SP,0x0004 
05AB    31 C0                     XOR         AX,AX 
05AD    89 46 FC                  MOV         word ptr -0x4[BP],AX 
05B0    89 46 FE                  MOV         word ptr -0x2[BP],AX 
05B3    B8 01 00                  MOV         AX,0x0001 
05B6    9A 00 00 00 00            CALL        exit_ 
05BB    89 EC                     MOV         SP,BP 
05BD    5D                        POP         BP 
05BE    5A                        POP         DX 
05BF    59                        POP         CX 
05C0    5B                        POP         BX 
05C1    CB                        RETF        

Routine Size: 80 bytes,    Routine Base: Platform_TEXT + 0572

No disassembly errors

List of external references

SYMBOL
-------
___iob			0592 
AppConfig far App::config
			03DB 
atexit_			0220 
bool far HasCommandLineArg( int, char far * far *, char const far * )
			023B 02A0 02C7 02DE 04AA 04D5 04EC 
bool far platformExitCleanupRegistered
			0214 0227 
bool far platformShutdownStarted
			0008 0012 
exit_			05B7 
far BIOSVideoDriver::BIOSVideoDriver()
			0413 
far DOSInputDriver::DOSInputDriver()
			0475 
far DOSNetworkDriver::DOSNetworkDriver()
			0277 
far HerculesDriver::HerculesDriver()
			03F8 
far NetworkDriver::NetworkDriver()
			0252 
InputDriver far * far Platform::input
			0030 0034 0084 0088 04FF 0506 0556 055B 
int far AutoDetectVideoMode()
			039E 
int far GetNumVideoModes()
			0375 
int86_			00B7 00F2 0119 
MemBlockAllocator far MemoryManager::pageBlockAllocator
			0048 
NetworkDriver far * far Platform::network
			0017 001B 008C 0090 025D 0261 02ED 02F2 053B 0540 
printf_			05A4 
stricmp_		01E9 
strstr_			034B 
tolower_		0367 
vfprintf_		0597 
VideoDriver far * far Platform::video
			0053 0057 006D 0071 007C 0080 041E 0422 0427 042B 0447 
VideoModeInfo far * far ShowVideoModePicker( int )
			03A1 
VideoModeInfo far VideoModeList[]
			0387 038A 03BF 03C6 03CD 03D4 
void far * far operator new( int unsigned )
			0245 026A 03EB 0406 0466 
void far DOSInputDriver::DisableMouse()
			04B6 
void far DOSInputDriver::DisableMouseReset()
			04F8 
void far MemBlockAllocator::Shutdown()
			004D 
void far operator delete( void far * )
			0074 
void far Platform::FatalError( char const far *, ... )
			0310 043F 0527 
void far PlatformExitCleanup()
			021A 021D 
void far ShutdownDOSPlatformDevices()
			0098 057B 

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
0000    42 4F 4F 54 20 64 6F 73 20 70 6C 61 74 66 6F 72 BOOT dos platfor
0010    6D 20 63 6C 65 61 6E 75 70 20 62 65 67 69 6E 00 m cleanup begin.
0020    42 4F 4F 54 20 6E 65 74 20 73 68 75 74 64 6F 77 BOOT net shutdow
0030    6E 20 62 65 67 69 6E 00 42 4F 4F 54 20 6E 65 74 n begin.BOOT net
0040    20 73 68 75 74 64 6F 77 6E 20 64 6F 6E 65 00 42  shutdown done.B
0050    4F 4F 54 20 69 6E 70 75 74 20 73 68 75 74 64 6F OOT input shutdo
0060    77 6E 20 62 65 67 69 6E 00 42 4F 4F 54 20 69 6E wn begin.BOOT in
0070    70 75 74 20 73 68 75 74 64 6F 77 6E 20 64 6F 6E put shutdown don
0080    65 00 42 4F 4F 54 20 76 69 64 65 6F 20 73 68 75 e.BOOT video shu
0090    74 64 6F 77 6E 20 62 65 67 69 6E 00 42 4F 4F 54 tdown begin.BOOT
00A0    20 76 69 64 65 6F 20 73 68 75 74 64 6F 77 6E 20  video shutdown 
00B0    64 6F 6E 65 00 42 4F 4F 54 20 64 6F 73 20 70 6C done.BOOT dos pl
00C0    61 74 66 6F 72 6D 20 63 6C 65 61 6E 75 70 20 64 atform cleanup d
00D0    6F 6E 65 00 42 4F 4F 54 20 64 6F 73 20 70 6C 61 one.BOOT dos pla
00E0    74 66 6F 72 6D 20 69 6E 69 74 20 62 65 67 69 6E tform init begin
00F0    00                                              .
00F1                          L$85:
00F1    2D 6E 6F 6E 65 74 00 42 4F 4F 54 20 6E 65 74 20 -nonet.BOOT net 
0101    73 6B 69 70 70 65 64 20 62 79 20 2D 6E 6F 6E 65 skipped by -none
0111    74 00 42 4F 4F 54 20 6E 65 74 20 61 6C 6C 6F 63 t.BOOT net alloc
0121    20 62 65 67 69 6E 00                             begin.
0128                          L$86:
0128    2D 6E 65 74 6C 65 67 61 63 79 00 42 4F 4F 54 20 -netlegacy.BOOT 
0138    6E 65 74 20 6C 65 67 61 63 79 20 70 75 6D 70 20 net legacy pump 
0148    65 6E 61 62 6C 65 64 00                         enabled.
0150                          L$87:
0150    2D 64 6E 73 73 61 66 65 00                      -dnssafe.
0159                          L$88:
0159    2D 64 6E 73 63 6F 6E 73 65 72 76 61 74 69 76 65 -dnsconservative
0169    00 42 4F 4F 54 20 6E 65 74 20 63 6F 6E 73 65 72 .BOOT net conser
0179    76 61 74 69 76 65 20 64 6E 73 20 65 6E 61 62 6C vative dns enabl
0189    65 64 00 42 4F 4F 54 20 6E 65 74 20 69 6E 69 74 ed.BOOT net init
0199    20 62 65 67 69 6E 00 42 4F 4F 54 20 6E 65 74 20  begin.BOOT net 
01A9    69 6E 69 74 20 64 6F 6E 65 20 63 6F 6E 6E 65 63 init done connec
01B9    74 65 64 3D 25 64 00                            ted=%d.
01C0                          L$89:
01C0    43 6F 75 6C 64 20 6E 6F 74 20 63 72 65 61 74 65 Could not create
01D0    20 6E 65 74 77 6F 72 6B 20 64 72 69 76 65 72 00  network driver.
01E0                          L$90:
01E0    2D 76 69 64 65 6F 3D 00 42 4F 4F 54 20 76 69 64 -video=.BOOT vid
01F0    65 6F 20 70 69 63 6B 65 72 20 62 65 67 69 6E 00 eo picker begin.
0200    42 4F 4F 54 20 76 69 64 65 6F 20 61 75 74 6F 64 BOOT video autod
0210    65 74 65 63 74 20 73 75 67 67 65 73 74 65 64 3D etect suggested=
0220    25 64 00 42 4F 4F 54 20 76 69 64 65 6F 20 70 69 %d.BOOT video pi
0230    63 6B 65 72 20 64 6F 6E 65 20 6D 6F 64 65 3D 25 cker done mode=%
0240    70 00 42 4F 4F 54 20 76 69 64 65 6F 20 70 69 63 p.BOOT video pic
0250    6B 65 72 20 63 61 6E 63 65 6C 6C 65 64 00 42 4F ker cancelled.BO
0260    4F 54 20 76 69 64 65 6F 20 64 72 69 76 65 72 20 OT video driver 
0270    61 6C 6C 6F 63 20 62 65 67 69 6E 20 62 69 6F 73 alloc begin bios
0280    3D 25 75 00                                     =%u.
0284                          L$91:
0284    43 6F 75 6C 64 20 6E 6F 74 20 63 72 65 61 74 65 Could not create
0294    20 76 69 64 65 6F 20 64 72 69 76 65 72 00 42 4F  video driver.BO
02A4    4F 54 20 76 69 64 65 6F 20 69 6E 69 74 20 62 65 OT video init be
02B4    67 69 6E 00 42 4F 4F 54 20 76 69 64 65 6F 20 69 gin.BOOT video i
02C4    6E 69 74 20 64 6F 6E 65 20 25 64 78 25 64 00    nit done %dx%d.
02D3                          L$92:
02D3    2D 6E 6F 6D 6F 75 73 65 00                      -nomouse.
02DC                          L$93:
02DC    2D 6D 6F 75 73 65 73 61 66 65 00                -mousesafe.
02E7                          L$94:
02E7    2D 6E 6F 6D 6F 75 73 65 72 65 73 65 74 00 42 4F -nomousereset.BO
02F7    4F 54 20 69 6E 70 75 74 20 69 6E 69 74 20 62 65 OT input init be
0307    67 69 6E 00 42 4F 4F 54 20 69 6E 70 75 74 20 69 gin.BOOT input i
0317    6E 69 74 20 64 6F 6E 65 00                      nit done.
0320                          L$95:
0320    43 6F 75 6C 64 20 6E 6F 74 20 63 72 65 61 74 65 Could not create
0330    20 69 6E 70 75 74 20 64 72 69 76 65 72 00 42 4F  input driver.BO
0340    4F 54 20 64 6F 73 20 70 6C 61 74 66 6F 72 6D 20 OT dos platform 
0350    69 6E 69 74 20 64 6F 6E 65 00 42 4F 4F 54 20 64 init done.BOOT d
0360    6F 73 20 70 6C 61 74 66 6F 72 6D 20 73 68 75 74 os platform shut
0370    64 6F 77 6E 20 62 65 67 69 6E 00 42 4F 4F 54 20 down begin.BOOT 
0380    64 6F 73 20 70 6C 61 74 66 6F 72 6D 20 73 68 75 dos platform shu
0390    74 64 6F 77 6E 20 64 6F 6E 65 00 42 4F 4F 54 20 tdown done.BOOT 
03A0    66 61 74 61 6C 20 62 65 67 69 6E 00             fatal begin.
03AC                          L$96:
03AC    0A 00 42 4F 4F 54 20 66 61 74 61 6C 20 65 78 69 ..BOOT fatal exi
03BC    74 00                                           t.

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
0012    75 04                     JNE         L$97 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$98 
0018                          L$97:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$99 
0026                          L$98:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$99:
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
0012    75 04                     JNE         L$100 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$101 
0018                          L$100:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$102 
0026                          L$101:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$102:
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
			Platform_TEXT		00000200
InputDriver far * far Platform::input
			_BSS			00000004
NetworkDriver far * far Platform::network
			_BSS			00000008
VideoDriver far * far Platform::video
			_BSS			00000000
void far Platform::FatalError( char const far *, ... )
			Platform_TEXT		00000572
void far Platform::Shutdown()
			Platform_TEXT		00000097
void far Platform::Update()
			Platform_TEXT		00000535
