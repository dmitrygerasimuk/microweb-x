Module: F:\DOS\MICROWEB\dev\lib\mTCP\TCPLIB\utils.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: utils_TEXT PARA USE16 00001154 bytes
0000                          void far Utils::dumpBytes( __iobuf far *, char unsigned far *, int unsigned ):
0000    56                        PUSH        SI 
0001    57                        PUSH        DI 
0002    55                        PUSH        BP 
0003    89 E5                     MOV         BP,SP 
0005    83 EC 02                  SUB         SP,0x0002 
0008    50                        PUSH        AX 
0009    52                        PUSH        DX 
000A    53                        PUSH        BX 
000B    51                        PUSH        CX 
000C    36 C6 06 00 00 00         MOV         byte ptr SS:char far dumpBytesBuffer[],0x00 
0012    B0 20                     MOV         AL,0x20 
0014    36 A2 30 00               MOV         byte ptr SS:char far dumpBytesBuffer[]+0x30,AL 
0018    36 A2 31 00               MOV         byte ptr SS:char far dumpBytesBuffer[]+0x31,AL 
001C    31 DB                     XOR         BX,BX 
001E    BE 32 00                  MOV         SI,0x0032 
0021    89 5E FE                  MOV         word ptr -0x2[BP],BX 
0024                          L$1:
0024    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
0027    3B 46 0A                  CMP         AX,word ptr 0xa[BP] 
002A    73 63                     JAE         L$4 
002C    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
002F    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
0032    01 C7                     ADD         DI,AX 
0034    8A 05                     MOV         AL,byte ptr [DI] 
0036    3C 1F                     CMP         AL,0x1f 
0038    76 50                     JBE         L$3 
003A    3C 7F                     CMP         AL,0x7f 
003C    73 4C                     JAE         L$3 
003E    30 E4                     XOR         AH,AH 
0040                          L$2:
0040    36 88 84 00 00            MOV         byte ptr SS:char far dumpBytesBuffer[][SI],AL 
0045    46                        INC         SI 
0046    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0049    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
004C    03 56 FE                  ADD         DX,word ptr -0x2[BP] 
004F    89 D7                     MOV         DI,DX 
0051    8A 05                     MOV         AL,byte ptr [DI] 
0053    30 E4                     XOR         AH,AH 
0055    B1 04                     MOV         CL,0x04 
0057    89 C7                     MOV         DI,AX 
0059    D3 FF                     SAR         DI,CL 
005B    36 8A 85 00 00            MOV         AL,byte ptr SS:char const far hexDigits[][DI] 
0060    36 88 87 00 00            MOV         byte ptr SS:char far dumpBytesBuffer[][BX],AL 
0065    43                        INC         BX 
0066    89 D7                     MOV         DI,DX 
0068    8A 05                     MOV         AL,byte ptr [DI] 
006A    24 0F                     AND         AL,0x0f 
006C    89 C7                     MOV         DI,AX 
006E    36 8A 85 00 00            MOV         AL,byte ptr SS:char const far hexDigits[][DI] 
0073    36 88 87 00 00            MOV         byte ptr SS:char far dumpBytesBuffer[][BX],AL 
0078    43                        INC         BX 
0079    36 C6 87 00 00 20         MOV         byte ptr SS:char far dumpBytesBuffer[][BX],0x20 
007F    43                        INC         BX 
0080    83 FE 42                  CMP         SI,0x0042 
0083    74 0C                     JE          L$5 
0085    FF 46 FE                  INC         word ptr -0x2[BP] 
0088    EB 9A                     JMP         L$1 
008A                          L$3:
008A    B8 2E 00                  MOV         AX,0x002e 
008D    EB B1                     JMP         L$2 
008F                          L$4:
008F    EB 27                     JMP         L$6 
0091                          L$5:
0091    36 C6 84 00 00 0A         MOV         byte ptr SS:char far dumpBytesBuffer[][SI],0x0a 
0097    46                        INC         SI 
0098    36 88 A4 00 00            MOV         byte ptr SS:char far dumpBytesBuffer[][SI],AH 
009D    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
00A0    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
00A3    B8 00 00                  MOV         AX,offset char far dumpBytesBuffer[] 
00A6    8C D2                     MOV         DX,SS 
00A8    9A 00 00 00 00            CALL        fputs_ 
00AD    31 DB                     XOR         BX,BX 
00AF    BE 32 00                  MOV         SI,0x0032 
00B2    FF 46 FE                  INC         word ptr -0x2[BP] 
00B5    E9 6C FF                  JMP         L$1 
00B8                          L$6:
00B8    85 DB                     TEST        BX,BX 
00BA    74 3A                     JE          L$10 
00BC                          L$7:
00BC    83 FB 30                  CMP         BX,0x0030 
00BF    7D 09                     JGE         L$8 
00C1    36 C6 87 00 00 20         MOV         byte ptr SS:char far dumpBytesBuffer[][BX],0x20 
00C7    43                        INC         BX 
00C8    EB F2                     JMP         L$7 
00CA                          L$8:
00CA    B0 0A                     MOV         AL,0x0a 
00CC    36 88 84 00 00            MOV         byte ptr SS:char far dumpBytesBuffer[][SI],AL 
00D1    46                        INC         SI 
00D2    36 88 84 00 00            MOV         byte ptr SS:char far dumpBytesBuffer[][SI],AL 
00D7    46                        INC         SI 
00D8    36 C6 84 00 00 00         MOV         byte ptr SS:char far dumpBytesBuffer[][SI],0x00 
00DE                          L$9:
00DE    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
00E1    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
00E4    B8 00 00                  MOV         AX,offset char far dumpBytesBuffer[] 
00E7    8C D2                     MOV         DX,SS 
00E9    9A 00 00 00 00            CALL        fputs_ 
00EE    89 EC                     MOV         SP,BP 
00F0    5D                        POP         BP 
00F1    5F                        POP         DI 
00F2    5E                        POP         SI 
00F3    CA 02 00                  RETF        0x0002 
00F6                          L$10:
00F6    36 C6 06 00 00 0A         MOV         byte ptr SS:char far dumpBytesBuffer[],0x0a 
00FC    36 88 3E 01 00            MOV         byte ptr SS:char far dumpBytesBuffer[]+0x1,BH 
0101    EB DB                     JMP         L$9 
0103    FC                        CLD         

Routine Size: 260 bytes,    Routine Base: utils_TEXT + 0000

0104                          bool far Utils::rtrim( char far * ):
0104    53                        PUSH        BX 
0105    51                        PUSH        CX 
0106    89 C1                     MOV         CX,AX 
0108    8E DA                     MOV         DS,DX 
010A    89 C3                     MOV         BX,AX 
010C                          L$11:
010C    8A 07                     MOV         AL,byte ptr [BX] 
010E    84 C0                     TEST        AL,AL 
0110    74 03                     JE          L$12 
0112    43                        INC         BX 
0113    EB F7                     JMP         L$11 
0115                          L$12:
0115    4B                        DEC         BX 
0116    39 CB                     CMP         BX,CX 
0118    72 11                     JB          L$14 
011A    80 3F 20                  CMP         byte ptr [BX],0x20 
011D    74 05                     JE          L$13 
011F    80 3F 09                  CMP         byte ptr [BX],0x09 
0122    75 07                     JNE         L$14 
0124                          L$13:
0124    C6 07 00                  MOV         byte ptr [BX],0x00 
0127    B0 01                     MOV         AL,0x01 
0129    EB EA                     JMP         L$12 
012B                          L$14:
012B    59                        POP         CX 
012C    5B                        POP         BX 
012D    CB                        RETF        

Routine Size: 42 bytes,    Routine Base: utils_TEXT + 0104

012E                          int far Utils::getLine( __iobuf far *, bool, char far *, int, int ):
012E    51                        PUSH        CX 
012F    56                        PUSH        SI 
0130    57                        PUSH        DI 
0131    55                        PUSH        BP 
0132    89 E5                     MOV         BP,SP 
0134    83 EC 02                  SUB         SP,0x0002 
0137    89 C6                     MOV         SI,AX 
0139    89 D1                     MOV         CX,DX 
013B    88 5E FE                  MOV         byte ptr -0x2[BP],BL 
013E    8B 7E 0C                  MOV         DI,word ptr 0xc[BP] 
0141    8B 5E 10                  MOV         BX,word ptr 0x10[BP] 
0144    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
0147    C6 05 00                  MOV         byte ptr [DI],0x00 
014A    52                        PUSH        DX 
014B    50                        PUSH        AX 
014C    89 F8                     MOV         AX,DI 
014E    8C DA                     MOV         DX,DS 
0150    9A 00 00 00 00            CALL        fgets_ 
0155    85 D2                     TEST        DX,DX 
0157    75 04                     JNE         L$15 
0159    85 C0                     TEST        AX,AX 
015B    74 0D                     JE          L$17 
015D                          L$15:
015D    89 FB                     MOV         BX,DI 
015F    8E 5E 0E                  MOV         DS,word ptr 0xe[BP] 
0162                          L$16:
0162    80 3F 00                  CMP         byte ptr [BX],0x00 
0165    74 4B                     JE          L$21 
0167    43                        INC         BX 
0168    EB F8                     JMP         L$16 
016A                          L$17:
016A    89 F0                     MOV         AX,SI 
016C    89 CA                     MOV         DX,CX 
016E    9A 00 00 00 00            CALL        feof_ 
0173    85 C0                     TEST        AX,AX 
0175    74 0B                     JE          L$20 
0177                          L$18:
0177    31 C0                     XOR         AX,AX 
0179                          L$19:
0179    89 EC                     MOV         SP,BP 
017B    5D                        POP         BP 
017C    5F                        POP         DI 
017D    5E                        POP         SI 
017E    59                        POP         CX 
017F    CA 08 00                  RETF        0x0008 
0182                          L$20:
0182    9A 00 00 00 00            CALL        __get_errno_ptr_ 
0187    89 C3                     MOV         BX,AX 
0189    8E DA                     MOV         DS,DX 
018B    8B 07                     MOV         AX,word ptr [BX] 
018D    85 C0                     TEST        AX,AX 
018F    74 E6                     JE          L$18 
0191    9A 00 00 00 00            CALL        strerror_ 
0196    52                        PUSH        DX 
0197    50                        PUSH        AX 
0198    B8 00 00                  MOV         AX,utils_DATA1 
019B    50                        PUSH        AX 
019C    B8 00 00                  MOV         AX,offset L$169 
019F    50                        PUSH        AX 
01A0    16                        PUSH        SS 
01A1    B8 24 00                  MOV         AX,offset ___iob+0x24 
01A4    50                        PUSH        AX 
01A5    9A 00 00 00 00            CALL        fprintf_ 
01AA    83 C4 0C                  ADD         SP,0x000c 
01AD    B8 FF FF                  MOV         AX,0xffff 
01B0    EB C7                     JMP         L$19 
01B2                          L$21:
01B2    4B                        DEC         BX 
01B3    80 3F 0A                  CMP         byte ptr [BX],0x0a 
01B6    75 14                     JNE         L$22 
01B8    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
01BC    74 B9                     JE          L$18 
01BE    C6 07 00                  MOV         byte ptr [BX],0x00 
01C1    31 C0                     XOR         AX,AX 
01C3    89 EC                     MOV         SP,BP 
01C5    5D                        POP         BP 
01C6    5F                        POP         DI 
01C7    5E                        POP         SI 
01C8    59                        POP         CX 
01C9    CA 08 00                  RETF        0x0008 
01CC                          L$22:
01CC    FF 76 12                  PUSH        word ptr 0x12[BP] 
01CF    B8 00 00                  MOV         AX,utils_DATA1 
01D2    50                        PUSH        AX 
01D3    B8 22 00                  MOV         AX,offset L$170 
01D6    50                        PUSH        AX 
01D7    16                        PUSH        SS 
01D8    B8 24 00                  MOV         AX,offset ___iob+0x24 
01DB    50                        PUSH        AX 
01DC    9A 00 00 00 00            CALL        fprintf_ 
01E1    83 C4 0A                  ADD         SP,0x000a 
01E4    B8 FF FF                  MOV         AX,0xffff 
01E7    89 EC                     MOV         SP,BP 
01E9    5D                        POP         BP 
01EA    5F                        POP         DI 
01EB    5E                        POP         SI 
01EC    59                        POP         CX 
01ED    CA 08 00                  RETF        0x0008 

Routine Size: 194 bytes,    Routine Base: utils_TEXT + 012E

