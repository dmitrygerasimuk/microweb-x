Module: F:\DOS\MICROWEB\dev\src\DOS\BIOSVid.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: BIOSVid_TEXT BYTE USE16 0000067C bytes
0000                          far BIOSVideoDriver::BIOSVideoDriver():
0000    53                        PUSH        BX 
0001    89 C3                     MOV         BX,AX 
0003    8E DA                     MOV         DS,DX 
0005    C7 47 14 04 00            MOV         word ptr 0x14[BX],offset void (far * const far __vftbl[])()+0x4 
000A    C7 47 16 00 00            MOV         word ptr 0x16[BX],seg void (far * const far __vftbl[])() 
000F    C7 47 18 FF FF            MOV         word ptr 0x18[BX],0xffff 
0014    5B                        POP         BX 
0015    CB                        RETF        

Routine Size: 22 bytes,    Routine Base: BIOSVid_TEXT + 0000

0016                          void far BIOSVideoDriver::GeneratePalette():
0016    53                        PUSH        BX 
0017    51                        PUSH        CX 
0018    56                        PUSH        SI 
0019    57                        PUSH        DI 
001A    55                        PUSH        BP 
001B    89 E5                     MOV         BP,SP 
001D    83 EC 0A                  SUB         SP,0x000a 
0020    89 C6                     MOV         SI,AX 
0022    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0025    B8 00 01                  MOV         AX,0x0100 
0028    9A 00 00 00 00            CALL        void far * far operator new []( int unsigned ) 
002D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0030    89 44 0C                  MOV         word ptr 0xc[SI],AX 
0033    89 54 0E                  MOV         word ptr 0xe[SI],DX 
0036    8B 54 0C                  MOV         DX,word ptr 0xc[SI] 
0039    8B 44 0E                  MOV         AX,word ptr 0xe[SI] 
003C    85 C0                     TEST        AX,AX 
003E    75 14                     JNE         L$1 
0040    85 D2                     TEST        DX,DX 
0042    75 10                     JNE         L$1 
0044    B8 00 00                  MOV         AX,BIOSVid_DATA2 
0047    50                        PUSH        AX 
0048    B8 00 00                  MOV         AX,offset L$61 
004B    50                        PUSH        AX 
004C    9A 00 00 00 00            CALL        void far Platform::FatalError( char const far *, ... ) 
0051    83 C4 04                  ADD         SP,0x0004 
0054                          L$1:
0054    31 FF                     XOR         DI,DI 
0056                          L$2:
0056    89 F8                     MOV         AX,DI 
0058    25 E0 00                  AND         AX,0x00e0 
005B    89 46 F6                  MOV         word ptr -0xa[BP],AX 
005E    89 F8                     MOV         AX,DI 
0060    30 E4                     XOR         AH,AH 
0062    24 1C                     AND         AL,0x1c 
0064    B1 03                     MOV         CL,0x03 
0066    D3 E0                     SHL         AX,CL 
0068    89 46 FC                  MOV         word ptr -0x4[BP],AX 
006B    89 F8                     MOV         AX,DI 
006D    30 E4                     XOR         AH,AH 
006F    20 C8                     AND         AL,CL 
0071    B1 06                     MOV         CL,0x06 
0073    D3 E0                     SHL         AX,CL 
0075    99                        CWD         
0076    BB FF 00                  MOV         BX,0x00ff 
0079    31 C9                     XOR         CX,CX 
007B    9A 00 00 00 00            CALL        __I4M 
0080    BB C0 00                  MOV         BX,0x00c0 
0083    31 C9                     XOR         CX,CX 
0085    9A 00 00 00 00            CALL        __I4D 
008A    89 46 F8                  MOV         word ptr -0x8[BP],AX 
008D    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
0090    99                        CWD         
0091    BB FF 00                  MOV         BX,0x00ff 
0094    31 C9                     XOR         CX,CX 
0096    9A 00 00 00 00            CALL        __I4M 
009B    BB E0 00                  MOV         BX,0x00e0 
009E    31 C9                     XOR         CX,CX 
00A0    9A 00 00 00 00            CALL        __I4D 
00A5    89 46 FA                  MOV         word ptr -0x6[BP],AX 
00A8    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
00AB    99                        CWD         
00AC    BB FF 00                  MOV         BX,0x00ff 
00AF    31 C9                     XOR         CX,CX 
00B1    9A 00 00 00 00            CALL        __I4M 
00B6    BB E0 00                  MOV         BX,0x00e0 
00B9    31 C9                     XOR         CX,CX 
00BB    9A 00 00 00 00            CALL        __I4D 
00C0    BA 05 00                  MOV         DX,0x0005 
00C3    F7 EA                     IMUL        DX 
00C5    99                        CWD         
00C6    BB FF 00                  MOV         BX,0x00ff 
00C9    F7 FB                     IDIV        BX 
00CB    BA 24 00                  MOV         DX,0x0024 
00CE    F7 EA                     IMUL        DX 
00D0    89 C1                     MOV         CX,AX 
00D2    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
00D5    BA 05 00                  MOV         DX,0x0005 
00D8    F7 EA                     IMUL        DX 
00DA    99                        CWD         
00DB    F7 FB                     IDIV        BX 
00DD    BA 06 00                  MOV         DX,0x0006 
00E0    F7 EA                     IMUL        DX 
00E2    01 C1                     ADD         CX,AX 
00E4    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
00E7    BA 05 00                  MOV         DX,0x0005 
00EA    F7 EA                     IMUL        DX 
00EC    99                        CWD         
00ED    F7 FB                     IDIV        BX 
00EF    01 C1                     ADD         CX,AX 
00F1    83 C1 10                  ADD         CX,0x0010 
00F4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
00F7    C5 5C 0C                  LDS         BX,dword ptr 0xc[SI] 
00FA    01 FB                     ADD         BX,DI 
00FC    88 0F                     MOV         byte ptr [BX],CL 
00FE    47                        INC         DI 
00FF    81 FF 00 01               CMP         DI,0x0100 
0103    7D 03                     JGE         L$3 
0105    E9 4E FF                  JMP         L$2 
0108                          L$3:
0108    BA FF 00                  MOV         DX,0x00ff 
010B    B8 C6 03                  MOV         AX,0x03c6 
010E    9A 00 00 00 00            CALL        outp_ 
0113    BA 10 00                  MOV         DX,0x0010 
0116    B8 C8 03                  MOV         AX,0x03c8 
0119    9A 00 00 00 00            CALL        outp_ 
011E    31 F6                     XOR         SI,SI 
0120    BB 05 00                  MOV         BX,0x0005 
0123    EB 06                     JMP         L$5 
0125                          L$4:
0125    46                        INC         SI 
0126    83 FE 06                  CMP         SI,0x0006 
0129    7D 50                     JGE         L$9 
012B                          L$5:
012B    31 FF                     XOR         DI,DI 
012D    EB 06                     JMP         L$7 
012F                          L$6:
012F    47                        INC         DI 
0130    83 FF 06                  CMP         DI,0x0006 
0133    7D F0                     JGE         L$4 
0135                          L$7:
0135    31 C9                     XOR         CX,CX 
0137                          L$8:
0137    89 F0                     MOV         AX,SI 
0139    BA 3F 00                  MOV         DX,0x003f 
013C    F7 EA                     IMUL        DX 
013E    99                        CWD         
013F    F7 FB                     IDIV        BX 
0141    89 C2                     MOV         DX,AX 
0143    B8 C9 03                  MOV         AX,0x03c9 
0146    9A 00 00 00 00            CALL        outp_ 
014B    89 F8                     MOV         AX,DI 
014D    BA 3F 00                  MOV         DX,0x003f 
0150    F7 EA                     IMUL        DX 
0152    99                        CWD         
0153    F7 FB                     IDIV        BX 
0155    89 C2                     MOV         DX,AX 
0157    B8 C9 03                  MOV         AX,0x03c9 
015A    9A 00 00 00 00            CALL        outp_ 
015F    89 C8                     MOV         AX,CX 
0161    BA 3F 00                  MOV         DX,0x003f 
0164    F7 EA                     IMUL        DX 
0166    99                        CWD         
0167    F7 FB                     IDIV        BX 
0169    89 C2                     MOV         DX,AX 
016B    B8 C9 03                  MOV         AX,0x03c9 
016E    9A 00 00 00 00            CALL        outp_ 
0173    41                        INC         CX 
0174    83 F9 06                  CMP         CX,0x0006 
0177    7C BE                     JL          L$8 
0179    EB B4                     JMP         L$6 
017B                          L$9:
017B    89 EC                     MOV         SP,BP 
017D    5D                        POP         BP 
017E    5F                        POP         DI 
017F    5E                        POP         SI 
0180    59                        POP         CX 
0181    5B                        POP         BX 
0182    CB                        RETF        

