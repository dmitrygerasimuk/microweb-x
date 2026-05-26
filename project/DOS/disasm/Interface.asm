Module: F:\DOS\MICROWEB\dev\src\Interface.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Interface_TEXT BYTE USE16 00003DF5 bytes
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
0123    B8 00 00                  MOV         AX,offset L$519 
0126    50                        PUSH        AX 
0127    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
012C    83 C4 04                  ADD         SP,0x0004 
012F    89 F0                     MOV         AX,SI 
0131    0E                        PUSH        CS 
0132    E8 00 00                  CALL        void far AppInterface::GenerateInterfaceNodes() 
0135    B8 00 00                  MOV         AX,Interface_DATA2 
0138    50                        PUSH        AX 
0139    B8 1D 00                  MOV         AX,offset L$520 
013C    50                        PUSH        AX 
013D    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0142    83 C4 04                  ADD         SP,0x0004 
0145    B8 00 00                  MOV         AX,Interface_DATA2 
0148    50                        PUSH        AX 
0149    B8 39 00                  MOV         AX,offset L$521 
014C    50                        PUSH        AX 
014D    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0152    83 C4 04                  ADD         SP,0x0004 
0155    BB 51 00                  MOV         BX,offset L$522 
0158    B9 00 00                  MOV         CX,Interface_DATA2 
015B    89 F0                     MOV         AX,SI 
015D    89 FA                     MOV         DX,DI 
015F    0E                        PUSH        CS 
0160    E8 00 00                  CALL        void far AppInterface::SetTitle( char const far * ) 
0163    B8 00 00                  MOV         AX,Interface_DATA2 
0166    50                        PUSH        AX 
0167    B8 5A 00                  MOV         AX,offset L$523 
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
01A7    B8 71 00                  MOV         AX,offset L$524 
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
01C8    B8 8E 00                  MOV         AX,offset L$525 
01CB                          L$1:
01CB    50                        PUSH        AX 
01CC    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
01D1    83 C4 04                  ADD         SP,0x0004 
01D4    E9 16 3C                  JMP         L$516 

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
02BE    E9 2C 3B                  JMP         L$516 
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
061E    BB AA 00                  MOV         BX,offset L$526 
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
0640    BB AA 00                  MOV         BX,offset L$526 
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
0680    BB C5 00                  MOV         BX,offset L$527 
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
06D9    BB C9 00                  MOV         BX,offset L$528 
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
0701    BB CD 00                  MOV         BX,offset L$529 
0704    B9 00 00                  MOV         CX,Interface_DATA2 
0707    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
070A    8C D2                     MOV         DX,SS 
070C    9A 00 00 00 00            CALL        strstr_ 
0711    89 46 5A                  MOV         word ptr 0x5a[BP],AX 
0714    89 D7                     MOV         DI,DX 
0716    BB D2 00                  MOV         BX,offset L$530 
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
0793    BB DB 00                  MOV         BX,offset L$532 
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
07BB    BB D6 00                  MOV         BX,offset L$531 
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
0855    BB E0 00                  MOV         BX,offset L$533 
0858    B9 00 00                  MOV         CX,Interface_DATA2 
085B    89 F0                     MOV         AX,SI 
085D    8B 56 58                  MOV         DX,word ptr 0x58[BP] 
0860    9A 00 00 00 00            CALL        strstr_ 
0865    3B 56 58                  CMP         DX,word ptr 0x58[BP] 
0868    75 5F                     JNE         L$63 
086A    39 F0                     CMP         AX,SI 
086C    75 5B                     JNE         L$63 
086E    BB E3 00                  MOV         BX,offset L$534 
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
08A4    BB C9 00                  MOV         BX,offset L$528 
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
08CC    BB CD 00                  MOV         BX,offset L$529 
08CF    B9 00 00                  MOV         CX,Interface_DATA2 
08D2    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
08D5    8C D2                     MOV         DX,SS 
08D7    9A 00 00 00 00            CALL        strstr_ 
08DC    89 46 54                  MOV         word ptr 0x54[BP],AX 
08DF    89 D7                     MOV         DI,DX 
08E1    BB D2 00                  MOV         BX,offset L$530 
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
095E    BB DB 00                  MOV         BX,offset L$532 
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
0986    BB D6 00                  MOV         BX,offset L$531 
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
0A86    BB C9 00                  MOV         BX,offset L$528 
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
0AAB    BB CD 00                  MOV         BX,offset L$529 
0AAE    B9 00 00                  MOV         CX,Interface_DATA2 
0AB1    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0AB4    8C D2                     MOV         DX,SS 
0AB6    9A 00 00 00 00            CALL        strstr_ 
0ABB    89 46 38                  MOV         word ptr 0x38[BP],AX 
0ABE    89 D7                     MOV         DI,DX 
0AC0    BB D2 00                  MOV         BX,offset L$530 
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
0B3D    BB DB 00                  MOV         BX,offset L$532 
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
0B65    BB D6 00                  MOV         BX,offset L$531 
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
0C4F    BB E9 00                  MOV         BX,offset L$535 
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
0CB8    BB ED 00                  MOV         BX,offset L$536 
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
0D39    BB F1 00                  MOV         BX,offset L$537 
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
0D6F    BB C9 00                  MOV         BX,offset L$528 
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
0D94    BB CD 00                  MOV         BX,offset L$529 
0D97    B9 00 00                  MOV         CX,Interface_DATA2 
0D9A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D9D    8C D2                     MOV         DX,SS 
0D9F    9A 00 00 00 00            CALL        strstr_ 
0DA4    89 46 46                  MOV         word ptr 0x46[BP],AX 
0DA7    89 D7                     MOV         DI,DX 
0DA9    BB D2 00                  MOV         BX,offset L$530 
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
0E26    BB DB 00                  MOV         BX,offset L$532 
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
0E4E    BB D6 00                  MOV         BX,offset L$531 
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
0F73    BB F9 00                  MOV         BX,offset L$538 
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
0FEE    BB 0C 01                  MOV         BX,offset L$539 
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
10B2    BB 1F 01                  MOV         BX,offset L$540 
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
12B7    E9 35 2B                  JMP         L$517 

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
12D0    B8 32 01                  MOV         AX,offset L$541 
12D3    EB 03                     JMP         L$211 
12D5                          L$210:
12D5    B8 37 01                  MOV         AX,offset L$542 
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
12EB    B8 3E 01                  MOV         AX,offset L$543 
12EE    EB E8                     JMP         L$211 
12F0                          L$213:
12F0    8B 84 60 02               MOV         AX,word ptr 0x260[SI] 
12F4    8B 94 62 02               MOV         DX,word ptr 0x262[SI] 
12F8    39 D1                     CMP         CX,DX 
12FA    75 09                     JNE         L$214 
12FC    39 C3                     CMP         BX,AX 
12FE    75 05                     JNE         L$214 
1300    B8 4A 01                  MOV         AX,offset L$544 
1303    EB D3                     JMP         L$211 
1305                          L$214:
1305    8B 94 58 02               MOV         DX,word ptr 0x258[SI] 
1309    8B 84 5A 02               MOV         AX,word ptr 0x25a[SI] 
130D    39 C1                     CMP         CX,AX 
130F    75 09                     JNE         L$215 
1311    39 D3                     CMP         BX,DX 
1313    75 05                     JNE         L$215 
1315    B8 55 01                  MOV         AX,offset L$545 
1318    EB BE                     JMP         L$211 
131A                          L$215:
131A    8B 94 5C 02               MOV         DX,word ptr 0x25c[SI] 
131E    8B 84 5E 02               MOV         AX,word ptr 0x25e[SI] 
1322    39 C1                     CMP         CX,AX 
1324    75 09                     JNE         L$216 
1326    39 D3                     CMP         BX,DX 
1328    75 05                     JNE         L$216 
132A    B8 61 01                  MOV         AX,offset L$546 
132D    EB A9                     JMP         L$211 
132F                          L$216:
132F    8B 94 64 02               MOV         DX,word ptr 0x264[SI] 
1333    8B 84 66 02               MOV         AX,word ptr 0x266[SI] 
1337    39 C1                     CMP         CX,AX 
1339    75 41                     JNE         L$226 
133B    39 D3                     CMP         BX,DX 
133D    75 3D                     JNE         L$226 
133F    B8 70 01                  MOV         AX,offset L$547 
1342    EB 94                     JMP         L$211 
1344                          L$217:
1344    B8 7B 01                  MOV         AX,offset L$548 
1347    EB 8F                     JMP         L$211 
1349                          L$218:
1349    B8 80 01                  MOV         AX,offset L$549 
134C    EB 8A                     JMP         L$211 
134E                          L$219:
134E    89 F0                     MOV         AX,SI 
1350    8C DA                     MOV         DX,DS 
1352    0E                        PUSH        CS 
1353    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
1356    84 C0                     TEST        AL,AL 
1358    74 05                     JE          L$220 
135A    B8 86 01                  MOV         AX,offset L$550 
135D    EB 03                     JMP         L$221 
135F                          L$220:
135F    B8 92 01                  MOV         AX,offset L$551 
1362                          L$221:
1362    BA 00 00                  MOV         DX,Interface_DATA2 
1365    E9 5F 00                  JMP         L$231 
1368                          L$222:
1368    B8 9D 01                  MOV         AX,offset L$552 
136B    EB F5                     JMP         L$221 
136D                          L$223:
136D    B8 A4 01                  MOV         AX,offset L$553 
1370    EB F0                     JMP         L$221 
1372                          L$224:
1372    B8 AB 01                  MOV         AX,offset L$554 
1375    EB EB                     JMP         L$221 
1377                          L$225:
1377    B8 B4 01                  MOV         AX,offset L$555 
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
13BC    B8 B9 01                  MOV         AX,offset L$556 
13BF    EB A1                     JMP         L$221 
13C1                          L$230:
13C1    B8 C3 01                  MOV         AX,offset L$557 
13C4    BA 00 00                  MOV         DX,Interface_DATA2 
13C7                          L$231:
13C7    5D                        POP         BP 
13C8                          L$232:
13C8    5E                        POP         SI 
13C9    CA 02 00                  RETF        0x0002 

Routine Size: 274 bytes,    Routine Base: Interface_TEXT + 12BA

13CC                          void far AppInterface::OpenContextMenu( int, int, Node far *, bool ):
13CC    56                        PUSH        SI 
13CD    57                        PUSH        DI 
13CE    55                        PUSH        BP 
13CF    89 E5                     MOV         BP,SP 
13D1    83 EC 24                  SUB         SP,0x0024 
13D4    50                        PUSH        AX 
13D5    52                        PUSH        DX 
13D6    53                        PUSH        BX 
13D7    51                        PUSH        CX 
13D8    8E DA                     MOV         DS,DX 
13DA    89 C3                     MOV         BX,AX 
13DC    80 BF 28 02 00            CMP         byte ptr 0x228[BX],0x00 
13E1    74 07                     JE          L$233 
13E3    BB 01 00                  MOV         BX,0x0001 
13E6    0E                        PUSH        CS 
13E7    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
13EA                          L$233:
13EA    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
13ED    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
13F0    8B 87 18 02               MOV         AX,word ptr 0x218[BX] 
13F4    8B 97 1A 02               MOV         DX,word ptr 0x21a[BX] 
13F8    85 D2                     TEST        DX,DX 
13FA    75 04                     JNE         L$234 
13FC    85 C0                     TEST        AX,AX 
13FE    74 23                     JE          L$235 
1400                          L$234:
1400    89 C3                     MOV         BX,AX 
1402    8B 76 DA                  MOV         SI,word ptr -0x26[BP] 
1405    8E 9C 1A 02               MOV         DS,word ptr 0x21a[SI] 
1409    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
140C    24 7F                     AND         AL,0x7f 
140E    34 C0                     XOR         AL,0xc0 
1410    04 40                     ADD         AL,0x40 
1412    3C 10                     CMP         AL,0x10 
1414    75 0D                     JNE         L$235 
1416    31 DB                     XOR         BX,BX 
1418    31 C9                     XOR         CX,CX 
141A    89 F0                     MOV         AX,SI 
141C    8B 56 D8                  MOV         DX,word ptr -0x28[BP] 
141F    0E                        PUSH        CS 
1420    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
1423                          L$235:
1423    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
1426    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
1429    C6 87 28 02 01            MOV         byte ptr 0x228[BX],0x01 
142E    C7 87 32 02 00 00         MOV         word ptr 0x232[BX],0x0000 
1434    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1437    89 87 34 02               MOV         word ptr 0x234[BX],AX 
143B    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
143E    89 87 36 02               MOV         word ptr 0x236[BX],AX 
1442    B8 18 00                  MOV         AX,0x0018 
1445    50                        PUSH        AX 
1446    8A 46 0E                  MOV         AL,byte ptr 0xe[BP] 
1449    84 C0                     TEST        AL,AL 
144B    74 02                     JE          L$236 
144D    B0 01                     MOV         AL,0x01 
144F                          L$236:
144F    30 E4                     XOR         AH,AH 
1451    50                        PUSH        AX 
1452    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1455    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
1458    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
145B    8B 56 D8                  MOV         DX,word ptr -0x28[BP] 
145E    0E                        PUSH        CS 
145F    E8 00 00                  CALL        char const far * far AppInterface::GetContextName( Node far *, bool ) 
1462    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
1465    81 C3 38 02               ADD         BX,0x0238 
1469    89 5E F8                  MOV         word ptr -0x8[BP],BX 
146C    89 C3                     MOV         BX,AX 
146E    89 D1                     MOV         CX,DX 
1470    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1473    8B 56 D8                  MOV         DX,word ptr -0x28[BP] 
1476    9A 00 00 00 00            CALL        strncpy_ 
147B    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
147E    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
1481    C6 87 4F 02 00            MOV         byte ptr 0x24f[BX],0x00 
1486    31 C9                     XOR         CX,CX 
1488    BB 01 00                  MOV         BX,0x0001 
148B    B8 00 00                  MOV         AX,offset DataPack far Assets 
148E    8C D2                     MOV         DX,SS 
1490    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
1495    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1498    89 56 FC                  MOV         word ptr -0x4[BP],DX 
149B    B9 0E 00                  MOV         CX,0x000e 
149E    16                        PUSH        SS 
149F    07                        POP         ES 
14A0    8D 7E DC                  LEA         DI,-0x24[BP] 
14A3    16                        PUSH        SS 
14A4    1F                        POP         DS 
14A5    BE 00 00                  MOV         SI,offset char const far * const far AppInterface::void far OpenContextMenu( int, int, Node far *, bool )::.0::__staticinit[] 
14A8    F3 A5                     REP MOVSW   
14AA    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
14AD    89 46 F4                  MOV         word ptr -0xc[BP],AX 
14B0    8B 46 D8                  MOV         AX,word ptr -0x28[BP] 
14B3    89 46 F6                  MOV         word ptr -0xa[BP],AX 
14B6    31 F6                     XOR         SI,SI 
14B8    89 76 FE                  MOV         word ptr -0x2[BP],SI 
14BB    EB 09                     JMP         L$238 
14BD                          L$237:
14BD    FF 46 FE                  INC         word ptr -0x2[BP] 
14C0    83 7E FE 07               CMP         word ptr -0x2[BP],0x0007 
14C4    7D 23                     JGE         L$239 
14C6                          L$238:
14C6    31 C0                     XOR         AX,AX 
14C8    50                        PUSH        AX 
14C9    8B 7E FE                  MOV         DI,word ptr -0x2[BP] 
14CC    D1 E7                     SHL         DI,0x01 
14CE    D1 E7                     SHL         DI,0x01 
14D0    8B 5B DC                  MOV         BX,word ptr -0x24[BP+DI] 
14D3    8B 4B DE                  MOV         CX,word ptr -0x22[BP+DI] 
14D6    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
14D9    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
14DC    9A 00 00 00 00            CALL        int far Font::CalculateWidth( char const far *, FontStyle::Type ) 
14E1    39 F0                     CMP         AX,SI 
14E3    7E D8                     JLE         L$237 
14E5    89 C6                     MOV         SI,AX 
14E7    EB D4                     JMP         L$237 
14E9                          L$239:
14E9    83 C6 08                  ADD         SI,0x0008 
14EC    83 FE 50                  CMP         SI,0x0050 
14EF    7D 03                     JGE         L$240 
14F1    BE 50 00                  MOV         SI,0x0050 
14F4                          L$240:
14F4    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
14F7    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
14FA    89 B7 2E 02               MOV         word ptr 0x22e[BX],SI 
14FE    C5 5E FA                  LDS         BX,dword ptr -0x6[BP] 
1501    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
1505    30 E4                     XOR         AH,AH 
1507    BA 07 00                  MOV         DX,0x0007 
150A    F7 EA                     IMUL        DX 
150C    40                        INC         AX 
150D    40                        INC         AX 
150E    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
1511    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
1514    89 87 30 02               MOV         word ptr 0x230[BX],AX 
1518    8B 46 D6                  MOV         AX,word ptr -0x2a[BP] 
151B    89 87 2A 02               MOV         word ptr 0x22a[BX],AX 
151F    8B 46 D4                  MOV         AX,word ptr -0x2c[BP] 
1522    89 87 2C 02               MOV         word ptr 0x22c[BX],AX 
1526    8B 87 2A 02               MOV         AX,word ptr 0x22a[BX] 
152A    03 87 2E 02               ADD         AX,word ptr 0x22e[BX] 
152E    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
1533    3B 07                     CMP         AX,word ptr [BX] 
1535    7E 10                     JLE         L$241 
1537    8B 07                     MOV         AX,word ptr [BX] 
1539    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
153C    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
153F    2B 87 2E 02               SUB         AX,word ptr 0x22e[BX] 
1543    89 87 2A 02               MOV         word ptr 0x22a[BX],AX 
1547                          L$241:
1547    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
154A    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
154D    8B 87 2C 02               MOV         AX,word ptr 0x22c[BX] 
1551    03 87 30 02               ADD         AX,word ptr 0x230[BX] 
1555    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
155A    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
155D    7E 11                     JLE         L$242 
155F    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1562    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
1565    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
1568    2B 87 30 02               SUB         AX,word ptr 0x230[BX] 
156C    89 87 2C 02               MOV         word ptr 0x22c[BX],AX 
1570                          L$242:
1570    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
1573    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
1576    83 BF 2A 02 00            CMP         word ptr 0x22a[BX],0x0000 
157B    7D 06                     JGE         L$243 
157D    C7 87 2A 02 00 00         MOV         word ptr 0x22a[BX],0x0000 
1583                          L$243:
1583    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
1586    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
1589    83 BF 2C 02 00            CMP         word ptr 0x22c[BX],0x0000 
158E    7D 06                     JGE         L$244 
1590    C7 87 2C 02 00 00         MOV         word ptr 0x22c[BX],0x0000 
1596                          L$244:
1596    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
1599    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
159C    8B 9F 54 02               MOV         BX,word ptr 0x254[BX] 
15A0    8B 76 DA                  MOV         SI,word ptr -0x26[BP] 
15A3    8E 9C 56 02               MOV         DS,word ptr 0x256[SI] 
15A7    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
15AA    03 47 09                  ADD         AX,word ptr 0x9[BX] 
15AD    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
15B0    89 F3                     MOV         BX,SI 
15B2    3B 87 2C 02               CMP         AX,word ptr 0x22c[BX] 
15B6    7E 04                     JLE         L$245 
15B8    89 87 2C 02               MOV         word ptr 0x22c[BX],AX 
15BC                          L$245:
15BC    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
15BF    81 C3 38 02               ADD         BX,0x0238 
15C3    FF 76 D8                  PUSH        word ptr -0x28[BP] 
15C6    53                        PUSH        BX 
15C7    FF 76 0C                  PUSH        word ptr 0xc[BP] 
15CA    FF 76 0A                  PUSH        word ptr 0xa[BP] 
15CD    FF 76 D4                  PUSH        word ptr -0x2c[BP] 
15D0    FF 76 D6                  PUSH        word ptr -0x2a[BP] 
15D3    B8 00 00                  MOV         AX,Interface_DATA2 
15D6    50                        PUSH        AX 
15D7    B8 C8 01                  MOV         AX,offset L$558 
15DA    50                        PUSH        AX 
15DB    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
15E0    83 C4 10                  ADD         SP,0x0010 
15E3    31 C0                     XOR         AX,AX 
15E5    50                        PUSH        AX 
15E6    8B 4E D8                  MOV         CX,word ptr -0x28[BP] 
15E9    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
15EC    89 CA                     MOV         DX,CX 
15EE    0E                        PUSH        CS 
15EF    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
15F2    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
15F5    8B 56 D8                  MOV         DX,word ptr -0x28[BP] 
15F8    0E                        PUSH        CS 
15F9    E8 00 00                  CALL        void far AppInterface::DrawContextMenu() 
15FC    89 EC                     MOV         SP,BP 
15FE    5D                        POP         BP 
15FF    5F                        POP         DI 
1600    5E                        POP         SI 
1601    CA 06 00                  RETF        0x0006 

Routine Size: 568 bytes,    Routine Base: Interface_TEXT + 13CC

1604                          void far AppInterface::OpenContextMenuForKeyboard():
1604    53                        PUSH        BX 
1605    51                        PUSH        CX 
1606    56                        PUSH        SI 
1607    57                        PUSH        DI 
1608    55                        PUSH        BP 
1609    89 E5                     MOV         BP,SP 
160B    83 EC 10                  SUB         SP,0x0010 
160E    89 C6                     MOV         SI,AX 
1610    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1613    8E DA                     MOV         DS,DX 
1615    8B 84 18 02               MOV         AX,word ptr 0x218[SI] 
1619    8B 94 1A 02               MOV         DX,word ptr 0x21a[SI] 
161D    85 D2                     TEST        DX,DX 
161F    75 04                     JNE         L$246 
1621    85 C0                     TEST        AX,AX 
1623    74 06                     JE          L$247 
1625                          L$246:
1625    89 C3                     MOV         BX,AX 
1627    89 D1                     MOV         CX,DX 
1629    EB 08                     JMP         L$248 
162B                          L$247:
162B    8B 9C 1C 02               MOV         BX,word ptr 0x21c[SI] 
162F    8B 8C 1E 02               MOV         CX,word ptr 0x21e[SI] 
1633                          L$248:
1633    89 5E F8                  MOV         word ptr -0x8[BP],BX 
1636    89 CF                     MOV         DI,CX 
1638    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
163C    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
163F    8B 84 08 02               MOV         AX,word ptr 0x208[SI] 
1643    99                        CWD         
1644    2B C2                     SUB         AX,DX 
1646    D1 F8                     SAR         AX,0x01 
1648    03 84 04 02               ADD         AX,word ptr 0x204[SI] 
164C    8B 94 06 02               MOV         DX,word ptr 0x206[SI] 
1650    83 C2 08                  ADD         DX,0x0008 
1653    85 C9                     TEST        CX,CX 
1655    75 04                     JNE         L$249 
1657    85 DB                     TEST        BX,BX 
1659    74 54                     JE          L$252 
165B                          L$249:
165B    89 F0                     MOV         AX,SI 
165D    8C DA                     MOV         DX,DS 
165F    0E                        PUSH        CS 
1660    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
1663    84 C0                     TEST        AL,AL 
1665    75 06                     JNE         L$250 
1667    C6 46 FC 01               MOV         byte ptr -0x4[BP],0x01 
166B    EB 04                     JMP         L$251 
166D                          L$250:
166D    C6 46 FC 00               MOV         byte ptr -0x4[BP],0x00 
1671                          L$251:
1671    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1674    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
1677    8C D1                     MOV         CX,SS 
1679    8D 5E F0                  LEA         BX,-0x10[BP] 
167C    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
167F    89 FA                     MOV         DX,DI 
1681    9A 00 00 00 00            CALL        void far Node::CalculateEncapsulatingRect( Rect far & ) 
1686    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1689    40                        INC         AX 
168A    40                        INC         AX 
168B    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
168E    03 56 F6                  ADD         DX,word ptr -0xa[BP] 
1691    42                        INC         DX 
1692    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
1696    74 17                     JE          L$252 
1698    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
169B    8B 9C 04 02               MOV         BX,word ptr 0x204[SI] 
169F    2B 9C 68 02               SUB         BX,word ptr 0x268[SI] 
16A3    01 D8                     ADD         AX,BX 
16A5    8B 9C 06 02               MOV         BX,word ptr 0x206[SI] 
16A9    2B 9C 6A 02               SUB         BX,word ptr 0x26a[SI] 
16AD    01 DA                     ADD         DX,BX 
16AF                          L$252:
16AF    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
16B3    74 04                     JE          L$253 
16B5    B3 01                     MOV         BL,0x01 
16B7    EB 02                     JMP         L$254 
16B9                          L$253:
16B9    30 DB                     XOR         BL,BL 
16BB                          L$254:
16BB    30 FF                     XOR         BH,BH 
16BD    53                        PUSH        BX 
16BE    57                        PUSH        DI 
16BF    FF 76 F8                  PUSH        word ptr -0x8[BP] 
16C2    89 D1                     MOV         CX,DX 
16C4    89 C3                     MOV         BX,AX 
16C6    89 F0                     MOV         AX,SI 
16C8    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
16CB    0E                        PUSH        CS 
16CC    E8 00 00                  CALL        void far AppInterface::OpenContextMenu( int, int, Node far *, bool ) 
16CF    E9 1B 27                  JMP         L$516 

Routine Size: 206 bytes,    Routine Base: Interface_TEXT + 1604

16D2                          void far AppInterface::CloseContextMenu( bool ):
16D2    56                        PUSH        SI 
16D3    89 C6                     MOV         SI,AX 
16D5    8E DA                     MOV         DS,DX 
16D7    80 BC 28 02 00            CMP         byte ptr 0x228[SI],0x00 
16DC    74 37                     JE          L$255 
16DE    05 38 02                  ADD         AX,0x0238 
16E1    52                        PUSH        DX 
16E2    50                        PUSH        AX 
16E3    88 D8                     MOV         AL,BL 
16E5    30 E4                     XOR         AH,AH 
16E7    50                        PUSH        AX 
16E8    B8 00 00                  MOV         AX,Interface_DATA2 
16EB    50                        PUSH        AX 
16EC    B8 F3 01                  MOV         AX,offset L$559 
16EF    50                        PUSH        AX 
16F0    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
16F5    83 C4 0A                  ADD         SP,0x000a 
16F8    8E DA                     MOV         DS,DX 
16FA    C6 84 28 02 00            MOV         byte ptr 0x228[SI],0x00 
16FF    C7 84 34 02 00 00         MOV         word ptr 0x234[SI],0x0000 
1705    C7 84 36 02 00 00         MOV         word ptr 0x236[SI],0x0000 
170B    84 DB                     TEST        BL,BL 
170D    74 06                     JE          L$255 
170F    89 F0                     MOV         AX,SI 
1711    0E                        PUSH        CS 
1712    E8 00 00                  CALL        void far AppInterface::RedrawAfterContextMenu() 
1715                          L$255:
1715    5E                        POP         SI 
1716    CB                        RETF        

Routine Size: 69 bytes,    Routine Base: Interface_TEXT + 16D2

1717                          void far AppInterface::RedrawAfterContextMenu():
1717    53                        PUSH        BX 
1718    51                        PUSH        CX 
1719    56                        PUSH        SI 
171A    57                        PUSH        DI 
171B    55                        PUSH        BP 
171C    89 E5                     MOV         BP,SP 
171E    83 EC 12                  SUB         SP,0x0012 
1721    89 C6                     MOV         SI,AX 
1723    89 56 FC                  MOV         word ptr -0x4[BP],DX 
1726    8E DA                     MOV         DS,DX 
1728    8B BC 2A 02               MOV         DI,word ptr 0x22a[SI] 
172C    8B 84 2C 02               MOV         AX,word ptr 0x22c[SI] 
1730    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1733    8B 84 2E 02               MOV         AX,word ptr 0x22e[SI] 
1737    01 F8                     ADD         AX,DI 
1739    89 46 FA                  MOV         word ptr -0x6[BP],AX 
173C    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
173F    03 84 30 02               ADD         AX,word ptr 0x230[SI] 
1743    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1746    3B 7E FA                  CMP         DI,word ptr -0x6[BP] 
1749    7C 03                     JL          L$257 
174B                          L$256:
174B    E9 9F 26                  JMP         L$516 
174E                          L$257:
174E    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
1751    7E F8                     JLE         L$256 
1753    85 FF                     TEST        DI,DI 
1755    7D 02                     JGE         L$258 
1757    31 FF                     XOR         DI,DI 
1759                          L$258:
1759    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
175D    7D 05                     JGE         L$259 
175F    C7 46 F8 00 00            MOV         word ptr -0x8[BP],0x0000 
1764                          L$259:
1764    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
1769    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
176C    3B 07                     CMP         AX,word ptr [BX] 
176E    7E 05                     JLE         L$260 
1770    8B 07                     MOV         AX,word ptr [BX] 
1772    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1775                          L$260:
1775    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
177A    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
177D    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
1780    7E 06                     JLE         L$261 
1782    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1785    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1788                          L$261:
1788    3B 7E FA                  CMP         DI,word ptr -0x6[BP] 
178B    7D BE                     JGE         L$256 
178D    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1790    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
1793    7E B6                     JLE         L$256 
1795    89 7E EE                  MOV         word ptr -0x12[BP],DI 
1798    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
179B    89 46 F2                  MOV         word ptr -0xe[BP],AX 
179E    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
17A1    89 46 F0                  MOV         word ptr -0x10[BP],AX 
17A4    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
17A7    89 46 F4                  MOV         word ptr -0xc[BP],AX 
17AA    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
17AD    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
17B1    39 C7                     CMP         DI,AX 
17B3    7D 03                     JGE         L$262 
17B5    89 46 EE                  MOV         word ptr -0x12[BP],AX 
17B8                          L$262:
17B8    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
17BB    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
17BE    3B 84 06 02               CMP         AX,word ptr 0x206[SI] 
17C2    7D 07                     JGE         L$263 
17C4    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
17C8    89 46 F2                  MOV         word ptr -0xe[BP],AX 
17CB                          L$263:
17CB    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
17CE    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
17D2    03 84 08 02               ADD         AX,word ptr 0x208[SI] 
17D6    3B 46 F0                  CMP         AX,word ptr -0x10[BP] 
17D9    7D 03                     JGE         L$264 
17DB    89 46 F0                  MOV         word ptr -0x10[BP],AX 
17DE                          L$264:
17DE    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
17E1    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
17E5    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
17E9    3B 46 F4                  CMP         AX,word ptr -0xc[BP] 
17EC    7D 03                     JGE         L$265 
17EE    89 46 F4                  MOV         word ptr -0xc[BP],AX 
17F1                          L$265:
17F1    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
17F4    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
17F7    7E 0C                     JLE         L$266 
17F9    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
17FC    3B 46 F2                  CMP         AX,word ptr -0xe[BP] 
17FF    7E 04                     JLE         L$266 
1801    B2 01                     MOV         DL,0x01 
1803    EB 02                     JMP         L$267 
1805                          L$266:
1805    30 D2                     XOR         DL,DL 
1807                          L$267:
1807    88 56 FE                  MOV         byte ptr -0x2[BP],DL 
180A    88 D0                     MOV         AL,DL 
180C    30 E4                     XOR         AH,AH 
180E    50                        PUSH        AX 
180F    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1812    2B 46 F8                  SUB         AX,word ptr -0x8[BP] 
1815    50                        PUSH        AX 
1816    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1819    29 F8                     SUB         AX,DI 
181B    50                        PUSH        AX 
181C    FF 76 F8                  PUSH        word ptr -0x8[BP] 
181F    57                        PUSH        DI 
1820    B8 00 00                  MOV         AX,Interface_DATA2 
1823    50                        PUSH        AX 
1824    B8 17 02                  MOV         AX,offset L$560 
1827    50                        PUSH        AX 
1828    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
182D    83 C4 0E                  ADD         SP,0x000e 
1830    84 D2                     TEST        DL,DL 
1832    74 1F                     JE          L$268 
1834    FF 76 F4                  PUSH        word ptr -0xc[BP] 
1837    FF 76 F0                  PUSH        word ptr -0x10[BP] 
183A    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
183D    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
1841    8B 94 16 02               MOV         DX,word ptr 0x216[SI] 
1845    05 E0 02                  ADD         AX,0x02e0 
1848    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
184B    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
184E    9A 00 00 00 00            CALL        void far PageRenderer::MarkScreenRegionDirty( int, int, int, int ) 
1853                          L$268:
1853    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
1857    75 0D                     JNE         L$269 
1859    FF 76 F6                  PUSH        word ptr -0xa[BP] 
185C    FF 76 FA                  PUSH        word ptr -0x6[BP] 
185F    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
1862    89 FB                     MOV         BX,DI 
1864    EB 62                     JMP         L$273 
1866                          L$269:
1866    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1869    3B 46 F2                  CMP         AX,word ptr -0xe[BP] 
186C    7D 13                     JGE         L$270 
186E    FF 76 F2                  PUSH        word ptr -0xe[BP] 
1871    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1874    89 C1                     MOV         CX,AX 
1876    89 FB                     MOV         BX,DI 
1878    89 F0                     MOV         AX,SI 
187A    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
187D    0E                        PUSH        CS 
187E    E8 00 00                  CALL        void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ) 
1881                          L$270:
1881    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
1884    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
1887    7D 13                     JGE         L$271 
1889    FF 76 F6                  PUSH        word ptr -0xa[BP] 
188C    FF 76 FA                  PUSH        word ptr -0x6[BP] 
188F    89 C1                     MOV         CX,AX 
1891    89 FB                     MOV         BX,DI 
1893    89 F0                     MOV         AX,SI 
1895    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1898    0E                        PUSH        CS 
1899    E8 00 00                  CALL        void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ) 
189C                          L$271:
189C    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
189F    39 C7                     CMP         DI,AX 
18A1    7D 12                     JGE         L$272 
18A3    FF 76 F4                  PUSH        word ptr -0xc[BP] 
18A6    50                        PUSH        AX 
18A7    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
18AA    89 FB                     MOV         BX,DI 
18AC    89 F0                     MOV         AX,SI 
18AE    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
18B1    0E                        PUSH        CS 
18B2    E8 00 00                  CALL        void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ) 
18B5                          L$272:
18B5    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
18B8    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
18BB    7D 14                     JGE         L$274 
18BD    FF 76 F4                  PUSH        word ptr -0xc[BP] 
18C0    FF 76 FA                  PUSH        word ptr -0x6[BP] 
18C3    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
18C6    89 C3                     MOV         BX,AX 
18C8                          L$273:
18C8    89 F0                     MOV         AX,SI 
18CA    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
18CD    0E                        PUSH        CS 
18CE    E8 00 00                  CALL        void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ) 
18D1                          L$274:
18D1    E9 19 25                  JMP         L$516 