01F0                          char signed far Utils::parseEnv():
01F0    53                        PUSH        BX 
01F1    51                        PUSH        CX 
01F2    52                        PUSH        DX 
01F3    56                        PUSH        SI 
01F4    57                        PUSH        DI 
01F5    55                        PUSH        BP 
01F6    89 E5                     MOV         BP,SP 
01F8    83 EC 2C                  SUB         SP,0x002c 
01FB    B8 56 00                  MOV         AX,offset L$171 
01FE    BA 00 00                  MOV         DX,utils_DATA1 
0201    9A 00 00 00 00            CALL        getenv_ 
0206    36 A3 00 00               MOV         word ptr SS:char far * far Utils::CfgFilenamePtr,AX 
020A    36 89 16 02 00            MOV         word ptr SS:char far * far Utils::CfgFilenamePtr+0x2,DX 
020F    85 D2                     TEST        DX,DX 
0211    75 07                     JNE         L$23 
0213    85 C0                     TEST        AX,AX 
0215    75 03                     JNE         L$23 
0217    E9 84 01                  JMP         L$43 
021A                          L$23:
021A    BB 80 00                  MOV         BX,offset L$173 
021D    B9 00 00                  MOV         CX,utils_DATA1 
0220    9A 00 00 00 00            CALL        fopen_ 
0225    89 46 EC                  MOV         word ptr -0x14[BP],AX 
0228    89 56 F0                  MOV         word ptr -0x10[BP],DX 
022B    85 D2                     TEST        DX,DX 
022D    75 07                     JNE         L$24 
022F    85 C0                     TEST        AX,AX 
0231    75 03                     JNE         L$24 
0233    E9 84 01                  JMP         L$45 
0236                          L$24:
0236    31 C0                     XOR         AX,AX 
0238    89 46 D4                  MOV         word ptr -0x2c[BP],AX 
023B    89 46 D6                  MOV         word ptr -0x2a[BP],AX 
023E    89 46 D8                  MOV         word ptr -0x28[BP],AX 
0241    89 46 DA                  MOV         word ptr -0x26[BP],AX 
0244    C7 46 DC 10 0E            MOV         word ptr -0x24[BP],0x0e10 
0249    89 46 DE                  MOV         word ptr -0x22[BP],AX 
024C    31 FF                     XOR         DI,DI 
024E    31 F6                     XOR         SI,SI 
0250    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0253    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
0256    89 46 F2                  MOV         word ptr -0xe[BP],AX 
0259                          L$25:
0259    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
025C    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
025F    9A 00 00 00 00            CALL        feof_ 
0264    85 C0                     TEST        AX,AX 
0266    75 34                     JNE         L$27 
0268    85 F6                     TEST        SI,SI 
026A    75 30                     JNE         L$27 
026C    85 FF                     TEST        DI,DI 
026E    75 2C                     JNE         L$27 
0270    FF 46 F2                  INC         word ptr -0xe[BP] 
0273    FF 76 F2                  PUSH        word ptr -0xe[BP] 
0276    B8 A0 00                  MOV         AX,0x00a0 
0279    50                        PUSH        AX 
027A    16                        PUSH        SS 
027B    B8 00 00                  MOV         AX,offset char far Utils::lineBuffer[] 
027E    50                        PUSH        AX 
027F    BB 01 00                  MOV         BX,0x0001 
0282    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
0285    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
0288    0E                        PUSH        CS 
0289    E8 00 00                  CALL        int far Utils::getLine( __iobuf far *, bool, char far *, int, int ) 
028C    85 C0                     TEST        AX,AX 
028E    74 02                     JE          L$26 
0290    B0 01                     MOV         AL,0x01 
0292                          L$26:
0292    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0295    84 C0                     TEST        AL,AL 
0297    75 03                     JNE         L$27 
0299    E9 64 01                  JMP         L$48 
029C                          L$27:
029C    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
029F    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
02A2    9A 00 00 00 00            CALL        fclose_ 
02A7    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
02AB    74 03                     JE          L$28 
02AD    E9 26 01                  JMP         L$46 
02B0                          L$28:
02B0    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
02B4    74 15                     JE          L$29 
02B6    B8 00 00                  MOV         AX,utils_DATA1 
02B9    50                        PUSH        AX 
02BA    B8 5B 01                  MOV         AX,offset L$191 
02BD    50                        PUSH        AX 
02BE    16                        PUSH        SS 
02BF    B8 24 00                  MOV         AX,offset ___iob+0x24 
02C2    50                        PUSH        AX 
02C3    9A 00 00 00 00            CALL        fprintf_ 
02C8    83 C4 08                  ADD         SP,0x0008 
02CB                          L$29:
02CB    85 F6                     TEST        SI,SI 
02CD    74 03                     JE          L$31 
02CF                          L$30:
02CF    E9 D4 05                  JMP         L$86 
02D2                          L$31:
02D2    85 FF                     TEST        DI,DI 
02D4    75 F9                     JNE         L$30 
02D6    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far Utils::packetInt,0x00 
02DC    75 05                     JNE         L$32 
02DE    BF 00 00                  MOV         DI,offset char const far Parm_PacketInt[] 
02E1    8C D6                     MOV         SI,SS 
02E3                          L$32:
02E3    36 8B 16 00 00            MOV         DX,word ptr SS:char unsigned far MyIpAddr[] 
02E8    36 A1 02 00               MOV         AX,word ptr SS:char unsigned far MyIpAddr[]+0x2 
02EC    36 3B 06 02 00            CMP         AX,word ptr SS:char unsigned const far IpBroadcastNonRoutable[]+0x2 
02F1    75 0C                     JNE         L$33 
02F3    36 3B 16 00 00            CMP         DX,word ptr SS:char unsigned const far IpBroadcastNonRoutable[] 
02F8    75 05                     JNE         L$33 
02FA    BF 00 00                  MOV         DI,offset char const far Parm_IpAddr[] 
02FD    8C D6                     MOV         SI,SS 
02FF                          L$33:
02FF    85 F6                     TEST        SI,SI 
0301    74 03                     JE          L$35 
0303                          L$34:
0303    E9 C2 05                  JMP         L$87 
0306                          L$35:
0306    85 FF                     TEST        DI,DI 
0308    75 F9                     JNE         L$34 
030A    8B 46 D6                  MOV         AX,word ptr -0x2a[BP] 
030D    0B 46 D4                  OR          AX,word ptr -0x2c[BP] 
0310    75 03                     JNE         L$36 
0312    E9 60 00                  JMP         L$40 
0315                          L$36:
0315    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
0318    0B 46 D8                  OR          AX,word ptr -0x28[BP] 
031B    85 C0                     TEST        AX,AX 
031D    76 56                     JBE         L$40 
031F    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
0322    3D E1 01                  CMP         AX,0x01e1 
0325    72 09                     JB          L$37 
0327    75 4C                     JNE         L$40 
0329    81 7E D8 80 33            CMP         word ptr -0x28[BP],0x3380 
032E    73 45                     JAE         L$40 
0330                          L$37:
0330    8C D2                     MOV         DX,SS 
0332    8D 46 E0                  LEA         AX,-0x20[BP] 
0335    9A 00 00 00 00            CALL        time_ 
033A    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
033D    3D 79 47                  CMP         AX,0x4779 
0340    77 09                     JA          L$38 
0342    75 31                     JNE         L$40 
0344    81 7E E0 80 82            CMP         word ptr -0x20[BP],0x8280 
0349    76 2A                     JBE         L$40 
034B                          L$38:
034B    8B 56 D4                  MOV         DX,word ptr -0x2c[BP] 
034E    03 56 D8                  ADD         DX,word ptr -0x28[BP] 
0351    8B 46 D6                  MOV         AX,word ptr -0x2a[BP] 
0354    13 46 DA                  ADC         AX,word ptr -0x26[BP] 
0357    3B 46 E2                  CMP         AX,word ptr -0x1e[BP] 
035A    72 5B                     JB          L$44 
035C    75 05                     JNE         L$39 
035E    3B 56 E0                  CMP         DX,word ptr -0x20[BP] 
0361    72 54                     JB          L$44 
0363                          L$39:
0363    2B 56 E0                  SUB         DX,word ptr -0x20[BP] 
0366    1B 46 E2                  SBB         AX,word ptr -0x1e[BP] 
0369    3B 46 DE                  CMP         AX,word ptr -0x22[BP] 
036C    72 6C                     JB          L$47 
036E    75 05                     JNE         L$40 
0370    3B 56 DC                  CMP         DX,word ptr -0x24[BP] 
0373    72 65                     JB          L$47 
0375                          L$40:
0375    36 80 3E 00 00 00         CMP         byte ptr SS:bool far Preferred_nameserver_set,0x00 
037B    74 12                     JE          L$41 
037D    36 8B 16 00 00            MOV         DX,word ptr SS:char unsigned far Preferred_nameserver[] 
0382    36 A1 02 00               MOV         AX,word ptr SS:char unsigned far Preferred_nameserver[]+0x2 
0386    36 89 16 00 00            MOV         word ptr SS:char unsigned far Dns::NameServer[],DX 
038B    36 A3 02 00               MOV         word ptr SS:char unsigned far Dns::NameServer[]+0x2,AX 
038F                          L$41:
038F    0E                        PUSH        CS 
0390    E8 00 00                  CALL        void far Utils::parseOptionalEnvVars() 
0393    30 C0                     XOR         AL,AL 
0395                          L$42:
0395    89 EC                     MOV         SP,BP 
0397    5D                        POP         BP 
0398    5F                        POP         DI 
0399    5E                        POP         SI 
039A    5A                        POP         DX 
039B    59                        POP         CX 
039C    5B                        POP         BX 
039D    CB                        RETF        
039E                          L$43:
039E    B8 00 00                  MOV         AX,utils_DATA1 
03A1    50                        PUSH        AX 
03A2    B8 5E 00                  MOV         AX,offset L$172 
03A5    50                        PUSH        AX 
03A6    16                        PUSH        SS 
03A7    B8 24 00                  MOV         AX,offset ___iob+0x24 
03AA    50                        PUSH        AX 
03AB    9A 00 00 00 00            CALL        fprintf_ 
03B0    83 C4 08                  ADD         SP,0x0008 
03B3    B0 FF                     MOV         AL,0xff 
03B5    EB DE                     JMP         L$42 
03B7                          L$44:
03B7    E9 30 05                  JMP         L$88 
03BA                          L$45:
03BA    36 FF 36 02 00            PUSH        word ptr SS:char far * far Utils::CfgFilenamePtr+0x2 
03BF    36 FF 36 00 00            PUSH        word ptr SS:char far * far Utils::CfgFilenamePtr 
03C4    16                        PUSH        SS 
03C5    B8 00 00                  MOV         AX,offset char const far ConfigFileErrMsg[] 
03C8    50                        PUSH        AX 
03C9    16                        PUSH        SS 
03CA    B8 24 00                  MOV         AX,offset ___iob+0x24 
03CD    50                        PUSH        AX 
03CE    9A 00 00 00 00            CALL        fprintf_ 
03D3    83 C4 0C                  ADD         SP,0x000c 
03D6                          L$46:
03D6    B0 FF                     MOV         AL,0xff 
03D8    EB BB                     JMP         L$42 
03DA                          L$47:
03DA    FF 76 DE                  PUSH        word ptr -0x22[BP] 
03DD    FF 76 DC                  PUSH        word ptr -0x24[BP] 
03E0    B8 00 00                  MOV         AX,utils_DATA1 
03E3    50                        PUSH        AX 
03E4    B8 E0 01                  MOV         AX,offset L$195 
03E7    50                        PUSH        AX 
03E8    16                        PUSH        SS 
03E9    B8 24 00                  MOV         AX,offset ___iob+0x24 
03EC    50                        PUSH        AX 
03ED    9A 00 00 00 00            CALL        fprintf_ 
03F2    83 C4 0C                  ADD         SP,0x000c 
03F5    B0 FF                     MOV         AL,0xff 
03F7    89 EC                     MOV         SP,BP 
03F9    5D                        POP         BP 
03FA    5F                        POP         DI 
03FB    5E                        POP         SI 
03FC    5A                        POP         DX 
03FD    59                        POP         CX 
03FE    5B                        POP         BX 
03FF    CB                        RETF        
0400                          L$48:
0400    B8 00 00                  MOV         AX,offset char far Utils::lineBuffer[] 
0403    8C D2                     MOV         DX,SS 
0405    0E                        PUSH        CS 
0406    E8 00 00                  CALL        bool far Utils::rtrim( char far * ) 
0409    84 C0                     TEST        AL,AL 
040B    74 1C                     JE          L$49 
040D    FF 76 F2                  PUSH        word ptr -0xe[BP] 
0410    B8 00 00                  MOV         AX,utils_DATA1 
0413    50                        PUSH        AX 
0414    B8 82 00                  MOV         AX,offset L$174 
0417    50                        PUSH        AX 
0418    16                        PUSH        SS 
0419    B8 24 00                  MOV         AX,offset ___iob+0x24 
041C    50                        PUSH        AX 
041D    9A 00 00 00 00            CALL        fprintf_ 
0422    83 C4 0A                  ADD         SP,0x000a 
0425    C6 46 FC 01               MOV         byte ptr -0x4[BP],0x01 
0429                          L$49:
0429    B8 28 00                  MOV         AX,0x0028 
042C    50                        PUSH        AX 
042D    BB 00 00                  MOV         BX,offset char far Utils::parmName[] 
0430    8C D1                     MOV         CX,SS 
0432    B8 00 00                  MOV         AX,offset char far Utils::lineBuffer[] 
0435    8C D2                     MOV         DX,SS 
0437    0E                        PUSH        CS 
0438    E8 00 00                  CALL        char far * far Utils::getNextToken( char far *, char far *, short unsigned ) 
043B    89 46 F8                  MOV         word ptr -0x8[BP],AX 
043E    89 56 FA                  MOV         word ptr -0x6[BP],DX 
0441    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0444    89 56 F6                  MOV         word ptr -0xa[BP],DX 
0447    36 80 3E 00 00 00         CMP         byte ptr SS:char far Utils::parmName[],0x00 
044D    75 03                     JNE         L$50 
044F    E9 07 FE                  JMP         L$25 
0452                          L$50:
0452    BB 00 00                  MOV         BX,offset char const far Parm_PacketInt[] 
0455    8C D1                     MOV         CX,SS 
0457    B8 00 00                  MOV         AX,offset char far Utils::parmName[] 
045A    8C D2                     MOV         DX,SS 
045C    9A 00 00 00 00            CALL        stricmp_ 
0461    85 C0                     TEST        AX,AX 
0463    75 03                     JNE         L$51 
0465    E9 8A 00                  JMP         L$55 
0468                          L$51:
0468    BB 00 00                  MOV         BX,offset char const far Parm_Hostname[] 
046B    8C D1                     MOV         CX,SS 
046D    B8 00 00                  MOV         AX,offset char far Utils::parmName[] 
0470    8C D2                     MOV         DX,SS 
0472    9A 00 00 00 00            CALL        stricmp_ 
0477    85 C0                     TEST        AX,AX 
0479    74 73                     JE          L$53 
047B    BB 00 00                  MOV         BX,offset char const far Parm_IpAddr[] 
047E    8C D1                     MOV         CX,SS 
0480    B8 00 00                  MOV         AX,offset char far Utils::parmName[] 
0483    8C D2                     MOV         DX,SS 
0485    9A 00 00 00 00            CALL        stricmp_ 
048A    85 C0                     TEST        AX,AX 
048C    75 62                     JNE         L$54 
048E    8D 56 E6                  LEA         DX,-0x1a[BP] 
0491    16                        PUSH        SS 
0492    52                        PUSH        DX 
0493    8D 56 EA                  LEA         DX,-0x16[BP] 
0496    16                        PUSH        SS 
0497    52                        PUSH        DX 
0498    8D 56 E4                  LEA         DX,-0x1c[BP] 
049B    16                        PUSH        SS 
049C    52                        PUSH        DX 
049D    8D 56 E8                  LEA         DX,-0x18[BP] 
04A0    16                        PUSH        SS 
04A1    52                        PUSH        DX 
04A2    B8 D5 00                  MOV         AX,offset L$177 
04A5    BA 00 00                  MOV         DX,utils_DATA1 
04A8    52                        PUSH        DX 
04A9    50                        PUSH        AX 
04AA    FF 76 F6                  PUSH        word ptr -0xa[BP] 
04AD    FF 76 F4                  PUSH        word ptr -0xc[BP] 
04B0    9A 00 00 00 00            CALL        sscanf_ 
04B5    83 C4 18                  ADD         SP,0x0018 
04B8    3D 04 00                  CMP         AX,0x0004 
04BB    75 60                     JNE         L$58 
04BD                          L$52:
04BD    8A 46 E8                  MOV         AL,byte ptr -0x18[BP] 
04C0    36 A2 00 00               MOV         byte ptr SS:char unsigned far MyIpAddr[],AL 
04C4    8A 46 E4                  MOV         AL,byte ptr -0x1c[BP] 
04C7    36 A2 01 00               MOV         byte ptr SS:char unsigned far MyIpAddr[]+0x1,AL 
04CB    8A 46 EA                  MOV         AL,byte ptr -0x16[BP] 
04CE    36 A2 02 00               MOV         byte ptr SS:char unsigned far MyIpAddr[]+0x2,AL 
04D2    8A 46 E6                  MOV         AL,byte ptr -0x1a[BP] 
04D5    36 A2 03 00               MOV         byte ptr SS:char unsigned far MyIpAddr[]+0x3,AL 
04D9    36 A1 00 00               MOV         AX,word ptr SS:char unsigned far MyIpAddr[] 
04DD    36 8B 16 02 00            MOV         DX,word ptr SS:char unsigned far MyIpAddr[]+0x2 
04E2    36 A3 00 00               MOV         word ptr SS:long unsigned far MyIpAddr_u,AX 
04E6    36 89 16 02 00            MOV         word ptr SS:long unsigned far MyIpAddr_u+0x2,DX 
04EB    E9 6B FD                  JMP         L$25 
04EE                          L$53:
04EE    EB 2F                     JMP         L$59 
04F0                          L$54:
04F0    EB 60                     JMP         L$61 
04F2                          L$55:
04F2    BA 00 00                  MOV         DX,offset char unsigned far Utils::packetInt 
04F5    16                        PUSH        SS 
04F6    52                        PUSH        DX 
04F7    BA CF 00                  MOV         DX,offset L$175 
04FA    B8 00 00                  MOV         AX,utils_DATA1 
04FD    50                        PUSH        AX 
04FE    52                        PUSH        DX 
04FF    FF 76 F6                  PUSH        word ptr -0xa[BP] 
0502    FF 76 F4                  PUSH        word ptr -0xc[BP] 
0505    9A 00 00 00 00            CALL        sscanf_ 
050A    83 C4 0C                  ADD         SP,0x000c 
050D    3D 01 00                  CMP         AX,0x0001 
0510    75 03                     JNE         L$57 
0512                          L$56:
0512    E9 44 FD                  JMP         L$25 
0515                          L$57:
0515    BF 00 00                  MOV         DI,offset char const far Parm_PacketInt[] 
0518    8C D6                     MOV         SI,SS 
051A    E9 3C FD                  JMP         L$25 
051D                          L$58:
051D    EB 2B                     JMP         L$60 
051F                          L$59:
051F    BA 00 00                  MOV         DX,offset char far MyHostname[] 
0522    B8 00 00                  MOV         AX,seg char far MyHostname[] 
0525    50                        PUSH        AX 
0526    52                        PUSH        DX 
0527    BA D2 00                  MOV         DX,offset L$176 
052A    B8 00 00                  MOV         AX,utils_DATA1 
052D    50                        PUSH        AX 
052E    52                        PUSH        DX 
052F    FF 76 F6                  PUSH        word ptr -0xa[BP] 
0532    FF 76 F4                  PUSH        word ptr -0xc[BP] 
0535    9A 00 00 00 00            CALL        sscanf_ 
053A    83 C4 0C                  ADD         SP,0x000c 
053D    3D 01 00                  CMP         AX,0x0001 
0540    74 D0                     JE          L$56 
0542    BF 00 00                  MOV         DI,offset char const far Parm_Hostname[] 
0545    8C D6                     MOV         SI,SS 
0547    E9 0F FD                  JMP         L$25 
054A                          L$60:
054A    BF 00 00                  MOV         DI,offset char const far Parm_IpAddr[] 
054D    8C D6                     MOV         SI,SS 
054F    E9 6B FF                  JMP         L$52 
0552                          L$61:
0552    BB 00 00                  MOV         BX,offset char const far Parm_Netmask[] 
0555    8C D1                     MOV         CX,SS 
0557    B8 00 00                  MOV         AX,offset char far Utils::parmName[] 
055A    8C D2                     MOV         DX,SS 
055C    9A 00 00 00 00            CALL        stricmp_ 
0561    85 C0                     TEST        AX,AX 
0563    75 67                     JNE         L$64 
0565    8D 56 E6                  LEA         DX,-0x1a[BP] 
0568    16                        PUSH        SS 
0569    52                        PUSH        DX 
056A    8D 56 EA                  LEA         DX,-0x16[BP] 
056D    16                        PUSH        SS 
056E    52                        PUSH        DX 
056F    8D 56 E4                  LEA         DX,-0x1c[BP] 
0572    16                        PUSH        SS 
0573    52                        PUSH        DX 
0574    8D 56 E8                  LEA         DX,-0x18[BP] 
0577    16                        PUSH        SS 
0578    52                        PUSH        DX 
0579    BA E2 00                  MOV         DX,offset L$178 
057C    B8 00 00                  MOV         AX,utils_DATA1 
057F    50                        PUSH        AX 
0580    52                        PUSH        DX 
0581    FF 76 F6                  PUSH        word ptr -0xa[BP] 
0584    FF 76 F4                  PUSH        word ptr -0xc[BP] 
0587    9A 00 00 00 00            CALL        sscanf_ 
058C    83 C4 18                  ADD         SP,0x0018 
058F    3D 04 00                  CMP         AX,0x0004 
0592    75 31                     JNE         L$63 
0594                          L$62:
0594    8A 46 E8                  MOV         AL,byte ptr -0x18[BP] 
0597    36 A2 00 00               MOV         byte ptr SS:char unsigned far Netmask[],AL 
059B    8A 46 E4                  MOV         AL,byte ptr -0x1c[BP] 
059E    36 A2 01 00               MOV         byte ptr SS:char unsigned far Netmask[]+0x1,AL 
05A2    8A 46 EA                  MOV         AL,byte ptr -0x16[BP] 
05A5    36 A2 02 00               MOV         byte ptr SS:char unsigned far Netmask[]+0x2,AL 
05A9    8A 46 E6                  MOV         AL,byte ptr -0x1a[BP] 
05AC    36 A2 03 00               MOV         byte ptr SS:char unsigned far Netmask[]+0x3,AL 
05B0    36 A1 00 00               MOV         AX,word ptr SS:char unsigned far Netmask[] 
05B4    36 8B 16 02 00            MOV         DX,word ptr SS:char unsigned far Netmask[]+0x2 
05B9    36 A3 00 00               MOV         word ptr SS:long unsigned far Netmask_u,AX 
05BD    36 89 16 02 00            MOV         word ptr SS:long unsigned far Netmask_u+0x2,DX 
05C2    E9 94 FC                  JMP         L$25 
05C5                          L$63:
05C5    BF 00 00                  MOV         DI,offset char const far Parm_Netmask[] 
05C8    8C D6                     MOV         SI,SS 
05CA    EB C8                     JMP         L$62 
05CC                          L$64:
05CC    BB 00 00                  MOV         BX,offset char const far Parm_Gateway[] 
05CF    8C D1                     MOV         CX,SS 
05D1    B8 00 00                  MOV         AX,offset char far Utils::parmName[] 
05D4    8C D2                     MOV         DX,SS 
05D6    9A 00 00 00 00            CALL        stricmp_ 
05DB    85 C0                     TEST        AX,AX 
05DD    75 55                     JNE         L$67 
05DF    8D 56 E6                  LEA         DX,-0x1a[BP] 
05E2    16                        PUSH        SS 
05E3    52                        PUSH        DX 
05E4    8D 56 EA                  LEA         DX,-0x16[BP] 
05E7    16                        PUSH        SS 
05E8    52                        PUSH        DX 
05E9    8D 56 E4                  LEA         DX,-0x1c[BP] 
05EC    16                        PUSH        SS 
05ED    52                        PUSH        DX 
05EE    8D 56 E8                  LEA         DX,-0x18[BP] 
05F1    16                        PUSH        SS 
05F2    52                        PUSH        DX 
05F3    B8 00 00                  MOV         AX,utils_DATA1 
05F6    50                        PUSH        AX 
05F7    B8 EF 00                  MOV         AX,offset L$179 
05FA    50                        PUSH        AX 
05FB    FF 76 FA                  PUSH        word ptr -0x6[BP] 
05FE    FF 76 F8                  PUSH        word ptr -0x8[BP] 
0601    9A 00 00 00 00            CALL        sscanf_ 
0606    83 C4 18                  ADD         SP,0x0018 
0609    3D 04 00                  CMP         AX,0x0004 
060C    75 1F                     JNE         L$66 
060E                          L$65:
060E    8A 46 E8                  MOV         AL,byte ptr -0x18[BP] 
0611    36 A2 00 00               MOV         byte ptr SS:char unsigned far Gateway[],AL 
0615    8A 46 E4                  MOV         AL,byte ptr -0x1c[BP] 
0618    36 A2 01 00               MOV         byte ptr SS:char unsigned far Gateway[]+0x1,AL 
061C    8A 46 EA                  MOV         AL,byte ptr -0x16[BP] 
061F    36 A2 02 00               MOV         byte ptr SS:char unsigned far Gateway[]+0x2,AL 
0623    8A 46 E6                  MOV         AL,byte ptr -0x1a[BP] 
0626    36 A2 03 00               MOV         byte ptr SS:char unsigned far Gateway[]+0x3,AL 
062A    E9 2C FC                  JMP         L$25 
062D                          L$66:
062D    BF 00 00                  MOV         DI,offset char const far Parm_Gateway[] 
0630    8C D6                     MOV         SI,SS 
0632    EB DA                     JMP         L$65 
0634                          L$67:
0634    BB 00 00                  MOV         BX,offset char const far Parm_Nameserver[] 
0637    8C D1                     MOV         CX,SS 
0639    B8 00 00                  MOV         AX,offset char far Utils::parmName[] 
063C    8C D2                     MOV         DX,SS 
063E    9A 00 00 00 00            CALL        stricmp_ 
0643    85 C0                     TEST        AX,AX 
0645    75 55                     JNE         L$70 
0647    8D 56 E6                  LEA         DX,-0x1a[BP] 
064A    16                        PUSH        SS 
064B    52                        PUSH        DX 
064C    8D 56 EA                  LEA         DX,-0x16[BP] 
064F    16                        PUSH        SS 
0650    52                        PUSH        DX 
0651    8D 56 E4                  LEA         DX,-0x1c[BP] 
0654    16                        PUSH        SS 
0655    52                        PUSH        DX 
0656    8D 56 E8                  LEA         DX,-0x18[BP] 
0659    16                        PUSH        SS 
065A    52                        PUSH        DX 
065B    B8 00 00                  MOV         AX,utils_DATA1 
065E    50                        PUSH        AX 
065F    B8 FC 00                  MOV         AX,offset L$180 
0662    50                        PUSH        AX 
0663    FF 76 FA                  PUSH        word ptr -0x6[BP] 
0666    FF 76 F8                  PUSH        word ptr -0x8[BP] 
0669    9A 00 00 00 00            CALL        sscanf_ 
066E    83 C4 18                  ADD         SP,0x0018 
0671    3D 04 00                  CMP         AX,0x0004 
0674    75 1F                     JNE         L$69 
0676                          L$68:
0676    8A 46 E8                  MOV         AL,byte ptr -0x18[BP] 
0679    36 A2 00 00               MOV         byte ptr SS:char unsigned far Dns::NameServer[],AL 
067D    8A 46 E4                  MOV         AL,byte ptr -0x1c[BP] 
0680    36 A2 01 00               MOV         byte ptr SS:char unsigned far Dns::NameServer[]+0x1,AL 
0684    8A 46 EA                  MOV         AL,byte ptr -0x16[BP] 
0687    36 A2 02 00               MOV         byte ptr SS:char unsigned far Dns::NameServer[]+0x2,AL 
068B    8A 46 E6                  MOV         AL,byte ptr -0x1a[BP] 
068E    36 A2 03 00               MOV         byte ptr SS:char unsigned far Dns::NameServer[]+0x3,AL 
0692    E9 C4 FB                  JMP         L$25 
0695                          L$69:
0695    BF 00 00                  MOV         DI,offset char const far Parm_Nameserver[] 
0698    8C D6                     MOV         SI,SS 
069A    EB DA                     JMP         L$68 
069C                          L$70:
069C    BB 00 00                  MOV         BX,offset char const far Parm_Nameserver_preferred[] 
069F    8C D1                     MOV         CX,SS 
06A1    B8 00 00                  MOV         AX,offset char far Utils::parmName[] 
06A4    8C D2                     MOV         DX,SS 
06A6    9A 00 00 00 00            CALL        stricmp_ 
06AB    85 C0                     TEST        AX,AX 
06AD    75 5B                     JNE         L$73 
06AF    8D 56 E6                  LEA         DX,-0x1a[BP] 
06B2    16                        PUSH        SS 
06B3    52                        PUSH        DX 
06B4    8D 56 EA                  LEA         DX,-0x16[BP] 
06B7    16                        PUSH        SS 
06B8    52                        PUSH        DX 
06B9    8D 56 E4                  LEA         DX,-0x1c[BP] 
06BC    16                        PUSH        SS 
06BD    52                        PUSH        DX 
06BE    8D 56 E8                  LEA         DX,-0x18[BP] 
06C1    16                        PUSH        SS 
06C2    52                        PUSH        DX 
06C3    B8 00 00                  MOV         AX,utils_DATA1 
06C6    50                        PUSH        AX 
06C7    B8 09 01                  MOV         AX,offset L$181 
06CA    50                        PUSH        AX 
06CB    FF 76 FA                  PUSH        word ptr -0x6[BP] 
06CE    FF 76 F8                  PUSH        word ptr -0x8[BP] 
06D1    9A 00 00 00 00            CALL        sscanf_ 
06D6    83 C4 18                  ADD         SP,0x0018 
06D9    3D 04 00                  CMP         AX,0x0004 
06DC    75 25                     JNE         L$72 
06DE                          L$71:
06DE    8A 46 E8                  MOV         AL,byte ptr -0x18[BP] 
06E1    36 A2 00 00               MOV         byte ptr SS:char unsigned far Preferred_nameserver[],AL 
06E5    8A 46 E4                  MOV         AL,byte ptr -0x1c[BP] 
06E8    36 A2 01 00               MOV         byte ptr SS:char unsigned far Preferred_nameserver[]+0x1,AL 
06EC    8A 46 EA                  MOV         AL,byte ptr -0x16[BP] 
06EF    36 A2 02 00               MOV         byte ptr SS:char unsigned far Preferred_nameserver[]+0x2,AL 
06F3    8A 46 E6                  MOV         AL,byte ptr -0x1a[BP] 
06F6    36 A2 03 00               MOV         byte ptr SS:char unsigned far Preferred_nameserver[]+0x3,AL 
06FA    36 C6 06 00 00 01         MOV         byte ptr SS:bool far Preferred_nameserver_set,0x01 
0700    E9 56 FB                  JMP         L$25 
0703                          L$72:
0703    BF 00 00                  MOV         DI,offset char const far Parm_Nameserver_preferred[] 
0706    8C D6                     MOV         SI,SS 
0708    EB D4                     JMP         L$71 
070A                          L$73:
070A    BB 00 00                  MOV         BX,offset char const far Parm_Domain[] 
070D    8C D1                     MOV         CX,SS 
070F    B8 00 00                  MOV         AX,offset char far Utils::parmName[] 
0712    8C D2                     MOV         DX,SS 
0714    9A 00 00 00 00            CALL        stricmp_ 
0719    85 C0                     TEST        AX,AX 
071B    74 55                     JE          L$75 
071D    BB 00 00                  MOV         BX,offset char const far Parm_HostsFilename[] 
0720    8C D1                     MOV         CX,SS 
0722    B8 00 00                  MOV         AX,offset char far Utils::parmName[] 
0725    8C D2                     MOV         DX,SS 
0727    9A 00 00 00 00            CALL        stricmp_ 
072C    85 C0                     TEST        AX,AX 
072E    74 72                     JE          L$79 
0730    BB 00 00                  MOV         BX,offset char const far Parm_Mtu[] 
0733    8C D1                     MOV         CX,SS 
0735    B8 00 00                  MOV         AX,offset char far Utils::parmName[] 
0738    8C D2                     MOV         DX,SS 
073A    9A 00 00 00 00            CALL        stricmp_ 
073F    85 C0                     TEST        AX,AX 
0741    75 5D                     JNE         L$78 
0743    8D 56 EE                  LEA         DX,-0x12[BP] 
0746    16                        PUSH        SS 
0747    52                        PUSH        DX 
0748    B8 00 00                  MOV         AX,utils_DATA1 
074B    50                        PUSH        AX 
074C    B8 1C 01                  MOV         AX,offset L$184 
074F    50                        PUSH        AX 
0750    FF 76 FA                  PUSH        word ptr -0x6[BP] 
0753    FF 76 F8                  PUSH        word ptr -0x8[BP] 
0756    9A 00 00 00 00            CALL        sscanf_ 
075B    83 C4 0C                  ADD         SP,0x000c 
075E    3D 01 00                  CMP         AX,0x0001 
0761    74 6A                     JE          L$80 
0763                          L$74:
0763    BF 00 00                  MOV         DI,offset char const far Parm_Mtu[] 
0766    8C D6                     MOV         SI,SS 
0768    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
076B    36 A3 00 00               MOV         word ptr SS:short unsigned far MyMTU,AX 
076F    E9 E7 FA                  JMP         L$25 
0772                          L$75:
0772    B8 00 00                  MOV         AX,seg char far Dns::Domain[] 
0775    50                        PUSH        AX 
0776    B8 00 00                  MOV         AX,offset char far Dns::Domain[] 
0779    50                        PUSH        AX 
077A    B8 00 00                  MOV         AX,utils_DATA1 
077D    50                        PUSH        AX 
077E    B8 16 01                  MOV         AX,offset L$182 
0781    50                        PUSH        AX 
0782    FF 76 FA                  PUSH        word ptr -0x6[BP] 
0785    FF 76 F8                  PUSH        word ptr -0x8[BP] 
0788    9A 00 00 00 00            CALL        sscanf_ 
078D    83 C4 0C                  ADD         SP,0x000c 
0790    3D 01 00                  CMP         AX,0x0001 
0793    75 03                     JNE         L$77 
0795                          L$76:
0795    E9 C1 FA                  JMP         L$25 
0798                          L$77:
0798    BF 00 00                  MOV         DI,offset char const far Parm_Domain[] 
079B    8C D6                     MOV         SI,SS 
079D    E9 B9 FA                  JMP         L$25 
07A0                          L$78:
07A0    EB 42                     JMP         L$81 
07A2                          L$79:
07A2    B8 00 00                  MOV         AX,seg char far Dns::HostsFilename[] 
07A5    50                        PUSH        AX 
07A6    B8 00 00                  MOV         AX,offset char far Dns::HostsFilename[] 
07A9    50                        PUSH        AX 
07AA    B8 00 00                  MOV         AX,utils_DATA1 
07AD    50                        PUSH        AX 
07AE    B8 19 01                  MOV         AX,offset L$183 
07B1    50                        PUSH        AX 
07B2    FF 76 FA                  PUSH        word ptr -0x6[BP] 
07B5    FF 76 F8                  PUSH        word ptr -0x8[BP] 
07B8    9A 00 00 00 00            CALL        sscanf_ 
07BD    83 C4 0C                  ADD         SP,0x000c 
07C0    3D 01 00                  CMP         AX,0x0001 
07C3    74 D0                     JE          L$76 
07C5    BF 00 00                  MOV         DI,offset char const far Parm_HostsFilename[] 
07C8    8C D6                     MOV         SI,SS 
07CA    E9 8C FA                  JMP         L$25 
07CD                          L$80:
07CD    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
07D0    3D 2E 00                  CMP         AX,0x002e 
07D3    72 8E                     JB          L$74 
07D5    3D DC 05                  CMP         AX,0x05dc 
07D8    77 89                     JA          L$74 
07DA    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
07DD    36 A3 00 00               MOV         word ptr SS:short unsigned far MyMTU,AX 
07E1    E9 75 FA                  JMP         L$25 
07E4                          L$81:
07E4    BB 20 01                  MOV         BX,offset L$185 
07E7    B9 00 00                  MOV         CX,utils_DATA1 
07EA    B8 00 00                  MOV         AX,offset char far Utils::parmName[] 
07ED    8C D2                     MOV         DX,SS 
07EF    9A 00 00 00 00            CALL        stricmp_ 
07F4    85 C0                     TEST        AX,AX 
07F6    74 42                     JE          L$84 
07F8    BB 33 01                  MOV         BX,offset L$187 
07FB    B9 00 00                  MOV         CX,utils_DATA1 
07FE    B8 00 00                  MOV         AX,offset char far Utils::parmName[] 
0801    8C D2                     MOV         DX,SS 
0803    9A 00 00 00 00            CALL        stricmp_ 
0808    85 C0                     TEST        AX,AX 
080A    75 59                     JNE         L$85 
080C    8D 56 D8                  LEA         DX,-0x28[BP] 
080F    16                        PUSH        SS 
0810    52                        PUSH        DX 
0811    B8 00 00                  MOV         AX,utils_DATA1 
0814    50                        PUSH        AX 
0815    B8 3E 01                  MOV         AX,offset L$188 
0818    50                        PUSH        AX 
0819    FF 76 FA                  PUSH        word ptr -0x6[BP] 
081C    FF 76 F8                  PUSH        word ptr -0x8[BP] 
081F    9A 00 00 00 00            CALL        sscanf_ 
0824    83 C4 0C                  ADD         SP,0x000c 
0827    3D 01 00                  CMP         AX,0x0001 
082A    75 03                     JNE         L$83 
082C                          L$82:
082C    E9 2A FA                  JMP         L$25 
082F                          L$83:
082F    31 C0                     XOR         AX,AX 
0831    89 46 D8                  MOV         word ptr -0x28[BP],AX 
0834    89 46 DA                  MOV         word ptr -0x26[BP],AX 
0837    E9 1F FA                  JMP         L$25 
083A                          L$84:
083A    8D 56 D4                  LEA         DX,-0x2c[BP] 
083D    16                        PUSH        SS 
083E    52                        PUSH        DX 
083F    B8 00 00                  MOV         AX,utils_DATA1 
0842    50                        PUSH        AX 
0843    B8 2A 01                  MOV         AX,offset L$186 
0846    50                        PUSH        AX 
0847    FF 76 FA                  PUSH        word ptr -0x6[BP] 
084A    FF 76 F8                  PUSH        word ptr -0x8[BP] 
084D    9A 00 00 00 00            CALL        sscanf_ 
0852    83 C4 0C                  ADD         SP,0x000c 
0855    3D 01 00                  CMP         AX,0x0001 
0858    74 D2                     JE          L$82 
085A    31 C0                     XOR         AX,AX 
085C    89 46 D4                  MOV         word ptr -0x2c[BP],AX 
085F    89 46 D6                  MOV         word ptr -0x2a[BP],AX 
0862    E9 F4 F9                  JMP         L$25 
0865                          L$85:
0865    BB 42 01                  MOV         BX,offset L$189 
0868    B9 00 00                  MOV         CX,utils_DATA1 
086B    B8 00 00                  MOV         AX,offset char far Utils::parmName[] 
086E    8C D2                     MOV         DX,SS 
0870    9A 00 00 00 00            CALL        stricmp_ 
0875    85 C0                     TEST        AX,AX 
0877    75 B3                     JNE         L$82 
0879    8D 56 DC                  LEA         DX,-0x24[BP] 
087C    16                        PUSH        SS 
087D    52                        PUSH        DX 
087E    B8 00 00                  MOV         AX,utils_DATA1 
0881    50                        PUSH        AX 
0882    B8 57 01                  MOV         AX,offset L$190 
0885    50                        PUSH        AX 
0886    FF 76 FA                  PUSH        word ptr -0x6[BP] 
0889    FF 76 F8                  PUSH        word ptr -0x8[BP] 
088C    9A 00 00 00 00            CALL        sscanf_ 
0891    83 C4 0C                  ADD         SP,0x000c 
0894    3D 01 00                  CMP         AX,0x0001 
0897    74 93                     JE          L$82 
0899    C7 46 DC 10 0E            MOV         word ptr -0x24[BP],0x0e10 
089E    C7 46 DE 00 00            MOV         word ptr -0x22[BP],0x0000 
08A3    E9 B3 F9                  JMP         L$25 
08A6                          L$86:
08A6    56                        PUSH        SI 
08A7    57                        PUSH        DI 
08A8    B8 00 00                  MOV         AX,utils_DATA1 
08AB    50                        PUSH        AX 
08AC    B8 5D 01                  MOV         AX,offset L$192 
08AF    50                        PUSH        AX 
08B0    16                        PUSH        SS 
08B1    B8 24 00                  MOV         AX,offset ___iob+0x24 
08B4    50                        PUSH        AX 
08B5    9A 00 00 00 00            CALL        fprintf_ 
08BA    83 C4 0C                  ADD         SP,0x000c 
08BD    B0 FF                     MOV         AL,0xff 
08BF    89 EC                     MOV         SP,BP 
08C1    5D                        POP         BP 
08C2    5F                        POP         DI 
08C3    5E                        POP         SI 
08C4    5A                        POP         DX 
08C5    59                        POP         CX 
08C6    5B                        POP         BX 
08C7    CB                        RETF        
08C8                          L$87:
08C8    56                        PUSH        SI 
08C9    57                        PUSH        DI 
08CA    B8 00 00                  MOV         AX,utils_DATA1 
08CD    50                        PUSH        AX 
08CE    B8 93 01                  MOV         AX,offset L$193 
08D1    50                        PUSH        AX 
08D2    16                        PUSH        SS 
08D3    B8 24 00                  MOV         AX,offset ___iob+0x24 
08D6    50                        PUSH        AX 
08D7    9A 00 00 00 00            CALL        fprintf_ 
08DC    83 C4 0C                  ADD         SP,0x000c 
08DF    B0 FF                     MOV         AL,0xff 
08E1    89 EC                     MOV         SP,BP 
08E3    5D                        POP         BP 
08E4    5F                        POP         DI 
08E5    5E                        POP         SI 
08E6    5A                        POP         DX 
08E7    59                        POP         CX 
08E8    5B                        POP         BX 
08E9    CB                        RETF        
08EA                          L$88:
08EA    B8 00 00                  MOV         AX,utils_DATA1 
08ED    50                        PUSH        AX 
08EE    B8 AC 01                  MOV         AX,offset L$194 
08F1    50                        PUSH        AX 
08F2    16                        PUSH        SS 
08F3    B8 24 00                  MOV         AX,offset ___iob+0x24 
08F6    50                        PUSH        AX 
08F7    9A 00 00 00 00            CALL        fprintf_ 
08FC    83 C4 08                  ADD         SP,0x0008 
08FF    B0 FF                     MOV         AL,0xff 
0901    89 EC                     MOV         SP,BP 
0903    5D                        POP         BP 
0904    5F                        POP         DI 
0905    5E                        POP         SI 
0906    5A                        POP         DX 
0907    59                        POP         CX 
0908    5B                        POP         BX 
0909    CB                        RETF        