Routine Size: 365 bytes,    Routine Base: BIOSVid_TEXT + 0016

0183                          void far BIOSVideoDriver::Init( VideoModeInfo far * ):
0183    56                        PUSH        SI 
0184    57                        PUSH        DI 
0185    55                        PUSH        BP 
0186    89 E5                     MOV         BP,SP 
0188    83 EC 08                  SUB         SP,0x0008 
018B    89 C6                     MOV         SI,AX 
018D    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0190    8E DA                     MOV         DS,DX 
0192    89 5C 10                  MOV         word ptr 0x10[SI],BX 
0195    89 4C 12                  MOV         word ptr 0x12[SI],CX 
0198    0E                        PUSH        CS 
0199    E8 00 00                  CALL        int far BIOSVideoDriver::GetScreenMode() 
019C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
019F    89 44 18                  MOV         word ptr 0x18[SI],AX 
01A2    C5 5C 10                  LDS         BX,dword ptr 0x10[SI] 
01A5    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
01A8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01AB    89 04                     MOV         word ptr [SI],AX 
01AD    C5 5C 10                  LDS         BX,dword ptr 0x10[SI] 
01B0    8B 47 08                  MOV         AX,word ptr 0x8[BX] 
01B3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01B6    89 44 02                  MOV         word ptr 0x2[SI],AX 
01B9    C5 5C 10                  LDS         BX,dword ptr 0x10[SI] 
01BC    8B 5F 04                  MOV         BX,word ptr 0x4[BX] 
01BF    89 F0                     MOV         AX,SI 
01C1    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
01C4    0E                        PUSH        CS 
01C5    E8 00 00                  CALL        bool far BIOSVideoDriver::SetScreenMode( int ) 
01C8    84 C0                     TEST        AL,AL 
01CA    75 1C                     JNE         L$10 
01CC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01CF    C5 5C 10                  LDS         BX,dword ptr 0x10[SI] 
01D2    FF 77 04                  PUSH        word ptr 0x4[BX] 
01D5    B8 00 00                  MOV         AX,BIOSVid_DATA2 
01D8    50                        PUSH        AX 
01D9    B8 29 00                  MOV         AX,offset L$62 
01DC    50                        PUSH        AX 
01DD    9A 00 00 00 00            CALL        void far Platform::FatalError( char const far *, ... ) 
01E2    83 C4 06                  ADD         SP,0x0006 
01E5    E9 E5 03                  JMP         L$55 
01E8                          L$10:
01E8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01EB    C5 5C 10                  LDS         BX,dword ptr 0x10[SI] 
01EE    83 7F 04 04               CMP         word ptr 0x4[BX],0x0004 
01F2    75 17                     JNE         L$11 
01F4    BB 06 00                  MOV         BX,0x0006 
01F7    89 F0                     MOV         AX,SI 
01F9    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
01FC    0E                        PUSH        CS 
01FD    E8 00 00                  CALL        bool far BIOSVideoDriver::SetScreenMode( int ) 
0200    BA 1A 00                  MOV         DX,0x001a 
0203    B8 D8 03                  MOV         AX,0x03d8 
0206    9A 00 00 00 00            CALL        outp_ 
020B                          L$11:
020B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
020E    C5 5C 10                  LDS         BX,dword ptr 0x10[SI] 
0211    8A 47 10                  MOV         AL,byte ptr 0x10[BX] 
0214    34 80                     XOR         AL,0x80 
0216    04 80                     ADD         AL,0x80 
0218    98                        CBW         
0219    89 C3                     MOV         BX,AX 
021B    B8 00 00                  MOV         AX,offset DataPack far Assets 
021E    8C D2                     MOV         DX,SS 
0220    9A 00 00 00 00            CALL        bool far DataPack::LoadPreset( DataPack::Preset ) 
0225    31 DB                     XOR         BX,BX 
0227    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
022A    C5 7C 10                  LDS         DI,dword ptr 0x10[SI] 
022D    8A 45 0A                  MOV         AL,byte ptr 0xa[DI] 
0230    3C 02                     CMP         AL,0x02 
0232    72 60                     JB          L$15 
0234    76 61                     JBE         L$16 
0236    3C 05                     CMP         AL,0x05 
0238    74 60                     JE          L$17 
023A    3C 04                     CMP         AL,0x04 
023C    74 5F                     JE          L$18 
023E    3C 03                     CMP         AL,0x03 
0240    74 5E                     JE          L$19 
0242    E9 32 02                  JMP         L$45 
0245                          L$12:
0245    B8 42 00                  MOV         AX,0x0042 
0248    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
024D    85 D2                     TEST        DX,DX 
024F    75 04                     JNE         L$13 
0251    85 C0                     TEST        AX,AX 
0253    74 0D                     JE          L$14 
0255                          L$13:
0255    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0258    8B 4C 02                  MOV         CX,word ptr 0x2[SI] 
025B    8B 1C                     MOV         BX,word ptr [SI] 
025D    9A 00 00 00 00            CALL        far DrawSurface_1BPP::DrawSurface_1BPP( int, int ) 
0262                          L$14:
0262    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0265    89 44 04                  MOV         word ptr 0x4[SI],AX 
0268    89 54 06                  MOV         word ptr 0x6[SI],DX 
026B    8B 04                     MOV         AX,word ptr [SI] 
026D    99                        CWD         
026E    B1 03                     MOV         CL,0x03 
0270    D3 E2                     SHL         DX,CL 
0272    1B C2                     SBB         AX,DX 
0274    D3 F8                     SAR         AX,CL 
0276    89 C3                     MOV         BX,AX 
0278    36 8B 16 00 00            MOV         DX,word ptr SS:ColourScheme far monochromeColourScheme 
027D    36 A1 02 00               MOV         AX,word ptr SS:ColourScheme far monochromeColourScheme+0x2 
0281    89 54 08                  MOV         word ptr 0x8[SI],DX 
0284    89 44 0A                  MOV         word ptr 0xa[SI],AX 
0287    C7 44 0C 00 00            MOV         word ptr 0xc[SI],0x0000 
028C    C7 44 0E 00 00            MOV         word ptr 0xe[SI],0x0000 
0291    E9 58 00                  JMP         L$23 
0294                          L$15:
0294    E9 D2 01                  JMP         L$43 
0297                          L$16:
0297    E9 29 01                  JMP         L$35 
029A                          L$17:
029A    E9 68 01                  JMP         L$38 
029D                          L$18:
029D    E9 84 01                  JMP         L$40 
02A0                          L$19:
02A0    B8 0E 00                  MOV         AX,0x000e 
02A3    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
02A8    85 D2                     TEST        DX,DX 
02AA    75 04                     JNE         L$20 
02AC    85 C0                     TEST        AX,AX 
02AE    74 0D                     JE          L$21 
02B0                          L$20:
02B0    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
02B3    8B 4C 02                  MOV         CX,word ptr 0x2[SI] 
02B6    8B 1C                     MOV         BX,word ptr [SI] 
02B8    9A 00 00 00 00            CALL        far DrawSurface_4BPP::DrawSurface_4BPP( int, int ) 
02BD                          L$21:
02BD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
02C0    89 44 04                  MOV         word ptr 0x4[SI],AX 
02C3    89 54 06                  MOV         word ptr 0x6[SI],DX 
02C6    8B 04                     MOV         AX,word ptr [SI] 
02C8    99                        CWD         
02C9    B1 03                     MOV         CL,0x03 
02CB    D3 E2                     SHL         DX,CL 
02CD    1B C2                     SBB         AX,DX 
02CF    D3 F8                     SAR         AX,CL 
02D1    89 C3                     MOV         BX,AX 
02D3    36 8B 16 00 00            MOV         DX,word ptr SS:ColourScheme far egaColourScheme 
02D8    36 A1 02 00               MOV         AX,word ptr SS:ColourScheme far egaColourScheme+0x2 
02DC    89 54 08                  MOV         word ptr 0x8[SI],DX 
02DF    89 44 0A                  MOV         word ptr 0xa[SI],AX 
02E2                          L$22:
02E2    C7 44 0C 00 00            MOV         word ptr 0xc[SI],offset char unsigned far egaPaletteLUT[] 
02E7    C7 44 0E 00 00            MOV         word ptr 0xe[SI],seg char unsigned far egaPaletteLUT[] 
02EC                          L$23:
02EC    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
02EF    8B 54 04                  MOV         DX,word ptr 0x4[SI] 
02F2    8B 44 06                  MOV         AX,word ptr 0x6[SI] 
02F5    85 C0                     TEST        AX,AX 
02F7    75 04                     JNE         L$24 
02F9    85 D2                     TEST        DX,DX 
02FB    74 17                     JE          L$25 
02FD                          L$24:
02FD    89 D7                     MOV         DI,DX 
02FF    8E D8                     MOV         DS,AX 
0301    8B 15                     MOV         DX,word ptr [DI] 
0303    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
0306    85 C0                     TEST        AX,AX 
0308    75 1A                     JNE         L$26 
030A    85 D2                     TEST        DX,DX 
030C    75 16                     JNE         L$26 
030E    80 7D 08 05               CMP         byte ptr 0x8[DI],0x05 
0312    74 10                     JE          L$26 
0314                          L$25:
0314    B8 00 00                  MOV         AX,BIOSVid_DATA2 
0317    50                        PUSH        AX 
0318    B8 5F 00                  MOV         AX,offset L$64 
031B    50                        PUSH        AX 
031C    9A 00 00 00 00            CALL        void far Platform::FatalError( char const far *, ... ) 
0321    83 C4 04                  ADD         SP,0x0004 
0324                          L$26:
0324    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0327    C5 7C 04                  LDS         DI,dword ptr 0x4[SI] 
032A    8B 05                     MOV         AX,word ptr [DI] 
032C    8B 55 02                  MOV         DX,word ptr 0x2[DI] 
032F    85 D2                     TEST        DX,DX 
0331    75 04                     JNE         L$27 
0333    85 C0                     TEST        AX,AX 
0335    74 6E                     JE          L$32 
0337                          L$27:
0337    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
033A    C5 7C 10                  LDS         DI,dword ptr 0x10[SI] 
033D    83 7D 16 00               CMP         word ptr 0x16[DI],0x0000 
0341    74 65                     JE          L$33 
0343    31 C0                     XOR         AX,AX 
0345    31 D2                     XOR         DX,DX 
0347    E9 D8 01                  JMP         L$47 
034A                          L$28:
034A    B8 62 00                  MOV         AX,0x0062 
034D    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
0352    85 D2                     TEST        DX,DX 
0354    75 04                     JNE         L$29 
0356    85 C0                     TEST        AX,AX 
0358    74 0D                     JE          L$30 
035A                          L$29:
035A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
035D    8B 4C 02                  MOV         CX,word ptr 0x2[SI] 
0360    8B 1C                     MOV         BX,word ptr [SI] 
0362    9A 00 00 00 00            CALL        far DrawSurface_2BPP::DrawSurface_2BPP( int, int ) 
0367                          L$30:
0367    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
036A    89 44 04                  MOV         word ptr 0x4[SI],AX 
036D    89 54 06                  MOV         word ptr 0x6[SI],DX 
0370    8B 04                     MOV         AX,word ptr [SI] 
0372    99                        CWD         
0373    B1 02                     MOV         CL,0x02 
0375    D3 E2                     SHL         DX,CL 
0377    1B C2                     SBB         AX,DX 
0379    D3 F8                     SAR         AX,CL 
037B    89 C3                     MOV         BX,AX 
037D    C5 7C 10                  LDS         DI,dword ptr 0x10[SI] 
0380    83 7D 04 04               CMP         word ptr 0x4[DI],0x0004 
0384    75 25                     JNE         L$34 
0386    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0389    C7 44 0C 00 00            MOV         word ptr 0xc[SI],offset char unsigned far compositeCgaPaletteLUT[] 
038E    C7 44 0E 00 00            MOV         word ptr 0xe[SI],seg char unsigned far compositeCgaPaletteLUT[] 
0393    36 A1 00 00               MOV         AX,word ptr SS:ColourScheme far compositeCgaColourScheme 
0397    36 8B 16 02 00            MOV         DX,word ptr SS:ColourScheme far compositeCgaColourScheme+0x2 
039C                          L$31:
039C    89 44 08                  MOV         word ptr 0x8[SI],AX 
039F    89 54 0A                  MOV         word ptr 0xa[SI],DX 
03A2    E9 47 FF                  JMP         L$23 
03A5                          L$32:
03A5    E9 25 02                  JMP         L$55 
03A8                          L$33:
03A8    E9 85 01                  JMP         L$49 
03AB                          L$34:
03AB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
03AE    C7 44 0C 00 00            MOV         word ptr 0xc[SI],offset char unsigned far cgaPaletteLUT[] 
03B3    C7 44 0E 00 00            MOV         word ptr 0xe[SI],seg char unsigned far cgaPaletteLUT[] 
03B8    36 A1 00 00               MOV         AX,word ptr SS:ColourScheme far cgaColourScheme 
03BC    36 8B 16 02 00            MOV         DX,word ptr SS:ColourScheme far cgaColourScheme+0x2 
03C1    EB D9                     JMP         L$31 
03C3                          L$35:
03C3    B8 0E 00                  MOV         AX,0x000e 
03C6    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
03CB    85 D2                     TEST        DX,DX 
03CD    75 04                     JNE         L$36 
03CF    85 C0                     TEST        AX,AX 
03D1    74 0D                     JE          L$37 
03D3                          L$36:
03D3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
03D6    8B 4C 02                  MOV         CX,word ptr 0x2[SI] 
03D9    8B 1C                     MOV         BX,word ptr [SI] 
03DB    9A 00 00 00 00            CALL        far DrawSurface_8BPP::DrawSurface_8BPP( int, int ) 
03E0                          L$37:
03E0    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
03E3    89 44 04                  MOV         word ptr 0x4[SI],AX 
03E6    89 54 06                  MOV         word ptr 0x6[SI],DX 
03E9    8B 1C                     MOV         BX,word ptr [SI] 
03EB    36 8B 16 00 00            MOV         DX,word ptr SS:ColourScheme far colourScheme666 
03F0    36 A1 02 00               MOV         AX,word ptr SS:ColourScheme far colourScheme666+0x2 
03F4    89 54 08                  MOV         word ptr 0x8[SI],DX 
03F7    89 44 0A                  MOV         word ptr 0xa[SI],AX 
03FA    89 F0                     MOV         AX,SI 
03FC    8C DA                     MOV         DX,DS 
03FE    0E                        PUSH        CS 
03FF    E8 00 00                  CALL        void far BIOSVideoDriver::GeneratePalette() 
0402    E9 E7 FE                  JMP         L$23 
0405                          L$38:
0405    B8 1A 01                  MOV         AX,0x011a 
0408    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
040D    85 D2                     TEST        DX,DX 
040F    75 04                     JNE         L$39 
0411    85 C0                     TEST        AX,AX 
0413    74 CB                     JE          L$37 
0415                          L$39:
0415    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0418    8B 4C 02                  MOV         CX,word ptr 0x2[SI] 
041B    8B 1C                     MOV         BX,word ptr [SI] 
041D    9A 00 00 00 00            CALL        far DrawSurface_8BPP_VESA::DrawSurface_8BPP_VESA( int, int ) 
0422    EB BC                     JMP         L$37 
0424                          L$40:
0424    B8 D2 00                  MOV         AX,0x00d2 
0427    9A 00 00 00 00            CALL        void far * far operator new( int unsigned ) 
042C    85 D2                     TEST        DX,DX 
042E    75 04                     JNE         L$41 
0430    85 C0                     TEST        AX,AX 
0432    74 0D                     JE          L$42 
0434                          L$41:
0434    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0437    8B 4C 02                  MOV         CX,word ptr 0x2[SI] 
043A    8B 1C                     MOV         BX,word ptr [SI] 
043C    9A 00 00 00 00            CALL        far DrawSurface_4BPP_PC1512::DrawSurface_4BPP_PC1512( int, int ) 
0441                          L$42:
0441    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0444    89 44 04                  MOV         word ptr 0x4[SI],AX 
0447    89 54 06                  MOV         word ptr 0x6[SI],DX 
044A    8B 04                     MOV         AX,word ptr [SI] 
044C    99                        CWD         
044D    B1 03                     MOV         CL,0x03 
044F    D3 E2                     SHL         DX,CL 
0451    1B C2                     SBB         AX,DX 
0453    D3 F8                     SAR         AX,CL 
0455    89 C3                     MOV         BX,AX 
0457    36 A1 00 00               MOV         AX,word ptr SS:ColourScheme far egaColourScheme 
045B    36 8B 16 02 00            MOV         DX,word ptr SS:ColourScheme far egaColourScheme+0x2 
0460    89 44 08                  MOV         word ptr 0x8[SI],AX 
0463    89 54 0A                  MOV         word ptr 0xa[SI],DX 
0466    E9 79 FE                  JMP         L$22 
0469                          L$43:
0469    3C 01                     CMP         AL,0x01 
046B    75 03                     JNE         L$44 
046D    E9 DA FE                  JMP         L$28 
0470                          L$44:
0470    84 C0                     TEST        AL,AL 
0472    75 03                     JNE         L$45 
0474    E9 CE FD                  JMP         L$12 
0477                          L$45:
0477    B8 00 00                  MOV         AX,BIOSVid_DATA2 
047A    50                        PUSH        AX 
047B    B8 46 00                  MOV         AX,offset L$63 
047E    50                        PUSH        AX 
047F    9A 00 00 00 00            CALL        void far Platform::FatalError( char const far *, ... ) 
0484    83 C4 04                  ADD         SP,0x0004 
0487    E9 62 FE                  JMP         L$23 
048A                          L$46:
048A    C5 7C 10                  LDS         DI,dword ptr 0x10[SI] 
048D    8B 4D 12                  MOV         CX,word ptr 0x12[DI] 
0490    89 4E FA                  MOV         word ptr -0x6[BP],CX 
0493    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0496    C5 7C 04                  LDS         DI,dword ptr 0x4[SI] 
0499    89 D1                     MOV         CX,DX 
049B    D1 E1                     SHL         CX,0x01 
049D    D1 E1                     SHL         CX,0x01 
049F    89 4E F8                  MOV         word ptr -0x8[BP],CX 
04A2    8B 0D                     MOV         CX,word ptr [DI] 
04A4    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
04A7    89 CF                     MOV         DI,CX 
04A9    03 7E F8                  ADD         DI,word ptr -0x8[BP] 
04AC    89 05                     MOV         word ptr [DI],AX 
04AE    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
04B1    89 4D 02                  MOV         word ptr 0x2[DI],CX 
04B4    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04B7    C5 7C 10                  LDS         DI,dword ptr 0x10[SI] 
04BA    8B 4D 14                  MOV         CX,word ptr 0x14[DI] 
04BD    89 4E FC                  MOV         word ptr -0x4[BP],CX 
04C0    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04C3    C5 7C 04                  LDS         DI,dword ptr 0x4[SI] 
04C6    8B 0D                     MOV         CX,word ptr [DI] 
04C8    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
04CB    89 CF                     MOV         DI,CX 
04CD    03 7E F8                  ADD         DI,word ptr -0x8[BP] 
04D0    89 45 04                  MOV         word ptr 0x4[DI],AX 
04D3    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
04D6    89 4D 06                  MOV         word ptr 0x6[DI],CX 
04D9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04DC    C5 7C 10                  LDS         DI,dword ptr 0x10[SI] 
04DF    8B 4D 16                  MOV         CX,word ptr 0x16[DI] 
04E2    89 4E FC                  MOV         word ptr -0x4[BP],CX 
04E5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04E8    C5 7C 04                  LDS         DI,dword ptr 0x4[SI] 
04EB    C5 0D                     LDS         CX,dword ptr [DI] 
04ED    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
04F0    01 CF                     ADD         DI,CX 
04F2    89 45 08                  MOV         word ptr 0x8[DI],AX 
04F5    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
04F8    89 4D 0A                  MOV         word ptr 0xa[DI],CX 
04FB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
04FE    C5 7C 10                  LDS         DI,dword ptr 0x10[SI] 
0501    8B 4D 18                  MOV         CX,word ptr 0x18[DI] 
0504    89 4E FA                  MOV         word ptr -0x6[BP],CX 
0507    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
050A    C5 7C 04                  LDS         DI,dword ptr 0x4[SI] 
050D    C5 0D                     LDS         CX,dword ptr [DI] 
050F    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
0512    01 CF                     ADD         DI,CX 
0514    89 45 0C                  MOV         word ptr 0xc[DI],AX 
0517    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
051A    89 4D 0E                  MOV         word ptr 0xe[DI],CX 
051D    01 D8                     ADD         AX,BX 
051F    83 C2 04                  ADD         DX,0x0004 
0522                          L$47:
0522    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0525    3B 54 02                  CMP         DX,word ptr 0x2[SI] 
0528    7D 03                     JGE         L$48 
052A    E9 5D FF                  JMP         L$46 
052D                          L$48:
052D    E9 9D 00                  JMP         L$55 
0530                          L$49:
0530    8B 45 14                  MOV         AX,word ptr 0x14[DI] 
0533    85 C0                     TEST        AX,AX 
0535    74 5D                     JE          L$52 
0537    31 D2                     XOR         DX,DX 
0539    31 C0                     XOR         AX,AX 
053B    EB 4D                     JMP         L$51 
053D                          L$50:
053D    C5 7C 10                  LDS         DI,dword ptr 0x10[SI] 
0540    8B 4D 12                  MOV         CX,word ptr 0x12[DI] 
0543    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0546    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0549    C5 7C 04                  LDS         DI,dword ptr 0x4[SI] 
054C    89 C1                     MOV         CX,AX 
054E    D1 E1                     SHL         CX,0x01 
0550    D1 E1                     SHL         CX,0x01 
0552    89 4E FA                  MOV         word ptr -0x6[BP],CX 
0555    C5 0D                     LDS         CX,dword ptr [DI] 
0557    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
055A    01 CF                     ADD         DI,CX 
055C    89 15                     MOV         word ptr [DI],DX 
055E    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0561    89 4D 02                  MOV         word ptr 0x2[DI],CX 
0564    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0567    C5 7C 10                  LDS         DI,dword ptr 0x10[SI] 
056A    8B 4D 14                  MOV         CX,word ptr 0x14[DI] 
056D    89 4E FC                  MOV         word ptr -0x4[BP],CX 
0570    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0573    C5 7C 04                  LDS         DI,dword ptr 0x4[SI] 
0576    C5 0D                     LDS         CX,dword ptr [DI] 
0578    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
057B    01 CF                     ADD         DI,CX 
057D    89 55 04                  MOV         word ptr 0x4[DI],DX 
0580    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
0583    89 4D 06                  MOV         word ptr 0x6[DI],CX 
0586    01 DA                     ADD         DX,BX 
0588    40                        INC         AX 
0589    40                        INC         AX 
058A                          L$51:
058A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
058D    3B 44 02                  CMP         AX,word ptr 0x2[SI] 
0590    7C AB                     JL          L$50 
0592    EB 39                     JMP         L$55 
0594                          L$52:
0594    31 D2                     XOR         DX,DX 
0596    EB 2D                     JMP         L$54 
0598                          L$53:
0598    C5 7C 10                  LDS         DI,dword ptr 0x10[SI] 
059B    8B 4D 12                  MOV         CX,word ptr 0x12[DI] 
059E    89 4E FC                  MOV         word ptr -0x4[BP],CX 
05A1    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
05A4    C5 7C 04                  LDS         DI,dword ptr 0x4[SI] 
05A7    89 C1                     MOV         CX,AX 
05A9    D1 E1                     SHL         CX,0x01 
05AB    D1 E1                     SHL         CX,0x01 
05AD    89 4E FA                  MOV         word ptr -0x6[BP],CX 
05B0    8B 0D                     MOV         CX,word ptr [DI] 
05B2    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
05B5    89 CF                     MOV         DI,CX 
05B7    03 7E FA                  ADD         DI,word ptr -0x6[BP] 
05BA    89 15                     MOV         word ptr [DI],DX 
05BC    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
05BF    89 4D 02                  MOV         word ptr 0x2[DI],CX 
05C2    01 DA                     ADD         DX,BX 
05C4    40                        INC         AX 
05C5                          L$54:
05C5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
05C8    3B 44 02                  CMP         AX,word ptr 0x2[SI] 
05CB    7C CB                     JL          L$53 
05CD                          L$55:
05CD    89 EC                     MOV         SP,BP 
05CF    5D                        POP         BP 
05D0    5F                        POP         DI 
05D1    5E                        POP         SI 
05D2    CB                        RETF        