Routine Size: 445 bytes,    Routine Base: Interface_TEXT + 1717

18D4                          void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ):
18D4    56                        PUSH        SI 
18D5    57                        PUSH        DI 
18D6    55                        PUSH        BP 
18D7    89 E5                     MOV         BP,SP 
18D9    83 EC 10                  SUB         SP,0x0010 
18DC    50                        PUSH        AX 
18DD    52                        PUSH        DX 
18DE    89 DE                     MOV         SI,BX 
18E0    3B 5E 0A                  CMP         BX,word ptr 0xa[BP] 
18E3    7C 03                     JL          L$276 
18E5                          L$275:
18E5    E9 8D 00                  JMP         L$277 
18E8                          L$276:
18E8    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
18EB    39 C1                     CMP         CX,AX 
18ED    7D F6                     JGE         L$275 
18EF    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
18F4    8B 7F 04                  MOV         DI,word ptr 0x4[BX] 
18F7    8B 5F 06                  MOV         BX,word ptr 0x6[BX] 
18FA    89 7E F0                  MOV         word ptr -0x10[BP],DI 
18FD    89 5E F2                  MOV         word ptr -0xe[BP],BX 
1900    89 76 F4                  MOV         word ptr -0xc[BP],SI 
1903    89 4E F6                  MOV         word ptr -0xa[BP],CX 
1906    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1909    89 5E F8                  MOV         word ptr -0x8[BP],BX 
190C    89 46 FA                  MOV         word ptr -0x6[BP],AX 
190F    31 C0                     XOR         AX,AX 
1911    89 46 FC                  MOV         word ptr -0x4[BP],AX 
1914    89 46 FE                  MOV         word ptr -0x2[BP],AX 
1917    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
191C    C4 3F                     LES         DI,dword ptr [BX] 
191E    89 D8                     MOV         AX,BX 
1920    8C DA                     MOV         DX,DS 
1922    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
1926    C5 5E F0                  LDS         BX,dword ptr -0x10[BP] 
1929    C4 7F 0A                  LES         DI,dword ptr 0xa[BX] 
192C    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
1931    8A 5F 08                  MOV         BL,byte ptr 0x8[BX] 
1934    30 FF                     XOR         BH,BH 
1936    53                        PUSH        BX 
1937    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
193A    29 CB                     SUB         BX,CX 
193C    53                        PUSH        BX 
193D    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1940    29 F3                     SUB         BX,SI 
1942    53                        PUSH        BX 
1943    51                        PUSH        CX 
1944    56                        PUSH        SI 
1945    8C D1                     MOV         CX,SS 
1947    8D 5E F0                  LEA         BX,-0x10[BP] 
194A    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
194D    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
1950    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
1954    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1959    C4 37                     LES         SI,dword ptr [BX] 
195B    89 D8                     MOV         AX,BX 
195D    8C DA                     MOV         DX,DS 
195F    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
1963    31 DB                     XOR         BX,BX 
1965    53                        PUSH        BX 
1966    8C D1                     MOV         CX,SS 
1968    8D 5E F0                  LEA         BX,-0x10[BP] 
196B    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
196E    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
1971    0E                        PUSH        CS 
1972    E8 00 00                  CALL        void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool ) 
1975                          L$277:
1975    89 EC                     MOV         SP,BP 
1977                          L$278:
1977    5D                        POP         BP 
1978    5F                        POP         DI 
1979    5E                        POP         SI 
197A    CA 04 00                  RETF        0x0004 

Routine Size: 169 bytes,    Routine Base: Interface_TEXT + 18D4

197D                          void far AppInterface::DrawContextMenu():
197D    53                        PUSH        BX 
197E    51                        PUSH        CX 
197F    56                        PUSH        SI 
1980    57                        PUSH        DI 
1981    55                        PUSH        BP 
1982    89 E5                     MOV         BP,SP 
1984    83 EC 38                  SUB         SP,0x0038 
1987    50                        PUSH        AX 
1988    52                        PUSH        DX 
1989    8E DA                     MOV         DS,DX 
198B    89 C3                     MOV         BX,AX 
198D    80 BF 28 02 00            CMP         byte ptr 0x228[BX],0x00 
1992    75 03                     JNE         L$279 
1994    E9 56 24                  JMP         L$516 
1997                          L$279:
1997    31 C9                     XOR         CX,CX 
1999    BB 01 00                  MOV         BX,0x0001 
199C    B8 00 00                  MOV         AX,offset DataPack far Assets 
199F    8C D2                     MOV         DX,SS 
19A1    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
19A6    89 46 F6                  MOV         word ptr -0xa[BP],AX 
19A9    89 56 F8                  MOV         word ptr -0x8[BP],DX 
19AC    B9 0E 00                  MOV         CX,0x000e 
19AF    16                        PUSH        SS 
19B0    07                        POP         ES 
19B1    8D 7E C8                  LEA         DI,-0x38[BP] 
19B4    16                        PUSH        SS 
19B5    1F                        POP         DS 
19B6    BE 00 00                  MOV         SI,offset char const far * const far AppInterface::void far DrawContextMenu()::.0::__staticinit[] 
19B9    F3 A5                     REP MOVSW   
19BB    8B 46 C4                  MOV         AX,word ptr -0x3c[BP] 
19BE    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
19C1    8B 46 C6                  MOV         AX,word ptr -0x3a[BP] 
19C4    05 38 02                  ADD         AX,0x0238 
19C7    89 46 E0                  MOV         word ptr -0x20[BP],AX 
19CA    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
19CF    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
19D2    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
19D5    8B 0F                     MOV         CX,word ptr [BX] 
19D7    8B 77 02                  MOV         SI,word ptr 0x2[BX] 
19DA    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
19DD    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
19E0    31 C0                     XOR         AX,AX 
19E2    89 46 E8                  MOV         word ptr -0x18[BP],AX 
19E5    89 46 EA                  MOV         word ptr -0x16[BP],AX 
19E8    89 4E EC                  MOV         word ptr -0x14[BP],CX 
19EB    89 76 EE                  MOV         word ptr -0x12[BP],SI 
19EE    89 46 F0                  MOV         word ptr -0x10[BP],AX 
19F1    89 46 F2                  MOV         word ptr -0xe[BP],AX 
19F4    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
19F7    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
19FA    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
19FD    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
1A00    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
1A05    C4 1C                     LES         BX,dword ptr [SI] 
1A07    89 F0                     MOV         AX,SI 
1A09    8C DA                     MOV         DX,DS 
1A0B    26 FF 5F 0C               CALL        dword ptr ES:0xc[BX] 
1A0F    C5 5E E4                  LDS         BX,dword ptr -0x1c[BP] 
1A12    C4 77 0A                  LES         SI,dword ptr 0xa[BX] 
1A15    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1A18    30 E4                     XOR         AH,AH 
1A1A    50                        PUSH        AX 
1A1B    8E 5E C4                  MOV         DS,word ptr -0x3c[BP] 
1A1E    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
1A21    FF B7 30 02               PUSH        word ptr 0x230[BX] 
1A25    FF B7 2E 02               PUSH        word ptr 0x22e[BX] 
1A29    FF B7 2C 02               PUSH        word ptr 0x22c[BX] 
1A2D    FF B7 2A 02               PUSH        word ptr 0x22a[BX] 
1A31    8C D1                     MOV         CX,SS 
1A33    8D 5E E4                  LEA         BX,-0x1c[BP] 
1A36    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
1A39    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1A3C    26 FF 5C 0C               CALL        dword ptr ES:0xc[SI] 
1A40    C5 76 E4                  LDS         SI,dword ptr -0x1c[BP] 
1A43    8B 74 0A                  MOV         SI,word ptr 0xa[SI] 
1A46    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
1A49    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1A4C    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1A4F    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
1A52    C6 46 F5 00               MOV         byte ptr -0xb[BP],0x00 
1A56    FF 76 F4                  PUSH        word ptr -0xc[BP] 
1A59    8E 46 C4                  MOV         ES,word ptr -0x3c[BP] 
1A5C    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
1A5F    26 FF B7 2E 02            PUSH        word ptr ES:0x22e[BX] 
1A64    26 FF B7 2C 02            PUSH        word ptr ES:0x22c[BX] 
1A69    26 FF B7 2A 02            PUSH        word ptr ES:0x22a[BX] 
1A6E    8C D1                     MOV         CX,SS 
1A70    8D 5E E4                  LEA         BX,-0x1c[BP] 
1A73    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
1A76    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1A79    FF 5C 04                  CALL        dword ptr 0x4[SI] 
1A7C    C5 76 E4                  LDS         SI,dword ptr -0x1c[BP] 
1A7F    8B 74 0A                  MOV         SI,word ptr 0xa[SI] 
1A82    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
1A85    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1A88    FF 76 F4                  PUSH        word ptr -0xc[BP] 
1A8B    8E 46 C4                  MOV         ES,word ptr -0x3c[BP] 
1A8E    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
1A91    26 FF B7 2E 02            PUSH        word ptr ES:0x22e[BX] 
1A96    26 8B 87 2C 02            MOV         AX,word ptr ES:0x22c[BX] 
1A9B    26 03 87 30 02            ADD         AX,word ptr ES:0x230[BX] 
1AA0    48                        DEC         AX 
1AA1    50                        PUSH        AX 
1AA2    26 FF B7 2A 02            PUSH        word ptr ES:0x22a[BX] 
1AA7    8C D1                     MOV         CX,SS 
1AA9    8D 5E E4                  LEA         BX,-0x1c[BP] 
1AAC    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
1AAF    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1AB2    FF 5C 04                  CALL        dword ptr 0x4[SI] 
1AB5    C5 76 E4                  LDS         SI,dword ptr -0x1c[BP] 
1AB8    8B 74 0A                  MOV         SI,word ptr 0xa[SI] 
1ABB    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
1ABE    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1AC1    FF 76 F4                  PUSH        word ptr -0xc[BP] 
1AC4    8E 46 C4                  MOV         ES,word ptr -0x3c[BP] 
1AC7    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
1ACA    26 8B 87 30 02            MOV         AX,word ptr ES:0x230[BX] 
1ACF    48                        DEC         AX 
1AD0    48                        DEC         AX 
1AD1    50                        PUSH        AX 
1AD2    26 8B 87 2C 02            MOV         AX,word ptr ES:0x22c[BX] 
1AD7    40                        INC         AX 
1AD8    50                        PUSH        AX 
1AD9    26 FF B7 2A 02            PUSH        word ptr ES:0x22a[BX] 
1ADE    8C D1                     MOV         CX,SS 
1AE0    8D 5E E4                  LEA         BX,-0x1c[BP] 
1AE3    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
1AE6    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1AE9    FF 5C 08                  CALL        dword ptr 0x8[SI] 
1AEC    C5 76 E4                  LDS         SI,dword ptr -0x1c[BP] 
1AEF    8B 74 0A                  MOV         SI,word ptr 0xa[SI] 
1AF2    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
1AF5    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1AF8    FF 76 F4                  PUSH        word ptr -0xc[BP] 
1AFB    8E 46 C4                  MOV         ES,word ptr -0x3c[BP] 
1AFE    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
1B01    26 8B 87 30 02            MOV         AX,word ptr ES:0x230[BX] 
1B06    48                        DEC         AX 
1B07    48                        DEC         AX 
1B08    50                        PUSH        AX 
1B09    26 8B 87 2C 02            MOV         AX,word ptr ES:0x22c[BX] 
1B0E    40                        INC         AX 
1B0F    50                        PUSH        AX 
1B10    26 8B 87 2A 02            MOV         AX,word ptr ES:0x22a[BX] 
1B15    26 03 87 2E 02            ADD         AX,word ptr ES:0x22e[BX] 
1B1A    48                        DEC         AX 
1B1B    50                        PUSH        AX 
1B1C    8C D1                     MOV         CX,SS 
1B1E    8D 5E E4                  LEA         BX,-0x1c[BP] 
1B21    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
1B24    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1B27    FF 5C 08                  CALL        dword ptr 0x8[SI] 
1B2A    8E 5E C4                  MOV         DS,word ptr -0x3c[BP] 
1B2D    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
1B30    8B 87 2C 02               MOV         AX,word ptr 0x22c[BX] 
1B34    40                        INC         AX 
1B35    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1B38    31 F6                     XOR         SI,SI 
1B3A    EB 1D                     JMP         L$283 
1B3C                          L$280:
1B3C    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
1B3F    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
1B43    30 E4                     XOR         AH,AH 
1B45    01 46 FA                  ADD         word ptr -0x6[BP],AX 
1B48    46                        INC         SI 
1B49    83 FE 07                  CMP         SI,0x0007 
1B4C    7C 03                     JL          L$281 
1B4E    E9 8D 22                  JMP         L$515 
1B51                          L$281:
1B51    83 FE 04                  CMP         SI,0x0004 
1B54    7C 03                     JL          L$283 
1B56                          L$282:
1B56    E9 98 00                  JMP         L$285 
1B59                          L$283:
1B59    8E 5E C4                  MOV         DS,word ptr -0x3c[BP] 
1B5C    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
1B5F    3B B7 32 02               CMP         SI,word ptr 0x232[BX] 
1B63    75 F1                     JNE         L$282 
1B65    C5 7E E4                  LDS         DI,dword ptr -0x1c[BP] 
1B68    8B 7D 0A                  MOV         DI,word ptr 0xa[DI] 
1B6B    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
1B6E    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1B71    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1B74    30 E4                     XOR         AH,AH 
1B76    50                        PUSH        AX 
1B77    C4 5E F6                  LES         BX,dword ptr -0xa[BP] 
1B7A    26 8A 87 60 04            MOV         AL,byte ptr ES:0x460[BX] 
1B7F    50                        PUSH        AX 
1B80    8E 46 C4                  MOV         ES,word ptr -0x3c[BP] 
1B83    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
1B86    26 8B 87 2E 02            MOV         AX,word ptr ES:0x22e[BX] 
1B8B    48                        DEC         AX 
1B8C    48                        DEC         AX 
1B8D    50                        PUSH        AX 
1B8E    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1B91    26 8B 87 2A 02            MOV         AX,word ptr ES:0x22a[BX] 
1B96    40                        INC         AX 
1B97    50                        PUSH        AX 
1B98    8C D1                     MOV         CX,SS 
1B9A    8D 5E E4                  LEA         BX,-0x1c[BP] 
1B9D    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
1BA0    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1BA3    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
1BA6    C5 5E E4                  LDS         BX,dword ptr -0x1c[BP] 
1BA9    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
1BAC    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1BAF    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1BB2    31 C0                     XOR         AX,AX 
1BB4    50                        PUSH        AX 
1BB5    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1BB8                          L$284:
1BB8    50                        PUSH        AX 
1BB9    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1BBC    8E 46 C4                  MOV         ES,word ptr -0x3c[BP] 
1BBF    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
1BC2    26 8B 87 2A 02            MOV         AX,word ptr ES:0x22a[BX] 
1BC7    05 03 00                  ADD         AX,0x0003 
1BCA    50                        PUSH        AX 
1BCB    89 F7                     MOV         DI,SI 
1BCD    D1 E7                     SHL         DI,0x01 
1BCF    D1 E7                     SHL         DI,0x01 
1BD1    FF 73 CA                  PUSH        word ptr -0x36[BP+DI] 
1BD4    FF 73 C8                  PUSH        word ptr -0x38[BP+DI] 
1BD7    FF 76 F8                  PUSH        word ptr -0x8[BP] 
1BDA    FF 76 F6                  PUSH        word ptr -0xa[BP] 
1BDD    8C D1                     MOV         CX,SS 
1BDF    8D 5E E4                  LEA         BX,-0x1c[BP] 
1BE2    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
1BE5    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1BE8    8B 7E F4                  MOV         DI,word ptr -0xc[BP] 
1BEB    FF 5D 14                  CALL        dword ptr 0x14[DI] 
1BEE    E9 4B FF                  JMP         L$280 
1BF1                          L$285:
1BF1    C5 5E E4                  LDS         BX,dword ptr -0x1c[BP] 
1BF4    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
1BF7    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1BFA    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1BFD    31 C0                     XOR         AX,AX 
1BFF    50                        PUSH        AX 
1C00    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1C03    EB B3                     JMP         L$284 

Routine Size: 648 bytes,    Routine Base: Interface_TEXT + 197D

1C05                          void far AppInterface::DrawContextMenuRow( int ):
1C05    51                        PUSH        CX 
1C06    56                        PUSH        SI 
1C07    57                        PUSH        DI 
1C08    55                        PUSH        BP 
1C09    89 E5                     MOV         BP,SP 
1C0B    83 EC 3A                  SUB         SP,0x003a 
1C0E    50                        PUSH        AX 
1C0F    52                        PUSH        DX 
1C10    53                        PUSH        BX 
1C11    8E DA                     MOV         DS,DX 
1C13    89 C3                     MOV         BX,AX 
1C15    80 BF 28 02 00            CMP         byte ptr 0x228[BX],0x00 
1C1A    75 03                     JNE         L$287 
1C1C                          L$286:
1C1C    E9 E8 01                  JMP         L$290 
1C1F                          L$287:
1C1F    8B 46 C0                  MOV         AX,word ptr -0x40[BP] 
1C22    85 C0                     TEST        AX,AX 
1C24    7C F6                     JL          L$286 
1C26    3D 07 00                  CMP         AX,0x0007 
1C29    7D F1                     JGE         L$286 
1C2B    31 C9                     XOR         CX,CX 
1C2D    BB 01 00                  MOV         BX,0x0001 
1C30    B8 00 00                  MOV         AX,offset DataPack far Assets 
1C33    8C D2                     MOV         DX,SS 
1C35    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
1C3A    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1C3D    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1C40    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1C43    89 56 F6                  MOV         word ptr -0xa[BP],DX 
1C46    B9 0E 00                  MOV         CX,0x000e 
1C49    16                        PUSH        SS 
1C4A    07                        POP         ES 
1C4B    8D 7E C6                  LEA         DI,-0x3a[BP] 
1C4E    16                        PUSH        SS 
1C4F    1F                        POP         DS 
1C50    BE 00 00                  MOV         SI,offset char const far * const far AppInterface::void far DrawContextMenuRow( int )::.0::__staticinit[] 
1C53    F3 A5                     REP MOVSW   
1C55    8B 46 C2                  MOV         AX,word ptr -0x3e[BP] 
1C58    89 46 E0                  MOV         word ptr -0x20[BP],AX 
1C5B    8B 5E C4                  MOV         BX,word ptr -0x3c[BP] 
1C5E    81 C3 38 02               ADD         BX,0x0238 
1C62    89 5E DE                  MOV         word ptr -0x22[BP],BX 
1C65    8E DA                     MOV         DS,DX 
1C67    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
1C6A    8A 9F 60 04               MOV         BL,byte ptr 0x460[BX] 
1C6E    30 FF                     XOR         BH,BH 
1C70    8B 46 C0                  MOV         AX,word ptr -0x40[BP] 
1C73    40                        INC         AX 
1C74    F7 EB                     IMUL        BX 
1C76    8E 5E C2                  MOV         DS,word ptr -0x3e[BP] 
1C79    8B 76 C4                  MOV         SI,word ptr -0x3c[BP] 
1C7C    8B 8C 2C 02               MOV         CX,word ptr 0x22c[SI] 
1C80    41                        INC         CX 
1C81    89 CA                     MOV         DX,CX 
1C83    01 C2                     ADD         DX,AX 
1C85    89 56 F2                  MOV         word ptr -0xe[BP],DX 
1C88    8B B4 2A 02               MOV         SI,word ptr 0x22a[SI] 
1C8C    8B 7E C4                  MOV         DI,word ptr -0x3c[BP] 
1C8F    03 B5 2E 02               ADD         SI,word ptr 0x22e[DI] 
1C93    8B 46 C0                  MOV         AX,word ptr -0x40[BP] 
1C96    F7 EB                     IMUL        BX 
1C98    89 CA                     MOV         DX,CX 
1C9A    01 C2                     ADD         DX,AX 
1C9C    89 FB                     MOV         BX,DI 
1C9E    8B BF 2A 02               MOV         DI,word ptr 0x22a[BX] 
1CA2    47                        INC         DI 
1CA3    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
1CA8    4E                        DEC         SI 
1CA9    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
1CAC    8B 4F 06                  MOV         CX,word ptr 0x6[BX] 
1CAF    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
1CB2    89 4E E4                  MOV         word ptr -0x1c[BP],CX 
1CB5    89 7E E6                  MOV         word ptr -0x1a[BP],DI 
1CB8    89 56 E8                  MOV         word ptr -0x18[BP],DX 
1CBB    89 76 EA                  MOV         word ptr -0x16[BP],SI 
1CBE    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1CC1    89 46 EC                  MOV         word ptr -0x14[BP],AX 
1CC4    31 C0                     XOR         AX,AX 
1CC6    89 46 EE                  MOV         word ptr -0x12[BP],AX 
1CC9    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1CCC    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
1CCF    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
1CD2    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
1CD5    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
1CD8    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
1CDB    8A 9F 60 04               MOV         BL,byte ptr 0x460[BX] 
1CDF    30 FF                     XOR         BH,BH 
1CE1    8B 46 C0                  MOV         AX,word ptr -0x40[BP] 
1CE4    F7 EB                     IMUL        BX 
1CE6    8E 5E C2                  MOV         DS,word ptr -0x3e[BP] 
1CE9    8B 5E C4                  MOV         BX,word ptr -0x3c[BP] 
1CEC    8B B7 2C 02               MOV         SI,word ptr 0x22c[BX] 
1CF0    46                        INC         SI 
1CF1    01 C6                     ADD         SI,AX 
1CF3    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1CF8    C4 3F                     LES         DI,dword ptr [BX] 
1CFA    89 D8                     MOV         AX,BX 
1CFC    8C DA                     MOV         DX,DS 
1CFE    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
1D02    8B 46 C0                  MOV         AX,word ptr -0x40[BP] 
1D05    3D 04 00                  CMP         AX,0x0004 
1D08    7D 77                     JGE         L$288 
1D0A    8E 5E C2                  MOV         DS,word ptr -0x3e[BP] 
1D0D    8B 5E C4                  MOV         BX,word ptr -0x3c[BP] 
1D10    3B 87 32 02               CMP         AX,word ptr 0x232[BX] 
1D14    75 6B                     JNE         L$288 
1D16    C5 5E E2                  LDS         BX,dword ptr -0x1e[BP] 
1D19    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1D1C    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1D1F    30 E4                     XOR         AH,AH 
1D21    50                        PUSH        AX 
1D22    C4 5E F8                  LES         BX,dword ptr -0x8[BP] 
1D25    26 8A 87 60 04            MOV         AL,byte ptr ES:0x460[BX] 
1D2A    50                        PUSH        AX 
1D2B    8E 46 C2                  MOV         ES,word ptr -0x3e[BP] 
1D2E    8B 5E C4                  MOV         BX,word ptr -0x3c[BP] 
1D31    26 8B 87 2E 02            MOV         AX,word ptr ES:0x22e[BX] 
1D36    48                        DEC         AX 
1D37    48                        DEC         AX 
1D38    50                        PUSH        AX 
1D39    56                        PUSH        SI 
1D3A    26 8B 87 2A 02            MOV         AX,word ptr ES:0x22a[BX] 
1D3F    40                        INC         AX 
1D40    50                        PUSH        AX 
1D41    8C D1                     MOV         CX,SS 
1D43    8D 5E E2                  LEA         BX,-0x1e[BP] 
1D46    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1D49    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1D4C    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
1D4F    C5 5E E2                  LDS         BX,dword ptr -0x1e[BP] 
1D52    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1D55    31 C0                     XOR         AX,AX 
1D57    50                        PUSH        AX 
1D58    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1D5B    50                        PUSH        AX 
1D5C    56                        PUSH        SI 
1D5D    8E 46 C2                  MOV         ES,word ptr -0x3e[BP] 
1D60    8B 5E C4                  MOV         BX,word ptr -0x3c[BP] 
1D63    26 8B 87 2A 02            MOV         AX,word ptr ES:0x22a[BX] 
1D68    05 03 00                  ADD         AX,0x0003 
1D6B    50                        PUSH        AX 
1D6C    8B 76 C0                  MOV         SI,word ptr -0x40[BP] 
1D6F    D1 E6                     SHL         SI,0x01 
1D71    D1 E6                     SHL         SI,0x01 
1D73    FF 72 C8                  PUSH        word ptr -0x38[BP+SI] 
1D76    FF 72 C6                  PUSH        word ptr -0x3a[BP+SI] 
1D79    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1D7C    FF 76 F8                  PUSH        word ptr -0x8[BP] 
1D7F    EB 69                     JMP         L$289 
1D81                          L$288:
1D81    C5 5E E2                  LDS         BX,dword ptr -0x1e[BP] 
1D84    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1D87    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1D8A    30 E4                     XOR         AH,AH 
1D8C    50                        PUSH        AX 
1D8D    C4 5E F4                  LES         BX,dword ptr -0xc[BP] 
1D90    26 8A 87 60 04            MOV         AL,byte ptr ES:0x460[BX] 
1D95    50                        PUSH        AX 
1D96    8E 46 C2                  MOV         ES,word ptr -0x3e[BP] 
1D99    8B 5E C4                  MOV         BX,word ptr -0x3c[BP] 
1D9C    26 8B 87 2E 02            MOV         AX,word ptr ES:0x22e[BX] 
1DA1    48                        DEC         AX 
1DA2    48                        DEC         AX 
1DA3    50                        PUSH        AX 
1DA4    56                        PUSH        SI 
1DA5    26 8B 87 2A 02            MOV         AX,word ptr ES:0x22a[BX] 
1DAA    40                        INC         AX 
1DAB    50                        PUSH        AX 
1DAC    8C D1                     MOV         CX,SS 
1DAE    8D 5E E2                  LEA         BX,-0x1e[BP] 
1DB1    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1DB4    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1DB7    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
1DBA    C5 5E E2                  LDS         BX,dword ptr -0x1e[BP] 
1DBD    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1DC0    31 C0                     XOR         AX,AX 
1DC2    50                        PUSH        AX 
1DC3    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1DC6    50                        PUSH        AX 
1DC7    56                        PUSH        SI 
1DC8    8E 46 C2                  MOV         ES,word ptr -0x3e[BP] 
1DCB    8B 5E C4                  MOV         BX,word ptr -0x3c[BP] 
1DCE    26 8B 87 2A 02            MOV         AX,word ptr ES:0x22a[BX] 
1DD3    05 03 00                  ADD         AX,0x0003 
1DD6    50                        PUSH        AX 
1DD7    8B 76 C0                  MOV         SI,word ptr -0x40[BP] 
1DDA    D1 E6                     SHL         SI,0x01 
1DDC    D1 E6                     SHL         SI,0x01 
1DDE    FF 72 C8                  PUSH        word ptr -0x38[BP+SI] 
1DE1    FF 72 C6                  PUSH        word ptr -0x3a[BP+SI] 
1DE4    FF 76 F6                  PUSH        word ptr -0xa[BP] 
1DE7    FF 76 F4                  PUSH        word ptr -0xc[BP] 
1DEA                          L$289:
1DEA    8C D1                     MOV         CX,SS 
1DEC    8D 5E E2                  LEA         BX,-0x1e[BP] 
1DEF    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1DF2    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1DF5    FF 5D 14                  CALL        dword ptr 0x14[DI] 
1DF8    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1DFD    C4 37                     LES         SI,dword ptr [BX] 
1DFF    89 D8                     MOV         AX,BX 
1E01    8C DA                     MOV         DX,DS 
1E03    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
1E07                          L$290:
1E07    89 EC                     MOV         SP,BP 
1E09    5D                        POP         BP 
1E0A    5F                        POP         DI 
1E0B    5E                        POP         SI 
1E0C    59                        POP         CX 
1E0D    CB                        RETF        

Routine Size: 521 bytes,    Routine Base: Interface_TEXT + 1C05

1E0E                          int far AppInterface::PickContextMenuAction( int, int ):
1E0E    56                        PUSH        SI 
1E0F    57                        PUSH        DI 
1E10    55                        PUSH        BP 
1E11    89 E5                     MOV         BP,SP 
1E13    50                        PUSH        AX 
1E14    89 C6                     MOV         SI,AX 
1E16    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1E19    89 CF                     MOV         DI,CX 
1E1B    8E DA                     MOV         DS,DX 
1E1D    80 BC 28 02 00            CMP         byte ptr 0x228[SI],0x00 
1E22    74 54                     JE          L$291 
1E24    3B 9C 2A 02               CMP         BX,word ptr 0x22a[SI] 
1E28    7C 4E                     JL          L$291 
1E2A    3B 8C 2C 02               CMP         CX,word ptr 0x22c[SI] 
1E2E    7C 48                     JL          L$291 
1E30    8B 84 2A 02               MOV         AX,word ptr 0x22a[SI] 
1E34    03 84 2E 02               ADD         AX,word ptr 0x22e[SI] 
1E38    39 C3                     CMP         BX,AX 
1E3A    7D 3C                     JGE         L$291 
1E3C    8B 84 2C 02               MOV         AX,word ptr 0x22c[SI] 
1E40    03 84 30 02               ADD         AX,word ptr 0x230[SI] 
1E44    39 C1                     CMP         CX,AX 
1E46    7D 30                     JGE         L$291 
1E48    31 C9                     XOR         CX,CX 
1E4A    BB 01 00                  MOV         BX,0x0001 
1E4D    B8 00 00                  MOV         AX,offset DataPack far Assets 
1E50    8C D2                     MOV         DX,SS 
1E52    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
1E57    89 C3                     MOV         BX,AX 
1E59    8E DA                     MOV         DS,DX 
1E5B    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
1E5E    89 F8                     MOV         AX,DI 
1E60    26 2B 84 2C 02            SUB         AX,word ptr ES:0x22c[SI] 
1E65    8A 9F 60 04               MOV         BL,byte ptr 0x460[BX] 
1E69    30 FF                     XOR         BH,BH 
1E6B    48                        DEC         AX 
1E6C    99                        CWD         
1E6D    F7 FB                     IDIV        BX 
1E6F    85 C0                     TEST        AX,AX 
1E71    7C 05                     JL          L$291 
1E73    3D 04 00                  CMP         AX,0x0004 
1E76    7C 03                     JL          L$292 
1E78                          L$291:
1E78    B8 FF FF                  MOV         AX,0xffff 
1E7B                          L$292:
1E7B    E9 0D 0F                  JMP         L$470 