Routine Size: 1818 bytes,    Routine Base: utils_TEXT + 01F0

090A                          void far Utils::parseOptionalEnvVars():
090A    52                        PUSH        DX 
090B    B8 29 02                  MOV         AX,offset L$196 
090E    BA 00 00                  MOV         DX,utils_DATA1 
0911    9A 00 00 00 00            CALL        getenv_ 
0916    85 D2                     TEST        DX,DX 
0918    75 06                     JNE         L$89 
091A    85 C0                     TEST        AX,AX 
091C    75 02                     JNE         L$89 
091E    5A                        POP         DX 
091F    CB                        RETF        
0920                          L$89:
0920    9A 00 00 00 00            CALL        atoi_ 
0925    36 A2 00 00               MOV         byte ptr SS:char unsigned far mTCP_sleepCallEnabled,AL 
0929    5A                        POP         DX 
092A    CB                        RETF        
092B    FC                        CLD         

Routine Size: 34 bytes,    Routine Base: utils_TEXT + 090A

092C                          __iobuf far * far Utils::openCfgFile():
092C    53                        PUSH        BX 
092D    51                        PUSH        CX 
092E    36 A1 00 00               MOV         AX,word ptr SS:char far * far Utils::CfgFilenamePtr 
0932    36 8B 16 02 00            MOV         DX,word ptr SS:char far * far Utils::CfgFilenamePtr+0x2 
0937    BB 33 02                  MOV         BX,offset L$197 
093A    B9 00 00                  MOV         CX,utils_DATA1 
093D    9A 00 00 00 00            CALL        fopen_ 
0942    36 A3 00 00               MOV         word ptr SS:__iobuf far * far Utils::CfgFile,AX 
0946    36 89 16 02 00            MOV         word ptr SS:__iobuf far * far Utils::CfgFile+0x2,DX 
094B    85 D2                     TEST        DX,DX 
094D    75 04                     JNE         L$90 
094F    85 C0                     TEST        AX,AX 
0951    74 0C                     JE          L$91 
0953                          L$90:
0953    36 A1 00 00               MOV         AX,word ptr SS:__iobuf far * far Utils::CfgFile 
0957    36 8B 16 02 00            MOV         DX,word ptr SS:__iobuf far * far Utils::CfgFile+0x2 
095C    59                        POP         CX 
095D    5B                        POP         BX 
095E    CB                        RETF        
095F                          L$91:
095F    36 FF 36 02 00            PUSH        word ptr SS:char far * far Utils::CfgFilenamePtr+0x2 
0964    36 FF 36 00 00            PUSH        word ptr SS:char far * far Utils::CfgFilenamePtr 
0969    16                        PUSH        SS 
096A    B8 00 00                  MOV         AX,offset char const far ConfigFileErrMsg[] 
096D    50                        PUSH        AX 
096E    16                        PUSH        SS 
096F    B8 24 00                  MOV         AX,offset ___iob+0x24 
0972    50                        PUSH        AX 
0973    9A 00 00 00 00            CALL        fprintf_ 
0978    83 C4 0C                  ADD         SP,0x000c 
097B    36 A1 00 00               MOV         AX,word ptr SS:__iobuf far * far Utils::CfgFile 
097F    36 8B 16 02 00            MOV         DX,word ptr SS:__iobuf far * far Utils::CfgFile+0x2 
0984    59                        POP         CX 
0985    5B                        POP         BX 
0986    CB                        RETF        
0987    FC                        CLD         