Routine Size: 1104 bytes,    Routine Base: BIOSVid_TEXT + 0183

05D3                          void far BIOSVideoDriver::Shutdown():
05D3    53                        PUSH        BX 
05D4    56                        PUSH        SI 
05D5    89 C6                     MOV         SI,AX 
05D7    8E DA                     MOV         DS,DX 
05D9    8B 44 18                  MOV         AX,word ptr 0x18[SI] 
05DC    3D FF FF                  CMP         AX,0xffff 
05DF    74 08                     JE          L$56 
05E1    89 C3                     MOV         BX,AX 
05E3    89 F0                     MOV         AX,SI 
05E5    0E                        PUSH        CS 
05E6    E8 00 00                  CALL        bool far BIOSVideoDriver::SetScreenMode( int ) 
05E9                          L$56:
05E9    5E                        POP         SI 
05EA    5B                        POP         BX 
05EB    CB                        RETF        

Routine Size: 25 bytes,    Routine Base: BIOSVid_TEXT + 05D3

05EC                          int far BIOSVideoDriver::GetScreenMode():
05EC    53                        PUSH        BX 
05ED    51                        PUSH        CX 
05EE    55                        PUSH        BP 
05EF    89 E5                     MOV         BP,SP 
05F1    83 EC 1C                  SUB         SP,0x001c 
05F4    C6 46 E5 0F               MOV         byte ptr -0x1b[BP],0x0f 
05F8    8D 56 F2                  LEA         DX,-0xe[BP] 
05FB    16                        PUSH        SS 
05FC    52                        PUSH        DX 
05FD    8C D1                     MOV         CX,SS 
05FF    8D 5E E4                  LEA         BX,-0x1c[BP] 
0602    B8 10 00                  MOV         AX,0x0010 
0605    9A 00 00 00 00            CALL        int86_ 
060A    8A 46 F2                  MOV         AL,byte ptr -0xe[BP] 
060D    30 E4                     XOR         AH,AH 
060F    89 EC                     MOV         SP,BP 
0611    5D                        POP         BP 
0612    59                        POP         CX 
0613    5B                        POP         BX 
0614    CB                        RETF        