Routine Size: 112 bytes,    Routine Base: Interface_TEXT + 1E0E

1E7E                          bool far AppInterface::HandleContextMenuKey( short unsigned ):
1E7E    51                        PUSH        CX 
1E7F    56                        PUSH        SI 
1E80    89 C6                     MOV         SI,AX 
1E82    89 D1                     MOV         CX,DX 
1E84    89 D8                     MOV         AX,BX 
1E86    83 FB 20                  CMP         BX,0x0020 
1E89    72 54                     JB          L$297 
1E8B    76 54                     JBE         L$298 
1E8D    81 FB 00 4B               CMP         BX,0x4b00 
1E91    72 6A                     JB          L$300 
1E93    76 18                     JBE         L$294 
1E95    81 FB 00 50               CMP         BX,0x5000 
1E99    74 48                     JE          L$299 
1E9B    81 FB 00 4D               CMP         BX,0x4d00 
1E9F    E9 82 00                  JMP         L$304 
1EA2                          L$293:
1EA2    BB 01 00                  MOV         BX,0x0001 
1EA5    89 F0                     MOV         AX,SI 
1EA7    0E                        PUSH        CS 
1EA8    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
1EAB    EB 2D                     JMP         L$296 
1EAD                          L$294:
1EAD    8E D9                     MOV         DS,CX 
1EAF    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1EB3    8D 47 FF                  LEA         AX,-0x1[BX] 
1EB6    89 84 32 02               MOV         word ptr 0x232[SI],AX 
1EBA    85 C0                     TEST        AX,AX 
1EBC    7D 06                     JGE         L$295 
1EBE    C7 84 32 02 03 00         MOV         word ptr 0x232[SI],0x0003 
1EC4                          L$295:
1EC4    89 F0                     MOV         AX,SI 
1EC6    89 CA                     MOV         DX,CX 
1EC8    0E                        PUSH        CS 
1EC9    E8 00 00                  CALL        void far AppInterface::DrawContextMenuRow( int ) 
1ECC    8E D9                     MOV         DS,CX 
1ECE    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1ED2    89 F0                     MOV         AX,SI 
1ED4    89 CA                     MOV         DX,CX 
1ED6    0E                        PUSH        CS 
1ED7    E8 00 00                  CALL        void far AppInterface::DrawContextMenuRow( int ) 
1EDA                          L$296:
1EDA    B0 01                     MOV         AL,0x01 
1EDC    5E                        POP         SI 
1EDD    59                        POP         CX 
1EDE    CB                        RETF        
1EDF                          L$297:
1EDF    EB 36                     JMP         L$303 
1EE1                          L$298:
1EE1    EB 1C                     JMP         L$301 
1EE3                          L$299:
1EE3    8E D9                     MOV         DS,CX 
1EE5    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1EE9    8D 47 01                  LEA         AX,0x1[BX] 
1EEC    89 84 32 02               MOV         word ptr 0x232[SI],AX 
1EF0    3D 04 00                  CMP         AX,0x0004 
1EF3    7C CF                     JL          L$295 
1EF5    C7 84 32 02 00 00         MOV         word ptr 0x232[SI],0x0000 
1EFB    EB C7                     JMP         L$295 
1EFD                          L$300:
1EFD    EB 10                     JMP         L$302 
1EFF                          L$301:
1EFF    8E D9                     MOV         DS,CX 
1F01    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1F05    89 F0                     MOV         AX,SI 
1F07    89 CA                     MOV         DX,CX 
1F09    0E                        PUSH        CS 
1F0A    E8 00 00                  CALL        void far AppInterface::ExecuteContextMenuAction( int ) 
1F0D    EB CB                     JMP         L$296 
1F0F                          L$302:
1F0F    81 FB 00 48               CMP         BX,0x4800 
1F13    74 98                     JE          L$294 
1F15    EB 0F                     JMP         L$305 
1F17                          L$303:
1F17    83 FB 1B                  CMP         BX,0x001b 
1F1A    74 86                     JE          L$293 
1F1C    83 FB 0D                  CMP         BX,0x000d 
1F1F    74 DE                     JE          L$301 
1F21    83 FB 09                  CMP         BX,0x0009 
1F24                          L$304:
1F24    74 BD                     JE          L$299 
1F26                          L$305:
1F26    30 C0                     XOR         AL,AL 
1F28    5E                        POP         SI 
1F29    59                        POP         CX 
1F2A    CB                        RETF        

Routine Size: 173 bytes,    Routine Base: Interface_TEXT + 1E7E

1F2B                          void far AppInterface::UpdateContextMenu( int, int, int ):
1F2B    56                        PUSH        SI 
1F2C    57                        PUSH        DI 
1F2D    55                        PUSH        BP 
1F2E    89 E5                     MOV         BP,SP 
1F30    83 EC 08                  SUB         SP,0x0008 
1F33    89 C6                     MOV         SI,AX 
1F35    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1F38    F6 46 0A 02               TEST        byte ptr 0xa[BP],0x02 
1F3C    74 1D                     JE          L$306 
1F3E    8E DA                     MOV         DS,DX 
1F40    F6 84 20 02 02            TEST        byte ptr 0x220[SI],0x02 
1F45    75 14                     JNE         L$306 
1F47    BB 01 00                  MOV         BX,0x0001 
1F4A    0E                        PUSH        CS 
1F4B    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
1F4E    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1F51    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1F54    89 84 20 02               MOV         word ptr 0x220[SI],AX 
1F58    E9 B1 00                  JMP         L$310 
1F5B                          L$306:
1F5B    89 F0                     MOV         AX,SI 
1F5D    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1F60    0E                        PUSH        CS 
1F61    E8 00 00                  CALL        int far AppInterface::PickContextMenuAction( int, int ) 
1F64    85 C0                     TEST        AX,AX 
1F66    7C 28                     JL          L$307 
1F68    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1F6B    3B 84 32 02               CMP         AX,word ptr 0x232[SI] 
1F6F    74 1F                     JE          L$307 
1F71    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1F75    89 84 32 02               MOV         word ptr 0x232[SI],AX 
1F79    89 F0                     MOV         AX,SI 
1F7B    8C DA                     MOV         DX,DS 
1F7D    0E                        PUSH        CS 
1F7E    E8 00 00                  CALL        void far AppInterface::DrawContextMenuRow( int ) 
1F81    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1F84    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1F88    89 F0                     MOV         AX,SI 
1F8A    8C DA                     MOV         DX,DS 
1F8C    0E                        PUSH        CS 
1F8D    E8 00 00                  CALL        void far AppInterface::DrawContextMenuRow( int ) 
1F90                          L$307:
1F90    36 C5 3E 00 00            LDS         DI,dword ptr SS:InputDriver far * far Platform::input 
1F95    8B 1D                     MOV         BX,word ptr [DI] 
1F97    89 5E FA                  MOV         word ptr -0x6[BP],BX 
1F9A    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
1F9D    8D 5E F8                  LEA         BX,-0x8[BP] 
1FA0    16                        PUSH        SS 
1FA1    53                        PUSH        BX 
1FA2    8C D1                     MOV         CX,SS 
1FA4    8D 5E FC                  LEA         BX,-0x4[BP] 
1FA7    89 F8                     MOV         AX,DI 
1FA9    8C DA                     MOV         DX,DS 
1FAB    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
1FAE    26 FF 5D 20               CALL        dword ptr ES:0x20[DI] 
1FB2    84 C0                     TEST        AL,AL 
1FB4    74 2E                     JE          L$309 
1FB6    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
1FB9    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
1FBC    89 F0                     MOV         AX,SI 
1FBE    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1FC1    0E                        PUSH        CS 
1FC2    E8 00 00                  CALL        int far AppInterface::PickContextMenuAction( int, int ) 
1FC5    85 C0                     TEST        AX,AX 
1FC7    7C 0D                     JL          L$308 
1FC9    89 C3                     MOV         BX,AX 
1FCB    89 F0                     MOV         AX,SI 
1FCD    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1FD0    0E                        PUSH        CS 
1FD1    E8 00 00                  CALL        void far AppInterface::ExecuteContextMenuAction( int ) 
1FD4    EB 36                     JMP         L$310 
1FD6                          L$308:
1FD6    BB 01 00                  MOV         BX,0x0001 
1FD9    89 F0                     MOV         AX,SI 
1FDB    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1FDE    0E                        PUSH        CS 
1FDF    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
1FE2    EB 28                     JMP         L$310 
1FE4                          L$309:
1FE4    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1FE9    C4 3F                     LES         DI,dword ptr [BX] 
1FEB    89 D8                     MOV         AX,BX 
1FED    8C DA                     MOV         DX,DS 
1FEF    26 FF 5D 2C               CALL        dword ptr ES:0x2c[DI] 
1FF3    89 C3                     MOV         BX,AX 
1FF5    85 C0                     TEST        AX,AX 
1FF7    74 13                     JE          L$310 
1FF9    89 F0                     MOV         AX,SI 
1FFB    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1FFE    0E                        PUSH        CS 
1FFF    E8 00 00                  CALL        bool far AppInterface::HandleContextMenuKey( short unsigned ) 
2002    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2005    80 BC 28 02 00            CMP         byte ptr 0x228[SI],0x00 
200A    75 D8                     JNE         L$309 
200C                          L$310:
200C    89 EC                     MOV         SP,BP 
200E    5D                        POP         BP 
200F    5F                        POP         DI 
2010    E9 B5 F3                  JMP         L$232 

Routine Size: 232 bytes,    Routine Base: Interface_TEXT + 1F2B