Routine Size: 92 bytes,    Routine Base: utils_TEXT + 092C

0988                          void far Utils::closeCfgFile():
0988    52                        PUSH        DX 
0989    36 A1 00 00               MOV         AX,word ptr SS:__iobuf far * far Utils::CfgFile 
098D    36 8B 16 02 00            MOV         DX,word ptr SS:__iobuf far * far Utils::CfgFile+0x2 
0992    9A 00 00 00 00            CALL        fclose_ 
0997    5A                        POP         DX 
0998    CB                        RETF        
0999    FC                        CLD         

Routine Size: 18 bytes,    Routine Base: utils_TEXT + 0988

099A                          char signed far Utils::getAppValue( char const far *, char far *, short unsigned ):
099A    56                        PUSH        SI 
099B    57                        PUSH        DI 
099C    55                        PUSH        BP 
099D    89 E5                     MOV         BP,SP 
099F    83 EC 02                  SUB         SP,0x0002 
09A2    50                        PUSH        AX 
09A3    52                        PUSH        DX 
09A4    53                        PUSH        BX 
09A5    51                        PUSH        CX 
09A6    8E D9                     MOV         DS,CX 
09A8    C6 07 00                  MOV         byte ptr [BX],0x00 
09AB    31 C0                     XOR         AX,AX 
09AD    50                        PUSH        AX 
09AE    36 A1 00 00               MOV         AX,word ptr SS:__iobuf far * far Utils::CfgFile 
09B2    36 8B 16 02 00            MOV         DX,word ptr SS:__iobuf far * far Utils::CfgFile+0x2 
09B7    31 DB                     XOR         BX,BX 
09B9    31 C9                     XOR         CX,CX 
09BB    9A 00 00 00 00            CALL        fseek_ 
09C0    85 C0                     TEST        AX,AX 
09C2    75 1E                     JNE         L$95 
09C4    31 FF                     XOR         DI,DI 
09C6                          L$92:
09C6    36 A1 00 00               MOV         AX,word ptr SS:__iobuf far * far Utils::CfgFile 
09CA    36 8B 16 02 00            MOV         DX,word ptr SS:__iobuf far * far Utils::CfgFile+0x2 
09CF    9A 00 00 00 00            CALL        feof_ 
09D4    85 C0                     TEST        AX,AX 
09D6    74 0E                     JE          L$96 
09D8                          L$93:
09D8    B0 01                     MOV         AL,0x01 
09DA                          L$94:
09DA    89 EC                     MOV         SP,BP 
09DC    5D                        POP         BP 
09DD    5F                        POP         DI 
09DE    5E                        POP         SI 
09DF    CA 02 00                  RETF        0x0002 
09E2                          L$95:
09E2    B0 FF                     MOV         AL,0xff 
09E4    EB F4                     JMP         L$94 
09E6                          L$96:
09E6    47                        INC         DI 
09E7    57                        PUSH        DI 
09E8    B8 A0 00                  MOV         AX,0x00a0 
09EB    50                        PUSH        AX 
09EC    16                        PUSH        SS 
09ED    B8 00 00                  MOV         AX,offset char far Utils::lineBuffer[] 
09F0    50                        PUSH        AX 
09F1    36 A1 00 00               MOV         AX,word ptr SS:__iobuf far * far Utils::CfgFile 
09F5    36 8B 16 02 00            MOV         DX,word ptr SS:__iobuf far * far Utils::CfgFile+0x2 
09FA    BB 01 00                  MOV         BX,0x0001 
09FD    0E                        PUSH        CS 
09FE    E8 00 00                  CALL        int far Utils::getLine( __iobuf far *, bool, char far *, int, int ) 
0A01    85 C0                     TEST        AX,AX 
0A03    75 D3                     JNE         L$93 
0A05    B8 00 00                  MOV         AX,offset char far Utils::lineBuffer[] 
0A08    8C D2                     MOV         DX,SS 
0A0A    0E                        PUSH        CS 
0A0B    E8 00 00                  CALL        bool far Utils::rtrim( char far * ) 
0A0E    B8 28 00                  MOV         AX,0x0028 
0A11    50                        PUSH        AX 
0A12    BB 00 00                  MOV         BX,offset char far Utils::parmName[] 
0A15    8C D1                     MOV         CX,SS 
0A17    B8 00 00                  MOV         AX,offset char far Utils::lineBuffer[] 
0A1A    8C D2                     MOV         DX,SS 
0A1C    0E                        PUSH        CS 
0A1D    E8 00 00                  CALL        char far * far Utils::getNextToken( char far *, char far *, short unsigned ) 
0A20    89 C6                     MOV         SI,AX 
0A22    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0A25    85 D2                     TEST        DX,DX 
0A27    75 04                     JNE         L$97 
0A29    85 C0                     TEST        AX,AX 
0A2B    74 99                     JE          L$92 
0A2D                          L$97:
0A2D    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
0A30    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
0A33    B8 00 00                  MOV         AX,offset char far Utils::parmName[] 
0A36    8C D2                     MOV         DX,SS 
0A38    9A 00 00 00 00            CALL        stricmp_ 
0A3D    85 C0                     TEST        AX,AX 
0A3F    75 85                     JNE         L$92 
0A41                          L$98:
0A41    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0A44    8A 04                     MOV         AL,byte ptr [SI] 
0A46    84 C0                     TEST        AL,AL 
0A48    74 0E                     JE          L$99 
0A4A    30 E4                     XOR         AH,AH 
0A4C    9A 00 00 00 00            CALL        isspace_ 
0A51    85 C0                     TEST        AX,AX 
0A53    74 03                     JE          L$99 
0A55    46                        INC         SI 
0A56    EB E9                     JMP         L$98 
0A58                          L$99:
0A58    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0A5B    48                        DEC         AX 
0A5C    50                        PUSH        AX 
0A5D    89 F3                     MOV         BX,SI 
0A5F    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
0A62    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
0A65    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
0A68    9A 00 00 00 00            CALL        strncpy_ 
0A6D    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
0A70    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
0A73    03 5E 0A                  ADD         BX,word ptr 0xa[BP] 
0A76    C6 47 FF 00               MOV         byte ptr -0x1[BX],0x00 
0A7A    30 C0                     XOR         AL,AL 
0A7C    89 EC                     MOV         SP,BP 
0A7E    5D                        POP         BP 
0A7F    5F                        POP         DI 
0A80    5E                        POP         SI 
0A81    CA 02 00                  RETF        0x0002 