Routine Size: 41 bytes,    Routine Base: BIOSVid_TEXT + 05EC

0615                          bool far BIOSVideoDriver::SetScreenMode( int ):
0615    51                        PUSH        CX 
0616    56                        PUSH        SI 
0617    55                        PUSH        BP 
0618    89 E5                     MOV         BP,SP 
061A    83 EC 1E                  SUB         SP,0x001e 
061D    89 C6                     MOV         SI,AX 
061F    89 5E FE                  MOV         word ptr -0x2[BP],BX 
0622    81 FB 00 01               CMP         BX,0x0100 
0626    7C 28                     JL          L$59 
0628    C7 46 E2 02 4F            MOV         word ptr -0x1e[BP],0x4f02 
062D    89 5E E4                  MOV         word ptr -0x1c[BP],BX 
0630    8D 56 F0                  LEA         DX,-0x10[BP] 
0633    16                        PUSH        SS 
0634    52                        PUSH        DX 
0635    8C D1                     MOV         CX,SS 
0637    8D 5E E2                  LEA         BX,-0x1e[BP] 
063A    B8 10 00                  MOV         AX,0x0010 
063D    9A 00 00 00 00            CALL        int86_ 
0642    83 7E F0 4F               CMP         word ptr -0x10[BP],0x004f 
0646    75 04                     JNE         L$58 
0648                          L$57:
0648    B0 01                     MOV         AL,0x01 
064A    EB 2A                     JMP         L$60 
064C                          L$58:
064C    30 C0                     XOR         AL,AL 
064E    EB 26                     JMP         L$60 
0650                          L$59:
0650    C6 46 E3 00               MOV         byte ptr -0x1d[BP],0x00 
0654    88 5E E2                  MOV         byte ptr -0x1e[BP],BL 
0657    8D 5E F0                  LEA         BX,-0x10[BP] 
065A    16                        PUSH        SS 
065B    53                        PUSH        BX 
065C    8C D1                     MOV         CX,SS 
065E    8D 5E E2                  LEA         BX,-0x1e[BP] 
0661    B8 10 00                  MOV         AX,0x0010 
0664    9A 00 00 00 00            CALL        int86_ 
0669    89 F0                     MOV         AX,SI 
066B    0E                        PUSH        CS 
066C    E8 00 00                  CALL        int far BIOSVideoDriver::GetScreenMode() 
066F    3B 46 FE                  CMP         AX,word ptr -0x2[BP] 
0672    74 D4                     JE          L$57 
0674    30 C0                     XOR         AL,AL 
0676                          L$60:
0676    89 EC                     MOV         SP,BP 
0678    5D                        POP         BP 
0679    5E                        POP         SI 
067A    59                        POP         CX 
067B    CB                        RETF        