2013                          void far AppInterface::ExecuteContextMenuAction( int ):
2013    51                        PUSH        CX 
2014    56                        PUSH        SI 
2015    57                        PUSH        DI 
2016    55                        PUSH        BP 
2017    89 E5                     MOV         BP,SP 
2019    83 EC 62                  SUB         SP,0x0062 
201C    50                        PUSH        AX 
201D    52                        PUSH        DX 
201E    89 DE                     MOV         SI,BX 
2020    8E DA                     MOV         DS,DX 
2022    89 C3                     MOV         BX,AX 
2024    8B BF 34 02               MOV         DI,word ptr 0x234[BX] 
2028    8B 87 36 02               MOV         AX,word ptr 0x236[BX] 
202C    89 46 EC                  MOV         word ptr -0x14[BP],AX 
202F    B8 18 00                  MOV         AX,0x0018 
2032    50                        PUSH        AX 
2033    81 C3 38 02               ADD         BX,0x0238 
2037    89 D1                     MOV         CX,DX 
2039    8C D2                     MOV         DX,SS 
203B    8D 46 9E                  LEA         AX,-0x62[BP] 
203E    9A 00 00 00 00            CALL        strncpy_ 
2043    C6 46 B5 00               MOV         byte ptr -0x4b[BP],0x00 
2047    8D 56 9E                  LEA         DX,-0x62[BP] 
204A    16                        PUSH        SS 
204B    52                        PUSH        DX 
204C    FF 76 EC                  PUSH        word ptr -0x14[BP] 
204F    57                        PUSH        DI 
2050    56                        PUSH        SI 
2051    B8 00 00                  MOV         AX,Interface_DATA2 
2054    50                        PUSH        AX 
2055    B8 43 02                  MOV         AX,offset L$561 
2058    50                        PUSH        AX 
2059    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
205E    83 C4 0E                  ADD         SP,0x000e 
2061    BB 01 00                  MOV         BX,0x0001 
2064    8B 46 9C                  MOV         AX,word ptr -0x64[BP] 
2067    8B 56 9A                  MOV         DX,word ptr -0x66[BP] 
206A    0E                        PUSH        CS 
206B    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
206E    83 FE 01                  CMP         SI,0x0001 
2071    72 3B                     JB          L$313 
2073    76 23                     JBE         L$312 
2075    83 FE 03                  CMP         SI,0x0003 
2078    74 37                     JE          L$314 
207A    83 FE 02                  CMP         SI,0x0002 
207D    74 35                     JE          L$315 
207F    E9 85 FD                  JMP         L$290 
2082                          L$311:
2082    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
2085    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
2088    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
208C    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
2090    9A 00 00 00 00            CALL        void far App::PreviousPage() 
2095    E9 6F FD                  JMP         L$290 
2098                          L$312:
2098    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
209B    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
209E    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
20A2    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
20A6    9A 00 00 00 00            CALL        void far App::NextPage() 
20AB    E9 59 FD                  JMP         L$290 
20AE                          L$313:
20AE    E9 86 09                  JMP         L$447 
20B1                          L$314:
20B1    E9 75 09                  JMP         L$446 
20B4                          L$315:
20B4    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
20B7    85 C0                     TEST        AX,AX 
20B9    75 07                     JNE         L$317 
20BB    85 FF                     TEST        DI,DI 
20BD    75 03                     JNE         L$317 
20BF                          L$316:
20BF    E9 00 09                  JMP         L$443 
20C2                          L$317:
20C2    8E D8                     MOV         DS,AX 
20C4    8A 45 02                  MOV         AL,byte ptr 0x2[DI] 
20C7    24 7F                     AND         AL,0x7f 
20C9    34 C0                     XOR         AL,0xc0 
20CB    04 40                     ADD         AL,0x40 
20CD    3C 06                     CMP         AL,0x06 
20CF    75 EE                     JNE         L$316 
20D1    83 C7 14                  ADD         DI,0x0014 
20D4    B8 0E 00                  MOV         AX,0x000e 
20D7    50                        PUSH        AX 
20D8    BB AA 00                  MOV         BX,offset L$526 
20DB    B9 00 00                  MOV         CX,Interface_DATA2 
20DE    89 F8                     MOV         AX,DI 
20E0    8C DA                     MOV         DX,DS 
20E2    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
20E7    85 D2                     TEST        DX,DX 
20E9    75 04                     JNE         L$318 
20EB    85 C0                     TEST        AX,AX 
20ED    74 D0                     JE          L$316 
20EF                          L$318:
20EF    B8 0E 00                  MOV         AX,0x000e 
20F2    50                        PUSH        AX 
20F3    BB AA 00                  MOV         BX,offset L$526 
20F6    B9 00 00                  MOV         CX,Interface_DATA2 
20F9    89 F8                     MOV         AX,DI 
20FB    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
20FE    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
2103    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
2106    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
2109    8B BF 14 02               MOV         DI,word ptr 0x214[BX] 
210D    8B 9F 16 02               MOV         BX,word ptr 0x216[BX] 
2111    83 C7 42                  ADD         DI,0x0042 
2114    89 5E E4                  MOV         word ptr -0x1c[BP],BX 
2117    89 C6                     MOV         SI,AX 
2119    89 56 FE                  MOV         word ptr -0x2[BP],DX 
211C    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
2122    75 0C                     JNE         L$319 
2124    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
212A    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
2130                          L$319:
2130    BB C5 00                  MOV         BX,offset L$527 
2133    B9 00 00                  MOV         CX,Interface_DATA2 
2136    89 F0                     MOV         AX,SI 
2138    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
213B    9A 00 00 00 00            CALL        strstr_ 
2140    89 C1                     MOV         CX,AX 
2142    85 D2                     TEST        DX,DX 
2144    75 04                     JNE         L$320 
2146    85 C0                     TEST        AX,AX 
2148    74 64                     JE          L$327 
214A                          L$320:
214A    BB 3F 00                  MOV         BX,0x003f 
214D    89 F0                     MOV         AX,SI 
214F    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2152    9A 00 00 00 00            CALL        strchr_ 
2157    85 D2                     TEST        DX,DX 
2159    75 04                     JNE         L$321 
215B    85 C0                     TEST        AX,AX 
215D    74 04                     JE          L$322 
215F                          L$321:
215F    39 C1                     CMP         CX,AX 
2161    73 4B                     JAE         L$327 
2163                          L$322:
2163    89 F3                     MOV         BX,SI 
2165    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
2168    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
216B    8C D2                     MOV         DX,SS 
216D    9A 00 00 00 00            CALL        strcpy_ 
2172    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2175    16                        PUSH        SS 
2176    1F                        POP         DS 
2177    EB 01                     JMP         L$324 
2179                          L$323:
2179    43                        INC         BX 
217A                          L$324:
217A    8A 07                     MOV         AL,byte ptr [BX] 
217C    84 C0                     TEST        AL,AL 
217E    74 09                     JE          L$325 
2180    3C 5C                     CMP         AL,0x5c 
2182    75 F5                     JNE         L$323 
2184    C6 07 2F                  MOV         byte ptr [BX],0x2f 
2187    EB F0                     JMP         L$323 
2189                          L$325:
2189    BB C9 00                  MOV         BX,offset L$528 
218C    B9 00 00                  MOV         CX,Interface_DATA2 
218F    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2192    8C D2                     MOV         DX,SS 
2194    9A 00 00 00 00            CALL        strstr_ 
2199    85 D2                     TEST        DX,DX 
219B    75 04                     JNE         L$326 
219D    85 C0                     TEST        AX,AX 
219F    74 10                     JE          L$328 
21A1                          L$326:
21A1    89 C3                     MOV         BX,AX 
21A3    43                        INC         BX 
21A4    43                        INC         BX 
21A5    89 D1                     MOV         CX,DX 
21A7    9A 00 00 00 00            CALL        strcpy_ 
21AC    EB DB                     JMP         L$325 
21AE                          L$327:
21AE    E9 54 01                  JMP         L$346 
21B1                          L$328:
21B1    BB CD 00                  MOV         BX,offset L$529 
21B4    B9 00 00                  MOV         CX,Interface_DATA2 
21B7    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
21BA    8C D2                     MOV         DX,SS 
21BC    9A 00 00 00 00            CALL        strstr_ 
21C1    89 46 F8                  MOV         word ptr -0x8[BP],AX 
21C4    89 D7                     MOV         DI,DX 
21C6    BB D2 00                  MOV         BX,offset L$530 
21C9    B9 00 00                  MOV         CX,Interface_DATA2 
21CC    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
21CF    8C D2                     MOV         DX,SS 
21D1    9A 00 00 00 00            CALL        strstr_ 
21D6    89 C6                     MOV         SI,AX 
21D8    89 46 DA                  MOV         word ptr -0x26[BP],AX 
21DB    85 D2                     TEST        DX,DX 
21DD    75 04                     JNE         L$329 
21DF    85 C0                     TEST        AX,AX 
21E1    74 06                     JE          L$330 
21E3                          L$329:
21E3    83 C6 03                  ADD         SI,0x0003 
21E6    89 76 DA                  MOV         word ptr -0x26[BP],SI 
21E9                          L$330:
21E9    85 FF                     TEST        DI,DI 
21EB    75 06                     JNE         L$331 
21ED    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
21F1    74 24                     JE          L$333 
21F3                          L$331:
21F3    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
21F6    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
21F9    76 1C                     JBE         L$333 
21FB    89 7E EA                  MOV         word ptr -0x16[BP],DI 
21FE    89 C6                     MOV         SI,AX 
2200    4E                        DEC         SI 
2201    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
2204                          L$332:
2204    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2208    76 0F                     JBE         L$334 
220A    80 3C 2F                  CMP         byte ptr [SI],0x2f 
220D    74 0A                     JE          L$334 
220F    3B 76 DA                  CMP         SI,word ptr -0x26[BP] 
2212    76 05                     JBE         L$334 
2214    4E                        DEC         SI 
2215    EB ED                     JMP         L$332 
2217                          L$333:
2217    EB 6A                     JMP         L$338 
2219                          L$334:
2219    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
221C    80 3C 2F                  CMP         byte ptr [SI],0x2f 
221F    75 06                     JNE         L$335 
2221    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2225    77 33                     JA          L$337 
2227                          L$335:
2227    85 FF                     TEST        DI,DI 
2229    75 06                     JNE         L$336 
222B    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
222F    74 52                     JE          L$338 
2231                          L$336:
2231    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
2234    83 C3 03                  ADD         BX,0x0003 
2237    89 F9                     MOV         CX,DI 
2239    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
223C    89 FA                     MOV         DX,DI 
223E    9A 00 00 00 00            CALL        strcpy_ 
2243    BB DB 00                  MOV         BX,offset L$532 
2246    B9 00 00                  MOV         CX,Interface_DATA2 
2249    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
224C    8C D2                     MOV         DX,SS 
224E    9A 00 00 00 00            CALL        strstr_ 
2253    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2256    89 D7                     MOV         DI,DX 
2258    EB CD                     JMP         L$335 
225A                          L$337:
225A    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
225D    83 C3 03                  ADD         BX,0x0003 
2260    89 F9                     MOV         CX,DI 
2262    89 F0                     MOV         AX,SI 
2264    8C DA                     MOV         DX,DS 
2266    9A 00 00 00 00            CALL        strcpy_ 
226B    BB D6 00                  MOV         BX,offset L$531 
226E    B9 00 00                  MOV         CX,Interface_DATA2 
2271    89 F0                     MOV         AX,SI 
2273    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
2276    9A 00 00 00 00            CALL        strstr_ 
227B    89 46 F8                  MOV         word ptr -0x8[BP],AX 
227E    89 D7                     MOV         DI,DX 
2280    E9 66 FF                  JMP         L$330 
2283                          L$338:
2283    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2286    8C 56 EE                  MOV         word ptr -0x12[BP],SS 
2289    16                        PUSH        SS 
228A    07                        POP         ES 
228B    EB 01                     JMP         L$340 
228D                          L$339:
228D    43                        INC         BX 
228E                          L$340:
228E    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
2291    80 3F 00                  CMP         byte ptr [BX],0x00 
2294    74 4B                     JE          L$344 
2296    89 D9                     MOV         CX,BX 
2298    8C D8                     MOV         AX,DS 
229A    8C 5E D6                  MOV         word ptr -0x2a[BP],DS 
229D    8D 7E BC                  LEA         DI,-0x44[BP] 
22A0    16                        PUSH        SS 
22A1    1F                        POP         DS 
22A2    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
22A5    A5                        MOVSW       
22A6    A5                        MOVSW       
22A7    A4                        MOVSB       
22A8    8E D8                     MOV         DS,AX 
22AA    80 3F 26                  CMP         byte ptr [BX],0x26 
22AD    75 DE                     JNE         L$339 
22AF    31 F6                     XOR         SI,SI 
22B1    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
22B4    EB 0F                     JMP         L$343 
22B6                          L$341:
22B6    30 E4                     XOR         AH,AH 
22B8    89 C2                     MOV         DX,AX 
22BA                          L$342:
22BA    3A 52 BC                  CMP         DL,byte ptr -0x44[BP+SI] 
22BD    75 CE                     JNE         L$339 
22BF    46                        INC         SI 
22C0    83 FE 04                  CMP         SI,0x0004 
22C3    7D 1F                     JGE         L$345 
22C5                          L$343:
22C5    89 CF                     MOV         DI,CX 
22C7    01 F7                     ADD         DI,SI 
22C9    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
22CC    84 C0                     TEST        AL,AL 
22CE    74 BD                     JE          L$339 
22D0    3C 41                     CMP         AL,0x41 
22D2    72 E2                     JB          L$341 
22D4    3C 5A                     CMP         AL,0x5a 
22D6    77 DE                     JA          L$341 
22D8    30 E4                     XOR         AH,AH 
22DA    89 C2                     MOV         DX,AX 
22DC    83 C2 20                  ADD         DX,0x0020 
22DF    EB D9                     JMP         L$342 
22E1                          L$344:
22E1    E9 AD 06                  JMP         L$441 
22E4                          L$345:
22E4    8D 4F 05                  LEA         CX,0x5[BX] 
22E7    89 C8                     MOV         AX,CX 
22E9    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
22EC    9A 00 00 00 00            CALL        strlen_ 
22F1    40                        INC         AX 
22F2    50                        PUSH        AX 
22F3    8D 47 01                  LEA         AX,0x1[BX] 
22F6    89 CB                     MOV         BX,CX 
22F8    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
22FB    89 CA                     MOV         DX,CX 
22FD    9A 00 00 00 00            CALL        memmove_ 
2302    E9 7E FF                  JMP         L$338 
2305                          L$346:
2305    BB E0 00                  MOV         BX,offset L$533 
2308    B9 00 00                  MOV         CX,Interface_DATA2 
230B    89 F0                     MOV         AX,SI 
230D    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2310    9A 00 00 00 00            CALL        strstr_ 
2315    3B 56 FE                  CMP         DX,word ptr -0x2[BP] 
2318    75 5F                     JNE         L$351 
231A    39 F0                     CMP         AX,SI 
231C    75 5B                     JNE         L$351 
231E    BB E3 00                  MOV         BX,offset L$534 
2321    B9 00 00                  MOV         CX,Interface_DATA2 
2324    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2327    8C D2                     MOV         DX,SS 
2329    9A 00 00 00 00            CALL        strcpy_ 
232E    89 F3                     MOV         BX,SI 
2330    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
2333    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
2336    8C D2                     MOV         DX,SS 
2338    9A 00 00 00 00            CALL        strcpy_ 
233D    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2340    16                        PUSH        SS 
2341    1F                        POP         DS 
2342    EB 01                     JMP         L$348 
2344                          L$347:
2344    43                        INC         BX 
2345                          L$348:
2345    8A 07                     MOV         AL,byte ptr [BX] 
2347    84 C0                     TEST        AL,AL 
2349    74 09                     JE          L$349 
234B    3C 5C                     CMP         AL,0x5c 
234D    75 F5                     JNE         L$347 
234F    C6 07 2F                  MOV         byte ptr [BX],0x2f 
2352    EB F0                     JMP         L$347 
2354                          L$349:
2354    BB C9 00                  MOV         BX,offset L$528 
2357    B9 00 00                  MOV         CX,Interface_DATA2 
235A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
235D    8C D2                     MOV         DX,SS 
235F    9A 00 00 00 00            CALL        strstr_ 
2364    85 D2                     TEST        DX,DX 
2366    75 04                     JNE         L$350 
2368    85 C0                     TEST        AX,AX 
236A    74 10                     JE          L$352 
236C                          L$350:
236C    89 C3                     MOV         BX,AX 
236E    43                        INC         BX 
236F    43                        INC         BX 
2370    89 D1                     MOV         CX,DX 
2372    9A 00 00 00 00            CALL        strcpy_ 
2377    EB DB                     JMP         L$349 
2379                          L$351:
2379    E9 54 01                  JMP         L$370 
237C                          L$352:
237C    BB CD 00                  MOV         BX,offset L$529 
237F    B9 00 00                  MOV         CX,Interface_DATA2 
2382    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2385    8C D2                     MOV         DX,SS 
2387    9A 00 00 00 00            CALL        strstr_ 
238C    89 46 FA                  MOV         word ptr -0x6[BP],AX 
238F    89 D7                     MOV         DI,DX 
2391    BB D2 00                  MOV         BX,offset L$530 
2394    B9 00 00                  MOV         CX,Interface_DATA2 
2397    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
239A    8C D2                     MOV         DX,SS 
239C    9A 00 00 00 00            CALL        strstr_ 
23A1    89 C1                     MOV         CX,AX 
23A3    89 46 DC                  MOV         word ptr -0x24[BP],AX 
23A6    85 D2                     TEST        DX,DX 
23A8    75 04                     JNE         L$353 
23AA    85 C0                     TEST        AX,AX 
23AC    74 06                     JE          L$354 
23AE                          L$353:
23AE    83 C1 03                  ADD         CX,0x0003 
23B1    89 4E DC                  MOV         word ptr -0x24[BP],CX 
23B4                          L$354:
23B4    85 FF                     TEST        DI,DI 
23B6    75 06                     JNE         L$355 
23B8    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
23BC    74 24                     JE          L$357 
23BE                          L$355:
23BE    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
23C1    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
23C4    76 1C                     JBE         L$357 
23C6    89 7E E2                  MOV         word ptr -0x1e[BP],DI 
23C9    89 C6                     MOV         SI,AX 
23CB    4E                        DEC         SI 
23CC    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
23CF                          L$356:
23CF    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
23D3    76 0F                     JBE         L$358 
23D5    80 3C 2F                  CMP         byte ptr [SI],0x2f 
23D8    74 0A                     JE          L$358 
23DA    3B 76 DC                  CMP         SI,word ptr -0x24[BP] 
23DD    76 05                     JBE         L$358 
23DF    4E                        DEC         SI 
23E0    EB ED                     JMP         L$356 
23E2                          L$357:
23E2    EB 6A                     JMP         L$362 
23E4                          L$358:
23E4    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
23E7    80 3C 2F                  CMP         byte ptr [SI],0x2f 
23EA    75 06                     JNE         L$359 
23EC    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
23F0    77 33                     JA          L$361 
23F2                          L$359:
23F2    85 FF                     TEST        DI,DI 
23F4    75 06                     JNE         L$360 
23F6    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
23FA    74 52                     JE          L$362 
23FC                          L$360:
23FC    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
23FF    83 C3 03                  ADD         BX,0x0003 
2402    89 F9                     MOV         CX,DI 
2404    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2407    89 FA                     MOV         DX,DI 
2409    9A 00 00 00 00            CALL        strcpy_ 
240E    BB DB 00                  MOV         BX,offset L$532 
2411    B9 00 00                  MOV         CX,Interface_DATA2 
2414    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2417    8C D2                     MOV         DX,SS 
2419    9A 00 00 00 00            CALL        strstr_ 
241E    89 46 FA                  MOV         word ptr -0x6[BP],AX 
2421    89 D7                     MOV         DI,DX 
2423    EB CD                     JMP         L$359 
2425                          L$361:
2425    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
2428    83 C3 03                  ADD         BX,0x0003 
242B    89 F9                     MOV         CX,DI 
242D    89 F0                     MOV         AX,SI 
242F    8C DA                     MOV         DX,DS 
2431    9A 00 00 00 00            CALL        strcpy_ 
2436    BB D6 00                  MOV         BX,offset L$531 
2439    B9 00 00                  MOV         CX,Interface_DATA2 
243C    89 F0                     MOV         AX,SI 
243E    8B 56 E2                  MOV         DX,word ptr -0x1e[BP] 
2441    9A 00 00 00 00            CALL        strstr_ 
2446    89 46 FA                  MOV         word ptr -0x6[BP],AX 
2449    89 D7                     MOV         DI,DX 
244B    E9 66 FF                  JMP         L$354 
244E                          L$362:
244E    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2451    8C 56 F0                  MOV         word ptr -0x10[BP],SS 
2454    16                        PUSH        SS 
2455    07                        POP         ES 
2456    EB 01                     JMP         L$364 
2458                          L$363:
2458    43                        INC         BX 
2459                          L$364:
2459    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
245C    80 3F 00                  CMP         byte ptr [BX],0x00 
245F    74 4B                     JE          L$368 
2461    89 D9                     MOV         CX,BX 
2463    8C D8                     MOV         AX,DS 
2465    8C 5E D2                  MOV         word ptr -0x2e[BP],DS 
2468    8D 7E C2                  LEA         DI,-0x3e[BP] 
246B    16                        PUSH        SS 
246C    1F                        POP         DS 
246D    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
2470    A5                        MOVSW       
2471    A5                        MOVSW       
2472    A4                        MOVSB       
2473    8E D8                     MOV         DS,AX 
2475    80 3F 26                  CMP         byte ptr [BX],0x26 
2478    75 DE                     JNE         L$363 
247A    31 F6                     XOR         SI,SI 
247C    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
247F    EB 0F                     JMP         L$367 
2481                          L$365:
2481    30 E4                     XOR         AH,AH 
2483    89 C2                     MOV         DX,AX 
2485                          L$366:
2485    3A 52 C2                  CMP         DL,byte ptr -0x3e[BP+SI] 
2488    75 CE                     JNE         L$363 
248A    46                        INC         SI 
248B    83 FE 04                  CMP         SI,0x0004 
248E    7D 1F                     JGE         L$369 
2490                          L$367:
2490    89 CF                     MOV         DI,CX 
2492    01 F7                     ADD         DI,SI 
2494    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
2497    84 C0                     TEST        AL,AL 
2499    74 BD                     JE          L$363 
249B    3C 41                     CMP         AL,0x41 
249D    72 E2                     JB          L$365 
249F    3C 5A                     CMP         AL,0x5a 
24A1    77 DE                     JA          L$365 
24A3    30 E4                     XOR         AH,AH 
24A5    89 C2                     MOV         DX,AX 
24A7    83 C2 20                  ADD         DX,0x0020 
24AA    EB D9                     JMP         L$366 
24AC                          L$368:
24AC    E9 E2 04                  JMP         L$441 
24AF                          L$369:
24AF    8D 4F 05                  LEA         CX,0x5[BX] 
24B2    89 C8                     MOV         AX,CX 
24B4    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
24B7    9A 00 00 00 00            CALL        strlen_ 
24BC    40                        INC         AX 
24BD    50                        PUSH        AX 
24BE    8D 47 01                  LEA         AX,0x1[BX] 
24C1    89 CB                     MOV         BX,CX 
24C3    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
24C6    89 CA                     MOV         DX,CX 
24C8    9A 00 00 00 00            CALL        memmove_ 
24CD    E9 7E FF                  JMP         L$362 
24D0                          L$370:
24D0    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
24D3    80 3C 23                  CMP         byte ptr [SI],0x23 
24D6    75 5B                     JNE         L$375 
24D8    89 FB                     MOV         BX,DI 
24DA    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
24DD    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
24E0    8C D2                     MOV         DX,SS 
24E2    9A 00 00 00 00            CALL        strcpy_ 
24E7    BB 23 00                  MOV         BX,0x0023 
24EA    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
24ED    8C D2                     MOV         DX,SS 
24EF    9A 00 00 00 00            CALL        strchr_ 
24F4    89 C3                     MOV         BX,AX 
24F6    85 D2                     TEST        DX,DX 
24F8    75 04                     JNE         L$371 
24FA    85 C0                     TEST        AX,AX 
24FC    74 05                     JE          L$372 
24FE                          L$371:
24FE    8E DA                     MOV         DS,DX 
2500    C6 07 00                  MOV         byte ptr [BX],0x00 
2503                          L$372:
2503    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2506    8C D2                     MOV         DX,SS 
2508    9A 00 00 00 00            CALL        strlen_ 
250D    8C D2                     MOV         DX,SS 
250F    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2512    89 F3                     MOV         BX,SI 
2514    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
2517    9A 00 00 00 00            CALL        strcpy_ 
251C    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
251F    16                        PUSH        SS 
2520    1F                        POP         DS 
2521    EB 01                     JMP         L$374 
2523                          L$373:
2523    43                        INC         BX 
2524                          L$374:
2524    8A 07                     MOV         AL,byte ptr [BX] 
2526    84 C0                     TEST        AL,AL 
2528    74 0C                     JE          L$376 
252A    3C 5C                     CMP         AL,0x5c 
252C    75 F5                     JNE         L$373 
252E    C6 07 2F                  MOV         byte ptr [BX],0x2f 
2531    EB F0                     JMP         L$373 
2533                          L$375:
2533    E9 79 01                  JMP         L$396 
2536                          L$376:
2536    BB C9 00                  MOV         BX,offset L$528 
2539    B9 00 00                  MOV         CX,Interface_DATA2 
253C    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
253F    8C D2                     MOV         DX,SS 
2541    9A 00 00 00 00            CALL        strstr_ 
2546    85 D2                     TEST        DX,DX 
2548    75 04                     JNE         L$377 
254A    85 C0                     TEST        AX,AX 
254C    74 0D                     JE          L$378 
254E                          L$377:
254E    89 C3                     MOV         BX,AX 
2550    43                        INC         BX 
2551    43                        INC         BX 
2552    89 D1                     MOV         CX,DX 
2554    9A 00 00 00 00            CALL        strcpy_ 
2559    EB DB                     JMP         L$376 
255B                          L$378:
255B    BB CD 00                  MOV         BX,offset L$529 
255E    B9 00 00                  MOV         CX,Interface_DATA2 
2561    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2564    8C D2                     MOV         DX,SS 
2566    9A 00 00 00 00            CALL        strstr_ 
256B    89 46 D0                  MOV         word ptr -0x30[BP],AX 
256E    89 D7                     MOV         DI,DX 
2570    BB D2 00                  MOV         BX,offset L$530 
2573    B9 00 00                  MOV         CX,Interface_DATA2 
2576    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2579    8C D2                     MOV         DX,SS 
257B    9A 00 00 00 00            CALL        strstr_ 
2580    89 C1                     MOV         CX,AX 
2582    89 46 DE                  MOV         word ptr -0x22[BP],AX 
2585    85 D2                     TEST        DX,DX 
2587    75 04                     JNE         L$379 
2589    85 C0                     TEST        AX,AX 
258B    74 06                     JE          L$380 
258D                          L$379:
258D    83 C1 03                  ADD         CX,0x0003 
2590    89 4E DE                  MOV         word ptr -0x22[BP],CX 
2593                          L$380:
2593    85 FF                     TEST        DI,DI 
2595    75 06                     JNE         L$381 
2597    83 7E D0 00               CMP         word ptr -0x30[BP],0x0000 
259B    74 24                     JE          L$383 
259D                          L$381:
259D    8B 46 D0                  MOV         AX,word ptr -0x30[BP] 
25A0    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
25A3    76 1C                     JBE         L$383 
25A5    89 7E E0                  MOV         word ptr -0x20[BP],DI 
25A8    89 C6                     MOV         SI,AX 
25AA    4E                        DEC         SI 
25AB    8E 5E E0                  MOV         DS,word ptr -0x20[BP] 
25AE                          L$382:
25AE    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
25B2    76 0F                     JBE         L$384 
25B4    80 3C 2F                  CMP         byte ptr [SI],0x2f 
25B7    74 0A                     JE          L$384 
25B9    3B 76 DE                  CMP         SI,word ptr -0x22[BP] 
25BC    76 05                     JBE         L$384 
25BE    4E                        DEC         SI 
25BF    EB ED                     JMP         L$382 
25C1                          L$383:
25C1    EB 6A                     JMP         L$388 
25C3                          L$384:
25C3    8E 5E E0                  MOV         DS,word ptr -0x20[BP] 
25C6    80 3C 2F                  CMP         byte ptr [SI],0x2f 
25C9    75 06                     JNE         L$385 
25CB    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
25CF    77 33                     JA          L$387 
25D1                          L$385:
25D1    85 FF                     TEST        DI,DI 
25D3    75 06                     JNE         L$386 
25D5    83 7E D0 00               CMP         word ptr -0x30[BP],0x0000 
25D9    74 52                     JE          L$388 
25DB                          L$386:
25DB    8B 5E D0                  MOV         BX,word ptr -0x30[BP] 
25DE    83 C3 03                  ADD         BX,0x0003 
25E1    89 F9                     MOV         CX,DI 
25E3    8B 46 D0                  MOV         AX,word ptr -0x30[BP] 
25E6    89 FA                     MOV         DX,DI 
25E8    9A 00 00 00 00            CALL        strcpy_ 
25ED    BB DB 00                  MOV         BX,offset L$532 
25F0    B9 00 00                  MOV         CX,Interface_DATA2 
25F3    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
25F6    8C D2                     MOV         DX,SS 
25F8    9A 00 00 00 00            CALL        strstr_ 
25FD    89 46 D0                  MOV         word ptr -0x30[BP],AX 
2600    89 D7                     MOV         DI,DX 
2602    EB CD                     JMP         L$385 
2604                          L$387:
2604    8B 5E D0                  MOV         BX,word ptr -0x30[BP] 
2607    83 C3 03                  ADD         BX,0x0003 
260A    89 F9                     MOV         CX,DI 
260C    89 F0                     MOV         AX,SI 
260E    8C DA                     MOV         DX,DS 
2610    9A 00 00 00 00            CALL        strcpy_ 
2615    BB D6 00                  MOV         BX,offset L$531 
2618    B9 00 00                  MOV         CX,Interface_DATA2 
261B    89 F0                     MOV         AX,SI 
261D    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
2620    9A 00 00 00 00            CALL        strstr_ 
2625    89 46 D0                  MOV         word ptr -0x30[BP],AX 
2628    89 D7                     MOV         DI,DX 
262A    E9 66 FF                  JMP         L$380 
262D                          L$388:
262D    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2630    8C 56 F2                  MOV         word ptr -0xe[BP],SS 
2633    16                        PUSH        SS 
2634    07                        POP         ES 
2635    EB 01                     JMP         L$390 
2637                          L$389:
2637    43                        INC         BX 
2638                          L$390:
2638    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
263B    80 3F 00                  CMP         byte ptr [BX],0x00 
263E    74 4B                     JE          L$394 
2640    89 D9                     MOV         CX,BX 
2642    8C D8                     MOV         AX,DS 
2644    8C 5E D8                  MOV         word ptr -0x28[BP],DS 
2647    8D 7E B6                  LEA         DI,-0x4a[BP] 
264A    16                        PUSH        SS 
264B    1F                        POP         DS 
264C    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
264F    A5                        MOVSW       
2650    A5                        MOVSW       
2651    A4                        MOVSB       
2652    8E D8                     MOV         DS,AX 
2654    80 3F 26                  CMP         byte ptr [BX],0x26 
2657    75 DE                     JNE         L$389 
2659    31 F6                     XOR         SI,SI 
265B    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
265E    EB 0F                     JMP         L$393 
2660                          L$391:
2660    30 E4                     XOR         AH,AH 
2662    89 C2                     MOV         DX,AX 
2664                          L$392:
2664    3A 52 B6                  CMP         DL,byte ptr -0x4a[BP+SI] 
2667    75 CE                     JNE         L$389 
2669    46                        INC         SI 
266A    83 FE 04                  CMP         SI,0x0004 
266D    7D 1F                     JGE         L$395 
266F                          L$393:
266F    89 CF                     MOV         DI,CX 
2671    01 F7                     ADD         DI,SI 
2673    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
2676    84 C0                     TEST        AL,AL 
2678    74 BD                     JE          L$389 
267A    3C 41                     CMP         AL,0x41 
267C    72 E2                     JB          L$391 
267E    3C 5A                     CMP         AL,0x5a 
2680    77 DE                     JA          L$391 
2682    30 E4                     XOR         AH,AH 
2684    89 C2                     MOV         DX,AX 
2686    83 C2 20                  ADD         DX,0x0020 
2689    EB D9                     JMP         L$392 
268B                          L$394:
268B    E9 03 03                  JMP         L$441 
268E                          L$395:
268E    8D 4F 05                  LEA         CX,0x5[BX] 
2691    89 C8                     MOV         AX,CX 
2693    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
2696    9A 00 00 00 00            CALL        strlen_ 
269B    40                        INC         AX 
269C    50                        PUSH        AX 
269D    8D 47 01                  LEA         AX,0x1[BX] 
26A0    89 CB                     MOV         BX,CX 
26A2    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
26A5    89 CA                     MOV         DX,CX 
26A7    9A 00 00 00 00            CALL        memmove_ 
26AC    E9 7E FF                  JMP         L$388 
26AF                          L$396:
26AF    BB 3F 00                  MOV         BX,0x003f 
26B2    89 F8                     MOV         AX,DI 
26B4    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
26B7    9A 00 00 00 00            CALL        strchr_ 
26BC    89 C1                     MOV         CX,AX 
26BE    85 D2                     TEST        DX,DX 
26C0    75 04                     JNE         L$397 
26C2    85 C0                     TEST        AX,AX 
26C4    74 3C                     JE          L$401 
26C6                          L$397:
26C6    BB 2F 00                  MOV         BX,0x002f 
26C9    89 F8                     MOV         AX,DI 
26CB    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
26CE    9A 00 00 00 00            CALL        strchr_ 
26D3                          L$398:
26D3    89 46 FC                  MOV         word ptr -0x4[BP],AX 
26D6    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
26D9    83 7E E6 00               CMP         word ptr -0x1a[BP],0x0000 
26DD    75 06                     JNE         L$399 
26DF    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
26E3    74 3D                     JE          L$403 
26E5                          L$399:
26E5    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
26E8    40                        INC         AX 
26E9    BB 2F 00                  MOV         BX,0x002f 
26EC    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
26EF    9A 00 00 00 00            CALL        strchr_ 
26F4    85 D2                     TEST        DX,DX 
26F6    75 04                     JNE         L$400 
26F8    85 C0                     TEST        AX,AX 
26FA    74 5E                     JE          L$406 
26FC                          L$400:
26FC    39 C8                     CMP         AX,CX 
26FE    73 5A                     JAE         L$406 
2700    EB D1                     JMP         L$398 
2702                          L$401:
2702    BB E9 00                  MOV         BX,offset L$535 
2705    B9 00 00                  MOV         CX,Interface_DATA2 
2708    89 F8                     MOV         AX,DI 
270A    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
270D    9A 00 00 00 00            CALL        strstr_ 
2712    85 D2                     TEST        DX,DX 
2714    75 04                     JNE         L$402 
2716    85 C0                     TEST        AX,AX 
2718    74 0A                     JE          L$404 
271A                          L$402:
271A    05 03 00                  ADD         AX,0x0003 
271D    BB 2F 00                  MOV         BX,0x002f 
2720    EB 0A                     JMP         L$405 
2722                          L$403:
2722    EB 36                     JMP         L$406 
2724                          L$404:
2724    BB 2F 00                  MOV         BX,0x002f 
2727    89 F8                     MOV         AX,DI 
2729    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
272C                          L$405:
272C    9A 00 00 00 00            CALL        strrchr_ 
2731    89 46 FC                  MOV         word ptr -0x4[BP],AX 
2734    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
2737    83 7E E6 00               CMP         word ptr -0x1a[BP],0x0000 
273B    75 1D                     JNE         L$406 
273D    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
2741    75 17                     JNE         L$406 
2743    89 F8                     MOV         AX,DI 
2745    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
2748    9A 00 00 00 00            CALL        strlen_ 
274D    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
2750    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
2753    89 FA                     MOV         DX,DI 
2755    01 C2                     ADD         DX,AX 
2757    89 56 FC                  MOV         word ptr -0x4[BP],DX 
275A                          L$406:
275A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
275D    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2760    75 3C                     JNE         L$411 
2762    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2765                          L$407:
2765    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2768    75 03                     JNE         L$408 
276A    46                        INC         SI 
276B    EB F8                     JMP         L$407 
276D                          L$408:
276D    BB ED 00                  MOV         BX,offset L$536 
2770    B9 00 00                  MOV         CX,Interface_DATA2 
2773    89 F8                     MOV         AX,DI 
2775    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
2778    9A 00 00 00 00            CALL        strstr_ 
277D    85 D2                     TEST        DX,DX 
277F    75 04                     JNE         L$409 
2781    85 C0                     TEST        AX,AX 
2783    74 19                     JE          L$411 
2785                          L$409:
2785    05 03 00                  ADD         AX,0x0003 
2788    BB 2F 00                  MOV         BX,0x002f 
278B    9A 00 00 00 00            CALL        strchr_ 
2790    85 D2                     TEST        DX,DX 
2792    75 04                     JNE         L$410 
2794    85 C0                     TEST        AX,AX 
2796    74 06                     JE          L$411 
2798                          L$410:
2798    89 46 FC                  MOV         word ptr -0x4[BP],AX 
279B    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
279E                          L$411:
279E    83 7E E6 00               CMP         word ptr -0x1a[BP],0x0000 
27A2    75 06                     JNE         L$412 
27A4    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
27A8    74 3C                     JE          L$417 
27AA                          L$412:
27AA    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
27AD    16                        PUSH        SS 
27AE    1F                        POP         DS 
27AF    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
27B2    8E C1                     MOV         ES,CX 
27B4    EB 08                     JMP         L$414 
27B6                          L$413:
27B6    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
27B9    88 17                     MOV         byte ptr [BX],DL 
27BB    89 C3                     MOV         BX,AX 
27BD    47                        INC         DI 
27BE                          L$414:
27BE    8D 47 01                  LEA         AX,0x1[BX] 
27C1    3B 4E E6                  CMP         CX,word ptr -0x1a[BP] 
27C4    75 F0                     JNE         L$413 
27C6    3B 7E FC                  CMP         DI,word ptr -0x4[BP] 
27C9    75 EB                     JNE         L$413 
27CB    C6 07 2F                  MOV         byte ptr [BX],0x2f 
27CE    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
27D1    89 C3                     MOV         BX,AX 
27D3    8E C2                     MOV         ES,DX 
27D5    EB 04                     JMP         L$416 
27D7                          L$415:
27D7    88 07                     MOV         byte ptr [BX],AL 
27D9    43                        INC         BX 
27DA    46                        INC         SI 
27DB                          L$416:
27DB    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
27DE    84 C0                     TEST        AL,AL 
27E0    75 F5                     JNE         L$415 
27E2    88 07                     MOV         byte ptr [BX],AL 
27E4    EB 1F                     JMP         L$418 
27E6                          L$417:
27E6    BB F1 00                  MOV         BX,offset L$537 
27E9    B9 00 00                  MOV         CX,Interface_DATA2 
27EC    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
27EF    8C D2                     MOV         DX,SS 
27F1    9A 00 00 00 00            CALL        strcpy_ 
27F6    89 F3                     MOV         BX,SI 
27F8    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
27FB    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
27FE    8C D2                     MOV         DX,SS 
2800    9A 00 00 00 00            CALL        strcpy_ 
2805                          L$418:
2805    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2808    16                        PUSH        SS 
2809    1F                        POP         DS 
280A    EB 01                     JMP         L$420 
280C                          L$419:
280C    43                        INC         BX 
280D                          L$420:
280D    8A 07                     MOV         AL,byte ptr [BX] 
280F    84 C0                     TEST        AL,AL 
2811    74 09                     JE          L$421 
2813    3C 5C                     CMP         AL,0x5c 
2815    75 F5                     JNE         L$419 
2817    C6 07 2F                  MOV         byte ptr [BX],0x2f 
281A    EB F0                     JMP         L$419 
281C                          L$421:
281C    BB C9 00                  MOV         BX,offset L$528 
281F    B9 00 00                  MOV         CX,Interface_DATA2 
2822    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2825    8C D2                     MOV         DX,SS 
2827    9A 00 00 00 00            CALL        strstr_ 
282C    85 D2                     TEST        DX,DX 
282E    75 04                     JNE         L$422 
2830    85 C0                     TEST        AX,AX 
2832    74 0D                     JE          L$423 
2834                          L$422:
2834    89 C3                     MOV         BX,AX 
2836    43                        INC         BX 
2837    43                        INC         BX 
2838    89 D1                     MOV         CX,DX 
283A    9A 00 00 00 00            CALL        strcpy_ 
283F    EB DB                     JMP         L$421 
2841                          L$423:
2841    BB CD 00                  MOV         BX,offset L$529 
2844    B9 00 00                  MOV         CX,Interface_DATA2 
2847    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
284A    8C D2                     MOV         DX,SS 
284C    9A 00 00 00 00            CALL        strstr_ 
2851    89 46 F6                  MOV         word ptr -0xa[BP],AX 
2854    89 D7                     MOV         DI,DX 
2856    BB D2 00                  MOV         BX,offset L$530 
2859    B9 00 00                  MOV         CX,Interface_DATA2 
285C    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
285F    8C D2                     MOV         DX,SS 
2861    9A 00 00 00 00            CALL        strstr_ 
2866    89 C1                     MOV         CX,AX 
2868    89 46 CE                  MOV         word ptr -0x32[BP],AX 
286B    85 D2                     TEST        DX,DX 
286D    75 04                     JNE         L$424 
286F    85 C0                     TEST        AX,AX 
2871    74 06                     JE          L$425 
2873                          L$424:
2873    83 C1 03                  ADD         CX,0x0003 
2876    89 4E CE                  MOV         word ptr -0x32[BP],CX 
2879                          L$425:
2879    85 FF                     TEST        DI,DI 
287B    75 06                     JNE         L$426 
287D    83 7E F6 00               CMP         word ptr -0xa[BP],0x0000 
2881    74 24                     JE          L$428 
2883                          L$426:
2883    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2886    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2889    76 1C                     JBE         L$428 
288B    89 7E E8                  MOV         word ptr -0x18[BP],DI 
288E    89 C6                     MOV         SI,AX 
2890    4E                        DEC         SI 
2891    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
2894                          L$427:
2894    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2898    76 0F                     JBE         L$429 
289A    80 3C 2F                  CMP         byte ptr [SI],0x2f 
289D    74 0A                     JE          L$429 
289F    3B 76 CE                  CMP         SI,word ptr -0x32[BP] 
28A2    76 05                     JBE         L$429 
28A4    4E                        DEC         SI 
28A5    EB ED                     JMP         L$427 
28A7                          L$428:
28A7    EB 6A                     JMP         L$433 
28A9                          L$429:
28A9    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
28AC    80 3C 2F                  CMP         byte ptr [SI],0x2f 
28AF    75 06                     JNE         L$430 
28B1    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
28B5    77 33                     JA          L$432 
28B7                          L$430:
28B7    85 FF                     TEST        DI,DI 
28B9    75 06                     JNE         L$431 
28BB    83 7E F6 00               CMP         word ptr -0xa[BP],0x0000 
28BF    74 52                     JE          L$433 
28C1                          L$431:
28C1    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
28C4    83 C3 03                  ADD         BX,0x0003 
28C7    89 F9                     MOV         CX,DI 
28C9    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
28CC    89 FA                     MOV         DX,DI 
28CE    9A 00 00 00 00            CALL        strcpy_ 
28D3    BB DB 00                  MOV         BX,offset L$532 
28D6    B9 00 00                  MOV         CX,Interface_DATA2 
28D9    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
28DC    8C D2                     MOV         DX,SS 
28DE    9A 00 00 00 00            CALL        strstr_ 
28E3    89 46 F6                  MOV         word ptr -0xa[BP],AX 
28E6    89 D7                     MOV         DI,DX 
28E8    EB CD                     JMP         L$430 
28EA                          L$432:
28EA    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
28ED    83 C3 03                  ADD         BX,0x0003 
28F0    89 F9                     MOV         CX,DI 
28F2    89 F0                     MOV         AX,SI 
28F4    8C DA                     MOV         DX,DS 
28F6    9A 00 00 00 00            CALL        strcpy_ 
28FB    BB D6 00                  MOV         BX,offset L$531 
28FE    B9 00 00                  MOV         CX,Interface_DATA2 
2901    89 F0                     MOV         AX,SI 
2903    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
2906    9A 00 00 00 00            CALL        strstr_ 
290B    89 46 F6                  MOV         word ptr -0xa[BP],AX 
290E    89 D7                     MOV         DI,DX 
2910    E9 66 FF                  JMP         L$425 
2913                          L$433:
2913    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2916    8C 56 F4                  MOV         word ptr -0xc[BP],SS 
2919    16                        PUSH        SS 
291A    07                        POP         ES 
291B    EB 01                     JMP         L$435 
291D                          L$434:
291D    43                        INC         BX 
291E                          L$435:
291E    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
2921    80 3F 00                  CMP         byte ptr [BX],0x00 
2924    74 49                     JE          L$439 
2926    89 5E D4                  MOV         word ptr -0x2c[BP],BX 
2929    8C D9                     MOV         CX,DS 
292B    8D 7E C8                  LEA         DI,-0x38[BP] 
292E    16                        PUSH        SS 
292F    1F                        POP         DS 
2930    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
2933    A5                        MOVSW       
2934    A5                        MOVSW       
2935    A4                        MOVSB       
2936    8E D9                     MOV         DS,CX 
2938    80 3F 26                  CMP         byte ptr [BX],0x26 
293B    75 E0                     JNE         L$434 
293D    31 F6                     XOR         SI,SI 
293F    8E D9                     MOV         DS,CX 
2941    EB 0F                     JMP         L$438 
2943                          L$436:
2943    30 E4                     XOR         AH,AH 
2945    89 C2                     MOV         DX,AX 
2947                          L$437:
2947    3A 52 C8                  CMP         DL,byte ptr -0x38[BP+SI] 
294A    75 D1                     JNE         L$434 
294C    46                        INC         SI 
294D    83 FE 04                  CMP         SI,0x0004 
2950    7D 1F                     JGE         L$440 
2952                          L$438:
2952    8B 7E D4                  MOV         DI,word ptr -0x2c[BP] 
2955    01 F7                     ADD         DI,SI 
2957    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
295A    84 C0                     TEST        AL,AL 
295C    74 BF                     JE          L$434 
295E    3C 41                     CMP         AL,0x41 
2960    72 E1                     JB          L$436 
2962    3C 5A                     CMP         AL,0x5a 
2964    77 DD                     JA          L$436 
2966    30 E4                     XOR         AH,AH 
2968    89 C2                     MOV         DX,AX 
296A    83 C2 20                  ADD         DX,0x0020 
296D    EB D8                     JMP         L$437 
296F                          L$439:
296F    EB 20                     JMP         L$441 
2971                          L$440:
2971    8D 4F 05                  LEA         CX,0x5[BX] 
2974    89 C8                     MOV         AX,CX 
2976    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
2979    9A 00 00 00 00            CALL        strlen_ 
297E    40                        INC         AX 
297F    50                        PUSH        AX 
2980    8D 47 01                  LEA         AX,0x1[BX] 
2983    89 CB                     MOV         BX,CX 
2985    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
2988    89 CA                     MOV         DX,CX 
298A    9A 00 00 00 00            CALL        memmove_ 
298F    EB 82                     JMP         L$433 
2991                          L$441:
2991    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2994    8C D2                     MOV         DX,SS 
2996    52                        PUSH        DX 
2997    53                        PUSH        BX 
2998    B8 00 00                  MOV         AX,Interface_DATA2 
299B    50                        PUSH        AX 
299C    B8 64 02                  MOV         AX,offset L$562 
299F    50                        PUSH        AX 
29A0    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
29A5    83 C4 08                  ADD         SP,0x0008 
29A8    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
29AB    8B 76 9C                  MOV         SI,word ptr -0x64[BP] 
29AE    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
29B2    8B B4 16 02               MOV         SI,word ptr 0x216[SI] 
29B6    89 D1                     MOV         CX,DX 
29B8    89 F2                     MOV         DX,SI 
29BA                          L$442:
29BA    9A 00 00 00 00            CALL        void far App::DownloadURL( char const far * ) 
29BF    E9 45 F4                  JMP         L$290 
29C2                          L$443:
29C2    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
29C5    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
29C8    8B 9F 14 02               MOV         BX,word ptr 0x214[BX] 
29CC    8B 76 9C                  MOV         SI,word ptr -0x64[BP] 
29CF    8E 9C 16 02               MOV         DS,word ptr 0x216[SI] 
29D3    80 7F 42 00               CMP         byte ptr 0x42[BX],0x00 
29D7    74 2B                     JE          L$444 
29D9    83 C3 42                  ADD         BX,0x0042 
29DC    1E                        PUSH        DS 
29DD    53                        PUSH        BX 
29DE    B8 00 00                  MOV         AX,Interface_DATA2 
29E1    50                        PUSH        AX 
29E2    B8 7D 02                  MOV         AX,offset L$563 
29E5    50                        PUSH        AX 
29E6    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
29EB    83 C4 08                  ADD         SP,0x0008 
29EE    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
29F1    89 F3                     MOV         BX,SI 
29F3    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
29F7    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
29FB    89 C3                     MOV         BX,AX 
29FD    83 C3 42                  ADD         BX,0x0042 
2A00    89 D1                     MOV         CX,DX 
2A02    EB B6                     JMP         L$442 
2A04                          L$444:
2A04    B8 00 00                  MOV         AX,Interface_DATA2 
2A07    50                        PUSH        AX 
2A08    B8 99 02                  MOV         AX,offset L$564 
2A0B    50                        PUSH        AX 
2A0C    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
2A11    83 C4 04                  ADD         SP,0x0004 
2A14    31 C0                     XOR         AX,AX 
2A16    50                        PUSH        AX 
2A17    BB C4 02                  MOV         BX,offset L$565 
2A1A    B9 00 00                  MOV         CX,Interface_DATA2 
2A1D    89 F0                     MOV         AX,SI 
2A1F                          L$445:
2A1F    8B 56 9A                  MOV         DX,word ptr -0x66[BP] 
2A22    0E                        PUSH        CS 
2A23    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
2A26    E9 DE F3                  JMP         L$290 
2A29                          L$446:
2A29    31 C0                     XOR         AX,AX 
2A2B    50                        PUSH        AX 
2A2C    BB E0 02                  MOV         BX,offset L$566 
2A2F    B9 00 00                  MOV         CX,Interface_DATA2 
2A32    8B 46 9C                  MOV         AX,word ptr -0x64[BP] 
2A35    EB E8                     JMP         L$445 
2A37                          L$447:
2A37    85 F6                     TEST        SI,SI 
2A39    75 03                     JNE         L$448 
2A3B    E9 44 F6                  JMP         L$311 
2A3E                          L$448:
2A3E    E9 C6 F3                  JMP         L$290 

Routine Size: 2606 bytes,    Routine Base: Interface_TEXT + 2013

2A41                          bool far AppInterface::IsOverNode( Node far *, int, int ):
2A41    56                        PUSH        SI 
2A42    57                        PUSH        DI 
2A43    55                        PUSH        BP 
2A44    89 E5                     MOV         BP,SP 
2A46    50                        PUSH        AX 
2A47    50                        PUSH        AX 
2A48    89 C6                     MOV         SI,AX 
2A4A    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2A4D    89 DF                     MOV         DI,BX 
2A4F    89 4E FC                  MOV         word ptr -0x4[BP],CX 
2A52    85 C9                     TEST        CX,CX 
2A54    75 04                     JNE         L$449 
2A56    85 DB                     TEST        BX,BX 
2A58    74 23                     JE          L$452 
2A5A                          L$449:
2A5A    0E                        PUSH        CS 
2A5B    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
2A5E    84 C0                     TEST        AL,AL 
2A60    74 1D                     JE          L$453 
2A62    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
2A65    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
2A68    89 F8                     MOV         AX,DI 
2A6A    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
2A6D    9A 00 00 00 00            CALL        bool far Node::IsPointInsideChildren( int, int ) 
2A72    84 C0                     TEST        AL,AL 
2A74    75 03                     JNE         L$451 
2A76                          L$450:
2A76    E9 FC EE                  JMP         L$277 
2A79                          L$451:
2A79    B0 01                     MOV         AL,0x01 
2A7B    EB F9                     JMP         L$450 
2A7D                          L$452:
2A7D    EB 59                     JMP         L$454 
2A7F                          L$453:
2A7F    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
2A82    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2A85    3B 84 04 02               CMP         AX,word ptr 0x204[SI] 
2A89    7C 4D                     JL          L$454 
2A8B    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
2A8E    3B 84 06 02               CMP         AX,word ptr 0x206[SI] 
2A92    7C 44                     JL          L$454 
2A94    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2A98    03 84 08 02               ADD         AX,word ptr 0x208[SI] 
2A9C    3B 46 0A                  CMP         AX,word ptr 0xa[BP] 
2A9F    7E 37                     JLE         L$454 
2AA1    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
2AA5    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
2AA9    3B 46 0C                  CMP         AX,word ptr 0xc[BP] 
2AAC    7E 2A                     JLE         L$454 
2AAE    8D 5E 0C                  LEA         BX,0xc[BP] 
2AB1    16                        PUSH        SS 
2AB2    53                        PUSH        BX 
2AB3    8C D1                     MOV         CX,SS 
2AB5    8D 5E 0A                  LEA         BX,0xa[BP] 
2AB8    89 F0                     MOV         AX,SI 
2ABA    8C DA                     MOV         DX,DS 
2ABC    0E                        PUSH        CS 
2ABD    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2AC0    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
2AC3    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
2AC6    89 F8                     MOV         AX,DI 
2AC8    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
2ACB    9A 00 00 00 00            CALL        bool far Node::IsPointInsideChildren( int, int ) 
2AD0    84 C0                     TEST        AL,AL 
2AD2    74 A2                     JE          L$450 
2AD4    B0 01                     MOV         AL,0x01 
2AD6    EB 9E                     JMP         L$450 
2AD8                          L$454:
2AD8    30 C0                     XOR         AL,AL 
2ADA    EB 9A                     JMP         L$450 