Routine Size: 234 bytes,    Routine Base: utils_TEXT + 099A

0A84                          char signed far Utils::initStack( char unsigned, char unsigned, void (far *)(), void (far *)()):
0A84    56                        PUSH        SI 
0A85    57                        PUSH        DI 
0A86    55                        PUSH        BP 
0A87    89 E5                     MOV         BP,SP 
0A89    83 EC 0E                  SUB         SP,0x000e 
0A8C    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
0A8F    88 56 FC                  MOV         byte ptr -0x4[BP],DL 
0A92    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
0A95    8B 76 0C                  MOV         SI,word ptr 0xc[BP] 
0A98    31 C0                     XOR         AX,AX 
0A9A    31 D2                     XOR         DX,DX 
0A9C    9A 00 00 00 00            CALL        time_ 
0AA1    9A 00 00 00 00            CALL        srand_ 
0AA6    9A 00 00 00 00            CALL        char signed far Buffer_init() 
0AAB    84 C0                     TEST        AL,AL 
0AAD    74 03                     JE          L$100 
0AAF    E9 55 01                  JMP         L$115 
0AB2                          L$100:
0AB2    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far Utils::packetInt 
0AB6    30 E4                     XOR         AH,AH 
0AB8    9A 00 00 00 00            CALL        char signed far Packet_init( char unsigned ) 
0ABD    84 C0                     TEST        AL,AL 
0ABF    74 03                     JE          L$101 
0AC1    E9 6A 01                  JMP         L$118 
0AC4                          L$101:
0AC4    B8 1B 00                  MOV         AX,0x001b 
0AC7    9A 00 00 00 00            CALL        _dos_getvect_ 
0ACC    36 A3 00 00               MOV         word ptr SS:void (far * far Utils::oldCtrlBreakHandler)(),AX 
0AD0    36 89 16 02 00            MOV         word ptr SS:void (far * far Utils::oldCtrlBreakHandler)()+0x2,DX 
0AD5    B8 23 00                  MOV         AX,0x0023 
0AD8    9A 00 00 00 00            CALL        _dos_getvect_ 
0ADD    36 A3 00 00               MOV         word ptr SS:void (far * far Utils::oldCtrlCHandler)(),AX 
0AE1    36 89 16 02 00            MOV         word ptr SS:void (far * far Utils::oldCtrlCHandler)()+0x2,DX 
0AE6    B8 1B 00                  MOV         AX,0x001b 
0AE9    9A 00 00 00 00            CALL        _dos_setvect_ 
0AEE    89 FB                     MOV         BX,DI 
0AF0    89 F1                     MOV         CX,SI 
0AF2    B8 23 00                  MOV         AX,0x0023 
0AF5    9A 00 00 00 00            CALL        _dos_setvect_ 
0AFA    B8 00 00                  MOV         AX,offset char unsigned far MyEthAddr[] 
0AFD    8C D2                     MOV         DX,SS 
0AFF    9A 00 00 00 00            CALL        void far Packet_get_addr( char unsigned far * ) 
0B04    BB 00 00                  MOV         BX,offset void far Ip::process( char unsigned far *, short unsigned ) 
0B07    B9 00 00                  MOV         CX,seg void far Ip::process( char unsigned far *, short unsigned ) 
0B0A    B8 00 08                  MOV         AX,0x0800 
0B0D    9A 00 00 00 00            CALL        char signed far Packet_registerEtherType( short unsigned, void (far *)()) 
0B12    84 C0                     TEST        AL,AL 
0B14    74 03                     JE          L$103 
0B16                          L$102:
0B16    E9 21 01                  JMP         L$120 
0B19                          L$103:
0B19    BB 00 00                  MOV         BX,offset void far Arp::processArp( char unsigned far *, short unsigned ) 
0B1C    B9 00 00                  MOV         CX,seg void far Arp::processArp( char unsigned far *, short unsigned ) 
0B1F    B8 06 08                  MOV         AX,0x0806 
0B22    9A 00 00 00 00            CALL        char signed far Packet_registerEtherType( short unsigned, void (far *)()) 
0B27    84 C0                     TEST        AL,AL 
0B29    75 EB                     JNE         L$102 
0B2B    9A 00 00 00 00            CALL        void far Timer_start() 
0B30    9A 00 00 00 00            CALL        void far Arp::init() 
0B35    9A 00 00 00 00            CALL        int far Ip::initForReassembly() 
0B3A    85 C0                     TEST        AX,AX 
0B3C    74 03                     JE          L$104 
0B3E    E9 0D 01                  JMP         L$122 
0B41                          L$104:
0B41    9A 00 00 00 00            CALL        void far Icmp::init() 
0B46    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
0B49    30 E4                     XOR         AH,AH 
0B4B    9A 00 00 00 00            CALL        char signed far TcpSocketMgr::init( char unsigned ) 
0B50    84 C0                     TEST        AL,AL 
0B52    74 03                     JE          L$105 
0B54    E9 1F 01                  JMP         L$123 
0B57                          L$105:
0B57    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
0B5A    30 E4                     XOR         AH,AH 
0B5C    9A 00 00 00 00            CALL        char signed far TcpBuffer::init( char unsigned ) 
0B61    84 C0                     TEST        AL,AL 
0B63    74 03                     JE          L$106 
0B65    E9 36 01                  JMP         L$124 
0B68                          L$106:
0B68    9A 00 00 00 00            CALL        char signed far Dns::init() 
0B6D    84 C0                     TEST        AL,AL 
0B6F    74 03                     JE          L$107 
0B71    E9 52 01                  JMP         L$125 
0B74                          L$107:
0B74    BB BC 00                  MOV         BX,0x00bc 
0B77    30 E4                     XOR         AH,AH 
0B79    8E D8                     MOV         DS,AX 
0B7B    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far mTCP_sleepCallEnabled,0x00 
0B81    74 03                     JE          L$108 
0B83    E9 68 01                  JMP         L$126 
0B86                          L$108:
0B86    9A 00 00 00 00            CALL        void far Buffer_startReceiving() 
0B8B    36 8B 36 00 00            MOV         SI,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
0B90    36 8B 3E 02 00            MOV         DI,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
0B95    89 76 F8                  MOV         word ptr -0x8[BP],SI 
0B98    89 7E FA                  MOV         word ptr -0x6[BP],DI 
0B9B                          L$109:
0B9B    36 8B 1E 00 00            MOV         BX,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
0BA0    2B 5E F8                  SUB         BX,word ptr -0x8[BP] 
0BA3    36 8B 0E 02 00            MOV         CX,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
0BA8    1B 4E FA                  SBB         CX,word ptr -0x6[BP] 
0BAB    75 57                     JNE         L$114 
0BAD    83 FB 03                  CMP         BX,0x0003 
0BB0    73 52                     JAE         L$114 
0BB2    8C D1                     MOV         CX,SS 
0BB4    8D 5E F2                  LEA         BX,-0xe[BP] 
0BB7    B8 00 00                  MOV         AX,offset char unsigned far MyIpAddr[] 
0BBA    8C D2                     MOV         DX,SS 
0BBC    9A 00 00 00 00            CALL        char signed far Arp::resolve( char unsigned far *, char unsigned far * ) 
0BC1    84 C0                     TEST        AL,AL 
0BC3    74 66                     JE          L$117 
0BC5    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far Buffer_first 
0BC9    36 3A 06 00 00            CMP         AL,byte ptr SS:char unsigned far Buffer_next 
0BCE    74 67                     JE          L$119 
0BD0    9A 00 00 00 00            CALL        void far Packet_process_internal() 
0BD5                          L$110:
0BD5    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far Ip::fragsInReassembly,0x00 
0BDB    74 05                     JE          L$111 
0BDD    9A 00 00 00 00            CALL        void far Ip::purgeOverdue() 
0BE2                          L$111:
0BE2    36 83 3E 00 00 00         CMP         word ptr SS:short unsigned far Arp::pendingEntries,0x0000 
0BE8    75 5D                     JNE         L$121 
0BEA                          L$112:
0BEA    36 3B 3E 02 00            CMP         DI,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
0BEF    75 07                     JNE         L$113 
0BF1    36 3B 36 00 00            CMP         SI,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
0BF6    74 F2                     JE          L$112 
0BF8                          L$113:
0BF8    36 8B 36 00 00            MOV         SI,word ptr SS:long unsigned volatile far Timer_CurrentTicks 
0BFD    36 8B 3E 02 00            MOV         DI,word ptr SS:long unsigned volatile far Timer_CurrentTicks+0x2 
0C02    EB 97                     JMP         L$109 
0C04                          L$114:
0C04    E9 71 01                  JMP         L$133 
0C07                          L$115:
0C07    B8 00 00                  MOV         AX,utils_DATA1 
0C0A    50                        PUSH        AX 
0C0B    B8 35 02                  MOV         AX,offset L$198 
0C0E                          L$116:
0C0E    50                        PUSH        AX 
0C0F    16                        PUSH        SS 
0C10    B8 00 00                  MOV         AX,offset char const far InitErrorMsg[] 
0C13    50                        PUSH        AX 
0C14    16                        PUSH        SS 
0C15    B8 24 00                  MOV         AX,offset ___iob+0x24 
0C18    50                        PUSH        AX 
0C19    9A 00 00 00 00            CALL        fprintf_ 
0C1E    83 C4 0C                  ADD         SP,0x000c 
0C21    B0 FF                     MOV         AL,0xff 
0C23    89 EC                     MOV         SP,BP 
0C25    5D                        POP         BP 
0C26    5F                        POP         DI 
0C27    5E                        POP         SI 
0C28    CA 04 00                  RETF        0x0004 
0C2B                          L$117:
0C2B    E9 DC 00                  JMP         L$129 
0C2E                          L$118:
0C2E    B8 00 00                  MOV         AX,utils_DATA1 
0C31    50                        PUSH        AX 
0C32    B8 44 02                  MOV         AX,offset L$199 
0C35    EB D7                     JMP         L$116 
0C37                          L$119:
0C37    E9 21 01                  JMP         L$130 
0C3A                          L$120:
0C3A    0E                        PUSH        CS 
0C3B    E8 00 00                  CALL        void far Utils::endStack() 
0C3E    B8 00 00                  MOV         AX,utils_DATA1 
0C41    50                        PUSH        AX 
0C42    B8 52 02                  MOV         AX,offset L$200 
0C45    EB C7                     JMP         L$116 
0C47                          L$121:
0C47    9A 00 00 00 00            CALL        void far Arp::driveArp2() 
0C4C    EB 9C                     JMP         L$112 
0C4E                          L$122:
0C4E    B8 00 00                  MOV         AX,utils_DATA1 
0C51    50                        PUSH        AX 
0C52    B8 5D 02                  MOV         AX,offset L$201 
0C55    50                        PUSH        AX 
0C56    16                        PUSH        SS 
0C57    B8 00 00                  MOV         AX,offset char const far InitErrorMsg[] 
0C5A    50                        PUSH        AX 
0C5B    16                        PUSH        SS 
0C5C    B8 24 00                  MOV         AX,offset ___iob+0x24 
0C5F    50                        PUSH        AX 
0C60    9A 00 00 00 00            CALL        fprintf_ 
0C65    83 C4 0C                  ADD         SP,0x000c 
0C68    0E                        PUSH        CS 
0C69    E8 00 00                  CALL        void far Utils::endStack() 
0C6C    B0 FF                     MOV         AL,0xff 
0C6E    89 EC                     MOV         SP,BP 
0C70    5D                        POP         BP 
0C71    5F                        POP         DI 
0C72    5E                        POP         SI 
0C73    CA 04 00                  RETF        0x0004 
0C76                          L$123:
0C76    B8 00 00                  MOV         AX,utils_DATA1 
0C79    50                        PUSH        AX 
0C7A    B8 73 02                  MOV         AX,offset L$202 
0C7D    50                        PUSH        AX 
0C7E    16                        PUSH        SS 
0C7F    B8 00 00                  MOV         AX,offset char const far InitErrorMsg[] 
0C82    50                        PUSH        AX 
0C83    16                        PUSH        SS 
0C84    B8 24 00                  MOV         AX,offset ___iob+0x24 
0C87    50                        PUSH        AX 
0C88    9A 00 00 00 00            CALL        fprintf_ 
0C8D    83 C4 0C                  ADD         SP,0x000c 
0C90    0E                        PUSH        CS 
0C91    E8 00 00                  CALL        void far Utils::endStack() 
0C94    B0 FF                     MOV         AL,0xff 
0C96    89 EC                     MOV         SP,BP 
0C98    5D                        POP         BP 
0C99    5F                        POP         DI 
0C9A    5E                        POP         SI 
0C9B    CA 04 00                  RETF        0x0004 
0C9E                          L$124:
0C9E    B8 00 00                  MOV         AX,utils_DATA1 
0CA1    50                        PUSH        AX 
0CA2    B8 7F 02                  MOV         AX,offset L$203 
0CA5    50                        PUSH        AX 
0CA6    16                        PUSH        SS 
0CA7    B8 00 00                  MOV         AX,offset char const far InitErrorMsg[] 
0CAA    50                        PUSH        AX 
0CAB    16                        PUSH        SS 
0CAC    B8 24 00                  MOV         AX,offset ___iob+0x24 
0CAF    50                        PUSH        AX 
0CB0    9A 00 00 00 00            CALL        fprintf_ 
0CB5    83 C4 0C                  ADD         SP,0x000c 
0CB8    0E                        PUSH        CS 
0CB9    E8 00 00                  CALL        void far Utils::endStack() 
0CBC    B0 FF                     MOV         AL,0xff 
0CBE    89 EC                     MOV         SP,BP 
0CC0    5D                        POP         BP 
0CC1    5F                        POP         DI 
0CC2    5E                        POP         SI 
0CC3    CA 04 00                  RETF        0x0004 
0CC6                          L$125:
0CC6    B8 00 00                  MOV         AX,utils_DATA1 
0CC9    50                        PUSH        AX 
0CCA    B8 8B 02                  MOV         AX,offset L$204 
0CCD    50                        PUSH        AX 
0CCE    16                        PUSH        SS 
0CCF    B8 00 00                  MOV         AX,offset char const far InitErrorMsg[] 
0CD2    50                        PUSH        AX 
0CD3    16                        PUSH        SS 
0CD4    B8 24 00                  MOV         AX,offset ___iob+0x24 
0CD7    50                        PUSH        AX 
0CD8    9A 00 00 00 00            CALL        fprintf_ 
0CDD    83 C4 0C                  ADD         SP,0x000c 
0CE0    0E                        PUSH        CS 
0CE1    E8 00 00                  CALL        void far Utils::endStack() 
0CE4    B0 FF                     MOV         AL,0xff 
0CE6    89 EC                     MOV         SP,BP 
0CE8    5D                        POP         BP 
0CE9    5F                        POP         DI 
0CEA    5E                        POP         SI 
0CEB    CA 04 00                  RETF        0x0004 
0CEE                          L$126:
0CEE    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0CF1    0B 07                     OR          AX,word ptr [BX] 
0CF3    75 03                     JNE         L$128 
0CF5                          L$127:
0CF5    E9 8E FE                  JMP         L$108 
0CF8                          L$128:
0CF8    B8 80 16                  MOV         AX,0x1680 
0CFB    CD 2F                     INT         0x2f 
0CFD    84 C0                     TEST        AL,AL 
0CFF    75 F4                     JNE         L$127 
0D01    36 C6 06 00 00 01         MOV         byte ptr SS:char unsigned far mTCP_releaseTimesliceEnabled,0x01 
0D07    E9 7C FE                  JMP         L$108 
0D0A                          L$129:
0D0A    36 A0 03 00               MOV         AL,byte ptr SS:char unsigned far MyIpAddr[]+0x3 
0D0E    30 E4                     XOR         AH,AH 
0D10    50                        PUSH        AX 
0D11    36 A0 02 00               MOV         AL,byte ptr SS:char unsigned far MyIpAddr[]+0x2 
0D15    50                        PUSH        AX 
0D16    36 A0 01 00               MOV         AL,byte ptr SS:char unsigned far MyIpAddr[]+0x1 
0D1A    50                        PUSH        AX 
0D1B    36 A0 00 00               MOV         AL,byte ptr SS:char unsigned far MyIpAddr[] 
0D1F    50                        PUSH        AX 
0D20    8A 46 F7                  MOV         AL,byte ptr -0x9[BP] 
0D23    50                        PUSH        AX 
0D24    8A 46 F6                  MOV         AL,byte ptr -0xa[BP] 
0D27    50                        PUSH        AX 
0D28    8A 46 F5                  MOV         AL,byte ptr -0xb[BP] 
0D2B    50                        PUSH        AX 
0D2C    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
0D2F    50                        PUSH        AX 
0D30    8A 46 F3                  MOV         AL,byte ptr -0xd[BP] 
0D33    50                        PUSH        AX 
0D34    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
0D37    50                        PUSH        AX 
0D38    B8 00 00                  MOV         AX,utils_DATA1 
0D3B    50                        PUSH        AX 
0D3C    B8 8F 02                  MOV         AX,offset L$205 
0D3F    50                        PUSH        AX 
0D40    16                        PUSH        SS 
0D41    B8 24 00                  MOV         AX,offset ___iob+0x24 
0D44    50                        PUSH        AX 
0D45    9A 00 00 00 00            CALL        fprintf_ 
0D4A    83 C4 1C                  ADD         SP,0x001c 
0D4D    0E                        PUSH        CS 
0D4E    E8 00 00                  CALL        void far Utils::endStack() 
0D51    B0 FF                     MOV         AL,0xff 
0D53    89 EC                     MOV         SP,BP 
0D55    5D                        POP         BP 
0D56    5F                        POP         DI 
0D57    5E                        POP         SI 
0D58    CA 04 00                  RETF        0x0004 
0D5B                          L$130:
0D5B    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far mTCP_sleepCallEnabled,0x00 
0D61    75 03                     JNE         L$132 
0D63                          L$131:
0D63    E9 6F FE                  JMP         L$110 
0D66                          L$132:
0D66    CD 28                     INT         0x28 
0D68    36 80 3E 00 00 00         CMP         byte ptr SS:char unsigned far mTCP_releaseTimesliceEnabled,0x00 
0D6E    74 F3                     JE          L$131 
0D70    B8 80 16                  MOV         AX,0x1680 
0D73    CD 2F                     INT         0x2f 
0D75    E9 5D FE                  JMP         L$110 
0D78                          L$133:
0D78    9A 00 00 00 00            CALL        void far Arp::clearPendingTable() 
0D7D    30 C0                     XOR         AL,AL 
0D7F    89 EC                     MOV         SP,BP 
0D81    5D                        POP         BP 
0D82    5F                        POP         DI 
0D83    5E                        POP         SI 
0D84    CA 04 00                  RETF        0x0004 
0D87    FC                        CLD         