Routine Size: 103 bytes,    Routine Base: BIOSVid_TEXT + 0615

No disassembly errors

List of external references

SYMBOL
-------
__I4D			0086 00A1 00BC 
__I4M			007C 0097 00B2 
bool far BIOSVideoDriver::SetScreenMode( int )
			01C6 01FE 05E7 
bool far DataPack::LoadPreset( DataPack::Preset )
			0221 
char unsigned far cgaPaletteLUT[]
			03B1 03B6 
char unsigned far compositeCgaPaletteLUT[]
			038C 0391 
char unsigned far egaPaletteLUT[]
			02E5 02EA 
ColourScheme far cgaColourScheme
			03BA 03BF 
ColourScheme far colourScheme666
			03EE 03F2 
ColourScheme far compositeCgaColourScheme
			0395 039A 
ColourScheme far egaColourScheme
			02D6 02DA 0459 045E 
ColourScheme far monochromeColourScheme
			027B 027F 
DataPack far Assets	021C 
far DrawSurface_1BPP::DrawSurface_1BPP( int, int )
			025E 
far DrawSurface_2BPP::DrawSurface_2BPP( int, int )
			0363 
far DrawSurface_4BPP::DrawSurface_4BPP( int, int )
			02B9 
far DrawSurface_4BPP_PC1512::DrawSurface_4BPP_PC1512( int, int )
			043D 