Routine Size: 155 bytes,    Routine Base: Interface_TEXT + 2A41

2ADC                          Node far * far AppInterface::PickNode( int, int ):
2ADC    56                        PUSH        SI 
2ADD    57                        PUSH        DI 
2ADE    55                        PUSH        BP 
2ADF    89 E5                     MOV         BP,SP 
2AE1    83 EC 0A                  SUB         SP,0x000a 
2AE4    89 C6                     MOV         SI,AX 
2AE6    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2AE9    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2AEC    89 4E F6                  MOV         word ptr -0xa[BP],CX 
2AEF    8E DA                     MOV         DS,DX 
2AF1    C4 8C 50 02               LES         CX,dword ptr 0x250[SI] 
2AF5    89 CB                     MOV         BX,CX 
2AF7    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
2AFB    24 7F                     AND         AL,0x7f 
2AFD    34 C0                     XOR         AL,0xc0 
2AFF    04 40                     ADD         AL,0x40 
2B01    98                        CBW         
2B02    89 C3                     MOV         BX,AX 
2B04    D1 E3                     SHL         BX,0x01 
2B06    D1 E3                     SHL         BX,0x01 
2B08    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2B0D    8B 1D                     MOV         BX,word ptr [DI] 
2B0F    89 5E FC                  MOV         word ptr -0x4[BP],BX 
2B12    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
2B15    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2B18    FF 76 F6                  PUSH        word ptr -0xa[BP] 
2B1B    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2B1E    89 CB                     MOV         BX,CX 
2B20    8C C1                     MOV         CX,ES 
2B22    89 F8                     MOV         AX,DI 
2B24    8C DA                     MOV         DX,DS 
2B26    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
2B29    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
2B2C    FF 5D 14                  CALL        dword ptr 0x14[DI] 
2B2F    89 D3                     MOV         BX,DX 
2B31    85 D2                     TEST        DX,DX 
2B33    74 03                     JE          L$456 
2B35                          L$455:
2B35    E9 A3 00                  JMP         L$460 
2B38                          L$456:
2B38    85 C0                     TEST        AX,AX 
2B3A    75 F9                     JNE         L$455 
2B3C    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2B3F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2B42    3B 84 04 02               CMP         AX,word ptr 0x204[SI] 
2B46    7D 03                     JGE         L$458 
2B48                          L$457:
2B48    E9 8C 00                  JMP         L$459 
2B4B                          L$458:
2B4B    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2B4E    3B 84 06 02               CMP         AX,word ptr 0x206[SI] 
2B52    7C F4                     JL          L$457 
2B54    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2B58    03 84 08 02               ADD         AX,word ptr 0x208[SI] 
2B5C    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
2B5F    7E E7                     JLE         L$457 
2B61    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
2B65    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
2B69    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
2B6C    7E 69                     JLE         L$459 
2B6E    8D 5E F6                  LEA         BX,-0xa[BP] 
2B71    16                        PUSH        SS 
2B72    53                        PUSH        BX 
2B73    8C D1                     MOV         CX,SS 
2B75    8D 5E FA                  LEA         BX,-0x6[BP] 
2B78    89 F0                     MOV         AX,SI 
2B7A    8C DA                     MOV         DX,DS 
2B7C    0E                        PUSH        CS 
2B7D    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2B80    9A 00 00 00 00            CALL        Node far * far SelectNode::GetActiveDropDownNode() 
2B85    89 D3                     MOV         BX,DX 
2B87    85 D2                     TEST        DX,DX 
2B89    75 50                     JNE         L$460 
2B8B    85 C0                     TEST        AX,AX 
2B8D    75 4C                     JNE         L$460 
2B8F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2B92    C4 9C 14 02               LES         BX,dword ptr 0x214[SI] 
2B96    26 C4 BF 5A 02            LES         DI,dword ptr ES:0x25a[BX] 
2B9B    26 8A 45 02               MOV         AL,byte ptr ES:0x2[DI] 
2B9F    24 7F                     AND         AL,0x7f 
2BA1    34 C0                     XOR         AL,0xc0 
2BA3    04 40                     ADD         AL,0x40 
2BA5    98                        CBW         
2BA6    89 C3                     MOV         BX,AX 
2BA8    D1 E3                     SHL         BX,0x01 
2BAA    D1 E3                     SHL         BX,0x01 
2BAC    36 C5 B7 00 00            LDS         SI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2BB1    8B 1C                     MOV         BX,word ptr [SI] 
2BB3    89 5E F8                  MOV         word ptr -0x8[BP],BX 
2BB6    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
2BB9    89 46 FC                  MOV         word ptr -0x4[BP],AX 
2BBC    FF 76 F6                  PUSH        word ptr -0xa[BP] 
2BBF    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2BC2    89 FB                     MOV         BX,DI 
2BC4    8C C1                     MOV         CX,ES 
2BC6    89 F0                     MOV         AX,SI 
2BC8    8C DA                     MOV         DX,DS 
2BCA    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
2BCD    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
2BD0    FF 5C 14                  CALL        dword ptr 0x14[SI] 
2BD3    89 D3                     MOV         BX,DX 
2BD5    EB 04                     JMP         L$460 
2BD7                          L$459:
2BD7    31 C0                     XOR         AX,AX 
2BD9    31 DB                     XOR         BX,BX 
2BDB                          L$460:
2BDB    89 DA                     MOV         DX,BX 
2BDD    E9 AB 01                  JMP         L$470 

Routine Size: 260 bytes,    Routine Base: Interface_TEXT + 2ADC

2BE0                          void far AppInterface::TransformScreenToPage( int far &, int far & ):
2BE0    56                        PUSH        SI 
2BE1    57                        PUSH        DI 
2BE2    55                        PUSH        BP 
2BE3    89 E5                     MOV         BP,SP 
2BE5    89 C6                     MOV         SI,AX 
2BE7    8E DA                     MOV         DS,DX 
2BE9    8E C1                     MOV         ES,CX 
2BEB    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
2BEE    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2BF2    2B 84 68 02               SUB         AX,word ptr 0x268[SI] 
2BF6    26 29 07                  SUB         word ptr ES:[BX],AX 
2BF9    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
2BFD    2B 84 6A 02               SUB         AX,word ptr 0x26a[SI] 
2C01    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
2C04    29 05                     SUB         word ptr [DI],AX 
2C06    E9 6E ED                  JMP         L$278 

Routine Size: 41 bytes,    Routine Base: Interface_TEXT + 2BE0

2C09                          void far AppInterface::HandleClick( int, int ):
2C09    56                        PUSH        SI 
2C0A    57                        PUSH        DI 
2C0B    55                        PUSH        BP 
2C0C    89 E5                     MOV         BP,SP 
2C0E    83 EC 16                  SUB         SP,0x0016 
2C11    89 C6                     MOV         SI,AX 
2C13    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2C16    89 5E F6                  MOV         word ptr -0xa[BP],BX 
2C19    89 4E F8                  MOV         word ptr -0x8[BP],CX 
2C1C    8E DA                     MOV         DS,DX 
2C1E    8B 9C 1C 02               MOV         BX,word ptr 0x21c[SI] 
2C22    8B 84 1E 02               MOV         AX,word ptr 0x21e[SI] 
2C26    85 C0                     TEST        AX,AX 
2C28    75 07                     JNE         L$461 
2C2A    85 DB                     TEST        BX,BX 
2C2C    75 03                     JNE         L$461 
2C2E    E9 88 00                  JMP         L$463 
2C31                          L$461:
2C31    89 C1                     MOV         CX,AX 
2C33    89 F0                     MOV         AX,SI 
2C35    0E                        PUSH        CS 
2C36    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
2C39    84 C0                     TEST        AL,AL 
2C3B    75 13                     JNE         L$462 
2C3D    8D 5E F8                  LEA         BX,-0x8[BP] 
2C40    16                        PUSH        SS 
2C41    53                        PUSH        BX 
2C42    8C D1                     MOV         CX,SS 
2C44    8D 5E F6                  LEA         BX,-0xa[BP] 
2C47    89 F0                     MOV         AX,SI 
2C49    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2C4C    0E                        PUSH        CS 
2C4D    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2C50                          L$462:
2C50    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2C53    C5 9C 1C 02               LDS         BX,dword ptr 0x21c[SI] 
2C57    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
2C5A    24 7F                     AND         AL,0x7f 
2C5C    34 C0                     XOR         AL,0xc0 
2C5E    04 40                     ADD         AL,0x40 
2C60    98                        CBW         
2C61    89 C3                     MOV         BX,AX 
2C63    D1 E3                     SHL         BX,0x01 
2C65    D1 E3                     SHL         BX,0x01 
2C67    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2C6C    8B 1D                     MOV         BX,word ptr [DI] 
2C6E    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2C71    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
2C74    89 46 FC                  MOV         word ptr -0x4[BP],AX 
2C77    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
2C7A    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
2C7F    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
2C84    89 46 EA                  MOV         word ptr -0x16[BP],AX 
2C87    89 5E EC                  MOV         word ptr -0x14[BP],BX 
2C8A    30 C0                     XOR         AL,AL 
2C8C    88 46 EE                  MOV         byte ptr -0x12[BP],AL 
2C8F    30 E4                     XOR         AH,AH 
2C91    89 46 F0                  MOV         word ptr -0x10[BP],AX 
2C94    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2C97    89 46 F2                  MOV         word ptr -0xe[BP],AX 
2C9A    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
2C9D    89 46 F4                  MOV         word ptr -0xc[BP],AX 
2CA0    8D 5E EA                  LEA         BX,-0x16[BP] 
2CA3    16                        PUSH        SS 
2CA4    53                        PUSH        BX 
2CA5    26 8B 9C 1C 02            MOV         BX,word ptr ES:0x21c[SI] 
2CAA    26 8B 8C 1E 02            MOV         CX,word ptr ES:0x21e[SI] 
2CAF    89 F8                     MOV         AX,DI 
2CB1    8C DA                     MOV         DX,DS 
2CB3    C5 76 FA                  LDS         SI,dword ptr -0x6[BP] 
2CB6    E9 CF 00                  JMP         L$469 
2CB9                          L$463:
2CB9    8B 84 18 02               MOV         AX,word ptr 0x218[SI] 
2CBD    8B 9C 1A 02               MOV         BX,word ptr 0x21a[SI] 
2CC1    85 DB                     TEST        BX,BX 
2CC3    75 04                     JNE         L$464 
2CC5    85 C0                     TEST        AX,AX 
2CC7    74 0A                     JE          L$465 
2CC9                          L$464:
2CC9    31 DB                     XOR         BX,BX 
2CCB    31 C9                     XOR         CX,CX 
2CCD    89 F0                     MOV         AX,SI 
2CCF    0E                        PUSH        CS 
2CD0    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
2CD3                          L$465:
2CD3    E9 B5 00                  JMP         L$470 

Routine Size: 205 bytes,    Routine Base: Interface_TEXT + 2C09

2CD6                          void far AppInterface::HandleDrag( int, int ):
2CD6    56                        PUSH        SI 
2CD7    57                        PUSH        DI 
2CD8    55                        PUSH        BP 
2CD9    89 E5                     MOV         BP,SP 
2CDB    83 EC 16                  SUB         SP,0x0016 
2CDE    89 C6                     MOV         SI,AX 
2CE0    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2CE3    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2CE6    89 4E F6                  MOV         word ptr -0xa[BP],CX 
2CE9    8E DA                     MOV         DS,DX 
2CEB    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
2CEF    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
2CF3    85 C0                     TEST        AX,AX 
2CF5    75 04                     JNE         L$466 
2CF7    85 DB                     TEST        BX,BX 
2CF9    74 D8                     JE          L$465 
2CFB                          L$466:
2CFB    8B 9C 1C 02               MOV         BX,word ptr 0x21c[SI] 
2CFF    8B 8C 1E 02               MOV         CX,word ptr 0x21e[SI] 
2D03    89 F0                     MOV         AX,SI 
2D05    0E                        PUSH        CS 
2D06    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
2D09    84 C0                     TEST        AL,AL 
2D0B    75 13                     JNE         L$467 
2D0D    8D 5E F6                  LEA         BX,-0xa[BP] 
2D10    16                        PUSH        SS 
2D11    53                        PUSH        BX 
2D12    8C D1                     MOV         CX,SS 
2D14    8D 5E FA                  LEA         BX,-0x6[BP] 
2D17    89 F0                     MOV         AX,SI 
2D19    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2D1C    0E                        PUSH        CS 
2D1D    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2D20                          L$467:
2D20    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2D23    C5 9C 18 02               LDS         BX,dword ptr 0x218[SI] 
2D27    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
2D2A    24 7F                     AND         AL,0x7f 
2D2C    34 C0                     XOR         AL,0xc0 
2D2E    04 40                     ADD         AL,0x40 
2D30    98                        CBW         
2D31    89 C3                     MOV         BX,AX 
2D33    D1 E3                     SHL         BX,0x01 
2D35    D1 E3                     SHL         BX,0x01 
2D37    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2D3C    8B 1D                     MOV         BX,word ptr [DI] 
2D3E    89 5E FC                  MOV         word ptr -0x4[BP],BX 
2D41    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
2D44    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2D47    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
2D4A    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
2D4F    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
2D54    89 46 EA                  MOV         word ptr -0x16[BP],AX 
2D57    89 5E EC                  MOV         word ptr -0x14[BP],BX 
2D5A    C6 46 EE 02               MOV         byte ptr -0x12[BP],0x02 
2D5E                          L$468:
2D5E    C7 46 F0 00 00            MOV         word ptr -0x10[BP],0x0000 
2D63    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2D66    89 46 F2                  MOV         word ptr -0xe[BP],AX 
2D69    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2D6C    89 46 F4                  MOV         word ptr -0xc[BP],AX 
2D6F    8D 5E EA                  LEA         BX,-0x16[BP] 
2D72    16                        PUSH        SS 
2D73    53                        PUSH        BX 
2D74    26 8B 9C 18 02            MOV         BX,word ptr ES:0x218[SI] 
2D79    26 8B 8C 1A 02            MOV         CX,word ptr ES:0x21a[SI] 
2D7E    89 F8                     MOV         AX,DI 
2D80    8C DA                     MOV         DX,DS 
2D82    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
2D85    8B 76 FC                  MOV         SI,word ptr -0x4[BP] 
2D88                          L$469:
2D88    FF 5C 1C                  CALL        dword ptr 0x1c[SI] 
2D8B                          L$470:
2D8B    89 EC                     MOV         SP,BP 
2D8D    5D                        POP         BP 
2D8E    5F                        POP         DI 
2D8F    5E                        POP         SI 
2D90    CB                        RETF        

Routine Size: 187 bytes,    Routine Base: Interface_TEXT + 2CD6

2D91                          void far AppInterface::HandleRelease( int, int ):
2D91    56                        PUSH        SI 
2D92    57                        PUSH        DI 
2D93    55                        PUSH        BP 
2D94    89 E5                     MOV         BP,SP 
2D96    83 EC 16                  SUB         SP,0x0016 
2D99    89 C6                     MOV         SI,AX 
2D9B    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2D9E    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2DA1    89 4E F6                  MOV         word ptr -0xa[BP],CX 
2DA4    8E DA                     MOV         DS,DX 
2DA6    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
2DAA    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
2DAE    85 C0                     TEST        AX,AX 
2DB0    75 04                     JNE         L$471 
2DB2    85 DB                     TEST        BX,BX 
2DB4    74 D5                     JE          L$470 
2DB6                          L$471:
2DB6    8B 9C 1C 02               MOV         BX,word ptr 0x21c[SI] 
2DBA    8B 8C 1E 02               MOV         CX,word ptr 0x21e[SI] 
2DBE    89 F0                     MOV         AX,SI 
2DC0    0E                        PUSH        CS 
2DC1    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
2DC4    84 C0                     TEST        AL,AL 
2DC6    75 13                     JNE         L$472 
2DC8    8D 5E F6                  LEA         BX,-0xa[BP] 
2DCB    16                        PUSH        SS 
2DCC    53                        PUSH        BX 
2DCD    8C D1                     MOV         CX,SS 
2DCF    8D 5E FA                  LEA         BX,-0x6[BP] 
2DD2    89 F0                     MOV         AX,SI 
2DD4    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2DD7    0E                        PUSH        CS 
2DD8    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2DDB                          L$472:
2DDB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2DDE    C5 9C 18 02               LDS         BX,dword ptr 0x218[SI] 
2DE2    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
2DE5    24 7F                     AND         AL,0x7f 
2DE7    34 C0                     XOR         AL,0xc0 
2DE9    04 40                     ADD         AL,0x40 
2DEB    98                        CBW         
2DEC    89 C3                     MOV         BX,AX 
2DEE    D1 E3                     SHL         BX,0x01 
2DF0    D1 E3                     SHL         BX,0x01 
2DF2    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2DF7    8B 1D                     MOV         BX,word ptr [DI] 
2DF9    89 5E FC                  MOV         word ptr -0x4[BP],BX 
2DFC    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
2DFF    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2E02    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
2E05    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
2E0A    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
2E0F    89 46 EA                  MOV         word ptr -0x16[BP],AX 
2E12    89 5E EC                  MOV         word ptr -0x14[BP],BX 
2E15    C6 46 EE 01               MOV         byte ptr -0x12[BP],0x01 
2E19    E9 42 FF                  JMP         L$468 

Routine Size: 139 bytes,    Routine Base: Interface_TEXT + 2D91

2E1C                          void far AppInterface::UpdateAddressBar( URL const far & ):
2E1C    56                        PUSH        SI 
2E1D    57                        PUSH        DI 
2E1E    55                        PUSH        BP 
2E1F    89 E5                     MOV         BP,SP 
2E21    50                        PUSH        AX 
2E22    50                        PUSH        AX 
2E23    89 C6                     MOV         SI,AX 
2E25    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2E28    89 5E FC                  MOV         word ptr -0x4[BP],BX 
2E2B    89 CF                     MOV         DI,CX 
2E2D    05 04 00                  ADD         AX,0x0004 
2E30    9A 00 00 00 00            CALL        strcpy_ 
2E35    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2E38    8B 04                     MOV         AX,word ptr [SI] 
2E3A    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
2E3D    9A 00 00 00 00            CALL        void far Node::Redraw() 
2E42    BB F3 02                  MOV         BX,offset L$567 
2E45    B9 00 00                  MOV         CX,Interface_DATA2 
2E48    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
2E4B    89 FA                     MOV         DX,DI 
2E4D    9A 00 00 00 00            CALL        strstr_ 
2E52    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2E55    89 84 0C 02               MOV         word ptr 0x20c[SI],AX 
2E59    89 94 0E 02               MOV         word ptr 0x20e[SI],DX 
2E5D    E9 2B FF                  JMP         L$470 

Routine Size: 68 bytes,    Routine Base: Interface_TEXT + 2E1C

2E60                          void far AppInterface::UpdatePageScrollBar():
2E60    53                        PUSH        BX 
2E61    56                        PUSH        SI 
2E62    57                        PUSH        DI 
2E63    89 C3                     MOV         BX,AX 
2E65    8E DA                     MOV         DS,DX 
2E67    C4 B7 14 02               LES         SI,dword ptr 0x214[BX] 
2E6B    8D BC E0 02               LEA         DI,0x2e0[SI] 
2E6F    26 8B 85 0C 10            MOV         AX,word ptr ES:0x100c[DI] 
2E74    26 2B 84 2C 1F            SUB         AX,word ptr ES:0x1f2c[SI] 
2E79    85 C0                     TEST        AX,AX 
2E7B    7D 02                     JGE         L$473 
2E7D    31 C0                     XOR         AX,AX 
2E7F                          L$473:
2E7F    C4 B7 64 02               LES         SI,dword ptr 0x264[BX] 
2E83    8B 97 6A 02               MOV         DX,word ptr 0x26a[BX] 
2E87    26 89 54 14               MOV         word ptr ES:0x14[SI],DX 
2E8B    C4 B7 64 02               LES         SI,dword ptr 0x264[BX] 
2E8F    26 89 44 16               MOV         word ptr ES:0x16[SI],AX 
2E93    8B 87 64 02               MOV         AX,word ptr 0x264[BX] 
2E97    8B 97 66 02               MOV         DX,word ptr 0x266[BX] 
2E9B    9A 00 00 00 00            CALL        void far Node::Redraw() 
2EA0    5F                        POP         DI 
2EA1    5E                        POP         SI 
2EA2    5B                        POP         BX 
2EA3    CB                        RETF        

Routine Size: 68 bytes,    Routine Base: Interface_TEXT + 2E60