Routine Size: 772 bytes,    Routine Base: utils_TEXT + 0A84

0D88                          void far Utils::endStack():
0D88    53                        PUSH        BX 
0D89    51                        PUSH        CX 
0D8A    52                        PUSH        DX 
0D8B    9A 00 00 00 00            CALL        void far Buffer_stopReceiving() 
0D90    9A 00 00 00 00            CALL        char signed far Packet_release_type() 
0D95    9A 00 00 00 00            CALL        void far Dns::stop() 
0D9A    9A 00 00 00 00            CALL        void far TcpSocketMgr::stop() 
0D9F    9A 00 00 00 00            CALL        void far TcpBuffer::stop() 
0DA4    9A 00 00 00 00            CALL        void far Ip::reassemblyStop() 
0DA9    9A 00 00 00 00            CALL        void far Timer_stop() 
0DAE    36 8B 1E 00 00            MOV         BX,word ptr SS:void (far * far Utils::oldCtrlBreakHandler)() 
0DB3    36 8B 0E 02 00            MOV         CX,word ptr SS:void (far * far Utils::oldCtrlBreakHandler)()+0x2 
0DB8    B8 1B 00                  MOV         AX,0x001b 
0DBB    9A 00 00 00 00            CALL        _dos_setvect_ 
0DC0    36 8B 1E 00 00            MOV         BX,word ptr SS:void (far * far Utils::oldCtrlCHandler)() 
0DC5    36 8B 0E 02 00            MOV         CX,word ptr SS:void (far * far Utils::oldCtrlCHandler)()+0x2 
0DCA    B8 23 00                  MOV         AX,0x0023 
0DCD    9A 00 00 00 00            CALL        _dos_setvect_ 
0DD2    9A 00 00 00 00            CALL        void far Buffer_stop() 
0DD7    9A 00 00 00 00            CALL        _heapchk_ 
0DDC    85 C0                     TEST        AX,AX 
0DDE    75 0D                     JNE         L$135 
0DE0                          L$134:
0DE0    31 C0                     XOR         AX,AX 
0DE2    31 D2                     XOR         DX,DX 
0DE4    9A 00 00 00 00            CALL        fflush_ 
0DE9    5A                        POP         DX 
0DEA    59                        POP         CX 
0DEB    5B                        POP         BX 
0DEC    CB                        RETF        
0DED                          L$135:
0DED    B8 00 00                  MOV         AX,utils_DATA1 
0DF0    50                        PUSH        AX 
0DF1    B8 01 03                  MOV         AX,offset L$206 
0DF4    50                        PUSH        AX 
0DF5    16                        PUSH        SS 
0DF6    B8 24 00                  MOV         AX,offset ___iob+0x24 
0DF9    50                        PUSH        AX 
0DFA    9A 00 00 00 00            CALL        fprintf_ 
0DFF    83 C4 08                  ADD         SP,0x0008 
0E02    EB DC                     JMP         L$134 

Routine Size: 124 bytes,    Routine Base: utils_TEXT + 0D88

0E04                          void far Utils::dumpStats( __iobuf far * ):
0E04    53                        PUSH        BX 
0E05    51                        PUSH        CX 
0E06    89 C3                     MOV         BX,AX 
0E08    89 D1                     MOV         CX,DX 
0E0A    9A 00 00 00 00            CALL        void far Tcp::dumpStats( __iobuf far * ) 
0E0F    89 D8                     MOV         AX,BX 
0E11    89 CA                     MOV         DX,CX 
0E13    9A 00 00 00 00            CALL        void far Udp::dumpStats( __iobuf far * ) 
0E18    89 D8                     MOV         AX,BX 
0E1A    89 CA                     MOV         DX,CX 
0E1C    9A 00 00 00 00            CALL        void far Ip::dumpStats( __iobuf far * ) 
0E21    89 D8                     MOV         AX,BX 
0E23    89 CA                     MOV         DX,CX 
0E25    9A 00 00 00 00            CALL        void far Arp::dumpStats( __iobuf far * ) 
0E2A    89 D8                     MOV         AX,BX 
0E2C    89 CA                     MOV         DX,CX 
0E2E    9A 00 00 00 00            CALL        void far Packet_dumpStats( __iobuf far * ) 
0E33    59                        POP         CX 
0E34    5B                        POP         BX 
0E35    CB                        RETF        

Routine Size: 50 bytes,    Routine Base: utils_TEXT + 0E04

0E36                          long unsigned far Utils::timeDiff( dostime_t, dostime_t ):
0E36    56                        PUSH        SI 
0E37    57                        PUSH        DI 
0E38    55                        PUSH        BP 
0E39    89 E5                     MOV         BP,SP 
0E3B    83 EC 06                  SUB         SP,0x0006 
0E3E    50                        PUSH        AX 
0E3F    52                        PUSH        DX 
0E40    53                        PUSH        BX 
0E41    51                        PUSH        CX 
0E42    88 D0                     MOV         AL,DL 
0E44    30 E4                     XOR         AH,AH 
0E46    31 D2                     XOR         DX,DX 
0E48    BB 64 00                  MOV         BX,0x0064 
0E4B    31 C9                     XOR         CX,CX 
0E4D    9A 00 00 00 00            CALL        __I4M 
0E52    89 C3                     MOV         BX,AX 
0E54    8A 46 F7                  MOV         AL,byte ptr -0x9[BP] 
0E57    30 E4                     XOR         AH,AH 
0E59    31 F6                     XOR         SI,SI 
0E5B    89 C7                     MOV         DI,AX 
0E5D    01 DF                     ADD         DI,BX 
0E5F    11 D6                     ADC         SI,DX 
0E61    8A 46 F9                  MOV         AL,byte ptr -0x7[BP] 
0E64    31 D2                     XOR         DX,DX 
0E66    BB 70 17                  MOV         BX,0x1770 
0E69    31 C9                     XOR         CX,CX 
0E6B    9A 00 00 00 00            CALL        __I4M 
0E70    01 C7                     ADD         DI,AX 
0E72    11 D6                     ADC         SI,DX 
0E74    8A 46 F8                  MOV         AL,byte ptr -0x8[BP] 
0E77    30 E4                     XOR         AH,AH 
0E79    31 D2                     XOR         DX,DX 
0E7B    BB 40 7E                  MOV         BX,0x7e40 
0E7E    B9 05 00                  MOV         CX,0x0005 
0E81    9A 00 00 00 00            CALL        __I4M 
0E86    01 C7                     ADD         DI,AX 
0E88    11 D6                     ADC         SI,DX 
0E8A    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
0E8D    30 E4                     XOR         AH,AH 
0E8F    31 D2                     XOR         DX,DX 
0E91    BB 64 00                  MOV         BX,0x0064 
0E94    31 C9                     XOR         CX,CX 
0E96    9A 00 00 00 00            CALL        __I4M 
0E9B    89 C3                     MOV         BX,AX 
0E9D    8A 46 F3                  MOV         AL,byte ptr -0xd[BP] 
0EA0    30 E4                     XOR         AH,AH 
0EA2    C7 46 FC 00 00            MOV         word ptr -0x4[BP],0x0000 
0EA7    01 D8                     ADD         AX,BX 
0EA9    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0EAC    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0EAF    11 D0                     ADC         AX,DX 
0EB1    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0EB4    8A 46 F5                  MOV         AL,byte ptr -0xb[BP] 
0EB7    30 E4                     XOR         AH,AH 
0EB9    31 D2                     XOR         DX,DX 
0EBB    BB 70 17                  MOV         BX,0x1770 
0EBE    31 C9                     XOR         CX,CX 
0EC0    9A 00 00 00 00            CALL        __I4M 
0EC5    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
0EC8    01 C3                     ADD         BX,AX 
0ECA    89 5E FC                  MOV         word ptr -0x4[BP],BX 
0ECD    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
0ED0    11 D0                     ADC         AX,DX 
0ED2    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0ED5    8A 46 F4                  MOV         AL,byte ptr -0xc[BP] 
0ED8    30 E4                     XOR         AH,AH 
0EDA    31 D2                     XOR         DX,DX 
0EDC    BB 40 7E                  MOV         BX,0x7e40 
0EDF    B9 05 00                  MOV         CX,0x0005 
0EE2    9A 00 00 00 00            CALL        __I4M 
0EE7    89 C3                     MOV         BX,AX 
0EE9    89 D0                     MOV         AX,DX 
0EEB    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
0EEE    01 DA                     ADD         DX,BX 
0EF0    13 46 FE                  ADC         AX,word ptr -0x2[BP] 
0EF3    39 F0                     CMP         AX,SI 
0EF5    72 06                     JB          L$136 
0EF7    75 1C                     JNE         L$137 
0EF9    39 FA                     CMP         DX,DI 
0EFB    73 18                     JAE         L$137 
0EFD                          L$136:
0EFD    81 C2 00 D6               ADD         DX,0xd600 
0F01    89 C3                     MOV         BX,AX 
0F03    81 D3 83 00               ADC         BX,0x0083 
0F07    29 FA                     SUB         DX,DI 
0F09    19 F3                     SBB         BX,SI 
0F0B    89 D0                     MOV         AX,DX 
0F0D    89 DA                     MOV         DX,BX 
0F0F    89 EC                     MOV         SP,BP 
0F11    5D                        POP         BP 
0F12    5F                        POP         DI 
0F13    5E                        POP         SI 
0F14    CB                        RETF        
0F15                          L$137:
0F15    29 FA                     SUB         DX,DI 
0F17    89 C3                     MOV         BX,AX 
0F19    19 F3                     SBB         BX,SI 
0F1B    89 D0                     MOV         AX,DX 
0F1D    89 DA                     MOV         DX,BX 
0F1F    89 EC                     MOV         SP,BP 
0F21    5D                        POP         BP 
0F22    5F                        POP         DI 
0F23    5E                        POP         SI 
0F24    CB                        RETF        
0F25    FC                        CLD         
0F26                          L$138:
0F26    9B 0F                                           DW	offset L$145
0F28    0D 10                                           DW	offset L$152
0F2A    6A 10                                           DW	offset L$158
0F2C    A3 10                                           DW	offset L$160

Routine Size: 248 bytes,    Routine Base: utils_TEXT + 0E36

