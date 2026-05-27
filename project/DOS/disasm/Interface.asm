Module: F:\DOS\MICROWEB\dev\src\Interface.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Interface_TEXT BYTE USE16 00003F14 bytes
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
0118    83 EC 10                  SUB         SP,0x0010 
011B    89 C6                     MOV         SI,AX 
011D    89 D7                     MOV         DI,DX 
011F    B8 00 00                  MOV         AX,Interface_DATA2 
0122    50                        PUSH        AX 
0123    B8 00 00                  MOV         AX,offset L$542 
0126    50                        PUSH        AX 
0127    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
012C    83 C4 04                  ADD         SP,0x0004 
012F    89 F0                     MOV         AX,SI 
0131    0E                        PUSH        CS 
0132    E8 00 00                  CALL        void far AppInterface::GenerateInterfaceNodes() 
0135    B8 00 00                  MOV         AX,Interface_DATA2 
0138    50                        PUSH        AX 
0139    B8 1D 00                  MOV         AX,offset L$543 
013C    50                        PUSH        AX 
013D    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0142    83 C4 04                  ADD         SP,0x0004 
0145    B8 00 00                  MOV         AX,Interface_DATA2 
0148    50                        PUSH        AX 
0149    B8 39 00                  MOV         AX,offset L$544 
014C    50                        PUSH        AX 
014D    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0152    83 C4 04                  ADD         SP,0x0004 
0155    BB 51 00                  MOV         BX,offset L$545 
0158    B9 00 00                  MOV         CX,Interface_DATA2 
015B    89 F0                     MOV         AX,SI 
015D    89 FA                     MOV         DX,DI 
015F    0E                        PUSH        CS 
0160    E8 00 00                  CALL        void far AppInterface::SetTitle( char const far * ) 
0163    B8 00 00                  MOV         AX,Interface_DATA2 
0166    50                        PUSH        AX 
0167    B8 5A 00                  MOV         AX,offset L$546 
016A    50                        PUSH        AX 
016B    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0170    83 C4 04                  ADD         SP,0x0004 
0173    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
0178    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
017B    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
017E    8B 0F                     MOV         CX,word ptr [BX] 
0180    8B 5F 02                  MOV         BX,word ptr 0x2[BX] 
0183    89 46 F0                  MOV         word ptr -0x10[BP],AX 
0186    89 56 F2                  MOV         word ptr -0xe[BP],DX 
0189    31 C0                     XOR         AX,AX 
018B    89 46 F4                  MOV         word ptr -0xc[BP],AX 
018E    89 46 F6                  MOV         word ptr -0xa[BP],AX 
0191    89 C8                     MOV         AX,CX 
0193    89 4E F8                  MOV         word ptr -0x8[BP],CX 
0196    89 5E FA                  MOV         word ptr -0x6[BP],BX 
0199    31 C8                     XOR         AX,CX 
019B    89 46 FC                  MOV         word ptr -0x4[BP],AX 
019E    C7 46 FE 00 00            MOV         word ptr -0x2[BP],0x0000 
01A3    B8 00 00                  MOV         AX,Interface_DATA2 
01A6    50                        PUSH        AX 
01A7    B8 71 00                  MOV         AX,offset L$547 
01AA    50                        PUSH        AX 
01AB    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
01B0    83 C4 04                  ADD         SP,0x0004 
01B3    B8 01 00                  MOV         AX,0x0001 
01B6    50                        PUSH        AX 
01B7    8C D1                     MOV         CX,SS 
01B9    8D 5E F0                  LEA         BX,-0x10[BP] 
01BC    89 F0                     MOV         AX,SI 
01BE    89 FA                     MOV         DX,DI 
01C0    0E                        PUSH        CS 
01C1    E8 00 00                  CALL        void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool ) 
01C4    B8 00 00                  MOV         AX,Interface_DATA2 
01C7    50                        PUSH        AX 
01C8    B8 8E 00                  MOV         AX,offset L$548 
01CB                          L$1:
01CB    50                        PUSH        AX 
01CC    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
01D1    83 C4 04                  ADD         SP,0x0004 
01D4    E9 35 3D                  JMP         L$539 

Routine Size: 198 bytes,    Routine Base: Interface_TEXT + 0111

01D7                          void far AppInterface::Reset():
01D7    53                        PUSH        BX 
01D8    51                        PUSH        CX 
01D9    56                        PUSH        SI 
01DA    57                        PUSH        DI 
01DB    55                        PUSH        BP 
01DC    89 E5                     MOV         BP,SP 
01DE    50                        PUSH        AX 
01DF    89 C6                     MOV         SI,AX 
01E1    89 56 FE                  MOV         word ptr -0x2[BP],DX 
01E4    31 DB                     XOR         BX,BX 
01E6    0E                        PUSH        CS 
01E7    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
01EA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
01ED    C6 84 29 02 00            MOV         byte ptr 0x229[SI],0x00 
01F2    C7 84 68 02 00 00         MOV         word ptr 0x268[SI],0x0000 
01F8    C7 84 6A 02 00 00         MOV         word ptr 0x26a[SI],0x0000 
01FE    C7 84 26 02 00 00         MOV         word ptr 0x226[SI],0x0000 
0204    8B 84 18 02               MOV         AX,word ptr 0x218[SI] 
0208    8B 94 1A 02               MOV         DX,word ptr 0x21a[SI] 
020C    85 D2                     TEST        DX,DX 
020E    75 04                     JNE         L$2 
0210    85 C0                     TEST        AX,AX 
0212    74 1F                     JE          L$3 
0214                          L$2:
0214    89 C3                     MOV         BX,AX 
0216    89 D1                     MOV         CX,DX 
0218    89 F0                     MOV         AX,SI 
021A    8C DA                     MOV         DX,DS 
021C    0E                        PUSH        CS 
021D    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
0220    84 C0                     TEST        AL,AL 
0222    75 0F                     JNE         L$3 
0224    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0227    C7 84 18 02 00 00         MOV         word ptr 0x218[SI],0x0000 
022D    C7 84 1A 02 00 00         MOV         word ptr 0x21a[SI],0x0000 
0233                          L$3:
0233    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0236    C7 84 18 02 00 00         MOV         word ptr 0x218[SI],0x0000 
023C    C7 84 1A 02 00 00         MOV         word ptr 0x21a[SI],0x0000 
0242    8B 84 1C 02               MOV         AX,word ptr 0x21c[SI] 
0246    8B 94 1E 02               MOV         DX,word ptr 0x21e[SI] 
024A    85 D2                     TEST        DX,DX 
024C    75 04                     JNE         L$4 
024E    85 C0                     TEST        AX,AX 
0250    74 32                     JE          L$5 
0252                          L$4:
0252    89 C3                     MOV         BX,AX 
0254    89 D1                     MOV         CX,DX 
0256    89 F0                     MOV         AX,SI 
0258    8C DA                     MOV         DX,DS 
025A    0E                        PUSH        CS 
025B    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
025E    84 C0                     TEST        AL,AL 
0260    75 22                     JNE         L$5 
0262    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0265    C7 84 1C 02 00 00         MOV         word ptr 0x21c[SI],0x0000 
026B    C7 84 1E 02 00 00         MOV         word ptr 0x21e[SI],0x0000 
0271    36 C5 3E 00 00            LDS         DI,dword ptr SS:InputDriver far * far Platform::input 
0276    C4 0D                     LES         CX,dword ptr [DI] 
0278    31 DB                     XOR         BX,BX 
027A    89 F8                     MOV         AX,DI 
027C    8C DA                     MOV         DX,DS 
027E    89 CF                     MOV         DI,CX 
0280    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
0284                          L$5:
0284    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
0287    C7 84 0C 02 00 00         MOV         word ptr 0x20c[SI],0x0000 
028D    C7 84 0E 02 00 00         MOV         word ptr 0x20e[SI],0x0000 
0293    C7 84 10 02 00 00         MOV         word ptr 0x210[SI],0x0000 
0299    C7 84 12 02 00 00         MOV         word ptr 0x212[SI],0x0000 
029F    BB 01 00                  MOV         BX,0x0001 
02A2    89 F0                     MOV         AX,SI 
02A4    8C DA                     MOV         DX,DS 
02A6    0E                        PUSH        CS 
02A7    E8 00 00                  CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
02AA    31 DB                     XOR         BX,BX 
02AC    89 F0                     MOV         AX,SI 
02AE    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
02B1    0E                        PUSH        CS 
02B2    E8 00 00                  CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
02B5    89 F0                     MOV         AX,SI 
02B7    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
02BA    0E                        PUSH        CS 
02BB    E8 00 00                  CALL        void far AppInterface::UpdatePageScrollBar() 
02BE    E9 4B 3C                  JMP         L$539 
02C1                          L$6:
02C1    08 00 09 00 0C 00 1B 00 20 00 6D 00 00 0F 20 39 ........ .m... 9
02D1    00 3C 00 3D 00 3F 00 40 00 41 00 47 00 48 00 49 .<.=.?.@.A.G.H.I
02E1    00 4B 00 4D 00 4F 00 50 00 51                   .K.M.O.P.Q
02EB    59 11                                           DW	offset L$190
02ED    CC 11                                           DW	offset L$196
02EF    7E 11                                           DW	offset L$192
02F1    A4 10                                           DW	offset L$176
02F3    0A 11                                           DW	offset L$184
02F5    E1 11                                           DW	offset L$199
02F7    DC 11                                           DW	offset L$198
02F9    F9 10                                           DW	offset L$183
02FB    6E 11                                           DW	offset L$191
02FD    AB 11                                           DW	offset L$194
02FF    96 11                                           DW	offset L$193
0301    7E 11                                           DW	offset L$192
0303    B7 11                                           DW	offset L$195
0305    1C 11                                           DW	offset L$185
0307    B8 10                                           DW	offset L$177
0309    F9 10                                           DW	offset L$183
030B    C2 10                                           DW	offset L$179
030D    EC 10                                           DW	offset L$182
030F    2B 11                                           DW	offset L$187
0311    BD 10                                           DW	offset L$178
0313    0A 11                                           DW	offset L$184
0315    82 0F                                           DW	offset L$165

Routine Size: 320 bytes,    Routine Base: Interface_TEXT + 01D7

0317                          void far AppInterface::Update():
0317    53                        PUSH        BX 
0318    51                        PUSH        CX 
0319    56                        PUSH        SI 
031A    57                        PUSH        DI 
031B    55                        PUSH        BP 
031C    89 E5                     MOV         BP,SP 
031E    81 EC D2 00               SUB         SP,0x00d2 
0322    50                        PUSH        AX 
0323    52                        PUSH        DX 
0324    81 ED 80 00               SUB         BP,0x0080 
0328    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
032D    C4 3C                     LES         DI,dword ptr [SI] 
032F    8D 56 62                  LEA         DX,0x62[BP] 
0332    16                        PUSH        SS 
0333    52                        PUSH        DX 
0334    8D 56 50                  LEA         DX,0x50[BP] 
0337    16                        PUSH        SS 
0338    52                        PUSH        DX 
0339    8C D1                     MOV         CX,SS 
033B    8D 5E 36                  LEA         BX,0x36[BP] 
033E    89 F0                     MOV         AX,SI 
0340    8C DA                     MOV         DX,DS 
0342    26 FF 5D 18               CALL        dword ptr ES:0x18[DI] 
0346    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
0349    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
034C    8B 9F 14 02               MOV         BX,word ptr 0x214[BX] 
0350    8B 76 AC                  MOV         SI,word ptr -0x54[BP] 
0353    8E 9C 16 02               MOV         DS,word ptr 0x216[SI] 
0357    80 BF 12 24 00            CMP         byte ptr 0x2412[BX],0x00 
035C    75 04                     JNE         L$7 
035E    B0 01                     MOV         AL,0x01 
0360    EB 02                     JMP         L$8 
0362                          L$7:
0362    30 C0                     XOR         AL,AL 
0364                          L$8:
0364    88 46 7C                  MOV         byte ptr 0x7c[BP],AL 
0367    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
036A    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
036D    80 BF 28 02 00            CMP         byte ptr 0x228[BX],0x00 
0372    74 30                     JE          L$10 
0374    FF 76 36                  PUSH        word ptr 0x36[BP] 
0377    8B 4E 62                  MOV         CX,word ptr 0x62[BP] 
037A    8B 5E 50                  MOV         BX,word ptr 0x50[BP] 
037D    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
0380    8C DA                     MOV         DX,DS 
0382    0E                        PUSH        CS 
0383    E8 00 00                  CALL        void far AppInterface::UpdateContextMenu( int, int, int ) 
0386                          L$9:
0386    8B 46 50                  MOV         AX,word ptr 0x50[BP] 
0389    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
038C    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
038F    89 87 22 02               MOV         word ptr 0x222[BX],AX 
0393    8B 46 62                  MOV         AX,word ptr 0x62[BP] 
0396    89 87 24 02               MOV         word ptr 0x224[BX],AX 
039A    8B 46 36                  MOV         AX,word ptr 0x36[BP] 
039D    89 87 20 02               MOV         word ptr 0x220[BX],AX 
03A1    E9 0F 0F                  JMP         L$209 
03A4                          L$10:
03A4    8B 87 1C 02               MOV         AX,word ptr 0x21c[BX] 
03A8    89 46 40                  MOV         word ptr 0x40[BP],AX 
03AB    89 DF                     MOV         DI,BX 
03AD    8B BD 1E 02               MOV         DI,word ptr 0x21e[DI] 
03B1    85 FF                     TEST        DI,DI 
03B3    75 04                     JNE         L$11 
03B5    85 C0                     TEST        AX,AX 
03B7    74 17                     JE          L$12 
03B9                          L$11:
03B9    FF 76 62                  PUSH        word ptr 0x62[BP] 
03BC    FF 76 50                  PUSH        word ptr 0x50[BP] 
03BF    89 C3                     MOV         BX,AX 
03C1    89 F9                     MOV         CX,DI 
03C3    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
03C6    8C DA                     MOV         DX,DS 
03C8    0E                        PUSH        CS 
03C9    E8 00 00                  CALL        bool far AppInterface::IsOverNode( Node far *, int, int ) 
03CC    84 C0                     TEST        AL,AL 
03CE    74 28                     JE          L$13 
03D0                          L$12:
03D0    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
03D3    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
03D6    8B 97 1C 02               MOV         DX,word ptr 0x21c[BX] 
03DA    8B 87 1E 02               MOV         AX,word ptr 0x21e[BX] 
03DE    85 C0                     TEST        AX,AX 
03E0    75 34                     JNE         L$14 
03E2    85 D2                     TEST        DX,DX 
03E4    75 30                     JNE         L$14 
03E6    8B 46 50                  MOV         AX,word ptr 0x50[BP] 
03E9    3B 87 22 02               CMP         AX,word ptr 0x222[BX] 
03ED    75 09                     JNE         L$13 
03EF    8B 46 62                  MOV         AX,word ptr 0x62[BP] 
03F2    3B 87 24 02               CMP         AX,word ptr 0x224[BX] 
03F6    74 1E                     JE          L$14 
03F8                          L$13:
03F8    8B 4E 62                  MOV         CX,word ptr 0x62[BP] 
03FB    8B 5E 50                  MOV         BX,word ptr 0x50[BP] 
03FE    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
0401    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
0404    0E                        PUSH        CS 
0405    E8 00 00                  CALL        Node far * far AppInterface::PickNode( int, int ) 
0408    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
040B    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
040E    89 87 1C 02               MOV         word ptr 0x21c[BX],AX 
0412    89 97 1E 02               MOV         word ptr 0x21e[BX],DX 
0416                          L$14:
0416    80 7E 7C 00               CMP         byte ptr 0x7c[BP],0x00 
041A    74 60                     JE          L$15 
041C    F6 46 36 02               TEST        byte ptr 0x36[BP],0x02 
0420    74 5A                     JE          L$15 
0422    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
0425    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
0428    F6 87 20 02 02            TEST        byte ptr 0x220[BX],0x02 
042D    75 4D                     JNE         L$15 
042F    8B 9F 54 02               MOV         BX,word ptr 0x254[BX] 
0433    8B 76 AC                  MOV         SI,word ptr -0x54[BP] 
0436    8E 9C 56 02               MOV         DS,word ptr 0x256[SI] 
043A    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
043D    03 47 09                  ADD         AX,word ptr 0x9[BX] 
0440    3B 46 62                  CMP         AX,word ptr 0x62[BP] 
0443    7F 37                     JG          L$15 
0445    8B 46 50                  MOV         AX,word ptr 0x50[BP] 
0448    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
044B    89 F3                     MOV         BX,SI 
044D    3B 87 04 02               CMP         AX,word ptr 0x204[BX] 
0451    7C 2B                     JL          L$16 
0453    8B 46 62                  MOV         AX,word ptr 0x62[BP] 
0456    3B 87 06 02               CMP         AX,word ptr 0x206[BX] 
045A    7C 22                     JL          L$16 
045C    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
0460    03 87 08 02               ADD         AX,word ptr 0x208[BX] 
0464    3B 46 50                  CMP         AX,word ptr 0x50[BP] 
0467    7E 15                     JLE         L$16 
0469    8B 87 06 02               MOV         AX,word ptr 0x206[BX] 
046D    03 87 0A 02               ADD         AX,word ptr 0x20a[BX] 
0471    3B 46 62                  CMP         AX,word ptr 0x62[BP] 
0474    7E 08                     JLE         L$16 
0476    C6 46 7E 01               MOV         byte ptr 0x7e[BP],0x01 
047A    EB 06                     JMP         L$17 
047C                          L$15:
047C    EB 4E                     JMP         L$19 
047E                          L$16:
047E    C6 46 7E 00               MOV         byte ptr 0x7e[BP],0x00 
0482                          L$17:
0482    8B 4E 62                  MOV         CX,word ptr 0x62[BP] 
0485    8B 5E 50                  MOV         BX,word ptr 0x50[BP] 
0488    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
048B    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
048E    0E                        PUSH        CS 
048F    E8 00 00                  CALL        Node far * far AppInterface::PickNode( int, int ) 
0492    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
0495    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
0498    89 87 1C 02               MOV         word ptr 0x21c[BX],AX 
049C    89 97 1E 02               MOV         word ptr 0x21e[BX],DX 
04A0    8A 46 7E                  MOV         AL,byte ptr 0x7e[BP] 
04A3    84 C0                     TEST        AL,AL 
04A5    74 02                     JE          L$18 
04A7    B0 01                     MOV         AL,0x01 
04A9                          L$18:
04A9    30 E4                     XOR         AH,AH 
04AB    50                        PUSH        AX 
04AC    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
04AF    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
04B2    FF B7 1E 02               PUSH        word ptr 0x21e[BX] 
04B6    FF B7 1C 02               PUSH        word ptr 0x21c[BX] 
04BA    8B 4E 62                  MOV         CX,word ptr 0x62[BP] 
04BD    8B 5E 50                  MOV         BX,word ptr 0x50[BP] 
04C0    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
04C3    8C DA                     MOV         DX,DS 
04C5    0E                        PUSH        CS 
04C6    E8 00 00                  CALL        void far AppInterface::OpenContextMenu( int, int, Node far *, bool ) 
04C9    E9 BA FE                  JMP         L$9 
04CC                          L$19:
04CC    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
04D1    8B 04                     MOV         AX,word ptr [SI] 
04D3    89 46 60                  MOV         word ptr 0x60[BP],AX 
04D6    8E 44 02                  MOV         ES,word ptr 0x2[SI] 
04D9    8D 56 64                  LEA         DX,0x64[BP] 
04DC    16                        PUSH        SS 
04DD    52                        PUSH        DX 
04DE    8C D1                     MOV         CX,SS 
04E0    8D 5E 48                  LEA         BX,0x48[BP] 
04E3    89 F0                     MOV         AX,SI 
04E5    8C DA                     MOV         DX,DS 
04E7    8B 76 60                  MOV         SI,word ptr 0x60[BP] 
04EA    26 FF 5C 20               CALL        dword ptr ES:0x20[SI] 
04EE    84 C0                     TEST        AL,AL 
04F0    74 2D                     JE          L$20 
04F2    8B 4E 64                  MOV         CX,word ptr 0x64[BP] 
04F5    8B 5E 48                  MOV         BX,word ptr 0x48[BP] 
04F8    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
04FB    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
04FE    0E                        PUSH        CS 
04FF    E8 00 00                  CALL        Node far * far AppInterface::PickNode( int, int ) 
0502    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
0505    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
0508    89 87 1C 02               MOV         word ptr 0x21c[BX],AX 
050C    89 97 1E 02               MOV         word ptr 0x21e[BX],DX 
0510    8B 4E 64                  MOV         CX,word ptr 0x64[BP] 
0513    8B 5E 48                  MOV         BX,word ptr 0x48[BP] 
0516    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
0519    8C DA                     MOV         DX,DS 
051B    0E                        PUSH        CS 
051C    E8 00 00                  CALL        void far AppInterface::HandleClick( int, int ) 
051F                          L$20:
051F    F6 46 36 01               TEST        byte ptr 0x36[BP],0x01 
0523    74 2F                     JE          L$22 
0525    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
0528    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
052B    F6 87 20 02 01            TEST        byte ptr 0x220[BX],0x01 
0530    74 22                     JE          L$22 
0532    8B 46 50                  MOV         AX,word ptr 0x50[BP] 
0535    3B 87 22 02               CMP         AX,word ptr 0x222[BX] 
0539    75 09                     JNE         L$21 
053B    8B 46 62                  MOV         AX,word ptr 0x62[BP] 
053E    3B 87 24 02               CMP         AX,word ptr 0x224[BX] 
0542    74 10                     JE          L$22 
0544                          L$21:
0544    8B 4E 62                  MOV         CX,word ptr 0x62[BP] 
0547    8B 5E 50                  MOV         BX,word ptr 0x50[BP] 
054A    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
054D    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
0550    0E                        PUSH        CS 
0551    E8 00 00                  CALL        void far AppInterface::HandleDrag( int, int ) 
0554                          L$22:
0554    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
0559    8B 04                     MOV         AX,word ptr [SI] 
055B    89 46 60                  MOV         word ptr 0x60[BP],AX 
055E    8E 44 02                  MOV         ES,word ptr 0x2[SI] 
0561    8D 56 64                  LEA         DX,0x64[BP] 
0564    16                        PUSH        SS 
0565    52                        PUSH        DX 
0566    8C D1                     MOV         CX,SS 
0568    8D 5E 48                  LEA         BX,0x48[BP] 
056B    89 F0                     MOV         AX,SI 
056D    8C DA                     MOV         DX,DS 
056F    8B 76 60                  MOV         SI,word ptr 0x60[BP] 
0572    26 FF 5C 24               CALL        dword ptr ES:0x24[SI] 
0576    84 C0                     TEST        AL,AL 
0578    74 10                     JE          L$23 
057A    8B 4E 64                  MOV         CX,word ptr 0x64[BP] 
057D    8B 5E 48                  MOV         BX,word ptr 0x48[BP] 
0580    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
0583    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
0586    0E                        PUSH        CS 
0587    E8 00 00                  CALL        void far AppInterface::HandleRelease( int, int ) 
058A                          L$23:
058A    8B 46 50                  MOV         AX,word ptr 0x50[BP] 
058D    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
0590    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
0593    89 87 22 02               MOV         word ptr 0x222[BX],AX 
0597    8B 46 62                  MOV         AX,word ptr 0x62[BP] 
059A    89 87 24 02               MOV         word ptr 0x224[BX],AX 
059E    8B 46 36                  MOV         AX,word ptr 0x36[BP] 
05A1    89 87 20 02               MOV         word ptr 0x220[BX],AX 
05A5    8B 87 1C 02               MOV         AX,word ptr 0x21c[BX] 
05A9    8B 97 1E 02               MOV         DX,word ptr 0x21e[BX] 
05AD    39 FA                     CMP         DX,DI 
05AF    75 05                     JNE         L$24 
05B1    3B 46 40                  CMP         AX,word ptr 0x40[BP] 
05B4    74 15                     JE          L$25 
05B6                          L$24:
05B6    C6 46 7A 00               MOV         byte ptr 0x7a[BP],0x00 
05BA    89 C2                     MOV         DX,AX 
05BC    8B 87 1E 02               MOV         AX,word ptr 0x21e[BX] 
05C0    85 C0                     TEST        AX,AX 
05C2    75 0A                     JNE         L$26 
05C4    85 D2                     TEST        DX,DX 
05C6    75 06                     JNE         L$26 
05C8    E9 74 09                  JMP         L$159 
05CB                          L$25:
05CB    E9 95 09                  JMP         L$162 
05CE                          L$26:
05CE    89 D3                     MOV         BX,DX 
05D0    8B 76 AC                  MOV         SI,word ptr -0x54[BP] 
05D3    8E 9C 1E 02               MOV         DS,word ptr 0x21e[SI] 
05D7    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
05DA    24 7F                     AND         AL,0x7f 
05DC    34 C0                     XOR         AL,0xc0 
05DE    04 40                     ADD         AL,0x40 
05E0    3C 09                     CMP         AL,0x09 
05E2    74 0B                     JE          L$27 
05E4    3C 06                     CMP         AL,0x06 
05E6    74 0D                     JE          L$29 
05E8    3C 03                     CMP         AL,0x03 
05EA    74 06                     JE          L$28 
05EC    E9 45 09                  JMP         L$158 
05EF                          L$27:
05EF    E9 07 09                  JMP         L$154 
05F2                          L$28:
05F2    E9 10 09                  JMP         L$155 
05F5                          L$29:
05F5    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
05FA    C4 3C                     LES         DI,dword ptr [SI] 
05FC    BB 01 00                  MOV         BX,0x0001 
05FF    89 F0                     MOV         AX,SI 
0601    8C DA                     MOV         DX,DS 
0603    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
0607    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
060A    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
060D    8B BF 1C 02               MOV         DI,word ptr 0x21c[BX] 
0611    89 DE                     MOV         SI,BX 
0613    8B B4 1E 02               MOV         SI,word ptr 0x21e[SI] 
0617    83 C7 14                  ADD         DI,0x0014 
061A    B8 0E 00                  MOV         AX,0x000e 
061D    50                        PUSH        AX 
061E    BB AA 00                  MOV         BX,offset L$549 
0621    B9 00 00                  MOV         CX,Interface_DATA2 
0624    89 F8                     MOV         AX,DI 
0626    89 F2                     MOV         DX,SI 
0628    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
062D    85 D2                     TEST        DX,DX 
062F    75 07                     JNE         L$30 
0631    85 C0                     TEST        AX,AX 
0633    75 03                     JNE         L$30 
0635    E9 18 09                  JMP         L$161 
0638                          L$30:
0638    B8 01 00                  MOV         AX,0x0001 
063B    50                        PUSH        AX 
063C    B8 0E 00                  MOV         AX,0x000e 
063F    50                        PUSH        AX 
0640    BB AA 00                  MOV         BX,offset L$549 
0643    B9 00 00                  MOV         CX,Interface_DATA2 
0646    89 F8                     MOV         AX,DI 
0648    89 F2                     MOV         DX,SI 
064A    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
064F    89 D3                     MOV         BX,DX 
0651    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
0654    8B 76 AC                  MOV         SI,word ptr -0x54[BP] 
0657    8B 94 14 02               MOV         DX,word ptr 0x214[SI] 
065B    89 F7                     MOV         DI,SI 
065D    8B BD 16 02               MOV         DI,word ptr 0x216[DI] 
0661    83 C2 42                  ADD         DX,0x0042 
0664    89 56 68                  MOV         word ptr 0x68[BP],DX 
0667    89 C6                     MOV         SI,AX 
0669    89 5E 58                  MOV         word ptr 0x58[BP],BX 
066C    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
0672    75 0C                     JNE         L$31 
0674    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
067A    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
0680                          L$31:
0680    BB C5 00                  MOV         BX,offset L$550 
0683    B9 00 00                  MOV         CX,Interface_DATA2 
0686    89 F0                     MOV         AX,SI 
0688    8B 56 58                  MOV         DX,word ptr 0x58[BP] 
068B    9A 00 00 00 00            CALL        strstr_ 
0690    89 C1                     MOV         CX,AX 
0692    85 D2                     TEST        DX,DX 
0694    75 04                     JNE         L$32 
0696    85 C0                     TEST        AX,AX 
0698    74 64                     JE          L$39 
069A                          L$32:
069A    BB 3F 00                  MOV         BX,0x003f 
069D    89 F0                     MOV         AX,SI 
069F    8B 56 58                  MOV         DX,word ptr 0x58[BP] 
06A2    9A 00 00 00 00            CALL        strchr_ 
06A7    85 D2                     TEST        DX,DX 
06A9    75 04                     JNE         L$33 
06AB    85 C0                     TEST        AX,AX 
06AD    74 04                     JE          L$34 
06AF                          L$33:
06AF    39 C1                     CMP         CX,AX 
06B1    73 4B                     JAE         L$39 
06B3                          L$34:
06B3    89 F3                     MOV         BX,SI 
06B5    8B 4E 58                  MOV         CX,word ptr 0x58[BP] 
06B8    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
06BB    8C D2                     MOV         DX,SS 
06BD    9A 00 00 00 00            CALL        strcpy_ 
06C2    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
06C5    16                        PUSH        SS 
06C6    1F                        POP         DS 
06C7    EB 01                     JMP         L$36 
06C9                          L$35:
06C9    43                        INC         BX 
06CA                          L$36:
06CA    8A 07                     MOV         AL,byte ptr [BX] 
06CC    84 C0                     TEST        AL,AL 
06CE    74 09                     JE          L$37 
06D0    3C 5C                     CMP         AL,0x5c 
06D2    75 F5                     JNE         L$35 
06D4    C6 07 2F                  MOV         byte ptr [BX],0x2f 
06D7    EB F0                     JMP         L$35 
06D9                          L$37:
06D9    BB C9 00                  MOV         BX,offset L$551 
06DC    B9 00 00                  MOV         CX,Interface_DATA2 
06DF    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
06E2    8C D2                     MOV         DX,SS 
06E4    9A 00 00 00 00            CALL        strstr_ 
06E9    85 D2                     TEST        DX,DX 
06EB    75 04                     JNE         L$38 
06ED    85 C0                     TEST        AX,AX 
06EF    74 10                     JE          L$40 
06F1                          L$38:
06F1    89 C3                     MOV         BX,AX 
06F3    43                        INC         BX 
06F4    43                        INC         BX 
06F5    89 D1                     MOV         CX,DX 
06F7    9A 00 00 00 00            CALL        strcpy_ 
06FC    EB DB                     JMP         L$37 
06FE                          L$39:
06FE    E9 54 01                  JMP         L$58 
0701                          L$40:
0701    BB CD 00                  MOV         BX,offset L$552 
0704    B9 00 00                  MOV         CX,Interface_DATA2 
0707    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
070A    8C D2                     MOV         DX,SS 
070C    9A 00 00 00 00            CALL        strstr_ 
0711    89 46 5A                  MOV         word ptr 0x5a[BP],AX 
0714    89 D7                     MOV         DI,DX 
0716    BB D2 00                  MOV         BX,offset L$553 
0719    B9 00 00                  MOV         CX,Interface_DATA2 
071C    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
071F    8C D2                     MOV         DX,SS 
0721    9A 00 00 00 00            CALL        strstr_ 
0726    89 C6                     MOV         SI,AX 
0728    89 46 5C                  MOV         word ptr 0x5c[BP],AX 
072B    85 D2                     TEST        DX,DX 
072D    75 04                     JNE         L$41 
072F    85 C0                     TEST        AX,AX 
0731    74 06                     JE          L$42 
0733                          L$41:
0733    83 C6 03                  ADD         SI,0x0003 
0736    89 76 5C                  MOV         word ptr 0x5c[BP],SI 
0739                          L$42:
0739    85 FF                     TEST        DI,DI 
073B    75 06                     JNE         L$43 
073D    83 7E 5A 00               CMP         word ptr 0x5a[BP],0x0000 
0741    74 24                     JE          L$45 
0743                          L$43:
0743    8B 46 5A                  MOV         AX,word ptr 0x5a[BP] 
0746    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0749    76 1C                     JBE         L$45 
074B    89 7E 6C                  MOV         word ptr 0x6c[BP],DI 
074E    89 C6                     MOV         SI,AX 
0750    4E                        DEC         SI 
0751    8E 5E 6C                  MOV         DS,word ptr 0x6c[BP] 
0754                          L$44:
0754    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0758    76 0F                     JBE         L$46 
075A    80 3C 2F                  CMP         byte ptr [SI],0x2f 
075D    74 0A                     JE          L$46 
075F    3B 76 5C                  CMP         SI,word ptr 0x5c[BP] 
0762    76 05                     JBE         L$46 
0764    4E                        DEC         SI 
0765    EB ED                     JMP         L$44 
0767                          L$45:
0767    EB 6A                     JMP         L$50 
0769                          L$46:
0769    8E 5E 6C                  MOV         DS,word ptr 0x6c[BP] 
076C    80 3C 2F                  CMP         byte ptr [SI],0x2f 
076F    75 06                     JNE         L$47 
0771    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0775    77 33                     JA          L$49 
0777                          L$47:
0777    85 FF                     TEST        DI,DI 
0779    75 06                     JNE         L$48 
077B    83 7E 5A 00               CMP         word ptr 0x5a[BP],0x0000 
077F    74 52                     JE          L$50 
0781                          L$48:
0781    8B 5E 5A                  MOV         BX,word ptr 0x5a[BP] 
0784    83 C3 03                  ADD         BX,0x0003 
0787    89 F9                     MOV         CX,DI 
0789    8B 46 5A                  MOV         AX,word ptr 0x5a[BP] 
078C    89 FA                     MOV         DX,DI 
078E    9A 00 00 00 00            CALL        strcpy_ 
0793    BB DB 00                  MOV         BX,offset L$555 
0796    B9 00 00                  MOV         CX,Interface_DATA2 
0799    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
079C    8C D2                     MOV         DX,SS 
079E    9A 00 00 00 00            CALL        strstr_ 
07A3    89 46 5A                  MOV         word ptr 0x5a[BP],AX 
07A6    89 D7                     MOV         DI,DX 
07A8    EB CD                     JMP         L$47 
07AA                          L$49:
07AA    8B 5E 5A                  MOV         BX,word ptr 0x5a[BP] 
07AD    83 C3 03                  ADD         BX,0x0003 
07B0    89 F9                     MOV         CX,DI 
07B2    89 F0                     MOV         AX,SI 
07B4    8C DA                     MOV         DX,DS 
07B6    9A 00 00 00 00            CALL        strcpy_ 
07BB    BB D6 00                  MOV         BX,offset L$554 
07BE    B9 00 00                  MOV         CX,Interface_DATA2 
07C1    89 F0                     MOV         AX,SI 
07C3    8B 56 6C                  MOV         DX,word ptr 0x6c[BP] 
07C6    9A 00 00 00 00            CALL        strstr_ 
07CB    89 46 5A                  MOV         word ptr 0x5a[BP],AX 
07CE    89 D7                     MOV         DI,DX 
07D0    E9 66 FF                  JMP         L$42 
07D3                          L$50:
07D3    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
07D6    8C 56 5E                  MOV         word ptr 0x5e[BP],SS 
07D9    16                        PUSH        SS 
07DA    07                        POP         ES 
07DB    EB 01                     JMP         L$52 
07DD                          L$51:
07DD    43                        INC         BX 
07DE                          L$52:
07DE    8E 5E 5E                  MOV         DS,word ptr 0x5e[BP] 
07E1    80 3F 00                  CMP         byte ptr [BX],0x00 
07E4    74 4B                     JE          L$56 
07E6    89 D9                     MOV         CX,BX 
07E8    8C D8                     MOV         AX,DS 
07EA    8C 5E 72                  MOV         word ptr 0x72[BP],DS 
07ED    8D 7E 30                  LEA         DI,0x30[BP] 
07F0    16                        PUSH        SS 
07F1    1F                        POP         DS 
07F2    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
07F5    A5                        MOVSW       
07F6    A5                        MOVSW       
07F7    A4                        MOVSB       
07F8    8E D8                     MOV         DS,AX 
07FA    80 3F 26                  CMP         byte ptr [BX],0x26 
07FD    75 DE                     JNE         L$51 
07FF    31 F6                     XOR         SI,SI 
0801    8E 5E 72                  MOV         DS,word ptr 0x72[BP] 
0804    EB 0F                     JMP         L$55 
0806                          L$53:
0806    30 E4                     XOR         AH,AH 
0808    89 C2                     MOV         DX,AX 
080A                          L$54:
080A    3A 52 30                  CMP         DL,byte ptr 0x30[BP+SI] 
080D    75 CE                     JNE         L$51 
080F    46                        INC         SI 
0810    83 FE 04                  CMP         SI,0x0004 
0813    7D 1F                     JGE         L$57 
0815                          L$55:
0815    89 CF                     MOV         DI,CX 
0817    01 F7                     ADD         DI,SI 
0819    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
081C    84 C0                     TEST        AL,AL 
081E    74 BD                     JE          L$51 
0820    3C 41                     CMP         AL,0x41 
0822    72 E2                     JB          L$53 
0824    3C 5A                     CMP         AL,0x5a 
0826    77 DE                     JA          L$53 
0828    30 E4                     XOR         AH,AH 
082A    89 C2                     MOV         DX,AX 
082C    83 C2 20                  ADD         DX,0x0020 
082F    EB D9                     JMP         L$54 
0831                          L$56:
0831    E9 B0 06                  JMP         L$153 
0834                          L$57:
0834    8D 77 05                  LEA         SI,0x5[BX] 
0837    89 F0                     MOV         AX,SI 
0839    8B 56 5E                  MOV         DX,word ptr 0x5e[BP] 
083C    9A 00 00 00 00            CALL        strlen_ 
0841    40                        INC         AX 
0842    50                        PUSH        AX 
0843    8D 47 01                  LEA         AX,0x1[BX] 
0846    89 F3                     MOV         BX,SI 
0848    8B 4E 5E                  MOV         CX,word ptr 0x5e[BP] 
084B    89 CA                     MOV         DX,CX 
084D    9A 00 00 00 00            CALL        memmove_ 
0852    E9 7E FF                  JMP         L$50 
0855                          L$58:
0855    BB E0 00                  MOV         BX,offset L$556 
0858    B9 00 00                  MOV         CX,Interface_DATA2 
085B    89 F0                     MOV         AX,SI 
085D    8B 56 58                  MOV         DX,word ptr 0x58[BP] 
0860    9A 00 00 00 00            CALL        strstr_ 
0865    3B 56 58                  CMP         DX,word ptr 0x58[BP] 
0868    75 5F                     JNE         L$63 
086A    39 F0                     CMP         AX,SI 
086C    75 5B                     JNE         L$63 
086E    BB E3 00                  MOV         BX,offset L$557 
0871    B9 00 00                  MOV         CX,Interface_DATA2 
0874    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0877    8C D2                     MOV         DX,SS 
0879    9A 00 00 00 00            CALL        strcpy_ 
087E    89 F3                     MOV         BX,SI 
0880    8B 4E 58                  MOV         CX,word ptr 0x58[BP] 
0883    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
0886    8C D2                     MOV         DX,SS 
0888    9A 00 00 00 00            CALL        strcpy_ 
088D    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0890    16                        PUSH        SS 
0891    1F                        POP         DS 
0892    EB 01                     JMP         L$60 
0894                          L$59:
0894    43                        INC         BX 
0895                          L$60:
0895    8A 07                     MOV         AL,byte ptr [BX] 
0897    84 C0                     TEST        AL,AL 
0899    74 09                     JE          L$61 
089B    3C 5C                     CMP         AL,0x5c 
089D    75 F5                     JNE         L$59 
089F    C6 07 2F                  MOV         byte ptr [BX],0x2f 
08A2    EB F0                     JMP         L$59 
08A4                          L$61:
08A4    BB C9 00                  MOV         BX,offset L$551 
08A7    B9 00 00                  MOV         CX,Interface_DATA2 
08AA    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
08AD    8C D2                     MOV         DX,SS 
08AF    9A 00 00 00 00            CALL        strstr_ 
08B4    85 D2                     TEST        DX,DX 
08B6    75 04                     JNE         L$62 
08B8    85 C0                     TEST        AX,AX 
08BA    74 10                     JE          L$64 
08BC                          L$62:
08BC    89 C3                     MOV         BX,AX 
08BE    43                        INC         BX 
08BF    43                        INC         BX 
08C0    89 D1                     MOV         CX,DX 
08C2    9A 00 00 00 00            CALL        strcpy_ 
08C7    EB DB                     JMP         L$61 
08C9                          L$63:
08C9    E9 54 01                  JMP         L$82 
08CC                          L$64:
08CC    BB CD 00                  MOV         BX,offset L$552 
08CF    B9 00 00                  MOV         CX,Interface_DATA2 
08D2    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
08D5    8C D2                     MOV         DX,SS 
08D7    9A 00 00 00 00            CALL        strstr_ 
08DC    89 46 54                  MOV         word ptr 0x54[BP],AX 
08DF    89 D7                     MOV         DI,DX 
08E1    BB D2 00                  MOV         BX,offset L$553 
08E4    B9 00 00                  MOV         CX,Interface_DATA2 
08E7    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
08EA    8C D2                     MOV         DX,SS 
08EC    9A 00 00 00 00            CALL        strstr_ 
08F1    89 C3                     MOV         BX,AX 
08F3    89 46 4C                  MOV         word ptr 0x4c[BP],AX 
08F6    85 D2                     TEST        DX,DX 
08F8    75 04                     JNE         L$65 
08FA    85 C0                     TEST        AX,AX 
08FC    74 06                     JE          L$66 
08FE                          L$65:
08FE    83 C3 03                  ADD         BX,0x0003 
0901    89 5E 4C                  MOV         word ptr 0x4c[BP],BX 
0904                          L$66:
0904    85 FF                     TEST        DI,DI 
0906    75 06                     JNE         L$67 
0908    83 7E 54 00               CMP         word ptr 0x54[BP],0x0000 
090C    74 24                     JE          L$69 
090E                          L$67:
090E    8B 46 54                  MOV         AX,word ptr 0x54[BP] 
0911    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0914    76 1C                     JBE         L$69 
0916    89 7E 6E                  MOV         word ptr 0x6e[BP],DI 
0919    89 C6                     MOV         SI,AX 
091B    4E                        DEC         SI 
091C    8E 5E 6E                  MOV         DS,word ptr 0x6e[BP] 
091F                          L$68:
091F    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0923    76 0F                     JBE         L$70 
0925    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0928    74 0A                     JE          L$70 
092A    3B 76 4C                  CMP         SI,word ptr 0x4c[BP] 
092D    76 05                     JBE         L$70 
092F    4E                        DEC         SI 
0930    EB ED                     JMP         L$68 
0932                          L$69:
0932    EB 6A                     JMP         L$74 
0934                          L$70:
0934    8E 5E 6E                  MOV         DS,word ptr 0x6e[BP] 
0937    80 3C 2F                  CMP         byte ptr [SI],0x2f 
093A    75 06                     JNE         L$71 
093C    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0940    77 33                     JA          L$73 
0942                          L$71:
0942    85 FF                     TEST        DI,DI 
0944    75 06                     JNE         L$72 
0946    83 7E 54 00               CMP         word ptr 0x54[BP],0x0000 
094A    74 52                     JE          L$74 
094C                          L$72:
094C    8B 5E 54                  MOV         BX,word ptr 0x54[BP] 
094F    83 C3 03                  ADD         BX,0x0003 
0952    89 F9                     MOV         CX,DI 
0954    8B 46 54                  MOV         AX,word ptr 0x54[BP] 
0957    89 FA                     MOV         DX,DI 
0959    9A 00 00 00 00            CALL        strcpy_ 
095E    BB DB 00                  MOV         BX,offset L$555 
0961    B9 00 00                  MOV         CX,Interface_DATA2 
0964    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0967    8C D2                     MOV         DX,SS 
0969    9A 00 00 00 00            CALL        strstr_ 
096E    89 46 54                  MOV         word ptr 0x54[BP],AX 
0971    89 D7                     MOV         DI,DX 
0973    EB CD                     JMP         L$71 
0975                          L$73:
0975    8B 5E 54                  MOV         BX,word ptr 0x54[BP] 
0978    83 C3 03                  ADD         BX,0x0003 
097B    89 F9                     MOV         CX,DI 
097D    89 F0                     MOV         AX,SI 
097F    8C DA                     MOV         DX,DS 
0981    9A 00 00 00 00            CALL        strcpy_ 
0986    BB D6 00                  MOV         BX,offset L$554 
0989    B9 00 00                  MOV         CX,Interface_DATA2 
098C    89 F0                     MOV         AX,SI 
098E    8B 56 6E                  MOV         DX,word ptr 0x6e[BP] 
0991    9A 00 00 00 00            CALL        strstr_ 
0996    89 46 54                  MOV         word ptr 0x54[BP],AX 
0999    89 D7                     MOV         DI,DX 
099B    E9 66 FF                  JMP         L$66 
099E                          L$74:
099E    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
09A1    8C 56 3C                  MOV         word ptr 0x3c[BP],SS 
09A4    16                        PUSH        SS 
09A5    07                        POP         ES 
09A6    EB 01                     JMP         L$76 
09A8                          L$75:
09A8    43                        INC         BX 
09A9                          L$76:
09A9    8E 5E 3C                  MOV         DS,word ptr 0x3c[BP] 
09AC    80 3F 00                  CMP         byte ptr [BX],0x00 
09AF    74 4B                     JE          L$80 
09B1    89 D9                     MOV         CX,BX 
09B3    8C D8                     MOV         AX,DS 
09B5    8C 5E 70                  MOV         word ptr 0x70[BP],DS 
09B8    8D 7E 24                  LEA         DI,0x24[BP] 
09BB    16                        PUSH        SS 
09BC    1F                        POP         DS 
09BD    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
09C0    A5                        MOVSW       
09C1    A5                        MOVSW       
09C2    A4                        MOVSB       
09C3    8E D8                     MOV         DS,AX 
09C5    80 3F 26                  CMP         byte ptr [BX],0x26 
09C8    75 DE                     JNE         L$75 
09CA    31 F6                     XOR         SI,SI 
09CC    8E 5E 70                  MOV         DS,word ptr 0x70[BP] 
09CF    EB 0F                     JMP         L$79 
09D1                          L$77:
09D1    30 E4                     XOR         AH,AH 
09D3    89 C2                     MOV         DX,AX 
09D5                          L$78:
09D5    3A 52 24                  CMP         DL,byte ptr 0x24[BP+SI] 
09D8    75 CE                     JNE         L$75 
09DA    46                        INC         SI 
09DB    83 FE 04                  CMP         SI,0x0004 
09DE    7D 1F                     JGE         L$81 
09E0                          L$79:
09E0    89 CF                     MOV         DI,CX 
09E2    01 F7                     ADD         DI,SI 
09E4    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
09E7    84 C0                     TEST        AL,AL 
09E9    74 BD                     JE          L$75 
09EB    3C 41                     CMP         AL,0x41 
09ED    72 E2                     JB          L$77 
09EF    3C 5A                     CMP         AL,0x5a 
09F1    77 DE                     JA          L$77 
09F3    30 E4                     XOR         AH,AH 
09F5    89 C2                     MOV         DX,AX 
09F7    83 C2 20                  ADD         DX,0x0020 
09FA    EB D9                     JMP         L$78 
09FC                          L$80:
09FC    E9 E5 04                  JMP         L$153 
09FF                          L$81:
09FF    8D 77 05                  LEA         SI,0x5[BX] 
0A02    89 F0                     MOV         AX,SI 
0A04    8B 56 3C                  MOV         DX,word ptr 0x3c[BP] 
0A07    9A 00 00 00 00            CALL        strlen_ 
0A0C    40                        INC         AX 
0A0D    50                        PUSH        AX 
0A0E    8D 47 01                  LEA         AX,0x1[BX] 
0A11    89 F3                     MOV         BX,SI 
0A13    8B 4E 3C                  MOV         CX,word ptr 0x3c[BP] 
0A16    89 CA                     MOV         DX,CX 
0A18    9A 00 00 00 00            CALL        memmove_ 
0A1D    E9 7E FF                  JMP         L$74 
0A20                          L$82:
0A20    8E 5E 58                  MOV         DS,word ptr 0x58[BP] 
0A23    80 3C 23                  CMP         byte ptr [SI],0x23 
0A26    75 5B                     JNE         L$87 
0A28    8B 5E 68                  MOV         BX,word ptr 0x68[BP] 
0A2B    89 F9                     MOV         CX,DI 
0A2D    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A30    8C D2                     MOV         DX,SS 
0A32    9A 00 00 00 00            CALL        strcpy_ 
0A37    BB 23 00                  MOV         BX,0x0023 
0A3A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A3D    8C D2                     MOV         DX,SS 
0A3F    9A 00 00 00 00            CALL        strchr_ 
0A44    89 C3                     MOV         BX,AX 
0A46    85 D2                     TEST        DX,DX 
0A48    75 04                     JNE         L$83 
0A4A    85 C0                     TEST        AX,AX 
0A4C    74 05                     JE          L$84 
0A4E                          L$83:
0A4E    8E DA                     MOV         DS,DX 
0A50    C6 07 00                  MOV         byte ptr [BX],0x00 
0A53                          L$84:
0A53    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A56    8C D2                     MOV         DX,SS 
0A58    9A 00 00 00 00            CALL        strlen_ 
0A5D    8C D2                     MOV         DX,SS 
0A5F    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A62    89 F3                     MOV         BX,SI 
0A64    8B 4E 58                  MOV         CX,word ptr 0x58[BP] 
0A67    9A 00 00 00 00            CALL        strcpy_ 
0A6C    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A6F    16                        PUSH        SS 
0A70    1F                        POP         DS 
0A71    EB 01                     JMP         L$86 
0A73                          L$85:
0A73    43                        INC         BX 
0A74                          L$86:
0A74    8A 07                     MOV         AL,byte ptr [BX] 
0A76    84 C0                     TEST        AL,AL 
0A78    74 0C                     JE          L$88 
0A7A    3C 5C                     CMP         AL,0x5c 
0A7C    75 F5                     JNE         L$85 
0A7E    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0A81    EB F0                     JMP         L$85 
0A83                          L$87:
0A83    E9 76 01                  JMP         L$108 
0A86                          L$88:
0A86    BB C9 00                  MOV         BX,offset L$551 
0A89    B9 00 00                  MOV         CX,Interface_DATA2 
0A8C    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A8F    8C D2                     MOV         DX,SS 
0A91    9A 00 00 00 00            CALL        strstr_ 
0A96    85 D2                     TEST        DX,DX 
0A98    75 04                     JNE         L$89 
0A9A    85 C0                     TEST        AX,AX 
0A9C    74 0D                     JE          L$90 
0A9E                          L$89:
0A9E    89 C3                     MOV         BX,AX 
0AA0    43                        INC         BX 
0AA1    43                        INC         BX 
0AA2    89 D1                     MOV         CX,DX 
0AA4    9A 00 00 00 00            CALL        strcpy_ 
0AA9    EB DB                     JMP         L$88 
0AAB                          L$90:
0AAB    BB CD 00                  MOV         BX,offset L$552 
0AAE    B9 00 00                  MOV         CX,Interface_DATA2 
0AB1    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0AB4    8C D2                     MOV         DX,SS 
0AB6    9A 00 00 00 00            CALL        strstr_ 
0ABB    89 46 38                  MOV         word ptr 0x38[BP],AX 
0ABE    89 D7                     MOV         DI,DX 
0AC0    BB D2 00                  MOV         BX,offset L$553 
0AC3    B9 00 00                  MOV         CX,Interface_DATA2 
0AC6    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0AC9    8C D2                     MOV         DX,SS 
0ACB    9A 00 00 00 00            CALL        strstr_ 
0AD0    89 C3                     MOV         BX,AX 
0AD2    89 46 52                  MOV         word ptr 0x52[BP],AX 
0AD5    85 D2                     TEST        DX,DX 
0AD7    75 04                     JNE         L$91 
0AD9    85 C0                     TEST        AX,AX 
0ADB    74 06                     JE          L$92 
0ADD                          L$91:
0ADD    83 C3 03                  ADD         BX,0x0003 
0AE0    89 5E 52                  MOV         word ptr 0x52[BP],BX 
0AE3                          L$92:
0AE3    85 FF                     TEST        DI,DI 
0AE5    75 06                     JNE         L$93 
0AE7    83 7E 38 00               CMP         word ptr 0x38[BP],0x0000 
0AEB    74 24                     JE          L$95 
0AED                          L$93:
0AED    8B 46 38                  MOV         AX,word ptr 0x38[BP] 
0AF0    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0AF3    76 1C                     JBE         L$95 
0AF5    89 7E 44                  MOV         word ptr 0x44[BP],DI 
0AF8    89 C6                     MOV         SI,AX 
0AFA    4E                        DEC         SI 
0AFB    8E 5E 44                  MOV         DS,word ptr 0x44[BP] 
0AFE                          L$94:
0AFE    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B02    76 0F                     JBE         L$96 
0B04    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0B07    74 0A                     JE          L$96 
0B09    3B 76 52                  CMP         SI,word ptr 0x52[BP] 
0B0C    76 05                     JBE         L$96 
0B0E    4E                        DEC         SI 
0B0F    EB ED                     JMP         L$94 
0B11                          L$95:
0B11    EB 6A                     JMP         L$100 
0B13                          L$96:
0B13    8E 5E 44                  MOV         DS,word ptr 0x44[BP] 
0B16    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0B19    75 06                     JNE         L$97 
0B1B    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B1F    77 33                     JA          L$99 
0B21                          L$97:
0B21    85 FF                     TEST        DI,DI 
0B23    75 06                     JNE         L$98 
0B25    83 7E 38 00               CMP         word ptr 0x38[BP],0x0000 
0B29    74 52                     JE          L$100 
0B2B                          L$98:
0B2B    8B 5E 38                  MOV         BX,word ptr 0x38[BP] 
0B2E    83 C3 03                  ADD         BX,0x0003 
0B31    89 F9                     MOV         CX,DI 
0B33    8B 46 38                  MOV         AX,word ptr 0x38[BP] 
0B36    89 FA                     MOV         DX,DI 
0B38    9A 00 00 00 00            CALL        strcpy_ 
0B3D    BB DB 00                  MOV         BX,offset L$555 
0B40    B9 00 00                  MOV         CX,Interface_DATA2 
0B43    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B46    8C D2                     MOV         DX,SS 
0B48    9A 00 00 00 00            CALL        strstr_ 
0B4D    89 46 38                  MOV         word ptr 0x38[BP],AX 
0B50    89 D7                     MOV         DI,DX 
0B52    EB CD                     JMP         L$97 
0B54                          L$99:
0B54    8B 5E 38                  MOV         BX,word ptr 0x38[BP] 
0B57    83 C3 03                  ADD         BX,0x0003 
0B5A    89 F9                     MOV         CX,DI 
0B5C    89 F0                     MOV         AX,SI 
0B5E    8C DA                     MOV         DX,DS 
0B60    9A 00 00 00 00            CALL        strcpy_ 
0B65    BB D6 00                  MOV         BX,offset L$554 
0B68    B9 00 00                  MOV         CX,Interface_DATA2 
0B6B    89 F0                     MOV         AX,SI 
0B6D    8B 56 44                  MOV         DX,word ptr 0x44[BP] 
0B70    9A 00 00 00 00            CALL        strstr_ 
0B75    89 46 38                  MOV         word ptr 0x38[BP],AX 
0B78    89 D7                     MOV         DI,DX 
0B7A    E9 66 FF                  JMP         L$92 
0B7D                          L$100:
0B7D    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B80    8C 56 56                  MOV         word ptr 0x56[BP],SS 
0B83    16                        PUSH        SS 
0B84    07                        POP         ES 
0B85    EB 01                     JMP         L$102 
0B87                          L$101:
0B87    43                        INC         BX 
0B88                          L$102:
0B88    8E 5E 56                  MOV         DS,word ptr 0x56[BP] 
0B8B    80 3F 00                  CMP         byte ptr [BX],0x00 
0B8E    74 49                     JE          L$106 
0B90    89 5E 78                  MOV         word ptr 0x78[BP],BX 
0B93    8C D9                     MOV         CX,DS 
0B95    8D 7E 2A                  LEA         DI,0x2a[BP] 
0B98    16                        PUSH        SS 
0B99    1F                        POP         DS 
0B9A    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
0B9D    A5                        MOVSW       
0B9E    A5                        MOVSW       
0B9F    A4                        MOVSB       
0BA0    8E D9                     MOV         DS,CX 
0BA2    80 3F 26                  CMP         byte ptr [BX],0x26 
0BA5    75 E0                     JNE         L$101 
0BA7    31 F6                     XOR         SI,SI 
0BA9    8E D9                     MOV         DS,CX 
0BAB    EB 0F                     JMP         L$105 
0BAD                          L$103:
0BAD    30 E4                     XOR         AH,AH 
0BAF    89 C2                     MOV         DX,AX 
0BB1                          L$104:
0BB1    3A 52 2A                  CMP         DL,byte ptr 0x2a[BP+SI] 
0BB4    75 D1                     JNE         L$101 
0BB6    46                        INC         SI 
0BB7    83 FE 04                  CMP         SI,0x0004 
0BBA    7D 20                     JGE         L$107 
0BBC                          L$105:
0BBC    8B 7E 78                  MOV         DI,word ptr 0x78[BP] 
0BBF    01 F7                     ADD         DI,SI 
0BC1    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
0BC4    84 C0                     TEST        AL,AL 
0BC6    74 BF                     JE          L$101 
0BC8    3C 41                     CMP         AL,0x41 
0BCA    72 E1                     JB          L$103 
0BCC    3C 5A                     CMP         AL,0x5a 
0BCE    77 DD                     JA          L$103 
0BD0    30 E4                     XOR         AH,AH 
0BD2    89 C2                     MOV         DX,AX 
0BD4    83 C2 20                  ADD         DX,0x0020 
0BD7    EB D8                     JMP         L$104 
0BD9                          L$106:
0BD9    E9 08 03                  JMP         L$153 
0BDC                          L$107:
0BDC    8D 77 05                  LEA         SI,0x5[BX] 
0BDF    89 F0                     MOV         AX,SI 
0BE1    8B 56 56                  MOV         DX,word ptr 0x56[BP] 
0BE4    9A 00 00 00 00            CALL        strlen_ 
0BE9    40                        INC         AX 
0BEA    50                        PUSH        AX 
0BEB    8D 47 01                  LEA         AX,0x1[BX] 
0BEE    89 F3                     MOV         BX,SI 
0BF0    8B 4E 56                  MOV         CX,word ptr 0x56[BP] 
0BF3    89 CA                     MOV         DX,CX 
0BF5    9A 00 00 00 00            CALL        memmove_ 
0BFA    EB 81                     JMP         L$100 
0BFC                          L$108:
0BFC    BB 3F 00                  MOV         BX,0x003f 
0BFF    8B 46 68                  MOV         AX,word ptr 0x68[BP] 
0C02    89 FA                     MOV         DX,DI 
0C04    9A 00 00 00 00            CALL        strchr_ 
0C09    89 C1                     MOV         CX,AX 
0C0B    85 D2                     TEST        DX,DX 
0C0D    75 04                     JNE         L$109 
0C0F    85 C0                     TEST        AX,AX 
0C11    74 3C                     JE          L$113 
0C13                          L$109:
0C13    BB 2F 00                  MOV         BX,0x002f 
0C16    8B 46 68                  MOV         AX,word ptr 0x68[BP] 
0C19    89 FA                     MOV         DX,DI 
0C1B    9A 00 00 00 00            CALL        strchr_ 
0C20                          L$110:
0C20    89 46 3E                  MOV         word ptr 0x3e[BP],AX 
0C23    89 56 6A                  MOV         word ptr 0x6a[BP],DX 
0C26    83 7E 6A 00               CMP         word ptr 0x6a[BP],0x0000 
0C2A    75 06                     JNE         L$111 
0C2C    83 7E 3E 00               CMP         word ptr 0x3e[BP],0x0000 
0C30    74 3D                     JE          L$115 
0C32                          L$111:
0C32    8B 46 3E                  MOV         AX,word ptr 0x3e[BP] 
0C35    40                        INC         AX 
0C36    BB 2F 00                  MOV         BX,0x002f 
0C39    8B 56 6A                  MOV         DX,word ptr 0x6a[BP] 
0C3C    9A 00 00 00 00            CALL        strchr_ 
0C41    85 D2                     TEST        DX,DX 
0C43    75 04                     JNE         L$112 
0C45    85 C0                     TEST        AX,AX 
0C47    74 5C                     JE          L$118 
0C49                          L$112:
0C49    39 C8                     CMP         AX,CX 
0C4B    73 58                     JAE         L$118 
0C4D    EB D1                     JMP         L$110 
0C4F                          L$113:
0C4F    BB E9 00                  MOV         BX,offset L$558 
0C52    B9 00 00                  MOV         CX,Interface_DATA2 
0C55    8B 46 68                  MOV         AX,word ptr 0x68[BP] 
0C58    89 FA                     MOV         DX,DI 
0C5A    9A 00 00 00 00            CALL        strstr_ 
0C5F    85 D2                     TEST        DX,DX 
0C61    75 04                     JNE         L$114 
0C63    85 C0                     TEST        AX,AX 
0C65    74 0A                     JE          L$116 
0C67                          L$114:
0C67    05 03 00                  ADD         AX,0x0003 
0C6A    BB 2F 00                  MOV         BX,0x002f 
0C6D    EB 0A                     JMP         L$117 
0C6F                          L$115:
0C6F    EB 34                     JMP         L$118 
0C71                          L$116:
0C71    BB 2F 00                  MOV         BX,0x002f 
0C74    8B 46 68                  MOV         AX,word ptr 0x68[BP] 
0C77    89 FA                     MOV         DX,DI 
0C79                          L$117:
0C79    9A 00 00 00 00            CALL        strrchr_ 
0C7E    89 46 3E                  MOV         word ptr 0x3e[BP],AX 
0C81    89 56 6A                  MOV         word ptr 0x6a[BP],DX 
0C84    83 7E 6A 00               CMP         word ptr 0x6a[BP],0x0000 
0C88    75 1B                     JNE         L$118 
0C8A    83 7E 3E 00               CMP         word ptr 0x3e[BP],0x0000 
0C8E    75 15                     JNE         L$118 
0C90    8B 46 68                  MOV         AX,word ptr 0x68[BP] 
0C93    89 FA                     MOV         DX,DI 
0C95    9A 00 00 00 00            CALL        strlen_ 
0C9A    89 7E 6A                  MOV         word ptr 0x6a[BP],DI 
0C9D    8B 56 68                  MOV         DX,word ptr 0x68[BP] 
0CA0    01 C2                     ADD         DX,AX 
0CA2    89 56 3E                  MOV         word ptr 0x3e[BP],DX 
0CA5                          L$118:
0CA5    8E 5E 58                  MOV         DS,word ptr 0x58[BP] 
0CA8    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0CAB    75 3C                     JNE         L$123 
0CAD    8E 5E 58                  MOV         DS,word ptr 0x58[BP] 
0CB0                          L$119:
0CB0    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0CB3    75 03                     JNE         L$120 
0CB5    46                        INC         SI 
0CB6    EB F8                     JMP         L$119 
0CB8                          L$120:
0CB8    BB ED 00                  MOV         BX,offset L$559 
0CBB    B9 00 00                  MOV         CX,Interface_DATA2 
0CBE    8B 46 68                  MOV         AX,word ptr 0x68[BP] 
0CC1    89 FA                     MOV         DX,DI 
0CC3    9A 00 00 00 00            CALL        strstr_ 
0CC8    85 D2                     TEST        DX,DX 
0CCA    75 04                     JNE         L$121 
0CCC    85 C0                     TEST        AX,AX 
0CCE    74 19                     JE          L$123 
0CD0                          L$121:
0CD0    05 03 00                  ADD         AX,0x0003 
0CD3    BB 2F 00                  MOV         BX,0x002f 
0CD6    9A 00 00 00 00            CALL        strchr_ 
0CDB    85 D2                     TEST        DX,DX 
0CDD    75 04                     JNE         L$122 
0CDF    85 C0                     TEST        AX,AX 
0CE1    74 06                     JE          L$123 
0CE3                          L$122:
0CE3    89 46 3E                  MOV         word ptr 0x3e[BP],AX 
0CE6    89 56 6A                  MOV         word ptr 0x6a[BP],DX 
0CE9                          L$123:
0CE9    83 7E 6A 00               CMP         word ptr 0x6a[BP],0x0000 
0CED    75 06                     JNE         L$124 
0CEF    83 7E 3E 00               CMP         word ptr 0x3e[BP],0x0000 
0CF3    74 44                     JE          L$129 
0CF5                          L$124:
0CF5    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0CF8    16                        PUSH        SS 
0CF9    1F                        POP         DS 
0CFA    8B 4E 68                  MOV         CX,word ptr 0x68[BP] 
0CFD    89 7E 3A                  MOV         word ptr 0x3a[BP],DI 
0D00    EB 0C                     JMP         L$126 
0D02                          L$125:
0D02    8E C2                     MOV         ES,DX 
0D04    89 CF                     MOV         DI,CX 
0D06    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
0D09    88 17                     MOV         byte ptr [BX],DL 
0D0B    89 C3                     MOV         BX,AX 
0D0D    41                        INC         CX 
0D0E                          L$126:
0D0E    8D 47 01                  LEA         AX,0x1[BX] 
0D11    8B 56 3A                  MOV         DX,word ptr 0x3a[BP] 
0D14    3B 56 6A                  CMP         DX,word ptr 0x6a[BP] 
0D17    75 E9                     JNE         L$125 
0D19    3B 4E 3E                  CMP         CX,word ptr 0x3e[BP] 
0D1C    75 E4                     JNE         L$125 
0D1E    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0D21    8B 56 58                  MOV         DX,word ptr 0x58[BP] 
0D24    89 C3                     MOV         BX,AX 
0D26    8E C2                     MOV         ES,DX 
0D28    EB 04                     JMP         L$128 
0D2A                          L$127:
0D2A    88 07                     MOV         byte ptr [BX],AL 
0D2C    43                        INC         BX 
0D2D    46                        INC         SI 
0D2E                          L$128:
0D2E    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
0D31    84 C0                     TEST        AL,AL 
0D33    75 F5                     JNE         L$127 
0D35    88 07                     MOV         byte ptr [BX],AL 
0D37    EB 1F                     JMP         L$130 
0D39                          L$129:
0D39    BB F1 00                  MOV         BX,offset L$560 
0D3C    B9 00 00                  MOV         CX,Interface_DATA2 
0D3F    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D42    8C D2                     MOV         DX,SS 
0D44    9A 00 00 00 00            CALL        strcpy_ 
0D49    89 F3                     MOV         BX,SI 
0D4B    8B 4E 58                  MOV         CX,word ptr 0x58[BP] 
0D4E    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
0D51    8C D2                     MOV         DX,SS 
0D53    9A 00 00 00 00            CALL        strcpy_ 
0D58                          L$130:
0D58    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D5B    16                        PUSH        SS 
0D5C    1F                        POP         DS 
0D5D    EB 01                     JMP         L$132 
0D5F                          L$131:
0D5F    43                        INC         BX 
0D60                          L$132:
0D60    8A 07                     MOV         AL,byte ptr [BX] 
0D62    84 C0                     TEST        AL,AL 
0D64    74 09                     JE          L$133 
0D66    3C 5C                     CMP         AL,0x5c 
0D68    75 F5                     JNE         L$131 
0D6A    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0D6D    EB F0                     JMP         L$131 
0D6F                          L$133:
0D6F    BB C9 00                  MOV         BX,offset L$551 
0D72    B9 00 00                  MOV         CX,Interface_DATA2 
0D75    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D78    8C D2                     MOV         DX,SS 
0D7A    9A 00 00 00 00            CALL        strstr_ 
0D7F    85 D2                     TEST        DX,DX 
0D81    75 04                     JNE         L$134 
0D83    85 C0                     TEST        AX,AX 
0D85    74 0D                     JE          L$135 
0D87                          L$134:
0D87    89 C3                     MOV         BX,AX 
0D89    43                        INC         BX 
0D8A    43                        INC         BX 
0D8B    89 D1                     MOV         CX,DX 
0D8D    9A 00 00 00 00            CALL        strcpy_ 
0D92    EB DB                     JMP         L$133 
0D94                          L$135:
0D94    BB CD 00                  MOV         BX,offset L$552 
0D97    B9 00 00                  MOV         CX,Interface_DATA2 
0D9A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D9D    8C D2                     MOV         DX,SS 
0D9F    9A 00 00 00 00            CALL        strstr_ 
0DA4    89 46 46                  MOV         word ptr 0x46[BP],AX 
0DA7    89 D7                     MOV         DI,DX 
0DA9    BB D2 00                  MOV         BX,offset L$553 
0DAC    B9 00 00                  MOV         CX,Interface_DATA2 
0DAF    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0DB2    8C D2                     MOV         DX,SS 
0DB4    9A 00 00 00 00            CALL        strstr_ 
0DB9    89 C3                     MOV         BX,AX 
0DBB    89 46 4E                  MOV         word ptr 0x4e[BP],AX 
0DBE    85 D2                     TEST        DX,DX 
0DC0    75 04                     JNE         L$136 
0DC2    85 C0                     TEST        AX,AX 
0DC4    74 06                     JE          L$137 
0DC6                          L$136:
0DC6    83 C3 03                  ADD         BX,0x0003 
0DC9    89 5E 4E                  MOV         word ptr 0x4e[BP],BX 
0DCC                          L$137:
0DCC    85 FF                     TEST        DI,DI 
0DCE    75 06                     JNE         L$138 
0DD0    83 7E 46 00               CMP         word ptr 0x46[BP],0x0000 
0DD4    74 24                     JE          L$140 
0DD6                          L$138:
0DD6    8B 46 46                  MOV         AX,word ptr 0x46[BP] 
0DD9    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0DDC    76 1C                     JBE         L$140 
0DDE    89 7E 42                  MOV         word ptr 0x42[BP],DI 
0DE1    89 C6                     MOV         SI,AX 
0DE3    4E                        DEC         SI 
0DE4    8E 5E 42                  MOV         DS,word ptr 0x42[BP] 
0DE7                          L$139:
0DE7    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0DEB    76 0F                     JBE         L$141 
0DED    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0DF0    74 0A                     JE          L$141 
0DF2    3B 76 4E                  CMP         SI,word ptr 0x4e[BP] 
0DF5    76 05                     JBE         L$141 
0DF7    4E                        DEC         SI 
0DF8    EB ED                     JMP         L$139 
0DFA                          L$140:
0DFA    EB 6A                     JMP         L$145 
0DFC                          L$141:
0DFC    8E 5E 42                  MOV         DS,word ptr 0x42[BP] 
0DFF    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0E02    75 06                     JNE         L$142 
0E04    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0E08    77 33                     JA          L$144 
0E0A                          L$142:
0E0A    85 FF                     TEST        DI,DI 
0E0C    75 06                     JNE         L$143 
0E0E    83 7E 46 00               CMP         word ptr 0x46[BP],0x0000 
0E12    74 52                     JE          L$145 
0E14                          L$143:
0E14    8B 5E 46                  MOV         BX,word ptr 0x46[BP] 
0E17    83 C3 03                  ADD         BX,0x0003 
0E1A    89 F9                     MOV         CX,DI 
0E1C    8B 46 46                  MOV         AX,word ptr 0x46[BP] 
0E1F    89 FA                     MOV         DX,DI 
0E21    9A 00 00 00 00            CALL        strcpy_ 
0E26    BB DB 00                  MOV         BX,offset L$555 
0E29    B9 00 00                  MOV         CX,Interface_DATA2 
0E2C    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0E2F    8C D2                     MOV         DX,SS 
0E31    9A 00 00 00 00            CALL        strstr_ 
0E36    89 46 46                  MOV         word ptr 0x46[BP],AX 
0E39    89 D7                     MOV         DI,DX 
0E3B    EB CD                     JMP         L$142 
0E3D                          L$144:
0E3D    8B 5E 46                  MOV         BX,word ptr 0x46[BP] 
0E40    83 C3 03                  ADD         BX,0x0003 
0E43    89 F9                     MOV         CX,DI 
0E45    89 F0                     MOV         AX,SI 
0E47    8C DA                     MOV         DX,DS 
0E49    9A 00 00 00 00            CALL        strcpy_ 
0E4E    BB D6 00                  MOV         BX,offset L$554 
0E51    B9 00 00                  MOV         CX,Interface_DATA2 
0E54    89 F0                     MOV         AX,SI 
0E56    8B 56 42                  MOV         DX,word ptr 0x42[BP] 
0E59    9A 00 00 00 00            CALL        strstr_ 
0E5E    89 46 46                  MOV         word ptr 0x46[BP],AX 
0E61    89 D7                     MOV         DI,DX 
0E63    E9 66 FF                  JMP         L$137 
0E66                          L$145:
0E66    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0E69    8C 56 4A                  MOV         word ptr 0x4a[BP],SS 
0E6C    16                        PUSH        SS 
0E6D    07                        POP         ES 
0E6E    EB 01                     JMP         L$147 
0E70                          L$146:
0E70    43                        INC         BX 
0E71                          L$147:
0E71    8E 5E 4A                  MOV         DS,word ptr 0x4a[BP] 
0E74    80 3F 00                  CMP         byte ptr [BX],0x00 
0E77    74 49                     JE          L$151 
0E79    89 5E 74                  MOV         word ptr 0x74[BP],BX 
0E7C    8C D9                     MOV         CX,DS 
0E7E    8D 7E 1E                  LEA         DI,0x1e[BP] 
0E81    16                        PUSH        SS 
0E82    1F                        POP         DS 
0E83    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
0E86    A5                        MOVSW       
0E87    A5                        MOVSW       
0E88    A4                        MOVSB       
0E89    8E D9                     MOV         DS,CX 
0E8B    80 3F 26                  CMP         byte ptr [BX],0x26 
0E8E    75 E0                     JNE         L$146 
0E90    31 F6                     XOR         SI,SI 
0E92    8E D9                     MOV         DS,CX 
0E94    EB 0F                     JMP         L$150 
0E96                          L$148:
0E96    30 E4                     XOR         AH,AH 
0E98    89 C2                     MOV         DX,AX 
0E9A                          L$149:
0E9A    3A 52 1E                  CMP         DL,byte ptr 0x1e[BP+SI] 
0E9D    75 D1                     JNE         L$146 
0E9F    46                        INC         SI 
0EA0    83 FE 04                  CMP         SI,0x0004 
0EA3    7D 1F                     JGE         L$152 
0EA5                          L$150:
0EA5    8B 7E 74                  MOV         DI,word ptr 0x74[BP] 
0EA8    01 F7                     ADD         DI,SI 
0EAA    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
0EAD    84 C0                     TEST        AL,AL 
0EAF    74 BF                     JE          L$146 
0EB1    3C 41                     CMP         AL,0x41 
0EB3    72 E1                     JB          L$148 
0EB5    3C 5A                     CMP         AL,0x5a 
0EB7    77 DD                     JA          L$148 
0EB9    30 E4                     XOR         AH,AH 
0EBB    89 C2                     MOV         DX,AX 
0EBD    83 C2 20                  ADD         DX,0x0020 
0EC0    EB D8                     JMP         L$149 
0EC2                          L$151:
0EC2    EB 20                     JMP         L$153 
0EC4                          L$152:
0EC4    8D 77 05                  LEA         SI,0x5[BX] 
0EC7    89 F0                     MOV         AX,SI 
0EC9    8B 56 4A                  MOV         DX,word ptr 0x4a[BP] 
0ECC    9A 00 00 00 00            CALL        strlen_ 
0ED1    40                        INC         AX 
0ED2    50                        PUSH        AX 
0ED3    8D 47 01                  LEA         AX,0x1[BX] 
0ED6    89 F3                     MOV         BX,SI 
0ED8    8B 4E 4A                  MOV         CX,word ptr 0x4a[BP] 
0EDB    89 CA                     MOV         DX,CX 
0EDD    9A 00 00 00 00            CALL        memmove_ 
0EE2    EB 82                     JMP         L$145 
0EE4                          L$153:
0EE4    BE 00 00                  MOV         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0EE7    8C D0                     MOV         AX,SS 
0EE9    89 F3                     MOV         BX,SI 
0EEB    89 C1                     MOV         CX,AX 
0EED    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
0EF0    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
0EF3    0E                        PUSH        CS 
0EF4    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
0EF7    EB 6A                     JMP         L$162 
0EF9                          L$154:
0EF9    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
0EFE    C4 3C                     LES         DI,dword ptr [SI] 
0F00    BB 02 00                  MOV         BX,0x0002 
0F03    EB 43                     JMP         L$160 
0F05                          L$155:
0F05    8B 47 2E                  MOV         AX,word ptr 0x2e[BX] 
0F08    8B 57 30                  MOV         DX,word ptr 0x30[BX] 
0F0B    85 D2                     TEST        DX,DX 
0F0D    75 04                     JNE         L$156 
0F0F    85 C0                     TEST        AX,AX 
0F11    74 16                     JE          L$157 
0F13                          L$156:
0F13    B8 01 00                  MOV         AX,0x0001 
0F16    50                        PUSH        AX 
0F17    8B 5F 2E                  MOV         BX,word ptr 0x2e[BX] 
0F1A    89 D1                     MOV         CX,DX 
0F1C    89 F0                     MOV         AX,SI 
0F1E    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
0F21    0E                        PUSH        CS 
0F22    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
0F25    C6 46 7A 01               MOV         byte ptr 0x7a[BP],0x01 
0F29                          L$157:
0F29    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
0F2E    C4 3C                     LES         DI,dword ptr [SI] 
0F30    31 DB                     XOR         BX,BX 
0F32    EB 14                     JMP         L$160 
0F34                          L$158:
0F34    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
0F39    C4 3C                     LES         DI,dword ptr [SI] 
0F3B    31 D3                     XOR         BX,DX 
0F3D    EB 09                     JMP         L$160 
0F3F                          L$159:
0F3F    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
0F44    C4 3C                     LES         DI,dword ptr [SI] 
0F46    31 DB                     XOR         BX,BX 
0F48                          L$160:
0F48    89 F0                     MOV         AX,SI 
0F4A    8C DA                     MOV         DX,DS 
0F4C    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
0F50                          L$161:
0F50    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
0F54    75 0D                     JNE         L$162 
0F56    BB 01 00                  MOV         BX,0x0001 
0F59    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
0F5C    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
0F5F    0E                        PUSH        CS 
0F60    E8 00 00                  CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
0F63                          L$162:
0F63    31 F6                     XOR         SI,SI 
0F65    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
0F68    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
0F6B    80 BF 29 02 00            CMP         byte ptr 0x229[BX],0x00 
0F70    74 10                     JE          L$165 
0F72    56                        PUSH        SI 
0F73    BB F9 00                  MOV         BX,offset L$561 
0F76                          L$163:
0F76    B9 00 00                  MOV         CX,Interface_DATA2 
0F79    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
0F7C    8C DA                     MOV         DX,DS 
0F7E                          L$164:
0F7E    0E                        PUSH        CS 
0F7F    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
0F82                          L$165:
0F82    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0F87    C4 3F                     LES         DI,dword ptr [BX] 
0F89    89 D8                     MOV         AX,BX 
0F8B    8C DA                     MOV         DX,DS 
0F8D    26 FF 5D 2C               CALL        dword ptr ES:0x2c[DI] 
0F91    89 C2                     MOV         DX,AX 
0F93    89 46 76                  MOV         word ptr 0x76[BP],AX 
0F96    85 C0                     TEST        AX,AX 
0F98    74 59                     JE          L$170 
0F9A    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
0F9D    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
0FA0    80 BF 29 02 00            CMP         byte ptr 0x229[BX],0x00 
0FA5    74 4F                     JE          L$171 
0FA7    3D 79 00                  CMP         AX,0x0079 
0FAA    74 05                     JE          L$166 
0FAC    3D 59 00                  CMP         AX,0x0059 
0FAF    75 18                     JNE         L$167 
0FB1                          L$166:
0FB1    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
0FB4    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
0FB7    8B 9F 14 02               MOV         BX,word ptr 0x214[BX] 
0FBB    8B 7E AC                  MOV         DI,word ptr -0x54[BP] 
0FBE    8E 9D 16 02               MOV         DS,word ptr 0x216[DI] 
0FC2    C6 87 18 24 00            MOV         byte ptr 0x2418[BX],0x00 
0FC7    EB B9                     JMP         L$165 
0FC9                          L$167:
0FC9    3D 6E 00                  CMP         AX,0x006e 
0FCC    74 05                     JE          L$168 
0FCE    3D 4E 00                  CMP         AX,0x004e 
0FD1    75 18                     JNE         L$169 
0FD3                          L$168:
0FD3    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
0FD6    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
0FD9    C6 87 29 02 00            MOV         byte ptr 0x229[BX],0x00 
0FDE    31 DB                     XOR         BX,BX 
0FE0    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
0FE3    8C DA                     MOV         DX,DS 
0FE5    0E                        PUSH        CS 
0FE6    E8 00 00                  CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
0FE9    EB 97                     JMP         L$165 
0FEB                          L$169:
0FEB    31 C0                     XOR         AX,AX 
0FED    50                        PUSH        AX 
0FEE    BB 0C 01                  MOV         BX,offset L$562 
0FF1    EB 83                     JMP         L$163 
0FF3                          L$170:
0FF3    E9 06 02                  JMP         L$200 
0FF6                          L$171:
0FF6    3D 00 39                  CMP         AX,0x3900 
0FF9    75 11                     JNE         L$172 
0FFB    80 7E 7C 00               CMP         byte ptr 0x7c[BP],0x00 
0FFF    74 81                     JE          L$165 
1001    89 D8                     MOV         AX,BX 
1003    8C DA                     MOV         DX,DS 
1005    0E                        PUSH        CS 
1006    E8 00 00                  CALL        void far AppInterface::OpenContextMenuForKeyboard() 
1009    E9 76 FF                  JMP         L$165 
100C                          L$172:
100C    8B 9F 18 02               MOV         BX,word ptr 0x218[BX] 
1010    8B 7E AC                  MOV         DI,word ptr -0x54[BP] 
1013    8B 85 1A 02               MOV         AX,word ptr 0x21a[DI] 
1017    85 C0                     TEST        AX,AX 
1019    75 04                     JNE         L$173 
101B    85 DB                     TEST        BX,BX 
101D    74 72                     JE          L$175 
101F                          L$173:
101F    89 FB                     MOV         BX,DI 
1021    8B 9F 18 02               MOV         BX,word ptr 0x218[BX] 
1025    8E D8                     MOV         DS,AX 
1027    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
102A    24 7F                     AND         AL,0x7f 
102C    34 C0                     XOR         AL,0xc0 
102E    04 40                     ADD         AL,0x40 
1030    98                        CBW         
1031    89 C3                     MOV         BX,AX 
1033    D1 E3                     SHL         BX,0x01 
1035    D1 E3                     SHL         BX,0x01 
1037    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
103C    8B 05                     MOV         AX,word ptr [DI] 
103E    89 46 66                  MOV         word ptr 0x66[BP],AX 
1041    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
1044    89 46 60                  MOV         word ptr 0x60[BP],AX 
1047    8E 46 AA                  MOV         ES,word ptr -0x56[BP] 
104A    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
104D    26 8B 87 14 02            MOV         AX,word ptr ES:0x214[BX] 
1052    26 8B 8F 16 02            MOV         CX,word ptr ES:0x216[BX] 
1057    89 46 12                  MOV         word ptr 0x12[BP],AX 
105A    89 4E 14                  MOV         word ptr 0x14[BP],CX 
105D    C6 46 16 03               MOV         byte ptr 0x16[BP],0x03 
1061    89 56 18                  MOV         word ptr 0x18[BP],DX 
1064    31 C0                     XOR         AX,AX 
1066    89 46 1A                  MOV         word ptr 0x1a[BP],AX 
1069    89 46 1C                  MOV         word ptr 0x1c[BP],AX 
106C    8D 56 12                  LEA         DX,0x12[BP] 
106F    16                        PUSH        SS 
1070    52                        PUSH        DX 
1071    26 8B 97 18 02            MOV         DX,word ptr ES:0x218[BX] 
1076    26 8B 8F 1A 02            MOV         CX,word ptr ES:0x21a[BX] 
107B    89 D3                     MOV         BX,DX 
107D    89 F8                     MOV         AX,DI 
107F    8C DA                     MOV         DX,DS 
1081    8E 5E 60                  MOV         DS,word ptr 0x60[BP] 
1084    8B 7E 66                  MOV         DI,word ptr 0x66[BP] 
1087    FF 5D 1C                  CALL        dword ptr 0x1c[DI] 
108A    84 C0                     TEST        AL,AL 
108C    74 03                     JE          L$175 
108E                          L$174:
108E    E9 F1 FE                  JMP         L$165 
1091                          L$175:
1091    8B 46 76                  MOV         AX,word ptr 0x76[BP] 
1094    0E                        PUSH        CS 
1095    07                        POP         ES 
1096    B9 16 00                  MOV         CX,0x0016 
1099    BF C1 02                  MOV         DI,offset L$6 
109C    F2 AF                     REPNE SCASW 
109E    26 8B 45 28               MOV         AX,word ptr ES:0x28[DI] 
10A2    FF E0                     JMP         AX 
10A4                          L$176:
10A4    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
10A7    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
10AA    C6 87 29 02 01            MOV         byte ptr 0x229[BX],0x01 
10AF    31 C0                     XOR         AX,AX 
10B1    50                        PUSH        AX 
10B2    BB 1F 01                  MOV         BX,offset L$563 
10B5    E9 BE FE                  JMP         L$163 
10B8                          L$177:
10B8    83 EE 08                  SUB         SI,0x0008 
10BB    EB D1                     JMP         L$174 
10BD                          L$178:
10BD    83 C6 08                  ADD         SI,0x0008 
10C0    EB CC                     JMP         L$174 
10C2                          L$179:
10C2    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
10C5    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
10C8    83 BF 68 02 08            CMP         word ptr 0x268[BX],0x0008 
10CD    7C 05                     JL          L$180 
10CF    83 AF 68 02 08            SUB         word ptr 0x268[BX],0x0008 
10D4                          L$180:
10D4    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
10D7    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
10DA                          L$181:
10DA    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
10DE    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
10E2    05 E0 02                  ADD         AX,0x02e0 
10E5    9A 00 00 00 00            CALL        void far PageRenderer::RefreshAll() 
10EA    EB A2                     JMP         L$174 
10EC                          L$182:
10EC    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
10EF    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
10F2    83 87 68 02 08            ADD         word ptr 0x268[BX],0x0008 
10F7    EB E1                     JMP         L$181 
10F9                          L$183:
10F9    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
10FC    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
10FF    8B 87 0A 02               MOV         AX,word ptr 0x20a[BX] 
1103    2D 18 00                  SUB         AX,0x0018 
1106    29 C6                     SUB         SI,AX 
1108    EB 84                     JMP         L$174 
110A                          L$184:
110A    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
110D    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
1110    8B 87 0A 02               MOV         AX,word ptr 0x20a[BX] 
1114    2D 18 00                  SUB         AX,0x0018 
1117    01 C6                     ADD         SI,AX 
1119    E9 66 FE                  JMP         L$165 
111C                          L$185:
111C    31 DB                     XOR         BX,BX 
111E    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
1121    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
1124                          L$186:
1124    0E                        PUSH        CS 
1125    E8 00 00                  CALL        void far AppInterface::ScrollAbsolute( int ) 
1128    E9 57 FE                  JMP         L$165 
112B                          L$187:
112B    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
112E    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
1131    C5 97 14 02               LDS         DX,dword ptr 0x214[BX] 
1135    89 D3                     MOV         BX,DX 
1137    81 C3 E0 02               ADD         BX,0x02e0 
113B    8B 87 0C 10               MOV         AX,word ptr 0x100c[BX] 
113F    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
1142    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
1145    2B 87 0A 02               SUB         AX,word ptr 0x20a[BX] 
1149    85 C0                     TEST        AX,AX 
114B    7F 03                     JG          L$189 
114D                          L$188:
114D    E9 32 FE                  JMP         L$165 
1150                          L$189:
1150    89 C3                     MOV         BX,AX 
1152    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
1155    8C DA                     MOV         DX,DS 
1157    EB CB                     JMP         L$186 
1159                          L$190:
1159    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
115C    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
115F    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
1163    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
1167    9A 00 00 00 00            CALL        void far App::PreviousPage() 
116C    EB DF                     JMP         L$188 
116E                          L$191:
116E    36 A1 00 00               MOV         AX,word ptr SS:VideoDriver far * far Platform::video 
1172    36 8B 16 02 00            MOV         DX,word ptr SS:VideoDriver far * far Platform::video+0x2 
1177    9A 00 00 00 00            CALL        void far VideoDriver::InvertVideoOutput() 
117C    EB CF                     JMP         L$188 
117E                          L$192:
117E    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
1181    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
1184    8B 17                     MOV         DX,word ptr [BX] 
1186    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
1189    89 D3                     MOV         BX,DX 
118B    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
118E    8C DA                     MOV         DX,DS 
1190    0E                        PUSH        CS 
1191    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
1194    EB B7                     JMP         L$188 
1196                          L$193:
1196    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
1199    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
119C    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
11A0    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
11A4    9A 00 00 00 00            CALL        void far App::ReloadPage() 
11A9    EB A2                     JMP         L$188 
11AB                          L$194:
11AB    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
11AE    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
11B1    0E                        PUSH        CS 
11B2    E8 00 00                  CALL        void far AppInterface::ToggleStatusAndTitleBar() 
11B5    EB 96                     JMP         L$188 
11B7                          L$195:
11B7    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
11BA    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
11BD    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
11C1    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
11C5    9A 00 00 00 00            CALL        void far App::DebugPumpNetwork() 
11CA    EB 81                     JMP         L$188 
11CC                          L$196:
11CC    BB 01 00                  MOV         BX,0x0001 
11CF                          L$197:
11CF    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
11D2    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
11D5    0E                        PUSH        CS 
11D6    E8 00 00                  CALL        void far AppInterface::CycleNodes( int ) 
11D9    E9 A6 FD                  JMP         L$165 
11DC                          L$198:
11DC    BB FF FF                  MOV         BX,0xffff 
11DF    EB EE                     JMP         L$197 
11E1                          L$199:
11E1    8C D2                     MOV         DX,SS 
11E3    8D 46 AE                  LEA         AX,-0x52[BP] 
11E6    9A 00 00 00 00            CALL        void far MemoryManager::GenerateMemoryReport( char far * ) 
11EB    31 C0                     XOR         AX,AX 
11ED    50                        PUSH        AX 
11EE    8C D1                     MOV         CX,SS 
11F0    8D 5E AE                  LEA         BX,-0x52[BP] 
11F3    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
11F6    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
11F9    E9 82 FD                  JMP         L$164 
11FC                          L$200:
11FC    85 F6                     TEST        SI,SI 
11FE    74 0C                     JE          L$201 
1200    89 F3                     MOV         BX,SI 
1202    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
1205    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
1208    0E                        PUSH        CS 
1209    E8 00 00                  CALL        void far AppInterface::ScrollRelative( int ) 
120C                          L$201:
120C    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
120F    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
1212    8B 97 10 02               MOV         DX,word ptr 0x210[BX] 
1216    8B 87 12 02               MOV         AX,word ptr 0x212[BX] 
121A    85 C0                     TEST        AX,AX 
121C    75 04                     JNE         L$202 
121E    85 D2                     TEST        DX,DX 
1220    74 30                     JE          L$205 
1222                          L$202:
1222    36 C5 36 00 00            LDS         SI,dword ptr SS:App far * far App::app 
1227    8B 9C 32 1F               MOV         BX,word ptr 0x1f32[SI] 
122B    8B 94 34 1F               MOV         DX,word ptr 0x1f34[SI] 
122F                          L$203:
122F    85 D2                     TEST        DX,DX 
1231    75 04                     JNE         L$204 
1233    85 DB                     TEST        BX,BX 
1235    74 1D                     JE          L$206 
1237                          L$204:
1237    8E DA                     MOV         DS,DX 
1239    8D 77 07                  LEA         SI,0x7[BX] 
123C    83 3C 00                  CMP         word ptr [SI],0x0000 
123F    75 13                     JNE         L$206 
1241    83 7C 02 00               CMP         word ptr 0x2[SI],0x0000 
1245    75 0D                     JNE         L$206 
1247    89 D8                     MOV         AX,BX 
1249    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
124E    89 C3                     MOV         BX,AX 
1250    EB DD                     JMP         L$203 
1252                          L$205:
1252    EB 5F                     JMP         L$209 
1254                          L$206:
1254    85 D2                     TEST        DX,DX 
1256    75 04                     JNE         L$207 
1258    85 DB                     TEST        BX,BX 
125A    74 57                     JE          L$209 
125C                          L$207:
125C    8E DA                     MOV         DS,DX 
125E    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
1261    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
1264    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
1267    8B 9F 14 02               MOV         BX,word ptr 0x214[BX] 
126B    8B 76 AC                  MOV         SI,word ptr -0x54[BP] 
126E    8E 9C 16 02               MOV         DS,word ptr 0x216[SI] 
1272    80 7F 40 00               CMP         byte ptr 0x40[BX],0x00 
1276    75 1D                     JNE         L$208 
1278    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
127B    89 F3                     MOV         BX,SI 
127D    8B 8F 0A 02               MOV         CX,word ptr 0x20a[BX] 
1281    01 C1                     ADD         CX,AX 
1283    C5 97 14 02               LDS         DX,dword ptr 0x214[BX] 
1287    89 D3                     MOV         BX,DX 
1289    81 C3 E0 02               ADD         BX,0x02e0 
128D    8B 97 0C 10               MOV         DX,word ptr 0x100c[BX] 
1291    39 D1                     CMP         CX,DX 
1293    7D 1E                     JGE         L$209 
1295                          L$208:
1295    89 C3                     MOV         BX,AX 
1297    8B 46 AC                  MOV         AX,word ptr -0x54[BP] 
129A    8B 56 AA                  MOV         DX,word ptr -0x56[BP] 
129D    0E                        PUSH        CS 
129E    E8 00 00                  CALL        void far AppInterface::ScrollAbsolute( int ) 
12A1    8E 5E AA                  MOV         DS,word ptr -0x56[BP] 
12A4    8B 5E AC                  MOV         BX,word ptr -0x54[BP] 
12A7    C7 87 10 02 00 00         MOV         word ptr 0x210[BX],0x0000 
12AD    C7 87 12 02 00 00         MOV         word ptr 0x212[BX],0x0000 
12B3                          L$209:
12B3    8D A6 80 00               LEA         SP,0x80[BP] 
12B7    E9 54 2C                  JMP         L$540 

Routine Size: 4003 bytes,    Routine Base: Interface_TEXT + 0317

12BA                          char const far * far AppInterface::GetContextName( Node far *, bool ):
12BA    56                        PUSH        SI 
12BB    55                        PUSH        BP 
12BC    89 E5                     MOV         BP,SP 
12BE    89 C6                     MOV         SI,AX 
12C0    8E DA                     MOV         DS,DX 
12C2    85 C9                     TEST        CX,CX 
12C4    75 18                     JNE         L$212 
12C6    85 DB                     TEST        BX,BX 
12C8    75 14                     JNE         L$212 
12CA    80 7E 08 00               CMP         byte ptr 0x8[BP],0x00 
12CE    74 05                     JE          L$210 
12D0    B8 32 01                  MOV         AX,offset L$564 
12D3    EB 03                     JMP         L$211 
12D5                          L$210:
12D5    B8 37 01                  MOV         AX,offset L$565 
12D8                          L$211:
12D8    BA 00 00                  MOV         DX,Interface_DATA2 
12DB    E9 E9 00                  JMP         L$231 
12DE                          L$212:
12DE    8B 04                     MOV         AX,word ptr [SI] 
12E0    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
12E3    39 D1                     CMP         CX,DX 
12E5    75 09                     JNE         L$213 
12E7    39 C3                     CMP         BX,AX 
12E9    75 05                     JNE         L$213 
12EB    B8 3E 01                  MOV         AX,offset L$566 
12EE    EB E8                     JMP         L$211 
12F0                          L$213:
12F0    8B 84 60 02               MOV         AX,word ptr 0x260[SI] 
12F4    8B 94 62 02               MOV         DX,word ptr 0x262[SI] 
12F8    39 D1                     CMP         CX,DX 
12FA    75 09                     JNE         L$214 
12FC    39 C3                     CMP         BX,AX 
12FE    75 05                     JNE         L$214 
1300    B8 4A 01                  MOV         AX,offset L$567 
1303    EB D3                     JMP         L$211 
1305                          L$214:
1305    8B 94 58 02               MOV         DX,word ptr 0x258[SI] 
1309    8B 84 5A 02               MOV         AX,word ptr 0x25a[SI] 
130D    39 C1                     CMP         CX,AX 
130F    75 09                     JNE         L$215 
1311    39 D3                     CMP         BX,DX 
1313    75 05                     JNE         L$215 
1315    B8 55 01                  MOV         AX,offset L$568 
1318    EB BE                     JMP         L$211 
131A                          L$215:
131A    8B 94 5C 02               MOV         DX,word ptr 0x25c[SI] 
131E    8B 84 5E 02               MOV         AX,word ptr 0x25e[SI] 
1322    39 C1                     CMP         CX,AX 
1324    75 09                     JNE         L$216 
1326    39 D3                     CMP         BX,DX 
1328    75 05                     JNE         L$216 
132A    B8 61 01                  MOV         AX,offset L$569 
132D    EB A9                     JMP         L$211 
132F                          L$216:
132F    8B 94 64 02               MOV         DX,word ptr 0x264[SI] 
1333    8B 84 66 02               MOV         AX,word ptr 0x266[SI] 
1337    39 C1                     CMP         CX,AX 
1339    75 41                     JNE         L$226 
133B    39 D3                     CMP         BX,DX 
133D    75 3D                     JNE         L$226 
133F    B8 70 01                  MOV         AX,offset L$570 
1342    EB 94                     JMP         L$211 
1344                          L$217:
1344    B8 7B 01                  MOV         AX,offset L$571 
1347    EB 8F                     JMP         L$211 
1349                          L$218:
1349    B8 80 01                  MOV         AX,offset L$572 
134C    EB 8A                     JMP         L$211 
134E                          L$219:
134E    89 F0                     MOV         AX,SI 
1350    8C DA                     MOV         DX,DS 
1352    0E                        PUSH        CS 
1353    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
1356    84 C0                     TEST        AL,AL 
1358    74 05                     JE          L$220 
135A    B8 86 01                  MOV         AX,offset L$573 
135D    EB 03                     JMP         L$221 
135F                          L$220:
135F    B8 92 01                  MOV         AX,offset L$574 
1362                          L$221:
1362    BA 00 00                  MOV         DX,Interface_DATA2 
1365    E9 5F 00                  JMP         L$231 
1368                          L$222:
1368    B8 9D 01                  MOV         AX,offset L$575 
136B    EB F5                     JMP         L$221 
136D                          L$223:
136D    B8 A4 01                  MOV         AX,offset L$576 
1370    EB F0                     JMP         L$221 
1372                          L$224:
1372    B8 AB 01                  MOV         AX,offset L$577 
1375    EB EB                     JMP         L$221 
1377                          L$225:
1377    B8 B4 01                  MOV         AX,offset L$578 
137A    EB E6                     JMP         L$221 
137C                          L$226:
137C    8E C1                     MOV         ES,CX 
137E    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
1382    24 7F                     AND         AL,0x7f 
1384    34 C0                     XOR         AL,0xc0 
1386    04 40                     ADD         AL,0x40 
1388    3C 06                     CMP         AL,0x06 
138A    72 18                     JB          L$228 
138C    76 B6                     JBE         L$217 
138E    3C 09                     CMP         AL,0x09 
1390    72 0C                     JB          L$227 
1392    76 BA                     JBE         L$219 
1394    3C 14                     CMP         AL,0x14 
1396    74 DA                     JE          L$224 
1398    3C 10                     CMP         AL,0x10 
139A    74 D1                     JE          L$223 
139C    EB 12                     JMP         L$229 
139E                          L$227:
139E    3C 08                     CMP         AL,0x08 
13A0    74 C6                     JE          L$222 
13A2    EB 0C                     JMP         L$229 
13A4                          L$228:
13A4    3C 03                     CMP         AL,0x03 
13A6    74 A1                     JE          L$218 
13A8    3C 02                     CMP         AL,0x02 
13AA    74 CB                     JE          L$225 
13AC    3C 01                     CMP         AL,0x01 
13AE    74 C7                     JE          L$225 
13B0                          L$229:
13B0    89 F0                     MOV         AX,SI 
13B2    8C DA                     MOV         DX,DS 
13B4    0E                        PUSH        CS 
13B5    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
13B8    84 C0                     TEST        AL,AL 
13BA    74 05                     JE          L$230 
13BC    B8 B9 01                  MOV         AX,offset L$579 
13BF    EB A1                     JMP         L$221 
13C1                          L$230:
13C1    B8 C3 01                  MOV         AX,offset L$580 
13C4    BA 00 00                  MOV         DX,Interface_DATA2 
13C7                          L$231:
13C7    5D                        POP         BP 
13C8                          L$232:
13C8    5E                        POP         SI 
13C9    CA 02 00                  RETF        0x0002 
13CC                          int far BuildContextMenuRows( char const far * far * ):
13CC    53                        PUSH        BX 
13CD    51                        PUSH        CX 
13CE    56                        PUSH        SI 
13CF    89 C3                     MOV         BX,AX 
13D1    8E DA                     MOV         DS,DX 
13D3    C7 07 C8 01               MOV         word ptr [BX],offset L$581 
13D7    C7 47 02 00 00            MOV         word ptr 0x2[BX],Interface_DATA2 
13DC    8D 77 04                  LEA         SI,0x4[BX] 
13DF    C7 04 D0 01               MOV         word ptr [SI],offset L$582 
13E3    C7 44 02 00 00            MOV         word ptr 0x2[SI],Interface_DATA2 
13E8    B8 03 00                  MOV         AX,0x0003 
13EB    8D 77 08                  LEA         SI,0x8[BX] 
13EE    C7 04 DB 01               MOV         word ptr [SI],offset L$583 
13F2    C7 44 02 00 00            MOV         word ptr 0x2[SI],Interface_DATA2 
13F7    36 8A 16 00 00            MOV         DL,byte ptr SS:AppConfig far App::config 
13FC    80 E2 01                  AND         DL,0x01 
13FF    74 05                     JE          L$233 
1401    BA E4 01                  MOV         DX,offset L$584 
1404    EB 03                     JMP         L$234 
1406                          L$233:
1406    BA EF 01                  MOV         DX,offset L$585 
1409                          L$234:
1409    B9 00 00                  MOV         CX,Interface_DATA2 
140C    89 C6                     MOV         SI,AX 
140E    D1 E6                     SHL         SI,0x01 
1410    D1 E6                     SHL         SI,0x01 
1412    40                        INC         AX 
1413    01 DE                     ADD         SI,BX 
1415    89 14                     MOV         word ptr [SI],DX 
1417    89 4C 02                  MOV         word ptr 0x2[SI],CX 
141A    36 8A 16 00 00            MOV         DL,byte ptr SS:AppConfig far App::config 
141F    80 E2 01                  AND         DL,0x01 
1422    74 4E                     JE          L$239 
1424    B1 03                     MOV         CL,0x03 
1426    36 8A 16 01 00            MOV         DL,byte ptr SS:AppConfig far App::config+0x1 
142B    D2 EA                     SHR         DL,CL 
142D    80 E2 01                  AND         DL,0x01 
1430    74 05                     JE          L$235 
1432    B9 FB 01                  MOV         CX,offset L$586 
1435    EB 03                     JMP         L$236 
1437                          L$235:
1437    B9 04 02                  MOV         CX,offset L$587 
143A                          L$236:
143A    BA 00 00                  MOV         DX,Interface_DATA2 
143D    89 C6                     MOV         SI,AX 
143F    D1 E6                     SHL         SI,0x01 
1441    D1 E6                     SHL         SI,0x01 
1443    40                        INC         AX 
1444    01 DE                     ADD         SI,BX 
1446    89 0C                     MOV         word ptr [SI],CX 
1448    89 54 02                  MOV         word ptr 0x2[SI],DX 
144B    B1 04                     MOV         CL,0x04 
144D    36 8A 16 01 00            MOV         DL,byte ptr SS:AppConfig far App::config+0x1 
1452    D2 EA                     SHR         DL,CL 
1454    80 E2 01                  AND         DL,0x01 
1457    74 05                     JE          L$237 
1459    BA 0E 02                  MOV         DX,offset L$588 
145C    EB 03                     JMP         L$238 
145E                          L$237:
145E    BA 1D 02                  MOV         DX,offset L$589 
1461                          L$238:
1461    B9 00 00                  MOV         CX,Interface_DATA2 
1464    89 C6                     MOV         SI,AX 
1466    D1 E6                     SHL         SI,0x01 
1468    D1 E6                     SHL         SI,0x01 
146A    40                        INC         AX 
146B    01 F3                     ADD         BX,SI 
146D    89 17                     MOV         word ptr [BX],DX 
146F    89 4F 02                  MOV         word ptr 0x2[BX],CX 
1472                          L$239:
1472    5E                        POP         SI 
1473    59                        POP         CX 
1474    5B                        POP         BX 
1475    C3                        RET         
1476                          int far GetContextMenuActionCount():
1476    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
147A    24 01                     AND         AL,0x01 
147C    74 04                     JE          L$240 
147E    B8 06 00                  MOV         AX,0x0006 
1481    C3                        RET         
1482                          L$240:
1482    B8 04 00                  MOV         AX,0x0004 
1485    C3                        RET         

Routine Size: 460 bytes,    Routine Base: Interface_TEXT + 12BA

1486                          void far AppInterface::OpenContextMenu( int, int, Node far *, bool ):
1486    56                        PUSH        SI 
1487    57                        PUSH        DI 
1488    55                        PUSH        BP 
1489    89 E5                     MOV         BP,SP 
148B    83 EC 28                  SUB         SP,0x0028 
148E    89 C6                     MOV         SI,AX 
1490    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1493    89 5E F2                  MOV         word ptr -0xe[BP],BX 
1496    89 4E F8                  MOV         word ptr -0x8[BP],CX 
1499    8E DA                     MOV         DS,DX 
149B    80 BC 28 02 00            CMP         byte ptr 0x228[SI],0x00 
14A0    74 07                     JE          L$241 
14A2    BB 01 00                  MOV         BX,0x0001 
14A5    0E                        PUSH        CS 
14A6    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
14A9                          L$241:
14A9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
14AC    8B 84 18 02               MOV         AX,word ptr 0x218[SI] 
14B0    8B 94 1A 02               MOV         DX,word ptr 0x21a[SI] 
14B4    85 D2                     TEST        DX,DX 
14B6    75 04                     JNE         L$242 
14B8    85 C0                     TEST        AX,AX 
14BA    74 1E                     JE          L$243 
14BC                          L$242:
14BC    89 C3                     MOV         BX,AX 
14BE    8E DA                     MOV         DS,DX 
14C0    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
14C3    24 7F                     AND         AL,0x7f 
14C5    34 C0                     XOR         AL,0xc0 
14C7    04 40                     ADD         AL,0x40 
14C9    3C 10                     CMP         AL,0x10 
14CB    75 0D                     JNE         L$243 
14CD    31 DB                     XOR         BX,BX 
14CF    31 C9                     XOR         CX,CX 
14D1    89 F0                     MOV         AX,SI 
14D3    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
14D6    0E                        PUSH        CS 
14D7    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
14DA                          L$243:
14DA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
14DD    C6 84 28 02 01            MOV         byte ptr 0x228[SI],0x01 
14E2    C7 84 32 02 00 00         MOV         word ptr 0x232[SI],0x0000 
14E8    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
14EB    89 84 34 02               MOV         word ptr 0x234[SI],AX 
14EF    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
14F2    89 84 36 02               MOV         word ptr 0x236[SI],AX 
14F6    B8 18 00                  MOV         AX,0x0018 
14F9    50                        PUSH        AX 
14FA    8A 46 0E                  MOV         AL,byte ptr 0xe[BP] 
14FD    84 C0                     TEST        AL,AL 
14FF    74 02                     JE          L$244 
1501    B0 01                     MOV         AL,0x01 
1503                          L$244:
1503    30 E4                     XOR         AH,AH 
1505    50                        PUSH        AX 
1506    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1509    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
150C    89 F0                     MOV         AX,SI 
150E    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1511    0E                        PUSH        CS 
1512    E8 00 00                  CALL        char const far * far AppInterface::GetContextName( Node far *, bool ) 
1515    8D BC 38 02               LEA         DI,0x238[SI] 
1519    89 C3                     MOV         BX,AX 
151B    89 D1                     MOV         CX,DX 
151D    89 F8                     MOV         AX,DI 
151F    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1522    9A 00 00 00 00            CALL        strncpy_ 
1527    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
152A    C6 84 4F 02 00            MOV         byte ptr 0x24f[SI],0x00 
152F    31 C9                     XOR         CX,CX 
1531    BB 01 00                  MOV         BX,0x0001 
1534    B8 00 00                  MOV         AX,offset DataPack far Assets 
1537    8C D2                     MOV         DX,SS 
1539    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
153E    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1541    89 56 F4                  MOV         word ptr -0xc[BP],DX 
1544    8C D2                     MOV         DX,SS 
1546    8D 46 D8                  LEA         AX,-0x28[BP] 
1549    E8 00 00                  CALL        int far BuildContextMenuRows( char const far * far * ) 
154C    89 46 F6                  MOV         word ptr -0xa[BP],AX 
154F    31 C0                     XOR         AX,AX 
1551    89 46 FC                  MOV         word ptr -0x4[BP],AX 
1554    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1557    EB 03                     JMP         L$246 
1559                          L$245:
1559    FF 46 FA                  INC         word ptr -0x6[BP] 
155C                          L$246:
155C    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
155F    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
1562    7D 25                     JGE         L$247 
1564    31 C0                     XOR         AX,AX 
1566    50                        PUSH        AX 
1567    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
156A    D1 E7                     SHL         DI,0x01 
156C    D1 E7                     SHL         DI,0x01 
156E    8B 5B D8                  MOV         BX,word ptr -0x28[BP+DI] 
1571    8B 4B DA                  MOV         CX,word ptr -0x26[BP+DI] 
1574    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1577    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
157A    9A 00 00 00 00            CALL        int far Font::CalculateWidth( char const far *, FontStyle::Type ) 
157F    3B 46 FC                  CMP         AX,word ptr -0x4[BP] 
1582    7E D5                     JLE         L$245 
1584    89 46 FC                  MOV         word ptr -0x4[BP],AX 
1587    EB D0                     JMP         L$245 
1589                          L$247:
1589    83 46 FC 08               ADD         word ptr -0x4[BP],0x0008 
158D    83 7E FC 50               CMP         word ptr -0x4[BP],0x0050 
1591    7D 05                     JGE         L$248 
1593    C7 46 FC 50 00            MOV         word ptr -0x4[BP],0x0050 
1598                          L$248:
1598    C5 46 FC                  LDS         AX,dword ptr -0x4[BP] 
159B    89 84 2E 02               MOV         word ptr 0x22e[SI],AX 
159F    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
15A2    8B 5E F0                  MOV         BX,word ptr -0x10[BP] 
15A5    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
15A9    30 E4                     XOR         AH,AH 
15AB    F7 6E F6                  IMUL        word ptr -0xa[BP] 
15AE    40                        INC         AX 
15AF    40                        INC         AX 
15B0    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
15B3    89 84 30 02               MOV         word ptr 0x230[SI],AX 
15B7    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
15BA    89 84 2A 02               MOV         word ptr 0x22a[SI],AX 
15BE    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
15C1    89 84 2C 02               MOV         word ptr 0x22c[SI],AX 
15C5    8B 84 2A 02               MOV         AX,word ptr 0x22a[SI] 
15C9    03 84 2E 02               ADD         AX,word ptr 0x22e[SI] 
15CD    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
15D2    3B 07                     CMP         AX,word ptr [BX] 
15D4    7E 0D                     JLE         L$249 
15D6    8B 07                     MOV         AX,word ptr [BX] 
15D8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
15DB    2B 84 2E 02               SUB         AX,word ptr 0x22e[SI] 
15DF    89 84 2A 02               MOV         word ptr 0x22a[SI],AX 
15E3                          L$249:
15E3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
15E6    8B 84 2C 02               MOV         AX,word ptr 0x22c[SI] 
15EA    03 84 30 02               ADD         AX,word ptr 0x230[SI] 
15EE    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
15F3    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
15F6    7E 0E                     JLE         L$250 
15F8    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
15FB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
15FE    2B 84 30 02               SUB         AX,word ptr 0x230[SI] 
1602    89 84 2C 02               MOV         word ptr 0x22c[SI],AX 
1606                          L$250:
1606    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1609    83 BC 2A 02 00            CMP         word ptr 0x22a[SI],0x0000 
160E    7D 06                     JGE         L$251 
1610    C7 84 2A 02 00 00         MOV         word ptr 0x22a[SI],0x0000 
1616                          L$251:
1616    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1619    83 BC 2C 02 00            CMP         word ptr 0x22c[SI],0x0000 
161E    7D 06                     JGE         L$252 
1620    C7 84 2C 02 00 00         MOV         word ptr 0x22c[SI],0x0000 
1626                          L$252:
1626    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1629    C5 9C 54 02               LDS         BX,dword ptr 0x254[SI] 
162D    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
1630    03 47 09                  ADD         AX,word ptr 0x9[BX] 
1633    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1636    3B 84 2C 02               CMP         AX,word ptr 0x22c[SI] 
163A    7E 04                     JLE         L$253 
163C    89 84 2C 02               MOV         word ptr 0x22c[SI],AX 
1640                          L$253:
1640    8D 9C 38 02               LEA         BX,0x238[SI] 
1644    FF 76 FE                  PUSH        word ptr -0x2[BP] 
1647    53                        PUSH        BX 
1648    FF 76 0C                  PUSH        word ptr 0xc[BP] 
164B    FF 76 0A                  PUSH        word ptr 0xa[BP] 
164E    FF 76 F8                  PUSH        word ptr -0x8[BP] 
1651    FF 76 F2                  PUSH        word ptr -0xe[BP] 
1654    B8 00 00                  MOV         AX,Interface_DATA2 
1657    50                        PUSH        AX 
1658    B8 2B 02                  MOV         AX,offset L$590 
165B    50                        PUSH        AX 
165C    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1661    83 C4 10                  ADD         SP,0x0010 
1664    31 C0                     XOR         AX,AX 
1666    50                        PUSH        AX 
1667    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
166A    89 F0                     MOV         AX,SI 
166C    89 CA                     MOV         DX,CX 
166E    0E                        PUSH        CS 
166F    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
1672    89 F0                     MOV         AX,SI 
1674    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1677    0E                        PUSH        CS 
1678    E8 00 00                  CALL        void far AppInterface::DrawContextMenu() 
167B    89 EC                     MOV         SP,BP 
167D    5D                        POP         BP 
167E    5F                        POP         DI 
167F    5E                        POP         SI 
1680    CA 06 00                  RETF        0x0006 

Routine Size: 509 bytes,    Routine Base: Interface_TEXT + 1486

1683                          void far AppInterface::OpenContextMenuForKeyboard():
1683    53                        PUSH        BX 
1684    51                        PUSH        CX 
1685    56                        PUSH        SI 
1686    57                        PUSH        DI 
1687    55                        PUSH        BP 
1688    89 E5                     MOV         BP,SP 
168A    83 EC 10                  SUB         SP,0x0010 
168D    89 C6                     MOV         SI,AX 
168F    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1692    8E DA                     MOV         DS,DX 
1694    8B 84 18 02               MOV         AX,word ptr 0x218[SI] 
1698    8B 94 1A 02               MOV         DX,word ptr 0x21a[SI] 
169C    85 D2                     TEST        DX,DX 
169E    75 04                     JNE         L$254 
16A0    85 C0                     TEST        AX,AX 
16A2    74 06                     JE          L$255 
16A4                          L$254:
16A4    89 C3                     MOV         BX,AX 
16A6    89 D1                     MOV         CX,DX 
16A8    EB 08                     JMP         L$256 
16AA                          L$255:
16AA    8B 9C 1C 02               MOV         BX,word ptr 0x21c[SI] 
16AE    8B 8C 1E 02               MOV         CX,word ptr 0x21e[SI] 
16B2                          L$256:
16B2    89 5E F8                  MOV         word ptr -0x8[BP],BX 
16B5    89 CF                     MOV         DI,CX 
16B7    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
16BB    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
16BE    8B 84 08 02               MOV         AX,word ptr 0x208[SI] 
16C2    99                        CWD         
16C3    2B C2                     SUB         AX,DX 
16C5    D1 F8                     SAR         AX,0x01 
16C7    03 84 04 02               ADD         AX,word ptr 0x204[SI] 
16CB    8B 94 06 02               MOV         DX,word ptr 0x206[SI] 
16CF    83 C2 08                  ADD         DX,0x0008 
16D2    85 C9                     TEST        CX,CX 
16D4    75 04                     JNE         L$257 
16D6    85 DB                     TEST        BX,BX 
16D8    74 54                     JE          L$260 
16DA                          L$257:
16DA    89 F0                     MOV         AX,SI 
16DC    8C DA                     MOV         DX,DS 
16DE    0E                        PUSH        CS 
16DF    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
16E2    84 C0                     TEST        AL,AL 
16E4    75 06                     JNE         L$258 
16E6    C6 46 FC 01               MOV         byte ptr -0x4[BP],0x01 
16EA    EB 04                     JMP         L$259 
16EC                          L$258:
16EC    C6 46 FC 00               MOV         byte ptr -0x4[BP],0x00 
16F0                          L$259:
16F0    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
16F3    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
16F6    8C D1                     MOV         CX,SS 
16F8    8D 5E F0                  LEA         BX,-0x10[BP] 
16FB    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
16FE    89 FA                     MOV         DX,DI 
1700    9A 00 00 00 00            CALL        void far Node::CalculateEncapsulatingRect( Rect far & ) 
1705    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1708    40                        INC         AX 
1709    40                        INC         AX 
170A    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
170D    03 56 F6                  ADD         DX,word ptr -0xa[BP] 
1710    42                        INC         DX 
1711    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
1715    74 17                     JE          L$260 
1717    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
171A    8B 9C 04 02               MOV         BX,word ptr 0x204[SI] 
171E    2B 9C 68 02               SUB         BX,word ptr 0x268[SI] 
1722    01 D8                     ADD         AX,BX 
1724    8B 9C 06 02               MOV         BX,word ptr 0x206[SI] 
1728    2B 9C 6A 02               SUB         BX,word ptr 0x26a[SI] 
172C    01 DA                     ADD         DX,BX 
172E                          L$260:
172E    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
1732    74 04                     JE          L$261 
1734    B3 01                     MOV         BL,0x01 
1736    EB 02                     JMP         L$262 
1738                          L$261:
1738    30 DB                     XOR         BL,BL 
173A                          L$262:
173A    30 FF                     XOR         BH,BH 
173C    53                        PUSH        BX 
173D    57                        PUSH        DI 
173E    FF 76 F8                  PUSH        word ptr -0x8[BP] 
1741    89 D1                     MOV         CX,DX 
1743    89 C3                     MOV         BX,AX 
1745    89 F0                     MOV         AX,SI 
1747    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
174A    0E                        PUSH        CS 
174B    E8 00 00                  CALL        void far AppInterface::OpenContextMenu( int, int, Node far *, bool ) 
174E    E9 BB 27                  JMP         L$539 

Routine Size: 206 bytes,    Routine Base: Interface_TEXT + 1683

1751                          void far AppInterface::CloseContextMenu( bool ):
1751    56                        PUSH        SI 
1752    89 C6                     MOV         SI,AX 
1754    8E DA                     MOV         DS,DX 
1756    80 BC 28 02 00            CMP         byte ptr 0x228[SI],0x00 
175B    74 37                     JE          L$263 
175D    05 38 02                  ADD         AX,0x0238 
1760    52                        PUSH        DX 
1761    50                        PUSH        AX 
1762    88 D8                     MOV         AL,BL 
1764    30 E4                     XOR         AH,AH 
1766    50                        PUSH        AX 
1767    B8 00 00                  MOV         AX,Interface_DATA2 
176A    50                        PUSH        AX 
176B    B8 56 02                  MOV         AX,offset L$591 
176E    50                        PUSH        AX 
176F    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
1774    83 C4 0A                  ADD         SP,0x000a 
1777    8E DA                     MOV         DS,DX 
1779    C6 84 28 02 00            MOV         byte ptr 0x228[SI],0x00 
177E    C7 84 34 02 00 00         MOV         word ptr 0x234[SI],0x0000 
1784    C7 84 36 02 00 00         MOV         word ptr 0x236[SI],0x0000 
178A    84 DB                     TEST        BL,BL 
178C    74 06                     JE          L$263 
178E    89 F0                     MOV         AX,SI 
1790    0E                        PUSH        CS 
1791    E8 00 00                  CALL        void far AppInterface::RedrawAfterContextMenu() 
1794                          L$263:
1794    5E                        POP         SI 
1795    CB                        RETF        

Routine Size: 69 bytes,    Routine Base: Interface_TEXT + 1751

1796                          void far AppInterface::RedrawAfterContextMenu():
1796    53                        PUSH        BX 
1797    51                        PUSH        CX 
1798    56                        PUSH        SI 
1799    57                        PUSH        DI 
179A    55                        PUSH        BP 
179B    89 E5                     MOV         BP,SP 
179D    83 EC 12                  SUB         SP,0x0012 
17A0    89 C6                     MOV         SI,AX 
17A2    89 56 FC                  MOV         word ptr -0x4[BP],DX 
17A5    8E DA                     MOV         DS,DX 
17A7    8B BC 2A 02               MOV         DI,word ptr 0x22a[SI] 
17AB    8B 84 2C 02               MOV         AX,word ptr 0x22c[SI] 
17AF    89 46 F8                  MOV         word ptr -0x8[BP],AX 
17B2    8B 84 2E 02               MOV         AX,word ptr 0x22e[SI] 
17B6    01 F8                     ADD         AX,DI 
17B8    89 46 FA                  MOV         word ptr -0x6[BP],AX 
17BB    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
17BE    03 84 30 02               ADD         AX,word ptr 0x230[SI] 
17C2    89 46 F6                  MOV         word ptr -0xa[BP],AX 
17C5    3B 7E FA                  CMP         DI,word ptr -0x6[BP] 
17C8    7C 03                     JL          L$265 
17CA                          L$264:
17CA    E9 3F 27                  JMP         L$539 
17CD                          L$265:
17CD    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
17D0    7E F8                     JLE         L$264 
17D2    85 FF                     TEST        DI,DI 
17D4    7D 02                     JGE         L$266 
17D6    31 FF                     XOR         DI,DI 
17D8                          L$266:
17D8    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
17DC    7D 05                     JGE         L$267 
17DE    C7 46 F8 00 00            MOV         word ptr -0x8[BP],0x0000 
17E3                          L$267:
17E3    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
17E8    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
17EB    3B 07                     CMP         AX,word ptr [BX] 
17ED    7E 05                     JLE         L$268 
17EF    8B 07                     MOV         AX,word ptr [BX] 
17F1    89 46 FA                  MOV         word ptr -0x6[BP],AX 
17F4                          L$268:
17F4    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
17F9    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
17FC    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
17FF    7E 06                     JLE         L$269 
1801    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1804    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1807                          L$269:
1807    3B 7E FA                  CMP         DI,word ptr -0x6[BP] 
180A    7D BE                     JGE         L$264 
180C    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
180F    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
1812    7E B6                     JLE         L$264 
1814    89 7E EE                  MOV         word ptr -0x12[BP],DI 
1817    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
181A    89 46 F2                  MOV         word ptr -0xe[BP],AX 
181D    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1820    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1823    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1826    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1829    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
182C    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
1830    39 C7                     CMP         DI,AX 
1832    7D 03                     JGE         L$270 
1834    89 46 EE                  MOV         word ptr -0x12[BP],AX 
1837                          L$270:
1837    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
183A    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
183D    3B 84 06 02               CMP         AX,word ptr 0x206[SI] 
1841    7D 07                     JGE         L$271 
1843    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
1847    89 46 F2                  MOV         word ptr -0xe[BP],AX 
184A                          L$271:
184A    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
184D    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
1851    03 84 08 02               ADD         AX,word ptr 0x208[SI] 
1855    3B 46 F0                  CMP         AX,word ptr -0x10[BP] 
1858    7D 03                     JGE         L$272 
185A    89 46 F0                  MOV         word ptr -0x10[BP],AX 
185D                          L$272:
185D    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1860    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
1864    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
1868    3B 46 F4                  CMP         AX,word ptr -0xc[BP] 
186B    7D 03                     JGE         L$273 
186D    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1870                          L$273:
1870    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1873    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
1876    7E 0C                     JLE         L$274 
1878    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
187B    3B 46 F2                  CMP         AX,word ptr -0xe[BP] 
187E    7E 04                     JLE         L$274 
1880    B2 01                     MOV         DL,0x01 
1882    EB 02                     JMP         L$275 
1884                          L$274:
1884    30 D2                     XOR         DL,DL 
1886                          L$275:
1886    88 56 FE                  MOV         byte ptr -0x2[BP],DL 
1889    88 D0                     MOV         AL,DL 
188B    30 E4                     XOR         AH,AH 
188D    50                        PUSH        AX 
188E    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1891    2B 46 F8                  SUB         AX,word ptr -0x8[BP] 
1894    50                        PUSH        AX 
1895    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1898    29 F8                     SUB         AX,DI 
189A    50                        PUSH        AX 
189B    FF 76 F8                  PUSH        word ptr -0x8[BP] 
189E    57                        PUSH        DI 
189F    B8 00 00                  MOV         AX,Interface_DATA2 
18A2    50                        PUSH        AX 
18A3    B8 7A 02                  MOV         AX,offset L$592 
18A6    50                        PUSH        AX 
18A7    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
18AC    83 C4 0E                  ADD         SP,0x000e 
18AF    84 D2                     TEST        DL,DL 
18B1    74 1F                     JE          L$276 
18B3    FF 76 F4                  PUSH        word ptr -0xc[BP] 
18B6    FF 76 F0                  PUSH        word ptr -0x10[BP] 
18B9    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
18BC    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
18C0    8B 94 16 02               MOV         DX,word ptr 0x216[SI] 
18C4    05 E0 02                  ADD         AX,0x02e0 
18C7    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
18CA    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
18CD    9A 00 00 00 00            CALL        void far PageRenderer::MarkScreenRegionDirty( int, int, int, int ) 
18D2                          L$276:
18D2    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
18D6    75 0D                     JNE         L$277 
18D8    FF 76 F6                  PUSH        word ptr -0xa[BP] 
18DB    FF 76 FA                  PUSH        word ptr -0x6[BP] 
18DE    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
18E1    89 FB                     MOV         BX,DI 
18E3    EB 62                     JMP         L$281 
18E5                          L$277:
18E5    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
18E8    3B 46 F2                  CMP         AX,word ptr -0xe[BP] 
18EB    7D 13                     JGE         L$278 
18ED    FF 76 F2                  PUSH        word ptr -0xe[BP] 
18F0    FF 76 FA                  PUSH        word ptr -0x6[BP] 
18F3    89 C1                     MOV         CX,AX 
18F5    89 FB                     MOV         BX,DI 
18F7    89 F0                     MOV         AX,SI 
18F9    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
18FC    0E                        PUSH        CS 
18FD    E8 00 00                  CALL        void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ) 
1900                          L$278:
1900    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1903    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
1906    7D 13                     JGE         L$279 
1908    FF 76 F6                  PUSH        word ptr -0xa[BP] 
190B    FF 76 FA                  PUSH        word ptr -0x6[BP] 
190E    89 C1                     MOV         CX,AX 
1910    89 FB                     MOV         BX,DI 
1912    89 F0                     MOV         AX,SI 
1914    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1917    0E                        PUSH        CS 
1918    E8 00 00                  CALL        void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ) 
191B                          L$279:
191B    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
191E    39 C7                     CMP         DI,AX 
1920    7D 12                     JGE         L$280 
1922    FF 76 F4                  PUSH        word ptr -0xc[BP] 
1925    50                        PUSH        AX 
1926    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
1929    89 FB                     MOV         BX,DI 
192B    89 F0                     MOV         AX,SI 
192D    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1930    0E                        PUSH        CS 
1931    E8 00 00                  CALL        void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ) 
1934                          L$280:
1934    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1937    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
193A    7D 14                     JGE         L$282 
193C    FF 76 F4                  PUSH        word ptr -0xc[BP] 
193F    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1942    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
1945    89 C3                     MOV         BX,AX 
1947                          L$281:
1947    89 F0                     MOV         AX,SI 
1949    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
194C    0E                        PUSH        CS 
194D    E8 00 00                  CALL        void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ) 
1950                          L$282:
1950    E9 B9 25                  JMP         L$539 

Routine Size: 445 bytes,    Routine Base: Interface_TEXT + 1796

1953                          void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ):
1953    56                        PUSH        SI 
1954    57                        PUSH        DI 
1955    55                        PUSH        BP 
1956    89 E5                     MOV         BP,SP 
1958    83 EC 10                  SUB         SP,0x0010 
195B    50                        PUSH        AX 
195C    52                        PUSH        DX 
195D    89 DE                     MOV         SI,BX 
195F    3B 5E 0A                  CMP         BX,word ptr 0xa[BP] 
1962    7C 03                     JL          L$284 
1964                          L$283:
1964    E9 8D 00                  JMP         L$285 
1967                          L$284:
1967    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
196A    39 C1                     CMP         CX,AX 
196C    7D F6                     JGE         L$283 
196E    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
1973    8B 7F 04                  MOV         DI,word ptr 0x4[BX] 
1976    8B 5F 06                  MOV         BX,word ptr 0x6[BX] 
1979    89 7E F0                  MOV         word ptr -0x10[BP],DI 
197C    89 5E F2                  MOV         word ptr -0xe[BP],BX 
197F    89 76 F4                  MOV         word ptr -0xc[BP],SI 
1982    89 4E F6                  MOV         word ptr -0xa[BP],CX 
1985    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1988    89 5E F8                  MOV         word ptr -0x8[BP],BX 
198B    89 46 FA                  MOV         word ptr -0x6[BP],AX 
198E    31 C0                     XOR         AX,AX 
1990    89 46 FC                  MOV         word ptr -0x4[BP],AX 
1993    89 46 FE                  MOV         word ptr -0x2[BP],AX 
1996    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
199B    C4 3F                     LES         DI,dword ptr [BX] 
199D    89 D8                     MOV         AX,BX 
199F    8C DA                     MOV         DX,DS 
19A1    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
19A5    C5 5E F0                  LDS         BX,dword ptr -0x10[BP] 
19A8    C4 7F 0A                  LES         DI,dword ptr 0xa[BX] 
19AB    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
19B0    8A 5F 08                  MOV         BL,byte ptr 0x8[BX] 
19B3    30 FF                     XOR         BH,BH 
19B5    53                        PUSH        BX 
19B6    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
19B9    29 CB                     SUB         BX,CX 
19BB    53                        PUSH        BX 
19BC    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
19BF    29 F3                     SUB         BX,SI 
19C1    53                        PUSH        BX 
19C2    51                        PUSH        CX 
19C3    56                        PUSH        SI 
19C4    8C D1                     MOV         CX,SS 
19C6    8D 5E F0                  LEA         BX,-0x10[BP] 
19C9    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
19CC    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
19CF    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
19D3    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
19D8    C4 37                     LES         SI,dword ptr [BX] 
19DA    89 D8                     MOV         AX,BX 
19DC    8C DA                     MOV         DX,DS 
19DE    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
19E2    31 DB                     XOR         BX,BX 
19E4    53                        PUSH        BX 
19E5    8C D1                     MOV         CX,SS 
19E7    8D 5E F0                  LEA         BX,-0x10[BP] 
19EA    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
19ED    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
19F0    0E                        PUSH        CS 
19F1    E8 00 00                  CALL        void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool ) 
19F4                          L$285:
19F4    89 EC                     MOV         SP,BP 
19F6                          L$286:
19F6    5D                        POP         BP 
19F7    5F                        POP         DI 
19F8    5E                        POP         SI 
19F9    CA 04 00                  RETF        0x0004 

Routine Size: 169 bytes,    Routine Base: Interface_TEXT + 1953

19FC                          void far AppInterface::DrawContextMenu():
19FC    53                        PUSH        BX 
19FD    51                        PUSH        CX 
19FE    56                        PUSH        SI 
19FF    57                        PUSH        DI 
1A00    55                        PUSH        BP 
1A01    89 E5                     MOV         BP,SP 
1A03    83 EC 3C                  SUB         SP,0x003c 
1A06    89 C6                     MOV         SI,AX 
1A08    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1A0B    8E DA                     MOV         DS,DX 
1A0D    80 BC 28 02 00            CMP         byte ptr 0x228[SI],0x00 
1A12    75 03                     JNE         L$287 
1A14    E9 F5 24                  JMP         L$539 
1A17                          L$287:
1A17    31 C9                     XOR         CX,CX 
1A19    BB 01 00                  MOV         BX,0x0001 
1A1C    B8 00 00                  MOV         AX,offset DataPack far Assets 
1A1F    8C D2                     MOV         DX,SS 
1A21    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
1A26    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1A29    89 56 F4                  MOV         word ptr -0xc[BP],DX 
1A2C    8C D2                     MOV         DX,SS 
1A2E    8D 46 C4                  LEA         AX,-0x3c[BP] 
1A31    E8 00 00                  CALL        int far BuildContextMenuRows( char const far * far * ) 
1A34    89 46 EE                  MOV         word ptr -0x12[BP],AX 
1A37    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
1A3C    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
1A3F    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
1A42    8B 3F                     MOV         DI,word ptr [BX] 
1A44    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
1A47    89 46 DC                  MOV         word ptr -0x24[BP],AX 
1A4A    89 56 DE                  MOV         word ptr -0x22[BP],DX 
1A4D    31 C0                     XOR         AX,AX 
1A4F    89 46 E0                  MOV         word ptr -0x20[BP],AX 
1A52    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
1A55    89 7E E4                  MOV         word ptr -0x1c[BP],DI 
1A58    89 4E E6                  MOV         word ptr -0x1a[BP],CX 
1A5B    89 46 E8                  MOV         word ptr -0x18[BP],AX 
1A5E    89 46 EA                  MOV         word ptr -0x16[BP],AX 
1A61    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
1A64    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
1A67    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
1A6A    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
1A6D    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1A72    C4 3F                     LES         DI,dword ptr [BX] 
1A74    89 D8                     MOV         AX,BX 
1A76    8C DA                     MOV         DX,DS 
1A78    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
1A7C    C5 5E DC                  LDS         BX,dword ptr -0x24[BP] 
1A7F    C4 7F 0A                  LES         DI,dword ptr 0xa[BX] 
1A82    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1A85    30 E4                     XOR         AH,AH 
1A87    50                        PUSH        AX 
1A88    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1A8B    FF B4 30 02               PUSH        word ptr 0x230[SI] 
1A8F    FF B4 2E 02               PUSH        word ptr 0x22e[SI] 
1A93    FF B4 2C 02               PUSH        word ptr 0x22c[SI] 
1A97    FF B4 2A 02               PUSH        word ptr 0x22a[SI] 
1A9B    8C D1                     MOV         CX,SS 
1A9D    8D 5E DC                  LEA         BX,-0x24[BP] 
1AA0    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
1AA3    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
1AA6    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
1AAA    C5 7E DC                  LDS         DI,dword ptr -0x24[BP] 
1AAD    8B 7D 0A                  MOV         DI,word ptr 0xa[DI] 
1AB0    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
1AB3    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1AB6    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1AB9    88 46 EC                  MOV         byte ptr -0x14[BP],AL 
1ABC    C6 46 ED 00               MOV         byte ptr -0x13[BP],0x00 
1AC0    FF 76 EC                  PUSH        word ptr -0x14[BP] 
1AC3    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1AC6    26 FF B4 2E 02            PUSH        word ptr ES:0x22e[SI] 
1ACB    26 FF B4 2C 02            PUSH        word ptr ES:0x22c[SI] 
1AD0    26 FF B4 2A 02            PUSH        word ptr ES:0x22a[SI] 
1AD5    8C D1                     MOV         CX,SS 
1AD7    8D 5E DC                  LEA         BX,-0x24[BP] 
1ADA    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
1ADD    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
1AE0    FF 5D 04                  CALL        dword ptr 0x4[DI] 
1AE3    C5 7E DC                  LDS         DI,dword ptr -0x24[BP] 
1AE6    8B 7D 0A                  MOV         DI,word ptr 0xa[DI] 
1AE9    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
1AEC    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1AEF    FF 76 EC                  PUSH        word ptr -0x14[BP] 
1AF2    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1AF5    26 FF B4 2E 02            PUSH        word ptr ES:0x22e[SI] 
1AFA    26 8B 84 2C 02            MOV         AX,word ptr ES:0x22c[SI] 
1AFF    26 03 84 30 02            ADD         AX,word ptr ES:0x230[SI] 
1B04    48                        DEC         AX 
1B05    50                        PUSH        AX 
1B06    26 FF B4 2A 02            PUSH        word ptr ES:0x22a[SI] 
1B0B    8C D1                     MOV         CX,SS 
1B0D    8D 5E DC                  LEA         BX,-0x24[BP] 
1B10    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
1B13    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
1B16    FF 5D 04                  CALL        dword ptr 0x4[DI] 
1B19    C5 7E DC                  LDS         DI,dword ptr -0x24[BP] 
1B1C    8B 7D 0A                  MOV         DI,word ptr 0xa[DI] 
1B1F    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
1B22    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1B25    FF 76 EC                  PUSH        word ptr -0x14[BP] 
1B28    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1B2B    26 8B 84 30 02            MOV         AX,word ptr ES:0x230[SI] 
1B30    48                        DEC         AX 
1B31    48                        DEC         AX 
1B32    50                        PUSH        AX 
1B33    26 8B 84 2C 02            MOV         AX,word ptr ES:0x22c[SI] 
1B38    40                        INC         AX 
1B39    50                        PUSH        AX 
1B3A    26 FF B4 2A 02            PUSH        word ptr ES:0x22a[SI] 
1B3F    8C D1                     MOV         CX,SS 
1B41    8D 5E DC                  LEA         BX,-0x24[BP] 
1B44    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
1B47    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
1B4A    FF 5D 08                  CALL        dword ptr 0x8[DI] 
1B4D    C5 7E DC                  LDS         DI,dword ptr -0x24[BP] 
1B50    8B 7D 0A                  MOV         DI,word ptr 0xa[DI] 
1B53    8B 5E DC                  MOV         BX,word ptr -0x24[BP] 
1B56    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1B59    FF 76 EC                  PUSH        word ptr -0x14[BP] 
1B5C    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1B5F    26 8B 84 30 02            MOV         AX,word ptr ES:0x230[SI] 
1B64    48                        DEC         AX 
1B65    48                        DEC         AX 
1B66    50                        PUSH        AX 
1B67    26 8B 84 2C 02            MOV         AX,word ptr ES:0x22c[SI] 
1B6C    40                        INC         AX 
1B6D    50                        PUSH        AX 
1B6E    26 8B 84 2A 02            MOV         AX,word ptr ES:0x22a[SI] 
1B73    26 03 84 2E 02            ADD         AX,word ptr ES:0x22e[SI] 
1B78    48                        DEC         AX 
1B79    50                        PUSH        AX 
1B7A    8C D1                     MOV         CX,SS 
1B7C    8D 5E DC                  LEA         BX,-0x24[BP] 
1B7F    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
1B82    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
1B85    FF 5D 08                  CALL        dword ptr 0x8[DI] 
1B88    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1B8B    8B 84 2C 02               MOV         AX,word ptr 0x22c[SI] 
1B8F    40                        INC         AX 
1B90    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1B93    C7 46 F6 00 00            MOV         word ptr -0xa[BP],0x0000 
1B98    EB 0F                     JMP         L$289 
1B9A                          L$288:
1B9A    C5 5E F2                  LDS         BX,dword ptr -0xe[BP] 
1B9D    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
1BA1    30 E4                     XOR         AH,AH 
1BA3    01 46 F8                  ADD         word ptr -0x8[BP],AX 
1BA6    FF 46 F6                  INC         word ptr -0xa[BP] 
1BA9                          L$289:
1BA9    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1BAC    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
1BAF    7C 03                     JL          L$290 
1BB1    E9 49 23                  JMP         L$538 
1BB4                          L$290:
1BB4    D1 E0                     SHL         AX,0x01 
1BB6    D1 E0                     SHL         AX,0x01 
1BB8    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1BBB    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1BBE    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1BC1    3B 84 32 02               CMP         AX,word ptr 0x232[SI] 
1BC5    75 7D                     JNE         L$292 
1BC7    C5 5E DC                  LDS         BX,dword ptr -0x24[BP] 
1BCA    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1BCD    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1BD0    30 E4                     XOR         AH,AH 
1BD2    50                        PUSH        AX 
1BD3    C4 5E F2                  LES         BX,dword ptr -0xe[BP] 
1BD6    26 8A 87 60 04            MOV         AL,byte ptr ES:0x460[BX] 
1BDB    50                        PUSH        AX 
1BDC    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1BDF    26 8B 84 2E 02            MOV         AX,word ptr ES:0x22e[SI] 
1BE4    48                        DEC         AX 
1BE5    48                        DEC         AX 
1BE6    50                        PUSH        AX 
1BE7    FF 76 F8                  PUSH        word ptr -0x8[BP] 
1BEA    26 8B 84 2A 02            MOV         AX,word ptr ES:0x22a[SI] 
1BEF    40                        INC         AX 
1BF0    50                        PUSH        AX 
1BF1    8C D1                     MOV         CX,SS 
1BF3    8D 5E DC                  LEA         BX,-0x24[BP] 
1BF6    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
1BF9    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
1BFC    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
1BFF    C5 5E DC                  LDS         BX,dword ptr -0x24[BP] 
1C02    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
1C05    89 46 EC                  MOV         word ptr -0x14[BP],AX 
1C08    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1C0B    31 C0                     XOR         AX,AX 
1C0D    50                        PUSH        AX 
1C0E    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1C11                          L$291:
1C11    50                        PUSH        AX 
1C12    FF 76 F8                  PUSH        word ptr -0x8[BP] 
1C15    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1C18    26 8B 84 2A 02            MOV         AX,word ptr ES:0x22a[SI] 
1C1D    05 03 00                  ADD         AX,0x0003 
1C20    50                        PUSH        AX 
1C21    8B 7E F0                  MOV         DI,word ptr -0x10[BP] 
1C24    FF 73 C6                  PUSH        word ptr -0x3a[BP+DI] 
1C27    FF 73 C4                  PUSH        word ptr -0x3c[BP+DI] 
1C2A    FF 76 F4                  PUSH        word ptr -0xc[BP] 
1C2D    FF 76 F2                  PUSH        word ptr -0xe[BP] 
1C30    8C D1                     MOV         CX,SS 
1C32    8D 5E DC                  LEA         BX,-0x24[BP] 
1C35    8B 46 DC                  MOV         AX,word ptr -0x24[BP] 
1C38    8B 56 DE                  MOV         DX,word ptr -0x22[BP] 
1C3B    8B 7E EC                  MOV         DI,word ptr -0x14[BP] 
1C3E    FF 5D 14                  CALL        dword ptr 0x14[DI] 
1C41    E9 56 FF                  JMP         L$288 
1C44                          L$292:
1C44    C5 5E DC                  LDS         BX,dword ptr -0x24[BP] 
1C47    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
1C4A    89 46 EC                  MOV         word ptr -0x14[BP],AX 
1C4D    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1C50    31 C0                     XOR         AX,AX 
1C52    50                        PUSH        AX 
1C53    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1C56    EB B9                     JMP         L$291 

Routine Size: 604 bytes,    Routine Base: Interface_TEXT + 19FC

1C58                          void far AppInterface::DrawContextMenuRow( int ):
1C58    51                        PUSH        CX 
1C59    56                        PUSH        SI 
1C5A    57                        PUSH        DI 
1C5B    55                        PUSH        BP 
1C5C    89 E5                     MOV         BP,SP 
1C5E    83 EC 3E                  SUB         SP,0x003e 
1C61    89 C6                     MOV         SI,AX 
1C63    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1C66    89 DF                     MOV         DI,BX 
1C68    8C D2                     MOV         DX,SS 
1C6A    8D 46 C2                  LEA         AX,-0x3e[BP] 
1C6D    E8 00 00                  CALL        int far BuildContextMenuRows( char const far * far * ) 
1C70    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1C73    80 BC 28 02 00            CMP         byte ptr 0x228[SI],0x00 
1C78    75 03                     JNE         L$294 
1C7A                          L$293:
1C7A    E9 9D 01                  JMP         L$297 
1C7D                          L$294:
1C7D    85 DB                     TEST        BX,BX 
1C7F    7C F9                     JL          L$293 
1C81    39 C3                     CMP         BX,AX 
1C83    7D F5                     JGE         L$293 
1C85    31 C9                     XOR         CX,CX 
1C87    BB 01 00                  MOV         BX,0x0001 
1C8A    B8 00 00                  MOV         AX,offset DataPack far Assets 
1C8D    8C D2                     MOV         DX,SS 
1C8F    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
1C94    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1C97    89 56 F8                  MOV         word ptr -0x8[BP],DX 
1C9A    8E DA                     MOV         DS,DX 
1C9C    89 C3                     MOV         BX,AX 
1C9E    8A 8F 60 04               MOV         CL,byte ptr 0x460[BX] 
1CA2    30 ED                     XOR         CH,CH 
1CA4    8D 45 01                  LEA         AX,0x1[DI] 
1CA7    F7 E9                     IMUL        CX 
1CA9    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1CAC    8B 9C 2C 02               MOV         BX,word ptr 0x22c[SI] 
1CB0    43                        INC         BX 
1CB1    89 DA                     MOV         DX,BX 
1CB3    01 C2                     ADD         DX,AX 
1CB5    89 56 EA                  MOV         word ptr -0x16[BP],DX 
1CB8    8B 84 2A 02               MOV         AX,word ptr 0x22a[SI] 
1CBC    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1CBF    8B 84 2E 02               MOV         AX,word ptr 0x22e[SI] 
1CC3    01 46 F0                  ADD         word ptr -0x10[BP],AX 
1CC6    89 F8                     MOV         AX,DI 
1CC8    F7 E9                     IMUL        CX 
1CCA    01 C3                     ADD         BX,AX 
1CCC    89 5E EE                  MOV         word ptr -0x12[BP],BX 
1CCF    8B 84 2A 02               MOV         AX,word ptr 0x22a[SI] 
1CD3    40                        INC         AX 
1CD4    89 46 EC                  MOV         word ptr -0x14[BP],AX 
1CD7    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
1CDC    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
1CDF    49                        DEC         CX 
1CE0    8B 57 04                  MOV         DX,word ptr 0x4[BX] 
1CE3    8B 47 06                  MOV         AX,word ptr 0x6[BX] 
1CE6    89 56 DA                  MOV         word ptr -0x26[BP],DX 
1CE9    89 46 DC                  MOV         word ptr -0x24[BP],AX 
1CEC    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
1CEF    89 46 DE                  MOV         word ptr -0x22[BP],AX 
1CF2    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1CF5    89 46 E0                  MOV         word ptr -0x20[BP],AX 
1CF8    89 4E E2                  MOV         word ptr -0x1e[BP],CX 
1CFB    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
1CFE    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
1D01    31 C0                     XOR         AX,AX 
1D03    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
1D06    89 46 E8                  MOV         word ptr -0x18[BP],AX 
1D09    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
1D0C    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
1D0F    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
1D12    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
1D15    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
1D18    8A 97 60 04               MOV         DL,byte ptr 0x460[BX] 
1D1C    30 F6                     XOR         DH,DH 
1D1E    89 F8                     MOV         AX,DI 
1D20    F7 EA                     IMUL        DX 
1D22    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1D25    8B 94 2C 02               MOV         DX,word ptr 0x22c[SI] 
1D29    42                        INC         DX 
1D2A    01 C2                     ADD         DX,AX 
1D2C    89 56 F2                  MOV         word ptr -0xe[BP],DX 
1D2F    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1D34    C4 0F                     LES         CX,dword ptr [BX] 
1D36    89 D8                     MOV         AX,BX 
1D38    8C DA                     MOV         DX,DS 
1D3A    89 CB                     MOV         BX,CX 
1D3C    26 FF 5F 0C               CALL        dword ptr ES:0xc[BX] 
1D40    89 FB                     MOV         BX,DI 
1D42    D1 E3                     SHL         BX,0x01 
1D44    D1 E3                     SHL         BX,0x01 
1D46    89 5E F4                  MOV         word ptr -0xc[BP],BX 
1D49    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1D4C    3B BC 32 02               CMP         DI,word ptr 0x232[SI] 
1D50    75 46                     JNE         L$295 
1D52    C5 5E DA                  LDS         BX,dword ptr -0x26[BP] 
1D55    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1D58    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1D5B    30 E4                     XOR         AH,AH 
1D5D    50                        PUSH        AX 
1D5E    C4 5E F6                  LES         BX,dword ptr -0xa[BP] 
1D61    26 8A 87 60 04            MOV         AL,byte ptr ES:0x460[BX] 
1D66    50                        PUSH        AX 
1D67    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1D6A    26 8B 84 2E 02            MOV         AX,word ptr ES:0x22e[SI] 
1D6F    48                        DEC         AX 
1D70    48                        DEC         AX 
1D71    50                        PUSH        AX 
1D72    FF 76 F2                  PUSH        word ptr -0xe[BP] 
1D75    26 8B 84 2A 02            MOV         AX,word ptr ES:0x22a[SI] 
1D7A    40                        INC         AX 
1D7B    50                        PUSH        AX 
1D7C    8C D1                     MOV         CX,SS 
1D7E    8D 5E DA                  LEA         BX,-0x26[BP] 
1D81    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
1D84    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
1D87    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
1D8A    C5 5E DA                  LDS         BX,dword ptr -0x26[BP] 
1D8D    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1D90    31 C0                     XOR         AX,AX 
1D92    50                        PUSH        AX 
1D93    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1D96    EB 46                     JMP         L$296 
1D98                          L$295:
1D98    C5 5E DA                  LDS         BX,dword ptr -0x26[BP] 
1D9B    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1D9E    8A 56 FC                  MOV         DL,byte ptr -0x4[BP] 
1DA1    30 F6                     XOR         DH,DH 
1DA3    52                        PUSH        DX 
1DA4    C4 5E F6                  LES         BX,dword ptr -0xa[BP] 
1DA7    26 8A 87 60 04            MOV         AL,byte ptr ES:0x460[BX] 
1DAC    30 E4                     XOR         AH,AH 
1DAE    50                        PUSH        AX 
1DAF    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1DB2    26 8B 84 2E 02            MOV         AX,word ptr ES:0x22e[SI] 
1DB7    48                        DEC         AX 
1DB8    48                        DEC         AX 
1DB9    50                        PUSH        AX 
1DBA    FF 76 F2                  PUSH        word ptr -0xe[BP] 
1DBD    26 8B 84 2A 02            MOV         AX,word ptr ES:0x22a[SI] 
1DC2    40                        INC         AX 
1DC3    50                        PUSH        AX 
1DC4    8C D1                     MOV         CX,SS 
1DC6    8D 5E DA                  LEA         BX,-0x26[BP] 
1DC9    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
1DCC    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
1DCF    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
1DD2    C5 5E DA                  LDS         BX,dword ptr -0x26[BP] 
1DD5    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1DD8    31 C0                     XOR         AX,AX 
1DDA    50                        PUSH        AX 
1DDB    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1DDE                          L$296:
1DDE    50                        PUSH        AX 
1DDF    FF 76 F2                  PUSH        word ptr -0xe[BP] 
1DE2    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
1DE5    26 8B 84 2A 02            MOV         AX,word ptr ES:0x22a[SI] 
1DEA    05 03 00                  ADD         AX,0x0003 
1DED    50                        PUSH        AX 
1DEE    8B 76 F4                  MOV         SI,word ptr -0xc[BP] 
1DF1    FF 72 C4                  PUSH        word ptr -0x3c[BP+SI] 
1DF4    FF 72 C2                  PUSH        word ptr -0x3e[BP+SI] 
1DF7    FF 76 F8                  PUSH        word ptr -0x8[BP] 
1DFA    FF 76 F6                  PUSH        word ptr -0xa[BP] 
1DFD    8C D1                     MOV         CX,SS 
1DFF    8D 5E DA                  LEA         BX,-0x26[BP] 
1E02    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
1E05    8B 56 DC                  MOV         DX,word ptr -0x24[BP] 
1E08    FF 5D 14                  CALL        dword ptr 0x14[DI] 
1E0B    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1E10    C4 37                     LES         SI,dword ptr [BX] 
1E12    89 D8                     MOV         AX,BX 
1E14    8C DA                     MOV         DX,DS 
1E16    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
1E1A                          L$297:
1E1A    89 EC                     MOV         SP,BP 
1E1C    5D                        POP         BP 
1E1D    5F                        POP         DI 
1E1E    5E                        POP         SI 
1E1F    59                        POP         CX 
1E20    CB                        RETF        

Routine Size: 457 bytes,    Routine Base: Interface_TEXT + 1C58

1E21                          int far AppInterface::PickContextMenuAction( int, int ):
1E21    56                        PUSH        SI 
1E22    57                        PUSH        DI 
1E23    55                        PUSH        BP 
1E24    89 E5                     MOV         BP,SP 
1E26    50                        PUSH        AX 
1E27    89 C6                     MOV         SI,AX 
1E29    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1E2C    89 CF                     MOV         DI,CX 
1E2E    8E DA                     MOV         DS,DX 
1E30    80 BC 28 02 00            CMP         byte ptr 0x228[SI],0x00 
1E35    74 5D                     JE          L$298 
1E37    3B 9C 2A 02               CMP         BX,word ptr 0x22a[SI] 
1E3B    7C 57                     JL          L$298 
1E3D    3B 8C 2C 02               CMP         CX,word ptr 0x22c[SI] 
1E41    7C 51                     JL          L$298 
1E43    8B 84 2A 02               MOV         AX,word ptr 0x22a[SI] 
1E47    03 84 2E 02               ADD         AX,word ptr 0x22e[SI] 
1E4B    39 C3                     CMP         BX,AX 
1E4D    7D 45                     JGE         L$298 
1E4F    8B 84 2C 02               MOV         AX,word ptr 0x22c[SI] 
1E53    03 84 30 02               ADD         AX,word ptr 0x230[SI] 
1E57    39 C1                     CMP         CX,AX 
1E59    7D 39                     JGE         L$298 
1E5B    31 C9                     XOR         CX,CX 
1E5D    BB 01 00                  MOV         BX,0x0001 
1E60    B8 00 00                  MOV         AX,offset DataPack far Assets 
1E63    8C D2                     MOV         DX,SS 
1E65    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
1E6A    89 C3                     MOV         BX,AX 
1E6C    8E DA                     MOV         DS,DX 
1E6E    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
1E71    89 F8                     MOV         AX,DI 
1E73    26 2B 84 2C 02            SUB         AX,word ptr ES:0x22c[SI] 
1E78    8A 9F 60 04               MOV         BL,byte ptr 0x460[BX] 
1E7C    30 FF                     XOR         BH,BH 
1E7E    48                        DEC         AX 
1E7F    99                        CWD         
1E80    F7 FB                     IDIV        BX 
1E82    89 C3                     MOV         BX,AX 
1E84    85 C0                     TEST        AX,AX 
1E86    7C 0C                     JL          L$298 
1E88    E8 00 00                  CALL        int far GetContextMenuActionCount() 
1E8B    39 C3                     CMP         BX,AX 
1E8D    7D 05                     JGE         L$298 
1E8F    89 D8                     MOV         AX,BX 
1E91    E9 16 10                  JMP         L$493 
1E94                          L$298:
1E94    B8 FF FF                  MOV         AX,0xffff 
1E97    E9 10 10                  JMP         L$493 

Routine Size: 121 bytes,    Routine Base: Interface_TEXT + 1E21

1E9A                          bool far AppInterface::HandleContextMenuKey( short unsigned ):
1E9A    51                        PUSH        CX 
1E9B    56                        PUSH        SI 
1E9C    89 C6                     MOV         SI,AX 
1E9E    89 D1                     MOV         CX,DX 
1EA0    89 D8                     MOV         AX,BX 
1EA2    83 FB 20                  CMP         BX,0x0020 
1EA5    72 58                     JB          L$303 
1EA7    76 58                     JBE         L$304 
1EA9    81 FB 00 4B               CMP         BX,0x4b00 
1EAD    72 54                     JB          L$305 
1EAF    76 18                     JBE         L$300 
1EB1    81 FB 00 50               CMP         BX,0x5000 
1EB5    74 4E                     JE          L$306 
1EB7    81 FB 00 4D               CMP         BX,0x4d00 
1EBB    E9 8F 00                  JMP         L$311 
1EBE                          L$299:
1EBE    BB 01 00                  MOV         BX,0x0001 
1EC1    89 F0                     MOV         AX,SI 
1EC3    0E                        PUSH        CS 
1EC4    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
1EC7    EB 31                     JMP         L$302 
1EC9                          L$300:
1EC9    8E D9                     MOV         DS,CX 
1ECB    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1ECF    8D 47 FF                  LEA         AX,-0x1[BX] 
1ED2    89 84 32 02               MOV         word ptr 0x232[SI],AX 
1ED6    85 C0                     TEST        AX,AX 
1ED8    7D 0A                     JGE         L$301 
1EDA    E8 00 00                  CALL        int far GetContextMenuActionCount() 
1EDD    48                        DEC         AX 
1EDE    8E D9                     MOV         DS,CX 
1EE0    89 84 32 02               MOV         word ptr 0x232[SI],AX 
1EE4                          L$301:
1EE4    89 F0                     MOV         AX,SI 
1EE6    89 CA                     MOV         DX,CX 
1EE8    0E                        PUSH        CS 
1EE9    E8 00 00                  CALL        void far AppInterface::DrawContextMenuRow( int ) 
1EEC    8E D9                     MOV         DS,CX 
1EEE    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1EF2    89 F0                     MOV         AX,SI 
1EF4    89 CA                     MOV         DX,CX 
1EF6    0E                        PUSH        CS 
1EF7    E8 00 00                  CALL        void far AppInterface::DrawContextMenuRow( int ) 
1EFA                          L$302:
1EFA    B0 01                     MOV         AL,0x01 
1EFC    5E                        POP         SI 
1EFD    59                        POP         CX 
1EFE    CB                        RETF        
1EFF                          L$303:
1EFF    EB 3C                     JMP         L$309 
1F01                          L$304:
1F01    EB 22                     JMP         L$307 
1F03                          L$305:
1F03    EB 30                     JMP         L$308 
1F05                          L$306:
1F05    8E D9                     MOV         DS,CX 
1F07    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1F0B    8D 47 01                  LEA         AX,0x1[BX] 
1F0E    89 84 32 02               MOV         word ptr 0x232[SI],AX 
1F12    E8 00 00                  CALL        int far GetContextMenuActionCount() 
1F15    8E D9                     MOV         DS,CX 
1F17    3B 84 32 02               CMP         AX,word ptr 0x232[SI] 
1F1B    7F C7                     JG          L$301 
1F1D    C7 84 32 02 00 00         MOV         word ptr 0x232[SI],0x0000 
1F23    EB BF                     JMP         L$301 
1F25                          L$307:
1F25    8E D9                     MOV         DS,CX 
1F27    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1F2B    89 F0                     MOV         AX,SI 
1F2D    89 CA                     MOV         DX,CX 
1F2F    0E                        PUSH        CS 
1F30    E8 00 00                  CALL        void far AppInterface::ExecuteContextMenuAction( int ) 
1F33    EB C5                     JMP         L$302 
1F35                          L$308:
1F35    81 FB 00 48               CMP         BX,0x4800 
1F39    74 8E                     JE          L$300 
1F3B    EB 12                     JMP         L$312 
1F3D                          L$309:
1F3D    83 FB 1B                  CMP         BX,0x001b 
1F40    75 03                     JNE         L$310 
1F42    E9 79 FF                  JMP         L$299 
1F45                          L$310:
1F45    83 FB 0D                  CMP         BX,0x000d 
1F48    74 DB                     JE          L$307 
1F4A    83 FB 09                  CMP         BX,0x0009 
1F4D                          L$311:
1F4D    74 B6                     JE          L$306 
1F4F                          L$312:
1F4F    30 C0                     XOR         AL,AL 
1F51    5E                        POP         SI 
1F52    59                        POP         CX 
1F53    CB                        RETF        

Routine Size: 186 bytes,    Routine Base: Interface_TEXT + 1E9A

1F54                          void far AppInterface::UpdateContextMenu( int, int, int ):
1F54    56                        PUSH        SI 
1F55    57                        PUSH        DI 
1F56    55                        PUSH        BP 
1F57    89 E5                     MOV         BP,SP 
1F59    83 EC 08                  SUB         SP,0x0008 
1F5C    89 C6                     MOV         SI,AX 
1F5E    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1F61    F6 46 0A 02               TEST        byte ptr 0xa[BP],0x02 
1F65    74 1D                     JE          L$313 
1F67    8E DA                     MOV         DS,DX 
1F69    F6 84 20 02 02            TEST        byte ptr 0x220[SI],0x02 
1F6E    75 14                     JNE         L$313 
1F70    BB 01 00                  MOV         BX,0x0001 
1F73    0E                        PUSH        CS 
1F74    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
1F77    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1F7A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1F7D    89 84 20 02               MOV         word ptr 0x220[SI],AX 
1F81    E9 B1 00                  JMP         L$317 
1F84                          L$313:
1F84    89 F0                     MOV         AX,SI 
1F86    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1F89    0E                        PUSH        CS 
1F8A    E8 00 00                  CALL        int far AppInterface::PickContextMenuAction( int, int ) 
1F8D    85 C0                     TEST        AX,AX 
1F8F    7C 28                     JL          L$314 
1F91    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1F94    3B 84 32 02               CMP         AX,word ptr 0x232[SI] 
1F98    74 1F                     JE          L$314 
1F9A    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1F9E    89 84 32 02               MOV         word ptr 0x232[SI],AX 
1FA2    89 F0                     MOV         AX,SI 
1FA4    8C DA                     MOV         DX,DS 
1FA6    0E                        PUSH        CS 
1FA7    E8 00 00                  CALL        void far AppInterface::DrawContextMenuRow( int ) 
1FAA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1FAD    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1FB1    89 F0                     MOV         AX,SI 
1FB3    8C DA                     MOV         DX,DS 
1FB5    0E                        PUSH        CS 
1FB6    E8 00 00                  CALL        void far AppInterface::DrawContextMenuRow( int ) 
1FB9                          L$314:
1FB9    36 C5 3E 00 00            LDS         DI,dword ptr SS:InputDriver far * far Platform::input 
1FBE    8B 1D                     MOV         BX,word ptr [DI] 
1FC0    89 5E FA                  MOV         word ptr -0x6[BP],BX 
1FC3    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
1FC6    8D 5E F8                  LEA         BX,-0x8[BP] 
1FC9    16                        PUSH        SS 
1FCA    53                        PUSH        BX 
1FCB    8C D1                     MOV         CX,SS 
1FCD    8D 5E FC                  LEA         BX,-0x4[BP] 
1FD0    89 F8                     MOV         AX,DI 
1FD2    8C DA                     MOV         DX,DS 
1FD4    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
1FD7    26 FF 5D 20               CALL        dword ptr ES:0x20[DI] 
1FDB    84 C0                     TEST        AL,AL 
1FDD    74 2E                     JE          L$316 
1FDF    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
1FE2    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
1FE5    89 F0                     MOV         AX,SI 
1FE7    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1FEA    0E                        PUSH        CS 
1FEB    E8 00 00                  CALL        int far AppInterface::PickContextMenuAction( int, int ) 
1FEE    85 C0                     TEST        AX,AX 
1FF0    7C 0D                     JL          L$315 
1FF2    89 C3                     MOV         BX,AX 
1FF4    89 F0                     MOV         AX,SI 
1FF6    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1FF9    0E                        PUSH        CS 
1FFA    E8 00 00                  CALL        void far AppInterface::ExecuteContextMenuAction( int ) 
1FFD    EB 36                     JMP         L$317 
1FFF                          L$315:
1FFF    BB 01 00                  MOV         BX,0x0001 
2002    89 F0                     MOV         AX,SI 
2004    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2007    0E                        PUSH        CS 
2008    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
200B    EB 28                     JMP         L$317 
200D                          L$316:
200D    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
2012    C4 3F                     LES         DI,dword ptr [BX] 
2014    89 D8                     MOV         AX,BX 
2016    8C DA                     MOV         DX,DS 
2018    26 FF 5D 2C               CALL        dword ptr ES:0x2c[DI] 
201C    89 C3                     MOV         BX,AX 
201E    85 C0                     TEST        AX,AX 
2020    74 13                     JE          L$317 
2022    89 F0                     MOV         AX,SI 
2024    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2027    0E                        PUSH        CS 
2028    E8 00 00                  CALL        bool far AppInterface::HandleContextMenuKey( short unsigned ) 
202B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
202E    80 BC 28 02 00            CMP         byte ptr 0x228[SI],0x00 
2033    75 D8                     JNE         L$316 
2035                          L$317:
2035    89 EC                     MOV         SP,BP 
2037    5D                        POP         BP 
2038    5F                        POP         DI 
2039    E9 8C F3                  JMP         L$232 
203C                          L$318:
203C    B4 20                                           DW	offset L$321
203E    C9 20                                           DW	offset L$322
2040    DE 20                                           DW	offset L$323
2042    48 2A                                           DW	offset L$453
2044    B7 2A                                           DW	offset L$460
2046    18 2B                                           DW	offset L$467

Routine Size: 244 bytes,    Routine Base: Interface_TEXT + 1F54

2048                          void far AppInterface::ExecuteContextMenuAction( int ):
2048    51                        PUSH        CX 
2049    56                        PUSH        SI 
204A    57                        PUSH        DI 
204B    55                        PUSH        BP 
204C    89 E5                     MOV         BP,SP 
204E    83 EC 62                  SUB         SP,0x0062 
2051    50                        PUSH        AX 
2052    52                        PUSH        DX 
2053    89 DF                     MOV         DI,BX 
2055    8E DA                     MOV         DS,DX 
2057    89 C3                     MOV         BX,AX 
2059    8B B7 34 02               MOV         SI,word ptr 0x234[BX] 
205D    8B 87 36 02               MOV         AX,word ptr 0x236[BX] 
2061    89 46 D8                  MOV         word ptr -0x28[BP],AX 
2064    B8 18 00                  MOV         AX,0x0018 
2067    50                        PUSH        AX 
2068    81 C3 38 02               ADD         BX,0x0238 
206C    89 D1                     MOV         CX,DX 
206E    8C D2                     MOV         DX,SS 
2070    8D 46 9E                  LEA         AX,-0x62[BP] 
2073    9A 00 00 00 00            CALL        strncpy_ 
2078    C6 46 B5 00               MOV         byte ptr -0x4b[BP],0x00 
207C    8D 56 9E                  LEA         DX,-0x62[BP] 
207F    16                        PUSH        SS 
2080    52                        PUSH        DX 
2081    FF 76 D8                  PUSH        word ptr -0x28[BP] 
2084    56                        PUSH        SI 
2085    57                        PUSH        DI 
2086    B8 00 00                  MOV         AX,Interface_DATA2 
2089    50                        PUSH        AX 
208A    B8 A6 02                  MOV         AX,offset L$593 
208D    50                        PUSH        AX 
208E    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
2093    83 C4 0E                  ADD         SP,0x000e 
2096    BB 01 00                  MOV         BX,0x0001 
2099    8B 46 9C                  MOV         AX,word ptr -0x64[BP] 
209C    8B 56 9A                  MOV         DX,word ptr -0x66[BP] 
209F    0E                        PUSH        CS 
20A0    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
20A3    83 FF 05                  CMP         DI,0x0005 
20A6    76 03                     JBE         L$320 
20A8                          L$319:
20A8    E9 6F FD                  JMP         L$297 
20AB                          L$320:
20AB    89 FB                     MOV         BX,DI 
20AD    D1 E3                     SHL         BX,0x01 
20AF    2E FF A7 3C 20            JMP         word ptr CS:L$318[BX] 
20B4                          L$321:
20B4    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
20B7    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
20BA    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
20BE    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
20C2    9A 00 00 00 00            CALL        void far App::PreviousPage() 
20C7    EB DF                     JMP         L$319 
20C9                          L$322:
20C9    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
20CC    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
20CF    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
20D3    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
20D7    9A 00 00 00 00            CALL        void far App::NextPage() 
20DC    EB CA                     JMP         L$319 
20DE                          L$323:
20DE    8B 46 D8                  MOV         AX,word ptr -0x28[BP] 
20E1    85 C0                     TEST        AX,AX 
20E3    75 07                     JNE         L$325 
20E5    85 F6                     TEST        SI,SI 
20E7    75 03                     JNE         L$325 
20E9                          L$324:
20E9    E9 FD 08                  JMP         L$451 
20EC                          L$325:
20EC    8E D8                     MOV         DS,AX 
20EE    8A 44 02                  MOV         AL,byte ptr 0x2[SI] 
20F1    24 7F                     AND         AL,0x7f 
20F3    34 C0                     XOR         AL,0xc0 
20F5    04 40                     ADD         AL,0x40 
20F7    3C 06                     CMP         AL,0x06 
20F9    75 EE                     JNE         L$324 
20FB    83 C6 14                  ADD         SI,0x0014 
20FE    B8 0E 00                  MOV         AX,0x000e 
2101    50                        PUSH        AX 
2102    BB AA 00                  MOV         BX,offset L$549 
2105    B9 00 00                  MOV         CX,Interface_DATA2 
2108    89 F0                     MOV         AX,SI 
210A    8C DA                     MOV         DX,DS 
210C    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
2111    85 D2                     TEST        DX,DX 
2113    75 04                     JNE         L$326 
2115    85 C0                     TEST        AX,AX 
2117    74 D0                     JE          L$324 
2119                          L$326:
2119    B8 0E 00                  MOV         AX,0x000e 
211C    50                        PUSH        AX 
211D    BB AA 00                  MOV         BX,offset L$549 
2120    B9 00 00                  MOV         CX,Interface_DATA2 
2123    89 F0                     MOV         AX,SI 
2125    8B 56 D8                  MOV         DX,word ptr -0x28[BP] 
2128    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
212D    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
2130    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
2133    8B BF 14 02               MOV         DI,word ptr 0x214[BX] 
2137    8B 9F 16 02               MOV         BX,word ptr 0x216[BX] 
213B    83 C7 42                  ADD         DI,0x0042 
213E    89 5E FE                  MOV         word ptr -0x2[BP],BX 
2141    89 C6                     MOV         SI,AX 
2143    89 56 D6                  MOV         word ptr -0x2a[BP],DX 
2146    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
214C    75 0C                     JNE         L$327 
214E    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
2154    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
215A                          L$327:
215A    BB C5 00                  MOV         BX,offset L$550 
215D    B9 00 00                  MOV         CX,Interface_DATA2 
2160    89 F0                     MOV         AX,SI 
2162    8B 56 D6                  MOV         DX,word ptr -0x2a[BP] 
2165    9A 00 00 00 00            CALL        strstr_ 
216A    89 C1                     MOV         CX,AX 
216C    85 D2                     TEST        DX,DX 
216E    75 04                     JNE         L$328 
2170    85 C0                     TEST        AX,AX 
2172    74 64                     JE          L$335 
2174                          L$328:
2174    BB 3F 00                  MOV         BX,0x003f 
2177    89 F0                     MOV         AX,SI 
2179    8B 56 D6                  MOV         DX,word ptr -0x2a[BP] 
217C    9A 00 00 00 00            CALL        strchr_ 
2181    85 D2                     TEST        DX,DX 
2183    75 04                     JNE         L$329 
2185    85 C0                     TEST        AX,AX 
2187    74 04                     JE          L$330 
2189                          L$329:
2189    39 C1                     CMP         CX,AX 
218B    73 4B                     JAE         L$335 
218D                          L$330:
218D    89 F3                     MOV         BX,SI 
218F    8B 4E D6                  MOV         CX,word ptr -0x2a[BP] 
2192    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2195    8C D2                     MOV         DX,SS 
2197    9A 00 00 00 00            CALL        strcpy_ 
219C    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
219F    16                        PUSH        SS 
21A0    1F                        POP         DS 
21A1    EB 01                     JMP         L$332 
21A3                          L$331:
21A3    43                        INC         BX 
21A4                          L$332:
21A4    8A 07                     MOV         AL,byte ptr [BX] 
21A6    84 C0                     TEST        AL,AL 
21A8    74 09                     JE          L$333 
21AA    3C 5C                     CMP         AL,0x5c 
21AC    75 F5                     JNE         L$331 
21AE    C6 07 2F                  MOV         byte ptr [BX],0x2f 
21B1    EB F0                     JMP         L$331 
21B3                          L$333:
21B3    BB C9 00                  MOV         BX,offset L$551 
21B6    B9 00 00                  MOV         CX,Interface_DATA2 
21B9    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
21BC    8C D2                     MOV         DX,SS 
21BE    9A 00 00 00 00            CALL        strstr_ 
21C3    85 D2                     TEST        DX,DX 
21C5    75 04                     JNE         L$334 
21C7    85 C0                     TEST        AX,AX 
21C9    74 10                     JE          L$336 
21CB                          L$334:
21CB    89 C3                     MOV         BX,AX 
21CD    43                        INC         BX 
21CE    43                        INC         BX 
21CF    89 D1                     MOV         CX,DX 
21D1    9A 00 00 00 00            CALL        strcpy_ 
21D6    EB DB                     JMP         L$333 
21D8                          L$335:
21D8    E9 51 01                  JMP         L$354 
21DB                          L$336:
21DB    BB CD 00                  MOV         BX,offset L$552 
21DE    B9 00 00                  MOV         CX,Interface_DATA2 
21E1    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
21E4    8C D2                     MOV         DX,SS 
21E6    9A 00 00 00 00            CALL        strstr_ 
21EB    89 46 CE                  MOV         word ptr -0x32[BP],AX 
21EE    89 D7                     MOV         DI,DX 
21F0    BB D2 00                  MOV         BX,offset L$553 
21F3    B9 00 00                  MOV         CX,Interface_DATA2 
21F6    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
21F9    8C D2                     MOV         DX,SS 
21FB    9A 00 00 00 00            CALL        strstr_ 
2200    89 C6                     MOV         SI,AX 
2202    89 46 EA                  MOV         word ptr -0x16[BP],AX 
2205    85 D2                     TEST        DX,DX 
2207    75 04                     JNE         L$337 
2209    85 C0                     TEST        AX,AX 
220B    74 06                     JE          L$338 
220D                          L$337:
220D    83 C6 03                  ADD         SI,0x0003 
2210    89 76 EA                  MOV         word ptr -0x16[BP],SI 
2213                          L$338:
2213    85 FF                     TEST        DI,DI 
2215    75 06                     JNE         L$339 
2217    83 7E CE 00               CMP         word ptr -0x32[BP],0x0000 
221B    74 24                     JE          L$341 
221D                          L$339:
221D    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
2220    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2223    76 1C                     JBE         L$341 
2225    89 7E F2                  MOV         word ptr -0xe[BP],DI 
2228    89 C6                     MOV         SI,AX 
222A    4E                        DEC         SI 
222B    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
222E                          L$340:
222E    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2232    76 0F                     JBE         L$342 
2234    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2237    74 0A                     JE          L$342 
2239    3B 76 EA                  CMP         SI,word ptr -0x16[BP] 
223C    76 05                     JBE         L$342 
223E    4E                        DEC         SI 
223F    EB ED                     JMP         L$340 
2241                          L$341:
2241    EB 6A                     JMP         L$346 
2243                          L$342:
2243    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
2246    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2249    75 06                     JNE         L$343 
224B    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
224F    77 33                     JA          L$345 
2251                          L$343:
2251    85 FF                     TEST        DI,DI 
2253    75 06                     JNE         L$344 
2255    83 7E CE 00               CMP         word ptr -0x32[BP],0x0000 
2259    74 52                     JE          L$346 
225B                          L$344:
225B    8B 5E CE                  MOV         BX,word ptr -0x32[BP] 
225E    83 C3 03                  ADD         BX,0x0003 
2261    89 F9                     MOV         CX,DI 
2263    8B 46 CE                  MOV         AX,word ptr -0x32[BP] 
2266    89 FA                     MOV         DX,DI 
2268    9A 00 00 00 00            CALL        strcpy_ 
226D    BB DB 00                  MOV         BX,offset L$555 
2270    B9 00 00                  MOV         CX,Interface_DATA2 
2273    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2276    8C D2                     MOV         DX,SS 
2278    9A 00 00 00 00            CALL        strstr_ 
227D    89 46 CE                  MOV         word ptr -0x32[BP],AX 
2280    89 D7                     MOV         DI,DX 
2282    EB CD                     JMP         L$343 
2284                          L$345:
2284    8B 5E CE                  MOV         BX,word ptr -0x32[BP] 
2287    83 C3 03                  ADD         BX,0x0003 
228A    89 F9                     MOV         CX,DI 
228C    89 F0                     MOV         AX,SI 
228E    8C DA                     MOV         DX,DS 
2290    9A 00 00 00 00            CALL        strcpy_ 
2295    BB D6 00                  MOV         BX,offset L$554 
2298    B9 00 00                  MOV         CX,Interface_DATA2 
229B    89 F0                     MOV         AX,SI 
229D    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
22A0    9A 00 00 00 00            CALL        strstr_ 
22A5    89 46 CE                  MOV         word ptr -0x32[BP],AX 
22A8    89 D7                     MOV         DI,DX 
22AA    E9 66 FF                  JMP         L$338 
22AD                          L$346:
22AD    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
22B0    8C 56 F6                  MOV         word ptr -0xa[BP],SS 
22B3    16                        PUSH        SS 
22B4    07                        POP         ES 
22B5    EB 01                     JMP         L$348 
22B7                          L$347:
22B7    43                        INC         BX 
22B8                          L$348:
22B8    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
22BB    80 3F 00                  CMP         byte ptr [BX],0x00 
22BE    74 49                     JE          L$352 
22C0    89 5E E2                  MOV         word ptr -0x1e[BP],BX 
22C3    8C D9                     MOV         CX,DS 
22C5    8D 7E BC                  LEA         DI,-0x44[BP] 
22C8    16                        PUSH        SS 
22C9    1F                        POP         DS 
22CA    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
22CD    A5                        MOVSW       
22CE    A5                        MOVSW       
22CF    A4                        MOVSB       
22D0    8E D9                     MOV         DS,CX 
22D2    80 3F 26                  CMP         byte ptr [BX],0x26 
22D5    75 E0                     JNE         L$347 
22D7    31 F6                     XOR         SI,SI 
22D9    8E D9                     MOV         DS,CX 
22DB    EB 0F                     JMP         L$351 
22DD                          L$349:
22DD    30 E4                     XOR         AH,AH 
22DF    89 C2                     MOV         DX,AX 
22E1                          L$350:
22E1    3A 52 BC                  CMP         DL,byte ptr -0x44[BP+SI] 
22E4    75 D1                     JNE         L$347 
22E6    46                        INC         SI 
22E7    83 FE 04                  CMP         SI,0x0004 
22EA    7D 20                     JGE         L$353 
22EC                          L$351:
22EC    8B 7E E2                  MOV         DI,word ptr -0x1e[BP] 
22EF    01 F7                     ADD         DI,SI 
22F1    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
22F4    84 C0                     TEST        AL,AL 
22F6    74 BF                     JE          L$347 
22F8    3C 41                     CMP         AL,0x41 
22FA    72 E1                     JB          L$349 
22FC    3C 5A                     CMP         AL,0x5a 
22FE    77 DD                     JA          L$349 
2300    30 E4                     XOR         AH,AH 
2302    89 C2                     MOV         DX,AX 
2304    83 C2 20                  ADD         DX,0x0020 
2307    EB D8                     JMP         L$350 
2309                          L$352:
2309    E9 AC 06                  JMP         L$449 
230C                          L$353:
230C    8D 4F 05                  LEA         CX,0x5[BX] 
230F    89 C8                     MOV         AX,CX 
2311    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
2314    9A 00 00 00 00            CALL        strlen_ 
2319    40                        INC         AX 
231A    50                        PUSH        AX 
231B    8D 47 01                  LEA         AX,0x1[BX] 
231E    89 CB                     MOV         BX,CX 
2320    8B 4E F6                  MOV         CX,word ptr -0xa[BP] 
2323    89 CA                     MOV         DX,CX 
2325    9A 00 00 00 00            CALL        memmove_ 
232A    EB 81                     JMP         L$346 
232C                          L$354:
232C    BB E0 00                  MOV         BX,offset L$556 
232F    B9 00 00                  MOV         CX,Interface_DATA2 
2332    89 F0                     MOV         AX,SI 
2334    8B 56 D6                  MOV         DX,word ptr -0x2a[BP] 
2337    9A 00 00 00 00            CALL        strstr_ 
233C    3B 56 D6                  CMP         DX,word ptr -0x2a[BP] 
233F    75 5F                     JNE         L$359 
2341    39 F0                     CMP         AX,SI 
2343    75 5B                     JNE         L$359 
2345    BB E3 00                  MOV         BX,offset L$557 
2348    B9 00 00                  MOV         CX,Interface_DATA2 
234B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
234E    8C D2                     MOV         DX,SS 
2350    9A 00 00 00 00            CALL        strcpy_ 
2355    89 F3                     MOV         BX,SI 
2357    8B 4E D6                  MOV         CX,word ptr -0x2a[BP] 
235A    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
235D    8C D2                     MOV         DX,SS 
235F    9A 00 00 00 00            CALL        strcpy_ 
2364    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2367    16                        PUSH        SS 
2368    1F                        POP         DS 
2369    EB 01                     JMP         L$356 
236B                          L$355:
236B    43                        INC         BX 
236C                          L$356:
236C    8A 07                     MOV         AL,byte ptr [BX] 
236E    84 C0                     TEST        AL,AL 
2370    74 09                     JE          L$357 
2372    3C 5C                     CMP         AL,0x5c 
2374    75 F5                     JNE         L$355 
2376    C6 07 2F                  MOV         byte ptr [BX],0x2f 
2379    EB F0                     JMP         L$355 
237B                          L$357:
237B    BB C9 00                  MOV         BX,offset L$551 
237E    B9 00 00                  MOV         CX,Interface_DATA2 
2381    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2384    8C D2                     MOV         DX,SS 
2386    9A 00 00 00 00            CALL        strstr_ 
238B    85 D2                     TEST        DX,DX 
238D    75 04                     JNE         L$358 
238F    85 C0                     TEST        AX,AX 
2391    74 10                     JE          L$360 
2393                          L$358:
2393    89 C3                     MOV         BX,AX 
2395    43                        INC         BX 
2396    43                        INC         BX 
2397    89 D1                     MOV         CX,DX 
2399    9A 00 00 00 00            CALL        strcpy_ 
239E    EB DB                     JMP         L$357 
23A0                          L$359:
23A0    E9 54 01                  JMP         L$378 
23A3                          L$360:
23A3    BB CD 00                  MOV         BX,offset L$552 
23A6    B9 00 00                  MOV         CX,Interface_DATA2 
23A9    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
23AC    8C D2                     MOV         DX,SS 
23AE    9A 00 00 00 00            CALL        strstr_ 
23B3    89 46 D0                  MOV         word ptr -0x30[BP],AX 
23B6    89 D7                     MOV         DI,DX 
23B8    BB D2 00                  MOV         BX,offset L$553 
23BB    B9 00 00                  MOV         CX,Interface_DATA2 
23BE    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
23C1    8C D2                     MOV         DX,SS 
23C3    9A 00 00 00 00            CALL        strstr_ 
23C8    89 C1                     MOV         CX,AX 
23CA    89 46 E8                  MOV         word ptr -0x18[BP],AX 
23CD    85 D2                     TEST        DX,DX 
23CF    75 04                     JNE         L$361 
23D1    85 C0                     TEST        AX,AX 
23D3    74 06                     JE          L$362 
23D5                          L$361:
23D5    83 C1 03                  ADD         CX,0x0003 
23D8    89 4E E8                  MOV         word ptr -0x18[BP],CX 
23DB                          L$362:
23DB    85 FF                     TEST        DI,DI 
23DD    75 06                     JNE         L$363 
23DF    83 7E D0 00               CMP         word ptr -0x30[BP],0x0000 
23E3    74 24                     JE          L$365 
23E5                          L$363:
23E5    8B 46 D0                  MOV         AX,word ptr -0x30[BP] 
23E8    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
23EB    76 1C                     JBE         L$365 
23ED    89 7E F0                  MOV         word ptr -0x10[BP],DI 
23F0    89 C6                     MOV         SI,AX 
23F2    4E                        DEC         SI 
23F3    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
23F6                          L$364:
23F6    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
23FA    76 0F                     JBE         L$366 
23FC    80 3C 2F                  CMP         byte ptr [SI],0x2f 
23FF    74 0A                     JE          L$366 
2401    3B 76 E8                  CMP         SI,word ptr -0x18[BP] 
2404    76 05                     JBE         L$366 
2406    4E                        DEC         SI 
2407    EB ED                     JMP         L$364 
2409                          L$365:
2409    EB 6A                     JMP         L$370 
240B                          L$366:
240B    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
240E    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2411    75 06                     JNE         L$367 
2413    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2417    77 33                     JA          L$369 
2419                          L$367:
2419    85 FF                     TEST        DI,DI 
241B    75 06                     JNE         L$368 
241D    83 7E D0 00               CMP         word ptr -0x30[BP],0x0000 
2421    74 52                     JE          L$370 
2423                          L$368:
2423    8B 5E D0                  MOV         BX,word ptr -0x30[BP] 
2426    83 C3 03                  ADD         BX,0x0003 
2429    89 F9                     MOV         CX,DI 
242B    8B 46 D0                  MOV         AX,word ptr -0x30[BP] 
242E    89 FA                     MOV         DX,DI 
2430    9A 00 00 00 00            CALL        strcpy_ 
2435    BB DB 00                  MOV         BX,offset L$555 
2438    B9 00 00                  MOV         CX,Interface_DATA2 
243B    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
243E    8C D2                     MOV         DX,SS 
2440    9A 00 00 00 00            CALL        strstr_ 
2445    89 46 D0                  MOV         word ptr -0x30[BP],AX 
2448    89 D7                     MOV         DI,DX 
244A    EB CD                     JMP         L$367 
244C                          L$369:
244C    8B 5E D0                  MOV         BX,word ptr -0x30[BP] 
244F    83 C3 03                  ADD         BX,0x0003 
2452    89 F9                     MOV         CX,DI 
2454    89 F0                     MOV         AX,SI 
2456    8C DA                     MOV         DX,DS 
2458    9A 00 00 00 00            CALL        strcpy_ 
245D    BB D6 00                  MOV         BX,offset L$554 
2460    B9 00 00                  MOV         CX,Interface_DATA2 
2463    89 F0                     MOV         AX,SI 
2465    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
2468    9A 00 00 00 00            CALL        strstr_ 
246D    89 46 D0                  MOV         word ptr -0x30[BP],AX 
2470    89 D7                     MOV         DI,DX 
2472    E9 66 FF                  JMP         L$362 
2475                          L$370:
2475    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2478    8C 56 F8                  MOV         word ptr -0x8[BP],SS 
247B    16                        PUSH        SS 
247C    07                        POP         ES 
247D    EB 01                     JMP         L$372 
247F                          L$371:
247F    43                        INC         BX 
2480                          L$372:
2480    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
2483    80 3F 00                  CMP         byte ptr [BX],0x00 
2486    74 4B                     JE          L$376 
2488    89 D9                     MOV         CX,BX 
248A    8C D8                     MOV         AX,DS 
248C    8C 5E DC                  MOV         word ptr -0x24[BP],DS 
248F    8D 7E C2                  LEA         DI,-0x3e[BP] 
2492    16                        PUSH        SS 
2493    1F                        POP         DS 
2494    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
2497    A5                        MOVSW       
2498    A5                        MOVSW       
2499    A4                        MOVSB       
249A    8E D8                     MOV         DS,AX 
249C    80 3F 26                  CMP         byte ptr [BX],0x26 
249F    75 DE                     JNE         L$371 
24A1    31 F6                     XOR         SI,SI 
24A3    8E 5E DC                  MOV         DS,word ptr -0x24[BP] 
24A6    EB 0F                     JMP         L$375 
24A8                          L$373:
24A8    30 E4                     XOR         AH,AH 
24AA    89 C2                     MOV         DX,AX 
24AC                          L$374:
24AC    3A 52 C2                  CMP         DL,byte ptr -0x3e[BP+SI] 
24AF    75 CE                     JNE         L$371 
24B1    46                        INC         SI 
24B2    83 FE 04                  CMP         SI,0x0004 
24B5    7D 1F                     JGE         L$377 
24B7                          L$375:
24B7    89 CF                     MOV         DI,CX 
24B9    01 F7                     ADD         DI,SI 
24BB    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
24BE    84 C0                     TEST        AL,AL 
24C0    74 BD                     JE          L$371 
24C2    3C 41                     CMP         AL,0x41 
24C4    72 E2                     JB          L$373 
24C6    3C 5A                     CMP         AL,0x5a 
24C8    77 DE                     JA          L$373 
24CA    30 E4                     XOR         AH,AH 
24CC    89 C2                     MOV         DX,AX 
24CE    83 C2 20                  ADD         DX,0x0020 
24D1    EB D9                     JMP         L$374 
24D3                          L$376:
24D3    E9 E2 04                  JMP         L$449 
24D6                          L$377:
24D6    8D 4F 05                  LEA         CX,0x5[BX] 
24D9    89 C8                     MOV         AX,CX 
24DB    8B 56 F8                  MOV         DX,word ptr -0x8[BP] 
24DE    9A 00 00 00 00            CALL        strlen_ 
24E3    40                        INC         AX 
24E4    50                        PUSH        AX 
24E5    8D 47 01                  LEA         AX,0x1[BX] 
24E8    89 CB                     MOV         BX,CX 
24EA    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
24ED    89 CA                     MOV         DX,CX 
24EF    9A 00 00 00 00            CALL        memmove_ 
24F4    E9 7E FF                  JMP         L$370 
24F7                          L$378:
24F7    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
24FA    80 3C 23                  CMP         byte ptr [SI],0x23 
24FD    75 5B                     JNE         L$383 
24FF    89 FB                     MOV         BX,DI 
2501    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
2504    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2507    8C D2                     MOV         DX,SS 
2509    9A 00 00 00 00            CALL        strcpy_ 
250E    BB 23 00                  MOV         BX,0x0023 
2511    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2514    8C D2                     MOV         DX,SS 
2516    9A 00 00 00 00            CALL        strchr_ 
251B    89 C3                     MOV         BX,AX 
251D    85 D2                     TEST        DX,DX 
251F    75 04                     JNE         L$379 
2521    85 C0                     TEST        AX,AX 
2523    74 05                     JE          L$380 
2525                          L$379:
2525    8E DA                     MOV         DS,DX 
2527    C6 07 00                  MOV         byte ptr [BX],0x00 
252A                          L$380:
252A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
252D    8C D2                     MOV         DX,SS 
252F    9A 00 00 00 00            CALL        strlen_ 
2534    8C D2                     MOV         DX,SS 
2536    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2539    89 F3                     MOV         BX,SI 
253B    8B 4E D6                  MOV         CX,word ptr -0x2a[BP] 
253E    9A 00 00 00 00            CALL        strcpy_ 
2543    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2546    16                        PUSH        SS 
2547    1F                        POP         DS 
2548    EB 01                     JMP         L$382 
254A                          L$381:
254A    43                        INC         BX 
254B                          L$382:
254B    8A 07                     MOV         AL,byte ptr [BX] 
254D    84 C0                     TEST        AL,AL 
254F    74 0C                     JE          L$384 
2551    3C 5C                     CMP         AL,0x5c 
2553    75 F5                     JNE         L$381 
2555    C6 07 2F                  MOV         byte ptr [BX],0x2f 
2558    EB F0                     JMP         L$381 
255A                          L$383:
255A    E9 79 01                  JMP         L$404 
255D                          L$384:
255D    BB C9 00                  MOV         BX,offset L$551 
2560    B9 00 00                  MOV         CX,Interface_DATA2 
2563    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2566    8C D2                     MOV         DX,SS 
2568    9A 00 00 00 00            CALL        strstr_ 
256D    85 D2                     TEST        DX,DX 
256F    75 04                     JNE         L$385 
2571    85 C0                     TEST        AX,AX 
2573    74 0D                     JE          L$386 
2575                          L$385:
2575    89 C3                     MOV         BX,AX 
2577    43                        INC         BX 
2578    43                        INC         BX 
2579    89 D1                     MOV         CX,DX 
257B    9A 00 00 00 00            CALL        strcpy_ 
2580    EB DB                     JMP         L$384 
2582                          L$386:
2582    BB CD 00                  MOV         BX,offset L$552 
2585    B9 00 00                  MOV         CX,Interface_DATA2 
2588    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
258B    8C D2                     MOV         DX,SS 
258D    9A 00 00 00 00            CALL        strstr_ 
2592    89 46 FA                  MOV         word ptr -0x6[BP],AX 
2595    89 D7                     MOV         DI,DX 
2597    BB D2 00                  MOV         BX,offset L$553 
259A    B9 00 00                  MOV         CX,Interface_DATA2 
259D    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
25A0    8C D2                     MOV         DX,SS 
25A2    9A 00 00 00 00            CALL        strstr_ 
25A7    89 C1                     MOV         CX,AX 
25A9    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
25AC    85 D2                     TEST        DX,DX 
25AE    75 04                     JNE         L$387 
25B0    85 C0                     TEST        AX,AX 
25B2    74 06                     JE          L$388 
25B4                          L$387:
25B4    83 C1 03                  ADD         CX,0x0003 
25B7    89 4E E4                  MOV         word ptr -0x1c[BP],CX 
25BA                          L$388:
25BA    85 FF                     TEST        DI,DI 
25BC    75 06                     JNE         L$389 
25BE    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
25C2    74 24                     JE          L$391 
25C4                          L$389:
25C4    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
25C7    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
25CA    76 1C                     JBE         L$391 
25CC    89 7E EE                  MOV         word ptr -0x12[BP],DI 
25CF    89 C6                     MOV         SI,AX 
25D1    4E                        DEC         SI 
25D2    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
25D5                          L$390:
25D5    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
25D9    76 0F                     JBE         L$392 
25DB    80 3C 2F                  CMP         byte ptr [SI],0x2f 
25DE    74 0A                     JE          L$392 
25E0    3B 76 E4                  CMP         SI,word ptr -0x1c[BP] 
25E3    76 05                     JBE         L$392 
25E5    4E                        DEC         SI 
25E6    EB ED                     JMP         L$390 
25E8                          L$391:
25E8    EB 6A                     JMP         L$396 
25EA                          L$392:
25EA    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
25ED    80 3C 2F                  CMP         byte ptr [SI],0x2f 
25F0    75 06                     JNE         L$393 
25F2    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
25F6    77 33                     JA          L$395 
25F8                          L$393:
25F8    85 FF                     TEST        DI,DI 
25FA    75 06                     JNE         L$394 
25FC    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
2600    74 52                     JE          L$396 
2602                          L$394:
2602    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
2605    83 C3 03                  ADD         BX,0x0003 
2608    89 F9                     MOV         CX,DI 
260A    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
260D    89 FA                     MOV         DX,DI 
260F    9A 00 00 00 00            CALL        strcpy_ 
2614    BB DB 00                  MOV         BX,offset L$555 
2617    B9 00 00                  MOV         CX,Interface_DATA2 
261A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
261D    8C D2                     MOV         DX,SS 
261F    9A 00 00 00 00            CALL        strstr_ 
2624    89 46 FA                  MOV         word ptr -0x6[BP],AX 
2627    89 D7                     MOV         DI,DX 
2629    EB CD                     JMP         L$393 
262B                          L$395:
262B    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
262E    83 C3 03                  ADD         BX,0x0003 
2631    89 F9                     MOV         CX,DI 
2633    89 F0                     MOV         AX,SI 
2635    8C DA                     MOV         DX,DS 
2637    9A 00 00 00 00            CALL        strcpy_ 
263C    BB D6 00                  MOV         BX,offset L$554 
263F    B9 00 00                  MOV         CX,Interface_DATA2 
2642    89 F0                     MOV         AX,SI 
2644    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
2647    9A 00 00 00 00            CALL        strstr_ 
264C    89 46 FA                  MOV         word ptr -0x6[BP],AX 
264F    89 D7                     MOV         DI,DX 
2651    E9 66 FF                  JMP         L$388 
2654                          L$396:
2654    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2657    8C 56 D4                  MOV         word ptr -0x2c[BP],SS 
265A    16                        PUSH        SS 
265B    07                        POP         ES 
265C    EB 01                     JMP         L$398 
265E                          L$397:
265E    43                        INC         BX 
265F                          L$398:
265F    8E 5E D4                  MOV         DS,word ptr -0x2c[BP] 
2662    80 3F 00                  CMP         byte ptr [BX],0x00 
2665    74 4B                     JE          L$402 
2667    89 D9                     MOV         CX,BX 
2669    8C D8                     MOV         AX,DS 
266B    8C 5E DE                  MOV         word ptr -0x22[BP],DS 
266E    8D 7E B6                  LEA         DI,-0x4a[BP] 
2671    16                        PUSH        SS 
2672    1F                        POP         DS 
2673    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
2676    A5                        MOVSW       
2677    A5                        MOVSW       
2678    A4                        MOVSB       
2679    8E D8                     MOV         DS,AX 
267B    80 3F 26                  CMP         byte ptr [BX],0x26 
267E    75 DE                     JNE         L$397 
2680    31 F6                     XOR         SI,SI 
2682    8E 5E DE                  MOV         DS,word ptr -0x22[BP] 
2685    EB 0F                     JMP         L$401 
2687                          L$399:
2687    30 E4                     XOR         AH,AH 
2689    89 C2                     MOV         DX,AX 
268B                          L$400:
268B    3A 52 B6                  CMP         DL,byte ptr -0x4a[BP+SI] 
268E    75 CE                     JNE         L$397 
2690    46                        INC         SI 
2691    83 FE 04                  CMP         SI,0x0004 
2694    7D 1F                     JGE         L$403 
2696                          L$401:
2696    89 CF                     MOV         DI,CX 
2698    01 F7                     ADD         DI,SI 
269A    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
269D    84 C0                     TEST        AL,AL 
269F    74 BD                     JE          L$397 
26A1    3C 41                     CMP         AL,0x41 
26A3    72 E2                     JB          L$399 
26A5    3C 5A                     CMP         AL,0x5a 
26A7    77 DE                     JA          L$399 
26A9    30 E4                     XOR         AH,AH 
26AB    89 C2                     MOV         DX,AX 
26AD    83 C2 20                  ADD         DX,0x0020 
26B0    EB D9                     JMP         L$400 
26B2                          L$402:
26B2    E9 03 03                  JMP         L$449 
26B5                          L$403:
26B5    8D 4F 05                  LEA         CX,0x5[BX] 
26B8    89 C8                     MOV         AX,CX 
26BA    8B 56 D4                  MOV         DX,word ptr -0x2c[BP] 
26BD    9A 00 00 00 00            CALL        strlen_ 
26C2    40                        INC         AX 
26C3    50                        PUSH        AX 
26C4    8D 47 01                  LEA         AX,0x1[BX] 
26C7    89 CB                     MOV         BX,CX 
26C9    8B 4E D4                  MOV         CX,word ptr -0x2c[BP] 
26CC    89 CA                     MOV         DX,CX 
26CE    9A 00 00 00 00            CALL        memmove_ 
26D3    E9 7E FF                  JMP         L$396 
26D6                          L$404:
26D6    BB 3F 00                  MOV         BX,0x003f 
26D9    89 F8                     MOV         AX,DI 
26DB    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
26DE    9A 00 00 00 00            CALL        strchr_ 
26E3    89 C1                     MOV         CX,AX 
26E5    85 D2                     TEST        DX,DX 
26E7    75 04                     JNE         L$405 
26E9    85 C0                     TEST        AX,AX 
26EB    74 3C                     JE          L$409 
26ED                          L$405:
26ED    BB 2F 00                  MOV         BX,0x002f 
26F0    89 F8                     MOV         AX,DI 
26F2    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
26F5    9A 00 00 00 00            CALL        strchr_ 
26FA                          L$406:
26FA    89 46 DA                  MOV         word ptr -0x26[BP],AX 
26FD    89 56 D2                  MOV         word ptr -0x2e[BP],DX 
2700    83 7E D2 00               CMP         word ptr -0x2e[BP],0x0000 
2704    75 06                     JNE         L$407 
2706    83 7E DA 00               CMP         word ptr -0x26[BP],0x0000 
270A    74 3D                     JE          L$411 
270C                          L$407:
270C    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
270F    40                        INC         AX 
2710    BB 2F 00                  MOV         BX,0x002f 
2713    8B 56 D2                  MOV         DX,word ptr -0x2e[BP] 
2716    9A 00 00 00 00            CALL        strchr_ 
271B    85 D2                     TEST        DX,DX 
271D    75 04                     JNE         L$408 
271F    85 C0                     TEST        AX,AX 
2721    74 5E                     JE          L$414 
2723                          L$408:
2723    39 C8                     CMP         AX,CX 
2725    73 5A                     JAE         L$414 
2727    EB D1                     JMP         L$406 
2729                          L$409:
2729    BB E9 00                  MOV         BX,offset L$558 
272C    B9 00 00                  MOV         CX,Interface_DATA2 
272F    89 F8                     MOV         AX,DI 
2731    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2734    9A 00 00 00 00            CALL        strstr_ 
2739    85 D2                     TEST        DX,DX 
273B    75 04                     JNE         L$410 
273D    85 C0                     TEST        AX,AX 
273F    74 0A                     JE          L$412 
2741                          L$410:
2741    05 03 00                  ADD         AX,0x0003 
2744    BB 2F 00                  MOV         BX,0x002f 
2747    EB 0A                     JMP         L$413 
2749                          L$411:
2749    EB 36                     JMP         L$414 
274B                          L$412:
274B    BB 2F 00                  MOV         BX,0x002f 
274E    89 F8                     MOV         AX,DI 
2750    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2753                          L$413:
2753    9A 00 00 00 00            CALL        strrchr_ 
2758    89 46 DA                  MOV         word ptr -0x26[BP],AX 
275B    89 56 D2                  MOV         word ptr -0x2e[BP],DX 
275E    83 7E D2 00               CMP         word ptr -0x2e[BP],0x0000 
2762    75 1D                     JNE         L$414 
2764    83 7E DA 00               CMP         word ptr -0x26[BP],0x0000 
2768    75 17                     JNE         L$414 
276A    89 F8                     MOV         AX,DI 
276C    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
276F    9A 00 00 00 00            CALL        strlen_ 
2774    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2777    89 56 D2                  MOV         word ptr -0x2e[BP],DX 
277A    89 FA                     MOV         DX,DI 
277C    01 C2                     ADD         DX,AX 
277E    89 56 DA                  MOV         word ptr -0x26[BP],DX 
2781                          L$414:
2781    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
2784    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2787    75 3C                     JNE         L$419 
2789    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
278C                          L$415:
278C    80 3C 2F                  CMP         byte ptr [SI],0x2f 
278F    75 03                     JNE         L$416 
2791    46                        INC         SI 
2792    EB F8                     JMP         L$415 
2794                          L$416:
2794    BB ED 00                  MOV         BX,offset L$559 
2797    B9 00 00                  MOV         CX,Interface_DATA2 
279A    89 F8                     MOV         AX,DI 
279C    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
279F    9A 00 00 00 00            CALL        strstr_ 
27A4    85 D2                     TEST        DX,DX 
27A6    75 04                     JNE         L$417 
27A8    85 C0                     TEST        AX,AX 
27AA    74 19                     JE          L$419 
27AC                          L$417:
27AC    05 03 00                  ADD         AX,0x0003 
27AF    BB 2F 00                  MOV         BX,0x002f 
27B2    9A 00 00 00 00            CALL        strchr_ 
27B7    85 D2                     TEST        DX,DX 
27B9    75 04                     JNE         L$418 
27BB    85 C0                     TEST        AX,AX 
27BD    74 06                     JE          L$419 
27BF                          L$418:
27BF    89 46 DA                  MOV         word ptr -0x26[BP],AX 
27C2    89 56 D2                  MOV         word ptr -0x2e[BP],DX 
27C5                          L$419:
27C5    83 7E D2 00               CMP         word ptr -0x2e[BP],0x0000 
27C9    75 06                     JNE         L$420 
27CB    83 7E DA 00               CMP         word ptr -0x26[BP],0x0000 
27CF    74 3C                     JE          L$425 
27D1                          L$420:
27D1    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
27D4    16                        PUSH        SS 
27D5    1F                        POP         DS 
27D6    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
27D9    8E C1                     MOV         ES,CX 
27DB    EB 08                     JMP         L$422 
27DD                          L$421:
27DD    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
27E0    88 17                     MOV         byte ptr [BX],DL 
27E2    89 C3                     MOV         BX,AX 
27E4    47                        INC         DI 
27E5                          L$422:
27E5    8D 47 01                  LEA         AX,0x1[BX] 
27E8    3B 4E D2                  CMP         CX,word ptr -0x2e[BP] 
27EB    75 F0                     JNE         L$421 
27ED    3B 7E DA                  CMP         DI,word ptr -0x26[BP] 
27F0    75 EB                     JNE         L$421 
27F2    C6 07 2F                  MOV         byte ptr [BX],0x2f 
27F5    8B 56 D6                  MOV         DX,word ptr -0x2a[BP] 
27F8    89 C3                     MOV         BX,AX 
27FA    8E C2                     MOV         ES,DX 
27FC    EB 04                     JMP         L$424 
27FE                          L$423:
27FE    88 07                     MOV         byte ptr [BX],AL 
2800    43                        INC         BX 
2801    46                        INC         SI 
2802                          L$424:
2802    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
2805    84 C0                     TEST        AL,AL 
2807    75 F5                     JNE         L$423 
2809    88 07                     MOV         byte ptr [BX],AL 
280B    EB 1F                     JMP         L$426 
280D                          L$425:
280D    BB F1 00                  MOV         BX,offset L$560 
2810    B9 00 00                  MOV         CX,Interface_DATA2 
2813    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2816    8C D2                     MOV         DX,SS 
2818    9A 00 00 00 00            CALL        strcpy_ 
281D    89 F3                     MOV         BX,SI 
281F    8B 4E D6                  MOV         CX,word ptr -0x2a[BP] 
2822    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
2825    8C D2                     MOV         DX,SS 
2827    9A 00 00 00 00            CALL        strcpy_ 
282C                          L$426:
282C    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
282F    16                        PUSH        SS 
2830    1F                        POP         DS 
2831    EB 01                     JMP         L$428 
2833                          L$427:
2833    43                        INC         BX 
2834                          L$428:
2834    8A 07                     MOV         AL,byte ptr [BX] 
2836    84 C0                     TEST        AL,AL 
2838    74 09                     JE          L$429 
283A    3C 5C                     CMP         AL,0x5c 
283C    75 F5                     JNE         L$427 
283E    C6 07 2F                  MOV         byte ptr [BX],0x2f 
2841    EB F0                     JMP         L$427 
2843                          L$429:
2843    BB C9 00                  MOV         BX,offset L$551 
2846    B9 00 00                  MOV         CX,Interface_DATA2 
2849    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
284C    8C D2                     MOV         DX,SS 
284E    9A 00 00 00 00            CALL        strstr_ 
2853    85 D2                     TEST        DX,DX 
2855    75 04                     JNE         L$430 
2857    85 C0                     TEST        AX,AX 
2859    74 0D                     JE          L$431 
285B                          L$430:
285B    89 C3                     MOV         BX,AX 
285D    43                        INC         BX 
285E    43                        INC         BX 
285F    89 D1                     MOV         CX,DX 
2861    9A 00 00 00 00            CALL        strcpy_ 
2866    EB DB                     JMP         L$429 
2868                          L$431:
2868    BB CD 00                  MOV         BX,offset L$552 
286B    B9 00 00                  MOV         CX,Interface_DATA2 
286E    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2871    8C D2                     MOV         DX,SS 
2873    9A 00 00 00 00            CALL        strstr_ 
2878    89 46 FC                  MOV         word ptr -0x4[BP],AX 
287B    89 D7                     MOV         DI,DX 
287D    BB D2 00                  MOV         BX,offset L$553 
2880    B9 00 00                  MOV         CX,Interface_DATA2 
2883    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2886    8C D2                     MOV         DX,SS 
2888    9A 00 00 00 00            CALL        strstr_ 
288D    89 C1                     MOV         CX,AX 
288F    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
2892    85 D2                     TEST        DX,DX 
2894    75 04                     JNE         L$432 
2896    85 C0                     TEST        AX,AX 
2898    74 06                     JE          L$433 
289A                          L$432:
289A    83 C1 03                  ADD         CX,0x0003 
289D    89 4E E6                  MOV         word ptr -0x1a[BP],CX 
28A0                          L$433:
28A0    85 FF                     TEST        DI,DI 
28A2    75 06                     JNE         L$434 
28A4    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
28A8    74 24                     JE          L$436 
28AA                          L$434:
28AA    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
28AD    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
28B0    76 1C                     JBE         L$436 
28B2    89 7E EC                  MOV         word ptr -0x14[BP],DI 
28B5    89 C6                     MOV         SI,AX 
28B7    4E                        DEC         SI 
28B8    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
28BB                          L$435:
28BB    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
28BF    76 0F                     JBE         L$437 
28C1    80 3C 2F                  CMP         byte ptr [SI],0x2f 
28C4    74 0A                     JE          L$437 
28C6    3B 76 E6                  CMP         SI,word ptr -0x1a[BP] 
28C9    76 05                     JBE         L$437 
28CB    4E                        DEC         SI 
28CC    EB ED                     JMP         L$435 
28CE                          L$436:
28CE    EB 6A                     JMP         L$441 
28D0                          L$437:
28D0    8E 5E EC                  MOV         DS,word ptr -0x14[BP] 
28D3    80 3C 2F                  CMP         byte ptr [SI],0x2f 
28D6    75 06                     JNE         L$438 
28D8    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
28DC    77 33                     JA          L$440 
28DE                          L$438:
28DE    85 FF                     TEST        DI,DI 
28E0    75 06                     JNE         L$439 
28E2    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
28E6    74 52                     JE          L$441 
28E8                          L$439:
28E8    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
28EB    83 C3 03                  ADD         BX,0x0003 
28EE    89 F9                     MOV         CX,DI 
28F0    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
28F3    89 FA                     MOV         DX,DI 
28F5    9A 00 00 00 00            CALL        strcpy_ 
28FA    BB DB 00                  MOV         BX,offset L$555 
28FD    B9 00 00                  MOV         CX,Interface_DATA2 
2900    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2903    8C D2                     MOV         DX,SS 
2905    9A 00 00 00 00            CALL        strstr_ 
290A    89 46 FC                  MOV         word ptr -0x4[BP],AX 
290D    89 D7                     MOV         DI,DX 
290F    EB CD                     JMP         L$438 
2911                          L$440:
2911    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
2914    83 C3 03                  ADD         BX,0x0003 
2917    89 F9                     MOV         CX,DI 
2919    89 F0                     MOV         AX,SI 
291B    8C DA                     MOV         DX,DS 
291D    9A 00 00 00 00            CALL        strcpy_ 
2922    BB D6 00                  MOV         BX,offset L$554 
2925    B9 00 00                  MOV         CX,Interface_DATA2 
2928    89 F0                     MOV         AX,SI 
292A    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
292D    9A 00 00 00 00            CALL        strstr_ 
2932    89 46 FC                  MOV         word ptr -0x4[BP],AX 
2935    89 D7                     MOV         DI,DX 
2937    E9 66 FF                  JMP         L$433 
293A                          L$441:
293A    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
293D    8C 56 F4                  MOV         word ptr -0xc[BP],SS 
2940    16                        PUSH        SS 
2941    07                        POP         ES 
2942    EB 01                     JMP         L$443 
2944                          L$442:
2944    43                        INC         BX 
2945                          L$443:
2945    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
2948    80 3F 00                  CMP         byte ptr [BX],0x00 
294B    74 49                     JE          L$447 
294D    89 5E E0                  MOV         word ptr -0x20[BP],BX 
2950    8C D9                     MOV         CX,DS 
2952    8D 7E C8                  LEA         DI,-0x38[BP] 
2955    16                        PUSH        SS 
2956    1F                        POP         DS 
2957    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
295A    A5                        MOVSW       
295B    A5                        MOVSW       
295C    A4                        MOVSB       
295D    8E D9                     MOV         DS,CX 
295F    80 3F 26                  CMP         byte ptr [BX],0x26 
2962    75 E0                     JNE         L$442 
2964    31 F6                     XOR         SI,SI 
2966    8E D9                     MOV         DS,CX 
2968    EB 0F                     JMP         L$446 
296A                          L$444:
296A    30 E4                     XOR         AH,AH 
296C    89 C2                     MOV         DX,AX 
296E                          L$445:
296E    3A 52 C8                  CMP         DL,byte ptr -0x38[BP+SI] 
2971    75 D1                     JNE         L$442 
2973    46                        INC         SI 
2974    83 FE 04                  CMP         SI,0x0004 
2977    7D 1F                     JGE         L$448 
2979                          L$446:
2979    8B 7E E0                  MOV         DI,word ptr -0x20[BP] 
297C    01 F7                     ADD         DI,SI 
297E    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
2981    84 C0                     TEST        AL,AL 
2983    74 BF                     JE          L$442 
2985    3C 41                     CMP         AL,0x41 
2987    72 E1                     JB          L$444 
2989    3C 5A                     CMP         AL,0x5a 
298B    77 DD                     JA          L$444 
298D    30 E4                     XOR         AH,AH 
298F    89 C2                     MOV         DX,AX 
2991    83 C2 20                  ADD         DX,0x0020 
2994    EB D8                     JMP         L$445 
2996                          L$447:
2996    EB 20                     JMP         L$449 
2998                          L$448:
2998    8D 4F 05                  LEA         CX,0x5[BX] 
299B    89 C8                     MOV         AX,CX 
299D    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
29A0    9A 00 00 00 00            CALL        strlen_ 
29A5    40                        INC         AX 
29A6    50                        PUSH        AX 
29A7    8D 47 01                  LEA         AX,0x1[BX] 
29AA    89 CB                     MOV         BX,CX 
29AC    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
29AF    89 CA                     MOV         DX,CX 
29B1    9A 00 00 00 00            CALL        memmove_ 
29B6    EB 82                     JMP         L$441 
29B8                          L$449:
29B8    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
29BB    8C D2                     MOV         DX,SS 
29BD    52                        PUSH        DX 
29BE    53                        PUSH        BX 
29BF    B8 00 00                  MOV         AX,Interface_DATA2 
29C2    50                        PUSH        AX 
29C3    B8 C7 02                  MOV         AX,offset L$594 
29C6    50                        PUSH        AX 
29C7    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
29CC    83 C4 08                  ADD         SP,0x0008 
29CF    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
29D2    8B 76 9C                  MOV         SI,word ptr -0x64[BP] 
29D5    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
29D9    8B B4 16 02               MOV         SI,word ptr 0x216[SI] 
29DD    89 D1                     MOV         CX,DX 
29DF    89 F2                     MOV         DX,SI 
29E1                          L$450:
29E1    9A 00 00 00 00            CALL        void far App::DownloadURL( char const far * ) 
29E6    E9 31 F4                  JMP         L$297 
29E9                          L$451:
29E9    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
29EC    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
29EF    8B 9F 14 02               MOV         BX,word ptr 0x214[BX] 
29F3    8B 76 9C                  MOV         SI,word ptr -0x64[BP] 
29F6    8E 9C 16 02               MOV         DS,word ptr 0x216[SI] 
29FA    80 7F 42 00               CMP         byte ptr 0x42[BX],0x00 
29FE    74 2B                     JE          L$452 
2A00    83 C3 42                  ADD         BX,0x0042 
2A03    1E                        PUSH        DS 
2A04    53                        PUSH        BX 
2A05    B8 00 00                  MOV         AX,Interface_DATA2 
2A08    50                        PUSH        AX 
2A09    B8 E0 02                  MOV         AX,offset L$595 
2A0C    50                        PUSH        AX 
2A0D    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
2A12    83 C4 08                  ADD         SP,0x0008 
2A15    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
2A18    89 F3                     MOV         BX,SI 
2A1A    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
2A1E    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
2A22    89 C3                     MOV         BX,AX 
2A24    83 C3 42                  ADD         BX,0x0042 
2A27    89 D1                     MOV         CX,DX 
2A29    EB B6                     JMP         L$450 
2A2B                          L$452:
2A2B    B8 00 00                  MOV         AX,Interface_DATA2 
2A2E    50                        PUSH        AX 
2A2F    B8 FC 02                  MOV         AX,offset L$596 
2A32    50                        PUSH        AX 
2A33    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
2A38    83 C4 04                  ADD         SP,0x0004 
2A3B    31 C0                     XOR         AX,AX 
2A3D    50                        PUSH        AX 
2A3E    BB 27 03                  MOV         BX,offset L$597 
2A41    B9 00 00                  MOV         CX,Interface_DATA2 
2A44    89 F0                     MOV         AX,SI 
2A46    EB 65                     JMP         L$459 
2A48                          L$453:
2A48    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
2A4C    24 01                     AND         AL,0x01 
2A4E    75 04                     JNE         L$454 
2A50    B0 01                     MOV         AL,0x01 
2A52    EB 02                     JMP         L$455 
2A54                          L$454:
2A54    30 C0                     XOR         AL,AL 
2A56                          L$455:
2A56    24 01                     AND         AL,0x01 
2A58    36 80 26 00 00 FE         AND         byte ptr SS:AppConfig far App::config,0xfe 
2A5E    36 08 06 00 00            OR          byte ptr SS:AppConfig far App::config,AL 
2A63    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
2A67    24 01                     AND         AL,0x01 
2A69    74 36                     JE          L$457 
2A6B    9A 00 00 00 00            CALL        void far ImageDecoder::Allocate() 
2A70    31 C0                     XOR         AX,AX 
2A72    50                        PUSH        AX 
2A73    BB 43 03                  MOV         BX,offset L$598 
2A76    B9 00 00                  MOV         CX,Interface_DATA2 
2A79    8B 46 9C                  MOV         AX,word ptr -0x64[BP] 
2A7C    8B 56 9A                  MOV         DX,word ptr -0x66[BP] 
2A7F    0E                        PUSH        CS 
2A80    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
2A83                          L$456:
2A83    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
2A86    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
2A89    C5 B7 14 02               LDS         SI,dword ptr 0x214[BX] 
2A8D    8B 9C 5A 02               MOV         BX,word ptr 0x25a[SI] 
2A91    8B 8C 5C 02               MOV         CX,word ptr 0x25c[SI] 
2A95    89 F0                     MOV         AX,SI 
2A97    8C DA                     MOV         DX,DS 
2A99    9A 00 00 00 00            CALL        void far App::LoadImageNodeContent( Node far * ) 
2A9E    E9 79 F3                  JMP         L$297 
2AA1                          L$457:
2AA1    30 E4                     XOR         AH,AH 
2AA3    50                        PUSH        AX 
2AA4    BB 4E 03                  MOV         BX,offset L$599 
2AA7    B9 00 00                  MOV         CX,Interface_DATA2 
2AAA                          L$458:
2AAA    8B 46 9C                  MOV         AX,word ptr -0x64[BP] 
2AAD                          L$459:
2AAD    8B 56 9A                  MOV         DX,word ptr -0x66[BP] 
2AB0    0E                        PUSH        CS 
2AB1    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
2AB4    E9 63 F3                  JMP         L$297 
2AB7                          L$460:
2AB7    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
2ABB    24 01                     AND         AL,0x01 
2ABD    75 03                     JNE         L$462 
2ABF                          L$461:
2ABF    E9 58 F3                  JMP         L$297 
2AC2                          L$462:
2AC2    B1 03                     MOV         CL,0x03 
2AC4    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2AC8    D2 E8                     SHR         AL,CL 
2ACA    24 01                     AND         AL,0x01 
2ACC    75 04                     JNE         L$463 
2ACE    B0 01                     MOV         AL,0x01 
2AD0    EB 02                     JMP         L$464 
2AD2                          L$463:
2AD2    30 C0                     XOR         AL,AL 
2AD4                          L$464:
2AD4    24 01                     AND         AL,0x01 
2AD6    36 80 26 01 00 F7         AND         byte ptr SS:AppConfig far App::config+0x1,0xf7 
2ADC    B1 03                     MOV         CL,0x03 
2ADE    D2 E0                     SHL         AL,CL 
2AE0    36 08 06 01 00            OR          byte ptr SS:AppConfig far App::config+0x1,AL 
2AE5    31 C0                     XOR         AX,AX 
2AE7    50                        PUSH        AX 
2AE8    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2AEC    D2 E8                     SHR         AL,CL 
2AEE    24 01                     AND         AL,0x01 
2AF0    74 05                     JE          L$465 
2AF2    BB 5A 03                  MOV         BX,offset L$600 
2AF5    EB 03                     JMP         L$466 
2AF7                          L$465:
2AF7    BB 63 03                  MOV         BX,offset L$601 
2AFA                          L$466:
2AFA    B8 00 00                  MOV         AX,Interface_DATA2 
2AFD    89 C1                     MOV         CX,AX 
2AFF    8B 46 9C                  MOV         AX,word ptr -0x64[BP] 
2B02    8B 56 9A                  MOV         DX,word ptr -0x66[BP] 
2B05    0E                        PUSH        CS 
2B06    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
2B09    B1 03                     MOV         CL,0x03 
2B0B    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2B0F    D2 E8                     SHR         AL,CL 
2B11    24 01                     AND         AL,0x01 
2B13    74 AA                     JE          L$461 
2B15    E9 6B FF                  JMP         L$456 
2B18                          L$467:
2B18    36 A0 00 00               MOV         AL,byte ptr SS:AppConfig far App::config 
2B1C    24 01                     AND         AL,0x01 
2B1E    74 9F                     JE          L$461 
2B20    B1 04                     MOV         CL,0x04 
2B22    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2B26    D2 E8                     SHR         AL,CL 
2B28    24 01                     AND         AL,0x01 
2B2A    75 04                     JNE         L$468 
2B2C    B0 01                     MOV         AL,0x01 
2B2E    EB 02                     JMP         L$469 
2B30                          L$468:
2B30    30 C0                     XOR         AL,AL 
2B32                          L$469:
2B32    24 01                     AND         AL,0x01 
2B34    36 80 26 01 00 EF         AND         byte ptr SS:AppConfig far App::config+0x1,0xef 
2B3A    B1 04                     MOV         CL,0x04 
2B3C    D2 E0                     SHL         AL,CL 
2B3E    36 08 06 01 00            OR          byte ptr SS:AppConfig far App::config+0x1,AL 
2B43    31 C0                     XOR         AX,AX 
2B45    50                        PUSH        AX 
2B46    36 A0 01 00               MOV         AL,byte ptr SS:AppConfig far App::config+0x1 
2B4A    D2 E8                     SHR         AL,CL 
2B4C    24 01                     AND         AL,0x01 
2B4E    74 05                     JE          L$470 
2B50    BB 6D 03                  MOV         BX,offset L$602 
2B53    EB 03                     JMP         L$471 
2B55                          L$470:
2B55    BB 7C 03                  MOV         BX,offset L$603 
2B58                          L$471:
2B58    B8 00 00                  MOV         AX,Interface_DATA2 
2B5B    89 C1                     MOV         CX,AX 
2B5D    E9 4A FF                  JMP         L$458 

Routine Size: 2840 bytes,    Routine Base: Interface_TEXT + 2048

2B60                          bool far AppInterface::IsOverNode( Node far *, int, int ):
2B60    56                        PUSH        SI 
2B61    57                        PUSH        DI 
2B62    55                        PUSH        BP 
2B63    89 E5                     MOV         BP,SP 
2B65    50                        PUSH        AX 
2B66    50                        PUSH        AX 
2B67    89 C6                     MOV         SI,AX 
2B69    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2B6C    89 DF                     MOV         DI,BX 
2B6E    89 4E FC                  MOV         word ptr -0x4[BP],CX 
2B71    85 C9                     TEST        CX,CX 
2B73    75 04                     JNE         L$472 
2B75    85 DB                     TEST        BX,BX 
2B77    74 23                     JE          L$475 
2B79                          L$472:
2B79    0E                        PUSH        CS 
2B7A    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
2B7D    84 C0                     TEST        AL,AL 
2B7F    74 1D                     JE          L$476 
2B81    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
2B84    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
2B87    89 F8                     MOV         AX,DI 
2B89    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
2B8C    9A 00 00 00 00            CALL        bool far Node::IsPointInsideChildren( int, int ) 
2B91    84 C0                     TEST        AL,AL 
2B93    75 03                     JNE         L$474 
2B95                          L$473:
2B95    E9 5C EE                  JMP         L$285 
2B98                          L$474:
2B98    B0 01                     MOV         AL,0x01 
2B9A    EB F9                     JMP         L$473 
2B9C                          L$475:
2B9C    EB 59                     JMP         L$477 
2B9E                          L$476:
2B9E    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
2BA1    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2BA4    3B 84 04 02               CMP         AX,word ptr 0x204[SI] 
2BA8    7C 4D                     JL          L$477 
2BAA    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
2BAD    3B 84 06 02               CMP         AX,word ptr 0x206[SI] 
2BB1    7C 44                     JL          L$477 
2BB3    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2BB7    03 84 08 02               ADD         AX,word ptr 0x208[SI] 
2BBB    3B 46 0A                  CMP         AX,word ptr 0xa[BP] 
2BBE    7E 37                     JLE         L$477 
2BC0    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
2BC4    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
2BC8    3B 46 0C                  CMP         AX,word ptr 0xc[BP] 
2BCB    7E 2A                     JLE         L$477 
2BCD    8D 5E 0C                  LEA         BX,0xc[BP] 
2BD0    16                        PUSH        SS 
2BD1    53                        PUSH        BX 
2BD2    8C D1                     MOV         CX,SS 
2BD4    8D 5E 0A                  LEA         BX,0xa[BP] 
2BD7    89 F0                     MOV         AX,SI 
2BD9    8C DA                     MOV         DX,DS 
2BDB    0E                        PUSH        CS 
2BDC    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2BDF    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
2BE2    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
2BE5    89 F8                     MOV         AX,DI 
2BE7    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
2BEA    9A 00 00 00 00            CALL        bool far Node::IsPointInsideChildren( int, int ) 
2BEF    84 C0                     TEST        AL,AL 
2BF1    74 A2                     JE          L$473 
2BF3    B0 01                     MOV         AL,0x01 
2BF5    EB 9E                     JMP         L$473 
2BF7                          L$477:
2BF7    30 C0                     XOR         AL,AL 
2BF9    EB 9A                     JMP         L$473 

Routine Size: 155 bytes,    Routine Base: Interface_TEXT + 2B60

2BFB                          Node far * far AppInterface::PickNode( int, int ):
2BFB    56                        PUSH        SI 
2BFC    57                        PUSH        DI 
2BFD    55                        PUSH        BP 
2BFE    89 E5                     MOV         BP,SP 
2C00    83 EC 0A                  SUB         SP,0x000a 
2C03    89 C6                     MOV         SI,AX 
2C05    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2C08    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2C0B    89 4E F6                  MOV         word ptr -0xa[BP],CX 
2C0E    8E DA                     MOV         DS,DX 
2C10    C4 8C 50 02               LES         CX,dword ptr 0x250[SI] 
2C14    89 CB                     MOV         BX,CX 
2C16    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
2C1A    24 7F                     AND         AL,0x7f 
2C1C    34 C0                     XOR         AL,0xc0 
2C1E    04 40                     ADD         AL,0x40 
2C20    98                        CBW         
2C21    89 C3                     MOV         BX,AX 
2C23    D1 E3                     SHL         BX,0x01 
2C25    D1 E3                     SHL         BX,0x01 
2C27    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2C2C    8B 1D                     MOV         BX,word ptr [DI] 
2C2E    89 5E FC                  MOV         word ptr -0x4[BP],BX 
2C31    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
2C34    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2C37    FF 76 F6                  PUSH        word ptr -0xa[BP] 
2C3A    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2C3D    89 CB                     MOV         BX,CX 
2C3F    8C C1                     MOV         CX,ES 
2C41    89 F8                     MOV         AX,DI 
2C43    8C DA                     MOV         DX,DS 
2C45    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
2C48    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
2C4B    FF 5D 14                  CALL        dword ptr 0x14[DI] 
2C4E    89 D3                     MOV         BX,DX 
2C50    85 D2                     TEST        DX,DX 
2C52    74 03                     JE          L$479 
2C54                          L$478:
2C54    E9 A3 00                  JMP         L$483 
2C57                          L$479:
2C57    85 C0                     TEST        AX,AX 
2C59    75 F9                     JNE         L$478 
2C5B    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2C5E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2C61    3B 84 04 02               CMP         AX,word ptr 0x204[SI] 
2C65    7D 03                     JGE         L$481 
2C67                          L$480:
2C67    E9 8C 00                  JMP         L$482 
2C6A                          L$481:
2C6A    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2C6D    3B 84 06 02               CMP         AX,word ptr 0x206[SI] 
2C71    7C F4                     JL          L$480 
2C73    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2C77    03 84 08 02               ADD         AX,word ptr 0x208[SI] 
2C7B    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
2C7E    7E E7                     JLE         L$480 
2C80    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
2C84    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
2C88    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
2C8B    7E 69                     JLE         L$482 
2C8D    8D 5E F6                  LEA         BX,-0xa[BP] 
2C90    16                        PUSH        SS 
2C91    53                        PUSH        BX 
2C92    8C D1                     MOV         CX,SS 
2C94    8D 5E FA                  LEA         BX,-0x6[BP] 
2C97    89 F0                     MOV         AX,SI 
2C99    8C DA                     MOV         DX,DS 
2C9B    0E                        PUSH        CS 
2C9C    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2C9F    9A 00 00 00 00            CALL        Node far * far SelectNode::GetActiveDropDownNode() 
2CA4    89 D3                     MOV         BX,DX 
2CA6    85 D2                     TEST        DX,DX 
2CA8    75 50                     JNE         L$483 
2CAA    85 C0                     TEST        AX,AX 
2CAC    75 4C                     JNE         L$483 
2CAE    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2CB1    C4 9C 14 02               LES         BX,dword ptr 0x214[SI] 
2CB5    26 C4 BF 5A 02            LES         DI,dword ptr ES:0x25a[BX] 
2CBA    26 8A 45 02               MOV         AL,byte ptr ES:0x2[DI] 
2CBE    24 7F                     AND         AL,0x7f 
2CC0    34 C0                     XOR         AL,0xc0 
2CC2    04 40                     ADD         AL,0x40 
2CC4    98                        CBW         
2CC5    89 C3                     MOV         BX,AX 
2CC7    D1 E3                     SHL         BX,0x01 
2CC9    D1 E3                     SHL         BX,0x01 
2CCB    36 C5 B7 00 00            LDS         SI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2CD0    8B 1C                     MOV         BX,word ptr [SI] 
2CD2    89 5E F8                  MOV         word ptr -0x8[BP],BX 
2CD5    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
2CD8    89 46 FC                  MOV         word ptr -0x4[BP],AX 
2CDB    FF 76 F6                  PUSH        word ptr -0xa[BP] 
2CDE    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2CE1    89 FB                     MOV         BX,DI 
2CE3    8C C1                     MOV         CX,ES 
2CE5    89 F0                     MOV         AX,SI 
2CE7    8C DA                     MOV         DX,DS 
2CE9    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
2CEC    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
2CEF    FF 5C 14                  CALL        dword ptr 0x14[SI] 
2CF2    89 D3                     MOV         BX,DX 
2CF4    EB 04                     JMP         L$483 
2CF6                          L$482:
2CF6    31 C0                     XOR         AX,AX 
2CF8    31 DB                     XOR         BX,BX 
2CFA                          L$483:
2CFA    89 DA                     MOV         DX,BX 
2CFC    E9 AB 01                  JMP         L$493 

Routine Size: 260 bytes,    Routine Base: Interface_TEXT + 2BFB

2CFF                          void far AppInterface::TransformScreenToPage( int far &, int far & ):
2CFF    56                        PUSH        SI 
2D00    57                        PUSH        DI 
2D01    55                        PUSH        BP 
2D02    89 E5                     MOV         BP,SP 
2D04    89 C6                     MOV         SI,AX 
2D06    8E DA                     MOV         DS,DX 
2D08    8E C1                     MOV         ES,CX 
2D0A    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
2D0D    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2D11    2B 84 68 02               SUB         AX,word ptr 0x268[SI] 
2D15    26 29 07                  SUB         word ptr ES:[BX],AX 
2D18    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
2D1C    2B 84 6A 02               SUB         AX,word ptr 0x26a[SI] 
2D20    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
2D23    29 05                     SUB         word ptr [DI],AX 
2D25    E9 CE EC                  JMP         L$286 

Routine Size: 41 bytes,    Routine Base: Interface_TEXT + 2CFF

2D28                          void far AppInterface::HandleClick( int, int ):
2D28    56                        PUSH        SI 
2D29    57                        PUSH        DI 
2D2A    55                        PUSH        BP 
2D2B    89 E5                     MOV         BP,SP 
2D2D    83 EC 16                  SUB         SP,0x0016 
2D30    89 C6                     MOV         SI,AX 
2D32    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2D35    89 5E F6                  MOV         word ptr -0xa[BP],BX 
2D38    89 4E F8                  MOV         word ptr -0x8[BP],CX 
2D3B    8E DA                     MOV         DS,DX 
2D3D    8B 9C 1C 02               MOV         BX,word ptr 0x21c[SI] 
2D41    8B 84 1E 02               MOV         AX,word ptr 0x21e[SI] 
2D45    85 C0                     TEST        AX,AX 
2D47    75 07                     JNE         L$484 
2D49    85 DB                     TEST        BX,BX 
2D4B    75 03                     JNE         L$484 
2D4D    E9 88 00                  JMP         L$486 
2D50                          L$484:
2D50    89 C1                     MOV         CX,AX 
2D52    89 F0                     MOV         AX,SI 
2D54    0E                        PUSH        CS 
2D55    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
2D58    84 C0                     TEST        AL,AL 
2D5A    75 13                     JNE         L$485 
2D5C    8D 5E F8                  LEA         BX,-0x8[BP] 
2D5F    16                        PUSH        SS 
2D60    53                        PUSH        BX 
2D61    8C D1                     MOV         CX,SS 
2D63    8D 5E F6                  LEA         BX,-0xa[BP] 
2D66    89 F0                     MOV         AX,SI 
2D68    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2D6B    0E                        PUSH        CS 
2D6C    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2D6F                          L$485:
2D6F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2D72    C5 9C 1C 02               LDS         BX,dword ptr 0x21c[SI] 
2D76    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
2D79    24 7F                     AND         AL,0x7f 
2D7B    34 C0                     XOR         AL,0xc0 
2D7D    04 40                     ADD         AL,0x40 
2D7F    98                        CBW         
2D80    89 C3                     MOV         BX,AX 
2D82    D1 E3                     SHL         BX,0x01 
2D84    D1 E3                     SHL         BX,0x01 
2D86    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2D8B    8B 1D                     MOV         BX,word ptr [DI] 
2D8D    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2D90    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
2D93    89 46 FC                  MOV         word ptr -0x4[BP],AX 
2D96    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
2D99    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
2D9E    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
2DA3    89 46 EA                  MOV         word ptr -0x16[BP],AX 
2DA6    89 5E EC                  MOV         word ptr -0x14[BP],BX 
2DA9    30 C0                     XOR         AL,AL 
2DAB    88 46 EE                  MOV         byte ptr -0x12[BP],AL 
2DAE    30 E4                     XOR         AH,AH 
2DB0    89 46 F0                  MOV         word ptr -0x10[BP],AX 
2DB3    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2DB6    89 46 F2                  MOV         word ptr -0xe[BP],AX 
2DB9    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
2DBC    89 46 F4                  MOV         word ptr -0xc[BP],AX 
2DBF    8D 5E EA                  LEA         BX,-0x16[BP] 
2DC2    16                        PUSH        SS 
2DC3    53                        PUSH        BX 
2DC4    26 8B 9C 1C 02            MOV         BX,word ptr ES:0x21c[SI] 
2DC9    26 8B 8C 1E 02            MOV         CX,word ptr ES:0x21e[SI] 
2DCE    89 F8                     MOV         AX,DI 
2DD0    8C DA                     MOV         DX,DS 
2DD2    C5 76 FA                  LDS         SI,dword ptr -0x6[BP] 
2DD5    E9 CF 00                  JMP         L$492 
2DD8                          L$486:
2DD8    8B 84 18 02               MOV         AX,word ptr 0x218[SI] 
2DDC    8B 9C 1A 02               MOV         BX,word ptr 0x21a[SI] 
2DE0    85 DB                     TEST        BX,BX 
2DE2    75 04                     JNE         L$487 
2DE4    85 C0                     TEST        AX,AX 
2DE6    74 0A                     JE          L$488 
2DE8                          L$487:
2DE8    31 DB                     XOR         BX,BX 
2DEA    31 C9                     XOR         CX,CX 
2DEC    89 F0                     MOV         AX,SI 
2DEE    0E                        PUSH        CS 
2DEF    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
2DF2                          L$488:
2DF2    E9 B5 00                  JMP         L$493 

Routine Size: 205 bytes,    Routine Base: Interface_TEXT + 2D28

2DF5                          void far AppInterface::HandleDrag( int, int ):
2DF5    56                        PUSH        SI 
2DF6    57                        PUSH        DI 
2DF7    55                        PUSH        BP 
2DF8    89 E5                     MOV         BP,SP 
2DFA    83 EC 16                  SUB         SP,0x0016 
2DFD    89 C6                     MOV         SI,AX 
2DFF    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2E02    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2E05    89 4E F6                  MOV         word ptr -0xa[BP],CX 
2E08    8E DA                     MOV         DS,DX 
2E0A    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
2E0E    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
2E12    85 C0                     TEST        AX,AX 
2E14    75 04                     JNE         L$489 
2E16    85 DB                     TEST        BX,BX 
2E18    74 D8                     JE          L$488 
2E1A                          L$489:
2E1A    8B 9C 1C 02               MOV         BX,word ptr 0x21c[SI] 
2E1E    8B 8C 1E 02               MOV         CX,word ptr 0x21e[SI] 
2E22    89 F0                     MOV         AX,SI 
2E24    0E                        PUSH        CS 
2E25    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
2E28    84 C0                     TEST        AL,AL 
2E2A    75 13                     JNE         L$490 
2E2C    8D 5E F6                  LEA         BX,-0xa[BP] 
2E2F    16                        PUSH        SS 
2E30    53                        PUSH        BX 
2E31    8C D1                     MOV         CX,SS 
2E33    8D 5E FA                  LEA         BX,-0x6[BP] 
2E36    89 F0                     MOV         AX,SI 
2E38    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2E3B    0E                        PUSH        CS 
2E3C    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2E3F                          L$490:
2E3F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2E42    C5 9C 18 02               LDS         BX,dword ptr 0x218[SI] 
2E46    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
2E49    24 7F                     AND         AL,0x7f 
2E4B    34 C0                     XOR         AL,0xc0 
2E4D    04 40                     ADD         AL,0x40 
2E4F    98                        CBW         
2E50    89 C3                     MOV         BX,AX 
2E52    D1 E3                     SHL         BX,0x01 
2E54    D1 E3                     SHL         BX,0x01 
2E56    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2E5B    8B 1D                     MOV         BX,word ptr [DI] 
2E5D    89 5E FC                  MOV         word ptr -0x4[BP],BX 
2E60    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
2E63    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2E66    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
2E69    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
2E6E    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
2E73    89 46 EA                  MOV         word ptr -0x16[BP],AX 
2E76    89 5E EC                  MOV         word ptr -0x14[BP],BX 
2E79    C6 46 EE 02               MOV         byte ptr -0x12[BP],0x02 
2E7D                          L$491:
2E7D    C7 46 F0 00 00            MOV         word ptr -0x10[BP],0x0000 
2E82    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2E85    89 46 F2                  MOV         word ptr -0xe[BP],AX 
2E88    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2E8B    89 46 F4                  MOV         word ptr -0xc[BP],AX 
2E8E    8D 5E EA                  LEA         BX,-0x16[BP] 
2E91    16                        PUSH        SS 
2E92    53                        PUSH        BX 
2E93    26 8B 9C 18 02            MOV         BX,word ptr ES:0x218[SI] 
2E98    26 8B 8C 1A 02            MOV         CX,word ptr ES:0x21a[SI] 
2E9D    89 F8                     MOV         AX,DI 
2E9F    8C DA                     MOV         DX,DS 
2EA1    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
2EA4    8B 76 FC                  MOV         SI,word ptr -0x4[BP] 
2EA7                          L$492:
2EA7    FF 5C 1C                  CALL        dword ptr 0x1c[SI] 
2EAA                          L$493:
2EAA    89 EC                     MOV         SP,BP 
2EAC    5D                        POP         BP 
2EAD    5F                        POP         DI 
2EAE    5E                        POP         SI 
2EAF    CB                        RETF        

Routine Size: 187 bytes,    Routine Base: Interface_TEXT + 2DF5

2EB0                          void far AppInterface::HandleRelease( int, int ):
2EB0    56                        PUSH        SI 
2EB1    57                        PUSH        DI 
2EB2    55                        PUSH        BP 
2EB3    89 E5                     MOV         BP,SP 
2EB5    83 EC 16                  SUB         SP,0x0016 
2EB8    89 C6                     MOV         SI,AX 
2EBA    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2EBD    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2EC0    89 4E F6                  MOV         word ptr -0xa[BP],CX 
2EC3    8E DA                     MOV         DS,DX 
2EC5    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
2EC9    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
2ECD    85 C0                     TEST        AX,AX 
2ECF    75 04                     JNE         L$494 
2ED1    85 DB                     TEST        BX,BX 
2ED3    74 D5                     JE          L$493 
2ED5                          L$494:
2ED5    8B 9C 1C 02               MOV         BX,word ptr 0x21c[SI] 
2ED9    8B 8C 1E 02               MOV         CX,word ptr 0x21e[SI] 
2EDD    89 F0                     MOV         AX,SI 
2EDF    0E                        PUSH        CS 
2EE0    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
2EE3    84 C0                     TEST        AL,AL 
2EE5    75 13                     JNE         L$495 
2EE7    8D 5E F6                  LEA         BX,-0xa[BP] 
2EEA    16                        PUSH        SS 
2EEB    53                        PUSH        BX 
2EEC    8C D1                     MOV         CX,SS 
2EEE    8D 5E FA                  LEA         BX,-0x6[BP] 
2EF1    89 F0                     MOV         AX,SI 
2EF3    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2EF6    0E                        PUSH        CS 
2EF7    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2EFA                          L$495:
2EFA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2EFD    C5 9C 18 02               LDS         BX,dword ptr 0x218[SI] 
2F01    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
2F04    24 7F                     AND         AL,0x7f 
2F06    34 C0                     XOR         AL,0xc0 
2F08    04 40                     ADD         AL,0x40 
2F0A    98                        CBW         
2F0B    89 C3                     MOV         BX,AX 
2F0D    D1 E3                     SHL         BX,0x01 
2F0F    D1 E3                     SHL         BX,0x01 
2F11    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2F16    8B 1D                     MOV         BX,word ptr [DI] 
2F18    89 5E FC                  MOV         word ptr -0x4[BP],BX 
2F1B    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
2F1E    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2F21    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
2F24    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
2F29    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
2F2E    89 46 EA                  MOV         word ptr -0x16[BP],AX 
2F31    89 5E EC                  MOV         word ptr -0x14[BP],BX 
2F34    C6 46 EE 01               MOV         byte ptr -0x12[BP],0x01 
2F38    E9 42 FF                  JMP         L$491 

Routine Size: 139 bytes,    Routine Base: Interface_TEXT + 2EB0

2F3B                          void far AppInterface::UpdateAddressBar( URL const far & ):
2F3B    56                        PUSH        SI 
2F3C    57                        PUSH        DI 
2F3D    55                        PUSH        BP 
2F3E    89 E5                     MOV         BP,SP 
2F40    50                        PUSH        AX 
2F41    50                        PUSH        AX 
2F42    89 C6                     MOV         SI,AX 
2F44    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2F47    89 5E FC                  MOV         word ptr -0x4[BP],BX 
2F4A    89 CF                     MOV         DI,CX 
2F4C    05 04 00                  ADD         AX,0x0004 
2F4F    9A 00 00 00 00            CALL        strcpy_ 
2F54    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2F57    8B 04                     MOV         AX,word ptr [SI] 
2F59    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
2F5C    9A 00 00 00 00            CALL        void far Node::Redraw() 
2F61    BB 8A 03                  MOV         BX,offset L$604 
2F64    B9 00 00                  MOV         CX,Interface_DATA2 
2F67    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
2F6A    89 FA                     MOV         DX,DI 
2F6C    9A 00 00 00 00            CALL        strstr_ 
2F71    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2F74    89 84 0C 02               MOV         word ptr 0x20c[SI],AX 
2F78    89 94 0E 02               MOV         word ptr 0x20e[SI],DX 
2F7C    E9 2B FF                  JMP         L$493 

Routine Size: 68 bytes,    Routine Base: Interface_TEXT + 2F3B

2F7F                          void far AppInterface::UpdatePageScrollBar():
2F7F    53                        PUSH        BX 
2F80    56                        PUSH        SI 
2F81    57                        PUSH        DI 
2F82    89 C3                     MOV         BX,AX 
2F84    8E DA                     MOV         DS,DX 
2F86    C4 B7 14 02               LES         SI,dword ptr 0x214[BX] 
2F8A    8D BC E0 02               LEA         DI,0x2e0[SI] 
2F8E    26 8B 85 0C 10            MOV         AX,word ptr ES:0x100c[DI] 
2F93    26 2B 84 2C 1F            SUB         AX,word ptr ES:0x1f2c[SI] 
2F98    85 C0                     TEST        AX,AX 
2F9A    7D 02                     JGE         L$496 
2F9C    31 C0                     XOR         AX,AX 
2F9E                          L$496:
2F9E    C4 B7 64 02               LES         SI,dword ptr 0x264[BX] 
2FA2    8B 97 6A 02               MOV         DX,word ptr 0x26a[BX] 
2FA6    26 89 54 14               MOV         word ptr ES:0x14[SI],DX 
2FAA    C4 B7 64 02               LES         SI,dword ptr 0x264[BX] 
2FAE    26 89 44 16               MOV         word ptr ES:0x16[SI],AX 
2FB2    8B 87 64 02               MOV         AX,word ptr 0x264[BX] 
2FB6    8B 97 66 02               MOV         DX,word ptr 0x266[BX] 
2FBA    9A 00 00 00 00            CALL        void far Node::Redraw() 
2FBF    5F                        POP         DI 
2FC0    5E                        POP         SI 
2FC1    5B                        POP         BX 
2FC2    CB                        RETF        

Routine Size: 68 bytes,    Routine Base: Interface_TEXT + 2F7F

2FC3                          void far AppInterface::GenerateInterfaceNodes():
2FC3    53                        PUSH        BX 
2FC4    51                        PUSH        CX 
2FC5    56                        PUSH        SI 
2FC6    57                        PUSH        DI 
2FC7    55                        PUSH        BP 
2FC8    89 E5                     MOV         BP,SP 
2FCA    83 EC 1A                  SUB         SP,0x001a 
2FCD    50                        PUSH        AX 
2FCE    52                        PUSH        DX 
2FCF    B8 00 00                  MOV         AX,Interface_DATA2 
2FD2    50                        PUSH        AX 
2FD3    B8 8C 03                  MOV         AX,offset L$605 
2FD6    50                        PUSH        AX 
2FD7    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
2FDC    83 C4 04                  ADD         SP,0x0004 
2FDF    80 66 F1 00               AND         byte ptr -0xf[BP],0x00 
2FE3    C6 46 EF 01               MOV         byte ptr -0x11[BP],0x01 
2FE7    80 66 EE 00               AND         byte ptr -0x12[BP],0x00 
2FEB    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
2FF0    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
2FF3    88 46 F2                  MOV         byte ptr -0xe[BP],AL 
2FF6    BB 07 00                  MOV         BX,0x0007 
2FF9    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
2FFC    8C D2                     MOV         DX,SS 
2FFE    9A 00 00 00 00            CALL        SectionElement::Data far * far SectionElement::Construct( Allocator far &, SectionElement::Type ) 
3003    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3006    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3009    89 87 50 02               MOV         word ptr 0x250[BX],AX 
300D    89 97 52 02               MOV         word ptr 0x252[BX],DX 
3011    8B 87 50 02               MOV         AX,word ptr 0x250[BX] 
3015    89 DE                     MOV         SI,BX 
3017    8B B4 52 02               MOV         SI,word ptr 0x252[SI] 
301B    8C D1                     MOV         CX,SS 
301D    8D 5E EE                  LEA         BX,-0x12[BP] 
3020    89 F2                     MOV         DX,SI 
3022    9A 00 00 00 00            CALL        void far Node::SetStyle( ElementStyle const far & ) 
3027    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
302A    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
302D    FF B7 52 02               PUSH        word ptr 0x252[BX] 
3031    FF B7 50 02               PUSH        word ptr 0x250[BX] 
3035    B8 00 00                  MOV         AX,Interface_DATA2 
3038    50                        PUSH        AX 
3039    B8 A5 03                  MOV         AX,offset L$606 
303C    50                        PUSH        AX 
303D    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3042    83 C4 08                  ADD         SP,0x0008 
3045    31 C9                     XOR         CX,CX 
3047    BB 01 00                  MOV         BX,0x0001 
304A    B8 00 00                  MOV         AX,offset DataPack far Assets 
304D    8C D2                     MOV         DX,SS 
304F    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
3054    89 C7                     MOV         DI,AX 
3056    89 56 FC                  MOV         word ptr -0x4[BP],DX 
3059    31 C9                     XOR         CX,CX 
305B    31 DB                     XOR         BX,BX 
305D    B8 00 00                  MOV         AX,offset DataPack far Assets 
3060    8C D2                     MOV         DX,SS 
3062    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
3067    89 C6                     MOV         SI,AX 
3069    89 56 FE                  MOV         word ptr -0x2[BP],DX 
306C    52                        PUSH        DX 
306D    50                        PUSH        AX 
306E    FF 76 FC                  PUSH        word ptr -0x4[BP] 
3071    57                        PUSH        DI 
3072    B8 00 00                  MOV         AX,Interface_DATA2 
3075    50                        PUSH        AX 
3076    B8 C5 03                  MOV         AX,offset L$607 
3079    50                        PUSH        AX 
307A    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
307F    83 C4 0C                  ADD         SP,0x000c 
3082    B8 00 00                  MOV         AX,Interface_DATA2 
3085    50                        PUSH        AX 
3086    B8 EF 03                  MOV         AX,offset L$608 
3089    50                        PUSH        AX 
308A    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
308F    83 C4 04                  ADD         SP,0x0004 
3092    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3095    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3098    C6 87 6E 02 00            MOV         byte ptr 0x26e[BX],0x00 
309D    8D 87 6E 02               LEA         AX,0x26e[BX] 
30A1    C6 46 E6 01               MOV         byte ptr -0x1a[BP],0x01 
30A5    89 46 E7                  MOV         word ptr -0x19[BP],AX 
30A8    8C 5E E9                  MOV         word ptr -0x17[BP],DS 
30AB    FF 76 EC                  PUSH        word ptr -0x14[BP] 
30AE    FF 76 EA                  PUSH        word ptr -0x16[BP] 
30B1    FF 76 E8                  PUSH        word ptr -0x18[BP] 
30B4    FF 76 E6                  PUSH        word ptr -0x1a[BP] 
30B7    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
30BA    8C D2                     MOV         DX,SS 
30BC    9A 00 00 00 00            CALL        TextElement::Data far * far Allocator::Alloc<TextElement::Data far,MemBlockHandle far >( MemBlockHandle ) 
30C1    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
30C4    89 87 54 02               MOV         word ptr 0x254[BX],AX 
30C8    89 97 56 02               MOV         word ptr 0x256[BX],DX 
30CC    8B 9F 54 02               MOV         BX,word ptr 0x254[BX] 
30D0    8E DA                     MOV         DS,DX 
30D2    83 C3 03                  ADD         BX,0x0003 
30D5    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
30DA    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
30DD    89 07                     MOV         word ptr [BX],AX 
30DF    36 C4 16 00 00            LES         DX,dword ptr SS:VideoDriver far * far Platform::video 
30E4    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
30E7    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
30EA    C5 87 54 02               LDS         AX,dword ptr 0x254[BX] 
30EE    89 D3                     MOV         BX,DX 
30F0    26 8B 17                  MOV         DX,word ptr ES:[BX] 
30F3    89 C3                     MOV         BX,AX 
30F5    89 57 07                  MOV         word ptr 0x7[BX],DX 
30F8    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
30FB    8A 85 60 04               MOV         AL,byte ptr 0x460[DI] 
30FF    30 E4                     XOR         AH,AH 
3101    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3104    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3107    C5 BF 54 02               LDS         DI,dword ptr 0x254[BX] 
310B    89 45 09                  MOV         word ptr 0x9[DI],AX 
310E    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3111    C4 BF 50 02               LES         DI,dword ptr 0x250[BX] 
3115    C5 97 54 02               LDS         DX,dword ptr 0x254[BX] 
3119    26 8B 05                  MOV         AX,word ptr ES:[DI] 
311C    89 D3                     MOV         BX,DX 
311E    89 07                     MOV         word ptr [BX],AX 
3120    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3123    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3126    8B 8F 54 02               MOV         CX,word ptr 0x254[BX] 
312A    8B 87 56 02               MOV         AX,word ptr 0x256[BX] 
312E    8B BF 50 02               MOV         DI,word ptr 0x250[BX] 
3132    8B 97 52 02               MOV         DX,word ptr 0x252[BX] 
3136    89 CB                     MOV         BX,CX 
3138    89 C1                     MOV         CX,AX 
313A    89 F8                     MOV         AX,DI 
313C    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
3141    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3144    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3147    FF B7 56 02               PUSH        word ptr 0x256[BX] 
314B    FF B7 54 02               PUSH        word ptr 0x254[BX] 
314F    B8 00 00                  MOV         AX,Interface_DATA2 
3152    50                        PUSH        AX 
3153    B8 09 04                  MOV         AX,offset L$609 
3156    50                        PUSH        AX 
3157    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
315C    83 C4 08                  ADD         SP,0x0008 
315F    B8 00 00                  MOV         AX,Interface_DATA2 
3162    50                        PUSH        AX 
3163    B8 2A 04                  MOV         AX,offset L$610 
3166    50                        PUSH        AX 
3167    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
316C    83 C4 04                  ADD         SP,0x0004 
316F    B8 00 00                  MOV         AX,seg void far AppInterface::OnBackButtonPressed( Node far * ) 
3172    50                        PUSH        AX 
3173    B8 00 00                  MOV         AX,offset void far AppInterface::OnBackButtonPressed( Node far * ) 
3176    50                        PUSH        AX 
3177    BB 46 04                  MOV         BX,offset L$611 
317A    B9 00 00                  MOV         CX,Interface_DATA2 
317D    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
3180    8C D2                     MOV         DX,SS 
3182    9A 00 00 00 00            CALL        ButtonNode::Data far * far ButtonNode::Construct( Allocator far &, char const far *, void (far *)( )) 
3187    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
318A    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
318D    89 87 58 02               MOV         word ptr 0x258[BX],AX 
3191    89 97 5A 02               MOV         word ptr 0x25a[BX],DX 
3195    C4 87 50 02               LES         AX,dword ptr 0x250[BX] 
3199    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
319D    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
31A0    8E 9D 5A 02               MOV         DS,word ptr 0x25a[DI] 
31A4    89 C7                     MOV         DI,AX 
31A6    26 8B 05                  MOV         AX,word ptr ES:[DI] 
31A9    89 07                     MOV         word ptr [BX],AX 
31AB    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
31AE    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
31B1    8B 87 58 02               MOV         AX,word ptr 0x258[BX] 
31B5    8B 97 5A 02               MOV         DX,word ptr 0x25a[BX] 
31B9    9A 00 00 00 00            CALL        Coord far ButtonNode::CalculateSize( Node far * ) 
31BE    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
31C1    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
31C5    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
31C8    8E 9D 5A 02               MOV         DS,word ptr 0x25a[DI] 
31CC    89 47 07                  MOV         word ptr 0x7[BX],AX 
31CF    89 57 09                  MOV         word ptr 0x9[BX],DX 
31D2    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
31D5    89 FB                     MOV         BX,DI 
31D7    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
31DB    8E 9D 5A 02               MOV         DS,word ptr 0x25a[DI] 
31DF    C7 47 03 01 00            MOV         word ptr 0x3[BX],0x0001 
31E4    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
31E7    89 FB                     MOV         BX,DI 
31E9    8B 9F 54 02               MOV         BX,word ptr 0x254[BX] 
31ED    8E 9D 56 02               MOV         DS,word ptr 0x256[DI] 
31F1    8E 46 E2                  MOV         ES,word ptr -0x1e[BP] 
31F4    26 8B 95 58 02            MOV         DX,word ptr ES:0x258[DI] 
31F9    26 8B 8D 5A 02            MOV         CX,word ptr ES:0x25a[DI] 
31FE    8B 47 09                  MOV         AX,word ptr 0x9[BX] 
3201    8E D9                     MOV         DS,CX 
3203    89 D3                     MOV         BX,DX 
3205    89 47 05                  MOV         word ptr 0x5[BX],AX 
3208    06                        PUSH        ES 
3209    1F                        POP         DS 
320A    89 FB                     MOV         BX,DI 
320C    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
3210    8B 85 5A 02               MOV         AX,word ptr 0x25a[DI] 
3214    8B 95 50 02               MOV         DX,word ptr 0x250[DI] 
3218    8B 8D 52 02               MOV         CX,word ptr 0x252[DI] 
321C    89 4E FA                  MOV         word ptr -0x6[BP],CX 
321F    89 C1                     MOV         CX,AX 
3221    89 D0                     MOV         AX,DX 
3223    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
3226    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
322B    B8 00 00                  MOV         AX,seg void far AppInterface::OnForwardButtonPressed( Node far * ) 
322E    50                        PUSH        AX 
322F    B8 00 00                  MOV         AX,offset void far AppInterface::OnForwardButtonPressed( Node far * ) 
3232    50                        PUSH        AX 
3233    BB 4A 04                  MOV         BX,offset L$612 
3236    B9 00 00                  MOV         CX,Interface_DATA2 
3239    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
323C    8C D2                     MOV         DX,SS 
323E    9A 00 00 00 00            CALL        ButtonNode::Data far * far ButtonNode::Construct( Allocator far &, char const far *, void (far *)( )) 
3243    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3246    89 FB                     MOV         BX,DI 
3248    89 87 5C 02               MOV         word ptr 0x25c[BX],AX 
324C    89 97 5E 02               MOV         word ptr 0x25e[BX],DX 
3250    C4 87 50 02               LES         AX,dword ptr 0x250[BX] 
3254    8B 9F 5C 02               MOV         BX,word ptr 0x25c[BX] 
3258    8E 9D 5E 02               MOV         DS,word ptr 0x25e[DI] 
325C    89 C7                     MOV         DI,AX 
325E    26 8B 05                  MOV         AX,word ptr ES:[DI] 
3261    89 07                     MOV         word ptr [BX],AX 
3263    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3266    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3269    8B 87 5C 02               MOV         AX,word ptr 0x25c[BX] 
326D    8B 97 5E 02               MOV         DX,word ptr 0x25e[BX] 
3271    9A 00 00 00 00            CALL        Coord far ButtonNode::CalculateSize( Node far * ) 
3276    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3279    8B 9F 5C 02               MOV         BX,word ptr 0x25c[BX] 
327D    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
3280    8E 9D 5E 02               MOV         DS,word ptr 0x25e[DI] 
3284    89 47 07                  MOV         word ptr 0x7[BX],AX 
3287    89 57 09                  MOV         word ptr 0x9[BX],DX 
328A    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
328D    89 FB                     MOV         BX,DI 
328F    C5 BF 58 02               LDS         DI,dword ptr 0x258[BX] 
3293    8B 45 03                  MOV         AX,word ptr 0x3[DI] 
3296    03 45 07                  ADD         AX,word ptr 0x7[DI] 
3299    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
329C    C5 BF 5C 02               LDS         DI,dword ptr 0x25c[BX] 
32A0    40                        INC         AX 
32A1    40                        INC         AX 
32A2    89 45 03                  MOV         word ptr 0x3[DI],AX 
32A5    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
32A8    C4 87 54 02               LES         AX,dword ptr 0x254[BX] 
32AC    C5 BF 5C 02               LDS         DI,dword ptr 0x25c[BX] 
32B0    89 C3                     MOV         BX,AX 
32B2    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
32B6    89 45 05                  MOV         word ptr 0x5[DI],AX 
32B9    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
32BC    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
32BF    8B 87 5C 02               MOV         AX,word ptr 0x25c[BX] 
32C3    8B 8F 5E 02               MOV         CX,word ptr 0x25e[BX] 
32C7    8B BF 50 02               MOV         DI,word ptr 0x250[BX] 
32CB    8B 97 52 02               MOV         DX,word ptr 0x252[BX] 
32CF    89 C3                     MOV         BX,AX 
32D1    89 F8                     MOV         AX,DI 
32D3    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
32D8    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
32DB    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
32DE    FF B7 5E 02               PUSH        word ptr 0x25e[BX] 
32E2    FF B7 5C 02               PUSH        word ptr 0x25c[BX] 
32E6    FF B7 5A 02               PUSH        word ptr 0x25a[BX] 
32EA    FF B7 58 02               PUSH        word ptr 0x258[BX] 
32EE    B8 00 00                  MOV         AX,Interface_DATA2 
32F1    50                        PUSH        AX 
32F2    B8 4E 04                  MOV         AX,offset L$613 
32F5    50                        PUSH        AX 
32F6    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
32FB    83 C4 0C                  ADD         SP,0x000c 
32FE    B8 00 00                  MOV         AX,Interface_DATA2 
3301    50                        PUSH        AX 
3302    B8 7C 04                  MOV         AX,offset L$614 
3305    50                        PUSH        AX 
3306    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
330B    83 C4 04                  ADD         SP,0x0004 
330E    B8 00 00                  MOV         AX,seg void far AppInterface::OnAddressBarSubmit( Node far * ) 
3311    50                        PUSH        AX 
3312    B8 00 00                  MOV         AX,offset void far AppInterface::OnAddressBarSubmit( Node far * ) 
3315    50                        PUSH        AX 
3316    B8 FF 01                  MOV         AX,0x01ff 
3319    50                        PUSH        AX 
331A    83 C3 04                  ADD         BX,0x0004 
331D    8B 4E E2                  MOV         CX,word ptr -0x1e[BP] 
3320    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
3323    8C D2                     MOV         DX,SS 
3325    9A 00 00 00 00            CALL        TextFieldNode::Data far * far TextFieldNode::Construct( Allocator far &, char far *, int, void (far *)( )) 
332A    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
332D    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3330    89 07                     MOV         word ptr [BX],AX 
3332    89 57 02                  MOV         word ptr 0x2[BX],DX 
3335    C4 87 50 02               LES         AX,dword ptr 0x250[BX] 
3339    8B 1F                     MOV         BX,word ptr [BX] 
333B    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
333E    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
3341    89 C7                     MOV         DI,AX 
3343    26 8B 05                  MOV         AX,word ptr ES:[DI] 
3346    89 07                     MOV         word ptr [BX],AX 
3348    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
334B    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
334E    8B 9F 5C 02               MOV         BX,word ptr 0x25c[BX] 
3352    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
3355    8E 9D 5E 02               MOV         DS,word ptr 0x25e[DI] 
3359    8B 47 03                  MOV         AX,word ptr 0x3[BX] 
335C    03 47 07                  ADD         AX,word ptr 0x7[BX] 
335F    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3362    89 FB                     MOV         BX,DI 
3364    8B 1F                     MOV         BX,word ptr [BX] 
3366    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
3369    40                        INC         AX 
336A    40                        INC         AX 
336B    89 47 03                  MOV         word ptr 0x3[BX],AX 
336E    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3371    89 FB                     MOV         BX,DI 
3373    8B 9F 54 02               MOV         BX,word ptr 0x254[BX] 
3377    8E 85 56 02               MOV         ES,word ptr 0x256[DI] 
337B    C5 15                     LDS         DX,dword ptr [DI] 
337D    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
3381    89 D3                     MOV         BX,DX 
3383    89 47 05                  MOV         word ptr 0x5[BX],AX 
3386    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3389    89 FB                     MOV         BX,DI 
338B    8B 1F                     MOV         BX,word ptr [BX] 
338D    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
3390    36 C4 3E 00 00            LES         DI,dword ptr SS:VideoDriver far * far Platform::video 
3395    26 8B 05                  MOV         AX,word ptr ES:[DI] 
3398    2B 47 03                  SUB         AX,word ptr 0x3[BX] 
339B    48                        DEC         AX 
339C    89 47 07                  MOV         word ptr 0x7[BX],AX 
339F    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
33A2    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
33A5    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
33A9    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
33AC    8E 9D 5A 02               MOV         DS,word ptr 0x25a[DI] 
33B0    8E 46 E2                  MOV         ES,word ptr -0x1e[BP] 
33B3    26 8B 15                  MOV         DX,word ptr ES:[DI] 
33B6    26 8B 4D 02               MOV         CX,word ptr ES:0x2[DI] 
33BA    8B 47 09                  MOV         AX,word ptr 0x9[BX] 
33BD    8E D9                     MOV         DS,CX 
33BF    89 D3                     MOV         BX,DX 
33C1    89 47 09                  MOV         word ptr 0x9[BX],AX 
33C4    06                        PUSH        ES 
33C5    1F                        POP         DS 
33C6    89 FB                     MOV         BX,DI 
33C8    8B 07                     MOV         AX,word ptr [BX] 
33CA    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
33CD    8B BD 50 02               MOV         DI,word ptr 0x250[DI] 
33D1    8B 8F 52 02               MOV         CX,word ptr 0x252[BX] 
33D5    89 4E FA                  MOV         word ptr -0x6[BP],CX 
33D8    89 C3                     MOV         BX,AX 
33DA    89 D1                     MOV         CX,DX 
33DC    89 F8                     MOV         AX,DI 
33DE    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
33E1    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
33E6    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
33E9    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
33EC    FF 77 02                  PUSH        word ptr 0x2[BX] 
33EF    FF 37                     PUSH        word ptr [BX] 
33F1    B8 00 00                  MOV         AX,Interface_DATA2 
33F4    50                        PUSH        AX 
33F5    B8 98 04                  MOV         AX,offset L$615 
33F8    50                        PUSH        AX 
33F9    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
33FE    83 C4 08                  ADD         SP,0x0008 
3401    B8 00 00                  MOV         AX,Interface_DATA2 
3404    50                        PUSH        AX 
3405    B8 BB 04                  MOV         AX,offset L$616 
3408    50                        PUSH        AX 
3409    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
340E    83 C4 04                  ADD         SP,0x0004 
3411    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
3414    8C D2                     MOV         DX,SS 
3416    9A 00 00 00 00            CALL        StatusBarNode::Data far * far StatusBarNode::Construct( Allocator far & ) 
341B    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
341E    89 87 60 02               MOV         word ptr 0x260[BX],AX 
3422    89 97 62 02               MOV         word ptr 0x262[BX],DX 
3426    36 C4 3E 00 00            LES         DI,dword ptr SS:VideoDriver far * far Platform::video 
342B    C5 97 60 02               LDS         DX,dword ptr 0x260[BX] 
342F    26 8B 05                  MOV         AX,word ptr ES:[DI] 
3432    89 D3                     MOV         BX,DX 
3434    89 47 07                  MOV         word ptr 0x7[BX],AX 
3437    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
343A    8A 84 60 04               MOV         AL,byte ptr 0x460[SI] 
343E    30 E4                     XOR         AH,AH 
3440    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3443    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3446    C5 B7 60 02               LDS         SI,dword ptr 0x260[BX] 
344A    40                        INC         AX 
344B    40                        INC         AX 
344C    89 44 09                  MOV         word ptr 0x9[SI],AX 
344F    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3452    C5 B7 60 02               LDS         SI,dword ptr 0x260[BX] 
3456    C7 44 03 00 00            MOV         word ptr 0x3[SI],0x0000 
345B    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
345E    C5 B7 60 02               LDS         SI,dword ptr 0x260[BX] 
3462    36 C4 1E 00 00            LES         BX,dword ptr SS:VideoDriver far * far Platform::video 
3467    26 8B 47 02               MOV         AX,word ptr ES:0x2[BX] 
346B    2B 44 09                  SUB         AX,word ptr 0x9[SI] 
346E    89 44 05                  MOV         word ptr 0x5[SI],AX 
3471    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3474    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3477    8B 97 60 02               MOV         DX,word ptr 0x260[BX] 
347B    8B 8F 62 02               MOV         CX,word ptr 0x262[BX] 
347F    8B 87 50 02               MOV         AX,word ptr 0x250[BX] 
3483    8B B7 52 02               MOV         SI,word ptr 0x252[BX] 
3487    89 D3                     MOV         BX,DX 
3489    89 F2                     MOV         DX,SI 
348B    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
3490    16                        PUSH        SS 
3491    07                        POP         ES 
3492    8D 7E F4                  LEA         DI,-0xc[BP] 
3495    16                        PUSH        SS 
3496    1F                        POP         DS 
3497    8D 76 EE                  LEA         SI,-0x12[BP] 
349A    A5                        MOVSW       
349B    A5                        MOVSW       
349C    A4                        MOVSB       
349D    C6 46 F5 00               MOV         byte ptr -0xb[BP],0x00 
34A1    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
34A4    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
34A7    8B 87 60 02               MOV         AX,word ptr 0x260[BX] 
34AB    8B 97 62 02               MOV         DX,word ptr 0x262[BX] 
34AF    8C D1                     MOV         CX,SS 
34B1    8D 5E F4                  LEA         BX,-0xc[BP] 
34B4    9A 00 00 00 00            CALL        void far Node::SetStyle( ElementStyle const far & ) 
34B9    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
34BC    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
34BF    FF B7 62 02               PUSH        word ptr 0x262[BX] 
34C3    FF B7 60 02               PUSH        word ptr 0x260[BX] 
34C7    B8 00 00                  MOV         AX,Interface_DATA2 
34CA    50                        PUSH        AX 
34CB    B8 D6 04                  MOV         AX,offset L$617 
34CE    50                        PUSH        AX 
34CF    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
34D4    83 C4 08                  ADD         SP,0x0008 
34D7    B8 00 00                  MOV         AX,Interface_DATA2 
34DA    50                        PUSH        AX 
34DB    B8 F8 04                  MOV         AX,offset L$618 
34DE    50                        PUSH        AX 
34DF    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
34E4    83 C4 04                  ADD         SP,0x0004 
34E7    B8 00 00                  MOV         AX,seg void far AppInterface::OnScrollBarMoved( Node far * ) 
34EA    50                        PUSH        AX 
34EB    B8 00 00                  MOV         AX,offset void far AppInterface::OnScrollBarMoved( Node far * ) 
34EE    50                        PUSH        AX 
34EF    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
34F2    8B 9F 14 02               MOV         BX,word ptr 0x214[BX] 
34F6    8B 76 E4                  MOV         SI,word ptr -0x1c[BP] 
34F9    8E 9C 16 02               MOV         DS,word ptr 0x216[SI] 
34FD    8B 8F 50 02               MOV         CX,word ptr 0x250[BX] 
3501    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3504    89 F3                     MOV         BX,SI 
3506    8B 9F 6A 02               MOV         BX,word ptr 0x26a[BX] 
350A    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
350D    8C D2                     MOV         DX,SS 
350F    9A 00 00 00 00            CALL        ScrollBarNode::Data far * far ScrollBarNode::Construct( Allocator far &, int, int, void (far *)( )) 
3514    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3517    89 F3                     MOV         BX,SI 
3519    89 87 64 02               MOV         word ptr 0x264[BX],AX 
351D    89 97 66 02               MOV         word ptr 0x266[BX],DX 
3521    8B 9F 50 02               MOV         BX,word ptr 0x250[BX] 
3525    8E 84 52 02               MOV         ES,word ptr 0x252[SI] 
3529    8B B4 64 02               MOV         SI,word ptr 0x264[SI] 
352D    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
3530    8E 9D 66 02               MOV         DS,word ptr 0x266[DI] 
3534    26 8B 07                  MOV         AX,word ptr ES:[BX] 
3537    89 04                     MOV         word ptr [SI],AX 
3539    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
353C    89 FB                     MOV         BX,DI 
353E    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
3542    89 FE                     MOV         SI,DI 
3544    8E 9C 5A 02               MOV         DS,word ptr 0x25a[SI] 
3548    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
354B    03 47 09                  ADD         AX,word ptr 0x9[BX] 
354E    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3551    89 FB                     MOV         BX,DI 
3553    8B 9F 64 02               MOV         BX,word ptr 0x264[BX] 
3557    8E 9C 66 02               MOV         DS,word ptr 0x266[SI] 
355B    40                        INC         AX 
355C    40                        INC         AX 
355D    89 47 05                  MOV         word ptr 0x5[BX],AX 
3560    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3563    89 FB                     MOV         BX,DI 
3565    8B 9F 64 02               MOV         BX,word ptr 0x264[BX] 
3569    8E 9C 66 02               MOV         DS,word ptr 0x266[SI] 
356D    C7 47 07 10 00            MOV         word ptr 0x7[BX],0x0010 
3572    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3575    89 FB                     MOV         BX,DI 
3577    8B 9F 64 02               MOV         BX,word ptr 0x264[BX] 
357B    8E 9C 66 02               MOV         DS,word ptr 0x266[SI] 
357F    36 C4 36 00 00            LES         SI,dword ptr SS:VideoDriver far * far Platform::video 
3584    26 8B 44 02               MOV         AX,word ptr ES:0x2[SI] 
3588    2B 47 05                  SUB         AX,word ptr 0x5[BX] 
358B    8E 46 E2                  MOV         ES,word ptr -0x1e[BP] 
358E    89 FE                     MOV         SI,DI 
3590    26 8B B4 60 02            MOV         SI,word ptr ES:0x260[SI] 
3595    26 8E 85 62 02            MOV         ES,word ptr ES:0x262[DI] 
359A    26 2B 44 09               SUB         AX,word ptr ES:0x9[SI] 
359E    89 47 09                  MOV         word ptr 0x9[BX],AX 
35A1    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
35A4    89 FB                     MOV         BX,DI 
35A6    8B 9F 64 02               MOV         BX,word ptr 0x264[BX] 
35AA    89 FE                     MOV         SI,DI 
35AC    8E 9C 66 02               MOV         DS,word ptr 0x266[SI] 
35B0    36 C4 36 00 00            LES         SI,dword ptr SS:VideoDriver far * far Platform::video 
35B5    26 8B 04                  MOV         AX,word ptr ES:[SI] 
35B8    2B 47 07                  SUB         AX,word ptr 0x7[BX] 
35BB    89 47 03                  MOV         word ptr 0x3[BX],AX 
35BE    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
35C1    89 FB                     MOV         BX,DI 
35C3    8B 9F 64 02               MOV         BX,word ptr 0x264[BX] 
35C7    89 FE                     MOV         SI,DI 
35C9    8B 8C 66 02               MOV         CX,word ptr 0x266[SI] 
35CD    8B 84 50 02               MOV         AX,word ptr 0x250[SI] 
35D1    8B 94 52 02               MOV         DX,word ptr 0x252[SI] 
35D5    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
35DA    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
35DD    89 FB                     MOV         BX,DI 
35DF    FF B7 66 02               PUSH        word ptr 0x266[BX] 
35E3    FF B7 64 02               PUSH        word ptr 0x264[BX] 
35E7    B8 00 00                  MOV         AX,Interface_DATA2 
35EA    50                        PUSH        AX 
35EB    B8 16 05                  MOV         AX,offset L$619 
35EE    50                        PUSH        AX 
35EF    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
35F4    83 C4 08                  ADD         SP,0x0008 
35F7    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
35FA    C7 87 04 02 00 00         MOV         word ptr 0x204[BX],0x0000 
3600    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
3604    8E 9C 5A 02               MOV         DS,word ptr 0x25a[SI] 
3608    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
360B    03 47 09                  ADD         AX,word ptr 0x9[BX] 
360E    40                        INC         AX 
360F    40                        INC         AX 
3610    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3613    89 FB                     MOV         BX,DI 
3615    89 87 06 02               MOV         word ptr 0x206[BX],AX 
3619    8B B4 64 02               MOV         SI,word ptr 0x264[SI] 
361D    8E 87 66 02               MOV         ES,word ptr 0x266[BX] 
3621    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
3626    8B 07                     MOV         AX,word ptr [BX] 
3628    26 2B 44 07               SUB         AX,word ptr ES:0x7[SI] 
362C    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
362F    89 FB                     MOV         BX,DI 
3631    89 87 08 02               MOV         word ptr 0x208[BX],AX 
3635    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
363A    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
363D    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3640    89 FB                     MOV         BX,DI 
3642    2B 87 06 02               SUB         AX,word ptr 0x206[BX] 
3646    8B 9F 60 02               MOV         BX,word ptr 0x260[BX] 
364A    89 FE                     MOV         SI,DI 
364C    8E 9C 62 02               MOV         DS,word ptr 0x262[SI] 
3650    8B 57 09                  MOV         DX,word ptr 0x9[BX] 
3653    29 D0                     SUB         AX,DX 
3655    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3658    89 FB                     MOV         BX,DI 
365A    89 87 0A 02               MOV         word ptr 0x20a[BX],AX 
365E    89 87 6C 02               MOV         word ptr 0x26c[BX],AX 
3662    B8 00 00                  MOV         AX,Interface_DATA2 
3665    50                        PUSH        AX 
3666    B8 3B 05                  MOV         AX,offset L$620 
3669    50                        PUSH        AX 
366A    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
366F    83 C4 04                  ADD         SP,0x0004 
3672    9A 00 00 00 00            CALL        StylePool far & far StylePool::Get() 
3677    89 C3                     MOV         BX,AX 
3679    8E DA                     MOV         DS,DX 
367B    8B 47 18                  MOV         AX,word ptr 0x18[BX] 
367E    89 47 1A                  MOV         word ptr 0x1a[BX],AX 
3681    B8 00 00                  MOV         AX,Interface_DATA2 
3684    50                        PUSH        AX 
3685    B8 5B 05                  MOV         AX,offset L$621 
3688    50                        PUSH        AX 
3689    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
368E    83 C4 04                  ADD         SP,0x0004 
3691    B8 00 00                  MOV         AX,Interface_DATA2 
3694    50                        PUSH        AX 
3695    B8 7A 05                  MOV         AX,offset L$622 
3698    50                        PUSH        AX 
3699    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
369E    83 C4 04                  ADD         SP,0x0004 
36A1    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
36A4    89 FB                     MOV         BX,DI 
36A6    8B 9F 50 02               MOV         BX,word ptr 0x250[BX] 
36AA    8B 94 52 02               MOV         DX,word ptr 0x252[SI] 
36AE    EB 0F                     JMP         L$498 
36B0                          L$497:
36B0    8E DA                     MOV         DS,DX 
36B2    80 4F 02 80               OR          byte ptr 0x2[BX],0x80 
36B6    89 D8                     MOV         AX,BX 
36B8    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
36BD    89 C3                     MOV         BX,AX 
36BF                          L$498:
36BF    85 D2                     TEST        DX,DX 
36C1    75 ED                     JNE         L$497 
36C3    85 DB                     TEST        BX,BX 
36C5    75 E9                     JNE         L$497 
36C7    B8 00 00                  MOV         AX,Interface_DATA2 
36CA    50                        PUSH        AX 
36CB    B8 9A 05                  MOV         AX,offset L$623 
36CE    E9 FA CA                  JMP         L$1 

Routine Size: 1806 bytes,    Routine Base: Interface_TEXT + 2FC3

36D1                          void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool ):
36D1    56                        PUSH        SI 
36D2    57                        PUSH        DI 
36D3    55                        PUSH        BP 
36D4    89 E5                     MOV         BP,SP 
36D6    83 EC 0A                  SUB         SP,0x000a 
36D9    89 C6                     MOV         SI,AX 
36DB    89 56 FE                  MOV         word ptr -0x2[BP],DX 
36DE    89 DF                     MOV         DI,BX 
36E0    89 4E FC                  MOV         word ptr -0x4[BP],CX 
36E3    B8 00 00                  MOV         AX,Interface_DATA2 
36E6    50                        PUSH        AX 
36E7    B8 B9 05                  MOV         AX,offset L$624 
36EA    50                        PUSH        AX 
36EB    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
36F0    83 C4 04                  ADD         SP,0x0004 
36F3    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
36F8    C4 0F                     LES         CX,dword ptr [BX] 
36FA    89 D8                     MOV         AX,BX 
36FC    8C DA                     MOV         DX,DS 
36FE    89 CB                     MOV         BX,CX 
3700    26 FF 5F 0C               CALL        dword ptr ES:0xc[BX] 
3704    80 7E 0A 00               CMP         byte ptr 0xa[BP],0x00 
3708    74 24                     JE          L$499 
370A    B8 00 00                  MOV         AX,Interface_DATA2 
370D    50                        PUSH        AX 
370E    B8 D7 05                  MOV         AX,offset L$625 
3711    50                        PUSH        AX 
3712    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3717    83 C4 04                  ADD         SP,0x0004 
371A    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
371F    C5 47 04                  LDS         AX,dword ptr 0x4[BX] 
3722    89 C3                     MOV         BX,AX 
3724    C4 4F 0A                  LES         CX,dword ptr 0xa[BX] 
3727    8C DA                     MOV         DX,DS 
3729    89 CB                     MOV         BX,CX 
372B    26 FF 1F                  CALL        dword ptr ES:[BX] 
372E                          L$499:
372E    B8 00 00                  MOV         AX,Interface_DATA2 
3731    50                        PUSH        AX 
3732    B8 F0 05                  MOV         AX,offset L$626 
3735    50                        PUSH        AX 
3736    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
373B    83 C4 04                  ADD         SP,0x0004 
373E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3741    FF B4 52 02               PUSH        word ptr 0x252[SI] 
3745    FF B4 50 02               PUSH        word ptr 0x250[SI] 
3749    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
374D    8B 94 16 02               MOV         DX,word ptr 0x216[SI] 
3751    05 E0 02                  ADD         AX,0x02e0 
3754    89 FB                     MOV         BX,DI 
3756    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
3759    9A 00 00 00 00            CALL        void far PageRenderer::DrawAll( DrawContext far &, Node far * ) 
375E    B8 00 00                  MOV         AX,Interface_DATA2 
3761    50                        PUSH        AX 
3762    B8 09 06                  MOV         AX,offset L$627 
3765    50                        PUSH        AX 
3766    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
376B    83 C4 04                  ADD         SP,0x0004 
376E    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
3773    8A 57 09                  MOV         DL,byte ptr 0x9[BX] 
3776    B8 00 00                  MOV         AX,Interface_DATA2 
3779    50                        PUSH        AX 
377A    B8 21 06                  MOV         AX,offset L$628 
377D    50                        PUSH        AX 
377E    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3783    83 C4 04                  ADD         SP,0x0004 
3786    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
3789    8B 1D                     MOV         BX,word ptr [DI] 
378B    89 5E F6                  MOV         word ptr -0xa[BP],BX 
378E    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
3791    8B 5F 0A                  MOV         BX,word ptr 0xa[BX] 
3794    89 5E F8                  MOV         word ptr -0x8[BP],BX 
3797    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
379A    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
379D    89 46 FA                  MOV         word ptr -0x6[BP],AX 
37A0    88 D3                     MOV         BL,DL 
37A2    30 FF                     XOR         BH,BH 
37A4    53                        PUSH        BX 
37A5    36 C4 1E 00 00            LES         BX,dword ptr SS:VideoDriver far * far Platform::video 
37AA    26 FF 37                  PUSH        word ptr ES:[BX] 
37AD    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
37B0    26 8B 84 06 02            MOV         AX,word ptr ES:0x206[SI] 
37B5    48                        DEC         AX 
37B6    50                        PUSH        AX 
37B7    31 C0                     XOR         AX,AX 
37B9    50                        PUSH        AX 
37BA    89 FB                     MOV         BX,DI 
37BC    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
37BF    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
37C2    8C DA                     MOV         DX,DS 
37C4    C5 76 F8                  LDS         SI,dword ptr -0x8[BP] 
37C7    FF 5C 04                  CALL        dword ptr 0x4[SI] 
37CA    B8 00 00                  MOV         AX,Interface_DATA2 
37CD    50                        PUSH        AX 
37CE    B8 3C 06                  MOV         AX,offset L$629 
37D1    50                        PUSH        AX 
37D2    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
37D7    83 C4 04                  ADD         SP,0x0004 
37DA    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
37DF    C4 37                     LES         SI,dword ptr [BX] 
37E1    89 D8                     MOV         AX,BX 
37E3    8C DA                     MOV         DX,DS 
37E5    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
37E9    B8 00 00                  MOV         AX,Interface_DATA2 
37EC    50                        PUSH        AX 
37ED    B8 5A 06                  MOV         AX,offset L$630 
37F0    50                        PUSH        AX 
37F1    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
37F6    83 C4 04                  ADD         SP,0x0004 
37F9    E9 39 E8                  JMP         L$317 

Routine Size: 299 bytes,    Routine Base: Interface_TEXT + 36D1

37FC                          void far AppInterface::SetTitle( char const far * ):
37FC    56                        PUSH        SI 
37FD    57                        PUSH        DI 
37FE    55                        PUSH        BP 
37FF    89 E5                     MOV         BP,SP 
3801    83 EC 16                  SUB         SP,0x0016 
3804    89 C6                     MOV         SI,AX 
3806    89 56 FA                  MOV         word ptr -0x6[BP],DX 
3809    B8 50 00                  MOV         AX,0x0050 
380C    50                        PUSH        AX 
380D    8D BC 6E 02               LEA         DI,0x26e[SI] 
3811    89 F8                     MOV         AX,DI 
3813    9A 00 00 00 00            CALL        strncpy_ 
3818    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
381B    C6 84 BD 02 00            MOV         byte ptr 0x2bd[SI],0x00 
3820    8B 84 54 02               MOV         AX,word ptr 0x254[SI] 
3824    8B 94 56 02               MOV         DX,word ptr 0x256[SI] 
3828    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
382D    89 46 FC                  MOV         word ptr -0x4[BP],AX 
3830    89 56 FE                  MOV         word ptr -0x2[BP],DX 
3833    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
3836    8B 84 54 02               MOV         AX,word ptr 0x254[SI] 
383A    8B 94 56 02               MOV         DX,word ptr 0x256[SI] 
383E    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
3843    89 C3                     MOV         BX,AX 
3845    8E DA                     MOV         DS,DX 
3847    8A 07                     MOV         AL,byte ptr [BX] 
3849    34 80                     XOR         AL,0x80 
384B    04 80                     ADD         AL,0x80 
384D    98                        CBW         
384E    50                        PUSH        AX 
384F    89 FB                     MOV         BX,DI 
3851    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
3854    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
3857    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
385A    9A 00 00 00 00            CALL        int far Font::CalculateWidth( char const far *, FontStyle::Type ) 
385F    89 C3                     MOV         BX,AX 
3861    36 C5 3E 00 00            LDS         DI,dword ptr SS:VideoDriver far * far Platform::video 
3866    8B 05                     MOV         AX,word ptr [DI] 
3868    99                        CWD         
3869    2B C2                     SUB         AX,DX 
386B    D1 F8                     SAR         AX,0x01 
386D    89 C1                     MOV         CX,AX 
386F    89 D8                     MOV         AX,BX 
3871    99                        CWD         
3872    2B C2                     SUB         AX,DX 
3874    D1 F8                     SAR         AX,0x01 
3876    29 C1                     SUB         CX,AX 
3878    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
387B    C5 9C 54 02               LDS         BX,dword ptr 0x254[SI] 
387F    89 4F 03                  MOV         word ptr 0x3[BX],CX 
3882    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
3885    C5 9C 54 02               LDS         BX,dword ptr 0x254[SI] 
3889    83 7F 03 00               CMP         word ptr 0x3[BX],0x0000 
388D    7D 05                     JGE         L$500 
388F    C7 47 03 00 00            MOV         word ptr 0x3[BX],0x0000 
3894                          L$500:
3894    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
3899    8B 4F 04                  MOV         CX,word ptr 0x4[BX] 
389C    8B 7F 06                  MOV         DI,word ptr 0x6[BX] 
389F    8B 07                     MOV         AX,word ptr [BX] 
38A1    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
38A4    89 4E EA                  MOV         word ptr -0x16[BP],CX 
38A7    89 7E EC                  MOV         word ptr -0x14[BP],DI 
38AA    C7 46 EE 00 00            MOV         word ptr -0x12[BP],0x0000 
38AF    C7 46 F0 00 00            MOV         word ptr -0x10[BP],0x0000 
38B4    89 46 F2                  MOV         word ptr -0xe[BP],AX 
38B7    89 56 F4                  MOV         word ptr -0xc[BP],DX 
38BA    31 C0                     XOR         AX,AX 
38BC    89 46 F6                  MOV         word ptr -0xa[BP],AX 
38BF    89 46 F8                  MOV         word ptr -0x8[BP],AX 
38C2    36 C4 3E 00 00            LES         DI,dword ptr SS:InputDriver far * far Platform::input 
38C7    26 C5 1D                  LDS         BX,dword ptr ES:[DI] 
38CA    89 F8                     MOV         AX,DI 
38CC    8C C2                     MOV         DX,ES 
38CE    FF 5F 0C                  CALL        dword ptr 0xc[BX] 
38D1    36 C5 3E 00 00            LDS         DI,dword ptr SS:VideoDriver far * far Platform::video 
38D6    8A 45 08                  MOV         AL,byte ptr 0x8[DI] 
38D9    C4 5E EA                  LES         BX,dword ptr -0x16[BP] 
38DC    26 8B 57 0A               MOV         DX,word ptr ES:0xa[BX] 
38E0    89 56 FE                  MOV         word ptr -0x2[BP],DX 
38E3    26 8B 57 0C               MOV         DX,word ptr ES:0xc[BX] 
38E7    89 56 FC                  MOV         word ptr -0x4[BP],DX 
38EA    30 E4                     XOR         AH,AH 
38EC    50                        PUSH        AX 
38ED    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
38F0    26 8B 9C 54 02            MOV         BX,word ptr ES:0x254[SI] 
38F5    26 8B 84 56 02            MOV         AX,word ptr ES:0x256[SI] 
38FA    8E C0                     MOV         ES,AX 
38FC    26 FF 77 09               PUSH        word ptr ES:0x9[BX] 
3900    FF 35                     PUSH        word ptr [DI] 
3902    8E D8                     MOV         DS,AX 
3904    FF 77 05                  PUSH        word ptr 0x5[BX] 
3907    31 C0                     XOR         AX,AX 
3909    50                        PUSH        AX 
390A    8C D1                     MOV         CX,SS 
390C    8D 5E EA                  LEA         BX,-0x16[BP] 
390F    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
3912    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
3915    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
3918    8B 7E FE                  MOV         DI,word ptr -0x2[BP] 
391B    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
391E    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
3921    C4 BC 54 02               LES         DI,dword ptr 0x254[SI] 
3925    26 8A 45 02               MOV         AL,byte ptr ES:0x2[DI] 
3929    24 7F                     AND         AL,0x7f 
392B    34 C0                     XOR         AL,0xc0 
392D    04 40                     ADD         AL,0x40 
392F    98                        CBW         
3930    89 C3                     MOV         BX,AX 
3932    D1 E3                     SHL         BX,0x01 
3934    D1 E3                     SHL         BX,0x01 
3936    36 C5 B7 00 00            LDS         SI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
393B    8B 1C                     MOV         BX,word ptr [SI] 
393D    89 5E FE                  MOV         word ptr -0x2[BP],BX 
3940    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
3943    89 46 FC                  MOV         word ptr -0x4[BP],AX 
3946    06                        PUSH        ES 
3947    57                        PUSH        DI 
3948    8C D1                     MOV         CX,SS 
394A    8D 5E EA                  LEA         BX,-0x16[BP] 
394D    89 F0                     MOV         AX,SI 
394F    8C DA                     MOV         DX,DS 
3951    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
3954    8B 76 FE                  MOV         SI,word ptr -0x2[BP] 
3957    FF 1C                     CALL        dword ptr [SI] 
3959    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
395E    C4 37                     LES         SI,dword ptr [BX] 
3960    89 D8                     MOV         AX,BX 
3962    8C DA                     MOV         DX,DS 
3964    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
3968    E9 3F F5                  JMP         L$493 

Routine Size: 367 bytes,    Routine Base: Interface_TEXT + 37FC

396B                          bool far AppInterface::IsInterfaceNode( Node far * ):
396B    56                        PUSH        SI 
396C    89 C6                     MOV         SI,AX 
396E    8E DA                     MOV         DS,DX 
3970    8B 84 50 02               MOV         AX,word ptr 0x250[SI] 
3974    8B 94 52 02               MOV         DX,word ptr 0x252[SI] 
3978    39 D1                     CMP         CX,DX 
397A    75 04                     JNE         L$501 
397C    39 C3                     CMP         BX,AX 
397E    74 24                     JE          L$503 
3980                          L$501:
3980    85 C9                     TEST        CX,CX 
3982    75 04                     JNE         L$502 
3984    85 DB                     TEST        BX,BX 
3986    74 20                     JE          L$504 
3988                          L$502:
3988    8E C1                     MOV         ES,CX 
398A    83 C3 0B                  ADD         BX,0x000b 
398D    89 C2                     MOV         DX,AX 
398F    8B 84 52 02               MOV         AX,word ptr 0x252[SI] 
3993    26 8A 4F 02               MOV         CL,byte ptr ES:0x2[BX] 
3997    30 ED                     XOR         CH,CH 
3999    26 8B 1F                  MOV         BX,word ptr ES:[BX] 
399C    39 C3                     CMP         BX,AX 
399E    75 08                     JNE         L$504 
39A0    39 D1                     CMP         CX,DX 
39A2    75 04                     JNE         L$504 
39A4                          L$503:
39A4    B0 01                     MOV         AL,0x01 
39A6    5E                        POP         SI 
39A7    CB                        RETF        
39A8                          L$504:
39A8    30 C0                     XOR         AL,AL 
39AA    5E                        POP         SI 
39AB    CB                        RETF        

Routine Size: 65 bytes,    Routine Base: Interface_TEXT + 396B

39AC                          bool far AppInterface::FocusNode( Node far * ):
39AC    56                        PUSH        SI 
39AD    57                        PUSH        DI 
39AE    55                        PUSH        BP 
39AF    89 E5                     MOV         BP,SP 
39B1    83 EC 22                  SUB         SP,0x0022 
39B4    89 C6                     MOV         SI,AX 
39B6    89 56 FE                  MOV         word ptr -0x2[BP],DX 
39B9    89 5E FA                  MOV         word ptr -0x6[BP],BX 
39BC    89 4E FC                  MOV         word ptr -0x4[BP],CX 
39BF    8E DA                     MOV         DS,DX 
39C1    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
39C5    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
39C9    39 C8                     CMP         AX,CX 
39CB    75 08                     JNE         L$505 
39CD    3B 5E FA                  CMP         BX,word ptr -0x6[BP] 
39D0    75 03                     JNE         L$505 
39D2    E9 F4 00                  JMP         L$509 
39D5                          L$505:
39D5    85 C0                     TEST        AX,AX 
39D7    75 04                     JNE         L$506 
39D9    85 DB                     TEST        BX,BX 
39DB    74 5C                     JE          L$507 
39DD                          L$506:
39DD    8E D8                     MOV         DS,AX 
39DF    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
39E2    24 7F                     AND         AL,0x7f 
39E4    34 C0                     XOR         AL,0xc0 
39E6    04 40                     ADD         AL,0x40 
39E8    98                        CBW         
39E9    89 C3                     MOV         BX,AX 
39EB    D1 E3                     SHL         BX,0x01 
39ED    D1 E3                     SHL         BX,0x01 
39EF    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
39F4    8B 1D                     MOV         BX,word ptr [DI] 
39F6    89 5E F6                  MOV         word ptr -0xa[BP],BX 
39F9    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
39FC    89 46 F8                  MOV         word ptr -0x8[BP],AX 
39FF    8E C2                     MOV         ES,DX 
3A01    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
3A06    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
3A0B    89 46 DE                  MOV         word ptr -0x22[BP],AX 
3A0E    89 5E E0                  MOV         word ptr -0x20[BP],BX 
3A11    C6 46 E2 05               MOV         byte ptr -0x1e[BP],0x05 
3A15    31 C0                     XOR         AX,AX 
3A17    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
3A1A    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
3A1D    89 46 E8                  MOV         word ptr -0x18[BP],AX 
3A20    8D 5E DE                  LEA         BX,-0x22[BP] 
3A23    16                        PUSH        SS 
3A24    53                        PUSH        BX 
3A25    26 8B 9C 18 02            MOV         BX,word ptr ES:0x218[SI] 
3A2A    26 8B 8C 1A 02            MOV         CX,word ptr ES:0x21a[SI] 
3A2F    89 F8                     MOV         AX,DI 
3A31    8C DA                     MOV         DX,DS 
3A33    C5 7E F6                  LDS         DI,dword ptr -0xa[BP] 
3A36    FF 5D 1C                  CALL        dword ptr 0x1c[DI] 
3A39                          L$507:
3A39    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3A3C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3A3F    89 84 18 02               MOV         word ptr 0x218[SI],AX 
3A43    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
3A46    89 84 1A 02               MOV         word ptr 0x21a[SI],AX 
3A4A    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
3A4E    85 C0                     TEST        AX,AX 
3A50    75 04                     JNE         L$508 
3A52    85 DB                     TEST        BX,BX 
3A54    74 73                     JE          L$509 
3A56                          L$508:
3A56    8E D8                     MOV         DS,AX 
3A58    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
3A5B    24 7F                     AND         AL,0x7f 
3A5D    34 C0                     XOR         AL,0xc0 
3A5F    04 40                     ADD         AL,0x40 
3A61    98                        CBW         
3A62    89 C3                     MOV         BX,AX 
3A64    D1 E3                     SHL         BX,0x01 
3A66    D1 E3                     SHL         BX,0x01 
3A68    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
3A6D    8B 1D                     MOV         BX,word ptr [DI] 
3A6F    89 5E F6                  MOV         word ptr -0xa[BP],BX 
3A72    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
3A75    89 46 F8                  MOV         word ptr -0x8[BP],AX 
3A78    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
3A7B    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
3A80    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
3A85    89 46 EA                  MOV         word ptr -0x16[BP],AX 
3A88    89 5E EC                  MOV         word ptr -0x14[BP],BX 
3A8B    C6 46 EE 04               MOV         byte ptr -0x12[BP],0x04 
3A8F    31 C0                     XOR         AX,AX 
3A91    89 46 F0                  MOV         word ptr -0x10[BP],AX 
3A94    89 46 F2                  MOV         word ptr -0xe[BP],AX 
3A97    89 46 F4                  MOV         word ptr -0xc[BP],AX 
3A9A    8D 5E EA                  LEA         BX,-0x16[BP] 
3A9D    16                        PUSH        SS 
3A9E    53                        PUSH        BX 
3A9F    26 8B 9C 18 02            MOV         BX,word ptr ES:0x218[SI] 
3AA4    26 8B 8C 1A 02            MOV         CX,word ptr ES:0x21a[SI] 
3AA9    89 F8                     MOV         AX,DI 
3AAB    8C DA                     MOV         DX,DS 
3AAD    C5 7E F6                  LDS         DI,dword ptr -0xa[BP] 
3AB0    FF 5D 1C                  CALL        dword ptr 0x1c[DI] 
3AB3    84 C0                     TEST        AL,AL 
3AB5    75 12                     JNE         L$509 
3AB7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3ABA    C7 84 18 02 00 00         MOV         word ptr 0x218[SI],0x0000 
3AC0    C7 84 1A 02 00 00         MOV         word ptr 0x21a[SI],0x0000 
3AC6    E9 E1 F3                  JMP         L$493 
3AC9                          L$509:
3AC9    B0 01                     MOV         AL,0x01 
3ACB    E9 DC F3                  JMP         L$493 

Routine Size: 290 bytes,    Routine Base: Interface_TEXT + 39AC

3ACE                          void far AppInterface::OnBackButtonPressed( Node far * ):
3ACE    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
3AD2    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
3AD7    EA 00 00 00 00            JMP         void far App::PreviousPage() 

Routine Size: 14 bytes,    Routine Base: Interface_TEXT + 3ACE

3ADC                          void far AppInterface::OnForwardButtonPressed( Node far * ):
3ADC    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
3AE0    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
3AE5    EA 00 00 00 00            JMP         void far App::NextPage() 

Routine Size: 14 bytes,    Routine Base: Interface_TEXT + 3ADC

3AEA                          void far AppInterface::OnAddressBarSubmit( Node far * ):
3AEA    53                        PUSH        BX 
3AEB    51                        PUSH        CX 
3AEC    56                        PUSH        SI 
3AED    89 C3                     MOV         BX,AX 
3AEF    8E DA                     MOV         DS,DX 
3AF1    36 8B 0E 00 00            MOV         CX,word ptr SS:App far * far App::app 
3AF6    36 8B 36 02 00            MOV         SI,word ptr SS:App far * far App::app+0x2 
3AFB    31 C0                     XOR         AX,AX 
3AFD    50                        PUSH        AX 
3AFE    50                        PUSH        AX 
3AFF    FF 77 16                  PUSH        word ptr 0x16[BX] 
3B02    FF 77 14                  PUSH        word ptr 0x14[BX] 
3B05    31 DB                     XOR         BX,BX 
3B07    89 C8                     MOV         AX,CX 
3B09    89 F2                     MOV         DX,SI 
3B0B    9A 00 00 00 00            CALL        void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
3B10    89 C8                     MOV         AX,CX 
3B12    05 22 1D                  ADD         AX,0x1d22 
3B15    31 DB                     XOR         BX,BX 
3B17    31 C9                     XOR         CX,CX 
3B19    89 F2                     MOV         DX,SI 
3B1B    0E                        PUSH        CS 
3B1C    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
3B1F    E9 EE 03                  JMP         L$541 

Routine Size: 56 bytes,    Routine Base: Interface_TEXT + 3AEA

3B22                          void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ):
3B22    56                        PUSH        SI 
3B23    55                        PUSH        BP 
3B24    89 E5                     MOV         BP,SP 
3B26    89 C6                     MOV         SI,AX 
3B28    8E DA                     MOV         DS,DX 
3B2A    8A 46 08                  MOV         AL,byte ptr 0x8[BP] 
3B2D    85 C9                     TEST        CX,CX 
3B2F    75 04                     JNE         L$510 
3B31    85 DB                     TEST        BX,BX 
3B33    74 12                     JE          L$511 
3B35                          L$510:
3B35    98                        CBW         
3B36    50                        PUSH        AX 
3B37    8B 84 60 02               MOV         AX,word ptr 0x260[SI] 
3B3B    8B 94 62 02               MOV         DX,word ptr 0x262[SI] 
3B3F    9A 00 00 00 00            CALL        void far StatusBarNode::SetStatus( Node far *, char const far *, StatusBarNode::StatusType ) 
3B44    E9 80 D8                  JMP         L$231 
3B47                          L$511:
3B47    98                        CBW         
3B48    89 C3                     MOV         BX,AX 
3B4A    89 F0                     MOV         AX,SI 
3B4C    0E                        PUSH        CS 
3B4D    E8 00 00                  CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
3B50    E9 74 D8                  JMP         L$231 

Routine Size: 49 bytes,    Routine Base: Interface_TEXT + 3B22

3B53                          void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ):
3B53    51                        PUSH        CX 
3B54    56                        PUSH        SI 
3B55    89 C6                     MOV         SI,AX 
3B57    8E DA                     MOV         DS,DX 
3B59    88 D8                     MOV         AL,BL 
3B5B    98                        CBW         
3B5C    50                        PUSH        AX 
3B5D    8B 84 60 02               MOV         AX,word ptr 0x260[SI] 
3B61    8B 94 62 02               MOV         DX,word ptr 0x262[SI] 
3B65    BB 6C 06                  MOV         BX,offset L$631 
3B68    B9 00 00                  MOV         CX,Interface_DATA2 
3B6B    9A 00 00 00 00            CALL        void far StatusBarNode::SetStatus( Node far *, char const far *, StatusBarNode::StatusType ) 
3B70    5E                        POP         SI 
3B71    59                        POP         CX 
3B72    CB                        RETF        

Routine Size: 32 bytes,    Routine Base: Interface_TEXT + 3B53

3B73                          void far AppInterface::UpdateStatusBarNetwork():
3B73    53                        PUSH        BX 
3B74    89 C3                     MOV         BX,AX 
3B76    8E DA                     MOV         DS,DX 
3B78    8B 87 60 02               MOV         AX,word ptr 0x260[BX] 
3B7C    8B 97 62 02               MOV         DX,word ptr 0x262[BX] 
3B80    9A 00 00 00 00            CALL        void far StatusBarNode::UpdateNetworkStatus( Node far * ) 
3B85    5B                        POP         BX 
3B86    CB                        RETF        

Routine Size: 20 bytes,    Routine Base: Interface_TEXT + 3B73

3B87                          void far AppInterface::ScrollRelative( int ):
3B87    51                        PUSH        CX 
3B88    56                        PUSH        SI 
3B89    89 C6                     MOV         SI,AX 
3B8B    89 D1                     MOV         CX,DX 
3B8D    8E DA                     MOV         DS,DX 
3B8F    8B 84 6A 02               MOV         AX,word ptr 0x26a[SI] 
3B93    89 C2                     MOV         DX,AX 
3B95    01 DA                     ADD         DX,BX 
3B97    89 94 6A 02               MOV         word ptr 0x26a[SI],DX 
3B9B    85 D2                     TEST        DX,DX 
3B9D    7D 06                     JGE         L$512 
3B9F    C7 84 6A 02 00 00         MOV         word ptr 0x26a[SI],0x0000 
3BA5                          L$512:
3BA5    8E D9                     MOV         DS,CX 
3BA7    C5 9C 14 02               LDS         BX,dword ptr 0x214[SI] 
3BAB    81 C3 E0 02               ADD         BX,0x02e0 
3BAF    8B 9F 0C 10               MOV         BX,word ptr 0x100c[BX] 
3BB3    8E D9                     MOV         DS,CX 
3BB5    2B 9C 0A 02               SUB         BX,word ptr 0x20a[SI] 
3BB9    85 DB                     TEST        BX,BX 
3BBB    7D 02                     JGE         L$513 
3BBD    31 DB                     XOR         BX,BX 
3BBF                          L$513:
3BBF    8E D9                     MOV         DS,CX 
3BC1    3B 9C 6A 02               CMP         BX,word ptr 0x26a[SI] 
3BC5    7D 04                     JGE         L$514 
3BC7    89 9C 6A 02               MOV         word ptr 0x26a[SI],BX 
3BCB                          L$514:
3BCB    8E D9                     MOV         DS,CX 
3BCD    8B 9C 6A 02               MOV         BX,word ptr 0x26a[SI] 
3BD1    29 C3                     SUB         BX,AX 
3BD3    89 F0                     MOV         AX,SI 
3BD5    89 CA                     MOV         DX,CX 
3BD7    0E                        PUSH        CS 
3BD8    E8 00 00                  CALL        void far AppInterface::UpdatePageScrollBar() 
3BDB    8E D9                     MOV         DS,CX 
3BDD    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
3BE1    8B 94 16 02               MOV         DX,word ptr 0x216[SI] 
3BE5    05 E0 02                  ADD         AX,0x02e0 
3BE8    9A 00 00 00 00            CALL        void far PageRenderer::OnPageScroll( int ) 
3BED    5E                        POP         SI 
3BEE    59                        POP         CX 
3BEF    CB                        RETF        

Routine Size: 105 bytes,    Routine Base: Interface_TEXT + 3B87

3BF0                          void far AppInterface::ScrollAbsolute( int ):
3BF0    56                        PUSH        SI 
3BF1    89 C6                     MOV         SI,AX 
3BF3    8E DA                     MOV         DS,DX 
3BF5    2B 9C 6A 02               SUB         BX,word ptr 0x26a[SI] 
3BF9    74 04                     JE          L$515 
3BFB    0E                        PUSH        CS 
3BFC    E8 00 00                  CALL        void far AppInterface::ScrollRelative( int ) 
3BFF                          L$515:
3BFF    5E                        POP         SI 
3C00    CB                        RETF        

Routine Size: 17 bytes,    Routine Base: Interface_TEXT + 3BF0

3C01                          void far AppInterface::CycleNodes( int ):
3C01    51                        PUSH        CX 
3C02    56                        PUSH        SI 
3C03    57                        PUSH        DI 
3C04    55                        PUSH        BP 
3C05    89 E5                     MOV         BP,SP 
3C07    83 EC 1C                  SUB         SP,0x001c 
3C0A    89 C6                     MOV         SI,AX 
3C0C    89 56 F6                  MOV         word ptr -0xa[BP],DX 
3C0F    89 5E FC                  MOV         word ptr -0x4[BP],BX 
3C12    8E DA                     MOV         DS,DX 
3C14    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
3C18    89 5E FA                  MOV         word ptr -0x6[BP],BX 
3C1B    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
3C1F    89 46 F4                  MOV         word ptr -0xc[BP],AX 
3C22    85 C0                     TEST        AX,AX 
3C24    75 16                     JNE         L$516 
3C26    85 DB                     TEST        BX,BX 
3C28    75 12                     JNE         L$516 
3C2A    C5 9C 14 02               LDS         BX,dword ptr 0x214[SI] 
3C2E    8B 8F 5A 02               MOV         CX,word ptr 0x25a[BX] 
3C32    8B 87 5C 02               MOV         AX,word ptr 0x25c[BX] 
3C36    89 4E FA                  MOV         word ptr -0x6[BP],CX 
3C39    89 46 F4                  MOV         word ptr -0xc[BP],AX 
3C3C                          L$516:
3C3C    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
3C40    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
3C43    8B 94 18 02               MOV         DX,word ptr 0x218[SI] 
3C47    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
3C4B    85 C0                     TEST        AX,AX 
3C4D    75 04                     JNE         L$517 
3C4F    85 D2                     TEST        DX,DX 
3C51    74 4E                     JE          L$520 
3C53                          L$517:
3C53    8C D1                     MOV         CX,SS 
3C55    8D 5E EC                  LEA         BX,-0x14[BP] 
3C58    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3C5B    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
3C5E    9A 00 00 00 00            CALL        void far Node::CalculateEncapsulatingRect( Rect far & ) 
3C63    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
3C66    03 46 F2                  ADD         AX,word ptr -0xe[BP] 
3C69    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
3C6C    3B 84 6A 02               CMP         AX,word ptr 0x26a[SI] 
3C70    7C 11                     JL          L$518 
3C72    8B 84 6A 02               MOV         AX,word ptr 0x26a[SI] 
3C76    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
3C7A    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
3C7D    7C 04                     JL          L$518 
3C7F    B0 01                     MOV         AL,0x01 
3C81    EB 02                     JMP         L$519 
3C83                          L$518:
3C83    30 C0                     XOR         AL,AL 
3C85                          L$519:
3C85    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
3C88    84 C0                     TEST        AL,AL 
3C8A    75 15                     JNE         L$520 
3C8C    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
3C8F    C5 9C 14 02               LDS         BX,dword ptr 0x214[SI] 
3C93    8B 8F 5A 02               MOV         CX,word ptr 0x25a[BX] 
3C97    8B 87 5C 02               MOV         AX,word ptr 0x25c[BX] 
3C9B    89 4E FA                  MOV         word ptr -0x6[BP],CX 
3C9E    89 46 F4                  MOV         word ptr -0xc[BP],AX 
3CA1                          L$520:
3CA1    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
3CA5    75 06                     JNE         L$521 
3CA7    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
3CAB    74 32                     JE          L$524 
3CAD                          L$521:
3CAD    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
3CB0    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
3CB3    89 F0                     MOV         AX,SI 
3CB5    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
3CB8    0E                        PUSH        CS 
3CB9    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
3CBC    84 C0                     TEST        AL,AL 
3CBE    75 1F                     JNE         L$524 
3CC0                          L$522:
3CC0    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
3CC4    75 06                     JNE         L$523 
3CC6    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
3CCA    74 13                     JE          L$524 
3CCC                          L$523:
3CCC    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
3CD0    7E 10                     JLE         L$525 
3CD2    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3CD5    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
3CD8    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
3CDD    EB 0E                     JMP         L$526 
3CDF                          L$524:
3CDF    E9 D0 00                  JMP         L$536 
3CE2                          L$525:
3CE2    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3CE5    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
3CE8    9A 00 00 00 00            CALL        Node far * far Node::GetPreviousInTree() 
3CED                          L$526:
3CED    89 46 FA                  MOV         word ptr -0x6[BP],AX 
3CF0    89 56 F4                  MOV         word ptr -0xc[BP],DX 
3CF3    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
3CF7    75 06                     JNE         L$527 
3CF9    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
3CFD    74 C1                     JE          L$522 
3CFF                          L$527:
3CFF    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
3D02    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
3D05    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
3D08    24 7F                     AND         AL,0x7f 
3D0A    34 C0                     XOR         AL,0xc0 
3D0C    04 40                     ADD         AL,0x40 
3D0E    98                        CBW         
3D0F    89 C3                     MOV         BX,AX 
3D11    D1 E3                     SHL         BX,0x01 
3D13    D1 E3                     SHL         BX,0x01 
3D15    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
3D1A    8B 1D                     MOV         BX,word ptr [DI] 
3D1C    89 5E F8                  MOV         word ptr -0x8[BP],BX 
3D1F    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
3D22    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
3D25    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
3D28    89 F8                     MOV         AX,DI 
3D2A    8C DA                     MOV         DX,DS 
3D2C    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
3D2F    26 FF 5D 18               CALL        dword ptr ES:0x18[DI] 
3D33    84 C0                     TEST        AL,AL 
3D35    74 89                     JE          L$522 
3D37    8C D1                     MOV         CX,SS 
3D39    8D 5E E4                  LEA         BX,-0x1c[BP] 
3D3C    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3D3F    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
3D42    9A 00 00 00 00            CALL        void far Node::CalculateEncapsulatingRect( Rect far & ) 
3D47    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
3D4B    75 1F                     JNE         L$530 
3D4D    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
3D50    03 46 EA                  ADD         AX,word ptr -0x16[BP] 
3D53    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
3D56    3B 84 6A 02               CMP         AX,word ptr 0x26a[SI] 
3D5A    7D 03                     JGE         L$529 
3D5C                          L$528:
3D5C    E9 61 FF                  JMP         L$522 
3D5F                          L$529:
3D5F    8B 84 6A 02               MOV         AX,word ptr 0x26a[SI] 
3D63    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
3D67    3B 46 E6                  CMP         AX,word ptr -0x1a[BP] 
3D6A    7C F0                     JL          L$528 
3D6C                          L$530:
3D6C    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
3D6F    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
3D72    3B 84 6A 02               CMP         AX,word ptr 0x26a[SI] 
3D76    7D 04                     JGE         L$531 
3D78    89 C3                     MOV         BX,AX 
3D7A    EB 16                     JMP         L$532 
3D7C                          L$531:
3D7C    8B 84 6A 02               MOV         AX,word ptr 0x26a[SI] 
3D80    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
3D84    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
3D87    03 5E EA                  ADD         BX,word ptr -0x16[BP] 
3D8A    39 C3                     CMP         BX,AX 
3D8C    7E 0C                     JLE         L$533 
3D8E    2B 9C 0A 02               SUB         BX,word ptr 0x20a[SI] 
3D92                          L$532:
3D92    89 F0                     MOV         AX,SI 
3D94    8C DA                     MOV         DX,DS 
3D96    0E                        PUSH        CS 
3D97    E8 00 00                  CALL        void far AppInterface::ScrollAbsolute( int ) 
3D9A                          L$533:
3D9A    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
3D9D    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
3DA0    89 F0                     MOV         AX,SI 
3DA2    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
3DA5    0E                        PUSH        CS 
3DA6    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
3DA9    84 C0                     TEST        AL,AL 
3DAB    74 03                     JE          L$535 
3DAD                          L$534:
3DAD    E9 6A E0                  JMP         L$297 
3DB0                          L$535:
3DB0    EB AA                     JMP         L$528 
3DB2                          L$536:
3DB2    31 DB                     XOR         BX,BX 
3DB4    31 C9                     XOR         CX,CX 
3DB6    89 F0                     MOV         AX,SI 
3DB8    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
3DBB    0E                        PUSH        CS 
3DBC    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
3DBF    EB EC                     JMP         L$534 

Routine Size: 448 bytes,    Routine Base: Interface_TEXT + 3C01

3DC1                          void far AppInterface::OnScrollBarMoved( Node far * ):
3DC1    53                        PUSH        BX 
3DC2    56                        PUSH        SI 
3DC3    89 C3                     MOV         BX,AX 
3DC5    8E DA                     MOV         DS,DX 
3DC7    36 8B 36 00 00            MOV         SI,word ptr SS:App far * far App::app 
3DCC    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
3DD1    8E C2                     MOV         ES,DX 
3DD3    81 C6 22 1D               ADD         SI,0x1d22 
3DD7    8B 5F 14                  MOV         BX,word ptr 0x14[BX] 
3DDA    26 2B 9C 6A 02            SUB         BX,word ptr ES:0x26a[SI] 
3DDF    89 F0                     MOV         AX,SI 
3DE1    0E                        PUSH        CS 
3DE2    E8 00 00                  CALL        void far AppInterface::ScrollRelative( int ) 
3DE5    5E                        POP         SI 
3DE6    5B                        POP         BX 
3DE7    CB                        RETF        

Routine Size: 39 bytes,    Routine Base: Interface_TEXT + 3DC1

3DE8                          void far AppInterface::ToggleStatusAndTitleBar():
3DE8    53                        PUSH        BX 
3DE9    51                        PUSH        CX 
3DEA    56                        PUSH        SI 
3DEB    57                        PUSH        DI 
3DEC    55                        PUSH        BP 
3DED    89 E5                     MOV         BP,SP 
3DEF    83 EC 16                  SUB         SP,0x0016 
3DF2    89 C6                     MOV         SI,AX 
3DF4    89 56 FE                  MOV         word ptr -0x2[BP],DX 
3DF7    8E DA                     MOV         DS,DX 
3DF9    C5 9C 54 02               LDS         BX,dword ptr 0x254[SI] 
3DFD    8B 47 09                  MOV         AX,word ptr 0x9[BX] 
3E00    8E C2                     MOV         ES,DX 
3E02    26 C4 BC 60 02            LES         DI,dword ptr ES:0x260[SI] 
3E07    26 8B 55 09               MOV         DX,word ptr ES:0x9[DI] 
3E0B    83 7F 05 00               CMP         word ptr 0x5[BX],0x0000 
3E0F    7D 04                     JGE         L$537 
3E11    F7 D8                     NEG         AX 
3E13    F7 DA                     NEG         DX 
3E15                          L$537:
3E15    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3E18    C5 9C 54 02               LDS         BX,dword ptr 0x254[SI] 
3E1C    29 47 05                  SUB         word ptr 0x5[BX],AX 
3E1F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3E22    29 84 06 02               SUB         word ptr 0x206[SI],AX 
3E26    01 84 0A 02               ADD         word ptr 0x20a[SI],AX 
3E2A    C5 9C 58 02               LDS         BX,dword ptr 0x258[SI] 
3E2E    29 47 05                  SUB         word ptr 0x5[BX],AX 
3E31    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3E34    C5 9C 5C 02               LDS         BX,dword ptr 0x25c[SI] 
3E38    29 47 05                  SUB         word ptr 0x5[BX],AX 
3E3B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3E3E    C5 1C                     LDS         BX,dword ptr [SI] 
3E40    29 47 05                  SUB         word ptr 0x5[BX],AX 
3E43    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3E46    C5 9C 64 02               LDS         BX,dword ptr 0x264[SI] 
3E4A    29 47 05                  SUB         word ptr 0x5[BX],AX 
3E4D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3E50    C5 9C 64 02               LDS         BX,dword ptr 0x264[SI] 
3E54    01 47 09                  ADD         word ptr 0x9[BX],AX 
3E57    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3E5A    C5 9C 60 02               LDS         BX,dword ptr 0x260[SI] 
3E5E    01 57 05                  ADD         word ptr 0x5[BX],DX 
3E61    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3E64    C5 9C 64 02               LDS         BX,dword ptr 0x264[SI] 
3E68    01 57 09                  ADD         word ptr 0x9[BX],DX 
3E6B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3E6E    01 94 0A 02               ADD         word ptr 0x20a[SI],DX 
3E72    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
3E77    C4 3F                     LES         DI,dword ptr [BX] 
3E79    89 D8                     MOV         AX,BX 
3E7B    8C DA                     MOV         DX,DS 
3E7D    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
3E81    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
3E86    C4 7F 04                  LES         DI,dword ptr 0x4[BX] 
3E89    8B 07                     MOV         AX,word ptr [BX] 
3E8B    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
3E8E    89 7E EA                  MOV         word ptr -0x16[BP],DI 
3E91    8C 46 EC                  MOV         word ptr -0x14[BP],ES 
3E94    C7 46 EE 00 00            MOV         word ptr -0x12[BP],0x0000 
3E99    C7 46 F0 00 00            MOV         word ptr -0x10[BP],0x0000 
3E9E    89 46 F2                  MOV         word ptr -0xe[BP],AX 
3EA1    89 56 F4                  MOV         word ptr -0xc[BP],DX 
3EA4    31 C0                     XOR         AX,AX 
3EA6    89 46 F6                  MOV         word ptr -0xa[BP],AX 
3EA9    89 46 F8                  MOV         word ptr -0x8[BP],AX 
3EAC    26 8B 45 0A               MOV         AX,word ptr ES:0xa[DI] 
3EB0    89 46 FA                  MOV         word ptr -0x6[BP],AX 
3EB3    26 8B 45 0C               MOV         AX,word ptr ES:0xc[DI] 
3EB7    89 46 FC                  MOV         word ptr -0x4[BP],AX 
3EBA    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
3EBD    30 E4                     XOR         AH,AH 
3EBF    50                        PUSH        AX 
3EC0    FF 77 02                  PUSH        word ptr 0x2[BX] 
3EC3    FF 37                     PUSH        word ptr [BX] 
3EC5    30 C0                     XOR         AL,AL 
3EC7    50                        PUSH        AX 
3EC8    50                        PUSH        AX 
3EC9    8C D1                     MOV         CX,SS 
3ECB    8D 5E EA                  LEA         BX,-0x16[BP] 
3ECE    89 F8                     MOV         AX,DI 
3ED0    8C C2                     MOV         DX,ES 
3ED2    C5 7E FA                  LDS         DI,dword ptr -0x6[BP] 
3ED5    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
3ED8    B8 01 00                  MOV         AX,0x0001 
3EDB    50                        PUSH        AX 
3EDC    8C D1                     MOV         CX,SS 
3EDE    8D 5E EA                  LEA         BX,-0x16[BP] 
3EE1    89 F0                     MOV         AX,SI 
3EE3    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3EE6    0E                        PUSH        CS 
3EE7    E8 00 00                  CALL        void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool ) 
3EEA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3EED    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
3EF1    8B 94 16 02               MOV         DX,word ptr 0x216[SI] 
3EF5    05 E0 02                  ADD         AX,0x02e0 
3EF8    9A 00 00 00 00            CALL        void far PageRenderer::RefreshAll() 
3EFD                          L$538:
3EFD    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
3F02    C4 37                     LES         SI,dword ptr [BX] 
3F04    89 D8                     MOV         AX,BX 
3F06    8C DA                     MOV         DX,DS 
3F08    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
3F0C                          L$539:
3F0C    89 EC                     MOV         SP,BP 
3F0E                          L$540:
3F0E    5D                        POP         BP 
3F0F    5F                        POP         DI 
3F10                          L$541:
3F10    5E                        POP         SI 
3F11    59                        POP         CX 
3F12    5B                        POP         BX 
3F13    CB                        RETF        

Routine Size: 300 bytes,    Routine Base: Interface_TEXT + 3DE8

No disassembly errors

List of external references

SYMBOL
-------
App far * far App::app	1225 3AD0 3AD5 3ADE 3AE3 3AF4 3AF9 3DCA 3DCF 
AppConfig far App::config
			13FA 141D 1429 1450 1478 2A4A 2A5B 2A61 2A65 2AB9 2AC6 2AD9 2AE3 2AEA 2B0D 2B1A 2B24 2B37 2B41 2B48 
bool far AppInterface::FocusNode( Node far * )
			1192 14D8 2DF0 3B1D 3DA7 3DBD 
bool far AppInterface::HandleContextMenuKey( short unsigned )
			2029 
bool far AppInterface::IsInterfaceNode( Node far * )
			021E 025C 1354 13B6 16E0 2B7B 2D56 2E26 2EE1 3CBA 
bool far AppInterface::IsOverNode( Node far *, int, int )
			03CA 
bool far Node::IsPointInsideChildren( int, int )
			2B8D 2BEB 
ButtonNode::Data far * far ButtonNode::Construct( Allocator far &, char const far *, void (far *)( ))
			3183 323F 
char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]
			07F3 09BE 0B9B 0E84 22CB 2495 2674 2958 
char const far * far AppInterface::GetContextName( Node far *, bool )
			1513 
char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]
			066F 0677 2149 2151 
Coord far ButtonNode::CalculateSize( Node far * )
			31BA 3272 
DataPack far Assets	1535 1A1D 1C8B 1E61 304B 305E 
ElementStyle const far & far Node::GetStyle()
			383F 
Font far * far DataPack::GetFont( int, FontStyle::Type )
			153A 1A22 1C90 1E66 3050 3063 
Font far * far Node::GetStyleFont()
			3829 
GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result
			067D 06B9 06C3 06E0 0708 071D 0747 0756 0773 079A 07D4 0875 0884 088E 08AB 08D3 08E8 0912 0921 093E 0965 099F 0A2E 0A3B 0A54 0A60 0A6D 0A8D 0AB2 0AC7 0AF1 0B00 0B1D 0B44 0B7E 0CF6 0D40 0D4F 0D59 0D76 0D9B 0DB0 0DDA 0DE9 0E06 0E2D 0E67 0EE5 2157 2193 219D 21BA 21E2 21F7 2221 2230 224D 2274 22AE 234C 235B 2365 2382 23AA 23BF 23E9 23F8 2415 243C 2476 2505 2512 252B 2537 2544 2564 2589 259E 25C8 25D7 25F4 261B 2655 27D2 2814 2823 282D 284A 286F 2884 28AE 28BD 28DA 2901 293B 29B9 
InputDriver far * far Platform::input
			0274 032B 04CF 0557 05F8 0EFC 0F2C 0F37 0F42 0F85 1999 19D6 1A70 1D32 1E0E 1FBC 2010 36F6 37DD 38C5 395C 3E75 3F00 
int far AppInterface::PickContextMenuAction( int, int )
			1F8B 1FEC 
int far BuildContextMenuRows( char const far * far * )
			154A 1A32 1C6E 
int far Font::CalculateWidth( char const far *, FontStyle::Type )
			157B 385B 
int far GetContextMenuActionCount()
			1E89 1EDB 1F13 
MallocWrapper far MemoryManager::interfaceAllocator
			2FFA 30B8 317E 323A 3321 3412 350B 
memmove_		084E 0A19 0BF6 0EDE 2326 24F0 26CF 29B2 
Node far * far AppInterface::PickNode( int, int )
			0406 0490 0500 
Node far * far Node::GetNextInTree()
			124A 36B9 3CD9 
Node far * far Node::GetPreviousInTree()
			3CE9 
Node far * far SelectNode::GetActiveDropDownNode()
			2CA0 
NodeHandler far * far Node::nodeHandlers[]
			103A 2C2A 2CCE 2D89 2E59 2F14 3939 39F2 3A6B 3D18 
ScrollBarNode::Data far * far ScrollBarNode::Construct( Allocator far &, int, int, void (far *)( ))
			3510 
SectionElement::Data far * far SectionElement::Construct( Allocator far &, SectionElement::Type )
			2FFF 
StatusBarNode::Data far * far StatusBarNode::Construct( Allocator far & )
			3417 
strchr_			06A3 0A40 0C05 0C1C 0C3D 0CD7 217D 2517 26DF 26F6 2717 27B3 
strcpy_			06BE 06F8 078F 07B7 087A 0889 08C3 095A 0982 0A33 0A68 0AA5 0B39 0B61 0D45 0D54 0D8E 0E22 0E4A 2198 21D2 2269 2291 2351 2360 239A 2431 2459 250A 253F 257C 2610 2638 2819 2828 2862 28F6 291E 2F50 
strlen_			083D 0A08 0A59 0BE5 0C96 0ECD 2315 24DF 2530 26BE 2770 29A1 
strncpy_		1523 2074 3814 
strrchr_		0C7A 2754 
strstr_			068C 06E5 070D 0722 079F 07C7 0861 08B0 08D8 08ED 096A 0992 0A92 0AB7 0ACC 0B49 0B71 0C5B 0CC4 0D7B 0DA0 0DB5 0E32 0E5A 2166 21BF 21E7 21FC 2279 22A1 2338 2387 23AF 23C4 2441 2469 2569 258E 25A3 2620 2648 2735 27A0 284F 2874 2889 2906 292E 2F6D 
StylePool far & far StylePool::Get()
			3673 
TextElement::Data far * far Allocator::Alloc<TextElement::Data far,MemBlockHandle far >( MemBlockHandle )
			30BD 
TextFieldNode::Data far * far TextFieldNode::Construct( Allocator far &, char far *, int, void (far *)( ))
			3326 
VideoDriver far * far Platform::video
			0176 1170 1175 15D0 15F1 17E6 17F7 1971 19AE 1A3A 1CDA 2FEE 30E2 3393 3429 3465 3582 35B3 3624 3638 371D 3771 37A8 3864 3897 38D4 3E84 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			0629 064B 210D 2129 
void far App::DebugPumpNetwork()
			11C6 
void far App::DownloadURL( char const far * )
			29E2 
void far App::LoadImageNodeContent( Node far * )
			2A9A 
void far App::NextPage()20D8 3AE6 
void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			3B0C 
void far App::PreviousPage()
			1168 20C3 3AD8 
void far App::ReloadPage()
			11A5 
void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType )
			02A8 02B3 0F61 0FE7 3B4E 
void far AppInterface::CloseContextMenu( bool )
			01E8 14A7 1EC5 1F75 2009 20A1 
void far AppInterface::CycleNodes( int )
			11D7 
void far AppInterface::DrawContextMenu()
			1679 
void far AppInterface::DrawContextMenuRow( int )
			1EEA 1EF8 1FA8 1FB7 
void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool )
			01C2 19F2 3EE8 
void far AppInterface::ExecuteContextMenuAction( int )
			1F31 1FFB 
void far AppInterface::GenerateInterfaceNodes()
			0133 
void far AppInterface::HandleClick( int, int )
			051D 
void far AppInterface::HandleDrag( int, int )
			0552 
void far AppInterface::HandleRelease( int, int )
			0588 
void far AppInterface::OnAddressBarSubmit( Node far * )
			330F 3313 
void far AppInterface::OnBackButtonPressed( Node far * )
			3170 3174 
void far AppInterface::OnForwardButtonPressed( Node far * )
			322C 3230 
void far AppInterface::OnScrollBarMoved( Node far * )
			34E8 34EC 
void far AppInterface::OpenContextMenu( int, int, Node far *, bool )
			04C7 174C 
void far AppInterface::OpenContextMenuForKeyboard()
			1007 
void far AppInterface::RedrawAfterContextMenu()
			1792 
void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int )
			18FE 1919 1932 194E 
void far AppInterface::ScrollAbsolute( int )
			1126 129F 3D98 
void far AppInterface::ScrollRelative( int )
			120A 3BFD 3DE3 
void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType )
			0EF5 0F23 0F80 1670 2A81 2AB2 2B07 
void far AppInterface::SetTitle( char const far * )
			0161 
void far AppInterface::ToggleStatusAndTitleBar()
			11B3 
void far AppInterface::TransformScreenToPage( int far &, int far & )
			2BDD 2C9D 2D6D 2E3D 2EF8 
void far AppInterface::UpdateContextMenu( int, int, int )
			0384 
void far AppInterface::UpdatePageScrollBar()
			02BC 3BD9 
void far ImageDecoder::Allocate()
			2A6C 
void far MemoryDebugLog( char const far *, ... )
			0128 013E 014E 016C 01AC 01CD 165D 1770 18A8 208F 29C8 2A0E 2A34 2FD8 303E 307B 308B 3158 3168 32F7 3307 33FA 340A 34D0 34E0 35F0 366B 368A 369A 36EC 3713 3737 3767 377F 37D3 37F2 
void far MemoryManager::GenerateMemoryReport( char far * )
			11E7 
void far Node::AddChild( Node far * )
			313D 3227 32D4 33E2 348C 35D6 
void far Node::CalculateEncapsulatingRect( Rect far & )
			1701 3C5F 3D43 
void far Node::Redraw()	2F5D 2FBB 
void far Node::SetStyle( ElementStyle const far & )
			3023 34B5 
void far PageRenderer::DrawAll( DrawContext far &, Node far * )
			375A 
void far PageRenderer::MarkScreenRegionDirty( int, int, int, int )
			18CE 
void far PageRenderer::OnPageScroll( int )
			3BE9 
void far PageRenderer::RefreshAll()
			10E6 3EF9 
void far StatusBarNode::SetStatus( Node far *, char const far *, StatusBarNode::StatusType )
			3B40 3B6C 
void far StatusBarNode::UpdateNetworkStatus( Node far * )
			3B81 
void far VideoDriver::InvertVideoOutput()
			1178 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000000 bytes

Segment: _BSS PARA USE16 00000001 bytes
0000                          char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]:

BSS Size: 1 bytes

Segment: Interface_DATA1 PARA USE16 00000000 bytes

Segment: Interface_DATA2 BYTE USE16 0000066D bytes
0000                          L$542:
0000    42 4F 4F 54 20 75 69 20 67 65 6E 65 72 61 74 65 BOOT ui generate
0010    20 6E 6F 64 65 73 20 62 65 67 69 6E 00           nodes begin.
001D                          L$543:
001D    42 4F 4F 54 20 75 69 20 67 65 6E 65 72 61 74 65 BOOT ui generate
002D    20 6E 6F 64 65 73 20 64 6F 6E 65 00              nodes done.
0039                          L$544:
0039    42 4F 4F 54 20 75 69 20 73 65 74 20 74 69 74 6C BOOT ui set titl
0049    65 20 62 65 67 69 6E 00                         e begin.
0051                          L$545:
0051    4D 69 63 72 6F 57 65 62 00                      MicroWeb.
005A                          L$546:
005A    42 4F 4F 54 20 75 69 20 73 65 74 20 74 69 74 6C BOOT ui set titl
006A    65 20 64 6F 6E 65 00                            e done.
0071                          L$547:
0071    42 4F 4F 54 20 75 69 20 64 72 61 77 20 69 6E 74 BOOT ui draw int
0081    65 72 66 61 63 65 20 62 65 67 69 6E 00          erface begin.
008E                          L$548:
008E    42 4F 4F 54 20 75 69 20 64 72 61 77 20 69 6E 74 BOOT ui draw int
009E    65 72 66 61 63 65 20 64 6F 6E 65 00             erface done.
00AA                          L$549:
00AA    2E 2E 5C 2E 2E 5C 73 72 63 5C 4E 6F 64 65 73 5C ..\..\src\Nodes\
00BA    4C 69 6E 6B 4E 6F 64 65 2E 68 00                LinkNode.h.
00C5                          L$550:
00C5    3A 2F 2F 00                                     ://.
00C9                          L$551:
00C9    2F 2E 2F 00                                     /./.
00CD                          L$552:
00CD    2F 2E 2E 2F 00                                  /../.
00D2                          L$553:
00D2    3A 2F 2F 00                                     ://.
00D6                          L$554:
00D6    2F 2E 2E 2F 00                                  /../.
00DB                          L$555:
00DB    2F 2E 2E 2F 00                                  /../.
00E0                          L$556:
00E0    2F 2F 00                                        //.
00E3                          L$557:
00E3    68 74 74 70 3A 00                               http:.
00E9                          L$558:
00E9    3A 2F 2F 00                                     ://.
00ED                          L$559:
00ED    3A 2F 2F 00                                     ://.
00F1                          L$560:
00F1    68 74 74 70 3A 2F 2F 00                         http://.
00F9                          L$561:
00F9    52 65 61 6C 6C 79 20 51 75 69 74 20 5B 59 2F 4E Really Quit [Y/N
0109    3F 5D 00                                        ?].
010C                          L$562:
010C    52 65 61 6C 6C 79 20 51 75 69 74 20 5B 59 2F 4E Really Quit [Y/N
011C    3F 5D 00                                        ?].
011F                          L$563:
011F    52 65 61 6C 6C 79 20 51 75 69 74 20 5B 59 2F 4E Really Quit [Y/N
012F    3F 5D 00                                        ?].
0132                          L$564:
0132    70 61 67 65 00                                  page.
0137                          L$565:
0137    73 63 72 65 65 6E 00                            screen.
013E                          L$566:
013E    61 64 64 72 65 73 73 20 62 61 72 00             address bar.
014A                          L$567:
014A    73 74 61 74 75 73 20 62 61 72 00                status bar.
0155                          L$568:
0155    62 61 63 6B 20 62 75 74 74 6F 6E 00             back button.
0161                          L$569:
0161    66 6F 72 77 61 72 64 20 62 75 74 74 6F 6E 00    forward button.
0170                          L$570:
0170    73 63 72 6F 6C 6C 20 62 61 72 00                scroll bar.
017B                          L$571:
017B    6C 69 6E 6B 00                                  link.
0180                          L$572:
0180    69 6D 61 67 65 00                               image.
0186                          L$573:
0186    61 64 64 72 65 73 73 20 62 61 72 00             address bar.
0192                          L$574:
0192    74 65 78 74 20 66 69 65 6C 64 00                text field.
019D                          L$575:
019D    62 75 74 74 6F 6E 00                            button.
01A4                          L$576:
01A4    73 65 6C 65 63 74 00                            select.
01AB                          L$577:
01AB    63 68 65 63 6B 62 6F 78 00                      checkbox.
01B4                          L$578:
01B4    74 65 78 74 00                                  text.
01B9                          L$579:
01B9    69 6E 74 65 72 66 61 63 65 00                   interface.
01C3                          L$580:
01C3    70 61 67 65 00                                  page.
01C8                          L$581:
01C8    47 6F 20 42 61 63 6B 00                         Go Back.
01D0                          L$582:
01D0    47 6F 20 46 6F 72 77 61 72 64 00                Go Forward.
01DB                          L$583:
01DB    44 6F 77 6E 6C 6F 61 64 00                      Download.
01E4                          L$584:
01E4    49 6D 61 67 65 73 3A 20 4F 4E 00                Images: ON.
01EF                          L$585:
01EF    49 6D 61 67 65 73 3A 20 4F 46 46 00             Images: OFF.
01FB                          L$586:
01FB    4A 50 45 47 3A 20 4F 4E 00                      JPEG: ON.
0204                          L$587:
0204    4A 50 45 47 3A 20 4F 46 46 00                   JPEG: OFF.
020E                          L$588:
020E    4A 50 45 47 20 62 65 73 74 3A 20 4F 46 46 00    JPEG best: OFF.
021D                          L$589:
021D    4A 50 45 47 20 62 65 73 74 3A 20 4F 4E 00       JPEG best: ON.
022B                          L$590:
022B    43 54 58 20 6D 65 6E 75 20 6F 70 65 6E 20 78 3D CTX menu open x=
023B    25 64 20 79 3D 25 64 20 6E 6F 64 65 3D 25 70 20 %d y=%d node=%p 
024B    63 6F 6E 74 65 78 74 3D 25 73 00                context=%s.
0256                          L$591:
0256    43 54 58 20 6D 65 6E 75 20 63 6C 6F 73 65 20 72 CTX menu close r
0266    65 64 72 61 77 3D 25 64 20 63 6F 6E 74 65 78 74 edraw=%d context
0276    3D 25 73 00                                     =%s.
027A                          L$592:
027A    43 54 58 20 72 65 64 72 61 77 20 72 65 63 74 20 CTX redraw rect 
028A    78 3D 25 64 20 79 3D 25 64 20 77 3D 25 64 20 68 x=%d y=%d w=%d h
029A    3D 25 64 20 70 61 67 65 3D 25 64 00             =%d page=%d.
02A6                          L$593:
02A6    43 54 58 20 61 63 74 69 6F 6E 3D 25 64 20 6E 6F CTX action=%d no
02B6    64 65 3D 25 70 20 63 6F 6E 74 65 78 74 3D 25 73 de=%p context=%s
02C6    00                                              .
02C7                          L$594:
02C7    43 54 58 20 64 6F 77 6E 6C 6F 61 64 20 6C 69 6E CTX download lin
02D7    6B 20 75 72 6C 3D 25 73 00                      k url=%s.
02E0                          L$595:
02E0    43 54 58 20 64 6F 77 6E 6C 6F 61 64 20 63 75 72 CTX download cur
02F0    72 65 6E 74 20 75 72 6C 3D 25 73 00             rent url=%s.
02FC                          L$596:
02FC    43 54 58 20 64 6F 77 6E 6C 6F 61 64 20 75 6E 61 CTX download una
030C    76 61 69 6C 61 62 6C 65 20 63 75 72 72 65 6E 74 vailable current
031C    20 55 52 4C 20 65 6D 70 74 79 00                 URL empty.
0327                          L$597:
0327    4E 6F 20 63 75 72 72 65 6E 74 20 70 61 67 65 20 No current page 
0337    74 6F 20 64 6F 77 6E 6C 6F 61 64 00             to download.
0343                          L$598:
0343    49 6D 61 67 65 73 3A 20 4F 4E 00                Images: ON.
034E                          L$599:
034E    49 6D 61 67 65 73 3A 20 4F 46 46 00             Images: OFF.
035A                          L$600:
035A    4A 50 45 47 3A 20 4F 4E 00                      JPEG: ON.
0363                          L$601:
0363    4A 50 45 47 3A 20 4F 46 46 00                   JPEG: OFF.
036D                          L$602:
036D    4A 50 45 47 20 62 65 73 74 3A 20 4F 46 46 00    JPEG best: OFF.
037C                          L$603:
037C    4A 50 45 47 20 62 65 73 74 3A 20 4F 4E 00       JPEG best: ON.
038A                          L$604:
038A    23 00                                           #.
038C                          L$605:
038C    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 72 6F BOOT ui nodes ro
039C    6F 74 20 62 65 67 69 6E 00                      ot begin.
03A5                          L$606:
03A5    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 72 6F BOOT ui nodes ro
03B5    6F 74 20 64 6F 6E 65 20 72 6F 6F 74 3D 25 70 00 ot done root=%p.
03C5                          L$607:
03C5    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 66 6F BOOT ui nodes fo
03D5    6E 74 73 20 64 6F 6E 65 20 66 6F 6E 74 3D 25 70 nts done font=%p
03E5    20 73 6D 61 6C 6C 3D 25 70 00                    small=%p.
03EF                          L$608:
03EF    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 74 69 BOOT ui nodes ti
03FF    74 6C 65 20 62 65 67 69 6E 00                   tle begin.
0409                          L$609:
0409    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 74 69 BOOT ui nodes ti
0419    74 6C 65 20 64 6F 6E 65 20 6E 6F 64 65 3D 25 70 tle done node=%p
0429    00                                              .
042A                          L$610:
042A    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 62 75 BOOT ui nodes bu
043A    74 74 6F 6E 73 20 62 65 67 69 6E 00             ttons begin.
0446                          L$611:
0446    20 3C 20 00                                      < .
044A                          L$612:
044A    20 3E 20 00                                      > .
044E                          L$613:
044E    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 62 75 BOOT ui nodes bu
045E    74 74 6F 6E 73 20 64 6F 6E 65 20 62 61 63 6B 3D ttons done back=
046E    25 70 20 66 6F 72 77 61 72 64 3D 25 70 00       %p forward=%p.
047C                          L$614:
047C    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 61 64 BOOT ui nodes ad
048C    64 72 65 73 73 20 62 65 67 69 6E 00             dress begin.
0498                          L$615:
0498    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 61 64 BOOT ui nodes ad
04A8    64 72 65 73 73 20 64 6F 6E 65 20 6E 6F 64 65 3D dress done node=
04B8    25 70 00                                        %p.
04BB                          L$616:
04BB    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 73 74 BOOT ui nodes st
04CB    61 74 75 73 20 62 65 67 69 6E 00                atus begin.
04D6                          L$617:
04D6    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 73 74 BOOT ui nodes st
04E6    61 74 75 73 20 64 6F 6E 65 20 6E 6F 64 65 3D 25 atus done node=%
04F6    70 00                                           p.
04F8                          L$618:
04F8    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 73 63 BOOT ui nodes sc
0508    72 6F 6C 6C 62 61 72 20 62 65 67 69 6E 00       rollbar begin.
0516                          L$619:
0516    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 73 63 BOOT ui nodes sc
0526    72 6F 6C 6C 62 61 72 20 64 6F 6E 65 20 6E 6F 64 rollbar done nod
0536    65 3D 25 70 00                                  e=%p.
053B                          L$620:
053B    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 6D 61 BOOT ui nodes ma
054B    72 6B 20 73 74 79 6C 65 73 20 62 65 67 69 6E 00 rk styles begin.
055B                          L$621:
055B    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 6D 61 BOOT ui nodes ma
056B    72 6B 20 73 74 79 6C 65 73 20 64 6F 6E 65 00    rk styles done.
057A                          L$622:
057A    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 6D 61 BOOT ui nodes ma
058A    72 6B 20 6C 61 79 6F 75 74 20 62 65 67 69 6E 00 rk layout begin.
059A                          L$623:
059A    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 6D 61 BOOT ui nodes ma
05AA    72 6B 20 6C 61 79 6F 75 74 20 64 6F 6E 65 00    rk layout done.
05B9                          L$624:
05B9    42 4F 4F 54 20 75 69 20 64 72 61 77 20 68 69 64 BOOT ui draw hid
05C9    65 20 6D 6F 75 73 65 20 62 65 67 69 6E 00       e mouse begin.
05D7                          L$625:
05D7    42 4F 4F 54 20 75 69 20 64 72 61 77 20 63 6C 65 BOOT ui draw cle
05E7    61 72 20 62 65 67 69 6E 00                      ar begin.
05F0                          L$626:
05F0    42 4F 4F 54 20 75 69 20 64 72 61 77 20 6E 6F 64 BOOT ui draw nod
0600    65 73 20 62 65 67 69 6E 00                      es begin.
0609                          L$627:
0609    42 4F 4F 54 20 75 69 20 64 72 61 77 20 6E 6F 64 BOOT ui draw nod
0619    65 73 20 64 6F 6E 65 00                         es done.
0621                          L$628:
0621    42 4F 4F 54 20 75 69 20 64 72 61 77 20 64 69 76 BOOT ui draw div
0631    69 64 65 72 20 62 65 67 69 6E 00                ider begin.
063C                          L$629:
063C    42 4F 4F 54 20 75 69 20 64 72 61 77 20 73 68 6F BOOT ui draw sho
064C    77 20 6D 6F 75 73 65 20 62 65 67 69 6E 00       w mouse begin.
065A                          L$630:
065A    42 4F 4F 54 20 75 69 20 64 72 61 77 20 64 6F 6E BOOT ui draw don
066A    65 00                                           e.
066C                          L$631:
066C    00                                              .

File contains no line numbers.
Comdat: far MemBlockHandle::MemBlockHandle( MemBlockHandle const far & ) SEGMENT ANY 'Interface_TEXT' 00000018 bytes
0000                          L$632:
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
0015    75 04                     JNE         L$633 
0017    85 C0                     TEST        AX,AX 
0019    74 39                     JE          L$635 
001B                          L$633:
001B    89 C3                     MOV         BX,AX 
001D    89 D1                     MOV         CX,DX 
001F    B8 1E 00                  MOV         AX,0x001e 
0022    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0027    85 D2                     TEST        DX,DX 
0029    75 04                     JNE         L$634 
002B    85 C0                     TEST        AX,AX 
002D    74 29                     JE          L$636 
002F                          L$634:
002F    BB 01 00                  MOV         BX,0x0001 
0032    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
0037    05 14 00                  ADD         AX,0x0014 
003A    8C D1                     MOV         CX,SS 
003C    8D 5E 0E                  LEA         BX,0xe[BP] 
003F    9A 00 00 00 00            CALL        L$632 
0044    8E DA                     MOV         DS,DX 
0046    89 C3                     MOV         BX,AX 
0048    83 EB 14                  SUB         BX,0x0014 
004B    C7 47 1C FF FF            MOV         word ptr 0x1c[BX],0xffff 
0050    89 D8                     MOV         AX,BX 
0052    EB 04                     JMP         L$636 
0054                          L$635:
0054    31 C0                     XOR         AX,AX 
0056    31 D2                     XOR         DX,DX 
0058                          L$636:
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
0012    75 04                     JNE         L$637 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$638 
0018                          L$637:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$639 
0026                          L$638:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$639:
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
0012    75 04                     JNE         L$640 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$641 
0018                          L$640:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$642 
0026                          L$641:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$642:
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
			Interface_TEXT		000039AC
bool far AppInterface::HandleContextMenuKey( short unsigned )
			Interface_TEXT		00001E9A
bool far AppInterface::IsInterfaceNode( Node far * )
			Interface_TEXT		0000396B
bool far AppInterface::IsOverNode( Node far *, int, int )
			Interface_TEXT		00002B60
char const far * far AppInterface::GetContextName( Node far *, bool )
			Interface_TEXT		000012BA
far AppInterface::AppInterface( App far & )
			Interface_TEXT		00000000
int far AppInterface::PickContextMenuAction( int, int )
			Interface_TEXT		00001E21
Node far * far AppInterface::PickNode( int, int )
			Interface_TEXT		00002BFB
void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType )
			Interface_TEXT		00003B53
void far AppInterface::CloseContextMenu( bool )
			Interface_TEXT		00001751
void far AppInterface::CycleNodes( int )
			Interface_TEXT		00003C01
void far AppInterface::DrawContextMenu()
			Interface_TEXT		000019FC
void far AppInterface::DrawContextMenuRow( int )
			Interface_TEXT		00001C58
void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool )
			Interface_TEXT		000036D1
void far AppInterface::ExecuteContextMenuAction( int )
			Interface_TEXT		00002048
void far AppInterface::GenerateInterfaceNodes()
			Interface_TEXT		00002FC3
void far AppInterface::HandleClick( int, int )
			Interface_TEXT		00002D28
void far AppInterface::HandleDrag( int, int )
			Interface_TEXT		00002DF5
void far AppInterface::HandleRelease( int, int )
			Interface_TEXT		00002EB0
void far AppInterface::Init()
			Interface_TEXT		00000111
void far AppInterface::OnAddressBarSubmit( Node far * )
			Interface_TEXT		00003AEA
void far AppInterface::OnBackButtonPressed( Node far * )
			Interface_TEXT		00003ACE
void far AppInterface::OnForwardButtonPressed( Node far * )
			Interface_TEXT		00003ADC
void far AppInterface::OnScrollBarMoved( Node far * )
			Interface_TEXT		00003DC1
void far AppInterface::OpenContextMenu( int, int, Node far *, bool )
			Interface_TEXT		00001486
void far AppInterface::OpenContextMenuForKeyboard()
			Interface_TEXT		00001683
void far AppInterface::RedrawAfterContextMenu()
			Interface_TEXT		00001796
void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int )
			Interface_TEXT		00001953
void far AppInterface::Reset()
			Interface_TEXT		000001D7
void far AppInterface::ScrollAbsolute( int )
			Interface_TEXT		00003BF0
void far AppInterface::ScrollRelative( int )
			Interface_TEXT		00003B87
void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType )
			Interface_TEXT		00003B22
void far AppInterface::SetTitle( char const far * )
			Interface_TEXT		000037FC
void far AppInterface::ToggleStatusAndTitleBar()
			Interface_TEXT		00003DE8
void far AppInterface::TransformScreenToPage( int far &, int far & )
			Interface_TEXT		00002CFF
void far AppInterface::Update()
			Interface_TEXT		00000317
void far AppInterface::UpdateAddressBar( URL const far & )
			Interface_TEXT		00002F3B
void far AppInterface::UpdateContextMenu( int, int, int )
			Interface_TEXT		00001F54
void far AppInterface::UpdatePageScrollBar()
			Interface_TEXT		00002F7F
void far AppInterface::UpdateStatusBarNetwork()
			Interface_TEXT		00003B73