far DrawSurface_8BPP::DrawSurface_8BPP( int, int )
			03DC 
far DrawSurface_8BPP_VESA::DrawSurface_8BPP_VESA( int, int )
			041E 
int far BIOSVideoDriver::GetScreenMode()
			019A 066D 
int86_			0606 063E 0665 
outp_			010F 011A 0147 015B 016F 0207 
void (far * const far __vftbl[])()
			0008 000D 
void far * far operator new []( int unsigned )
			0029 
void far * far operator new( int unsigned )
			0249 02A4 034E 03C7 0409 0428 
void far BIOSVideoDriver::GeneratePalette()
			0400 
void far Platform::FatalError( char const far *, ... )
			004D 01DE 031D 0480 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000000 bytes

BSS Size: 0 bytes

Segment: BIOSVid_DATA1 PARA USE16 00000000 bytes

Segment: BIOSVid_DATA2 BYTE USE16 0000008A bytes
0000                          L$61:
0000    43 6F 75 6C 64 20 6E 6F 74 20 61 6C 6C 6F 63 61 Could not alloca
0010    74 65 20 6D 65 6D 6F 72 79 20 66 6F 72 20 70 61 te memory for pa
0020    6C 65 74 74 65 4C 55 54 00                      letteLUT.
0029                          L$62:
0029    43 6F 75 6C 64 20 6E 6F 74 20 73 65 74 20 76 69 Could not set vi
0039    64 65 6F 20 6D 6F 64 65 3A 20 25 64 00          deo mode: %d.
0046                          L$63:
0046    55 6E 73 75 70 70 6F 72 74 65 64 20 76 69 64 65 Unsupported vide
0056    6F 20 66 6F 72 6D 61 74 00                      o format.
005F                          L$64:
005F    43 6F 75 6C 64 20 6E 6F 74 20 61 6C 6C 6F 63 61 Could not alloca
006F    74 65 20 6D 65 6D 6F 72 79 20 66 6F 72 20 64 72 te memory for dr
007F    61 77 20 73 75 72 66 61 63 65 00                aw surface.

Comdat: char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] SEGMENT ANY 'DGROUP:_DATA' 00000005 bytes
0000                          char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]:
0000    61 6D 70 3B 00                                  amp;.

Comdat: void (far * const far __vftbl[])() SEGMENT ANY 'BIOSVid_DATA1' 0000000C bytes
0000                          void (far * const far __vftbl[])():
0000    00 00 00 00                                     ....
0004    00 00 00 00                                     DD	void far BIOSVideoDriver::Init( VideoModeInfo far * )
0008    00 00 00 00                                     DD	void far BIOSVideoDriver::Shutdown()

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
bool far BIOSVideoDriver::SetScreenMode( int )
			BIOSVid_TEXT		00000615
far BIOSVideoDriver::BIOSVideoDriver()
			BIOSVid_TEXT		00000000
int far BIOSVideoDriver::GetScreenMode()
			BIOSVid_TEXT		000005EC
void far BIOSVideoDriver::GeneratePalette()
			BIOSVid_TEXT		00000016
void far BIOSVideoDriver::Init( VideoModeInfo far * )
			BIOSVid_TEXT		00000183
void far BIOSVideoDriver::Shutdown()
			BIOSVid_TEXT		000005D3