0F2E                          char far * far Utils::getNextToken( char far *, char far *, short unsigned ):
0F2E    56                        PUSH        SI 
0F2F    57                        PUSH        DI 
0F30    55                        PUSH        BP 
0F31    89 E5                     MOV         BP,SP 
0F33    83 EC 0C                  SUB         SP,0x000c 
0F36    50                        PUSH        AX 
0F37    52                        PUSH        DX 
0F38    89 DE                     MOV         SI,BX 
0F3A    89 4E FE                  MOV         word ptr -0x2[BP],CX 
0F3D    85 D2                     TEST        DX,DX 
0F3F    75 17                     JNE         L$141 
0F41    85 C0                     TEST        AX,AX 
0F43    75 13                     JNE         L$141 
0F45    8E D9                     MOV         DS,CX 
0F47                          L$139:
0F47    C6 04 00                  MOV         byte ptr [SI],0x00 
0F4A                          L$140:
0F4A    31 C9                     XOR         CX,CX 
0F4C    31 D2                     XOR         DX,DX 
0F4E    89 C8                     MOV         AX,CX 
0F50    89 EC                     MOV         SP,BP 
0F52    5D                        POP         BP 
0F53    5F                        POP         DI 
0F54    5E                        POP         SI 
0F55    CA 02 00                  RETF        0x0002 
0F58                          L$141:
0F58    9A 00 00 00 00            CALL        strlen_ 
0F5D    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0F60    31 DB                     XOR         BX,BX 
0F62                          L$142:
0F62    3B 5E F6                  CMP         BX,word ptr -0xa[BP] 
0F65    7D 18                     JGE         L$143 
0F67    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
0F6A    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
0F6D    01 DF                     ADD         DI,BX 
0F6F    8A 05                     MOV         AL,byte ptr [DI] 
0F71    30 E4                     XOR         AH,AH 
0F73    9A 00 00 00 00            CALL        isspace_ 
0F78    85 C0                     TEST        AX,AX 
0F7A    74 03                     JE          L$143 
0F7C    43                        INC         BX 
0F7D    EB E3                     JMP         L$142 
0F7F                          L$143:
0F7F    3B 5E F6                  CMP         BX,word ptr -0xa[BP] 
0F82    74 30                     JE          L$146 
0F84    31 C9                     XOR         CX,CX 
0F86    31 D2                     XOR         DX,DX 
0F88                          L$144:
0F88    3B 5E F6                  CMP         BX,word ptr -0xa[BP] 
0F8B    7D 3F                     JGE         L$148 
0F8D    83 F9 03                  CMP         CX,0x0003 
0F90    77 51                     JA          L$149 
0F92    89 CF                     MOV         DI,CX 
0F94    D1 E7                     SHL         DI,0x01 
0F96    2E FF A5 26 0F            JMP         word ptr CS:L$138[DI] 
0F9B                          L$145:
0F9B    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
0F9E    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0FA1    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
0FA4    01 DF                     ADD         DI,BX 
0FA6    8E D8                     MOV         DS,AX 
0FA8    8A 05                     MOV         AL,byte ptr [DI] 
0FAA    3C 22                     CMP         AL,0x22 
0FAC    75 0B                     JNE         L$147 
0FAE    B9 01 00                  MOV         CX,0x0001 
0FB1    43                        INC         BX 
0FB2    EB D4                     JMP         L$144 
0FB4                          L$146:
0FB4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0FB7    EB 8E                     JMP         L$139 
0FB9                          L$147:
0FB9    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
0FBC    C6 46 F5 00               MOV         byte ptr -0xb[BP],0x00 
0FC0    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0FC3    9A 00 00 00 00            CALL        isspace_ 
0FC8    85 C0                     TEST        AX,AX 
0FCA    74 19                     JE          L$150 
0FCC                          L$148:
0FCC    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
0FCF    39 C2                     CMP         DX,AX 
0FD1    73 65                     JAE         L$153 
0FD3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0FD6    01 D6                     ADD         SI,DX 
0FD8    C6 04 00                  MOV         byte ptr [SI],0x00 
0FDB    3B 5E F6                  CMP         BX,word ptr -0xa[BP] 
0FDE    75 5B                     JNE         L$154 
0FE0    E9 67 FF                  JMP         L$140 
0FE3                          L$149:
0FE3    EB 1F                     JMP         L$151 
0FE5                          L$150:
0FE5    3B 56 0A                  CMP         DX,word ptr 0xa[BP] 
0FE8    73 1A                     JAE         L$151 
0FEA    89 56 F4                  MOV         word ptr -0xc[BP],DX 
0FED    42                        INC         DX 
0FEE    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0FF1    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
0FF4    01 F0                     ADD         AX,SI 
0FF6    89 46 F4                  MOV         word ptr -0xc[BP],AX 
0FF9    8E 46 FC                  MOV         ES,word ptr -0x4[BP] 
0FFC    26 8A 05                  MOV         AL,byte ptr ES:[DI] 
0FFF    8B 7E F4                  MOV         DI,word ptr -0xc[BP] 
1002    88 05                     MOV         byte ptr [DI],AL 
1004                          L$151:
1004    83 F9 04                  CMP         CX,0x0004 
1007    74 C3                     JE          L$148 
1009    43                        INC         BX 
100A    E9 7B FF                  JMP         L$144 
100D                          L$152:
100D    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
1010    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
1013    01 DF                     ADD         DI,BX 
1015    89 D0                     MOV         AX,DX 
1017    40                        INC         AX 
1018    89 46 F8                  MOV         word ptr -0x8[BP],AX 
101B    80 3D 22                  CMP         byte ptr [DI],0x22 
101E    75 1E                     JNE         L$155 
1020    31 C9                     XOR         CX,CX 
1022    3B 56 0A                  CMP         DX,word ptr 0xa[BP] 
1025    73 DD                     JAE         L$151 
1027    89 D0                     MOV         AX,DX 
1029    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
102C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
102F    89 F7                     MOV         DI,SI 
1031    01 C7                     ADD         DI,AX 
1033    C6 05 22                  MOV         byte ptr [DI],0x22 
1036    EB CC                     JMP         L$151 
1038                          L$153:
1038    E9 F6 00                  JMP         L$167 
103B                          L$154:
103B    E9 04 01                  JMP         L$168 
103E                          L$155:
103E    B9 02 00                  MOV         CX,0x0002 
1041    3B 56 0A                  CMP         DX,word ptr 0xa[BP] 
1044    73 BE                     JAE         L$151 
1046    89 56 F4                  MOV         word ptr -0xc[BP],DX 
1049    89 C2                     MOV         DX,AX 
104B    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
104E    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1051    01 F0                     ADD         AX,SI 
1053    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1056    8A 05                     MOV         AL,byte ptr [DI] 
1058    8B 7E F4                  MOV         DI,word ptr -0xc[BP] 
105B    26 88 05                  MOV         byte ptr ES:[DI],AL 
105E    83 F9 04                  CMP         CX,0x0004 
1061    75 03                     JNE         L$157 
1063                          L$156:
1063    E9 66 FF                  JMP         L$148 
1066                          L$157:
1066    43                        INC         BX 
1067    E9 1E FF                  JMP         L$144 
106A                          L$158:
106A    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
106D    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
1070    01 DF                     ADD         DI,BX 
1072    80 3D 22                  CMP         byte ptr [DI],0x22 
1075    75 07                     JNE         L$159 
1077    B9 03 00                  MOV         CX,0x0003 
107A    43                        INC         BX 
107B    E9 0A FF                  JMP         L$144 
107E                          L$159:
107E    3B 56 0A                  CMP         DX,word ptr 0xa[BP] 
1081    73 81                     JAE         L$151 
1083    89 56 F4                  MOV         word ptr -0xc[BP],DX 
1086    42                        INC         DX 
1087    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
108A    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
108D    01 F0                     ADD         AX,SI 
108F    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1092    8A 05                     MOV         AL,byte ptr [DI] 
1094    8B 7E F4                  MOV         DI,word ptr -0xc[BP] 
1097    26 88 05                  MOV         byte ptr ES:[DI],AL 
109A    83 F9 04                  CMP         CX,0x0004 
109D    74 C4                     JE          L$156 
109F    43                        INC         BX 
10A0    E9 E5 FE                  JMP         L$144 
10A3                          L$160:
10A3    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
10A6    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
10A9    01 DF                     ADD         DI,BX 
10AB    8E D9                     MOV         DS,CX 
10AD    8A 05                     MOV         AL,byte ptr [DI] 
10AF    30 E4                     XOR         AH,AH 
10B1    9A 00 00 00 00            CALL        isspace_ 
10B6    85 C0                     TEST        AX,AX 
10B8    75 A9                     JNE         L$156 
10BA    89 D0                     MOV         AX,DX 
10BC    40                        INC         AX 
10BD    89 46 FA                  MOV         word ptr -0x6[BP],AX 
10C0    8E D9                     MOV         DS,CX 
10C2    80 3D 22                  CMP         byte ptr [DI],0x22 
10C5    75 26                     JNE         L$165 
10C7    B9 02 00                  MOV         CX,0x0002 
10CA    3B 56 0A                  CMP         DX,word ptr 0xa[BP] 
10CD    72 03                     JB          L$162 
10CF                          L$161:
10CF    E9 32 FF                  JMP         L$151 
10D2                          L$162:
10D2    89 D0                     MOV         AX,DX 
10D4    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
10D7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
10DA    89 F7                     MOV         DI,SI 
10DC    01 C7                     ADD         DI,AX 
10DE    C6 05 22                  MOV         byte ptr [DI],0x22 
10E1    83 F9 04                  CMP         CX,0x0004 
10E4    75 03                     JNE         L$164 
10E6                          L$163:
10E6    E9 E3 FE                  JMP         L$148 
10E9                          L$164:
10E9    43                        INC         BX 
10EA    E9 9B FE                  JMP         L$144 
10ED                          L$165:
10ED    B9 02 00                  MOV         CX,0x0002 
10F0    3B 56 0A                  CMP         DX,word ptr 0xa[BP] 
10F3    73 0F                     JAE         L$166 
10F5    89 D0                     MOV         AX,DX 
10F7    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
10FA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
10FD    89 F7                     MOV         DI,SI 
10FF    01 C7                     ADD         DI,AX 
1101    C6 05 22                  MOV         byte ptr [DI],0x22 
1104                          L$166:
1104    3B 56 0A                  CMP         DX,word ptr 0xa[BP] 
1107    73 C6                     JAE         L$161 
1109    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
110C    8B 7E F2                  MOV         DI,word ptr -0xe[BP] 
110F    01 DF                     ADD         DI,BX 
1111    89 56 F4                  MOV         word ptr -0xc[BP],DX 
1114    42                        INC         DX 
1115    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
1118    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
111B    01 F0                     ADD         AX,SI 
111D    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1120    8A 05                     MOV         AL,byte ptr [DI] 
1122    8B 7E F4                  MOV         DI,word ptr -0xc[BP] 
1125    26 88 05                  MOV         byte ptr ES:[DI],AL 
1128    83 F9 04                  CMP         CX,0x0004 
112B    74 B9                     JE          L$163 
112D    43                        INC         BX 
112E    E9 57 FE                  JMP         L$144 
1131                          L$167:
1131    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1134    01 C6                     ADD         SI,AX 
1136    C6 44 FF 00               MOV         byte ptr -0x1[SI],0x00 
113A    3B 5E F6                  CMP         BX,word ptr -0xa[BP] 
113D    75 03                     JNE         L$168 
113F    E9 08 FE                  JMP         L$140 
1142                          L$168:
1142    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
1145    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
1148    01 D9                     ADD         CX,BX 
114A    89 C8                     MOV         AX,CX 
114C    89 EC                     MOV         SP,BP 
114E    5D                        POP         BP 
114F    5F                        POP         DI 
1150    5E                        POP         SI 
1151    CA 02 00                  RETF        0x0002 

Routine Size: 550 bytes,    Routine Base: utils_TEXT + 0F2E

No disassembly errors

List of external references

SYMBOL
-------
___iob			01A2 01D9 02C0 03A8 03CB 03EA 041A 08B2 08D4 08F4 0970 0C16 0C5D 0C85 0CAD 0CD5 0D42 0DF7 
__get_errno_ptr_	0183 
__I4M			0E4E 0E6C 0E82 0E97 0EC1 0EE3 
__iobuf far * far Utils::CfgFile
			0944 0949 0955 095A 097D 0982 098B 0990 09B0 09B5 09C8 09CD 09F3 09F8 
_dos_getvect_		0AC8 0AD9 
_dos_setvect_		0AEA 0AF6 0DBC 0DCE 
_heapchk_		0DD8 
atoi_			0921 
bool far Preferred_nameserver_set
			0378 06FD 
bool far Utils::rtrim( char far * )
			0407 0A0C 
char const far ConfigFileErrMsg[]
			03C6 096B 
char const far hexDigits[]
			005E 0071 
char const far InitErrorMsg[]
			0C11 0C58 0C80 0CA8 0CD0 
char const far Parm_Domain[]
			070B 0799 
char const far Parm_Gateway[]
			05CD 062E 
char const far Parm_Hostname[]
			0469 0543 
char const far Parm_HostsFilename[]
			071E 07C6 
char const far Parm_IpAddr[]
			02FB 047C 054B 
char const far Parm_Mtu[]
			0731 0764 
char const far Parm_Nameserver[]
			0635 0696 
char const far Parm_Nameserver_preferred[]
			069D 0704 
char const far Parm_Netmask[]
			0553 05C6 
char const far Parm_PacketInt[]
			02DF 0453 0516 
char far * far Utils::CfgFilenamePtr
			0208 020D 03BD 03C2 0930 0935 0962 0967 
char far * far Utils::getNextToken( char far *, char far *, short unsigned )
			0439 0A1E 
char far Dns::Domain[]	0773 0777 
char far Dns::HostsFilename[]
			07A3 07A7 
char far dumpBytesBuffer[]
			000F 0016 001A 0043 0063 0076 007C 0094 009B 00A4 00C4 00CF 00D5 00DB 00E5 00F9 00FF 
char far MyHostname[]	0520 0523 
char far Utils::lineBuffer[]
			027C 0401 0433 09EE 0A06 0A18 
char far Utils::parmName[]
			042E 044A 0458 046E 0481 0558 05D2 063A 06A2 0710 0723 0736 07EB 07FF 086C 0A13 0A34 
char signed far Arp::resolve( char unsigned far *, char unsigned far * )
			0BBD 
char signed far Buffer_init()
			0AA7 
char signed far Dns::init()
			0B69 
char signed far Packet_init( char unsigned )
			0AB9 
char signed far Packet_registerEtherType( short unsigned, void (far *)())
			0B0E 0B23 
char signed far Packet_release_type()
			0D91 
char signed far TcpBuffer::init( char unsigned )
			0B5D 
char signed far TcpSocketMgr::init( char unsigned )
			0B4C 
char unsigned const far IpBroadcastNonRoutable[]
			02EF 02F6 
char unsigned far Buffer_first
			0BC7 
char unsigned far Buffer_next
			0BCC 
char unsigned far Dns::NameServer[]
			0389 038D 067B 0682 0689 0690 
char unsigned far Gateway[]
			0613 061A 0621 0628 
char unsigned far Ip::fragsInReassembly
			0BD8 
char unsigned far mTCP_releaseTimesliceEnabled
			0D04 0D6B 
char unsigned far mTCP_sleepCallEnabled
			0927 0B7E 0D5E 
char unsigned far MyEthAddr[]
			0AFB 
char unsigned far MyIpAddr[]
			02E6 02EA 04C2 04C9 04D0 04D7 04DB 04E0 0BB8 0D0C 0D13 0D18 0D1D 
char unsigned far Netmask[]
			0599 05A0 05A7 05AE 05B2 05B7 
char unsigned far Preferred_nameserver[]
			0380 0384 06E3 06EA 06F1 06F8 
char unsigned far Utils::packetInt
			02D9 04F3 0AB4 
fclose_			02A3 0993 
feof_			016F 0260 09D0 
fflush_			0DE5 
fgets_			0151 
fopen_			0221 093E 
fprintf_		01A6 01DD 02C4 03AC 03CF 03EE 041E 08B6 08D8 08F8 0974 0C1A 0C61 0C89 0CB1 0CD9 0D46 0DFB 
fputs_			00A9 00EA 
fseek_			09BC 
getenv_			0202 0912 
int far Ip::initForReassembly()
			0B36 
int far Utils::getLine( __iobuf far *, bool, char far *, int, int )
			028A 09FF 