2EA4                          void far AppInterface::GenerateInterfaceNodes():
2EA4    53                        PUSH        BX 
2EA5    51                        PUSH        CX 
2EA6    56                        PUSH        SI 
2EA7    57                        PUSH        DI 
2EA8    55                        PUSH        BP 
2EA9    89 E5                     MOV         BP,SP 
2EAB    83 EC 1A                  SUB         SP,0x001a 
2EAE    50                        PUSH        AX 
2EAF    52                        PUSH        DX 
2EB0    B8 00 00                  MOV         AX,Interface_DATA2 
2EB3    50                        PUSH        AX 
2EB4    B8 F5 02                  MOV         AX,offset L$568 
2EB7    50                        PUSH        AX 
2EB8    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
2EBD    83 C4 04                  ADD         SP,0x0004 
2EC0    80 66 F1 00               AND         byte ptr -0xf[BP],0x00 
2EC4    C6 46 EF 01               MOV         byte ptr -0x11[BP],0x01 
2EC8    80 66 EE 00               AND         byte ptr -0x12[BP],0x00 
2ECC    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
2ED1    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
2ED4    88 46 F2                  MOV         byte ptr -0xe[BP],AL 
2ED7    BB 07 00                  MOV         BX,0x0007 
2EDA    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
2EDD    8C D2                     MOV         DX,SS 
2EDF    9A 00 00 00 00            CALL        SectionElement::Data far * far SectionElement::Construct( Allocator far &, SectionElement::Type ) 
2EE4    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
2EE7    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
2EEA    89 87 50 02               MOV         word ptr 0x250[BX],AX 
2EEE    89 97 52 02               MOV         word ptr 0x252[BX],DX 
2EF2    8B 87 50 02               MOV         AX,word ptr 0x250[BX] 
2EF6    89 DE                     MOV         SI,BX 
2EF8    8B B4 52 02               MOV         SI,word ptr 0x252[SI] 
2EFC    8C D1                     MOV         CX,SS 
2EFE    8D 5E EE                  LEA         BX,-0x12[BP] 
2F01    89 F2                     MOV         DX,SI 
2F03    9A 00 00 00 00            CALL        void far Node::SetStyle( ElementStyle const far & ) 
2F08    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
2F0B    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
2F0E    FF B7 52 02               PUSH        word ptr 0x252[BX] 
2F12    FF B7 50 02               PUSH        word ptr 0x250[BX] 
2F16    B8 00 00                  MOV         AX,Interface_DATA2 
2F19    50                        PUSH        AX 
2F1A    B8 0E 03                  MOV         AX,offset L$569 
2F1D    50                        PUSH        AX 
2F1E    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
2F23    83 C4 08                  ADD         SP,0x0008 
2F26    31 C9                     XOR         CX,CX 
2F28    BB 01 00                  MOV         BX,0x0001 
2F2B    B8 00 00                  MOV         AX,offset DataPack far Assets 
2F2E    8C D2                     MOV         DX,SS 
2F30    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
2F35    89 C7                     MOV         DI,AX 
2F37    89 56 FC                  MOV         word ptr -0x4[BP],DX 
2F3A    31 C9                     XOR         CX,CX 
2F3C    31 DB                     XOR         BX,BX 
2F3E    B8 00 00                  MOV         AX,offset DataPack far Assets 
2F41    8C D2                     MOV         DX,SS 
2F43    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
2F48    89 C6                     MOV         SI,AX 
2F4A    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2F4D    52                        PUSH        DX 
2F4E    50                        PUSH        AX 
2F4F    FF 76 FC                  PUSH        word ptr -0x4[BP] 
2F52    57                        PUSH        DI 
2F53    B8 00 00                  MOV         AX,Interface_DATA2 
2F56    50                        PUSH        AX 
2F57    B8 2E 03                  MOV         AX,offset L$570 
2F5A    50                        PUSH        AX 
2F5B    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
2F60    83 C4 0C                  ADD         SP,0x000c 
2F63    B8 00 00                  MOV         AX,Interface_DATA2 
2F66    50                        PUSH        AX 
2F67    B8 58 03                  MOV         AX,offset L$571 
2F6A    50                        PUSH        AX 
2F6B    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
2F70    83 C4 04                  ADD         SP,0x0004 
2F73    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
2F76    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
2F79    C6 87 6E 02 00            MOV         byte ptr 0x26e[BX],0x00 
2F7E    8D 87 6E 02               LEA         AX,0x26e[BX] 
2F82    C6 46 E6 01               MOV         byte ptr -0x1a[BP],0x01 
2F86    89 46 E7                  MOV         word ptr -0x19[BP],AX 
2F89    8C 5E E9                  MOV         word ptr -0x17[BP],DS 
2F8C    FF 76 EC                  PUSH        word ptr -0x14[BP] 
2F8F    FF 76 EA                  PUSH        word ptr -0x16[BP] 
2F92    FF 76 E8                  PUSH        word ptr -0x18[BP] 
2F95    FF 76 E6                  PUSH        word ptr -0x1a[BP] 
2F98    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
2F9B    8C D2                     MOV         DX,SS 
2F9D    9A 00 00 00 00            CALL        TextElement::Data far * far Allocator::Alloc<TextElement::Data far,MemBlockHandle far >( MemBlockHandle ) 
2FA2    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
2FA5    89 87 54 02               MOV         word ptr 0x254[BX],AX 
2FA9    89 97 56 02               MOV         word ptr 0x256[BX],DX 
2FAD    8B 9F 54 02               MOV         BX,word ptr 0x254[BX] 
2FB1    8E DA                     MOV         DS,DX 
2FB3    83 C3 03                  ADD         BX,0x0003 
2FB6    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
2FBB    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
2FBE    89 07                     MOV         word ptr [BX],AX 
2FC0    36 C4 16 00 00            LES         DX,dword ptr SS:VideoDriver far * far Platform::video 
2FC5    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
2FC8    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
2FCB    C5 87 54 02               LDS         AX,dword ptr 0x254[BX] 
2FCF    89 D3                     MOV         BX,DX 
2FD1    26 8B 17                  MOV         DX,word ptr ES:[BX] 
2FD4    89 C3                     MOV         BX,AX 
2FD6    89 57 07                  MOV         word ptr 0x7[BX],DX 
2FD9    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
2FDC    8A 85 60 04               MOV         AL,byte ptr 0x460[DI] 
2FE0    30 E4                     XOR         AH,AH 
2FE2    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
2FE5    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
2FE8    C5 BF 54 02               LDS         DI,dword ptr 0x254[BX] 
2FEC    89 45 09                  MOV         word ptr 0x9[DI],AX 
2FEF    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
2FF2    C4 BF 50 02               LES         DI,dword ptr 0x250[BX] 
2FF6    C5 97 54 02               LDS         DX,dword ptr 0x254[BX] 
2FFA    26 8B 05                  MOV         AX,word ptr ES:[DI] 
2FFD    89 D3                     MOV         BX,DX 
2FFF    89 07                     MOV         word ptr [BX],AX 
3001    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3004    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3007    8B 8F 54 02               MOV         CX,word ptr 0x254[BX] 
300B    8B 87 56 02               MOV         AX,word ptr 0x256[BX] 
300F    8B BF 50 02               MOV         DI,word ptr 0x250[BX] 
3013    8B 97 52 02               MOV         DX,word ptr 0x252[BX] 
3017    89 CB                     MOV         BX,CX 
3019    89 C1                     MOV         CX,AX 
301B    89 F8                     MOV         AX,DI 
301D    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
3022    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3025    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3028    FF B7 56 02               PUSH        word ptr 0x256[BX] 
302C    FF B7 54 02               PUSH        word ptr 0x254[BX] 
3030    B8 00 00                  MOV         AX,Interface_DATA2 
3033    50                        PUSH        AX 
3034    B8 72 03                  MOV         AX,offset L$572 
3037    50                        PUSH        AX 
3038    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
303D    83 C4 08                  ADD         SP,0x0008 
3040    B8 00 00                  MOV         AX,Interface_DATA2 
3043    50                        PUSH        AX 
3044    B8 93 03                  MOV         AX,offset L$573 
3047    50                        PUSH        AX 
3048    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
304D    83 C4 04                  ADD         SP,0x0004 
3050    B8 00 00                  MOV         AX,seg void far AppInterface::OnBackButtonPressed( Node far * ) 
3053    50                        PUSH        AX 
3054    B8 00 00                  MOV         AX,offset void far AppInterface::OnBackButtonPressed( Node far * ) 
3057    50                        PUSH        AX 
3058    BB AF 03                  MOV         BX,offset L$574 
305B    B9 00 00                  MOV         CX,Interface_DATA2 
305E    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
3061    8C D2                     MOV         DX,SS 
3063    9A 00 00 00 00            CALL        ButtonNode::Data far * far ButtonNode::Construct( Allocator far &, char const far *, void (far *)( )) 
3068    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
306B    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
306E    89 87 58 02               MOV         word ptr 0x258[BX],AX 
3072    89 97 5A 02               MOV         word ptr 0x25a[BX],DX 
3076    C4 87 50 02               LES         AX,dword ptr 0x250[BX] 
307A    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
307E    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
3081    8E 9D 5A 02               MOV         DS,word ptr 0x25a[DI] 
3085    89 C7                     MOV         DI,AX 
3087    26 8B 05                  MOV         AX,word ptr ES:[DI] 
308A    89 07                     MOV         word ptr [BX],AX 
308C    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
308F    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3092    8B 87 58 02               MOV         AX,word ptr 0x258[BX] 
3096    8B 97 5A 02               MOV         DX,word ptr 0x25a[BX] 
309A    9A 00 00 00 00            CALL        Coord far ButtonNode::CalculateSize( Node far * ) 
309F    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
30A2    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
30A6    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
30A9    8E 9D 5A 02               MOV         DS,word ptr 0x25a[DI] 
30AD    89 47 07                  MOV         word ptr 0x7[BX],AX 
30B0    89 57 09                  MOV         word ptr 0x9[BX],DX 
30B3    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
30B6    89 FB                     MOV         BX,DI 
30B8    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
30BC    8E 9D 5A 02               MOV         DS,word ptr 0x25a[DI] 
30C0    C7 47 03 01 00            MOV         word ptr 0x3[BX],0x0001 
30C5    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
30C8    89 FB                     MOV         BX,DI 
30CA    8B 9F 54 02               MOV         BX,word ptr 0x254[BX] 
30CE    8E 9D 56 02               MOV         DS,word ptr 0x256[DI] 
30D2    8E 46 E2                  MOV         ES,word ptr -0x1e[BP] 
30D5    26 8B 95 58 02            MOV         DX,word ptr ES:0x258[DI] 
30DA    26 8B 8D 5A 02            MOV         CX,word ptr ES:0x25a[DI] 
30DF    8B 47 09                  MOV         AX,word ptr 0x9[BX] 
30E2    8E D9                     MOV         DS,CX 
30E4    89 D3                     MOV         BX,DX 
30E6    89 47 05                  MOV         word ptr 0x5[BX],AX 
30E9    06                        PUSH        ES 
30EA    1F                        POP         DS 
30EB    89 FB                     MOV         BX,DI 
30ED    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
30F1    8B 85 5A 02               MOV         AX,word ptr 0x25a[DI] 
30F5    8B 95 50 02               MOV         DX,word ptr 0x250[DI] 
30F9    8B 8D 52 02               MOV         CX,word ptr 0x252[DI] 
30FD    89 4E FA                  MOV         word ptr -0x6[BP],CX 
3100    89 C1                     MOV         CX,AX 
3102    89 D0                     MOV         AX,DX 
3104    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
3107    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
310C    B8 00 00                  MOV         AX,seg void far AppInterface::OnForwardButtonPressed( Node far * ) 
310F    50                        PUSH        AX 
3110    B8 00 00                  MOV         AX,offset void far AppInterface::OnForwardButtonPressed( Node far * ) 
3113    50                        PUSH        AX 
3114    BB B3 03                  MOV         BX,offset L$575 
3117    B9 00 00                  MOV         CX,Interface_DATA2 
311A    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
311D    8C D2                     MOV         DX,SS 
311F    9A 00 00 00 00            CALL        ButtonNode::Data far * far ButtonNode::Construct( Allocator far &, char const far *, void (far *)( )) 
3124    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3127    89 FB                     MOV         BX,DI 
3129    89 87 5C 02               MOV         word ptr 0x25c[BX],AX 
312D    89 97 5E 02               MOV         word ptr 0x25e[BX],DX 
3131    C4 87 50 02               LES         AX,dword ptr 0x250[BX] 
3135    8B 9F 5C 02               MOV         BX,word ptr 0x25c[BX] 
3139    8E 9D 5E 02               MOV         DS,word ptr 0x25e[DI] 
313D    89 C7                     MOV         DI,AX 
313F    26 8B 05                  MOV         AX,word ptr ES:[DI] 
3142    89 07                     MOV         word ptr [BX],AX 
3144    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3147    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
314A    8B 87 5C 02               MOV         AX,word ptr 0x25c[BX] 
314E    8B 97 5E 02               MOV         DX,word ptr 0x25e[BX] 
3152    9A 00 00 00 00            CALL        Coord far ButtonNode::CalculateSize( Node far * ) 
3157    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
315A    8B 9F 5C 02               MOV         BX,word ptr 0x25c[BX] 
315E    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
3161    8E 9D 5E 02               MOV         DS,word ptr 0x25e[DI] 
3165    89 47 07                  MOV         word ptr 0x7[BX],AX 
3168    89 57 09                  MOV         word ptr 0x9[BX],DX 
316B    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
316E    89 FB                     MOV         BX,DI 
3170    C5 BF 58 02               LDS         DI,dword ptr 0x258[BX] 
3174    8B 45 03                  MOV         AX,word ptr 0x3[DI] 
3177    03 45 07                  ADD         AX,word ptr 0x7[DI] 
317A    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
317D    C5 BF 5C 02               LDS         DI,dword ptr 0x25c[BX] 
3181    40                        INC         AX 
3182    40                        INC         AX 
3183    89 45 03                  MOV         word ptr 0x3[DI],AX 
3186    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3189    C4 87 54 02               LES         AX,dword ptr 0x254[BX] 
318D    C5 BF 5C 02               LDS         DI,dword ptr 0x25c[BX] 
3191    89 C3                     MOV         BX,AX 
3193    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
3197    89 45 05                  MOV         word ptr 0x5[DI],AX 
319A    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
319D    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
31A0    8B 87 5C 02               MOV         AX,word ptr 0x25c[BX] 
31A4    8B 8F 5E 02               MOV         CX,word ptr 0x25e[BX] 
31A8    8B BF 50 02               MOV         DI,word ptr 0x250[BX] 
31AC    8B 97 52 02               MOV         DX,word ptr 0x252[BX] 
31B0    89 C3                     MOV         BX,AX 
31B2    89 F8                     MOV         AX,DI 
31B4    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
31B9    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
31BC    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
31BF    FF B7 5E 02               PUSH        word ptr 0x25e[BX] 
31C3    FF B7 5C 02               PUSH        word ptr 0x25c[BX] 
31C7    FF B7 5A 02               PUSH        word ptr 0x25a[BX] 
31CB    FF B7 58 02               PUSH        word ptr 0x258[BX] 
31CF    B8 00 00                  MOV         AX,Interface_DATA2 
31D2    50                        PUSH        AX 
31D3    B8 B7 03                  MOV         AX,offset L$576 
31D6    50                        PUSH        AX 
31D7    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
31DC    83 C4 0C                  ADD         SP,0x000c 
31DF    B8 00 00                  MOV         AX,Interface_DATA2 
31E2    50                        PUSH        AX 
31E3    B8 E5 03                  MOV         AX,offset L$577 
31E6    50                        PUSH        AX 
31E7    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
31EC    83 C4 04                  ADD         SP,0x0004 
31EF    B8 00 00                  MOV         AX,seg void far AppInterface::OnAddressBarSubmit( Node far * ) 
31F2    50                        PUSH        AX 
31F3    B8 00 00                  MOV         AX,offset void far AppInterface::OnAddressBarSubmit( Node far * ) 
31F6    50                        PUSH        AX 
31F7    B8 FF 01                  MOV         AX,0x01ff 
31FA    50                        PUSH        AX 
31FB    83 C3 04                  ADD         BX,0x0004 
31FE    8B 4E E2                  MOV         CX,word ptr -0x1e[BP] 
3201    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
3204    8C D2                     MOV         DX,SS 
3206    9A 00 00 00 00            CALL        TextFieldNode::Data far * far TextFieldNode::Construct( Allocator far &, char far *, int, void (far *)( )) 
320B    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
320E    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3211    89 07                     MOV         word ptr [BX],AX 
3213    89 57 02                  MOV         word ptr 0x2[BX],DX 
3216    C4 87 50 02               LES         AX,dword ptr 0x250[BX] 
321A    8B 1F                     MOV         BX,word ptr [BX] 
321C    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
321F    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
3222    89 C7                     MOV         DI,AX 
3224    26 8B 05                  MOV         AX,word ptr ES:[DI] 
3227    89 07                     MOV         word ptr [BX],AX 
3229    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
322C    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
322F    8B 9F 5C 02               MOV         BX,word ptr 0x25c[BX] 
3233    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
3236    8E 9D 5E 02               MOV         DS,word ptr 0x25e[DI] 
323A    8B 47 03                  MOV         AX,word ptr 0x3[BX] 
323D    03 47 07                  ADD         AX,word ptr 0x7[BX] 
3240    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3243    89 FB                     MOV         BX,DI 
3245    8B 1F                     MOV         BX,word ptr [BX] 
3247    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
324A    40                        INC         AX 
324B    40                        INC         AX 
324C    89 47 03                  MOV         word ptr 0x3[BX],AX 
324F    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3252    89 FB                     MOV         BX,DI 
3254    8B 9F 54 02               MOV         BX,word ptr 0x254[BX] 
3258    8E 85 56 02               MOV         ES,word ptr 0x256[DI] 
325C    C5 15                     LDS         DX,dword ptr [DI] 
325E    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
3262    89 D3                     MOV         BX,DX 
3264    89 47 05                  MOV         word ptr 0x5[BX],AX 
3267    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
326A    89 FB                     MOV         BX,DI 
326C    8B 1F                     MOV         BX,word ptr [BX] 
326E    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
3271    36 C4 3E 00 00            LES         DI,dword ptr SS:VideoDriver far * far Platform::video 
3276    26 8B 05                  MOV         AX,word ptr ES:[DI] 
3279    2B 47 03                  SUB         AX,word ptr 0x3[BX] 
327C    48                        DEC         AX 
327D    89 47 07                  MOV         word ptr 0x7[BX],AX 
3280    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3283    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3286    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
328A    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
328D    8E 9D 5A 02               MOV         DS,word ptr 0x25a[DI] 
3291    8E 46 E2                  MOV         ES,word ptr -0x1e[BP] 
3294    26 8B 15                  MOV         DX,word ptr ES:[DI] 
3297    26 8B 4D 02               MOV         CX,word ptr ES:0x2[DI] 
329B    8B 47 09                  MOV         AX,word ptr 0x9[BX] 
329E    8E D9                     MOV         DS,CX 
32A0    89 D3                     MOV         BX,DX 
32A2    89 47 09                  MOV         word ptr 0x9[BX],AX 
32A5    06                        PUSH        ES 
32A6    1F                        POP         DS 
32A7    89 FB                     MOV         BX,DI 
32A9    8B 07                     MOV         AX,word ptr [BX] 
32AB    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
32AE    8B BD 50 02               MOV         DI,word ptr 0x250[DI] 
32B2    8B 8F 52 02               MOV         CX,word ptr 0x252[BX] 
32B6    89 4E FA                  MOV         word ptr -0x6[BP],CX 
32B9    89 C3                     MOV         BX,AX 
32BB    89 D1                     MOV         CX,DX 
32BD    89 F8                     MOV         AX,DI 
32BF    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
32C2    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
32C7    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
32CA    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
32CD    FF 77 02                  PUSH        word ptr 0x2[BX] 
32D0    FF 37                     PUSH        word ptr [BX] 
32D2    B8 00 00                  MOV         AX,Interface_DATA2 
32D5    50                        PUSH        AX 
32D6    B8 01 04                  MOV         AX,offset L$578 
32D9    50                        PUSH        AX 
32DA    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
32DF    83 C4 08                  ADD         SP,0x0008 
32E2    B8 00 00                  MOV         AX,Interface_DATA2 
32E5    50                        PUSH        AX 
32E6    B8 24 04                  MOV         AX,offset L$579 
32E9    50                        PUSH        AX 
32EA    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
32EF    83 C4 04                  ADD         SP,0x0004 
32F2    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
32F5    8C D2                     MOV         DX,SS 
32F7    9A 00 00 00 00            CALL        StatusBarNode::Data far * far StatusBarNode::Construct( Allocator far & ) 
32FC    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
32FF    89 87 60 02               MOV         word ptr 0x260[BX],AX 
3303    89 97 62 02               MOV         word ptr 0x262[BX],DX 
3307    36 C4 3E 00 00            LES         DI,dword ptr SS:VideoDriver far * far Platform::video 
330C    C5 97 60 02               LDS         DX,dword ptr 0x260[BX] 
3310    26 8B 05                  MOV         AX,word ptr ES:[DI] 
3313    89 D3                     MOV         BX,DX 
3315    89 47 07                  MOV         word ptr 0x7[BX],AX 
3318    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
331B    8A 84 60 04               MOV         AL,byte ptr 0x460[SI] 
331F    30 E4                     XOR         AH,AH 
3321    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3324    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3327    C5 B7 60 02               LDS         SI,dword ptr 0x260[BX] 
332B    40                        INC         AX 
332C    40                        INC         AX 
332D    89 44 09                  MOV         word ptr 0x9[SI],AX 
3330    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3333    C5 B7 60 02               LDS         SI,dword ptr 0x260[BX] 
3337    C7 44 03 00 00            MOV         word ptr 0x3[SI],0x0000 
333C    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
333F    C5 B7 60 02               LDS         SI,dword ptr 0x260[BX] 
3343    36 C4 1E 00 00            LES         BX,dword ptr SS:VideoDriver far * far Platform::video 
3348    26 8B 47 02               MOV         AX,word ptr ES:0x2[BX] 
334C    2B 44 09                  SUB         AX,word ptr 0x9[SI] 
334F    89 44 05                  MOV         word ptr 0x5[SI],AX 
3352    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3355    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3358    8B 97 60 02               MOV         DX,word ptr 0x260[BX] 
335C    8B 8F 62 02               MOV         CX,word ptr 0x262[BX] 
3360    8B 87 50 02               MOV         AX,word ptr 0x250[BX] 
3364    8B B7 52 02               MOV         SI,word ptr 0x252[BX] 
3368    89 D3                     MOV         BX,DX 
336A    89 F2                     MOV         DX,SI 
336C    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
3371    16                        PUSH        SS 
3372    07                        POP         ES 
3373    8D 7E F4                  LEA         DI,-0xc[BP] 
3376    16                        PUSH        SS 
3377    1F                        POP         DS 
3378    8D 76 EE                  LEA         SI,-0x12[BP] 
337B    A5                        MOVSW       
337C    A5                        MOVSW       
337D    A4                        MOVSB       
337E    C6 46 F5 00               MOV         byte ptr -0xb[BP],0x00 
3382    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3385    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3388    8B 87 60 02               MOV         AX,word ptr 0x260[BX] 
338C    8B 97 62 02               MOV         DX,word ptr 0x262[BX] 
3390    8C D1                     MOV         CX,SS 
3392    8D 5E F4                  LEA         BX,-0xc[BP] 
3395    9A 00 00 00 00            CALL        void far Node::SetStyle( ElementStyle const far & ) 
339A    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
339D    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
33A0    FF B7 62 02               PUSH        word ptr 0x262[BX] 
33A4    FF B7 60 02               PUSH        word ptr 0x260[BX] 
33A8    B8 00 00                  MOV         AX,Interface_DATA2 
33AB    50                        PUSH        AX 
33AC    B8 3F 04                  MOV         AX,offset L$580 
33AF    50                        PUSH        AX 
33B0    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
33B5    83 C4 08                  ADD         SP,0x0008 
33B8    B8 00 00                  MOV         AX,Interface_DATA2 
33BB    50                        PUSH        AX 
33BC    B8 61 04                  MOV         AX,offset L$581 
33BF    50                        PUSH        AX 
33C0    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
33C5    83 C4 04                  ADD         SP,0x0004 
33C8    B8 00 00                  MOV         AX,seg void far AppInterface::OnScrollBarMoved( Node far * ) 
33CB    50                        PUSH        AX 
33CC    B8 00 00                  MOV         AX,offset void far AppInterface::OnScrollBarMoved( Node far * ) 
33CF    50                        PUSH        AX 
33D0    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
33D3    8B 9F 14 02               MOV         BX,word ptr 0x214[BX] 
33D7    8B 76 E4                  MOV         SI,word ptr -0x1c[BP] 
33DA    8E 9C 16 02               MOV         DS,word ptr 0x216[SI] 
33DE    8B 8F 50 02               MOV         CX,word ptr 0x250[BX] 
33E2    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
33E5    89 F3                     MOV         BX,SI 
33E7    8B 9F 6A 02               MOV         BX,word ptr 0x26a[BX] 
33EB    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
33EE    8C D2                     MOV         DX,SS 
33F0    9A 00 00 00 00            CALL        ScrollBarNode::Data far * far ScrollBarNode::Construct( Allocator far &, int, int, void (far *)( )) 
33F5    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
33F8    89 F3                     MOV         BX,SI 
33FA    89 87 64 02               MOV         word ptr 0x264[BX],AX 
33FE    89 97 66 02               MOV         word ptr 0x266[BX],DX 
3402    8B 9F 50 02               MOV         BX,word ptr 0x250[BX] 
3406    8E 84 52 02               MOV         ES,word ptr 0x252[SI] 
340A    8B B4 64 02               MOV         SI,word ptr 0x264[SI] 
340E    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
3411    8E 9D 66 02               MOV         DS,word ptr 0x266[DI] 
3415    26 8B 07                  MOV         AX,word ptr ES:[BX] 
3418    89 04                     MOV         word ptr [SI],AX 
341A    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
341D    89 FB                     MOV         BX,DI 
341F    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
3423    89 FE                     MOV         SI,DI 
3425    8E 9C 5A 02               MOV         DS,word ptr 0x25a[SI] 
3429    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
342C    03 47 09                  ADD         AX,word ptr 0x9[BX] 
342F    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3432    89 FB                     MOV         BX,DI 
3434    8B 9F 64 02               MOV         BX,word ptr 0x264[BX] 
3438    8E 9C 66 02               MOV         DS,word ptr 0x266[SI] 
343C    40                        INC         AX 
343D    40                        INC         AX 
343E    89 47 05                  MOV         word ptr 0x5[BX],AX 
3441    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3444    89 FB                     MOV         BX,DI 
3446    8B 9F 64 02               MOV         BX,word ptr 0x264[BX] 
344A    8E 9C 66 02               MOV         DS,word ptr 0x266[SI] 
344E    C7 47 07 10 00            MOV         word ptr 0x7[BX],0x0010 
3453    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3456    89 FB                     MOV         BX,DI 
3458    8B 9F 64 02               MOV         BX,word ptr 0x264[BX] 
345C    8E 9C 66 02               MOV         DS,word ptr 0x266[SI] 
3460    36 C4 36 00 00            LES         SI,dword ptr SS:VideoDriver far * far Platform::video 
3465    26 8B 44 02               MOV         AX,word ptr ES:0x2[SI] 
3469    2B 47 05                  SUB         AX,word ptr 0x5[BX] 
346C    8E 46 E2                  MOV         ES,word ptr -0x1e[BP] 
346F    89 FE                     MOV         SI,DI 
3471    26 8B B4 60 02            MOV         SI,word ptr ES:0x260[SI] 
3476    26 8E 85 62 02            MOV         ES,word ptr ES:0x262[DI] 
347B    26 2B 44 09               SUB         AX,word ptr ES:0x9[SI] 
347F    89 47 09                  MOV         word ptr 0x9[BX],AX 
3482    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3485    89 FB                     MOV         BX,DI 
3487    8B 9F 64 02               MOV         BX,word ptr 0x264[BX] 
348B    89 FE                     MOV         SI,DI 
348D    8E 9C 66 02               MOV         DS,word ptr 0x266[SI] 
3491    36 C4 36 00 00            LES         SI,dword ptr SS:VideoDriver far * far Platform::video 
3496    26 8B 04                  MOV         AX,word ptr ES:[SI] 
3499    2B 47 07                  SUB         AX,word ptr 0x7[BX] 
349C    89 47 03                  MOV         word ptr 0x3[BX],AX 
349F    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
34A2    89 FB                     MOV         BX,DI 
34A4    8B 9F 64 02               MOV         BX,word ptr 0x264[BX] 
34A8    89 FE                     MOV         SI,DI 
34AA    8B 8C 66 02               MOV         CX,word ptr 0x266[SI] 
34AE    8B 84 50 02               MOV         AX,word ptr 0x250[SI] 
34B2    8B 94 52 02               MOV         DX,word ptr 0x252[SI] 
34B6    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
34BB    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
34BE    89 FB                     MOV         BX,DI 
34C0    FF B7 66 02               PUSH        word ptr 0x266[BX] 
34C4    FF B7 64 02               PUSH        word ptr 0x264[BX] 
34C8    B8 00 00                  MOV         AX,Interface_DATA2 
34CB    50                        PUSH        AX 
34CC    B8 7F 04                  MOV         AX,offset L$582 
34CF    50                        PUSH        AX 
34D0    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
34D5    83 C4 08                  ADD         SP,0x0008 
34D8    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
34DB    C7 87 04 02 00 00         MOV         word ptr 0x204[BX],0x0000 
34E1    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
34E5    8E 9C 5A 02               MOV         DS,word ptr 0x25a[SI] 
34E9    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
34EC    03 47 09                  ADD         AX,word ptr 0x9[BX] 
34EF    40                        INC         AX 
34F0    40                        INC         AX 
34F1    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
34F4    89 FB                     MOV         BX,DI 
34F6    89 87 06 02               MOV         word ptr 0x206[BX],AX 
34FA    8B B4 64 02               MOV         SI,word ptr 0x264[SI] 
34FE    8E 87 66 02               MOV         ES,word ptr 0x266[BX] 
3502    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
3507    8B 07                     MOV         AX,word ptr [BX] 
3509    26 2B 44 07               SUB         AX,word ptr ES:0x7[SI] 
350D    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3510    89 FB                     MOV         BX,DI 
3512    89 87 08 02               MOV         word ptr 0x208[BX],AX 
3516    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
351B    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
351E    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3521    89 FB                     MOV         BX,DI 
3523    2B 87 06 02               SUB         AX,word ptr 0x206[BX] 
3527    8B 9F 60 02               MOV         BX,word ptr 0x260[BX] 
352B    89 FE                     MOV         SI,DI 
352D    8E 9C 62 02               MOV         DS,word ptr 0x262[SI] 
3531    8B 57 09                  MOV         DX,word ptr 0x9[BX] 
3534    29 D0                     SUB         AX,DX 
3536    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3539    89 FB                     MOV         BX,DI 
353B    89 87 0A 02               MOV         word ptr 0x20a[BX],AX 
353F    89 87 6C 02               MOV         word ptr 0x26c[BX],AX 
3543    B8 00 00                  MOV         AX,Interface_DATA2 
3546    50                        PUSH        AX 
3547    B8 A4 04                  MOV         AX,offset L$583 
354A    50                        PUSH        AX 
354B    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3550    83 C4 04                  ADD         SP,0x0004 
3553    9A 00 00 00 00            CALL        StylePool far & far StylePool::Get() 
3558    89 C3                     MOV         BX,AX 
355A    8E DA                     MOV         DS,DX 
355C    8B 47 18                  MOV         AX,word ptr 0x18[BX] 
355F    89 47 1A                  MOV         word ptr 0x1a[BX],AX 
3562    B8 00 00                  MOV         AX,Interface_DATA2 
3565    50                        PUSH        AX 
3566    B8 C4 04                  MOV         AX,offset L$584 
3569    50                        PUSH        AX 
356A    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
356F    83 C4 04                  ADD         SP,0x0004 
3572    B8 00 00                  MOV         AX,Interface_DATA2 
3575    50                        PUSH        AX 
3576    B8 E3 04                  MOV         AX,offset L$585 
3579    50                        PUSH        AX 
357A    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
357F    83 C4 04                  ADD         SP,0x0004 
3582    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3585    89 FB                     MOV         BX,DI 
3587    8B 9F 50 02               MOV         BX,word ptr 0x250[BX] 
358B    8B 94 52 02               MOV         DX,word ptr 0x252[SI] 
358F    EB 0F                     JMP         L$475 
3591                          L$474:
3591    8E DA                     MOV         DS,DX 
3593    80 4F 02 80               OR          byte ptr 0x2[BX],0x80 
3597    89 D8                     MOV         AX,BX 
3599    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
359E    89 C3                     MOV         BX,AX 
35A0                          L$475:
35A0    85 D2                     TEST        DX,DX 
35A2    75 ED                     JNE         L$474 
35A4    85 DB                     TEST        BX,BX 
35A6    75 E9                     JNE         L$474 
35A8    B8 00 00                  MOV         AX,Interface_DATA2 
35AB    50                        PUSH        AX 
35AC    B8 03 05                  MOV         AX,offset L$586 
35AF    E9 19 CC                  JMP         L$1 

Routine Size: 1806 bytes,    Routine Base: Interface_TEXT + 2EA4

35B2                          void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool ):
35B2    56                        PUSH        SI 
35B3    57                        PUSH        DI 
35B4    55                        PUSH        BP 
35B5    89 E5                     MOV         BP,SP 
35B7    83 EC 0A                  SUB         SP,0x000a 
35BA    89 C6                     MOV         SI,AX 
35BC    89 56 FE                  MOV         word ptr -0x2[BP],DX 
35BF    89 DF                     MOV         DI,BX 
35C1    89 4E FC                  MOV         word ptr -0x4[BP],CX 
35C4    B8 00 00                  MOV         AX,Interface_DATA2 
35C7    50                        PUSH        AX 
35C8    B8 22 05                  MOV         AX,offset L$587 
35CB    50                        PUSH        AX 
35CC    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
35D1    83 C4 04                  ADD         SP,0x0004 
35D4    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
35D9    C4 0F                     LES         CX,dword ptr [BX] 
35DB    89 D8                     MOV         AX,BX 
35DD    8C DA                     MOV         DX,DS 
35DF    89 CB                     MOV         BX,CX 
35E1    26 FF 5F 0C               CALL        dword ptr ES:0xc[BX] 
35E5    80 7E 0A 00               CMP         byte ptr 0xa[BP],0x00 
35E9    74 24                     JE          L$476 
35EB    B8 00 00                  MOV         AX,Interface_DATA2 
35EE    50                        PUSH        AX 
35EF    B8 40 05                  MOV         AX,offset L$588 
35F2    50                        PUSH        AX 
35F3    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
35F8    83 C4 04                  ADD         SP,0x0004 
35FB    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
3600    C5 47 04                  LDS         AX,dword ptr 0x4[BX] 
3603    89 C3                     MOV         BX,AX 
3605    C4 4F 0A                  LES         CX,dword ptr 0xa[BX] 
3608    8C DA                     MOV         DX,DS 
360A    89 CB                     MOV         BX,CX 
360C    26 FF 1F                  CALL        dword ptr ES:[BX] 
360F                          L$476:
360F    B8 00 00                  MOV         AX,Interface_DATA2 
3612    50                        PUSH        AX 
3613    B8 59 05                  MOV         AX,offset L$589 
3616    50                        PUSH        AX 
3617    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
361C    83 C4 04                  ADD         SP,0x0004 
361F    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3622    FF B4 52 02               PUSH        word ptr 0x252[SI] 
3626    FF B4 50 02               PUSH        word ptr 0x250[SI] 
362A    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
362E    8B 94 16 02               MOV         DX,word ptr 0x216[SI] 
3632    05 E0 02                  ADD         AX,0x02e0 
3635    89 FB                     MOV         BX,DI 
3637    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
363A    9A 00 00 00 00            CALL        void far PageRenderer::DrawAll( DrawContext far &, Node far * ) 
363F    B8 00 00                  MOV         AX,Interface_DATA2 
3642    50                        PUSH        AX 
3643    B8 72 05                  MOV         AX,offset L$590 
3646    50                        PUSH        AX 
3647    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
364C    83 C4 04                  ADD         SP,0x0004 
364F    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
3654    8A 57 09                  MOV         DL,byte ptr 0x9[BX] 
3657    B8 00 00                  MOV         AX,Interface_DATA2 
365A    50                        PUSH        AX 
365B    B8 8A 05                  MOV         AX,offset L$591 
365E    50                        PUSH        AX 
365F    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3664    83 C4 04                  ADD         SP,0x0004 
3667    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
366A    8B 1D                     MOV         BX,word ptr [DI] 
366C    89 5E F6                  MOV         word ptr -0xa[BP],BX 
366F    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
3672    8B 5F 0A                  MOV         BX,word ptr 0xa[BX] 
3675    89 5E F8                  MOV         word ptr -0x8[BP],BX 
3678    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
367B    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
367E    89 46 FA                  MOV         word ptr -0x6[BP],AX 
3681    88 D3                     MOV         BL,DL 
3683    30 FF                     XOR         BH,BH 
3685    53                        PUSH        BX 
3686    36 C4 1E 00 00            LES         BX,dword ptr SS:VideoDriver far * far Platform::video 
368B    26 FF 37                  PUSH        word ptr ES:[BX] 
368E    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
3691    26 8B 84 06 02            MOV         AX,word ptr ES:0x206[SI] 
3696    48                        DEC         AX 
3697    50                        PUSH        AX 
3698    31 C0                     XOR         AX,AX 
369A    50                        PUSH        AX 
369B    89 FB                     MOV         BX,DI 
369D    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
36A0    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
36A3    8C DA                     MOV         DX,DS 
36A5    C5 76 F8                  LDS         SI,dword ptr -0x8[BP] 
36A8    FF 5C 04                  CALL        dword ptr 0x4[SI] 
36AB    B8 00 00                  MOV         AX,Interface_DATA2 
36AE    50                        PUSH        AX 
36AF    B8 A5 05                  MOV         AX,offset L$592 
36B2    50                        PUSH        AX 
36B3    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
36B8    83 C4 04                  ADD         SP,0x0004 
36BB    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
36C0    C4 37                     LES         SI,dword ptr [BX] 
36C2    89 D8                     MOV         AX,BX 
36C4    8C DA                     MOV         DX,DS 
36C6    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
36CA    B8 00 00                  MOV         AX,Interface_DATA2 
36CD    50                        PUSH        AX 
36CE    B8 C3 05                  MOV         AX,offset L$593 
36D1    50                        PUSH        AX 
36D2    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
36D7    83 C4 04                  ADD         SP,0x0004 
36DA    E9 2F E9                  JMP         L$310 

Routine Size: 299 bytes,    Routine Base: Interface_TEXT + 35B2

36DD                          void far AppInterface::SetTitle( char const far * ):
36DD    56                        PUSH        SI 
36DE    57                        PUSH        DI 
36DF    55                        PUSH        BP 
36E0    89 E5                     MOV         BP,SP 
36E2    83 EC 16                  SUB         SP,0x0016 
36E5    89 C6                     MOV         SI,AX 
36E7    89 56 FA                  MOV         word ptr -0x6[BP],DX 
36EA    B8 50 00                  MOV         AX,0x0050 
36ED    50                        PUSH        AX 
36EE    8D BC 6E 02               LEA         DI,0x26e[SI] 
36F2    89 F8                     MOV         AX,DI 
36F4    9A 00 00 00 00            CALL        strncpy_ 
36F9    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
36FC    C6 84 BD 02 00            MOV         byte ptr 0x2bd[SI],0x00 
3701    8B 84 54 02               MOV         AX,word ptr 0x254[SI] 
3705    8B 94 56 02               MOV         DX,word ptr 0x256[SI] 
3709    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
370E    89 46 FC                  MOV         word ptr -0x4[BP],AX 
3711    89 56 FE                  MOV         word ptr -0x2[BP],DX 
3714    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
3717    8B 84 54 02               MOV         AX,word ptr 0x254[SI] 
371B    8B 94 56 02               MOV         DX,word ptr 0x256[SI] 
371F    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
3724    89 C3                     MOV         BX,AX 
3726    8E DA                     MOV         DS,DX 
3728    8A 07                     MOV         AL,byte ptr [BX] 
372A    34 80                     XOR         AL,0x80 
372C    04 80                     ADD         AL,0x80 
372E    98                        CBW         
372F    50                        PUSH        AX 
3730    89 FB                     MOV         BX,DI 
3732    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
3735    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
3738    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
373B    9A 00 00 00 00            CALL        int far Font::CalculateWidth( char const far *, FontStyle::Type ) 
3740    89 C3                     MOV         BX,AX 
3742    36 C5 3E 00 00            LDS         DI,dword ptr SS:VideoDriver far * far Platform::video 
3747    8B 05                     MOV         AX,word ptr [DI] 
3749    99                        CWD         
374A    2B C2                     SUB         AX,DX 
374C    D1 F8                     SAR         AX,0x01 
374E    89 C1                     MOV         CX,AX 
3750    89 D8                     MOV         AX,BX 
3752    99                        CWD         
3753    2B C2                     SUB         AX,DX 
3755    D1 F8                     SAR         AX,0x01 
3757    29 C1                     SUB         CX,AX 
3759    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
375C    C5 9C 54 02               LDS         BX,dword ptr 0x254[SI] 
3760    89 4F 03                  MOV         word ptr 0x3[BX],CX 
3763    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
3766    C5 9C 54 02               LDS         BX,dword ptr 0x254[SI] 
376A    83 7F 03 00               CMP         word ptr 0x3[BX],0x0000 
376E    7D 05                     JGE         L$477 
3770    C7 47 03 00 00            MOV         word ptr 0x3[BX],0x0000 
3775                          L$477:
3775    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
377A    8B 4F 04                  MOV         CX,word ptr 0x4[BX] 
377D    8B 7F 06                  MOV         DI,word ptr 0x6[BX] 
3780    8B 07                     MOV         AX,word ptr [BX] 
3782    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
3785    89 4E EA                  MOV         word ptr -0x16[BP],CX 
3788    89 7E EC                  MOV         word ptr -0x14[BP],DI 
378B    C7 46 EE 00 00            MOV         word ptr -0x12[BP],0x0000 
3790    C7 46 F0 00 00            MOV         word ptr -0x10[BP],0x0000 
3795    89 46 F2                  MOV         word ptr -0xe[BP],AX 
3798    89 56 F4                  MOV         word ptr -0xc[BP],DX 
379B    31 C0                     XOR         AX,AX 
379D    89 46 F6                  MOV         word ptr -0xa[BP],AX 
37A0    89 46 F8                  MOV         word ptr -0x8[BP],AX 
37A3    36 C4 3E 00 00            LES         DI,dword ptr SS:InputDriver far * far Platform::input 
37A8    26 C5 1D                  LDS         BX,dword ptr ES:[DI] 
37AB    89 F8                     MOV         AX,DI 
37AD    8C C2                     MOV         DX,ES 
37AF    FF 5F 0C                  CALL        dword ptr 0xc[BX] 
37B2    36 C5 3E 00 00            LDS         DI,dword ptr SS:VideoDriver far * far Platform::video 
37B7    8A 45 08                  MOV         AL,byte ptr 0x8[DI] 
37BA    C4 5E EA                  LES         BX,dword ptr -0x16[BP] 
37BD    26 8B 57 0A               MOV         DX,word ptr ES:0xa[BX] 
37C1    89 56 FE                  MOV         word ptr -0x2[BP],DX 
37C4    26 8B 57 0C               MOV         DX,word ptr ES:0xc[BX] 
37C8    89 56 FC                  MOV         word ptr -0x4[BP],DX 
37CB    30 E4                     XOR         AH,AH 
37CD    50                        PUSH        AX 
37CE    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
37D1    26 8B 9C 54 02            MOV         BX,word ptr ES:0x254[SI] 
37D6    26 8B 84 56 02            MOV         AX,word ptr ES:0x256[SI] 
37DB    8E C0                     MOV         ES,AX 
37DD    26 FF 77 09               PUSH        word ptr ES:0x9[BX] 
37E1    FF 35                     PUSH        word ptr [DI] 
37E3    8E D8                     MOV         DS,AX 
37E5    FF 77 05                  PUSH        word ptr 0x5[BX] 
37E8    31 C0                     XOR         AX,AX 
37EA    50                        PUSH        AX 
37EB    8C D1                     MOV         CX,SS 
37ED    8D 5E EA                  LEA         BX,-0x16[BP] 
37F0    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
37F3    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
37F6    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
37F9    8B 7E FE                  MOV         DI,word ptr -0x2[BP] 
37FC    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
37FF    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
3802    C4 BC 54 02               LES         DI,dword ptr 0x254[SI] 
3806    26 8A 45 02               MOV         AL,byte ptr ES:0x2[DI] 
380A    24 7F                     AND         AL,0x7f 
380C    34 C0                     XOR         AL,0xc0 
380E    04 40                     ADD         AL,0x40 
3810    98                        CBW         
3811    89 C3                     MOV         BX,AX 
3813    D1 E3                     SHL         BX,0x01 
3815    D1 E3                     SHL         BX,0x01 
3817    36 C5 B7 00 00            LDS         SI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
381C    8B 1C                     MOV         BX,word ptr [SI] 
381E    89 5E FE                  MOV         word ptr -0x2[BP],BX 
3821    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
3824    89 46 FC                  MOV         word ptr -0x4[BP],AX 
3827    06                        PUSH        ES 
3828    57                        PUSH        DI 
3829    8C D1                     MOV         CX,SS 
382B    8D 5E EA                  LEA         BX,-0x16[BP] 
382E    89 F0                     MOV         AX,SI 
3830    8C DA                     MOV         DX,DS 
3832    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
3835    8B 76 FE                  MOV         SI,word ptr -0x2[BP] 
3838    FF 1C                     CALL        dword ptr [SI] 
383A    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
383F    C4 37                     LES         SI,dword ptr [BX] 
3841    89 D8                     MOV         AX,BX 
3843    8C DA                     MOV         DX,DS 
3845    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
3849    E9 3F F5                  JMP         L$470 

