Module: F:\DOS\MICROWEB\dev\src\Interface.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Interface_TEXT BYTE USE16 00003C0F bytes
0000                          far AppInterface::AppInterface( App far & ):
0000    56                        PUSH        SI 
0001    89 C6                     MOV         SI,AX 
0003    8E DA                     MOV         DS,DX 
0005    89 D8                     MOV         AX,BX 
0007    8D 5C 04                  LEA         BX,0x4[SI] 
000A    C6 07 00                  MOV         byte ptr [BX],0x00 
000D    8D 77 FC                  LEA         SI,-0x4[BX] 
0010    89 84 14 02               MOV         word ptr 0x214[SI],AX 
0014    89 8C 16 02               MOV         word ptr 0x216[SI],CX 
0018    C7 84 22 02 FF FF         MOV         word ptr 0x222[SI],0xffff 
001E    C7 84 24 02 FF FF         MOV         word ptr 0x224[SI],0xffff 
0024    C7 84 20 02 00 00         MOV         word ptr 0x220[SI],0x0000 
002A    C7 84 26 02 00 00         MOV         word ptr 0x226[SI],0x0000 
0030    C7 84 28 02 00 00         MOV         word ptr 0x228[SI],0x0000 
0036    8D 9C 2A 02               LEA         BX,0x22a[SI] 
003A    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
003F    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0042    89 47 04                  MOV         word ptr 0x4[BX],AX 
0045    89 47 02                  MOV         word ptr 0x2[BX],AX 
0048    89 07                     MOV         word ptr [BX],AX 
004A    C7 84 32 02 00 00         MOV         word ptr 0x232[SI],0x0000 
0050    C7 84 34 02 00 00         MOV         word ptr 0x234[SI],0x0000 
0056    C7 84 36 02 00 00         MOV         word ptr 0x236[SI],0x0000 
005C    C6 84 38 02 00            MOV         byte ptr 0x238[SI],0x00 
0061    C7 84 1C 02 00 00         MOV         word ptr 0x21c[SI],0x0000 
0067    C7 84 1E 02 00 00         MOV         word ptr 0x21e[SI],0x0000 
006D    C7 84 18 02 00 00         MOV         word ptr 0x218[SI],0x0000 
0073    C7 84 1A 02 00 00         MOV         word ptr 0x21a[SI],0x0000 
0079    C7 84 0C 02 00 00         MOV         word ptr 0x20c[SI],0x0000 
007F    C7 84 0E 02 00 00         MOV         word ptr 0x20e[SI],0x0000 
0085    C7 84 10 02 00 00         MOV         word ptr 0x210[SI],0x0000 
008B    C7 84 12 02 00 00         MOV         word ptr 0x212[SI],0x0000 
0091    C7 84 50 02 00 00         MOV         word ptr 0x250[SI],0x0000 
0097    C7 84 52 02 00 00         MOV         word ptr 0x252[SI],0x0000 
009D    C7 84 54 02 00 00         MOV         word ptr 0x254[SI],0x0000 
00A3    C7 84 56 02 00 00         MOV         word ptr 0x256[SI],0x0000 
00A9    C7 84 58 02 00 00         MOV         word ptr 0x258[SI],0x0000 
00AF    C7 84 5A 02 00 00         MOV         word ptr 0x25a[SI],0x0000 
00B5    C7 84 5C 02 00 00         MOV         word ptr 0x25c[SI],0x0000 
00BB    C7 84 5E 02 00 00         MOV         word ptr 0x25e[SI],0x0000 
00C1    C7 04 00 00               MOV         word ptr [SI],0x0000 
00C5    C7 44 02 00 00            MOV         word ptr 0x2[SI],0x0000 
00CA    C7 84 60 02 00 00         MOV         word ptr 0x260[SI],0x0000 
00D0    C7 84 62 02 00 00         MOV         word ptr 0x262[SI],0x0000 
00D6    C7 84 64 02 00 00         MOV         word ptr 0x264[SI],0x0000 
00DC    C7 84 66 02 00 00         MOV         word ptr 0x266[SI],0x0000 
00E2    C7 84 68 02 00 00         MOV         word ptr 0x268[SI],0x0000 
00E8    C7 84 6A 02 00 00         MOV         word ptr 0x26a[SI],0x0000 
00EE    C7 84 6C 02 00 00         MOV         word ptr 0x26c[SI],0x0000 
00F4    8D 9C 04 02               LEA         BX,0x204[SI] 
00F8    C7 47 06 00 00            MOV         word ptr 0x6[BX],0x0000 
00FD    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
0100    89 47 04                  MOV         word ptr 0x4[BX],AX 
0103    89 47 02                  MOV         word ptr 0x2[BX],AX 
0106    89 07                     MOV         word ptr [BX],AX 
0108    C6 84 6E 02 00            MOV         byte ptr 0x26e[SI],0x00 
010D    89 F0                     MOV         AX,SI 
010F    5E                        POP         SI 
0110    CB                        RETF        

Routine Size: 273 bytes,    Routine Base: Interface_TEXT + 0000

0111                          void far AppInterface::Init():
0111    53                        PUSH        BX 
0112    51                        PUSH        CX 
0113    56                        PUSH        SI 
0114    57                        PUSH        DI 
0115    55                        PUSH        BP 
0116    89 E5                     MOV         BP,SP 
0118    83 EC 12                  SUB         SP,0x0012 
011B    89 C7                     MOV         DI,AX 
011D    89 D6                     MOV         SI,DX 
011F    0E                        PUSH        CS 
0120    E8 00 00                  CALL        void far AppInterface::GenerateInterfaceNodes() 
0123    BB 51 00                  MOV         BX,offset L$541 
0126    B9 00 00                  MOV         CX,Interface_DATA2 
0129    89 F8                     MOV         AX,DI 
012B    89 F2                     MOV         DX,SI 
012D    0E                        PUSH        CS 
012E    E8 00 00                  CALL        void far AppInterface::SetTitle( char const far * ) 
0131    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0136    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
0139    8B 4F 06                  MOV         CX,word ptr 0x6[BX] 
013C    8B 07                     MOV         AX,word ptr [BX] 
013E    89 46 FE                  MOV         word ptr -0x2[BP],AX 
0141    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
0144    89 56 EE                  MOV         word ptr -0x12[BP],DX 
0147    89 4E F0                  MOV         word ptr -0x10[BP],CX 
014A    C7 46 F2 00 00            MOV         word ptr -0xe[BP],0x0000 
014F    C7 46 F4 00 00            MOV         word ptr -0xc[BP],0x0000 
0154    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0157    89 56 F6                  MOV         word ptr -0xa[BP],DX 
015A    89 46 F8                  MOV         word ptr -0x8[BP],AX 
015D    31 C0                     XOR         AX,AX 
015F    89 46 FA                  MOV         word ptr -0x6[BP],AX 
0162    89 46 FC                  MOV         word ptr -0x4[BP],AX 
0165    B8 01 00                  MOV         AX,0x0001 
0168    50                        PUSH        AX 
0169    8C D1                     MOV         CX,SS 
016B    8D 5E EE                  LEA         BX,-0x12[BP] 
016E    89 F8                     MOV         AX,DI 
0170    89 F2                     MOV         DX,SI 
0172    0E                        PUSH        CS 
0173    E8 00 00                  CALL        void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool ) 
0176    E9 8E 3A                  JMP         L$538 

Routine Size: 104 bytes,    Routine Base: Interface_TEXT + 0111

0179                          void far AppInterface::Reset():
0179    53                        PUSH        BX 
017A    51                        PUSH        CX 
017B    56                        PUSH        SI 
017C    57                        PUSH        DI 
017D    55                        PUSH        BP 
017E    89 E5                     MOV         BP,SP 
0180    50                        PUSH        AX 
0181    89 C6                     MOV         SI,AX 
0183    89 56 FE                  MOV         word ptr -0x2[BP],DX 
0186    31 DB                     XOR         BX,BX 
0188    0E                        PUSH        CS 
0189    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
018C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
018F    C6 84 29 02 00            MOV         byte ptr 0x229[SI],0x00 
0194    C7 84 68 02 00 00         MOV         word ptr 0x268[SI],0x0000 
019A    C7 84 6A 02 00 00         MOV         word ptr 0x26a[SI],0x0000 
01A0    C7 84 26 02 00 00         MOV         word ptr 0x226[SI],0x0000 
01A6    8B 84 18 02               MOV         AX,word ptr 0x218[SI] 
01AA    8B 94 1A 02               MOV         DX,word ptr 0x21a[SI] 
01AE    85 D2                     TEST        DX,DX 
01B0    75 04                     JNE         L$1 
01B2    85 C0                     TEST        AX,AX 
01B4    74 1F                     JE          L$2 
01B6                          L$1:
01B6    89 C3                     MOV         BX,AX 
01B8    89 D1                     MOV         CX,DX 
01BA    89 F0                     MOV         AX,SI 
01BC    8C DA                     MOV         DX,DS 
01BE    0E                        PUSH        CS 
01BF    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
01C2    84 C0                     TEST        AL,AL 
01C4    75 0F                     JNE         L$2 
01C6    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01C9    C7 84 18 02 00 00         MOV         word ptr 0x218[SI],0x0000 
01CF    C7 84 1A 02 00 00         MOV         word ptr 0x21a[SI],0x0000 
01D5                          L$2:
01D5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01D8    C7 84 18 02 00 00         MOV         word ptr 0x218[SI],0x0000 
01DE    C7 84 1A 02 00 00         MOV         word ptr 0x21a[SI],0x0000 
01E4    8B 84 1C 02               MOV         AX,word ptr 0x21c[SI] 
01E8    8B 94 1E 02               MOV         DX,word ptr 0x21e[SI] 
01EC    85 D2                     TEST        DX,DX 
01EE    75 04                     JNE         L$3 
01F0    85 C0                     TEST        AX,AX 
01F2    74 32                     JE          L$4 
01F4                          L$3:
01F4    89 C3                     MOV         BX,AX 
01F6    89 D1                     MOV         CX,DX 
01F8    89 F0                     MOV         AX,SI 
01FA    8C DA                     MOV         DX,DS 
01FC    0E                        PUSH        CS 
01FD    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
0200    84 C0                     TEST        AL,AL 
0202    75 22                     JNE         L$4 
0204    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0207    C7 84 1C 02 00 00         MOV         word ptr 0x21c[SI],0x0000 
020D    C7 84 1E 02 00 00         MOV         word ptr 0x21e[SI],0x0000 
0213    36 C5 3E 00 00            LDS         DI,dword ptr SS:InputDriver far * far Platform::input 
0218    C4 0D                     LES         CX,dword ptr [DI] 
021A    31 DB                     XOR         BX,BX 
021C    89 F8                     MOV         AX,DI 
021E    8C DA                     MOV         DX,DS 
0220    89 CF                     MOV         DI,CX 
0222    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
0226                          L$4:
0226    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0229    C7 84 0C 02 00 00         MOV         word ptr 0x20c[SI],0x0000 
022F    C7 84 0E 02 00 00         MOV         word ptr 0x20e[SI],0x0000 
0235    C7 84 10 02 00 00         MOV         word ptr 0x210[SI],0x0000 
023B    C7 84 12 02 00 00         MOV         word ptr 0x212[SI],0x0000 
0241    BB 01 00                  MOV         BX,0x0001 
0244    89 F0                     MOV         AX,SI 
0246    8C DA                     MOV         DX,DS 
0248    0E                        PUSH        CS 
0249    E8 00 00                  CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
024C    31 DB                     XOR         BX,BX 
024E    89 F0                     MOV         AX,SI 
0250    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
0253    0E                        PUSH        CS 
0254    E8 00 00                  CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
0257    89 F0                     MOV         AX,SI 
0259    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
025C    0E                        PUSH        CS 
025D    E8 00 00                  CALL        void far AppInterface::UpdatePageScrollBar() 
0260    E9 A4 39                  JMP         L$538 
0263                          L$5:
0263    08 00 09 00 0C 00 1B 00 20 00 6D 00 00 0F 20 39 ........ .m... 9
0273    00 3C 00 3D 00 3F 00 40 00 41 00 47 00 48 00 49 .<.=.?.@.A.G.H.I
0283    00 4B 00 4D 00 4F 00 50 00 51                   .K.M.O.P.Q
028D    FB 10                                           DW	offset L$189
028F    6E 11                                           DW	offset L$195
0291    20 11                                           DW	offset L$191
0293    46 10                                           DW	offset L$175
0295    AC 10                                           DW	offset L$183
0297    83 11                                           DW	offset L$198
0299    7E 11                                           DW	offset L$197
029B    9B 10                                           DW	offset L$182
029D    10 11                                           DW	offset L$190
029F    4D 11                                           DW	offset L$193
02A1    38 11                                           DW	offset L$192
02A3    20 11                                           DW	offset L$191
02A5    59 11                                           DW	offset L$194
02A7    BE 10                                           DW	offset L$184
02A9    5A 10                                           DW	offset L$176
02AB    9B 10                                           DW	offset L$182
02AD    64 10                                           DW	offset L$178
02AF    8E 10                                           DW	offset L$181
02B1    CD 10                                           DW	offset L$186
02B3    5F 10                                           DW	offset L$177
02B5    AC 10                                           DW	offset L$183
02B7    24 0F                                           DW	offset L$164

Routine Size: 320 bytes,    Routine Base: Interface_TEXT + 0179

02B9                          void far AppInterface::Update():
02B9    53                        PUSH        BX 
02BA    51                        PUSH        CX 
02BB    56                        PUSH        SI 
02BC    57                        PUSH        DI 
02BD    55                        PUSH        BP 
02BE    89 E5                     MOV         BP,SP 
02C0    81 EC D2 00               SUB         SP,0x00d2 
02C4    50                        PUSH        AX 
02C5    52                        PUSH        DX 
02C6    81 ED 80 00               SUB         BP,0x0080 
02CA    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
02CF    C4 3C                     LES         DI,dword ptr [SI] 
02D1    8D 56 62                  LEA         DX,0x62[BP] 
02D4    16                        PUSH        SS 
02D5    52                        PUSH        DX 
02D6    8D 56 50                  LEA         DX,0x50[BP] 
02D9    16                        PUSH        SS 
02DA    52                        PUSH        DX 
02DB    8C D1                     MOV         CX,SS 
02DD    8D 5E 36                  LEA         BX,0x36[BP] 
02E0    89 F0                     MOV         AX,SI 
02E2    8C DA                     MOV         DX,DS 
02E4    26 FF 5D 18               CALL        dword ptr ES:0x18[DI] 
02E8    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
02EB    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
02EE    8B 9F 14 02               MOV         BX,word ptr 0x214[BX] 
02F2    8B 76 AC                  MOV         SI,word ptr -0x54[BP] 
02F5    8E 9C 16 02               MOV         DS,word ptr 0x216[SI] 
02F9    80 BF 12 24 00            CMP         byte ptr 0x2412[BX],0x00 
02FE    75 04                     JNE         L$6 
0300    B0 01                     MOV         AL,0x01 
0302    EB 02                     JMP         L$7 
0304                          L$6:
0304    30 C0                     XOR         AL,AL 
0306                          L$7:
0306    88 46 7C                  MOV         byte ptr 0x7c[BP],AL 
0309    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
030C    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
030F    80 BF 28 02 00            CMP         byte ptr 0x228[BX],0x00 
0314    74 30                     JE          L$9 
0316    FF 76 36                  PUSH        word ptr 0x36[BP] 
0319    8B 4E 62                  MOV         CX,word ptr 0x62[BP] 
031C    8B 5E 50                  MOV         BX,word ptr 0x50[BP] 
031F    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
0322    8C DA                     MOV         DX,DS 
0324    0E                        PUSH        CS 
0325    E8 00 00                  CALL        void far AppInterface::UpdateContextMenu( int, int, int ) 
0328                          L$8:
0328    8B 46 50                  MOV         AX,word ptr 0x50[BP] 
032B    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
032E    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
0331    89 87 22 02               MOV         word ptr 0x222[BX],AX 
0335    8B 46 62                  MOV         AX,word ptr 0x62[BP] 
0338    89 87 24 02               MOV         word ptr 0x224[BX],AX 
033C    8B 46 36                  MOV         AX,word ptr 0x36[BP] 
033F    89 87 20 02               MOV         word ptr 0x220[BX],AX 
0343    E9 0F 0F                  JMP         L$208 
0346                          L$9:
0346    8B 87 1C 02               MOV         AX,word ptr 0x21c[BX] 
034A    89 46 40                  MOV         word ptr 0x40[BP],AX 
034D    89 DF                     MOV         DI,BX 
034F    8B BD 1E 02               MOV         DI,word ptr 0x21e[DI] 
0353    85 FF                     TEST        DI,DI 
0355    75 04                     JNE         L$10 
0357    85 C0                     TEST        AX,AX 
0359    74 17                     JE          L$11 
035B                          L$10:
035B    FF 76 62                  PUSH        word ptr 0x62[BP] 
035E    FF 76 50                  PUSH        word ptr 0x50[BP] 
0361    89 C3                     MOV         BX,AX 
0363    89 F9                     MOV         CX,DI 
0365    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
0368    8C DA                     MOV         DX,DS 
036A    0E                        PUSH        CS 
036B    E8 00 00                  CALL        bool far AppInterface::IsOverNode( Node far *, int, int ) 
036E    84 C0                     TEST        AL,AL 
0370    74 28                     JE          L$12 
0372                          L$11:
0372    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
0375    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
0378    8B 97 1C 02               MOV         DX,word ptr 0x21c[BX] 
037C    8B 87 1E 02               MOV         AX,word ptr 0x21e[BX] 
0380    85 C0                     TEST        AX,AX 
0382    75 34                     JNE         L$13 
0384    85 D2                     TEST        DX,DX 
0386    75 30                     JNE         L$13 
0388    8B 46 50                  MOV         AX,word ptr 0x50[BP] 
038B    3B 87 22 02               CMP         AX,word ptr 0x222[BX] 
038F    75 09                     JNE         L$12 
0391    8B 46 62                  MOV         AX,word ptr 0x62[BP] 
0394    3B 87 24 02               CMP         AX,word ptr 0x224[BX] 
0398    74 1E                     JE          L$13 
039A                          L$12:
039A    8B 4E 62                  MOV         CX,word ptr 0x62[BP] 
039D    8B 5E 50                  MOV         BX,word ptr 0x50[BP] 
03A0    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
03A3    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
03A6    0E                        PUSH        CS 
03A7    E8 00 00                  CALL        Node far * far AppInterface::PickNode( int, int ) 
03AA    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
03AD    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
03B0    89 87 1C 02               MOV         word ptr 0x21c[BX],AX 
03B4    89 97 1E 02               MOV         word ptr 0x21e[BX],DX 
03B8                          L$13:
03B8    80 7E 7C 00               CMP         byte ptr 0x7c[BP],0x00 
03BC    74 60                     JE          L$14 
03BE    F6 46 36 02               TEST        byte ptr 0x36[BP],0x02 
03C2    74 5A                     JE          L$14 
03C4    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
03C7    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
03CA    F6 87 20 02 02            TEST        byte ptr 0x220[BX],0x02 
03CF    75 4D                     JNE         L$14 
03D1    8B 9F 54 02               MOV         BX,word ptr 0x254[BX] 
03D5    8B 76 AC                  MOV         SI,word ptr -0x54[BP] 
03D8    8E 9C 56 02               MOV         DS,word ptr 0x256[SI] 
03DC    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
03DF    03 47 09                  ADD         AX,word ptr 0x9[BX] 
03E2    3B 46 62                  CMP         AX,word ptr 0x62[BP] 
03E5    7F 37                     JG          L$14 
03E7    8B 46 50                  MOV         AX,word ptr 0x50[BP] 
03EA    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
03ED    89 F3                     MOV         BX,SI 
03EF    3B 87 04 02               CMP         AX,word ptr 0x204[BX] 
03F3    7C 2B                     JL          L$15 
03F5    8B 46 62                  MOV         AX,word ptr 0x62[BP] 
03F8    3B 87 06 02               CMP         AX,word ptr 0x206[BX] 
03FC    7C 22                     JL          L$15 
03FE    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
0402    03 87 08 02               ADD         AX,word ptr 0x208[BX] 
0406    3B 46 50                  CMP         AX,word ptr 0x50[BP] 
0409    7E 15                     JLE         L$15 
040B    8B 87 06 02               MOV         AX,word ptr 0x206[BX] 
040F    03 87 0A 02               ADD         AX,word ptr 0x20a[BX] 
0413    3B 46 62                  CMP         AX,word ptr 0x62[BP] 
0416    7E 08                     JLE         L$15 
0418    C6 46 7E 01               MOV         byte ptr 0x7e[BP],0x01 
041C    EB 06                     JMP         L$16 
041E                          L$14:
041E    EB 4E                     JMP         L$18 
0420                          L$15:
0420    C6 46 7E 00               MOV         byte ptr 0x7e[BP],0x00 
0424                          L$16:
0424    8B 4E 62                  MOV         CX,word ptr 0x62[BP] 
0427    8B 5E 50                  MOV         BX,word ptr 0x50[BP] 
042A    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
042D    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
0430    0E                        PUSH        CS 
0431    E8 00 00                  CALL        Node far * far AppInterface::PickNode( int, int ) 
0434    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
0437    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
043A    89 87 1C 02               MOV         word ptr 0x21c[BX],AX 
043E    89 97 1E 02               MOV         word ptr 0x21e[BX],DX 
0442    8A 46 7E                  MOV         AL,byte ptr 0x7e[BP] 
0445    84 C0                     TEST        AL,AL 
0447    74 02                     JE          L$17 
0449    B0 01                     MOV         AL,0x01 
044B                          L$17:
044B    30 E4                     XOR         AH,AH 
044D    50                        PUSH        AX 
044E    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
0451    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
0454    FF B7 1E 02               PUSH        word ptr 0x21e[BX] 
0458    FF B7 1C 02               PUSH        word ptr 0x21c[BX] 
045C    8B 4E 62                  MOV         CX,word ptr 0x62[BP] 
045F    8B 5E 50                  MOV         BX,word ptr 0x50[BP] 
0462    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
0465    8C DA                     MOV         DX,DS 
0467    0E                        PUSH        CS 
0468    E8 00 00                  CALL        void far AppInterface::OpenContextMenu( int, int, Node far *, bool ) 
046B    E9 BA FE                  JMP         L$8 
046E                          L$18:
046E    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
0473    8B 04                     MOV         AX,word ptr [SI] 
0475    89 46 60                  MOV         word ptr 0x60[BP],AX 
0478    8E 44 02                  MOV         ES,word ptr 0x2[SI] 
047B    8D 56 64                  LEA         DX,0x64[BP] 
047E    16                        PUSH        SS 
047F    52                        PUSH        DX 
0480    8C D1                     MOV         CX,SS 
0482    8D 5E 48                  LEA         BX,0x48[BP] 
0485    89 F0                     MOV         AX,SI 
0487    8C DA                     MOV         DX,DS 
0489    8B 76 60                  MOV         SI,word ptr 0x60[BP] 
048C    26 FF 5C 20               CALL        dword ptr ES:0x20[SI] 
0490    84 C0                     TEST        AL,AL 
0492    74 2D                     JE          L$19 
0494    8B 4E 64                  MOV         CX,word ptr 0x64[BP] 
0497    8B 5E 48                  MOV         BX,word ptr 0x48[BP] 
049A    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
049D    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
04A0    0E                        PUSH        CS 
04A1    E8 00 00                  CALL        Node far * far AppInterface::PickNode( int, int ) 
04A4    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
04A7    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
04AA    89 87 1C 02               MOV         word ptr 0x21c[BX],AX 
04AE    89 97 1E 02               MOV         word ptr 0x21e[BX],DX 
04B2    8B 4E 64                  MOV         CX,word ptr 0x64[BP] 
04B5    8B 5E 48                  MOV         BX,word ptr 0x48[BP] 
04B8    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
04BB    8C DA                     MOV         DX,DS 
04BD    0E                        PUSH        CS 
04BE    E8 00 00                  CALL        void far AppInterface::HandleClick( int, int ) 
04C1                          L$19:
04C1    F6 46 36 01               TEST        byte ptr 0x36[BP],0x01 
04C5    74 2F                     JE          L$21 
04C7    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
04CA    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
04CD    F6 87 20 02 01            TEST        byte ptr 0x220[BX],0x01 
04D2    74 22                     JE          L$21 
04D4    8B 46 50                  MOV         AX,word ptr 0x50[BP] 
04D7    3B 87 22 02               CMP         AX,word ptr 0x222[BX] 
04DB    75 09                     JNE         L$20 
04DD    8B 46 62                  MOV         AX,word ptr 0x62[BP] 
04E0    3B 87 24 02               CMP         AX,word ptr 0x224[BX] 
04E4    74 10                     JE          L$21 
04E6                          L$20:
04E6    8B 4E 62                  MOV         CX,word ptr 0x62[BP] 
04E9    8B 5E 50                  MOV         BX,word ptr 0x50[BP] 
04EC    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
04EF    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
04F2    0E                        PUSH        CS 
04F3    E8 00 00                  CALL        void far AppInterface::HandleDrag( int, int ) 
04F6                          L$21:
04F6    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
04FB    8B 04                     MOV         AX,word ptr [SI] 
04FD    89 46 60                  MOV         word ptr 0x60[BP],AX 
0500    8E 44 02                  MOV         ES,word ptr 0x2[SI] 
0503    8D 56 64                  LEA         DX,0x64[BP] 
0506    16                        PUSH        SS 
0507    52                        PUSH        DX 
0508    8C D1                     MOV         CX,SS 
050A    8D 5E 48                  LEA         BX,0x48[BP] 
050D    89 F0                     MOV         AX,SI 
050F    8C DA                     MOV         DX,DS 
0511    8B 76 60                  MOV         SI,word ptr 0x60[BP] 
0514    26 FF 5C 24               CALL        dword ptr ES:0x24[SI] 
0518    84 C0                     TEST        AL,AL 
051A    74 10                     JE          L$22 
051C    8B 4E 64                  MOV         CX,word ptr 0x64[BP] 
051F    8B 5E 48                  MOV         BX,word ptr 0x48[BP] 
0522    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
0525    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
0528    0E                        PUSH        CS 
0529    E8 00 00                  CALL        void far AppInterface::HandleRelease( int, int ) 
052C                          L$22:
052C    8B 46 50                  MOV         AX,word ptr 0x50[BP] 
052F    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
0532    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
0535    89 87 22 02               MOV         word ptr 0x222[BX],AX 
0539    8B 46 62                  MOV         AX,word ptr 0x62[BP] 
053C    89 87 24 02               MOV         word ptr 0x224[BX],AX 
0540    8B 46 36                  MOV         AX,word ptr 0x36[BP] 
0543    89 87 20 02               MOV         word ptr 0x220[BX],AX 
0547    8B 87 1C 02               MOV         AX,word ptr 0x21c[BX] 
054B    8B 97 1E 02               MOV         DX,word ptr 0x21e[BX] 
054F    39 FA                     CMP         DX,DI 
0551    75 05                     JNE         L$23 
0553    3B 46 40                  CMP         AX,word ptr 0x40[BP] 
0556    74 15                     JE          L$24 
0558                          L$23:
0558    C6 46 7A 00               MOV         byte ptr 0x7a[BP],0x00 
055C    89 C2                     MOV         DX,AX 
055E    8B 87 1E 02               MOV         AX,word ptr 0x21e[BX] 
0562    85 C0                     TEST        AX,AX 
0564    75 0A                     JNE         L$25 
0566    85 D2                     TEST        DX,DX 
0568    75 06                     JNE         L$25 
056A    E9 74 09                  JMP         L$158 
056D                          L$24:
056D    E9 95 09                  JMP         L$161 
0570                          L$25:
0570    89 D3                     MOV         BX,DX 
0572    8B 76 AC                  MOV         SI,word ptr -0x54[BP] 
0575    8E 9C 1E 02               MOV         DS,word ptr 0x21e[SI] 
0579    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
057C    24 7F                     AND         AL,0x7f 
057E    34 C0                     XOR         AL,0xc0 
0580    04 40                     ADD         AL,0x40 
0582    3C 09                     CMP         AL,0x09 
0584    74 0B                     JE          L$26 
0586    3C 06                     CMP         AL,0x06 
0588    74 0D                     JE          L$28 
058A    3C 03                     CMP         AL,0x03 
058C    74 06                     JE          L$27 
058E    E9 45 09                  JMP         L$157 
0591                          L$26:
0591    E9 07 09                  JMP         L$153 
0594                          L$27:
0594    E9 10 09                  JMP         L$154 
0597                          L$28:
0597    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
059C    C4 3C                     LES         DI,dword ptr [SI] 
059E    BB 01 00                  MOV         BX,0x0001 
05A1    89 F0                     MOV         AX,SI 
05A3    8C DA                     MOV         DX,DS 
05A5    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
05A9    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
05AC    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
05AF    8B BF 1C 02               MOV         DI,word ptr 0x21c[BX] 
05B3    89 DE                     MOV         SI,BX 
05B5    8B B4 1E 02               MOV         SI,word ptr 0x21e[SI] 
05B9    83 C7 14                  ADD         DI,0x0014 
05BC    B8 0E 00                  MOV         AX,0x000e 
05BF    50                        PUSH        AX 
05C0    BB AA 00                  MOV         BX,offset L$542 
05C3    B9 00 00                  MOV         CX,Interface_DATA2 
05C6    89 F8                     MOV         AX,DI 
05C8    89 F2                     MOV         DX,SI 
05CA    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
05CF    85 D2                     TEST        DX,DX 
05D1    75 07                     JNE         L$29 
05D3    85 C0                     TEST        AX,AX 
05D5    75 03                     JNE         L$29 
05D7    E9 18 09                  JMP         L$160 
05DA                          L$29:
05DA    B8 01 00                  MOV         AX,0x0001 
05DD    50                        PUSH        AX 
05DE    B8 0E 00                  MOV         AX,0x000e 
05E1    50                        PUSH        AX 
05E2    BB AA 00                  MOV         BX,offset L$542 
05E5    B9 00 00                  MOV         CX,Interface_DATA2 
05E8    89 F8                     MOV         AX,DI 
05EA    89 F2                     MOV         DX,SI 
05EC    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
05F1    89 D3                     MOV         BX,DX 
05F3    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
05F6    8B 76 AC                  MOV         SI,word ptr -0x54[BP] 
05F9    8B 94 14 02               MOV         DX,word ptr 0x214[SI] 
05FD    89 F7                     MOV         DI,SI 
05FF    8B BD 16 02               MOV         DI,word ptr 0x216[DI] 
0603    83 C2 42                  ADD         DX,0x0042 
0606    89 56 68                  MOV         word ptr 0x68[BP],DX 
0609    89 C6                     MOV         SI,AX 
060B    89 5E 58                  MOV         word ptr 0x58[BP],BX 
060E    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
0614    75 0C                     JNE         L$30 
0616    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
061C    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
0622                          L$30:
0622    BB C5 00                  MOV         BX,offset L$543 
0625    B9 00 00                  MOV         CX,Interface_DATA2 
0628    89 F0                     MOV         AX,SI 
062A    8B 56 58                  MOV         DX,word ptr 0x58[BP] 
062D    9A 00 00 00 00            CALL        strstr_ 
0632    89 C1                     MOV         CX,AX 
0634    85 D2                     TEST        DX,DX 
0636    75 04                     JNE         L$31 
0638    85 C0                     TEST        AX,AX 
063A    74 64                     JE          L$38 
063C                          L$31:
063C    BB 3F 00                  MOV         BX,0x003f 
063F    89 F0                     MOV         AX,SI 
0641    8B 56 58                  MOV         DX,word ptr 0x58[BP] 
0644    9A 00 00 00 00            CALL        strchr_ 
0649    85 D2                     TEST        DX,DX 
064B    75 04                     JNE         L$32 
064D    85 C0                     TEST        AX,AX 
064F    74 04                     JE          L$33 
0651                          L$32:
0651    39 C1                     CMP         CX,AX 
0653    73 4B                     JAE         L$38 
0655                          L$33:
0655    89 F3                     MOV         BX,SI 
0657    8B 4E 58                  MOV         CX,word ptr 0x58[BP] 
065A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
065D    8C D2                     MOV         DX,SS 
065F    9A 00 00 00 00            CALL        strcpy_ 
0664    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0667    16                        PUSH        SS 
0668    1F                        POP         DS 
0669    EB 01                     JMP         L$35 
066B                          L$34:
066B    43                        INC         BX 
066C                          L$35:
066C    8A 07                     MOV         AL,byte ptr [BX] 
066E    84 C0                     TEST        AL,AL 
0670    74 09                     JE          L$36 
0672    3C 5C                     CMP         AL,0x5c 
0674    75 F5                     JNE         L$34 
0676    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0679    EB F0                     JMP         L$34 
067B                          L$36:
067B    BB C9 00                  MOV         BX,offset L$544 
067E    B9 00 00                  MOV         CX,Interface_DATA2 
0681    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0684    8C D2                     MOV         DX,SS 
0686    9A 00 00 00 00            CALL        strstr_ 
068B    85 D2                     TEST        DX,DX 
068D    75 04                     JNE         L$37 
068F    85 C0                     TEST        AX,AX 
0691    74 10                     JE          L$39 
0693                          L$37:
0693    89 C3                     MOV         BX,AX 
0695    43                        INC         BX 
0696    43                        INC         BX 
0697    89 D1                     MOV         CX,DX 
0699    9A 00 00 00 00            CALL        strcpy_ 
069E    EB DB                     JMP         L$36 
06A0                          L$38:
06A0    E9 54 01                  JMP         L$57 
06A3                          L$39:
06A3    BB CD 00                  MOV         BX,offset L$545 
06A6    B9 00 00                  MOV         CX,Interface_DATA2 
06A9    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
06AC    8C D2                     MOV         DX,SS 
06AE    9A 00 00 00 00            CALL        strstr_ 
06B3    89 46 5A                  MOV         word ptr 0x5a[BP],AX 
06B6    89 D7                     MOV         DI,DX 
06B8    BB D2 00                  MOV         BX,offset L$546 
06BB    B9 00 00                  MOV         CX,Interface_DATA2 
06BE    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
06C1    8C D2                     MOV         DX,SS 
06C3    9A 00 00 00 00            CALL        strstr_ 
06C8    89 C6                     MOV         SI,AX 
06CA    89 46 5C                  MOV         word ptr 0x5c[BP],AX 
06CD    85 D2                     TEST        DX,DX 
06CF    75 04                     JNE         L$40 
06D1    85 C0                     TEST        AX,AX 
06D3    74 06                     JE          L$41 
06D5                          L$40:
06D5    83 C6 03                  ADD         SI,0x0003 
06D8    89 76 5C                  MOV         word ptr 0x5c[BP],SI 
06DB                          L$41:
06DB    85 FF                     TEST        DI,DI 
06DD    75 06                     JNE         L$42 
06DF    83 7E 5A 00               CMP         word ptr 0x5a[BP],0x0000 
06E3    74 24                     JE          L$44 
06E5                          L$42:
06E5    8B 46 5A                  MOV         AX,word ptr 0x5a[BP] 
06E8    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
06EB    76 1C                     JBE         L$44 
06ED    89 7E 6C                  MOV         word ptr 0x6c[BP],DI 
06F0    89 C6                     MOV         SI,AX 
06F2    4E                        DEC         SI 
06F3    8E 5E 6C                  MOV         DS,word ptr 0x6c[BP] 
06F6                          L$43:
06F6    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
06FA    76 0F                     JBE         L$45 
06FC    80 3C 2F                  CMP         byte ptr [SI],0x2f 
06FF    74 0A                     JE          L$45 
0701    3B 76 5C                  CMP         SI,word ptr 0x5c[BP] 
0704    76 05                     JBE         L$45 
0706    4E                        DEC         SI 
0707    EB ED                     JMP         L$43 
0709                          L$44:
0709    EB 6A                     JMP         L$49 
070B                          L$45:
070B    8E 5E 6C                  MOV         DS,word ptr 0x6c[BP] 
070E    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0711    75 06                     JNE         L$46 
0713    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0717    77 33                     JA          L$48 
0719                          L$46:
0719    85 FF                     TEST        DI,DI 
071B    75 06                     JNE         L$47 
071D    83 7E 5A 00               CMP         word ptr 0x5a[BP],0x0000 
0721    74 52                     JE          L$49 
0723                          L$47:
0723    8B 5E 5A                  MOV         BX,word ptr 0x5a[BP] 
0726    83 C3 03                  ADD         BX,0x0003 
0729    89 F9                     MOV         CX,DI 
072B    8B 46 5A                  MOV         AX,word ptr 0x5a[BP] 
072E    89 FA                     MOV         DX,DI 
0730    9A 00 00 00 00            CALL        strcpy_ 
0735    BB DB 00                  MOV         BX,offset L$548 
0738    B9 00 00                  MOV         CX,Interface_DATA2 
073B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
073E    8C D2                     MOV         DX,SS 
0740    9A 00 00 00 00            CALL        strstr_ 
0745    89 46 5A                  MOV         word ptr 0x5a[BP],AX 
0748    89 D7                     MOV         DI,DX 
074A    EB CD                     JMP         L$46 
074C                          L$48:
074C    8B 5E 5A                  MOV         BX,word ptr 0x5a[BP] 
074F    83 C3 03                  ADD         BX,0x0003 
0752    89 F9                     MOV         CX,DI 
0754    89 F0                     MOV         AX,SI 
0756    8C DA                     MOV         DX,DS 
0758    9A 00 00 00 00            CALL        strcpy_ 
075D    BB D6 00                  MOV         BX,offset L$547 
0760    B9 00 00                  MOV         CX,Interface_DATA2 
0763    89 F0                     MOV         AX,SI 
0765    8B 56 6C                  MOV         DX,word ptr 0x6c[BP] 
0768    9A 00 00 00 00            CALL        strstr_ 
076D    89 46 5A                  MOV         word ptr 0x5a[BP],AX 
0770    89 D7                     MOV         DI,DX 
0772    E9 66 FF                  JMP         L$41 
0775                          L$49:
0775    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0778    8C 56 5E                  MOV         word ptr 0x5e[BP],SS 
077B    16                        PUSH        SS 
077C    07                        POP         ES 
077D    EB 01                     JMP         L$51 
077F                          L$50:
077F    43                        INC         BX 
0780                          L$51:
0780    8E 5E 5E                  MOV         DS,word ptr 0x5e[BP] 
0783    80 3F 00                  CMP         byte ptr [BX],0x00 
0786    74 4B                     JE          L$55 
0788    89 D9                     MOV         CX,BX 
078A    8C D8                     MOV         AX,DS 
078C    8C 5E 72                  MOV         word ptr 0x72[BP],DS 
078F    8D 7E 30                  LEA         DI,0x30[BP] 
0792    16                        PUSH        SS 
0793    1F                        POP         DS 
0794    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
0797    A5                        MOVSW       
0798    A5                        MOVSW       
0799    A4                        MOVSB       
079A    8E D8                     MOV         DS,AX 
079C    80 3F 26                  CMP         byte ptr [BX],0x26 
079F    75 DE                     JNE         L$50 
07A1    31 F6                     XOR         SI,SI 
07A3    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
07A6    EB 0F                     JMP         L$54 
07A8                          L$52:
07A8    30 E4                     XOR         AH,AH 
07AA    89 C2                     MOV         DX,AX 
07AC                          L$53:
07AC    3A 52 30                  CMP         DL,byte ptr 0x30[BP+SI] 
07AF    75 CE                     JNE         L$50 
07B1    46                        INC         SI 
07B2    83 FE 04                  CMP         SI,0x0004 
07B5    7D 1F                     JGE         L$56 
07B7                          L$54:
07B7    89 CF                     MOV         DI,CX 
07B9    01 F7                     ADD         DI,SI 
07BB    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
07BE    84 C0                     TEST        AL,AL 
07C0    74 BD                     JE          L$50 
07C2    3C 41                     CMP         AL,0x41 
07C4    72 E2                     JB          L$52 
07C6    3C 5A                     CMP         AL,0x5a 
07C8    77 DE                     JA          L$52 
07CA    30 E4                     XOR         AH,AH 
07CC    89 C2                     MOV         DX,AX 
07CE    83 C2 20                  ADD         DX,0x0020 
07D1    EB D9                     JMP         L$53 
07D3                          L$55:
07D3    E9 B0 06                  JMP         L$152 
07D6                          L$56:
07D6    8D 77 05                  LEA         SI,0x5[BX] 
07D9    89 F0                     MOV         AX,SI 
07DB    8B 56 5E                  MOV         DX,word ptr 0x5e[BP] 
07DE    9A 00 00 00 00            CALL        strlen_ 
07E3    40                        INC         AX 
07E4    50                        PUSH        AX 
07E5    8D 47 01                  LEA         AX,0x1[BX] 
07E8    89 F3                     MOV         BX,SI 
07EA    8B 4E 5E                  MOV         CX,word ptr 0x5e[BP] 
07ED    89 CA                     MOV         DX,CX 
07EF    9A 00 00 00 00            CALL        memmove_ 
07F4    E9 7E FF                  JMP         L$49 
07F7                          L$57:
07F7    BB E0 00                  MOV         BX,offset L$549 
07FA    B9 00 00                  MOV         CX,Interface_DATA2 
07FD    89 F0                     MOV         AX,SI 
07FF    8B 56 58                  MOV         DX,word ptr 0x58[BP] 
0802    9A 00 00 00 00            CALL        strstr_ 
0807    3B 56 58                  CMP         DX,word ptr 0x58[BP] 
080A    75 5F                     JNE         L$62 
080C    39 F0                     CMP         AX,SI 
080E    75 5B                     JNE         L$62 
0810    BB E3 00                  MOV         BX,offset L$550 
0813    B9 00 00                  MOV         CX,Interface_DATA2 
0816    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0819    8C D2                     MOV         DX,SS 
081B    9A 00 00 00 00            CALL        strcpy_ 
0820    89 F3                     MOV         BX,SI 
0822    8B 4E 58                  MOV         CX,word ptr 0x58[BP] 
0825    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
0828    8C D2                     MOV         DX,SS 
082A    9A 00 00 00 00            CALL        strcpy_ 
082F    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0832    16                        PUSH        SS 
0833    1F                        POP         DS 
0834    EB 01                     JMP         L$59 
0836                          L$58:
0836    43                        INC         BX 
0837                          L$59:
0837    8A 07                     MOV         AL,byte ptr [BX] 
0839    84 C0                     TEST        AL,AL 
083B    74 09                     JE          L$60 
083D    3C 5C                     CMP         AL,0x5c 
083F    75 F5                     JNE         L$58 
0841    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0844    EB F0                     JMP         L$58 
0846                          L$60:
0846    BB C9 00                  MOV         BX,offset L$544 
0849    B9 00 00                  MOV         CX,Interface_DATA2 
084C    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
084F    8C D2                     MOV         DX,SS 
0851    9A 00 00 00 00            CALL        strstr_ 
0856    85 D2                     TEST        DX,DX 
0858    75 04                     JNE         L$61 
085A    85 C0                     TEST        AX,AX 
085C    74 10                     JE          L$63 
085E                          L$61:
085E    89 C3                     MOV         BX,AX 
0860    43                        INC         BX 
0861    43                        INC         BX 
0862    89 D1                     MOV         CX,DX 
0864    9A 00 00 00 00            CALL        strcpy_ 
0869    EB DB                     JMP         L$60 
086B                          L$62:
086B    E9 54 01                  JMP         L$81 
086E                          L$63:
086E    BB CD 00                  MOV         BX,offset L$545 
0871    B9 00 00                  MOV         CX,Interface_DATA2 
0874    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0877    8C D2                     MOV         DX,SS 
0879    9A 00 00 00 00            CALL        strstr_ 
087E    89 46 54                  MOV         word ptr 0x54[BP],AX 
0881    89 D7                     MOV         DI,DX 
0883    BB D2 00                  MOV         BX,offset L$546 
0886    B9 00 00                  MOV         CX,Interface_DATA2 
0889    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
088C    8C D2                     MOV         DX,SS 
088E    9A 00 00 00 00            CALL        strstr_ 
0893    89 C3                     MOV         BX,AX 
0895    89 46 4C                  MOV         word ptr 0x4c[BP],AX 
0898    85 D2                     TEST        DX,DX 
089A    75 04                     JNE         L$64 
089C    85 C0                     TEST        AX,AX 
089E    74 06                     JE          L$65 
08A0                          L$64:
08A0    83 C3 03                  ADD         BX,0x0003 
08A3    89 5E 4C                  MOV         word ptr 0x4c[BP],BX 
08A6                          L$65:
08A6    85 FF                     TEST        DI,DI 
08A8    75 06                     JNE         L$66 
08AA    83 7E 54 00               CMP         word ptr 0x54[BP],0x0000 
08AE    74 24                     JE          L$68 
08B0                          L$66:
08B0    8B 46 54                  MOV         AX,word ptr 0x54[BP] 
08B3    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
08B6    76 1C                     JBE         L$68 
08B8    89 7E 6E                  MOV         word ptr 0x6e[BP],DI 
08BB    89 C6                     MOV         SI,AX 
08BD    4E                        DEC         SI 
08BE    8E 5E 6E                  MOV         DS,word ptr 0x6e[BP] 
08C1                          L$67:
08C1    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
08C5    76 0F                     JBE         L$69 
08C7    80 3C 2F                  CMP         byte ptr [SI],0x2f 
08CA    74 0A                     JE          L$69 
08CC    3B 76 4C                  CMP         SI,word ptr 0x4c[BP] 
08CF    76 05                     JBE         L$69 
08D1    4E                        DEC         SI 
08D2    EB ED                     JMP         L$67 
08D4                          L$68:
08D4    EB 6A                     JMP         L$73 
08D6                          L$69:
08D6    8E 5E 6E                  MOV         DS,word ptr 0x6e[BP] 
08D9    80 3C 2F                  CMP         byte ptr [SI],0x2f 
08DC    75 06                     JNE         L$70 
08DE    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
08E2    77 33                     JA          L$72 
08E4                          L$70:
08E4    85 FF                     TEST        DI,DI 
08E6    75 06                     JNE         L$71 
08E8    83 7E 54 00               CMP         word ptr 0x54[BP],0x0000 
08EC    74 52                     JE          L$73 
08EE                          L$71:
08EE    8B 5E 54                  MOV         BX,word ptr 0x54[BP] 
08F1    83 C3 03                  ADD         BX,0x0003 
08F4    89 F9                     MOV         CX,DI 
08F6    8B 46 54                  MOV         AX,word ptr 0x54[BP] 
08F9    89 FA                     MOV         DX,DI 
08FB    9A 00 00 00 00            CALL        strcpy_ 
0900    BB DB 00                  MOV         BX,offset L$548 
0903    B9 00 00                  MOV         CX,Interface_DATA2 
0906    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0909    8C D2                     MOV         DX,SS 
090B    9A 00 00 00 00            CALL        strstr_ 
0910    89 46 54                  MOV         word ptr 0x54[BP],AX 
0913    89 D7                     MOV         DI,DX 
0915    EB CD                     JMP         L$70 
0917                          L$72:
0917    8B 5E 54                  MOV         BX,word ptr 0x54[BP] 
091A    83 C3 03                  ADD         BX,0x0003 
091D    89 F9                     MOV         CX,DI 
091F    89 F0                     MOV         AX,SI 
0921    8C DA                     MOV         DX,DS 
0923    9A 00 00 00 00            CALL        strcpy_ 
0928    BB D6 00                  MOV         BX,offset L$547 
092B    B9 00 00                  MOV         CX,Interface_DATA2 
092E    89 F0                     MOV         AX,SI 
0930    8B 56 6E                  MOV         DX,word ptr 0x6e[BP] 
0933    9A 00 00 00 00            CALL        strstr_ 
0938    89 46 54                  MOV         word ptr 0x54[BP],AX 
093B    89 D7                     MOV         DI,DX 
093D    E9 66 FF                  JMP         L$65 
0940                          L$73:
0940    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0943    8C 56 3C                  MOV         word ptr 0x3c[BP],SS 
0946    16                        PUSH        SS 
0947    07                        POP         ES 
0948    EB 01                     JMP         L$75 
094A                          L$74:
094A    43                        INC         BX 
094B                          L$75:
094B    8E 5E 3C                  MOV         DS,word ptr 0x3c[BP] 
094E    80 3F 00                  CMP         byte ptr [BX],0x00 
0951    74 4B                     JE          L$79 
0953    89 D9                     MOV         CX,BX 
0955    8C D8                     MOV         AX,DS 
0957    8C 5E 70                  MOV         word ptr 0x70[BP],DS 
095A    8D 7E 24                  LEA         DI,0x24[BP] 
095D    16                        PUSH        SS 
095E    1F                        POP         DS 
095F    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
0962    A5                        MOVSW       
0963    A5                        MOVSW       
0964    A4                        MOVSB       
0965    8E D8                     MOV         DS,AX 
0967    80 3F 26                  CMP         byte ptr [BX],0x26 
096A    75 DE                     JNE         L$74 
096C    31 F6                     XOR         SI,SI 
096E    8E 5E 70                  MOV         DS,word ptr 0x70[BP] 
0971    EB 0F                     JMP         L$78 
0973                          L$76:
0973    30 E4                     XOR         AH,AH 
0975    89 C2                     MOV         DX,AX 
0977                          L$77:
0977    3A 52 24                  CMP         DL,byte ptr 0x24[BP+SI] 
097A    75 CE                     JNE         L$74 
097C    46                        INC         SI 
097D    83 FE 04                  CMP         SI,0x0004 
0980    7D 1F                     JGE         L$80 
0982                          L$78:
0982    89 CF                     MOV         DI,CX 
0984    01 F7                     ADD         DI,SI 
0986    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
0989    84 C0                     TEST        AL,AL 
098B    74 BD                     JE          L$74 
098D    3C 41                     CMP         AL,0x41 
098F    72 E2                     JB          L$76 
0991    3C 5A                     CMP         AL,0x5a 
0993    77 DE                     JA          L$76 
0995    30 E4                     XOR         AH,AH 
0997    89 C2                     MOV         DX,AX 
0999    83 C2 20                  ADD         DX,0x0020 
099C    EB D9                     JMP         L$77 
099E                          L$79:
099E    E9 E5 04                  JMP         L$152 
09A1                          L$80:
09A1    8D 77 05                  LEA         SI,0x5[BX] 
09A4    89 F0                     MOV         AX,SI 
09A6    8B 56 3C                  MOV         DX,word ptr 0x3c[BP] 
09A9    9A 00 00 00 00            CALL        strlen_ 
09AE    40                        INC         AX 
09AF    50                        PUSH        AX 
09B0    8D 47 01                  LEA         AX,0x1[BX] 
09B3    89 F3                     MOV         BX,SI 
09B5    8B 4E 3C                  MOV         CX,word ptr 0x3c[BP] 
09B8    89 CA                     MOV         DX,CX 
09BA    9A 00 00 00 00            CALL        memmove_ 
09BF    E9 7E FF                  JMP         L$73 
09C2                          L$81:
09C2    8E 5E 58                  MOV         DS,word ptr 0x58[BP] 
09C5    80 3C 23                  CMP         byte ptr [SI],0x23 
09C8    75 5B                     JNE         L$86 
09CA    8B 5E 68                  MOV         BX,word ptr 0x68[BP] 
09CD    89 F9                     MOV         CX,DI 
09CF    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
09D2    8C D2                     MOV         DX,SS 
09D4    9A 00 00 00 00            CALL        strcpy_ 
09D9    BB 23 00                  MOV         BX,0x0023 
09DC    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
09DF    8C D2                     MOV         DX,SS 
09E1    9A 00 00 00 00            CALL        strchr_ 
09E6    89 C3                     MOV         BX,AX 
09E8    85 D2                     TEST        DX,DX 
09EA    75 04                     JNE         L$82 
09EC    85 C0                     TEST        AX,AX 
09EE    74 05                     JE          L$83 
09F0                          L$82:
09F0    8E DA                     MOV         DS,DX 
09F2    C6 07 00                  MOV         byte ptr [BX],0x00 
09F5                          L$83:
09F5    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
09F8    8C D2                     MOV         DX,SS 
09FA    9A 00 00 00 00            CALL        strlen_ 
09FF    8C D2                     MOV         DX,SS 
0A01    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A04    89 F3                     MOV         BX,SI 
0A06    8B 4E 58                  MOV         CX,word ptr 0x58[BP] 
0A09    9A 00 00 00 00            CALL        strcpy_ 
0A0E    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A11    16                        PUSH        SS 
0A12    1F                        POP         DS 
0A13    EB 01                     JMP         L$85 
0A15                          L$84:
0A15    43                        INC         BX 
0A16                          L$85:
0A16    8A 07                     MOV         AL,byte ptr [BX] 
0A18    84 C0                     TEST        AL,AL 
0A1A    74 0C                     JE          L$87 
0A1C    3C 5C                     CMP         AL,0x5c 
0A1E    75 F5                     JNE         L$84 
0A20    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0A23    EB F0                     JMP         L$84 
0A25                          L$86:
0A25    E9 76 01                  JMP         L$107 
0A28                          L$87:
0A28    BB C9 00                  MOV         BX,offset L$544 
0A2B    B9 00 00                  MOV         CX,Interface_DATA2 
0A2E    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A31    8C D2                     MOV         DX,SS 
0A33    9A 00 00 00 00            CALL        strstr_ 
0A38    85 D2                     TEST        DX,DX 
0A3A    75 04                     JNE         L$88 
0A3C    85 C0                     TEST        AX,AX 
0A3E    74 0D                     JE          L$89 
0A40                          L$88:
0A40    89 C3                     MOV         BX,AX 
0A42    43                        INC         BX 
0A43    43                        INC         BX 
0A44    89 D1                     MOV         CX,DX 
0A46    9A 00 00 00 00            CALL        strcpy_ 
0A4B    EB DB                     JMP         L$87 
0A4D                          L$89:
0A4D    BB CD 00                  MOV         BX,offset L$545 
0A50    B9 00 00                  MOV         CX,Interface_DATA2 
0A53    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A56    8C D2                     MOV         DX,SS 
0A58    9A 00 00 00 00            CALL        strstr_ 
0A5D    89 46 38                  MOV         word ptr 0x38[BP],AX 
0A60    89 D7                     MOV         DI,DX 
0A62    BB D2 00                  MOV         BX,offset L$546 
0A65    B9 00 00                  MOV         CX,Interface_DATA2 
0A68    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A6B    8C D2                     MOV         DX,SS 
0A6D    9A 00 00 00 00            CALL        strstr_ 
0A72    89 C3                     MOV         BX,AX 
0A74    89 46 52                  MOV         word ptr 0x52[BP],AX 
0A77    85 D2                     TEST        DX,DX 
0A79    75 04                     JNE         L$90 
0A7B    85 C0                     TEST        AX,AX 
0A7D    74 06                     JE          L$91 
0A7F                          L$90:
0A7F    83 C3 03                  ADD         BX,0x0003 
0A82    89 5E 52                  MOV         word ptr 0x52[BP],BX 
0A85                          L$91:
0A85    85 FF                     TEST        DI,DI 
0A87    75 06                     JNE         L$92 
0A89    83 7E 38 00               CMP         word ptr 0x38[BP],0x0000 
0A8D    74 24                     JE          L$94 
0A8F                          L$92:
0A8F    8B 46 38                  MOV         AX,word ptr 0x38[BP] 
0A92    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A95    76 1C                     JBE         L$94 
0A97    89 7E 44                  MOV         word ptr 0x44[BP],DI 
0A9A    89 C6                     MOV         SI,AX 
0A9C    4E                        DEC         SI 
0A9D    8E 5E 44                  MOV         DS,word ptr 0x44[BP] 
0AA0                          L$93:
0AA0    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0AA4    76 0F                     JBE         L$95 
0AA6    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0AA9    74 0A                     JE          L$95 
0AAB    3B 76 52                  CMP         SI,word ptr 0x52[BP] 
0AAE    76 05                     JBE         L$95 
0AB0    4E                        DEC         SI 
0AB1    EB ED                     JMP         L$93 
0AB3                          L$94:
0AB3    EB 6A                     JMP         L$99 
0AB5                          L$95:
0AB5    8E 5E 44                  MOV         DS,word ptr 0x44[BP] 
0AB8    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0ABB    75 06                     JNE         L$96 
0ABD    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0AC1    77 33                     JA          L$98 
0AC3                          L$96:
0AC3    85 FF                     TEST        DI,DI 
0AC5    75 06                     JNE         L$97 
0AC7    83 7E 38 00               CMP         word ptr 0x38[BP],0x0000 
0ACB    74 52                     JE          L$99 
0ACD                          L$97:
0ACD    8B 5E 38                  MOV         BX,word ptr 0x38[BP] 
0AD0    83 C3 03                  ADD         BX,0x0003 
0AD3    89 F9                     MOV         CX,DI 
0AD5    8B 46 38                  MOV         AX,word ptr 0x38[BP] 
0AD8    89 FA                     MOV         DX,DI 
0ADA    9A 00 00 00 00            CALL        strcpy_ 
0ADF    BB DB 00                  MOV         BX,offset L$548 
0AE2    B9 00 00                  MOV         CX,Interface_DATA2 
0AE5    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0AE8    8C D2                     MOV         DX,SS 
0AEA    9A 00 00 00 00            CALL        strstr_ 
0AEF    89 46 38                  MOV         word ptr 0x38[BP],AX 
0AF2    89 D7                     MOV         DI,DX 
0AF4    EB CD                     JMP         L$96 
0AF6                          L$98:
0AF6    8B 5E 38                  MOV         BX,word ptr 0x38[BP] 
0AF9    83 C3 03                  ADD         BX,0x0003 
0AFC    89 F9                     MOV         CX,DI 
0AFE    89 F0                     MOV         AX,SI 
0B00    8C DA                     MOV         DX,DS 
0B02    9A 00 00 00 00            CALL        strcpy_ 
0B07    BB D6 00                  MOV         BX,offset L$547 
0B0A    B9 00 00                  MOV         CX,Interface_DATA2 
0B0D    89 F0                     MOV         AX,SI 
0B0F    8B 56 44                  MOV         DX,word ptr 0x44[BP] 
0B12    9A 00 00 00 00            CALL        strstr_ 
0B17    89 46 38                  MOV         word ptr 0x38[BP],AX 
0B1A    89 D7                     MOV         DI,DX 
0B1C    E9 66 FF                  JMP         L$91 
0B1F                          L$99:
0B1F    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B22    8C 56 56                  MOV         word ptr 0x56[BP],SS 
0B25    16                        PUSH        SS 
0B26    07                        POP         ES 
0B27    EB 01                     JMP         L$101 
0B29                          L$100:
0B29    43                        INC         BX 
0B2A                          L$101:
0B2A    8E 5E 56                  MOV         DS,word ptr 0x56[BP] 
0B2D    80 3F 00                  CMP         byte ptr [BX],0x00 
0B30    74 49                     JE          L$105 
0B32    89 5E 78                  MOV         word ptr 0x78[BP],BX 
0B35    8C D9                     MOV         CX,DS 
0B37    8D 7E 2A                  LEA         DI,0x2a[BP] 
0B3A    16                        PUSH        SS 
0B3B    1F                        POP         DS 
0B3C    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
0B3F    A5                        MOVSW       
0B40    A5                        MOVSW       
0B41    A4                        MOVSB       
0B42    8E D9                     MOV         DS,CX 
0B44    80 3F 26                  CMP         byte ptr [BX],0x26 
0B47    75 E0                     JNE         L$100 
0B49    31 F6                     XOR         SI,SI 
0B4B    8E D9                     MOV         DS,CX 
0B4D    EB 0F                     JMP         L$104 
0B4F                          L$102:
0B4F    30 E4                     XOR         AH,AH 
0B51    89 C2                     MOV         DX,AX 
0B53                          L$103:
0B53    3A 52 2A                  CMP         DL,byte ptr 0x2a[BP+SI] 
0B56    75 D1                     JNE         L$100 
0B58    46                        INC         SI 
0B59    83 FE 04                  CMP         SI,0x0004 
0B5C    7D 20                     JGE         L$106 
0B5E                          L$104:
0B5E    8B 7E 78                  MOV         DI,word ptr 0x78[BP] 
0B61    01 F7                     ADD         DI,SI 
0B63    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
0B66    84 C0                     TEST        AL,AL 
0B68    74 BF                     JE          L$100 
0B6A    3C 41                     CMP         AL,0x41 
0B6C    72 E1                     JB          L$102 
0B6E    3C 5A                     CMP         AL,0x5a 
0B70    77 DD                     JA          L$102 
0B72    30 E4                     XOR         AH,AH 
0B74    89 C2                     MOV         DX,AX 
0B76    83 C2 20                  ADD         DX,0x0020 
0B79    EB D8                     JMP         L$103 
0B7B                          L$105:
0B7B    E9 08 03                  JMP         L$152 
0B7E                          L$106:
0B7E    8D 77 05                  LEA         SI,0x5[BX] 
0B81    89 F0                     MOV         AX,SI 
0B83    8B 56 56                  MOV         DX,word ptr 0x56[BP] 
0B86    9A 00 00 00 00            CALL        strlen_ 
0B8B    40                        INC         AX 
0B8C    50                        PUSH        AX 
0B8D    8D 47 01                  LEA         AX,0x1[BX] 
0B90    89 F3                     MOV         BX,SI 
0B92    8B 4E 56                  MOV         CX,word ptr 0x56[BP] 
0B95    89 CA                     MOV         DX,CX 
0B97    9A 00 00 00 00            CALL        memmove_ 
0B9C    EB 81                     JMP         L$99 
0B9E                          L$107:
0B9E    BB 3F 00                  MOV         BX,0x003f 
0BA1    8B 46 68                  MOV         AX,word ptr 0x68[BP] 
0BA4    89 FA                     MOV         DX,DI 
0BA6    9A 00 00 00 00            CALL        strchr_ 
0BAB    89 C1                     MOV         CX,AX 
0BAD    85 D2                     TEST        DX,DX 
0BAF    75 04                     JNE         L$108 
0BB1    85 C0                     TEST        AX,AX 
0BB3    74 3C                     JE          L$112 
0BB5                          L$108:
0BB5    BB 2F 00                  MOV         BX,0x002f 
0BB8    8B 46 68                  MOV         AX,word ptr 0x68[BP] 
0BBB    89 FA                     MOV         DX,DI 
0BBD    9A 00 00 00 00            CALL        strchr_ 
0BC2                          L$109:
0BC2    89 46 3E                  MOV         word ptr 0x3e[BP],AX 
0BC5    89 56 6A                  MOV         word ptr 0x6a[BP],DX 
0BC8    83 7E 6A 00               CMP         word ptr 0x6a[BP],0x0000 
0BCC    75 06                     JNE         L$110 
0BCE    83 7E 3E 00               CMP         word ptr 0x3e[BP],0x0000 
0BD2    74 3D                     JE          L$114 
0BD4                          L$110:
0BD4    8B 46 3E                  MOV         AX,word ptr 0x3e[BP] 
0BD7    40                        INC         AX 
0BD8    BB 2F 00                  MOV         BX,0x002f 
0BDB    8B 56 6A                  MOV         DX,word ptr 0x6a[BP] 
0BDE    9A 00 00 00 00            CALL        strchr_ 
0BE3    85 D2                     TEST        DX,DX 
0BE5    75 04                     JNE         L$111 
0BE7    85 C0                     TEST        AX,AX 
0BE9    74 5C                     JE          L$117 
0BEB                          L$111:
0BEB    39 C8                     CMP         AX,CX 
0BED    73 58                     JAE         L$117 
0BEF    EB D1                     JMP         L$109 
0BF1                          L$112:
0BF1    BB E9 00                  MOV         BX,offset L$551 
0BF4    B9 00 00                  MOV         CX,Interface_DATA2 
0BF7    8B 46 68                  MOV         AX,word ptr 0x68[BP] 
0BFA    89 FA                     MOV         DX,DI 
0BFC    9A 00 00 00 00            CALL        strstr_ 
0C01    85 D2                     TEST        DX,DX 
0C03    75 04                     JNE         L$113 
0C05    85 C0                     TEST        AX,AX 
0C07    74 0A                     JE          L$115 
0C09                          L$113:
0C09    05 03 00                  ADD         AX,0x0003 
0C0C    BB 2F 00                  MOV         BX,0x002f 
0C0F    EB 0A                     JMP         L$116 
0C11                          L$114:
0C11    EB 34                     JMP         L$117 
0C13                          L$115:
0C13    BB 2F 00                  MOV         BX,0x002f 
0C16    8B 46 68                  MOV         AX,word ptr 0x68[BP] 
0C19    89 FA                     MOV         DX,DI 
0C1B                          L$116:
0C1B    9A 00 00 00 00            CALL        strrchr_ 
0C20    89 46 3E                  MOV         word ptr 0x3e[BP],AX 
0C23    89 56 6A                  MOV         word ptr 0x6a[BP],DX 
0C26    83 7E 6A 00               CMP         word ptr 0x6a[BP],0x0000 
0C2A    75 1B                     JNE         L$117 
0C2C    83 7E 3E 00               CMP         word ptr 0x3e[BP],0x0000 
0C30    75 15                     JNE         L$117 
0C32    8B 46 68                  MOV         AX,word ptr 0x68[BP] 
0C35    89 FA                     MOV         DX,DI 
0C37    9A 00 00 00 00            CALL        strlen_ 
0C3C    89 7E 6A                  MOV         word ptr 0x6a[BP],DI 
0C3F    8B 56 68                  MOV         DX,word ptr 0x68[BP] 
0C42    01 C2                     ADD         DX,AX 
0C44    89 56 3E                  MOV         word ptr 0x3e[BP],DX 
0C47                          L$117:
0C47    8E 5E 58                  MOV         DS,word ptr 0x58[BP] 
0C4A    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0C4D    75 3C                     JNE         L$122 
0C4F    8E 5E 58                  MOV         DS,word ptr 0x58[BP] 
0C52                          L$118:
0C52    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0C55    75 03                     JNE         L$119 
0C57    46                        INC         SI 
0C58    EB F8                     JMP         L$118 
0C5A                          L$119:
0C5A    BB ED 00                  MOV         BX,offset L$552 
0C5D    B9 00 00                  MOV         CX,Interface_DATA2 
0C60    8B 46 68                  MOV         AX,word ptr 0x68[BP] 
0C63    89 FA                     MOV         DX,DI 
0C65    9A 00 00 00 00            CALL        strstr_ 
0C6A    85 D2                     TEST        DX,DX 
0C6C    75 04                     JNE         L$120 
0C6E    85 C0                     TEST        AX,AX 
0C70    74 19                     JE          L$122 
0C72                          L$120:
0C72    05 03 00                  ADD         AX,0x0003 
0C75    BB 2F 00                  MOV         BX,0x002f 
0C78    9A 00 00 00 00            CALL        strchr_ 
0C7D    85 D2                     TEST        DX,DX 
0C7F    75 04                     JNE         L$121 
0C81    85 C0                     TEST        AX,AX 
0C83    74 06                     JE          L$122 
0C85                          L$121:
0C85    89 46 3E                  MOV         word ptr 0x3e[BP],AX 
0C88    89 56 6A                  MOV         word ptr 0x6a[BP],DX 
0C8B                          L$122:
0C8B    83 7E 6A 00               CMP         word ptr 0x6a[BP],0x0000 
0C8F    75 06                     JNE         L$123 
0C91    83 7E 3E 00               CMP         word ptr 0x3e[BP],0x0000 
0C95    74 44                     JE          L$128 
0C97                          L$123:
0C97    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0C9A    16                        PUSH        SS 
0C9B    1F                        POP         DS 
0C9C    8B 4E 68                  MOV         CX,word ptr 0x68[BP] 
0C9F    89 7E 3A                  MOV         word ptr 0x3a[BP],DI 
0CA2    EB 0C                     JMP         L$125 
0CA4                          L$124:
0CA4    8E C2                     MOV         ES,DX 
0CA6    89 CF                     MOV         DI,CX 
0CA8    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
0CAB    88 17                     MOV         byte ptr [BX],DL 
0CAD    89 C3                     MOV         BX,AX 
0CAF    41                        INC         CX 
0CB0                          L$125:
0CB0    8D 47 01                  LEA         AX,0x1[BX] 
0CB3    8B 56 3A                  MOV         DX,word ptr 0x3a[BP] 
0CB6    3B 56 6A                  CMP         DX,word ptr 0x6a[BP] 
0CB9    75 E9                     JNE         L$124 
0CBB    3B 4E 3E                  CMP         CX,word ptr 0x3e[BP] 
0CBE    75 E4                     JNE         L$124 
0CC0    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0CC3    8B 56 58                  MOV         DX,word ptr 0x58[BP] 
0CC6    89 C3                     MOV         BX,AX 
0CC8    8E C2                     MOV         ES,DX 
0CCA    EB 04                     JMP         L$127 
0CCC                          L$126:
0CCC    88 07                     MOV         byte ptr [BX],AL 
0CCE    43                        INC         BX 
0CCF    46                        INC         SI 
0CD0                          L$127:
0CD0    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
0CD3    84 C0                     TEST        AL,AL 
0CD5    75 F5                     JNE         L$126 
0CD7    88 07                     MOV         byte ptr [BX],AL 
0CD9    EB 1F                     JMP         L$129 
0CDB                          L$128:
0CDB    BB F1 00                  MOV         BX,offset L$553 
0CDE    B9 00 00                  MOV         CX,Interface_DATA2 
0CE1    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0CE4    8C D2                     MOV         DX,SS 
0CE6    9A 00 00 00 00            CALL        strcpy_ 
0CEB    89 F3                     MOV         BX,SI 
0CED    8B 4E 58                  MOV         CX,word ptr 0x58[BP] 
0CF0    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
0CF3    8C D2                     MOV         DX,SS 
0CF5    9A 00 00 00 00            CALL        strcpy_ 
0CFA                          L$129:
0CFA    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0CFD    16                        PUSH        SS 
0CFE    1F                        POP         DS 
0CFF    EB 01                     JMP         L$131 
0D01                          L$130:
0D01    43                        INC         BX 
0D02                          L$131:
0D02    8A 07                     MOV         AL,byte ptr [BX] 
0D04    84 C0                     TEST        AL,AL 
0D06    74 09                     JE          L$132 
0D08    3C 5C                     CMP         AL,0x5c 
0D0A    75 F5                     JNE         L$130 
0D0C    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0D0F    EB F0                     JMP         L$130 
0D11                          L$132:
0D11    BB C9 00                  MOV         BX,offset L$544 
0D14    B9 00 00                  MOV         CX,Interface_DATA2 
0D17    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D1A    8C D2                     MOV         DX,SS 
0D1C    9A 00 00 00 00            CALL        strstr_ 
0D21    85 D2                     TEST        DX,DX 
0D23    75 04                     JNE         L$133 
0D25    85 C0                     TEST        AX,AX 
0D27    74 0D                     JE          L$134 
0D29                          L$133:
0D29    89 C3                     MOV         BX,AX 
0D2B    43                        INC         BX 
0D2C    43                        INC         BX 
0D2D    89 D1                     MOV         CX,DX 
0D2F    9A 00 00 00 00            CALL        strcpy_ 
0D34    EB DB                     JMP         L$132 
0D36                          L$134:
0D36    BB CD 00                  MOV         BX,offset L$545 
0D39    B9 00 00                  MOV         CX,Interface_DATA2 
0D3C    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D3F    8C D2                     MOV         DX,SS 
0D41    9A 00 00 00 00            CALL        strstr_ 
0D46    89 46 46                  MOV         word ptr 0x46[BP],AX 
0D49    89 D7                     MOV         DI,DX 
0D4B    BB D2 00                  MOV         BX,offset L$546 
0D4E    B9 00 00                  MOV         CX,Interface_DATA2 
0D51    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D54    8C D2                     MOV         DX,SS 
0D56    9A 00 00 00 00            CALL        strstr_ 
0D5B    89 C3                     MOV         BX,AX 
0D5D    89 46 4E                  MOV         word ptr 0x4e[BP],AX 
0D60    85 D2                     TEST        DX,DX 
0D62    75 04                     JNE         L$135 
0D64    85 C0                     TEST        AX,AX 
0D66    74 06                     JE          L$136 
0D68                          L$135:
0D68    83 C3 03                  ADD         BX,0x0003 
0D6B    89 5E 4E                  MOV         word ptr 0x4e[BP],BX 
0D6E                          L$136:
0D6E    85 FF                     TEST        DI,DI 
0D70    75 06                     JNE         L$137 
0D72    83 7E 46 00               CMP         word ptr 0x46[BP],0x0000 
0D76    74 24                     JE          L$139 
0D78                          L$137:
0D78    8B 46 46                  MOV         AX,word ptr 0x46[BP] 
0D7B    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D7E    76 1C                     JBE         L$139 
0D80    89 7E 42                  MOV         word ptr 0x42[BP],DI 
0D83    89 C6                     MOV         SI,AX 
0D85    4E                        DEC         SI 
0D86    8E 5E 42                  MOV         DS,word ptr 0x42[BP] 
0D89                          L$138:
0D89    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D8D    76 0F                     JBE         L$140 
0D8F    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0D92    74 0A                     JE          L$140 
0D94    3B 76 4E                  CMP         SI,word ptr 0x4e[BP] 
0D97    76 05                     JBE         L$140 
0D99    4E                        DEC         SI 
0D9A    EB ED                     JMP         L$138 
0D9C                          L$139:
0D9C    EB 6A                     JMP         L$144 
0D9E                          L$140:
0D9E    8E 5E 42                  MOV         DS,word ptr 0x42[BP] 
0DA1    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0DA4    75 06                     JNE         L$141 
0DA6    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0DAA    77 33                     JA          L$143 
0DAC                          L$141:
0DAC    85 FF                     TEST        DI,DI 
0DAE    75 06                     JNE         L$142 
0DB0    83 7E 46 00               CMP         word ptr 0x46[BP],0x0000 
0DB4    74 52                     JE          L$144 
0DB6                          L$142:
0DB6    8B 5E 46                  MOV         BX,word ptr 0x46[BP] 
0DB9    83 C3 03                  ADD         BX,0x0003 
0DBC    89 F9                     MOV         CX,DI 
0DBE    8B 46 46                  MOV         AX,word ptr 0x46[BP] 
0DC1    89 FA                     MOV         DX,DI 
0DC3    9A 00 00 00 00            CALL        strcpy_ 
0DC8    BB DB 00                  MOV         BX,offset L$548 
0DCB    B9 00 00                  MOV         CX,Interface_DATA2 
0DCE    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0DD1    8C D2                     MOV         DX,SS 
0DD3    9A 00 00 00 00            CALL        strstr_ 
0DD8    89 46 46                  MOV         word ptr 0x46[BP],AX 
0DDB    89 D7                     MOV         DI,DX 
0DDD    EB CD                     JMP         L$141 
0DDF                          L$143:
0DDF    8B 5E 46                  MOV         BX,word ptr 0x46[BP] 
0DE2    83 C3 03                  ADD         BX,0x0003 
0DE5    89 F9                     MOV         CX,DI 
0DE7    89 F0                     MOV         AX,SI 
0DE9    8C DA                     MOV         DX,DS 
0DEB    9A 00 00 00 00            CALL        strcpy_ 
0DF0    BB D6 00                  MOV         BX,offset L$547 
0DF3    B9 00 00                  MOV         CX,Interface_DATA2 
0DF6    89 F0                     MOV         AX,SI 
0DF8    8B 56 42                  MOV         DX,word ptr 0x42[BP] 
0DFB    9A 00 00 00 00            CALL        strstr_ 
0E00    89 46 46                  MOV         word ptr 0x46[BP],AX 
0E03    89 D7                     MOV         DI,DX 
0E05    E9 66 FF                  JMP         L$136 
0E08                          L$144:
0E08    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0E0B    8C 56 4A                  MOV         word ptr 0x4a[BP],SS 
0E0E    16                        PUSH        SS 
0E0F    07                        POP         ES 
0E10    EB 01                     JMP         L$146 
0E12                          L$145:
0E12    43                        INC         BX 
0E13                          L$146:
0E13    8E 5E 4A                  MOV         DS,word ptr 0x4a[BP] 
0E16    80 3F 00                  CMP         byte ptr [BX],0x00 
0E19    74 49                     JE          L$150 
0E1B    89 5E 74                  MOV         word ptr 0x74[BP],BX 
0E1E    8C D9                     MOV         CX,DS 
0E20    8D 7E 1E                  LEA         DI,0x1e[BP] 
0E23    16                        PUSH        SS 
0E24    1F                        POP         DS 
0E25    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
0E28    A5                        MOVSW       
0E29    A5                        MOVSW       
0E2A    A4                        MOVSB       
0E2B    8E D9                     MOV         DS,CX 
0E2D    80 3F 26                  CMP         byte ptr [BX],0x26 
0E30    75 E0                     JNE         L$145 
0E32    31 F6                     XOR         SI,SI 
0E34    8E D9                     MOV         DS,CX 
0E36    EB 0F                     JMP         L$149 
0E38                          L$147:
0E38    30 E4                     XOR         AH,AH 
0E3A    89 C2                     MOV         DX,AX 
0E3C                          L$148:
0E3C    3A 52 1E                  CMP         DL,byte ptr 0x1e[BP+SI] 
0E3F    75 D1                     JNE         L$145 
0E41    46                        INC         SI 
0E42    83 FE 04                  CMP         SI,0x0004 
0E45    7D 1F                     JGE         L$151 
0E47                          L$149:
0E47    8B 7E 74                  MOV         DI,word ptr 0x74[BP] 
0E4A    01 F7                     ADD         DI,SI 
0E4C    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
0E4F    84 C0                     TEST        AL,AL 
0E51    74 BF                     JE          L$145 
0E53    3C 41                     CMP         AL,0x41 
0E55    72 E1                     JB          L$147 
0E57    3C 5A                     CMP         AL,0x5a 
0E59    77 DD                     JA          L$147 
0E5B    30 E4                     XOR         AH,AH 
0E5D    89 C2                     MOV         DX,AX 
0E5F    83 C2 20                  ADD         DX,0x0020 
0E62    EB D8                     JMP         L$148 
0E64                          L$150:
0E64    EB 20                     JMP         L$152 
0E66                          L$151:
0E66    8D 77 05                  LEA         SI,0x5[BX] 
0E69    89 F0                     MOV         AX,SI 
0E6B    8B 56 4A                  MOV         DX,word ptr 0x4a[BP] 
0E6E    9A 00 00 00 00            CALL        strlen_ 
0E73    40                        INC         AX 
0E74    50                        PUSH        AX 
0E75    8D 47 01                  LEA         AX,0x1[BX] 
0E78    89 F3                     MOV         BX,SI 
0E7A    8B 4E 4A                  MOV         CX,word ptr 0x4a[BP] 
0E7D    89 CA                     MOV         DX,CX 
0E7F    9A 00 00 00 00            CALL        memmove_ 
0E84    EB 82                     JMP         L$144 
0E86                          L$152:
0E86    BE 00 00                  MOV         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0E89    8C D0                     MOV         AX,SS 
0E8B    89 F3                     MOV         BX,SI 
0E8D    89 C1                     MOV         CX,AX 
0E8F    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
0E92    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
0E95    0E                        PUSH        CS 
0E96    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
0E99    EB 6A                     JMP         L$161 
0E9B                          L$153:
0E9B    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
0EA0    C4 3C                     LES         DI,dword ptr [SI] 
0EA2    BB 02 00                  MOV         BX,0x0002 
0EA5    EB 43                     JMP         L$159 
0EA7                          L$154:
0EA7    8B 47 2E                  MOV         AX,word ptr 0x2e[BX] 
0EAA    8B 57 30                  MOV         DX,word ptr 0x30[BX] 
0EAD    85 D2                     TEST        DX,DX 
0EAF    75 04                     JNE         L$155 
0EB1    85 C0                     TEST        AX,AX 
0EB3    74 16                     JE          L$156 
0EB5                          L$155:
0EB5    B8 01 00                  MOV         AX,0x0001 
0EB8    50                        PUSH        AX 
0EB9    8B 5F 2E                  MOV         BX,word ptr 0x2e[BX] 
0EBC    89 D1                     MOV         CX,DX 
0EBE    89 F0                     MOV         AX,SI 
0EC0    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
0EC3    0E                        PUSH        CS 
0EC4    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
0EC7    C6 46 7A 01               MOV         byte ptr 0x7a[BP],0x01 
0ECB                          L$156:
0ECB    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
0ED0    C4 3C                     LES         DI,dword ptr [SI] 
0ED2    31 DB                     XOR         BX,BX 
0ED4    EB 14                     JMP         L$159 
0ED6                          L$157:
0ED6    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
0EDB    C4 3C                     LES         DI,dword ptr [SI] 
0EDD    31 D3                     XOR         BX,DX 
0EDF    EB 09                     JMP         L$159 
0EE1                          L$158:
0EE1    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
0EE6    C4 3C                     LES         DI,dword ptr [SI] 
0EE8    31 DB                     XOR         BX,BX 
0EEA                          L$159:
0EEA    89 F0                     MOV         AX,SI 
0EEC    8C DA                     MOV         DX,DS 
0EEE    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
0EF2                          L$160:
0EF2    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
0EF6    75 0D                     JNE         L$161 
0EF8    BB 01 00                  MOV         BX,0x0001 
0EFB    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
0EFE    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
0F01    0E                        PUSH        CS 
0F02    E8 00 00                  CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
0F05                          L$161:
0F05    31 F6                     XOR         SI,SI 
0F07    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
0F0A    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
0F0D    80 BF 29 02 00            CMP         byte ptr 0x229[BX],0x00 
0F12    74 10                     JE          L$164 
0F14    56                        PUSH        SI 
0F15    BB F9 00                  MOV         BX,offset L$554 
0F18                          L$162:
0F18    B9 00 00                  MOV         CX,Interface_DATA2 
0F1B    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
0F1E    8C DA                     MOV         DX,DS 
0F20                          L$163:
0F20    0E                        PUSH        CS 
0F21    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
0F24                          L$164:
0F24    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0F29    C4 3F                     LES         DI,dword ptr [BX] 
0F2B    89 D8                     MOV         AX,BX 
0F2D    8C DA                     MOV         DX,DS 
0F2F    26 FF 5D 2C               CALL        dword ptr ES:0x2c[DI] 
0F33    89 C2                     MOV         DX,AX 
0F35    89 46 76                  MOV         word ptr 0x76[BP],AX 
0F38    85 C0                     TEST        AX,AX 
0F3A    74 59                     JE          L$169 
0F3C    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
0F3F    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
0F42    80 BF 29 02 00            CMP         byte ptr 0x229[BX],0x00 
0F47    74 4F                     JE          L$170 
0F49    3D 79 00                  CMP         AX,0x0079 
0F4C    74 05                     JE          L$165 
0F4E    3D 59 00                  CMP         AX,0x0059 
0F51    75 18                     JNE         L$166 
0F53                          L$165:
0F53    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
0F56    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
0F59    8B 9F 14 02               MOV         BX,word ptr 0x214[BX] 
0F5D    8B 7E AC                  MOV         DI,word ptr -0x54[BP] 
0F60    8E 9D 16 02               MOV         DS,word ptr 0x216[DI] 
0F64    C6 87 18 24 00            MOV         byte ptr 0x2418[BX],0x00 
0F69    EB B9                     JMP         L$164 
0F6B                          L$166:
0F6B    3D 6E 00                  CMP         AX,0x006e 
0F6E    74 05                     JE          L$167 
0F70    3D 4E 00                  CMP         AX,0x004e 
0F73    75 18                     JNE         L$168 
0F75                          L$167:
0F75    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
0F78    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
0F7B    C6 87 29 02 00            MOV         byte ptr 0x229[BX],0x00 
0F80    31 DB                     XOR         BX,BX 
0F82    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
0F85    8C DA                     MOV         DX,DS 
0F87    0E                        PUSH        CS 
0F88    E8 00 00                  CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
0F8B    EB 97                     JMP         L$164 
0F8D                          L$168:
0F8D    31 C0                     XOR         AX,AX 
0F8F    50                        PUSH        AX 
0F90    BB 0C 01                  MOV         BX,offset L$555 
0F93    EB 83                     JMP         L$162 
0F95                          L$169:
0F95    E9 06 02                  JMP         L$199 
0F98                          L$170:
0F98    3D 00 39                  CMP         AX,0x3900 
0F9B    75 11                     JNE         L$171 
0F9D    80 7E 7C 00               CMP         byte ptr 0x7c[BP],0x00 
0FA1    74 81                     JE          L$164 
0FA3    89 D8                     MOV         AX,BX 
0FA5    8C DA                     MOV         DX,DS 
0FA7    0E                        PUSH        CS 
0FA8    E8 00 00                  CALL        void far AppInterface::OpenContextMenuForKeyboard() 
0FAB    E9 76 FF                  JMP         L$164 
0FAE                          L$171:
0FAE    8B 9F 18 02               MOV         BX,word ptr 0x218[BX] 
0FB2    8B 7E AC                  MOV         DI,word ptr -0x54[BP] 
0FB5    8B 85 1A 02               MOV         AX,word ptr 0x21a[DI] 
0FB9    85 C0                     TEST        AX,AX 
0FBB    75 04                     JNE         L$172 
0FBD    85 DB                     TEST        BX,BX 
0FBF    74 72                     JE          L$174 
0FC1                          L$172:
0FC1    89 FB                     MOV         BX,DI 
0FC3    8B 9F 18 02               MOV         BX,word ptr 0x218[BX] 
0FC7    8E D8                     MOV         DS,AX 
0FC9    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
0FCC    24 7F                     AND         AL,0x7f 
0FCE    34 C0                     XOR         AL,0xc0 
0FD0    04 40                     ADD         AL,0x40 
0FD2    98                        CBW         
0FD3    89 C3                     MOV         BX,AX 
0FD5    D1 E3                     SHL         BX,0x01 
0FD7    D1 E3                     SHL         BX,0x01 
0FD9    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
0FDE    8B 05                     MOV         AX,word ptr [DI] 
0FE0    89 46 66                  MOV         word ptr 0x66[BP],AX 
0FE3    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
0FE6    89 46 60                  MOV         word ptr 0x60[BP],AX 
0FE9    8E 46 AA                  MOV         ES,word ptr -0x56[BP] 
0FEC    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
0FEF    26 8B 87 14 02            MOV         AX,word ptr ES:0x214[BX] 
0FF4    26 8B 8F 16 02            MOV         CX,word ptr ES:0x216[BX] 
0FF9    89 46 12                  MOV         word ptr 0x12[BP],AX 
0FFC    89 4E 14                  MOV         word ptr 0x14[BP],CX 
0FFF    C6 46 16 03               MOV         byte ptr 0x16[BP],0x03 
1003    89 56 18                  MOV         word ptr 0x18[BP],DX 
1006    31 C0                     XOR         AX,AX 
1008    89 46 1A                  MOV         word ptr 0x1a[BP],AX 
100B    89 46 1C                  MOV         word ptr 0x1c[BP],AX 
100E    8D 56 12                  LEA         DX,0x12[BP] 
1011    16                        PUSH        SS 
1012    52                        PUSH        DX 
1013    26 8B 97 18 02            MOV         DX,word ptr ES:0x218[BX] 
1018    26 8B 8F 1A 02            MOV         CX,word ptr ES:0x21a[BX] 
101D    89 D3                     MOV         BX,DX 
101F    89 F8                     MOV         AX,DI 
1021    8C DA                     MOV         DX,DS 
1023    8E 5E 60                  MOV         DS,word ptr 0x60[BP] 
1026    8B 7E 66                  MOV         DI,word ptr 0x66[BP] 
1029    FF 5D 1C                  CALL        dword ptr 0x1c[DI] 
102C    84 C0                     TEST        AL,AL 
102E    74 03                     JE          L$174 
1030                          L$173:
1030    E9 F1 FE                  JMP         L$164 
1033                          L$174:
1033    8B 46 76                  MOV         AX,word ptr 0x76[BP] 
1036    0E                        PUSH        CS 
1037    07                        POP         ES 
1038    B9 16 00                  MOV         CX,0x0016 
103B    BF 63 02                  MOV         DI,offset L$5 
103E    F2 AF                     REPNE SCASW 
1040    26 8B 45 28               MOV         AX,word ptr ES:0x28[DI] 
1044    FF E0                     JMP         AX 
1046                          L$175:
1046    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
1049    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
104C    C6 87 29 02 01            MOV         byte ptr 0x229[BX],0x01 
1051    31 C0                     XOR         AX,AX 
1053    50                        PUSH        AX 
1054    BB 1F 01                  MOV         BX,offset L$556 
1057    E9 BE FE                  JMP         L$162 
105A                          L$176:
105A    83 EE 08                  SUB         SI,0x0008 
105D    EB D1                     JMP         L$173 
105F                          L$177:
105F    83 C6 08                  ADD         SI,0x0008 
1062    EB CC                     JMP         L$173 
1064                          L$178:
1064    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
1067    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
106A    83 BF 68 02 08            CMP         word ptr 0x268[BX],0x0008 
106F    7C 05                     JL          L$179 
1071    83 AF 68 02 08            SUB         word ptr 0x268[BX],0x0008 
1076                          L$179:
1076    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
1079    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
107C                          L$180:
107C    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
1080    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
1084    05 E0 02                  ADD         AX,0x02e0 
1087    9A 00 00 00 00            CALL        void far PageRenderer::RefreshAll() 
108C    EB A2                     JMP         L$173 
108E                          L$181:
108E    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
1091    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
1094    83 87 68 02 08            ADD         word ptr 0x268[BX],0x0008 
1099    EB E1                     JMP         L$180 
109B                          L$182:
109B    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
109E    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
10A1    8B 87 0A 02               MOV         AX,word ptr 0x20a[BX] 
10A5    2D 18 00                  SUB         AX,0x0018 
10A8    29 C6                     SUB         SI,AX 
10AA    EB 84                     JMP         L$173 
10AC                          L$183:
10AC    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
10AF    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
10B2    8B 87 0A 02               MOV         AX,word ptr 0x20a[BX] 
10B6    2D 18 00                  SUB         AX,0x0018 
10B9    01 C6                     ADD         SI,AX 
10BB    E9 66 FE                  JMP         L$164 
10BE                          L$184:
10BE    31 DB                     XOR         BX,BX 
10C0    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
10C3    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
10C6                          L$185:
10C6    0E                        PUSH        CS 
10C7    E8 00 00                  CALL        void far AppInterface::ScrollAbsolute( int ) 
10CA    E9 57 FE                  JMP         L$164 
10CD                          L$186:
10CD    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
10D0    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
10D3    C5 97 14 02               LDS         DX,dword ptr 0x214[BX] 
10D7    89 D3                     MOV         BX,DX 
10D9    81 C3 E0 02               ADD         BX,0x02e0 
10DD    8B 87 0C 10               MOV         AX,word ptr 0x100c[BX] 
10E1    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
10E4    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
10E7    2B 87 0A 02               SUB         AX,word ptr 0x20a[BX] 
10EB    85 C0                     TEST        AX,AX 
10ED    7F 03                     JG          L$188 
10EF                          L$187:
10EF    E9 32 FE                  JMP         L$164 
10F2                          L$188:
10F2    89 C3                     MOV         BX,AX 
10F4    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
10F7    8C DA                     MOV         DX,DS 
10F9    EB CB                     JMP         L$185 
10FB                          L$189:
10FB    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
10FE    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
1101    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
1105    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
1109    9A 00 00 00 00            CALL        void far App::PreviousPage() 
110E    EB DF                     JMP         L$187 
1110                          L$190:
1110    36 A1 00 00               MOV         AX,word ptr SS:VideoDriver far * far Platform::video 
1114    36 8B 16 02 00            MOV         DX,word ptr SS:VideoDriver far * far Platform::video+0x2 
1119    9A 00 00 00 00            CALL        void far VideoDriver::InvertVideoOutput() 
111E    EB CF                     JMP         L$187 
1120                          L$191:
1120    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
1123    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
1126    8B 17                     MOV         DX,word ptr [BX] 
1128    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
112B    89 D3                     MOV         BX,DX 
112D    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
1130    8C DA                     MOV         DX,DS 
1132    0E                        PUSH        CS 
1133    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
1136    EB B7                     JMP         L$187 
1138                          L$192:
1138    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
113B    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
113E    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
1142    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
1146    9A 00 00 00 00            CALL        void far App::ReloadPage() 
114B    EB A2                     JMP         L$187 
114D                          L$193:
114D    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
1150    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
1153    0E                        PUSH        CS 
1154    E8 00 00                  CALL        void far AppInterface::ToggleStatusAndTitleBar() 
1157    EB 96                     JMP         L$187 
1159                          L$194:
1159    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
115C    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
115F    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
1163    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
1167    9A 00 00 00 00            CALL        void far App::DebugPumpNetwork() 
116C    EB 81                     JMP         L$187 
116E                          L$195:
116E    BB 01 00                  MOV         BX,0x0001 
1171                          L$196:
1171    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
1174    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
1177    0E                        PUSH        CS 
1178    E8 00 00                  CALL        void far AppInterface::CycleNodes( int ) 
117B    E9 A6 FD                  JMP         L$164 
117E                          L$197:
117E    BB FF FF                  MOV         BX,0xffff 
1181    EB EE                     JMP         L$196 
1183                          L$198:
1183    8C D2                     MOV         DX,SS 
1185    8D 46 AE                  LEA         AX,-0x52[BP] 
1188    9A 00 00 00 00            CALL        void far MemoryManager::GenerateMemoryReport( char far * ) 
118D    31 C0                     XOR         AX,AX 
118F    50                        PUSH        AX 
1190    8C D1                     MOV         CX,SS 
1192    8D 5E AE                  LEA         BX,-0x52[BP] 
1195    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
1198    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
119B    E9 82 FD                  JMP         L$163 
119E                          L$199:
119E    85 F6                     TEST        SI,SI 
11A0    74 0C                     JE          L$200 
11A2    89 F3                     MOV         BX,SI 
11A4    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
11A7    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
11AA    0E                        PUSH        CS 
11AB    E8 00 00                  CALL        void far AppInterface::ScrollRelative( int ) 
11AE                          L$200:
11AE    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
11B1    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
11B4    8B 97 10 02               MOV         DX,word ptr 0x210[BX] 
11B8    8B 87 12 02               MOV         AX,word ptr 0x212[BX] 
11BC    85 C0                     TEST        AX,AX 
11BE    75 04                     JNE         L$201 
11C0    85 D2                     TEST        DX,DX 
11C2    74 30                     JE          L$204 
11C4                          L$201:
11C4    36 C5 36 00 00            LDS         SI,dword ptr SS:App far * far App::app 
11C9    8B 9C 32 1F               MOV         BX,word ptr 0x1f32[SI] 
11CD    8B 94 34 1F               MOV         DX,word ptr 0x1f34[SI] 
11D1                          L$202:
11D1    85 D2                     TEST        DX,DX 
11D3    75 04                     JNE         L$203 
11D5    85 DB                     TEST        BX,BX 
11D7    74 1D                     JE          L$205 
11D9                          L$203:
11D9    8E DA                     MOV         DS,DX 
11DB    8D 77 07                  LEA         SI,0x7[BX] 
11DE    83 3C 00                  CMP         word ptr [SI],0x0000 
11E1    75 13                     JNE         L$205 
11E3    83 7C 02 00               CMP         word ptr 0x2[SI],0x0000 
11E7    75 0D                     JNE         L$205 
11E9    89 D8                     MOV         AX,BX 
11EB    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
11F0    89 C3                     MOV         BX,AX 
11F2    EB DD                     JMP         L$202 
11F4                          L$204:
11F4    EB 5F                     JMP         L$208 
11F6                          L$205:
11F6    85 D2                     TEST        DX,DX 
11F8    75 04                     JNE         L$206 
11FA    85 DB                     TEST        BX,BX 
11FC    74 57                     JE          L$208 
11FE                          L$206:
11FE    8E DA                     MOV         DS,DX 
1200    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
1203    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
1206    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
1209    8B 9F 14 02               MOV         BX,word ptr 0x214[BX] 
120D    8B 76 AC                  MOV         SI,word ptr -0x54[BP] 
1210    8E 9C 16 02               MOV         DS,word ptr 0x216[SI] 
1214    80 7F 40 00               CMP         byte ptr 0x40[BX],0x00 
1218    75 1D                     JNE         L$207 
121A    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
121D    89 F3                     MOV         BX,SI 
121F    8B 8F 0A 02               MOV         CX,word ptr 0x20a[BX] 
1223    01 C1                     ADD         CX,AX 
1225    C5 97 14 02               LDS         DX,dword ptr 0x214[BX] 
1229    89 D3                     MOV         BX,DX 
122B    81 C3 E0 02               ADD         BX,0x02e0 
122F    8B 97 0C 10               MOV         DX,word ptr 0x100c[BX] 
1233    39 D1                     CMP         CX,DX 
1235    7D 1E                     JGE         L$208 
1237                          L$207:
1237    89 C3                     MOV         BX,AX 
1239    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
123C    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
123F    0E                        PUSH        CS 
1240    E8 00 00                  CALL        void far AppInterface::ScrollAbsolute( int ) 
1243    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
1246    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
1249    C7 87 10 02 00 00         MOV         word ptr 0x210[BX],0x0000 
124F    C7 87 12 02 00 00         MOV         word ptr 0x212[BX],0x0000 
1255                          L$208:
1255    8D A6 80 00               LEA         SP,0x80[BP] 
1259    E9 AD 29                  JMP         L$539 

Routine Size: 4003 bytes,    Routine Base: Interface_TEXT + 02B9

125C                          char const far * far AppInterface::GetContextName( Node far *, bool ):
125C    56                        PUSH        SI 
125D    55                        PUSH        BP 
125E    89 E5                     MOV         BP,SP 
1260    89 C6                     MOV         SI,AX 
1262    8E DA                     MOV         DS,DX 
1264    85 C9                     TEST        CX,CX 
1266    75 18                     JNE         L$211 
1268    85 DB                     TEST        BX,BX 
126A    75 14                     JNE         L$211 
126C    80 7E 08 00               CMP         byte ptr 0x8[BP],0x00 
1270    74 05                     JE          L$209 
1272    B8 32 01                  MOV         AX,offset L$557 
1275    EB 03                     JMP         L$210 
1277                          L$209:
1277    B8 37 01                  MOV         AX,offset L$558 
127A                          L$210:
127A    BA 00 00                  MOV         DX,Interface_DATA2 
127D    E9 E9 00                  JMP         L$230 
1280                          L$211:
1280    8B 04                     MOV         AX,word ptr [SI] 
1282    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
1285    39 D1                     CMP         CX,DX 
1287    75 09                     JNE         L$212 
1289    39 C3                     CMP         BX,AX 
128B    75 05                     JNE         L$212 
128D    B8 3E 01                  MOV         AX,offset L$559 
1290    EB E8                     JMP         L$210 
1292                          L$212:
1292    8B 84 60 02               MOV         AX,word ptr 0x260[SI] 
1296    8B 94 62 02               MOV         DX,word ptr 0x262[SI] 
129A    39 D1                     CMP         CX,DX 
129C    75 09                     JNE         L$213 
129E    39 C3                     CMP         BX,AX 
12A0    75 05                     JNE         L$213 
12A2    B8 4A 01                  MOV         AX,offset L$560 
12A5    EB D3                     JMP         L$210 
12A7                          L$213:
12A7    8B 94 58 02               MOV         DX,word ptr 0x258[SI] 
12AB    8B 84 5A 02               MOV         AX,word ptr 0x25a[SI] 
12AF    39 C1                     CMP         CX,AX 
12B1    75 09                     JNE         L$214 
12B3    39 D3                     CMP         BX,DX 
12B5    75 05                     JNE         L$214 
12B7    B8 55 01                  MOV         AX,offset L$561 
12BA    EB BE                     JMP         L$210 
12BC                          L$214:
12BC    8B 94 5C 02               MOV         DX,word ptr 0x25c[SI] 
12C0    8B 84 5E 02               MOV         AX,word ptr 0x25e[SI] 
12C4    39 C1                     CMP         CX,AX 
12C6    75 09                     JNE         L$215 
12C8    39 D3                     CMP         BX,DX 
12CA    75 05                     JNE         L$215 
12CC    B8 61 01                  MOV         AX,offset L$562 
12CF    EB A9                     JMP         L$210 
12D1                          L$215:
12D1    8B 94 64 02               MOV         DX,word ptr 0x264[SI] 
12D5    8B 84 66 02               MOV         AX,word ptr 0x266[SI] 
12D9    39 C1                     CMP         CX,AX 
12DB    75 41                     JNE         L$225 
12DD    39 D3                     CMP         BX,DX 
12DF    75 3D                     JNE         L$225 
12E1    B8 70 01                  MOV         AX,offset L$563 
12E4    EB 94                     JMP         L$210 
12E6                          L$216:
12E6    B8 7B 01                  MOV         AX,offset L$564 
12E9    EB 8F                     JMP         L$210 
12EB                          L$217:
12EB    B8 80 01                  MOV         AX,offset L$565 
12EE    EB 8A                     JMP         L$210 
12F0                          L$218:
12F0    89 F0                     MOV         AX,SI 
12F2    8C DA                     MOV         DX,DS 
12F4    0E                        PUSH        CS 
12F5    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
12F8    84 C0                     TEST        AL,AL 
12FA    74 05                     JE          L$219 
12FC    B8 86 01                  MOV         AX,offset L$566 
12FF    EB 03                     JMP         L$220 
1301                          L$219:
1301    B8 92 01                  MOV         AX,offset L$567 
1304                          L$220:
1304    BA 00 00                  MOV         DX,Interface_DATA2 
1307    E9 5F 00                  JMP         L$230 
130A                          L$221:
130A    B8 9D 01                  MOV         AX,offset L$568 
130D    EB F5                     JMP         L$220 
130F                          L$222:
130F    B8 A4 01                  MOV         AX,offset L$569 
1312    EB F0                     JMP         L$220 
1314                          L$223:
1314    B8 AB 01                  MOV         AX,offset L$570 
1317    EB EB                     JMP         L$220 
1319                          L$224:
1319    B8 B4 01                  MOV         AX,offset L$571 
131C    EB E6                     JMP         L$220 
131E                          L$225:
131E    8E C1                     MOV         ES,CX 
1320    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
1324    24 7F                     AND         AL,0x7f 
1326    34 C0                     XOR         AL,0xc0 
1328    04 40                     ADD         AL,0x40 
132A    3C 06                     CMP         AL,0x06 
132C    72 18                     JB          L$227 
132E    76 B6                     JBE         L$216 
1330    3C 09                     CMP         AL,0x09 
1332    72 0C                     JB          L$226 
1334    76 BA                     JBE         L$218 
1336    3C 14                     CMP         AL,0x14 
1338    74 DA                     JE          L$223 
133A    3C 10                     CMP         AL,0x10 
133C    74 D1                     JE          L$222 
133E    EB 12                     JMP         L$228 
1340                          L$226:
1340    3C 08                     CMP         AL,0x08 
1342    74 C6                     JE          L$221 
1344    EB 0C                     JMP         L$228 
1346                          L$227:
1346    3C 03                     CMP         AL,0x03 
1348    74 A1                     JE          L$217 
134A    3C 02                     CMP         AL,0x02 
134C    74 CB                     JE          L$224 
134E    3C 01                     CMP         AL,0x01 
1350    74 C7                     JE          L$224 
1352                          L$228:
1352    89 F0                     MOV         AX,SI 
1354    8C DA                     MOV         DX,DS 
1356    0E                        PUSH        CS 
1357    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
135A    84 C0                     TEST        AL,AL 
135C    74 05                     JE          L$229 
135E    B8 B9 01                  MOV         AX,offset L$572 
1361    EB A1                     JMP         L$220 
1363                          L$229:
1363    B8 C3 01                  MOV         AX,offset L$573 
1366    BA 00 00                  MOV         DX,Interface_DATA2 
1369                          L$230:
1369    5D                        POP         BP 
136A                          L$231:
136A    5E                        POP         SI 
136B    CA 02 00                  RETF        0x0002 
136E                          int far BuildContextMenuRows( char const far * far * ):
136E    53                        PUSH        BX 
136F    51                        PUSH        CX 
1370    56                        PUSH        SI 
1371    89 C3                     MOV         BX,AX 
1373    8E DA                     MOV         DS,DX 
1375    C7 07 C8 01               MOV         word ptr [BX],offset L$574 
1379    C7 47 02 00 00            MOV         word ptr 0x2[BX],Interface_DATA2 
137E    8D 77 04                  LEA         SI,0x4[BX] 
1381    C7 04 D0 01               MOV         word ptr [SI],offset L$575 
1385    C7 44 02 00 00            MOV         word ptr 0x2[SI],Interface_DATA2 
138A    B8 03 00                  MOV         AX,0x0003 
138D    8D 77 08                  LEA         SI,0x8[BX] 
1390    C7 04 DB 01               MOV         word ptr [SI],offset L$576 
1394    C7 44 02 00 00            MOV         word ptr 0x2[SI],Interface_DATA2 
1399    36 8A 16 00 00            MOV         DL,byte ptr SS:AppConfig far App::config 
139E    80 E2 01                  AND         DL,0x01 
13A1    74 05                     JE          L$232 
13A3    BA E4 01                  MOV         DX,offset L$577 
13A6    EB 03                     JMP         L$233 
13A8                          L$232:
13A8    BA EF 01                  MOV         DX,offset L$578 
13AB                          L$233:
13AB    B9 00 00                  MOV         CX,Interface_DATA2 
13AE    89 C6                     MOV         SI,AX 
13B0    D1 E6                     SHL         SI,0x01 
13B2    D1 E6                     SHL         SI,0x01 
13B4    40                        INC         AX 
13B5    01 DE                     ADD         SI,BX 
13B7    89 14                     MOV         word ptr [SI],DX 
13B9    89 4C 02                  MOV         word ptr 0x2[SI],CX 
13BC    36 8A 16 00 00            MOV         DL,byte ptr SS:AppConfig far App::config 
13C1    80 E2 01                  AND         DL,0x01 
13C4    74 4E                     JE          L$238 
13C6    B1 03                     MOV         CL,0x03 
13C8    36 8A 16 01 00            MOV         DL,byte ptr SS:AppConfig far App::config+0x1 
13CD    D2 EA                     SHR         DL,CL 
13CF    80 E2 01                  AND         DL,0x01 
13D2    74 05                     JE          L$234 
13D4    B9 FB 01                  MOV         CX,offset L$579 
13D7    EB 03                     JMP         L$235 
13D9                          L$234:
13D9    B9 04 02                  MOV         CX,offset L$580 
13DC                          L$235:
13DC    BA 00 00                  MOV         DX,Interface_DATA2 
13DF    89 C6                     MOV         SI,AX 
13E1    D1 E6                     SHL         SI,0x01 
13E3    D1 E6                     SHL         SI,0x01 
13E5    40                        INC         AX 
13E6    01 DE                     ADD         SI,BX 
13E8    89 0C                     MOV         word ptr [SI],CX 
13EA    89 54 02                  MOV         word ptr 0x2[SI],DX 
13ED    B1 04                     MOV         CL,0x04 
13EF    36 8A 16 01 00            MOV         DL,byte ptr SS:AppConfig far App::config+0x1 
13F4    D2 EA                     SHR         DL,CL 
13F6    80 E2 01                  AND         DL,0x01 
13F9    74 05                     JE          L$236 
13FB    BA 0E 02                  MOV         DX,offset L$581 
13FE    EB 03                     JMP         L$237 
1400                          L$236:
1400    BA 1D 02                  MOV         DX,offset L$582 
1403                          L$237:
1403    B9 00 00                  MOV         CX,Interface_DATA2 
1406    89 C6                     MOV         SI,AX 
1408    D1 E6                     SHL         SI,0x01 
140A    D1 E6                     SHL         SI,0x01 
140C    40                        INC         AX 
140D    01 F3                     ADD         BX,SI 
140F    89 17                     MOV         word ptr [BX],DX 
1411    89 4F 02                  MOV         word ptr 0x2[BX],CX 
1414                          L$238:
1414    5E                        POP         SI 
1415    59                        POP         CX 
1416    5B                        POP         BX 
1417    C3                        RET         
1418                          int far GetContextMenuActionCount():
1418    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
141C    24 01                     AND         AL,0x01 
141E    74 04                     JE          L$239 
1420    B8 06 00                  MOV         AX,0x0006 
1423    C3                        RET         
1424                          L$239:
1424    B8 04 00                  MOV         AX,0x0004 
1427    C3                        RET         

Routine Size: 460 bytes,    Routine Base: Interface_TEXT + 125C

1428                          void far AppInterface::OpenContextMenu( int, int, Node far *, bool ):
1428    56                        PUSH        SI 
1429    57                        PUSH        DI 
142A    55                        PUSH        BP 
142B    89 E5                     MOV         BP,SP 
142D    83 EC 28                  SUB         SP,0x0028 
1430    89 C6                     MOV         SI,AX 
1432    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1435    89 5E F4                  MOV         word ptr -0xc[BP],BX 
1438    89 4E F6                  MOV         word ptr -0xa[BP],CX 
143B    8E DA                     MOV         DS,DX 
143D    80 BC 28 02 00            CMP         byte ptr 0x228[SI],0x00 
1442    74 07                     JE          L$240 
1444    BB 01 00                  MOV         BX,0x0001 
1447    0E                        PUSH        CS 
1448    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
144B                          L$240:
144B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
144E    8B 84 18 02               MOV         AX,word ptr 0x218[SI] 
1452    8B 94 1A 02               MOV         DX,word ptr 0x21a[SI] 
1456    85 D2                     TEST        DX,DX 
1458    75 04                     JNE         L$241 
145A    85 C0                     TEST        AX,AX 
145C    74 1E                     JE          L$242 
145E                          L$241:
145E    89 C3                     MOV         BX,AX 
1460    8E DA                     MOV         DS,DX 
1462    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
1465    24 7F                     AND         AL,0x7f 
1467    34 C0                     XOR         AL,0xc0 
1469    04 40                     ADD         AL,0x40 
146B    3C 10                     CMP         AL,0x10 
146D    75 0D                     JNE         L$242 
146F    31 DB                     XOR         BX,BX 
1471    31 C9                     XOR         CX,CX 
1473    89 F0                     MOV         AX,SI 
1475    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1478    0E                        PUSH        CS 
1479    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
147C                          L$242:
147C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
147F    C6 84 28 02 01            MOV         byte ptr 0x228[SI],0x01 
1484    C7 84 32 02 00 00         MOV         word ptr 0x232[SI],0x0000 
148A    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
148D    89 84 34 02               MOV         word ptr 0x234[SI],AX 
1491    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
1494    89 84 36 02               MOV         word ptr 0x236[SI],AX 
1498    B8 18 00                  MOV         AX,0x0018 
149B    50                        PUSH        AX 
149C    8A 46 0E                  MOV         AL,byte ptr 0xe[BP] 
149F    84 C0                     TEST        AL,AL 
14A1    74 02                     JE          L$243 
14A3    B0 01                     MOV         AL,0x01 
14A5                          L$243:
14A5    30 E4                     XOR         AH,AH 
14A7    50                        PUSH        AX 
14A8    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
14AB    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
14AE    89 F0                     MOV         AX,SI 
14B0    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
14B3    0E                        PUSH        CS 
14B4    E8 00 00                  CALL        char const far * far AppInterface::GetContextName( Node far *, bool ) 
14B7    8D BC 38 02               LEA         DI,0x238[SI] 
14BB    89 C3                     MOV         BX,AX 
14BD    89 D1                     MOV         CX,DX 
14BF    89 F8                     MOV         AX,DI 
14C1    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
14C4    9A 00 00 00 00            CALL        strncpy_ 
14C9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
14CC    C6 84 4F 02 00            MOV         byte ptr 0x24f[SI],0x00 
14D1    31 C9                     XOR         CX,CX 
14D3    BB 01 00                  MOV         BX,0x0001 
14D6    B8 00 00                  MOV         AX,offset DataPack far Assets 
14D9    8C D2                     MOV         DX,SS 
14DB    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
14E0    89 46 F8                  MOV         word ptr -0x8[BP],AX 
14E3    89 56 F2                  MOV         word ptr -0xe[BP],DX 
14E6    8C D2                     MOV         DX,SS 
14E8    8D 46 D8                  LEA         AX,-0x28[BP] 
14EB    E8 00 00                  CALL        int far BuildContextMenuRows( char const far * far * ) 
14EE    89 46 F0                  MOV         word ptr -0x10[BP],AX 
14F1    31 C0                     XOR         AX,AX 
14F3    89 46 FC                  MOV         word ptr -0x4[BP],AX 
14F6    89 46 FA                  MOV         word ptr -0x6[BP],AX 
14F9    EB 03                     JMP         L$245 
14FB                          L$244:
14FB    FF 46 FA                  INC         word ptr -0x6[BP] 
14FE                          L$245:
14FE    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1501    3B 46 F0                  CMP         AX,word ptr -0x10[BP] 
1504    7D 25                     JGE         L$246 
1506    31 C0                     XOR         AX,AX 
1508    50                        PUSH        AX 
1509    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
150C    D1 E7                     SHL         DI,0x01 
150E    D1 E7                     SHL         DI,0x01 
1510    8B 5B D8                  MOV         BX,word ptr -0x28[BP+DI] 
1513    8B 4B DA                  MOV         CX,word ptr -0x26[BP+DI] 
1516    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1519    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
151C    9A 00 00 00 00            CALL        int far Font::CalculateWidth( char const far *, FontStyle::Type ) 
1521    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
1524    7E D5                     JLE         L$244 
1526    89 46 FC                  MOV         word ptr -0x4[BP],AX 
1529    EB D0                     JMP         L$244 
152B                          L$246:
152B    83 46 FC 08               ADD         word ptr -0x4[BP],0x0008 
152F    83 7E FC 50               CMP         word ptr -0x4[BP],0x0050 
1533    7D 05                     JGE         L$247 
1535    C7 46 FC 50 00            MOV         word ptr -0x4[BP],0x0050 
153A                          L$247:
153A    C5 46 FC                  LDS         AX,dword ptr -0x4[BP] 
153D    89 84 2E 02               MOV         word ptr 0x22e[SI],AX 
1541    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
1544    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
1547    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
154B    30 E4                     XOR         AH,AH 
154D    F7 6E F0                  IMUL        word ptr -0x10[BP] 
1550    40                        INC         AX 
1551    40                        INC         AX 
1552    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1555    89 84 30 02               MOV         word ptr 0x230[SI],AX 
1559    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
155C    89 84 2A 02               MOV         word ptr 0x22a[SI],AX 
1560    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1563    89 84 2C 02               MOV         word ptr 0x22c[SI],AX 
1567    8B 84 2A 02               MOV         AX,word ptr 0x22a[SI] 
156B    03 84 2E 02               ADD         AX,word ptr 0x22e[SI] 
156F    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
1574    3B 07                     CMP         AX,word ptr [BX] 
1576    7E 0D                     JLE         L$248 
1578    8B 07                     MOV         AX,word ptr [BX] 
157A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
157D    2B 84 2E 02               SUB         AX,word ptr 0x22e[SI] 
1581    89 84 2A 02               MOV         word ptr 0x22a[SI],AX 
1585                          L$248:
1585    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1588    8B 84 2C 02               MOV         AX,word ptr 0x22c[SI] 
158C    03 84 30 02               ADD         AX,word ptr 0x230[SI] 
1590    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
1595    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
1598    7E 0E                     JLE         L$249 
159A    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
159D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
15A0    2B 84 30 02               SUB         AX,word ptr 0x230[SI] 
15A4    89 84 2C 02               MOV         word ptr 0x22c[SI],AX 
15A8                          L$249:
15A8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
15AB    83 BC 2A 02 00            CMP         word ptr 0x22a[SI],0x0000 
15B0    7D 06                     JGE         L$250 
15B2    C7 84 2A 02 00 00         MOV         word ptr 0x22a[SI],0x0000 
15B8                          L$250:
15B8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
15BB    83 BC 2C 02 00            CMP         word ptr 0x22c[SI],0x0000 
15C0    7D 06                     JGE         L$251 
15C2    C7 84 2C 02 00 00         MOV         word ptr 0x22c[SI],0x0000 
15C8                          L$251:
15C8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
15CB    C5 9C 54 02               LDS         BX,dword ptr 0x254[SI] 
15CF    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
15D2    03 47 09                  ADD         AX,word ptr 0x9[BX] 
15D5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
15D8    3B 84 2C 02               CMP         AX,word ptr 0x22c[SI] 
15DC    7E 04                     JLE         L$252 
15DE    89 84 2C 02               MOV         word ptr 0x22c[SI],AX 
15E2                          L$252:
15E2    31 C0                     XOR         AX,AX 
15E4    50                        PUSH        AX 
15E5    8D 9C 38 02               LEA         BX,0x238[SI] 
15E9    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
15EC    89 F0                     MOV         AX,SI 
15EE    89 CA                     MOV         DX,CX 
15F0    0E                        PUSH        CS 
15F1    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
15F4    89 F0                     MOV         AX,SI 
15F6    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
15F9    0E                        PUSH        CS 
15FA    E8 00 00                  CALL        void far AppInterface::DrawContextMenu() 
15FD    89 EC                     MOV         SP,BP 
15FF    5D                        POP         BP 
1600    5F                        POP         DI 
1601    5E                        POP         SI 
1602    CA 06 00                  RETF        0x0006 

Routine Size: 477 bytes,    Routine Base: Interface_TEXT + 1428

1605                          void far AppInterface::OpenContextMenuForKeyboard():
1605    53                        PUSH        BX 
1606    51                        PUSH        CX 
1607    56                        PUSH        SI 
1608    57                        PUSH        DI 
1609    55                        PUSH        BP 
160A    89 E5                     MOV         BP,SP 
160C    83 EC 10                  SUB         SP,0x0010 
160F    89 C6                     MOV         SI,AX 
1611    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1614    8E DA                     MOV         DS,DX 
1616    8B 84 18 02               MOV         AX,word ptr 0x218[SI] 
161A    8B 94 1A 02               MOV         DX,word ptr 0x21a[SI] 
161E    85 D2                     TEST        DX,DX 
1620    75 04                     JNE         L$253 
1622    85 C0                     TEST        AX,AX 
1624    74 06                     JE          L$254 
1626                          L$253:
1626    89 C3                     MOV         BX,AX 
1628    89 D1                     MOV         CX,DX 
162A    EB 08                     JMP         L$255 
162C                          L$254:
162C    8B 9C 1C 02               MOV         BX,word ptr 0x21c[SI] 
1630    8B 8C 1E 02               MOV         CX,word ptr 0x21e[SI] 
1634                          L$255:
1634    89 5E F8                  MOV         word ptr -0x8[BP],BX 
1637    89 CF                     MOV         DI,CX 
1639    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
163D    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1640    8B 84 08 02               MOV         AX,word ptr 0x208[SI] 
1644    99                        CWD         
1645    2B C2                     SUB         AX,DX 
1647    D1 F8                     SAR         AX,0x01 
1649    03 84 04 02               ADD         AX,word ptr 0x204[SI] 
164D    8B 94 06 02               MOV         DX,word ptr 0x206[SI] 
1651    83 C2 08                  ADD         DX,0x0008 
1654    85 C9                     TEST        CX,CX 
1656    75 04                     JNE         L$256 
1658    85 DB                     TEST        BX,BX 
165A    74 54                     JE          L$259 
165C                          L$256:
165C    89 F0                     MOV         AX,SI 
165E    8C DA                     MOV         DX,DS 
1660    0E                        PUSH        CS 
1661    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
1664    84 C0                     TEST        AL,AL 
1666    75 06                     JNE         L$257 
1668    C6 46 FC 01               MOV         byte ptr -0x4[BP],0x01 
166C    EB 04                     JMP         L$258 
166E                          L$257:
166E    C6 46 FC 00               MOV         byte ptr -0x4[BP],0x00 
1672                          L$258:
1672    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1675    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
1678    8C D1                     MOV         CX,SS 
167A    8D 5E F0                  LEA         BX,-0x10[BP] 
167D    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1680    89 FA                     MOV         DX,DI 
1682    9A 00 00 00 00            CALL        void far Node::CalculateEncapsulatingRect( Rect far & ) 
1687    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
168A    40                        INC         AX 
168B    40                        INC         AX 
168C    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
168F    03 56 F6                  ADD         DX,word ptr -0xa[BP] 
1692    42                        INC         DX 
1693    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
1697    74 17                     JE          L$259 
1699    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
169C    8B 9C 04 02               MOV         BX,word ptr 0x204[SI] 
16A0    2B 9C 68 02               SUB         BX,word ptr 0x268[SI] 
16A4    01 D8                     ADD         AX,BX 
16A6    8B 9C 06 02               MOV         BX,word ptr 0x206[SI] 
16AA    2B 9C 6A 02               SUB         BX,word ptr 0x26a[SI] 
16AE    01 DA                     ADD         DX,BX 
16B0                          L$259:
16B0    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
16B4    74 04                     JE          L$260 
16B6    B3 01                     MOV         BL,0x01 
16B8    EB 02                     JMP         L$261 
16BA                          L$260:
16BA    30 DB                     XOR         BL,BL 
16BC                          L$261:
16BC    30 FF                     XOR         BH,BH 
16BE    53                        PUSH        BX 
16BF    57                        PUSH        DI 
16C0    FF 76 F8                  PUSH        word ptr -0x8[BP] 
16C3    89 D1                     MOV         CX,DX 
16C5    89 C3                     MOV         BX,AX 
16C7    89 F0                     MOV         AX,SI 
16C9    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
16CC    0E                        PUSH        CS 
16CD    E8 00 00                  CALL        void far AppInterface::OpenContextMenu( int, int, Node far *, bool ) 
16D0    E9 34 25                  JMP         L$538 

Routine Size: 206 bytes,    Routine Base: Interface_TEXT + 1605

16D3                          void far AppInterface::CloseContextMenu( bool ):
16D3    56                        PUSH        SI 
16D4    89 C6                     MOV         SI,AX 
16D6    8E DA                     MOV         DS,DX 
16D8    80 BC 28 02 00            CMP         byte ptr 0x228[SI],0x00 
16DD    74 19                     JE          L$262 
16DF    C6 84 28 02 00            MOV         byte ptr 0x228[SI],0x00 
16E4    C7 84 34 02 00 00         MOV         word ptr 0x234[SI],0x0000 
16EA    C7 84 36 02 00 00         MOV         word ptr 0x236[SI],0x0000 
16F0    84 DB                     TEST        BL,BL 
16F2    74 04                     JE          L$262 
16F4    0E                        PUSH        CS 
16F5    E8 00 00                  CALL        void far AppInterface::RedrawAfterContextMenu() 
16F8                          L$262:
16F8    5E                        POP         SI 
16F9    CB                        RETF        

Routine Size: 39 bytes,    Routine Base: Interface_TEXT + 16D3

16FA                          void far AppInterface::RedrawAfterContextMenu():
16FA    53                        PUSH        BX 
16FB    51                        PUSH        CX 
16FC    56                        PUSH        SI 
16FD    57                        PUSH        DI 
16FE    55                        PUSH        BP 
16FF    89 E5                     MOV         BP,SP 
1701    83 EC 12                  SUB         SP,0x0012 
1704    89 C6                     MOV         SI,AX 
1706    89 56 FC                  MOV         word ptr -0x4[BP],DX 
1709    8E DA                     MOV         DS,DX 
170B    8B BC 2A 02               MOV         DI,word ptr 0x22a[SI] 
170F    8B 84 2C 02               MOV         AX,word ptr 0x22c[SI] 
1713    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1716    8B 84 2E 02               MOV         AX,word ptr 0x22e[SI] 
171A    01 F8                     ADD         AX,DI 
171C    89 46 FA                  MOV         word ptr -0x6[BP],AX 
171F    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1722    03 84 30 02               ADD         AX,word ptr 0x230[SI] 
1726    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1729    3B 7E FA                  CMP         DI,word ptr -0x6[BP] 
172C    7C 03                     JL          L$264 
172E                          L$263:
172E    E9 D6 24                  JMP         L$538 
1731                          L$264:
1731    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
1734    7E F8                     JLE         L$263 
1736    85 FF                     TEST        DI,DI 
1738    7D 02                     JGE         L$265 
173A    31 FF                     XOR         DI,DI 
173C                          L$265:
173C    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
1740    7D 05                     JGE         L$266 
1742    C7 46 F8 00 00            MOV         word ptr -0x8[BP],0x0000 
1747                          L$266:
1747    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
174C    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
174F    3B 07                     CMP         AX,word ptr [BX] 
1751    7E 05                     JLE         L$267 
1753    8B 07                     MOV         AX,word ptr [BX] 
1755    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1758                          L$267:
1758    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
175D    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1760    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
1763    7E 06                     JLE         L$268 
1765    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1768    89 46 F6                  MOV         word ptr -0xa[BP],AX 
176B                          L$268:
176B    3B 7E FA                  CMP         DI,word ptr -0x6[BP] 
176E    7D BE                     JGE         L$263 
1770    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1773    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
1776    7E B6                     JLE         L$263 
1778    89 7E EE                  MOV         word ptr -0x12[BP],DI 
177B    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
177E    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1781    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1784    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1787    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
178A    89 46 F4                  MOV         word ptr -0xc[BP],AX 
178D    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1790    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
1794    39 C7                     CMP         DI,AX 
1796    7D 03                     JGE         L$269 
1798    89 46 EE                  MOV         word ptr -0x12[BP],AX 
179B                          L$269:
179B    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
179E    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
17A1    3B 84 06 02               CMP         AX,word ptr 0x206[SI] 
17A5    7D 07                     JGE         L$270 
17A7    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
17AB    89 46 F2                  MOV         word ptr -0xe[BP],AX 
17AE                          L$270:
17AE    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
17B1    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
17B5    03 84 08 02               ADD         AX,word ptr 0x208[SI] 
17B9    3B 46 F0                  CMP         AX,word ptr -0x10[BP] 
17BC    7D 03                     JGE         L$271 
17BE    89 46 F0                  MOV         word ptr -0x10[BP],AX 
17C1                          L$271:
17C1    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
17C4    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
17C8    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
17CC    3B 46 F4                  CMP         AX,word ptr -0xc[BP] 
17CF    7D 03                     JGE         L$272 
17D1    89 46 F4                  MOV         word ptr -0xc[BP],AX 
17D4                          L$272:
17D4    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
17D7    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
17DA    7E 0C                     JLE         L$273 
17DC    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
17DF    3B 46 F2                  CMP         AX,word ptr -0xe[BP] 
17E2    7E 04                     JLE         L$273 
17E4    B0 01                     MOV         AL,0x01 
17E6    EB 02                     JMP         L$274 
17E8                          L$273:
17E8    30 C0                     XOR         AL,AL 
17EA                          L$274:
17EA    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
17ED    84 C0                     TEST        AL,AL 
17EF    74 1F                     JE          L$275 
17F1    FF 76 F4                  PUSH        word ptr -0xc[BP] 
17F4    FF 76 F0                  PUSH        word ptr -0x10[BP] 
17F7    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
17FA    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
17FE    8B 94 16 02               MOV         DX,word ptr 0x216[SI] 
1802    05 E0 02                  ADD         AX,0x02e0 
1805    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
1808    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
180B    9A 00 00 00 00            CALL        void far PageRenderer::MarkScreenRegionDirty( int, int, int, int ) 
1810                          L$275:
1810    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
1814    75 0D                     JNE         L$276 
1816    FF 76 F6                  PUSH        word ptr -0xa[BP] 
1819    FF 76 FA                  PUSH        word ptr -0x6[BP] 
181C    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
181F    89 FB                     MOV         BX,DI 
1821    EB 62                     JMP         L$280 
1823                          L$276:
1823    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1826    3B 46 F2                  CMP         AX,word ptr -0xe[BP] 
1829    7D 13                     JGE         L$277 
182B    FF 76 F2                  PUSH        word ptr -0xe[BP] 
182E    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1831    89 C1                     MOV         CX,AX 
1833    89 FB                     MOV         BX,DI 
1835    89 F0                     MOV         AX,SI 
1837    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
183A    0E                        PUSH        CS 
183B    E8 00 00                  CALL        void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ) 
183E                          L$277:
183E    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1841    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
1844    7D 13                     JGE         L$278 
1846    FF 76 F6                  PUSH        word ptr -0xa[BP] 
1849    FF 76 FA                  PUSH        word ptr -0x6[BP] 
184C    89 C1                     MOV         CX,AX 
184E    89 FB                     MOV         BX,DI 
1850    89 F0                     MOV         AX,SI 
1852    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1855    0E                        PUSH        CS 
1856    E8 00 00                  CALL        void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ) 
1859                          L$278:
1859    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
185C    39 C7                     CMP         DI,AX 
185E    7D 12                     JGE         L$279 
1860    FF 76 F4                  PUSH        word ptr -0xc[BP] 
1863    50                        PUSH        AX 
1864    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
1867    89 FB                     MOV         BX,DI 
1869    89 F0                     MOV         AX,SI 
186B    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
186E    0E                        PUSH        CS 
186F    E8 00 00                  CALL        void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ) 
1872                          L$279:
1872    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1875    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
1878    7D 14                     JGE         L$281 
187A    FF 76 F4                  PUSH        word ptr -0xc[BP] 
187D    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1880    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
1883    89 C3                     MOV         BX,AX 
1885                          L$280:
1885    89 F0                     MOV         AX,SI 
1887    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
188A    0E                        PUSH        CS 
188B    E8 00 00                  CALL        void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ) 
188E                          L$281:
188E    E9 76 23                  JMP         L$538 

Routine Size: 407 bytes,    Routine Base: Interface_TEXT + 16FA

1891                          void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ):
1891    56                        PUSH        SI 
1892    57                        PUSH        DI 
1893    55                        PUSH        BP 
1894    89 E5                     MOV         BP,SP 
1896    83 EC 10                  SUB         SP,0x0010 
1899    50                        PUSH        AX 
189A    52                        PUSH        DX 
189B    89 DE                     MOV         SI,BX 
189D    3B 5E 0A                  CMP         BX,word ptr 0xa[BP] 
18A0    7C 03                     JL          L$283 
18A2                          L$282:
18A2    E9 8D 00                  JMP         L$284 
18A5                          L$283:
18A5    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
18A8    39 C1                     CMP         CX,AX 
18AA    7D F6                     JGE         L$282 
18AC    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
18B1    8B 7F 04                  MOV         DI,word ptr 0x4[BX] 
18B4    8B 5F 06                  MOV         BX,word ptr 0x6[BX] 
18B7    89 7E F0                  MOV         word ptr -0x10[BP],DI 
18BA    89 5E F2                  MOV         word ptr -0xe[BP],BX 
18BD    89 76 F4                  MOV         word ptr -0xc[BP],SI 
18C0    89 4E F6                  MOV         word ptr -0xa[BP],CX 
18C3    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
18C6    89 5E F8                  MOV         word ptr -0x8[BP],BX 
18C9    89 46 FA                  MOV         word ptr -0x6[BP],AX 
18CC    31 C0                     XOR         AX,AX 
18CE    89 46 FC                  MOV         word ptr -0x4[BP],AX 
18D1    89 46 FE                  MOV         word ptr -0x2[BP],AX 
18D4    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
18D9    C4 3F                     LES         DI,dword ptr [BX] 
18DB    89 D8                     MOV         AX,BX 
18DD    8C DA                     MOV         DX,DS 
18DF    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
18E3    C5 5E F0                  LDS         BX,dword ptr -0x10[BP] 
18E6    C4 7F 0A                  LES         DI,dword ptr 0xa[BX] 
18E9    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
18EE    8A 5F 08                  MOV         BL,byte ptr 0x8[BX] 
18F1    30 FF                     XOR         BH,BH 
18F3    53                        PUSH        BX 
18F4    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
18F7    29 CB                     SUB         BX,CX 
18F9    53                        PUSH        BX 
18FA    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
18FD    29 F3                     SUB         BX,SI 
18FF    53                        PUSH        BX 
1900    51                        PUSH        CX 
1901    56                        PUSH        SI 
1902    8C D1                     MOV         CX,SS 
1904    8D 5E F0                  LEA         BX,-0x10[BP] 
1907    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
190A    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
190D    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
1911    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1916    C4 37                     LES         SI,dword ptr [BX] 
1918    89 D8                     MOV         AX,BX 
191A    8C DA                     MOV         DX,DS 
191C    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
1920    31 DB                     XOR         BX,BX 
1922    53                        PUSH        BX 
1923    8C D1                     MOV         CX,SS 
1925    8D 5E F0                  LEA         BX,-0x10[BP] 
1928    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
192B    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
192E    0E                        PUSH        CS 
192F    E8 00 00                  CALL        void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool ) 
1932                          L$284:
1932    89 EC                     MOV         SP,BP 
1934                          L$285:
1934    5D                        POP         BP 
1935    5F                        POP         DI 
1936    5E                        POP         SI 
1937    CA 04 00                  RETF        0x0004 

Routine Size: 169 bytes,    Routine Base: Interface_TEXT + 1891

193A                          void far AppInterface::DrawContextMenu():
193A    53                        PUSH        BX 
193B    51                        PUSH        CX 
193C    56                        PUSH        SI 
193D    57                        PUSH        DI 
193E    55                        PUSH        BP 
193F    89 E5                     MOV         BP,SP 
1941    83 EC 3C                  SUB         SP,0x003c 
1944    89 C6                     MOV         SI,AX 
1946    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1949    8E DA                     MOV         DS,DX 
194B    80 BC 28 02 00            CMP         byte ptr 0x228[SI],0x00 
1950    75 03                     JNE         L$286 
1952    E9 B2 22                  JMP         L$538 
1955                          L$286:
1955    31 C9                     XOR         CX,CX 
1957    BB 01 00                  MOV         BX,0x0001 
195A    B8 00 00                  MOV         AX,offset DataPack far Assets 
195D    8C D2                     MOV         DX,SS 
195F    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
1964    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1967    89 56 F4                  MOV         word ptr -0xc[BP],DX 
196A    8C D2                     MOV         DX,SS 
196C    8D 46 C4                  LEA         AX,-0x3c[BP] 
196F    E8 00 00                  CALL        int far BuildContextMenuRows( char const far * far * ) 
1972    89 46 EE                  MOV         word ptr -0x12[BP],AX 
1975    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
197A    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
197D    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
1980    8B 3F                     MOV         DI,word ptr [BX] 
1982    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
1985    89 46 DC                  MOV         word ptr -0x24[BP],AX 
1988    89 56 DE                  MOV         word ptr -0x22[BP],DX 
198B    31 C0                     XOR         AX,AX 
198D    89 46 E0                  MOV         word ptr -0x20[BP],AX 
1990    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
1993    89 7E E4                  MOV         word ptr -0x1c[BP],DI 
1996    89 4E E6                  MOV         word ptr -0x1a[BP],CX 
1999    89 46 E8                  MOV         word ptr -0x18[BP],AX 
199C    89 46 EA                  MOV         word ptr -0x16[BP],AX 
199F    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
19A2    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
19A5    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
19A8    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
19AB    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
19B0    C4 3F                     LES         DI,dword ptr [BX] 
19B2    89 D8                     MOV         AX,BX 
19B4    8C DA                     MOV         DX,DS 
19B6    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
19BA    C5 5E DC                  LDS         BX,dword ptr -0x24[BP] 
19BD    C4 7F 0A                  LES         DI,dword ptr 0xa[BX] 
19C0    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
19C3    30 E4                     XOR         AH,AH 
19C5    50                        PUSH        AX 
19C6    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
19C9    FF B4 30 02               PUSH        word ptr 0x230[SI] 
19CD    FF B4 2E 02               PUSH        word ptr 0x22e[SI] 
19D1    FF B4 2C 02               PUSH        word ptr 0x22c[SI] 
19D5    FF B4 2A 02               PUSH        word ptr 0x22a[SI] 
19D9    8C D1                     MOV         CX,SS 
19DB    8D 5E DC                  LEA         BX,-0x24[BP] 
19DE    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
19E1    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
19E4    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
19E8    C5 7E DC                  LDS         DI,dword ptr -0x24[BP] 
19EB    8B 7D 0A                  MOV         DI,word ptr 0xa[DI] 
19EE    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
19F1    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
19F4    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
19F7    88 46 EC                  MOV         byte ptr -0x14[BP],AL 
19FA    C6 46 ED 00               MOV         byte ptr -0x13[BP],0x00 
19FE    FF 76 EC                  PUSH        word ptr -0x14[BP] 
1A01    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1A04    26 FF B4 2E 02            PUSH        word ptr ES:0x22e[SI] 
1A09    26 FF B4 2C 02            PUSH        word ptr ES:0x22c[SI] 
1A0E    26 FF B4 2A 02            PUSH        word ptr ES:0x22a[SI] 
1A13    8C D1                     MOV         CX,SS 
1A15    8D 5E DC                  LEA         BX,-0x24[BP] 
1A18    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
1A1B    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
1A1E    FF 5D 04                  CALL        dword ptr 0x4[DI] 
1A21    C5 7E DC                  LDS         DI,dword ptr -0x24[BP] 
1A24    8B 7D 0A                  MOV         DI,word ptr 0xa[DI] 
1A27    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
1A2A    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1A2D    FF 76 EC                  PUSH        word ptr -0x14[BP] 
1A30    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1A33    26 FF B4 2E 02            PUSH        word ptr ES:0x22e[SI] 
1A38    26 8B 84 2C 02            MOV         AX,word ptr ES:0x22c[SI] 
1A3D    26 03 84 30 02            ADD         AX,word ptr ES:0x230[SI] 
1A42    48                        DEC         AX 
1A43    50                        PUSH        AX 
1A44    26 FF B4 2A 02            PUSH        word ptr ES:0x22a[SI] 
1A49    8C D1                     MOV         CX,SS 
1A4B    8D 5E DC                  LEA         BX,-0x24[BP] 
1A4E    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
1A51    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
1A54    FF 5D 04                  CALL        dword ptr 0x4[DI] 
1A57    C5 7E DC                  LDS         DI,dword ptr -0x24[BP] 
1A5A    8B 7D 0A                  MOV         DI,word ptr 0xa[DI] 
1A5D    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
1A60    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1A63    FF 76 EC                  PUSH        word ptr -0x14[BP] 
1A66    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1A69    26 8B 84 30 02            MOV         AX,word ptr ES:0x230[SI] 
1A6E    48                        DEC         AX 
1A6F    48                        DEC         AX 
1A70    50                        PUSH        AX 
1A71    26 8B 84 2C 02            MOV         AX,word ptr ES:0x22c[SI] 
1A76    40                        INC         AX 
1A77    50                        PUSH        AX 
1A78    26 FF B4 2A 02            PUSH        word ptr ES:0x22a[SI] 
1A7D    8C D1                     MOV         CX,SS 
1A7F    8D 5E DC                  LEA         BX,-0x24[BP] 
1A82    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
1A85    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
1A88    FF 5D 08                  CALL        dword ptr 0x8[DI] 
1A8B    C5 7E DC                  LDS         DI,dword ptr -0x24[BP] 
1A8E    8B 7D 0A                  MOV         DI,word ptr 0xa[DI] 
1A91    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
1A94    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1A97    FF 76 EC                  PUSH        word ptr -0x14[BP] 
1A9A    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1A9D    26 8B 84 30 02            MOV         AX,word ptr ES:0x230[SI] 
1AA2    48                        DEC         AX 
1AA3    48                        DEC         AX 
1AA4    50                        PUSH        AX 
1AA5    26 8B 84 2C 02            MOV         AX,word ptr ES:0x22c[SI] 
1AAA    40                        INC         AX 
1AAB    50                        PUSH        AX 
1AAC    26 8B 84 2A 02            MOV         AX,word ptr ES:0x22a[SI] 
1AB1    26 03 84 2E 02            ADD         AX,word ptr ES:0x22e[SI] 
1AB6    48                        DEC         AX 
1AB7    50                        PUSH        AX 
1AB8    8C D1                     MOV         CX,SS 
1ABA    8D 5E DC                  LEA         BX,-0x24[BP] 
1ABD    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
1AC0    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
1AC3    FF 5D 08                  CALL        dword ptr 0x8[DI] 
1AC6    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1AC9    8B 84 2C 02               MOV         AX,word ptr 0x22c[SI] 
1ACD    40                        INC         AX 
1ACE    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1AD1    C7 46 F6 00 00            MOV         word ptr -0xa[BP],0x0000 
1AD6    EB 0F                     JMP         L$288 
1AD8                          L$287:
1AD8    C5 5E F2                  LDS         BX,dword ptr -0xe[BP] 
1ADB    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
1ADF    30 E4                     XOR         AH,AH 
1AE1    01 46 F8                  ADD         word ptr -0x8[BP],AX 
1AE4    FF 46 F6                  INC         word ptr -0xa[BP] 
1AE7                          L$288:
1AE7    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1AEA    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
1AED    7C 03                     JL          L$289 
1AEF    E9 06 21                  JMP         L$537 
1AF2                          L$289:
1AF2    D1 E0                     SHL         AX,0x01 
1AF4    D1 E0                     SHL         AX,0x01 
1AF6    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1AF9    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1AFC    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1AFF    3B 84 32 02               CMP         AX,word ptr 0x232[SI] 
1B03    75 7D                     JNE         L$291 
1B05    C5 5E DC                  LDS         BX,dword ptr -0x24[BP] 
1B08    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1B0B    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1B0E    30 E4                     XOR         AH,AH 
1B10    50                        PUSH        AX 
1B11    C4 5E F2                  LES         BX,dword ptr -0xe[BP] 
1B14    26 8A 87 60 04            MOV         AL,byte ptr ES:0x460[BX] 
1B19    50                        PUSH        AX 
1B1A    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1B1D    26 8B 84 2E 02            MOV         AX,word ptr ES:0x22e[SI] 
1B22    48                        DEC         AX 
1B23    48                        DEC         AX 
1B24    50                        PUSH        AX 
1B25    FF 76 F8                  PUSH        word ptr -0x8[BP] 
1B28    26 8B 84 2A 02            MOV         AX,word ptr ES:0x22a[SI] 
1B2D    40                        INC         AX 
1B2E    50                        PUSH        AX 
1B2F    8C D1                     MOV         CX,SS 
1B31    8D 5E DC                  LEA         BX,-0x24[BP] 
1B34    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
1B37    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
1B3A    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
1B3D    C5 5E DC                  LDS         BX,dword ptr -0x24[BP] 
1B40    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
1B43    89 46 EC                  MOV         word ptr -0x14[BP],AX 
1B46    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1B49    31 C0                     XOR         AX,AX 
1B4B    50                        PUSH        AX 
1B4C    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1B4F                          L$290:
1B4F    50                        PUSH        AX 
1B50    FF 76 F8                  PUSH        word ptr -0x8[BP] 
1B53    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1B56    26 8B 84 2A 02            MOV         AX,word ptr ES:0x22a[SI] 
1B5B    05 03 00                  ADD         AX,0x0003 
1B5E    50                        PUSH        AX 
1B5F    8B 7E F0                  MOV         DI,word ptr -0x10[BP] 
1B62    FF 73 C6                  PUSH        word ptr -0x3a[BP+DI] 
1B65    FF 73 C4                  PUSH        word ptr -0x3c[BP+DI] 
1B68    FF 76 F4                  PUSH        word ptr -0xc[BP] 
1B6B    FF 76 F2                  PUSH        word ptr -0xe[BP] 
1B6E    8C D1                     MOV         CX,SS 
1B70    8D 5E DC                  LEA         BX,-0x24[BP] 
1B73    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
1B76    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
1B79    8B 7E EC                  MOV         DI,word ptr -0x14[BP] 
1B7C    FF 5D 14                  CALL        dword ptr 0x14[DI] 
1B7F    E9 56 FF                  JMP         L$287 
1B82                          L$291:
1B82    C5 5E DC                  LDS         BX,dword ptr -0x24[BP] 
1B85    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
1B88    89 46 EC                  MOV         word ptr -0x14[BP],AX 
1B8B    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1B8E    31 C0                     XOR         AX,AX 
1B90    50                        PUSH        AX 
1B91    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1B94    EB B9                     JMP         L$290 

Routine Size: 604 bytes,    Routine Base: Interface_TEXT + 193A

1B96                          void far AppInterface::DrawContextMenuRow( int ):
1B96    51                        PUSH        CX 
1B97    56                        PUSH        SI 
1B98    57                        PUSH        DI 
1B99    55                        PUSH        BP 
1B9A    89 E5                     MOV         BP,SP 
1B9C    83 EC 3E                  SUB         SP,0x003e 
1B9F    89 C6                     MOV         SI,AX 
1BA1    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1BA4    89 DF                     MOV         DI,BX 
1BA6    8C D2                     MOV         DX,SS 
1BA8    8D 46 C2                  LEA         AX,-0x3e[BP] 
1BAB    E8 00 00                  CALL        int far BuildContextMenuRows( char const far * far * ) 
1BAE    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1BB1    80 BC 28 02 00            CMP         byte ptr 0x228[SI],0x00 
1BB6    75 03                     JNE         L$293 
1BB8                          L$292:
1BB8    E9 9D 01                  JMP         L$296 
1BBB                          L$293:
1BBB    85 DB                     TEST        BX,BX 
1BBD    7C F9                     JL          L$292 
1BBF    39 C3                     CMP         BX,AX 
1BC1    7D F5                     JGE         L$292 
1BC3    31 C9                     XOR         CX,CX 
1BC5    BB 01 00                  MOV         BX,0x0001 
1BC8    B8 00 00                  MOV         AX,offset DataPack far Assets 
1BCB    8C D2                     MOV         DX,SS 
1BCD    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
1BD2    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1BD5    89 56 F8                  MOV         word ptr -0x8[BP],DX 
1BD8    8E DA                     MOV         DS,DX 
1BDA    89 C3                     MOV         BX,AX 
1BDC    8A 8F 60 04               MOV         CL,byte ptr 0x460[BX] 
1BE0    30 ED                     XOR         CH,CH 
1BE2    8D 45 01                  LEA         AX,0x1[DI] 
1BE5    F7 E9                     IMUL        CX 
1BE7    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1BEA    8B 9C 2C 02               MOV         BX,word ptr 0x22c[SI] 
1BEE    43                        INC         BX 
1BEF    89 DA                     MOV         DX,BX 
1BF1    01 C2                     ADD         DX,AX 
1BF3    89 56 EA                  MOV         word ptr -0x16[BP],DX 
1BF6    8B 84 2A 02               MOV         AX,word ptr 0x22a[SI] 
1BFA    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1BFD    8B 84 2E 02               MOV         AX,word ptr 0x22e[SI] 
1C01    01 46 F0                  ADD         word ptr -0x10[BP],AX 
1C04    89 F8                     MOV         AX,DI 
1C06    F7 E9                     IMUL        CX 
1C08    01 C3                     ADD         BX,AX 
1C0A    89 5E EE                  MOV         word ptr -0x12[BP],BX 
1C0D    8B 84 2A 02               MOV         AX,word ptr 0x22a[SI] 
1C11    40                        INC         AX 
1C12    89 46 EC                  MOV         word ptr -0x14[BP],AX 
1C15    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
1C1A    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
1C1D    49                        DEC         CX 
1C1E    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
1C21    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
1C24    89 56 DA                  MOV         word ptr -0x26[BP],DX 
1C27    89 46 DC                  MOV         word ptr -0x24[BP],AX 
1C2A    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1C2D    89 46 DE                  MOV         word ptr -0x22[BP],AX 
1C30    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1C33    89 46 E0                  MOV         word ptr -0x20[BP],AX 
1C36    89 4E E2                  MOV         word ptr -0x1e[BP],CX 
1C39    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
1C3C    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
1C3F    31 C0                     XOR         AX,AX 
1C41    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
1C44    89 46 E8                  MOV         word ptr -0x18[BP],AX 
1C47    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
1C4A    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
1C4D    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
1C50    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
1C53    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
1C56    8A 97 60 04               MOV         DL,byte ptr 0x460[BX] 
1C5A    30 F6                     XOR         DH,DH 
1C5C    89 F8                     MOV         AX,DI 
1C5E    F7 EA                     IMUL        DX 
1C60    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1C63    8B 94 2C 02               MOV         DX,word ptr 0x22c[SI] 
1C67    42                        INC         DX 
1C68    01 C2                     ADD         DX,AX 
1C6A    89 56 F2                  MOV         word ptr -0xe[BP],DX 
1C6D    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1C72    C4 0F                     LES         CX,dword ptr [BX] 
1C74    89 D8                     MOV         AX,BX 
1C76    8C DA                     MOV         DX,DS 
1C78    89 CB                     MOV         BX,CX 
1C7A    26 FF 5F 0C               CALL        dword ptr ES:0xc[BX] 
1C7E    89 FB                     MOV         BX,DI 
1C80    D1 E3                     SHL         BX,0x01 
1C82    D1 E3                     SHL         BX,0x01 
1C84    89 5E F4                  MOV         word ptr -0xc[BP],BX 
1C87    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1C8A    3B BC 32 02               CMP         DI,word ptr 0x232[SI] 
1C8E    75 46                     JNE         L$294 
1C90    C5 5E DA                  LDS         BX,dword ptr -0x26[BP] 
1C93    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1C96    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1C99    30 E4                     XOR         AH,AH 
1C9B    50                        PUSH        AX 
1C9C    C4 5E F6                  LES         BX,dword ptr -0xa[BP] 
1C9F    26 8A 87 60 04            MOV         AL,byte ptr ES:0x460[BX] 
1CA4    50                        PUSH        AX 
1CA5    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1CA8    26 8B 84 2E 02            MOV         AX,word ptr ES:0x22e[SI] 
1CAD    48                        DEC         AX 
1CAE    48                        DEC         AX 
1CAF    50                        PUSH        AX 
1CB0    FF 76 F2                  PUSH        word ptr -0xe[BP] 
1CB3    26 8B 84 2A 02            MOV         AX,word ptr ES:0x22a[SI] 
1CB8    40                        INC         AX 
1CB9    50                        PUSH        AX 
1CBA    8C D1                     MOV         CX,SS 
1CBC    8D 5E DA                  LEA         BX,-0x26[BP] 
1CBF    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
1CC2    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
1CC5    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
1CC8    C5 5E DA                  LDS         BX,dword ptr -0x26[BP] 
1CCB    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1CCE    31 C0                     XOR         AX,AX 
1CD0    50                        PUSH        AX 
1CD1    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1CD4    EB 46                     JMP         L$295 
1CD6                          L$294:
1CD6    C5 5E DA                  LDS         BX,dword ptr -0x26[BP] 
1CD9    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1CDC    8A 56 FC                  MOV         DL,byte ptr -0x4[BP] 
1CDF    30 F6                     XOR         DH,DH 
1CE1    52                        PUSH        DX 
1CE2    C4 5E F6                  LES         BX,dword ptr -0xa[BP] 
1CE5    26 8A 87 60 04            MOV         AL,byte ptr ES:0x460[BX] 
1CEA    30 E4                     XOR         AH,AH 
1CEC    50                        PUSH        AX 
1CED    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1CF0    26 8B 84 2E 02            MOV         AX,word ptr ES:0x22e[SI] 
1CF5    48                        DEC         AX 
1CF6    48                        DEC         AX 
1CF7    50                        PUSH        AX 
1CF8    FF 76 F2                  PUSH        word ptr -0xe[BP] 
1CFB    26 8B 84 2A 02            MOV         AX,word ptr ES:0x22a[SI] 
1D00    40                        INC         AX 
1D01    50                        PUSH        AX 
1D02    8C D1                     MOV         CX,SS 
1D04    8D 5E DA                  LEA         BX,-0x26[BP] 
1D07    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
1D0A    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
1D0D    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
1D10    C5 5E DA                  LDS         BX,dword ptr -0x26[BP] 
1D13    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1D16    31 C0                     XOR         AX,AX 
1D18    50                        PUSH        AX 
1D19    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1D1C                          L$295:
1D1C    50                        PUSH        AX 
1D1D    FF 76 F2                  PUSH        word ptr -0xe[BP] 
1D20    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1D23    26 8B 84 2A 02            MOV         AX,word ptr ES:0x22a[SI] 
1D28    05 03 00                  ADD         AX,0x0003 
1D2B    50                        PUSH        AX 
1D2C    8B 76 F4                  MOV         SI,word ptr -0xc[BP] 
1D2F    FF 72 C4                  PUSH        word ptr -0x3c[BP+SI] 
1D32    FF 72 C2                  PUSH        word ptr -0x3e[BP+SI] 
1D35    FF 76 F8                  PUSH        word ptr -0x8[BP] 
1D38    FF 76 F6                  PUSH        word ptr -0xa[BP] 
1D3B    8C D1                     MOV         CX,SS 
1D3D    8D 5E DA                  LEA         BX,-0x26[BP] 
1D40    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
1D43    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
1D46    FF 5D 14                  CALL        dword ptr 0x14[DI] 
1D49    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1D4E    C4 37                     LES         SI,dword ptr [BX] 
1D50    89 D8                     MOV         AX,BX 
1D52    8C DA                     MOV         DX,DS 
1D54    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
1D58                          L$296:
1D58    89 EC                     MOV         SP,BP 
1D5A    5D                        POP         BP 
1D5B    5F                        POP         DI 
1D5C    5E                        POP         SI 
1D5D    59                        POP         CX 
1D5E    CB                        RETF        

Routine Size: 457 bytes,    Routine Base: Interface_TEXT + 1B96

1D5F                          int far AppInterface::PickContextMenuAction( int, int ):
1D5F    56                        PUSH        SI 
1D60    57                        PUSH        DI 
1D61    55                        PUSH        BP 
1D62    89 E5                     MOV         BP,SP 
1D64    50                        PUSH        AX 
1D65    89 C6                     MOV         SI,AX 
1D67    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1D6A    89 CF                     MOV         DI,CX 
1D6C    8E DA                     MOV         DS,DX 
1D6E    80 BC 28 02 00            CMP         byte ptr 0x228[SI],0x00 
1D73    74 5D                     JE          L$297 
1D75    3B 9C 2A 02               CMP         BX,word ptr 0x22a[SI] 
1D79    7C 57                     JL          L$297 
1D7B    3B 8C 2C 02               CMP         CX,word ptr 0x22c[SI] 
1D7F    7C 51                     JL          L$297 
1D81    8B 84 2A 02               MOV         AX,word ptr 0x22a[SI] 
1D85    03 84 2E 02               ADD         AX,word ptr 0x22e[SI] 
1D89    39 C3                     CMP         BX,AX 
1D8B    7D 45                     JGE         L$297 
1D8D    8B 84 2C 02               MOV         AX,word ptr 0x22c[SI] 
1D91    03 84 30 02               ADD         AX,word ptr 0x230[SI] 
1D95    39 C1                     CMP         CX,AX 
1D97    7D 39                     JGE         L$297 
1D99    31 C9                     XOR         CX,CX 
1D9B    BB 01 00                  MOV         BX,0x0001 
1D9E    B8 00 00                  MOV         AX,offset DataPack far Assets 
1DA1    8C D2                     MOV         DX,SS 
1DA3    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
1DA8    89 C3                     MOV         BX,AX 
1DAA    8E DA                     MOV         DS,DX 
1DAC    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
1DAF    89 F8                     MOV         AX,DI 
1DB1    26 2B 84 2C 02            SUB         AX,word ptr ES:0x22c[SI] 
1DB6    8A 9F 60 04               MOV         BL,byte ptr 0x460[BX] 
1DBA    30 FF                     XOR         BH,BH 
1DBC    48                        DEC         AX 
1DBD    99                        CWD         
1DBE    F7 FB                     IDIV        BX 
1DC0    89 C3                     MOV         BX,AX 
1DC2    85 C0                     TEST        AX,AX 
1DC4    7C 0C                     JL          L$297 
1DC6    E8 00 00                  CALL        int far GetContextMenuActionCount() 
1DC9    39 C3                     CMP         BX,AX 
1DCB    7D 05                     JGE         L$297 
1DCD    89 D8                     MOV         AX,BX 
1DCF    E9 B6 0F                  JMP         L$492 
1DD2                          L$297:
1DD2    B8 FF FF                  MOV         AX,0xffff 
1DD5    E9 B0 0F                  JMP         L$492 

Routine Size: 121 bytes,    Routine Base: Interface_TEXT + 1D5F

1DD8                          bool far AppInterface::HandleContextMenuKey( short unsigned ):
1DD8    51                        PUSH        CX 
1DD9    56                        PUSH        SI 
1DDA    89 C6                     MOV         SI,AX 
1DDC    89 D1                     MOV         CX,DX 
1DDE    89 D8                     MOV         AX,BX 
1DE0    83 FB 20                  CMP         BX,0x0020 
1DE3    72 58                     JB          L$302 
1DE5    76 58                     JBE         L$303 
1DE7    81 FB 00 4B               CMP         BX,0x4b00 
1DEB    72 54                     JB          L$304 
1DED    76 18                     JBE         L$299 
1DEF    81 FB 00 50               CMP         BX,0x5000 
1DF3    74 4E                     JE          L$305 
1DF5    81 FB 00 4D               CMP         BX,0x4d00 
1DF9    E9 8F 00                  JMP         L$310 
1DFC                          L$298:
1DFC    BB 01 00                  MOV         BX,0x0001 
1DFF    89 F0                     MOV         AX,SI 
1E01    0E                        PUSH        CS 
1E02    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
1E05    EB 31                     JMP         L$301 
1E07                          L$299:
1E07    8E D9                     MOV         DS,CX 
1E09    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1E0D    8D 47 FF                  LEA         AX,-0x1[BX] 
1E10    89 84 32 02               MOV         word ptr 0x232[SI],AX 
1E14    85 C0                     TEST        AX,AX 
1E16    7D 0A                     JGE         L$300 
1E18    E8 00 00                  CALL        int far GetContextMenuActionCount() 
1E1B    48                        DEC         AX 
1E1C    8E D9                     MOV         DS,CX 
1E1E    89 84 32 02               MOV         word ptr 0x232[SI],AX 
1E22                          L$300:
1E22    89 F0                     MOV         AX,SI 
1E24    89 CA                     MOV         DX,CX 
1E26    0E                        PUSH        CS 
1E27    E8 00 00                  CALL        void far AppInterface::DrawContextMenuRow( int ) 
1E2A    8E D9                     MOV         DS,CX 
1E2C    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1E30    89 F0                     MOV         AX,SI 
1E32    89 CA                     MOV         DX,CX 
1E34    0E                        PUSH        CS 
1E35    E8 00 00                  CALL        void far AppInterface::DrawContextMenuRow( int ) 
1E38                          L$301:
1E38    B0 01                     MOV         AL,0x01 
1E3A    5E                        POP         SI 
1E3B    59                        POP         CX 
1E3C    CB                        RETF        
1E3D                          L$302:
1E3D    EB 3C                     JMP         L$308 
1E3F                          L$303:
1E3F    EB 22                     JMP         L$306 
1E41                          L$304:
1E41    EB 30                     JMP         L$307 
1E43                          L$305:
1E43    8E D9                     MOV         DS,CX 
1E45    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1E49    8D 47 01                  LEA         AX,0x1[BX] 
1E4C    89 84 32 02               MOV         word ptr 0x232[SI],AX 
1E50    E8 00 00                  CALL        int far GetContextMenuActionCount() 
1E53    8E D9                     MOV         DS,CX 
1E55    3B 84 32 02               CMP         AX,word ptr 0x232[SI] 
1E59    7F C7                     JG          L$300 
1E5B    C7 84 32 02 00 00         MOV         word ptr 0x232[SI],0x0000 
1E61    EB BF                     JMP         L$300 
1E63                          L$306:
1E63    8E D9                     MOV         DS,CX 
1E65    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1E69    89 F0                     MOV         AX,SI 
1E6B    89 CA                     MOV         DX,CX 
1E6D    0E                        PUSH        CS 
1E6E    E8 00 00                  CALL        void far AppInterface::ExecuteContextMenuAction( int ) 
1E71    EB C5                     JMP         L$301 
1E73                          L$307:
1E73    81 FB 00 48               CMP         BX,0x4800 
1E77    74 8E                     JE          L$299 
1E79    EB 12                     JMP         L$311 
1E7B                          L$308:
1E7B    83 FB 1B                  CMP         BX,0x001b 
1E7E    75 03                     JNE         L$309 
1E80    E9 79 FF                  JMP         L$298 
1E83                          L$309:
1E83    83 FB 0D                  CMP         BX,0x000d 
1E86    74 DB                     JE          L$306 
1E88    83 FB 09                  CMP         BX,0x0009 
1E8B                          L$310:
1E8B    74 B6                     JE          L$305 
1E8D                          L$311:
1E8D    30 C0                     XOR         AL,AL 
1E8F    5E                        POP         SI 
1E90    59                        POP         CX 
1E91    CB                        RETF        

Routine Size: 186 bytes,    Routine Base: Interface_TEXT + 1DD8

1E92                          void far AppInterface::UpdateContextMenu( int, int, int ):
1E92    56                        PUSH        SI 
1E93    57                        PUSH        DI 
1E94    55                        PUSH        BP 
1E95    89 E5                     MOV         BP,SP 
1E97    83 EC 08                  SUB         SP,0x0008 
1E9A    89 C6                     MOV         SI,AX 
1E9C    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1E9F    F6 46 0A 02               TEST        byte ptr 0xa[BP],0x02 
1EA3    74 1D                     JE          L$312 
1EA5    8E DA                     MOV         DS,DX 
1EA7    F6 84 20 02 02            TEST        byte ptr 0x220[SI],0x02 
1EAC    75 14                     JNE         L$312 
1EAE    BB 01 00                  MOV         BX,0x0001 
1EB1    0E                        PUSH        CS 
1EB2    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
1EB5    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1EB8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1EBB    89 84 20 02               MOV         word ptr 0x220[SI],AX 
1EBF    E9 B1 00                  JMP         L$316 
1EC2                          L$312:
1EC2    89 F0                     MOV         AX,SI 
1EC4    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1EC7    0E                        PUSH        CS 
1EC8    E8 00 00                  CALL        int far AppInterface::PickContextMenuAction( int, int ) 
1ECB    85 C0                     TEST        AX,AX 
1ECD    7C 28                     JL          L$313 
1ECF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1ED2    3B 84 32 02               CMP         AX,word ptr 0x232[SI] 
1ED6    74 1F                     JE          L$313 
1ED8    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1EDC    89 84 32 02               MOV         word ptr 0x232[SI],AX 
1EE0    89 F0                     MOV         AX,SI 
1EE2    8C DA                     MOV         DX,DS 
1EE4    0E                        PUSH        CS 
1EE5    E8 00 00                  CALL        void far AppInterface::DrawContextMenuRow( int ) 
1EE8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1EEB    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1EEF    89 F0                     MOV         AX,SI 
1EF1    8C DA                     MOV         DX,DS 
1EF3    0E                        PUSH        CS 
1EF4    E8 00 00                  CALL        void far AppInterface::DrawContextMenuRow( int ) 
1EF7                          L$313:
1EF7    36 C5 3E 00 00            LDS         DI,dword ptr SS:InputDriver far * far Platform::input 
1EFC    8B 1D                     MOV         BX,word ptr [DI] 
1EFE    89 5E FA                  MOV         word ptr -0x6[BP],BX 
1F01    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
1F04    8D 5E F8                  LEA         BX,-0x8[BP] 
1F07    16                        PUSH        SS 
1F08    53                        PUSH        BX 
1F09    8C D1                     MOV         CX,SS 
1F0B    8D 5E FC                  LEA         BX,-0x4[BP] 
1F0E    89 F8                     MOV         AX,DI 
1F10    8C DA                     MOV         DX,DS 
1F12    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
1F15    26 FF 5D 20               CALL        dword ptr ES:0x20[DI] 
1F19    84 C0                     TEST        AL,AL 
1F1B    74 2E                     JE          L$315 
1F1D    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
1F20    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
1F23    89 F0                     MOV         AX,SI 
1F25    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1F28    0E                        PUSH        CS 
1F29    E8 00 00                  CALL        int far AppInterface::PickContextMenuAction( int, int ) 
1F2C    85 C0                     TEST        AX,AX 
1F2E    7C 0D                     JL          L$314 
1F30    89 C3                     MOV         BX,AX 
1F32    89 F0                     MOV         AX,SI 
1F34    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1F37    0E                        PUSH        CS 
1F38    E8 00 00                  CALL        void far AppInterface::ExecuteContextMenuAction( int ) 
1F3B    EB 36                     JMP         L$316 
1F3D                          L$314:
1F3D    BB 01 00                  MOV         BX,0x0001 
1F40    89 F0                     MOV         AX,SI 
1F42    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1F45    0E                        PUSH        CS 
1F46    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
1F49    EB 28                     JMP         L$316 
1F4B                          L$315:
1F4B    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1F50    C4 3F                     LES         DI,dword ptr [BX] 
1F52    89 D8                     MOV         AX,BX 
1F54    8C DA                     MOV         DX,DS 
1F56    26 FF 5D 2C               CALL        dword ptr ES:0x2c[DI] 
1F5A    89 C3                     MOV         BX,AX 
1F5C    85 C0                     TEST        AX,AX 
1F5E    74 13                     JE          L$316 
1F60    89 F0                     MOV         AX,SI 
1F62    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1F65    0E                        PUSH        CS 
1F66    E8 00 00                  CALL        bool far AppInterface::HandleContextMenuKey( short unsigned ) 
1F69    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1F6C    80 BC 28 02 00            CMP         byte ptr 0x228[SI],0x00 
1F71    75 D8                     JNE         L$315 
1F73                          L$316:
1F73    89 EC                     MOV         SP,BP 
1F75    5D                        POP         BP 
1F76    5F                        POP         DI 
1F77    E9 F0 F3                  JMP         L$231 
1F7A                          L$317:
1F7A    D8 1F                                           DW	offset L$320
1F7C    ED 1F                                           DW	offset L$321
1F7E    02 20                                           DW	offset L$322
1F80    34 29                                           DW	offset L$454
1F82    95 29                                           DW	offset L$459
1F84    F6 29                                           DW	offset L$466

Routine Size: 244 bytes,    Routine Base: Interface_TEXT + 1E92

1F86                          void far AppInterface::ExecuteContextMenuAction( int ):
1F86    51                        PUSH        CX 
1F87    56                        PUSH        SI 
1F88    57                        PUSH        DI 
1F89    55                        PUSH        BP 
1F8A    89 E5                     MOV         BP,SP 
1F8C    83 EC 64                  SUB         SP,0x0064 
1F8F    50                        PUSH        AX 
1F90    52                        PUSH        DX 
1F91    89 DF                     MOV         DI,BX 
1F93    8E DA                     MOV         DS,DX 
1F95    89 C3                     MOV         BX,AX 
1F97    8B B7 34 02               MOV         SI,word ptr 0x234[BX] 
1F9B    8B 87 36 02               MOV         AX,word ptr 0x236[BX] 
1F9F    89 46 CC                  MOV         word ptr -0x34[BP],AX 
1FA2    B8 18 00                  MOV         AX,0x0018 
1FA5    50                        PUSH        AX 
1FA6    81 C3 38 02               ADD         BX,0x0238 
1FAA    89 D1                     MOV         CX,DX 
1FAC    8C D2                     MOV         DX,SS 
1FAE    8D 46 9C                  LEA         AX,-0x64[BP] 
1FB1    9A 00 00 00 00            CALL        strncpy_ 
1FB6    C6 46 B3 00               MOV         byte ptr -0x4d[BP],0x00 
1FBA    BB 01 00                  MOV         BX,0x0001 
1FBD    8B 46 9A                  MOV         AX,word ptr -0x66[BP] 
1FC0    8B 56 98                  MOV         DX,word ptr -0x68[BP] 
1FC3    0E                        PUSH        CS 
1FC4    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
1FC7    83 FF 05                  CMP         DI,0x0005 
1FCA    76 03                     JBE         L$319 
1FCC                          L$318:
1FCC    E9 89 FD                  JMP         L$296 
1FCF                          L$319:
1FCF    89 FB                     MOV         BX,DI 
1FD1    D1 E3                     SHL         BX,0x01 
1FD3    2E FF A7 7A 1F            JMP         word ptr CS:L$317[BX] 
1FD8                          L$320:
1FD8    8E 5E 98                  MOV         DS,word ptr -0x68[BP] 
1FDB    8B 5E 9A                  MOV         BX,word ptr -0x66[BP] 
1FDE    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
1FE2    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
1FE6    9A 00 00 00 00            CALL        void far App::PreviousPage() 
1FEB    EB DF                     JMP         L$318 
1FED                          L$321:
1FED    8E 5E 98                  MOV         DS,word ptr -0x68[BP] 
1FF0    8B 5E 9A                  MOV         BX,word ptr -0x66[BP] 
1FF3    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
1FF7    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
1FFB    9A 00 00 00 00            CALL        void far App::NextPage() 
2000    EB CA                     JMP         L$318 
2002                          L$322:
2002    8B 46 CC                  MOV         AX,word ptr -0x34[BP] 
2005    85 C0                     TEST        AX,AX 
2007    75 07                     JNE         L$324 
2009    85 F6                     TEST        SI,SI 
200B    75 03                     JNE         L$324 
200D                          L$323:
200D    E9 F2 08                  JMP         L$450 
2010                          L$324:
2010    8E D8                     MOV         DS,AX 
2012    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
2015    24 7F                     AND         AL,0x7f 
2017    34 C0                     XOR         AL,0xc0 
2019    04 40                     ADD         AL,0x40 
201B    3C 06                     CMP         AL,0x06 
201D    75 EE                     JNE         L$323 
201F    83 C6 14                  ADD         SI,0x0014 
2022    B8 0E 00                  MOV         AX,0x000e 
2025    50                        PUSH        AX 
2026    BB AA 00                  MOV         BX,offset L$542 
2029    B9 00 00                  MOV         CX,Interface_DATA2 
202C    89 F0                     MOV         AX,SI 
202E    8C DA                     MOV         DX,DS 
2030    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
2035    85 D2                     TEST        DX,DX 
2037    75 04                     JNE         L$325 
2039    85 C0                     TEST        AX,AX 
203B    74 D0                     JE          L$323 
203D                          L$325:
203D    B8 0E 00                  MOV         AX,0x000e 
2040    50                        PUSH        AX 
2041    BB AA 00                  MOV         BX,offset L$542 
2044    B9 00 00                  MOV         CX,Interface_DATA2 
2047    89 F0                     MOV         AX,SI 
2049    8B 56 CC                  MOV         DX,word ptr -0x34[BP] 
204C    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
2051    89 D1                     MOV         CX,DX 
2053    8E 5E 98                  MOV         DS,word ptr -0x68[BP] 
2056    8B 5E 9A                  MOV         BX,word ptr -0x66[BP] 
2059    8B 97 14 02               MOV         DX,word ptr 0x214[BX] 
205D    8B 9F 16 02               MOV         BX,word ptr 0x216[BX] 
2061    83 C2 42                  ADD         DX,0x0042 
2064    89 56 DC                  MOV         word ptr -0x24[BP],DX 
2067    89 DF                     MOV         DI,BX 
2069    89 C6                     MOV         SI,AX 
206B    89 4E F8                  MOV         word ptr -0x8[BP],CX 
206E    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
2074    75 0C                     JNE         L$326 
2076    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
207C    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
2082                          L$326:
2082    BB C5 00                  MOV         BX,offset L$543 
2085    B9 00 00                  MOV         CX,Interface_DATA2 
2088    89 F0                     MOV         AX,SI 
208A    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
208D    9A 00 00 00 00            CALL        strstr_ 
2092    89 C1                     MOV         CX,AX 
2094    85 D2                     TEST        DX,DX 
2096    75 04                     JNE         L$327 
2098    85 C0                     TEST        AX,AX 
209A    74 64                     JE          L$334 
209C                          L$327:
209C    BB 3F 00                  MOV         BX,0x003f 
209F    89 F0                     MOV         AX,SI 
20A1    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
20A4    9A 00 00 00 00            CALL        strchr_ 
20A9    85 D2                     TEST        DX,DX 
20AB    75 04                     JNE         L$328 
20AD    85 C0                     TEST        AX,AX 
20AF    74 04                     JE          L$329 
20B1                          L$328:
20B1    39 C1                     CMP         CX,AX 
20B3    73 4B                     JAE         L$334 
20B5                          L$329:
20B5    89 F3                     MOV         BX,SI 
20B7    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
20BA    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
20BD    8C D2                     MOV         DX,SS 
20BF    9A 00 00 00 00            CALL        strcpy_ 
20C4    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
20C7    16                        PUSH        SS 
20C8    1F                        POP         DS 
20C9    EB 01                     JMP         L$331 
20CB                          L$330:
20CB    43                        INC         BX 
20CC                          L$331:
20CC    8A 07                     MOV         AL,byte ptr [BX] 
20CE    84 C0                     TEST        AL,AL 
20D0    74 09                     JE          L$332 
20D2    3C 5C                     CMP         AL,0x5c 
20D4    75 F5                     JNE         L$330 
20D6    C6 07 2F                  MOV         byte ptr [BX],0x2f 
20D9    EB F0                     JMP         L$330 
20DB                          L$332:
20DB    BB C9 00                  MOV         BX,offset L$544 
20DE    B9 00 00                  MOV         CX,Interface_DATA2 
20E1    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
20E4    8C D2                     MOV         DX,SS 
20E6    9A 00 00 00 00            CALL        strstr_ 
20EB    85 D2                     TEST        DX,DX 
20ED    75 04                     JNE         L$333 
20EF    85 C0                     TEST        AX,AX 
20F1    74 10                     JE          L$335 
20F3                          L$333:
20F3    89 C3                     MOV         BX,AX 
20F5    43                        INC         BX 
20F6    43                        INC         BX 
20F7    89 D1                     MOV         CX,DX 
20F9    9A 00 00 00 00            CALL        strcpy_ 
20FE    EB DB                     JMP         L$332 
2100                          L$334:
2100    E9 51 01                  JMP         L$353 
2103                          L$335:
2103    BB CD 00                  MOV         BX,offset L$545 
2106    B9 00 00                  MOV         CX,Interface_DATA2 
2109    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
210C    8C D2                     MOV         DX,SS 
210E    9A 00 00 00 00            CALL        strstr_ 
2113    89 46 FE                  MOV         word ptr -0x2[BP],AX 
2116    89 D7                     MOV         DI,DX 
2118    BB D2 00                  MOV         BX,offset L$546 
211B    B9 00 00                  MOV         CX,Interface_DATA2 
211E    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2121    8C D2                     MOV         DX,SS 
2123    9A 00 00 00 00            CALL        strstr_ 
2128    89 C6                     MOV         SI,AX 
212A    89 46 DA                  MOV         word ptr -0x26[BP],AX 
212D    85 D2                     TEST        DX,DX 
212F    75 04                     JNE         L$336 
2131    85 C0                     TEST        AX,AX 
2133    74 06                     JE          L$337 
2135                          L$336:
2135    83 C6 03                  ADD         SI,0x0003 
2138    89 76 DA                  MOV         word ptr -0x26[BP],SI 
213B                          L$337:
213B    85 FF                     TEST        DI,DI 
213D    75 06                     JNE         L$338 
213F    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
2143    74 24                     JE          L$340 
2145                          L$338:
2145    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
2148    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
214B    76 1C                     JBE         L$340 
214D    89 7E F0                  MOV         word ptr -0x10[BP],DI 
2150    89 C6                     MOV         SI,AX 
2152    4E                        DEC         SI 
2153    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
2156                          L$339:
2156    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
215A    76 0F                     JBE         L$341 
215C    80 3C 2F                  CMP         byte ptr [SI],0x2f 
215F    74 0A                     JE          L$341 
2161    3B 76 DA                  CMP         SI,word ptr -0x26[BP] 
2164    76 05                     JBE         L$341 
2166    4E                        DEC         SI 
2167    EB ED                     JMP         L$339 
2169                          L$340:
2169    EB 6A                     JMP         L$345 
216B                          L$341:
216B    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
216E    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2171    75 06                     JNE         L$342 
2173    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2177    77 33                     JA          L$344 
2179                          L$342:
2179    85 FF                     TEST        DI,DI 
217B    75 06                     JNE         L$343 
217D    83 7E FE 00               CMP         word ptr -0x2[BP],0x0000 
2181    74 52                     JE          L$345 
2183                          L$343:
2183    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
2186    83 C3 03                  ADD         BX,0x0003 
2189    89 F9                     MOV         CX,DI 
218B    8B 46 FE                  MOV         AX,word ptr -0x2[BP] 
218E    89 FA                     MOV         DX,DI 
2190    9A 00 00 00 00            CALL        strcpy_ 
2195    BB DB 00                  MOV         BX,offset L$548 
2198    B9 00 00                  MOV         CX,Interface_DATA2 
219B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
219E    8C D2                     MOV         DX,SS 
21A0    9A 00 00 00 00            CALL        strstr_ 
21A5    89 46 FE                  MOV         word ptr -0x2[BP],AX 
21A8    89 D7                     MOV         DI,DX 
21AA    EB CD                     JMP         L$342 
21AC                          L$344:
21AC    8B 5E FE                  MOV         BX,word ptr -0x2[BP] 
21AF    83 C3 03                  ADD         BX,0x0003 
21B2    89 F9                     MOV         CX,DI 
21B4    89 F0                     MOV         AX,SI 
21B6    8C DA                     MOV         DX,DS 
21B8    9A 00 00 00 00            CALL        strcpy_ 
21BD    BB D6 00                  MOV         BX,offset L$547 
21C0    B9 00 00                  MOV         CX,Interface_DATA2 
21C3    89 F0                     MOV         AX,SI 
21C5    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
21C8    9A 00 00 00 00            CALL        strstr_ 
21CD    89 46 FE                  MOV         word ptr -0x2[BP],AX 
21D0    89 D7                     MOV         DI,DX 
21D2    E9 66 FF                  JMP         L$337 
21D5                          L$345:
21D5    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
21D8    8C 56 D2                  MOV         word ptr -0x2e[BP],SS 
21DB    16                        PUSH        SS 
21DC    07                        POP         ES 
21DD    EB 01                     JMP         L$347 
21DF                          L$346:
21DF    43                        INC         BX 
21E0                          L$347:
21E0    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
21E3    80 3F 00                  CMP         byte ptr [BX],0x00 
21E6    74 49                     JE          L$351 
21E8    89 5E E2                  MOV         word ptr -0x1e[BP],BX 
21EB    8C D9                     MOV         CX,DS 
21ED    8D 7E C6                  LEA         DI,-0x3a[BP] 
21F0    16                        PUSH        SS 
21F1    1F                        POP         DS 
21F2    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
21F5    A5                        MOVSW       
21F6    A5                        MOVSW       
21F7    A4                        MOVSB       
21F8    8E D9                     MOV         DS,CX 
21FA    80 3F 26                  CMP         byte ptr [BX],0x26 
21FD    75 E0                     JNE         L$346 
21FF    31 F6                     XOR         SI,SI 
2201    8E D9                     MOV         DS,CX 
2203    EB 0F                     JMP         L$350 
2205                          L$348:
2205    30 E4                     XOR         AH,AH 
2207    89 C2                     MOV         DX,AX 
2209                          L$349:
2209    3A 52 C6                  CMP         DL,byte ptr -0x3a[BP+SI] 
220C    75 D1                     JNE         L$346 
220E    46                        INC         SI 
220F    83 FE 04                  CMP         SI,0x0004 
2212    7D 20                     JGE         L$352 
2214                          L$350:
2214    8B 7E E2                  MOV         DI,word ptr -0x1e[BP] 
2217    01 F7                     ADD         DI,SI 
2219    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
221C    84 C0                     TEST        AL,AL 
221E    74 BF                     JE          L$346 
2220    3C 41                     CMP         AL,0x41 
2222    72 E1                     JB          L$348 
2224    3C 5A                     CMP         AL,0x5a 
2226    77 DD                     JA          L$348 
2228    30 E4                     XOR         AH,AH 
222A    89 C2                     MOV         DX,AX 
222C    83 C2 20                  ADD         DX,0x0020 
222F    EB D8                     JMP         L$349 
2231                          L$351:
2231    E9 AC 06                  JMP         L$448 
2234                          L$352:
2234    8D 4F 05                  LEA         CX,0x5[BX] 
2237    89 C8                     MOV         AX,CX 
2239    8B 56 D2                  MOV         DX,word ptr -0x2e[BP] 
223C    9A 00 00 00 00            CALL        strlen_ 
2241    40                        INC         AX 
2242    50                        PUSH        AX 
2243    8D 47 01                  LEA         AX,0x1[BX] 
2246    89 CB                     MOV         BX,CX 
2248    8B 4E D2                  MOV         CX,word ptr -0x2e[BP] 
224B    89 CA                     MOV         DX,CX 
224D    9A 00 00 00 00            CALL        memmove_ 
2252    EB 81                     JMP         L$345 
2254                          L$353:
2254    BB E0 00                  MOV         BX,offset L$549 
2257    B9 00 00                  MOV         CX,Interface_DATA2 
225A    89 F0                     MOV         AX,SI 
225C    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
225F    9A 00 00 00 00            CALL        strstr_ 
2264    3B 56 F8                  CMP         DX,word ptr -0x8[BP] 
2267    75 5F                     JNE         L$358 
2269    39 F0                     CMP         AX,SI 
226B    75 5B                     JNE         L$358 
226D    BB E3 00                  MOV         BX,offset L$550 
2270    B9 00 00                  MOV         CX,Interface_DATA2 
2273    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2276    8C D2                     MOV         DX,SS 
2278    9A 00 00 00 00            CALL        strcpy_ 
227D    89 F3                     MOV         BX,SI 
227F    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
2282    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
2285    8C D2                     MOV         DX,SS 
2287    9A 00 00 00 00            CALL        strcpy_ 
228C    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
228F    16                        PUSH        SS 
2290    1F                        POP         DS 
2291    EB 01                     JMP         L$355 
2293                          L$354:
2293    43                        INC         BX 
2294                          L$355:
2294    8A 07                     MOV         AL,byte ptr [BX] 
2296    84 C0                     TEST        AL,AL 
2298    74 09                     JE          L$356 
229A    3C 5C                     CMP         AL,0x5c 
229C    75 F5                     JNE         L$354 
229E    C6 07 2F                  MOV         byte ptr [BX],0x2f 
22A1    EB F0                     JMP         L$354 
22A3                          L$356:
22A3    BB C9 00                  MOV         BX,offset L$544 
22A6    B9 00 00                  MOV         CX,Interface_DATA2 
22A9    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
22AC    8C D2                     MOV         DX,SS 
22AE    9A 00 00 00 00            CALL        strstr_ 
22B3    85 D2                     TEST        DX,DX 
22B5    75 04                     JNE         L$357 
22B7    85 C0                     TEST        AX,AX 
22B9    74 10                     JE          L$359 
22BB                          L$357:
22BB    89 C3                     MOV         BX,AX 
22BD    43                        INC         BX 
22BE    43                        INC         BX 
22BF    89 D1                     MOV         CX,DX 
22C1    9A 00 00 00 00            CALL        strcpy_ 
22C6    EB DB                     JMP         L$356 
22C8                          L$358:
22C8    E9 51 01                  JMP         L$377 
22CB                          L$359:
22CB    BB CD 00                  MOV         BX,offset L$545 
22CE    B9 00 00                  MOV         CX,Interface_DATA2 
22D1    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
22D4    8C D2                     MOV         DX,SS 
22D6    9A 00 00 00 00            CALL        strstr_ 
22DB    89 46 D8                  MOV         word ptr -0x28[BP],AX 
22DE    89 D7                     MOV         DI,DX 
22E0    BB D2 00                  MOV         BX,offset L$546 
22E3    B9 00 00                  MOV         CX,Interface_DATA2 
22E6    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
22E9    8C D2                     MOV         DX,SS 
22EB    9A 00 00 00 00            CALL        strstr_ 
22F0    89 C1                     MOV         CX,AX 
22F2    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
22F5    85 D2                     TEST        DX,DX 
22F7    75 04                     JNE         L$360 
22F9    85 C0                     TEST        AX,AX 
22FB    74 06                     JE          L$361 
22FD                          L$360:
22FD    83 C1 03                  ADD         CX,0x0003 
2300    89 4E E6                  MOV         word ptr -0x1a[BP],CX 
2303                          L$361:
2303    85 FF                     TEST        DI,DI 
2305    75 06                     JNE         L$362 
2307    83 7E D8 00               CMP         word ptr -0x28[BP],0x0000 
230B    74 24                     JE          L$364 
230D                          L$362:
230D    8B 46 D8                  MOV         AX,word ptr -0x28[BP] 
2310    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2313    76 1C                     JBE         L$364 
2315    89 7E EE                  MOV         word ptr -0x12[BP],DI 
2318    89 C6                     MOV         SI,AX 
231A    4E                        DEC         SI 
231B    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
231E                          L$363:
231E    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2322    76 0F                     JBE         L$365 
2324    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2327    74 0A                     JE          L$365 
2329    3B 76 E6                  CMP         SI,word ptr -0x1a[BP] 
232C    76 05                     JBE         L$365 
232E    4E                        DEC         SI 
232F    EB ED                     JMP         L$363 
2331                          L$364:
2331    EB 6A                     JMP         L$369 
2333                          L$365:
2333    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
2336    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2339    75 06                     JNE         L$366 
233B    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
233F    77 33                     JA          L$368 
2341                          L$366:
2341    85 FF                     TEST        DI,DI 
2343    75 06                     JNE         L$367 
2345    83 7E D8 00               CMP         word ptr -0x28[BP],0x0000 
2349    74 52                     JE          L$369 
234B                          L$367:
234B    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
234E    83 C3 03                  ADD         BX,0x0003 
2351    89 F9                     MOV         CX,DI 
2353    8B 46 D8                  MOV         AX,word ptr -0x28[BP] 
2356    89 FA                     MOV         DX,DI 
2358    9A 00 00 00 00            CALL        strcpy_ 
235D    BB DB 00                  MOV         BX,offset L$548 
2360    B9 00 00                  MOV         CX,Interface_DATA2 
2363    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2366    8C D2                     MOV         DX,SS 
2368    9A 00 00 00 00            CALL        strstr_ 
236D    89 46 D8                  MOV         word ptr -0x28[BP],AX 
2370    89 D7                     MOV         DI,DX 
2372    EB CD                     JMP         L$366 
2374                          L$368:
2374    8B 5E D8                  MOV         BX,word ptr -0x28[BP] 
2377    83 C3 03                  ADD         BX,0x0003 
237A    89 F9                     MOV         CX,DI 
237C    89 F0                     MOV         AX,SI 
237E    8C DA                     MOV         DX,DS 
2380    9A 00 00 00 00            CALL        strcpy_ 
2385    BB D6 00                  MOV         BX,offset L$547 
2388    B9 00 00                  MOV         CX,Interface_DATA2 
238B    89 F0                     MOV         AX,SI 
238D    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
2390    9A 00 00 00 00            CALL        strstr_ 
2395    89 46 D8                  MOV         word ptr -0x28[BP],AX 
2398    89 D7                     MOV         DI,DX 
239A    E9 66 FF                  JMP         L$361 
239D                          L$369:
239D    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
23A0    8C 56 F6                  MOV         word ptr -0xa[BP],SS 
23A3    16                        PUSH        SS 
23A4    07                        POP         ES 
23A5    EB 01                     JMP         L$371 
23A7                          L$370:
23A7    43                        INC         BX 
23A8                          L$371:
23A8    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
23AB    80 3F 00                  CMP         byte ptr [BX],0x00 
23AE    74 49                     JE          L$375 
23B0    89 5E E0                  MOV         word ptr -0x20[BP],BX 
23B3    8C D9                     MOV         CX,DS 
23B5    8D 7E C0                  LEA         DI,-0x40[BP] 
23B8    16                        PUSH        SS 
23B9    1F                        POP         DS 
23BA    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
23BD    A5                        MOVSW       
23BE    A5                        MOVSW       
23BF    A4                        MOVSB       
23C0    8E D9                     MOV         DS,CX 
23C2    80 3F 26                  CMP         byte ptr [BX],0x26 
23C5    75 E0                     JNE         L$370 
23C7    31 F6                     XOR         SI,SI 
23C9    8E D9                     MOV         DS,CX 
23CB    EB 0F                     JMP         L$374 
23CD                          L$372:
23CD    30 E4                     XOR         AH,AH 
23CF    89 C2                     MOV         DX,AX 
23D1                          L$373:
23D1    3A 52 C0                  CMP         DL,byte ptr -0x40[BP+SI] 
23D4    75 D1                     JNE         L$370 
23D6    46                        INC         SI 
23D7    83 FE 04                  CMP         SI,0x0004 
23DA    7D 20                     JGE         L$376 
23DC                          L$374:
23DC    8B 7E E0                  MOV         DI,word ptr -0x20[BP] 
23DF    01 F7                     ADD         DI,SI 
23E1    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
23E4    84 C0                     TEST        AL,AL 
23E6    74 BF                     JE          L$370 
23E8    3C 41                     CMP         AL,0x41 
23EA    72 E1                     JB          L$372 
23EC    3C 5A                     CMP         AL,0x5a 
23EE    77 DD                     JA          L$372 
23F0    30 E4                     XOR         AH,AH 
23F2    89 C2                     MOV         DX,AX 
23F4    83 C2 20                  ADD         DX,0x0020 
23F7    EB D8                     JMP         L$373 
23F9                          L$375:
23F9    E9 E4 04                  JMP         L$448 
23FC                          L$376:
23FC    8D 4F 05                  LEA         CX,0x5[BX] 
23FF    89 C8                     MOV         AX,CX 
2401    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
2404    9A 00 00 00 00            CALL        strlen_ 
2409    40                        INC         AX 
240A    50                        PUSH        AX 
240B    8D 47 01                  LEA         AX,0x1[BX] 
240E    89 CB                     MOV         BX,CX 
2410    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
2413    89 CA                     MOV         DX,CX 
2415    9A 00 00 00 00            CALL        memmove_ 
241A    EB 81                     JMP         L$369 
241C                          L$377:
241C    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
241F    80 3C 23                  CMP         byte ptr [SI],0x23 
2422    75 5B                     JNE         L$382 
2424    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
2427    89 F9                     MOV         CX,DI 
2429    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
242C    8C D2                     MOV         DX,SS 
242E    9A 00 00 00 00            CALL        strcpy_ 
2433    BB 23 00                  MOV         BX,0x0023 
2436    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2439    8C D2                     MOV         DX,SS 
243B    9A 00 00 00 00            CALL        strchr_ 
2440    89 C3                     MOV         BX,AX 
2442    85 D2                     TEST        DX,DX 
2444    75 04                     JNE         L$378 
2446    85 C0                     TEST        AX,AX 
2448    74 05                     JE          L$379 
244A                          L$378:
244A    8E DA                     MOV         DS,DX 
244C    C6 07 00                  MOV         byte ptr [BX],0x00 
244F                          L$379:
244F    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2452    8C D2                     MOV         DX,SS 
2454    9A 00 00 00 00            CALL        strlen_ 
2459    8C D2                     MOV         DX,SS 
245B    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
245E    89 F3                     MOV         BX,SI 
2460    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
2463    9A 00 00 00 00            CALL        strcpy_ 
2468    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
246B    16                        PUSH        SS 
246C    1F                        POP         DS 
246D    EB 01                     JMP         L$381 
246F                          L$380:
246F    43                        INC         BX 
2470                          L$381:
2470    8A 07                     MOV         AL,byte ptr [BX] 
2472    84 C0                     TEST        AL,AL 
2474    74 0C                     JE          L$383 
2476    3C 5C                     CMP         AL,0x5c 
2478    75 F5                     JNE         L$380 
247A    C6 07 2F                  MOV         byte ptr [BX],0x2f 
247D    EB F0                     JMP         L$380 
247F                          L$382:
247F    E9 76 01                  JMP         L$403 
2482                          L$383:
2482    BB C9 00                  MOV         BX,offset L$544 
2485    B9 00 00                  MOV         CX,Interface_DATA2 
2488    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
248B    8C D2                     MOV         DX,SS 
248D    9A 00 00 00 00            CALL        strstr_ 
2492    85 D2                     TEST        DX,DX 
2494    75 04                     JNE         L$384 
2496    85 C0                     TEST        AX,AX 
2498    74 0D                     JE          L$385 
249A                          L$384:
249A    89 C3                     MOV         BX,AX 
249C    43                        INC         BX 
249D    43                        INC         BX 
249E    89 D1                     MOV         CX,DX 
24A0    9A 00 00 00 00            CALL        strcpy_ 
24A5    EB DB                     JMP         L$383 
24A7                          L$385:
24A7    BB CD 00                  MOV         BX,offset L$545 
24AA    B9 00 00                  MOV         CX,Interface_DATA2 
24AD    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
24B0    8C D2                     MOV         DX,SS 
24B2    9A 00 00 00 00            CALL        strstr_ 
24B7    89 46 FC                  MOV         word ptr -0x4[BP],AX 
24BA    89 D7                     MOV         DI,DX 
24BC    BB D2 00                  MOV         BX,offset L$546 
24BF    B9 00 00                  MOV         CX,Interface_DATA2 
24C2    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
24C5    8C D2                     MOV         DX,SS 
24C7    9A 00 00 00 00            CALL        strstr_ 
24CC    89 C1                     MOV         CX,AX 
24CE    89 46 E8                  MOV         word ptr -0x18[BP],AX 
24D1    85 D2                     TEST        DX,DX 
24D3    75 04                     JNE         L$386 
24D5    85 C0                     TEST        AX,AX 
24D7    74 06                     JE          L$387 
24D9                          L$386:
24D9    83 C1 03                  ADD         CX,0x0003 
24DC    89 4E E8                  MOV         word ptr -0x18[BP],CX 
24DF                          L$387:
24DF    85 FF                     TEST        DI,DI 
24E1    75 06                     JNE         L$388 
24E3    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
24E7    74 24                     JE          L$390 
24E9                          L$388:
24E9    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
24EC    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
24EF    76 1C                     JBE         L$390 
24F1    89 7E F4                  MOV         word ptr -0xc[BP],DI 
24F4    89 C6                     MOV         SI,AX 
24F6    4E                        DEC         SI 
24F7    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
24FA                          L$389:
24FA    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
24FE    76 0F                     JBE         L$391 
2500    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2503    74 0A                     JE          L$391 
2505    3B 76 E8                  CMP         SI,word ptr -0x18[BP] 
2508    76 05                     JBE         L$391 
250A    4E                        DEC         SI 
250B    EB ED                     JMP         L$389 
250D                          L$390:
250D    EB 6A                     JMP         L$395 
250F                          L$391:
250F    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
2512    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2515    75 06                     JNE         L$392 
2517    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
251B    77 33                     JA          L$394 
251D                          L$392:
251D    85 FF                     TEST        DI,DI 
251F    75 06                     JNE         L$393 
2521    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
2525    74 52                     JE          L$395 
2527                          L$393:
2527    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
252A    83 C3 03                  ADD         BX,0x0003 
252D    89 F9                     MOV         CX,DI 
252F    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
2532    89 FA                     MOV         DX,DI 
2534    9A 00 00 00 00            CALL        strcpy_ 
2539    BB DB 00                  MOV         BX,offset L$548 
253C    B9 00 00                  MOV         CX,Interface_DATA2 
253F    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2542    8C D2                     MOV         DX,SS 
2544    9A 00 00 00 00            CALL        strstr_ 
2549    89 46 FC                  MOV         word ptr -0x4[BP],AX 
254C    89 D7                     MOV         DI,DX 
254E    EB CD                     JMP         L$392 
2550                          L$394:
2550    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
2553    83 C3 03                  ADD         BX,0x0003 
2556    89 F9                     MOV         CX,DI 
2558    89 F0                     MOV         AX,SI 
255A    8C DA                     MOV         DX,DS 
255C    9A 00 00 00 00            CALL        strcpy_ 
2561    BB D6 00                  MOV         BX,offset L$547 
2564    B9 00 00                  MOV         CX,Interface_DATA2 
2567    89 F0                     MOV         AX,SI 
2569    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
256C    9A 00 00 00 00            CALL        strstr_ 
2571    89 46 FC                  MOV         word ptr -0x4[BP],AX 
2574    89 D7                     MOV         DI,DX 
2576    E9 66 FF                  JMP         L$387 
2579                          L$395:
2579    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
257C    8C 56 EC                  MOV         word ptr -0x14[BP],SS 
257F    16                        PUSH        SS 
2580    07                        POP         ES 
2581    EB 01                     JMP         L$397 
2583                          L$396:
2583    43                        INC         BX 
2584                          L$397:
2584    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
2587    80 3F 00                  CMP         byte ptr [BX],0x00 
258A    74 49                     JE          L$401 
258C    89 5E DE                  MOV         word ptr -0x22[BP],BX 
258F    8C D9                     MOV         CX,DS 
2591    8D 7E BA                  LEA         DI,-0x46[BP] 
2594    16                        PUSH        SS 
2595    1F                        POP         DS 
2596    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
2599    A5                        MOVSW       
259A    A5                        MOVSW       
259B    A4                        MOVSB       
259C    8E D9                     MOV         DS,CX 
259E    80 3F 26                  CMP         byte ptr [BX],0x26 
25A1    75 E0                     JNE         L$396 
25A3    31 F6                     XOR         SI,SI 
25A5    8E D9                     MOV         DS,CX 
25A7    EB 0F                     JMP         L$400 
25A9                          L$398:
25A9    30 E4                     XOR         AH,AH 
25AB    89 C2                     MOV         DX,AX 
25AD                          L$399:
25AD    3A 52 BA                  CMP         DL,byte ptr -0x46[BP+SI] 
25B0    75 D1                     JNE         L$396 
25B2    46                        INC         SI 
25B3    83 FE 04                  CMP         SI,0x0004 
25B6    7D 20                     JGE         L$402 
25B8                          L$400:
25B8    8B 7E DE                  MOV         DI,word ptr -0x22[BP] 
25BB    01 F7                     ADD         DI,SI 
25BD    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
25C0    84 C0                     TEST        AL,AL 
25C2    74 BF                     JE          L$396 
25C4    3C 41                     CMP         AL,0x41 
25C6    72 E1                     JB          L$398 
25C8    3C 5A                     CMP         AL,0x5a 
25CA    77 DD                     JA          L$398 
25CC    30 E4                     XOR         AH,AH 
25CE    89 C2                     MOV         DX,AX 
25D0    83 C2 20                  ADD         DX,0x0020 
25D3    EB D8                     JMP         L$399 
25D5                          L$401:
25D5    E9 08 03                  JMP         L$448 
25D8                          L$402:
25D8    8D 4F 05                  LEA         CX,0x5[BX] 
25DB    89 C8                     MOV         AX,CX 
25DD    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
25E0    9A 00 00 00 00            CALL        strlen_ 
25E5    40                        INC         AX 
25E6    50                        PUSH        AX 
25E7    8D 47 01                  LEA         AX,0x1[BX] 
25EA    89 CB                     MOV         BX,CX 
25EC    8B 4E EC                  MOV         CX,word ptr -0x14[BP] 
25EF    89 CA                     MOV         DX,CX 
25F1    9A 00 00 00 00            CALL        memmove_ 
25F6    EB 81                     JMP         L$395 
25F8                          L$403:
25F8    BB 3F 00                  MOV         BX,0x003f 
25FB    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
25FE    89 FA                     MOV         DX,DI 
2600    9A 00 00 00 00            CALL        strchr_ 
2605    89 C1                     MOV         CX,AX 
2607    85 D2                     TEST        DX,DX 
2609    75 04                     JNE         L$404 
260B    85 C0                     TEST        AX,AX 
260D    74 3C                     JE          L$408 
260F                          L$404:
260F    BB 2F 00                  MOV         BX,0x002f 
2612    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
2615    89 FA                     MOV         DX,DI 
2617    9A 00 00 00 00            CALL        strchr_ 
261C                          L$405:
261C    89 46 D4                  MOV         word ptr -0x2c[BP],AX 
261F    89 56 D6                  MOV         word ptr -0x2a[BP],DX 
2622    83 7E D6 00               CMP         word ptr -0x2a[BP],0x0000 
2626    75 06                     JNE         L$406 
2628    83 7E D4 00               CMP         word ptr -0x2c[BP],0x0000 
262C    74 3D                     JE          L$410 
262E                          L$406:
262E    8B 46 D4                  MOV         AX,word ptr -0x2c[BP] 
2631    40                        INC         AX 
2632    BB 2F 00                  MOV         BX,0x002f 
2635    8B 56 D6                  MOV         DX,word ptr -0x2a[BP] 
2638    9A 00 00 00 00            CALL        strchr_ 
263D    85 D2                     TEST        DX,DX 
263F    75 04                     JNE         L$407 
2641    85 C0                     TEST        AX,AX 
2643    74 5C                     JE          L$413 
2645                          L$407:
2645    39 C8                     CMP         AX,CX 
2647    73 58                     JAE         L$413 
2649    EB D1                     JMP         L$405 
264B                          L$408:
264B    BB E9 00                  MOV         BX,offset L$551 
264E    B9 00 00                  MOV         CX,Interface_DATA2 
2651    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
2654    89 FA                     MOV         DX,DI 
2656    9A 00 00 00 00            CALL        strstr_ 
265B    85 D2                     TEST        DX,DX 
265D    75 04                     JNE         L$409 
265F    85 C0                     TEST        AX,AX 
2661    74 0A                     JE          L$411 
2663                          L$409:
2663    05 03 00                  ADD         AX,0x0003 
2666    BB 2F 00                  MOV         BX,0x002f 
2669    EB 0A                     JMP         L$412 
266B                          L$410:
266B    EB 34                     JMP         L$413 
266D                          L$411:
266D    BB 2F 00                  MOV         BX,0x002f 
2670    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
2673    89 FA                     MOV         DX,DI 
2675                          L$412:
2675    9A 00 00 00 00            CALL        strrchr_ 
267A    89 46 D4                  MOV         word ptr -0x2c[BP],AX 
267D    89 56 D6                  MOV         word ptr -0x2a[BP],DX 
2680    83 7E D6 00               CMP         word ptr -0x2a[BP],0x0000 
2684    75 1B                     JNE         L$413 
2686    83 7E D4 00               CMP         word ptr -0x2c[BP],0x0000 
268A    75 15                     JNE         L$413 
268C    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
268F    89 FA                     MOV         DX,DI 
2691    9A 00 00 00 00            CALL        strlen_ 
2696    89 7E D6                  MOV         word ptr -0x2a[BP],DI 
2699    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
269C    01 C2                     ADD         DX,AX 
269E    89 56 D4                  MOV         word ptr -0x2c[BP],DX 
26A1                          L$413:
26A1    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
26A4    80 3C 2F                  CMP         byte ptr [SI],0x2f 
26A7    75 3C                     JNE         L$418 
26A9    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
26AC                          L$414:
26AC    80 3C 2F                  CMP         byte ptr [SI],0x2f 
26AF    75 03                     JNE         L$415 
26B1    46                        INC         SI 
26B2    EB F8                     JMP         L$414 
26B4                          L$415:
26B4    BB ED 00                  MOV         BX,offset L$552 
26B7    B9 00 00                  MOV         CX,Interface_DATA2 
26BA    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
26BD    89 FA                     MOV         DX,DI 
26BF    9A 00 00 00 00            CALL        strstr_ 
26C4    85 D2                     TEST        DX,DX 
26C6    75 04                     JNE         L$416 
26C8    85 C0                     TEST        AX,AX 
26CA    74 19                     JE          L$418 
26CC                          L$416:
26CC    05 03 00                  ADD         AX,0x0003 
26CF    BB 2F 00                  MOV         BX,0x002f 
26D2    9A 00 00 00 00            CALL        strchr_ 
26D7    85 D2                     TEST        DX,DX 
26D9    75 04                     JNE         L$417 
26DB    85 C0                     TEST        AX,AX 
26DD    74 06                     JE          L$418 
26DF                          L$417:
26DF    89 46 D4                  MOV         word ptr -0x2c[BP],AX 
26E2    89 56 D6                  MOV         word ptr -0x2a[BP],DX 
26E5                          L$418:
26E5    83 7E D6 00               CMP         word ptr -0x2a[BP],0x0000 
26E9    75 06                     JNE         L$419 
26EB    83 7E D4 00               CMP         word ptr -0x2c[BP],0x0000 
26EF    74 44                     JE          L$424 
26F1                          L$419:
26F1    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
26F4    16                        PUSH        SS 
26F5    1F                        POP         DS 
26F6    8B 4E DC                  MOV         CX,word ptr -0x24[BP] 
26F9    89 7E EA                  MOV         word ptr -0x16[BP],DI 
26FC    EB 0C                     JMP         L$421 
26FE                          L$420:
26FE    8E C2                     MOV         ES,DX 
2700    89 CF                     MOV         DI,CX 
2702    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
2705    88 17                     MOV         byte ptr [BX],DL 
2707    89 C3                     MOV         BX,AX 
2709    41                        INC         CX 
270A                          L$421:
270A    8D 47 01                  LEA         AX,0x1[BX] 
270D    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
2710    3B 56 D6                  CMP         DX,word ptr -0x2a[BP] 
2713    75 E9                     JNE         L$420 
2715    3B 4E D4                  CMP         CX,word ptr -0x2c[BP] 
2718    75 E4                     JNE         L$420 
271A    C6 07 2F                  MOV         byte ptr [BX],0x2f 
271D    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
2720    89 C3                     MOV         BX,AX 
2722    8E C2                     MOV         ES,DX 
2724    EB 04                     JMP         L$423 
2726                          L$422:
2726    88 07                     MOV         byte ptr [BX],AL 
2728    43                        INC         BX 
2729    46                        INC         SI 
272A                          L$423:
272A    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
272D    84 C0                     TEST        AL,AL 
272F    75 F5                     JNE         L$422 
2731    88 07                     MOV         byte ptr [BX],AL 
2733    EB 1F                     JMP         L$425 
2735                          L$424:
2735    BB F1 00                  MOV         BX,offset L$553 
2738    B9 00 00                  MOV         CX,Interface_DATA2 
273B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
273E    8C D2                     MOV         DX,SS 
2740    9A 00 00 00 00            CALL        strcpy_ 
2745    89 F3                     MOV         BX,SI 
2747    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
274A    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
274D    8C D2                     MOV         DX,SS 
274F    9A 00 00 00 00            CALL        strcpy_ 
2754                          L$425:
2754    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2757    16                        PUSH        SS 
2758    1F                        POP         DS 
2759    EB 01                     JMP         L$427 
275B                          L$426:
275B    43                        INC         BX 
275C                          L$427:
275C    8A 07                     MOV         AL,byte ptr [BX] 
275E    84 C0                     TEST        AL,AL 
2760    74 09                     JE          L$428 
2762    3C 5C                     CMP         AL,0x5c 
2764    75 F5                     JNE         L$426 
2766    C6 07 2F                  MOV         byte ptr [BX],0x2f 
2769    EB F0                     JMP         L$426 
276B                          L$428:
276B    BB C9 00                  MOV         BX,offset L$544 
276E    B9 00 00                  MOV         CX,Interface_DATA2 
2771    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2774    8C D2                     MOV         DX,SS 
2776    9A 00 00 00 00            CALL        strstr_ 
277B    85 D2                     TEST        DX,DX 
277D    75 04                     JNE         L$429 
277F    85 C0                     TEST        AX,AX 
2781    74 0D                     JE          L$430 
2783                          L$429:
2783    89 C3                     MOV         BX,AX 
2785    43                        INC         BX 
2786    43                        INC         BX 
2787    89 D1                     MOV         CX,DX 
2789    9A 00 00 00 00            CALL        strcpy_ 
278E    EB DB                     JMP         L$428 
2790                          L$430:
2790    BB CD 00                  MOV         BX,offset L$545 
2793    B9 00 00                  MOV         CX,Interface_DATA2 
2796    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2799    8C D2                     MOV         DX,SS 
279B    9A 00 00 00 00            CALL        strstr_ 
27A0    89 46 FA                  MOV         word ptr -0x6[BP],AX 
27A3    89 D7                     MOV         DI,DX 
27A5    BB D2 00                  MOV         BX,offset L$546 
27A8    B9 00 00                  MOV         CX,Interface_DATA2 
27AB    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
27AE    8C D2                     MOV         DX,SS 
27B0    9A 00 00 00 00            CALL        strstr_ 
27B5    89 C1                     MOV         CX,AX 
27B7    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
27BA    85 D2                     TEST        DX,DX 
27BC    75 04                     JNE         L$431 
27BE    85 C0                     TEST        AX,AX 
27C0    74 06                     JE          L$432 
27C2                          L$431:
27C2    83 C1 03                  ADD         CX,0x0003 
27C5    89 4E E4                  MOV         word ptr -0x1c[BP],CX 
27C8                          L$432:
27C8    85 FF                     TEST        DI,DI 
27CA    75 06                     JNE         L$433 
27CC    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
27D0    74 24                     JE          L$435 
27D2                          L$433:
27D2    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
27D5    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
27D8    76 1C                     JBE         L$435 
27DA    89 7E F2                  MOV         word ptr -0xe[BP],DI 
27DD    89 C6                     MOV         SI,AX 
27DF    4E                        DEC         SI 
27E0    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
27E3                          L$434:
27E3    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
27E7    76 0F                     JBE         L$436 
27E9    80 3C 2F                  CMP         byte ptr [SI],0x2f 
27EC    74 0A                     JE          L$436 
27EE    3B 76 E4                  CMP         SI,word ptr -0x1c[BP] 
27F1    76 05                     JBE         L$436 
27F3    4E                        DEC         SI 
27F4    EB ED                     JMP         L$434 
27F6                          L$435:
27F6    EB 6A                     JMP         L$440 
27F8                          L$436:
27F8    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
27FB    80 3C 2F                  CMP         byte ptr [SI],0x2f 
27FE    75 06                     JNE         L$437 
2800    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2804    77 33                     JA          L$439 
2806                          L$437:
2806    85 FF                     TEST        DI,DI 
2808    75 06                     JNE         L$438 
280A    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
280E    74 52                     JE          L$440 
2810                          L$438:
2810    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
2813    83 C3 03                  ADD         BX,0x0003 
2816    89 F9                     MOV         CX,DI 
2818    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
281B    89 FA                     MOV         DX,DI 
281D    9A 00 00 00 00            CALL        strcpy_ 
2822    BB DB 00                  MOV         BX,offset L$548 
2825    B9 00 00                  MOV         CX,Interface_DATA2 
2828    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
282B    8C D2                     MOV         DX,SS 
282D    9A 00 00 00 00            CALL        strstr_ 
2832    89 46 FA                  MOV         word ptr -0x6[BP],AX 
2835    89 D7                     MOV         DI,DX 
2837    EB CD                     JMP         L$437 
2839                          L$439:
2839    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
283C    83 C3 03                  ADD         BX,0x0003 
283F    89 F9                     MOV         CX,DI 
2841    89 F0                     MOV         AX,SI 
2843    8C DA                     MOV         DX,DS 
2845    9A 00 00 00 00            CALL        strcpy_ 
284A    BB D6 00                  MOV         BX,offset L$547 
284D    B9 00 00                  MOV         CX,Interface_DATA2 
2850    89 F0                     MOV         AX,SI 
2852    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
2855    9A 00 00 00 00            CALL        strstr_ 
285A    89 46 FA                  MOV         word ptr -0x6[BP],AX 
285D    89 D7                     MOV         DI,DX 
285F    E9 66 FF                  JMP         L$432 
2862                          L$440:
2862    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2865    8C 56 D0                  MOV         word ptr -0x30[BP],SS 
2868    16                        PUSH        SS 
2869    07                        POP         ES 
286A    EB 01                     JMP         L$442 
286C                          L$441:
286C    43                        INC         BX 
286D                          L$442:
286D    8E 5E D0                  MOV         DS,word ptr -0x30[BP] 
2870    80 3F 00                  CMP         byte ptr [BX],0x00 
2873    74 49                     JE          L$446 
2875    89 5E CE                  MOV         word ptr -0x32[BP],BX 
2878    8C D9                     MOV         CX,DS 
287A    8D 7E B4                  LEA         DI,-0x4c[BP] 
287D    16                        PUSH        SS 
287E    1F                        POP         DS 
287F    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
2882    A5                        MOVSW       
2883    A5                        MOVSW       
2884    A4                        MOVSB       
2885    8E D9                     MOV         DS,CX 
2887    80 3F 26                  CMP         byte ptr [BX],0x26 
288A    75 E0                     JNE         L$441 
288C    31 F6                     XOR         SI,SI 
288E    8E D9                     MOV         DS,CX 
2890    EB 0F                     JMP         L$445 
2892                          L$443:
2892    30 E4                     XOR         AH,AH 
2894    89 C2                     MOV         DX,AX 
2896                          L$444:
2896    3A 52 B4                  CMP         DL,byte ptr -0x4c[BP+SI] 
2899    75 D1                     JNE         L$441 
289B    46                        INC         SI 
289C    83 FE 04                  CMP         SI,0x0004 
289F    7D 1F                     JGE         L$447 
28A1                          L$445:
28A1    8B 7E CE                  MOV         DI,word ptr -0x32[BP] 
28A4    01 F7                     ADD         DI,SI 
28A6    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
28A9    84 C0                     TEST        AL,AL 
28AB    74 BF                     JE          L$441 
28AD    3C 41                     CMP         AL,0x41 
28AF    72 E1                     JB          L$443 
28B1    3C 5A                     CMP         AL,0x5a 
28B3    77 DD                     JA          L$443 
28B5    30 E4                     XOR         AH,AH 
28B7    89 C2                     MOV         DX,AX 
28B9    83 C2 20                  ADD         DX,0x0020 
28BC    EB D8                     JMP         L$444 
28BE                          L$446:
28BE    EB 20                     JMP         L$448 
28C0                          L$447:
28C0    8D 4F 05                  LEA         CX,0x5[BX] 
28C3    89 C8                     MOV         AX,CX 
28C5    8B 56 D0                  MOV         DX,word ptr -0x30[BP] 
28C8    9A 00 00 00 00            CALL        strlen_ 
28CD    40                        INC         AX 
28CE    50                        PUSH        AX 
28CF    8D 47 01                  LEA         AX,0x1[BX] 
28D2    89 CB                     MOV         BX,CX 
28D4    8B 4E D0                  MOV         CX,word ptr -0x30[BP] 
28D7    89 CA                     MOV         DX,CX 
28D9    9A 00 00 00 00            CALL        memmove_ 
28DE    EB 82                     JMP         L$440 
28E0                          L$448:
28E0    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
28E3    8C D0                     MOV         AX,SS 
28E5    8E 5E 98                  MOV         DS,word ptr -0x68[BP] 
28E8    8B 76 9A                  MOV         SI,word ptr -0x66[BP] 
28EB    8B B4 14 02               MOV         SI,word ptr 0x214[SI] 
28EF    8B 7E 9A                  MOV         DI,word ptr -0x66[BP] 
28F2    8B 95 16 02               MOV         DX,word ptr 0x216[DI] 
28F6    89 C1                     MOV         CX,AX 
28F8    89 F0                     MOV         AX,SI 
28FA                          L$449:
28FA    9A 00 00 00 00            CALL        void far App::DownloadURL( char const far * ) 
28FF    E9 56 F4                  JMP         L$296 
2902                          L$450:
2902    8E 5E 98                  MOV         DS,word ptr -0x68[BP] 
2905    8B 5E 9A                  MOV         BX,word ptr -0x66[BP] 
2908    C5 B7 14 02               LDS         SI,dword ptr 0x214[BX] 
290C    8A 44 42                  MOV         AL,byte ptr 0x42[SI] 
290F    84 C0                     TEST        AL,AL 
2911    74 0B                     JE          L$451 
2913    8D 5C 42                  LEA         BX,0x42[SI] 
2916    8C D9                     MOV         CX,DS 
2918    89 F0                     MOV         AX,SI 
291A    8C DA                     MOV         DX,DS 
291C    EB DC                     JMP         L$449 
291E                          L$451:
291E    30 E4                     XOR         AH,AH 
2920    50                        PUSH        AX 
2921    BB 27 03                  MOV         BX,offset L$583 
2924                          L$452:
2924    B9 00 00                  MOV         CX,Interface_DATA2 
2927                          L$453:
2927    8B 46 9A                  MOV         AX,word ptr -0x66[BP] 
292A    8B 56 98                  MOV         DX,word ptr -0x68[BP] 
292D    0E                        PUSH        CS 
292E    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
2931    E9 24 F4                  JMP         L$296 
2934                          L$454:
2934    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
2938    24 01                     AND         AL,0x01 
293A    75 04                     JNE         L$455 
293C    B0 01                     MOV         AL,0x01 
293E    EB 02                     JMP         L$456 
2940                          L$455:
2940    30 C0                     XOR         AL,AL 
2942                          L$456:
2942    24 01                     AND         AL,0x01 
2944    36 80 26 00 00 FE         AND         byte ptr SS:AppConfig far App::config,0xfe 
294A    36 08 06 00 00            OR          byte ptr SS:AppConfig far App::config,AL 
294F    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
2953    24 01                     AND         AL,0x01 
2955    74 36                     JE          L$458 
2957    9A 00 00 00 00            CALL        void far ImageDecoder::Allocate() 
295C    31 C0                     XOR         AX,AX 
295E    50                        PUSH        AX 
295F    BB 43 03                  MOV         BX,offset L$584 
2962    B9 00 00                  MOV         CX,Interface_DATA2 
2965    8B 46 9A                  MOV         AX,word ptr -0x66[BP] 
2968    8B 56 98                  MOV         DX,word ptr -0x68[BP] 
296B    0E                        PUSH        CS 
296C    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
296F                          L$457:
296F    8E 5E 98                  MOV         DS,word ptr -0x68[BP] 
2972    8B 5E 9A                  MOV         BX,word ptr -0x66[BP] 
2975    C5 B7 14 02               LDS         SI,dword ptr 0x214[BX] 
2979    8B 9C 5A 02               MOV         BX,word ptr 0x25a[SI] 
297D    8B 8C 5C 02               MOV         CX,word ptr 0x25c[SI] 
2981    89 F0                     MOV         AX,SI 
2983    8C DA                     MOV         DX,DS 
2985    9A 00 00 00 00            CALL        void far App::LoadImageNodeContent( Node far * ) 
298A    E9 CB F3                  JMP         L$296 
298D                          L$458:
298D    30 E4                     XOR         AH,AH 
298F    50                        PUSH        AX 
2990    BB 4E 03                  MOV         BX,offset L$585 
2993    EB 8F                     JMP         L$452 
2995                          L$459:
2995    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
2999    24 01                     AND         AL,0x01 
299B    75 03                     JNE         L$461 
299D                          L$460:
299D    E9 B8 F3                  JMP         L$296 
29A0                          L$461:
29A0    B1 03                     MOV         CL,0x03 
29A2    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
29A6    D2 E8                     SHR         AL,CL 
29A8    24 01                     AND         AL,0x01 
29AA    75 04                     JNE         L$462 
29AC    B0 01                     MOV         AL,0x01 
29AE    EB 02                     JMP         L$463 
29B0                          L$462:
29B0    30 C0                     XOR         AL,AL 
29B2                          L$463:
29B2    24 01                     AND         AL,0x01 
29B4    36 80 26 01 00 F7         AND         byte ptr SS:AppConfig far App::config+0x1,0xf7 
29BA    B1 03                     MOV         CL,0x03 
29BC    D2 E0                     SHL         AL,CL 
29BE    36 08 06 01 00            OR          byte ptr SS:AppConfig far App::config+0x1,AL 
29C3    31 C0                     XOR         AX,AX 
29C5    50                        PUSH        AX 
29C6    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
29CA    D2 E8                     SHR         AL,CL 
29CC    24 01                     AND         AL,0x01 
29CE    74 05                     JE          L$464 
29D0    BB 5A 03                  MOV         BX,offset L$586 
29D3    EB 03                     JMP         L$465 
29D5                          L$464:
29D5    BB 63 03                  MOV         BX,offset L$587 
29D8                          L$465:
29D8    B8 00 00                  MOV         AX,Interface_DATA2 
29DB    89 C1                     MOV         CX,AX 
29DD    8B 46 9A                  MOV         AX,word ptr -0x66[BP] 
29E0    8B 56 98                  MOV         DX,word ptr -0x68[BP] 
29E3    0E                        PUSH        CS 
29E4    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
29E7    B1 03                     MOV         CL,0x03 
29E9    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
29ED    D2 E8                     SHR         AL,CL 
29EF    24 01                     AND         AL,0x01 
29F1    74 AA                     JE          L$460 
29F3    E9 79 FF                  JMP         L$457 
29F6                          L$466:
29F6    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
29FA    24 01                     AND         AL,0x01 
29FC    74 9F                     JE          L$460 
29FE    B1 04                     MOV         CL,0x04 
2A00    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2A04    D2 E8                     SHR         AL,CL 
2A06    24 01                     AND         AL,0x01 
2A08    75 04                     JNE         L$467 
2A0A    B0 01                     MOV         AL,0x01 
2A0C    EB 02                     JMP         L$468 
2A0E                          L$467:
2A0E    30 C0                     XOR         AL,AL 
2A10                          L$468:
2A10    24 01                     AND         AL,0x01 
2A12    36 80 26 01 00 EF         AND         byte ptr SS:AppConfig far App::config+0x1,0xef 
2A18    B1 04                     MOV         CL,0x04 
2A1A    D2 E0                     SHL         AL,CL 
2A1C    36 08 06 01 00            OR          byte ptr SS:AppConfig far App::config+0x1,AL 
2A21    31 C0                     XOR         AX,AX 
2A23    50                        PUSH        AX 
2A24    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2A28    D2 E8                     SHR         AL,CL 
2A2A    24 01                     AND         AL,0x01 
2A2C    74 05                     JE          L$469 
2A2E    BB 6D 03                  MOV         BX,offset L$588 
2A31    EB 03                     JMP         L$470 
2A33                          L$469:
2A33    BB 7C 03                  MOV         BX,offset L$589 
2A36                          L$470:
2A36    B8 00 00                  MOV         AX,Interface_DATA2 
2A39    89 C1                     MOV         CX,AX 
2A3B    E9 E9 FE                  JMP         L$453 

Routine Size: 2744 bytes,    Routine Base: Interface_TEXT + 1F86

2A3E                          bool far AppInterface::IsOverNode( Node far *, int, int ):
2A3E    56                        PUSH        SI 
2A3F    57                        PUSH        DI 
2A40    55                        PUSH        BP 
2A41    89 E5                     MOV         BP,SP 
2A43    50                        PUSH        AX 
2A44    50                        PUSH        AX 
2A45    89 C6                     MOV         SI,AX 
2A47    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2A4A    89 DF                     MOV         DI,BX 
2A4C    89 4E FC                  MOV         word ptr -0x4[BP],CX 
2A4F    85 C9                     TEST        CX,CX 
2A51    75 04                     JNE         L$471 
2A53    85 DB                     TEST        BX,BX 
2A55    74 23                     JE          L$474 
2A57                          L$471:
2A57    0E                        PUSH        CS 
2A58    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
2A5B    84 C0                     TEST        AL,AL 
2A5D    74 1D                     JE          L$475 
2A5F    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
2A62    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
2A65    89 F8                     MOV         AX,DI 
2A67    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
2A6A    9A 00 00 00 00            CALL        bool far Node::IsPointInsideChildren( int, int ) 
2A6F    84 C0                     TEST        AL,AL 
2A71    75 03                     JNE         L$473 
2A73                          L$472:
2A73    E9 BC EE                  JMP         L$284 
2A76                          L$473:
2A76    B0 01                     MOV         AL,0x01 
2A78    EB F9                     JMP         L$472 
2A7A                          L$474:
2A7A    EB 59                     JMP         L$476 
2A7C                          L$475:
2A7C    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
2A7F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2A82    3B 84 04 02               CMP         AX,word ptr 0x204[SI] 
2A86    7C 4D                     JL          L$476 
2A88    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
2A8B    3B 84 06 02               CMP         AX,word ptr 0x206[SI] 
2A8F    7C 44                     JL          L$476 
2A91    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2A95    03 84 08 02               ADD         AX,word ptr 0x208[SI] 
2A99    3B 46 0A                  CMP         AX,word ptr 0xa[BP] 
2A9C    7E 37                     JLE         L$476 
2A9E    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
2AA2    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
2AA6    3B 46 0C                  CMP         AX,word ptr 0xc[BP] 
2AA9    7E 2A                     JLE         L$476 
2AAB    8D 5E 0C                  LEA         BX,0xc[BP] 
2AAE    16                        PUSH        SS 
2AAF    53                        PUSH        BX 
2AB0    8C D1                     MOV         CX,SS 
2AB2    8D 5E 0A                  LEA         BX,0xa[BP] 
2AB5    89 F0                     MOV         AX,SI 
2AB7    8C DA                     MOV         DX,DS 
2AB9    0E                        PUSH        CS 
2ABA    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2ABD    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
2AC0    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
2AC3    89 F8                     MOV         AX,DI 
2AC5    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
2AC8    9A 00 00 00 00            CALL        bool far Node::IsPointInsideChildren( int, int ) 
2ACD    84 C0                     TEST        AL,AL 
2ACF    74 A2                     JE          L$472 
2AD1    B0 01                     MOV         AL,0x01 
2AD3    EB 9E                     JMP         L$472 
2AD5                          L$476:
2AD5    30 C0                     XOR         AL,AL 
2AD7    EB 9A                     JMP         L$472 

Routine Size: 155 bytes,    Routine Base: Interface_TEXT + 2A3E

2AD9                          Node far * far AppInterface::PickNode( int, int ):
2AD9    56                        PUSH        SI 
2ADA    57                        PUSH        DI 
2ADB    55                        PUSH        BP 
2ADC    89 E5                     MOV         BP,SP 
2ADE    83 EC 0A                  SUB         SP,0x000a 
2AE1    89 C6                     MOV         SI,AX 
2AE3    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2AE6    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2AE9    89 4E F6                  MOV         word ptr -0xa[BP],CX 
2AEC    8E DA                     MOV         DS,DX 
2AEE    C4 8C 50 02               LES         CX,dword ptr 0x250[SI] 
2AF2    89 CB                     MOV         BX,CX 
2AF4    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
2AF8    24 7F                     AND         AL,0x7f 
2AFA    34 C0                     XOR         AL,0xc0 
2AFC    04 40                     ADD         AL,0x40 
2AFE    98                        CBW         
2AFF    89 C3                     MOV         BX,AX 
2B01    D1 E3                     SHL         BX,0x01 
2B03    D1 E3                     SHL         BX,0x01 
2B05    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2B0A    8B 1D                     MOV         BX,word ptr [DI] 
2B0C    89 5E FC                  MOV         word ptr -0x4[BP],BX 
2B0F    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
2B12    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2B15    FF 76 F6                  PUSH        word ptr -0xa[BP] 
2B18    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2B1B    89 CB                     MOV         BX,CX 
2B1D    8C C1                     MOV         CX,ES 
2B1F    89 F8                     MOV         AX,DI 
2B21    8C DA                     MOV         DX,DS 
2B23    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
2B26    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
2B29    FF 5D 14                  CALL        dword ptr 0x14[DI] 
2B2C    89 D3                     MOV         BX,DX 
2B2E    85 D2                     TEST        DX,DX 
2B30    74 03                     JE          L$478 
2B32                          L$477:
2B32    E9 A3 00                  JMP         L$482 
2B35                          L$478:
2B35    85 C0                     TEST        AX,AX 
2B37    75 F9                     JNE         L$477 
2B39    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2B3C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2B3F    3B 84 04 02               CMP         AX,word ptr 0x204[SI] 
2B43    7D 03                     JGE         L$480 
2B45                          L$479:
2B45    E9 8C 00                  JMP         L$481 
2B48                          L$480:
2B48    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2B4B    3B 84 06 02               CMP         AX,word ptr 0x206[SI] 
2B4F    7C F4                     JL          L$479 
2B51    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2B55    03 84 08 02               ADD         AX,word ptr 0x208[SI] 
2B59    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
2B5C    7E E7                     JLE         L$479 
2B5E    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
2B62    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
2B66    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
2B69    7E 69                     JLE         L$481 
2B6B    8D 5E F6                  LEA         BX,-0xa[BP] 
2B6E    16                        PUSH        SS 
2B6F    53                        PUSH        BX 
2B70    8C D1                     MOV         CX,SS 
2B72    8D 5E FA                  LEA         BX,-0x6[BP] 
2B75    89 F0                     MOV         AX,SI 
2B77    8C DA                     MOV         DX,DS 
2B79    0E                        PUSH        CS 
2B7A    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2B7D    9A 00 00 00 00            CALL        Node far * far SelectNode::GetActiveDropDownNode() 
2B82    89 D3                     MOV         BX,DX 
2B84    85 D2                     TEST        DX,DX 
2B86    75 50                     JNE         L$482 
2B88    85 C0                     TEST        AX,AX 
2B8A    75 4C                     JNE         L$482 
2B8C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2B8F    C4 9C 14 02               LES         BX,dword ptr 0x214[SI] 
2B93    26 C4 BF 5A 02            LES         DI,dword ptr ES:0x25a[BX] 
2B98    26 8A 45 02               MOV         AL,byte ptr ES:0x2[DI] 
2B9C    24 7F                     AND         AL,0x7f 
2B9E    34 C0                     XOR         AL,0xc0 
2BA0    04 40                     ADD         AL,0x40 
2BA2    98                        CBW         
2BA3    89 C3                     MOV         BX,AX 
2BA5    D1 E3                     SHL         BX,0x01 
2BA7    D1 E3                     SHL         BX,0x01 
2BA9    36 C5 B7 00 00            LDS         SI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2BAE    8B 1C                     MOV         BX,word ptr [SI] 
2BB0    89 5E F8                  MOV         word ptr -0x8[BP],BX 
2BB3    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
2BB6    89 46 FC                  MOV         word ptr -0x4[BP],AX 
2BB9    FF 76 F6                  PUSH        word ptr -0xa[BP] 
2BBC    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2BBF    89 FB                     MOV         BX,DI 
2BC1    8C C1                     MOV         CX,ES 
2BC3    89 F0                     MOV         AX,SI 
2BC5    8C DA                     MOV         DX,DS 
2BC7    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
2BCA    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
2BCD    FF 5C 14                  CALL        dword ptr 0x14[SI] 
2BD0    89 D3                     MOV         BX,DX 
2BD2    EB 04                     JMP         L$482 
2BD4                          L$481:
2BD4    31 C0                     XOR         AX,AX 
2BD6    31 DB                     XOR         BX,BX 
2BD8                          L$482:
2BD8    89 DA                     MOV         DX,BX 
2BDA    E9 AB 01                  JMP         L$492 

Routine Size: 260 bytes,    Routine Base: Interface_TEXT + 2AD9

2BDD                          void far AppInterface::TransformScreenToPage( int far &, int far & ):
2BDD    56                        PUSH        SI 
2BDE    57                        PUSH        DI 
2BDF    55                        PUSH        BP 
2BE0    89 E5                     MOV         BP,SP 
2BE2    89 C6                     MOV         SI,AX 
2BE4    8E DA                     MOV         DS,DX 
2BE6    8E C1                     MOV         ES,CX 
2BE8    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
2BEB    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2BEF    2B 84 68 02               SUB         AX,word ptr 0x268[SI] 
2BF3    26 29 07                  SUB         word ptr ES:[BX],AX 
2BF6    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
2BFA    2B 84 6A 02               SUB         AX,word ptr 0x26a[SI] 
2BFE    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
2C01    29 05                     SUB         word ptr [DI],AX 
2C03    E9 2E ED                  JMP         L$285 

Routine Size: 41 bytes,    Routine Base: Interface_TEXT + 2BDD

2C06                          void far AppInterface::HandleClick( int, int ):
2C06    56                        PUSH        SI 
2C07    57                        PUSH        DI 
2C08    55                        PUSH        BP 
2C09    89 E5                     MOV         BP,SP 
2C0B    83 EC 16                  SUB         SP,0x0016 
2C0E    89 C6                     MOV         SI,AX 
2C10    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2C13    89 5E F6                  MOV         word ptr -0xa[BP],BX 
2C16    89 4E F8                  MOV         word ptr -0x8[BP],CX 
2C19    8E DA                     MOV         DS,DX 
2C1B    8B 9C 1C 02               MOV         BX,word ptr 0x21c[SI] 
2C1F    8B 84 1E 02               MOV         AX,word ptr 0x21e[SI] 
2C23    85 C0                     TEST        AX,AX 
2C25    75 07                     JNE         L$483 
2C27    85 DB                     TEST        BX,BX 
2C29    75 03                     JNE         L$483 
2C2B    E9 88 00                  JMP         L$485 
2C2E                          L$483:
2C2E    89 C1                     MOV         CX,AX 
2C30    89 F0                     MOV         AX,SI 
2C32    0E                        PUSH        CS 
2C33    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
2C36    84 C0                     TEST        AL,AL 
2C38    75 13                     JNE         L$484 
2C3A    8D 5E F8                  LEA         BX,-0x8[BP] 
2C3D    16                        PUSH        SS 
2C3E    53                        PUSH        BX 
2C3F    8C D1                     MOV         CX,SS 
2C41    8D 5E F6                  LEA         BX,-0xa[BP] 
2C44    89 F0                     MOV         AX,SI 
2C46    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2C49    0E                        PUSH        CS 
2C4A    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2C4D                          L$484:
2C4D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2C50    C5 9C 1C 02               LDS         BX,dword ptr 0x21c[SI] 
2C54    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
2C57    24 7F                     AND         AL,0x7f 
2C59    34 C0                     XOR         AL,0xc0 
2C5B    04 40                     ADD         AL,0x40 
2C5D    98                        CBW         
2C5E    89 C3                     MOV         BX,AX 
2C60    D1 E3                     SHL         BX,0x01 
2C62    D1 E3                     SHL         BX,0x01 
2C64    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2C69    8B 1D                     MOV         BX,word ptr [DI] 
2C6B    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2C6E    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
2C71    89 46 FC                  MOV         word ptr -0x4[BP],AX 
2C74    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
2C77    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
2C7C    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
2C81    89 46 EA                  MOV         word ptr -0x16[BP],AX 
2C84    89 5E EC                  MOV         word ptr -0x14[BP],BX 
2C87    30 C0                     XOR         AL,AL 
2C89    88 46 EE                  MOV         byte ptr -0x12[BP],AL 
2C8C    30 E4                     XOR         AH,AH 
2C8E    89 46 F0                  MOV         word ptr -0x10[BP],AX 
2C91    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2C94    89 46 F2                  MOV         word ptr -0xe[BP],AX 
2C97    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
2C9A    89 46 F4                  MOV         word ptr -0xc[BP],AX 
2C9D    8D 5E EA                  LEA         BX,-0x16[BP] 
2CA0    16                        PUSH        SS 
2CA1    53                        PUSH        BX 
2CA2    26 8B 9C 1C 02            MOV         BX,word ptr ES:0x21c[SI] 
2CA7    26 8B 8C 1E 02            MOV         CX,word ptr ES:0x21e[SI] 
2CAC    89 F8                     MOV         AX,DI 
2CAE    8C DA                     MOV         DX,DS 
2CB0    C5 76 FA                  LDS         SI,dword ptr -0x6[BP] 
2CB3    E9 CF 00                  JMP         L$491 
2CB6                          L$485:
2CB6    8B 84 18 02               MOV         AX,word ptr 0x218[SI] 
2CBA    8B 9C 1A 02               MOV         BX,word ptr 0x21a[SI] 
2CBE    85 DB                     TEST        BX,BX 
2CC0    75 04                     JNE         L$486 
2CC2    85 C0                     TEST        AX,AX 
2CC4    74 0A                     JE          L$487 
2CC6                          L$486:
2CC6    31 DB                     XOR         BX,BX 
2CC8    31 C9                     XOR         CX,CX 
2CCA    89 F0                     MOV         AX,SI 
2CCC    0E                        PUSH        CS 
2CCD    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
2CD0                          L$487:
2CD0    E9 B5 00                  JMP         L$492 

Routine Size: 205 bytes,    Routine Base: Interface_TEXT + 2C06

2CD3                          void far AppInterface::HandleDrag( int, int ):
2CD3    56                        PUSH        SI 
2CD4    57                        PUSH        DI 
2CD5    55                        PUSH        BP 
2CD6    89 E5                     MOV         BP,SP 
2CD8    83 EC 16                  SUB         SP,0x0016 
2CDB    89 C6                     MOV         SI,AX 
2CDD    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2CE0    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2CE3    89 4E F6                  MOV         word ptr -0xa[BP],CX 
2CE6    8E DA                     MOV         DS,DX 
2CE8    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
2CEC    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
2CF0    85 C0                     TEST        AX,AX 
2CF2    75 04                     JNE         L$488 
2CF4    85 DB                     TEST        BX,BX 
2CF6    74 D8                     JE          L$487 
2CF8                          L$488:
2CF8    8B 9C 1C 02               MOV         BX,word ptr 0x21c[SI] 
2CFC    8B 8C 1E 02               MOV         CX,word ptr 0x21e[SI] 
2D00    89 F0                     MOV         AX,SI 
2D02    0E                        PUSH        CS 
2D03    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
2D06    84 C0                     TEST        AL,AL 
2D08    75 13                     JNE         L$489 
2D0A    8D 5E F6                  LEA         BX,-0xa[BP] 
2D0D    16                        PUSH        SS 
2D0E    53                        PUSH        BX 
2D0F    8C D1                     MOV         CX,SS 
2D11    8D 5E FA                  LEA         BX,-0x6[BP] 
2D14    89 F0                     MOV         AX,SI 
2D16    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2D19    0E                        PUSH        CS 
2D1A    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2D1D                          L$489:
2D1D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2D20    C5 9C 18 02               LDS         BX,dword ptr 0x218[SI] 
2D24    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
2D27    24 7F                     AND         AL,0x7f 
2D29    34 C0                     XOR         AL,0xc0 
2D2B    04 40                     ADD         AL,0x40 
2D2D    98                        CBW         
2D2E    89 C3                     MOV         BX,AX 
2D30    D1 E3                     SHL         BX,0x01 
2D32    D1 E3                     SHL         BX,0x01 
2D34    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2D39    8B 1D                     MOV         BX,word ptr [DI] 
2D3B    89 5E FC                  MOV         word ptr -0x4[BP],BX 
2D3E    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
2D41    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2D44    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
2D47    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
2D4C    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
2D51    89 46 EA                  MOV         word ptr -0x16[BP],AX 
2D54    89 5E EC                  MOV         word ptr -0x14[BP],BX 
2D57    C6 46 EE 02               MOV         byte ptr -0x12[BP],0x02 
2D5B                          L$490:
2D5B    C7 46 F0 00 00            MOV         word ptr -0x10[BP],0x0000 
2D60    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2D63    89 46 F2                  MOV         word ptr -0xe[BP],AX 
2D66    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2D69    89 46 F4                  MOV         word ptr -0xc[BP],AX 
2D6C    8D 5E EA                  LEA         BX,-0x16[BP] 
2D6F    16                        PUSH        SS 
2D70    53                        PUSH        BX 
2D71    26 8B 9C 18 02            MOV         BX,word ptr ES:0x218[SI] 
2D76    26 8B 8C 1A 02            MOV         CX,word ptr ES:0x21a[SI] 
2D7B    89 F8                     MOV         AX,DI 
2D7D    8C DA                     MOV         DX,DS 
2D7F    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
2D82    8B 76 FC                  MOV         SI,word ptr -0x4[BP] 
2D85                          L$491:
2D85    FF 5C 1C                  CALL        dword ptr 0x1c[SI] 
2D88                          L$492:
2D88    89 EC                     MOV         SP,BP 
2D8A    5D                        POP         BP 
2D8B    5F                        POP         DI 
2D8C    5E                        POP         SI 
2D8D    CB                        RETF        

Routine Size: 187 bytes,    Routine Base: Interface_TEXT + 2CD3

2D8E                          void far AppInterface::HandleRelease( int, int ):
2D8E    56                        PUSH        SI 
2D8F    57                        PUSH        DI 
2D90    55                        PUSH        BP 
2D91    89 E5                     MOV         BP,SP 
2D93    83 EC 16                  SUB         SP,0x0016 
2D96    89 C6                     MOV         SI,AX 
2D98    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2D9B    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2D9E    89 4E F6                  MOV         word ptr -0xa[BP],CX 
2DA1    8E DA                     MOV         DS,DX 
2DA3    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
2DA7    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
2DAB    85 C0                     TEST        AX,AX 
2DAD    75 04                     JNE         L$493 
2DAF    85 DB                     TEST        BX,BX 
2DB1    74 D5                     JE          L$492 
2DB3                          L$493:
2DB3    8B 9C 1C 02               MOV         BX,word ptr 0x21c[SI] 
2DB7    8B 8C 1E 02               MOV         CX,word ptr 0x21e[SI] 
2DBB    89 F0                     MOV         AX,SI 
2DBD    0E                        PUSH        CS 
2DBE    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
2DC1    84 C0                     TEST        AL,AL 
2DC3    75 13                     JNE         L$494 
2DC5    8D 5E F6                  LEA         BX,-0xa[BP] 
2DC8    16                        PUSH        SS 
2DC9    53                        PUSH        BX 
2DCA    8C D1                     MOV         CX,SS 
2DCC    8D 5E FA                  LEA         BX,-0x6[BP] 
2DCF    89 F0                     MOV         AX,SI 
2DD1    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2DD4    0E                        PUSH        CS 
2DD5    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2DD8                          L$494:
2DD8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2DDB    C5 9C 18 02               LDS         BX,dword ptr 0x218[SI] 
2DDF    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
2DE2    24 7F                     AND         AL,0x7f 
2DE4    34 C0                     XOR         AL,0xc0 
2DE6    04 40                     ADD         AL,0x40 
2DE8    98                        CBW         
2DE9    89 C3                     MOV         BX,AX 
2DEB    D1 E3                     SHL         BX,0x01 
2DED    D1 E3                     SHL         BX,0x01 
2DEF    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2DF4    8B 1D                     MOV         BX,word ptr [DI] 
2DF6    89 5E FC                  MOV         word ptr -0x4[BP],BX 
2DF9    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
2DFC    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2DFF    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
2E02    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
2E07    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
2E0C    89 46 EA                  MOV         word ptr -0x16[BP],AX 
2E0F    89 5E EC                  MOV         word ptr -0x14[BP],BX 
2E12    C6 46 EE 01               MOV         byte ptr -0x12[BP],0x01 
2E16    E9 42 FF                  JMP         L$490 

Routine Size: 139 bytes,    Routine Base: Interface_TEXT + 2D8E

2E19                          void far AppInterface::UpdateAddressBar( URL const far & ):
2E19    56                        PUSH        SI 
2E1A    57                        PUSH        DI 
2E1B    55                        PUSH        BP 
2E1C    89 E5                     MOV         BP,SP 
2E1E    50                        PUSH        AX 
2E1F    50                        PUSH        AX 
2E20    89 C6                     MOV         SI,AX 
2E22    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2E25    89 5E FC                  MOV         word ptr -0x4[BP],BX 
2E28    89 CF                     MOV         DI,CX 
2E2A    05 04 00                  ADD         AX,0x0004 
2E2D    9A 00 00 00 00            CALL        strcpy_ 
2E32    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2E35    8B 04                     MOV         AX,word ptr [SI] 
2E37    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
2E3A    9A 00 00 00 00            CALL        void far Node::Redraw() 
2E3F    BB 8A 03                  MOV         BX,offset L$590 
2E42    B9 00 00                  MOV         CX,Interface_DATA2 
2E45    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
2E48    89 FA                     MOV         DX,DI 
2E4A    9A 00 00 00 00            CALL        strstr_ 
2E4F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2E52    89 84 0C 02               MOV         word ptr 0x20c[SI],AX 
2E56    89 94 0E 02               MOV         word ptr 0x20e[SI],DX 
2E5A    E9 2B FF                  JMP         L$492 

Routine Size: 68 bytes,    Routine Base: Interface_TEXT + 2E19

2E5D                          void far AppInterface::UpdatePageScrollBar():
2E5D    53                        PUSH        BX 
2E5E    56                        PUSH        SI 
2E5F    57                        PUSH        DI 
2E60    89 C3                     MOV         BX,AX 
2E62    8E DA                     MOV         DS,DX 
2E64    C4 B7 14 02               LES         SI,dword ptr 0x214[BX] 
2E68    8D BC E0 02               LEA         DI,0x2e0[SI] 
2E6C    26 8B 85 0C 10            MOV         AX,word ptr ES:0x100c[DI] 
2E71    26 2B 84 2C 1F            SUB         AX,word ptr ES:0x1f2c[SI] 
2E76    85 C0                     TEST        AX,AX 
2E78    7D 02                     JGE         L$495 
2E7A    31 C0                     XOR         AX,AX 
2E7C                          L$495:
2E7C    C4 B7 64 02               LES         SI,dword ptr 0x264[BX] 
2E80    8B 97 6A 02               MOV         DX,word ptr 0x26a[BX] 
2E84    26 89 54 14               MOV         word ptr ES:0x14[SI],DX 
2E88    C4 B7 64 02               LES         SI,dword ptr 0x264[BX] 
2E8C    26 89 44 16               MOV         word ptr ES:0x16[SI],AX 
2E90    8B 87 64 02               MOV         AX,word ptr 0x264[BX] 
2E94    8B 97 66 02               MOV         DX,word ptr 0x266[BX] 
2E98    9A 00 00 00 00            CALL        void far Node::Redraw() 
2E9D    5F                        POP         DI 
2E9E    5E                        POP         SI 
2E9F    5B                        POP         BX 
2EA0    CB                        RETF        

Routine Size: 68 bytes,    Routine Base: Interface_TEXT + 2E5D

2EA1                          void far AppInterface::GenerateInterfaceNodes():
2EA1    53                        PUSH        BX 
2EA2    51                        PUSH        CX 
2EA3    56                        PUSH        SI 
2EA4    57                        PUSH        DI 
2EA5    55                        PUSH        BP 
2EA6    89 E5                     MOV         BP,SP 
2EA8    83 EC 18                  SUB         SP,0x0018 
2EAB    50                        PUSH        AX 
2EAC    52                        PUSH        DX 
2EAD    80 66 F3 00               AND         byte ptr -0xd[BP],0x00 
2EB1    C6 46 F1 01               MOV         byte ptr -0xf[BP],0x01 
2EB5    80 66 F0 00               AND         byte ptr -0x10[BP],0x00 
2EB9    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
2EBE    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
2EC1    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
2EC4    BB 07 00                  MOV         BX,0x0007 
2EC7    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
2ECA    8C D2                     MOV         DX,SS 
2ECC    9A 00 00 00 00            CALL        SectionElement::Data far * far SectionElement::Construct( Allocator far &, SectionElement::Type ) 
2ED1    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
2ED4    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
2ED7    89 87 50 02               MOV         word ptr 0x250[BX],AX 
2EDB    89 97 52 02               MOV         word ptr 0x252[BX],DX 
2EDF    8B 87 50 02               MOV         AX,word ptr 0x250[BX] 
2EE3    89 DE                     MOV         SI,BX 
2EE5    8B B4 52 02               MOV         SI,word ptr 0x252[SI] 
2EE9    8C D1                     MOV         CX,SS 
2EEB    8D 5E F0                  LEA         BX,-0x10[BP] 
2EEE    89 F2                     MOV         DX,SI 
2EF0    9A 00 00 00 00            CALL        void far Node::SetStyle( ElementStyle const far & ) 
2EF5    31 C9                     XOR         CX,CX 
2EF7    BB 01 00                  MOV         BX,0x0001 
2EFA    B8 00 00                  MOV         AX,offset DataPack far Assets 
2EFD    8C D2                     MOV         DX,SS 
2EFF    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
2F04    89 C6                     MOV         SI,AX 
2F06    89 56 FC                  MOV         word ptr -0x4[BP],DX 
2F09    31 C9                     XOR         CX,CX 
2F0B    31 DB                     XOR         BX,BX 
2F0D    B8 00 00                  MOV         AX,offset DataPack far Assets 
2F10    8C D2                     MOV         DX,SS 
2F12    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
2F17    89 C7                     MOV         DI,AX 
2F19    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2F1C    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
2F1F    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
2F22    C6 87 6E 02 00            MOV         byte ptr 0x26e[BX],0x00 
2F27    8D 87 6E 02               LEA         AX,0x26e[BX] 
2F2B    C6 46 E8 01               MOV         byte ptr -0x18[BP],0x01 
2F2F    89 46 E9                  MOV         word ptr -0x17[BP],AX 
2F32    8C 5E EB                  MOV         word ptr -0x15[BP],DS 
2F35    FF 76 EE                  PUSH        word ptr -0x12[BP] 
2F38    FF 76 EC                  PUSH        word ptr -0x14[BP] 
2F3B    FF 76 EA                  PUSH        word ptr -0x16[BP] 
2F3E    FF 76 E8                  PUSH        word ptr -0x18[BP] 
2F41    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
2F44    8C D2                     MOV         DX,SS 
2F46    9A 00 00 00 00            CALL        TextElement::Data far * far Allocator::Alloc<TextElement::Data far,MemBlockHandle far >( MemBlockHandle ) 
2F4B    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
2F4E    89 87 54 02               MOV         word ptr 0x254[BX],AX 
2F52    89 97 56 02               MOV         word ptr 0x256[BX],DX 
2F56    8B 9F 54 02               MOV         BX,word ptr 0x254[BX] 
2F5A    8E DA                     MOV         DS,DX 
2F5C    83 C3 03                  ADD         BX,0x0003 
2F5F    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
2F64    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
2F67    89 07                     MOV         word ptr [BX],AX 
2F69    36 C5 06 00 00            LDS         AX,dword ptr SS:VideoDriver far * far Platform::video 
2F6E    8E 46 E4                  MOV         ES,word ptr -0x1c[BP] 
2F71    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
2F74    26 8B 97 54 02            MOV         DX,word ptr ES:0x254[BX] 
2F79    26 8B 8F 56 02            MOV         CX,word ptr ES:0x256[BX] 
2F7E    89 C3                     MOV         BX,AX 
2F80    8B 07                     MOV         AX,word ptr [BX] 
2F82    8E D9                     MOV         DS,CX 
2F84    89 D3                     MOV         BX,DX 
2F86    89 47 07                  MOV         word ptr 0x7[BX],AX 
2F89    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
2F8C    8A 84 60 04               MOV         AL,byte ptr 0x460[SI] 
2F90    30 E4                     XOR         AH,AH 
2F92    06                        PUSH        ES 
2F93    1F                        POP         DS 
2F94    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
2F97    8B 9F 54 02               MOV         BX,word ptr 0x254[BX] 
2F9B    8B 76 E6                  MOV         SI,word ptr -0x1a[BP] 
2F9E    8E 9C 56 02               MOV         DS,word ptr 0x256[SI] 
2FA2    89 47 09                  MOV         word ptr 0x9[BX],AX 
2FA5    06                        PUSH        ES 
2FA6    1F                        POP         DS 
2FA7    89 F3                     MOV         BX,SI 
2FA9    C5 87 50 02               LDS         AX,dword ptr 0x250[BX] 
2FAD    26 8B 9F 54 02            MOV         BX,word ptr ES:0x254[BX] 
2FB2    26 8B 94 56 02            MOV         DX,word ptr ES:0x256[SI] 
2FB7    89 C6                     MOV         SI,AX 
2FB9    8B 04                     MOV         AX,word ptr [SI] 
2FBB    8E DA                     MOV         DS,DX 
2FBD    89 07                     MOV         word ptr [BX],AX 
2FBF    06                        PUSH        ES 
2FC0    1F                        POP         DS 
2FC1    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
2FC4    8B 9F 54 02               MOV         BX,word ptr 0x254[BX] 
2FC8    8B 76 E6                  MOV         SI,word ptr -0x1a[BP] 
2FCB    8B 8C 56 02               MOV         CX,word ptr 0x256[SI] 
2FCF    8B 84 50 02               MOV         AX,word ptr 0x250[SI] 
2FD3    8B 94 52 02               MOV         DX,word ptr 0x252[SI] 
2FD7    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
2FDC    B8 00 00                  MOV         AX,seg void far AppInterface::OnBackButtonPressed( Node far * ) 
2FDF    50                        PUSH        AX 
2FE0    B8 00 00                  MOV         AX,offset void far AppInterface::OnBackButtonPressed( Node far * ) 
2FE3    50                        PUSH        AX 
2FE4    BB 46 04                  MOV         BX,offset L$591 
2FE7    B9 00 00                  MOV         CX,Interface_DATA2 
2FEA    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
2FED    8C D2                     MOV         DX,SS 
2FEF    9A 00 00 00 00            CALL        ButtonNode::Data far * far ButtonNode::Construct( Allocator far &, char const far *, void (far *)( )) 
2FF4    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
2FF7    89 F3                     MOV         BX,SI 
2FF9    89 87 58 02               MOV         word ptr 0x258[BX],AX 
2FFD    89 97 5A 02               MOV         word ptr 0x25a[BX],DX 
3001    C4 B7 50 02               LES         SI,dword ptr 0x250[BX] 
3005    C5 97 58 02               LDS         DX,dword ptr 0x258[BX] 
3009    26 8B 04                  MOV         AX,word ptr ES:[SI] 
300C    89 D3                     MOV         BX,DX 
300E    89 07                     MOV         word ptr [BX],AX 
3010    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
3013    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
3016    8B 87 58 02               MOV         AX,word ptr 0x258[BX] 
301A    8B 97 5A 02               MOV         DX,word ptr 0x25a[BX] 
301E    9A 00 00 00 00            CALL        Coord far ButtonNode::CalculateSize( Node far * ) 
3023    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
3026    C5 B7 58 02               LDS         SI,dword ptr 0x258[BX] 
302A    89 44 07                  MOV         word ptr 0x7[SI],AX 
302D    89 54 09                  MOV         word ptr 0x9[SI],DX 
3030    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
3033    C5 B7 58 02               LDS         SI,dword ptr 0x258[BX] 
3037    C7 44 03 01 00            MOV         word ptr 0x3[SI],0x0001 
303C    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
303F    C4 87 54 02               LES         AX,dword ptr 0x254[BX] 
3043    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
3047    8B 76 E6                  MOV         SI,word ptr -0x1a[BP] 
304A    8E 9C 5A 02               MOV         DS,word ptr 0x25a[SI] 
304E    89 C6                     MOV         SI,AX 
3050    26 8B 44 09               MOV         AX,word ptr ES:0x9[SI] 
3054    89 47 05                  MOV         word ptr 0x5[BX],AX 
3057    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
305A    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
305D    8B 87 58 02               MOV         AX,word ptr 0x258[BX] 
3061    8B 8F 5A 02               MOV         CX,word ptr 0x25a[BX] 
3065    8B 97 50 02               MOV         DX,word ptr 0x250[BX] 
3069    89 DE                     MOV         SI,BX 
306B    8B B4 52 02               MOV         SI,word ptr 0x252[SI] 
306F    89 C3                     MOV         BX,AX 
3071    89 D0                     MOV         AX,DX 
3073    89 F2                     MOV         DX,SI 
3075    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
307A    B8 00 00                  MOV         AX,seg void far AppInterface::OnForwardButtonPressed( Node far * ) 
307D    50                        PUSH        AX 
307E    B8 00 00                  MOV         AX,offset void far AppInterface::OnForwardButtonPressed( Node far * ) 
3081    50                        PUSH        AX 
3082    BB 4A 04                  MOV         BX,offset L$592 
3085    B9 00 00                  MOV         CX,Interface_DATA2 
3088    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
308B    8C D2                     MOV         DX,SS 
308D    9A 00 00 00 00            CALL        ButtonNode::Data far * far ButtonNode::Construct( Allocator far &, char const far *, void (far *)( )) 
3092    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
3095    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
3098    89 87 5C 02               MOV         word ptr 0x25c[BX],AX 
309C    89 97 5E 02               MOV         word ptr 0x25e[BX],DX 
30A0    C5 87 50 02               LDS         AX,dword ptr 0x250[BX] 
30A4    8E 46 E4                  MOV         ES,word ptr -0x1c[BP] 
30A7    26 8B 9F 5C 02            MOV         BX,word ptr ES:0x25c[BX] 
30AC    8B 76 E6                  MOV         SI,word ptr -0x1a[BP] 
30AF    26 8B 94 5E 02            MOV         DX,word ptr ES:0x25e[SI] 
30B4    89 C6                     MOV         SI,AX 
30B6    8B 04                     MOV         AX,word ptr [SI] 
30B8    8E DA                     MOV         DS,DX 
30BA    89 07                     MOV         word ptr [BX],AX 
30BC    06                        PUSH        ES 
30BD    1F                        POP         DS 
30BE    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
30C1    8B 87 5C 02               MOV         AX,word ptr 0x25c[BX] 
30C5    8B 97 5E 02               MOV         DX,word ptr 0x25e[BX] 
30C9    9A 00 00 00 00            CALL        Coord far ButtonNode::CalculateSize( Node far * ) 
30CE    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
30D1    8B 9F 5C 02               MOV         BX,word ptr 0x25c[BX] 
30D5    8B 76 E6                  MOV         SI,word ptr -0x1a[BP] 
30D8    8E 9C 5E 02               MOV         DS,word ptr 0x25e[SI] 
30DC    89 47 07                  MOV         word ptr 0x7[BX],AX 
30DF    89 57 09                  MOV         word ptr 0x9[BX],DX 
30E2    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
30E5    89 F3                     MOV         BX,SI 
30E7    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
30EB    8E 9C 5A 02               MOV         DS,word ptr 0x25a[SI] 
30EF    8B 47 03                  MOV         AX,word ptr 0x3[BX] 
30F2    03 47 07                  ADD         AX,word ptr 0x7[BX] 
30F5    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
30F8    89 F3                     MOV         BX,SI 
30FA    8B 9F 5C 02               MOV         BX,word ptr 0x25c[BX] 
30FE    8E 9C 5E 02               MOV         DS,word ptr 0x25e[SI] 
3102    40                        INC         AX 
3103    40                        INC         AX 
3104    89 47 03                  MOV         word ptr 0x3[BX],AX 
3107    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
310A    89 F3                     MOV         BX,SI 
310C    8B 9F 54 02               MOV         BX,word ptr 0x254[BX] 
3110    8E 84 56 02               MOV         ES,word ptr 0x256[SI] 
3114    C5 94 5C 02               LDS         DX,dword ptr 0x25c[SI] 
3118    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
311C    89 D3                     MOV         BX,DX 
311E    89 47 05                  MOV         word ptr 0x5[BX],AX 
3121    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
3124    89 F3                     MOV         BX,SI 
3126    8B 87 5C 02               MOV         AX,word ptr 0x25c[BX] 
312A    8B 8F 5E 02               MOV         CX,word ptr 0x25e[BX] 
312E    8B 97 50 02               MOV         DX,word ptr 0x250[BX] 
3132    8B B4 52 02               MOV         SI,word ptr 0x252[SI] 
3136    89 C3                     MOV         BX,AX 
3138    89 D0                     MOV         AX,DX 
313A    89 F2                     MOV         DX,SI 
313C    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
3141    B8 00 00                  MOV         AX,seg void far AppInterface::OnAddressBarSubmit( Node far * ) 
3144    50                        PUSH        AX 
3145    B8 00 00                  MOV         AX,offset void far AppInterface::OnAddressBarSubmit( Node far * ) 
3148    50                        PUSH        AX 
3149    B8 FF 01                  MOV         AX,0x01ff 
314C    50                        PUSH        AX 
314D    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
3150    83 C3 04                  ADD         BX,0x0004 
3153    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
3156    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
3159    8C D2                     MOV         DX,SS 
315B    9A 00 00 00 00            CALL        TextFieldNode::Data far * far TextFieldNode::Construct( Allocator far &, char far *, int, void (far *)( )) 
3160    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
3163    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
3166    89 07                     MOV         word ptr [BX],AX 
3168    89 57 02                  MOV         word ptr 0x2[BX],DX 
316B    C4 B7 50 02               LES         SI,dword ptr 0x250[BX] 
316F    C5 17                     LDS         DX,dword ptr [BX] 
3171    26 8B 04                  MOV         AX,word ptr ES:[SI] 
3174    89 D3                     MOV         BX,DX 
3176    89 07                     MOV         word ptr [BX],AX 
3178    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
317B    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
317E    C5 B7 5C 02               LDS         SI,dword ptr 0x25c[BX] 
3182    8B 44 03                  MOV         AX,word ptr 0x3[SI] 
3185    03 44 07                  ADD         AX,word ptr 0x7[SI] 
3188    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
318B    C5 37                     LDS         SI,dword ptr [BX] 
318D    40                        INC         AX 
318E    40                        INC         AX 
318F    89 44 03                  MOV         word ptr 0x3[SI],AX 
3192    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
3195    C4 B7 54 02               LES         SI,dword ptr 0x254[BX] 
3199    C5 17                     LDS         DX,dword ptr [BX] 
319B    26 8B 44 09               MOV         AX,word ptr ES:0x9[SI] 
319F    89 D3                     MOV         BX,DX 
31A1    89 47 05                  MOV         word ptr 0x5[BX],AX 
31A4    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
31A7    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
31AA    8B 1F                     MOV         BX,word ptr [BX] 
31AC    8B 76 E6                  MOV         SI,word ptr -0x1a[BP] 
31AF    8E 5C 02                  MOV         DS,word ptr 0x2[SI] 
31B2    36 C4 36 00 00            LES         SI,dword ptr SS:VideoDriver far * far Platform::video 
31B7    26 8B 04                  MOV         AX,word ptr ES:[SI] 
31BA    2B 47 03                  SUB         AX,word ptr 0x3[BX] 
31BD    48                        DEC         AX 
31BE    89 47 07                  MOV         word ptr 0x7[BX],AX 
31C1    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
31C4    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
31C7    C4 87 58 02               LES         AX,dword ptr 0x258[BX] 
31CB    8B 1F                     MOV         BX,word ptr [BX] 
31CD    8B 76 E6                  MOV         SI,word ptr -0x1a[BP] 
31D0    8E 5C 02                  MOV         DS,word ptr 0x2[SI] 
31D3    89 C6                     MOV         SI,AX 
31D5    26 8B 44 09               MOV         AX,word ptr ES:0x9[SI] 
31D9    89 47 09                  MOV         word ptr 0x9[BX],AX 
31DC    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
31DF    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
31E2    8B 1F                     MOV         BX,word ptr [BX] 
31E4    8B 76 E6                  MOV         SI,word ptr -0x1a[BP] 
31E7    8B 4C 02                  MOV         CX,word ptr 0x2[SI] 
31EA    8B 84 50 02               MOV         AX,word ptr 0x250[SI] 
31EE    8B 94 52 02               MOV         DX,word ptr 0x252[SI] 
31F2    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
31F7    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
31FA    8C D2                     MOV         DX,SS 
31FC    9A 00 00 00 00            CALL        StatusBarNode::Data far * far StatusBarNode::Construct( Allocator far & ) 
3201    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
3204    89 F3                     MOV         BX,SI 
3206    89 87 60 02               MOV         word ptr 0x260[BX],AX 
320A    89 97 62 02               MOV         word ptr 0x262[BX],DX 
320E    36 C4 06 00 00            LES         AX,dword ptr SS:VideoDriver far * far Platform::video 
3213    8B 9F 60 02               MOV         BX,word ptr 0x260[BX] 
3217    8E 9C 62 02               MOV         DS,word ptr 0x262[SI] 
321B    89 C6                     MOV         SI,AX 
321D    26 8B 04                  MOV         AX,word ptr ES:[SI] 
3220    89 47 07                  MOV         word ptr 0x7[BX],AX 
3223    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3226    8A 85 60 04               MOV         AL,byte ptr 0x460[DI] 
322A    30 E4                     XOR         AH,AH 
322C    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
322F    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
3232    8B 9F 60 02               MOV         BX,word ptr 0x260[BX] 
3236    8B 76 E6                  MOV         SI,word ptr -0x1a[BP] 
3239    8E 9C 62 02               MOV         DS,word ptr 0x262[SI] 
323D    40                        INC         AX 
323E    40                        INC         AX 
323F    89 47 09                  MOV         word ptr 0x9[BX],AX 
3242    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
3245    89 F3                     MOV         BX,SI 
3247    8B 9F 60 02               MOV         BX,word ptr 0x260[BX] 
324B    8E 9C 62 02               MOV         DS,word ptr 0x262[SI] 
324F    C7 47 03 00 00            MOV         word ptr 0x3[BX],0x0000 
3254    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
3257    89 F3                     MOV         BX,SI 
3259    8B 9F 60 02               MOV         BX,word ptr 0x260[BX] 
325D    8E 9C 62 02               MOV         DS,word ptr 0x262[SI] 
3261    36 C4 36 00 00            LES         SI,dword ptr SS:VideoDriver far * far Platform::video 
3266    26 8B 44 02               MOV         AX,word ptr ES:0x2[SI] 
326A    2B 47 09                  SUB         AX,word ptr 0x9[BX] 
326D    89 47 05                  MOV         word ptr 0x5[BX],AX 
3270    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
3273    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
3276    8B 87 60 02               MOV         AX,word ptr 0x260[BX] 
327A    8B 8F 62 02               MOV         CX,word ptr 0x262[BX] 
327E    89 DE                     MOV         SI,BX 
3280    8B B4 50 02               MOV         SI,word ptr 0x250[SI] 
3284    8B 97 52 02               MOV         DX,word ptr 0x252[BX] 
3288    89 C3                     MOV         BX,AX 
328A    89 F0                     MOV         AX,SI 
328C    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
3291    16                        PUSH        SS 
3292    07                        POP         ES 
3293    8D 7E F6                  LEA         DI,-0xa[BP] 
3296    16                        PUSH        SS 
3297    1F                        POP         DS 
3298    8D 76 F0                  LEA         SI,-0x10[BP] 
329B    A5                        MOVSW       
329C    A5                        MOVSW       
329D    A4                        MOVSB       
329E    C6 46 F7 00               MOV         byte ptr -0x9[BP],0x00 
32A2    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
32A5    8B 76 E6                  MOV         SI,word ptr -0x1a[BP] 
32A8    8B B4 60 02               MOV         SI,word ptr 0x260[SI] 
32AC    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
32AF    8B 97 62 02               MOV         DX,word ptr 0x262[BX] 
32B3    8C D1                     MOV         CX,SS 
32B5    8D 5E F6                  LEA         BX,-0xa[BP] 
32B8    89 F0                     MOV         AX,SI 
32BA    9A 00 00 00 00            CALL        void far Node::SetStyle( ElementStyle const far & ) 
32BF    B8 00 00                  MOV         AX,seg void far AppInterface::OnScrollBarMoved( Node far * ) 
32C2    50                        PUSH        AX 
32C3    B8 00 00                  MOV         AX,offset void far AppInterface::OnScrollBarMoved( Node far * ) 
32C6    50                        PUSH        AX 
32C7    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
32CA    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
32CD    C5 B7 14 02               LDS         SI,dword ptr 0x214[BX] 
32D1    8B 8C 50 02               MOV         CX,word ptr 0x250[SI] 
32D5    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
32D8    8B 9F 6A 02               MOV         BX,word ptr 0x26a[BX] 
32DC    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
32DF    8C D2                     MOV         DX,SS 
32E1    9A 00 00 00 00            CALL        ScrollBarNode::Data far * far ScrollBarNode::Construct( Allocator far &, int, int, void (far *)( )) 
32E6    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
32E9    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
32EC    89 87 64 02               MOV         word ptr 0x264[BX],AX 
32F0    89 97 66 02               MOV         word ptr 0x266[BX],DX 
32F4    C4 B7 50 02               LES         SI,dword ptr 0x250[BX] 
32F8    8B BF 64 02               MOV         DI,word ptr 0x264[BX] 
32FC    8E DA                     MOV         DS,DX 
32FE    26 8B 04                  MOV         AX,word ptr ES:[SI] 
3301    89 05                     MOV         word ptr [DI],AX 
3303    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
3306    C5 B7 58 02               LDS         SI,dword ptr 0x258[BX] 
330A    8B 44 05                  MOV         AX,word ptr 0x5[SI] 
330D    03 44 09                  ADD         AX,word ptr 0x9[SI] 
3310    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
3313    C5 B7 64 02               LDS         SI,dword ptr 0x264[BX] 
3317    40                        INC         AX 
3318    40                        INC         AX 
3319    89 44 05                  MOV         word ptr 0x5[SI],AX 
331C    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
331F    C5 B7 64 02               LDS         SI,dword ptr 0x264[BX] 
3323    C7 44 07 10 00            MOV         word ptr 0x7[SI],0x0010 
3328    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
332B    8B 9F 64 02               MOV         BX,word ptr 0x264[BX] 
332F    8B 76 E6                  MOV         SI,word ptr -0x1a[BP] 
3332    8E 9C 66 02               MOV         DS,word ptr 0x266[SI] 
3336    36 C4 36 00 00            LES         SI,dword ptr SS:VideoDriver far * far Platform::video 
333B    26 8B 44 02               MOV         AX,word ptr ES:0x2[SI] 
333F    2B 47 05                  SUB         AX,word ptr 0x5[BX] 
3342    8E 46 E4                  MOV         ES,word ptr -0x1c[BP] 
3345    8B 76 E6                  MOV         SI,word ptr -0x1a[BP] 
3348    26 8B B4 60 02            MOV         SI,word ptr ES:0x260[SI] 
334D    8B 7E E6                  MOV         DI,word ptr -0x1a[BP] 
3350    26 8E 85 62 02            MOV         ES,word ptr ES:0x262[DI] 
3355    26 2B 44 09               SUB         AX,word ptr ES:0x9[SI] 
3359    89 47 09                  MOV         word ptr 0x9[BX],AX 
335C    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
335F    89 FB                     MOV         BX,DI 
3361    8B 9F 64 02               MOV         BX,word ptr 0x264[BX] 
3365    89 FE                     MOV         SI,DI 
3367    8E 9C 66 02               MOV         DS,word ptr 0x266[SI] 
336B    36 C4 36 00 00            LES         SI,dword ptr SS:VideoDriver far * far Platform::video 
3370    26 8B 04                  MOV         AX,word ptr ES:[SI] 
3373    2B 47 07                  SUB         AX,word ptr 0x7[BX] 
3376    89 47 03                  MOV         word ptr 0x3[BX],AX 
3379    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
337C    89 FB                     MOV         BX,DI 
337E    8B 9F 64 02               MOV         BX,word ptr 0x264[BX] 
3382    89 FE                     MOV         SI,DI 
3384    8B 8C 66 02               MOV         CX,word ptr 0x266[SI] 
3388    8B B4 50 02               MOV         SI,word ptr 0x250[SI] 
338C    8B 95 52 02               MOV         DX,word ptr 0x252[DI] 
3390    89 F0                     MOV         AX,SI 
3392    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
3397    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
339A    89 FB                     MOV         BX,DI 
339C    C7 87 04 02 00 00         MOV         word ptr 0x204[BX],0x0000 
33A2    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
33A6    89 FE                     MOV         SI,DI 
33A8    8E 9C 5A 02               MOV         DS,word ptr 0x25a[SI] 
33AC    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
33AF    03 47 09                  ADD         AX,word ptr 0x9[BX] 
33B2    40                        INC         AX 
33B3    40                        INC         AX 
33B4    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
33B7    89 FB                     MOV         BX,DI 
33B9    89 87 06 02               MOV         word ptr 0x206[BX],AX 
33BD    8B B4 64 02               MOV         SI,word ptr 0x264[SI] 
33C1    8E 9F 66 02               MOV         DS,word ptr 0x266[BX] 
33C5    36 C4 1E 00 00            LES         BX,dword ptr SS:VideoDriver far * far Platform::video 
33CA    26 8B 07                  MOV         AX,word ptr ES:[BX] 
33CD    2B 44 07                  SUB         AX,word ptr 0x7[SI] 
33D0    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
33D3    89 FB                     MOV         BX,DI 
33D5    89 87 08 02               MOV         word ptr 0x208[BX],AX 
33D9    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
33DE    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
33E1    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
33E4    89 FB                     MOV         BX,DI 
33E6    2B 87 06 02               SUB         AX,word ptr 0x206[BX] 
33EA    8B 9F 60 02               MOV         BX,word ptr 0x260[BX] 
33EE    89 FE                     MOV         SI,DI 
33F0    8E 9C 62 02               MOV         DS,word ptr 0x262[SI] 
33F4    8B 57 09                  MOV         DX,word ptr 0x9[BX] 
33F7    29 D0                     SUB         AX,DX 
33F9    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
33FC    89 FB                     MOV         BX,DI 
33FE    89 87 0A 02               MOV         word ptr 0x20a[BX],AX 
3402    89 87 6C 02               MOV         word ptr 0x26c[BX],AX 
3406    9A 00 00 00 00            CALL        StylePool far & far StylePool::Get() 
340B    89 C3                     MOV         BX,AX 
340D    8E DA                     MOV         DS,DX 
340F    8B 47 18                  MOV         AX,word ptr 0x18[BX] 
3412    89 47 1A                  MOV         word ptr 0x1a[BX],AX 
3415    8E 5E E4                  MOV         DS,word ptr -0x1c[BP] 
3418    89 FB                     MOV         BX,DI 
341A    8B 9F 50 02               MOV         BX,word ptr 0x250[BX] 
341E    8B 94 52 02               MOV         DX,word ptr 0x252[SI] 
3422    EB 0F                     JMP         L$497 
3424                          L$496:
3424    8E DA                     MOV         DS,DX 
3426    80 4F 02 80               OR          byte ptr 0x2[BX],0x80 
342A    89 D8                     MOV         AX,BX 
342C    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
3431    89 C3                     MOV         BX,AX 
3433                          L$497:
3433    85 D2                     TEST        DX,DX 
3435    75 ED                     JNE         L$496 
3437    85 DB                     TEST        BX,BX 
3439    75 E9                     JNE         L$496 
343B    E9 C9 07                  JMP         L$538 

Routine Size: 1437 bytes,    Routine Base: Interface_TEXT + 2EA1

343E                          void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool ):
343E    56                        PUSH        SI 
343F    57                        PUSH        DI 
3440    55                        PUSH        BP 
3441    89 E5                     MOV         BP,SP 
3443    83 EC 0A                  SUB         SP,0x000a 
3446    89 C6                     MOV         SI,AX 
3448    89 56 FE                  MOV         word ptr -0x2[BP],DX 
344B    89 DF                     MOV         DI,BX 
344D    89 4E FC                  MOV         word ptr -0x4[BP],CX 
3450    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
3455    C4 0F                     LES         CX,dword ptr [BX] 
3457    89 D8                     MOV         AX,BX 
3459    8C DA                     MOV         DX,DS 
345B    89 CB                     MOV         BX,CX 
345D    26 FF 5F 0C               CALL        dword ptr ES:0xc[BX] 
3461    80 7E 0A 00               CMP         byte ptr 0xa[BP],0x00 
3465    74 14                     JE          L$498 
3467    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
346C    C5 47 04                  LDS         AX,dword ptr 0x4[BX] 
346F    89 C3                     MOV         BX,AX 
3471    C4 4F 0A                  LES         CX,dword ptr 0xa[BX] 
3474    8C DA                     MOV         DX,DS 
3476    89 CB                     MOV         BX,CX 
3478    26 FF 1F                  CALL        dword ptr ES:[BX] 
347B                          L$498:
347B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
347E    FF B4 52 02               PUSH        word ptr 0x252[SI] 
3482    FF B4 50 02               PUSH        word ptr 0x250[SI] 
3486    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
348A    8B 94 16 02               MOV         DX,word ptr 0x216[SI] 
348E    05 E0 02                  ADD         AX,0x02e0 
3491    89 FB                     MOV         BX,DI 
3493    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
3496    9A 00 00 00 00            CALL        void far PageRenderer::DrawAll( DrawContext far &, Node far * ) 
349B    36 C4 06 00 00            LES         AX,dword ptr SS:VideoDriver far * far Platform::video 
34A0    89 C3                     MOV         BX,AX 
34A2    26 8A 57 09               MOV         DL,byte ptr ES:0x9[BX] 
34A6    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
34A9    8B 1D                     MOV         BX,word ptr [DI] 
34AB    89 5E F6                  MOV         word ptr -0xa[BP],BX 
34AE    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
34B1    8B 5F 0A                  MOV         BX,word ptr 0xa[BX] 
34B4    89 5E F8                  MOV         word ptr -0x8[BP],BX 
34B7    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
34BA    8B 5F 0C                  MOV         BX,word ptr 0xc[BX] 
34BD    89 5E FA                  MOV         word ptr -0x6[BP],BX 
34C0    30 F6                     XOR         DH,DH 
34C2    52                        PUSH        DX 
34C3    89 C3                     MOV         BX,AX 
34C5    26 FF 37                  PUSH        word ptr ES:[BX] 
34C8    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
34CB    26 8B 84 06 02            MOV         AX,word ptr ES:0x206[SI] 
34D0    48                        DEC         AX 
34D1    50                        PUSH        AX 
34D2    31 C0                     XOR         AX,AX 
34D4    50                        PUSH        AX 
34D5    89 FB                     MOV         BX,DI 
34D7    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
34DA    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
34DD    8C DA                     MOV         DX,DS 
34DF    C5 76 F8                  LDS         SI,dword ptr -0x8[BP] 
34E2    FF 5C 04                  CALL        dword ptr 0x4[SI] 
34E5    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
34EA    C4 37                     LES         SI,dword ptr [BX] 
34EC    89 D8                     MOV         AX,BX 
34EE    8C DA                     MOV         DX,DS 
34F0    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
34F4    E9 7C EA                  JMP         L$316 

Routine Size: 185 bytes,    Routine Base: Interface_TEXT + 343E

34F7                          void far AppInterface::SetTitle( char const far * ):
34F7    56                        PUSH        SI 
34F8    57                        PUSH        DI 
34F9    55                        PUSH        BP 
34FA    89 E5                     MOV         BP,SP 
34FC    83 EC 16                  SUB         SP,0x0016 
34FF    89 C6                     MOV         SI,AX 
3501    89 56 FA                  MOV         word ptr -0x6[BP],DX 
3504    B8 50 00                  MOV         AX,0x0050 
3507    50                        PUSH        AX 
3508    8D BC 6E 02               LEA         DI,0x26e[SI] 
350C    89 F8                     MOV         AX,DI 
350E    9A 00 00 00 00            CALL        strncpy_ 
3513    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
3516    C6 84 BD 02 00            MOV         byte ptr 0x2bd[SI],0x00 
351B    8B 84 54 02               MOV         AX,word ptr 0x254[SI] 
351F    8B 94 56 02               MOV         DX,word ptr 0x256[SI] 
3523    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
3528    89 46 FC                  MOV         word ptr -0x4[BP],AX 
352B    89 56 FE                  MOV         word ptr -0x2[BP],DX 
352E    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
3531    8B 84 54 02               MOV         AX,word ptr 0x254[SI] 
3535    8B 94 56 02               MOV         DX,word ptr 0x256[SI] 
3539    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
353E    89 C3                     MOV         BX,AX 
3540    8E DA                     MOV         DS,DX 
3542    8A 07                     MOV         AL,byte ptr [BX] 
3544    34 80                     XOR         AL,0x80 
3546    04 80                     ADD         AL,0x80 
3548    98                        CBW         
3549    50                        PUSH        AX 
354A    89 FB                     MOV         BX,DI 
354C    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
354F    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
3552    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3555    9A 00 00 00 00            CALL        int far Font::CalculateWidth( char const far *, FontStyle::Type ) 
355A    89 C3                     MOV         BX,AX 
355C    36 C5 3E 00 00            LDS         DI,dword ptr SS:VideoDriver far * far Platform::video 
3561    8B 05                     MOV         AX,word ptr [DI] 
3563    99                        CWD         
3564    2B C2                     SUB         AX,DX 
3566    D1 F8                     SAR         AX,0x01 
3568    89 C1                     MOV         CX,AX 
356A    89 D8                     MOV         AX,BX 
356C    99                        CWD         
356D    2B C2                     SUB         AX,DX 
356F    D1 F8                     SAR         AX,0x01 
3571    29 C1                     SUB         CX,AX 
3573    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
3576    C5 9C 54 02               LDS         BX,dword ptr 0x254[SI] 
357A    89 4F 03                  MOV         word ptr 0x3[BX],CX 
357D    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
3580    C5 9C 54 02               LDS         BX,dword ptr 0x254[SI] 
3584    83 7F 03 00               CMP         word ptr 0x3[BX],0x0000 
3588    7D 05                     JGE         L$499 
358A    C7 47 03 00 00            MOV         word ptr 0x3[BX],0x0000 
358F                          L$499:
358F    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
3594    8B 4F 04                  MOV         CX,word ptr 0x4[BX] 
3597    8B 7F 06                  MOV         DI,word ptr 0x6[BX] 
359A    8B 07                     MOV         AX,word ptr [BX] 
359C    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
359F    89 4E EA                  MOV         word ptr -0x16[BP],CX 
35A2    89 7E EC                  MOV         word ptr -0x14[BP],DI 
35A5    C7 46 EE 00 00            MOV         word ptr -0x12[BP],0x0000 
35AA    C7 46 F0 00 00            MOV         word ptr -0x10[BP],0x0000 
35AF    89 46 F2                  MOV         word ptr -0xe[BP],AX 
35B2    89 56 F4                  MOV         word ptr -0xc[BP],DX 
35B5    31 C0                     XOR         AX,AX 
35B7    89 46 F6                  MOV         word ptr -0xa[BP],AX 
35BA    89 46 F8                  MOV         word ptr -0x8[BP],AX 
35BD    36 C4 3E 00 00            LES         DI,dword ptr SS:InputDriver far * far Platform::input 
35C2    26 C5 1D                  LDS         BX,dword ptr ES:[DI] 
35C5    89 F8                     MOV         AX,DI 
35C7    8C C2                     MOV         DX,ES 
35C9    FF 5F 0C                  CALL        dword ptr 0xc[BX] 
35CC    36 C5 3E 00 00            LDS         DI,dword ptr SS:VideoDriver far * far Platform::video 
35D1    8A 45 08                  MOV         AL,byte ptr 0x8[DI] 
35D4    C4 5E EA                  LES         BX,dword ptr -0x16[BP] 
35D7    26 8B 57 0A               MOV         DX,word ptr ES:0xa[BX] 
35DB    89 56 FE                  MOV         word ptr -0x2[BP],DX 
35DE    26 8B 57 0C               MOV         DX,word ptr ES:0xc[BX] 
35E2    89 56 FC                  MOV         word ptr -0x4[BP],DX 
35E5    30 E4                     XOR         AH,AH 
35E7    50                        PUSH        AX 
35E8    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
35EB    26 8B 9C 54 02            MOV         BX,word ptr ES:0x254[SI] 
35F0    26 8B 84 56 02            MOV         AX,word ptr ES:0x256[SI] 
35F5    8E C0                     MOV         ES,AX 
35F7    26 FF 77 09               PUSH        word ptr ES:0x9[BX] 
35FB    FF 35                     PUSH        word ptr [DI] 
35FD    8E D8                     MOV         DS,AX 
35FF    FF 77 05                  PUSH        word ptr 0x5[BX] 
3602    31 C0                     XOR         AX,AX 
3604    50                        PUSH        AX 
3605    8C D1                     MOV         CX,SS 
3607    8D 5E EA                  LEA         BX,-0x16[BP] 
360A    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
360D    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
3610    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
3613    8B 7E FE                  MOV         DI,word ptr -0x2[BP] 
3616    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
3619    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
361C    C4 BC 54 02               LES         DI,dword ptr 0x254[SI] 
3620    26 8A 45 02               MOV         AL,byte ptr ES:0x2[DI] 
3624    24 7F                     AND         AL,0x7f 
3626    34 C0                     XOR         AL,0xc0 
3628    04 40                     ADD         AL,0x40 
362A    98                        CBW         
362B    89 C3                     MOV         BX,AX 
362D    D1 E3                     SHL         BX,0x01 
362F    D1 E3                     SHL         BX,0x01 
3631    36 C5 B7 00 00            LDS         SI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
3636    8B 1C                     MOV         BX,word ptr [SI] 
3638    89 5E FE                  MOV         word ptr -0x2[BP],BX 
363B    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
363E    89 46 FC                  MOV         word ptr -0x4[BP],AX 
3641    06                        PUSH        ES 
3642    57                        PUSH        DI 
3643    8C D1                     MOV         CX,SS 
3645    8D 5E EA                  LEA         BX,-0x16[BP] 
3648    89 F0                     MOV         AX,SI 
364A    8C DA                     MOV         DX,DS 
364C    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
364F    8B 76 FE                  MOV         SI,word ptr -0x2[BP] 
3652    FF 1C                     CALL        dword ptr [SI] 
3654    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
3659    C4 37                     LES         SI,dword ptr [BX] 
365B    89 D8                     MOV         AX,BX 
365D    8C DA                     MOV         DX,DS 
365F    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
3663    E9 22 F7                  JMP         L$492 

Routine Size: 367 bytes,    Routine Base: Interface_TEXT + 34F7

3666                          bool far AppInterface::IsInterfaceNode( Node far * ):
3666    56                        PUSH        SI 
3667    89 C6                     MOV         SI,AX 
3669    8E DA                     MOV         DS,DX 
366B    8B 84 50 02               MOV         AX,word ptr 0x250[SI] 
366F    8B 94 52 02               MOV         DX,word ptr 0x252[SI] 
3673    39 D1                     CMP         CX,DX 
3675    75 04                     JNE         L$500 
3677    39 C3                     CMP         BX,AX 
3679    74 24                     JE          L$502 
367B                          L$500:
367B    85 C9                     TEST        CX,CX 
367D    75 04                     JNE         L$501 
367F    85 DB                     TEST        BX,BX 
3681    74 20                     JE          L$503 
3683                          L$501:
3683    8E C1                     MOV         ES,CX 
3685    83 C3 0B                  ADD         BX,0x000b 
3688    89 C2                     MOV         DX,AX 
368A    8B 84 52 02               MOV         AX,word ptr 0x252[SI] 
368E    26 8A 4F 02               MOV         CL,byte ptr ES:0x2[BX] 
3692    30 ED                     XOR         CH,CH 
3694    26 8B 1F                  MOV         BX,word ptr ES:[BX] 
3697    39 C3                     CMP         BX,AX 
3699    75 08                     JNE         L$503 
369B    39 D1                     CMP         CX,DX 
369D    75 04                     JNE         L$503 
369F                          L$502:
369F    B0 01                     MOV         AL,0x01 
36A1    5E                        POP         SI 
36A2    CB                        RETF        
36A3                          L$503:
36A3    30 C0                     XOR         AL,AL 
36A5    5E                        POP         SI 
36A6    CB                        RETF        

Routine Size: 65 bytes,    Routine Base: Interface_TEXT + 3666

36A7                          bool far AppInterface::FocusNode( Node far * ):
36A7    56                        PUSH        SI 
36A8    57                        PUSH        DI 
36A9    55                        PUSH        BP 
36AA    89 E5                     MOV         BP,SP 
36AC    83 EC 22                  SUB         SP,0x0022 
36AF    89 C6                     MOV         SI,AX 
36B1    89 56 FE                  MOV         word ptr -0x2[BP],DX 
36B4    89 5E FA                  MOV         word ptr -0x6[BP],BX 
36B7    89 4E FC                  MOV         word ptr -0x4[BP],CX 
36BA    8E DA                     MOV         DS,DX 
36BC    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
36C0    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
36C4    39 C8                     CMP         AX,CX 
36C6    75 08                     JNE         L$504 
36C8    3B 5E FA                  CMP         BX,word ptr -0x6[BP] 
36CB    75 03                     JNE         L$504 
36CD    E9 F4 00                  JMP         L$508 
36D0                          L$504:
36D0    85 C0                     TEST        AX,AX 
36D2    75 04                     JNE         L$505 
36D4    85 DB                     TEST        BX,BX 
36D6    74 5C                     JE          L$506 
36D8                          L$505:
36D8    8E D8                     MOV         DS,AX 
36DA    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
36DD    24 7F                     AND         AL,0x7f 
36DF    34 C0                     XOR         AL,0xc0 
36E1    04 40                     ADD         AL,0x40 
36E3    98                        CBW         
36E4    89 C3                     MOV         BX,AX 
36E6    D1 E3                     SHL         BX,0x01 
36E8    D1 E3                     SHL         BX,0x01 
36EA    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
36EF    8B 1D                     MOV         BX,word ptr [DI] 
36F1    89 5E F6                  MOV         word ptr -0xa[BP],BX 
36F4    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
36F7    89 46 F8                  MOV         word ptr -0x8[BP],AX 
36FA    8E C2                     MOV         ES,DX 
36FC    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
3701    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
3706    89 46 DE                  MOV         word ptr -0x22[BP],AX 
3709    89 5E E0                  MOV         word ptr -0x20[BP],BX 
370C    C6 46 E2 05               MOV         byte ptr -0x1e[BP],0x05 
3710    31 C0                     XOR         AX,AX 
3712    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
3715    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
3718    89 46 E8                  MOV         word ptr -0x18[BP],AX 
371B    8D 5E DE                  LEA         BX,-0x22[BP] 
371E    16                        PUSH        SS 
371F    53                        PUSH        BX 
3720    26 8B 9C 18 02            MOV         BX,word ptr ES:0x218[SI] 
3725    26 8B 8C 1A 02            MOV         CX,word ptr ES:0x21a[SI] 
372A    89 F8                     MOV         AX,DI 
372C    8C DA                     MOV         DX,DS 
372E    C5 7E F6                  LDS         DI,dword ptr -0xa[BP] 
3731    FF 5D 1C                  CALL        dword ptr 0x1c[DI] 
3734                          L$506:
3734    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3737    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
373A    89 84 18 02               MOV         word ptr 0x218[SI],AX 
373E    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
3741    89 84 1A 02               MOV         word ptr 0x21a[SI],AX 
3745    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
3749    85 C0                     TEST        AX,AX 
374B    75 04                     JNE         L$507 
374D    85 DB                     TEST        BX,BX 
374F    74 73                     JE          L$508 
3751                          L$507:
3751    8E D8                     MOV         DS,AX 
3753    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
3756    24 7F                     AND         AL,0x7f 
3758    34 C0                     XOR         AL,0xc0 
375A    04 40                     ADD         AL,0x40 
375C    98                        CBW         
375D    89 C3                     MOV         BX,AX 
375F    D1 E3                     SHL         BX,0x01 
3761    D1 E3                     SHL         BX,0x01 
3763    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
3768    8B 1D                     MOV         BX,word ptr [DI] 
376A    89 5E F6                  MOV         word ptr -0xa[BP],BX 
376D    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
3770    89 46 F8                  MOV         word ptr -0x8[BP],AX 
3773    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
3776    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
377B    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
3780    89 46 EA                  MOV         word ptr -0x16[BP],AX 
3783    89 5E EC                  MOV         word ptr -0x14[BP],BX 
3786    C6 46 EE 04               MOV         byte ptr -0x12[BP],0x04 
378A    31 C0                     XOR         AX,AX 
378C    89 46 F0                  MOV         word ptr -0x10[BP],AX 
378F    89 46 F2                  MOV         word ptr -0xe[BP],AX 
3792    89 46 F4                  MOV         word ptr -0xc[BP],AX 
3795    8D 5E EA                  LEA         BX,-0x16[BP] 
3798    16                        PUSH        SS 
3799    53                        PUSH        BX 
379A    26 8B 9C 18 02            MOV         BX,word ptr ES:0x218[SI] 
379F    26 8B 8C 1A 02            MOV         CX,word ptr ES:0x21a[SI] 
37A4    89 F8                     MOV         AX,DI 
37A6    8C DA                     MOV         DX,DS 
37A8    C5 7E F6                  LDS         DI,dword ptr -0xa[BP] 
37AB    FF 5D 1C                  CALL        dword ptr 0x1c[DI] 
37AE    84 C0                     TEST        AL,AL 
37B0    75 12                     JNE         L$508 
37B2    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
37B5    C7 84 18 02 00 00         MOV         word ptr 0x218[SI],0x0000 
37BB    C7 84 1A 02 00 00         MOV         word ptr 0x21a[SI],0x0000 
37C1    E9 C4 F5                  JMP         L$492 
37C4                          L$508:
37C4    B0 01                     MOV         AL,0x01 
37C6    E9 BF F5                  JMP         L$492 

Routine Size: 290 bytes,    Routine Base: Interface_TEXT + 36A7

37C9                          void far AppInterface::OnBackButtonPressed( Node far * ):
37C9    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
37CD    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
37D2    EA 00 00 00 00            JMP         void far App::PreviousPage() 

Routine Size: 14 bytes,    Routine Base: Interface_TEXT + 37C9

37D7                          void far AppInterface::OnForwardButtonPressed( Node far * ):
37D7    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
37DB    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
37E0    EA 00 00 00 00            JMP         void far App::NextPage() 

Routine Size: 14 bytes,    Routine Base: Interface_TEXT + 37D7

37E5                          void far AppInterface::OnAddressBarSubmit( Node far * ):
37E5    53                        PUSH        BX 
37E6    51                        PUSH        CX 
37E7    56                        PUSH        SI 
37E8    89 C3                     MOV         BX,AX 
37EA    8E DA                     MOV         DS,DX 
37EC    36 8B 0E 00 00            MOV         CX,word ptr SS:App far * far App::app 
37F1    36 8B 36 02 00            MOV         SI,word ptr SS:App far * far App::app+0x2 
37F6    31 C0                     XOR         AX,AX 
37F8    50                        PUSH        AX 
37F9    50                        PUSH        AX 
37FA    FF 77 16                  PUSH        word ptr 0x16[BX] 
37FD    FF 77 14                  PUSH        word ptr 0x14[BX] 
3800    31 DB                     XOR         BX,BX 
3802    89 C8                     MOV         AX,CX 
3804    89 F2                     MOV         DX,SI 
3806    9A 00 00 00 00            CALL        void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
380B    89 C8                     MOV         AX,CX 
380D    05 22 1D                  ADD         AX,0x1d22 
3810    31 DB                     XOR         BX,BX 
3812    31 C9                     XOR         CX,CX 
3814    89 F2                     MOV         DX,SI 
3816    0E                        PUSH        CS 
3817    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
381A    E9 EE 03                  JMP         L$540 

Routine Size: 56 bytes,    Routine Base: Interface_TEXT + 37E5

381D                          void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ):
381D    56                        PUSH        SI 
381E    55                        PUSH        BP 
381F    89 E5                     MOV         BP,SP 
3821    89 C6                     MOV         SI,AX 
3823    8E DA                     MOV         DS,DX 
3825    8A 46 08                  MOV         AL,byte ptr 0x8[BP] 
3828    85 C9                     TEST        CX,CX 
382A    75 04                     JNE         L$509 
382C    85 DB                     TEST        BX,BX 
382E    74 12                     JE          L$510 
3830                          L$509:
3830    98                        CBW         
3831    50                        PUSH        AX 
3832    8B 84 60 02               MOV         AX,word ptr 0x260[SI] 
3836    8B 94 62 02               MOV         DX,word ptr 0x262[SI] 
383A    9A 00 00 00 00            CALL        void far StatusBarNode::SetStatus( Node far *, char const far *, StatusBarNode::StatusType ) 
383F    E9 27 DB                  JMP         L$230 
3842                          L$510:
3842    98                        CBW         
3843    89 C3                     MOV         BX,AX 
3845    89 F0                     MOV         AX,SI 
3847    0E                        PUSH        CS 
3848    E8 00 00                  CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
384B    E9 1B DB                  JMP         L$230 

Routine Size: 49 bytes,    Routine Base: Interface_TEXT + 381D

384E                          void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ):
384E    51                        PUSH        CX 
384F    56                        PUSH        SI 
3850    89 C6                     MOV         SI,AX 
3852    8E DA                     MOV         DS,DX 
3854    88 D8                     MOV         AL,BL 
3856    98                        CBW         
3857    50                        PUSH        AX 
3858    8B 84 60 02               MOV         AX,word ptr 0x260[SI] 
385C    8B 94 62 02               MOV         DX,word ptr 0x262[SI] 
3860    BB 6C 06                  MOV         BX,offset L$593 
3863    B9 00 00                  MOV         CX,Interface_DATA2 
3866    9A 00 00 00 00            CALL        void far StatusBarNode::SetStatus( Node far *, char const far *, StatusBarNode::StatusType ) 
386B    5E                        POP         SI 
386C    59                        POP         CX 
386D    CB                        RETF        

Routine Size: 32 bytes,    Routine Base: Interface_TEXT + 384E

386E                          void far AppInterface::UpdateStatusBarNetwork():
386E    53                        PUSH        BX 
386F    89 C3                     MOV         BX,AX 
3871    8E DA                     MOV         DS,DX 
3873    8B 87 60 02               MOV         AX,word ptr 0x260[BX] 
3877    8B 97 62 02               MOV         DX,word ptr 0x262[BX] 
387B    9A 00 00 00 00            CALL        void far StatusBarNode::UpdateNetworkStatus( Node far * ) 
3880    5B                        POP         BX 
3881    CB                        RETF        

Routine Size: 20 bytes,    Routine Base: Interface_TEXT + 386E

3882                          void far AppInterface::ScrollRelative( int ):
3882    51                        PUSH        CX 
3883    56                        PUSH        SI 
3884    89 C6                     MOV         SI,AX 
3886    89 D1                     MOV         CX,DX 
3888    8E DA                     MOV         DS,DX 
388A    8B 84 6A 02               MOV         AX,word ptr 0x26a[SI] 
388E    89 C2                     MOV         DX,AX 
3890    01 DA                     ADD         DX,BX 
3892    89 94 6A 02               MOV         word ptr 0x26a[SI],DX 
3896    85 D2                     TEST        DX,DX 
3898    7D 06                     JGE         L$511 
389A    C7 84 6A 02 00 00         MOV         word ptr 0x26a[SI],0x0000 
38A0                          L$511:
38A0    8E D9                     MOV         DS,CX 
38A2    C5 9C 14 02               LDS         BX,dword ptr 0x214[SI] 
38A6    81 C3 E0 02               ADD         BX,0x02e0 
38AA    8B 9F 0C 10               MOV         BX,word ptr 0x100c[BX] 
38AE    8E D9                     MOV         DS,CX 
38B0    2B 9C 0A 02               SUB         BX,word ptr 0x20a[SI] 
38B4    85 DB                     TEST        BX,BX 
38B6    7D 02                     JGE         L$512 
38B8    31 DB                     XOR         BX,BX 
38BA                          L$512:
38BA    8E D9                     MOV         DS,CX 
38BC    3B 9C 6A 02               CMP         BX,word ptr 0x26a[SI] 
38C0    7D 04                     JGE         L$513 
38C2    89 9C 6A 02               MOV         word ptr 0x26a[SI],BX 
38C6                          L$513:
38C6    8E D9                     MOV         DS,CX 
38C8    8B 9C 6A 02               MOV         BX,word ptr 0x26a[SI] 
38CC    29 C3                     SUB         BX,AX 
38CE    89 F0                     MOV         AX,SI 
38D0    89 CA                     MOV         DX,CX 
38D2    0E                        PUSH        CS 
38D3    E8 00 00                  CALL        void far AppInterface::UpdatePageScrollBar() 
38D6    8E D9                     MOV         DS,CX 
38D8    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
38DC    8B 94 16 02               MOV         DX,word ptr 0x216[SI] 
38E0    05 E0 02                  ADD         AX,0x02e0 
38E3    9A 00 00 00 00            CALL        void far PageRenderer::OnPageScroll( int ) 
38E8    5E                        POP         SI 
38E9    59                        POP         CX 
38EA    CB                        RETF        

Routine Size: 105 bytes,    Routine Base: Interface_TEXT + 3882

38EB                          void far AppInterface::ScrollAbsolute( int ):
38EB    56                        PUSH        SI 
38EC    89 C6                     MOV         SI,AX 
38EE    8E DA                     MOV         DS,DX 
38F0    2B 9C 6A 02               SUB         BX,word ptr 0x26a[SI] 
38F4    74 04                     JE          L$514 
38F6    0E                        PUSH        CS 
38F7    E8 00 00                  CALL        void far AppInterface::ScrollRelative( int ) 
38FA                          L$514:
38FA    5E                        POP         SI 
38FB    CB                        RETF        

Routine Size: 17 bytes,    Routine Base: Interface_TEXT + 38EB

38FC                          void far AppInterface::CycleNodes( int ):
38FC    51                        PUSH        CX 
38FD    56                        PUSH        SI 
38FE    57                        PUSH        DI 
38FF    55                        PUSH        BP 
3900    89 E5                     MOV         BP,SP 
3902    83 EC 1C                  SUB         SP,0x001c 
3905    89 C6                     MOV         SI,AX 
3907    89 56 F6                  MOV         word ptr -0xa[BP],DX 
390A    89 5E FC                  MOV         word ptr -0x4[BP],BX 
390D    8E DA                     MOV         DS,DX 
390F    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
3913    89 5E FA                  MOV         word ptr -0x6[BP],BX 
3916    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
391A    89 46 F4                  MOV         word ptr -0xc[BP],AX 
391D    85 C0                     TEST        AX,AX 
391F    75 16                     JNE         L$515 
3921    85 DB                     TEST        BX,BX 
3923    75 12                     JNE         L$515 
3925    C5 9C 14 02               LDS         BX,dword ptr 0x214[SI] 
3929    8B 8F 5A 02               MOV         CX,word ptr 0x25a[BX] 
392D    8B 87 5C 02               MOV         AX,word ptr 0x25c[BX] 
3931    89 4E FA                  MOV         word ptr -0x6[BP],CX 
3934    89 46 F4                  MOV         word ptr -0xc[BP],AX 
3937                          L$515:
3937    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
393B    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
393E    8B 94 18 02               MOV         DX,word ptr 0x218[SI] 
3942    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
3946    85 C0                     TEST        AX,AX 
3948    75 04                     JNE         L$516 
394A    85 D2                     TEST        DX,DX 
394C    74 4E                     JE          L$519 
394E                          L$516:
394E    8C D1                     MOV         CX,SS 
3950    8D 5E EC                  LEA         BX,-0x14[BP] 
3953    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3956    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
3959    9A 00 00 00 00            CALL        void far Node::CalculateEncapsulatingRect( Rect far & ) 
395E    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
3961    03 46 F2                  ADD         AX,word ptr -0xe[BP] 
3964    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
3967    3B 84 6A 02               CMP         AX,word ptr 0x26a[SI] 
396B    7C 11                     JL          L$517 
396D    8B 84 6A 02               MOV         AX,word ptr 0x26a[SI] 
3971    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
3975    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
3978    7C 04                     JL          L$517 
397A    B0 01                     MOV         AL,0x01 
397C    EB 02                     JMP         L$518 
397E                          L$517:
397E    30 C0                     XOR         AL,AL 
3980                          L$518:
3980    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
3983    84 C0                     TEST        AL,AL 
3985    75 15                     JNE         L$519 
3987    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
398A    C5 9C 14 02               LDS         BX,dword ptr 0x214[SI] 
398E    8B 8F 5A 02               MOV         CX,word ptr 0x25a[BX] 
3992    8B 87 5C 02               MOV         AX,word ptr 0x25c[BX] 
3996    89 4E FA                  MOV         word ptr -0x6[BP],CX 
3999    89 46 F4                  MOV         word ptr -0xc[BP],AX 
399C                          L$519:
399C    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
39A0    75 06                     JNE         L$520 
39A2    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
39A6    74 32                     JE          L$523 
39A8                          L$520:
39A8    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
39AB    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
39AE    89 F0                     MOV         AX,SI 
39B0    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
39B3    0E                        PUSH        CS 
39B4    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
39B7    84 C0                     TEST        AL,AL 
39B9    75 1F                     JNE         L$523 
39BB                          L$521:
39BB    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
39BF    75 06                     JNE         L$522 
39C1    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
39C5    74 13                     JE          L$523 
39C7                          L$522:
39C7    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
39CB    7E 10                     JLE         L$524 
39CD    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
39D0    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
39D3    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
39D8    EB 0E                     JMP         L$525 
39DA                          L$523:
39DA    E9 D0 00                  JMP         L$535 
39DD                          L$524:
39DD    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
39E0    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
39E3    9A 00 00 00 00            CALL        Node far * far Node::GetPreviousInTree() 
39E8                          L$525:
39E8    89 46 FA                  MOV         word ptr -0x6[BP],AX 
39EB    89 56 F4                  MOV         word ptr -0xc[BP],DX 
39EE    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
39F2    75 06                     JNE         L$526 
39F4    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
39F8    74 C1                     JE          L$521 
39FA                          L$526:
39FA    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
39FD    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
3A00    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
3A03    24 7F                     AND         AL,0x7f 
3A05    34 C0                     XOR         AL,0xc0 
3A07    04 40                     ADD         AL,0x40 
3A09    98                        CBW         
3A0A    89 C3                     MOV         BX,AX 
3A0C    D1 E3                     SHL         BX,0x01 
3A0E    D1 E3                     SHL         BX,0x01 
3A10    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
3A15    8B 1D                     MOV         BX,word ptr [DI] 
3A17    89 5E F8                  MOV         word ptr -0x8[BP],BX 
3A1A    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
3A1D    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
3A20    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
3A23    89 F8                     MOV         AX,DI 
3A25    8C DA                     MOV         DX,DS 
3A27    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
3A2A    26 FF 5D 18               CALL        dword ptr ES:0x18[DI] 
3A2E    84 C0                     TEST        AL,AL 
3A30    74 89                     JE          L$521 
3A32    8C D1                     MOV         CX,SS 
3A34    8D 5E E4                  LEA         BX,-0x1c[BP] 
3A37    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3A3A    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
3A3D    9A 00 00 00 00            CALL        void far Node::CalculateEncapsulatingRect( Rect far & ) 
3A42    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
3A46    75 1F                     JNE         L$529 
3A48    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
3A4B    03 46 EA                  ADD         AX,word ptr -0x16[BP] 
3A4E    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
3A51    3B 84 6A 02               CMP         AX,word ptr 0x26a[SI] 
3A55    7D 03                     JGE         L$528 
3A57                          L$527:
3A57    E9 61 FF                  JMP         L$521 
3A5A                          L$528:
3A5A    8B 84 6A 02               MOV         AX,word ptr 0x26a[SI] 
3A5E    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
3A62    3B 46 E6                  CMP         AX,word ptr -0x1a[BP] 
3A65    7C F0                     JL          L$527 
3A67                          L$529:
3A67    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
3A6A    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
3A6D    3B 84 6A 02               CMP         AX,word ptr 0x26a[SI] 
3A71    7D 04                     JGE         L$530 
3A73    89 C3                     MOV         BX,AX 
3A75    EB 16                     JMP         L$531 
3A77                          L$530:
3A77    8B 84 6A 02               MOV         AX,word ptr 0x26a[SI] 
3A7B    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
3A7F    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
3A82    03 5E EA                  ADD         BX,word ptr -0x16[BP] 
3A85    39 C3                     CMP         BX,AX 
3A87    7E 0C                     JLE         L$532 
3A89    2B 9C 0A 02               SUB         BX,word ptr 0x20a[SI] 
3A8D                          L$531:
3A8D    89 F0                     MOV         AX,SI 
3A8F    8C DA                     MOV         DX,DS 
3A91    0E                        PUSH        CS 
3A92    E8 00 00                  CALL        void far AppInterface::ScrollAbsolute( int ) 
3A95                          L$532:
3A95    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
3A98    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
3A9B    89 F0                     MOV         AX,SI 
3A9D    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
3AA0    0E                        PUSH        CS 
3AA1    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
3AA4    84 C0                     TEST        AL,AL 
3AA6    74 03                     JE          L$534 
3AA8                          L$533:
3AA8    E9 AD E2                  JMP         L$296 
3AAB                          L$534:
3AAB    EB AA                     JMP         L$527 
3AAD                          L$535:
3AAD    31 DB                     XOR         BX,BX 
3AAF    31 C9                     XOR         CX,CX 
3AB1    89 F0                     MOV         AX,SI 
3AB3    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
3AB6    0E                        PUSH        CS 
3AB7    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
3ABA    EB EC                     JMP         L$533 

Routine Size: 448 bytes,    Routine Base: Interface_TEXT + 38FC

3ABC                          void far AppInterface::OnScrollBarMoved( Node far * ):
3ABC    53                        PUSH        BX 
3ABD    56                        PUSH        SI 
3ABE    89 C3                     MOV         BX,AX 
3AC0    8E DA                     MOV         DS,DX 
3AC2    36 8B 36 00 00            MOV         SI,word ptr SS:App far * far App::app 
3AC7    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
3ACC    8E C2                     MOV         ES,DX 
3ACE    81 C6 22 1D               ADD         SI,0x1d22 
3AD2    8B 5F 14                  MOV         BX,word ptr 0x14[BX] 
3AD5    26 2B 9C 6A 02            SUB         BX,word ptr ES:0x26a[SI] 
3ADA    89 F0                     MOV         AX,SI 
3ADC    0E                        PUSH        CS 
3ADD    E8 00 00                  CALL        void far AppInterface::ScrollRelative( int ) 
3AE0    5E                        POP         SI 
3AE1    5B                        POP         BX 
3AE2    CB                        RETF        

Routine Size: 39 bytes,    Routine Base: Interface_TEXT + 3ABC

3AE3                          void far AppInterface::ToggleStatusAndTitleBar():
3AE3    53                        PUSH        BX 
3AE4    51                        PUSH        CX 
3AE5    56                        PUSH        SI 
3AE6    57                        PUSH        DI 
3AE7    55                        PUSH        BP 
3AE8    89 E5                     MOV         BP,SP 
3AEA    83 EC 16                  SUB         SP,0x0016 
3AED    89 C6                     MOV         SI,AX 
3AEF    89 56 FE                  MOV         word ptr -0x2[BP],DX 
3AF2    8E DA                     MOV         DS,DX 
3AF4    C5 9C 54 02               LDS         BX,dword ptr 0x254[SI] 
3AF8    8B 47 09                  MOV         AX,word ptr 0x9[BX] 
3AFB    8E C2                     MOV         ES,DX 
3AFD    26 C4 BC 60 02            LES         DI,dword ptr ES:0x260[SI] 
3B02    26 8B 55 09               MOV         DX,word ptr ES:0x9[DI] 
3B06    83 7F 05 00               CMP         word ptr 0x5[BX],0x0000 
3B0A    7D 04                     JGE         L$536 
3B0C    F7 D8                     NEG         AX 
3B0E    F7 DA                     NEG         DX 
3B10                          L$536:
3B10    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3B13    C5 9C 54 02               LDS         BX,dword ptr 0x254[SI] 
3B17    29 47 05                  SUB         word ptr 0x5[BX],AX 
3B1A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3B1D    29 84 06 02               SUB         word ptr 0x206[SI],AX 
3B21    01 84 0A 02               ADD         word ptr 0x20a[SI],AX 
3B25    C5 9C 58 02               LDS         BX,dword ptr 0x258[SI] 
3B29    29 47 05                  SUB         word ptr 0x5[BX],AX 
3B2C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3B2F    C5 9C 5C 02               LDS         BX,dword ptr 0x25c[SI] 
3B33    29 47 05                  SUB         word ptr 0x5[BX],AX 
3B36    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3B39    C5 1C                     LDS         BX,dword ptr [SI] 
3B3B    29 47 05                  SUB         word ptr 0x5[BX],AX 
3B3E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3B41    C5 9C 64 02               LDS         BX,dword ptr 0x264[SI] 
3B45    29 47 05                  SUB         word ptr 0x5[BX],AX 
3B48    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3B4B    C5 9C 64 02               LDS         BX,dword ptr 0x264[SI] 
3B4F    01 47 09                  ADD         word ptr 0x9[BX],AX 
3B52    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3B55    C5 9C 60 02               LDS         BX,dword ptr 0x260[SI] 
3B59    01 57 05                  ADD         word ptr 0x5[BX],DX 
3B5C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3B5F    C5 9C 64 02               LDS         BX,dword ptr 0x264[SI] 
3B63    01 57 09                  ADD         word ptr 0x9[BX],DX 
3B66    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3B69    01 94 0A 02               ADD         word ptr 0x20a[SI],DX 
3B6D    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
3B72    C4 3F                     LES         DI,dword ptr [BX] 
3B74    89 D8                     MOV         AX,BX 
3B76    8C DA                     MOV         DX,DS 
3B78    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
3B7C    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
3B81    C4 7F 04                  LES         DI,dword ptr 0x4[BX] 
3B84    8B 07                     MOV         AX,word ptr [BX] 
3B86    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
3B89    89 7E EA                  MOV         word ptr -0x16[BP],DI 
3B8C    8C 46 EC                  MOV         word ptr -0x14[BP],ES 
3B8F    C7 46 EE 00 00            MOV         word ptr -0x12[BP],0x0000 
3B94    C7 46 F0 00 00            MOV         word ptr -0x10[BP],0x0000 
3B99    89 46 F2                  MOV         word ptr -0xe[BP],AX 
3B9C    89 56 F4                  MOV         word ptr -0xc[BP],DX 
3B9F    31 C0                     XOR         AX,AX 
3BA1    89 46 F6                  MOV         word ptr -0xa[BP],AX 
3BA4    89 46 F8                  MOV         word ptr -0x8[BP],AX 
3BA7    26 8B 45 0A               MOV         AX,word ptr ES:0xa[DI] 
3BAB    89 46 FA                  MOV         word ptr -0x6[BP],AX 
3BAE    26 8B 45 0C               MOV         AX,word ptr ES:0xc[DI] 
3BB2    89 46 FC                  MOV         word ptr -0x4[BP],AX 
3BB5    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
3BB8    30 E4                     XOR         AH,AH 
3BBA    50                        PUSH        AX 
3BBB    FF 77 02                  PUSH        word ptr 0x2[BX] 
3BBE    FF 37                     PUSH        word ptr [BX] 
3BC0    30 C0                     XOR         AL,AL 
3BC2    50                        PUSH        AX 
3BC3    50                        PUSH        AX 
3BC4    8C D1                     MOV         CX,SS 
3BC6    8D 5E EA                  LEA         BX,-0x16[BP] 
3BC9    89 F8                     MOV         AX,DI 
3BCB    8C C2                     MOV         DX,ES 
3BCD    C5 7E FA                  LDS         DI,dword ptr -0x6[BP] 
3BD0    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
3BD3    B8 01 00                  MOV         AX,0x0001 
3BD6    50                        PUSH        AX 
3BD7    8C D1                     MOV         CX,SS 
3BD9    8D 5E EA                  LEA         BX,-0x16[BP] 
3BDC    89 F0                     MOV         AX,SI 
3BDE    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3BE1    0E                        PUSH        CS 
3BE2    E8 00 00                  CALL        void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool ) 
3BE5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3BE8    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
3BEC    8B 94 16 02               MOV         DX,word ptr 0x216[SI] 
3BF0    05 E0 02                  ADD         AX,0x02e0 
3BF3    9A 00 00 00 00            CALL        void far PageRenderer::RefreshAll() 
3BF8                          L$537:
3BF8    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
3BFD    C4 37                     LES         SI,dword ptr [BX] 
3BFF    89 D8                     MOV         AX,BX 
3C01    8C DA                     MOV         DX,DS 
3C03    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
3C07                          L$538:
3C07    89 EC                     MOV         SP,BP 
3C09                          L$539:
3C09    5D                        POP         BP 
3C0A    5F                        POP         DI 
3C0B                          L$540:
3C0B    5E                        POP         SI 
3C0C    59                        POP         CX 
3C0D    5B                        POP         BX 
3C0E    CB                        RETF        

Routine Size: 300 bytes,    Routine Base: Interface_TEXT + 3AE3

No disassembly errors

List of external references

SYMBOL
-------
App far * far App::app	11C7 37CB 37D0 37D9 37DE 37EF 37F4 3AC5 3ACA 
AppConfig far App::config
			139C 13BF 13CB 13F2 141A 2936 2947 294D 2951 2997 29A4 29B7 29C1 29C8 29EB 29F8 2A02 2A15 2A1F 2A26 
bool far AppInterface::FocusNode( Node far * )
			1134 147A 2CCE 3818 3AA2 3AB8 
bool far AppInterface::HandleContextMenuKey( short unsigned )
			1F67 
bool far AppInterface::IsInterfaceNode( Node far * )
			01C0 01FE 12F6 1358 1662 2A59 2C34 2D04 2DBF 39B5 
bool far AppInterface::IsOverNode( Node far *, int, int )
			036C 
bool far Node::IsPointInsideChildren( int, int )
			2A6B 2AC9 
ButtonNode::Data far * far ButtonNode::Construct( Allocator far &, char const far *, void (far *)( ))
			2FF0 308E 
char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]
			0795 0960 0B3D 0E26 21F3 23BB 2597 2880 
char const far * far AppInterface::GetContextName( Node far *, bool )
			14B5 
char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]
			0611 0619 2071 2079 
Coord far ButtonNode::CalculateSize( Node far * )
			301F 30CA 
DataPack far Assets	14D7 195B 1BC9 1D9F 2EFB 2F0E 
ElementStyle const far & far Node::GetStyle()
			353A 
Font far * far DataPack::GetFont( int, FontStyle::Type )
			14DC 1960 1BCE 1DA4 2F00 2F13 
Font far * far Node::GetStyleFont()
			3524 
GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result
			061F 065B 0665 0682 06AA 06BF 06E9 06F8 0715 073C 0776 0817 0826 0830 084D 0875 088A 08B4 08C3 08E0 0907 0941 09D0 09DD 09F6 0A02 0A0F 0A2F 0A54 0A69 0A93 0AA2 0ABF 0AE6 0B20 0C98 0CE2 0CF1 0CFB 0D18 0D3D 0D52 0D7C 0D8B 0DA8 0DCF 0E09 0E87 207F 20BB 20C5 20E2 210A 211F 2149 2158 2175 219C 21D6 2274 2283 228D 22AA 22D2 22E7 2311 2320 233D 2364 239E 242A 2437 2450 245C 2469 2489 24AE 24C3 24ED 24FC 2519 2540 257A 26F2 273C 274B 2755 2772 2797 27AC 27D6 27E5 2802 2829 2863 28E1 
InputDriver far * far Platform::input
			0216 02CD 0471 04F9 059A 0E9E 0ECE 0ED9 0EE4 0F27 18D7 1914 19AE 1C70 1D4C 1EFA 1F4E 3453 34E8 35C0 3657 3B70 3BFB 
int far AppInterface::PickContextMenuAction( int, int )
			1EC9 1F2A 
int far BuildContextMenuRows( char const far * far * )
			14EC 1970 1BAC 
int far Font::CalculateWidth( char const far *, FontStyle::Type )
			151D 3556 
int far GetContextMenuActionCount()
			1DC7 1E19 1E51 
MallocWrapper far MemoryManager::interfaceAllocator
			2EC8 2F42 2FEB 3089 3157 31F8 32DD 
memmove_		07F0 09BB 0B98 0E80 224E 2416 25F2 28DA 
Node far * far AppInterface::PickNode( int, int )
			03A8 0432 04A2 
Node far * far Node::GetNextInTree()
			11EC 342D 39D4 
Node far * far Node::GetPreviousInTree()
			39E4 
Node far * far SelectNode::GetActiveDropDownNode()
			2B7E 
NodeHandler far * far Node::nodeHandlers[]
			0FDC 2B08 2BAC 2C67 2D37 2DF2 3634 36ED 3766 3A13 
ScrollBarNode::Data far * far ScrollBarNode::Construct( Allocator far &, int, int, void (far *)( ))
			32E2 
SectionElement::Data far * far SectionElement::Construct( Allocator far &, SectionElement::Type )
			2ECD 
StatusBarNode::Data far * far StatusBarNode::Construct( Allocator far & )
			31FD 
strchr_			0645 09E2 0BA7 0BBE 0BDF 0C79 20A5 243C 2601 2618 2639 26D3 
strcpy_			0660 069A 0731 0759 081C 082B 0865 08FC 0924 09D5 0A0A 0A47 0ADB 0B03 0CE7 0CF6 0D30 0DC4 0DEC 20C0 20FA 2191 21B9 2279 2288 22C2 2359 2381 242F 2464 24A1 2535 255D 2741 2750 278A 281E 2846 2E2E 
strlen_			07DF 09AA 09FB 0B87 0C38 0E6F 223D 2405 2455 25E1 2692 28C9 
strncpy_		14C5 1FB2 350F 
strrchr_		0C1C 2676 
strstr_			062E 0687 06AF 06C4 0741 0769 0803 0852 087A 088F 090C 0934 0A34 0A59 0A6E 0AEB 0B13 0BFD 0C66 0D1D 0D42 0D57 0DD4 0DFC 208E 20E7 210F 2124 21A1 21C9 2260 22AF 22D7 22EC 2369 2391 248E 24B3 24C8 2545 256D 2657 26C0 2777 279C 27B1 282E 2856 2E4B 
StylePool far & far StylePool::Get()
			3407 
TextElement::Data far * far Allocator::Alloc<TextElement::Data far,MemBlockHandle far >( MemBlockHandle )
			2F47 
TextFieldNode::Data far * far TextFieldNode::Construct( Allocator far &, char far *, int, void (far *)( ))
			315C 
VideoDriver far * far Platform::video
			0134 1112 1117 1572 1593 174A 175B 18AF 18EC 1978 1C18 2EBC 2F6C 31B5 3211 3264 3339 336E 33C8 33DC 346A 349E 355F 3592 35CF 3B7F 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			05CB 05ED 2031 204D 
void far App::DebugPumpNetwork()
			1168 
void far App::DownloadURL( char const far * )
			28FB 
void far App::LoadImageNodeContent( Node far * )
			2986 
void far App::NextPage()1FFC 37E1 
void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			3807 
void far App::PreviousPage()
			110A 1FE7 37D3 
void far App::ReloadPage()
			1147 
void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType )
			024A 0255 0F03 0F89 3849 
void far AppInterface::CloseContextMenu( bool )
			018A 1449 1E03 1EB3 1F47 1FC5 
void far AppInterface::CycleNodes( int )
			1179 
void far AppInterface::DrawContextMenu()
			15FB 
void far AppInterface::DrawContextMenuRow( int )
			1E28 1E36 1EE6 1EF5 
void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool )
			0174 1930 3BE3 
void far AppInterface::ExecuteContextMenuAction( int )
			1E6F 1F39 
void far AppInterface::GenerateInterfaceNodes()
			0121 
void far AppInterface::HandleClick( int, int )
			04BF 
void far AppInterface::HandleDrag( int, int )
			04F4 
void far AppInterface::HandleRelease( int, int )
			052A 
void far AppInterface::OnAddressBarSubmit( Node far * )
			3142 3146 
void far AppInterface::OnBackButtonPressed( Node far * )
			2FDD 2FE1 
void far AppInterface::OnForwardButtonPressed( Node far * )
			307B 307F 
void far AppInterface::OnScrollBarMoved( Node far * )
			32C0 32C4 
void far AppInterface::OpenContextMenu( int, int, Node far *, bool )
			0469 16CE 
void far AppInterface::OpenContextMenuForKeyboard()
			0FA9 
void far AppInterface::RedrawAfterContextMenu()
			16F6 
void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int )
			183C 1857 1870 188C 
void far AppInterface::ScrollAbsolute( int )
			10C8 1241 3A93 
void far AppInterface::ScrollRelative( int )
			11AC 38F8 3ADE 
void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType )
			0E97 0EC5 0F22 15F2 292F 296D 29E5 
void far AppInterface::SetTitle( char const far * )
			012F 
void far AppInterface::ToggleStatusAndTitleBar()
			1155 
void far AppInterface::TransformScreenToPage( int far &, int far & )
			2ABB 2B7B 2C4B 2D1B 2DD6 
void far AppInterface::UpdateContextMenu( int, int, int )
			0326 
void far AppInterface::UpdatePageScrollBar()
			025E 38D4 
void far ImageDecoder::Allocate()
			2958 
void far MemoryManager::GenerateMemoryReport( char far * )
			1189 
void far Node::AddChild( Node far * )
			2FD8 3076 313D 31F3 328D 3393 
void far Node::CalculateEncapsulatingRect( Rect far & )
			1683 395A 3A3E 
void far Node::Redraw()	2E3B 2E99 
void far Node::SetStyle( ElementStyle const far & )
			2EF1 32BB 
void far PageRenderer::DrawAll( DrawContext far &, Node far * )
			3497 
void far PageRenderer::MarkScreenRegionDirty( int, int, int, int )
			180C 
void far PageRenderer::OnPageScroll( int )
			38E4 
void far PageRenderer::RefreshAll()
			1088 3BF4 
void far StatusBarNode::SetStatus( Node far *, char const far *, StatusBarNode::StatusType )
			383B 3867 
void far StatusBarNode::UpdateNetworkStatus( Node far * )
			387C 
void far VideoDriver::InvertVideoOutput()
			111A 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000001 bytes
0000                          char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]:

BSS Size: 1 bytes

Segment: Interface_DATA1 PARA USE16 00000000 bytes

Segment: Interface_DATA2 BYTE USE16 0000066D bytes
0000    42 4F 4F 54 20 75 69 20 67 65 6E 65 72 61 74 65 BOOT ui generate
0010    20 6E 6F 64 65 73 20 62 65 67 69 6E 00 42 4F 4F  nodes begin.BOO
0020    54 20 75 69 20 67 65 6E 65 72 61 74 65 20 6E 6F T ui generate no
0030    64 65 73 20 64 6F 6E 65 00 42 4F 4F 54 20 75 69 des done.BOOT ui
0040    20 73 65 74 20 74 69 74 6C 65 20 62 65 67 69 6E  set title begin
0050    00                                              .
0051                          L$541:
0051    4D 69 63 72 6F 57 65 62 00 42 4F 4F 54 20 75 69 MicroWeb.BOOT ui
0061    20 73 65 74 20 74 69 74 6C 65 20 64 6F 6E 65 00  set title done.
0071    42 4F 4F 54 20 75 69 20 64 72 61 77 20 69 6E 74 BOOT ui draw int
0081    65 72 66 61 63 65 20 62 65 67 69 6E 00 42 4F 4F erface begin.BOO
0091    54 20 75 69 20 64 72 61 77 20 69 6E 74 65 72 66 T ui draw interf
00A1    61 63 65 20 64 6F 6E 65 00                      ace done.
00AA                          L$542:
00AA    2E 2E 5C 2E 2E 5C 73 72 63 5C 4E 6F 64 65 73 5C ..\..\src\Nodes\
00BA    4C 69 6E 6B 4E 6F 64 65 2E 68 00                LinkNode.h.
00C5                          L$543:
00C5    3A 2F 2F 00                                     ://.
00C9                          L$544:
00C9    2F 2E 2F 00                                     /./.
00CD                          L$545:
00CD    2F 2E 2E 2F 00                                  /../.
00D2                          L$546:
00D2    3A 2F 2F 00                                     ://.
00D6                          L$547:
00D6    2F 2E 2E 2F 00                                  /../.
00DB                          L$548:
00DB    2F 2E 2E 2F 00                                  /../.
00E0                          L$549:
00E0    2F 2F 00                                        //.
00E3                          L$550:
00E3    68 74 74 70 3A 00                               http:.
00E9                          L$551:
00E9    3A 2F 2F 00                                     ://.
00ED                          L$552:
00ED    3A 2F 2F 00                                     ://.
00F1                          L$553:
00F1    68 74 74 70 3A 2F 2F 00                         http://.
00F9                          L$554:
00F9    52 65 61 6C 6C 79 20 51 75 69 74 20 5B 59 2F 4E Really Quit [Y/N
0109    3F 5D 00                                        ?].
010C                          L$555:
010C    52 65 61 6C 6C 79 20 51 75 69 74 20 5B 59 2F 4E Really Quit [Y/N
011C    3F 5D 00                                        ?].
011F                          L$556:
011F    52 65 61 6C 6C 79 20 51 75 69 74 20 5B 59 2F 4E Really Quit [Y/N
012F    3F 5D 00                                        ?].
0132                          L$557:
0132    70 61 67 65 00                                  page.
0137                          L$558:
0137    73 63 72 65 65 6E 00                            screen.
013E                          L$559:
013E    61 64 64 72 65 73 73 20 62 61 72 00             address bar.
014A                          L$560:
014A    73 74 61 74 75 73 20 62 61 72 00                status bar.
0155                          L$561:
0155    62 61 63 6B 20 62 75 74 74 6F 6E 00             back button.
0161                          L$562:
0161    66 6F 72 77 61 72 64 20 62 75 74 74 6F 6E 00    forward button.
0170                          L$563:
0170    73 63 72 6F 6C 6C 20 62 61 72 00                scroll bar.
017B                          L$564:
017B    6C 69 6E 6B 00                                  link.
0180                          L$565:
0180    69 6D 61 67 65 00                               image.
0186                          L$566:
0186    61 64 64 72 65 73 73 20 62 61 72 00             address bar.
0192                          L$567:
0192    74 65 78 74 20 66 69 65 6C 64 00                text field.
019D                          L$568:
019D    62 75 74 74 6F 6E 00                            button.
01A4                          L$569:
01A4    73 65 6C 65 63 74 00                            select.
01AB                          L$570:
01AB    63 68 65 63 6B 62 6F 78 00                      checkbox.
01B4                          L$571:
01B4    74 65 78 74 00                                  text.
01B9                          L$572:
01B9    69 6E 74 65 72 66 61 63 65 00                   interface.
01C3                          L$573:
01C3    70 61 67 65 00                                  page.
01C8                          L$574:
01C8    47 6F 20 42 61 63 6B 00                         Go Back.
01D0                          L$575:
01D0    47 6F 20 46 6F 72 77 61 72 64 00                Go Forward.
01DB                          L$576:
01DB    44 6F 77 6E 6C 6F 61 64 00                      Download.
01E4                          L$577:
01E4    49 6D 61 67 65 73 3A 20 4F 4E 00                Images: ON.
01EF                          L$578:
01EF    49 6D 61 67 65 73 3A 20 4F 46 46 00             Images: OFF.
01FB                          L$579:
01FB    4A 50 45 47 3A 20 4F 4E 00                      JPEG: ON.
0204                          L$580:
0204    4A 50 45 47 3A 20 4F 46 46 00                   JPEG: OFF.
020E                          L$581:
020E    4A 50 45 47 20 62 65 73 74 3A 20 4F 46 46 00    JPEG best: OFF.
021D                          L$582:
021D    4A 50 45 47 20 62 65 73 74 3A 20 4F 4E 00 43 54 JPEG best: ON.CT
022D    58 20 6D 65 6E 75 20 6F 70 65 6E 20 78 3D 25 64 X menu open x=%d
023D    20 79 3D 25 64 20 6E 6F 64 65 3D 25 70 20 63 6F  y=%d node=%p co
024D    6E 74 65 78 74 3D 25 73 00 43 54 58 20 6D 65 6E ntext=%s.CTX men
025D    75 20 63 6C 6F 73 65 20 72 65 64 72 61 77 3D 25 u close redraw=%
026D    64 20 63 6F 6E 74 65 78 74 3D 25 73 00 43 54 58 d context=%s.CTX
027D    20 72 65 64 72 61 77 20 72 65 63 74 20 78 3D 25  redraw rect x=%
028D    64 20 79 3D 25 64 20 77 3D 25 64 20 68 3D 25 64 d y=%d w=%d h=%d
029D    20 70 61 67 65 3D 25 64 00 43 54 58 20 61 63 74  page=%d.CTX act
02AD    69 6F 6E 3D 25 64 20 6E 6F 64 65 3D 25 70 20 63 ion=%d node=%p c
02BD    6F 6E 74 65 78 74 3D 25 73 00 43 54 58 20 64 6F ontext=%s.CTX do
02CD    77 6E 6C 6F 61 64 20 6C 69 6E 6B 20 75 72 6C 3D wnload link url=
02DD    25 73 00 43 54 58 20 64 6F 77 6E 6C 6F 61 64 20 %s.CTX download 
02ED    63 75 72 72 65 6E 74 20 75 72 6C 3D 25 73 00 43 current url=%s.C
02FD    54 58 20 64 6F 77 6E 6C 6F 61 64 20 75 6E 61 76 TX download unav
030D    61 69 6C 61 62 6C 65 20 63 75 72 72 65 6E 74 20 ailable current 
031D    55 52 4C 20 65 6D 70 74 79 00                   URL empty.
0327                          L$583:
0327    4E 6F 20 63 75 72 72 65 6E 74 20 70 61 67 65 20 No current page 
0337    74 6F 20 64 6F 77 6E 6C 6F 61 64 00             to download.
0343                          L$584:
0343    49 6D 61 67 65 73 3A 20 4F 4E 00                Images: ON.
034E                          L$585:
034E    49 6D 61 67 65 73 3A 20 4F 46 46 00             Images: OFF.
035A                          L$586:
035A    4A 50 45 47 3A 20 4F 4E 00                      JPEG: ON.
0363                          L$587:
0363    4A 50 45 47 3A 20 4F 46 46 00                   JPEG: OFF.
036D                          L$588:
036D    4A 50 45 47 20 62 65 73 74 3A 20 4F 46 46 00    JPEG best: OFF.
037C                          L$589:
037C    4A 50 45 47 20 62 65 73 74 3A 20 4F 4E 00       JPEG best: ON.
038A                          L$590:
038A    23 00 42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 #.BOOT ui nodes 
039A    72 6F 6F 74 20 62 65 67 69 6E 00 42 4F 4F 54 20 root begin.BOOT 
03AA    75 69 20 6E 6F 64 65 73 20 72 6F 6F 74 20 64 6F ui nodes root do
03BA    6E 65 20 72 6F 6F 74 3D 25 70 00 42 4F 4F 54 20 ne root=%p.BOOT 
03CA    75 69 20 6E 6F 64 65 73 20 66 6F 6E 74 73 20 64 ui nodes fonts d
03DA    6F 6E 65 20 66 6F 6E 74 3D 25 70 20 73 6D 61 6C one font=%p smal
03EA    6C 3D 25 70 00 42 4F 4F 54 20 75 69 20 6E 6F 64 l=%p.BOOT ui nod
03FA    65 73 20 74 69 74 6C 65 20 62 65 67 69 6E 00 42 es title begin.B
040A    4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 74 69 74 OOT ui nodes tit
041A    6C 65 20 64 6F 6E 65 20 6E 6F 64 65 3D 25 70 00 le done node=%p.
042A    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 62 75 BOOT ui nodes bu
043A    74 74 6F 6E 73 20 62 65 67 69 6E 00             ttons begin.
0446                          L$591:
0446    20 3C 20 00                                      < .
044A                          L$592:
044A    20 3E 20 00 42 4F 4F 54 20 75 69 20 6E 6F 64 65  > .BOOT ui node
045A    73 20 62 75 74 74 6F 6E 73 20 64 6F 6E 65 20 62 s buttons done b
046A    61 63 6B 3D 25 70 20 66 6F 72 77 61 72 64 3D 25 ack=%p forward=%
047A    70 00 42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 p.BOOT ui nodes 
048A    61 64 64 72 65 73 73 20 62 65 67 69 6E 00 42 4F address begin.BO
049A    4F 54 20 75 69 20 6E 6F 64 65 73 20 61 64 64 72 OT ui nodes addr
04AA    65 73 73 20 64 6F 6E 65 20 6E 6F 64 65 3D 25 70 ess done node=%p
04BA    00 42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 73 .BOOT ui nodes s
04CA    74 61 74 75 73 20 62 65 67 69 6E 00 42 4F 4F 54 tatus begin.BOOT
04DA    20 75 69 20 6E 6F 64 65 73 20 73 74 61 74 75 73  ui nodes status
04EA    20 64 6F 6E 65 20 6E 6F 64 65 3D 25 70 00 42 4F  done node=%p.BO
04FA    4F 54 20 75 69 20 6E 6F 64 65 73 20 73 63 72 6F OT ui nodes scro
050A    6C 6C 62 61 72 20 62 65 67 69 6E 00 42 4F 4F 54 llbar begin.BOOT
051A    20 75 69 20 6E 6F 64 65 73 20 73 63 72 6F 6C 6C  ui nodes scroll
052A    62 61 72 20 64 6F 6E 65 20 6E 6F 64 65 3D 25 70 bar done node=%p
053A    00 42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 6D .BOOT ui nodes m
054A    61 72 6B 20 73 74 79 6C 65 73 20 62 65 67 69 6E ark styles begin
055A    00 42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 6D .BOOT ui nodes m
056A    61 72 6B 20 73 74 79 6C 65 73 20 64 6F 6E 65 00 ark styles done.
057A    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 6D 61 BOOT ui nodes ma
058A    72 6B 20 6C 61 79 6F 75 74 20 62 65 67 69 6E 00 rk layout begin.
059A    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 6D 61 BOOT ui nodes ma
05AA    72 6B 20 6C 61 79 6F 75 74 20 64 6F 6E 65 00 42 rk layout done.B
05BA    4F 4F 54 20 75 69 20 64 72 61 77 20 68 69 64 65 OOT ui draw hide
05CA    20 6D 6F 75 73 65 20 62 65 67 69 6E 00 42 4F 4F  mouse begin.BOO
05DA    54 20 75 69 20 64 72 61 77 20 63 6C 65 61 72 20 T ui draw clear 
05EA    62 65 67 69 6E 00 42 4F 4F 54 20 75 69 20 64 72 begin.BOOT ui dr
05FA    61 77 20 6E 6F 64 65 73 20 62 65 67 69 6E 00 42 aw nodes begin.B
060A    4F 4F 54 20 75 69 20 64 72 61 77 20 6E 6F 64 65 OOT ui draw node
061A    73 20 64 6F 6E 65 00 42 4F 4F 54 20 75 69 20 64 s done.BOOT ui d
062A    72 61 77 20 64 69 76 69 64 65 72 20 62 65 67 69 raw divider begi
063A    6E 00 42 4F 4F 54 20 75 69 20 64 72 61 77 20 73 n.BOOT ui draw s
064A    68 6F 77 20 6D 6F 75 73 65 20 62 65 67 69 6E 00 how mouse begin.
065A    42 4F 4F 54 20 75 69 20 64 72 61 77 20 64 6F 6E BOOT ui draw don
066A    65 00                                           e.
066C                          L$593:
066C    00                                              .

File contains no line numbers.
Comdat: far MemBlockHandle::MemBlockHandle( MemBlockHandle const far & ) SEGMENT ANY 'Interface_TEXT' 00000018 bytes
0000                          L$594:
0000                          far MemBlockHandle::MemBlockHandle( MemBlockHandle const far & ):
0000    56                        PUSH        SI 
0001    89 C6                     MOV         SI,AX 
0003    8E C2                     MOV         ES,DX 
0005    8E D9                     MOV         DS,CX 
0007    8A 07                     MOV         AL,byte ptr [BX] 
0009    26 88 04                  MOV         byte ptr ES:[SI],AL 
000C    43                        INC         BX 
000D    8D 44 01                  LEA         AX,0x1[SI] 
0010    9A 00 00 00 00            CALL        far MemBlockHandle::__ee0i0::__ee0i0( MemBlockHandle::__ee0i0 const far & ) 
0015    48                        DEC         AX 
0016    5E                        POP         SI 
0017    CB                        RETF        

Routine Size: 24 bytes,    Routine Base: W?$ct:MemBlockHandle$f(rfx$0$)_ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far MemBlockHandle::__ee0i0::__ee0i0( MemBlockHandle::__ee0i0 const far & )
			0011 

File contains no line numbers.
Comdat: far MemBlockHandle::__ee0i0::__ee0i0( MemBlockHandle::__ee0i0 const far & ) SEGMENT ANY 'Interface_TEXT' 00000010 bytes
0000                          far MemBlockHandle::__ee0i0::__ee0i0( MemBlockHandle::__ee0i0 const far & ):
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

Routine Size: 16 bytes,    Routine Base: W?$ct:__ee0i0$:MemBlockHandle$f(rfx$0:1$)_ + 0000

No disassembly errors

List of external references

SYMBOL
-------

File contains no line numbers.
Comdat: TextElement::Data far * far Allocator::Alloc<TextElement::Data far,MemBlockHandle far >( MemBlockHandle ) SEGMENT ANY 'Interface_TEXT' 00000060 bytes
0000                          TextElement::Data far * far Allocator::Alloc<TextElement::Data far,MemBlockHandle far >( MemBlockHandle ):
0000    53                        PUSH        BX 
0001    51                        PUSH        CX 
0002    56                        PUSH        SI 
0003    57                        PUSH        DI 
0004    55                        PUSH        BP 
0005    89 E5                     MOV         BP,SP 
0007    89 C6                     MOV         SI,AX 
0009    8E DA                     MOV         DS,DX 
000B    C4 3C                     LES         DI,dword ptr [SI] 
000D    BB 1E 00                  MOV         BX,0x001e 
0010    26 FF 1D                  CALL        dword ptr ES:[DI] 
0013    85 D2                     TEST        DX,DX 
0015    75 04                     JNE         L$595 
0017    85 C0                     TEST        AX,AX 
0019    74 39                     JE          L$597 
001B                          L$595:
001B    89 C3                     MOV         BX,AX 
001D    89 D1                     MOV         CX,DX 
001F    B8 1E 00                  MOV         AX,0x001e 
0022    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0027    85 D2                     TEST        DX,DX 
0029    75 04                     JNE         L$596 
002B    85 C0                     TEST        AX,AX 
002D    74 29                     JE          L$598 
002F                          L$596:
002F    BB 01 00                  MOV         BX,0x0001 
0032    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
0037    05 14 00                  ADD         AX,0x0014 
003A    8C D1                     MOV         CX,SS 
003C    8D 5E 0E                  LEA         BX,0xe[BP] 
003F    9A 00 00 00 00            CALL        L$594 
0044    8E DA                     MOV         DS,DX 
0046    89 C3                     MOV         BX,AX 
0048    83 EB 14                  SUB         BX,0x0014 
004B    C7 47 1C FF FF            MOV         word ptr 0x1c[BX],0xffff 
0050    89 D8                     MOV         AX,BX 
0052    EB 04                     JMP         L$598 
0054                          L$597:
0054    31 C0                     XOR         AX,AX 
0056    31 D2                     XOR         DX,DX 
0058                          L$598:
0058    5D                        POP         BP 
0059    5F                        POP         DI 
005A    5E                        POP         SI 
005B    59                        POP         CX 
005C    5B                        POP         BX 
005D    CA 08 00                  RETF        0x0008 

Routine Size: 96 bytes,    Routine Base: W?Alloc$::1f$Data$:TextElement$$1f$MemBlockHandle$$:Allocator$f($3$)pf$1:2$ + 0000

No disassembly errors

List of external references

SYMBOL
-------
far Node::Node( Node::Type )
			0033 
void far * far operator new( int unsigned, void far * )
			0023 

File contains no line numbers.
Comdat: Stack<Coord far >::Entry far * far Allocator::Alloc<Stack<Coord far >::Entry far >() SEGMENT ANY 'Interface_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$599 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$600 
0018                          L$599:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$601 
0026                          L$600:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$601:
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
Comdat: Stack<LayoutParams far >::Entry far * far Allocator::Alloc<Stack<LayoutParams far >::Entry far >() SEGMENT ANY 'Interface_TEXT' 0000002F bytes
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
0012    75 04                     JNE         L$602 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$603 
0018                          L$602:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$604 
0026                          L$603:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$604:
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
bool far AppInterface::FocusNode( Node far * )
			Interface_TEXT		000036A7
bool far AppInterface::HandleContextMenuKey( short unsigned )
			Interface_TEXT		00001DD8
bool far AppInterface::IsInterfaceNode( Node far * )
			Interface_TEXT		00003666
bool far AppInterface::IsOverNode( Node far *, int, int )
			Interface_TEXT		00002A3E
char const far * far AppInterface::GetContextName( Node far *, bool )
			Interface_TEXT		0000125C
far AppInterface::AppInterface( App far & )
			Interface_TEXT		00000000
int far AppInterface::PickContextMenuAction( int, int )
			Interface_TEXT		00001D5F
Node far * far AppInterface::PickNode( int, int )
			Interface_TEXT		00002AD9
void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType )
			Interface_TEXT		0000384E
void far AppInterface::CloseContextMenu( bool )
			Interface_TEXT		000016D3
void far AppInterface::CycleNodes( int )
			Interface_TEXT		000038FC
void far AppInterface::DrawContextMenu()
			Interface_TEXT		0000193A
void far AppInterface::DrawContextMenuRow( int )
			Interface_TEXT		00001B96
void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool )
			Interface_TEXT		0000343E
void far AppInterface::ExecuteContextMenuAction( int )
			Interface_TEXT		00001F86
void far AppInterface::GenerateInterfaceNodes()
			Interface_TEXT		00002EA1
void far AppInterface::HandleClick( int, int )
			Interface_TEXT		00002C06
void far AppInterface::HandleDrag( int, int )
			Interface_TEXT		00002CD3
void far AppInterface::HandleRelease( int, int )
			Interface_TEXT		00002D8E
void far AppInterface::Init()
			Interface_TEXT		00000111
void far AppInterface::OnAddressBarSubmit( Node far * )
			Interface_TEXT		000037E5
void far AppInterface::OnBackButtonPressed( Node far * )
			Interface_TEXT		000037C9
void far AppInterface::OnForwardButtonPressed( Node far * )
			Interface_TEXT		000037D7
void far AppInterface::OnScrollBarMoved( Node far * )
			Interface_TEXT		00003ABC
void far AppInterface::OpenContextMenu( int, int, Node far *, bool )
			Interface_TEXT		00001428
void far AppInterface::OpenContextMenuForKeyboard()
			Interface_TEXT		00001605
void far AppInterface::RedrawAfterContextMenu()
			Interface_TEXT		000016FA
void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int )
			Interface_TEXT		00001891
void far AppInterface::Reset()
			Interface_TEXT		00000179
void far AppInterface::ScrollAbsolute( int )
			Interface_TEXT		000038EB
void far AppInterface::ScrollRelative( int )
			Interface_TEXT		00003882
void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType )
			Interface_TEXT		0000381D
void far AppInterface::SetTitle( char const far * )
			Interface_TEXT		000034F7
void far AppInterface::ToggleStatusAndTitleBar()
			Interface_TEXT		00003AE3
void far AppInterface::TransformScreenToPage( int far &, int far & )
			Interface_TEXT		00002BDD
void far AppInterface::Update()
			Interface_TEXT		000002B9
void far AppInterface::UpdateAddressBar( URL const far & )
			Interface_TEXT		00002E19
void far AppInterface::UpdateContextMenu( int, int, int )
			Interface_TEXT		00001E92
void far AppInterface::UpdatePageScrollBar()
			Interface_TEXT		00002E5D
void far AppInterface::UpdateStatusBarNetwork()
			Interface_TEXT		0000386E