isspace_		0A4D 0F74 0FC4 10B2 
long unsigned far MyIpAddr_u
			04E4 04E9 
long unsigned far Netmask_u
			05BB 05C0 
long unsigned volatile far Timer_CurrentTicks
			0B8E 0B93 0B9E 0BA6 0BED 0BF4 0BFB 0C00 
short unsigned far Arp::pendingEntries
			0BE5 
short unsigned far MyMTU076D 07DF 
srand_			0AA2 
sscanf_			04B1 0506 0536 0588 0602 066A 06D2 0757 0789 07B9 0820 084E 088D 
strerror_		0192 
stricmp_		045D 0473 0486 055D 05D7 063F 06A7 0715 0728 073B 07F0 0804 0871 0A39 
strlen_			0F59 
strncpy_		0A69 
time_			0336 0A9D 
void (far * far Utils::oldCtrlBreakHandler)()
			0ACE 0AD3 0DB1 0DB6 
void (far * far Utils::oldCtrlCHandler)()
			0ADF 0AE4 0DC3 0DC8 
void far Arp::clearPendingTable()
			0D79 
void far Arp::driveArp2()
			0C48 
void far Arp::dumpStats( __iobuf far * )
			0E26 
void far Arp::init()	0B31 
void far Arp::processArp( char unsigned far *, short unsigned )
			0B1A 0B1D 
void far Buffer_startReceiving()
			0B87 
void far Buffer_stop()	0DD3 
void far Buffer_stopReceiving()
			0D8C 
void far Dns::stop()	0D96 
void far Icmp::init()	0B42 
void far Ip::dumpStats( __iobuf far * )
			0E1D 
void far Ip::process( char unsigned far *, short unsigned )
			0B05 0B08 
void far Ip::purgeOverdue()
			0BDE 
void far Ip::reassemblyStop()
			0DA5 
void far Packet_dumpStats( __iobuf far * )
			0E2F 
void far Packet_get_addr( char unsigned far * )
			0B00 
void far Packet_process_internal()
			0BD1 
void far Tcp::dumpStats( __iobuf far * )
			0E0B 
void far TcpBuffer::stop()
			0DA0 
void far TcpSocketMgr::stop()
			0D9B 
void far Timer_start()	0B2C 
void far Timer_stop()	0DAA 
void far Udp::dumpStats( __iobuf far * )
			0E14 
void far Utils::endStack()
			0C3C 0C6A 0C92 0CBA 0CE2 0D4F 
void far Utils::parseOptionalEnvVars()
			0391 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 PARA USE16 00000101 bytes
0000                          char const far Parm_PacketInt[]:
0000    50 41 43 4B 45 54 49 4E 54 00 00 00 00 00 00 00 PACKETINT.......
0010                          char const far Parm_Hostname[]:
0010    48 4F 53 54 4E 41 4D 45 00 00 00 00 00 00 00 00 HOSTNAME........
0020                          char const far Parm_Hostname_Assigned[]:
0020    48 4F 53 54 4E 41 4D 45 5F 41 53 53 49 47 4E 45 HOSTNAME_ASSIGNE
0030    44 00 00 00 00 00 00 00                         D.......
0038                          char const far Parm_Domain[]:
0038    44 4F 4D 41 49 4E 00 00                         DOMAIN..
0040                          char const far Parm_IpAddr[]:
0040    49 50 41 44 44 52 00 00                         IPADDR..
0048                          char const far Parm_Gateway[]:
0048    47 41 54 45 57 41 59 00                         GATEWAY.
0050                          char const far Parm_Netmask[]:
0050    4E 45 54 4D 41 53 4B 00                         NETMASK.
0058                          char const far Parm_Nameserver[]:
0058    4E 41 4D 45 53 45 52 56 45 52 00 00 00 00 00 00 NAMESERVER......
0068                          char const far Parm_Nameserver_preferred[]:
0068    4E 41 4D 45 53 45 52 56 45 52 5F 50 52 45 46 45 NAMESERVER_PREFE
0078    52 52 45 44 00 00 00 00                         RRED....
0080                          char const far Parm_Mtu[]:
0080    4D 54 55 00 00 00 00 00                         MTU.....
0088                          char const far Parm_HostsFilename[]:
0088    48 4F 53 54 53 46 49 4C 45 00 00 00 00 00 00 00 HOSTSFILE.......
0098                          char const far Parm_DHCPLeaseRequest[]:
0098    44 48 43 50 5F 4C 45 41 53 45 5F 52 45 51 55 45 DHCP_LEASE_REQUE
00A8    53 54 5F 53 45 43 53 00                         ST_SECS.
00B0                          char const far ConfigFileErrMsg[]:
00B0    43 6F 6E 66 69 67 20 66 69 6C 65 20 27 25 73 27 Config file '%s'
00C0    20 6E 6F 74 20 66 6F 75 6E 64 0A 00 00 00 00 00  not found......
00D0                          char const far InitErrorMsg[]:
00D0    49 6E 69 74 3A 20 63 6F 75 6C 64 20 6E 6F 74 20 Init: could not 
00E0    73 65 74 75 70 20 25 73 0A 00 00 00 00 00 00 00 setup %s........
00F0                          char const far hexDigits[]:
00F0    30 31 32 33 34 35 36 37 38 39 41 42 43 44 45 46 0123456789ABCDEF
0100    00                                              .

Segment: _DATA BYTE USE16 00000001 bytes
0000                          char unsigned far mTCP_sleepCallEnabled:
0000    01                                              .

Segment: _BSS PARA USE16 0000012C bytes
0000                          char unsigned far mTCP_releaseTimesliceEnabled:
0004                          char unsigned far Preferred_nameserver[]:
0008                          bool far Preferred_nameserver_set:
0009                          char unsigned far Utils::packetInt:
000A                          __iobuf far * far Utils::CfgFile:
000E                          char far * far Utils::CfgFilenamePtr:
0012                          void (far * far Utils::oldCtrlBreakHandler)():
0016                          void (far * far Utils::oldCtrlCHandler)():
0020                          char far Utils::lineBuffer[]:
00C0                          char far Utils::parmName[]:
00E8                          char far dumpBytesBuffer[]:

BSS Size: 300 bytes

Segment: utils_DATA1 BYTE USE16 0000031A bytes
0000                          L$169:
0000    6D 54 43 50 3A 20 43 6F 6E 66 69 67 20 66 69 6C mTCP: Config fil
0010    65 20 72 65 61 64 20 65 72 72 6F 72 3A 20 25 73 e read error: %s
0020    0A 00                                           ..
0022                          L$170:
0022    6D 54 43 50 3A 20 4C 69 6E 65 20 74 6F 6F 20 6C mTCP: Line too l
0032    6F 6E 67 20 61 74 20 6C 69 6E 65 20 25 75 20 6F ong at line %u o
0042    66 20 74 68 65 20 63 6F 6E 66 69 67 20 66 69 6C f the config fil
0052    65 2E 0A 00                                     e...
0056                          L$171:
0056    4D 54 43 50 43 46 47 00                         MTCPCFG.
005E                          L$172:
005E    4E 65 65 64 20 74 6F 20 73 65 74 20 4D 54 43 50 Need to set MTCP
006E    43 46 47 20 65 6E 76 20 76 61 72 69 61 62 6C 65 CFG env variable
007E    0A 00                                           ..
0080                          L$173:
0080    72 00                                           r.
0082                          L$174:
0082    6D 54 43 50 3A 20 57 61 72 6E 69 6E 67 20 2D 20 mTCP: Warning - 
0092    74 72 61 69 6C 69 6E 67 20 77 68 69 74 65 73 70 trailing whitesp
00A2    61 63 65 20 64 65 74 65 63 74 65 64 20 6F 6E 20 ace detected on 
00B2    6C 69 6E 65 20 25 75 20 6F 66 20 74 68 65 20 63 line %u of the c
00C2    6F 6E 66 69 67 20 66 69 6C 65 2E 0A 00          onfig file...
00CF                          L$175:
00CF    25 78 00                                        %x.
00D2                          L$176:
00D2    25 73 00                                        %s.
00D5                          L$177:
00D5    25 64 2E 25 64 2E 25 64 2E 25 64 0A 00          %d.%d.%d.%d..
00E2                          L$178:
00E2    25 64 2E 25 64 2E 25 64 2E 25 64 0A 00          %d.%d.%d.%d..
00EF                          L$179:
00EF    25 64 2E 25 64 2E 25 64 2E 25 64 0A 00          %d.%d.%d.%d..
00FC                          L$180:
00FC    25 64 2E 25 64 2E 25 64 2E 25 64 0A 00          %d.%d.%d.%d..
0109                          L$181:
0109    25 64 2E 25 64 2E 25 64 2E 25 64 0A 00          %d.%d.%d.%d..
0116                          L$182:
0116    25 73 00                                        %s.
0119                          L$183:
0119    25 73 00                                        %s.
011C                          L$184:
011C    25 64 0A 00                                     %d..
0120                          L$185:
0120    54 49 4D 45 53 54 41 4D 50 00                   TIMESTAMP.
012A                          L$186:
012A    20 28 20 25 6C 75 20 29 00                       ( %lu ).
0133                          L$187:
0133    4C 45 41 53 45 5F 54 49 4D 45 00                LEASE_TIME.
013E                          L$188:
013E    25 6C 75 00                                     %lu.
0142                          L$189:
0142    44 48 43 50 5F 4C 45 41 53 45 5F 54 48 52 45 53 DHCP_LEASE_THRES
0152    48 4F 4C 44 00                                  HOLD.
0157                          L$190:
0157    25 6C 75 00                                     %lu.
015B                          L$191:
015B    0A 00                                           ..
015D                          L$192:
015D    6D 54 63 70 3A 20 27 25 73 27 20 69 73 20 74 68 mTcp: '%s' is th
016D    65 20 77 72 6F 6E 67 20 66 6F 72 6D 61 74 20 6F e wrong format o
017D    72 20 6E 6F 74 20 73 65 74 20 63 6F 72 72 65 63 r not set correc
018D    74 6C 79 2E 0A 00                               tly...
0193                          L$193:
0193    6D 54 43 50 3A 20 27 25 73 27 20 6D 75 73 74 20 mTCP: '%s' must 
01A3    62 65 20 73 65 74 2E 0A 00                      be set...
01AC                          L$194:
01AC    59 6F 75 72 20 44 48 43 50 20 6C 65 61 73 65 20 Your DHCP lease 
01BC    68 61 73 20 65 78 70 69 72 65 64 21 20 20 50 6C has expired!  Pl
01CC    65 61 73 65 20 72 75 6E 20 44 48 43 50 2E 45 58 ease run DHCP.EX
01DC    45 2E 0A 00                                     E...
01E0                          L$195:
01E0    59 6F 75 72 20 44 48 43 50 20 6C 65 61 73 65 20 Your DHCP lease 
01F0    65 78 70 69 72 65 73 20 69 6E 20 6C 65 73 73 20 expires in less 
0200    74 68 61 6E 20 25 6C 75 20 73 65 63 6F 6E 64 73 than %lu seconds
0210    21 20 20 50 6C 65 61 73 65 20 72 75 6E 20 44 48 !  Please run DH
0220    43 50 2E 45 58 45 2E 0A 00                      CP.EXE...
0229                          L$196:
0229    4D 54 43 50 53 4C 45 45 50 00                   MTCPSLEEP.
0233                          L$197:
0233    72 00                                           r.
0235                          L$198:
0235    70 61 63 6B 65 74 20 62 75 66 66 65 72 73 00    packet buffers.
0244                          L$199:
0244    70 61 63 6B 65 74 20 64 72 69 76 65 72 00       packet driver.
0252                          L$200:
0252    45 74 68 65 72 54 79 70 65 73 00                EtherTypes.
025D                          L$201:
025D    49 50 20 72 65 61 73 73 65 6D 62 6C 79 20 62 75 IP reassembly bu
026D    66 66 65 72 73 00                               ffers.
0273                          L$202:
0273    54 43 50 20 73 6F 63 6B 65 74 73 00             TCP sockets.
027F                          L$203:
027F    54 43 50 20 62 75 66 66 65 72 73 00             TCP buffers.
028B                          L$204:
028B    44 4E 53 00                                     DNS.
028F                          L$205:
028F    49 6E 69 74 3A 20 49 50 20 61 64 64 72 65 73 73 Init: IP address
029F    20 63 6F 6E 66 6C 69 63 74 21 0A 41 20 6D 61 63  conflict!.A mac
02AF    68 69 6E 65 20 77 69 74 68 20 4D 41 43 20 61 64 hine with MAC ad
02BF    64 72 65 73 73 20 25 30 32 78 3A 25 30 32 78 3A dress %02x:%02x:
02CF    25 30 32 78 3A 25 30 32 78 3A 25 30 32 78 3A 25 %02x:%02x:%02x:%
02DF    30 32 78 20 69 73 20 61 6C 72 65 61 64 79 20 75 02x is already u
02EF    73 69 6E 67 20 25 64 2E 25 64 2E 25 64 2E 25 64 sing %d.%d.%d.%d
02FF    0A 00                                           ..
0301                          L$206:
0301    45 6E 64 3A 20 68 65 61 70 20 69 73 20 63 6F 72 End: heap is cor
0311    72 75 70 74 65 64 21 0A 00                      rupted!..

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
__iobuf far * far Utils::CfgFile
			_BSS			0000000A
__iobuf far * far Utils::openCfgFile()
			utils_TEXT		0000092C
bool far Preferred_nameserver_set
			_BSS			00000008
bool far Utils::rtrim( char far * )
			utils_TEXT		00000104
char const far Parm_DHCPLeaseRequest[]
			CONST2			00000098
char const far Parm_Domain[]
			CONST2			00000038
char const far Parm_Gateway[]
			CONST2			00000048
char const far Parm_Hostname[]
			CONST2			00000010
char const far Parm_Hostname_Assigned[]
			CONST2			00000020
char const far Parm_HostsFilename[]
			CONST2			00000088
char const far Parm_IpAddr[]
			CONST2			00000040
char const far Parm_Mtu[]
			CONST2			00000080
char const far Parm_Nameserver[]
			CONST2			00000058
char const far Parm_Nameserver_preferred[]
			CONST2			00000068
char const far Parm_Netmask[]
			CONST2			00000050
char const far Parm_PacketInt[]
			CONST2			00000000
char far * far Utils::CfgFilenamePtr
			_BSS			0000000E
char far * far Utils::getNextToken( char far *, char far *, short unsigned )
			utils_TEXT		00000F2E
char far Utils::lineBuffer[]
			_BSS			00000020
char far Utils::parmName[]
			_BSS			000000C0
char signed far Utils::getAppValue( char const far *, char far *, short unsigned )
			utils_TEXT		0000099A
char signed far Utils::initStack( char unsigned, char unsigned, void (far *)(), void (far *)())
			utils_TEXT		00000A84
char signed far Utils::parseEnv()
			utils_TEXT		000001F0
char unsigned far mTCP_releaseTimesliceEnabled
			_BSS			00000000
char unsigned far mTCP_sleepCallEnabled
			_DATA			00000000
char unsigned far Preferred_nameserver[]
			_BSS			00000004
char unsigned far Utils::packetInt
			_BSS			00000009
int far Utils::getLine( __iobuf far *, bool, char far *, int, int )
			utils_TEXT		0000012E
long unsigned far Utils::timeDiff( dostime_t, dostime_t )
			utils_TEXT		00000E36
void (far * far Utils::oldCtrlBreakHandler)()
			_BSS			00000012
void (far * far Utils::oldCtrlCHandler)()
			_BSS			00000016
void far Utils::closeCfgFile()
			utils_TEXT		00000988
void far Utils::dumpBytes( __iobuf far *, char unsigned far *, int unsigned )
			utils_TEXT		00000000
void far Utils::dumpStats( __iobuf far * )
			utils_TEXT		00000E04
void far Utils::endStack()
			utils_TEXT		00000D88
void far Utils::parseOptionalEnvVars()
			utils_TEXT		0000090A