Routine Size: 367 bytes,    Routine Base: Interface_TEXT + 36DD

384C                          bool far AppInterface::IsInterfaceNode( Node far * ):
384C    56                        PUSH        SI 
384D    89 C6                     MOV         SI,AX 
384F    8E DA                     MOV         DS,DX 
3851    8B 84 50 02               MOV         AX,word ptr 0x250[SI] 
3855    8B 94 52 02               MOV         DX,word ptr 0x252[SI] 
3859    39 D1                     CMP         CX,DX 
385B    75 04                     JNE         L$478 
385D    39 C3                     CMP         BX,AX 
385F    74 24                     JE          L$480 
3861                          L$478:
3861    85 C9                     TEST        CX,CX 
3863    75 04                     JNE         L$479 
3865    85 DB                     TEST        BX,BX 
3867    74 20                     JE          L$481 
3869                          L$479:
3869    8E C1                     MOV         ES,CX 
386B    83 C3 0B                  ADD         BX,0x000b 
386E    89 C2                     MOV         DX,AX 
3870    8B 84 52 02               MOV         AX,word ptr 0x252[SI] 
3874    26 8A 4F 02               MOV         CL,byte ptr ES:0x2[BX] 
3878    30 ED                     XOR         CH,CH 
387A    26 8B 1F                  MOV         BX,word ptr ES:[BX] 
387D    39 C3                     CMP         BX,AX 
387F    75 08                     JNE         L$481 
3881    39 D1                     CMP         CX,DX 
3883    75 04                     JNE         L$481 
3885                          L$480:
3885    B0 01                     MOV         AL,0x01 
3887    5E                        POP         SI 
3888    CB                        RETF        
3889                          L$481:
3889    30 C0                     XOR         AL,AL 
388B    5E                        POP         SI 
388C    CB                        RETF        

Routine Size: 65 bytes,    Routine Base: Interface_TEXT + 384C

388D                          bool far AppInterface::FocusNode( Node far * ):
388D    56                        PUSH        SI 
388E    57                        PUSH        DI 
388F    55                        PUSH        BP 
3890    89 E5                     MOV         BP,SP 
3892    83 EC 22                  SUB         SP,0x0022 
3895    89 C6                     MOV         SI,AX 
3897    89 56 FE                  MOV         word ptr -0x2[BP],DX 
389A    89 5E FA                  MOV         word ptr -0x6[BP],BX 
389D    89 4E FC                  MOV         word ptr -0x4[BP],CX 
38A0    8E DA                     MOV         DS,DX 
38A2    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
38A6    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
38AA    39 C8                     CMP         AX,CX 
38AC    75 08                     JNE         L$482 
38AE    3B 5E FA                  CMP         BX,word ptr -0x6[BP] 
38B1    75 03                     JNE         L$482 
38B3    E9 F4 00                  JMP         L$486 
38B6                          L$482:
38B6    85 C0                     TEST        AX,AX 
38B8    75 04                     JNE         L$483 
38BA    85 DB                     TEST        BX,BX 
38BC    74 5C                     JE          L$484 
38BE                          L$483:
38BE    8E D8                     MOV         DS,AX 
38C0    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
38C3    24 7F                     AND         AL,0x7f 
38C5    34 C0                     XOR         AL,0xc0 
38C7    04 40                     ADD         AL,0x40 
38C9    98                        CBW         
38CA    89 C3                     MOV         BX,AX 
38CC    D1 E3                     SHL         BX,0x01 
38CE    D1 E3                     SHL         BX,0x01 
38D0    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
38D5    8B 1D                     MOV         BX,word ptr [DI] 
38D7    89 5E F6                  MOV         word ptr -0xa[BP],BX 
38DA    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
38DD    89 46 F8                  MOV         word ptr -0x8[BP],AX 
38E0    8E C2                     MOV         ES,DX 
38E2    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
38E7    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
38EC    89 46 DE                  MOV         word ptr -0x22[BP],AX 
38EF    89 5E E0                  MOV         word ptr -0x20[BP],BX 
38F2    C6 46 E2 05               MOV         byte ptr -0x1e[BP],0x05 
38F6    31 C0                     XOR         AX,AX 
38F8    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
38FB    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
38FE    89 46 E8                  MOV         word ptr -0x18[BP],AX 
3901    8D 5E DE                  LEA         BX,-0x22[BP] 
3904    16                        PUSH        SS 
3905    53                        PUSH        BX 
3906    26 8B 9C 18 02            MOV         BX,word ptr ES:0x218[SI] 
390B    26 8B 8C 1A 02            MOV         CX,word ptr ES:0x21a[SI] 
3910    89 F8                     MOV         AX,DI 
3912    8C DA                     MOV         DX,DS 
3914    C5 7E F6                  LDS         DI,dword ptr -0xa[BP] 
3917    FF 5D 1C                  CALL        dword ptr 0x1c[DI] 
391A                          L$484:
391A    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
391D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3920    89 84 18 02               MOV         word ptr 0x218[SI],AX 
3924    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
3927    89 84 1A 02               MOV         word ptr 0x21a[SI],AX 
392B    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
392F    85 C0                     TEST        AX,AX 
3931    75 04                     JNE         L$485 
3933    85 DB                     TEST        BX,BX 
3935    74 73                     JE          L$486 
3937                          L$485:
3937    8E D8                     MOV         DS,AX 
3939    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
393C    24 7F                     AND         AL,0x7f 
393E    34 C0                     XOR         AL,0xc0 
3940    04 40                     ADD         AL,0x40 
3942    98                        CBW         
3943    89 C3                     MOV         BX,AX 
3945    D1 E3                     SHL         BX,0x01 
3947    D1 E3                     SHL         BX,0x01 
3949    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
394E    8B 1D                     MOV         BX,word ptr [DI] 
3950    89 5E F6                  MOV         word ptr -0xa[BP],BX 
3953    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
3956    89 46 F8                  MOV         word ptr -0x8[BP],AX 
3959    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
395C    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
3961    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
3966    89 46 EA                  MOV         word ptr -0x16[BP],AX 
3969    89 5E EC                  MOV         word ptr -0x14[BP],BX 
396C    C6 46 EE 04               MOV         byte ptr -0x12[BP],0x04 
3970    31 C0                     XOR         AX,AX 
3972    89 46 F0                  MOV         word ptr -0x10[BP],AX 
3975    89 46 F2                  MOV         word ptr -0xe[BP],AX 
3978    89 46 F4                  MOV         word ptr -0xc[BP],AX 
397B    8D 5E EA                  LEA         BX,-0x16[BP] 
397E    16                        PUSH        SS 
397F    53                        PUSH        BX 
3980    26 8B 9C 18 02            MOV         BX,word ptr ES:0x218[SI] 
3985    26 8B 8C 1A 02            MOV         CX,word ptr ES:0x21a[SI] 
398A    89 F8                     MOV         AX,DI 
398C    8C DA                     MOV         DX,DS 
398E    C5 7E F6                  LDS         DI,dword ptr -0xa[BP] 
3991    FF 5D 1C                  CALL        dword ptr 0x1c[DI] 
3994    84 C0                     TEST        AL,AL 
3996    75 12                     JNE         L$486 
3998    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
399B    C7 84 18 02 00 00         MOV         word ptr 0x218[SI],0x0000 
39A1    C7 84 1A 02 00 00         MOV         word ptr 0x21a[SI],0x0000 
39A7    E9 E1 F3                  JMP         L$470 
39AA                          L$486:
39AA    B0 01                     MOV         AL,0x01 
39AC    E9 DC F3                  JMP         L$470 

Routine Size: 290 bytes,    Routine Base: Interface_TEXT + 388D

39AF                          void far AppInterface::OnBackButtonPressed( Node far * ):
39AF    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
39B3    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
39B8    EA 00 00 00 00            JMP         void far App::PreviousPage() 

Routine Size: 14 bytes,    Routine Base: Interface_TEXT + 39AF

39BD                          void far AppInterface::OnForwardButtonPressed( Node far * ):
39BD    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
39C1    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
39C6    EA 00 00 00 00            JMP         void far App::NextPage() 

Routine Size: 14 bytes,    Routine Base: Interface_TEXT + 39BD

39CB                          void far AppInterface::OnAddressBarSubmit( Node far * ):
39CB    53                        PUSH        BX 
39CC    51                        PUSH        CX 
39CD    56                        PUSH        SI 
39CE    89 C3                     MOV         BX,AX 
39D0    8E DA                     MOV         DS,DX 
39D2    36 8B 0E 00 00            MOV         CX,word ptr SS:App far * far App::app 
39D7    36 8B 36 02 00            MOV         SI,word ptr SS:App far * far App::app+0x2 
39DC    31 C0                     XOR         AX,AX 
39DE    50                        PUSH        AX 
39DF    50                        PUSH        AX 
39E0    FF 77 16                  PUSH        word ptr 0x16[BX] 
39E3    FF 77 14                  PUSH        word ptr 0x14[BX] 
39E6    31 DB                     XOR         BX,BX 
39E8    89 C8                     MOV         AX,CX 
39EA    89 F2                     MOV         DX,SI 
39EC    9A 00 00 00 00            CALL        void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
39F1    89 C8                     MOV         AX,CX 
39F3    05 22 1D                  ADD         AX,0x1d22 
39F6    31 DB                     XOR         BX,BX 
39F8    31 C9                     XOR         CX,CX 
39FA    89 F2                     MOV         DX,SI 
39FC    0E                        PUSH        CS 
39FD    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
3A00    E9 EE 03                  JMP         L$518 

Routine Size: 56 bytes,    Routine Base: Interface_TEXT + 39CB

3A03                          void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ):
3A03    56                        PUSH        SI 
3A04    55                        PUSH        BP 
3A05    89 E5                     MOV         BP,SP 
3A07    89 C6                     MOV         SI,AX 
3A09    8E DA                     MOV         DS,DX 
3A0B    8A 46 08                  MOV         AL,byte ptr 0x8[BP] 
3A0E    85 C9                     TEST        CX,CX 
3A10    75 04                     JNE         L$487 
3A12    85 DB                     TEST        BX,BX 
3A14    74 12                     JE          L$488 
3A16                          L$487:
3A16    98                        CBW         
3A17    50                        PUSH        AX 
3A18    8B 84 60 02               MOV         AX,word ptr 0x260[SI] 
3A1C    8B 94 62 02               MOV         DX,word ptr 0x262[SI] 
3A20    9A 00 00 00 00            CALL        void far StatusBarNode::SetStatus( Node far *, char const far *, StatusBarNode::StatusType ) 
3A25    E9 9F D9                  JMP         L$231 
3A28                          L$488:
3A28    98                        CBW         
3A29    89 C3                     MOV         BX,AX 
3A2B    89 F0                     MOV         AX,SI 
3A2D    0E                        PUSH        CS 
3A2E    E8 00 00                  CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
3A31    E9 93 D9                  JMP         L$231 

Routine Size: 49 bytes,    Routine Base: Interface_TEXT + 3A03

3A34                          void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ):
3A34    51                        PUSH        CX 
3A35    56                        PUSH        SI 
3A36    89 C6                     MOV         SI,AX 
3A38    8E DA                     MOV         DS,DX 
3A3A    88 D8                     MOV         AL,BL 
3A3C    98                        CBW         
3A3D    50                        PUSH        AX 
3A3E    8B 84 60 02               MOV         AX,word ptr 0x260[SI] 
3A42    8B 94 62 02               MOV         DX,word ptr 0x262[SI] 
3A46    BB D5 05                  MOV         BX,offset L$594 
3A49    B9 00 00                  MOV         CX,Interface_DATA2 
3A4C    9A 00 00 00 00            CALL        void far StatusBarNode::SetStatus( Node far *, char const far *, StatusBarNode::StatusType ) 
3A51    5E                        POP         SI 
3A52    59                        POP         CX 
3A53    CB                        RETF        

Routine Size: 32 bytes,    Routine Base: Interface_TEXT + 3A34

3A54                          void far AppInterface::UpdateStatusBarNetwork():
3A54    53                        PUSH        BX 
3A55    89 C3                     MOV         BX,AX 
3A57    8E DA                     MOV         DS,DX 
3A59    8B 87 60 02               MOV         AX,word ptr 0x260[BX] 
3A5D    8B 97 62 02               MOV         DX,word ptr 0x262[BX] 
3A61    9A 00 00 00 00            CALL        void far StatusBarNode::UpdateNetworkStatus( Node far * ) 
3A66    5B                        POP         BX 
3A67    CB                        RETF        

Routine Size: 20 bytes,    Routine Base: Interface_TEXT + 3A54

3A68                          void far AppInterface::ScrollRelative( int ):
3A68    51                        PUSH        CX 
3A69    56                        PUSH        SI 
3A6A    89 C6                     MOV         SI,AX 
3A6C    89 D1                     MOV         CX,DX 
3A6E    8E DA                     MOV         DS,DX 
3A70    8B 84 6A 02               MOV         AX,word ptr 0x26a[SI] 
3A74    89 C2                     MOV         DX,AX 
3A76    01 DA                     ADD         DX,BX 
3A78    89 94 6A 02               MOV         word ptr 0x26a[SI],DX 
3A7C    85 D2                     TEST        DX,DX 
3A7E    7D 06                     JGE         L$489 
3A80    C7 84 6A 02 00 00         MOV         word ptr 0x26a[SI],0x0000 
3A86                          L$489:
3A86    8E D9                     MOV         DS,CX 
3A88    C5 9C 14 02               LDS         BX,dword ptr 0x214[SI] 
3A8C    81 C3 E0 02               ADD         BX,0x02e0 
3A90    8B 9F 0C 10               MOV         BX,word ptr 0x100c[BX] 
3A94    8E D9                     MOV         DS,CX 
3A96    2B 9C 0A 02               SUB         BX,word ptr 0x20a[SI] 
3A9A    85 DB                     TEST        BX,BX 
3A9C    7D 02                     JGE         L$490 
3A9E    31 DB                     XOR         BX,BX 
3AA0                          L$490:
3AA0    8E D9                     MOV         DS,CX 
3AA2    3B 9C 6A 02               CMP         BX,word ptr 0x26a[SI] 
3AA6    7D 04                     JGE         L$491 
3AA8    89 9C 6A 02               MOV         word ptr 0x26a[SI],BX 
3AAC                          L$491:
3AAC    8E D9                     MOV         DS,CX 
3AAE    8B 9C 6A 02               MOV         BX,word ptr 0x26a[SI] 
3AB2    29 C3                     SUB         BX,AX 
3AB4    89 F0                     MOV         AX,SI 
3AB6    89 CA                     MOV         DX,CX 
3AB8    0E                        PUSH        CS 
3AB9    E8 00 00                  CALL        void far AppInterface::UpdatePageScrollBar() 
3ABC    8E D9                     MOV         DS,CX 
3ABE    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
3AC2    8B 94 16 02               MOV         DX,word ptr 0x216[SI] 
3AC6    05 E0 02                  ADD         AX,0x02e0 
3AC9    9A 00 00 00 00            CALL        void far PageRenderer::OnPageScroll( int ) 
3ACE    5E                        POP         SI 
3ACF    59                        POP         CX 
3AD0    CB                        RETF        

Routine Size: 105 bytes,    Routine Base: Interface_TEXT + 3A68

3AD1                          void far AppInterface::ScrollAbsolute( int ):
3AD1    56                        PUSH        SI 
3AD2    89 C6                     MOV         SI,AX 
3AD4    8E DA                     MOV         DS,DX 
3AD6    2B 9C 6A 02               SUB         BX,word ptr 0x26a[SI] 
3ADA    74 04                     JE          L$492 
3ADC    0E                        PUSH        CS 
3ADD    E8 00 00                  CALL        void far AppInterface::ScrollRelative( int ) 
3AE0                          L$492:
3AE0    5E                        POP         SI 
3AE1    CB                        RETF        

Routine Size: 17 bytes,    Routine Base: Interface_TEXT + 3AD1

3AE2                          void far AppInterface::CycleNodes( int ):
3AE2    51                        PUSH        CX 
3AE3    56                        PUSH        SI 
3AE4    57                        PUSH        DI 
3AE5    55                        PUSH        BP 
3AE6    89 E5                     MOV         BP,SP 
3AE8    83 EC 1C                  SUB         SP,0x001c 
3AEB    89 C6                     MOV         SI,AX 
3AED    89 56 F6                  MOV         word ptr -0xa[BP],DX 
3AF0    89 5E FC                  MOV         word ptr -0x4[BP],BX 
3AF3    8E DA                     MOV         DS,DX 
3AF5    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
3AF9    89 5E FA                  MOV         word ptr -0x6[BP],BX 
3AFC    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
3B00    89 46 F4                  MOV         word ptr -0xc[BP],AX 
3B03    85 C0                     TEST        AX,AX 
3B05    75 16                     JNE         L$493 
3B07    85 DB                     TEST        BX,BX 
3B09    75 12                     JNE         L$493 
3B0B    C5 9C 14 02               LDS         BX,dword ptr 0x214[SI] 
3B0F    8B 8F 5A 02               MOV         CX,word ptr 0x25a[BX] 
3B13    8B 87 5C 02               MOV         AX,word ptr 0x25c[BX] 
3B17    89 4E FA                  MOV         word ptr -0x6[BP],CX 
3B1A    89 46 F4                  MOV         word ptr -0xc[BP],AX 
3B1D                          L$493:
3B1D    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
3B21    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
3B24    8B 94 18 02               MOV         DX,word ptr 0x218[SI] 
3B28    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
3B2C    85 C0                     TEST        AX,AX 
3B2E    75 04                     JNE         L$494 
3B30    85 D2                     TEST        DX,DX 
3B32    74 4E                     JE          L$497 
3B34                          L$494:
3B34    8C D1                     MOV         CX,SS 
3B36    8D 5E EC                  LEA         BX,-0x14[BP] 
3B39    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3B3C    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
3B3F    9A 00 00 00 00            CALL        void far Node::CalculateEncapsulatingRect( Rect far & ) 
3B44    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
3B47    03 46 F2                  ADD         AX,word ptr -0xe[BP] 
3B4A    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
3B4D    3B 84 6A 02               CMP         AX,word ptr 0x26a[SI] 
3B51    7C 11                     JL          L$495 
3B53    8B 84 6A 02               MOV         AX,word ptr 0x26a[SI] 
3B57    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
3B5B    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
3B5E    7C 04                     JL          L$495 
3B60    B0 01                     MOV         AL,0x01 
3B62    EB 02                     JMP         L$496 
3B64                          L$495:
3B64    30 C0                     XOR         AL,AL 
3B66                          L$496:
3B66    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
3B69    84 C0                     TEST        AL,AL 
3B6B    75 15                     JNE         L$497 
3B6D    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
3B70    C5 9C 14 02               LDS         BX,dword ptr 0x214[SI] 
3B74    8B 8F 5A 02               MOV         CX,word ptr 0x25a[BX] 
3B78    8B 87 5C 02               MOV         AX,word ptr 0x25c[BX] 
3B7C    89 4E FA                  MOV         word ptr -0x6[BP],CX 
3B7F    89 46 F4                  MOV         word ptr -0xc[BP],AX 
3B82                          L$497:
3B82    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
3B86    75 06                     JNE         L$498 
3B88    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
3B8C    74 32                     JE          L$501 
3B8E                          L$498:
3B8E    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
3B91    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
3B94    89 F0                     MOV         AX,SI 
3B96    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
3B99    0E                        PUSH        CS 
3B9A    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
3B9D    84 C0                     TEST        AL,AL 
3B9F    75 1F                     JNE         L$501 
3BA1                          L$499:
3BA1    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
3BA5    75 06                     JNE         L$500 
3BA7    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
3BAB    74 13                     JE          L$501 
3BAD                          L$500:
3BAD    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
3BB1    7E 10                     JLE         L$502 
3BB3    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3BB6    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
3BB9    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
3BBE    EB 0E                     JMP         L$503 
3BC0                          L$501:
3BC0    E9 D0 00                  JMP         L$513 
3BC3                          L$502:
3BC3    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3BC6    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
3BC9    9A 00 00 00 00            CALL        Node far * far Node::GetPreviousInTree() 
3BCE                          L$503:
3BCE    89 46 FA                  MOV         word ptr -0x6[BP],AX 
3BD1    89 56 F4                  MOV         word ptr -0xc[BP],DX 
3BD4    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
3BD8    75 06                     JNE         L$504 
3BDA    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
3BDE    74 C1                     JE          L$499 
3BE0                          L$504:
3BE0    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
3BE3    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
3BE6    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
3BE9    24 7F                     AND         AL,0x7f 
3BEB    34 C0                     XOR         AL,0xc0 
3BED    04 40                     ADD         AL,0x40 
3BEF    98                        CBW         
3BF0    89 C3                     MOV         BX,AX 
3BF2    D1 E3                     SHL         BX,0x01 
3BF4    D1 E3                     SHL         BX,0x01 
3BF6    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
3BFB    8B 1D                     MOV         BX,word ptr [DI] 
3BFD    89 5E F8                  MOV         word ptr -0x8[BP],BX 
3C00    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
3C03    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
3C06    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
3C09    89 F8                     MOV         AX,DI 
3C0B    8C DA                     MOV         DX,DS 
3C0D    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
3C10    26 FF 5D 18               CALL        dword ptr ES:0x18[DI] 
3C14    84 C0                     TEST        AL,AL 
3C16    74 89                     JE          L$499 
3C18    8C D1                     MOV         CX,SS 
3C1A    8D 5E E4                  LEA         BX,-0x1c[BP] 
3C1D    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3C20    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
3C23    9A 00 00 00 00            CALL        void far Node::CalculateEncapsulatingRect( Rect far & ) 
3C28    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
3C2C    75 1F                     JNE         L$507 
3C2E    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
3C31    03 46 EA                  ADD         AX,word ptr -0x16[BP] 
3C34    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
3C37    3B 84 6A 02               CMP         AX,word ptr 0x26a[SI] 
3C3B    7D 03                     JGE         L$506 
3C3D                          L$505:
3C3D    E9 61 FF                  JMP         L$499 
3C40                          L$506:
3C40    8B 84 6A 02               MOV         AX,word ptr 0x26a[SI] 
3C44    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
3C48    3B 46 E6                  CMP         AX,word ptr -0x1a[BP] 
3C4B    7C F0                     JL          L$505 
3C4D                          L$507:
3C4D    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
3C50    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
3C53    3B 84 6A 02               CMP         AX,word ptr 0x26a[SI] 
3C57    7D 04                     JGE         L$508 
3C59    89 C3                     MOV         BX,AX 
3C5B    EB 16                     JMP         L$509 
3C5D                          L$508:
3C5D    8B 84 6A 02               MOV         AX,word ptr 0x26a[SI] 
3C61    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
3C65    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
3C68    03 5E EA                  ADD         BX,word ptr -0x16[BP] 
3C6B    39 C3                     CMP         BX,AX 
3C6D    7E 0C                     JLE         L$510 
3C6F    2B 9C 0A 02               SUB         BX,word ptr 0x20a[SI] 
3C73                          L$509:
3C73    89 F0                     MOV         AX,SI 
3C75    8C DA                     MOV         DX,DS 
3C77    0E                        PUSH        CS 
3C78    E8 00 00                  CALL        void far AppInterface::ScrollAbsolute( int ) 
3C7B                          L$510:
3C7B    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
3C7E    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
3C81    89 F0                     MOV         AX,SI 
3C83    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
3C86    0E                        PUSH        CS 
3C87    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
3C8A    84 C0                     TEST        AL,AL 
3C8C    74 03                     JE          L$512 
3C8E                          L$511:
3C8E    E9 76 E1                  JMP         L$290 
3C91                          L$512:
3C91    EB AA                     JMP         L$505 
3C93                          L$513:
3C93    31 DB                     XOR         BX,BX 
3C95    31 C9                     XOR         CX,CX 
3C97    89 F0                     MOV         AX,SI 
3C99    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
3C9C    0E                        PUSH        CS 
3C9D    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
3CA0    EB EC                     JMP         L$511 

Routine Size: 448 bytes,    Routine Base: Interface_TEXT + 3AE2

3CA2                          void far AppInterface::OnScrollBarMoved( Node far * ):
3CA2    53                        PUSH        BX 
3CA3    56                        PUSH        SI 
3CA4    89 C3                     MOV         BX,AX 
3CA6    8E DA                     MOV         DS,DX 
3CA8    36 8B 36 00 00            MOV         SI,word ptr SS:App far * far App::app 
3CAD    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
3CB2    8E C2                     MOV         ES,DX 
3CB4    81 C6 22 1D               ADD         SI,0x1d22 
3CB8    8B 5F 14                  MOV         BX,word ptr 0x14[BX] 
3CBB    26 2B 9C 6A 02            SUB         BX,word ptr ES:0x26a[SI] 
3CC0    89 F0                     MOV         AX,SI 
3CC2    0E                        PUSH        CS 
3CC3    E8 00 00                  CALL        void far AppInterface::ScrollRelative( int ) 
3CC6    5E                        POP         SI 
3CC7    5B                        POP         BX 
3CC8    CB                        RETF        

Routine Size: 39 bytes,    Routine Base: Interface_TEXT + 3CA2

3CC9                          void far AppInterface::ToggleStatusAndTitleBar():
3CC9    53                        PUSH        BX 
3CCA    51                        PUSH        CX 
3CCB    56                        PUSH        SI 
3CCC    57                        PUSH        DI 
3CCD    55                        PUSH        BP 
3CCE    89 E5                     MOV         BP,SP 
3CD0    83 EC 16                  SUB         SP,0x0016 
3CD3    89 C6                     MOV         SI,AX 
3CD5    89 56 FE                  MOV         word ptr -0x2[BP],DX 
3CD8    8E DA                     MOV         DS,DX 
3CDA    C5 9C 54 02               LDS         BX,dword ptr 0x254[SI] 
3CDE    8B 47 09                  MOV         AX,word ptr 0x9[BX] 
3CE1    8E C2                     MOV         ES,DX 
3CE3    26 C4 BC 60 02            LES         DI,dword ptr ES:0x260[SI] 
3CE8    26 8B 55 09               MOV         DX,word ptr ES:0x9[DI] 
3CEC    83 7F 05 00               CMP         word ptr 0x5[BX],0x0000 
3CF0    7D 04                     JGE         L$514 
3CF2    F7 D8                     NEG         AX 
3CF4    F7 DA                     NEG         DX 
3CF6                          L$514:
3CF6    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3CF9    C5 9C 54 02               LDS         BX,dword ptr 0x254[SI] 
3CFD    29 47 05                  SUB         word ptr 0x5[BX],AX 
3D00    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3D03    29 84 06 02               SUB         word ptr 0x206[SI],AX 
3D07    01 84 0A 02               ADD         word ptr 0x20a[SI],AX 
3D0B    C5 9C 58 02               LDS         BX,dword ptr 0x258[SI] 
3D0F    29 47 05                  SUB         word ptr 0x5[BX],AX 
3D12    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3D15    C5 9C 5C 02               LDS         BX,dword ptr 0x25c[SI] 
3D19    29 47 05                  SUB         word ptr 0x5[BX],AX 
3D1C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3D1F    C5 1C                     LDS         BX,dword ptr [SI] 
3D21    29 47 05                  SUB         word ptr 0x5[BX],AX 
3D24    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3D27    C5 9C 64 02               LDS         BX,dword ptr 0x264[SI] 
3D2B    29 47 05                  SUB         word ptr 0x5[BX],AX 
3D2E    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3D31    C5 9C 64 02               LDS         BX,dword ptr 0x264[SI] 
3D35    01 47 09                  ADD         word ptr 0x9[BX],AX 
3D38    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3D3B    C5 9C 60 02               LDS         BX,dword ptr 0x260[SI] 
3D3F    01 57 05                  ADD         word ptr 0x5[BX],DX 
3D42    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3D45    C5 9C 64 02               LDS         BX,dword ptr 0x264[SI] 
3D49    01 57 09                  ADD         word ptr 0x9[BX],DX 
3D4C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3D4F    01 94 0A 02               ADD         word ptr 0x20a[SI],DX 
3D53    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
3D58    C4 3F                     LES         DI,dword ptr [BX] 
3D5A    89 D8                     MOV         AX,BX 
3D5C    8C DA                     MOV         DX,DS 
3D5E    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
3D62    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
3D67    C4 7F 04                  LES         DI,dword ptr 0x4[BX] 
3D6A    8B 07                     MOV         AX,word ptr [BX] 
3D6C    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
3D6F    89 7E EA                  MOV         word ptr -0x16[BP],DI 
3D72    8C 46 EC                  MOV         word ptr -0x14[BP],ES 
3D75    C7 46 EE 00 00            MOV         word ptr -0x12[BP],0x0000 
3D7A    C7 46 F0 00 00            MOV         word ptr -0x10[BP],0x0000 
3D7F    89 46 F2                  MOV         word ptr -0xe[BP],AX 
3D82    89 56 F4                  MOV         word ptr -0xc[BP],DX 
3D85    31 C0                     XOR         AX,AX 
3D87    89 46 F6                  MOV         word ptr -0xa[BP],AX 
3D8A    89 46 F8                  MOV         word ptr -0x8[BP],AX 
3D8D    26 8B 45 0A               MOV         AX,word ptr ES:0xa[DI] 
3D91    89 46 FA                  MOV         word ptr -0x6[BP],AX 
3D94    26 8B 45 0C               MOV         AX,word ptr ES:0xc[DI] 
3D98    89 46 FC                  MOV         word ptr -0x4[BP],AX 
3D9B    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
3D9E    30 E4                     XOR         AH,AH 
3DA0    50                        PUSH        AX 
3DA1    FF 77 02                  PUSH        word ptr 0x2[BX] 
3DA4    FF 37                     PUSH        word ptr [BX] 
3DA6    30 C0                     XOR         AL,AL 
3DA8    50                        PUSH        AX 
3DA9    50                        PUSH        AX 
3DAA    8C D1                     MOV         CX,SS 
3DAC    8D 5E EA                  LEA         BX,-0x16[BP] 
3DAF    89 F8                     MOV         AX,DI 
3DB1    8C C2                     MOV         DX,ES 
3DB3    C5 7E FA                  LDS         DI,dword ptr -0x6[BP] 
3DB6    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
3DB9    B8 01 00                  MOV         AX,0x0001 
3DBC    50                        PUSH        AX 
3DBD    8C D1                     MOV         CX,SS 
3DBF    8D 5E EA                  LEA         BX,-0x16[BP] 
3DC2    89 F0                     MOV         AX,SI 
3DC4    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3DC7    0E                        PUSH        CS 
3DC8    E8 00 00                  CALL        void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool ) 
3DCB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3DCE    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
3DD2    8B 94 16 02               MOV         DX,word ptr 0x216[SI] 
3DD6    05 E0 02                  ADD         AX,0x02e0 
3DD9    9A 00 00 00 00            CALL        void far PageRenderer::RefreshAll() 
3DDE                          L$515:
3DDE    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
3DE3    C4 37                     LES         SI,dword ptr [BX] 
3DE5    89 D8                     MOV         AX,BX 
3DE7    8C DA                     MOV         DX,DS 
3DE9    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
3DED                          L$516:
3DED    89 EC                     MOV         SP,BP 
3DEF                          L$517:
3DEF    5D                        POP         BP 
3DF0    5F                        POP         DI 
3DF1                          L$518:
3DF1    5E                        POP         SI 
3DF2    59                        POP         CX 
3DF3    5B                        POP         BX 
3DF4    CB                        RETF        

