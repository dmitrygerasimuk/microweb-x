Module: F:\DOS\MICROWEB\dev\src\Interface.cpp
GROUP: 'DGROUP' CONST,CONST2,_DATA,_BSS

File contains no line numbers.
Segment: Interface_TEXT BYTE USE16 00003DAC bytes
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
0123    B8 00 00                  MOV         AX,offset L$517 
0126    50                        PUSH        AX 
0127    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
012C    83 C4 04                  ADD         SP,0x0004 
012F    89 F0                     MOV         AX,SI 
0131    0E                        PUSH        CS 
0132    E8 00 00                  CALL        void far AppInterface::GenerateInterfaceNodes() 
0135    B8 00 00                  MOV         AX,Interface_DATA2 
0138    50                        PUSH        AX 
0139    B8 1D 00                  MOV         AX,offset L$518 
013C    50                        PUSH        AX 
013D    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0142    83 C4 04                  ADD         SP,0x0004 
0145    B8 00 00                  MOV         AX,Interface_DATA2 
0148    50                        PUSH        AX 
0149    B8 39 00                  MOV         AX,offset L$519 
014C    50                        PUSH        AX 
014D    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
0152    83 C4 04                  ADD         SP,0x0004 
0155    BB 51 00                  MOV         BX,offset L$520 
0158    B9 00 00                  MOV         CX,Interface_DATA2 
015B    89 F0                     MOV         AX,SI 
015D    89 FA                     MOV         DX,DI 
015F    0E                        PUSH        CS 
0160    E8 00 00                  CALL        void far AppInterface::SetTitle( char const far * ) 
0163    B8 00 00                  MOV         AX,Interface_DATA2 
0166    50                        PUSH        AX 
0167    B8 5A 00                  MOV         AX,offset L$521 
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
01A7    B8 71 00                  MOV         AX,offset L$522 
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
01C8    B8 8E 00                  MOV         AX,offset L$523 
01CB                          L$1:
01CB    50                        PUSH        AX 
01CC    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
01D1    83 C4 04                  ADD         SP,0x0004 
01D4    E9 CD 3B                  JMP         L$514 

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
02BE    E9 E3 3A                  JMP         L$514 
02C1                          L$6:
02C1    08 00 09 00 0C 00 1B 00 20 00 6D 00 00 0F 20 39 ........ .m... 9
02D1    00 3C 00 3D 00 3F 00 40 00 47 00 48 00 49 00 4B .<.=.?.@.G.H.I.K
02E1    00 4D 00 4F 00 50 00 51                         .M.O.P.Q
02E9    38 11                                           DW	offset L$189
02EB    96 11                                           DW	offset L$194
02ED    5D 11                                           DW	offset L$191
02EF    83 10                                           DW	offset L$175
02F1    E9 10                                           DW	offset L$183
02F3    AA 11                                           DW	offset L$197
02F5    A5 11                                           DW	offset L$196
02F7    D8 10                                           DW	offset L$182
02F9    4D 11                                           DW	offset L$190
02FB    8A 11                                           DW	offset L$193
02FD    75 11                                           DW	offset L$192
02FF    5D 11                                           DW	offset L$191
0301    FB 10                                           DW	offset L$184
0303    97 10                                           DW	offset L$176
0305    D8 10                                           DW	offset L$182
0307    A1 10                                           DW	offset L$178
0309    CB 10                                           DW	offset L$181
030B    0A 11                                           DW	offset L$186
030D    9C 10                                           DW	offset L$177
030F    E9 10                                           DW	offset L$183
0311    61 0F                                           DW	offset L$164

Routine Size: 316 bytes,    Routine Base: Interface_TEXT + 01D7

0313                          void far AppInterface::Update():
0313    53                        PUSH        BX 
0314    51                        PUSH        CX 
0315    56                        PUSH        SI 
0316    57                        PUSH        DI 
0317    55                        PUSH        BP 
0318    89 E5                     MOV         BP,SP 
031A    81 EC D0 00               SUB         SP,0x00d0 
031E    50                        PUSH        AX 
031F    52                        PUSH        DX 
0320    81 ED 80 00               SUB         BP,0x0080 
0324    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
0329    C4 3C                     LES         DI,dword ptr [SI] 
032B    8D 56 4E                  LEA         DX,0x4e[BP] 
032E    16                        PUSH        SS 
032F    52                        PUSH        DX 
0330    8D 56 5E                  LEA         DX,0x5e[BP] 
0333    16                        PUSH        SS 
0334    52                        PUSH        DX 
0335    8C D1                     MOV         CX,SS 
0337    8D 5E 3A                  LEA         BX,0x3a[BP] 
033A    89 F0                     MOV         AX,SI 
033C    8C DA                     MOV         DX,DS 
033E    26 FF 5D 18               CALL        dword ptr ES:0x18[DI] 
0342    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
0345    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
0348    8B 9F 14 02               MOV         BX,word ptr 0x214[BX] 
034C    8B 76 AE                  MOV         SI,word ptr -0x52[BP] 
034F    8E 9C 16 02               MOV         DS,word ptr 0x216[SI] 
0353    80 BF 12 24 00            CMP         byte ptr 0x2412[BX],0x00 
0358    75 04                     JNE         L$7 
035A    B0 01                     MOV         AL,0x01 
035C    EB 02                     JMP         L$8 
035E                          L$7:
035E    30 C0                     XOR         AL,AL 
0360                          L$8:
0360    88 46 7C                  MOV         byte ptr 0x7c[BP],AL 
0363    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
0366    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
0369    80 BF 28 02 00            CMP         byte ptr 0x228[BX],0x00 
036E    74 30                     JE          L$10 
0370    FF 76 3A                  PUSH        word ptr 0x3a[BP] 
0373    8B 4E 4E                  MOV         CX,word ptr 0x4e[BP] 
0376    8B 5E 5E                  MOV         BX,word ptr 0x5e[BP] 
0379    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
037C    8C DA                     MOV         DX,DS 
037E    0E                        PUSH        CS 
037F    E8 00 00                  CALL        void far AppInterface::UpdateContextMenu( int, int, int ) 
0382                          L$9:
0382    8B 46 5E                  MOV         AX,word ptr 0x5e[BP] 
0385    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
0388    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
038B    89 87 22 02               MOV         word ptr 0x222[BX],AX 
038F    8B 46 4E                  MOV         AX,word ptr 0x4e[BP] 
0392    89 87 24 02               MOV         word ptr 0x224[BX],AX 
0396    8B 46 3A                  MOV         AX,word ptr 0x3a[BP] 
0399    89 87 20 02               MOV         word ptr 0x220[BX],AX 
039D    E9 DE 0E                  JMP         L$207 
03A0                          L$10:
03A0    8B 87 1C 02               MOV         AX,word ptr 0x21c[BX] 
03A4    89 46 44                  MOV         word ptr 0x44[BP],AX 
03A7    89 DF                     MOV         DI,BX 
03A9    8B BD 1E 02               MOV         DI,word ptr 0x21e[DI] 
03AD    85 FF                     TEST        DI,DI 
03AF    75 04                     JNE         L$11 
03B1    85 C0                     TEST        AX,AX 
03B3    74 17                     JE          L$12 
03B5                          L$11:
03B5    FF 76 4E                  PUSH        word ptr 0x4e[BP] 
03B8    FF 76 5E                  PUSH        word ptr 0x5e[BP] 
03BB    89 C3                     MOV         BX,AX 
03BD    89 F9                     MOV         CX,DI 
03BF    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
03C2    8C DA                     MOV         DX,DS 
03C4    0E                        PUSH        CS 
03C5    E8 00 00                  CALL        bool far AppInterface::IsOverNode( Node far *, int, int ) 
03C8    84 C0                     TEST        AL,AL 
03CA    74 28                     JE          L$13 
03CC                          L$12:
03CC    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
03CF    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
03D2    8B 97 1C 02               MOV         DX,word ptr 0x21c[BX] 
03D6    8B 87 1E 02               MOV         AX,word ptr 0x21e[BX] 
03DA    85 C0                     TEST        AX,AX 
03DC    75 34                     JNE         L$14 
03DE    85 D2                     TEST        DX,DX 
03E0    75 30                     JNE         L$14 
03E2    8B 46 5E                  MOV         AX,word ptr 0x5e[BP] 
03E5    3B 87 22 02               CMP         AX,word ptr 0x222[BX] 
03E9    75 09                     JNE         L$13 
03EB    8B 46 4E                  MOV         AX,word ptr 0x4e[BP] 
03EE    3B 87 24 02               CMP         AX,word ptr 0x224[BX] 
03F2    74 1E                     JE          L$14 
03F4                          L$13:
03F4    8B 4E 4E                  MOV         CX,word ptr 0x4e[BP] 
03F7    8B 5E 5E                  MOV         BX,word ptr 0x5e[BP] 
03FA    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
03FD    8B 56 AC                  MOV         DX,word ptr -0x54[BP] 
0400    0E                        PUSH        CS 
0401    E8 00 00                  CALL        Node far * far AppInterface::PickNode( int, int ) 
0404    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
0407    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
040A    89 87 1C 02               MOV         word ptr 0x21c[BX],AX 
040E    89 97 1E 02               MOV         word ptr 0x21e[BX],DX 
0412                          L$14:
0412    80 7E 7C 00               CMP         byte ptr 0x7c[BP],0x00 
0416    74 60                     JE          L$15 
0418    F6 46 3A 02               TEST        byte ptr 0x3a[BP],0x02 
041C    74 5A                     JE          L$15 
041E    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
0421    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
0424    F6 87 20 02 02            TEST        byte ptr 0x220[BX],0x02 
0429    75 4D                     JNE         L$15 
042B    8B 9F 54 02               MOV         BX,word ptr 0x254[BX] 
042F    8B 76 AE                  MOV         SI,word ptr -0x52[BP] 
0432    8E 9C 56 02               MOV         DS,word ptr 0x256[SI] 
0436    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
0439    03 47 09                  ADD         AX,word ptr 0x9[BX] 
043C    3B 46 4E                  CMP         AX,word ptr 0x4e[BP] 
043F    7F 37                     JG          L$15 
0441    8B 46 5E                  MOV         AX,word ptr 0x5e[BP] 
0444    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
0447    89 F3                     MOV         BX,SI 
0449    3B 87 04 02               CMP         AX,word ptr 0x204[BX] 
044D    7C 2B                     JL          L$16 
044F    8B 46 4E                  MOV         AX,word ptr 0x4e[BP] 
0452    3B 87 06 02               CMP         AX,word ptr 0x206[BX] 
0456    7C 22                     JL          L$16 
0458    8B 87 04 02               MOV         AX,word ptr 0x204[BX] 
045C    03 87 08 02               ADD         AX,word ptr 0x208[BX] 
0460    3B 46 5E                  CMP         AX,word ptr 0x5e[BP] 
0463    7E 15                     JLE         L$16 
0465    8B 87 06 02               MOV         AX,word ptr 0x206[BX] 
0469    03 87 0A 02               ADD         AX,word ptr 0x20a[BX] 
046D    3B 46 4E                  CMP         AX,word ptr 0x4e[BP] 
0470    7E 08                     JLE         L$16 
0472    C6 46 7E 01               MOV         byte ptr 0x7e[BP],0x01 
0476    EB 06                     JMP         L$17 
0478                          L$15:
0478    EB 4E                     JMP         L$19 
047A                          L$16:
047A    C6 46 7E 00               MOV         byte ptr 0x7e[BP],0x00 
047E                          L$17:
047E    8B 4E 4E                  MOV         CX,word ptr 0x4e[BP] 
0481    8B 5E 5E                  MOV         BX,word ptr 0x5e[BP] 
0484    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
0487    8B 56 AC                  MOV         DX,word ptr -0x54[BP] 
048A    0E                        PUSH        CS 
048B    E8 00 00                  CALL        Node far * far AppInterface::PickNode( int, int ) 
048E    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
0491    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
0494    89 87 1C 02               MOV         word ptr 0x21c[BX],AX 
0498    89 97 1E 02               MOV         word ptr 0x21e[BX],DX 
049C    8A 46 7E                  MOV         AL,byte ptr 0x7e[BP] 
049F    84 C0                     TEST        AL,AL 
04A1    74 02                     JE          L$18 
04A3    B0 01                     MOV         AL,0x01 
04A5                          L$18:
04A5    30 E4                     XOR         AH,AH 
04A7    50                        PUSH        AX 
04A8    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
04AB    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
04AE    FF B7 1E 02               PUSH        word ptr 0x21e[BX] 
04B2    FF B7 1C 02               PUSH        word ptr 0x21c[BX] 
04B6    8B 4E 4E                  MOV         CX,word ptr 0x4e[BP] 
04B9    8B 5E 5E                  MOV         BX,word ptr 0x5e[BP] 
04BC    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
04BF    8C DA                     MOV         DX,DS 
04C1    0E                        PUSH        CS 
04C2    E8 00 00                  CALL        void far AppInterface::OpenContextMenu( int, int, Node far *, bool ) 
04C5    E9 BA FE                  JMP         L$9 
04C8                          L$19:
04C8    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
04CD    8B 04                     MOV         AX,word ptr [SI] 
04CF    89 46 64                  MOV         word ptr 0x64[BP],AX 
04D2    8E 44 02                  MOV         ES,word ptr 0x2[SI] 
04D5    8D 56 60                  LEA         DX,0x60[BP] 
04D8    16                        PUSH        SS 
04D9    52                        PUSH        DX 
04DA    8C D1                     MOV         CX,SS 
04DC    8D 5E 46                  LEA         BX,0x46[BP] 
04DF    89 F0                     MOV         AX,SI 
04E1    8C DA                     MOV         DX,DS 
04E3    8B 76 64                  MOV         SI,word ptr 0x64[BP] 
04E6    26 FF 5C 20               CALL        dword ptr ES:0x20[SI] 
04EA    84 C0                     TEST        AL,AL 
04EC    74 2D                     JE          L$20 
04EE    8B 4E 60                  MOV         CX,word ptr 0x60[BP] 
04F1    8B 5E 46                  MOV         BX,word ptr 0x46[BP] 
04F4    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
04F7    8B 56 AC                  MOV         DX,word ptr -0x54[BP] 
04FA    0E                        PUSH        CS 
04FB    E8 00 00                  CALL        Node far * far AppInterface::PickNode( int, int ) 
04FE    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
0501    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
0504    89 87 1C 02               MOV         word ptr 0x21c[BX],AX 
0508    89 97 1E 02               MOV         word ptr 0x21e[BX],DX 
050C    8B 4E 60                  MOV         CX,word ptr 0x60[BP] 
050F    8B 5E 46                  MOV         BX,word ptr 0x46[BP] 
0512    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
0515    8C DA                     MOV         DX,DS 
0517    0E                        PUSH        CS 
0518    E8 00 00                  CALL        void far AppInterface::HandleClick( int, int ) 
051B                          L$20:
051B    F6 46 3A 01               TEST        byte ptr 0x3a[BP],0x01 
051F    74 2F                     JE          L$22 
0521    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
0524    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
0527    F6 87 20 02 01            TEST        byte ptr 0x220[BX],0x01 
052C    74 22                     JE          L$22 
052E    8B 46 5E                  MOV         AX,word ptr 0x5e[BP] 
0531    3B 87 22 02               CMP         AX,word ptr 0x222[BX] 
0535    75 09                     JNE         L$21 
0537    8B 46 4E                  MOV         AX,word ptr 0x4e[BP] 
053A    3B 87 24 02               CMP         AX,word ptr 0x224[BX] 
053E    74 10                     JE          L$22 
0540                          L$21:
0540    8B 4E 4E                  MOV         CX,word ptr 0x4e[BP] 
0543    8B 5E 5E                  MOV         BX,word ptr 0x5e[BP] 
0546    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
0549    8B 56 AC                  MOV         DX,word ptr -0x54[BP] 
054C    0E                        PUSH        CS 
054D    E8 00 00                  CALL        void far AppInterface::HandleDrag( int, int ) 
0550                          L$22:
0550    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
0555    8B 04                     MOV         AX,word ptr [SI] 
0557    89 46 64                  MOV         word ptr 0x64[BP],AX 
055A    8E 44 02                  MOV         ES,word ptr 0x2[SI] 
055D    8D 56 60                  LEA         DX,0x60[BP] 
0560    16                        PUSH        SS 
0561    52                        PUSH        DX 
0562    8C D1                     MOV         CX,SS 
0564    8D 5E 46                  LEA         BX,0x46[BP] 
0567    89 F0                     MOV         AX,SI 
0569    8C DA                     MOV         DX,DS 
056B    8B 76 64                  MOV         SI,word ptr 0x64[BP] 
056E    26 FF 5C 24               CALL        dword ptr ES:0x24[SI] 
0572    84 C0                     TEST        AL,AL 
0574    74 10                     JE          L$23 
0576    8B 4E 60                  MOV         CX,word ptr 0x60[BP] 
0579    8B 5E 46                  MOV         BX,word ptr 0x46[BP] 
057C    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
057F    8B 56 AC                  MOV         DX,word ptr -0x54[BP] 
0582    0E                        PUSH        CS 
0583    E8 00 00                  CALL        void far AppInterface::HandleRelease( int, int ) 
0586                          L$23:
0586    8B 46 5E                  MOV         AX,word ptr 0x5e[BP] 
0589    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
058C    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
058F    89 87 22 02               MOV         word ptr 0x222[BX],AX 
0593    8B 46 4E                  MOV         AX,word ptr 0x4e[BP] 
0596    89 87 24 02               MOV         word ptr 0x224[BX],AX 
059A    8B 46 3A                  MOV         AX,word ptr 0x3a[BP] 
059D    89 87 20 02               MOV         word ptr 0x220[BX],AX 
05A1    8B 87 1C 02               MOV         AX,word ptr 0x21c[BX] 
05A5    8B 97 1E 02               MOV         DX,word ptr 0x21e[BX] 
05A9    39 FA                     CMP         DX,DI 
05AB    75 05                     JNE         L$24 
05AD    3B 46 44                  CMP         AX,word ptr 0x44[BP] 
05B0    74 0F                     JE          L$25 
05B2                          L$24:
05B2    C6 46 7A 00               MOV         byte ptr 0x7a[BP],0x00 
05B6    85 D2                     TEST        DX,DX 
05B8    75 0A                     JNE         L$26 
05BA    85 C0                     TEST        AX,AX 
05BC    75 06                     JNE         L$26 
05BE    E9 5D 09                  JMP         L$158 
05C1                          L$25:
05C1    E9 7E 09                  JMP         L$161 
05C4                          L$26:
05C4    89 C3                     MOV         BX,AX 
05C6    8B 76 AE                  MOV         SI,word ptr -0x52[BP] 
05C9    8E 9C 1E 02               MOV         DS,word ptr 0x21e[SI] 
05CD    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
05D0    24 7F                     AND         AL,0x7f 
05D2    34 C0                     XOR         AL,0xc0 
05D4    04 40                     ADD         AL,0x40 
05D6    3C 09                     CMP         AL,0x09 
05D8    74 0B                     JE          L$27 
05DA    3C 06                     CMP         AL,0x06 
05DC    74 0D                     JE          L$29 
05DE    3C 03                     CMP         AL,0x03 
05E0    74 06                     JE          L$28 
05E2    E9 2E 09                  JMP         L$157 
05E5                          L$27:
05E5    E9 FB 08                  JMP         L$154 
05E8                          L$28:
05E8    E9 04 09                  JMP         L$155 
05EB                          L$29:
05EB    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
05F0    C4 3C                     LES         DI,dword ptr [SI] 
05F2    BB 01 00                  MOV         BX,0x0001 
05F5    89 F0                     MOV         AX,SI 
05F7    8C DA                     MOV         DX,DS 
05F9    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
05FD    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
0600    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
0603    8B BF 1C 02               MOV         DI,word ptr 0x21c[BX] 
0607    89 DE                     MOV         SI,BX 
0609    8B B4 1E 02               MOV         SI,word ptr 0x21e[SI] 
060D    83 C7 14                  ADD         DI,0x0014 
0610    B8 0E 00                  MOV         AX,0x000e 
0613    50                        PUSH        AX 
0614    BB AA 00                  MOV         BX,offset L$524 
0617    B9 00 00                  MOV         CX,Interface_DATA2 
061A    89 F8                     MOV         AX,DI 
061C    89 F2                     MOV         DX,SI 
061E    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0623    85 D2                     TEST        DX,DX 
0625    75 07                     JNE         L$30 
0627    85 C0                     TEST        AX,AX 
0629    75 03                     JNE         L$30 
062B    E9 01 09                  JMP         L$160 
062E                          L$30:
062E    B8 01 00                  MOV         AX,0x0001 
0631    50                        PUSH        AX 
0632    B8 0E 00                  MOV         AX,0x000e 
0635    50                        PUSH        AX 
0636    BB AA 00                  MOV         BX,offset L$524 
0639    B9 00 00                  MOV         CX,Interface_DATA2 
063C    89 F8                     MOV         AX,DI 
063E    89 F2                     MOV         DX,SI 
0640    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
0645    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
0648    8B 76 AE                  MOV         SI,word ptr -0x52[BP] 
064B    C5 BC 14 02               LDS         DI,dword ptr 0x214[SI] 
064F    83 C7 42                  ADD         DI,0x0042 
0652    8C 5E 66                  MOV         word ptr 0x66[BP],DS 
0655    89 C6                     MOV         SI,AX 
0657    89 56 48                  MOV         word ptr 0x48[BP],DX 
065A    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
0660    75 0C                     JNE         L$31 
0662    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
0668    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
066E                          L$31:
066E    BB C5 00                  MOV         BX,offset L$525 
0671    B9 00 00                  MOV         CX,Interface_DATA2 
0674    89 F0                     MOV         AX,SI 
0676    8B 56 48                  MOV         DX,word ptr 0x48[BP] 
0679    9A 00 00 00 00            CALL        strstr_ 
067E    89 C1                     MOV         CX,AX 
0680    85 D2                     TEST        DX,DX 
0682    75 04                     JNE         L$32 
0684    85 C0                     TEST        AX,AX 
0686    74 64                     JE          L$39 
0688                          L$32:
0688    BB 3F 00                  MOV         BX,0x003f 
068B    89 F0                     MOV         AX,SI 
068D    8B 56 48                  MOV         DX,word ptr 0x48[BP] 
0690    9A 00 00 00 00            CALL        strchr_ 
0695    85 D2                     TEST        DX,DX 
0697    75 04                     JNE         L$33 
0699    85 C0                     TEST        AX,AX 
069B    74 04                     JE          L$34 
069D                          L$33:
069D    39 C1                     CMP         CX,AX 
069F    73 4B                     JAE         L$39 
06A1                          L$34:
06A1    89 F3                     MOV         BX,SI 
06A3    8B 4E 48                  MOV         CX,word ptr 0x48[BP] 
06A6    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
06A9    8C D2                     MOV         DX,SS 
06AB    9A 00 00 00 00            CALL        strcpy_ 
06B0    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
06B3    16                        PUSH        SS 
06B4    1F                        POP         DS 
06B5    EB 01                     JMP         L$36 
06B7                          L$35:
06B7    43                        INC         BX 
06B8                          L$36:
06B8    8A 07                     MOV         AL,byte ptr [BX] 
06BA    84 C0                     TEST        AL,AL 
06BC    74 09                     JE          L$37 
06BE    3C 5C                     CMP         AL,0x5c 
06C0    75 F5                     JNE         L$35 
06C2    C6 07 2F                  MOV         byte ptr [BX],0x2f 
06C5    EB F0                     JMP         L$35 
06C7                          L$37:
06C7    BB C9 00                  MOV         BX,offset L$526 
06CA    B9 00 00                  MOV         CX,Interface_DATA2 
06CD    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
06D0    8C D2                     MOV         DX,SS 
06D2    9A 00 00 00 00            CALL        strstr_ 
06D7    85 D2                     TEST        DX,DX 
06D9    75 04                     JNE         L$38 
06DB    85 C0                     TEST        AX,AX 
06DD    74 10                     JE          L$40 
06DF                          L$38:
06DF    89 C3                     MOV         BX,AX 
06E1    43                        INC         BX 
06E2    43                        INC         BX 
06E3    89 D1                     MOV         CX,DX 
06E5    9A 00 00 00 00            CALL        strcpy_ 
06EA    EB DB                     JMP         L$37 
06EC                          L$39:
06EC    E9 54 01                  JMP         L$58 
06EF                          L$40:
06EF    BB CD 00                  MOV         BX,offset L$527 
06F2    B9 00 00                  MOV         CX,Interface_DATA2 
06F5    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
06F8    8C D2                     MOV         DX,SS 
06FA    9A 00 00 00 00            CALL        strstr_ 
06FF    89 46 6A                  MOV         word ptr 0x6a[BP],AX 
0702    89 D7                     MOV         DI,DX 
0704    BB D2 00                  MOV         BX,offset L$528 
0707    B9 00 00                  MOV         CX,Interface_DATA2 
070A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
070D    8C D2                     MOV         DX,SS 
070F    9A 00 00 00 00            CALL        strstr_ 
0714    89 C6                     MOV         SI,AX 
0716    89 46 6C                  MOV         word ptr 0x6c[BP],AX 
0719    85 D2                     TEST        DX,DX 
071B    75 04                     JNE         L$41 
071D    85 C0                     TEST        AX,AX 
071F    74 06                     JE          L$42 
0721                          L$41:
0721    83 C6 03                  ADD         SI,0x0003 
0724    89 76 6C                  MOV         word ptr 0x6c[BP],SI 
0727                          L$42:
0727    85 FF                     TEST        DI,DI 
0729    75 06                     JNE         L$43 
072B    83 7E 6A 00               CMP         word ptr 0x6a[BP],0x0000 
072F    74 24                     JE          L$45 
0731                          L$43:
0731    8B 46 6A                  MOV         AX,word ptr 0x6a[BP] 
0734    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0737    76 1C                     JBE         L$45 
0739    89 7E 4C                  MOV         word ptr 0x4c[BP],DI 
073C    89 C6                     MOV         SI,AX 
073E    4E                        DEC         SI 
073F    8E 5E 4C                  MOV         DS,word ptr 0x4c[BP] 
0742                          L$44:
0742    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0746    76 0F                     JBE         L$46 
0748    80 3C 2F                  CMP         byte ptr [SI],0x2f 
074B    74 0A                     JE          L$46 
074D    3B 76 6C                  CMP         SI,word ptr 0x6c[BP] 
0750    76 05                     JBE         L$46 
0752    4E                        DEC         SI 
0753    EB ED                     JMP         L$44 
0755                          L$45:
0755    EB 6A                     JMP         L$50 
0757                          L$46:
0757    8E 5E 4C                  MOV         DS,word ptr 0x4c[BP] 
075A    80 3C 2F                  CMP         byte ptr [SI],0x2f 
075D    75 06                     JNE         L$47 
075F    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0763    77 33                     JA          L$49 
0765                          L$47:
0765    85 FF                     TEST        DI,DI 
0767    75 06                     JNE         L$48 
0769    83 7E 6A 00               CMP         word ptr 0x6a[BP],0x0000 
076D    74 52                     JE          L$50 
076F                          L$48:
076F    8B 5E 6A                  MOV         BX,word ptr 0x6a[BP] 
0772    83 C3 03                  ADD         BX,0x0003 
0775    89 F9                     MOV         CX,DI 
0777    8B 46 6A                  MOV         AX,word ptr 0x6a[BP] 
077A    89 FA                     MOV         DX,DI 
077C    9A 00 00 00 00            CALL        strcpy_ 
0781    BB DB 00                  MOV         BX,offset L$530 
0784    B9 00 00                  MOV         CX,Interface_DATA2 
0787    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
078A    8C D2                     MOV         DX,SS 
078C    9A 00 00 00 00            CALL        strstr_ 
0791    89 46 6A                  MOV         word ptr 0x6a[BP],AX 
0794    89 D7                     MOV         DI,DX 
0796    EB CD                     JMP         L$47 
0798                          L$49:
0798    8B 5E 6A                  MOV         BX,word ptr 0x6a[BP] 
079B    83 C3 03                  ADD         BX,0x0003 
079E    89 F9                     MOV         CX,DI 
07A0    89 F0                     MOV         AX,SI 
07A2    8C DA                     MOV         DX,DS 
07A4    9A 00 00 00 00            CALL        strcpy_ 
07A9    BB D6 00                  MOV         BX,offset L$529 
07AC    B9 00 00                  MOV         CX,Interface_DATA2 
07AF    89 F0                     MOV         AX,SI 
07B1    8B 56 4C                  MOV         DX,word ptr 0x4c[BP] 
07B4    9A 00 00 00 00            CALL        strstr_ 
07B9    89 46 6A                  MOV         word ptr 0x6a[BP],AX 
07BC    89 D7                     MOV         DI,DX 
07BE    E9 66 FF                  JMP         L$42 
07C1                          L$50:
07C1    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
07C4    8C 56 6E                  MOV         word ptr 0x6e[BP],SS 
07C7    16                        PUSH        SS 
07C8    07                        POP         ES 
07C9    EB 01                     JMP         L$52 
07CB                          L$51:
07CB    43                        INC         BX 
07CC                          L$52:
07CC    8E 5E 6E                  MOV         DS,word ptr 0x6e[BP] 
07CF    80 3F 00                  CMP         byte ptr [BX],0x00 
07D2    74 4B                     JE          L$56 
07D4    89 D9                     MOV         CX,BX 
07D6    8C D8                     MOV         AX,DS 
07D8    8C 5E 76                  MOV         word ptr 0x76[BP],DS 
07DB    8D 7E 32                  LEA         DI,0x32[BP] 
07DE    16                        PUSH        SS 
07DF    1F                        POP         DS 
07E0    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
07E3    A5                        MOVSW       
07E4    A5                        MOVSW       
07E5    A4                        MOVSB       
07E6    8E D8                     MOV         DS,AX 
07E8    80 3F 26                  CMP         byte ptr [BX],0x26 
07EB    75 DE                     JNE         L$51 
07ED    31 F6                     XOR         SI,SI 
07EF    8E 5E 76                  MOV         DS,word ptr 0x76[BP] 
07F2    EB 0F                     JMP         L$55 
07F4                          L$53:
07F4    30 E4                     XOR         AH,AH 
07F6    89 C2                     MOV         DX,AX 
07F8                          L$54:
07F8    3A 52 32                  CMP         DL,byte ptr 0x32[BP+SI] 
07FB    75 CE                     JNE         L$51 
07FD    46                        INC         SI 
07FE    83 FE 04                  CMP         SI,0x0004 
0801    7D 1F                     JGE         L$57 
0803                          L$55:
0803    89 CF                     MOV         DI,CX 
0805    01 F7                     ADD         DI,SI 
0807    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
080A    84 C0                     TEST        AL,AL 
080C    74 BD                     JE          L$51 
080E    3C 41                     CMP         AL,0x41 
0810    72 E2                     JB          L$53 
0812    3C 5A                     CMP         AL,0x5a 
0814    77 DE                     JA          L$53 
0816    30 E4                     XOR         AH,AH 
0818    89 C2                     MOV         DX,AX 
081A    83 C2 20                  ADD         DX,0x0020 
081D    EB D9                     JMP         L$54 
081F                          L$56:
081F    E9 AC 06                  JMP         L$153 
0822                          L$57:
0822    8D 77 05                  LEA         SI,0x5[BX] 
0825    89 F0                     MOV         AX,SI 
0827    8B 56 6E                  MOV         DX,word ptr 0x6e[BP] 
082A    9A 00 00 00 00            CALL        strlen_ 
082F    40                        INC         AX 
0830    50                        PUSH        AX 
0831    8D 47 01                  LEA         AX,0x1[BX] 
0834    89 F3                     MOV         BX,SI 
0836    8B 4E 6E                  MOV         CX,word ptr 0x6e[BP] 
0839    89 CA                     MOV         DX,CX 
083B    9A 00 00 00 00            CALL        memmove_ 
0840    E9 7E FF                  JMP         L$50 
0843                          L$58:
0843    BB E0 00                  MOV         BX,offset L$531 
0846    B9 00 00                  MOV         CX,Interface_DATA2 
0849    89 F0                     MOV         AX,SI 
084B    8B 56 48                  MOV         DX,word ptr 0x48[BP] 
084E    9A 00 00 00 00            CALL        strstr_ 
0853    3B 56 48                  CMP         DX,word ptr 0x48[BP] 
0856    75 5F                     JNE         L$63 
0858    39 F0                     CMP         AX,SI 
085A    75 5B                     JNE         L$63 
085C    BB E3 00                  MOV         BX,offset L$532 
085F    B9 00 00                  MOV         CX,Interface_DATA2 
0862    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0865    8C D2                     MOV         DX,SS 
0867    9A 00 00 00 00            CALL        strcpy_ 
086C    89 F3                     MOV         BX,SI 
086E    8B 4E 48                  MOV         CX,word ptr 0x48[BP] 
0871    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
0874    8C D2                     MOV         DX,SS 
0876    9A 00 00 00 00            CALL        strcpy_ 
087B    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
087E    16                        PUSH        SS 
087F    1F                        POP         DS 
0880    EB 01                     JMP         L$60 
0882                          L$59:
0882    43                        INC         BX 
0883                          L$60:
0883    8A 07                     MOV         AL,byte ptr [BX] 
0885    84 C0                     TEST        AL,AL 
0887    74 09                     JE          L$61 
0889    3C 5C                     CMP         AL,0x5c 
088B    75 F5                     JNE         L$59 
088D    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0890    EB F0                     JMP         L$59 
0892                          L$61:
0892    BB C9 00                  MOV         BX,offset L$526 
0895    B9 00 00                  MOV         CX,Interface_DATA2 
0898    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
089B    8C D2                     MOV         DX,SS 
089D    9A 00 00 00 00            CALL        strstr_ 
08A2    85 D2                     TEST        DX,DX 
08A4    75 04                     JNE         L$62 
08A6    85 C0                     TEST        AX,AX 
08A8    74 10                     JE          L$64 
08AA                          L$62:
08AA    89 C3                     MOV         BX,AX 
08AC    43                        INC         BX 
08AD    43                        INC         BX 
08AE    89 D1                     MOV         CX,DX 
08B0    9A 00 00 00 00            CALL        strcpy_ 
08B5    EB DB                     JMP         L$61 
08B7                          L$63:
08B7    E9 51 01                  JMP         L$82 
08BA                          L$64:
08BA    BB CD 00                  MOV         BX,offset L$527 
08BD    B9 00 00                  MOV         CX,Interface_DATA2 
08C0    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
08C3    8C D2                     MOV         DX,SS 
08C5    9A 00 00 00 00            CALL        strstr_ 
08CA    89 46 5A                  MOV         word ptr 0x5a[BP],AX 
08CD    89 D7                     MOV         DI,DX 
08CF    BB D2 00                  MOV         BX,offset L$528 
08D2    B9 00 00                  MOV         CX,Interface_DATA2 
08D5    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
08D8    8C D2                     MOV         DX,SS 
08DA    9A 00 00 00 00            CALL        strstr_ 
08DF    89 C6                     MOV         SI,AX 
08E1    89 46 40                  MOV         word ptr 0x40[BP],AX 
08E4    85 D2                     TEST        DX,DX 
08E6    75 04                     JNE         L$65 
08E8    85 C0                     TEST        AX,AX 
08EA    74 06                     JE          L$66 
08EC                          L$65:
08EC    83 C6 03                  ADD         SI,0x0003 
08EF    89 76 40                  MOV         word ptr 0x40[BP],SI 
08F2                          L$66:
08F2    85 FF                     TEST        DI,DI 
08F4    75 06                     JNE         L$67 
08F6    83 7E 5A 00               CMP         word ptr 0x5a[BP],0x0000 
08FA    74 24                     JE          L$69 
08FC                          L$67:
08FC    8B 46 5A                  MOV         AX,word ptr 0x5a[BP] 
08FF    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0902    76 1C                     JBE         L$69 
0904    89 7E 70                  MOV         word ptr 0x70[BP],DI 
0907    89 C6                     MOV         SI,AX 
0909    4E                        DEC         SI 
090A    8E 5E 70                  MOV         DS,word ptr 0x70[BP] 
090D                          L$68:
090D    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0911    76 0F                     JBE         L$70 
0913    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0916    74 0A                     JE          L$70 
0918    3B 76 40                  CMP         SI,word ptr 0x40[BP] 
091B    76 05                     JBE         L$70 
091D    4E                        DEC         SI 
091E    EB ED                     JMP         L$68 
0920                          L$69:
0920    EB 6A                     JMP         L$74 
0922                          L$70:
0922    8E 5E 70                  MOV         DS,word ptr 0x70[BP] 
0925    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0928    75 06                     JNE         L$71 
092A    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
092E    77 33                     JA          L$73 
0930                          L$71:
0930    85 FF                     TEST        DI,DI 
0932    75 06                     JNE         L$72 
0934    83 7E 5A 00               CMP         word ptr 0x5a[BP],0x0000 
0938    74 52                     JE          L$74 
093A                          L$72:
093A    8B 5E 5A                  MOV         BX,word ptr 0x5a[BP] 
093D    83 C3 03                  ADD         BX,0x0003 
0940    89 F9                     MOV         CX,DI 
0942    8B 46 5A                  MOV         AX,word ptr 0x5a[BP] 
0945    89 FA                     MOV         DX,DI 
0947    9A 00 00 00 00            CALL        strcpy_ 
094C    BB DB 00                  MOV         BX,offset L$530 
094F    B9 00 00                  MOV         CX,Interface_DATA2 
0952    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0955    8C D2                     MOV         DX,SS 
0957    9A 00 00 00 00            CALL        strstr_ 
095C    89 46 5A                  MOV         word ptr 0x5a[BP],AX 
095F    89 D7                     MOV         DI,DX 
0961    EB CD                     JMP         L$71 
0963                          L$73:
0963    8B 5E 5A                  MOV         BX,word ptr 0x5a[BP] 
0966    83 C3 03                  ADD         BX,0x0003 
0969    89 F9                     MOV         CX,DI 
096B    89 F0                     MOV         AX,SI 
096D    8C DA                     MOV         DX,DS 
096F    9A 00 00 00 00            CALL        strcpy_ 
0974    BB D6 00                  MOV         BX,offset L$529 
0977    B9 00 00                  MOV         CX,Interface_DATA2 
097A    89 F0                     MOV         AX,SI 
097C    8B 56 70                  MOV         DX,word ptr 0x70[BP] 
097F    9A 00 00 00 00            CALL        strstr_ 
0984    89 46 5A                  MOV         word ptr 0x5a[BP],AX 
0987    89 D7                     MOV         DI,DX 
0989    E9 66 FF                  JMP         L$66 
098C                          L$74:
098C    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
098F    8C 56 62                  MOV         word ptr 0x62[BP],SS 
0992    16                        PUSH        SS 
0993    07                        POP         ES 
0994    EB 01                     JMP         L$76 
0996                          L$75:
0996    43                        INC         BX 
0997                          L$76:
0997    8E 5E 62                  MOV         DS,word ptr 0x62[BP] 
099A    80 3F 00                  CMP         byte ptr [BX],0x00 
099D    74 49                     JE          L$80 
099F    89 5E 74                  MOV         word ptr 0x74[BP],BX 
09A2    8C D9                     MOV         CX,DS 
09A4    8D 7E 2C                  LEA         DI,0x2c[BP] 
09A7    16                        PUSH        SS 
09A8    1F                        POP         DS 
09A9    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
09AC    A5                        MOVSW       
09AD    A5                        MOVSW       
09AE    A4                        MOVSB       
09AF    8E D9                     MOV         DS,CX 
09B1    80 3F 26                  CMP         byte ptr [BX],0x26 
09B4    75 E0                     JNE         L$75 
09B6    31 F6                     XOR         SI,SI 
09B8    8E D9                     MOV         DS,CX 
09BA    EB 0F                     JMP         L$79 
09BC                          L$77:
09BC    30 E4                     XOR         AH,AH 
09BE    89 C2                     MOV         DX,AX 
09C0                          L$78:
09C0    3A 52 2C                  CMP         DL,byte ptr 0x2c[BP+SI] 
09C3    75 D1                     JNE         L$75 
09C5    46                        INC         SI 
09C6    83 FE 04                  CMP         SI,0x0004 
09C9    7D 20                     JGE         L$81 
09CB                          L$79:
09CB    8B 7E 74                  MOV         DI,word ptr 0x74[BP] 
09CE    01 F7                     ADD         DI,SI 
09D0    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
09D3    84 C0                     TEST        AL,AL 
09D5    74 BF                     JE          L$75 
09D7    3C 41                     CMP         AL,0x41 
09D9    72 E1                     JB          L$77 
09DB    3C 5A                     CMP         AL,0x5a 
09DD    77 DD                     JA          L$77 
09DF    30 E4                     XOR         AH,AH 
09E1    89 C2                     MOV         DX,AX 
09E3    83 C2 20                  ADD         DX,0x0020 
09E6    EB D8                     JMP         L$78 
09E8                          L$80:
09E8    E9 E3 04                  JMP         L$153 
09EB                          L$81:
09EB    8D 77 05                  LEA         SI,0x5[BX] 
09EE    89 F0                     MOV         AX,SI 
09F0    8B 56 62                  MOV         DX,word ptr 0x62[BP] 
09F3    9A 00 00 00 00            CALL        strlen_ 
09F8    40                        INC         AX 
09F9    50                        PUSH        AX 
09FA    8D 47 01                  LEA         AX,0x1[BX] 
09FD    89 F3                     MOV         BX,SI 
09FF    8B 4E 62                  MOV         CX,word ptr 0x62[BP] 
0A02    89 CA                     MOV         DX,CX 
0A04    9A 00 00 00 00            CALL        memmove_ 
0A09    EB 81                     JMP         L$74 
0A0B                          L$82:
0A0B    8E 5E 48                  MOV         DS,word ptr 0x48[BP] 
0A0E    80 3C 23                  CMP         byte ptr [SI],0x23 
0A11    75 5B                     JNE         L$87 
0A13    89 FB                     MOV         BX,DI 
0A15    8B 4E 66                  MOV         CX,word ptr 0x66[BP] 
0A18    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A1B    8C D2                     MOV         DX,SS 
0A1D    9A 00 00 00 00            CALL        strcpy_ 
0A22    BB 23 00                  MOV         BX,0x0023 
0A25    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A28    8C D2                     MOV         DX,SS 
0A2A    9A 00 00 00 00            CALL        strchr_ 
0A2F    89 C3                     MOV         BX,AX 
0A31    85 D2                     TEST        DX,DX 
0A33    75 04                     JNE         L$83 
0A35    85 C0                     TEST        AX,AX 
0A37    74 05                     JE          L$84 
0A39                          L$83:
0A39    8E DA                     MOV         DS,DX 
0A3B    C6 07 00                  MOV         byte ptr [BX],0x00 
0A3E                          L$84:
0A3E    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A41    8C D2                     MOV         DX,SS 
0A43    9A 00 00 00 00            CALL        strlen_ 
0A48    8C D2                     MOV         DX,SS 
0A4A    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A4D    89 F3                     MOV         BX,SI 
0A4F    8B 4E 48                  MOV         CX,word ptr 0x48[BP] 
0A52    9A 00 00 00 00            CALL        strcpy_ 
0A57    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A5A    16                        PUSH        SS 
0A5B    1F                        POP         DS 
0A5C    EB 01                     JMP         L$86 
0A5E                          L$85:
0A5E    43                        INC         BX 
0A5F                          L$86:
0A5F    8A 07                     MOV         AL,byte ptr [BX] 
0A61    84 C0                     TEST        AL,AL 
0A63    74 0C                     JE          L$88 
0A65    3C 5C                     CMP         AL,0x5c 
0A67    75 F5                     JNE         L$85 
0A69    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0A6C    EB F0                     JMP         L$85 
0A6E                          L$87:
0A6E    E9 79 01                  JMP         L$108 
0A71                          L$88:
0A71    BB C9 00                  MOV         BX,offset L$526 
0A74    B9 00 00                  MOV         CX,Interface_DATA2 
0A77    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A7A    8C D2                     MOV         DX,SS 
0A7C    9A 00 00 00 00            CALL        strstr_ 
0A81    85 D2                     TEST        DX,DX 
0A83    75 04                     JNE         L$89 
0A85    85 C0                     TEST        AX,AX 
0A87    74 0D                     JE          L$90 
0A89                          L$89:
0A89    89 C3                     MOV         BX,AX 
0A8B    43                        INC         BX 
0A8C    43                        INC         BX 
0A8D    89 D1                     MOV         CX,DX 
0A8F    9A 00 00 00 00            CALL        strcpy_ 
0A94    EB DB                     JMP         L$88 
0A96                          L$90:
0A96    BB CD 00                  MOV         BX,offset L$527 
0A99    B9 00 00                  MOV         CX,Interface_DATA2 
0A9C    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0A9F    8C D2                     MOV         DX,SS 
0AA1    9A 00 00 00 00            CALL        strstr_ 
0AA6    89 46 52                  MOV         word ptr 0x52[BP],AX 
0AA9    89 D7                     MOV         DI,DX 
0AAB    BB D2 00                  MOV         BX,offset L$528 
0AAE    B9 00 00                  MOV         CX,Interface_DATA2 
0AB1    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0AB4    8C D2                     MOV         DX,SS 
0AB6    9A 00 00 00 00            CALL        strstr_ 
0ABB    89 C3                     MOV         BX,AX 
0ABD    89 46 3E                  MOV         word ptr 0x3e[BP],AX 
0AC0    85 D2                     TEST        DX,DX 
0AC2    75 04                     JNE         L$91 
0AC4    85 C0                     TEST        AX,AX 
0AC6    74 06                     JE          L$92 
0AC8                          L$91:
0AC8    83 C3 03                  ADD         BX,0x0003 
0ACB    89 5E 3E                  MOV         word ptr 0x3e[BP],BX 
0ACE                          L$92:
0ACE    85 FF                     TEST        DI,DI 
0AD0    75 06                     JNE         L$93 
0AD2    83 7E 52 00               CMP         word ptr 0x52[BP],0x0000 
0AD6    74 24                     JE          L$95 
0AD8                          L$93:
0AD8    8B 46 52                  MOV         AX,word ptr 0x52[BP] 
0ADB    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0ADE    76 1C                     JBE         L$95 
0AE0    89 7E 38                  MOV         word ptr 0x38[BP],DI 
0AE3    89 C6                     MOV         SI,AX 
0AE5    4E                        DEC         SI 
0AE6    8E 5E 38                  MOV         DS,word ptr 0x38[BP] 
0AE9                          L$94:
0AE9    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0AED    76 0F                     JBE         L$96 
0AEF    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0AF2    74 0A                     JE          L$96 
0AF4    3B 76 3E                  CMP         SI,word ptr 0x3e[BP] 
0AF7    76 05                     JBE         L$96 
0AF9    4E                        DEC         SI 
0AFA    EB ED                     JMP         L$94 
0AFC                          L$95:
0AFC    EB 6A                     JMP         L$100 
0AFE                          L$96:
0AFE    8E 5E 38                  MOV         DS,word ptr 0x38[BP] 
0B01    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0B04    75 06                     JNE         L$97 
0B06    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B0A    77 33                     JA          L$99 
0B0C                          L$97:
0B0C    85 FF                     TEST        DI,DI 
0B0E    75 06                     JNE         L$98 
0B10    83 7E 52 00               CMP         word ptr 0x52[BP],0x0000 
0B14    74 52                     JE          L$100 
0B16                          L$98:
0B16    8B 5E 52                  MOV         BX,word ptr 0x52[BP] 
0B19    83 C3 03                  ADD         BX,0x0003 
0B1C    89 F9                     MOV         CX,DI 
0B1E    8B 46 52                  MOV         AX,word ptr 0x52[BP] 
0B21    89 FA                     MOV         DX,DI 
0B23    9A 00 00 00 00            CALL        strcpy_ 
0B28    BB DB 00                  MOV         BX,offset L$530 
0B2B    B9 00 00                  MOV         CX,Interface_DATA2 
0B2E    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B31    8C D2                     MOV         DX,SS 
0B33    9A 00 00 00 00            CALL        strstr_ 
0B38    89 46 52                  MOV         word ptr 0x52[BP],AX 
0B3B    89 D7                     MOV         DI,DX 
0B3D    EB CD                     JMP         L$97 
0B3F                          L$99:
0B3F    8B 5E 52                  MOV         BX,word ptr 0x52[BP] 
0B42    83 C3 03                  ADD         BX,0x0003 
0B45    89 F9                     MOV         CX,DI 
0B47    89 F0                     MOV         AX,SI 
0B49    8C DA                     MOV         DX,DS 
0B4B    9A 00 00 00 00            CALL        strcpy_ 
0B50    BB D6 00                  MOV         BX,offset L$529 
0B53    B9 00 00                  MOV         CX,Interface_DATA2 
0B56    89 F0                     MOV         AX,SI 
0B58    8B 56 38                  MOV         DX,word ptr 0x38[BP] 
0B5B    9A 00 00 00 00            CALL        strstr_ 
0B60    89 46 52                  MOV         word ptr 0x52[BP],AX 
0B63    89 D7                     MOV         DI,DX 
0B65    E9 66 FF                  JMP         L$92 
0B68                          L$100:
0B68    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0B6B    8C 56 3C                  MOV         word ptr 0x3c[BP],SS 
0B6E    16                        PUSH        SS 
0B6F    07                        POP         ES 
0B70    EB 01                     JMP         L$102 
0B72                          L$101:
0B72    43                        INC         BX 
0B73                          L$102:
0B73    8E 5E 3C                  MOV         DS,word ptr 0x3c[BP] 
0B76    80 3F 00                  CMP         byte ptr [BX],0x00 
0B79    74 4B                     JE          L$106 
0B7B    89 D9                     MOV         CX,BX 
0B7D    8C D8                     MOV         AX,DS 
0B7F    8C 5E 78                  MOV         word ptr 0x78[BP],DS 
0B82    8D 7E 26                  LEA         DI,0x26[BP] 
0B85    16                        PUSH        SS 
0B86    1F                        POP         DS 
0B87    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
0B8A    A5                        MOVSW       
0B8B    A5                        MOVSW       
0B8C    A4                        MOVSB       
0B8D    8E D8                     MOV         DS,AX 
0B8F    80 3F 26                  CMP         byte ptr [BX],0x26 
0B92    75 DE                     JNE         L$101 
0B94    31 F6                     XOR         SI,SI 
0B96    8E 5E 78                  MOV         DS,word ptr 0x78[BP] 
0B99    EB 0F                     JMP         L$105 
0B9B                          L$103:
0B9B    30 E4                     XOR         AH,AH 
0B9D    89 C2                     MOV         DX,AX 
0B9F                          L$104:
0B9F    3A 52 26                  CMP         DL,byte ptr 0x26[BP+SI] 
0BA2    75 CE                     JNE         L$101 
0BA4    46                        INC         SI 
0BA5    83 FE 04                  CMP         SI,0x0004 
0BA8    7D 1F                     JGE         L$107 
0BAA                          L$105:
0BAA    89 CF                     MOV         DI,CX 
0BAC    01 F7                     ADD         DI,SI 
0BAE    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
0BB1    84 C0                     TEST        AL,AL 
0BB3    74 BD                     JE          L$101 
0BB5    3C 41                     CMP         AL,0x41 
0BB7    72 E2                     JB          L$103 
0BB9    3C 5A                     CMP         AL,0x5a 
0BBB    77 DE                     JA          L$103 
0BBD    30 E4                     XOR         AH,AH 
0BBF    89 C2                     MOV         DX,AX 
0BC1    83 C2 20                  ADD         DX,0x0020 
0BC4    EB D9                     JMP         L$104 
0BC6                          L$106:
0BC6    E9 05 03                  JMP         L$153 
0BC9                          L$107:
0BC9    8D 77 05                  LEA         SI,0x5[BX] 
0BCC    89 F0                     MOV         AX,SI 
0BCE    8B 56 3C                  MOV         DX,word ptr 0x3c[BP] 
0BD1    9A 00 00 00 00            CALL        strlen_ 
0BD6    40                        INC         AX 
0BD7    50                        PUSH        AX 
0BD8    8D 47 01                  LEA         AX,0x1[BX] 
0BDB    89 F3                     MOV         BX,SI 
0BDD    8B 4E 3C                  MOV         CX,word ptr 0x3c[BP] 
0BE0    89 CA                     MOV         DX,CX 
0BE2    9A 00 00 00 00            CALL        memmove_ 
0BE7    E9 7E FF                  JMP         L$100 
0BEA                          L$108:
0BEA    BB 3F 00                  MOV         BX,0x003f 
0BED    89 F8                     MOV         AX,DI 
0BEF    8B 56 66                  MOV         DX,word ptr 0x66[BP] 
0BF2    9A 00 00 00 00            CALL        strchr_ 
0BF7    89 C1                     MOV         CX,AX 
0BF9    85 D2                     TEST        DX,DX 
0BFB    75 04                     JNE         L$109 
0BFD    85 C0                     TEST        AX,AX 
0BFF    74 3C                     JE          L$113 
0C01                          L$109:
0C01    BB 2F 00                  MOV         BX,0x002f 
0C04    89 F8                     MOV         AX,DI 
0C06    8B 56 66                  MOV         DX,word ptr 0x66[BP] 
0C09    9A 00 00 00 00            CALL        strchr_ 
0C0E                          L$110:
0C0E    89 46 68                  MOV         word ptr 0x68[BP],AX 
0C11    89 56 4A                  MOV         word ptr 0x4a[BP],DX 
0C14    83 7E 4A 00               CMP         word ptr 0x4a[BP],0x0000 
0C18    75 06                     JNE         L$111 
0C1A    83 7E 68 00               CMP         word ptr 0x68[BP],0x0000 
0C1E    74 3D                     JE          L$115 
0C20                          L$111:
0C20    8B 46 68                  MOV         AX,word ptr 0x68[BP] 
0C23    40                        INC         AX 
0C24    BB 2F 00                  MOV         BX,0x002f 
0C27    8B 56 4A                  MOV         DX,word ptr 0x4a[BP] 
0C2A    9A 00 00 00 00            CALL        strchr_ 
0C2F    85 D2                     TEST        DX,DX 
0C31    75 04                     JNE         L$112 
0C33    85 C0                     TEST        AX,AX 
0C35    74 5E                     JE          L$118 
0C37                          L$112:
0C37    39 C8                     CMP         AX,CX 
0C39    73 5A                     JAE         L$118 
0C3B    EB D1                     JMP         L$110 
0C3D                          L$113:
0C3D    BB E9 00                  MOV         BX,offset L$533 
0C40    B9 00 00                  MOV         CX,Interface_DATA2 
0C43    89 F8                     MOV         AX,DI 
0C45    8B 56 66                  MOV         DX,word ptr 0x66[BP] 
0C48    9A 00 00 00 00            CALL        strstr_ 
0C4D    85 D2                     TEST        DX,DX 
0C4F    75 04                     JNE         L$114 
0C51    85 C0                     TEST        AX,AX 
0C53    74 0A                     JE          L$116 
0C55                          L$114:
0C55    05 03 00                  ADD         AX,0x0003 
0C58    BB 2F 00                  MOV         BX,0x002f 
0C5B    EB 0A                     JMP         L$117 
0C5D                          L$115:
0C5D    EB 36                     JMP         L$118 
0C5F                          L$116:
0C5F    BB 2F 00                  MOV         BX,0x002f 
0C62    89 F8                     MOV         AX,DI 
0C64    8B 56 66                  MOV         DX,word ptr 0x66[BP] 
0C67                          L$117:
0C67    9A 00 00 00 00            CALL        strrchr_ 
0C6C    89 46 68                  MOV         word ptr 0x68[BP],AX 
0C6F    89 56 4A                  MOV         word ptr 0x4a[BP],DX 
0C72    83 7E 4A 00               CMP         word ptr 0x4a[BP],0x0000 
0C76    75 1D                     JNE         L$118 
0C78    83 7E 68 00               CMP         word ptr 0x68[BP],0x0000 
0C7C    75 17                     JNE         L$118 
0C7E    89 F8                     MOV         AX,DI 
0C80    8B 56 66                  MOV         DX,word ptr 0x66[BP] 
0C83    9A 00 00 00 00            CALL        strlen_ 
0C88    8B 56 66                  MOV         DX,word ptr 0x66[BP] 
0C8B    89 56 4A                  MOV         word ptr 0x4a[BP],DX 
0C8E    89 FA                     MOV         DX,DI 
0C90    01 C2                     ADD         DX,AX 
0C92    89 56 68                  MOV         word ptr 0x68[BP],DX 
0C95                          L$118:
0C95    8E 5E 48                  MOV         DS,word ptr 0x48[BP] 
0C98    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0C9B    75 3C                     JNE         L$123 
0C9D    8E 5E 48                  MOV         DS,word ptr 0x48[BP] 
0CA0                          L$119:
0CA0    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0CA3    75 03                     JNE         L$120 
0CA5    46                        INC         SI 
0CA6    EB F8                     JMP         L$119 
0CA8                          L$120:
0CA8    BB ED 00                  MOV         BX,offset L$534 
0CAB    B9 00 00                  MOV         CX,Interface_DATA2 
0CAE    89 F8                     MOV         AX,DI 
0CB0    8B 56 66                  MOV         DX,word ptr 0x66[BP] 
0CB3    9A 00 00 00 00            CALL        strstr_ 
0CB8    85 D2                     TEST        DX,DX 
0CBA    75 04                     JNE         L$121 
0CBC    85 C0                     TEST        AX,AX 
0CBE    74 19                     JE          L$123 
0CC0                          L$121:
0CC0    05 03 00                  ADD         AX,0x0003 
0CC3    BB 2F 00                  MOV         BX,0x002f 
0CC6    9A 00 00 00 00            CALL        strchr_ 
0CCB    85 D2                     TEST        DX,DX 
0CCD    75 04                     JNE         L$122 
0CCF    85 C0                     TEST        AX,AX 
0CD1    74 06                     JE          L$123 
0CD3                          L$122:
0CD3    89 46 68                  MOV         word ptr 0x68[BP],AX 
0CD6    89 56 4A                  MOV         word ptr 0x4a[BP],DX 
0CD9                          L$123:
0CD9    83 7E 4A 00               CMP         word ptr 0x4a[BP],0x0000 
0CDD    75 06                     JNE         L$124 
0CDF    83 7E 68 00               CMP         word ptr 0x68[BP],0x0000 
0CE3    74 3C                     JE          L$129 
0CE5                          L$124:
0CE5    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0CE8    16                        PUSH        SS 
0CE9    1F                        POP         DS 
0CEA    8B 4E 66                  MOV         CX,word ptr 0x66[BP] 
0CED    8E C1                     MOV         ES,CX 
0CEF    EB 08                     JMP         L$126 
0CF1                          L$125:
0CF1    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
0CF4    88 17                     MOV         byte ptr [BX],DL 
0CF6    89 C3                     MOV         BX,AX 
0CF8    47                        INC         DI 
0CF9                          L$126:
0CF9    8D 47 01                  LEA         AX,0x1[BX] 
0CFC    3B 4E 4A                  CMP         CX,word ptr 0x4a[BP] 
0CFF    75 F0                     JNE         L$125 
0D01    3B 7E 68                  CMP         DI,word ptr 0x68[BP] 
0D04    75 EB                     JNE         L$125 
0D06    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0D09    8B 56 48                  MOV         DX,word ptr 0x48[BP] 
0D0C    89 C3                     MOV         BX,AX 
0D0E    8E C2                     MOV         ES,DX 
0D10    EB 04                     JMP         L$128 
0D12                          L$127:
0D12    88 07                     MOV         byte ptr [BX],AL 
0D14    43                        INC         BX 
0D15    46                        INC         SI 
0D16                          L$128:
0D16    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
0D19    84 C0                     TEST        AL,AL 
0D1B    75 F5                     JNE         L$127 
0D1D    88 07                     MOV         byte ptr [BX],AL 
0D1F    EB 1F                     JMP         L$130 
0D21                          L$129:
0D21    BB F1 00                  MOV         BX,offset L$535 
0D24    B9 00 00                  MOV         CX,Interface_DATA2 
0D27    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D2A    8C D2                     MOV         DX,SS 
0D2C    9A 00 00 00 00            CALL        strcpy_ 
0D31    89 F3                     MOV         BX,SI 
0D33    8B 4E 48                  MOV         CX,word ptr 0x48[BP] 
0D36    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
0D39    8C D2                     MOV         DX,SS 
0D3B    9A 00 00 00 00            CALL        strcpy_ 
0D40                          L$130:
0D40    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D43    16                        PUSH        SS 
0D44    1F                        POP         DS 
0D45    EB 01                     JMP         L$132 
0D47                          L$131:
0D47    43                        INC         BX 
0D48                          L$132:
0D48    8A 07                     MOV         AL,byte ptr [BX] 
0D4A    84 C0                     TEST        AL,AL 
0D4C    74 09                     JE          L$133 
0D4E    3C 5C                     CMP         AL,0x5c 
0D50    75 F5                     JNE         L$131 
0D52    C6 07 2F                  MOV         byte ptr [BX],0x2f 
0D55    EB F0                     JMP         L$131 
0D57                          L$133:
0D57    BB C9 00                  MOV         BX,offset L$526 
0D5A    B9 00 00                  MOV         CX,Interface_DATA2 
0D5D    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D60    8C D2                     MOV         DX,SS 
0D62    9A 00 00 00 00            CALL        strstr_ 
0D67    85 D2                     TEST        DX,DX 
0D69    75 04                     JNE         L$134 
0D6B    85 C0                     TEST        AX,AX 
0D6D    74 0D                     JE          L$135 
0D6F                          L$134:
0D6F    89 C3                     MOV         BX,AX 
0D71    43                        INC         BX 
0D72    43                        INC         BX 
0D73    89 D1                     MOV         CX,DX 
0D75    9A 00 00 00 00            CALL        strcpy_ 
0D7A    EB DB                     JMP         L$133 
0D7C                          L$135:
0D7C    BB CD 00                  MOV         BX,offset L$527 
0D7F    B9 00 00                  MOV         CX,Interface_DATA2 
0D82    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D85    8C D2                     MOV         DX,SS 
0D87    9A 00 00 00 00            CALL        strstr_ 
0D8C    89 46 50                  MOV         word ptr 0x50[BP],AX 
0D8F    89 D7                     MOV         DI,DX 
0D91    BB D2 00                  MOV         BX,offset L$528 
0D94    B9 00 00                  MOV         CX,Interface_DATA2 
0D97    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0D9A    8C D2                     MOV         DX,SS 
0D9C    9A 00 00 00 00            CALL        strstr_ 
0DA1    89 C3                     MOV         BX,AX 
0DA3    89 46 58                  MOV         word ptr 0x58[BP],AX 
0DA6    85 D2                     TEST        DX,DX 
0DA8    75 04                     JNE         L$136 
0DAA    85 C0                     TEST        AX,AX 
0DAC    74 06                     JE          L$137 
0DAE                          L$136:
0DAE    83 C3 03                  ADD         BX,0x0003 
0DB1    89 5E 58                  MOV         word ptr 0x58[BP],BX 
0DB4                          L$137:
0DB4    85 FF                     TEST        DI,DI 
0DB6    75 06                     JNE         L$138 
0DB8    83 7E 50 00               CMP         word ptr 0x50[BP],0x0000 
0DBC    74 24                     JE          L$140 
0DBE                          L$138:
0DBE    8B 46 50                  MOV         AX,word ptr 0x50[BP] 
0DC1    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0DC4    76 1C                     JBE         L$140 
0DC6    89 7E 5C                  MOV         word ptr 0x5c[BP],DI 
0DC9    89 C6                     MOV         SI,AX 
0DCB    4E                        DEC         SI 
0DCC    8E 5E 5C                  MOV         DS,word ptr 0x5c[BP] 
0DCF                          L$139:
0DCF    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0DD3    76 0F                     JBE         L$141 
0DD5    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0DD8    74 0A                     JE          L$141 
0DDA    3B 76 58                  CMP         SI,word ptr 0x58[BP] 
0DDD    76 05                     JBE         L$141 
0DDF    4E                        DEC         SI 
0DE0    EB ED                     JMP         L$139 
0DE2                          L$140:
0DE2    EB 6A                     JMP         L$145 
0DE4                          L$141:
0DE4    8E 5E 5C                  MOV         DS,word ptr 0x5c[BP] 
0DE7    80 3C 2F                  CMP         byte ptr [SI],0x2f 
0DEA    75 06                     JNE         L$142 
0DEC    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0DF0    77 33                     JA          L$144 
0DF2                          L$142:
0DF2    85 FF                     TEST        DI,DI 
0DF4    75 06                     JNE         L$143 
0DF6    83 7E 50 00               CMP         word ptr 0x50[BP],0x0000 
0DFA    74 52                     JE          L$145 
0DFC                          L$143:
0DFC    8B 5E 50                  MOV         BX,word ptr 0x50[BP] 
0DFF    83 C3 03                  ADD         BX,0x0003 
0E02    89 F9                     MOV         CX,DI 
0E04    8B 46 50                  MOV         AX,word ptr 0x50[BP] 
0E07    89 FA                     MOV         DX,DI 
0E09    9A 00 00 00 00            CALL        strcpy_ 
0E0E    BB DB 00                  MOV         BX,offset L$530 
0E11    B9 00 00                  MOV         CX,Interface_DATA2 
0E14    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0E17    8C D2                     MOV         DX,SS 
0E19    9A 00 00 00 00            CALL        strstr_ 
0E1E    89 46 50                  MOV         word ptr 0x50[BP],AX 
0E21    89 D7                     MOV         DI,DX 
0E23    EB CD                     JMP         L$142 
0E25                          L$144:
0E25    8B 5E 50                  MOV         BX,word ptr 0x50[BP] 
0E28    83 C3 03                  ADD         BX,0x0003 
0E2B    89 F9                     MOV         CX,DI 
0E2D    89 F0                     MOV         AX,SI 
0E2F    8C DA                     MOV         DX,DS 
0E31    9A 00 00 00 00            CALL        strcpy_ 
0E36    BB D6 00                  MOV         BX,offset L$529 
0E39    B9 00 00                  MOV         CX,Interface_DATA2 
0E3C    89 F0                     MOV         AX,SI 
0E3E    8B 56 5C                  MOV         DX,word ptr 0x5c[BP] 
0E41    9A 00 00 00 00            CALL        strstr_ 
0E46    89 46 50                  MOV         word ptr 0x50[BP],AX 
0E49    89 D7                     MOV         DI,DX 
0E4B    E9 66 FF                  JMP         L$137 
0E4E                          L$145:
0E4E    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0E51    8C 56 54                  MOV         word ptr 0x54[BP],SS 
0E54    16                        PUSH        SS 
0E55    07                        POP         ES 
0E56    EB 01                     JMP         L$147 
0E58                          L$146:
0E58    43                        INC         BX 
0E59                          L$147:
0E59    8E 5E 54                  MOV         DS,word ptr 0x54[BP] 
0E5C    80 3F 00                  CMP         byte ptr [BX],0x00 
0E5F    74 4B                     JE          L$151 
0E61    89 D9                     MOV         CX,BX 
0E63    8C D8                     MOV         AX,DS 
0E65    8C 5E 42                  MOV         word ptr 0x42[BP],DS 
0E68    8D 7E 20                  LEA         DI,0x20[BP] 
0E6B    16                        PUSH        SS 
0E6C    1F                        POP         DS 
0E6D    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
0E70    A5                        MOVSW       
0E71    A5                        MOVSW       
0E72    A4                        MOVSB       
0E73    8E D8                     MOV         DS,AX 
0E75    80 3F 26                  CMP         byte ptr [BX],0x26 
0E78    75 DE                     JNE         L$146 
0E7A    31 F6                     XOR         SI,SI 
0E7C    8E 5E 42                  MOV         DS,word ptr 0x42[BP] 
0E7F    EB 0F                     JMP         L$150 
0E81                          L$148:
0E81    30 E4                     XOR         AH,AH 
0E83    89 C2                     MOV         DX,AX 
0E85                          L$149:
0E85    3A 52 20                  CMP         DL,byte ptr 0x20[BP+SI] 
0E88    75 CE                     JNE         L$146 
0E8A    46                        INC         SI 
0E8B    83 FE 04                  CMP         SI,0x0004 
0E8E    7D 1E                     JGE         L$152 
0E90                          L$150:
0E90    89 CF                     MOV         DI,CX 
0E92    01 F7                     ADD         DI,SI 
0E94    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
0E97    84 C0                     TEST        AL,AL 
0E99    74 BD                     JE          L$146 
0E9B    3C 41                     CMP         AL,0x41 
0E9D    72 E2                     JB          L$148 
0E9F    3C 5A                     CMP         AL,0x5a 
0EA1    77 DE                     JA          L$148 
0EA3    30 E4                     XOR         AH,AH 
0EA5    89 C2                     MOV         DX,AX 
0EA7    83 C2 20                  ADD         DX,0x0020 
0EAA    EB D9                     JMP         L$149 
0EAC                          L$151:
0EAC    EB 20                     JMP         L$153 
0EAE                          L$152:
0EAE    8D 77 05                  LEA         SI,0x5[BX] 
0EB1    89 F0                     MOV         AX,SI 
0EB3    8B 56 54                  MOV         DX,word ptr 0x54[BP] 
0EB6    9A 00 00 00 00            CALL        strlen_ 
0EBB    40                        INC         AX 
0EBC    50                        PUSH        AX 
0EBD    8D 47 01                  LEA         AX,0x1[BX] 
0EC0    89 F3                     MOV         BX,SI 
0EC2    8B 4E 54                  MOV         CX,word ptr 0x54[BP] 
0EC5    89 CA                     MOV         DX,CX 
0EC7    9A 00 00 00 00            CALL        memmove_ 
0ECC    EB 80                     JMP         L$145 
0ECE                          L$153:
0ECE    BE 00 00                  MOV         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
0ED1    8C D0                     MOV         AX,SS 
0ED3    89 F3                     MOV         BX,SI 
0ED5    89 C1                     MOV         CX,AX 
0ED7    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
0EDA    8B 56 AC                  MOV         DX,word ptr -0x54[BP] 
0EDD    0E                        PUSH        CS 
0EDE    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
0EE1    EB 5F                     JMP         L$161 
0EE3                          L$154:
0EE3    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
0EE8    C4 3C                     LES         DI,dword ptr [SI] 
0EEA    BB 02 00                  MOV         BX,0x0002 
0EED    EB 38                     JMP         L$159 
0EEF                          L$155:
0EEF    8B 57 2E                  MOV         DX,word ptr 0x2e[BX] 
0EF2    8B 47 30                  MOV         AX,word ptr 0x30[BX] 
0EF5    85 C0                     TEST        AX,AX 
0EF7    75 04                     JNE         L$156 
0EF9    85 D2                     TEST        DX,DX 
0EFB    74 16                     JE          L$157 
0EFD                          L$156:
0EFD    B8 01 00                  MOV         AX,0x0001 
0F00    50                        PUSH        AX 
0F01    8B 4F 30                  MOV         CX,word ptr 0x30[BX] 
0F04    89 D3                     MOV         BX,DX 
0F06    89 F0                     MOV         AX,SI 
0F08    8B 56 AC                  MOV         DX,word ptr -0x54[BP] 
0F0B    0E                        PUSH        CS 
0F0C    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
0F0F    C6 46 7A 01               MOV         byte ptr 0x7a[BP],0x01 
0F13                          L$157:
0F13    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
0F18    C4 3C                     LES         DI,dword ptr [SI] 
0F1A    31 DB                     XOR         BX,BX 
0F1C    EB 09                     JMP         L$159 
0F1E                          L$158:
0F1E    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
0F23    C4 3C                     LES         DI,dword ptr [SI] 
0F25    31 DB                     XOR         BX,BX 
0F27                          L$159:
0F27    89 F0                     MOV         AX,SI 
0F29    8C DA                     MOV         DX,DS 
0F2B    26 FF 5D 14               CALL        dword ptr ES:0x14[DI] 
0F2F                          L$160:
0F2F    80 7E 7A 00               CMP         byte ptr 0x7a[BP],0x00 
0F33    75 0D                     JNE         L$161 
0F35    BB 01 00                  MOV         BX,0x0001 
0F38    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
0F3B    8B 56 AC                  MOV         DX,word ptr -0x54[BP] 
0F3E    0E                        PUSH        CS 
0F3F    E8 00 00                  CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
0F42                          L$161:
0F42    31 F6                     XOR         SI,SI 
0F44    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
0F47    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
0F4A    80 BF 29 02 00            CMP         byte ptr 0x229[BX],0x00 
0F4F    74 10                     JE          L$164 
0F51    56                        PUSH        SI 
0F52    BB F9 00                  MOV         BX,offset L$536 
0F55                          L$162:
0F55    B9 00 00                  MOV         CX,Interface_DATA2 
0F58    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
0F5B    8C DA                     MOV         DX,DS 
0F5D                          L$163:
0F5D    0E                        PUSH        CS 
0F5E    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
0F61                          L$164:
0F61    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
0F66    C4 3F                     LES         DI,dword ptr [BX] 
0F68    89 D8                     MOV         AX,BX 
0F6A    8C DA                     MOV         DX,DS 
0F6C    26 FF 5D 2C               CALL        dword ptr ES:0x2c[DI] 
0F70    89 C2                     MOV         DX,AX 
0F72    89 46 72                  MOV         word ptr 0x72[BP],AX 
0F75    85 C0                     TEST        AX,AX 
0F77    74 59                     JE          L$169 
0F79    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
0F7C    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
0F7F    80 BF 29 02 00            CMP         byte ptr 0x229[BX],0x00 
0F84    74 4F                     JE          L$170 
0F86    3D 79 00                  CMP         AX,0x0079 
0F89    74 05                     JE          L$165 
0F8B    3D 59 00                  CMP         AX,0x0059 
0F8E    75 18                     JNE         L$166 
0F90                          L$165:
0F90    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
0F93    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
0F96    8B 9F 14 02               MOV         BX,word ptr 0x214[BX] 
0F9A    8B 7E AE                  MOV         DI,word ptr -0x52[BP] 
0F9D    8E 9D 16 02               MOV         DS,word ptr 0x216[DI] 
0FA1    C6 87 18 24 00            MOV         byte ptr 0x2418[BX],0x00 
0FA6    EB B9                     JMP         L$164 
0FA8                          L$166:
0FA8    3D 6E 00                  CMP         AX,0x006e 
0FAB    74 05                     JE          L$167 
0FAD    3D 4E 00                  CMP         AX,0x004e 
0FB0    75 18                     JNE         L$168 
0FB2                          L$167:
0FB2    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
0FB5    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
0FB8    C6 87 29 02 00            MOV         byte ptr 0x229[BX],0x00 
0FBD    31 DB                     XOR         BX,BX 
0FBF    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
0FC2    8C DA                     MOV         DX,DS 
0FC4    0E                        PUSH        CS 
0FC5    E8 00 00                  CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
0FC8    EB 97                     JMP         L$164 
0FCA                          L$168:
0FCA    31 C0                     XOR         AX,AX 
0FCC    50                        PUSH        AX 
0FCD    BB 0C 01                  MOV         BX,offset L$537 
0FD0    EB 83                     JMP         L$162 
0FD2                          L$169:
0FD2    E9 F0 01                  JMP         L$198 
0FD5                          L$170:
0FD5    3D 00 39                  CMP         AX,0x3900 
0FD8    75 11                     JNE         L$171 
0FDA    80 7E 7C 00               CMP         byte ptr 0x7c[BP],0x00 
0FDE    74 81                     JE          L$164 
0FE0    89 D8                     MOV         AX,BX 
0FE2    8C DA                     MOV         DX,DS 
0FE4    0E                        PUSH        CS 
0FE5    E8 00 00                  CALL        void far AppInterface::OpenContextMenuForKeyboard() 
0FE8    E9 76 FF                  JMP         L$164 
0FEB                          L$171:
0FEB    8B 9F 18 02               MOV         BX,word ptr 0x218[BX] 
0FEF    8B 7E AE                  MOV         DI,word ptr -0x52[BP] 
0FF2    8B 85 1A 02               MOV         AX,word ptr 0x21a[DI] 
0FF6    85 C0                     TEST        AX,AX 
0FF8    75 04                     JNE         L$172 
0FFA    85 DB                     TEST        BX,BX 
0FFC    74 72                     JE          L$174 
0FFE                          L$172:
0FFE    89 FB                     MOV         BX,DI 
1000    8B 9F 18 02               MOV         BX,word ptr 0x218[BX] 
1004    8E D8                     MOV         DS,AX 
1006    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
1009    24 7F                     AND         AL,0x7f 
100B    34 C0                     XOR         AL,0xc0 
100D    04 40                     ADD         AL,0x40 
100F    98                        CBW         
1010    89 C3                     MOV         BX,AX 
1012    D1 E3                     SHL         BX,0x01 
1014    D1 E3                     SHL         BX,0x01 
1016    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
101B    8B 05                     MOV         AX,word ptr [DI] 
101D    89 46 64                  MOV         word ptr 0x64[BP],AX 
1020    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
1023    89 46 56                  MOV         word ptr 0x56[BP],AX 
1026    8E 46 AC                  MOV         ES,word ptr -0x54[BP] 
1029    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
102C    26 8B 87 14 02            MOV         AX,word ptr ES:0x214[BX] 
1031    26 8B 8F 16 02            MOV         CX,word ptr ES:0x216[BX] 
1036    89 46 14                  MOV         word ptr 0x14[BP],AX 
1039    89 4E 16                  MOV         word ptr 0x16[BP],CX 
103C    C6 46 18 03               MOV         byte ptr 0x18[BP],0x03 
1040    89 56 1A                  MOV         word ptr 0x1a[BP],DX 
1043    31 C0                     XOR         AX,AX 
1045    89 46 1C                  MOV         word ptr 0x1c[BP],AX 
1048    89 46 1E                  MOV         word ptr 0x1e[BP],AX 
104B    8D 56 14                  LEA         DX,0x14[BP] 
104E    16                        PUSH        SS 
104F    52                        PUSH        DX 
1050    26 8B 97 18 02            MOV         DX,word ptr ES:0x218[BX] 
1055    26 8B 8F 1A 02            MOV         CX,word ptr ES:0x21a[BX] 
105A    89 D3                     MOV         BX,DX 
105C    89 F8                     MOV         AX,DI 
105E    8C DA                     MOV         DX,DS 
1060    8E 5E 56                  MOV         DS,word ptr 0x56[BP] 
1063    8B 7E 64                  MOV         DI,word ptr 0x64[BP] 
1066    FF 5D 1C                  CALL        dword ptr 0x1c[DI] 
1069    84 C0                     TEST        AL,AL 
106B    74 03                     JE          L$174 
106D                          L$173:
106D    E9 F1 FE                  JMP         L$164 
1070                          L$174:
1070    8B 46 72                  MOV         AX,word ptr 0x72[BP] 
1073    0E                        PUSH        CS 
1074    07                        POP         ES 
1075    B9 15 00                  MOV         CX,0x0015 
1078    BF C1 02                  MOV         DI,offset L$6 
107B    F2 AF                     REPNE SCASW 
107D    26 8B 45 26               MOV         AX,word ptr ES:0x26[DI] 
1081    FF E0                     JMP         AX 
1083                          L$175:
1083    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
1086    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
1089    C6 87 29 02 01            MOV         byte ptr 0x229[BX],0x01 
108E    31 C0                     XOR         AX,AX 
1090    50                        PUSH        AX 
1091    BB 1F 01                  MOV         BX,offset L$538 
1094    E9 BE FE                  JMP         L$162 
1097                          L$176:
1097    83 EE 08                  SUB         SI,0x0008 
109A    EB D1                     JMP         L$173 
109C                          L$177:
109C    83 C6 08                  ADD         SI,0x0008 
109F    EB CC                     JMP         L$173 
10A1                          L$178:
10A1    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
10A4    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
10A7    83 BF 68 02 08            CMP         word ptr 0x268[BX],0x0008 
10AC    7C 05                     JL          L$179 
10AE    83 AF 68 02 08            SUB         word ptr 0x268[BX],0x0008 
10B3                          L$179:
10B3    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
10B6    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
10B9                          L$180:
10B9    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
10BD    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
10C1    05 E0 02                  ADD         AX,0x02e0 
10C4    9A 00 00 00 00            CALL        void far PageRenderer::RefreshAll() 
10C9    EB A2                     JMP         L$173 
10CB                          L$181:
10CB    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
10CE    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
10D1    83 87 68 02 08            ADD         word ptr 0x268[BX],0x0008 
10D6    EB E1                     JMP         L$180 
10D8                          L$182:
10D8    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
10DB    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
10DE    8B 87 0A 02               MOV         AX,word ptr 0x20a[BX] 
10E2    2D 18 00                  SUB         AX,0x0018 
10E5    29 C6                     SUB         SI,AX 
10E7    EB 84                     JMP         L$173 
10E9                          L$183:
10E9    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
10EC    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
10EF    8B 87 0A 02               MOV         AX,word ptr 0x20a[BX] 
10F3    2D 18 00                  SUB         AX,0x0018 
10F6    01 C6                     ADD         SI,AX 
10F8    E9 66 FE                  JMP         L$164 
10FB                          L$184:
10FB    31 DB                     XOR         BX,BX 
10FD    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
1100    8B 56 AC                  MOV         DX,word ptr -0x54[BP] 
1103                          L$185:
1103    0E                        PUSH        CS 
1104    E8 00 00                  CALL        void far AppInterface::ScrollAbsolute( int ) 
1107    E9 57 FE                  JMP         L$164 
110A                          L$186:
110A    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
110D    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
1110    C5 97 14 02               LDS         DX,dword ptr 0x214[BX] 
1114    89 D3                     MOV         BX,DX 
1116    81 C3 E0 02               ADD         BX,0x02e0 
111A    8B 87 0C 10               MOV         AX,word ptr 0x100c[BX] 
111E    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
1121    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
1124    2B 87 0A 02               SUB         AX,word ptr 0x20a[BX] 
1128    85 C0                     TEST        AX,AX 
112A    7F 03                     JG          L$188 
112C                          L$187:
112C    E9 32 FE                  JMP         L$164 
112F                          L$188:
112F    89 C3                     MOV         BX,AX 
1131    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
1134    8C DA                     MOV         DX,DS 
1136    EB CB                     JMP         L$185 
1138                          L$189:
1138    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
113B    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
113E    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
1142    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
1146    9A 00 00 00 00            CALL        void far App::PreviousPage() 
114B    EB DF                     JMP         L$187 
114D                          L$190:
114D    36 A1 00 00               MOV         AX,word ptr SS:VideoDriver far * far Platform::video 
1151    36 8B 16 02 00            MOV         DX,word ptr SS:VideoDriver far * far Platform::video+0x2 
1156    9A 00 00 00 00            CALL        void far VideoDriver::InvertVideoOutput() 
115B    EB CF                     JMP         L$187 
115D                          L$191:
115D    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
1160    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
1163    8B 17                     MOV         DX,word ptr [BX] 
1165    8B 4F 02                  MOV         CX,word ptr 0x2[BX] 
1168    89 D3                     MOV         BX,DX 
116A    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
116D    8C DA                     MOV         DX,DS 
116F    0E                        PUSH        CS 
1170    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
1173    EB B7                     JMP         L$187 
1175                          L$192:
1175    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
1178    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
117B    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
117F    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
1183    9A 00 00 00 00            CALL        void far App::ReloadPage() 
1188    EB A2                     JMP         L$187 
118A                          L$193:
118A    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
118D    8B 56 AC                  MOV         DX,word ptr -0x54[BP] 
1190    0E                        PUSH        CS 
1191    E8 00 00                  CALL        void far AppInterface::ToggleStatusAndTitleBar() 
1194    EB 96                     JMP         L$187 
1196                          L$194:
1196    BB 01 00                  MOV         BX,0x0001 
1199                          L$195:
1199    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
119C    8B 56 AC                  MOV         DX,word ptr -0x54[BP] 
119F    0E                        PUSH        CS 
11A0    E8 00 00                  CALL        void far AppInterface::CycleNodes( int ) 
11A3    EB 87                     JMP         L$187 
11A5                          L$196:
11A5    BB FF FF                  MOV         BX,0xffff 
11A8    EB EF                     JMP         L$195 
11AA                          L$197:
11AA    8C D2                     MOV         DX,SS 
11AC    8D 46 B0                  LEA         AX,-0x50[BP] 
11AF    9A 00 00 00 00            CALL        void far MemoryManager::GenerateMemoryReport( char far * ) 
11B4    31 C0                     XOR         AX,AX 
11B6    50                        PUSH        AX 
11B7    8C D1                     MOV         CX,SS 
11B9    8D 5E B0                  LEA         BX,-0x50[BP] 
11BC    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
11BF    8B 56 AC                  MOV         DX,word ptr -0x54[BP] 
11C2    E9 98 FD                  JMP         L$163 
11C5                          L$198:
11C5    85 F6                     TEST        SI,SI 
11C7    74 0C                     JE          L$199 
11C9    89 F3                     MOV         BX,SI 
11CB    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
11CE    8B 56 AC                  MOV         DX,word ptr -0x54[BP] 
11D1    0E                        PUSH        CS 
11D2    E8 00 00                  CALL        void far AppInterface::ScrollRelative( int ) 
11D5                          L$199:
11D5    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
11D8    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
11DB    8B 97 10 02               MOV         DX,word ptr 0x210[BX] 
11DF    8B 87 12 02               MOV         AX,word ptr 0x212[BX] 
11E3    85 C0                     TEST        AX,AX 
11E5    75 04                     JNE         L$200 
11E7    85 D2                     TEST        DX,DX 
11E9    74 30                     JE          L$203 
11EB                          L$200:
11EB    36 C5 36 00 00            LDS         SI,dword ptr SS:App far * far App::app 
11F0    8B 9C 32 1F               MOV         BX,word ptr 0x1f32[SI] 
11F4    8B 94 34 1F               MOV         DX,word ptr 0x1f34[SI] 
11F8                          L$201:
11F8    85 D2                     TEST        DX,DX 
11FA    75 04                     JNE         L$202 
11FC    85 DB                     TEST        BX,BX 
11FE    74 1D                     JE          L$204 
1200                          L$202:
1200    8E DA                     MOV         DS,DX 
1202    8D 77 07                  LEA         SI,0x7[BX] 
1205    83 3C 00                  CMP         word ptr [SI],0x0000 
1208    75 13                     JNE         L$204 
120A    83 7C 02 00               CMP         word ptr 0x2[SI],0x0000 
120E    75 0D                     JNE         L$204 
1210    89 D8                     MOV         AX,BX 
1212    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
1217    89 C3                     MOV         BX,AX 
1219    EB DD                     JMP         L$201 
121B                          L$203:
121B    EB 61                     JMP         L$207 
121D                          L$204:
121D    85 D2                     TEST        DX,DX 
121F    75 04                     JNE         L$205 
1221    85 DB                     TEST        BX,BX 
1223    74 59                     JE          L$207 
1225                          L$205:
1225    8E DA                     MOV         DS,DX 
1227    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
122A    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
122D    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
1230    8B 9F 14 02               MOV         BX,word ptr 0x214[BX] 
1234    8B 76 AE                  MOV         SI,word ptr -0x52[BP] 
1237    8E 9C 16 02               MOV         DS,word ptr 0x216[SI] 
123B    80 7F 40 00               CMP         byte ptr 0x40[BX],0x00 
123F    75 1F                     JNE         L$206 
1241    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
1244    89 F3                     MOV         BX,SI 
1246    8B 97 0A 02               MOV         DX,word ptr 0x20a[BX] 
124A    01 C2                     ADD         DX,AX 
124C    8B 9F 14 02               MOV         BX,word ptr 0x214[BX] 
1250    8E 9C 16 02               MOV         DS,word ptr 0x216[SI] 
1254    81 C3 E0 02               ADD         BX,0x02e0 
1258    8B 9F 0C 10               MOV         BX,word ptr 0x100c[BX] 
125C    39 DA                     CMP         DX,BX 
125E    7D 1E                     JGE         L$207 
1260                          L$206:
1260    89 C3                     MOV         BX,AX 
1262    8B 46 AE                  MOV         AX,word ptr -0x52[BP] 
1265    8B 56 AC                  MOV         DX,word ptr -0x54[BP] 
1268    0E                        PUSH        CS 
1269    E8 00 00                  CALL        void far AppInterface::ScrollAbsolute( int ) 
126C    8E 5E AC                  MOV         DS,word ptr -0x54[BP] 
126F    8B 5E AE                  MOV         BX,word ptr -0x52[BP] 
1272    C7 87 10 02 00 00         MOV         word ptr 0x210[BX],0x0000 
1278    C7 87 12 02 00 00         MOV         word ptr 0x212[BX],0x0000 
127E                          L$207:
127E    8D A6 80 00               LEA         SP,0x80[BP] 
1282    E9 21 2B                  JMP         L$515 

Routine Size: 3954 bytes,    Routine Base: Interface_TEXT + 0313

1285                          char const far * far AppInterface::GetContextName( Node far *, bool ):
1285    56                        PUSH        SI 
1286    55                        PUSH        BP 
1287    89 E5                     MOV         BP,SP 
1289    89 C6                     MOV         SI,AX 
128B    8E DA                     MOV         DS,DX 
128D    85 C9                     TEST        CX,CX 
128F    75 18                     JNE         L$210 
1291    85 DB                     TEST        BX,BX 
1293    75 14                     JNE         L$210 
1295    80 7E 08 00               CMP         byte ptr 0x8[BP],0x00 
1299    74 05                     JE          L$208 
129B    B8 32 01                  MOV         AX,offset L$539 
129E    EB 03                     JMP         L$209 
12A0                          L$208:
12A0    B8 37 01                  MOV         AX,offset L$540 
12A3                          L$209:
12A3    BA 00 00                  MOV         DX,Interface_DATA2 
12A6    E9 E9 00                  JMP         L$229 
12A9                          L$210:
12A9    8B 04                     MOV         AX,word ptr [SI] 
12AB    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
12AE    39 D1                     CMP         CX,DX 
12B0    75 09                     JNE         L$211 
12B2    39 C3                     CMP         BX,AX 
12B4    75 05                     JNE         L$211 
12B6    B8 3E 01                  MOV         AX,offset L$541 
12B9    EB E8                     JMP         L$209 
12BB                          L$211:
12BB    8B 84 60 02               MOV         AX,word ptr 0x260[SI] 
12BF    8B 94 62 02               MOV         DX,word ptr 0x262[SI] 
12C3    39 D1                     CMP         CX,DX 
12C5    75 09                     JNE         L$212 
12C7    39 C3                     CMP         BX,AX 
12C9    75 05                     JNE         L$212 
12CB    B8 4A 01                  MOV         AX,offset L$542 
12CE    EB D3                     JMP         L$209 
12D0                          L$212:
12D0    8B 94 58 02               MOV         DX,word ptr 0x258[SI] 
12D4    8B 84 5A 02               MOV         AX,word ptr 0x25a[SI] 
12D8    39 C1                     CMP         CX,AX 
12DA    75 09                     JNE         L$213 
12DC    39 D3                     CMP         BX,DX 
12DE    75 05                     JNE         L$213 
12E0    B8 55 01                  MOV         AX,offset L$543 
12E3    EB BE                     JMP         L$209 
12E5                          L$213:
12E5    8B 94 5C 02               MOV         DX,word ptr 0x25c[SI] 
12E9    8B 84 5E 02               MOV         AX,word ptr 0x25e[SI] 
12ED    39 C1                     CMP         CX,AX 
12EF    75 09                     JNE         L$214 
12F1    39 D3                     CMP         BX,DX 
12F3    75 05                     JNE         L$214 
12F5    B8 61 01                  MOV         AX,offset L$544 
12F8    EB A9                     JMP         L$209 
12FA                          L$214:
12FA    8B 94 64 02               MOV         DX,word ptr 0x264[SI] 
12FE    8B 84 66 02               MOV         AX,word ptr 0x266[SI] 
1302    39 C1                     CMP         CX,AX 
1304    75 41                     JNE         L$224 
1306    39 D3                     CMP         BX,DX 
1308    75 3D                     JNE         L$224 
130A    B8 70 01                  MOV         AX,offset L$545 
130D    EB 94                     JMP         L$209 
130F                          L$215:
130F    B8 7B 01                  MOV         AX,offset L$546 
1312    EB 8F                     JMP         L$209 
1314                          L$216:
1314    B8 80 01                  MOV         AX,offset L$547 
1317    EB 8A                     JMP         L$209 
1319                          L$217:
1319    89 F0                     MOV         AX,SI 
131B    8C DA                     MOV         DX,DS 
131D    0E                        PUSH        CS 
131E    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
1321    84 C0                     TEST        AL,AL 
1323    74 05                     JE          L$218 
1325    B8 86 01                  MOV         AX,offset L$548 
1328    EB 03                     JMP         L$219 
132A                          L$218:
132A    B8 92 01                  MOV         AX,offset L$549 
132D                          L$219:
132D    BA 00 00                  MOV         DX,Interface_DATA2 
1330    E9 5F 00                  JMP         L$229 
1333                          L$220:
1333    B8 9D 01                  MOV         AX,offset L$550 
1336    EB F5                     JMP         L$219 
1338                          L$221:
1338    B8 A4 01                  MOV         AX,offset L$551 
133B    EB F0                     JMP         L$219 
133D                          L$222:
133D    B8 AB 01                  MOV         AX,offset L$552 
1340    EB EB                     JMP         L$219 
1342                          L$223:
1342    B8 B4 01                  MOV         AX,offset L$553 
1345    EB E6                     JMP         L$219 
1347                          L$224:
1347    8E C1                     MOV         ES,CX 
1349    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
134D    24 7F                     AND         AL,0x7f 
134F    34 C0                     XOR         AL,0xc0 
1351    04 40                     ADD         AL,0x40 
1353    3C 06                     CMP         AL,0x06 
1355    72 18                     JB          L$226 
1357    76 B6                     JBE         L$215 
1359    3C 09                     CMP         AL,0x09 
135B    72 0C                     JB          L$225 
135D    76 BA                     JBE         L$217 
135F    3C 14                     CMP         AL,0x14 
1361    74 DA                     JE          L$222 
1363    3C 10                     CMP         AL,0x10 
1365    74 D1                     JE          L$221 
1367    EB 12                     JMP         L$227 
1369                          L$225:
1369    3C 08                     CMP         AL,0x08 
136B    74 C6                     JE          L$220 
136D    EB 0C                     JMP         L$227 
136F                          L$226:
136F    3C 03                     CMP         AL,0x03 
1371    74 A1                     JE          L$216 
1373    3C 02                     CMP         AL,0x02 
1375    74 CB                     JE          L$223 
1377    3C 01                     CMP         AL,0x01 
1379    74 C7                     JE          L$223 
137B                          L$227:
137B    89 F0                     MOV         AX,SI 
137D    8C DA                     MOV         DX,DS 
137F    0E                        PUSH        CS 
1380    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
1383    84 C0                     TEST        AL,AL 
1385    74 05                     JE          L$228 
1387    B8 B9 01                  MOV         AX,offset L$554 
138A    EB A1                     JMP         L$219 
138C                          L$228:
138C    B8 C3 01                  MOV         AX,offset L$555 
138F    BA 00 00                  MOV         DX,Interface_DATA2 
1392                          L$229:
1392    5D                        POP         BP 
1393                          L$230:
1393    5E                        POP         SI 
1394    CA 02 00                  RETF        0x0002 

Routine Size: 274 bytes,    Routine Base: Interface_TEXT + 1285

1397                          void far AppInterface::OpenContextMenu( int, int, Node far *, bool ):
1397    56                        PUSH        SI 
1398    57                        PUSH        DI 
1399    55                        PUSH        BP 
139A    89 E5                     MOV         BP,SP 
139C    83 EC 24                  SUB         SP,0x0024 
139F    50                        PUSH        AX 
13A0    52                        PUSH        DX 
13A1    53                        PUSH        BX 
13A2    51                        PUSH        CX 
13A3    8E DA                     MOV         DS,DX 
13A5    89 C3                     MOV         BX,AX 
13A7    80 BF 28 02 00            CMP         byte ptr 0x228[BX],0x00 
13AC    74 07                     JE          L$231 
13AE    BB 01 00                  MOV         BX,0x0001 
13B1    0E                        PUSH        CS 
13B2    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
13B5                          L$231:
13B5    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
13B8    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
13BB    8B 87 18 02               MOV         AX,word ptr 0x218[BX] 
13BF    8B 97 1A 02               MOV         DX,word ptr 0x21a[BX] 
13C3    85 D2                     TEST        DX,DX 
13C5    75 04                     JNE         L$232 
13C7    85 C0                     TEST        AX,AX 
13C9    74 23                     JE          L$233 
13CB                          L$232:
13CB    89 C3                     MOV         BX,AX 
13CD    8B 76 DA                  MOV         SI,word ptr -0x26[BP] 
13D0    8E 9C 1A 02               MOV         DS,word ptr 0x21a[SI] 
13D4    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
13D7    24 7F                     AND         AL,0x7f 
13D9    34 C0                     XOR         AL,0xc0 
13DB    04 40                     ADD         AL,0x40 
13DD    3C 10                     CMP         AL,0x10 
13DF    75 0D                     JNE         L$233 
13E1    31 DB                     XOR         BX,BX 
13E3    31 C9                     XOR         CX,CX 
13E5    89 F0                     MOV         AX,SI 
13E7    8B 56 D8                  MOV         DX,word ptr -0x28[BP] 
13EA    0E                        PUSH        CS 
13EB    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
13EE                          L$233:
13EE    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
13F1    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
13F4    C6 87 28 02 01            MOV         byte ptr 0x228[BX],0x01 
13F9    C7 87 32 02 00 00         MOV         word ptr 0x232[BX],0x0000 
13FF    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1402    89 87 34 02               MOV         word ptr 0x234[BX],AX 
1406    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
1409    89 87 36 02               MOV         word ptr 0x236[BX],AX 
140D    B8 18 00                  MOV         AX,0x0018 
1410    50                        PUSH        AX 
1411    8A 46 0E                  MOV         AL,byte ptr 0xe[BP] 
1414    84 C0                     TEST        AL,AL 
1416    74 02                     JE          L$234 
1418    B0 01                     MOV         AL,0x01 
141A                          L$234:
141A    30 E4                     XOR         AH,AH 
141C    50                        PUSH        AX 
141D    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
1420    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
1423    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
1426    8B 56 D8                  MOV         DX,word ptr -0x28[BP] 
1429    0E                        PUSH        CS 
142A    E8 00 00                  CALL        char const far * far AppInterface::GetContextName( Node far *, bool ) 
142D    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
1430    81 C3 38 02               ADD         BX,0x0238 
1434    89 5E F8                  MOV         word ptr -0x8[BP],BX 
1437    89 C3                     MOV         BX,AX 
1439    89 D1                     MOV         CX,DX 
143B    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
143E    8B 56 D8                  MOV         DX,word ptr -0x28[BP] 
1441    9A 00 00 00 00            CALL        strncpy_ 
1446    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
1449    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
144C    C6 87 4F 02 00            MOV         byte ptr 0x24f[BX],0x00 
1451    31 C9                     XOR         CX,CX 
1453    BB 01 00                  MOV         BX,0x0001 
1456    B8 00 00                  MOV         AX,offset DataPack far Assets 
1459    8C D2                     MOV         DX,SS 
145B    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
1460    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1463    89 56 FC                  MOV         word ptr -0x4[BP],DX 
1466    B9 0E 00                  MOV         CX,0x000e 
1469    16                        PUSH        SS 
146A    07                        POP         ES 
146B    8D 7E DC                  LEA         DI,-0x24[BP] 
146E    16                        PUSH        SS 
146F    1F                        POP         DS 
1470    BE 00 00                  MOV         SI,offset char const far * const far AppInterface::void far OpenContextMenu( int, int, Node far *, bool )::.0::__staticinit[] 
1473    F3 A5                     REP MOVSW   
1475    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1478    89 46 F4                  MOV         word ptr -0xc[BP],AX 
147B    8B 46 D8                  MOV         AX,word ptr -0x28[BP] 
147E    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1481    31 F6                     XOR         SI,SI 
1483    89 76 FE                  MOV         word ptr -0x2[BP],SI 
1486    EB 09                     JMP         L$236 
1488                          L$235:
1488    FF 46 FE                  INC         word ptr -0x2[BP] 
148B    83 7E FE 07               CMP         word ptr -0x2[BP],0x0007 
148F    7D 23                     JGE         L$237 
1491                          L$236:
1491    31 C0                     XOR         AX,AX 
1493    50                        PUSH        AX 
1494    8B 7E FE                  MOV         DI,word ptr -0x2[BP] 
1497    D1 E7                     SHL         DI,0x01 
1499    D1 E7                     SHL         DI,0x01 
149B    8B 5B DC                  MOV         BX,word ptr -0x24[BP+DI] 
149E    8B 4B DE                  MOV         CX,word ptr -0x22[BP+DI] 
14A1    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
14A4    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
14A7    9A 00 00 00 00            CALL        int far Font::CalculateWidth( char const far *, FontStyle::Type ) 
14AC    39 F0                     CMP         AX,SI 
14AE    7E D8                     JLE         L$235 
14B0    89 C6                     MOV         SI,AX 
14B2    EB D4                     JMP         L$235 
14B4                          L$237:
14B4    83 C6 08                  ADD         SI,0x0008 
14B7    83 FE 50                  CMP         SI,0x0050 
14BA    7D 03                     JGE         L$238 
14BC    BE 50 00                  MOV         SI,0x0050 
14BF                          L$238:
14BF    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
14C2    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
14C5    89 B7 2E 02               MOV         word ptr 0x22e[BX],SI 
14C9    C5 5E FA                  LDS         BX,dword ptr -0x6[BP] 
14CC    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
14D0    30 E4                     XOR         AH,AH 
14D2    BA 07 00                  MOV         DX,0x0007 
14D5    F7 EA                     IMUL        DX 
14D7    40                        INC         AX 
14D8    40                        INC         AX 
14D9    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
14DC    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
14DF    89 87 30 02               MOV         word ptr 0x230[BX],AX 
14E3    8B 46 D6                  MOV         AX,word ptr -0x2a[BP] 
14E6    89 87 2A 02               MOV         word ptr 0x22a[BX],AX 
14EA    8B 46 D4                  MOV         AX,word ptr -0x2c[BP] 
14ED    89 87 2C 02               MOV         word ptr 0x22c[BX],AX 
14F1    8B 87 2A 02               MOV         AX,word ptr 0x22a[BX] 
14F5    03 87 2E 02               ADD         AX,word ptr 0x22e[BX] 
14F9    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
14FE    3B 07                     CMP         AX,word ptr [BX] 
1500    7E 10                     JLE         L$239 
1502    8B 07                     MOV         AX,word ptr [BX] 
1504    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
1507    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
150A    2B 87 2E 02               SUB         AX,word ptr 0x22e[BX] 
150E    89 87 2A 02               MOV         word ptr 0x22a[BX],AX 
1512                          L$239:
1512    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
1515    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
1518    8B 87 2C 02               MOV         AX,word ptr 0x22c[BX] 
151C    03 87 30 02               ADD         AX,word ptr 0x230[BX] 
1520    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
1525    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
1528    7E 11                     JLE         L$240 
152A    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
152D    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
1530    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
1533    2B 87 30 02               SUB         AX,word ptr 0x230[BX] 
1537    89 87 2C 02               MOV         word ptr 0x22c[BX],AX 
153B                          L$240:
153B    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
153E    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
1541    83 BF 2A 02 00            CMP         word ptr 0x22a[BX],0x0000 
1546    7D 06                     JGE         L$241 
1548    C7 87 2A 02 00 00         MOV         word ptr 0x22a[BX],0x0000 
154E                          L$241:
154E    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
1551    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
1554    83 BF 2C 02 00            CMP         word ptr 0x22c[BX],0x0000 
1559    7D 06                     JGE         L$242 
155B    C7 87 2C 02 00 00         MOV         word ptr 0x22c[BX],0x0000 
1561                          L$242:
1561    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
1564    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
1567    8B 9F 54 02               MOV         BX,word ptr 0x254[BX] 
156B    8B 76 DA                  MOV         SI,word ptr -0x26[BP] 
156E    8E 9C 56 02               MOV         DS,word ptr 0x256[SI] 
1572    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
1575    03 47 09                  ADD         AX,word ptr 0x9[BX] 
1578    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
157B    89 F3                     MOV         BX,SI 
157D    3B 87 2C 02               CMP         AX,word ptr 0x22c[BX] 
1581    7E 04                     JLE         L$243 
1583    89 87 2C 02               MOV         word ptr 0x22c[BX],AX 
1587                          L$243:
1587    8B 5E DA                  MOV         BX,word ptr -0x26[BP] 
158A    81 C3 38 02               ADD         BX,0x0238 
158E    FF 76 D8                  PUSH        word ptr -0x28[BP] 
1591    53                        PUSH        BX 
1592    FF 76 0C                  PUSH        word ptr 0xc[BP] 
1595    FF 76 0A                  PUSH        word ptr 0xa[BP] 
1598    FF 76 D4                  PUSH        word ptr -0x2c[BP] 
159B    FF 76 D6                  PUSH        word ptr -0x2a[BP] 
159E    B8 00 00                  MOV         AX,Interface_DATA2 
15A1    50                        PUSH        AX 
15A2    B8 C8 01                  MOV         AX,offset L$556 
15A5    50                        PUSH        AX 
15A6    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
15AB    83 C4 10                  ADD         SP,0x0010 
15AE    31 C0                     XOR         AX,AX 
15B0    50                        PUSH        AX 
15B1    8B 4E D8                  MOV         CX,word ptr -0x28[BP] 
15B4    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
15B7    89 CA                     MOV         DX,CX 
15B9    0E                        PUSH        CS 
15BA    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
15BD    8B 46 DA                  MOV         AX,word ptr -0x26[BP] 
15C0    8B 56 D8                  MOV         DX,word ptr -0x28[BP] 
15C3    0E                        PUSH        CS 
15C4    E8 00 00                  CALL        void far AppInterface::DrawContextMenu() 
15C7    89 EC                     MOV         SP,BP 
15C9    5D                        POP         BP 
15CA    5F                        POP         DI 
15CB    5E                        POP         SI 
15CC    CA 06 00                  RETF        0x0006 

Routine Size: 568 bytes,    Routine Base: Interface_TEXT + 1397

15CF                          void far AppInterface::OpenContextMenuForKeyboard():
15CF    53                        PUSH        BX 
15D0    51                        PUSH        CX 
15D1    56                        PUSH        SI 
15D2    57                        PUSH        DI 
15D3    55                        PUSH        BP 
15D4    89 E5                     MOV         BP,SP 
15D6    83 EC 10                  SUB         SP,0x0010 
15D9    89 C6                     MOV         SI,AX 
15DB    89 56 FA                  MOV         word ptr -0x6[BP],DX 
15DE    8E DA                     MOV         DS,DX 
15E0    8B 84 18 02               MOV         AX,word ptr 0x218[SI] 
15E4    8B 94 1A 02               MOV         DX,word ptr 0x21a[SI] 
15E8    85 D2                     TEST        DX,DX 
15EA    75 04                     JNE         L$244 
15EC    85 C0                     TEST        AX,AX 
15EE    74 06                     JE          L$245 
15F0                          L$244:
15F0    89 C3                     MOV         BX,AX 
15F2    89 D1                     MOV         CX,DX 
15F4    EB 08                     JMP         L$246 
15F6                          L$245:
15F6    8B 9C 1C 02               MOV         BX,word ptr 0x21c[SI] 
15FA    8B 8C 1E 02               MOV         CX,word ptr 0x21e[SI] 
15FE                          L$246:
15FE    89 5E F8                  MOV         word ptr -0x8[BP],BX 
1601    89 CF                     MOV         DI,CX 
1603    C6 46 FE 01               MOV         byte ptr -0x2[BP],0x01 
1607    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
160A    8B 84 08 02               MOV         AX,word ptr 0x208[SI] 
160E    99                        CWD         
160F    2B C2                     SUB         AX,DX 
1611    D1 F8                     SAR         AX,0x01 
1613    03 84 04 02               ADD         AX,word ptr 0x204[SI] 
1617    8B 94 06 02               MOV         DX,word ptr 0x206[SI] 
161B    83 C2 08                  ADD         DX,0x0008 
161E    85 C9                     TEST        CX,CX 
1620    75 04                     JNE         L$247 
1622    85 DB                     TEST        BX,BX 
1624    74 54                     JE          L$250 
1626                          L$247:
1626    89 F0                     MOV         AX,SI 
1628    8C DA                     MOV         DX,DS 
162A    0E                        PUSH        CS 
162B    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
162E    84 C0                     TEST        AL,AL 
1630    75 06                     JNE         L$248 
1632    C6 46 FC 01               MOV         byte ptr -0x4[BP],0x01 
1636    EB 04                     JMP         L$249 
1638                          L$248:
1638    C6 46 FC 00               MOV         byte ptr -0x4[BP],0x00 
163C                          L$249:
163C    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
163F    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
1642    8C D1                     MOV         CX,SS 
1644    8D 5E F0                  LEA         BX,-0x10[BP] 
1647    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
164A    89 FA                     MOV         DX,DI 
164C    9A 00 00 00 00            CALL        void far Node::CalculateEncapsulatingRect( Rect far & ) 
1651    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1654    40                        INC         AX 
1655    40                        INC         AX 
1656    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
1659    03 56 F6                  ADD         DX,word ptr -0xa[BP] 
165C    42                        INC         DX 
165D    80 7E FC 00               CMP         byte ptr -0x4[BP],0x00 
1661    74 17                     JE          L$250 
1663    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
1666    8B 9C 04 02               MOV         BX,word ptr 0x204[SI] 
166A    2B 9C 68 02               SUB         BX,word ptr 0x268[SI] 
166E    01 D8                     ADD         AX,BX 
1670    8B 9C 06 02               MOV         BX,word ptr 0x206[SI] 
1674    2B 9C 6A 02               SUB         BX,word ptr 0x26a[SI] 
1678    01 DA                     ADD         DX,BX 
167A                          L$250:
167A    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
167E    74 04                     JE          L$251 
1680    B3 01                     MOV         BL,0x01 
1682    EB 02                     JMP         L$252 
1684                          L$251:
1684    30 DB                     XOR         BL,BL 
1686                          L$252:
1686    30 FF                     XOR         BH,BH 
1688    53                        PUSH        BX 
1689    57                        PUSH        DI 
168A    FF 76 F8                  PUSH        word ptr -0x8[BP] 
168D    89 D1                     MOV         CX,DX 
168F    89 C3                     MOV         BX,AX 
1691    89 F0                     MOV         AX,SI 
1693    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
1696    0E                        PUSH        CS 
1697    E8 00 00                  CALL        void far AppInterface::OpenContextMenu( int, int, Node far *, bool ) 
169A    E9 07 27                  JMP         L$514 

Routine Size: 206 bytes,    Routine Base: Interface_TEXT + 15CF

169D                          void far AppInterface::CloseContextMenu( bool ):
169D    56                        PUSH        SI 
169E    89 C6                     MOV         SI,AX 
16A0    8E DA                     MOV         DS,DX 
16A2    80 BC 28 02 00            CMP         byte ptr 0x228[SI],0x00 
16A7    74 37                     JE          L$253 
16A9    05 38 02                  ADD         AX,0x0238 
16AC    52                        PUSH        DX 
16AD    50                        PUSH        AX 
16AE    88 D8                     MOV         AL,BL 
16B0    30 E4                     XOR         AH,AH 
16B2    50                        PUSH        AX 
16B3    B8 00 00                  MOV         AX,Interface_DATA2 
16B6    50                        PUSH        AX 
16B7    B8 F3 01                  MOV         AX,offset L$557 
16BA    50                        PUSH        AX 
16BB    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
16C0    83 C4 0A                  ADD         SP,0x000a 
16C3    8E DA                     MOV         DS,DX 
16C5    C6 84 28 02 00            MOV         byte ptr 0x228[SI],0x00 
16CA    C7 84 34 02 00 00         MOV         word ptr 0x234[SI],0x0000 
16D0    C7 84 36 02 00 00         MOV         word ptr 0x236[SI],0x0000 
16D6    84 DB                     TEST        BL,BL 
16D8    74 06                     JE          L$253 
16DA    89 F0                     MOV         AX,SI 
16DC    0E                        PUSH        CS 
16DD    E8 00 00                  CALL        void far AppInterface::RedrawAfterContextMenu() 
16E0                          L$253:
16E0    5E                        POP         SI 
16E1    CB                        RETF        

Routine Size: 69 bytes,    Routine Base: Interface_TEXT + 169D

16E2                          void far AppInterface::RedrawAfterContextMenu():
16E2    53                        PUSH        BX 
16E3    51                        PUSH        CX 
16E4    56                        PUSH        SI 
16E5    57                        PUSH        DI 
16E6    55                        PUSH        BP 
16E7    89 E5                     MOV         BP,SP 
16E9    83 EC 12                  SUB         SP,0x0012 
16EC    89 C6                     MOV         SI,AX 
16EE    89 56 FC                  MOV         word ptr -0x4[BP],DX 
16F1    8E DA                     MOV         DS,DX 
16F3    8B BC 2A 02               MOV         DI,word ptr 0x22a[SI] 
16F7    8B 84 2C 02               MOV         AX,word ptr 0x22c[SI] 
16FB    89 46 F8                  MOV         word ptr -0x8[BP],AX 
16FE    8B 84 2E 02               MOV         AX,word ptr 0x22e[SI] 
1702    01 F8                     ADD         AX,DI 
1704    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1707    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
170A    03 84 30 02               ADD         AX,word ptr 0x230[SI] 
170E    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1711    3B 7E FA                  CMP         DI,word ptr -0x6[BP] 
1714    7C 03                     JL          L$255 
1716                          L$254:
1716    E9 8B 26                  JMP         L$514 
1719                          L$255:
1719    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
171C    7E F8                     JLE         L$254 
171E    85 FF                     TEST        DI,DI 
1720    7D 02                     JGE         L$256 
1722    31 FF                     XOR         DI,DI 
1724                          L$256:
1724    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
1728    7D 05                     JGE         L$257 
172A    C7 46 F8 00 00            MOV         word ptr -0x8[BP],0x0000 
172F                          L$257:
172F    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
1734    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
1737    3B 07                     CMP         AX,word ptr [BX] 
1739    7E 05                     JLE         L$258 
173B    8B 07                     MOV         AX,word ptr [BX] 
173D    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1740                          L$258:
1740    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
1745    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1748    3B 47 02                  CMP         AX,word ptr 0x2[BX] 
174B    7E 06                     JLE         L$259 
174D    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
1750    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1753                          L$259:
1753    3B 7E FA                  CMP         DI,word ptr -0x6[BP] 
1756    7D BE                     JGE         L$254 
1758    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
175B    3B 46 F8                  CMP         AX,word ptr -0x8[BP] 
175E    7E B6                     JLE         L$254 
1760    89 7E EE                  MOV         word ptr -0x12[BP],DI 
1763    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1766    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1769    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
176C    89 46 F0                  MOV         word ptr -0x10[BP],AX 
176F    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
1772    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1775    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1778    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
177C    39 C7                     CMP         DI,AX 
177E    7D 03                     JGE         L$260 
1780    89 46 EE                  MOV         word ptr -0x12[BP],AX 
1783                          L$260:
1783    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1786    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1789    3B 84 06 02               CMP         AX,word ptr 0x206[SI] 
178D    7D 07                     JGE         L$261 
178F    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
1793    89 46 F2                  MOV         word ptr -0xe[BP],AX 
1796                          L$261:
1796    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1799    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
179D    03 84 08 02               ADD         AX,word ptr 0x208[SI] 
17A1    3B 46 F0                  CMP         AX,word ptr -0x10[BP] 
17A4    7D 03                     JGE         L$262 
17A6    89 46 F0                  MOV         word ptr -0x10[BP],AX 
17A9                          L$262:
17A9    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
17AC    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
17B0    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
17B4    3B 46 F4                  CMP         AX,word ptr -0xc[BP] 
17B7    7D 03                     JGE         L$263 
17B9    89 46 F4                  MOV         word ptr -0xc[BP],AX 
17BC                          L$263:
17BC    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
17BF    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
17C2    7E 0C                     JLE         L$264 
17C4    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
17C7    3B 46 F2                  CMP         AX,word ptr -0xe[BP] 
17CA    7E 04                     JLE         L$264 
17CC    B2 01                     MOV         DL,0x01 
17CE    EB 02                     JMP         L$265 
17D0                          L$264:
17D0    30 D2                     XOR         DL,DL 
17D2                          L$265:
17D2    88 56 FE                  MOV         byte ptr -0x2[BP],DL 
17D5    88 D0                     MOV         AL,DL 
17D7    30 E4                     XOR         AH,AH 
17D9    50                        PUSH        AX 
17DA    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
17DD    2B 46 F8                  SUB         AX,word ptr -0x8[BP] 
17E0    50                        PUSH        AX 
17E1    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
17E4    29 F8                     SUB         AX,DI 
17E6    50                        PUSH        AX 
17E7    FF 76 F8                  PUSH        word ptr -0x8[BP] 
17EA    57                        PUSH        DI 
17EB    B8 00 00                  MOV         AX,Interface_DATA2 
17EE    50                        PUSH        AX 
17EF    B8 17 02                  MOV         AX,offset L$558 
17F2    50                        PUSH        AX 
17F3    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
17F8    83 C4 0E                  ADD         SP,0x000e 
17FB    84 D2                     TEST        DL,DL 
17FD    74 1F                     JE          L$266 
17FF    FF 76 F4                  PUSH        word ptr -0xc[BP] 
1802    FF 76 F0                  PUSH        word ptr -0x10[BP] 
1805    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
1808    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
180C    8B 94 16 02               MOV         DX,word ptr 0x216[SI] 
1810    05 E0 02                  ADD         AX,0x02e0 
1813    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
1816    8B 5E EE                  MOV         BX,word ptr -0x12[BP] 
1819    9A 00 00 00 00            CALL        void far PageRenderer::MarkScreenRegionDirty( int, int, int, int ) 
181E                          L$266:
181E    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
1822    75 0D                     JNE         L$267 
1824    FF 76 F6                  PUSH        word ptr -0xa[BP] 
1827    FF 76 FA                  PUSH        word ptr -0x6[BP] 
182A    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
182D    89 FB                     MOV         BX,DI 
182F    EB 62                     JMP         L$271 
1831                          L$267:
1831    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
1834    3B 46 F2                  CMP         AX,word ptr -0xe[BP] 
1837    7D 13                     JGE         L$268 
1839    FF 76 F2                  PUSH        word ptr -0xe[BP] 
183C    FF 76 FA                  PUSH        word ptr -0x6[BP] 
183F    89 C1                     MOV         CX,AX 
1841    89 FB                     MOV         BX,DI 
1843    89 F0                     MOV         AX,SI 
1845    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1848    0E                        PUSH        CS 
1849    E8 00 00                  CALL        void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ) 
184C                          L$268:
184C    8B 46 F4                  MOV         AX,word ptr -0xc[BP] 
184F    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
1852    7D 13                     JGE         L$269 
1854    FF 76 F6                  PUSH        word ptr -0xa[BP] 
1857    FF 76 FA                  PUSH        word ptr -0x6[BP] 
185A    89 C1                     MOV         CX,AX 
185C    89 FB                     MOV         BX,DI 
185E    89 F0                     MOV         AX,SI 
1860    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1863    0E                        PUSH        CS 
1864    E8 00 00                  CALL        void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ) 
1867                          L$269:
1867    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
186A    39 C7                     CMP         DI,AX 
186C    7D 12                     JGE         L$270 
186E    FF 76 F4                  PUSH        word ptr -0xc[BP] 
1871    50                        PUSH        AX 
1872    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
1875    89 FB                     MOV         BX,DI 
1877    89 F0                     MOV         AX,SI 
1879    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
187C    0E                        PUSH        CS 
187D    E8 00 00                  CALL        void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ) 
1880                          L$270:
1880    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1883    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
1886    7D 14                     JGE         L$272 
1888    FF 76 F4                  PUSH        word ptr -0xc[BP] 
188B    FF 76 FA                  PUSH        word ptr -0x6[BP] 
188E    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
1891    89 C3                     MOV         BX,AX 
1893                          L$271:
1893    89 F0                     MOV         AX,SI 
1895    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
1898    0E                        PUSH        CS 
1899    E8 00 00                  CALL        void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ) 
189C                          L$272:
189C    E9 05 25                  JMP         L$514 

Routine Size: 445 bytes,    Routine Base: Interface_TEXT + 16E2

189F                          void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int ):
189F    56                        PUSH        SI 
18A0    57                        PUSH        DI 
18A1    55                        PUSH        BP 
18A2    89 E5                     MOV         BP,SP 
18A4    83 EC 10                  SUB         SP,0x0010 
18A7    50                        PUSH        AX 
18A8    52                        PUSH        DX 
18A9    89 DE                     MOV         SI,BX 
18AB    3B 5E 0A                  CMP         BX,word ptr 0xa[BP] 
18AE    7C 03                     JL          L$274 
18B0                          L$273:
18B0    E9 8D 00                  JMP         L$275 
18B3                          L$274:
18B3    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
18B6    39 C1                     CMP         CX,AX 
18B8    7D F6                     JGE         L$273 
18BA    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
18BF    8B 7F 04                  MOV         DI,word ptr 0x4[BX] 
18C2    8B 5F 06                  MOV         BX,word ptr 0x6[BX] 
18C5    89 7E F0                  MOV         word ptr -0x10[BP],DI 
18C8    89 5E F2                  MOV         word ptr -0xe[BP],BX 
18CB    89 76 F4                  MOV         word ptr -0xc[BP],SI 
18CE    89 4E F6                  MOV         word ptr -0xa[BP],CX 
18D1    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
18D4    89 5E F8                  MOV         word ptr -0x8[BP],BX 
18D7    89 46 FA                  MOV         word ptr -0x6[BP],AX 
18DA    31 C0                     XOR         AX,AX 
18DC    89 46 FC                  MOV         word ptr -0x4[BP],AX 
18DF    89 46 FE                  MOV         word ptr -0x2[BP],AX 
18E2    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
18E7    C4 3F                     LES         DI,dword ptr [BX] 
18E9    89 D8                     MOV         AX,BX 
18EB    8C DA                     MOV         DX,DS 
18ED    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
18F1    C5 5E F0                  LDS         BX,dword ptr -0x10[BP] 
18F4    C4 7F 0A                  LES         DI,dword ptr 0xa[BX] 
18F7    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
18FC    8A 5F 08                  MOV         BL,byte ptr 0x8[BX] 
18FF    30 FF                     XOR         BH,BH 
1901    53                        PUSH        BX 
1902    8B 5E 0C                  MOV         BX,word ptr 0xc[BP] 
1905    29 CB                     SUB         BX,CX 
1907    53                        PUSH        BX 
1908    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
190B    29 F3                     SUB         BX,SI 
190D    53                        PUSH        BX 
190E    51                        PUSH        CX 
190F    56                        PUSH        SI 
1910    8C D1                     MOV         CX,SS 
1912    8D 5E F0                  LEA         BX,-0x10[BP] 
1915    8B 46 F0                  MOV         AX,word ptr -0x10[BP] 
1918    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
191B    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
191F    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1924    C4 37                     LES         SI,dword ptr [BX] 
1926    89 D8                     MOV         AX,BX 
1928    8C DA                     MOV         DX,DS 
192A    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
192E    31 DB                     XOR         BX,BX 
1930    53                        PUSH        BX 
1931    8C D1                     MOV         CX,SS 
1933    8D 5E F0                  LEA         BX,-0x10[BP] 
1936    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
1939    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
193C    0E                        PUSH        CS 
193D    E8 00 00                  CALL        void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool ) 
1940                          L$275:
1940    89 EC                     MOV         SP,BP 
1942                          L$276:
1942    5D                        POP         BP 
1943    5F                        POP         DI 
1944    5E                        POP         SI 
1945    CA 04 00                  RETF        0x0004 

Routine Size: 169 bytes,    Routine Base: Interface_TEXT + 189F

1948                          void far AppInterface::DrawContextMenu():
1948    53                        PUSH        BX 
1949    51                        PUSH        CX 
194A    56                        PUSH        SI 
194B    57                        PUSH        DI 
194C    55                        PUSH        BP 
194D    89 E5                     MOV         BP,SP 
194F    83 EC 38                  SUB         SP,0x0038 
1952    50                        PUSH        AX 
1953    52                        PUSH        DX 
1954    8E DA                     MOV         DS,DX 
1956    89 C3                     MOV         BX,AX 
1958    80 BF 28 02 00            CMP         byte ptr 0x228[BX],0x00 
195D    75 03                     JNE         L$277 
195F    E9 42 24                  JMP         L$514 
1962                          L$277:
1962    31 C9                     XOR         CX,CX 
1964    BB 01 00                  MOV         BX,0x0001 
1967    B8 00 00                  MOV         AX,offset DataPack far Assets 
196A    8C D2                     MOV         DX,SS 
196C    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
1971    89 46 F6                  MOV         word ptr -0xa[BP],AX 
1974    89 56 F8                  MOV         word ptr -0x8[BP],DX 
1977    B9 0E 00                  MOV         CX,0x000e 
197A    16                        PUSH        SS 
197B    07                        POP         ES 
197C    8D 7E C8                  LEA         DI,-0x38[BP] 
197F    16                        PUSH        SS 
1980    1F                        POP         DS 
1981    BE 00 00                  MOV         SI,offset char const far * const far AppInterface::void far DrawContextMenu()::.0::__staticinit[] 
1984    F3 A5                     REP MOVSW   
1986    8B 46 C4                  MOV         AX,word ptr -0x3c[BP] 
1989    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
198C    8B 46 C6                  MOV         AX,word ptr -0x3a[BP] 
198F    05 38 02                  ADD         AX,0x0238 
1992    89 46 E0                  MOV         word ptr -0x20[BP],AX 
1995    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
199A    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
199D    8B 57 06                  MOV         DX,word ptr 0x6[BX] 
19A0    8B 0F                     MOV         CX,word ptr [BX] 
19A2    8B 77 02                  MOV         SI,word ptr 0x2[BX] 
19A5    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
19A8    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
19AB    31 C0                     XOR         AX,AX 
19AD    89 46 E8                  MOV         word ptr -0x18[BP],AX 
19B0    89 46 EA                  MOV         word ptr -0x16[BP],AX 
19B3    89 4E EC                  MOV         word ptr -0x14[BP],CX 
19B6    89 76 EE                  MOV         word ptr -0x12[BP],SI 
19B9    89 46 F0                  MOV         word ptr -0x10[BP],AX 
19BC    89 46 F2                  MOV         word ptr -0xe[BP],AX 
19BF    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
19C2    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
19C5    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
19C8    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
19CB    36 C5 36 00 00            LDS         SI,dword ptr SS:InputDriver far * far Platform::input 
19D0    C4 1C                     LES         BX,dword ptr [SI] 
19D2    89 F0                     MOV         AX,SI 
19D4    8C DA                     MOV         DX,DS 
19D6    26 FF 5F 0C               CALL        dword ptr ES:0xc[BX] 
19DA    C5 5E E4                  LDS         BX,dword ptr -0x1c[BP] 
19DD    C4 77 0A                  LES         SI,dword ptr 0xa[BX] 
19E0    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
19E3    30 E4                     XOR         AH,AH 
19E5    50                        PUSH        AX 
19E6    8E 5E C4                  MOV         DS,word ptr -0x3c[BP] 
19E9    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
19EC    FF B7 30 02               PUSH        word ptr 0x230[BX] 
19F0    FF B7 2E 02               PUSH        word ptr 0x22e[BX] 
19F4    FF B7 2C 02               PUSH        word ptr 0x22c[BX] 
19F8    FF B7 2A 02               PUSH        word ptr 0x22a[BX] 
19FC    8C D1                     MOV         CX,SS 
19FE    8D 5E E4                  LEA         BX,-0x1c[BP] 
1A01    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
1A04    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1A07    26 FF 5C 0C               CALL        dword ptr ES:0xc[SI] 
1A0B    C5 76 E4                  LDS         SI,dword ptr -0x1c[BP] 
1A0E    8B 74 0A                  MOV         SI,word ptr 0xa[SI] 
1A11    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
1A14    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1A17    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1A1A    88 46 F4                  MOV         byte ptr -0xc[BP],AL 
1A1D    C6 46 F5 00               MOV         byte ptr -0xb[BP],0x00 
1A21    FF 76 F4                  PUSH        word ptr -0xc[BP] 
1A24    8E 46 C4                  MOV         ES,word ptr -0x3c[BP] 
1A27    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
1A2A    26 FF B7 2E 02            PUSH        word ptr ES:0x22e[BX] 
1A2F    26 FF B7 2C 02            PUSH        word ptr ES:0x22c[BX] 
1A34    26 FF B7 2A 02            PUSH        word ptr ES:0x22a[BX] 
1A39    8C D1                     MOV         CX,SS 
1A3B    8D 5E E4                  LEA         BX,-0x1c[BP] 
1A3E    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
1A41    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1A44    FF 5C 04                  CALL        dword ptr 0x4[SI] 
1A47    C5 76 E4                  LDS         SI,dword ptr -0x1c[BP] 
1A4A    8B 74 0A                  MOV         SI,word ptr 0xa[SI] 
1A4D    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
1A50    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1A53    FF 76 F4                  PUSH        word ptr -0xc[BP] 
1A56    8E 46 C4                  MOV         ES,word ptr -0x3c[BP] 
1A59    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
1A5C    26 FF B7 2E 02            PUSH        word ptr ES:0x22e[BX] 
1A61    26 8B 87 2C 02            MOV         AX,word ptr ES:0x22c[BX] 
1A66    26 03 87 30 02            ADD         AX,word ptr ES:0x230[BX] 
1A6B    48                        DEC         AX 
1A6C    50                        PUSH        AX 
1A6D    26 FF B7 2A 02            PUSH        word ptr ES:0x22a[BX] 
1A72    8C D1                     MOV         CX,SS 
1A74    8D 5E E4                  LEA         BX,-0x1c[BP] 
1A77    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
1A7A    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1A7D    FF 5C 04                  CALL        dword ptr 0x4[SI] 
1A80    C5 76 E4                  LDS         SI,dword ptr -0x1c[BP] 
1A83    8B 74 0A                  MOV         SI,word ptr 0xa[SI] 
1A86    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
1A89    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1A8C    FF 76 F4                  PUSH        word ptr -0xc[BP] 
1A8F    8E 46 C4                  MOV         ES,word ptr -0x3c[BP] 
1A92    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
1A95    26 8B 87 30 02            MOV         AX,word ptr ES:0x230[BX] 
1A9A    48                        DEC         AX 
1A9B    48                        DEC         AX 
1A9C    50                        PUSH        AX 
1A9D    26 8B 87 2C 02            MOV         AX,word ptr ES:0x22c[BX] 
1AA2    40                        INC         AX 
1AA3    50                        PUSH        AX 
1AA4    26 FF B7 2A 02            PUSH        word ptr ES:0x22a[BX] 
1AA9    8C D1                     MOV         CX,SS 
1AAB    8D 5E E4                  LEA         BX,-0x1c[BP] 
1AAE    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
1AB1    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1AB4    FF 5C 08                  CALL        dword ptr 0x8[SI] 
1AB7    C5 76 E4                  LDS         SI,dword ptr -0x1c[BP] 
1ABA    8B 74 0A                  MOV         SI,word ptr 0xa[SI] 
1ABD    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
1AC0    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1AC3    FF 76 F4                  PUSH        word ptr -0xc[BP] 
1AC6    8E 46 C4                  MOV         ES,word ptr -0x3c[BP] 
1AC9    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
1ACC    26 8B 87 30 02            MOV         AX,word ptr ES:0x230[BX] 
1AD1    48                        DEC         AX 
1AD2    48                        DEC         AX 
1AD3    50                        PUSH        AX 
1AD4    26 8B 87 2C 02            MOV         AX,word ptr ES:0x22c[BX] 
1AD9    40                        INC         AX 
1ADA    50                        PUSH        AX 
1ADB    26 8B 87 2A 02            MOV         AX,word ptr ES:0x22a[BX] 
1AE0    26 03 87 2E 02            ADD         AX,word ptr ES:0x22e[BX] 
1AE5    48                        DEC         AX 
1AE6    50                        PUSH        AX 
1AE7    8C D1                     MOV         CX,SS 
1AE9    8D 5E E4                  LEA         BX,-0x1c[BP] 
1AEC    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
1AEF    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1AF2    FF 5C 08                  CALL        dword ptr 0x8[SI] 
1AF5    8E 5E C4                  MOV         DS,word ptr -0x3c[BP] 
1AF8    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
1AFB    8B 87 2C 02               MOV         AX,word ptr 0x22c[BX] 
1AFF    40                        INC         AX 
1B00    89 46 FA                  MOV         word ptr -0x6[BP],AX 
1B03    31 F6                     XOR         SI,SI 
1B05    EB 1D                     JMP         L$281 
1B07                          L$278:
1B07    C5 5E F6                  LDS         BX,dword ptr -0xa[BP] 
1B0A    8A 87 60 04               MOV         AL,byte ptr 0x460[BX] 
1B0E    30 E4                     XOR         AH,AH 
1B10    01 46 FA                  ADD         word ptr -0x6[BP],AX 
1B13    46                        INC         SI 
1B14    83 FE 07                  CMP         SI,0x0007 
1B17    7C 03                     JL          L$279 
1B19    E9 79 22                  JMP         L$513 
1B1C                          L$279:
1B1C    83 FE 04                  CMP         SI,0x0004 
1B1F    7C 03                     JL          L$281 
1B21                          L$280:
1B21    E9 98 00                  JMP         L$283 
1B24                          L$281:
1B24    8E 5E C4                  MOV         DS,word ptr -0x3c[BP] 
1B27    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
1B2A    3B B7 32 02               CMP         SI,word ptr 0x232[BX] 
1B2E    75 F1                     JNE         L$280 
1B30    C5 7E E4                  LDS         DI,dword ptr -0x1c[BP] 
1B33    8B 7D 0A                  MOV         DI,word ptr 0xa[DI] 
1B36    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
1B39    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1B3C    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1B3F    30 E4                     XOR         AH,AH 
1B41    50                        PUSH        AX 
1B42    C4 5E F6                  LES         BX,dword ptr -0xa[BP] 
1B45    26 8A 87 60 04            MOV         AL,byte ptr ES:0x460[BX] 
1B4A    50                        PUSH        AX 
1B4B    8E 46 C4                  MOV         ES,word ptr -0x3c[BP] 
1B4E    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
1B51    26 8B 87 2E 02            MOV         AX,word ptr ES:0x22e[BX] 
1B56    48                        DEC         AX 
1B57    48                        DEC         AX 
1B58    50                        PUSH        AX 
1B59    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1B5C    26 8B 87 2A 02            MOV         AX,word ptr ES:0x22a[BX] 
1B61    40                        INC         AX 
1B62    50                        PUSH        AX 
1B63    8C D1                     MOV         CX,SS 
1B65    8D 5E E4                  LEA         BX,-0x1c[BP] 
1B68    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
1B6B    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1B6E    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
1B71    C5 5E E4                  LDS         BX,dword ptr -0x1c[BP] 
1B74    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
1B77    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1B7A    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1B7D    31 C0                     XOR         AX,AX 
1B7F    50                        PUSH        AX 
1B80    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1B83                          L$282:
1B83    50                        PUSH        AX 
1B84    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1B87    8E 46 C4                  MOV         ES,word ptr -0x3c[BP] 
1B8A    8B 5E C6                  MOV         BX,word ptr -0x3a[BP] 
1B8D    26 8B 87 2A 02            MOV         AX,word ptr ES:0x22a[BX] 
1B92    05 03 00                  ADD         AX,0x0003 
1B95    50                        PUSH        AX 
1B96    89 F7                     MOV         DI,SI 
1B98    D1 E7                     SHL         DI,0x01 
1B9A    D1 E7                     SHL         DI,0x01 
1B9C    FF 73 CA                  PUSH        word ptr -0x36[BP+DI] 
1B9F    FF 73 C8                  PUSH        word ptr -0x38[BP+DI] 
1BA2    FF 76 F8                  PUSH        word ptr -0x8[BP] 
1BA5    FF 76 F6                  PUSH        word ptr -0xa[BP] 
1BA8    8C D1                     MOV         CX,SS 
1BAA    8D 5E E4                  LEA         BX,-0x1c[BP] 
1BAD    8B 46 E4                  MOV         AX,word ptr -0x1c[BP] 
1BB0    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
1BB3    8B 7E F4                  MOV         DI,word ptr -0xc[BP] 
1BB6    FF 5D 14                  CALL        dword ptr 0x14[DI] 
1BB9    E9 4B FF                  JMP         L$278 
1BBC                          L$283:
1BBC    C5 5E E4                  LDS         BX,dword ptr -0x1c[BP] 
1BBF    8B 47 0A                  MOV         AX,word ptr 0xa[BX] 
1BC2    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1BC5    8E 5F 0C                  MOV         DS,word ptr 0xc[BX] 
1BC8    31 C0                     XOR         AX,AX 
1BCA    50                        PUSH        AX 
1BCB    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1BCE    EB B3                     JMP         L$282 

Routine Size: 648 bytes,    Routine Base: Interface_TEXT + 1948

1BD0                          void far AppInterface::DrawContextMenuRow( int ):
1BD0    51                        PUSH        CX 
1BD1    56                        PUSH        SI 
1BD2    57                        PUSH        DI 
1BD3    55                        PUSH        BP 
1BD4    89 E5                     MOV         BP,SP 
1BD6    83 EC 3A                  SUB         SP,0x003a 
1BD9    50                        PUSH        AX 
1BDA    52                        PUSH        DX 
1BDB    53                        PUSH        BX 
1BDC    8E DA                     MOV         DS,DX 
1BDE    89 C3                     MOV         BX,AX 
1BE0    80 BF 28 02 00            CMP         byte ptr 0x228[BX],0x00 
1BE5    75 03                     JNE         L$285 
1BE7                          L$284:
1BE7    E9 E8 01                  JMP         L$288 
1BEA                          L$285:
1BEA    8B 46 C0                  MOV         AX,word ptr -0x40[BP] 
1BED    85 C0                     TEST        AX,AX 
1BEF    7C F6                     JL          L$284 
1BF1    3D 07 00                  CMP         AX,0x0007 
1BF4    7D F1                     JGE         L$284 
1BF6    31 C9                     XOR         CX,CX 
1BF8    BB 01 00                  MOV         BX,0x0001 
1BFB    B8 00 00                  MOV         AX,offset DataPack far Assets 
1BFE    8C D2                     MOV         DX,SS 
1C00    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
1C05    89 46 F8                  MOV         word ptr -0x8[BP],AX 
1C08    89 56 FA                  MOV         word ptr -0x6[BP],DX 
1C0B    89 46 F4                  MOV         word ptr -0xc[BP],AX 
1C0E    89 56 F6                  MOV         word ptr -0xa[BP],DX 
1C11    B9 0E 00                  MOV         CX,0x000e 
1C14    16                        PUSH        SS 
1C15    07                        POP         ES 
1C16    8D 7E C6                  LEA         DI,-0x3a[BP] 
1C19    16                        PUSH        SS 
1C1A    1F                        POP         DS 
1C1B    BE 00 00                  MOV         SI,offset char const far * const far AppInterface::void far DrawContextMenuRow( int )::.0::__staticinit[] 
1C1E    F3 A5                     REP MOVSW   
1C20    8B 46 C2                  MOV         AX,word ptr -0x3e[BP] 
1C23    89 46 E0                  MOV         word ptr -0x20[BP],AX 
1C26    8B 5E C4                  MOV         BX,word ptr -0x3c[BP] 
1C29    81 C3 38 02               ADD         BX,0x0238 
1C2D    89 5E DE                  MOV         word ptr -0x22[BP],BX 
1C30    8E DA                     MOV         DS,DX 
1C32    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
1C35    8A 9F 60 04               MOV         BL,byte ptr 0x460[BX] 
1C39    30 FF                     XOR         BH,BH 
1C3B    8B 46 C0                  MOV         AX,word ptr -0x40[BP] 
1C3E    40                        INC         AX 
1C3F    F7 EB                     IMUL        BX 
1C41    8E 5E C2                  MOV         DS,word ptr -0x3e[BP] 
1C44    8B 76 C4                  MOV         SI,word ptr -0x3c[BP] 
1C47    8B 8C 2C 02               MOV         CX,word ptr 0x22c[SI] 
1C4B    41                        INC         CX 
1C4C    89 CA                     MOV         DX,CX 
1C4E    01 C2                     ADD         DX,AX 
1C50    89 56 F2                  MOV         word ptr -0xe[BP],DX 
1C53    8B B4 2A 02               MOV         SI,word ptr 0x22a[SI] 
1C57    8B 7E C4                  MOV         DI,word ptr -0x3c[BP] 
1C5A    03 B5 2E 02               ADD         SI,word ptr 0x22e[DI] 
1C5E    8B 46 C0                  MOV         AX,word ptr -0x40[BP] 
1C61    F7 EB                     IMUL        BX 
1C63    89 CA                     MOV         DX,CX 
1C65    01 C2                     ADD         DX,AX 
1C67    89 FB                     MOV         BX,DI 
1C69    8B BF 2A 02               MOV         DI,word ptr 0x22a[BX] 
1C6D    47                        INC         DI 
1C6E    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
1C73    4E                        DEC         SI 
1C74    8B 47 04                  MOV         AX,word ptr 0x4[BX] 
1C77    8B 4F 06                  MOV         CX,word ptr 0x6[BX] 
1C7A    89 46 E2                  MOV         word ptr -0x1e[BP],AX 
1C7D    89 4E E4                  MOV         word ptr -0x1c[BP],CX 
1C80    89 7E E6                  MOV         word ptr -0x1a[BP],DI 
1C83    89 56 E8                  MOV         word ptr -0x18[BP],DX 
1C86    89 76 EA                  MOV         word ptr -0x16[BP],SI 
1C89    8B 46 F2                  MOV         AX,word ptr -0xe[BP] 
1C8C    89 46 EC                  MOV         word ptr -0x14[BP],AX 
1C8F    31 C0                     XOR         AX,AX 
1C91    89 46 EE                  MOV         word ptr -0x12[BP],AX 
1C94    89 46 F0                  MOV         word ptr -0x10[BP],AX 
1C97    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
1C9A    88 46 FC                  MOV         byte ptr -0x4[BP],AL 
1C9D    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
1CA0    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
1CA3    C5 5E F8                  LDS         BX,dword ptr -0x8[BP] 
1CA6    8A 9F 60 04               MOV         BL,byte ptr 0x460[BX] 
1CAA    30 FF                     XOR         BH,BH 
1CAC    8B 46 C0                  MOV         AX,word ptr -0x40[BP] 
1CAF    F7 EB                     IMUL        BX 
1CB1    8E 5E C2                  MOV         DS,word ptr -0x3e[BP] 
1CB4    8B 5E C4                  MOV         BX,word ptr -0x3c[BP] 
1CB7    8B B7 2C 02               MOV         SI,word ptr 0x22c[BX] 
1CBB    46                        INC         SI 
1CBC    01 C6                     ADD         SI,AX 
1CBE    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1CC3    C4 3F                     LES         DI,dword ptr [BX] 
1CC5    89 D8                     MOV         AX,BX 
1CC7    8C DA                     MOV         DX,DS 
1CC9    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
1CCD    8B 46 C0                  MOV         AX,word ptr -0x40[BP] 
1CD0    3D 04 00                  CMP         AX,0x0004 
1CD3    7D 77                     JGE         L$286 
1CD5    8E 5E C2                  MOV         DS,word ptr -0x3e[BP] 
1CD8    8B 5E C4                  MOV         BX,word ptr -0x3c[BP] 
1CDB    3B 87 32 02               CMP         AX,word ptr 0x232[BX] 
1CDF    75 6B                     JNE         L$286 
1CE1    C5 5E E2                  LDS         BX,dword ptr -0x1e[BP] 
1CE4    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1CE7    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1CEA    30 E4                     XOR         AH,AH 
1CEC    50                        PUSH        AX 
1CED    C4 5E F8                  LES         BX,dword ptr -0x8[BP] 
1CF0    26 8A 87 60 04            MOV         AL,byte ptr ES:0x460[BX] 
1CF5    50                        PUSH        AX 
1CF6    8E 46 C2                  MOV         ES,word ptr -0x3e[BP] 
1CF9    8B 5E C4                  MOV         BX,word ptr -0x3c[BP] 
1CFC    26 8B 87 2E 02            MOV         AX,word ptr ES:0x22e[BX] 
1D01    48                        DEC         AX 
1D02    48                        DEC         AX 
1D03    50                        PUSH        AX 
1D04    56                        PUSH        SI 
1D05    26 8B 87 2A 02            MOV         AX,word ptr ES:0x22a[BX] 
1D0A    40                        INC         AX 
1D0B    50                        PUSH        AX 
1D0C    8C D1                     MOV         CX,SS 
1D0E    8D 5E E2                  LEA         BX,-0x1e[BP] 
1D11    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1D14    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1D17    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
1D1A    C5 5E E2                  LDS         BX,dword ptr -0x1e[BP] 
1D1D    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1D20    31 C0                     XOR         AX,AX 
1D22    50                        PUSH        AX 
1D23    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1D26    50                        PUSH        AX 
1D27    56                        PUSH        SI 
1D28    8E 46 C2                  MOV         ES,word ptr -0x3e[BP] 
1D2B    8B 5E C4                  MOV         BX,word ptr -0x3c[BP] 
1D2E    26 8B 87 2A 02            MOV         AX,word ptr ES:0x22a[BX] 
1D33    05 03 00                  ADD         AX,0x0003 
1D36    50                        PUSH        AX 
1D37    8B 76 C0                  MOV         SI,word ptr -0x40[BP] 
1D3A    D1 E6                     SHL         SI,0x01 
1D3C    D1 E6                     SHL         SI,0x01 
1D3E    FF 72 C8                  PUSH        word ptr -0x38[BP+SI] 
1D41    FF 72 C6                  PUSH        word ptr -0x3a[BP+SI] 
1D44    FF 76 FA                  PUSH        word ptr -0x6[BP] 
1D47    FF 76 F8                  PUSH        word ptr -0x8[BP] 
1D4A    EB 69                     JMP         L$287 
1D4C                          L$286:
1D4C    C5 5E E2                  LDS         BX,dword ptr -0x1e[BP] 
1D4F    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1D52    8A 46 FC                  MOV         AL,byte ptr -0x4[BP] 
1D55    30 E4                     XOR         AH,AH 
1D57    50                        PUSH        AX 
1D58    C4 5E F4                  LES         BX,dword ptr -0xc[BP] 
1D5B    26 8A 87 60 04            MOV         AL,byte ptr ES:0x460[BX] 
1D60    50                        PUSH        AX 
1D61    8E 46 C2                  MOV         ES,word ptr -0x3e[BP] 
1D64    8B 5E C4                  MOV         BX,word ptr -0x3c[BP] 
1D67    26 8B 87 2E 02            MOV         AX,word ptr ES:0x22e[BX] 
1D6C    48                        DEC         AX 
1D6D    48                        DEC         AX 
1D6E    50                        PUSH        AX 
1D6F    56                        PUSH        SI 
1D70    26 8B 87 2A 02            MOV         AX,word ptr ES:0x22a[BX] 
1D75    40                        INC         AX 
1D76    50                        PUSH        AX 
1D77    8C D1                     MOV         CX,SS 
1D79    8D 5E E2                  LEA         BX,-0x1e[BP] 
1D7C    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1D7F    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1D82    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
1D85    C5 5E E2                  LDS         BX,dword ptr -0x1e[BP] 
1D88    C5 7F 0A                  LDS         DI,dword ptr 0xa[BX] 
1D8B    31 C0                     XOR         AX,AX 
1D8D    50                        PUSH        AX 
1D8E    8A 46 FE                  MOV         AL,byte ptr -0x2[BP] 
1D91    50                        PUSH        AX 
1D92    56                        PUSH        SI 
1D93    8E 46 C2                  MOV         ES,word ptr -0x3e[BP] 
1D96    8B 5E C4                  MOV         BX,word ptr -0x3c[BP] 
1D99    26 8B 87 2A 02            MOV         AX,word ptr ES:0x22a[BX] 
1D9E    05 03 00                  ADD         AX,0x0003 
1DA1    50                        PUSH        AX 
1DA2    8B 76 C0                  MOV         SI,word ptr -0x40[BP] 
1DA5    D1 E6                     SHL         SI,0x01 
1DA7    D1 E6                     SHL         SI,0x01 
1DA9    FF 72 C8                  PUSH        word ptr -0x38[BP+SI] 
1DAC    FF 72 C6                  PUSH        word ptr -0x3a[BP+SI] 
1DAF    FF 76 F6                  PUSH        word ptr -0xa[BP] 
1DB2    FF 76 F4                  PUSH        word ptr -0xc[BP] 
1DB5                          L$287:
1DB5    8C D1                     MOV         CX,SS 
1DB7    8D 5E E2                  LEA         BX,-0x1e[BP] 
1DBA    8B 46 E2                  MOV         AX,word ptr -0x1e[BP] 
1DBD    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
1DC0    FF 5D 14                  CALL        dword ptr 0x14[DI] 
1DC3    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1DC8    C4 37                     LES         SI,dword ptr [BX] 
1DCA    89 D8                     MOV         AX,BX 
1DCC    8C DA                     MOV         DX,DS 
1DCE    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
1DD2                          L$288:
1DD2    89 EC                     MOV         SP,BP 
1DD4    5D                        POP         BP 
1DD5    5F                        POP         DI 
1DD6    5E                        POP         SI 
1DD7    59                        POP         CX 
1DD8    CB                        RETF        

Routine Size: 521 bytes,    Routine Base: Interface_TEXT + 1BD0

1DD9                          int far AppInterface::PickContextMenuAction( int, int ):
1DD9    56                        PUSH        SI 
1DDA    57                        PUSH        DI 
1DDB    55                        PUSH        BP 
1DDC    89 E5                     MOV         BP,SP 
1DDE    50                        PUSH        AX 
1DDF    89 C6                     MOV         SI,AX 
1DE1    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1DE4    89 CF                     MOV         DI,CX 
1DE6    8E DA                     MOV         DS,DX 
1DE8    80 BC 28 02 00            CMP         byte ptr 0x228[SI],0x00 
1DED    74 54                     JE          L$289 
1DEF    3B 9C 2A 02               CMP         BX,word ptr 0x22a[SI] 
1DF3    7C 4E                     JL          L$289 
1DF5    3B 8C 2C 02               CMP         CX,word ptr 0x22c[SI] 
1DF9    7C 48                     JL          L$289 
1DFB    8B 84 2A 02               MOV         AX,word ptr 0x22a[SI] 
1DFF    03 84 2E 02               ADD         AX,word ptr 0x22e[SI] 
1E03    39 C3                     CMP         BX,AX 
1E05    7D 3C                     JGE         L$289 
1E07    8B 84 2C 02               MOV         AX,word ptr 0x22c[SI] 
1E0B    03 84 30 02               ADD         AX,word ptr 0x230[SI] 
1E0F    39 C1                     CMP         CX,AX 
1E11    7D 30                     JGE         L$289 
1E13    31 C9                     XOR         CX,CX 
1E15    BB 01 00                  MOV         BX,0x0001 
1E18    B8 00 00                  MOV         AX,offset DataPack far Assets 
1E1B    8C D2                     MOV         DX,SS 
1E1D    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
1E22    89 C3                     MOV         BX,AX 
1E24    8E DA                     MOV         DS,DX 
1E26    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
1E29    89 F8                     MOV         AX,DI 
1E2B    26 2B 84 2C 02            SUB         AX,word ptr ES:0x22c[SI] 
1E30    8A 9F 60 04               MOV         BL,byte ptr 0x460[BX] 
1E34    30 FF                     XOR         BH,BH 
1E36    48                        DEC         AX 
1E37    99                        CWD         
1E38    F7 FB                     IDIV        BX 
1E3A    85 C0                     TEST        AX,AX 
1E3C    7C 05                     JL          L$289 
1E3E    3D 04 00                  CMP         AX,0x0004 
1E41    7C 03                     JL          L$290 
1E43                          L$289:
1E43    B8 FF FF                  MOV         AX,0xffff 
1E46                          L$290:
1E46    E9 0D 0F                  JMP         L$468 

Routine Size: 112 bytes,    Routine Base: Interface_TEXT + 1DD9

1E49                          bool far AppInterface::HandleContextMenuKey( short unsigned ):
1E49    51                        PUSH        CX 
1E4A    56                        PUSH        SI 
1E4B    89 C6                     MOV         SI,AX 
1E4D    89 D1                     MOV         CX,DX 
1E4F    89 D8                     MOV         AX,BX 
1E51    83 FB 20                  CMP         BX,0x0020 
1E54    72 54                     JB          L$295 
1E56    76 54                     JBE         L$296 
1E58    81 FB 00 4B               CMP         BX,0x4b00 
1E5C    72 6A                     JB          L$298 
1E5E    76 18                     JBE         L$292 
1E60    81 FB 00 50               CMP         BX,0x5000 
1E64    74 48                     JE          L$297 
1E66    81 FB 00 4D               CMP         BX,0x4d00 
1E6A    E9 82 00                  JMP         L$302 
1E6D                          L$291:
1E6D    BB 01 00                  MOV         BX,0x0001 
1E70    89 F0                     MOV         AX,SI 
1E72    0E                        PUSH        CS 
1E73    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
1E76    EB 2D                     JMP         L$294 
1E78                          L$292:
1E78    8E D9                     MOV         DS,CX 
1E7A    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1E7E    8D 47 FF                  LEA         AX,-0x1[BX] 
1E81    89 84 32 02               MOV         word ptr 0x232[SI],AX 
1E85    85 C0                     TEST        AX,AX 
1E87    7D 06                     JGE         L$293 
1E89    C7 84 32 02 03 00         MOV         word ptr 0x232[SI],0x0003 
1E8F                          L$293:
1E8F    89 F0                     MOV         AX,SI 
1E91    89 CA                     MOV         DX,CX 
1E93    0E                        PUSH        CS 
1E94    E8 00 00                  CALL        void far AppInterface::DrawContextMenuRow( int ) 
1E97    8E D9                     MOV         DS,CX 
1E99    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1E9D    89 F0                     MOV         AX,SI 
1E9F    89 CA                     MOV         DX,CX 
1EA1    0E                        PUSH        CS 
1EA2    E8 00 00                  CALL        void far AppInterface::DrawContextMenuRow( int ) 
1EA5                          L$294:
1EA5    B0 01                     MOV         AL,0x01 
1EA7    5E                        POP         SI 
1EA8    59                        POP         CX 
1EA9    CB                        RETF        
1EAA                          L$295:
1EAA    EB 36                     JMP         L$301 
1EAC                          L$296:
1EAC    EB 1C                     JMP         L$299 
1EAE                          L$297:
1EAE    8E D9                     MOV         DS,CX 
1EB0    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1EB4    8D 47 01                  LEA         AX,0x1[BX] 
1EB7    89 84 32 02               MOV         word ptr 0x232[SI],AX 
1EBB    3D 04 00                  CMP         AX,0x0004 
1EBE    7C CF                     JL          L$293 
1EC0    C7 84 32 02 00 00         MOV         word ptr 0x232[SI],0x0000 
1EC6    EB C7                     JMP         L$293 
1EC8                          L$298:
1EC8    EB 10                     JMP         L$300 
1ECA                          L$299:
1ECA    8E D9                     MOV         DS,CX 
1ECC    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1ED0    89 F0                     MOV         AX,SI 
1ED2    89 CA                     MOV         DX,CX 
1ED4    0E                        PUSH        CS 
1ED5    E8 00 00                  CALL        void far AppInterface::ExecuteContextMenuAction( int ) 
1ED8    EB CB                     JMP         L$294 
1EDA                          L$300:
1EDA    81 FB 00 48               CMP         BX,0x4800 
1EDE    74 98                     JE          L$292 
1EE0    EB 0F                     JMP         L$303 
1EE2                          L$301:
1EE2    83 FB 1B                  CMP         BX,0x001b 
1EE5    74 86                     JE          L$291 
1EE7    83 FB 0D                  CMP         BX,0x000d 
1EEA    74 DE                     JE          L$299 
1EEC    83 FB 09                  CMP         BX,0x0009 
1EEF                          L$302:
1EEF    74 BD                     JE          L$297 
1EF1                          L$303:
1EF1    30 C0                     XOR         AL,AL 
1EF3    5E                        POP         SI 
1EF4    59                        POP         CX 
1EF5    CB                        RETF        

Routine Size: 173 bytes,    Routine Base: Interface_TEXT + 1E49

1EF6                          void far AppInterface::UpdateContextMenu( int, int, int ):
1EF6    56                        PUSH        SI 
1EF7    57                        PUSH        DI 
1EF8    55                        PUSH        BP 
1EF9    89 E5                     MOV         BP,SP 
1EFB    83 EC 08                  SUB         SP,0x0008 
1EFE    89 C6                     MOV         SI,AX 
1F00    89 56 FE                  MOV         word ptr -0x2[BP],DX 
1F03    F6 46 0A 02               TEST        byte ptr 0xa[BP],0x02 
1F07    74 1D                     JE          L$304 
1F09    8E DA                     MOV         DS,DX 
1F0B    F6 84 20 02 02            TEST        byte ptr 0x220[SI],0x02 
1F10    75 14                     JNE         L$304 
1F12    BB 01 00                  MOV         BX,0x0001 
1F15    0E                        PUSH        CS 
1F16    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
1F19    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
1F1C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1F1F    89 84 20 02               MOV         word ptr 0x220[SI],AX 
1F23    E9 B1 00                  JMP         L$308 
1F26                          L$304:
1F26    89 F0                     MOV         AX,SI 
1F28    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1F2B    0E                        PUSH        CS 
1F2C    E8 00 00                  CALL        int far AppInterface::PickContextMenuAction( int, int ) 
1F2F    85 C0                     TEST        AX,AX 
1F31    7C 28                     JL          L$305 
1F33    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1F36    3B 84 32 02               CMP         AX,word ptr 0x232[SI] 
1F3A    74 1F                     JE          L$305 
1F3C    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1F40    89 84 32 02               MOV         word ptr 0x232[SI],AX 
1F44    89 F0                     MOV         AX,SI 
1F46    8C DA                     MOV         DX,DS 
1F48    0E                        PUSH        CS 
1F49    E8 00 00                  CALL        void far AppInterface::DrawContextMenuRow( int ) 
1F4C    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1F4F    8B 9C 32 02               MOV         BX,word ptr 0x232[SI] 
1F53    89 F0                     MOV         AX,SI 
1F55    8C DA                     MOV         DX,DS 
1F57    0E                        PUSH        CS 
1F58    E8 00 00                  CALL        void far AppInterface::DrawContextMenuRow( int ) 
1F5B                          L$305:
1F5B    36 C5 3E 00 00            LDS         DI,dword ptr SS:InputDriver far * far Platform::input 
1F60    8B 1D                     MOV         BX,word ptr [DI] 
1F62    89 5E FA                  MOV         word ptr -0x6[BP],BX 
1F65    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
1F68    8D 5E F8                  LEA         BX,-0x8[BP] 
1F6B    16                        PUSH        SS 
1F6C    53                        PUSH        BX 
1F6D    8C D1                     MOV         CX,SS 
1F6F    8D 5E FC                  LEA         BX,-0x4[BP] 
1F72    89 F8                     MOV         AX,DI 
1F74    8C DA                     MOV         DX,DS 
1F76    8B 7E FA                  MOV         DI,word ptr -0x6[BP] 
1F79    26 FF 5D 20               CALL        dword ptr ES:0x20[DI] 
1F7D    84 C0                     TEST        AL,AL 
1F7F    74 2E                     JE          L$307 
1F81    8B 4E F8                  MOV         CX,word ptr -0x8[BP] 
1F84    8B 5E FC                  MOV         BX,word ptr -0x4[BP] 
1F87    89 F0                     MOV         AX,SI 
1F89    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1F8C    0E                        PUSH        CS 
1F8D    E8 00 00                  CALL        int far AppInterface::PickContextMenuAction( int, int ) 
1F90    85 C0                     TEST        AX,AX 
1F92    7C 0D                     JL          L$306 
1F94    89 C3                     MOV         BX,AX 
1F96    89 F0                     MOV         AX,SI 
1F98    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1F9B    0E                        PUSH        CS 
1F9C    E8 00 00                  CALL        void far AppInterface::ExecuteContextMenuAction( int ) 
1F9F    EB 36                     JMP         L$308 
1FA1                          L$306:
1FA1    BB 01 00                  MOV         BX,0x0001 
1FA4    89 F0                     MOV         AX,SI 
1FA6    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1FA9    0E                        PUSH        CS 
1FAA    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
1FAD    EB 28                     JMP         L$308 
1FAF                          L$307:
1FAF    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
1FB4    C4 3F                     LES         DI,dword ptr [BX] 
1FB6    89 D8                     MOV         AX,BX 
1FB8    8C DA                     MOV         DX,DS 
1FBA    26 FF 5D 2C               CALL        dword ptr ES:0x2c[DI] 
1FBE    89 C3                     MOV         BX,AX 
1FC0    85 C0                     TEST        AX,AX 
1FC2    74 13                     JE          L$308 
1FC4    89 F0                     MOV         AX,SI 
1FC6    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
1FC9    0E                        PUSH        CS 
1FCA    E8 00 00                  CALL        bool far AppInterface::HandleContextMenuKey( short unsigned ) 
1FCD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
1FD0    80 BC 28 02 00            CMP         byte ptr 0x228[SI],0x00 
1FD5    75 D8                     JNE         L$307 
1FD7                          L$308:
1FD7    89 EC                     MOV         SP,BP 
1FD9    5D                        POP         BP 
1FDA    5F                        POP         DI 
1FDB    E9 B5 F3                  JMP         L$230 

Routine Size: 232 bytes,    Routine Base: Interface_TEXT + 1EF6

1FDE                          void far AppInterface::ExecuteContextMenuAction( int ):
1FDE    51                        PUSH        CX 
1FDF    56                        PUSH        SI 
1FE0    57                        PUSH        DI 
1FE1    55                        PUSH        BP 
1FE2    89 E5                     MOV         BP,SP 
1FE4    83 EC 62                  SUB         SP,0x0062 
1FE7    50                        PUSH        AX 
1FE8    52                        PUSH        DX 
1FE9    89 DE                     MOV         SI,BX 
1FEB    8E DA                     MOV         DS,DX 
1FED    89 C3                     MOV         BX,AX 
1FEF    8B BF 34 02               MOV         DI,word ptr 0x234[BX] 
1FF3    8B 87 36 02               MOV         AX,word ptr 0x236[BX] 
1FF7    89 46 EC                  MOV         word ptr -0x14[BP],AX 
1FFA    B8 18 00                  MOV         AX,0x0018 
1FFD    50                        PUSH        AX 
1FFE    81 C3 38 02               ADD         BX,0x0238 
2002    89 D1                     MOV         CX,DX 
2004    8C D2                     MOV         DX,SS 
2006    8D 46 9E                  LEA         AX,-0x62[BP] 
2009    9A 00 00 00 00            CALL        strncpy_ 
200E    C6 46 B5 00               MOV         byte ptr -0x4b[BP],0x00 
2012    8D 56 9E                  LEA         DX,-0x62[BP] 
2015    16                        PUSH        SS 
2016    52                        PUSH        DX 
2017    FF 76 EC                  PUSH        word ptr -0x14[BP] 
201A    57                        PUSH        DI 
201B    56                        PUSH        SI 
201C    B8 00 00                  MOV         AX,Interface_DATA2 
201F    50                        PUSH        AX 
2020    B8 43 02                  MOV         AX,offset L$559 
2023    50                        PUSH        AX 
2024    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
2029    83 C4 0E                  ADD         SP,0x000e 
202C    BB 01 00                  MOV         BX,0x0001 
202F    8B 46 9C                  MOV         AX,word ptr -0x64[BP] 
2032    8B 56 9A                  MOV         DX,word ptr -0x66[BP] 
2035    0E                        PUSH        CS 
2036    E8 00 00                  CALL        void far AppInterface::CloseContextMenu( bool ) 
2039    83 FE 01                  CMP         SI,0x0001 
203C    72 3B                     JB          L$311 
203E    76 23                     JBE         L$310 
2040    83 FE 03                  CMP         SI,0x0003 
2043    74 37                     JE          L$312 
2045    83 FE 02                  CMP         SI,0x0002 
2048    74 35                     JE          L$313 
204A    E9 85 FD                  JMP         L$288 
204D                          L$309:
204D    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
2050    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
2053    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
2057    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
205B    9A 00 00 00 00            CALL        void far App::PreviousPage() 
2060    E9 6F FD                  JMP         L$288 
2063                          L$310:
2063    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
2066    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
2069    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
206D    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
2071    9A 00 00 00 00            CALL        void far App::NextPage() 
2076    E9 59 FD                  JMP         L$288 
2079                          L$311:
2079    E9 86 09                  JMP         L$445 
207C                          L$312:
207C    E9 75 09                  JMP         L$444 
207F                          L$313:
207F    8B 46 EC                  MOV         AX,word ptr -0x14[BP] 
2082    85 C0                     TEST        AX,AX 
2084    75 07                     JNE         L$315 
2086    85 FF                     TEST        DI,DI 
2088    75 03                     JNE         L$315 
208A                          L$314:
208A    E9 00 09                  JMP         L$441 
208D                          L$315:
208D    8E D8                     MOV         DS,AX 
208F    8A 45 02                  MOV         AL,byte ptr 0x2[DI] 
2092    24 7F                     AND         AL,0x7f 
2094    34 C0                     XOR         AL,0xc0 
2096    04 40                     ADD         AL,0x40 
2098    3C 06                     CMP         AL,0x06 
209A    75 EE                     JNE         L$314 
209C    83 C7 14                  ADD         DI,0x0014 
209F    B8 0E 00                  MOV         AX,0x000e 
20A2    50                        PUSH        AX 
20A3    BB AA 00                  MOV         BX,offset L$524 
20A6    B9 00 00                  MOV         CX,Interface_DATA2 
20A9    89 F8                     MOV         AX,DI 
20AB    8C DA                     MOV         DX,DS 
20AD    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
20B2    85 D2                     TEST        DX,DX 
20B4    75 04                     JNE         L$316 
20B6    85 C0                     TEST        AX,AX 
20B8    74 D0                     JE          L$314 
20BA                          L$316:
20BA    B8 0E 00                  MOV         AX,0x000e 
20BD    50                        PUSH        AX 
20BE    BB AA 00                  MOV         BX,offset L$524 
20C1    B9 00 00                  MOV         CX,Interface_DATA2 
20C4    89 F8                     MOV         AX,DI 
20C6    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
20C9    9A 00 00 00 00            CALL        void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned ) 
20CE    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
20D1    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
20D4    8B BF 14 02               MOV         DI,word ptr 0x214[BX] 
20D8    8B 9F 16 02               MOV         BX,word ptr 0x216[BX] 
20DC    83 C7 42                  ADD         DI,0x0042 
20DF    89 5E E4                  MOV         word ptr -0x1c[BP],BX 
20E2    89 C6                     MOV         SI,AX 
20E4    89 56 FE                  MOV         word ptr -0x2[BP],DX 
20E7    36 F6 06 00 00 01         TEST        byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
20ED    75 0C                     JNE         L$317 
20EF    36 80 0E 00 00 01         OR          byte ptr SS:char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[],0x01 
20F5    36 C6 06 00 00 00         MOV         byte ptr SS:GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result,0x00 
20FB                          L$317:
20FB    BB C5 00                  MOV         BX,offset L$525 
20FE    B9 00 00                  MOV         CX,Interface_DATA2 
2101    89 F0                     MOV         AX,SI 
2103    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2106    9A 00 00 00 00            CALL        strstr_ 
210B    89 C1                     MOV         CX,AX 
210D    85 D2                     TEST        DX,DX 
210F    75 04                     JNE         L$318 
2111    85 C0                     TEST        AX,AX 
2113    74 64                     JE          L$325 
2115                          L$318:
2115    BB 3F 00                  MOV         BX,0x003f 
2118    89 F0                     MOV         AX,SI 
211A    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
211D    9A 00 00 00 00            CALL        strchr_ 
2122    85 D2                     TEST        DX,DX 
2124    75 04                     JNE         L$319 
2126    85 C0                     TEST        AX,AX 
2128    74 04                     JE          L$320 
212A                          L$319:
212A    39 C1                     CMP         CX,AX 
212C    73 4B                     JAE         L$325 
212E                          L$320:
212E    89 F3                     MOV         BX,SI 
2130    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
2133    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2136    8C D2                     MOV         DX,SS 
2138    9A 00 00 00 00            CALL        strcpy_ 
213D    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2140    16                        PUSH        SS 
2141    1F                        POP         DS 
2142    EB 01                     JMP         L$322 
2144                          L$321:
2144    43                        INC         BX 
2145                          L$322:
2145    8A 07                     MOV         AL,byte ptr [BX] 
2147    84 C0                     TEST        AL,AL 
2149    74 09                     JE          L$323 
214B    3C 5C                     CMP         AL,0x5c 
214D    75 F5                     JNE         L$321 
214F    C6 07 2F                  MOV         byte ptr [BX],0x2f 
2152    EB F0                     JMP         L$321 
2154                          L$323:
2154    BB C9 00                  MOV         BX,offset L$526 
2157    B9 00 00                  MOV         CX,Interface_DATA2 
215A    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
215D    8C D2                     MOV         DX,SS 
215F    9A 00 00 00 00            CALL        strstr_ 
2164    85 D2                     TEST        DX,DX 
2166    75 04                     JNE         L$324 
2168    85 C0                     TEST        AX,AX 
216A    74 10                     JE          L$326 
216C                          L$324:
216C    89 C3                     MOV         BX,AX 
216E    43                        INC         BX 
216F    43                        INC         BX 
2170    89 D1                     MOV         CX,DX 
2172    9A 00 00 00 00            CALL        strcpy_ 
2177    EB DB                     JMP         L$323 
2179                          L$325:
2179    E9 54 01                  JMP         L$344 
217C                          L$326:
217C    BB CD 00                  MOV         BX,offset L$527 
217F    B9 00 00                  MOV         CX,Interface_DATA2 
2182    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2185    8C D2                     MOV         DX,SS 
2187    9A 00 00 00 00            CALL        strstr_ 
218C    89 46 F8                  MOV         word ptr -0x8[BP],AX 
218F    89 D7                     MOV         DI,DX 
2191    BB D2 00                  MOV         BX,offset L$528 
2194    B9 00 00                  MOV         CX,Interface_DATA2 
2197    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
219A    8C D2                     MOV         DX,SS 
219C    9A 00 00 00 00            CALL        strstr_ 
21A1    89 C6                     MOV         SI,AX 
21A3    89 46 DA                  MOV         word ptr -0x26[BP],AX 
21A6    85 D2                     TEST        DX,DX 
21A8    75 04                     JNE         L$327 
21AA    85 C0                     TEST        AX,AX 
21AC    74 06                     JE          L$328 
21AE                          L$327:
21AE    83 C6 03                  ADD         SI,0x0003 
21B1    89 76 DA                  MOV         word ptr -0x26[BP],SI 
21B4                          L$328:
21B4    85 FF                     TEST        DI,DI 
21B6    75 06                     JNE         L$329 
21B8    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
21BC    74 24                     JE          L$331 
21BE                          L$329:
21BE    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
21C1    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
21C4    76 1C                     JBE         L$331 
21C6    89 7E EA                  MOV         word ptr -0x16[BP],DI 
21C9    89 C6                     MOV         SI,AX 
21CB    4E                        DEC         SI 
21CC    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
21CF                          L$330:
21CF    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
21D3    76 0F                     JBE         L$332 
21D5    80 3C 2F                  CMP         byte ptr [SI],0x2f 
21D8    74 0A                     JE          L$332 
21DA    3B 76 DA                  CMP         SI,word ptr -0x26[BP] 
21DD    76 05                     JBE         L$332 
21DF    4E                        DEC         SI 
21E0    EB ED                     JMP         L$330 
21E2                          L$331:
21E2    EB 6A                     JMP         L$336 
21E4                          L$332:
21E4    8E 5E EA                  MOV         DS,word ptr -0x16[BP] 
21E7    80 3C 2F                  CMP         byte ptr [SI],0x2f 
21EA    75 06                     JNE         L$333 
21EC    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
21F0    77 33                     JA          L$335 
21F2                          L$333:
21F2    85 FF                     TEST        DI,DI 
21F4    75 06                     JNE         L$334 
21F6    83 7E F8 00               CMP         word ptr -0x8[BP],0x0000 
21FA    74 52                     JE          L$336 
21FC                          L$334:
21FC    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
21FF    83 C3 03                  ADD         BX,0x0003 
2202    89 F9                     MOV         CX,DI 
2204    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
2207    89 FA                     MOV         DX,DI 
2209    9A 00 00 00 00            CALL        strcpy_ 
220E    BB DB 00                  MOV         BX,offset L$530 
2211    B9 00 00                  MOV         CX,Interface_DATA2 
2214    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2217    8C D2                     MOV         DX,SS 
2219    9A 00 00 00 00            CALL        strstr_ 
221E    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2221    89 D7                     MOV         DI,DX 
2223    EB CD                     JMP         L$333 
2225                          L$335:
2225    8B 5E F8                  MOV         BX,word ptr -0x8[BP] 
2228    83 C3 03                  ADD         BX,0x0003 
222B    89 F9                     MOV         CX,DI 
222D    89 F0                     MOV         AX,SI 
222F    8C DA                     MOV         DX,DS 
2231    9A 00 00 00 00            CALL        strcpy_ 
2236    BB D6 00                  MOV         BX,offset L$529 
2239    B9 00 00                  MOV         CX,Interface_DATA2 
223C    89 F0                     MOV         AX,SI 
223E    8B 56 EA                  MOV         DX,word ptr -0x16[BP] 
2241    9A 00 00 00 00            CALL        strstr_ 
2246    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2249    89 D7                     MOV         DI,DX 
224B    E9 66 FF                  JMP         L$328 
224E                          L$336:
224E    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2251    8C 56 EE                  MOV         word ptr -0x12[BP],SS 
2254    16                        PUSH        SS 
2255    07                        POP         ES 
2256    EB 01                     JMP         L$338 
2258                          L$337:
2258    43                        INC         BX 
2259                          L$338:
2259    8E 5E EE                  MOV         DS,word ptr -0x12[BP] 
225C    80 3F 00                  CMP         byte ptr [BX],0x00 
225F    74 4B                     JE          L$342 
2261    89 D9                     MOV         CX,BX 
2263    8C D8                     MOV         AX,DS 
2265    8C 5E D6                  MOV         word ptr -0x2a[BP],DS 
2268    8D 7E BC                  LEA         DI,-0x44[BP] 
226B    16                        PUSH        SS 
226C    1F                        POP         DS 
226D    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
2270    A5                        MOVSW       
2271    A5                        MOVSW       
2272    A4                        MOVSB       
2273    8E D8                     MOV         DS,AX 
2275    80 3F 26                  CMP         byte ptr [BX],0x26 
2278    75 DE                     JNE         L$337 
227A    31 F6                     XOR         SI,SI 
227C    8E 5E D6                  MOV         DS,word ptr -0x2a[BP] 
227F    EB 0F                     JMP         L$341 
2281                          L$339:
2281    30 E4                     XOR         AH,AH 
2283    89 C2                     MOV         DX,AX 
2285                          L$340:
2285    3A 52 BC                  CMP         DL,byte ptr -0x44[BP+SI] 
2288    75 CE                     JNE         L$337 
228A    46                        INC         SI 
228B    83 FE 04                  CMP         SI,0x0004 
228E    7D 1F                     JGE         L$343 
2290                          L$341:
2290    89 CF                     MOV         DI,CX 
2292    01 F7                     ADD         DI,SI 
2294    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
2297    84 C0                     TEST        AL,AL 
2299    74 BD                     JE          L$337 
229B    3C 41                     CMP         AL,0x41 
229D    72 E2                     JB          L$339 
229F    3C 5A                     CMP         AL,0x5a 
22A1    77 DE                     JA          L$339 
22A3    30 E4                     XOR         AH,AH 
22A5    89 C2                     MOV         DX,AX 
22A7    83 C2 20                  ADD         DX,0x0020 
22AA    EB D9                     JMP         L$340 
22AC                          L$342:
22AC    E9 AD 06                  JMP         L$439 
22AF                          L$343:
22AF    8D 4F 05                  LEA         CX,0x5[BX] 
22B2    89 C8                     MOV         AX,CX 
22B4    8B 56 EE                  MOV         DX,word ptr -0x12[BP] 
22B7    9A 00 00 00 00            CALL        strlen_ 
22BC    40                        INC         AX 
22BD    50                        PUSH        AX 
22BE    8D 47 01                  LEA         AX,0x1[BX] 
22C1    89 CB                     MOV         BX,CX 
22C3    8B 4E EE                  MOV         CX,word ptr -0x12[BP] 
22C6    89 CA                     MOV         DX,CX 
22C8    9A 00 00 00 00            CALL        memmove_ 
22CD    E9 7E FF                  JMP         L$336 
22D0                          L$344:
22D0    BB E0 00                  MOV         BX,offset L$531 
22D3    B9 00 00                  MOV         CX,Interface_DATA2 
22D6    89 F0                     MOV         AX,SI 
22D8    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
22DB    9A 00 00 00 00            CALL        strstr_ 
22E0    3B 56 FE                  CMP         DX,word ptr -0x2[BP] 
22E3    75 5F                     JNE         L$349 
22E5    39 F0                     CMP         AX,SI 
22E7    75 5B                     JNE         L$349 
22E9    BB E3 00                  MOV         BX,offset L$532 
22EC    B9 00 00                  MOV         CX,Interface_DATA2 
22EF    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
22F2    8C D2                     MOV         DX,SS 
22F4    9A 00 00 00 00            CALL        strcpy_ 
22F9    89 F3                     MOV         BX,SI 
22FB    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
22FE    B8 05 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x5 
2301    8C D2                     MOV         DX,SS 
2303    9A 00 00 00 00            CALL        strcpy_ 
2308    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
230B    16                        PUSH        SS 
230C    1F                        POP         DS 
230D    EB 01                     JMP         L$346 
230F                          L$345:
230F    43                        INC         BX 
2310                          L$346:
2310    8A 07                     MOV         AL,byte ptr [BX] 
2312    84 C0                     TEST        AL,AL 
2314    74 09                     JE          L$347 
2316    3C 5C                     CMP         AL,0x5c 
2318    75 F5                     JNE         L$345 
231A    C6 07 2F                  MOV         byte ptr [BX],0x2f 
231D    EB F0                     JMP         L$345 
231F                          L$347:
231F    BB C9 00                  MOV         BX,offset L$526 
2322    B9 00 00                  MOV         CX,Interface_DATA2 
2325    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2328    8C D2                     MOV         DX,SS 
232A    9A 00 00 00 00            CALL        strstr_ 
232F    85 D2                     TEST        DX,DX 
2331    75 04                     JNE         L$348 
2333    85 C0                     TEST        AX,AX 
2335    74 10                     JE          L$350 
2337                          L$348:
2337    89 C3                     MOV         BX,AX 
2339    43                        INC         BX 
233A    43                        INC         BX 
233B    89 D1                     MOV         CX,DX 
233D    9A 00 00 00 00            CALL        strcpy_ 
2342    EB DB                     JMP         L$347 
2344                          L$349:
2344    E9 54 01                  JMP         L$368 
2347                          L$350:
2347    BB CD 00                  MOV         BX,offset L$527 
234A    B9 00 00                  MOV         CX,Interface_DATA2 
234D    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2350    8C D2                     MOV         DX,SS 
2352    9A 00 00 00 00            CALL        strstr_ 
2357    89 46 FA                  MOV         word ptr -0x6[BP],AX 
235A    89 D7                     MOV         DI,DX 
235C    BB D2 00                  MOV         BX,offset L$528 
235F    B9 00 00                  MOV         CX,Interface_DATA2 
2362    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2365    8C D2                     MOV         DX,SS 
2367    9A 00 00 00 00            CALL        strstr_ 
236C    89 C1                     MOV         CX,AX 
236E    89 46 DC                  MOV         word ptr -0x24[BP],AX 
2371    85 D2                     TEST        DX,DX 
2373    75 04                     JNE         L$351 
2375    85 C0                     TEST        AX,AX 
2377    74 06                     JE          L$352 
2379                          L$351:
2379    83 C1 03                  ADD         CX,0x0003 
237C    89 4E DC                  MOV         word ptr -0x24[BP],CX 
237F                          L$352:
237F    85 FF                     TEST        DI,DI 
2381    75 06                     JNE         L$353 
2383    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
2387    74 24                     JE          L$355 
2389                          L$353:
2389    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
238C    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
238F    76 1C                     JBE         L$355 
2391    89 7E E2                  MOV         word ptr -0x1e[BP],DI 
2394    89 C6                     MOV         SI,AX 
2396    4E                        DEC         SI 
2397    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
239A                          L$354:
239A    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
239E    76 0F                     JBE         L$356 
23A0    80 3C 2F                  CMP         byte ptr [SI],0x2f 
23A3    74 0A                     JE          L$356 
23A5    3B 76 DC                  CMP         SI,word ptr -0x24[BP] 
23A8    76 05                     JBE         L$356 
23AA    4E                        DEC         SI 
23AB    EB ED                     JMP         L$354 
23AD                          L$355:
23AD    EB 6A                     JMP         L$360 
23AF                          L$356:
23AF    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
23B2    80 3C 2F                  CMP         byte ptr [SI],0x2f 
23B5    75 06                     JNE         L$357 
23B7    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
23BB    77 33                     JA          L$359 
23BD                          L$357:
23BD    85 FF                     TEST        DI,DI 
23BF    75 06                     JNE         L$358 
23C1    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
23C5    74 52                     JE          L$360 
23C7                          L$358:
23C7    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
23CA    83 C3 03                  ADD         BX,0x0003 
23CD    89 F9                     MOV         CX,DI 
23CF    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
23D2    89 FA                     MOV         DX,DI 
23D4    9A 00 00 00 00            CALL        strcpy_ 
23D9    BB DB 00                  MOV         BX,offset L$530 
23DC    B9 00 00                  MOV         CX,Interface_DATA2 
23DF    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
23E2    8C D2                     MOV         DX,SS 
23E4    9A 00 00 00 00            CALL        strstr_ 
23E9    89 46 FA                  MOV         word ptr -0x6[BP],AX 
23EC    89 D7                     MOV         DI,DX 
23EE    EB CD                     JMP         L$357 
23F0                          L$359:
23F0    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
23F3    83 C3 03                  ADD         BX,0x0003 
23F6    89 F9                     MOV         CX,DI 
23F8    89 F0                     MOV         AX,SI 
23FA    8C DA                     MOV         DX,DS 
23FC    9A 00 00 00 00            CALL        strcpy_ 
2401    BB D6 00                  MOV         BX,offset L$529 
2404    B9 00 00                  MOV         CX,Interface_DATA2 
2407    89 F0                     MOV         AX,SI 
2409    8B 56 E2                  MOV         DX,word ptr -0x1e[BP] 
240C    9A 00 00 00 00            CALL        strstr_ 
2411    89 46 FA                  MOV         word ptr -0x6[BP],AX 
2414    89 D7                     MOV         DI,DX 
2416    E9 66 FF                  JMP         L$352 
2419                          L$360:
2419    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
241C    8C 56 F0                  MOV         word ptr -0x10[BP],SS 
241F    16                        PUSH        SS 
2420    07                        POP         ES 
2421    EB 01                     JMP         L$362 
2423                          L$361:
2423    43                        INC         BX 
2424                          L$362:
2424    8E 5E F0                  MOV         DS,word ptr -0x10[BP] 
2427    80 3F 00                  CMP         byte ptr [BX],0x00 
242A    74 4B                     JE          L$366 
242C    89 D9                     MOV         CX,BX 
242E    8C D8                     MOV         AX,DS 
2430    8C 5E D2                  MOV         word ptr -0x2e[BP],DS 
2433    8D 7E C2                  LEA         DI,-0x3e[BP] 
2436    16                        PUSH        SS 
2437    1F                        POP         DS 
2438    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
243B    A5                        MOVSW       
243C    A5                        MOVSW       
243D    A4                        MOVSB       
243E    8E D8                     MOV         DS,AX 
2440    80 3F 26                  CMP         byte ptr [BX],0x26 
2443    75 DE                     JNE         L$361 
2445    31 F6                     XOR         SI,SI 
2447    8E 5E D2                  MOV         DS,word ptr -0x2e[BP] 
244A    EB 0F                     JMP         L$365 
244C                          L$363:
244C    30 E4                     XOR         AH,AH 
244E    89 C2                     MOV         DX,AX 
2450                          L$364:
2450    3A 52 C2                  CMP         DL,byte ptr -0x3e[BP+SI] 
2453    75 CE                     JNE         L$361 
2455    46                        INC         SI 
2456    83 FE 04                  CMP         SI,0x0004 
2459    7D 1F                     JGE         L$367 
245B                          L$365:
245B    89 CF                     MOV         DI,CX 
245D    01 F7                     ADD         DI,SI 
245F    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
2462    84 C0                     TEST        AL,AL 
2464    74 BD                     JE          L$361 
2466    3C 41                     CMP         AL,0x41 
2468    72 E2                     JB          L$363 
246A    3C 5A                     CMP         AL,0x5a 
246C    77 DE                     JA          L$363 
246E    30 E4                     XOR         AH,AH 
2470    89 C2                     MOV         DX,AX 
2472    83 C2 20                  ADD         DX,0x0020 
2475    EB D9                     JMP         L$364 
2477                          L$366:
2477    E9 E2 04                  JMP         L$439 
247A                          L$367:
247A    8D 4F 05                  LEA         CX,0x5[BX] 
247D    89 C8                     MOV         AX,CX 
247F    8B 56 F0                  MOV         DX,word ptr -0x10[BP] 
2482    9A 00 00 00 00            CALL        strlen_ 
2487    40                        INC         AX 
2488    50                        PUSH        AX 
2489    8D 47 01                  LEA         AX,0x1[BX] 
248C    89 CB                     MOV         BX,CX 
248E    8B 4E F0                  MOV         CX,word ptr -0x10[BP] 
2491    89 CA                     MOV         DX,CX 
2493    9A 00 00 00 00            CALL        memmove_ 
2498    E9 7E FF                  JMP         L$360 
249B                          L$368:
249B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
249E    80 3C 23                  CMP         byte ptr [SI],0x23 
24A1    75 5B                     JNE         L$373 
24A3    89 FB                     MOV         BX,DI 
24A5    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
24A8    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
24AB    8C D2                     MOV         DX,SS 
24AD    9A 00 00 00 00            CALL        strcpy_ 
24B2    BB 23 00                  MOV         BX,0x0023 
24B5    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
24B8    8C D2                     MOV         DX,SS 
24BA    9A 00 00 00 00            CALL        strchr_ 
24BF    89 C3                     MOV         BX,AX 
24C1    85 D2                     TEST        DX,DX 
24C3    75 04                     JNE         L$369 
24C5    85 C0                     TEST        AX,AX 
24C7    74 05                     JE          L$370 
24C9                          L$369:
24C9    8E DA                     MOV         DS,DX 
24CB    C6 07 00                  MOV         byte ptr [BX],0x00 
24CE                          L$370:
24CE    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
24D1    8C D2                     MOV         DX,SS 
24D3    9A 00 00 00 00            CALL        strlen_ 
24D8    8C D2                     MOV         DX,SS 
24DA    05 00 00                  ADD         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
24DD    89 F3                     MOV         BX,SI 
24DF    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
24E2    9A 00 00 00 00            CALL        strcpy_ 
24E7    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
24EA    16                        PUSH        SS 
24EB    1F                        POP         DS 
24EC    EB 01                     JMP         L$372 
24EE                          L$371:
24EE    43                        INC         BX 
24EF                          L$372:
24EF    8A 07                     MOV         AL,byte ptr [BX] 
24F1    84 C0                     TEST        AL,AL 
24F3    74 0C                     JE          L$374 
24F5    3C 5C                     CMP         AL,0x5c 
24F7    75 F5                     JNE         L$371 
24F9    C6 07 2F                  MOV         byte ptr [BX],0x2f 
24FC    EB F0                     JMP         L$371 
24FE                          L$373:
24FE    E9 79 01                  JMP         L$394 
2501                          L$374:
2501    BB C9 00                  MOV         BX,offset L$526 
2504    B9 00 00                  MOV         CX,Interface_DATA2 
2507    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
250A    8C D2                     MOV         DX,SS 
250C    9A 00 00 00 00            CALL        strstr_ 
2511    85 D2                     TEST        DX,DX 
2513    75 04                     JNE         L$375 
2515    85 C0                     TEST        AX,AX 
2517    74 0D                     JE          L$376 
2519                          L$375:
2519    89 C3                     MOV         BX,AX 
251B    43                        INC         BX 
251C    43                        INC         BX 
251D    89 D1                     MOV         CX,DX 
251F    9A 00 00 00 00            CALL        strcpy_ 
2524    EB DB                     JMP         L$374 
2526                          L$376:
2526    BB CD 00                  MOV         BX,offset L$527 
2529    B9 00 00                  MOV         CX,Interface_DATA2 
252C    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
252F    8C D2                     MOV         DX,SS 
2531    9A 00 00 00 00            CALL        strstr_ 
2536    89 46 D0                  MOV         word ptr -0x30[BP],AX 
2539    89 D7                     MOV         DI,DX 
253B    BB D2 00                  MOV         BX,offset L$528 
253E    B9 00 00                  MOV         CX,Interface_DATA2 
2541    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2544    8C D2                     MOV         DX,SS 
2546    9A 00 00 00 00            CALL        strstr_ 
254B    89 C1                     MOV         CX,AX 
254D    89 46 DE                  MOV         word ptr -0x22[BP],AX 
2550    85 D2                     TEST        DX,DX 
2552    75 04                     JNE         L$377 
2554    85 C0                     TEST        AX,AX 
2556    74 06                     JE          L$378 
2558                          L$377:
2558    83 C1 03                  ADD         CX,0x0003 
255B    89 4E DE                  MOV         word ptr -0x22[BP],CX 
255E                          L$378:
255E    85 FF                     TEST        DI,DI 
2560    75 06                     JNE         L$379 
2562    83 7E D0 00               CMP         word ptr -0x30[BP],0x0000 
2566    74 24                     JE          L$381 
2568                          L$379:
2568    8B 46 D0                  MOV         AX,word ptr -0x30[BP] 
256B    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
256E    76 1C                     JBE         L$381 
2570    89 7E E0                  MOV         word ptr -0x20[BP],DI 
2573    89 C6                     MOV         SI,AX 
2575    4E                        DEC         SI 
2576    8E 5E E0                  MOV         DS,word ptr -0x20[BP] 
2579                          L$380:
2579    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
257D    76 0F                     JBE         L$382 
257F    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2582    74 0A                     JE          L$382 
2584    3B 76 DE                  CMP         SI,word ptr -0x22[BP] 
2587    76 05                     JBE         L$382 
2589    4E                        DEC         SI 
258A    EB ED                     JMP         L$380 
258C                          L$381:
258C    EB 6A                     JMP         L$386 
258E                          L$382:
258E    8E 5E E0                  MOV         DS,word ptr -0x20[BP] 
2591    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2594    75 06                     JNE         L$383 
2596    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
259A    77 33                     JA          L$385 
259C                          L$383:
259C    85 FF                     TEST        DI,DI 
259E    75 06                     JNE         L$384 
25A0    83 7E D0 00               CMP         word ptr -0x30[BP],0x0000 
25A4    74 52                     JE          L$386 
25A6                          L$384:
25A6    8B 5E D0                  MOV         BX,word ptr -0x30[BP] 
25A9    83 C3 03                  ADD         BX,0x0003 
25AC    89 F9                     MOV         CX,DI 
25AE    8B 46 D0                  MOV         AX,word ptr -0x30[BP] 
25B1    89 FA                     MOV         DX,DI 
25B3    9A 00 00 00 00            CALL        strcpy_ 
25B8    BB DB 00                  MOV         BX,offset L$530 
25BB    B9 00 00                  MOV         CX,Interface_DATA2 
25BE    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
25C1    8C D2                     MOV         DX,SS 
25C3    9A 00 00 00 00            CALL        strstr_ 
25C8    89 46 D0                  MOV         word ptr -0x30[BP],AX 
25CB    89 D7                     MOV         DI,DX 
25CD    EB CD                     JMP         L$383 
25CF                          L$385:
25CF    8B 5E D0                  MOV         BX,word ptr -0x30[BP] 
25D2    83 C3 03                  ADD         BX,0x0003 
25D5    89 F9                     MOV         CX,DI 
25D7    89 F0                     MOV         AX,SI 
25D9    8C DA                     MOV         DX,DS 
25DB    9A 00 00 00 00            CALL        strcpy_ 
25E0    BB D6 00                  MOV         BX,offset L$529 
25E3    B9 00 00                  MOV         CX,Interface_DATA2 
25E6    89 F0                     MOV         AX,SI 
25E8    8B 56 E0                  MOV         DX,word ptr -0x20[BP] 
25EB    9A 00 00 00 00            CALL        strstr_ 
25F0    89 46 D0                  MOV         word ptr -0x30[BP],AX 
25F3    89 D7                     MOV         DI,DX 
25F5    E9 66 FF                  JMP         L$378 
25F8                          L$386:
25F8    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
25FB    8C 56 F2                  MOV         word ptr -0xe[BP],SS 
25FE    16                        PUSH        SS 
25FF    07                        POP         ES 
2600    EB 01                     JMP         L$388 
2602                          L$387:
2602    43                        INC         BX 
2603                          L$388:
2603    8E 5E F2                  MOV         DS,word ptr -0xe[BP] 
2606    80 3F 00                  CMP         byte ptr [BX],0x00 
2609    74 4B                     JE          L$392 
260B    89 D9                     MOV         CX,BX 
260D    8C D8                     MOV         AX,DS 
260F    8C 5E D8                  MOV         word ptr -0x28[BP],DS 
2612    8D 7E B6                  LEA         DI,-0x4a[BP] 
2615    16                        PUSH        SS 
2616    1F                        POP         DS 
2617    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
261A    A5                        MOVSW       
261B    A5                        MOVSW       
261C    A4                        MOVSB       
261D    8E D8                     MOV         DS,AX 
261F    80 3F 26                  CMP         byte ptr [BX],0x26 
2622    75 DE                     JNE         L$387 
2624    31 F6                     XOR         SI,SI 
2626    8E 5E D8                  MOV         DS,word ptr -0x28[BP] 
2629    EB 0F                     JMP         L$391 
262B                          L$389:
262B    30 E4                     XOR         AH,AH 
262D    89 C2                     MOV         DX,AX 
262F                          L$390:
262F    3A 52 B6                  CMP         DL,byte ptr -0x4a[BP+SI] 
2632    75 CE                     JNE         L$387 
2634    46                        INC         SI 
2635    83 FE 04                  CMP         SI,0x0004 
2638    7D 1F                     JGE         L$393 
263A                          L$391:
263A    89 CF                     MOV         DI,CX 
263C    01 F7                     ADD         DI,SI 
263E    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
2641    84 C0                     TEST        AL,AL 
2643    74 BD                     JE          L$387 
2645    3C 41                     CMP         AL,0x41 
2647    72 E2                     JB          L$389 
2649    3C 5A                     CMP         AL,0x5a 
264B    77 DE                     JA          L$389 
264D    30 E4                     XOR         AH,AH 
264F    89 C2                     MOV         DX,AX 
2651    83 C2 20                  ADD         DX,0x0020 
2654    EB D9                     JMP         L$390 
2656                          L$392:
2656    E9 03 03                  JMP         L$439 
2659                          L$393:
2659    8D 4F 05                  LEA         CX,0x5[BX] 
265C    89 C8                     MOV         AX,CX 
265E    8B 56 F2                  MOV         DX,word ptr -0xe[BP] 
2661    9A 00 00 00 00            CALL        strlen_ 
2666    40                        INC         AX 
2667    50                        PUSH        AX 
2668    8D 47 01                  LEA         AX,0x1[BX] 
266B    89 CB                     MOV         BX,CX 
266D    8B 4E F2                  MOV         CX,word ptr -0xe[BP] 
2670    89 CA                     MOV         DX,CX 
2672    9A 00 00 00 00            CALL        memmove_ 
2677    E9 7E FF                  JMP         L$386 
267A                          L$394:
267A    BB 3F 00                  MOV         BX,0x003f 
267D    89 F8                     MOV         AX,DI 
267F    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
2682    9A 00 00 00 00            CALL        strchr_ 
2687    89 C1                     MOV         CX,AX 
2689    85 D2                     TEST        DX,DX 
268B    75 04                     JNE         L$395 
268D    85 C0                     TEST        AX,AX 
268F    74 3C                     JE          L$399 
2691                          L$395:
2691    BB 2F 00                  MOV         BX,0x002f 
2694    89 F8                     MOV         AX,DI 
2696    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
2699    9A 00 00 00 00            CALL        strchr_ 
269E                          L$396:
269E    89 46 FC                  MOV         word ptr -0x4[BP],AX 
26A1    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
26A4    83 7E E6 00               CMP         word ptr -0x1a[BP],0x0000 
26A8    75 06                     JNE         L$397 
26AA    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
26AE    74 3D                     JE          L$401 
26B0                          L$397:
26B0    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
26B3    40                        INC         AX 
26B4    BB 2F 00                  MOV         BX,0x002f 
26B7    8B 56 E6                  MOV         DX,word ptr -0x1a[BP] 
26BA    9A 00 00 00 00            CALL        strchr_ 
26BF    85 D2                     TEST        DX,DX 
26C1    75 04                     JNE         L$398 
26C3    85 C0                     TEST        AX,AX 
26C5    74 5E                     JE          L$404 
26C7                          L$398:
26C7    39 C8                     CMP         AX,CX 
26C9    73 5A                     JAE         L$404 
26CB    EB D1                     JMP         L$396 
26CD                          L$399:
26CD    BB E9 00                  MOV         BX,offset L$533 
26D0    B9 00 00                  MOV         CX,Interface_DATA2 
26D3    89 F8                     MOV         AX,DI 
26D5    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
26D8    9A 00 00 00 00            CALL        strstr_ 
26DD    85 D2                     TEST        DX,DX 
26DF    75 04                     JNE         L$400 
26E1    85 C0                     TEST        AX,AX 
26E3    74 0A                     JE          L$402 
26E5                          L$400:
26E5    05 03 00                  ADD         AX,0x0003 
26E8    BB 2F 00                  MOV         BX,0x002f 
26EB    EB 0A                     JMP         L$403 
26ED                          L$401:
26ED    EB 36                     JMP         L$404 
26EF                          L$402:
26EF    BB 2F 00                  MOV         BX,0x002f 
26F2    89 F8                     MOV         AX,DI 
26F4    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
26F7                          L$403:
26F7    9A 00 00 00 00            CALL        strrchr_ 
26FC    89 46 FC                  MOV         word ptr -0x4[BP],AX 
26FF    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
2702    83 7E E6 00               CMP         word ptr -0x1a[BP],0x0000 
2706    75 1D                     JNE         L$404 
2708    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
270C    75 17                     JNE         L$404 
270E    89 F8                     MOV         AX,DI 
2710    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
2713    9A 00 00 00 00            CALL        strlen_ 
2718    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
271B    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
271E    89 FA                     MOV         DX,DI 
2720    01 C2                     ADD         DX,AX 
2722    89 56 FC                  MOV         word ptr -0x4[BP],DX 
2725                          L$404:
2725    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2728    80 3C 2F                  CMP         byte ptr [SI],0x2f 
272B    75 3C                     JNE         L$409 
272D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2730                          L$405:
2730    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2733    75 03                     JNE         L$406 
2735    46                        INC         SI 
2736    EB F8                     JMP         L$405 
2738                          L$406:
2738    BB ED 00                  MOV         BX,offset L$534 
273B    B9 00 00                  MOV         CX,Interface_DATA2 
273E    89 F8                     MOV         AX,DI 
2740    8B 56 E4                  MOV         DX,word ptr -0x1c[BP] 
2743    9A 00 00 00 00            CALL        strstr_ 
2748    85 D2                     TEST        DX,DX 
274A    75 04                     JNE         L$407 
274C    85 C0                     TEST        AX,AX 
274E    74 19                     JE          L$409 
2750                          L$407:
2750    05 03 00                  ADD         AX,0x0003 
2753    BB 2F 00                  MOV         BX,0x002f 
2756    9A 00 00 00 00            CALL        strchr_ 
275B    85 D2                     TEST        DX,DX 
275D    75 04                     JNE         L$408 
275F    85 C0                     TEST        AX,AX 
2761    74 06                     JE          L$409 
2763                          L$408:
2763    89 46 FC                  MOV         word ptr -0x4[BP],AX 
2766    89 56 E6                  MOV         word ptr -0x1a[BP],DX 
2769                          L$409:
2769    83 7E E6 00               CMP         word ptr -0x1a[BP],0x0000 
276D    75 06                     JNE         L$410 
276F    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
2773    74 3C                     JE          L$415 
2775                          L$410:
2775    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2778    16                        PUSH        SS 
2779    1F                        POP         DS 
277A    8B 4E E4                  MOV         CX,word ptr -0x1c[BP] 
277D    8E C1                     MOV         ES,CX 
277F    EB 08                     JMP         L$412 
2781                          L$411:
2781    26 8A 15                  MOV         DL,byte ptr ES:[DI] 
2784    88 17                     MOV         byte ptr [BX],DL 
2786    89 C3                     MOV         BX,AX 
2788    47                        INC         DI 
2789                          L$412:
2789    8D 47 01                  LEA         AX,0x1[BX] 
278C    3B 4E E6                  CMP         CX,word ptr -0x1a[BP] 
278F    75 F0                     JNE         L$411 
2791    3B 7E FC                  CMP         DI,word ptr -0x4[BP] 
2794    75 EB                     JNE         L$411 
2796    C6 07 2F                  MOV         byte ptr [BX],0x2f 
2799    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
279C    89 C3                     MOV         BX,AX 
279E    8E C2                     MOV         ES,DX 
27A0    EB 04                     JMP         L$414 
27A2                          L$413:
27A2    88 07                     MOV         byte ptr [BX],AL 
27A4    43                        INC         BX 
27A5    46                        INC         SI 
27A6                          L$414:
27A6    26 8A 04                  MOV         AL,byte ptr ES:[SI] 
27A9    84 C0                     TEST        AL,AL 
27AB    75 F5                     JNE         L$413 
27AD    88 07                     MOV         byte ptr [BX],AL 
27AF    EB 1F                     JMP         L$416 
27B1                          L$415:
27B1    BB F1 00                  MOV         BX,offset L$535 
27B4    B9 00 00                  MOV         CX,Interface_DATA2 
27B7    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
27BA    8C D2                     MOV         DX,SS 
27BC    9A 00 00 00 00            CALL        strcpy_ 
27C1    89 F3                     MOV         BX,SI 
27C3    8B 4E FE                  MOV         CX,word ptr -0x2[BP] 
27C6    B8 07 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result+0x7 
27C9    8C D2                     MOV         DX,SS 
27CB    9A 00 00 00 00            CALL        strcpy_ 
27D0                          L$416:
27D0    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
27D3    16                        PUSH        SS 
27D4    1F                        POP         DS 
27D5    EB 01                     JMP         L$418 
27D7                          L$417:
27D7    43                        INC         BX 
27D8                          L$418:
27D8    8A 07                     MOV         AL,byte ptr [BX] 
27DA    84 C0                     TEST        AL,AL 
27DC    74 09                     JE          L$419 
27DE    3C 5C                     CMP         AL,0x5c 
27E0    75 F5                     JNE         L$417 
27E2    C6 07 2F                  MOV         byte ptr [BX],0x2f 
27E5    EB F0                     JMP         L$417 
27E7                          L$419:
27E7    BB C9 00                  MOV         BX,offset L$526 
27EA    B9 00 00                  MOV         CX,Interface_DATA2 
27ED    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
27F0    8C D2                     MOV         DX,SS 
27F2    9A 00 00 00 00            CALL        strstr_ 
27F7    85 D2                     TEST        DX,DX 
27F9    75 04                     JNE         L$420 
27FB    85 C0                     TEST        AX,AX 
27FD    74 0D                     JE          L$421 
27FF                          L$420:
27FF    89 C3                     MOV         BX,AX 
2801    43                        INC         BX 
2802    43                        INC         BX 
2803    89 D1                     MOV         CX,DX 
2805    9A 00 00 00 00            CALL        strcpy_ 
280A    EB DB                     JMP         L$419 
280C                          L$421:
280C    BB CD 00                  MOV         BX,offset L$527 
280F    B9 00 00                  MOV         CX,Interface_DATA2 
2812    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2815    8C D2                     MOV         DX,SS 
2817    9A 00 00 00 00            CALL        strstr_ 
281C    89 46 F6                  MOV         word ptr -0xa[BP],AX 
281F    89 D7                     MOV         DI,DX 
2821    BB D2 00                  MOV         BX,offset L$528 
2824    B9 00 00                  MOV         CX,Interface_DATA2 
2827    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
282A    8C D2                     MOV         DX,SS 
282C    9A 00 00 00 00            CALL        strstr_ 
2831    89 C1                     MOV         CX,AX 
2833    89 46 CE                  MOV         word ptr -0x32[BP],AX 
2836    85 D2                     TEST        DX,DX 
2838    75 04                     JNE         L$422 
283A    85 C0                     TEST        AX,AX 
283C    74 06                     JE          L$423 
283E                          L$422:
283E    83 C1 03                  ADD         CX,0x0003 
2841    89 4E CE                  MOV         word ptr -0x32[BP],CX 
2844                          L$423:
2844    85 FF                     TEST        DI,DI 
2846    75 06                     JNE         L$424 
2848    83 7E F6 00               CMP         word ptr -0xa[BP],0x0000 
284C    74 24                     JE          L$426 
284E                          L$424:
284E    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2851    3D 00 00                  CMP         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2854    76 1C                     JBE         L$426 
2856    89 7E E8                  MOV         word ptr -0x18[BP],DI 
2859    89 C6                     MOV         SI,AX 
285B    4E                        DEC         SI 
285C    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
285F                          L$425:
285F    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2863    76 0F                     JBE         L$427 
2865    80 3C 2F                  CMP         byte ptr [SI],0x2f 
2868    74 0A                     JE          L$427 
286A    3B 76 CE                  CMP         SI,word ptr -0x32[BP] 
286D    76 05                     JBE         L$427 
286F    4E                        DEC         SI 
2870    EB ED                     JMP         L$425 
2872                          L$426:
2872    EB 6A                     JMP         L$431 
2874                          L$427:
2874    8E 5E E8                  MOV         DS,word ptr -0x18[BP] 
2877    80 3C 2F                  CMP         byte ptr [SI],0x2f 
287A    75 06                     JNE         L$428 
287C    81 FE 00 00               CMP         SI,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
2880    77 33                     JA          L$430 
2882                          L$428:
2882    85 FF                     TEST        DI,DI 
2884    75 06                     JNE         L$429 
2886    83 7E F6 00               CMP         word ptr -0xa[BP],0x0000 
288A    74 52                     JE          L$431 
288C                          L$429:
288C    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
288F    83 C3 03                  ADD         BX,0x0003 
2892    89 F9                     MOV         CX,DI 
2894    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2897    89 FA                     MOV         DX,DI 
2899    9A 00 00 00 00            CALL        strcpy_ 
289E    BB DB 00                  MOV         BX,offset L$530 
28A1    B9 00 00                  MOV         CX,Interface_DATA2 
28A4    B8 00 00                  MOV         AX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
28A7    8C D2                     MOV         DX,SS 
28A9    9A 00 00 00 00            CALL        strstr_ 
28AE    89 46 F6                  MOV         word ptr -0xa[BP],AX 
28B1    89 D7                     MOV         DI,DX 
28B3    EB CD                     JMP         L$428 
28B5                          L$430:
28B5    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
28B8    83 C3 03                  ADD         BX,0x0003 
28BB    89 F9                     MOV         CX,DI 
28BD    89 F0                     MOV         AX,SI 
28BF    8C DA                     MOV         DX,DS 
28C1    9A 00 00 00 00            CALL        strcpy_ 
28C6    BB D6 00                  MOV         BX,offset L$529 
28C9    B9 00 00                  MOV         CX,Interface_DATA2 
28CC    89 F0                     MOV         AX,SI 
28CE    8B 56 E8                  MOV         DX,word ptr -0x18[BP] 
28D1    9A 00 00 00 00            CALL        strstr_ 
28D6    89 46 F6                  MOV         word ptr -0xa[BP],AX 
28D9    89 D7                     MOV         DI,DX 
28DB    E9 66 FF                  JMP         L$423 
28DE                          L$431:
28DE    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
28E1    8C 56 F4                  MOV         word ptr -0xc[BP],SS 
28E4    16                        PUSH        SS 
28E5    07                        POP         ES 
28E6    EB 01                     JMP         L$433 
28E8                          L$432:
28E8    43                        INC         BX 
28E9                          L$433:
28E9    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
28EC    80 3F 00                  CMP         byte ptr [BX],0x00 
28EF    74 49                     JE          L$437 
28F1    89 5E D4                  MOV         word ptr -0x2c[BP],BX 
28F4    8C D9                     MOV         CX,DS 
28F6    8D 7E C8                  LEA         DI,-0x38[BP] 
28F9    16                        PUSH        SS 
28FA    1F                        POP         DS 
28FB    BE 00 00                  MOV         SI,offset char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[] 
28FE    A5                        MOVSW       
28FF    A5                        MOVSW       
2900    A4                        MOVSB       
2901    8E D9                     MOV         DS,CX 
2903    80 3F 26                  CMP         byte ptr [BX],0x26 
2906    75 E0                     JNE         L$432 
2908    31 F6                     XOR         SI,SI 
290A    8E D9                     MOV         DS,CX 
290C    EB 0F                     JMP         L$436 
290E                          L$434:
290E    30 E4                     XOR         AH,AH 
2910    89 C2                     MOV         DX,AX 
2912                          L$435:
2912    3A 52 C8                  CMP         DL,byte ptr -0x38[BP+SI] 
2915    75 D1                     JNE         L$432 
2917    46                        INC         SI 
2918    83 FE 04                  CMP         SI,0x0004 
291B    7D 1F                     JGE         L$438 
291D                          L$436:
291D    8B 7E D4                  MOV         DI,word ptr -0x2c[BP] 
2920    01 F7                     ADD         DI,SI 
2922    8A 45 01                  MOV         AL,byte ptr 0x1[DI] 
2925    84 C0                     TEST        AL,AL 
2927    74 BF                     JE          L$432 
2929    3C 41                     CMP         AL,0x41 
292B    72 E1                     JB          L$434 
292D    3C 5A                     CMP         AL,0x5a 
292F    77 DD                     JA          L$434 
2931    30 E4                     XOR         AH,AH 
2933    89 C2                     MOV         DX,AX 
2935    83 C2 20                  ADD         DX,0x0020 
2938    EB D8                     JMP         L$435 
293A                          L$437:
293A    EB 20                     JMP         L$439 
293C                          L$438:
293C    8D 4F 05                  LEA         CX,0x5[BX] 
293F    89 C8                     MOV         AX,CX 
2941    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
2944    9A 00 00 00 00            CALL        strlen_ 
2949    40                        INC         AX 
294A    50                        PUSH        AX 
294B    8D 47 01                  LEA         AX,0x1[BX] 
294E    89 CB                     MOV         BX,CX 
2950    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
2953    89 CA                     MOV         DX,CX 
2955    9A 00 00 00 00            CALL        memmove_ 
295A    EB 82                     JMP         L$431 
295C                          L$439:
295C    BB 00 00                  MOV         BX,offset GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result 
295F    8C D2                     MOV         DX,SS 
2961    52                        PUSH        DX 
2962    53                        PUSH        BX 
2963    B8 00 00                  MOV         AX,Interface_DATA2 
2966    50                        PUSH        AX 
2967    B8 64 02                  MOV         AX,offset L$560 
296A    50                        PUSH        AX 
296B    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
2970    83 C4 08                  ADD         SP,0x0008 
2973    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
2976    8B 76 9C                  MOV         SI,word ptr -0x64[BP] 
2979    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
297D    8B B4 16 02               MOV         SI,word ptr 0x216[SI] 
2981    89 D1                     MOV         CX,DX 
2983    89 F2                     MOV         DX,SI 
2985                          L$440:
2985    9A 00 00 00 00            CALL        void far App::DownloadURL( char const far * ) 
298A    E9 45 F4                  JMP         L$288 
298D                          L$441:
298D    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
2990    8B 5E 9C                  MOV         BX,word ptr -0x64[BP] 
2993    8B 9F 14 02               MOV         BX,word ptr 0x214[BX] 
2997    8B 76 9C                  MOV         SI,word ptr -0x64[BP] 
299A    8E 9C 16 02               MOV         DS,word ptr 0x216[SI] 
299E    80 7F 42 00               CMP         byte ptr 0x42[BX],0x00 
29A2    74 2B                     JE          L$442 
29A4    83 C3 42                  ADD         BX,0x0042 
29A7    1E                        PUSH        DS 
29A8    53                        PUSH        BX 
29A9    B8 00 00                  MOV         AX,Interface_DATA2 
29AC    50                        PUSH        AX 
29AD    B8 7D 02                  MOV         AX,offset L$561 
29B0    50                        PUSH        AX 
29B1    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
29B6    83 C4 08                  ADD         SP,0x0008 
29B9    8E 5E 9A                  MOV         DS,word ptr -0x66[BP] 
29BC    89 F3                     MOV         BX,SI 
29BE    8B 87 14 02               MOV         AX,word ptr 0x214[BX] 
29C2    8B 97 16 02               MOV         DX,word ptr 0x216[BX] 
29C6    89 C3                     MOV         BX,AX 
29C8    83 C3 42                  ADD         BX,0x0042 
29CB    89 D1                     MOV         CX,DX 
29CD    EB B6                     JMP         L$440 
29CF                          L$442:
29CF    B8 00 00                  MOV         AX,Interface_DATA2 
29D2    50                        PUSH        AX 
29D3    B8 99 02                  MOV         AX,offset L$562 
29D6    50                        PUSH        AX 
29D7    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
29DC    83 C4 04                  ADD         SP,0x0004 
29DF    31 C0                     XOR         AX,AX 
29E1    50                        PUSH        AX 
29E2    BB C4 02                  MOV         BX,offset L$563 
29E5    B9 00 00                  MOV         CX,Interface_DATA2 
29E8    89 F0                     MOV         AX,SI 
29EA                          L$443:
29EA    8B 56 9A                  MOV         DX,word ptr -0x66[BP] 
29ED    0E                        PUSH        CS 
29EE    E8 00 00                  CALL        void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ) 
29F1    E9 DE F3                  JMP         L$288 
29F4                          L$444:
29F4    31 C0                     XOR         AX,AX 
29F6    50                        PUSH        AX 
29F7    BB E0 02                  MOV         BX,offset L$564 
29FA    B9 00 00                  MOV         CX,Interface_DATA2 
29FD    8B 46 9C                  MOV         AX,word ptr -0x64[BP] 
2A00    EB E8                     JMP         L$443 
2A02                          L$445:
2A02    85 F6                     TEST        SI,SI 
2A04    75 03                     JNE         L$446 
2A06    E9 44 F6                  JMP         L$309 
2A09                          L$446:
2A09    E9 C6 F3                  JMP         L$288 

Routine Size: 2606 bytes,    Routine Base: Interface_TEXT + 1FDE

2A0C                          bool far AppInterface::IsOverNode( Node far *, int, int ):
2A0C    56                        PUSH        SI 
2A0D    57                        PUSH        DI 
2A0E    55                        PUSH        BP 
2A0F    89 E5                     MOV         BP,SP 
2A11    50                        PUSH        AX 
2A12    50                        PUSH        AX 
2A13    89 C6                     MOV         SI,AX 
2A15    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2A18    89 DF                     MOV         DI,BX 
2A1A    89 4E FC                  MOV         word ptr -0x4[BP],CX 
2A1D    85 C9                     TEST        CX,CX 
2A1F    75 04                     JNE         L$447 
2A21    85 DB                     TEST        BX,BX 
2A23    74 23                     JE          L$450 
2A25                          L$447:
2A25    0E                        PUSH        CS 
2A26    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
2A29    84 C0                     TEST        AL,AL 
2A2B    74 1D                     JE          L$451 
2A2D    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
2A30    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
2A33    89 F8                     MOV         AX,DI 
2A35    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
2A38    9A 00 00 00 00            CALL        bool far Node::IsPointInsideChildren( int, int ) 
2A3D    84 C0                     TEST        AL,AL 
2A3F    75 03                     JNE         L$449 
2A41                          L$448:
2A41    E9 FC EE                  JMP         L$275 
2A44                          L$449:
2A44    B0 01                     MOV         AL,0x01 
2A46    EB F9                     JMP         L$448 
2A48                          L$450:
2A48    EB 59                     JMP         L$452 
2A4A                          L$451:
2A4A    8B 46 0A                  MOV         AX,word ptr 0xa[BP] 
2A4D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2A50    3B 84 04 02               CMP         AX,word ptr 0x204[SI] 
2A54    7C 4D                     JL          L$452 
2A56    8B 46 0C                  MOV         AX,word ptr 0xc[BP] 
2A59    3B 84 06 02               CMP         AX,word ptr 0x206[SI] 
2A5D    7C 44                     JL          L$452 
2A5F    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2A63    03 84 08 02               ADD         AX,word ptr 0x208[SI] 
2A67    3B 46 0A                  CMP         AX,word ptr 0xa[BP] 
2A6A    7E 37                     JLE         L$452 
2A6C    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
2A70    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
2A74    3B 46 0C                  CMP         AX,word ptr 0xc[BP] 
2A77    7E 2A                     JLE         L$452 
2A79    8D 5E 0C                  LEA         BX,0xc[BP] 
2A7C    16                        PUSH        SS 
2A7D    53                        PUSH        BX 
2A7E    8C D1                     MOV         CX,SS 
2A80    8D 5E 0A                  LEA         BX,0xa[BP] 
2A83    89 F0                     MOV         AX,SI 
2A85    8C DA                     MOV         DX,DS 
2A87    0E                        PUSH        CS 
2A88    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2A8B    8B 4E 0C                  MOV         CX,word ptr 0xc[BP] 
2A8E    8B 5E 0A                  MOV         BX,word ptr 0xa[BP] 
2A91    89 F8                     MOV         AX,DI 
2A93    8B 56 FC                  MOV         DX,word ptr -0x4[BP] 
2A96    9A 00 00 00 00            CALL        bool far Node::IsPointInsideChildren( int, int ) 
2A9B    84 C0                     TEST        AL,AL 
2A9D    74 A2                     JE          L$448 
2A9F    B0 01                     MOV         AL,0x01 
2AA1    EB 9E                     JMP         L$448 
2AA3                          L$452:
2AA3    30 C0                     XOR         AL,AL 
2AA5    EB 9A                     JMP         L$448 

Routine Size: 155 bytes,    Routine Base: Interface_TEXT + 2A0C

2AA7                          Node far * far AppInterface::PickNode( int, int ):
2AA7    56                        PUSH        SI 
2AA8    57                        PUSH        DI 
2AA9    55                        PUSH        BP 
2AAA    89 E5                     MOV         BP,SP 
2AAC    83 EC 0A                  SUB         SP,0x000a 
2AAF    89 C6                     MOV         SI,AX 
2AB1    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2AB4    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2AB7    89 4E F6                  MOV         word ptr -0xa[BP],CX 
2ABA    8E DA                     MOV         DS,DX 
2ABC    C4 8C 50 02               LES         CX,dword ptr 0x250[SI] 
2AC0    89 CB                     MOV         BX,CX 
2AC2    26 8A 47 02               MOV         AL,byte ptr ES:0x2[BX] 
2AC6    24 7F                     AND         AL,0x7f 
2AC8    34 C0                     XOR         AL,0xc0 
2ACA    04 40                     ADD         AL,0x40 
2ACC    98                        CBW         
2ACD    89 C3                     MOV         BX,AX 
2ACF    D1 E3                     SHL         BX,0x01 
2AD1    D1 E3                     SHL         BX,0x01 
2AD3    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2AD8    8B 1D                     MOV         BX,word ptr [DI] 
2ADA    89 5E FC                  MOV         word ptr -0x4[BP],BX 
2ADD    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
2AE0    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2AE3    FF 76 F6                  PUSH        word ptr -0xa[BP] 
2AE6    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2AE9    89 CB                     MOV         BX,CX 
2AEB    8C C1                     MOV         CX,ES 
2AED    89 F8                     MOV         AX,DI 
2AEF    8C DA                     MOV         DX,DS 
2AF1    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
2AF4    8B 7E FC                  MOV         DI,word ptr -0x4[BP] 
2AF7    FF 5D 14                  CALL        dword ptr 0x14[DI] 
2AFA    89 D3                     MOV         BX,DX 
2AFC    85 D2                     TEST        DX,DX 
2AFE    74 03                     JE          L$454 
2B00                          L$453:
2B00    E9 A3 00                  JMP         L$458 
2B03                          L$454:
2B03    85 C0                     TEST        AX,AX 
2B05    75 F9                     JNE         L$453 
2B07    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2B0A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2B0D    3B 84 04 02               CMP         AX,word ptr 0x204[SI] 
2B11    7D 03                     JGE         L$456 
2B13                          L$455:
2B13    E9 8C 00                  JMP         L$457 
2B16                          L$456:
2B16    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2B19    3B 84 06 02               CMP         AX,word ptr 0x206[SI] 
2B1D    7C F4                     JL          L$455 
2B1F    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2B23    03 84 08 02               ADD         AX,word ptr 0x208[SI] 
2B27    3B 46 FA                  CMP         AX,word ptr -0x6[BP] 
2B2A    7E E7                     JLE         L$455 
2B2C    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
2B30    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
2B34    3B 46 F6                  CMP         AX,word ptr -0xa[BP] 
2B37    7E 69                     JLE         L$457 
2B39    8D 5E F6                  LEA         BX,-0xa[BP] 
2B3C    16                        PUSH        SS 
2B3D    53                        PUSH        BX 
2B3E    8C D1                     MOV         CX,SS 
2B40    8D 5E FA                  LEA         BX,-0x6[BP] 
2B43    89 F0                     MOV         AX,SI 
2B45    8C DA                     MOV         DX,DS 
2B47    0E                        PUSH        CS 
2B48    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2B4B    9A 00 00 00 00            CALL        Node far * far SelectNode::GetActiveDropDownNode() 
2B50    89 D3                     MOV         BX,DX 
2B52    85 D2                     TEST        DX,DX 
2B54    75 50                     JNE         L$458 
2B56    85 C0                     TEST        AX,AX 
2B58    75 4C                     JNE         L$458 
2B5A    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2B5D    C4 9C 14 02               LES         BX,dword ptr 0x214[SI] 
2B61    26 C4 BF 5A 02            LES         DI,dword ptr ES:0x25a[BX] 
2B66    26 8A 45 02               MOV         AL,byte ptr ES:0x2[DI] 
2B6A    24 7F                     AND         AL,0x7f 
2B6C    34 C0                     XOR         AL,0xc0 
2B6E    04 40                     ADD         AL,0x40 
2B70    98                        CBW         
2B71    89 C3                     MOV         BX,AX 
2B73    D1 E3                     SHL         BX,0x01 
2B75    D1 E3                     SHL         BX,0x01 
2B77    36 C5 B7 00 00            LDS         SI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2B7C    8B 1C                     MOV         BX,word ptr [SI] 
2B7E    89 5E F8                  MOV         word ptr -0x8[BP],BX 
2B81    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
2B84    89 46 FC                  MOV         word ptr -0x4[BP],AX 
2B87    FF 76 F6                  PUSH        word ptr -0xa[BP] 
2B8A    FF 76 FA                  PUSH        word ptr -0x6[BP] 
2B8D    89 FB                     MOV         BX,DI 
2B8F    8C C1                     MOV         CX,ES 
2B91    89 F0                     MOV         AX,SI 
2B93    8C DA                     MOV         DX,DS 
2B95    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
2B98    8B 76 F8                  MOV         SI,word ptr -0x8[BP] 
2B9B    FF 5C 14                  CALL        dword ptr 0x14[SI] 
2B9E    89 D3                     MOV         BX,DX 
2BA0    EB 04                     JMP         L$458 
2BA2                          L$457:
2BA2    31 C0                     XOR         AX,AX 
2BA4    31 DB                     XOR         BX,BX 
2BA6                          L$458:
2BA6    89 DA                     MOV         DX,BX 
2BA8    E9 AB 01                  JMP         L$468 

Routine Size: 260 bytes,    Routine Base: Interface_TEXT + 2AA7

2BAB                          void far AppInterface::TransformScreenToPage( int far &, int far & ):
2BAB    56                        PUSH        SI 
2BAC    57                        PUSH        DI 
2BAD    55                        PUSH        BP 
2BAE    89 E5                     MOV         BP,SP 
2BB0    89 C6                     MOV         SI,AX 
2BB2    8E DA                     MOV         DS,DX 
2BB4    8E C1                     MOV         ES,CX 
2BB6    8B 7E 0A                  MOV         DI,word ptr 0xa[BP] 
2BB9    8B 84 04 02               MOV         AX,word ptr 0x204[SI] 
2BBD    2B 84 68 02               SUB         AX,word ptr 0x268[SI] 
2BC1    26 29 07                  SUB         word ptr ES:[BX],AX 
2BC4    8B 84 06 02               MOV         AX,word ptr 0x206[SI] 
2BC8    2B 84 6A 02               SUB         AX,word ptr 0x26a[SI] 
2BCC    8E 5E 0C                  MOV         DS,word ptr 0xc[BP] 
2BCF    29 05                     SUB         word ptr [DI],AX 
2BD1    E9 6E ED                  JMP         L$276 

Routine Size: 41 bytes,    Routine Base: Interface_TEXT + 2BAB

2BD4                          void far AppInterface::HandleClick( int, int ):
2BD4    56                        PUSH        SI 
2BD5    57                        PUSH        DI 
2BD6    55                        PUSH        BP 
2BD7    89 E5                     MOV         BP,SP 
2BD9    83 EC 16                  SUB         SP,0x0016 
2BDC    89 C6                     MOV         SI,AX 
2BDE    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2BE1    89 5E F6                  MOV         word ptr -0xa[BP],BX 
2BE4    89 4E F8                  MOV         word ptr -0x8[BP],CX 
2BE7    8E DA                     MOV         DS,DX 
2BE9    8B 9C 1C 02               MOV         BX,word ptr 0x21c[SI] 
2BED    8B 84 1E 02               MOV         AX,word ptr 0x21e[SI] 
2BF1    85 C0                     TEST        AX,AX 
2BF3    75 07                     JNE         L$459 
2BF5    85 DB                     TEST        BX,BX 
2BF7    75 03                     JNE         L$459 
2BF9    E9 88 00                  JMP         L$461 
2BFC                          L$459:
2BFC    89 C1                     MOV         CX,AX 
2BFE    89 F0                     MOV         AX,SI 
2C00    0E                        PUSH        CS 
2C01    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
2C04    84 C0                     TEST        AL,AL 
2C06    75 13                     JNE         L$460 
2C08    8D 5E F8                  LEA         BX,-0x8[BP] 
2C0B    16                        PUSH        SS 
2C0C    53                        PUSH        BX 
2C0D    8C D1                     MOV         CX,SS 
2C0F    8D 5E F6                  LEA         BX,-0xa[BP] 
2C12    89 F0                     MOV         AX,SI 
2C14    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2C17    0E                        PUSH        CS 
2C18    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2C1B                          L$460:
2C1B    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2C1E    C5 9C 1C 02               LDS         BX,dword ptr 0x21c[SI] 
2C22    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
2C25    24 7F                     AND         AL,0x7f 
2C27    34 C0                     XOR         AL,0xc0 
2C29    04 40                     ADD         AL,0x40 
2C2B    98                        CBW         
2C2C    89 C3                     MOV         BX,AX 
2C2E    D1 E3                     SHL         BX,0x01 
2C30    D1 E3                     SHL         BX,0x01 
2C32    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2C37    8B 1D                     MOV         BX,word ptr [DI] 
2C39    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2C3C    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
2C3F    89 46 FC                  MOV         word ptr -0x4[BP],AX 
2C42    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
2C45    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
2C4A    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
2C4F    89 46 EA                  MOV         word ptr -0x16[BP],AX 
2C52    89 5E EC                  MOV         word ptr -0x14[BP],BX 
2C55    30 C0                     XOR         AL,AL 
2C57    88 46 EE                  MOV         byte ptr -0x12[BP],AL 
2C5A    30 E4                     XOR         AH,AH 
2C5C    89 46 F0                  MOV         word ptr -0x10[BP],AX 
2C5F    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2C62    89 46 F2                  MOV         word ptr -0xe[BP],AX 
2C65    8B 46 F8                  MOV         AX,word ptr -0x8[BP] 
2C68    89 46 F4                  MOV         word ptr -0xc[BP],AX 
2C6B    8D 5E EA                  LEA         BX,-0x16[BP] 
2C6E    16                        PUSH        SS 
2C6F    53                        PUSH        BX 
2C70    26 8B 9C 1C 02            MOV         BX,word ptr ES:0x21c[SI] 
2C75    26 8B 8C 1E 02            MOV         CX,word ptr ES:0x21e[SI] 
2C7A    89 F8                     MOV         AX,DI 
2C7C    8C DA                     MOV         DX,DS 
2C7E    C5 76 FA                  LDS         SI,dword ptr -0x6[BP] 
2C81    E9 CF 00                  JMP         L$467 
2C84                          L$461:
2C84    8B 84 18 02               MOV         AX,word ptr 0x218[SI] 
2C88    8B 9C 1A 02               MOV         BX,word ptr 0x21a[SI] 
2C8C    85 DB                     TEST        BX,BX 
2C8E    75 04                     JNE         L$462 
2C90    85 C0                     TEST        AX,AX 
2C92    74 0A                     JE          L$463 
2C94                          L$462:
2C94    31 DB                     XOR         BX,BX 
2C96    31 C9                     XOR         CX,CX 
2C98    89 F0                     MOV         AX,SI 
2C9A    0E                        PUSH        CS 
2C9B    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
2C9E                          L$463:
2C9E    E9 B5 00                  JMP         L$468 

Routine Size: 205 bytes,    Routine Base: Interface_TEXT + 2BD4

2CA1                          void far AppInterface::HandleDrag( int, int ):
2CA1    56                        PUSH        SI 
2CA2    57                        PUSH        DI 
2CA3    55                        PUSH        BP 
2CA4    89 E5                     MOV         BP,SP 
2CA6    83 EC 16                  SUB         SP,0x0016 
2CA9    89 C6                     MOV         SI,AX 
2CAB    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2CAE    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2CB1    89 4E F6                  MOV         word ptr -0xa[BP],CX 
2CB4    8E DA                     MOV         DS,DX 
2CB6    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
2CBA    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
2CBE    85 C0                     TEST        AX,AX 
2CC0    75 04                     JNE         L$464 
2CC2    85 DB                     TEST        BX,BX 
2CC4    74 D8                     JE          L$463 
2CC6                          L$464:
2CC6    8B 9C 1C 02               MOV         BX,word ptr 0x21c[SI] 
2CCA    8B 8C 1E 02               MOV         CX,word ptr 0x21e[SI] 
2CCE    89 F0                     MOV         AX,SI 
2CD0    0E                        PUSH        CS 
2CD1    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
2CD4    84 C0                     TEST        AL,AL 
2CD6    75 13                     JNE         L$465 
2CD8    8D 5E F6                  LEA         BX,-0xa[BP] 
2CDB    16                        PUSH        SS 
2CDC    53                        PUSH        BX 
2CDD    8C D1                     MOV         CX,SS 
2CDF    8D 5E FA                  LEA         BX,-0x6[BP] 
2CE2    89 F0                     MOV         AX,SI 
2CE4    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2CE7    0E                        PUSH        CS 
2CE8    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2CEB                          L$465:
2CEB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2CEE    C5 9C 18 02               LDS         BX,dword ptr 0x218[SI] 
2CF2    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
2CF5    24 7F                     AND         AL,0x7f 
2CF7    34 C0                     XOR         AL,0xc0 
2CF9    04 40                     ADD         AL,0x40 
2CFB    98                        CBW         
2CFC    89 C3                     MOV         BX,AX 
2CFE    D1 E3                     SHL         BX,0x01 
2D00    D1 E3                     SHL         BX,0x01 
2D02    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2D07    8B 1D                     MOV         BX,word ptr [DI] 
2D09    89 5E FC                  MOV         word ptr -0x4[BP],BX 
2D0C    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
2D0F    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2D12    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
2D15    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
2D1A    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
2D1F    89 46 EA                  MOV         word ptr -0x16[BP],AX 
2D22    89 5E EC                  MOV         word ptr -0x14[BP],BX 
2D25    C6 46 EE 02               MOV         byte ptr -0x12[BP],0x02 
2D29                          L$466:
2D29    C7 46 F0 00 00            MOV         word ptr -0x10[BP],0x0000 
2D2E    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
2D31    89 46 F2                  MOV         word ptr -0xe[BP],AX 
2D34    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
2D37    89 46 F4                  MOV         word ptr -0xc[BP],AX 
2D3A    8D 5E EA                  LEA         BX,-0x16[BP] 
2D3D    16                        PUSH        SS 
2D3E    53                        PUSH        BX 
2D3F    26 8B 9C 18 02            MOV         BX,word ptr ES:0x218[SI] 
2D44    26 8B 8C 1A 02            MOV         CX,word ptr ES:0x21a[SI] 
2D49    89 F8                     MOV         AX,DI 
2D4B    8C DA                     MOV         DX,DS 
2D4D    8E 5E F8                  MOV         DS,word ptr -0x8[BP] 
2D50    8B 76 FC                  MOV         SI,word ptr -0x4[BP] 
2D53                          L$467:
2D53    FF 5C 1C                  CALL        dword ptr 0x1c[SI] 
2D56                          L$468:
2D56    89 EC                     MOV         SP,BP 
2D58    5D                        POP         BP 
2D59    5F                        POP         DI 
2D5A    5E                        POP         SI 
2D5B    CB                        RETF        

Routine Size: 187 bytes,    Routine Base: Interface_TEXT + 2CA1

2D5C                          void far AppInterface::HandleRelease( int, int ):
2D5C    56                        PUSH        SI 
2D5D    57                        PUSH        DI 
2D5E    55                        PUSH        BP 
2D5F    89 E5                     MOV         BP,SP 
2D61    83 EC 16                  SUB         SP,0x0016 
2D64    89 C6                     MOV         SI,AX 
2D66    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2D69    89 5E FA                  MOV         word ptr -0x6[BP],BX 
2D6C    89 4E F6                  MOV         word ptr -0xa[BP],CX 
2D6F    8E DA                     MOV         DS,DX 
2D71    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
2D75    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
2D79    85 C0                     TEST        AX,AX 
2D7B    75 04                     JNE         L$469 
2D7D    85 DB                     TEST        BX,BX 
2D7F    74 D5                     JE          L$468 
2D81                          L$469:
2D81    8B 9C 1C 02               MOV         BX,word ptr 0x21c[SI] 
2D85    8B 8C 1E 02               MOV         CX,word ptr 0x21e[SI] 
2D89    89 F0                     MOV         AX,SI 
2D8B    0E                        PUSH        CS 
2D8C    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
2D8F    84 C0                     TEST        AL,AL 
2D91    75 13                     JNE         L$470 
2D93    8D 5E F6                  LEA         BX,-0xa[BP] 
2D96    16                        PUSH        SS 
2D97    53                        PUSH        BX 
2D98    8C D1                     MOV         CX,SS 
2D9A    8D 5E FA                  LEA         BX,-0x6[BP] 
2D9D    89 F0                     MOV         AX,SI 
2D9F    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
2DA2    0E                        PUSH        CS 
2DA3    E8 00 00                  CALL        void far AppInterface::TransformScreenToPage( int far &, int far & ) 
2DA6                          L$470:
2DA6    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2DA9    C5 9C 18 02               LDS         BX,dword ptr 0x218[SI] 
2DAD    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
2DB0    24 7F                     AND         AL,0x7f 
2DB2    34 C0                     XOR         AL,0xc0 
2DB4    04 40                     ADD         AL,0x40 
2DB6    98                        CBW         
2DB7    89 C3                     MOV         BX,AX 
2DB9    D1 E3                     SHL         BX,0x01 
2DBB    D1 E3                     SHL         BX,0x01 
2DBD    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
2DC2    8B 1D                     MOV         BX,word ptr [DI] 
2DC4    89 5E FC                  MOV         word ptr -0x4[BP],BX 
2DC7    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
2DCA    89 46 F8                  MOV         word ptr -0x8[BP],AX 
2DCD    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
2DD0    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
2DD5    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
2DDA    89 46 EA                  MOV         word ptr -0x16[BP],AX 
2DDD    89 5E EC                  MOV         word ptr -0x14[BP],BX 
2DE0    C6 46 EE 01               MOV         byte ptr -0x12[BP],0x01 
2DE4    E9 42 FF                  JMP         L$466 

Routine Size: 139 bytes,    Routine Base: Interface_TEXT + 2D5C

2DE7                          void far AppInterface::UpdateAddressBar( URL const far & ):
2DE7    56                        PUSH        SI 
2DE8    57                        PUSH        DI 
2DE9    55                        PUSH        BP 
2DEA    89 E5                     MOV         BP,SP 
2DEC    50                        PUSH        AX 
2DED    50                        PUSH        AX 
2DEE    89 C6                     MOV         SI,AX 
2DF0    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2DF3    89 5E FC                  MOV         word ptr -0x4[BP],BX 
2DF6    89 CF                     MOV         DI,CX 
2DF8    05 04 00                  ADD         AX,0x0004 
2DFB    9A 00 00 00 00            CALL        strcpy_ 
2E00    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2E03    8B 04                     MOV         AX,word ptr [SI] 
2E05    8B 54 02                  MOV         DX,word ptr 0x2[SI] 
2E08    9A 00 00 00 00            CALL        void far Node::Redraw() 
2E0D    BB F3 02                  MOV         BX,offset L$565 
2E10    B9 00 00                  MOV         CX,Interface_DATA2 
2E13    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
2E16    89 FA                     MOV         DX,DI 
2E18    9A 00 00 00 00            CALL        strstr_ 
2E1D    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
2E20    89 84 0C 02               MOV         word ptr 0x20c[SI],AX 
2E24    89 94 0E 02               MOV         word ptr 0x20e[SI],DX 
2E28    E9 2B FF                  JMP         L$468 

Routine Size: 68 bytes,    Routine Base: Interface_TEXT + 2DE7

2E2B                          void far AppInterface::UpdatePageScrollBar():
2E2B    53                        PUSH        BX 
2E2C    56                        PUSH        SI 
2E2D    57                        PUSH        DI 
2E2E    89 C3                     MOV         BX,AX 
2E30    8E DA                     MOV         DS,DX 
2E32    C4 B7 14 02               LES         SI,dword ptr 0x214[BX] 
2E36    8D BC E0 02               LEA         DI,0x2e0[SI] 
2E3A    26 8B 85 0C 10            MOV         AX,word ptr ES:0x100c[DI] 
2E3F    26 2B 84 2C 1F            SUB         AX,word ptr ES:0x1f2c[SI] 
2E44    85 C0                     TEST        AX,AX 
2E46    7D 02                     JGE         L$471 
2E48    31 C0                     XOR         AX,AX 
2E4A                          L$471:
2E4A    C4 B7 64 02               LES         SI,dword ptr 0x264[BX] 
2E4E    8B 97 6A 02               MOV         DX,word ptr 0x26a[BX] 
2E52    26 89 54 14               MOV         word ptr ES:0x14[SI],DX 
2E56    C4 B7 64 02               LES         SI,dword ptr 0x264[BX] 
2E5A    26 89 44 16               MOV         word ptr ES:0x16[SI],AX 
2E5E    8B 87 64 02               MOV         AX,word ptr 0x264[BX] 
2E62    8B 97 66 02               MOV         DX,word ptr 0x266[BX] 
2E66    9A 00 00 00 00            CALL        void far Node::Redraw() 
2E6B    5F                        POP         DI 
2E6C    5E                        POP         SI 
2E6D    5B                        POP         BX 
2E6E    CB                        RETF        

Routine Size: 68 bytes,    Routine Base: Interface_TEXT + 2E2B

2E6F                          void far AppInterface::GenerateInterfaceNodes():
2E6F    53                        PUSH        BX 
2E70    51                        PUSH        CX 
2E71    56                        PUSH        SI 
2E72    57                        PUSH        DI 
2E73    55                        PUSH        BP 
2E74    89 E5                     MOV         BP,SP 
2E76    83 EC 1A                  SUB         SP,0x001a 
2E79    50                        PUSH        AX 
2E7A    52                        PUSH        DX 
2E7B    B8 00 00                  MOV         AX,Interface_DATA2 
2E7E    50                        PUSH        AX 
2E7F    B8 F5 02                  MOV         AX,offset L$566 
2E82    50                        PUSH        AX 
2E83    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
2E88    83 C4 04                  ADD         SP,0x0004 
2E8B    80 66 F1 00               AND         byte ptr -0xf[BP],0x00 
2E8F    C6 46 EF 01               MOV         byte ptr -0x11[BP],0x01 
2E93    80 66 EE 00               AND         byte ptr -0x12[BP],0x00 
2E97    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
2E9C    8A 47 09                  MOV         AL,byte ptr 0x9[BX] 
2E9F    88 46 F2                  MOV         byte ptr -0xe[BP],AL 
2EA2    BB 07 00                  MOV         BX,0x0007 
2EA5    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
2EA8    8C D2                     MOV         DX,SS 
2EAA    9A 00 00 00 00            CALL        SectionElement::Data far * far SectionElement::Construct( Allocator far &, SectionElement::Type ) 
2EAF    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
2EB2    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
2EB5    89 87 50 02               MOV         word ptr 0x250[BX],AX 
2EB9    89 97 52 02               MOV         word ptr 0x252[BX],DX 
2EBD    8B 87 50 02               MOV         AX,word ptr 0x250[BX] 
2EC1    89 DE                     MOV         SI,BX 
2EC3    8B B4 52 02               MOV         SI,word ptr 0x252[SI] 
2EC7    8C D1                     MOV         CX,SS 
2EC9    8D 5E EE                  LEA         BX,-0x12[BP] 
2ECC    89 F2                     MOV         DX,SI 
2ECE    9A 00 00 00 00            CALL        void far Node::SetStyle( ElementStyle const far & ) 
2ED3    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
2ED6    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
2ED9    FF B7 52 02               PUSH        word ptr 0x252[BX] 
2EDD    FF B7 50 02               PUSH        word ptr 0x250[BX] 
2EE1    B8 00 00                  MOV         AX,Interface_DATA2 
2EE4    50                        PUSH        AX 
2EE5    B8 0E 03                  MOV         AX,offset L$567 
2EE8    50                        PUSH        AX 
2EE9    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
2EEE    83 C4 08                  ADD         SP,0x0008 
2EF1    31 C9                     XOR         CX,CX 
2EF3    BB 01 00                  MOV         BX,0x0001 
2EF6    B8 00 00                  MOV         AX,offset DataPack far Assets 
2EF9    8C D2                     MOV         DX,SS 
2EFB    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
2F00    89 C7                     MOV         DI,AX 
2F02    89 56 FC                  MOV         word ptr -0x4[BP],DX 
2F05    31 C9                     XOR         CX,CX 
2F07    31 DB                     XOR         BX,BX 
2F09    B8 00 00                  MOV         AX,offset DataPack far Assets 
2F0C    8C D2                     MOV         DX,SS 
2F0E    9A 00 00 00 00            CALL        Font far * far DataPack::GetFont( int, FontStyle::Type ) 
2F13    89 C6                     MOV         SI,AX 
2F15    89 56 FE                  MOV         word ptr -0x2[BP],DX 
2F18    52                        PUSH        DX 
2F19    50                        PUSH        AX 
2F1A    FF 76 FC                  PUSH        word ptr -0x4[BP] 
2F1D    57                        PUSH        DI 
2F1E    B8 00 00                  MOV         AX,Interface_DATA2 
2F21    50                        PUSH        AX 
2F22    B8 2E 03                  MOV         AX,offset L$568 
2F25    50                        PUSH        AX 
2F26    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
2F2B    83 C4 0C                  ADD         SP,0x000c 
2F2E    B8 00 00                  MOV         AX,Interface_DATA2 
2F31    50                        PUSH        AX 
2F32    B8 58 03                  MOV         AX,offset L$569 
2F35    50                        PUSH        AX 
2F36    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
2F3B    83 C4 04                  ADD         SP,0x0004 
2F3E    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
2F41    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
2F44    C6 87 6E 02 00            MOV         byte ptr 0x26e[BX],0x00 
2F49    8D 87 6E 02               LEA         AX,0x26e[BX] 
2F4D    C6 46 E6 01               MOV         byte ptr -0x1a[BP],0x01 
2F51    89 46 E7                  MOV         word ptr -0x19[BP],AX 
2F54    8C 5E E9                  MOV         word ptr -0x17[BP],DS 
2F57    FF 76 EC                  PUSH        word ptr -0x14[BP] 
2F5A    FF 76 EA                  PUSH        word ptr -0x16[BP] 
2F5D    FF 76 E8                  PUSH        word ptr -0x18[BP] 
2F60    FF 76 E6                  PUSH        word ptr -0x1a[BP] 
2F63    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
2F66    8C D2                     MOV         DX,SS 
2F68    9A 00 00 00 00            CALL        TextElement::Data far * far Allocator::Alloc<TextElement::Data far,MemBlockHandle far >( MemBlockHandle ) 
2F6D    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
2F70    89 87 54 02               MOV         word ptr 0x254[BX],AX 
2F74    89 97 56 02               MOV         word ptr 0x256[BX],DX 
2F78    8B 9F 54 02               MOV         BX,word ptr 0x254[BX] 
2F7C    8E DA                     MOV         DS,DX 
2F7E    83 C3 03                  ADD         BX,0x0003 
2F81    C7 47 02 00 00            MOV         word ptr 0x2[BX],0x0000 
2F86    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
2F89    89 07                     MOV         word ptr [BX],AX 
2F8B    36 C4 16 00 00            LES         DX,dword ptr SS:VideoDriver far * far Platform::video 
2F90    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
2F93    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
2F96    C5 87 54 02               LDS         AX,dword ptr 0x254[BX] 
2F9A    89 D3                     MOV         BX,DX 
2F9C    26 8B 17                  MOV         DX,word ptr ES:[BX] 
2F9F    89 C3                     MOV         BX,AX 
2FA1    89 57 07                  MOV         word ptr 0x7[BX],DX 
2FA4    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
2FA7    8A 85 60 04               MOV         AL,byte ptr 0x460[DI] 
2FAB    30 E4                     XOR         AH,AH 
2FAD    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
2FB0    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
2FB3    C5 BF 54 02               LDS         DI,dword ptr 0x254[BX] 
2FB7    89 45 09                  MOV         word ptr 0x9[DI],AX 
2FBA    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
2FBD    C4 BF 50 02               LES         DI,dword ptr 0x250[BX] 
2FC1    C5 97 54 02               LDS         DX,dword ptr 0x254[BX] 
2FC5    26 8B 05                  MOV         AX,word ptr ES:[DI] 
2FC8    89 D3                     MOV         BX,DX 
2FCA    89 07                     MOV         word ptr [BX],AX 
2FCC    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
2FCF    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
2FD2    8B 8F 54 02               MOV         CX,word ptr 0x254[BX] 
2FD6    8B 87 56 02               MOV         AX,word ptr 0x256[BX] 
2FDA    8B BF 50 02               MOV         DI,word ptr 0x250[BX] 
2FDE    8B 97 52 02               MOV         DX,word ptr 0x252[BX] 
2FE2    89 CB                     MOV         BX,CX 
2FE4    89 C1                     MOV         CX,AX 
2FE6    89 F8                     MOV         AX,DI 
2FE8    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
2FED    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
2FF0    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
2FF3    FF B7 56 02               PUSH        word ptr 0x256[BX] 
2FF7    FF B7 54 02               PUSH        word ptr 0x254[BX] 
2FFB    B8 00 00                  MOV         AX,Interface_DATA2 
2FFE    50                        PUSH        AX 
2FFF    B8 72 03                  MOV         AX,offset L$570 
3002    50                        PUSH        AX 
3003    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3008    83 C4 08                  ADD         SP,0x0008 
300B    B8 00 00                  MOV         AX,Interface_DATA2 
300E    50                        PUSH        AX 
300F    B8 93 03                  MOV         AX,offset L$571 
3012    50                        PUSH        AX 
3013    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3018    83 C4 04                  ADD         SP,0x0004 
301B    B8 00 00                  MOV         AX,seg void far AppInterface::OnBackButtonPressed( Node far * ) 
301E    50                        PUSH        AX 
301F    B8 00 00                  MOV         AX,offset void far AppInterface::OnBackButtonPressed( Node far * ) 
3022    50                        PUSH        AX 
3023    BB AF 03                  MOV         BX,offset L$572 
3026    B9 00 00                  MOV         CX,Interface_DATA2 
3029    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
302C    8C D2                     MOV         DX,SS 
302E    9A 00 00 00 00            CALL        ButtonNode::Data far * far ButtonNode::Construct( Allocator far &, char const far *, void (far *)( )) 
3033    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3036    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3039    89 87 58 02               MOV         word ptr 0x258[BX],AX 
303D    89 97 5A 02               MOV         word ptr 0x25a[BX],DX 
3041    C4 87 50 02               LES         AX,dword ptr 0x250[BX] 
3045    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
3049    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
304C    8E 9D 5A 02               MOV         DS,word ptr 0x25a[DI] 
3050    89 C7                     MOV         DI,AX 
3052    26 8B 05                  MOV         AX,word ptr ES:[DI] 
3055    89 07                     MOV         word ptr [BX],AX 
3057    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
305A    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
305D    8B 87 58 02               MOV         AX,word ptr 0x258[BX] 
3061    8B 97 5A 02               MOV         DX,word ptr 0x25a[BX] 
3065    9A 00 00 00 00            CALL        Coord far ButtonNode::CalculateSize( Node far * ) 
306A    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
306D    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
3071    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
3074    8E 9D 5A 02               MOV         DS,word ptr 0x25a[DI] 
3078    89 47 07                  MOV         word ptr 0x7[BX],AX 
307B    89 57 09                  MOV         word ptr 0x9[BX],DX 
307E    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3081    89 FB                     MOV         BX,DI 
3083    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
3087    8E 9D 5A 02               MOV         DS,word ptr 0x25a[DI] 
308B    C7 47 03 01 00            MOV         word ptr 0x3[BX],0x0001 
3090    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3093    89 FB                     MOV         BX,DI 
3095    8B 9F 54 02               MOV         BX,word ptr 0x254[BX] 
3099    8E 9D 56 02               MOV         DS,word ptr 0x256[DI] 
309D    8E 46 E2                  MOV         ES,word ptr -0x1e[BP] 
30A0    26 8B 95 58 02            MOV         DX,word ptr ES:0x258[DI] 
30A5    26 8B 8D 5A 02            MOV         CX,word ptr ES:0x25a[DI] 
30AA    8B 47 09                  MOV         AX,word ptr 0x9[BX] 
30AD    8E D9                     MOV         DS,CX 
30AF    89 D3                     MOV         BX,DX 
30B1    89 47 05                  MOV         word ptr 0x5[BX],AX 
30B4    06                        PUSH        ES 
30B5    1F                        POP         DS 
30B6    89 FB                     MOV         BX,DI 
30B8    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
30BC    8B 85 5A 02               MOV         AX,word ptr 0x25a[DI] 
30C0    8B 95 50 02               MOV         DX,word ptr 0x250[DI] 
30C4    8B 8D 52 02               MOV         CX,word ptr 0x252[DI] 
30C8    89 4E FA                  MOV         word ptr -0x6[BP],CX 
30CB    89 C1                     MOV         CX,AX 
30CD    89 D0                     MOV         AX,DX 
30CF    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
30D2    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
30D7    B8 00 00                  MOV         AX,seg void far AppInterface::OnForwardButtonPressed( Node far * ) 
30DA    50                        PUSH        AX 
30DB    B8 00 00                  MOV         AX,offset void far AppInterface::OnForwardButtonPressed( Node far * ) 
30DE    50                        PUSH        AX 
30DF    BB B3 03                  MOV         BX,offset L$573 
30E2    B9 00 00                  MOV         CX,Interface_DATA2 
30E5    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
30E8    8C D2                     MOV         DX,SS 
30EA    9A 00 00 00 00            CALL        ButtonNode::Data far * far ButtonNode::Construct( Allocator far &, char const far *, void (far *)( )) 
30EF    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
30F2    89 FB                     MOV         BX,DI 
30F4    89 87 5C 02               MOV         word ptr 0x25c[BX],AX 
30F8    89 97 5E 02               MOV         word ptr 0x25e[BX],DX 
30FC    C4 87 50 02               LES         AX,dword ptr 0x250[BX] 
3100    8B 9F 5C 02               MOV         BX,word ptr 0x25c[BX] 
3104    8E 9D 5E 02               MOV         DS,word ptr 0x25e[DI] 
3108    89 C7                     MOV         DI,AX 
310A    26 8B 05                  MOV         AX,word ptr ES:[DI] 
310D    89 07                     MOV         word ptr [BX],AX 
310F    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3112    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3115    8B 87 5C 02               MOV         AX,word ptr 0x25c[BX] 
3119    8B 97 5E 02               MOV         DX,word ptr 0x25e[BX] 
311D    9A 00 00 00 00            CALL        Coord far ButtonNode::CalculateSize( Node far * ) 
3122    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3125    8B 9F 5C 02               MOV         BX,word ptr 0x25c[BX] 
3129    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
312C    8E 9D 5E 02               MOV         DS,word ptr 0x25e[DI] 
3130    89 47 07                  MOV         word ptr 0x7[BX],AX 
3133    89 57 09                  MOV         word ptr 0x9[BX],DX 
3136    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3139    89 FB                     MOV         BX,DI 
313B    C5 BF 58 02               LDS         DI,dword ptr 0x258[BX] 
313F    8B 45 03                  MOV         AX,word ptr 0x3[DI] 
3142    03 45 07                  ADD         AX,word ptr 0x7[DI] 
3145    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3148    C5 BF 5C 02               LDS         DI,dword ptr 0x25c[BX] 
314C    40                        INC         AX 
314D    40                        INC         AX 
314E    89 45 03                  MOV         word ptr 0x3[DI],AX 
3151    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3154    C4 87 54 02               LES         AX,dword ptr 0x254[BX] 
3158    C5 BF 5C 02               LDS         DI,dword ptr 0x25c[BX] 
315C    89 C3                     MOV         BX,AX 
315E    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
3162    89 45 05                  MOV         word ptr 0x5[DI],AX 
3165    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3168    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
316B    8B 87 5C 02               MOV         AX,word ptr 0x25c[BX] 
316F    8B 8F 5E 02               MOV         CX,word ptr 0x25e[BX] 
3173    8B BF 50 02               MOV         DI,word ptr 0x250[BX] 
3177    8B 97 52 02               MOV         DX,word ptr 0x252[BX] 
317B    89 C3                     MOV         BX,AX 
317D    89 F8                     MOV         AX,DI 
317F    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
3184    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3187    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
318A    FF B7 5E 02               PUSH        word ptr 0x25e[BX] 
318E    FF B7 5C 02               PUSH        word ptr 0x25c[BX] 
3192    FF B7 5A 02               PUSH        word ptr 0x25a[BX] 
3196    FF B7 58 02               PUSH        word ptr 0x258[BX] 
319A    B8 00 00                  MOV         AX,Interface_DATA2 
319D    50                        PUSH        AX 
319E    B8 B7 03                  MOV         AX,offset L$574 
31A1    50                        PUSH        AX 
31A2    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
31A7    83 C4 0C                  ADD         SP,0x000c 
31AA    B8 00 00                  MOV         AX,Interface_DATA2 
31AD    50                        PUSH        AX 
31AE    B8 E5 03                  MOV         AX,offset L$575 
31B1    50                        PUSH        AX 
31B2    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
31B7    83 C4 04                  ADD         SP,0x0004 
31BA    B8 00 00                  MOV         AX,seg void far AppInterface::OnAddressBarSubmit( Node far * ) 
31BD    50                        PUSH        AX 
31BE    B8 00 00                  MOV         AX,offset void far AppInterface::OnAddressBarSubmit( Node far * ) 
31C1    50                        PUSH        AX 
31C2    B8 FF 01                  MOV         AX,0x01ff 
31C5    50                        PUSH        AX 
31C6    83 C3 04                  ADD         BX,0x0004 
31C9    8B 4E E2                  MOV         CX,word ptr -0x1e[BP] 
31CC    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
31CF    8C D2                     MOV         DX,SS 
31D1    9A 00 00 00 00            CALL        TextFieldNode::Data far * far TextFieldNode::Construct( Allocator far &, char far *, int, void (far *)( )) 
31D6    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
31D9    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
31DC    89 07                     MOV         word ptr [BX],AX 
31DE    89 57 02                  MOV         word ptr 0x2[BX],DX 
31E1    C4 87 50 02               LES         AX,dword ptr 0x250[BX] 
31E5    8B 1F                     MOV         BX,word ptr [BX] 
31E7    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
31EA    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
31ED    89 C7                     MOV         DI,AX 
31EF    26 8B 05                  MOV         AX,word ptr ES:[DI] 
31F2    89 07                     MOV         word ptr [BX],AX 
31F4    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
31F7    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
31FA    8B 9F 5C 02               MOV         BX,word ptr 0x25c[BX] 
31FE    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
3201    8E 9D 5E 02               MOV         DS,word ptr 0x25e[DI] 
3205    8B 47 03                  MOV         AX,word ptr 0x3[BX] 
3208    03 47 07                  ADD         AX,word ptr 0x7[BX] 
320B    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
320E    89 FB                     MOV         BX,DI 
3210    8B 1F                     MOV         BX,word ptr [BX] 
3212    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
3215    40                        INC         AX 
3216    40                        INC         AX 
3217    89 47 03                  MOV         word ptr 0x3[BX],AX 
321A    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
321D    89 FB                     MOV         BX,DI 
321F    8B 9F 54 02               MOV         BX,word ptr 0x254[BX] 
3223    8E 85 56 02               MOV         ES,word ptr 0x256[DI] 
3227    C5 15                     LDS         DX,dword ptr [DI] 
3229    26 8B 47 09               MOV         AX,word ptr ES:0x9[BX] 
322D    89 D3                     MOV         BX,DX 
322F    89 47 05                  MOV         word ptr 0x5[BX],AX 
3232    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3235    89 FB                     MOV         BX,DI 
3237    8B 1F                     MOV         BX,word ptr [BX] 
3239    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
323C    36 C4 3E 00 00            LES         DI,dword ptr SS:VideoDriver far * far Platform::video 
3241    26 8B 05                  MOV         AX,word ptr ES:[DI] 
3244    2B 47 03                  SUB         AX,word ptr 0x3[BX] 
3247    48                        DEC         AX 
3248    89 47 07                  MOV         word ptr 0x7[BX],AX 
324B    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
324E    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3251    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
3255    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
3258    8E 9D 5A 02               MOV         DS,word ptr 0x25a[DI] 
325C    8E 46 E2                  MOV         ES,word ptr -0x1e[BP] 
325F    26 8B 15                  MOV         DX,word ptr ES:[DI] 
3262    26 8B 4D 02               MOV         CX,word ptr ES:0x2[DI] 
3266    8B 47 09                  MOV         AX,word ptr 0x9[BX] 
3269    8E D9                     MOV         DS,CX 
326B    89 D3                     MOV         BX,DX 
326D    89 47 09                  MOV         word ptr 0x9[BX],AX 
3270    06                        PUSH        ES 
3271    1F                        POP         DS 
3272    89 FB                     MOV         BX,DI 
3274    8B 07                     MOV         AX,word ptr [BX] 
3276    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
3279    8B BD 50 02               MOV         DI,word ptr 0x250[DI] 
327D    8B 8F 52 02               MOV         CX,word ptr 0x252[BX] 
3281    89 4E FA                  MOV         word ptr -0x6[BP],CX 
3284    89 C3                     MOV         BX,AX 
3286    89 D1                     MOV         CX,DX 
3288    89 F8                     MOV         AX,DI 
328A    8B 56 FA                  MOV         DX,word ptr -0x6[BP] 
328D    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
3292    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3295    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3298    FF 77 02                  PUSH        word ptr 0x2[BX] 
329B    FF 37                     PUSH        word ptr [BX] 
329D    B8 00 00                  MOV         AX,Interface_DATA2 
32A0    50                        PUSH        AX 
32A1    B8 01 04                  MOV         AX,offset L$576 
32A4    50                        PUSH        AX 
32A5    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
32AA    83 C4 08                  ADD         SP,0x0008 
32AD    B8 00 00                  MOV         AX,Interface_DATA2 
32B0    50                        PUSH        AX 
32B1    B8 24 04                  MOV         AX,offset L$577 
32B4    50                        PUSH        AX 
32B5    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
32BA    83 C4 04                  ADD         SP,0x0004 
32BD    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
32C0    8C D2                     MOV         DX,SS 
32C2    9A 00 00 00 00            CALL        StatusBarNode::Data far * far StatusBarNode::Construct( Allocator far & ) 
32C7    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
32CA    89 87 60 02               MOV         word ptr 0x260[BX],AX 
32CE    89 97 62 02               MOV         word ptr 0x262[BX],DX 
32D2    36 C4 3E 00 00            LES         DI,dword ptr SS:VideoDriver far * far Platform::video 
32D7    C5 97 60 02               LDS         DX,dword ptr 0x260[BX] 
32DB    26 8B 05                  MOV         AX,word ptr ES:[DI] 
32DE    89 D3                     MOV         BX,DX 
32E0    89 47 07                  MOV         word ptr 0x7[BX],AX 
32E3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
32E6    8A 84 60 04               MOV         AL,byte ptr 0x460[SI] 
32EA    30 E4                     XOR         AH,AH 
32EC    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
32EF    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
32F2    C5 B7 60 02               LDS         SI,dword ptr 0x260[BX] 
32F6    40                        INC         AX 
32F7    40                        INC         AX 
32F8    89 44 09                  MOV         word ptr 0x9[SI],AX 
32FB    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
32FE    C5 B7 60 02               LDS         SI,dword ptr 0x260[BX] 
3302    C7 44 03 00 00            MOV         word ptr 0x3[SI],0x0000 
3307    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
330A    C5 B7 60 02               LDS         SI,dword ptr 0x260[BX] 
330E    36 C4 1E 00 00            LES         BX,dword ptr SS:VideoDriver far * far Platform::video 
3313    26 8B 47 02               MOV         AX,word ptr ES:0x2[BX] 
3317    2B 44 09                  SUB         AX,word ptr 0x9[SI] 
331A    89 44 05                  MOV         word ptr 0x5[SI],AX 
331D    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3320    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3323    8B 97 60 02               MOV         DX,word ptr 0x260[BX] 
3327    8B 8F 62 02               MOV         CX,word ptr 0x262[BX] 
332B    8B 87 50 02               MOV         AX,word ptr 0x250[BX] 
332F    8B B7 52 02               MOV         SI,word ptr 0x252[BX] 
3333    89 D3                     MOV         BX,DX 
3335    89 F2                     MOV         DX,SI 
3337    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
333C    16                        PUSH        SS 
333D    07                        POP         ES 
333E    8D 7E F4                  LEA         DI,-0xc[BP] 
3341    16                        PUSH        SS 
3342    1F                        POP         DS 
3343    8D 76 EE                  LEA         SI,-0x12[BP] 
3346    A5                        MOVSW       
3347    A5                        MOVSW       
3348    A4                        MOVSB       
3349    C6 46 F5 00               MOV         byte ptr -0xb[BP],0x00 
334D    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3350    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
3353    8B 87 60 02               MOV         AX,word ptr 0x260[BX] 
3357    8B 97 62 02               MOV         DX,word ptr 0x262[BX] 
335B    8C D1                     MOV         CX,SS 
335D    8D 5E F4                  LEA         BX,-0xc[BP] 
3360    9A 00 00 00 00            CALL        void far Node::SetStyle( ElementStyle const far & ) 
3365    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3368    8B 5E E4                  MOV         BX,word ptr -0x1c[BP] 
336B    FF B7 62 02               PUSH        word ptr 0x262[BX] 
336F    FF B7 60 02               PUSH        word ptr 0x260[BX] 
3373    B8 00 00                  MOV         AX,Interface_DATA2 
3376    50                        PUSH        AX 
3377    B8 3F 04                  MOV         AX,offset L$578 
337A    50                        PUSH        AX 
337B    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3380    83 C4 08                  ADD         SP,0x0008 
3383    B8 00 00                  MOV         AX,Interface_DATA2 
3386    50                        PUSH        AX 
3387    B8 61 04                  MOV         AX,offset L$579 
338A    50                        PUSH        AX 
338B    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3390    83 C4 04                  ADD         SP,0x0004 
3393    B8 00 00                  MOV         AX,seg void far AppInterface::OnScrollBarMoved( Node far * ) 
3396    50                        PUSH        AX 
3397    B8 00 00                  MOV         AX,offset void far AppInterface::OnScrollBarMoved( Node far * ) 
339A    50                        PUSH        AX 
339B    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
339E    8B 9F 14 02               MOV         BX,word ptr 0x214[BX] 
33A2    8B 76 E4                  MOV         SI,word ptr -0x1c[BP] 
33A5    8E 9C 16 02               MOV         DS,word ptr 0x216[SI] 
33A9    8B 8F 50 02               MOV         CX,word ptr 0x250[BX] 
33AD    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
33B0    89 F3                     MOV         BX,SI 
33B2    8B 9F 6A 02               MOV         BX,word ptr 0x26a[BX] 
33B6    B8 00 00                  MOV         AX,offset MallocWrapper far MemoryManager::interfaceAllocator 
33B9    8C D2                     MOV         DX,SS 
33BB    9A 00 00 00 00            CALL        ScrollBarNode::Data far * far ScrollBarNode::Construct( Allocator far &, int, int, void (far *)( )) 
33C0    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
33C3    89 F3                     MOV         BX,SI 
33C5    89 87 64 02               MOV         word ptr 0x264[BX],AX 
33C9    89 97 66 02               MOV         word ptr 0x266[BX],DX 
33CD    8B 9F 50 02               MOV         BX,word ptr 0x250[BX] 
33D1    8E 84 52 02               MOV         ES,word ptr 0x252[SI] 
33D5    8B B4 64 02               MOV         SI,word ptr 0x264[SI] 
33D9    8B 7E E4                  MOV         DI,word ptr -0x1c[BP] 
33DC    8E 9D 66 02               MOV         DS,word ptr 0x266[DI] 
33E0    26 8B 07                  MOV         AX,word ptr ES:[BX] 
33E3    89 04                     MOV         word ptr [SI],AX 
33E5    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
33E8    89 FB                     MOV         BX,DI 
33EA    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
33EE    89 FE                     MOV         SI,DI 
33F0    8E 9C 5A 02               MOV         DS,word ptr 0x25a[SI] 
33F4    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
33F7    03 47 09                  ADD         AX,word ptr 0x9[BX] 
33FA    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
33FD    89 FB                     MOV         BX,DI 
33FF    8B 9F 64 02               MOV         BX,word ptr 0x264[BX] 
3403    8E 9C 66 02               MOV         DS,word ptr 0x266[SI] 
3407    40                        INC         AX 
3408    40                        INC         AX 
3409    89 47 05                  MOV         word ptr 0x5[BX],AX 
340C    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
340F    89 FB                     MOV         BX,DI 
3411    8B 9F 64 02               MOV         BX,word ptr 0x264[BX] 
3415    8E 9C 66 02               MOV         DS,word ptr 0x266[SI] 
3419    C7 47 07 10 00            MOV         word ptr 0x7[BX],0x0010 
341E    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3421    89 FB                     MOV         BX,DI 
3423    8B 9F 64 02               MOV         BX,word ptr 0x264[BX] 
3427    8E 9C 66 02               MOV         DS,word ptr 0x266[SI] 
342B    36 C4 36 00 00            LES         SI,dword ptr SS:VideoDriver far * far Platform::video 
3430    26 8B 44 02               MOV         AX,word ptr ES:0x2[SI] 
3434    2B 47 05                  SUB         AX,word ptr 0x5[BX] 
3437    8E 46 E2                  MOV         ES,word ptr -0x1e[BP] 
343A    89 FE                     MOV         SI,DI 
343C    26 8B B4 60 02            MOV         SI,word ptr ES:0x260[SI] 
3441    26 8E 85 62 02            MOV         ES,word ptr ES:0x262[DI] 
3446    26 2B 44 09               SUB         AX,word ptr ES:0x9[SI] 
344A    89 47 09                  MOV         word ptr 0x9[BX],AX 
344D    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3450    89 FB                     MOV         BX,DI 
3452    8B 9F 64 02               MOV         BX,word ptr 0x264[BX] 
3456    89 FE                     MOV         SI,DI 
3458    8E 9C 66 02               MOV         DS,word ptr 0x266[SI] 
345C    36 C4 36 00 00            LES         SI,dword ptr SS:VideoDriver far * far Platform::video 
3461    26 8B 04                  MOV         AX,word ptr ES:[SI] 
3464    2B 47 07                  SUB         AX,word ptr 0x7[BX] 
3467    89 47 03                  MOV         word ptr 0x3[BX],AX 
346A    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
346D    89 FB                     MOV         BX,DI 
346F    8B 9F 64 02               MOV         BX,word ptr 0x264[BX] 
3473    89 FE                     MOV         SI,DI 
3475    8B 8C 66 02               MOV         CX,word ptr 0x266[SI] 
3479    8B 84 50 02               MOV         AX,word ptr 0x250[SI] 
347D    8B 94 52 02               MOV         DX,word ptr 0x252[SI] 
3481    9A 00 00 00 00            CALL        void far Node::AddChild( Node far * ) 
3486    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3489    89 FB                     MOV         BX,DI 
348B    FF B7 66 02               PUSH        word ptr 0x266[BX] 
348F    FF B7 64 02               PUSH        word ptr 0x264[BX] 
3493    B8 00 00                  MOV         AX,Interface_DATA2 
3496    50                        PUSH        AX 
3497    B8 7F 04                  MOV         AX,offset L$580 
349A    50                        PUSH        AX 
349B    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
34A0    83 C4 08                  ADD         SP,0x0008 
34A3    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
34A6    C7 87 04 02 00 00         MOV         word ptr 0x204[BX],0x0000 
34AC    8B 9F 58 02               MOV         BX,word ptr 0x258[BX] 
34B0    8E 9C 5A 02               MOV         DS,word ptr 0x25a[SI] 
34B4    8B 47 05                  MOV         AX,word ptr 0x5[BX] 
34B7    03 47 09                  ADD         AX,word ptr 0x9[BX] 
34BA    40                        INC         AX 
34BB    40                        INC         AX 
34BC    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
34BF    89 FB                     MOV         BX,DI 
34C1    89 87 06 02               MOV         word ptr 0x206[BX],AX 
34C5    8B B4 64 02               MOV         SI,word ptr 0x264[SI] 
34C9    8E 87 66 02               MOV         ES,word ptr 0x266[BX] 
34CD    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
34D2    8B 07                     MOV         AX,word ptr [BX] 
34D4    26 2B 44 07               SUB         AX,word ptr ES:0x7[SI] 
34D8    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
34DB    89 FB                     MOV         BX,DI 
34DD    89 87 08 02               MOV         word ptr 0x208[BX],AX 
34E1    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
34E6    8B 47 02                  MOV         AX,word ptr 0x2[BX] 
34E9    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
34EC    89 FB                     MOV         BX,DI 
34EE    2B 87 06 02               SUB         AX,word ptr 0x206[BX] 
34F2    8B 9F 60 02               MOV         BX,word ptr 0x260[BX] 
34F6    89 FE                     MOV         SI,DI 
34F8    8E 9C 62 02               MOV         DS,word ptr 0x262[SI] 
34FC    8B 57 09                  MOV         DX,word ptr 0x9[BX] 
34FF    29 D0                     SUB         AX,DX 
3501    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3504    89 FB                     MOV         BX,DI 
3506    89 87 0A 02               MOV         word ptr 0x20a[BX],AX 
350A    89 87 6C 02               MOV         word ptr 0x26c[BX],AX 
350E    B8 00 00                  MOV         AX,Interface_DATA2 
3511    50                        PUSH        AX 
3512    B8 A4 04                  MOV         AX,offset L$581 
3515    50                        PUSH        AX 
3516    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
351B    83 C4 04                  ADD         SP,0x0004 
351E    9A 00 00 00 00            CALL        StylePool far & far StylePool::Get() 
3523    89 C3                     MOV         BX,AX 
3525    8E DA                     MOV         DS,DX 
3527    8B 47 18                  MOV         AX,word ptr 0x18[BX] 
352A    89 47 1A                  MOV         word ptr 0x1a[BX],AX 
352D    B8 00 00                  MOV         AX,Interface_DATA2 
3530    50                        PUSH        AX 
3531    B8 C4 04                  MOV         AX,offset L$582 
3534    50                        PUSH        AX 
3535    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
353A    83 C4 04                  ADD         SP,0x0004 
353D    B8 00 00                  MOV         AX,Interface_DATA2 
3540    50                        PUSH        AX 
3541    B8 E3 04                  MOV         AX,offset L$583 
3544    50                        PUSH        AX 
3545    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
354A    83 C4 04                  ADD         SP,0x0004 
354D    8E 5E E2                  MOV         DS,word ptr -0x1e[BP] 
3550    89 FB                     MOV         BX,DI 
3552    8B 9F 50 02               MOV         BX,word ptr 0x250[BX] 
3556    8B 94 52 02               MOV         DX,word ptr 0x252[SI] 
355A    EB 0F                     JMP         L$473 
355C                          L$472:
355C    8E DA                     MOV         DS,DX 
355E    80 4F 02 80               OR          byte ptr 0x2[BX],0x80 
3562    89 D8                     MOV         AX,BX 
3564    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
3569    89 C3                     MOV         BX,AX 
356B                          L$473:
356B    85 D2                     TEST        DX,DX 
356D    75 ED                     JNE         L$472 
356F    85 DB                     TEST        BX,BX 
3571    75 E9                     JNE         L$472 
3573    B8 00 00                  MOV         AX,Interface_DATA2 
3576    50                        PUSH        AX 
3577    B8 03 05                  MOV         AX,offset L$584 
357A    E9 4E CC                  JMP         L$1 

Routine Size: 1806 bytes,    Routine Base: Interface_TEXT + 2E6F

357D                          void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool ):
357D    56                        PUSH        SI 
357E    57                        PUSH        DI 
357F    55                        PUSH        BP 
3580    89 E5                     MOV         BP,SP 
3582    83 EC 0A                  SUB         SP,0x000a 
3585    89 C6                     MOV         SI,AX 
3587    89 56 FE                  MOV         word ptr -0x2[BP],DX 
358A    89 DF                     MOV         DI,BX 
358C    89 4E FC                  MOV         word ptr -0x4[BP],CX 
358F    B8 00 00                  MOV         AX,Interface_DATA2 
3592    50                        PUSH        AX 
3593    B8 22 05                  MOV         AX,offset L$585 
3596    50                        PUSH        AX 
3597    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
359C    83 C4 04                  ADD         SP,0x0004 
359F    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
35A4    C4 0F                     LES         CX,dword ptr [BX] 
35A6    89 D8                     MOV         AX,BX 
35A8    8C DA                     MOV         DX,DS 
35AA    89 CB                     MOV         BX,CX 
35AC    26 FF 5F 0C               CALL        dword ptr ES:0xc[BX] 
35B0    80 7E 0A 00               CMP         byte ptr 0xa[BP],0x00 
35B4    74 24                     JE          L$474 
35B6    B8 00 00                  MOV         AX,Interface_DATA2 
35B9    50                        PUSH        AX 
35BA    B8 40 05                  MOV         AX,offset L$586 
35BD    50                        PUSH        AX 
35BE    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
35C3    83 C4 04                  ADD         SP,0x0004 
35C6    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
35CB    C5 47 04                  LDS         AX,dword ptr 0x4[BX] 
35CE    89 C3                     MOV         BX,AX 
35D0    C4 4F 0A                  LES         CX,dword ptr 0xa[BX] 
35D3    8C DA                     MOV         DX,DS 
35D5    89 CB                     MOV         BX,CX 
35D7    26 FF 1F                  CALL        dword ptr ES:[BX] 
35DA                          L$474:
35DA    B8 00 00                  MOV         AX,Interface_DATA2 
35DD    50                        PUSH        AX 
35DE    B8 59 05                  MOV         AX,offset L$587 
35E1    50                        PUSH        AX 
35E2    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
35E7    83 C4 04                  ADD         SP,0x0004 
35EA    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
35ED    FF B4 52 02               PUSH        word ptr 0x252[SI] 
35F1    FF B4 50 02               PUSH        word ptr 0x250[SI] 
35F5    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
35F9    8B 94 16 02               MOV         DX,word ptr 0x216[SI] 
35FD    05 E0 02                  ADD         AX,0x02e0 
3600    89 FB                     MOV         BX,DI 
3602    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
3605    9A 00 00 00 00            CALL        void far PageRenderer::DrawAll( DrawContext far &, Node far * ) 
360A    B8 00 00                  MOV         AX,Interface_DATA2 
360D    50                        PUSH        AX 
360E    B8 72 05                  MOV         AX,offset L$588 
3611    50                        PUSH        AX 
3612    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3617    83 C4 04                  ADD         SP,0x0004 
361A    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
361F    8A 57 09                  MOV         DL,byte ptr 0x9[BX] 
3622    B8 00 00                  MOV         AX,Interface_DATA2 
3625    50                        PUSH        AX 
3626    B8 8A 05                  MOV         AX,offset L$589 
3629    50                        PUSH        AX 
362A    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
362F    83 C4 04                  ADD         SP,0x0004 
3632    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
3635    8B 1D                     MOV         BX,word ptr [DI] 
3637    89 5E F6                  MOV         word ptr -0xa[BP],BX 
363A    8E 5D 02                  MOV         DS,word ptr 0x2[DI] 
363D    8B 5F 0A                  MOV         BX,word ptr 0xa[BX] 
3640    89 5E F8                  MOV         word ptr -0x8[BP],BX 
3643    8B 5E F6                  MOV         BX,word ptr -0xa[BP] 
3646    8B 47 0C                  MOV         AX,word ptr 0xc[BX] 
3649    89 46 FA                  MOV         word ptr -0x6[BP],AX 
364C    88 D3                     MOV         BL,DL 
364E    30 FF                     XOR         BH,BH 
3650    53                        PUSH        BX 
3651    36 C4 1E 00 00            LES         BX,dword ptr SS:VideoDriver far * far Platform::video 
3656    26 FF 37                  PUSH        word ptr ES:[BX] 
3659    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
365C    26 8B 84 06 02            MOV         AX,word ptr ES:0x206[SI] 
3661    48                        DEC         AX 
3662    50                        PUSH        AX 
3663    31 C0                     XOR         AX,AX 
3665    50                        PUSH        AX 
3666    89 FB                     MOV         BX,DI 
3668    8B 4E FC                  MOV         CX,word ptr -0x4[BP] 
366B    8B 46 F6                  MOV         AX,word ptr -0xa[BP] 
366E    8C DA                     MOV         DX,DS 
3670    C5 76 F8                  LDS         SI,dword ptr -0x8[BP] 
3673    FF 5C 04                  CALL        dword ptr 0x4[SI] 
3676    B8 00 00                  MOV         AX,Interface_DATA2 
3679    50                        PUSH        AX 
367A    B8 A5 05                  MOV         AX,offset L$590 
367D    50                        PUSH        AX 
367E    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
3683    83 C4 04                  ADD         SP,0x0004 
3686    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
368B    C4 37                     LES         SI,dword ptr [BX] 
368D    89 D8                     MOV         AX,BX 
368F    8C DA                     MOV         DX,DS 
3691    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
3695    B8 00 00                  MOV         AX,Interface_DATA2 
3698    50                        PUSH        AX 
3699    B8 C3 05                  MOV         AX,offset L$591 
369C    50                        PUSH        AX 
369D    9A 00 00 00 00            CALL        void far MemoryDebugLog( char const far *, ... ) 
36A2    83 C4 04                  ADD         SP,0x0004 
36A5    E9 2F E9                  JMP         L$308 

Routine Size: 299 bytes,    Routine Base: Interface_TEXT + 357D

36A8                          void far AppInterface::SetTitle( char const far * ):
36A8    56                        PUSH        SI 
36A9    57                        PUSH        DI 
36AA    55                        PUSH        BP 
36AB    89 E5                     MOV         BP,SP 
36AD    83 EC 16                  SUB         SP,0x0016 
36B0    89 C6                     MOV         SI,AX 
36B2    89 56 FA                  MOV         word ptr -0x6[BP],DX 
36B5    B8 50 00                  MOV         AX,0x0050 
36B8    50                        PUSH        AX 
36B9    8D BC 6E 02               LEA         DI,0x26e[SI] 
36BD    89 F8                     MOV         AX,DI 
36BF    9A 00 00 00 00            CALL        strncpy_ 
36C4    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
36C7    C6 84 BD 02 00            MOV         byte ptr 0x2bd[SI],0x00 
36CC    8B 84 54 02               MOV         AX,word ptr 0x254[SI] 
36D0    8B 94 56 02               MOV         DX,word ptr 0x256[SI] 
36D4    9A 00 00 00 00            CALL        Font far * far Node::GetStyleFont() 
36D9    89 46 FC                  MOV         word ptr -0x4[BP],AX 
36DC    89 56 FE                  MOV         word ptr -0x2[BP],DX 
36DF    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
36E2    8B 84 54 02               MOV         AX,word ptr 0x254[SI] 
36E6    8B 94 56 02               MOV         DX,word ptr 0x256[SI] 
36EA    9A 00 00 00 00            CALL        ElementStyle const far & far Node::GetStyle() 
36EF    89 C3                     MOV         BX,AX 
36F1    8E DA                     MOV         DS,DX 
36F3    8A 07                     MOV         AL,byte ptr [BX] 
36F5    34 80                     XOR         AL,0x80 
36F7    04 80                     ADD         AL,0x80 
36F9    98                        CBW         
36FA    50                        PUSH        AX 
36FB    89 FB                     MOV         BX,DI 
36FD    8B 4E FA                  MOV         CX,word ptr -0x6[BP] 
3700    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
3703    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3706    9A 00 00 00 00            CALL        int far Font::CalculateWidth( char const far *, FontStyle::Type ) 
370B    89 C3                     MOV         BX,AX 
370D    36 C5 3E 00 00            LDS         DI,dword ptr SS:VideoDriver far * far Platform::video 
3712    8B 05                     MOV         AX,word ptr [DI] 
3714    99                        CWD         
3715    2B C2                     SUB         AX,DX 
3717    D1 F8                     SAR         AX,0x01 
3719    89 C1                     MOV         CX,AX 
371B    89 D8                     MOV         AX,BX 
371D    99                        CWD         
371E    2B C2                     SUB         AX,DX 
3720    D1 F8                     SAR         AX,0x01 
3722    29 C1                     SUB         CX,AX 
3724    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
3727    C5 9C 54 02               LDS         BX,dword ptr 0x254[SI] 
372B    89 4F 03                  MOV         word ptr 0x3[BX],CX 
372E    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
3731    C5 9C 54 02               LDS         BX,dword ptr 0x254[SI] 
3735    83 7F 03 00               CMP         word ptr 0x3[BX],0x0000 
3739    7D 05                     JGE         L$475 
373B    C7 47 03 00 00            MOV         word ptr 0x3[BX],0x0000 
3740                          L$475:
3740    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
3745    8B 4F 04                  MOV         CX,word ptr 0x4[BX] 
3748    8B 7F 06                  MOV         DI,word ptr 0x6[BX] 
374B    8B 07                     MOV         AX,word ptr [BX] 
374D    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
3750    89 4E EA                  MOV         word ptr -0x16[BP],CX 
3753    89 7E EC                  MOV         word ptr -0x14[BP],DI 
3756    C7 46 EE 00 00            MOV         word ptr -0x12[BP],0x0000 
375B    C7 46 F0 00 00            MOV         word ptr -0x10[BP],0x0000 
3760    89 46 F2                  MOV         word ptr -0xe[BP],AX 
3763    89 56 F4                  MOV         word ptr -0xc[BP],DX 
3766    31 C0                     XOR         AX,AX 
3768    89 46 F6                  MOV         word ptr -0xa[BP],AX 
376B    89 46 F8                  MOV         word ptr -0x8[BP],AX 
376E    36 C4 3E 00 00            LES         DI,dword ptr SS:InputDriver far * far Platform::input 
3773    26 C5 1D                  LDS         BX,dword ptr ES:[DI] 
3776    89 F8                     MOV         AX,DI 
3778    8C C2                     MOV         DX,ES 
377A    FF 5F 0C                  CALL        dword ptr 0xc[BX] 
377D    36 C5 3E 00 00            LDS         DI,dword ptr SS:VideoDriver far * far Platform::video 
3782    8A 45 08                  MOV         AL,byte ptr 0x8[DI] 
3785    C4 5E EA                  LES         BX,dword ptr -0x16[BP] 
3788    26 8B 57 0A               MOV         DX,word ptr ES:0xa[BX] 
378C    89 56 FE                  MOV         word ptr -0x2[BP],DX 
378F    26 8B 57 0C               MOV         DX,word ptr ES:0xc[BX] 
3793    89 56 FC                  MOV         word ptr -0x4[BP],DX 
3796    30 E4                     XOR         AH,AH 
3798    50                        PUSH        AX 
3799    8E 46 FA                  MOV         ES,word ptr -0x6[BP] 
379C    26 8B 9C 54 02            MOV         BX,word ptr ES:0x254[SI] 
37A1    26 8B 84 56 02            MOV         AX,word ptr ES:0x256[SI] 
37A6    8E C0                     MOV         ES,AX 
37A8    26 FF 77 09               PUSH        word ptr ES:0x9[BX] 
37AC    FF 35                     PUSH        word ptr [DI] 
37AE    8E D8                     MOV         DS,AX 
37B0    FF 77 05                  PUSH        word ptr 0x5[BX] 
37B3    31 C0                     XOR         AX,AX 
37B5    50                        PUSH        AX 
37B6    8C D1                     MOV         CX,SS 
37B8    8D 5E EA                  LEA         BX,-0x16[BP] 
37BB    8B 46 EA                  MOV         AX,word ptr -0x16[BP] 
37BE    8B 56 EC                  MOV         DX,word ptr -0x14[BP] 
37C1    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
37C4    8B 7E FE                  MOV         DI,word ptr -0x2[BP] 
37C7    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
37CA    8E 5E FA                  MOV         DS,word ptr -0x6[BP] 
37CD    C4 BC 54 02               LES         DI,dword ptr 0x254[SI] 
37D1    26 8A 45 02               MOV         AL,byte ptr ES:0x2[DI] 
37D5    24 7F                     AND         AL,0x7f 
37D7    34 C0                     XOR         AL,0xc0 
37D9    04 40                     ADD         AL,0x40 
37DB    98                        CBW         
37DC    89 C3                     MOV         BX,AX 
37DE    D1 E3                     SHL         BX,0x01 
37E0    D1 E3                     SHL         BX,0x01 
37E2    36 C5 B7 00 00            LDS         SI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
37E7    8B 1C                     MOV         BX,word ptr [SI] 
37E9    89 5E FE                  MOV         word ptr -0x2[BP],BX 
37EC    8B 44 02                  MOV         AX,word ptr 0x2[SI] 
37EF    89 46 FC                  MOV         word ptr -0x4[BP],AX 
37F2    06                        PUSH        ES 
37F3    57                        PUSH        DI 
37F4    8C D1                     MOV         CX,SS 
37F6    8D 5E EA                  LEA         BX,-0x16[BP] 
37F9    89 F0                     MOV         AX,SI 
37FB    8C DA                     MOV         DX,DS 
37FD    8E 5E FC                  MOV         DS,word ptr -0x4[BP] 
3800    8B 76 FE                  MOV         SI,word ptr -0x2[BP] 
3803    FF 1C                     CALL        dword ptr [SI] 
3805    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
380A    C4 37                     LES         SI,dword ptr [BX] 
380C    89 D8                     MOV         AX,BX 
380E    8C DA                     MOV         DX,DS 
3810    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
3814    E9 3F F5                  JMP         L$468 

Routine Size: 367 bytes,    Routine Base: Interface_TEXT + 36A8

3817                          bool far AppInterface::IsInterfaceNode( Node far * ):
3817    56                        PUSH        SI 
3818    89 C6                     MOV         SI,AX 
381A    8E DA                     MOV         DS,DX 
381C    8B 84 50 02               MOV         AX,word ptr 0x250[SI] 
3820    8B 94 52 02               MOV         DX,word ptr 0x252[SI] 
3824    39 D1                     CMP         CX,DX 
3826    75 04                     JNE         L$476 
3828    39 C3                     CMP         BX,AX 
382A    74 24                     JE          L$478 
382C                          L$476:
382C    85 C9                     TEST        CX,CX 
382E    75 04                     JNE         L$477 
3830    85 DB                     TEST        BX,BX 
3832    74 20                     JE          L$479 
3834                          L$477:
3834    8E C1                     MOV         ES,CX 
3836    83 C3 0B                  ADD         BX,0x000b 
3839    89 C2                     MOV         DX,AX 
383B    8B 84 52 02               MOV         AX,word ptr 0x252[SI] 
383F    26 8A 4F 02               MOV         CL,byte ptr ES:0x2[BX] 
3843    30 ED                     XOR         CH,CH 
3845    26 8B 1F                  MOV         BX,word ptr ES:[BX] 
3848    39 C3                     CMP         BX,AX 
384A    75 08                     JNE         L$479 
384C    39 D1                     CMP         CX,DX 
384E    75 04                     JNE         L$479 
3850                          L$478:
3850    B0 01                     MOV         AL,0x01 
3852    5E                        POP         SI 
3853    CB                        RETF        
3854                          L$479:
3854    30 C0                     XOR         AL,AL 
3856    5E                        POP         SI 
3857    CB                        RETF        

Routine Size: 65 bytes,    Routine Base: Interface_TEXT + 3817

3858                          bool far AppInterface::FocusNode( Node far * ):
3858    56                        PUSH        SI 
3859    57                        PUSH        DI 
385A    55                        PUSH        BP 
385B    89 E5                     MOV         BP,SP 
385D    83 EC 22                  SUB         SP,0x0022 
3860    89 C6                     MOV         SI,AX 
3862    89 56 FE                  MOV         word ptr -0x2[BP],DX 
3865    89 5E FA                  MOV         word ptr -0x6[BP],BX 
3868    89 4E FC                  MOV         word ptr -0x4[BP],CX 
386B    8E DA                     MOV         DS,DX 
386D    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
3871    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
3875    39 C8                     CMP         AX,CX 
3877    75 08                     JNE         L$480 
3879    3B 5E FA                  CMP         BX,word ptr -0x6[BP] 
387C    75 03                     JNE         L$480 
387E    E9 F4 00                  JMP         L$484 
3881                          L$480:
3881    85 C0                     TEST        AX,AX 
3883    75 04                     JNE         L$481 
3885    85 DB                     TEST        BX,BX 
3887    74 5C                     JE          L$482 
3889                          L$481:
3889    8E D8                     MOV         DS,AX 
388B    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
388E    24 7F                     AND         AL,0x7f 
3890    34 C0                     XOR         AL,0xc0 
3892    04 40                     ADD         AL,0x40 
3894    98                        CBW         
3895    89 C3                     MOV         BX,AX 
3897    D1 E3                     SHL         BX,0x01 
3899    D1 E3                     SHL         BX,0x01 
389B    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
38A0    8B 1D                     MOV         BX,word ptr [DI] 
38A2    89 5E F6                  MOV         word ptr -0xa[BP],BX 
38A5    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
38A8    89 46 F8                  MOV         word ptr -0x8[BP],AX 
38AB    8E C2                     MOV         ES,DX 
38AD    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
38B2    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
38B7    89 46 DE                  MOV         word ptr -0x22[BP],AX 
38BA    89 5E E0                  MOV         word ptr -0x20[BP],BX 
38BD    C6 46 E2 05               MOV         byte ptr -0x1e[BP],0x05 
38C1    31 C0                     XOR         AX,AX 
38C3    89 46 E4                  MOV         word ptr -0x1c[BP],AX 
38C6    89 46 E6                  MOV         word ptr -0x1a[BP],AX 
38C9    89 46 E8                  MOV         word ptr -0x18[BP],AX 
38CC    8D 5E DE                  LEA         BX,-0x22[BP] 
38CF    16                        PUSH        SS 
38D0    53                        PUSH        BX 
38D1    26 8B 9C 18 02            MOV         BX,word ptr ES:0x218[SI] 
38D6    26 8B 8C 1A 02            MOV         CX,word ptr ES:0x21a[SI] 
38DB    89 F8                     MOV         AX,DI 
38DD    8C DA                     MOV         DX,DS 
38DF    C5 7E F6                  LDS         DI,dword ptr -0xa[BP] 
38E2    FF 5D 1C                  CALL        dword ptr 0x1c[DI] 
38E5                          L$482:
38E5    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
38E8    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
38EB    89 84 18 02               MOV         word ptr 0x218[SI],AX 
38EF    8B 46 FC                  MOV         AX,word ptr -0x4[BP] 
38F2    89 84 1A 02               MOV         word ptr 0x21a[SI],AX 
38F6    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
38FA    85 C0                     TEST        AX,AX 
38FC    75 04                     JNE         L$483 
38FE    85 DB                     TEST        BX,BX 
3900    74 73                     JE          L$484 
3902                          L$483:
3902    8E D8                     MOV         DS,AX 
3904    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
3907    24 7F                     AND         AL,0x7f 
3909    34 C0                     XOR         AL,0xc0 
390B    04 40                     ADD         AL,0x40 
390D    98                        CBW         
390E    89 C3                     MOV         BX,AX 
3910    D1 E3                     SHL         BX,0x01 
3912    D1 E3                     SHL         BX,0x01 
3914    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
3919    8B 1D                     MOV         BX,word ptr [DI] 
391B    89 5E F6                  MOV         word ptr -0xa[BP],BX 
391E    8B 45 02                  MOV         AX,word ptr 0x2[DI] 
3921    89 46 F8                  MOV         word ptr -0x8[BP],AX 
3924    8E 46 FE                  MOV         ES,word ptr -0x2[BP] 
3927    26 8B 84 14 02            MOV         AX,word ptr ES:0x214[SI] 
392C    26 8B 9C 16 02            MOV         BX,word ptr ES:0x216[SI] 
3931    89 46 EA                  MOV         word ptr -0x16[BP],AX 
3934    89 5E EC                  MOV         word ptr -0x14[BP],BX 
3937    C6 46 EE 04               MOV         byte ptr -0x12[BP],0x04 
393B    31 C0                     XOR         AX,AX 
393D    89 46 F0                  MOV         word ptr -0x10[BP],AX 
3940    89 46 F2                  MOV         word ptr -0xe[BP],AX 
3943    89 46 F4                  MOV         word ptr -0xc[BP],AX 
3946    8D 5E EA                  LEA         BX,-0x16[BP] 
3949    16                        PUSH        SS 
394A    53                        PUSH        BX 
394B    26 8B 9C 18 02            MOV         BX,word ptr ES:0x218[SI] 
3950    26 8B 8C 1A 02            MOV         CX,word ptr ES:0x21a[SI] 
3955    89 F8                     MOV         AX,DI 
3957    8C DA                     MOV         DX,DS 
3959    C5 7E F6                  LDS         DI,dword ptr -0xa[BP] 
395C    FF 5D 1C                  CALL        dword ptr 0x1c[DI] 
395F    84 C0                     TEST        AL,AL 
3961    75 12                     JNE         L$484 
3963    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3966    C7 84 18 02 00 00         MOV         word ptr 0x218[SI],0x0000 
396C    C7 84 1A 02 00 00         MOV         word ptr 0x21a[SI],0x0000 
3972    E9 E1 F3                  JMP         L$468 
3975                          L$484:
3975    B0 01                     MOV         AL,0x01 
3977    E9 DC F3                  JMP         L$468 

Routine Size: 290 bytes,    Routine Base: Interface_TEXT + 3858

397A                          void far AppInterface::OnBackButtonPressed( Node far * ):
397A    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
397E    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
3983    EA 00 00 00 00            JMP         void far App::PreviousPage() 

Routine Size: 14 bytes,    Routine Base: Interface_TEXT + 397A

3988                          void far AppInterface::OnForwardButtonPressed( Node far * ):
3988    36 A1 00 00               MOV         AX,word ptr SS:App far * far App::app 
398C    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
3991    EA 00 00 00 00            JMP         void far App::NextPage() 

Routine Size: 14 bytes,    Routine Base: Interface_TEXT + 3988

3996                          void far AppInterface::OnAddressBarSubmit( Node far * ):
3996    53                        PUSH        BX 
3997    51                        PUSH        CX 
3998    56                        PUSH        SI 
3999    89 C3                     MOV         BX,AX 
399B    8E DA                     MOV         DS,DX 
399D    36 8B 0E 00 00            MOV         CX,word ptr SS:App far * far App::app 
39A2    36 8B 36 02 00            MOV         SI,word ptr SS:App far * far App::app+0x2 
39A7    31 C0                     XOR         AX,AX 
39A9    50                        PUSH        AX 
39AA    50                        PUSH        AX 
39AB    FF 77 16                  PUSH        word ptr 0x16[BX] 
39AE    FF 77 14                  PUSH        word ptr 0x14[BX] 
39B1    31 DB                     XOR         BX,BX 
39B3    89 C8                     MOV         AX,CX 
39B5    89 F2                     MOV         DX,SI 
39B7    9A 00 00 00 00            CALL        void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * ) 
39BC    89 C8                     MOV         AX,CX 
39BE    05 22 1D                  ADD         AX,0x1d22 
39C1    31 DB                     XOR         BX,BX 
39C3    31 C9                     XOR         CX,CX 
39C5    89 F2                     MOV         DX,SI 
39C7    0E                        PUSH        CS 
39C8    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
39CB    E9 DA 03                  JMP         L$516 

Routine Size: 56 bytes,    Routine Base: Interface_TEXT + 3996

39CE                          void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType ):
39CE    56                        PUSH        SI 
39CF    55                        PUSH        BP 
39D0    89 E5                     MOV         BP,SP 
39D2    89 C6                     MOV         SI,AX 
39D4    8E DA                     MOV         DS,DX 
39D6    8A 46 08                  MOV         AL,byte ptr 0x8[BP] 
39D9    85 C9                     TEST        CX,CX 
39DB    75 04                     JNE         L$485 
39DD    85 DB                     TEST        BX,BX 
39DF    74 12                     JE          L$486 
39E1                          L$485:
39E1    98                        CBW         
39E2    50                        PUSH        AX 
39E3    8B 84 60 02               MOV         AX,word ptr 0x260[SI] 
39E7    8B 94 62 02               MOV         DX,word ptr 0x262[SI] 
39EB    9A 00 00 00 00            CALL        void far StatusBarNode::SetStatus( Node far *, char const far *, StatusBarNode::StatusType ) 
39F0    E9 9F D9                  JMP         L$229 
39F3                          L$486:
39F3    98                        CBW         
39F4    89 C3                     MOV         BX,AX 
39F6    89 F0                     MOV         AX,SI 
39F8    0E                        PUSH        CS 
39F9    E8 00 00                  CALL        void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ) 
39FC    E9 93 D9                  JMP         L$229 

Routine Size: 49 bytes,    Routine Base: Interface_TEXT + 39CE

39FF                          void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType ):
39FF    51                        PUSH        CX 
3A00    56                        PUSH        SI 
3A01    89 C6                     MOV         SI,AX 
3A03    8E DA                     MOV         DS,DX 
3A05    88 D8                     MOV         AL,BL 
3A07    98                        CBW         
3A08    50                        PUSH        AX 
3A09    8B 84 60 02               MOV         AX,word ptr 0x260[SI] 
3A0D    8B 94 62 02               MOV         DX,word ptr 0x262[SI] 
3A11    BB D5 05                  MOV         BX,offset L$592 
3A14    B9 00 00                  MOV         CX,Interface_DATA2 
3A17    9A 00 00 00 00            CALL        void far StatusBarNode::SetStatus( Node far *, char const far *, StatusBarNode::StatusType ) 
3A1C    5E                        POP         SI 
3A1D    59                        POP         CX 
3A1E    CB                        RETF        

Routine Size: 32 bytes,    Routine Base: Interface_TEXT + 39FF

3A1F                          void far AppInterface::ScrollRelative( int ):
3A1F    51                        PUSH        CX 
3A20    56                        PUSH        SI 
3A21    89 C6                     MOV         SI,AX 
3A23    89 D1                     MOV         CX,DX 
3A25    8E DA                     MOV         DS,DX 
3A27    8B 84 6A 02               MOV         AX,word ptr 0x26a[SI] 
3A2B    89 C2                     MOV         DX,AX 
3A2D    01 DA                     ADD         DX,BX 
3A2F    89 94 6A 02               MOV         word ptr 0x26a[SI],DX 
3A33    85 D2                     TEST        DX,DX 
3A35    7D 06                     JGE         L$487 
3A37    C7 84 6A 02 00 00         MOV         word ptr 0x26a[SI],0x0000 
3A3D                          L$487:
3A3D    8E D9                     MOV         DS,CX 
3A3F    C5 9C 14 02               LDS         BX,dword ptr 0x214[SI] 
3A43    81 C3 E0 02               ADD         BX,0x02e0 
3A47    8B 9F 0C 10               MOV         BX,word ptr 0x100c[BX] 
3A4B    8E D9                     MOV         DS,CX 
3A4D    2B 9C 0A 02               SUB         BX,word ptr 0x20a[SI] 
3A51    85 DB                     TEST        BX,BX 
3A53    7D 02                     JGE         L$488 
3A55    31 DB                     XOR         BX,BX 
3A57                          L$488:
3A57    8E D9                     MOV         DS,CX 
3A59    3B 9C 6A 02               CMP         BX,word ptr 0x26a[SI] 
3A5D    7D 04                     JGE         L$489 
3A5F    89 9C 6A 02               MOV         word ptr 0x26a[SI],BX 
3A63                          L$489:
3A63    8E D9                     MOV         DS,CX 
3A65    8B 9C 6A 02               MOV         BX,word ptr 0x26a[SI] 
3A69    29 C3                     SUB         BX,AX 
3A6B    89 F0                     MOV         AX,SI 
3A6D    89 CA                     MOV         DX,CX 
3A6F    0E                        PUSH        CS 
3A70    E8 00 00                  CALL        void far AppInterface::UpdatePageScrollBar() 
3A73    8E D9                     MOV         DS,CX 
3A75    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
3A79    8B 94 16 02               MOV         DX,word ptr 0x216[SI] 
3A7D    05 E0 02                  ADD         AX,0x02e0 
3A80    9A 00 00 00 00            CALL        void far PageRenderer::OnPageScroll( int ) 
3A85    5E                        POP         SI 
3A86    59                        POP         CX 
3A87    CB                        RETF        

Routine Size: 105 bytes,    Routine Base: Interface_TEXT + 3A1F

3A88                          void far AppInterface::ScrollAbsolute( int ):
3A88    56                        PUSH        SI 
3A89    89 C6                     MOV         SI,AX 
3A8B    8E DA                     MOV         DS,DX 
3A8D    2B 9C 6A 02               SUB         BX,word ptr 0x26a[SI] 
3A91    74 04                     JE          L$490 
3A93    0E                        PUSH        CS 
3A94    E8 00 00                  CALL        void far AppInterface::ScrollRelative( int ) 
3A97                          L$490:
3A97    5E                        POP         SI 
3A98    CB                        RETF        

Routine Size: 17 bytes,    Routine Base: Interface_TEXT + 3A88

3A99                          void far AppInterface::CycleNodes( int ):
3A99    51                        PUSH        CX 
3A9A    56                        PUSH        SI 
3A9B    57                        PUSH        DI 
3A9C    55                        PUSH        BP 
3A9D    89 E5                     MOV         BP,SP 
3A9F    83 EC 1C                  SUB         SP,0x001c 
3AA2    89 C6                     MOV         SI,AX 
3AA4    89 56 F6                  MOV         word ptr -0xa[BP],DX 
3AA7    89 5E FC                  MOV         word ptr -0x4[BP],BX 
3AAA    8E DA                     MOV         DS,DX 
3AAC    8B 9C 18 02               MOV         BX,word ptr 0x218[SI] 
3AB0    89 5E FA                  MOV         word ptr -0x6[BP],BX 
3AB3    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
3AB7    89 46 F4                  MOV         word ptr -0xc[BP],AX 
3ABA    85 C0                     TEST        AX,AX 
3ABC    75 16                     JNE         L$491 
3ABE    85 DB                     TEST        BX,BX 
3AC0    75 12                     JNE         L$491 
3AC2    C5 9C 14 02               LDS         BX,dword ptr 0x214[SI] 
3AC6    8B 8F 5A 02               MOV         CX,word ptr 0x25a[BX] 
3ACA    8B 87 5C 02               MOV         AX,word ptr 0x25c[BX] 
3ACE    89 4E FA                  MOV         word ptr -0x6[BP],CX 
3AD1    89 46 F4                  MOV         word ptr -0xc[BP],AX 
3AD4                          L$491:
3AD4    C6 46 FE 00               MOV         byte ptr -0x2[BP],0x00 
3AD8    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
3ADB    8B 94 18 02               MOV         DX,word ptr 0x218[SI] 
3ADF    8B 84 1A 02               MOV         AX,word ptr 0x21a[SI] 
3AE3    85 C0                     TEST        AX,AX 
3AE5    75 04                     JNE         L$492 
3AE7    85 D2                     TEST        DX,DX 
3AE9    74 4E                     JE          L$495 
3AEB                          L$492:
3AEB    8C D1                     MOV         CX,SS 
3AED    8D 5E EC                  LEA         BX,-0x14[BP] 
3AF0    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3AF3    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
3AF6    9A 00 00 00 00            CALL        void far Node::CalculateEncapsulatingRect( Rect far & ) 
3AFB    8B 46 EE                  MOV         AX,word ptr -0x12[BP] 
3AFE    03 46 F2                  ADD         AX,word ptr -0xe[BP] 
3B01    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
3B04    3B 84 6A 02               CMP         AX,word ptr 0x26a[SI] 
3B08    7C 11                     JL          L$493 
3B0A    8B 84 6A 02               MOV         AX,word ptr 0x26a[SI] 
3B0E    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
3B12    3B 46 EE                  CMP         AX,word ptr -0x12[BP] 
3B15    7C 04                     JL          L$493 
3B17    B0 01                     MOV         AL,0x01 
3B19    EB 02                     JMP         L$494 
3B1B                          L$493:
3B1B    30 C0                     XOR         AL,AL 
3B1D                          L$494:
3B1D    88 46 FE                  MOV         byte ptr -0x2[BP],AL 
3B20    84 C0                     TEST        AL,AL 
3B22    75 15                     JNE         L$495 
3B24    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
3B27    C5 9C 14 02               LDS         BX,dword ptr 0x214[SI] 
3B2B    8B 8F 5A 02               MOV         CX,word ptr 0x25a[BX] 
3B2F    8B 87 5C 02               MOV         AX,word ptr 0x25c[BX] 
3B33    89 4E FA                  MOV         word ptr -0x6[BP],CX 
3B36    89 46 F4                  MOV         word ptr -0xc[BP],AX 
3B39                          L$495:
3B39    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
3B3D    75 06                     JNE         L$496 
3B3F    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
3B43    74 32                     JE          L$499 
3B45                          L$496:
3B45    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
3B48    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
3B4B    89 F0                     MOV         AX,SI 
3B4D    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
3B50    0E                        PUSH        CS 
3B51    E8 00 00                  CALL        bool far AppInterface::IsInterfaceNode( Node far * ) 
3B54    84 C0                     TEST        AL,AL 
3B56    75 1F                     JNE         L$499 
3B58                          L$497:
3B58    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
3B5C    75 06                     JNE         L$498 
3B5E    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
3B62    74 13                     JE          L$499 
3B64                          L$498:
3B64    83 7E FC 00               CMP         word ptr -0x4[BP],0x0000 
3B68    7E 10                     JLE         L$500 
3B6A    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3B6D    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
3B70    9A 00 00 00 00            CALL        Node far * far Node::GetNextInTree() 
3B75    EB 0E                     JMP         L$501 
3B77                          L$499:
3B77    E9 D0 00                  JMP         L$511 
3B7A                          L$500:
3B7A    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3B7D    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
3B80    9A 00 00 00 00            CALL        Node far * far Node::GetPreviousInTree() 
3B85                          L$501:
3B85    89 46 FA                  MOV         word ptr -0x6[BP],AX 
3B88    89 56 F4                  MOV         word ptr -0xc[BP],DX 
3B8B    83 7E F4 00               CMP         word ptr -0xc[BP],0x0000 
3B8F    75 06                     JNE         L$502 
3B91    83 7E FA 00               CMP         word ptr -0x6[BP],0x0000 
3B95    74 C1                     JE          L$497 
3B97                          L$502:
3B97    8E 5E F4                  MOV         DS,word ptr -0xc[BP] 
3B9A    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
3B9D    8A 47 02                  MOV         AL,byte ptr 0x2[BX] 
3BA0    24 7F                     AND         AL,0x7f 
3BA2    34 C0                     XOR         AL,0xc0 
3BA4    04 40                     ADD         AL,0x40 
3BA6    98                        CBW         
3BA7    89 C3                     MOV         BX,AX 
3BA9    D1 E3                     SHL         BX,0x01 
3BAB    D1 E3                     SHL         BX,0x01 
3BAD    36 C5 BF 00 00            LDS         DI,dword ptr SS:NodeHandler far * far Node::nodeHandlers[][BX] 
3BB2    8B 1D                     MOV         BX,word ptr [DI] 
3BB4    89 5E F8                  MOV         word ptr -0x8[BP],BX 
3BB7    8E 45 02                  MOV         ES,word ptr 0x2[DI] 
3BBA    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
3BBD    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
3BC0    89 F8                     MOV         AX,DI 
3BC2    8C DA                     MOV         DX,DS 
3BC4    8B 7E F8                  MOV         DI,word ptr -0x8[BP] 
3BC7    26 FF 5D 18               CALL        dword ptr ES:0x18[DI] 
3BCB    84 C0                     TEST        AL,AL 
3BCD    74 89                     JE          L$497 
3BCF    8C D1                     MOV         CX,SS 
3BD1    8D 5E E4                  LEA         BX,-0x1c[BP] 
3BD4    8B 46 FA                  MOV         AX,word ptr -0x6[BP] 
3BD7    8B 56 F4                  MOV         DX,word ptr -0xc[BP] 
3BDA    9A 00 00 00 00            CALL        void far Node::CalculateEncapsulatingRect( Rect far & ) 
3BDF    80 7E FE 00               CMP         byte ptr -0x2[BP],0x00 
3BE3    75 1F                     JNE         L$505 
3BE5    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
3BE8    03 46 EA                  ADD         AX,word ptr -0x16[BP] 
3BEB    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
3BEE    3B 84 6A 02               CMP         AX,word ptr 0x26a[SI] 
3BF2    7D 03                     JGE         L$504 
3BF4                          L$503:
3BF4    E9 61 FF                  JMP         L$497 
3BF7                          L$504:
3BF7    8B 84 6A 02               MOV         AX,word ptr 0x26a[SI] 
3BFB    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
3BFF    3B 46 E6                  CMP         AX,word ptr -0x1a[BP] 
3C02    7C F0                     JL          L$503 
3C04                          L$505:
3C04    8B 46 E6                  MOV         AX,word ptr -0x1a[BP] 
3C07    8E 5E F6                  MOV         DS,word ptr -0xa[BP] 
3C0A    3B 84 6A 02               CMP         AX,word ptr 0x26a[SI] 
3C0E    7D 04                     JGE         L$506 
3C10    89 C3                     MOV         BX,AX 
3C12    EB 16                     JMP         L$507 
3C14                          L$506:
3C14    8B 84 6A 02               MOV         AX,word ptr 0x26a[SI] 
3C18    03 84 0A 02               ADD         AX,word ptr 0x20a[SI] 
3C1C    8B 5E E6                  MOV         BX,word ptr -0x1a[BP] 
3C1F    03 5E EA                  ADD         BX,word ptr -0x16[BP] 
3C22    39 C3                     CMP         BX,AX 
3C24    7E 0C                     JLE         L$508 
3C26    2B 9C 0A 02               SUB         BX,word ptr 0x20a[SI] 
3C2A                          L$507:
3C2A    89 F0                     MOV         AX,SI 
3C2C    8C DA                     MOV         DX,DS 
3C2E    0E                        PUSH        CS 
3C2F    E8 00 00                  CALL        void far AppInterface::ScrollAbsolute( int ) 
3C32                          L$508:
3C32    8B 5E FA                  MOV         BX,word ptr -0x6[BP] 
3C35    8B 4E F4                  MOV         CX,word ptr -0xc[BP] 
3C38    89 F0                     MOV         AX,SI 
3C3A    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
3C3D    0E                        PUSH        CS 
3C3E    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
3C41    84 C0                     TEST        AL,AL 
3C43    74 03                     JE          L$510 
3C45                          L$509:
3C45    E9 8A E1                  JMP         L$288 
3C48                          L$510:
3C48    EB AA                     JMP         L$503 
3C4A                          L$511:
3C4A    31 DB                     XOR         BX,BX 
3C4C    31 C9                     XOR         CX,CX 
3C4E    89 F0                     MOV         AX,SI 
3C50    8B 56 F6                  MOV         DX,word ptr -0xa[BP] 
3C53    0E                        PUSH        CS 
3C54    E8 00 00                  CALL        bool far AppInterface::FocusNode( Node far * ) 
3C57    EB EC                     JMP         L$509 

Routine Size: 448 bytes,    Routine Base: Interface_TEXT + 3A99

3C59                          void far AppInterface::OnScrollBarMoved( Node far * ):
3C59    53                        PUSH        BX 
3C5A    56                        PUSH        SI 
3C5B    89 C3                     MOV         BX,AX 
3C5D    8E DA                     MOV         DS,DX 
3C5F    36 8B 36 00 00            MOV         SI,word ptr SS:App far * far App::app 
3C64    36 8B 16 02 00            MOV         DX,word ptr SS:App far * far App::app+0x2 
3C69    8E C2                     MOV         ES,DX 
3C6B    81 C6 22 1D               ADD         SI,0x1d22 
3C6F    8B 5F 14                  MOV         BX,word ptr 0x14[BX] 
3C72    26 2B 9C 6A 02            SUB         BX,word ptr ES:0x26a[SI] 
3C77    89 F0                     MOV         AX,SI 
3C79    0E                        PUSH        CS 
3C7A    E8 00 00                  CALL        void far AppInterface::ScrollRelative( int ) 
3C7D    5E                        POP         SI 
3C7E    5B                        POP         BX 
3C7F    CB                        RETF        

Routine Size: 39 bytes,    Routine Base: Interface_TEXT + 3C59

3C80                          void far AppInterface::ToggleStatusAndTitleBar():
3C80    53                        PUSH        BX 
3C81    51                        PUSH        CX 
3C82    56                        PUSH        SI 
3C83    57                        PUSH        DI 
3C84    55                        PUSH        BP 
3C85    89 E5                     MOV         BP,SP 
3C87    83 EC 16                  SUB         SP,0x0016 
3C8A    89 C6                     MOV         SI,AX 
3C8C    89 56 FE                  MOV         word ptr -0x2[BP],DX 
3C8F    8E DA                     MOV         DS,DX 
3C91    C5 9C 54 02               LDS         BX,dword ptr 0x254[SI] 
3C95    8B 47 09                  MOV         AX,word ptr 0x9[BX] 
3C98    8E C2                     MOV         ES,DX 
3C9A    26 C4 BC 60 02            LES         DI,dword ptr ES:0x260[SI] 
3C9F    26 8B 55 09               MOV         DX,word ptr ES:0x9[DI] 
3CA3    83 7F 05 00               CMP         word ptr 0x5[BX],0x0000 
3CA7    7D 04                     JGE         L$512 
3CA9    F7 D8                     NEG         AX 
3CAB    F7 DA                     NEG         DX 
3CAD                          L$512:
3CAD    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3CB0    C5 9C 54 02               LDS         BX,dword ptr 0x254[SI] 
3CB4    29 47 05                  SUB         word ptr 0x5[BX],AX 
3CB7    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3CBA    29 84 06 02               SUB         word ptr 0x206[SI],AX 
3CBE    01 84 0A 02               ADD         word ptr 0x20a[SI],AX 
3CC2    C5 9C 58 02               LDS         BX,dword ptr 0x258[SI] 
3CC6    29 47 05                  SUB         word ptr 0x5[BX],AX 
3CC9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3CCC    C5 9C 5C 02               LDS         BX,dword ptr 0x25c[SI] 
3CD0    29 47 05                  SUB         word ptr 0x5[BX],AX 
3CD3    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3CD6    C5 1C                     LDS         BX,dword ptr [SI] 
3CD8    29 47 05                  SUB         word ptr 0x5[BX],AX 
3CDB    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3CDE    C5 9C 64 02               LDS         BX,dword ptr 0x264[SI] 
3CE2    29 47 05                  SUB         word ptr 0x5[BX],AX 
3CE5    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3CE8    C5 9C 64 02               LDS         BX,dword ptr 0x264[SI] 
3CEC    01 47 09                  ADD         word ptr 0x9[BX],AX 
3CEF    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3CF2    C5 9C 60 02               LDS         BX,dword ptr 0x260[SI] 
3CF6    01 57 05                  ADD         word ptr 0x5[BX],DX 
3CF9    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3CFC    C5 9C 64 02               LDS         BX,dword ptr 0x264[SI] 
3D00    01 57 09                  ADD         word ptr 0x9[BX],DX 
3D03    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3D06    01 94 0A 02               ADD         word ptr 0x20a[SI],DX 
3D0A    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
3D0F    C4 3F                     LES         DI,dword ptr [BX] 
3D11    89 D8                     MOV         AX,BX 
3D13    8C DA                     MOV         DX,DS 
3D15    26 FF 5D 0C               CALL        dword ptr ES:0xc[DI] 
3D19    36 C5 1E 00 00            LDS         BX,dword ptr SS:VideoDriver far * far Platform::video 
3D1E    C4 7F 04                  LES         DI,dword ptr 0x4[BX] 
3D21    8B 07                     MOV         AX,word ptr [BX] 
3D23    8B 57 02                  MOV         DX,word ptr 0x2[BX] 
3D26    89 7E EA                  MOV         word ptr -0x16[BP],DI 
3D29    8C 46 EC                  MOV         word ptr -0x14[BP],ES 
3D2C    C7 46 EE 00 00            MOV         word ptr -0x12[BP],0x0000 
3D31    C7 46 F0 00 00            MOV         word ptr -0x10[BP],0x0000 
3D36    89 46 F2                  MOV         word ptr -0xe[BP],AX 
3D39    89 56 F4                  MOV         word ptr -0xc[BP],DX 
3D3C    31 C0                     XOR         AX,AX 
3D3E    89 46 F6                  MOV         word ptr -0xa[BP],AX 
3D41    89 46 F8                  MOV         word ptr -0x8[BP],AX 
3D44    26 8B 45 0A               MOV         AX,word ptr ES:0xa[DI] 
3D48    89 46 FA                  MOV         word ptr -0x6[BP],AX 
3D4B    26 8B 45 0C               MOV         AX,word ptr ES:0xc[DI] 
3D4F    89 46 FC                  MOV         word ptr -0x4[BP],AX 
3D52    8A 47 08                  MOV         AL,byte ptr 0x8[BX] 
3D55    30 E4                     XOR         AH,AH 
3D57    50                        PUSH        AX 
3D58    FF 77 02                  PUSH        word ptr 0x2[BX] 
3D5B    FF 37                     PUSH        word ptr [BX] 
3D5D    30 C0                     XOR         AL,AL 
3D5F    50                        PUSH        AX 
3D60    50                        PUSH        AX 
3D61    8C D1                     MOV         CX,SS 
3D63    8D 5E EA                  LEA         BX,-0x16[BP] 
3D66    89 F8                     MOV         AX,DI 
3D68    8C C2                     MOV         DX,ES 
3D6A    C5 7E FA                  LDS         DI,dword ptr -0x6[BP] 
3D6D    FF 5D 0C                  CALL        dword ptr 0xc[DI] 
3D70    B8 01 00                  MOV         AX,0x0001 
3D73    50                        PUSH        AX 
3D74    8C D1                     MOV         CX,SS 
3D76    8D 5E EA                  LEA         BX,-0x16[BP] 
3D79    89 F0                     MOV         AX,SI 
3D7B    8B 56 FE                  MOV         DX,word ptr -0x2[BP] 
3D7E    0E                        PUSH        CS 
3D7F    E8 00 00                  CALL        void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool ) 
3D82    8E 5E FE                  MOV         DS,word ptr -0x2[BP] 
3D85    8B 84 14 02               MOV         AX,word ptr 0x214[SI] 
3D89    8B 94 16 02               MOV         DX,word ptr 0x216[SI] 
3D8D    05 E0 02                  ADD         AX,0x02e0 
3D90    9A 00 00 00 00            CALL        void far PageRenderer::RefreshAll() 
3D95                          L$513:
3D95    36 C5 1E 00 00            LDS         BX,dword ptr SS:InputDriver far * far Platform::input 
3D9A    C4 37                     LES         SI,dword ptr [BX] 
3D9C    89 D8                     MOV         AX,BX 
3D9E    8C DA                     MOV         DX,DS 
3DA0    26 FF 5C 10               CALL        dword ptr ES:0x10[SI] 
3DA4                          L$514:
3DA4    89 EC                     MOV         SP,BP 
3DA6                          L$515:
3DA6    5D                        POP         BP 
3DA7    5F                        POP         DI 
3DA8                          L$516:
3DA8    5E                        POP         SI 
3DA9    59                        POP         CX 
3DAA    5B                        POP         BX 
3DAB    CB                        RETF        

Routine Size: 300 bytes,    Routine Base: Interface_TEXT + 3C80

No disassembly errors

List of external references

SYMBOL
-------
App far * far App::app	11EE 397C 3981 398A 398F 39A0 39A5 3C62 3C67 
bool far AppInterface::FocusNode( Node far * )
			1171 13EC 2C9C 39C9 3C3F 3C55 
bool far AppInterface::HandleContextMenuKey( short unsigned )
			1FCB 
bool far AppInterface::IsInterfaceNode( Node far * )
			021E 025C 131F 1381 162C 2A27 2C02 2CD2 2D8D 3B52 
bool far AppInterface::IsOverNode( Node far *, int, int )
			03C6 
bool far Node::IsPointInsideChildren( int, int )
			2A39 2A97 
ButtonNode::Data far * far ButtonNode::Construct( Allocator far &, char const far *, void (far *)( ))
			302F 30EB 
char const const far URL::bool far IsAmpEscape( char const far * )::.0::__staticinit[]
			07E1 09AA 0B88 0E6E 226E 2439 2618 28FC 
char const far * const far AppInterface::void far DrawContextMenu()::.0::__staticinit[]
			1982 
char const far * const far AppInterface::void far DrawContextMenuRow( int )::.0::__staticinit[]
			1C1C 
char const far * const far AppInterface::void far OpenContextMenu( int, int, Node far *, bool )::.0::__staticinit[]
			1471 
char const far * far AppInterface::GetContextName( Node far *, bool )
			142B 
char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]
			065D 0665 20EA 20F2 
Coord far ButtonNode::CalculateSize( Node far * )
			3066 311E 
DataPack far Assets	1457 1968 1BFC 1E19 2EF7 2F0A 
ElementStyle const far & far Node::GetStyle()
			36EB 
Font far * far DataPack::GetFont( int, FontStyle::Type )
			145C 196D 1C01 1E1E 2EFC 2F0F 
Font far * far Node::GetStyleFont()
			36D5 
GenerateFromRelative far GenerateFromRelative::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::result
			066B 06A7 06B1 06CE 06F6 070B 0735 0744 0761 0788 07C2 0863 0872 087C 0899 08C1 08D6 0900 090F 092C 0953 098D 0A19 0A26 0A3F 0A4B 0A58 0A78 0A9D 0AB2 0ADC 0AEB 0B08 0B2F 0B69 0CE6 0D28 0D37 0D41 0D5E 0D83 0D98 0DC2 0DD1 0DEE 0E15 0E4F 0ECF 20F8 2134 213E 215B 2183 2198 21C2 21D1 21EE 2215 224F 22F0 22FF 2309 2326 234E 2363 238D 239C 23B9 23E0 241A 24A9 24B6 24CF 24DB 24E8 2508 252D 2542 256C 257B 2598 25BF 25F9 2776 27B8 27C7 27D1 27EE 2813 2828 2852 2861 287E 28A5 28DF 295D 
InputDriver far * far Platform::input
			0274 0327 04CB 0553 05EE 0EE6 0F16 0F21 0F64 18E5 1922 19CE 1CC1 1DC6 1F5E 1FB2 35A2 3689 3771 3808 3D0D 3D98 
int far AppInterface::PickContextMenuAction( int, int )
			1F2D 1F8E 
int far Font::CalculateWidth( char const far *, FontStyle::Type )
			14A8 3707 
MallocWrapper far MemoryManager::interfaceAllocator
			2EA6 2F64 302A 30E6 31CD 32BE 33B7 
memmove_		083C 0A05 0BE3 0EC8 22C9 2494 2673 2956 
Node far * far AppInterface::PickNode( int, int )
			0402 048C 04FC 
Node far * far Node::GetNextInTree()
			1213 3565 3B71 
Node far * far Node::GetPreviousInTree()
			3B81 
Node far * far SelectNode::GetActiveDropDownNode()
			2B4C 
NodeHandler far * far Node::nodeHandlers[]
			1019 2AD6 2B7A 2C35 2D05 2DC0 37E5 389E 3917 3BB0 
ScrollBarNode::Data far * far ScrollBarNode::Construct( Allocator far &, int, int, void (far *)( ))
			33BC 
SectionElement::Data far * far SectionElement::Construct( Allocator far &, SectionElement::Type )
			2EAB 
StatusBarNode::Data far * far StatusBarNode::Construct( Allocator far & )
			32C3 
strchr_			0691 0A2B 0BF3 0C0A 0C2B 0CC7 211E 24BB 2683 269A 26BB 2757 
strcpy_			06AC 06E6 077D 07A5 0868 0877 08B1 0948 0970 0A1E 0A53 0A90 0B24 0B4C 0D2D 0D3C 0D76 0E0A 0E32 2139 2173 220A 2232 22F5 2304 233E 23D5 23FD 24AE 24E3 2520 25B4 25DC 27BD 27CC 2806 289A 28C2 2DFC 
strlen_			082B 09F4 0A44 0BD2 0C84 0EB7 22B8 2483 24D4 2662 2714 2945 
strncpy_		1442 200A 36C0 
strrchr_		0C68 26F8 
strstr_			067A 06D3 06FB 0710 078D 07B5 084F 089E 08C6 08DB 0958 0980 0A7D 0AA2 0AB7 0B34 0B5C 0C49 0CB4 0D63 0D88 0D9D 0E1A 0E42 2107 2160 2188 219D 221A 2242 22DC 232B 2353 2368 23E5 240D 250D 2532 2547 25C4 25EC 26D9 2744 27F3 2818 282D 28AA 28D2 2E19 
StylePool far & far StylePool::Get()
			351F 
TextElement::Data far * far Allocator::Alloc<TextElement::Data far,MemBlockHandle far >( MemBlockHandle )
			2F69 
TextFieldNode::Data far * far TextFieldNode::Construct( Allocator far &, char far *, int, void (far *)( ))
			31D2 
VideoDriver far * far Platform::video
			0176 114F 1154 14FC 1523 1732 1743 18BD 18FA 1998 1C71 2E9A 2F8E 323F 32D5 3311 342E 345F 34D0 34E4 35C9 361D 3654 3710 3743 3780 3D1C 
void far * far MemBlockHandle::GetPtrDebug( char const far *, int unsigned )
			061F 0641 20AE 20CA 
void far App::DownloadURL( char const far * )
			2986 
void far App::NextPage()2072 3992 
void far App::OpenURL( HTTPRequest::RequestType, char const far *, HTTPOptions far * )
			39B8 
void far App::PreviousPage()
			1147 205C 3984 
void far App::ReloadPage()
			1184 
void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType )
			02A8 02B3 0F40 0FC6 39FA 
void far AppInterface::CloseContextMenu( bool )
			01E8 13B3 1E74 1F17 1FAB 2037 
void far AppInterface::CycleNodes( int )
			11A1 
void far AppInterface::DrawContextMenu()
			15C5 
void far AppInterface::DrawContextMenuRow( int )
			1E95 1EA3 1F4A 1F59 
void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool )
			01C2 193E 3D80 
void far AppInterface::ExecuteContextMenuAction( int )
			1ED6 1F9D 
void far AppInterface::GenerateInterfaceNodes()
			0133 
void far AppInterface::HandleClick( int, int )
			0519 
void far AppInterface::HandleDrag( int, int )
			054E 
void far AppInterface::HandleRelease( int, int )
			0584 
void far AppInterface::OnAddressBarSubmit( Node far * )
			31BB 31BF 
void far AppInterface::OnBackButtonPressed( Node far * )
			301C 3020 
void far AppInterface::OnForwardButtonPressed( Node far * )
			30D8 30DC 
void far AppInterface::OnScrollBarMoved( Node far * )
			3394 3398 
void far AppInterface::OpenContextMenu( int, int, Node far *, bool )
			04C3 1698 
void far AppInterface::OpenContextMenuForKeyboard()
			0FE6 
void far AppInterface::RedrawAfterContextMenu()
			16DE 
void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int )
			184A 1865 187E 189A 
void far AppInterface::ScrollAbsolute( int )
			1105 126A 3C30 
void far AppInterface::ScrollRelative( int )
			11D3 3A95 3C7B 
void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType )
			0EDF 0F0D 0F5F 15BB 29EF 
void far AppInterface::SetTitle( char const far * )
			0161 
void far AppInterface::ToggleStatusAndTitleBar()
			1192 
void far AppInterface::TransformScreenToPage( int far &, int far & )
			2A89 2B49 2C19 2CE9 2DA4 
void far AppInterface::UpdateContextMenu( int, int, int )
			0380 
void far AppInterface::UpdatePageScrollBar()
			02BC 3A71 
void far MemoryDebugLog( char const far *, ... )
			0128 013E 014E 016C 01AC 01CD 15A7 16BC 17F4 2025 296C 29B2 29D8 2E84 2EEA 2F27 2F37 3004 3014 31A3 31B3 32A6 32B6 337C 338C 349C 3517 3536 3546 3598 35BF 35E3 3613 362B 367F 369E 
void far MemoryManager::GenerateMemoryReport( char far * )
			11B0 
void far Node::AddChild( Node far * )
			2FE9 30D3 3180 328E 3338 3482 
void far Node::CalculateEncapsulatingRect( Rect far & )
			164D 3AF7 3BDB 
void far Node::Redraw()	2E09 2E67 
void far Node::SetStyle( ElementStyle const far & )
			2ECF 3361 
void far PageRenderer::DrawAll( DrawContext far &, Node far * )
			3606 
void far PageRenderer::MarkScreenRegionDirty( int, int, int, int )
			181A 
void far PageRenderer::OnPageScroll( int )
			3A81 
void far PageRenderer::RefreshAll()
			10C5 3D91 
void far StatusBarNode::SetStatus( Node far *, char const far *, StatusBarNode::StatusType )
			39EC 3A18 
void far VideoDriver::InvertVideoOutput()
			1157 

Segment: CONST BYTE USE16 00000000 bytes

Segment: CONST2 BYTE USE16 00000000 bytes

Segment: _DATA PARA USE16 00000054 bytes
0000                          char const far * const far AppInterface::void far OpenContextMenu( int, int, Node far *, bool )::.0::__staticinit[]:
0000    D6 05 00 00                                     DD	L$593
0004    DE 05 00 00                                     DD	L$594
0008    E9 05 00 00                                     DD	L$595
000C    F2 05 00 00                                     DD	L$596
0010    FC 05 00 00                                     DD	L$597
0014    00 06 00 00                                     DD	L$598
0018    00 00 00 00                                     ....
001C                          char const far * const far AppInterface::void far DrawContextMenu()::.0::__staticinit[]:
001C    09 06 00 00                                     DD	L$599
0020    11 06 00 00                                     DD	L$600
0024    1C 06 00 00                                     DD	L$601
0028    25 06 00 00                                     DD	L$602
002C    2F 06 00 00                                     DD	L$603
0030    33 06 00 00                                     DD	L$604
0034    00 00 00 00                                     ....
0038                          char const far * const far AppInterface::void far DrawContextMenuRow( int )::.0::__staticinit[]:
0038    3C 06 00 00                                     DD	L$605
003C    44 06 00 00                                     DD	L$606
0040    4F 06 00 00                                     DD	L$607
0044    58 06 00 00                                     DD	L$608
0048    62 06 00 00                                     DD	L$609
004C    66 06 00 00                                     DD	L$610
0050    00 00 00 00                                     ....

Segment: _BSS PARA USE16 00000001 bytes
0000                          char unsigned far URL::URL const far & far GenerateFromRelative( char const far *, char const far * )::.0::__onceonly[]:

BSS Size: 1 bytes

Segment: Interface_DATA1 PARA USE16 00000000 bytes

Segment: Interface_DATA2 BYTE USE16 0000066F bytes
0000                          L$517:
0000    42 4F 4F 54 20 75 69 20 67 65 6E 65 72 61 74 65 BOOT ui generate
0010    20 6E 6F 64 65 73 20 62 65 67 69 6E 00           nodes begin.
001D                          L$518:
001D    42 4F 4F 54 20 75 69 20 67 65 6E 65 72 61 74 65 BOOT ui generate
002D    20 6E 6F 64 65 73 20 64 6F 6E 65 00              nodes done.
0039                          L$519:
0039    42 4F 4F 54 20 75 69 20 73 65 74 20 74 69 74 6C BOOT ui set titl
0049    65 20 62 65 67 69 6E 00                         e begin.
0051                          L$520:
0051    4D 69 63 72 6F 57 65 62 00                      MicroWeb.
005A                          L$521:
005A    42 4F 4F 54 20 75 69 20 73 65 74 20 74 69 74 6C BOOT ui set titl
006A    65 20 64 6F 6E 65 00                            e done.
0071                          L$522:
0071    42 4F 4F 54 20 75 69 20 64 72 61 77 20 69 6E 74 BOOT ui draw int
0081    65 72 66 61 63 65 20 62 65 67 69 6E 00          erface begin.
008E                          L$523:
008E    42 4F 4F 54 20 75 69 20 64 72 61 77 20 69 6E 74 BOOT ui draw int
009E    65 72 66 61 63 65 20 64 6F 6E 65 00             erface done.
00AA                          L$524:
00AA    2E 2E 5C 2E 2E 5C 73 72 63 5C 4E 6F 64 65 73 5C ..\..\src\Nodes\
00BA    4C 69 6E 6B 4E 6F 64 65 2E 68 00                LinkNode.h.
00C5                          L$525:
00C5    3A 2F 2F 00                                     ://.
00C9                          L$526:
00C9    2F 2E 2F 00                                     /./.
00CD                          L$527:
00CD    2F 2E 2E 2F 00                                  /../.
00D2                          L$528:
00D2    3A 2F 2F 00                                     ://.
00D6                          L$529:
00D6    2F 2E 2E 2F 00                                  /../.
00DB                          L$530:
00DB    2F 2E 2E 2F 00                                  /../.
00E0                          L$531:
00E0    2F 2F 00                                        //.
00E3                          L$532:
00E3    68 74 74 70 3A 00                               http:.
00E9                          L$533:
00E9    3A 2F 2F 00                                     ://.
00ED                          L$534:
00ED    3A 2F 2F 00                                     ://.
00F1                          L$535:
00F1    68 74 74 70 3A 2F 2F 00                         http://.
00F9                          L$536:
00F9    52 65 61 6C 6C 79 20 51 75 69 74 20 5B 59 2F 4E Really Quit [Y/N
0109    3F 5D 00                                        ?].
010C                          L$537:
010C    52 65 61 6C 6C 79 20 51 75 69 74 20 5B 59 2F 4E Really Quit [Y/N
011C    3F 5D 00                                        ?].
011F                          L$538:
011F    52 65 61 6C 6C 79 20 51 75 69 74 20 5B 59 2F 4E Really Quit [Y/N
012F    3F 5D 00                                        ?].
0132                          L$539:
0132    70 61 67 65 00                                  page.
0137                          L$540:
0137    73 63 72 65 65 6E 00                            screen.
013E                          L$541:
013E    61 64 64 72 65 73 73 20 62 61 72 00             address bar.
014A                          L$542:
014A    73 74 61 74 75 73 20 62 61 72 00                status bar.
0155                          L$543:
0155    62 61 63 6B 20 62 75 74 74 6F 6E 00             back button.
0161                          L$544:
0161    66 6F 72 77 61 72 64 20 62 75 74 74 6F 6E 00    forward button.
0170                          L$545:
0170    73 63 72 6F 6C 6C 20 62 61 72 00                scroll bar.
017B                          L$546:
017B    6C 69 6E 6B 00                                  link.
0180                          L$547:
0180    69 6D 61 67 65 00                               image.
0186                          L$548:
0186    61 64 64 72 65 73 73 20 62 61 72 00             address bar.
0192                          L$549:
0192    74 65 78 74 20 66 69 65 6C 64 00                text field.
019D                          L$550:
019D    62 75 74 74 6F 6E 00                            button.
01A4                          L$551:
01A4    73 65 6C 65 63 74 00                            select.
01AB                          L$552:
01AB    63 68 65 63 6B 62 6F 78 00                      checkbox.
01B4                          L$553:
01B4    74 65 78 74 00                                  text.
01B9                          L$554:
01B9    69 6E 74 65 72 66 61 63 65 00                   interface.
01C3                          L$555:
01C3    70 61 67 65 00                                  page.
01C8                          L$556:
01C8    43 54 58 20 6D 65 6E 75 20 6F 70 65 6E 20 78 3D CTX menu open x=
01D8    25 64 20 79 3D 25 64 20 6E 6F 64 65 3D 25 70 20 %d y=%d node=%p 
01E8    63 6F 6E 74 65 78 74 3D 25 73 00                context=%s.
01F3                          L$557:
01F3    43 54 58 20 6D 65 6E 75 20 63 6C 6F 73 65 20 72 CTX menu close r
0203    65 64 72 61 77 3D 25 64 20 63 6F 6E 74 65 78 74 edraw=%d context
0213    3D 25 73 00                                     =%s.
0217                          L$558:
0217    43 54 58 20 72 65 64 72 61 77 20 72 65 63 74 20 CTX redraw rect 
0227    78 3D 25 64 20 79 3D 25 64 20 77 3D 25 64 20 68 x=%d y=%d w=%d h
0237    3D 25 64 20 70 61 67 65 3D 25 64 00             =%d page=%d.
0243                          L$559:
0243    43 54 58 20 61 63 74 69 6F 6E 3D 25 64 20 6E 6F CTX action=%d no
0253    64 65 3D 25 70 20 63 6F 6E 74 65 78 74 3D 25 73 de=%p context=%s
0263    00                                              .
0264                          L$560:
0264    43 54 58 20 64 6F 77 6E 6C 6F 61 64 20 6C 69 6E CTX download lin
0274    6B 20 75 72 6C 3D 25 73 00                      k url=%s.
027D                          L$561:
027D    43 54 58 20 64 6F 77 6E 6C 6F 61 64 20 63 75 72 CTX download cur
028D    72 65 6E 74 20 75 72 6C 3D 25 73 00             rent url=%s.
0299                          L$562:
0299    43 54 58 20 64 6F 77 6E 6C 6F 61 64 20 75 6E 61 CTX download una
02A9    76 61 69 6C 61 62 6C 65 20 63 75 72 72 65 6E 74 vailable current
02B9    20 55 52 4C 20 65 6D 70 74 79 00                 URL empty.
02C4                          L$563:
02C4    4E 6F 20 63 75 72 72 65 6E 74 20 70 61 67 65 20 No current page 
02D4    74 6F 20 64 6F 77 6E 6C 6F 61 64 00             to download.
02E0                          L$564:
02E0    53 68 6F 77 20 48 54 4D 4C 20 73 65 6C 65 63 74 Show HTML select
02F0    65 64 00                                        ed.
02F3                          L$565:
02F3    23 00                                           #.
02F5                          L$566:
02F5    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 72 6F BOOT ui nodes ro
0305    6F 74 20 62 65 67 69 6E 00                      ot begin.
030E                          L$567:
030E    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 72 6F BOOT ui nodes ro
031E    6F 74 20 64 6F 6E 65 20 72 6F 6F 74 3D 25 70 00 ot done root=%p.
032E                          L$568:
032E    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 66 6F BOOT ui nodes fo
033E    6E 74 73 20 64 6F 6E 65 20 66 6F 6E 74 3D 25 70 nts done font=%p
034E    20 73 6D 61 6C 6C 3D 25 70 00                    small=%p.
0358                          L$569:
0358    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 74 69 BOOT ui nodes ti
0368    74 6C 65 20 62 65 67 69 6E 00                   tle begin.
0372                          L$570:
0372    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 74 69 BOOT ui nodes ti
0382    74 6C 65 20 64 6F 6E 65 20 6E 6F 64 65 3D 25 70 tle done node=%p
0392    00                                              .
0393                          L$571:
0393    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 62 75 BOOT ui nodes bu
03A3    74 74 6F 6E 73 20 62 65 67 69 6E 00             ttons begin.
03AF                          L$572:
03AF    20 3C 20 00                                      < .
03B3                          L$573:
03B3    20 3E 20 00                                      > .
03B7                          L$574:
03B7    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 62 75 BOOT ui nodes bu
03C7    74 74 6F 6E 73 20 64 6F 6E 65 20 62 61 63 6B 3D ttons done back=
03D7    25 70 20 66 6F 72 77 61 72 64 3D 25 70 00       %p forward=%p.
03E5                          L$575:
03E5    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 61 64 BOOT ui nodes ad
03F5    64 72 65 73 73 20 62 65 67 69 6E 00             dress begin.
0401                          L$576:
0401    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 61 64 BOOT ui nodes ad
0411    64 72 65 73 73 20 64 6F 6E 65 20 6E 6F 64 65 3D dress done node=
0421    25 70 00                                        %p.
0424                          L$577:
0424    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 73 74 BOOT ui nodes st
0434    61 74 75 73 20 62 65 67 69 6E 00                atus begin.
043F                          L$578:
043F    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 73 74 BOOT ui nodes st
044F    61 74 75 73 20 64 6F 6E 65 20 6E 6F 64 65 3D 25 atus done node=%
045F    70 00                                           p.
0461                          L$579:
0461    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 73 63 BOOT ui nodes sc
0471    72 6F 6C 6C 62 61 72 20 62 65 67 69 6E 00       rollbar begin.
047F                          L$580:
047F    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 73 63 BOOT ui nodes sc
048F    72 6F 6C 6C 62 61 72 20 64 6F 6E 65 20 6E 6F 64 rollbar done nod
049F    65 3D 25 70 00                                  e=%p.
04A4                          L$581:
04A4    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 6D 61 BOOT ui nodes ma
04B4    72 6B 20 73 74 79 6C 65 73 20 62 65 67 69 6E 00 rk styles begin.
04C4                          L$582:
04C4    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 6D 61 BOOT ui nodes ma
04D4    72 6B 20 73 74 79 6C 65 73 20 64 6F 6E 65 00    rk styles done.
04E3                          L$583:
04E3    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 6D 61 BOOT ui nodes ma
04F3    72 6B 20 6C 61 79 6F 75 74 20 62 65 67 69 6E 00 rk layout begin.
0503                          L$584:
0503    42 4F 4F 54 20 75 69 20 6E 6F 64 65 73 20 6D 61 BOOT ui nodes ma
0513    72 6B 20 6C 61 79 6F 75 74 20 64 6F 6E 65 00    rk layout done.
0522                          L$585:
0522    42 4F 4F 54 20 75 69 20 64 72 61 77 20 68 69 64 BOOT ui draw hid
0532    65 20 6D 6F 75 73 65 20 62 65 67 69 6E 00       e mouse begin.
0540                          L$586:
0540    42 4F 4F 54 20 75 69 20 64 72 61 77 20 63 6C 65 BOOT ui draw cle
0550    61 72 20 62 65 67 69 6E 00                      ar begin.
0559                          L$587:
0559    42 4F 4F 54 20 75 69 20 64 72 61 77 20 6E 6F 64 BOOT ui draw nod
0569    65 73 20 62 65 67 69 6E 00                      es begin.
0572                          L$588:
0572    42 4F 4F 54 20 75 69 20 64 72 61 77 20 6E 6F 64 BOOT ui draw nod
0582    65 73 20 64 6F 6E 65 00                         es done.
058A                          L$589:
058A    42 4F 4F 54 20 75 69 20 64 72 61 77 20 64 69 76 BOOT ui draw div
059A    69 64 65 72 20 62 65 67 69 6E 00                ider begin.
05A5                          L$590:
05A5    42 4F 4F 54 20 75 69 20 64 72 61 77 20 73 68 6F BOOT ui draw sho
05B5    77 20 6D 6F 75 73 65 20 62 65 67 69 6E 00       w mouse begin.
05C3                          L$591:
05C3    42 4F 4F 54 20 75 69 20 64 72 61 77 20 64 6F 6E BOOT ui draw don
05D3    65 00                                           e.
05D5                          L$592:
05D5    00                                              .
05D6                          L$593:
05D6    47 6F 20 42 61 63 6B 00                         Go Back.
05DE                          L$594:
05DE    47 6F 20 46 6F 72 77 61 72 64 00                Go Forward.
05E9                          L$595:
05E9    44 6F 77 6E 6C 6F 61 64 00                      Download.
05F2                          L$596:
05F2    53 68 6F 77 20 48 54 4D 4C 00                   Show HTML.
05FC                          L$597:
05FC    2A 2A 2A 00                                     ***.
0600                          L$598:
0600    43 6F 6E 74 65 78 74 3A 00                      Context:.
0609                          L$599:
0609    47 6F 20 42 61 63 6B 00                         Go Back.
0611                          L$600:
0611    47 6F 20 46 6F 72 77 61 72 64 00                Go Forward.
061C                          L$601:
061C    44 6F 77 6E 6C 6F 61 64 00                      Download.
0625                          L$602:
0625    53 68 6F 77 20 48 54 4D 4C 00                   Show HTML.
062F                          L$603:
062F    2A 2A 2A 00                                     ***.
0633                          L$604:
0633    43 6F 6E 74 65 78 74 3A 00                      Context:.
063C                          L$605:
063C    47 6F 20 42 61 63 6B 00                         Go Back.
0644                          L$606:
0644    47 6F 20 46 6F 72 77 61 72 64 00                Go Forward.
064F                          L$607:
064F    44 6F 77 6E 6C 6F 61 64 00                      Download.
0658                          L$608:
0658    53 68 6F 77 20 48 54 4D 4C 00                   Show HTML.
0662                          L$609:
0662    2A 2A 2A 00                                     ***.
0666                          L$610:
0666    43 6F 6E 74 65 78 74 3A 00                      Context:.

File contains no line numbers.
Comdat: far MemBlockHandle::MemBlockHandle( MemBlockHandle const far & ) SEGMENT ANY 'Interface_TEXT' 00000018 bytes
0000                          L$611:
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
0015    75 04                     JNE         L$612 
0017    85 C0                     TEST        AX,AX 
0019    74 39                     JE          L$614 
001B                          L$612:
001B    89 C3                     MOV         BX,AX 
001D    89 D1                     MOV         CX,DX 
001F    B8 1E 00                  MOV         AX,0x001e 
0022    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0027    85 D2                     TEST        DX,DX 
0029    75 04                     JNE         L$613 
002B    85 C0                     TEST        AX,AX 
002D    74 29                     JE          L$615 
002F                          L$613:
002F    BB 01 00                  MOV         BX,0x0001 
0032    9A 00 00 00 00            CALL        far Node::Node( Node::Type ) 
0037    05 14 00                  ADD         AX,0x0014 
003A    8C D1                     MOV         CX,SS 
003C    8D 5E 0E                  LEA         BX,0xe[BP] 
003F    9A 00 00 00 00            CALL        L$611 
0044    8E DA                     MOV         DS,DX 
0046    89 C3                     MOV         BX,AX 
0048    83 EB 14                  SUB         BX,0x0014 
004B    C7 47 1C FF FF            MOV         word ptr 0x1c[BX],0xffff 
0050    89 D8                     MOV         AX,BX 
0052    EB 04                     JMP         L$615 
0054                          L$614:
0054    31 C0                     XOR         AX,AX 
0056    31 D2                     XOR         DX,DX 
0058                          L$615:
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
0012    75 04                     JNE         L$616 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$617 
0018                          L$616:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$618 
0026                          L$617:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$618:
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
0012    75 04                     JNE         L$619 
0014    85 C0                     TEST        AX,AX 
0016    74 0E                     JE          L$620 
0018                          L$619:
0018    89 C3                     MOV         BX,AX 
001A    89 D1                     MOV         CX,DX 
001C    B8 0C 00                  MOV         AX,0x000c 
001F    9A 00 00 00 00            CALL        void far * far operator new( int unsigned, void far * ) 
0024    EB 04                     JMP         L$621 
0026                          L$620:
0026    31 C0                     XOR         AX,AX 
0028    31 D2                     XOR         DX,DX 
002A                          L$621:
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
			Interface_TEXT		00003858
bool far AppInterface::HandleContextMenuKey( short unsigned )
			Interface_TEXT		00001E49
bool far AppInterface::IsInterfaceNode( Node far * )
			Interface_TEXT		00003817
bool far AppInterface::IsOverNode( Node far *, int, int )
			Interface_TEXT		00002A0C
char const far * far AppInterface::GetContextName( Node far *, bool )
			Interface_TEXT		00001285
far AppInterface::AppInterface( App far & )
			Interface_TEXT		00000000
int far AppInterface::PickContextMenuAction( int, int )
			Interface_TEXT		00001DD9
Node far * far AppInterface::PickNode( int, int )
			Interface_TEXT		00002AA7
void far AppInterface::ClearStatusMessage( StatusBarNode::StatusType )
			Interface_TEXT		000039FF
void far AppInterface::CloseContextMenu( bool )
			Interface_TEXT		0000169D
void far AppInterface::CycleNodes( int )
			Interface_TEXT		00003A99
void far AppInterface::DrawContextMenu()
			Interface_TEXT		00001948
void far AppInterface::DrawContextMenuRow( int )
			Interface_TEXT		00001BD0
void far AppInterface::DrawInterfaceNodes( DrawContext far &, bool )
			Interface_TEXT		0000357D
void far AppInterface::ExecuteContextMenuAction( int )
			Interface_TEXT		00001FDE
void far AppInterface::GenerateInterfaceNodes()
			Interface_TEXT		00002E6F
void far AppInterface::HandleClick( int, int )
			Interface_TEXT		00002BD4
void far AppInterface::HandleDrag( int, int )
			Interface_TEXT		00002CA1
void far AppInterface::HandleRelease( int, int )
			Interface_TEXT		00002D5C
void far AppInterface::Init()
			Interface_TEXT		00000111
void far AppInterface::OnAddressBarSubmit( Node far * )
			Interface_TEXT		00003996
void far AppInterface::OnBackButtonPressed( Node far * )
			Interface_TEXT		0000397A
void far AppInterface::OnForwardButtonPressed( Node far * )
			Interface_TEXT		00003988
void far AppInterface::OnScrollBarMoved( Node far * )
			Interface_TEXT		00003C59
void far AppInterface::OpenContextMenu( int, int, Node far *, bool )
			Interface_TEXT		00001397
void far AppInterface::OpenContextMenuForKeyboard()
			Interface_TEXT		000015CF
void far AppInterface::RedrawAfterContextMenu()
			Interface_TEXT		000016E2
void far AppInterface::RedrawContextMenuInterfaceArea( int, int, int, int )
			Interface_TEXT		0000189F
void far AppInterface::Reset()
			Interface_TEXT		000001D7
void far AppInterface::ScrollAbsolute( int )
			Interface_TEXT		00003A88
void far AppInterface::ScrollRelative( int )
			Interface_TEXT		00003A1F
void far AppInterface::SetStatusMessage( char const far *, StatusBarNode::StatusType )
			Interface_TEXT		000039CE
void far AppInterface::SetTitle( char const far * )
			Interface_TEXT		000036A8
void far AppInterface::ToggleStatusAndTitleBar()
			Interface_TEXT		00003C80
void far AppInterface::TransformScreenToPage( int far &, int far & )
			Interface_TEXT		00002BAB
void far AppInterface::Update()
			Interface_TEXT		00000313
void far AppInterface::UpdateAddressBar( URL const far & )
			Interface_TEXT		00002DE7
void far AppInterface::UpdateContextMenu( int, int, int )
			Interface_TEXT		00001EF6
void far AppInterface::UpdatePageScrollBar()
			Interface_TEXT		00002E2B