Routine Size: 300 bytes,    Routine Base: Interface_TEXT + 3CC9

No disassembly errors

List of external references

SYMBOL
-------
App far * far App::app	1225 39B1 39B6 39BF 39C4 39D5 39DA 3CAB 3CB0 
bool far AppInterface::FocusNode( Node far * )
			1192 1421 2CD1 39FE 3C88 3C9E 
bool far AppInterface::HandleContextMenuKey( short unsigned )
			2000 
bool far AppInterface::IsInterfaceNode( Node far * )
			021E 025C 1354 13B6 1661 2A5C 2C37 2D07 2DC2 3B9B 
bool far AppInterface::IsOverNode( Node far *, int, int )
			03CA 
bool far Node::IsPointInsideChildren( int, int )
			2A6E 2ACC 
ButtonNode::Data far * far ButtonNode::Construct( Allocator far &, char const far *, void (far *)( ))
			3064 3120 
char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]
			07F3 09BE 0B9B 0E84 22A3 246E 264D 2931 
char const far * const far AppInterface::void far DrawContextMenu()::.0::__staticinit[]
			19B7 
char const far * const far AppInterface::void far DrawContextMenuRow( int )::.0::__staticinit[]
			1C51 
char const far * const far AppInterface::void far OpenContextMenu( int, int, Node far *, bool )::.0::__staticinit[]
			14A6 
char const far * far AppInterface::GetContextName( Node far *, bool )
			1460 
char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]
			066F 0677 211F 2127 
Coord far ButtonNode::CalculateSize( Node far * )
			309B 3153 
DataPack far Assets	148C 199D 1C31 1E4E 2F2C 2F3F 
ElementStyle const far & far Node::GetStyle()
			3720 
Font far * far DataPack::GetFont( int, FontStyle::Type )
			1491 19A2 1C36 1E53 2F31 2F44 
Font far * far Node::GetStyleFont()
			370A 
GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result
			067D 06B9 06C3 06E0 0708 071D 0747 0756 0773 079A 07D4 0875 0884 088E 08AB 08D3 08E8 0912 0921 093E 0965 099F 0A2E 0A3B 0A54 0A60 0A6D 0A8D 0AB2 0AC7 0AF1 0B00 0B1D 0B44 0B7E 0CF6 0D40 0D4F 0D59 0D76 0D9B 0DB0 0DDA 0DE9 0E06 0E2D 0E67 0EE5 212D 2169 2173 2190 21B8 21CD 21F7 2206 2223 224A 2284 2325 2334 233E 235B 2383 2398 23C2 23D1 23EE 2415 244F 24DE 24EB 2504 2510 251D 253D 2562 2577 25A1 25B0 25CD 25F4 262E 27AB 27ED 27FC 2806 2823 2848 285D 2887 2896 28B3 28DA 2914 2992 
InputDriver far * far Platform::input
			0274 032B 04CF 0557 05F8 0EFC 0F2C 0F37 0F42 0F85 191A 1957 1A03 1CF6 1DFB 1F93 1FE7 35D7 36BE 37A6 383D 3D56 3DE1 
int far AppInterface::PickContextMenuAction( int, int )
			1F62 1FC3 
int far Font::CalculateWidth( char const far *, FontStyle::Type )
			14DD 373C 
MallocWrapper far MemoryManager::interfaceAllocator
			2EDB 2F99 305F 311B 3202 32F3 33EC 
memmove_		084E 0A19 0BF6 0EDE 22FE 24C9 26A8 298B 
Node far * far AppInterface::PickNode( int, int )
			0406 0490 0500 
Node far * far Node::GetNextInTree()
			124A 359A 3BBA 
Node far * far Node::GetPreviousInTree()
			3BCA 
Node far * far SelectNode::GetActiveDropDownNode()
			2B81 
NodeHandler far * far Node::nodeHandlers[]
			103A 2B0B 2BAF 2C6A 2D3A 2DF5 381A 38D3 394C 3BF9 
ScrollBarNode::Data far * far ScrollBarNode::Construct( Allocator far &, int, int, void (far *)( ))
			33F1 
SectionElement::Data far * far SectionElement::Construct( Allocator far &, SectionElement::Type )
			2EE0 
StatusBarNode::Data far * far StatusBarNode::Construct( Allocator far & )
			32F8 
strchr_			06A3 0A40 0C05 0C1C 0C3D 0CD7 2153 24F0 26B8 26CF 26F0 278C 
strcpy_			06BE 06F8 078F 07B7 087A 0889 08C3 095A 0982 0A33 0A68 0AA5 0B39 0B61 0D45 0D54 0D8E 0E22 0E4A 216E 21A8 223F 2267 232A 2339 2373 240A 2432 24E3 2518 2555 25E9 2611 27F2 2801 283B 28CF 28F7 2E31 
strlen_			083D 0A08 0A59 0BE5 0C96 0ECD 22ED 24B8 2509 2697 2749 297A 
strncpy_		1477 203F 36F5 
strrchr_		0C7A 272D 
strstr_			068C 06E5 070D 0722 079F 07C7 0861 08B0 08D8 08ED 096A 0992 0A92 0AB7 0ACC 0B49 0B71 0C5B 0CC4 0D7B 0DA0 0DB5 0E32 0E5A 213C 2195 21BD 21D2 224F 2277 2311 2360 2388 239D 241A 2442 2542 2567 257C 25F9 2621 270E 2779 2828 284D 2862 28DF 2907 2E4E 
StylePool far & far StylePool::Get()
			3554 
TextElement::Data far * far Allocator::Alloc<TextElement::Data far,MemBlockHandle far >( MemBlockHandle )
			2F9E 
TextFieldNode::Data far * far TextFieldNode::Construct( Allocator far &, char far *, int, void (far *)( ))
			3207 
VideoDriver far * far Platform::video
			0176 1170 1175 1531 1558 1767 1778 18F2 192F 19CD 1CA6 2ECF 2FC3 3274 330A 3346 3463 3494 3505 3519 35FE 3652 3689 3745 3778 37B5 3D65 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			0629 064B 20E3 20FF 
void far App::DebugPumpNetwork()
			11C6 
void far App::DownloadURL( char const far * )
			29BB 
void far App::NextPage()20A7 39C7 
void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			39ED 
void far App::PreviousPage()
			1168 2091 39B9 
void far App::ReloadPage()
			11A5 
void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType )
			02A8 02B3 0F61 0FE7 3A2F 
void far AppInterface::CloseContextMenu( bool )
			01E8 13E8 1EA9 1F4C 1FE0 206C 
void far AppInterface::CycleNodes( int )
			11D7 
void far AppInterface::DrawContextMenu()
			15FA 
void far AppInterface::DrawContextMenuRow( int )
			1ECA 1ED8 1F7F 1F8E 
void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool )
			01C2 1973 3DC9 
void far AppInterface::ExecuteContextMenuAction( int )
			1F0B 1FD2 
void far AppInterface::GenerateInterfaceNodes()
			0133 
void far AppInterface::HandleClick( int, int )
			051D 
void far AppInterface::HandleDrag( int, int )
			0552 
void far AppInterface::HandleRelease( int, int )
			0588 
void far AppInterface::OnAddressBarSubmit( Node far * )
			31F0 31F4 
void far AppInterface::OnBackButtonPressed( Node far * )
			3051 3055 
void far AppInterface::OnForwardButtonPressed( Node far * )
			310D 3111 
void far AppInterface::OnScrollBarMoved( Node far * )
			33C9 33CD 
void far AppInterface::OpenContextMenu( int, int, Node far *, bool )
			04C7 16CD 
void far AppInterface::OpenContextMenuForKeyboard()
			1007 
void far AppInterface::RedrawAfterContextMenu()
			1713 
void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int )
			187F 189A 18B3 18CF 
void far AppInterface::ScrollAbsolute( int )
			1126 129F 3C79 
void far AppInterface::ScrollRelative( int )
			120A 3ADE 3CC4 
void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType )
			0EF5 0F23 0F80 15F0 2A24 
void far AppInterface::SetTitle( char const far * )
			0161 
void far AppInterface::ToggleStatusAndTitleBar()
			11B3 
void far AppInterface::TransformScreenToPage( int far &, int far & )
			2ABE 2B7E 2C4E 2D1E 2DD9 
void far AppInterface::UpdateContextMenu( int, int, int )
			0384 
void far AppInterface::UpdatePageScrollBar()
			02BC 3ABA 
void far MemoryDebugLog( char const far *, ... )
			0128 013E 014E 016C 01AC 01CD 15DC 16F1 1829 205A 29A1 29E7 2A0D 2EB9 2F1F 2F5C 2F6C 3039 3049 31D8 31E8 32DB 32EB 33B1 33C1 34D1 354C 356B 357B 35CD 35F4 3618 3648 3660 36B4 36D3 
void far MemoryManager::GenerateMemoryReport( char far * )
			11E7 
void far Node::AddChild( Node far * )
			301E 3108 31B5 32C3 336D 34B7 
void far Node::CalculateEncapsulatingRect( Rect far & )
			1682 3B40 3C24 
void far Node::Redraw()	2E3E 2E9C 
void far Node::SetStyle( ElementStyle const far & )
			2F04 3396 
void far PageRenderer::DrawAll( DrawContext far &, Node far * )
			363B 
void far PageRenderer::MarkScreenRegionDirty( int, int, int, int )
			184F 
void far PageRenderer::OnPageScroll( int )
			3ACA 
void far PageRenderer::RefreshAll()
			10E6 3DDA 
void far StatusBarNode::SetStatus( Node far *, char const far *, StatusBarNode::StatusType )
			3A21 3A4D 
void far StatusBarNode::UpdateNetworkStatus( Node far * )
			3A62 
void far VideoDriver::InvertVideoOutput()
			1178 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000054 bytes
0000                          char const far * const far AppInterface::void far OpenContextMenu( int, int, Node far *, bool )::.0::__staticinit[]:
0000    D6 05 00 00                                     DD	L$595
0004    DE 05 00 00                                     DD	L$596
0008    E9 05 00 00                                     DD	L$597
000C    F2 05 00 00                                     DD	L$598
0010    FC 05 00 00                                     DD	L$599
0014    00 06 00 00                                     DD	L$600
0018    00 00 00 00                                     ....
001C                          char const far * const far AppInterface::void far DrawContextMenu()::.0::__staticinit[]:
001C    09 06 00 00                                     DD	L$601
0020    11 06 00 00                                     DD	L$602
0024    1C 06 00 00                                     DD	L$603
0028    25 06 00 00                                     DD	L$604
002C    2F 06 00 00                                     DD	L$605
0030    33 06 00 00                                     DD	L$606
0034    00 00 00 00                                     ....
0038                          char const far * const far AppInterface::void far DrawContextMenuRow( int )::.0::__staticinit[]:
0038    3C 06 00 00                                     DD	L$607
003C    44 06 00 00                                     DD	L$608
0040    4F 06 00 00                                     DD	L$609
0044    58 06 00 00                                     DD	L$610
0048    62 06 00 00                                     DD	L$611
004C    66 06 00 00                                     DD	L$612
0050    00 00 00 00                                     ....

Segment: _BSS PARA USE16 00000001 bytes
0000                          char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]:

BSS Size: 1 bytes

Segment: Interface_DATA1 PARA USE16 00000000 bytes

Segment: Interface_DATA2 BYTE USE16 0000066F bytes
0000                          L$519:
0000    42 4F 4F 54 20 75 69 20 67 65 6E 65 72 61 74 65 BOOT ui generate
0010    20 6E 6F 64 65 73 20 62 65 67 69 6E 00           nodes begin.
001D                          L$520:
001D    42 4F 4F 54 20 75 69 20 67 65 6E 65 72 61 74 65 BOOT ui generate
002D    20 6E 6F 64 65 73 20 64 6F 6E 65 00              nodes done.
0039                          L$521:
0039    42 4F 4F 54 20 75 69 20 73 65 74 20 74 69 74 6C BOOT ui set titl
0049    65 20 62 65 67 69 6E 00                         e begin.
0051                          L$522:
0051    4D 69 63 72 6F 57 65 62 00                      MicroWeb.
005A                          L$523:
005A    42 4F 4F 54 20 75 69 20 73 65 74 20 74 69 74 6C BOOT ui set titl
006A    65 20 64 6F 6E 65 00                            e done.
0071                          L$524:
0071    42 4F 4F 54 20 75 69 20 64 72 61 77 20 69 6E 74 BOOT ui draw int
0081    65 72 66 61 63 65 20 62 65 67 69 6E 00          erface begin.
008E                          L$525:
008E    42 4F 4F 54 20 75 69 20 64 72 61 77 20 69 6E 74 BOOT ui draw int
009E    65 72 66 61 63 65 20 64 6F 6E 65 00             erface done.
00AA                          L$526:
00AA    2E 2E 5C 2E 2E 5C 73 72 63 5C 4E 6F 64 65 73 5C ..\..\src\Nodes\
00BA    4C 69 6E 6B 4E 6F 64 65 2E 68 00                LinkNode.h.
00C5                          L$527:
00C5    3A 2F 2F 00                                     ://.
00C9                          L$528:
00C9    2F 2E 2F 00                                     /./.
00CD                          L$529:
00CD    2F 2E 2E 2F 00                                  /../.
00D2                          L$530:
00D2    3A 2F 2F 00                                     ://.
00D6                          L$531:
00D6    2F 2E 2E 2F 00                                  /../.
00DB                          L$532:
00DB    2F 2E 2E 2F 00                                  /../.
00E0                          L$533:
00E0    2F 2F 00                                        //.
00E3                          L$534:
00E3    68 74 74 70 3A 00                               http:.
00E9                          L$535:
00E9    3A 2F 2F 00                                     ://.
00ED                          L$536:
00ED    3A 2F 2F 00                                     ://.
00F1                          L$537:
00F1    68 74 74 70 3A 2F 2F 00                         http://.
00F9                          L$538:
00F9    52 65 61 6C 6C 79 20 51 75 69 74 20 5B 59 2F 4E Really Quit [Y/N
0109    3F 5D 00                                        ?].
010C                          L$539:
010C    52 65 61 6C 6C 79 20 51 75 69 74 20 5B 59 2F 4E Really Quit [Y/N
011C    3F 5D 00                                        ?].
011F                          L$540:
011F    52 65 61 6C 6C 79 20 51 75 69 74 20 5B 59 2F 4E Really Quit [Y/N
012F    3F 5D 00                                        ?].
0132                          L$541:
0132    70 61 67 65 00                                  page.
0137                          L$542:
0137    73 63 72 65 65 6E 00                            screen.
013E                          L$543:
013E    61 64 64 72 65 73 73 20 62 61 72 00             address bar.
014A                          L$544:
014A    73 74 61 74 75 73 20 62 61 72 00                status bar.
0155                          L$545:
0155    62 61 63 6B 20 62 75 74 74 6F 6E 00             back button.
0161                          L$546:
0161    66 6F 72 77 61 72 64 20 62 75 74 74 6F 6E 00    forward button.
0170                          L$547:
0170    73 63 72 6F 6C 6C 20 62 61 72 00                scroll bar.
017B                          L$548:
017B    6C 69 6E 6B 00                                  link.
0180                          L$549:
0180    69 6D 61 67 65 00                               image.
0186                          L$550:
0186    61 64 64 72 65 73 73 20 62 61 72 00             address bar.
0192                          L$551:
0192    74 65 78 74 20 66 69 65 6C 64 00                text field.
019D                          L$552:
019D    62 75 74 74 6F 6E 00                            button.
01A4                          L$553:
01A4    73 65 6C 65 63 74 00                            select.
01AB                          L$554:
01AB    63 68 65 63 6B 62 6F 78 00                      checkbox.
01B4                          L$555:
01B4    74 65 78 74 00                                  text.
01B9                          L$556:
01B9    69 6E 74 65 72 66 61 63 65 00                   interface.
01C3                          L$557:
01C3    70 61 67 65 00                                  page.
01C8                          L$558:
01C8    43 54 58 20 6D 65 6E 75 20 6F 70 65 6E 20 78 3D CTX menu open x=
01D8    25 64 20 79 3D 25 64 20 6E 6F 64 65 3D 25 70 20 %d y=%d node=%p 
01E8    63 6F 6E 74 65 78 74 3D 25 73 00                context=%s.
01F3                          L$559:
01F3    43 54 58 20 6D 65 6E 75 20 63 6C 6F 73 65 20 72 CTX menu close r
0203    65 64 72 61 77 3D 25 64 20 63 6F 6E 74 65 78 74 edraw=%d context
0213    3D 25 73 00                                     =%s.
0217                          L$560:
0217    43 54 58 20 72 65 64 72 61 77 20 72 65 63 74 20 CTX redraw rect 
0227    78 3D 25 64 20 79 3D 25 64 20 77 3D 25 64 20 68 x=%d y=%d w=%d h
0237    3D 25 64 20 70 61 67 65 3D 25 64 00             =%d page=%d.
0243                          L$561:
0243    43 54 58 20 61 63 74 69 6F 6E 3D 25 64 20 6E 6F CTX action=%d no
0253    64 65 3D 25 70 20 63 6F 6E 74 65 78 74 3D 25 73 de=%p context=%s
0263    00                                              .
0264                          L$562:
0264    43 54 58 20 64 6F 77 6E 6C 6F 61 64 20 6C 69 6E CTX download lin
0274    6B 20 75 72 6C 3D 25 73 00                      k url=%s.
027D                          L$563:
027D    43 54 58 20 64 6F 77 6E 6C 6F 61 64 20 63 75 72 CTX download cur
028D    72 65 6E 74 20 75 72 6C 3D 25 73 00             rent url=%s.
0299                          L$564:
0299    43 54 58 20 64 6F 77 6E 6C 6F 61 64 20 75 6E 61 CTX download una
02A9    76 61 69 6C 61 62 6C 65 20 63 75 72 72 65 6E 74 vailable current
02B9    20 55 52 4C 20 65 6D 70 74 79 00                 URL empty.
02C4                          L$565:
02C4    4E 6F 20 63 75 72 72 65 6E 74 20 70 61 67 65 20 No current page 
02D4    74 6F 20 64 6F 77 6E 6C 6F 61 64 00             to download.
02E0                          L$566:
02E0    53 68 6F 77 20 48 54 4D 4C 20 73 65 6C 65 63 74 Show HTML select
02F0    65 64 00                                        ed.
02F3                          L$567:
02F3    23 00                                           #.
02F5                          L$568:
02F5    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 72 6F BOOT ui nodes ro
0305    6F 74 20 62 65 67 69 6E 00                      ot begin.
030E                          L$569:
030E    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 72 6F BOOT ui nodes ro
031E    6F 74 20 64 6F 6E 65 20 72 6F 6F 74 3D 25 70 00 ot done root=%p.
032E                          L$570:
032E    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 66 6F BOOT ui nodes fo
033E    6E 74 73 20 64 6F 6E 65 20 66 6F 6E 74 3D 25 70 nts done font=%p
034E    20 73 6D 61 6C 6C 3D 25 70 00                    small=%p.
0358                          L$571:
0358    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 74 69 BOOT ui nodes ti
0368    74 6C 65 20 62 65 67 69 6E 00                   tle begin.
0372                          L$572:
0372    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 74 69 BOOT ui nodes ti
0382    74 6C 65 20 64 6F 6E 65 20 6E 6F 64 65 3D 25 70 tle done node=%p
0392    00                                              .
0393                          L$573:
0393    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 62 75 BOOT ui nodes bu
03A3    74 74 6F 6E 73 20 62 65 67 69 6E 00             ttons begin.
03AF                          L$574:
03AF    20 3C 20 00                                      < .
03B3                          L$575:
03B3    20 3E 20 00                                      > .
03B7                          L$576:
03B7    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 62 75 BOOT ui nodes bu
03C7    74 74 6F 6E 73 20 64 6F 6E 65 20 62 61 63 6B 3D ttons done back=
03D7    25 70 20 66 6F 72 77 61 72 64 3D 25 70 00       %p forward=%p.
03E5                          L$577:
03E5    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 61 64 BOOT ui nodes ad
03F5    64 72 65 73 73 20 62 65 67 69 6E 00             dress begin.
0401                          L$578:
0401    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 61 64 BOOT ui nodes ad
0411    64 72 65 73 73 20 64 6F 6E 65 20 6E 6F 64 65 3D dress done node=
0421    25 70 00                                        %p.
0424                          L$579:
0424    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 73 74 BOOT ui nodes st
0434    61 74 75 73 20 62 65 67 69 6E 00                atus begin.
043F                          L$580:
043F    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 73 74 BOOT ui nodes st
044F    61 74 75 73 20 64 6F 6E 65 20 6E 6F 64 65 3D 25 atus done node=%
045F    70 00                                           p.
0461                          L$581:
0461    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 73 63 BOOT ui nodes sc
0471    72 6F 6C 6C 62 61 72 20 62 65 67 69 6E 00       rollbar begin.
047F                          L$582:
047F    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 73 63 BOOT ui nodes sc
048F    72 6F 6C 6C 62 61 72 20 64 6F 6E 65 20 6E 6F 64 rollbar done nod
049F    65 3D 25 70 00                                  e=%p.
04A4                          L$583:
04A4    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 6D 61 BOOT ui nodes ma
04B4    72 6B 20 73 74 79 6C 65 73 20 62 65 67 69 6E 00 rk styles begin.
04C4                          L$584:
04C4    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 6D 61 BOOT ui nodes ma
04D4    72 6B 20 73 74 79 6C 65 73 20 64 6F 6E 65 00    rk styles done.
04E3                          L$585:
04E3    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 6D 61 BOOT ui nodes ma
04F3    72 6B 20 6C 61 79 6F 75 74 20 62 65 67 69 6E 00 rk layout begin.
0503                          L$586:
0503    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 6D 61 BOOT ui nodes ma
0513    72 6B 20 6C 61 79 6F 75 74 20 64 6F 6E 65 00    rk layout done.
0522                          L$587:
0522    42 4F 4F 54 20 75 69 20 64 72 61 77 20 68 69 64 BOOT ui draw hid
0532    65 20 6D 6F 75 73 65 20 62 65 67 69 6E 00       e mouse begin.
0540                          L$588:
0540    42 4F 4F 54 20 75 69 20 64 72 61 77 20 63 6C 65 BOOT ui draw cle
0550    61 72 20 62 65 67 69 6E 00                      ar begin.
0559                          L$589:
0559    42 4F 4F 54 20 75 69 20 64 72 61 77 20 6E 6F 64 BOOT ui draw nod
0569    65 73 20 62 65 67 69 6E 00                      es begin.
0572                          L$590:
0572    42 4F 4F 54 20 75 69 20 64 72 61 77 20 6E 6F 64 BOOT ui draw nod
0582    65 73 20 64 6F 6E 65 00                         es done.
058A                          L$591:
058A    42 4F 4F 54 20 75 69 20 64 72 61 77 20 64 69 76 BOOT ui draw div
059A    69 64 65 72 20 62 65 67 69 6E 00                ider begin.
05A5                          L$592:
05A5    42 4F 4F 54 20 75 69 20 64 72 61 77 20 73 68 6F BOOT ui draw sho
05B5    77 20 6D 6F 75 73 65 20 62 65 67 69 6E 00       w mouse begin.
05C3                          L$593:
05C3    42 4F 4F 54 20 75 69 20 64 72 61 77 20 64 6F 6E BOOT ui draw don
05D3    65 00                                           e.
05D5                          L$594:
05D5    00                                              .
05D6                          L$595:
05D6    47 6F 20 42 61 63 6B 00                         Go Back.
05DE                          L$596:
05DE    47 6F 20 46 6F 72 77 61 72 64 00                Go Forward.
05E9                          L$597:
05E9    44 6F 77 6E 6C 6F 61 64 00                      Download.
05F2                          L$598:
05F2    53 68 6F 77 20 48 54 4D 4C 00                   Show HTML.
05FC                          L$599:
05FC    2A 2A 2A 00                                     ***.
0600                          L$600:
0600    43 6F 6E 74 65 78 74 3A 00                      Context:.
0609                          L$601:
0609    47 6F 20 42 61 63 6B 00                         Go Back.
0611                          L$602:
0611    47 6F 20 46 6F 72 77 61 72 64 00                Go Forward.
061C                          L$603:
061C    44 6F 77 6E 6C 6F 61 64 00                      Download.
0625                          L$604:
0625    53 68 6F 77 20 48 54 4D 4C 00                   Show HTML.
062F                          L$605:
062F    2A 2A 2A 00                                     ***.
0633                          L$606:
0633    43 6F 6E 74 65 78 74 3A 00                      Context:.
063C                          L$607:
063C    47 6F 20 42 61 63 6B 00                         Go Back.
0644                          L$608:
0644    47 6F 20 46 6F 72 77 61 72 64 00                Go Forward.
064F                          L$609:
064F    44 6F 77 6E 6C 6F 61 64 00                      Download.
0658                          L$610:
0658    53 68 6F 77 20 48 54 4D 4C 00                   Show HTML.
0662                          L$611:
0662    2A 2A 2A 00                                     ***.
0666                          L$612:
0666    43 6F 6E 74 65 78 74 3A 00                      Context:.

File contains no line numbers.
Comdat: far MemBlockHandle::MemBlockHandle( MemBlockHandle const far & ) SEGMENT ANY 'Interface_TEXT' 00000018 bytes
0000                          L$613:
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
0015    75 04                     JNE         L$614 
0017    85 C0                     TEST        AX,AX 
0019    74 39                     JE          L$616 
001B                          L$614:
001B    89 C3                     MOV         BX,AX 
001D    89 D1                     MOV         CX,DX 
001F    B8 1E 00                  MOV         AX,0x001e 
0022    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0027    85 D2                     TEST        DX,DX 
0029    75 04                     JNE         L$615 
002B    85 C0                     TEST        AX,AX 
002D    74 29                     JE          L$617 
002F                          L$615:
002F    BB 01 00                  MOV         BX,0x0001 
0032    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
0037    05 14 00                  ADD         AX,0x0014 
003A    8C D1                     MOV         CX,SS 
003C    8D 5E 0E                  LEA         BX,0xe[BP] 
003F    9A 00 00 00 00            CALL        L$613 
0044    8E DA                     MOV         DS,DX 
0046    89 C3                     MOV         BX,AX 
0048    83 EB 14                  SUB         BX,0x0014 
004B    C7 47 1C FF FF            MOV         word ptr 0x1c[BX],0xffff 
0050    89 D8                     MOV         AX,BX 
0052    EB 04                     JMP         L$617 
0054                          L$616:
0054    31 C0                     XOR         AX,AX 
0056    31 D2                     XOR         DX,DX 
0058                          L$617:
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

Comdat: char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] SEGMENT ANY 'DGROUP:_DATA' 00000006 bytes
0000                          char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]:
0000    61 6D 70 3B 00 00                               amp;..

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
0012    75 04                     JNE         L$618 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$619 
0018                          L$618:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$620 
0026                          L$619:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$620:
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
0012    75 04                     JNE         L$621 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$622 
0018                          L$621:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$623 
0026                          L$622:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$623:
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

List of public symbols

SYMBOL			SECTION			OFFSET
--------------------------------------------------------
bool far AppInterface::FocusNode( Node far * )
			Interface_TEXT		0000388D
bool far AppInterface::HandleContextMenuKey( short unsigned )
			Interface_TEXT		00001E7E
bool far AppInterface::IsInterfaceNode( Node far * )
			Interface_TEXT		0000384C
bool far AppInterface::IsOverNode( Node far *, int, int )
			Interface_TEXT		00002A41
char const far * far AppInterface::GetContextName( Node far *, bool )
			Interface_TEXT		000012BA
far AppInterface::AppInterface( App far & )
			Interface_TEXT		00000000
int far AppInterface::PickContextMenuAction( int, int )
			Interface_TEXT		00001E0E
Node far * far AppInterface::PickNode( int, int )
			Interface_TEXT		00002ADC
void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType )
			Interface_TEXT		00003A34
void far AppInterface::CloseContextMenu( bool )
			Interface_TEXT		000016D2
void far AppInterface::CycleNodes( int )
			Interface_TEXT		00003AE2
void far AppInterface::DrawContextMenu()
			Interface_TEXT		0000197D
void far AppInterface::DrawContextMenuRow( int )
			Interface_TEXT		00001C05
void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool )
			Interface_TEXT		000035B2
void far AppInterface::ExecuteContextMenuAction( int )
			Interface_TEXT		00002013
void far AppInterface::GenerateInterfaceNodes()
			Interface_TEXT		00002EA4
void far AppInterface::HandleClick( int, int )
			Interface_TEXT		00002C09
void far AppInterface::HandleDrag( int, int )
			Interface_TEXT		00002CD6
void far AppInterface::HandleRelease( int, int )
			Interface_TEXT		00002D91
void far AppInterface::Init()
			Interface_TEXT		00000111
void far AppInterface::OnAddressBarSubmit( Node far * )
			Interface_TEXT		000039CB
void far AppInterface::OnBackButtonPressed( Node far * )
			Interface_TEXT		000039AF
void far AppInterface::OnForwardButtonPressed( Node far * )
			Interface_TEXT		000039BD
void far AppInterface::OnScrollBarMoved( Node far * )
			Interface_TEXT		00003CA2
void far AppInterface::OpenContextMenu( int, int, Node far *, bool )
			Interface_TEXT		000013CC
void far AppInterface::OpenContextMenuForKeyboard()
			Interface_TEXT		00001604
void far AppInterface::RedrawAfterContextMenu()
			Interface_TEXT		00001717
void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int )
			Interface_TEXT		000018D4
void far AppInterface::Reset()
			Interface_TEXT		000001D7
void far AppInterface::ScrollAbsolute( int )
			Interface_TEXT		00003AD1
void far AppInterface::ScrollRelative( int )
			Interface_TEXT		00003A68
void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType )
			Interface_TEXT		00003A03
void far AppInterface::SetTitle( char const far * )
			Interface_TEXT		000036DD
void far AppInterface::ToggleStatusAndTitleBar()
			Interface_TEXT		00003CC9
void far AppInterface::TransformScreenToPage( int far &, int far & )
			Interface_TEXT		00002BE0
void far AppInterface::Update()
			Interface_TEXT		00000317
void far AppInterface::UpdateAddressBar( URL const far & )
			Interface_TEXT		00002E1C
void far AppInterface::UpdateContextMenu( int, int, int )
			Interface_TEXT		00001F2B
void far AppInterface::UpdatePageScrollBar()
			Interface_TEXT		00002E60
void far AppInterface::UpdateStatusBarNetwork()
			Interface_TEXT		00003A54
